#Requires -Version 7.0
<#
.SYNOPSIS
  Oppdaterer admin-consent og SharePoint-tilgangen for en tenant som ALLEREDE er onboardet
  paa Prosjektportalen Assistenten.

.DESCRIPTION
  Kilde: https://github.com/Puzzlepart/prosjektportalen365-assistent (scripts/Update-PPAssistantConsent.ps1). Versjon 1.0.

  Bruk dette skriptet naar du allerede har kjoert Setup-PPAssistant.ps1 en gang, og bare trenger
  aa oppdatere godkjenningene. Det roerer IKKE Key Vault, secrets, AssistantConfig eller
  SharePoint-innhold - kun consent og tilgangsomfang.

  To ting kan trenge en ny runde:

    1. Admin-consent. Godkjenningen dekker tre ting: klientappen -> API-et (Assistant.Access),
       API-et -> SharePoint (on-behalf-of) og API-et -> Graph Tasks.Read (Planner-oppgaver i
       prosjektet, lagt til 2026-09-09). Tenanter som ble onboardet foer den datoen mangler den
       siste, og faar «consent_required» paa Planner-oppgaver til de godkjenner paa nytt.

    2. SharePoint-scopet. Som standard RAPPORTERER skriptet bare hvilket scope appen har.
       «Sett som prosjektlogo» krever ManageWeb, som bare AllSites.FullControl gir, og det deles
       ikke ut automatisk. Vil dere ha funksjonen: -GrantSharePointFullControl. Vil dere bli kvitt
       den: -RemoveSharePointFullControl.

  Trygt aa kjoere flere ganger (idempotent). Kjoerer du med -WhatIf ser du hva som ville blitt
  endret uten at noe skjer. Skriver aldri ut noekler eller hemmeligheter.

  Krever Az-modulene (Az.Accounts, Az.Resources) og en konto med Global Administrator eller
  Privileged Role Administrator i tenanten.

.PARAMETER HubUrl
  URL til portefoeljeomraadet (hub-siten), f.eks. https://kontoso.sharepoint.com/sites/pp365.
  Brukes kun til aa finne tenant-id.
.PARAMETER TenantId
  Oppgi tenant-id direkte i stedet for aa slaa den opp fra hub-URL-en.
.PARAMETER SubscriptionId
  Valgfritt abonnement aa logge inn mot.
.PARAMETER SkipConsent
  Hopp over consent-runden; oppdater kun SharePoint-scopet.
.PARAMETER SkipSharePointScope
  Hopp over SharePoint-scopet; kjoer kun consent-runden.
.PARAMETER ForceConsent
  Aapne consent-siden selv om alle tre grantene allerede finnes.
.PARAMETER GrantSharePointFullControl
  Gi appen AllSites.FullControl, som slaar paa «sett som prosjektlogo». OPT-IN: uten denne endres
  ingen SharePoint-tilgang. FullControl er tenant-bredt og gjelder som den innloggede brukeren -
  les SIKKERHETSGJENNOMGANG.md F4 foer dere slaar den paa.
.PARAMETER RemoveSharePointFullControl
  Fjerner AllSites.FullControl igjen. «Sett som prosjektlogo» blir da utilgjengelig; alt annet
  virker som foer.

.EXAMPLE
  ./Update-PPAssistantConsent.ps1 -HubUrl https://kontoso.sharepoint.com/sites/pp365

.EXAMPLE
  ./Update-PPAssistantConsent.ps1 -HubUrl https://kontoso.sharepoint.com/sites/pp365 -WhatIf
  # viser hva som mangler og hva som ville blitt endret, uten aa endre noe

.EXAMPLE
  ./Update-PPAssistantConsent.ps1 -TenantId 00000000-1111-2222-3333-444444444444 -SkipConsent
  # viser kun status for SharePoint-scopet
#>
[CmdletBinding(SupportsShouldProcess)]
param(
  [ValidatePattern('^https://[^/]+\.sharepoint\.com/sites/[^/?#]+/?$')] [string] $HubUrl,
  [string] $TenantId,
  [string] $SubscriptionId,
  [switch] $SkipConsent,
  [switch] $SkipSharePointScope,
  [switch] $ForceConsent,
  # Opt-in. Uten denne endres ingen SharePoint-tilgang; scopet rapporteres bare.
  [switch] $GrantSharePointFullControl,
  # Fjerner AllSites.FullControl igjen. Nyttig for aa slaa av «sett som prosjektlogo» og bli
  # kvitt den bredeste tillatelsen hos en kunde som ikke bruker funksjonen.
  [switch] $RemoveSharePointFullControl
)

$ErrorActionPreference = 'Stop'

if (-not $HubUrl -and -not $TenantId) {
  throw 'Oppgi -HubUrl (anbefalt) eller -TenantId.'
}

# --- Konstanter. Maa vaere identiske med Setup-PPAssistant.ps1. ---
$AssistantAppId  = 'b999a3f6-a817-41f9-a2ec-f695f59151f5'   # «Prosjektportalen Assistent» (klient)
$ApiAppId        = '1bf9aa43-3416-493d-8709-b222cf5ac32a'   # «Prosjektportalen Assistent API»
$ConsentRedirect = 'https://pp365-ai-d2dge4fqc2bhbba9.norwayeast-01.azurewebsites.net/consent-done'
$SharePointAppId = '00000003-0000-0ff1-ce00-000000000000'
$GraphAppId      = '00000003-0000-0000-c000-000000000000'
$HandoffMail     = 'setup@prosjektportalen.no'
$Graph           = 'https://graph.microsoft.com/v1.0'

function Write-Step([string] $Text) { Write-Host "`n== $Text" -ForegroundColor Cyan }
function Write-Ok([string] $Text)   { Write-Host "   $Text" -ForegroundColor Green }
function Write-Info([string] $Text) { Write-Host "   $Text" }

function Import-PPAzModules {
  foreach ($m in 'Az.Accounts', 'Az.Resources') {
    if (-not (Get-Module -ListAvailable -Name $m)) {
      throw "Mangler PowerShell-modulen $m. Installer med: Install-Module $m -Scope CurrentUser"
    }
    try { Import-Module $m -ErrorAction Stop -WarningAction SilentlyContinue } catch {
      throw "Klarte ikke aa laste $m ($($_.Exception.Message)). Proev en ny pwsh-sesjon, eller: Update-Module $m -Force"
    }
  }

  # `Import-Module -ErrorAction Stop` fanger ikke alt. Er en modul installert, men har en
  # oedelagt avhengighet, kommer feilen som en ikke-terminerende assembly-lastefeil - og
  # skriptet ville ellers fortsatt helt til en forvirrende «Get-AzContext finnes ikke».
  foreach ($c in 'Get-AzContext', 'Get-AzADServicePrincipal', 'Invoke-AzRestMethod') {
    if (-not (Get-Command $c -ErrorAction SilentlyContinue)) {
      throw "Az-modulene ser installerte ut, men $c finnes ikke - installasjonen er sannsynligvis oedelagt. Proev: Install-Module Az.Accounts, Az.Resources -Force -Scope CurrentUser"
    }
  }
}

function Resolve-PPTenantId {
  if ($TenantId) { Write-Info "Bruker oppgitt -TenantId $TenantId"; return $TenantId }
  $hubHost = ([Uri] $HubUrl).Host
  if ($hubHost -like '*-admin.sharepoint.com') { throw 'Bruk hub-sitens URL, ikke admin-senteret.' }
  # Tenantnavnet fra SharePoint-hosten, aldri e-postdomenet: de er ofte forskjellige.
  $tenantName = $hubHost -replace '\.sharepoint\.com$', ''
  $cfg = Invoke-RestMethod "https://login.microsoftonline.com/$tenantName.onmicrosoft.com/v2.0/.well-known/openid-configuration"
  $id = ($cfg.issuer -split '/')[3]
  Write-Ok "$tenantName.onmicrosoft.com -> $id"
  return $id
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
  if ($ctx.Tenant.Id -ne $Tenant) {
    throw "Innlogget i tenant $($ctx.Tenant.Id), men hub-URL-en/-TenantId peker paa $Tenant. Logg ut med Disconnect-AzAccount og kjoer paa nytt, eller kontroller at -HubUrl hoerer til riktig tenant."
  }
  Write-Ok "Tenant $($ctx.Tenant.Id)"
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
  $filter = "clientId eq '$ClientSpId' and consentType eq 'AllPrincipals'"
  (Invoke-PPGraph GET "$Graph/oauth2PermissionGrants?`$filter=$filter").value
}

<#
  Leser de tre grantene consenten skal ha dekket, og returnerer status for hver.
  Skilles ut fra selve consent-runden slik at -WhatIf og sluttrapporten kan bruke samme sjekk.
#>
function Get-PPConsentState {
  $assistantSp = Get-AzADServicePrincipal -ApplicationId $AssistantAppId -ErrorAction SilentlyContinue
  $apiSp       = Get-AzADServicePrincipal -ApplicationId $ApiAppId -ErrorAction SilentlyContinue
  $spSp        = Get-AzADServicePrincipal -ApplicationId $SharePointAppId
  $graphSp     = Get-AzADServicePrincipal -ApplicationId $GraphAppId

  $state = [ordered]@{
    AssistantSp = $assistantSp
    ApiSp       = $apiSp
    SharePoint  = $spSp
    HasScope    = $false   # klient -> API (Assistant.Access)
    HasObo      = $false   # API -> SharePoint (on-behalf-of)
    HasGraph    = $false   # API -> Graph Tasks.Read (Planner)
  }

  if ($assistantSp -and $apiSp) {
    $apiGrants = Get-PPGrants $apiSp.Id
    $state.HasScope = [bool] (Get-PPGrants $assistantSp.Id | Where-Object { $_.resourceId -eq $apiSp.Id -and ($_.scope -split ' ') -contains 'Assistant.Access' })
    $state.HasObo   = [bool] ($apiGrants | Where-Object { $_.resourceId -eq $spSp.Id })
    $state.HasGraph = [bool] ($apiGrants | Where-Object { $_.resourceId -eq $graphSp.Id -and ($_.scope -split ' ') -contains 'Tasks.Read' })
  }

  return $state
}

function Show-PPConsentState($State) {
  $mark = { param($ok) if ($ok) { 'OK     ' } else { 'MANGLER' } }
  Write-Info "$(& $mark $State.HasScope)  Klientapp -> API (Assistant.Access)"
  Write-Info "$(& $mark $State.HasObo)  API -> SharePoint (on-behalf-of)"
  Write-Info "$(& $mark $State.HasGraph)  API -> Graph Tasks.Read (Planner-oppgaver)"
}

function Request-PPAdminConsent([string] $Tenant) {
  Write-Step 'Admin-consent'
  $state = Get-PPConsentState
  Show-PPConsentState $state

  if (-not $state.AssistantSp -or -not $state.ApiSp) {
    Write-Info 'Appene finnes ikke i tenanten ennaa - dette ser ut som en foerstegangs-onboarding.'
    Write-Info 'Kjoer Setup-PPAssistant.ps1 i stedet; det skriptet setter ogsaa opp Key Vault og secrets.'
  }

  $ok = $state.HasScope -and $state.HasObo -and $state.HasGraph
  if ($ok -and -not $ForceConsent) {
    Write-Ok 'Alle tre godkjenningene finnes - ingen ny consent noedvendig.'
    return $state
  }
  if (-not $state.HasGraph -and $state.HasScope -and $state.HasObo) {
    Write-Info 'Consent finnes, men mangler Graph Tasks.Read. Uten den svarer Planner-oppgaver «consent_required».'
  }

  $url = "https://login.microsoftonline.com/$Tenant/adminconsent?client_id=$AssistantAppId&redirect_uri=$ConsentRedirect"
  Write-Info 'Godkjenn som administrator i nettleseren. Etter godkjenning vises en bekreftelsesside:'
  Write-Host "   $url" -ForegroundColor Yellow
  if (-not $PSCmdlet.ShouldProcess($Tenant, 'Aapne admin-consent i nettleser og vente paa godkjenning')) { return $state }
  Start-Process $url

  $deadline = (Get-Date).AddMinutes(5)
  do {
    Start-Sleep 5
    $state = Get-PPConsentState
    if ($state.HasScope -and $state.HasObo -and $state.HasGraph) { Write-Ok 'Consent registrert'; return $state }
    Write-Host '   venter paa consent ...'
  } while ((Get-Date) -lt $deadline)

  throw 'Fikk ikke bekreftet consent innen 5 minutter. Kjoer skriptet igjen naar godkjenningen er gjort.'
}

<#
  Rapporterer hvilket SharePoint-scope appen har. Endrer ingenting.

  «Sett som prosjektlogo» skriver SiteLogoUrl, en WEB-egenskap, og krever ManageWeb. Av de
  delegerte SharePoint-scopene gir bare AllSites.FullControl det - AllSites.Manage dekker
  ifoelge SharePoint selv «document libraries and lists». Verifisert 2026-09-14: med
  Write + Manage svarer `web.update()` 403 E_ACCESSDENIED.

  Skriptet deler derfor ikke ut SharePoint-scopes. Aa gi FullControl er en avveining som
  hoerer hjemme i foerstegangsoppsettet (Setup-PPAssistant.ps1), ikke i en consent-oppdatering.
  Se SIKKERHETSGJENNOMGANG.md F4.
#>
function Show-PPSharePointScope($State) {
  Write-Step 'SharePoint-tilgang (for «sett som prosjektlogo»)'
  if (-not $State.AssistantSp) { Write-Warning 'Hopper over - assistent-appen finnes ikke i tenanten.'; return }

  $grant = Get-PPGrants $State.AssistantSp.Id | Where-Object { $_.resourceId -eq $State.SharePoint.Id } | Select-Object -First 1
  # @(...) rundt HELE if-en - se kommentaren i Set-PPSharePointScope.
  $existing = @(if ($grant) { ($grant.scope -split ' ') | Where-Object { $_ } })
  $hasFullControl = $existing -contains 'AllSites.FullControl'
  Write-Info "Naavaerende scope: $(if ($existing) { $existing -join ' ' } else { '(ingen)' })"

  if ($GrantSharePointFullControl -and $RemoveSharePointFullControl) {
    throw '-GrantSharePointFullControl og -RemoveSharePointFullControl kan ikke brukes sammen.'
  }

  if ($GrantSharePointFullControl) {
    if ($hasFullControl) { Write-Ok 'AllSites.FullControl: finnes allerede.'; return }
    Write-Info 'FullControl er tenant-bredt og gjelder som den innloggede brukeren. Se SIKKERHETSGJENNOMGANG.md F4.'
    if (-not $PSCmdlet.ShouldProcess($State.AssistantSp.DisplayName, 'Gi AllSites.FullControl (AllPrincipals)')) { return }
    Set-PPSharePointScope $State $grant (@($existing + 'AllSites.FullControl'))
    Write-Ok 'AllSites.FullControl: gitt. «Sett som prosjektlogo» er naa tilgjengelig.'
    return
  }

  if ($RemoveSharePointFullControl) {
    if (-not $hasFullControl) { Write-Ok 'AllSites.FullControl: ikke gitt - ingenting aa fjerne.'; return }
    if (-not $PSCmdlet.ShouldProcess($State.AssistantSp.DisplayName, 'Fjern AllSites.FullControl')) { return }
    Set-PPSharePointScope $State $grant (@($existing | Where-Object { $_ -ne 'AllSites.FullControl' }))
    Write-Ok 'AllSites.FullControl: fjernet. «Sett som prosjektlogo» er ikke lenger tilgjengelig.'
    return
  }

  if ($hasFullControl) {
    Write-Ok '«Sett som prosjektlogo» er tilgjengelig.'
  } else {
    Write-Info '«Sett som prosjektlogo» er ikke aktivert - krever AllSites.FullControl. Alt annet virker.'
    Write-Info 'Vil dere ha den: kjoer paa nytt med -GrantSharePointFullControl.'
  }
}

<#
  Skriver en ny scope-liste til grantet, eller sletter grantet hvis lista blir tom.

  To feller har begge skrevet en sammenskrevet, ugyldig scope til en kundes tenant:

    1. `$x = if (...) { @(...) }` enumererer output-stroemmen, saa en ettelements liste kollapser
       til en String. Skriv `@(if (...) { ... })` rundt HELE if-en.
    2. `$enElementsListe + 'noe'` blir strengkonkatenering naar venstresida er en skalar.

  Derfor valideres hvert scope mot dem SharePoint faktisk publiserer foer noe skrives. En ren
  formsjekk holder ikke: 'AllSites.WriteAllSites.FullControl' er ETT element og splitter tilbake
  til seg selv.
#>
function Set-PPSharePointScope($State, $Grant, $Scopes) {
  $want = @($Scopes) | Where-Object { $_ } | Select-Object -Unique

  if ($want.Count -eq 0) {
    if ($Grant) { Invoke-PPGraph DELETE "$Graph/oauth2PermissionGrants/$($Grant.id)" | Out-Null }
    return
  }

  # Valider mot scopene SharePoint faktisk publiserer, ikke bare mot formen. Forrige vakt
  # sjekket at strengen splittet tilbake til seg selv - det gjorde den ugyldige verdien
  # 'AllSites.WriteAllSites.FullControl' ogsaa, siden den er ETT element. Ett oppslag mot
  # Graph er billig sammenliknet med aa skrive soeppel til en kundes tenant.
  $published = (Invoke-PPGraph GET "$Graph/servicePrincipals/$($State.SharePoint.Id)?`$select=oauth2PermissionScopes").oauth2PermissionScopes.value
  $unknown = @($want | Where-Object { $_ -notin $published })
  if ($unknown.Count -gt 0) {
    throw "Ukjent SharePoint-scope: $($unknown -join ', '). Avbryter uten aa endre noe."
  }

  $scopeString = $want -join ' '

  if ($Grant) {
    Invoke-PPGraph PATCH "$Graph/oauth2PermissionGrants/$($Grant.id)" @{ scope = $scopeString } | Out-Null
  } else {
    Invoke-PPGraph POST "$Graph/oauth2PermissionGrants" @{
      clientId = $State.AssistantSp.Id; consentType = 'AllPrincipals'
      resourceId = $State.SharePoint.Id; scope = $scopeString
    } | Out-Null
  }
}

# ---------------- Kjoering ----------------
Import-PPAzModules
$tenant = Resolve-PPTenantId
Connect-PPAzure $tenant

$state = if ($SkipConsent) {
  Write-Step 'Admin-consent (hoppet over med -SkipConsent)'
  Get-PPConsentState
} else {
  Request-PPAdminConsent $tenant
}

if (-not $SkipSharePointScope) { Show-PPSharePointScope $state }
else { Write-Step 'SharePoint-tilgang (hoppet over med -SkipSharePointScope)' }

Write-Step 'Status'
Show-PPConsentState (Get-PPConsentState)
Write-Info ''
Write-Info 'Brukere maa laste assistenten paa nytt (F5 i Prosjektportalen) for at et nytt token skal hentes.'
Write-Info "Spoersmaal: $HandoffMail"
