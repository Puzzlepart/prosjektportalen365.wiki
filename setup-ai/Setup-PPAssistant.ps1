#Requires -Version 7.0
<#
.SYNOPSIS
  Setter opp Prosjektportalen Assistenten i DIN tenant: Key Vault-secrets, tilgang for assistent-appen,
  admin-consent og ferdig konfigurasjon til Prosjektportalen.

.DESCRIPTION
  Kilde: https://github.com/Puzzlepart/prosjektportalen365-assistent (scripts/Setup-PPAssistant.ps1). Versjon 1.1.
  Publisert kopi: https://raw.githubusercontent.com/wiki/Puzzlepart/prosjektportalen365/setup-ai/Setup-PPAssistant.ps1

  Prosjektportalen Assistenten driftes av Prosjektportalen-teamet. Du tar med deg egne Azure AI Foundry-
  modeller (BYO) og egen Key Vault (eksisterende eller ny). Skriptet:
    1. validerer Foundry-endepunktet og tester chat-deploymenten (ett lite kall)
    2. finner tenant-id fra hub-URL-en (via <navn>.onmicrosoft.com - aldri e-postdomenet)
    3. gir admin-consent for «Prosjektportalen Assistent» (aapner nettleseren ved behov). Samme godkjenning
       dekker API-appens SharePoint-tilgang og Graph-tillatelsen Tasks.Read (Planner-oppgaver i prosjektet);
       mangler Tasks.Read-grantet hos en tidligere onboardet tenant, ber skriptet om consent paa nytt
    4. skriver secretene apiKey/apiBase/modelName (+ *Images) til Key Vault - kun ved endring
    5. gir assistent-appen rollen Key Vault Secrets User paa vaulten
    6. rapporterer SharePoint-tilgangen. «Sett som prosjektlogo» krever AllSites.FullControl, som
       IKKE deles ut som standard - bruk -GrantSharePointFullControl om dere vil ha funksjonen.
       Det er det eneste delegerte scopet som gir ManageWeb; AllSites.Manage dekker bare lister.
    7. skriver ut AssistantConfig-JSON du limer inn i «Globale innstillinger», og informasjonen
       Prosjektportalen-teamet trenger for aa registrere tenanten din.

  Skriptet oppretter IKKE Foundry-ressurser/deployments og skriver IKKE til SharePoint.
  Trygt aa kjoere flere ganger (idempotent). Skriver aldri ut noekler.

.PARAMETER HubUrl
  URL til portefoeljeomraadet (hub-siten) i Prosjektportalen, f.eks. https://kontoso.sharepoint.com/sites/pp365
.PARAMETER KeyVaultName
  Navn paa Key Vault (eksisterende eller ny). Standard: pp365-<tenantnavn>-kv. Opprettes automatisk hvis den
  mangler (i -ResourceGroupName, standard rg-prosjektportalen, som ogsaa opprettes ved behov). Bruk -NoCreate for aa
  nekte opprettelse.
.PARAMETER ChatApiBase
  Ressurs-roten til Azure AI Foundry/OpenAI, f.eks. https://<ressurs>.services.ai.azure.com (UTEN /openai/v1).
.PARAMETER ChatApiKey
  API-noekkel (SecureString). Bruk: (Read-Host -AsSecureString "Chat-noekkel")
.PARAMETER ChatDeployment
  Deployment-navn for chatmodellen (gpt-5-familien anbefales; navnet maa inneholde «gpt-5» for filvedlegg).
.PARAMETER ImagesApiBase
  Valgfritt: ressurs-rot for bildemodellen (gpt-image). Alle tre Images-parametre maa gis sammen.

.EXAMPLE
  ./Setup-PPAssistant.ps1 -HubUrl https://kontoso.sharepoint.com/sites/pp365 -KeyVaultName kv-kontoso-pp365 `
    -ChatApiBase https://kontoso-ai.services.ai.azure.com -ChatApiKey (Read-Host -AsSecureString "Chat-noekkel") `
    -ChatDeployment gpt-5.6 -ImagesApiBase https://kontoso-img.services.ai.azure.com `
    -ImagesApiKey (Read-Host -AsSecureString "Bilde-noekkel") -ImagesDeployment gpt-image-1.5 -CustomerName "Kontoso AS"

.EXAMPLE
  ./Setup-PPAssistant.ps1 -HubUrl ... -ResourceGroupName rg-pp365 -Location swedencentral ... -WhatIf   # oppretter vault + RG ved behov
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [Parameter(Mandatory)] [ValidatePattern('^https://[^/]+\.sharepoint\.com/sites/[^/?#]+/?$')] [string] $HubUrl,
  [ValidatePattern('^[A-Za-z][A-Za-z0-9-]{1,22}[A-Za-z0-9]$')] [string] $KeyVaultName,   # default: pp365-<tenant>-kv
  [string] $ResourceGroupName = 'rg-prosjektportalen',
  [string] $Location = 'norwayeast',
  [switch] $NoCreate,                      # ikke opprett vault/ressursgruppe som mangler
  [string] $SubscriptionId,

  [Parameter(Mandatory)] [string] $ChatApiBase,
  [Parameter(Mandatory)] [securestring] $ChatApiKey,
  [Parameter(Mandatory)] [string] $ChatDeployment,

  [string] $ImagesApiBase,
  [securestring] $ImagesApiKey,
  [string] $ImagesDeployment,

  [string] $TenantId,
  [string] $CustomerName,
  [switch] $SkipConsent,
  [switch] $ForceConsent,
  # AllSites.FullControl er OPT-IN. Uten denne bryteren gir skriptet ingen SharePoint-tilgang
  # utover det consenten allerede dekker, og «sett som prosjektlogo» er utilgjengelig. Se
  # SIKKERHETSGJENNOMGANG.md F4: FullControl er det eneste delegerte scopet som gir ManageWeb,
  # og det er for bredt til aa dele ut som standard for én funksjon.
  [switch] $GrantSharePointFullControl,
  # Utgaatt: aa hoppe over er naa standard. Beholdt slik at eksisterende onboarding-skript ikke
  # feiler paa en ukjent parameter. Settes den, vinner den over -GrantSharePointFullControl.
  [Alias('SkipSharePointManage')]
  [switch] $SkipSharePointFullControl,
  [switch] $SkipModelTest
)

$ErrorActionPreference = 'Stop'

# --- Konstanter (Prosjektportalen-teamets apper) ---
$AssistantAppId  = 'b999a3f6-a817-41f9-a2ec-f695f59151f5'   # «Prosjektportalen Assistent» (klient)
$ApiAppId        = '1bf9aa43-3416-493d-8709-b222cf5ac32a'   # «Prosjektportalen Assistent API»
$ApiScope        = "api://$ApiAppId/Assistant.Access"
$ConsentRedirect = 'https://pp365-ai-d2dge4fqc2bhbba9.norwayeast-01.azurewebsites.net/consent-done'
$SharePointAppId = '00000003-0000-0ff1-ce00-000000000000'
$GraphAppId      = '00000003-0000-0000-c000-000000000000'   # Microsoft Graph (Tasks.Read for Planner-oppgaver)
$HandoffMail     = 'setup@prosjektportalen.no'
$Graph           = 'https://graph.microsoft.com/v1.0'

function Write-Step([string] $Text) { Write-Host "`n== $Text" -ForegroundColor Cyan }
function Write-Ok([string] $Text)   { Write-Host "   $Text" -ForegroundColor Green }
function Write-Info([string] $Text) { Write-Host "   $Text" }

function Test-PPPrerequisites {
  Write-Step 'Forutsetninger'
  $hasImages = [bool]$ImagesApiBase -or [bool]$ImagesApiKey -or [bool]$ImagesDeployment
  if ($hasImages -and -not ($ImagesApiBase -and $ImagesApiKey -and $ImagesDeployment)) {
    throw 'Bildemodell: -ImagesApiBase, -ImagesApiKey og -ImagesDeployment maa gis sammen (eller ingen av dem).'
  }
  $missing = @('Az.Accounts', 'Az.KeyVault', 'Az.Resources') | Where-Object { -not (Get-Module -ListAvailable -Name $_) }
  if ($missing) {
    throw "Mangler PowerShell-moduler: $($missing -join ', '). Installer med: Install-Module $($missing -join ', ') -Scope CurrentUser"
  }
  Write-Ok 'Parametre OK, Az-moduler installert'
  return $hasImages
}

function Import-PPAzModules {
  # Lastes foerst naar Azure trengs, slik at parameterfeil rapporteres foer tunge moduler.
  try {
    Import-Module Az.Accounts, Az.KeyVault, Az.Resources -ErrorAction Stop -WarningAction SilentlyContinue
  } catch {
    throw "Klarte ikke aa laste Az-modulene ($($_.Exception.Message)). Proev en ny pwsh-sesjon, eller oppdater: Update-Module Az.Accounts, Az.KeyVault, Az.Resources -Force"
  }

  # `Import-Module -ErrorAction Stop` fanger ikke alt. Er en modul installert, men har en
  # oedelagt avhengighet, kommer feilen som en ikke-terminerende assembly-lastefeil - og
  # skriptet ville ellers fortsatt helt til en forvirrende «Get-AzContext finnes ikke».
  foreach ($c in 'Get-AzContext', 'Get-AzADServicePrincipal', 'Invoke-AzRestMethod', 'Get-AzKeyVault') {
    if (-not (Get-Command $c -ErrorAction SilentlyContinue)) {
      throw "Az-modulene ser installerte ut, men $c finnes ikke - installasjonen er sannsynligvis oedelagt. Proev: Install-Module Az.Accounts, Az.KeyVault, Az.Resources -Force -Scope CurrentUser"
    }
  }
}

function Assert-PPApiBase([string] $Value, [string] $Name) {
  $uri = $null
  if (-not [Uri]::TryCreate($Value, [UriKind]::Absolute, [ref]$uri) -or $uri.Scheme -ne 'https') {
    throw "$Name maa vaere en https-URL."
  }
  if ($Value -match '/openai|/deployments|api-version' -or ($uri.AbsolutePath -notin @('', '/')) -or $uri.Query) {
    throw "$Name skal vaere ressurs-roten, f.eks. https://<ressurs>.services.ai.azure.com (uten /openai/v1, deployments eller api-version). Fikk: $Value"
  }
  if ($uri.Host -notmatch '\.(services\.ai\.azure\.com|openai\.azure\.com|cognitiveservices\.azure\.com)$') {
    Write-Warning "$Name har uvanlig host '$($uri.Host)' - forventet *.services.ai.azure.com / *.openai.azure.com."
  }
  return $Value.TrimEnd('/')
}

function Test-PPChatDeployment([string] $Base, [securestring] $Key, [string] $Deployment) {
  Write-Step 'Tester chat-deployment (ett lite kall)'
  $plain = [System.Net.NetworkCredential]::new('', $Key).Password
  try {
    $body = @{ model = $Deployment; messages = @(@{ role = 'user'; content = 'ping' }); max_completion_tokens = 5 } | ConvertTo-Json -Depth 4
    Invoke-RestMethod -Method Post -Uri "$Base/openai/v1/chat/completions" -Headers @{ 'api-key' = $plain } -ContentType 'application/json' -Body $body | Out-Null
    Write-Ok "Deployment '$Deployment' svarer paa $Base"
  } catch {
    $status = $_.Exception.Response.StatusCode.value__
    $hint = switch ($status) { 401 { 'feil API-noekkel' } 404 { 'feil deployment-navn eller ressurs-rot' } default { $_.Exception.Message } }
    throw "Chat-deploymenten svarte ikke ($status): $hint"
  } finally { $plain = $null }
}

function Resolve-PPTenantId([string] $Url) {
  Write-Step 'Finner tenant'
  $hubHost = ([Uri]$Url).Host
  if ($hubHost -like '*-admin.sharepoint.com') { throw 'Bruk hub-sitens URL, ikke admin-senteret.' }
  $tenantName = $hubHost -replace '\.sharepoint\.com$', ''
  if ($TenantId) { Write-Info "Bruker oppgitt -TenantId $TenantId"; return @{ Id = $TenantId; Name = $tenantName } }
  $cfg = Invoke-RestMethod "https://login.microsoftonline.com/$tenantName.onmicrosoft.com/v2.0/.well-known/openid-configuration"
  $id = ($cfg.issuer -split '/')[3]
  Write-Ok "$tenantName.onmicrosoft.com -> $id"
  return @{ Id = $id; Name = $tenantName }
}

function Connect-PPAzure([string] $Tenant) {
  Write-Step 'Logger inn i Azure'
  # Innlogging skal skje ogsaa under -WhatIf. `Connect-AzAccount` støtter selv ShouldProcess,
  # saa uten dette ble innloggingen bare simulert - og skriptet leste videre paa en gammel
  # kontekst mot en annen tenant og avbrøt. AA logge inn endrer ingenting i tenanten; det er
  # forutsetningen for i det hele tatt aa kunne lese status. Vi nuller preferansen i funksjonens
  # eget scope framfor aa sende -WhatIf:$false, som ville feilet om cmdleten manglet parameteren.
  $WhatIfPreference = $false
  $ctx = Get-AzContext -ErrorAction SilentlyContinue
  if (-not $ctx -or $ctx.Tenant.Id -ne $Tenant -or ($SubscriptionId -and $ctx.Subscription.Id -ne $SubscriptionId)) {
    $p = @{ Tenant = $Tenant }; if ($SubscriptionId) { $p.Subscription = $SubscriptionId }
    Connect-AzAccount @p | Out-Null
    $ctx = Get-AzContext
  }
  if ($ctx.Tenant.Id -ne $Tenant) { throw "Innlogget i tenant $($ctx.Tenant.Id), men hub-siten tilhoerer $Tenant. Avbryter." }
  Write-Ok "Tenant $($ctx.Tenant.Id), abonnement '$($ctx.Subscription.Name)'"
}

function Invoke-PPGraph([string] $Method, [string] $Uri, $Body) {
  # Samme grunn som i Connect-PPAzure: alle skrivende kall er allerede gated av ShouldProcess
  # hos kalleren, saa det eneste som når hit under -WhatIf er GET-ene statusrapporten bygger
  # på. Uten dette ville -WhatIf ikke fått lest noe, og rapporten meldt «MANGLER» paa alt.
  $WhatIfPreference = $false
  $p = @{ Method = $Method; Uri = $Uri }
  if ($Body) { $p.Payload = ($Body | ConvertTo-Json -Depth 5) }
  $r = Invoke-AzRestMethod @p
  if ($r.StatusCode -ge 400) { throw "Graph $Method $Uri -> $($r.StatusCode): $($r.Content)" }
  if ($r.Content) { return $r.Content | ConvertFrom-Json }
}

function Get-PPGrants([string] $ClientSpId) {
  (Invoke-PPGraph GET "$Graph/oauth2PermissionGrants?`$filter=clientId eq '$ClientSpId' and consentType eq 'AllPrincipals'").value
}

function Request-PPAdminConsent([string] $Tenant) {
  Write-Step 'Admin-consent'
  $assistantSp = Get-AzADServicePrincipal -ApplicationId $AssistantAppId -ErrorAction SilentlyContinue
  $apiSp       = Get-AzADServicePrincipal -ApplicationId $ApiAppId -ErrorAction SilentlyContinue
  $spSp        = Get-AzADServicePrincipal -ApplicationId $SharePointAppId
  $graphSp     = Get-AzADServicePrincipal -ApplicationId $GraphAppId

  # Tre grants maa finnes: klient -> API (Assistant.Access), API -> SharePoint (OBO) og
  # API -> Graph med Tasks.Read (Planner-oppgaver, lagt til 2026-09-09). Det siste mangler hos
  # tenanter som ble onboardet foer det, og fanges her saa de faar re-consent i stedet for «alt ok».
  $ok = $false
  if ($assistantSp -and $apiSp) {
    $clientGrants = Get-PPGrants $assistantSp.Id
    $apiGrants    = Get-PPGrants $apiSp.Id
    $hasScope = $clientGrants | Where-Object { $_.resourceId -eq $apiSp.Id -and ($_.scope -split ' ') -contains 'Assistant.Access' }
    $hasObo   = $apiGrants    | Where-Object { $_.resourceId -eq $spSp.Id }
    $hasGraph = $apiGrants    | Where-Object { $_.resourceId -eq $graphSp.Id -and ($_.scope -split ' ') -contains 'Tasks.Read' }
    $ok = [bool]$hasScope -and [bool]$hasObo -and [bool]$hasGraph
    if ($hasScope -and $hasObo -and -not $hasGraph) { Write-Info 'Consent finnes, men mangler Graph Tasks.Read (Planner-oppgaver) - ber om godkjenning paa nytt.' }
  }

  if ($ok -and -not $ForceConsent) { Write-Ok 'Consent finnes allerede for begge apper (inkl. Tasks.Read)'; return $assistantSp }

  $url = "https://login.microsoftonline.com/$Tenant/adminconsent?client_id=$AssistantAppId&redirect_uri=$ConsentRedirect"
  Write-Info 'Godkjenn som administrator i nettleseren. Etter godkjenning vises en bekreftelsesside:'
  Write-Host "   $url" -ForegroundColor Yellow
  if (-not $PSCmdlet.ShouldProcess($Tenant, 'Aapne admin-consent i nettleser og vente paa godkjenning')) { return $assistantSp }
  Start-Process $url

  $deadline = (Get-Date).AddMinutes(5)
  do {
    Start-Sleep 5
    $assistantSp = Get-AzADServicePrincipal -ApplicationId $AssistantAppId -ErrorAction SilentlyContinue
    $apiSp       = Get-AzADServicePrincipal -ApplicationId $ApiAppId -ErrorAction SilentlyContinue
    if ($assistantSp -and $apiSp) {
      $apiGrants = Get-PPGrants $apiSp.Id
      $hasScope = Get-PPGrants $assistantSp.Id | Where-Object { $_.resourceId -eq $apiSp.Id -and ($_.scope -split ' ') -contains 'Assistant.Access' }
      $hasObo   = $apiGrants | Where-Object { $_.resourceId -eq $spSp.Id }
      $hasGraph = $apiGrants | Where-Object { $_.resourceId -eq $graphSp.Id -and ($_.scope -split ' ') -contains 'Tasks.Read' }
      if ($hasScope -and $hasObo -and $hasGraph) { Write-Ok 'Consent registrert'; return $assistantSp }
    }
    Write-Host '   venter paa consent ...'
  } while ((Get-Date) -lt $deadline)
  throw 'Fikk ikke bekreftet consent innen 5 minutter. Kjoer skriptet igjen naar godkjenningen er gjort.'
}

function Set-PPKeyVault {
  Write-Step "Key Vault '$script:VaultName'"
  $vault = Get-AzKeyVault -VaultName $script:VaultName -ErrorAction SilentlyContinue
  if (-not $vault) {
    if ($NoCreate) { throw "Key Vault '$script:VaultName' finnes ikke, og -NoCreate er angitt." }
    if (Get-AzKeyVault -VaultName $script:VaultName -Location $Location -InRemovedState -ErrorAction SilentlyContinue) {
      throw "Navnet '$script:VaultName' er opptatt av en slettet (soft-deleted) vault. Gjenopprett den eller velg et annet navn med -KeyVaultName."
    }
    if (-not (Get-AzResourceGroup -Name $ResourceGroupName -ErrorAction SilentlyContinue)) {
      if ($PSCmdlet.ShouldProcess($ResourceGroupName, "Opprette ressursgruppe i $Location")) {
        New-AzResourceGroup -Name $ResourceGroupName -Location $Location | Out-Null
        Write-Ok "Ressursgruppe '$ResourceGroupName' opprettet"
      }
    }
    if ($PSCmdlet.ShouldProcess($script:VaultName, "Opprette Key Vault (RBAC) i $ResourceGroupName/$Location")) {
      try {
        # Az.KeyVault >= 6 bruker RBAC som standard og har fjernet -EnableRbacAuthorization; eldre versjoner trenger flagget.
        $kvParams = @{ Name = $script:VaultName; ResourceGroupName = $ResourceGroupName; Location = $Location; Sku = 'Standard' }
        if ((Get-Command New-AzKeyVault).Parameters.ContainsKey('EnableRbacAuthorization')) { $kvParams.EnableRbacAuthorization = $true }
        $vault = New-AzKeyVault @kvParams
      } catch {
        if ($_.Exception.Message -match 'VaultAlreadyExists|already in use|is already taken') {
          throw "Key Vault-navnet '$script:VaultName' er opptatt (navn er globalt unike i Azure). Velg et annet med -KeyVaultName - og oppgi det til Prosjektportalen-teamet."
        }
        throw
      }
      Write-Ok 'Opprettet'
    } else { return $null }
  } else { Write-Ok "Finnes (RBAC: $($vault.EnableRbacAuthorization))" }
  if ($vault.NetworkAcls.DefaultAction -eq 'Deny') {
    Write-Warning 'Vaulten har nettverksbegrensning (Deny). Prosjektportalen-teamets tjeneste maa kunne naa den - kontakt setup@prosjektportalen.no om hvitelisting.'
  }
  return $vault
}

function Grant-PPSelfSecretsOfficer($Vault) {
  # RBAC-vaults gir INGEN dataplan-tilgang som standard - heller ikke til den som opprettet den.
  if (-not $Vault.EnableRbacAuthorization) { return }
  $ctx = Get-AzContext
  $me = $null
  try {
    $me = if ($ctx.Account.Type -eq 'User') { (Get-AzADUser -SignedIn -ErrorAction Stop).Id }
          else { (Get-AzADServicePrincipal -ApplicationId $ctx.Account.Id -ErrorAction Stop).Id }
  } catch { Write-Warning "Fant ikke egen identitet ($($_.Exception.Message)) - hopper over selvtildeling."; return }
  if (-not $me) { return }
  $has = Get-AzRoleAssignment -ObjectId $me -Scope $Vault.ResourceId -RoleDefinitionName 'Key Vault Secrets Officer' -ErrorAction SilentlyContinue
  if ($has) { return }
  if ($PSCmdlet.ShouldProcess($Vault.VaultName, 'Tildele Key Vault Secrets Officer til deg selv (for aa skrive secrets)')) {
    try {
      New-AzRoleAssignment -ObjectId $me -Scope $Vault.ResourceId -RoleDefinitionName 'Key Vault Secrets Officer' | Out-Null
      Write-Ok 'Key Vault Secrets Officer: tildelt deg selv (RBAC-propagering kan ta noen minutter - skriptet venter)'
      $script:SelfRoleJustAssigned = $true
    } catch {
      Write-Warning "Kunne ikke tildele deg selv Key Vault Secrets Officer ($($_.Exception.Message)). Krever Owner/User Access Administrator paa vaulten."
    }
  }
}

function Set-PPSecret($Vault, [string] $Name, [string] $Value) {
  $current = Get-AzKeyVaultSecret -VaultName $Vault.VaultName -Name $Name -AsPlainText -ErrorAction SilentlyContinue
  if ($current -eq $Value) { Write-Info "$Name : uendret"; return }
  if (-not $PSCmdlet.ShouldProcess("$($Vault.VaultName)/$Name", 'Skrive secret')) { return }
  $attempt = 0
  while ($true) {
    try {
      Set-AzKeyVaultSecret -VaultName $Vault.VaultName -Name $Name -SecretValue (ConvertTo-SecureString $Value -AsPlainText -Force) | Out-Null
      Write-Ok "$Name : $(if ($null -eq $current) { 'opprettet' } else { 'oppdatert' })"
      return
    } catch {
      $isForbidden = $_.Exception.Message -match 'Forbidden|403'
      if ($isForbidden -and $attempt -lt 8) {
        $attempt++
        if ($attempt -eq 1) { Write-Info 'Venter paa at Key Vault-rollen skal propagere ...' }
        Start-Sleep -Seconds 15
        continue
      }
      if ($isForbidden) { throw "Ingen skrivetilgang til vaulten etter venting. Gi deg selv rollen 'Key Vault Secrets Officer' paa '$($Vault.VaultName)' og kjoer igjen." }
      throw
    }
  }
}

function Set-PPKeyVaultSecrets($Vault, [bool] $HasImages) {
  Write-Step 'Secrets'
  Grant-PPSelfSecretsOfficer $Vault
  Set-PPSecret $Vault 'apiBase'   $script:ChatBase
  Set-PPSecret $Vault 'apiKey'    ([System.Net.NetworkCredential]::new('', $ChatApiKey).Password)
  Set-PPSecret $Vault 'modelName' $ChatDeployment
  if ($HasImages) {
    Set-PPSecret $Vault 'apiBaseImages'   $script:ImagesBase
    Set-PPSecret $Vault 'apiKeyImages'    ([System.Net.NetworkCredential]::new('', $ImagesApiKey).Password)
    Set-PPSecret $Vault 'modelNameImages' $ImagesDeployment
  } else {
    Write-Warning 'Ingen bildemodell oppgitt - logo-generering vil rapportere ai_configuration_incomplete. Kjoer igjen med -Images* for aa aktivere.'
  }
  if (Get-AzKeyVaultSecret -VaultName $Vault.VaultName -Name 'apiVersion' -ErrorAction SilentlyContinue) {
    Write-Info 'apiVersion/apiVersionImages er ikke lenger i bruk (kan slettes).'
  }
}

function Grant-PPKeyVaultAccess($Vault, $AssistantSp) {
  Write-Step 'Tilgang for «Prosjektportalen Assistent» til vaulten'
  if (-not $AssistantSp) { throw 'Assistent-appen finnes ikke i tenanten ennaa (consent mangler). Kjoer uten -SkipConsent.' }
  if ($Vault.EnableRbacAuthorization) {
    $existing = Get-AzRoleAssignment -ObjectId $AssistantSp.Id -Scope $Vault.ResourceId -RoleDefinitionName 'Key Vault Secrets User' -ErrorAction SilentlyContinue
    if ($existing) { Write-Ok 'Key Vault Secrets User: finnes'; return }
    if ($PSCmdlet.ShouldProcess($Vault.VaultName, 'Tildele Key Vault Secrets User til assistent-appen')) {
      New-AzRoleAssignment -ObjectId $AssistantSp.Id -Scope $Vault.ResourceId -RoleDefinitionName 'Key Vault Secrets User' | Out-Null
      Write-Ok 'Key Vault Secrets User: tildelt (kan ta opptil ~10 min foer den virker)'
    }
  } else {
    if ($PSCmdlet.ShouldProcess($Vault.VaultName, 'Sette access policy get,list for assistent-appen')) {
      Set-AzKeyVaultAccessPolicy -VaultName $Vault.VaultName -ObjectId $AssistantSp.Id -PermissionsToSecrets get, list | Out-Null
      Write-Ok 'Access policy (get, list): satt'
    }
  }
}

# «Sett som prosjektlogo» skriver SiteLogoUrl via `web.update()`. Det er en WEB-egenskap, ikke en
# liste, og krever ManageWeb. Av de delegerte SharePoint-scopene er det bare AllSites.FullControl
# som gir ManageWeb: AllSites.Manage dekker ifoelge SharePoint selv «document libraries and lists».
# Verifisert 2026-09-14 i puzzlepart - med Write + Manage gir `web.update()` 403 E_ACCESSDENIED.
#
# Det betyr at nedgraderingen SIKKERHETSGJENNOMGANG.md F4 foreslaar ikke er gratis: den koster
# logo-funksjonen. Vi ber derfor fortsatt om FullControl, og avveiningen ligger som en aapen
# beslutning i F4. Nedgrader ikke dette til Manage uten aa fjerne funksjonen samtidig.
function Grant-PPSharePointFullControl($AssistantSp) {
  Write-Step 'Valgfritt: AllSites.FullControl (for «sett som prosjektlogo»)'
  if (-not $AssistantSp) { Write-Warning 'Hopper over - assistent-appen finnes ikke ennaa.'; return }
  try {
    $spSp = Get-AzADServicePrincipal -ApplicationId $SharePointAppId
    $grant = Get-PPGrants $AssistantSp.Id | Where-Object { $_.resourceId -eq $spSp.Id } | Select-Object -First 1
    # @(...) rundt HELE if-en. Uten den enumereres output-stroemmen ved tilordning, og en
    # ettelements liste kollapser til en String - da blir `+` strengkonkatenering framfor
    # array-append. Det skrev 'AllSites.WriteAllSites.FullControl' til en tenant.
    $existing = @(if ($grant) { ($grant.scope -split ' ') | Where-Object { $_ } })

    if ($existing -contains 'AllSites.FullControl') { Write-Ok 'AllSites.FullControl: finnes'; return }
    if (-not $PSCmdlet.ShouldProcess($AssistantSp.DisplayName, 'Gi AllSites.FullControl (AllPrincipals)')) { return }

    if ($grant) {
      # @(...) rundt lista: uten den ville ETT element blitt pakket ut til en skalar streng, og
      # `+` blitt strengkonkatenering framfor array-append - det skrev en gang den ugyldige
      # scopen 'AllSites.WriteAllSites.Manage' til en tenant.
      $want = @($existing + 'AllSites.FullControl') | Where-Object { $_ } | Select-Object -Unique
      # Valider mot scopene SharePoint faktisk publiserer. En ren formsjekk fanger ikke en
      # sammenskrevet verdi som 'AllSites.WriteAllSites.FullControl', for den er ETT element.
      $published = (Invoke-PPGraph GET "$Graph/servicePrincipals/$($spSp.Id)?`$select=oauth2PermissionScopes").oauth2PermissionScopes.value
      $unknown = @($want | Where-Object { $_ -notin $published })
      if ($unknown.Count -gt 0) {
        throw "Ukjent SharePoint-scope: $($unknown -join ', '). Avbryter uten aa endre noe."
      }
      $scopes = $want -join ' '
      Invoke-PPGraph PATCH "$Graph/oauth2PermissionGrants/$($grant.id)" @{ scope = $scopes } | Out-Null
    } else {
      Invoke-PPGraph POST "$Graph/oauth2PermissionGrants" @{ clientId = $AssistantSp.Id; consentType = 'AllPrincipals'; resourceId = $spSp.Id; scope = 'AllSites.FullControl' } | Out-Null
    }
    Write-Ok 'AllSites.FullControl: gitt'
  } catch {
    Write-Warning "Kunne ikke gi AllSites.FullControl automatisk ($($_.Exception.Message)). Uten den virker alt unntatt «sett som prosjektlogo». Kan gjoeres senere av en Global Administrator."
  }
}

# Standardveien: rapporter hva appen har, endre ingenting. «Sett som prosjektlogo» krever
# AllSites.FullControl, og den deles bare ut naar noen ber om det med -GrantSharePointFullControl.
function Show-PPSharePointScopeStatus($AssistantSp) {
  Write-Step 'SharePoint-tilgang for «sett som prosjektlogo»'
  if (-not $AssistantSp) { return }
  try {
    $spSp = Get-AzADServicePrincipal -ApplicationId $SharePointAppId
    $grant = Get-PPGrants $AssistantSp.Id | Where-Object { $_.resourceId -eq $spSp.Id } | Select-Object -First 1
    # @(...) rundt HELE if-en. Uten den enumereres output-stroemmen ved tilordning, og en
    # ettelements liste kollapser til en String - da blir `+` strengkonkatenering framfor
    # array-append. Det skrev 'AllSites.WriteAllSites.FullControl' til en tenant.
    $existing = @(if ($grant) { ($grant.scope -split ' ') | Where-Object { $_ } })
    Write-Info "Naavaerende scope: $(if ($existing) { $existing -join ' ' } else { '(ingen)' })"
    if ($existing -contains 'AllSites.FullControl') {
      Write-Ok '«Sett som prosjektlogo» er tilgjengelig.'
      return
    }
  } catch {
    Write-Info "Kunne ikke lese naavaerende scope ($($_.Exception.Message))."
  }
  Write-Info '«Sett som prosjektlogo» er ikke aktivert. Alt annet i assistenten virker.'
  Write-Info 'Vil du ha den: kjoer paa nytt med -GrantSharePointFullControl. Merk at FullControl er'
  Write-Info 'tenant-bredt og gjelder som den innloggede brukeren - se SIKKERHETSGJENNOMGANG.md F4.'
}

function Write-PPResult($Tenant, [string] $TenantName, $Vault, [bool] $HasImages, $AssistantSp) {
  $name = if ($CustomerName) { $CustomerName } else { $TenantName }
  $config = [ordered]@{ TenantId = $Tenant; ApiScope = $ApiScope } | ConvertTo-Json

  Write-Step 'Lim inn i Prosjektportalen -> Globale innstillinger -> «Konfigurasjonsoppsett for assistenten»'
  Write-Host $config -ForegroundColor Yellow
  Write-Info 'Har du allerede andre noekler der (PortfolioAccessGroups, PortfolioOperationsEnabled), behold dem og legg til TenantId og ApiScope.'
  Write-Info 'Sett deretter «Ta i bruk Prosjektportalen assistenten» (UseAssistant) til 1.'

  Write-Step "Send til Prosjektportalen-teamet: $HandoffMail  (emne: Assistent: $name)"
  $handoff = @"
Virksomhet:        $name
Tenant-id:         $Tenant
Tenant:            $TenantName.onmicrosoft.com
Hub-URL:           $($HubUrl.TrimEnd('/'))
Key Vault:         $($Vault.VaultName)
Bildemodell:       $(if ($HasImages) { 'ja' } else { 'nei' })
Consent gitt:      $(if ($AssistantSp) { 'ja' } else { 'nei/ukjent' })
Tidspunkt:         $(Get-Date -Format 'yyyy-MM-dd HH:mm')
"@
  Write-Host $handoff -ForegroundColor Yellow
  Write-Info 'Assistenten svarer «tenant_not_onboarded» til Prosjektportalen-teamet har registrert tenanten. Du faar bekreftelse paa e-post.'
}

# ---------------- Kjoering ----------------
$hasImages = Test-PPPrerequisites
$script:ChatBase   = Assert-PPApiBase $ChatApiBase 'ChatApiBase'
$script:ImagesBase = if ($hasImages) { Assert-PPApiBase $ImagesApiBase 'ImagesApiBase' } else { $null }
if ($ChatDeployment -notmatch 'gpt-5') { Write-Warning "Chat-deployment '$ChatDeployment' inneholder ikke «gpt-5» - filvedlegg (PDF) i assistenten blir utilgjengelig." }
if (-not $SkipModelTest) { Test-PPChatDeployment $script:ChatBase $ChatApiKey $ChatDeployment }

$tenant = Resolve-PPTenantId $HubUrl
$script:VaultName = if ($KeyVaultName) { $KeyVaultName } else {
  # Globalt unikt, 3-24 tegn, bokstaver/tall/bindestrek: pp365-<tenant>-kv (tenantnavn kuttes ved behov)
  $t = ($tenant.Name -replace '[^A-Za-z0-9]', '').Substring(0, [Math]::Min(($tenant.Name -replace '[^A-Za-z0-9]', '').Length, 15))
  "pp365-$t-kv"
}
Write-Info "Key Vault-navn: $script:VaultName (ressursgruppe: $ResourceGroupName, region: $Location)"
Import-PPAzModules
Connect-PPAzure $tenant.Id

$assistantSp = if ($SkipConsent) { Get-AzADServicePrincipal -ApplicationId $AssistantAppId -ErrorAction SilentlyContinue } else { Request-PPAdminConsent $tenant.Id }
$vault = Set-PPKeyVault
if ($vault) {
  Set-PPKeyVaultSecrets $vault $hasImages
  Grant-PPKeyVaultAccess $vault $assistantSp
}
if ($GrantSharePointFullControl -and -not $SkipSharePointFullControl) {
  Grant-PPSharePointFullControl $assistantSp
} else {
  Show-PPSharePointScopeStatus $assistantSp
}
Write-PPResult $tenant.Id $tenant.Name ($vault ?? @{ VaultName = $script:VaultName }) $hasImages $assistantSp
