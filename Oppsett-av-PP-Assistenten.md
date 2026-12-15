# Oppsett av Prosjektportalen Assistenten

> ### Kom du hit fra assistenten?
>
> Er assistenten ikke klar for virksomheten deres, sier den hva som mangler: registrering, godkjenning, et felt i
> konfigurasjonen, eller at registreringen er deaktivert. [Feilsøking](#feilsøking) viser hva hver beskjed betyr.
> Resten av Prosjektportalen virker som vanlig.
>
> Oppsettet tar under en halvtime og krever en Microsoft 365-administrator. Veiledningen under er alt dere trenger,
> og selve registreringen hos oss er gratis – send opplysningene til **support@prosjektportalen.no**.
>
> Vil dere at vi gjør jobben sammen med dere, er det en konsulenttjeneste vi fakturerer.
> Kontakt **support@prosjektportalen.no** for avtale.

**Prosjektportalen Assistenten** er en KI-assistent integrert i Prosjektportalen. Den er **avslått som standard**
ved installasjon og oppgradering, og slås på per porteføljeområde etter oppsettet under.

Assistenten driftes av Prosjektportalen-teamet, og dere hoster ingenting selv. Men **KI-modellene og Key Vault ligger
i deres eget Azure-abonnement**, og hvert API-kall autentiseres med den påloggede brukerens egen Entra-pålogging, uten
delte nøkler. Derfor må virksomheten registreres hos Prosjektportalen-teamet.

## Oppsettet i fem steg

| Steg | Hva du gjør | Hvem |
| --- | --- | --- |
| [1. Velg hvor modellene skal komme fra](#steg-1-velg-hvor-modellene-skal-komme-fra) | Bestem om oppsettsskriptet skal opprette KI-modellene (anbefalt), eller om dere bruker en Foundry-ressurs dere setter opp selv. | Den som eier Azure-abonnementet |
| [2. Kjør oppsettsskriptet](#steg-2-kjør-oppsettsskriptet) | Først forhåndssjekk, så for ekte. Skriptet oppretter modellene om dere valgte det, oppretter Key Vault, skriver secrets, gir admin-consent og skriver ut det dere trenger i steg 3 og 4. | Azure-rettigheter, og en Entra-administrator for godkjenningen |
| [3. Legg inn konfigurasjonen i Prosjektportalen](#steg-3-legg-inn-konfigurasjonen-i-prosjektportalen) | Lim inn JSON-en skriptet skrev ut, og slå på assistenten. | Eier av porteføljeområdet |
| [4. Send informasjon til Prosjektportalen-teamet](#steg-4-send-informasjon-til-prosjektportalen-teamet) | Send blokken skriptet skrev ut til support@prosjektportalen.no. | Hvem som helst |
| [5. Verifiser](#steg-5-verifiser) | Åpne assistenten i et prosjektområde og på porteføljeområdet. | Hvem som helst |

Steg 1 er et valg, ikke arbeid: velger dere at skriptet oppretter modellene, er det ingenting å gjøre før steg 2.
Alt skriptet gjør, skjer i én kjøring, og ingenting endres før du har sett en oppsummering og svart ja.

Vil dere også ha assistenten i Microsoft 365 Copilot, kommer det etter steg 4: se
[Prosjektportalen i Microsoft 365 Copilot](Prosjektportalen-Copilot).

## Slik henger det sammen

![Arkitektur](./setup-ai/media/image22.png)

- Assistenten vises i Prosjektportalen (footer) og kjører i en ramme fra Prosjektportalen-teamets webapp.
- Alle kall til Prosjektportalen-teamets API autentiseres med **den påloggede brukerens** Entra-token. Alt som hentes fra
  SharePoint, hentes med brukerens egne rettigheter – assistenten gir ingen ekstra tilgang.
- KI-konfigurasjonen (endepunkt, nøkler, modellnavn) ligger i **din** Key Vault. API-et leser den som appen
  «Prosjektportalen Assistent» i din tenant – derfor må den appen få lesetilgang til vaulten.
- KI-kallene går til **dine** Microsoft Foundry-deployments. Ingen prosjektdata lagres hos Prosjektportalen-teamet.

Hvordan løsningen er sikret, og hvilke data som behandles hvor, står på
[Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten). Send den gjerne til sikkerhetsansvarlig før oppsettet.

## Forutsetninger og roller

| Steg | Hvem / rolle |
| --- | --- |
| Microsoft Foundry-ressurs med modell-deployments | Eier av Azure-abonnement (opprett, eller bruk eksisterende) – eller la skriptet opprette den, se neste rad |
| Opprette Foundry-ressurs med skriptet (`-ProvisionFoundry`, valgfritt) | **Contributor** eller **Owner** på ressursgruppen (Owner trengs uansett for vault-rollene, se raden under). Ressursleverandørene `Microsoft.CognitiveServices` og `Microsoft.KeyVault` må være registrert på abonnementet. Er de ikke det, registrerer skriptet dem hvis du har Contributor på abonnementet; ellers må eieren av abonnementet gjøre det først. **Cognitive Services Usages Reader** på abonnementet er valgfri: den lar forhåndssjekken kontrollere kvoten. |
| Key Vault (opprette, skrive secrets, gi appen lesetilgang) | **Owner** eller **User Access Administrator** på abonnementet/ressursgruppen. Skriptet oppretter vault og ressursgruppe ved behov og tildeler deg selv *Key Vault Secrets Officer* før det skriver secrets. Bruker du en eksisterende vault, må du ha *Key Vault Secrets Officer* på den. |
| Admin-consent for «Prosjektportalen Assistent» | **Global Administrator**, **Privileged Role Administrator** eller **Cloud Application Administrator** i Entra ID |
| Innstillinger i Prosjektportalen | Eier av porteføljeområdet (hub-siten) |
| Arbeidsstasjon | PowerShell 7 + modulene `Az.Accounts`, `Az.KeyVault`, `Az.Resources` |

> **Global Administrator gir ikke tilgang i Azure.** Rollene i Entra ID og rollene i Azure er adskilt. Den som kjører
> skriptet, trenger i tillegg **Owner** på ressursgruppen eller abonnementet. Forhåndssjekken kontrollerer det før noe
> opprettes. En Global Administrator kan gi seg selv tilgang under **Entra ID → Egenskaper → Tilgangsadministrasjon for
> Azure-ressurser**, tildele seg Owner, og slå innstillingen av igjen etterpå.

Ofte er dette to personer: én med Azure/Entra-rettigheter (kjører skriptet) og én Prosjektportalen-eier (limer inn
konfigurasjonen). Skriptet kan kjøres av begge i fellesskap. Har den som kjører skriptet Azure-tilgangen, men ikke
administratorrollen i Entra ID, kan godkjenningen gis etterpå – se [Admin-consent etterpå](#admin-consent-etterpå).
Har den som kjører bare tilgang på én ressursgruppe, se
[Har dere bare tilgang på en ressursgruppe?](#har-dere-bare-tilgang-på-en-ressursgruppe).

## Kostnader

Du betaler for eget forbruk i Microsoft Foundry (tokens/bilder) og for Key Vault (ubetydelig). Erfaringen er at
kostnadene er beskjedne og avhenger av antall brukere og bruksmønster. Ingenting hostes av deg utover dette.

**Bistand fra oss.** Denne veiledningen, skriptet og selve registreringen av virksomheten er gratis. Trenger dere at vi
gjør oppsettet for dere, feilsøker i deres miljø eller bistår utover dette, er det en konsulenttjeneste vi fakturerer
etter avtale.

| Hva | Hvor |
| --- | --- |
| Registrering av virksomheten, og spørsmål om selve oppsettet | support@prosjektportalen.no |
| Avtale om bistand, priser og konsulenttimer | **support@prosjektportalen.no** |

---

## Steg 1: Velg hvor modellene skal komme fra

Assistenten trenger en chatmodell, og kan bruke en bildemodell til logoforslag. Begge kjører som deployments i en
Microsoft Foundry-ressurs i deres eget Azure-abonnement. Velg ett av to alternativer. Valget avgjør bare hvilke
parametre du gir skriptet i steg 2; resten av oppsettet er likt.

| | Alternativ A: skriptet oppretter modellene | Alternativ B: dere setter opp Foundry selv |
| --- | --- | --- |
| **Passer når** | Dere ikke har en Foundry-ressurs fra før. **Anbefalt.** | Dere har en Foundry-ressurs fra før, eller en Azure Policy krever at ressursen settes opp etter egne regler. |
| **Du gjør i steg 1** | Ingenting. | Oppretter deployments i Foundry og noterer endepunkt, nøkkel og deployment-navn. |
| **Du gjør i steg 2** | Kjører skriptet med `-ProvisionFoundry`. | Kjører skriptet med `-ChatApiBase`, `-ChatApiKey` og `-ChatDeployment`. |
| **Hvem ser nøkkelen** | Ingen. Skriptet henter den og legger den rett i Key Vault. | Den som kjører skriptet. |

### Alternativ A: La skriptet opprette modellene

Du gjør ingenting i dette steget. Gå til [steg 2](#steg-2-kjør-oppsettsskriptet) og ta med `-ProvisionFoundry`.

Skriptet oppretter da en Foundry-ressurs i Sweden Central med chatmodellen `gpt-5.6-terra` og bildemodellen
`gpt-image-1.5`, begge som **Data Zone Standard**. Forespørslene behandles innenfor EU-datasonen. Kan bildemodellen
ikke settes opp som Data Zone, settes den opp som Global Standard i stedet, og teksten brukeren skriver i logofeltet
kan da bli behandlet utenfor EU. Forhåndssjekken i steg 2 sier fra om det skjer. Hva det innebærer, og hvordan dere
unngår det, står i [Hvor dataene behandles](#hvor-dataene-behandles). Vil dere ha en annen modell, region eller
kapasitet, eller ingen bildemodell, se [Parametre for alternativ A](#parametre-for-alternativ-a).

### Alternativ B: Bruk en Foundry-ressurs dere setter opp selv

Bruk en eksisterende Foundry-ressurs, eller opprett en ny etter
[Microsofts veiledning](https://learn.microsoft.com/en-us/azure/foundry/what-is-foundry).

![Foundry-ressurs](./setup-ai/media/image1.png)

**1. Opprett deploymentene.**

| | Krav | Anbefaling |
| --- | --- | --- |
| **Chatmodell** (påkrevd) | Deployment i **gpt-5-familien**. Deployment-navnet må inneholde `gpt-5` for at filvedlegg (PDF) skal virke i assistenten. | **`gpt-5.6-terra`**. Den gir god norsk og holder seg til kildene, til en femtedel av prisen for `gpt-5.6-sol`, som assistenten ikke trenger. Vil dere ned i kostnad, prøv `gpt-5.6-luna`; den er en tidel av Terra og fungerer godt til de enkle operasjonene. |
| **Bildemodell** (valgfri) | Kun for generering av prosjektlogo. `gpt-image-1.x` eller `gpt-image-2`. | Sweden Central har bildemodellene; Norway East har det ikke. Bildemodellen kan ligge på en egen ressurs i en annen region. |

Anbefalingene gjelder modellene og prisene slik de var i september 2026. Modellnavn, priser og hvilke regioner som
har hvilke modeller endrer seg ofte, så sjekk modellkatalogen i Foundry-portalen når dere setter opp.

![Deployments](./setup-ai/media/image2.png)

> **«Insufficient quota» ved deployment?** Kvote tildeles per abonnement, region og modell, og nye abonnement starter ofte
> på null for de nyeste modellene. Prøv deployment-typen **Global Standard** (egen, større kvote), sjekk
> **Management → Quota** i Foundry for en region med ledig kvote (Sweden Central / West Europe), velg en mindre modell i
> samme familie (`gpt-5.6-luna`), eller be om kvoteøkning i Quota-bladet. Merk at Global Standard kan behandle
> forespørslene utenfor EU, se [Hvor dataene behandles](#hvor-dataene-behandles).

**2. Noter tre verdier** for chatmodellen, og tre til for bildemodellen om dere har en:

- **Endepunkt-roten**, f.eks. `https://<ressurs>.services.ai.azure.com` eller `https://<ressurs>.openai.azure.com`.
  **Ikke** ta med `/openai/v1`, `deployments` eller `api-version`; skriptet avviser det.
- **API-nøkkelen**
- **Deployment-navnet**

Alle tre står i Foundry-portalens «Call … in code»-dialog for deploymenten. Merk at endepunktet der vises **med**
`/openai/v1` på slutten. Det er roten foran den skriptet skal ha:

![Endepunkt, nøkkel og deployment-navn i Foundry](./setup-ai/media/image7a.png)

Gå så til [steg 2](#steg-2-kjør-oppsettsskriptet) og kjør skriptet med disse verdiene.

## Steg 2: Kjør oppsettsskriptet

Skriptet [`Setup-PPAssistant.ps1`](https://github.com/Puzzlepart/prosjektportalen365/blob/main/Install/Scripts/Setup-PPAssistant.ps1)
gjør Azure- og Entra-delen av oppsettet i én kjøring. Det er trygt å kjøre flere ganger: det endrer bare det som
avviker, og skriver aldri ut nøkler. Kjør det som den som har Azure-rettighetene fra
[Forutsetninger og roller](#forutsetninger-og-roller). Er ikke den personen administrator i Entra ID, les
[Admin-consent etterpå](#admin-consent-etterpå) før du starter.

**Dette gjør skriptet:**

1. Med `-ProvisionFoundry` (alternativ A) oppretter det Foundry-ressursen, et standardprosjekt og deploymentene.
   Med alternativ B validerer det endepunktet du oppgir. Deretter tester det chatmodellen med ett lite kall.
2. Finner tenant-id fra hub-URL-en, og virksomhetens navn fra Entra ID.
3. Gir **admin-consent** for appen «Prosjektportalen Assistent». Nettleseren åpnes én gang, du godkjenner som
   administrator og lander på en bekreftelsesside. Samme godkjenning dekker API-appens SharePoint-tilgang og
   Microsoft Graph `Tasks.Read`, som brukes til å vise Planner-oppgaver i prosjektet. Skriptet kontrollerer alle tre
   godkjenningene, og åpner godkjenningssiden bare hvis noe mangler.
4. Skriver secretene `apiKey`, `apiBase` og `modelName` (og `apiKeyImages`, `apiBaseImages`, `modelNameImages`) til
   Key Vault. Finnes ikke vaulten, opprettes den, med standardnavn `pp365-<tenant>-kv` i ressursgruppen
   `rg-prosjektportalen`, som også opprettes ved behov. Er ressursleverandørene som trengs ikke registrert på
   abonnementet, registreres de først.
5. Gir deg selv rollen **Key Vault Secrets Officer** (for å kunne skrive) og «Prosjektportalen Assistent» rollen
   **Key Vault Secrets User** (for å kunne lese) på vaulten. RBAC-propagering kan ta noen minutter; skriptet venter.
6. Rapporterer hvilken SharePoint-tillatelse appen har. `AllSites.FullControl`, som kun trengs for «sett som
   prosjektlogo», deles **ikke** ut automatisk. Be om den med `-GrantSharePointFullControl`, se
   [Valgfritt: sette prosjektlogo](#valgfritt-sette-prosjektlogo-allsitesfullcontrol).
7. Skriver ut konfigurasjonen du skal lime inn i Prosjektportalen (steg 3) og informasjonen du sender oss (steg 4).

Kjører du skriptet uten AI-parametre, altså verken `-ProvisionFoundry` eller `-ChatApi*`, hopper det over
modelltesten, Key Vault og secretene (punkt 1, 4 og 5) og gjør bare godkjenningene. Det er modusen for en virksomhet
som allerede er satt opp, se [Allerede satt opp fra før?](#allerede-satt-opp-fra-før).

### 2.1 Klargjør arbeidsstasjonen

Du trenger PowerShell 7 og modulene `Az.Accounts`, `Az.KeyVault` og `Az.Resources`. Installer dem første gang, og
last ned skriptet:

```powershell
Install-Module Az.Accounts, Az.KeyVault, Az.Resources -Scope CurrentUser   # bare første gang

Invoke-WebRequest https://raw.githubusercontent.com/Puzzlepart/prosjektportalen365/main/Install/Scripts/Setup-PPAssistant.ps1 -OutFile Setup-PPAssistant.ps1
```

### 2.2 Kjør forhåndssjekken

Kjør først med `-Preflight`. Da logger du inn, skriptet kontrollerer alt det trenger, viser hva det ville gjort, og
avslutter uten å endre noe.

**Alternativ A**, skriptet oppretter modellene:

```powershell
./Setup-PPAssistant.ps1 -HubUrl https://<tenant>.sharepoint.com/sites/<hub> -ProvisionFoundry -Preflight
```

**Alternativ B**, med verdiene fra steg 1:

```powershell
./Setup-PPAssistant.ps1 `
  -HubUrl https://<tenant>.sharepoint.com/sites/<hub> `
  -ChatApiBase https://<ressurs>.services.ai.azure.com `
  -ChatApiKey (Read-Host -AsSecureString "Chat-nøkkel") `
  -ChatDeployment gpt-5.6-terra `
  -ImagesApiBase https://<bilderessurs>.services.ai.azure.com `
  -ImagesApiKey (Read-Host -AsSecureString "Bilde-nøkkel") `
  -ImagesDeployment gpt-image-1.5 `
  -Preflight
```

Uten bildemodell: dropp de tre `-Images*`-parametrene. Logoforslag blir da utilgjengelig.

Parametre du kan legge til i begge alternativene:

| Parameter | Bruk den når |
| --- | --- |
| `-KeyVaultName <navn>` | Dere vil bruke en eksisterende Key Vault. Uten den opprettes `pp365-<tenant>-kv`. |
| `-ResourceGroupName <rg> -Location <region>` | Ny vault skal i en annen ressursgruppe eller region enn standard (`rg-prosjektportalen` i `norwayeast`). Påkrevd når du bare har tilgang på én ressursgruppe, se [under](#har-dere-bare-tilgang-på-en-ressursgruppe). |
| `-SubscriptionId <id>` | Kontoen din har tilgang til flere abonnement. |
| `-NoCreate` | Skriptet ikke skal opprette vault eller ressursgruppe, bare bruke det som finnes. |
| `-CustomerName "<Virksomhet>"` | Virksomhetsnavnet fra Entra ID ikke er det dere vil ha i registreringen. |
| `-SkipConsent` | Du ikke er administrator i Entra ID, se [Admin-consent etterpå](#admin-consent-etterpå). |
| `-GrantSharePointFullControl` | Dere vil at assistenten skal kunne sette prosjektlogo, se [Valgfritt: sette prosjektlogo](#valgfritt-sette-prosjektlogo-allsitesfullcontrol). |

Med alternativ A finnes flere parametre for modell, region og kapasitet i [Parametre for alternativ A](#parametre-for-alternativ-a).

### 2.3 Les forhåndssjekken og oppsummeringen

Forhåndssjekken samler **alle** funn i én kjøring. Mangler både en rolle og en ressursleverandør, ser du begge med
én gang, i stedet for å rette én ting av gangen. Deretter kommer en oppsummering med de **oppløste** verdiene, altså
ikke det du skrev, men det skriptet faktisk fant:

![Forhåndssjekk og oppsummering før noe skrives](./setup-ai/media/SetupAI-Full.png)

Slik leser du forhåndssjekken:

- **MANGLER** stopper kjøringen, med et forslag til fiks under. Rett det, og kjør forhåndssjekken på nytt.
- **ADVARSEL** stopper ikke. I eksempelet over er chat-deploymenten `gpt-4o`, og skriptet advarer fordi navnet ikke
  inneholder `gpt-5`: alt virker, men filvedlegg (PDF) blir utilgjengelig i assistenten.
- **UKJENT** betyr at noe ikke kunne leses, typisk kvote eller modellkatalog når du bare har tilgang på
  ressursgruppen. Det kontrolleres i stedet når ressursen opprettes.

Oppsummeringen viser hub-URL, tenant, kontoen du er logget inn med og abonnementet, og under «Dette blir gjort» hva
som faktisk skjer: om vaulten opprettes eller gjenbrukes, hvilke secrets som skrives, endepunkt og deployment for
chat- og bildemodellen, og hvilken rolle appen får på vaulten. Med `-ProvisionFoundry` viser den også
Foundry-ressursen, prosjektet, modellene med versjon og deploymenttype, og hvor forespørslene til hver modell
behandles. Uten AI-parametre står Key Vault og secrets som «hoppes over».

**Les de tre linjene om tenant, konto og Key Vault.** Tenant-linjen viser også virksomhetens navn fra Entra ID. Det
er der du oppdager at du er logget inn i feil tenant, eller er i ferd med å skrive secrets til en annen vault enn
den dere mente.

### 2.4 Kjør for ekte

Kjør samme kommando én gang til, uten `-Preflight`. Skriptet viser forhåndssjekken og oppsummeringen på nytt og
spør om du vil fortsette. Svarer du noe annet enn `j`, er ingenting endret.

Etter bekreftelsen rapporterer skriptet hvert steg etter hvert som det gjøres: admin-consent (nettleseren åpnes med
lenken som vises, godkjenn som administrator), Foundry-ressursen med alternativ A, Key Vault, secrets, lesetilgangen
for «Prosjektportalen Assistent» og hvilken SharePoint-tilgang appen har:

![Kjøringen etter bekreftelsen](./setup-ai/media/SetupAI-Full-cont.png)

Kjører du uovervåket, hopp over spørsmålet med `-SkipConfirmation`, men ikke første gang mot en ny tenant.

### 2.5 Ta vare på utskriften

Til slutt skriver skriptet ut det du trenger til de to neste stegene: konfigurasjonen som limes inn i Prosjektportalen
(steg 3), og blokken som sendes til oss (steg 4). Var virksomheten satt opp fra før og vaulten er ny, får du i
tillegg en advarsel om at registreringen hos oss må oppdateres:

![Konfigurasjon og hand-off til Prosjektportalen-teamet](./setup-ai/media/SetupAI-Confirmation.png)

Kan du ikke kjøre skriptet? Se [Vedlegg: manuelt oppsett](#vedlegg-manuelt-oppsett-uten-skript).

### Har dere bare tilgang på en ressursgruppe?

Det er vanlig at den som setter opp assistenten, for eksempel en konsulent, er Owner på én ressursgruppe og ikke
på abonnementet. Skriptet virker da, med tre forutsetninger:

1. **Oppgi ressursgruppen** med `-ResourceGroupName <navn>`, og eventuelt abonnementet med `-SubscriptionId <id>`.
   Uten `-ResourceGroupName` prøver skriptet å opprette `rg-prosjektportalen`, og det krever tilgang på abonnementet.
2. **Ressursleverandørene må være registrert på abonnementet:** `Microsoft.CognitiveServices` (for Foundry) og
   `Microsoft.KeyVault` (for vaulten). Det er de som regel, men ikke alltid. Forhåndssjekken viser det. Er en av
   dem ikke registrert, må eieren av abonnementet registrere den: **Abonnement → Resource providers → velg
   leverandøren → Register**, eller `Register-AzResourceProvider -ProviderNamespace Microsoft.KeyVault`. Skriptet
   stopper før det oppretter noe, hvis det ikke får registrert selv.
3. **Kvoten kontrolleres først når modellene opprettes.** Kvoteoppslaget i forhåndssjekken krever rollen
   **Cognitive Services Usages Reader** på abonnementet, og uten den viser forhåndssjekken kvoten som UKJENT. Det
   stopper ikke kjøringen. Mangler det kvote, stopper skriptet når chatmodellen skal opprettes, og dere kan kjøre på
   nytt etter at kvoten er på plass.

```powershell
$kunde = @{
  HubUrl            = 'https://<tenant>.sharepoint.com/sites/<hub>'
  ResourceGroupName = '<ressursgruppen>'
  Location          = '<regionen til ressursgruppen>'   # brukes for Key Vault
  ProvisionFoundry  = $true
}
./Setup-PPAssistant.ps1 @kunde -SkipConsent -Preflight
./Setup-PPAssistant.ps1 @kunde -SkipConsent
```

### Admin-consent etterpå

Den som har Azure-tilgangen, er ofte ikke administrator i Entra ID. Kjør da med `-SkipConsent`. Skriptet setter opp
Foundry, Key Vault og secrets, og skriver til slutt ut godkjenningslenken som en administrator åpner. Når
godkjenningen er gjort, kjører dere samme kommando igjen **uten** `-SkipConsent`. Det som finnes, gjenbrukes, og
appen «Prosjektportalen Assistent» får lesetilgang til vaulten. Den siste kjøringen krever ikke at dere er
administrator.

Mangler bare en del av godkjenningen, for eksempel Graph `Tasks.Read` hos virksomheter som ble satt opp før
september 2026, sier forhåndssjekken det, også med `-SkipConsent`.

## Steg 3: Legg inn konfigurasjonen i Prosjektportalen

Gjøres per porteføljeområde, av en eier av hub-siten.

1. Gå til Prosjektportalen-konfigurasjonen → **Globale innstillinger**.

   ![Globale innstillinger](./setup-ai/media/image10.png)

2. Under kategorien **Assistent**, rediger **«Konfigurasjonsoppsett for assistenten»** og lim inn JSON-en fra skriptet:

   ```json
   {
     "TenantId": "<din tenant-id>",
     "ApiScope": "api://1bf9aa43-3416-493d-8709-b222cf5ac32a/Assistant.Access"
   }
   ```

   ![UseAssistant](./setup-ai/media/image11.png)

   Har du allerede andre nøkler der (f.eks. `PortfolioAccessGroups`, som nye installasjoner får ferdig utfylt), behold
   dem og legg til `TenantId` og `ApiScope`.
   Feltet `KeyVaultName` fra eldre oppsett kan stå, men brukes ikke lenger. Alle feltene, også de
   valgfrie, står på [Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten#assistantconfig).

   ![AssistantConfig](./setup-ai/media/image12.png)

3. Sett **«Ta i bruk Prosjektportalen assistenten»** til `1`.

> Innstillingene caches i nettleseren. Vent noen minutter eller tøm nettleserens applikasjonsbuffer før du tester.

## Steg 4: Send informasjon til Prosjektportalen-teamet

Prosjektportalen-teamet må registrere tenanten din før assistenten svarer (til da får brukerne meldingen
`tenant_not_onboarded`). Send blokken skriptet skrev ut til **support@prosjektportalen.no** med emne
**`Assistent: <Virksomhet>`**. Den inneholder:

- virksomhetsnavn (fra Entra ID)
- tenant-id og tenantnavn (`<tenant>.onmicrosoft.com`)
- hub-URL
- navn på Key Vault
- om bildemodell er satt opp

Du får bekreftelse på e-post når registreringen er gjort. Si samtidig fra om dere vil ha agentene for Microsoft
365 Copilot, så får dere pakkene i samme svar.

Er virksomheten registrert fra før, og vaulten er ny – for eksempel fordi skriptet nå opprettet modellene med
`-ProvisionFoundry` – må registreringen oppdateres til den nye vaulten. Ellers bruker assistenten fortsatt de gamle
modellene. Skriptet varsler om dette.

## Steg 5: Verifiser

Assistenten virker både i **prosjektområder** og på **porteføljeområdet**, men tilbyr ulike operasjoner de to
stedene. Verifiser derfor begge.

**I et prosjektområde:**

1. Åpne et prosjektområde i Prosjektportalen.
2. Trykk på Assistent-knappen i footeren. Første gang kommer et innloggingsvindu – tillat popup for
   `sharepoint.com` hvis nettleseren blokkerer det.
3. Kjør en KI-handling, f.eks. **Oppsummer prosjektstatus**. Versjonsinformasjonen i assistenten viser modellnavnet.
4. Har du bildemodell: generer et logoforslag under **Foreslå logo for prosjektet**.

**På porteføljeområdet (hub-siten):**

5. Åpne porteføljeområdet og trykk på Assistent-knappen. Du skal nå se porteføljeoperasjonene —
   **Vis prosjektportefølje**, **Lag porteføljerapport**, **Tidligvarsel**, **Spør porteføljen** med flere.
6. Kjør **Vis prosjektportefølje**. Den henter prosjektene med siste status.

> Ser du ingen porteføljeoperasjoner, er det tilgangsstyring og ikke oppsettet. Med `PortfolioAccessGroups` utfylt,
> slik nye installasjoner har det, må du være medlem av en av gruppene i lista, normalt **Porteføljeadministratorer**
> (**Portfolio administrators** på engelsk installasjon). Uten feltet holder det også å være eier av porteføljeområdet.
> Områdesamlingsadministratorer på huben ser dem alltid — se
> [Tilgangsstyring](#tilgangsstyring-i-prosjektportalen).

![Verifisering](./setup-ai/media/image19.png)

Eksempel på en KI-handling («Opprett listeinnhold») med forslag klare til å legges inn:

![Opprett listeinnhold](./setup-ai/media/image20.png)

---

## Hvor dataene behandles

Gjelder alternativ A, der skriptet oppretter modellene. Setter dere opp Foundry selv (alternativ B), velger dere
deploymenttype selv, og det samme resonnementet gjelder.

Modellene opprettes som **Data Zone Standard**, og da behandles forespørslene innenfor EU-datasonen. Norge er med i
EØS, så for GDPR er det likestilt med behandling i Norge. Data som lagres, ligger uansett i ressursens region
(Sweden Central). Deploymenttypen avgjør bare hvor selve modellen kjører.

**Standardoppførsel for bildemodellen:** Kan bildemodellen ikke settes opp som Data Zone Standard, settes den opp
som **Global Standard** i stedet. Det skjer når modellen ikke finnes som Data Zone i regionen, eller når det ikke er
kvote. Forhåndssjekken og oppsummeringen sier fra om det. Bildemodellene kommer ofte senere til Data Zone enn til
Global, og uten fallback ville mange ikke fått logoforslag.

Med Global Standard kan Microsoft behandle forespørselen i hvilken som helst Azure-region med ledig kapasitet,
også utenfor EU. Dere får ikke vite hvilken. Det som da i teorien kan bli behandlet utenfor EU, er nøyaktig
dette:

- **Én tekstprompt:** «Lag en logo som baserer seg på følgende: *‹tekst›*. Ekstremt viktig at logoen ikke
  inkluderer tekst». *‹tekst›* er det brukeren har i tekstfeltet under **Foreslå logo for prosjektet**. Feltet er
  forhåndsutfylt med tittelen på prosjektområdet, og brukeren kan endre det fritt.
- **Faste bildeparametere:** størrelse, kvalitet, filformat og antall bilder. De er like for alle.
- **Det genererte bildet**, på vei tilbake.

Ingenting annet sendes til bildemodellen. Det betyr ingen prosjektdata fra lister eller dokumenter, ingen bilder,
og verken brukeridentitet eller tenant-id. Kallet bygges på nytt på serveren, så bare de kjente feltene kommer med.
Prompten logges ikke.

Skriver en bruker sensitiv tekst i logofeltet, går altså den teksten til bildemodellen. Er det et problem for
dere, velg ett av alternativene under.

Statusrapporter, risikoer, dokumenter, porteføljedata og annet innhold fra prosjektområdet går til
**chatmodellen**, og den faller aldri tilbake til Global Standard. Kan den ikke settes opp som Data Zone, stopper
skriptet.

Vil dere ikke ha noe behandlet utenfor EU, har dere tre valg:

| Valg | Effekt |
| --- | --- |
| `-FoundryImagesDeploymentType DataZoneStandard` | Krever Data Zone også for bildene. Skriptet stopper hvis det ikke går. |
| `-FoundryImagesLocation <region>` | Prøver en annen region i EU for bildemodellen. Det blir en egen ressurs, `<navn>-img`. |
| `-NoFoundryImages` | Ingen bildemodell. Logoforslag blir utilgjengelig, og alt annet virker. |

Logoforslag kan også slås av for brukerne med `DisabledOperations: ["ProjectLogo"]`, se
[Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten#operasjonsnøkler-for-disabledoperations).

## Parametre for alternativ A

Alle gjelder sammen med `-ProvisionFoundry`.

| Parameter | Standard | Betydning |
| --- | --- | --- |
| `-FoundryName` | `pp365-<tenantnavn>-ai` | Navn på ressursen. Navnet blir subdomenet i endepunktet og er globalt unikt i hele Azure, på tvers av kunder, så bruk ikke et fast navn for alle. Finnes ressursen fra før, gjenbrukes den. |
| `-FoundryLocation` | `swedencentral` | Region. Sweden Central ligger i EU-datasonen og har både chat- og bildemodellene. |
| `-FoundryDeploymentType` | `DataZoneStandard` | For chatmodellen: `DataZoneStandard` (EU), `GlobalStandard` (alle regioner, størst kvote) eller `Standard` (bare regionen). |
| `-FoundryChatModel` / `-FoundryChatCapacity` | `gpt-5.6-terra` / `100` | Chatmodell og kapasitet i tusen tokens per minutt. |
| `-FoundryImagesModel` / `-FoundryImagesCapacity` | `gpt-image-1.5` / `1` | Bildemodell og kapasitet. |
| `-FoundryImagesDeploymentType` | som chat, med fallback til Global | Oppgir dere typen selv, brukes den uten fallback. |
| `-FoundryImagesLocation` | som chat | Egen region for bildemodellen. Det blir en egen ressurs, `<navn>-img`. |
| `-NoFoundryImages` | | Ingen bildemodell. |

Forhåndssjekken kontrollerer at modellene finnes med riktig deploymenttype i regionen, og at det er ledig kvote,
før noe opprettes. Mangler det kvote for chatmodellen, står det hvor mye som er ledig og hvilken parameter dere kan
justere. Har dere en deployment fra før som er Global Standard, gjenbrukes den. Skriptet varsler da om at
forespørslene kan bli behandlet utenfor EU.

Skriptet oppretter også et standardprosjekt, `<navn>-project`. Assistenten bruker det ikke, for den kaller
deploymentene på ressursen direkte. Men Foundry-portalen krever et prosjekt før den viser deployments, kvote og
forbruk, og uten det ber portalen om å opprette et («Create a project to continue»).

Ressursen opprettes med nøkkeltilgang og offentlig endepunkt, fordi assistenten trenger begge. Stopper en Azure
Policy det, får dere beskjed om det. Opprett da ressursen manuelt etter virksomhetens regler, og bruk
[alternativ B](#alternativ-b-bruk-en-foundry-ressurs-dere-setter-opp-selv).

## Tilgangsstyring i Prosjektportalen

| Innstilling (Globale innstillinger) | Betydning |
| --- | --- |
| `UseAssistant` («Ta i bruk Prosjektportalen assistenten») | `1` viser Assistent-knappen. |
| `RequireAssistantAccess` | `1` begrenser assistenten til brukere med tilgang. |
| `AssistantAccessMode` | `group` (medlem av SharePoint-gruppen **Assistentbrukere**), `role` (prosjektadminrolle med tilgangen *Assistenttilgang*) eller `both`. |
| `PortfolioAccessGroups` (i AssistantConfig) | SharePoint-grupper som får porteføljeoperasjoner. Nye installasjoner har `["Porteføljeadministratorer"]` (`["Portfolio administrators"]` på engelsk) ferdig utfylt. Uten feltet får Porteføljeadministratorer og eierne av porteføljeområdet dem; en utfylt liste erstatter det, så eierne må stå i lista for å beholde tilgangen. Områdesamlingsadministratorer får dem alltid. |
| `DisabledOperations` (i AssistantConfig) | Operasjoner som skjules for alle, i begge scope, f.eks. `["ProjectLogo", "PortfolioEarlyWarning"]`. Tom eller manglende = alt på. Nøklene står på [Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten#operasjonsnøkler-for-disabledoperations). |

Hvordan `group`, `role` og `both` slår ut på portefølje- og prosjektområder, og hvordan rollene settes opp, står på
[Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten#hvem-ser-knappen).

## Allerede satt opp fra før?

Var assistenten i bruk før 2.0, mangler du sannsynligvis bare to ting: registreringen hos oss (steg 4) og en fornyet
admin-consent. Du trenger **ikke** sette opp Key Vault og modeller på nytt.

Kjør samme skript som over, men **uten** AI-parametrene. Da hopper det over Key Vault, secrets og modelltest, og gjør
kun godkjenninger og tilgangsomfang:

```powershell
# Se hva som mangler, uten å endre noe
./Setup-PPAssistant.ps1 -HubUrl https://<tenant>.sharepoint.com/sites/<hub> -Preflight

# Kjør for ekte
./Setup-PPAssistant.ps1 -HubUrl https://<tenant>.sharepoint.com/sites/<hub>
```

Skriptet skriver ut hvilken modus det kjører i, kontrollerer de tre godkjenningene – klientapp → API,
API → SharePoint, og API → Graph `Tasks.Read` – og åpner consent-siden bare hvis noe mangler.

Tenanter som ble satt opp før september 2026 mangler typisk `Tasks.Read`. Da svarer Planner-oppgaver
`consent_required` mens alt annet virker.

Er ikke virksomheten registrert hos oss ennå, gjør [steg 4](#steg-4-send-informasjon-til-prosjektportalen-teamet).

## Valgfritt: sette prosjektlogo (AllSites.FullControl)

Assistenten kan generere logoforslag og sette valgt logo på prosjektområdet. **Å generere** forslag virker alltid.
**Å sette** logoen krever at appen «Prosjektportalen Assistent» har den delegerte SharePoint-tillatelsen
`AllSites.FullControl`.

Den deles **ikke ut som standard** – dere velger selv om dere vil ha den. Tillatelsen er **delegert**: assistenten
får aldri mer tilgang enn den påloggede brukeren selv har, og bare områdeeiere kan endre logoen.

Vil dere ha funksjonen:

```powershell
# ved førstegangsoppsett
./Setup-PPAssistant.ps1 ... -GrantSharePointFullControl

# eller senere, uten AI-parametrene – da røres verken Key Vault eller secrets
./Setup-PPAssistant.ps1 -HubUrl https://<tenant>.sharepoint.com/sites/<hub> -GrantSharePointFullControl
```

Uten den er knappen «Angi logo for prosjektet» deaktivert, med en forklaring i assistenten. Resten virker som normalt.
Knappen ved siden av, «Lagre i Områderessurser», virker uten tillatelsen: den legger bildet i områdets
Områderessurser (SiteAssets) uten å endre logoen. En eier kan da laste ned bildet og sette det under tannhjulet →
**Endre utseende** → **Topptekst**.
Angrer dere: `-RemoveSharePointFullControl`.

## Feilsøking

| Melding | Sannsynlig årsak | Løsning |
| --- | --- | --- |
| «Assistenten er ikke registrert for virksomheten» / «Virksomheten deres er ikke registrert …» / `tenant_not_onboarded` | Prosjektportalen-teamet har ikke registrert tenanten ennå (eller feil tenant-id). | Fullfør steg 4 og vent på bekreftelse. |
| «Assistenten er deaktivert for virksomheten» / `tenant_disabled` | Registreringen er deaktivert. | Kontakt support@prosjektportalen.no. |
| `ai_configuration_incomplete` | En av de seks secretene mangler – **eller** API-et får ikke lest vaulten i det hele tatt: manglende rolletildeling, RBAC-propagering (opptil ~10 min), vault med nettverksbegrensning, feil vault-navn sendt til oss, eller slettet vault. | Kjør skriptet igjen. Sjekk at «Prosjektportalen Assistent» har *Key Vault Secrets User* på vaulten. Vent 10 min. Sjekk vaultens nettverksinnstillinger. Bekreft vault-navnet i steg 4. |
| «Konfigurasjonen mangler et felt» / `ApiScope mangler i assistent-konfigurasjonen` | AssistantConfig mangler `ApiScope`, typisk fordi bare deler av JSON-en fra steg 3 ble limt inn. | Legg inn JSON-en fra steg 3 og tøm nettleserbufferen. |
| «Assistenten venter på godkjenning» / `consent_required` / `AADSTS65001` | Admin-consent mangler eller er gitt før siste endring. Gjelder ofte kun Planner-oppgaver: tenanter satt opp før september 2026 mangler Graph `Tasks.Read`, og da virker alt annet. | Kjør skriptet uten AI-parametrene, eller med `-ForceConsent`. |
| `AADSTS50194` | `TenantId` i AssistantConfig stemmer ikke med tenanten. | Rett `TenantId` (skriptet skriver ut riktig verdi). |
| `missing_bearer_token` / `invalid_token` | Ikke pålogget, popup blokkert, eller feil `TenantId`. | Tillat popup, last siden på nytt, sjekk `TenantId`. |
| «Å sette logoen krever tillatelsen `AllSites.FullControl` …» | Tillatelsen er av som standard i 2.0. | Kjør med `-GrantSharePointFullControl`, eller lev med begrensningen – resten virker. |
| «Vi finner ikke rettigheten Behandle nettsted …» | Appen har `AllSites.FullControl`, men du er ikke eier av prosjektområdet. | Be en områdeeier sette logoen, eller om å bli lagt til som eier. |
| Assistent-knappen vises ikke | `UseAssistant` ≠ `1`, buffer i nettleser, eller tilgangsstyring slår inn. | Sjekk innstillingene over; tøm buffer; sjekk gruppemedlemskap/rolle. |
| Skript: `Chat-deploymenten svarte ikke (401/404)` | Feil nøkkel (401) eller feil deployment-navn/endepunkt (404). | Kontroller verdiene fra steg 1. |
| Skript: 403 ved skriving av secret | Du mangler *Key Vault Secrets Officer* på vaulten. | Gi deg selv rollen, vent noen minutter, kjør igjen. |
| Skript: vault-navnet er «opptatt» | En slettet (soft-deleted) vault har samme navn. | Gjenopprett den eller velg nytt navn. |
| Skript: `Get-AzContext` ikke gjenkjent | Az-modulene lastet ikke (versjonskonflikt). | Ny `pwsh`-sesjon, ev. `Update-Module Az.Accounts, Az.KeyVault, Az.Resources -Force`. |
| Foundry: «Insufficient quota» ved deployment | Ingen TPM-kvote for modellen i valgt region/abonnement. | Lavere kapasitet (`-FoundryChatCapacity`), annen region (se Quota-bladet), mindre modell i gpt-5-familien, eller be om kvoteøkning. Global Standard har mer kvote, men behandler forespørslene også utenfor EU. |
| Skript: «Azure-tilgang – du har ikke lov til å …» eller `does not have authorization to perform action` | Du mangler rolle i Azure på ressursgruppen eller abonnementet. Gjelder også Global Administrator, som bare er en Entra ID-rolle. | Be om **Owner** på ressursgruppen (eller abonnementet). En Global Administrator kan gi seg selv tilgang under Entra ID → Egenskaper → «Tilgangsadministrasjon for Azure-ressurser». |
| Skript: `not registered to use namespace 'Microsoft.KeyVault'` (eller `Microsoft.CognitiveServices`) | Ressursleverandøren er ikke registrert på abonnementet, og du har bare tilgang på ressursgruppen. | Be eieren av abonnementet registrere den (Abonnement → Resource providers → Register), og kjør skriptet igjen med samme parametre. |
| Skript: kvoten vises som UKJENT | Du mangler **Cognitive Services Usages Reader** på abonnementet. | Ingenting å gjøre – kvoten kontrolleres når modellene opprettes. Vil dere ha den med i forhåndssjekken, be om rollen. |
| Skript: `RequestDisallowedByPolicy` ved opprettelse av Foundry-ressursen | En Azure Policy stopper den, typisk tillatte regioner, krav om nøkkelfri tilgang eller privat nettverk. | Prøv en tillatt region med `-FoundryLocation`. Krever policyen nøkkelfri tilgang eller privat nettverk: opprett ressursen etter virksomhetens regler og bruk alternativ B i steg 1. |
| Skript: Foundry-navnet er «allerede i bruk» | Navnet er subdomenet i endepunktet og globalt unikt i Azure, på tvers av kunder. | Utelat `-FoundryName` for standardnavnet `pp365-<tenantnavn>-ai`, eller velg et annet. |
| Assistenten bruker gamle modeller etter nytt oppsett | Registreringen peker fortsatt til den gamle vaulten. | Be support@prosjektportalen.no oppdatere vault-navnet, se steg 4. |

## Vedlikehold

- **Rotere nøkkel / bytte modell:** kjør oppsettsskriptet igjen med nye verdier – det oppdaterer kun det som er endret.
  Med `-ProvisionFoundry` bytter du modell med `-FoundryChatModel <modell>`. Da opprettes en ny deployment, og
  `modelName` oppdateres. Den gamle deploymenten blir stående til du sletter den i Foundry-portalen.
- **Fornye godkjenninger:** kjør skriptet uten AI-parametrene – da røres verken Key Vault eller secrets.
- **Slå av assistenten:** sett `UseAssistant` til `0`.
- **Avslutte:** be support@prosjektportalen.no deaktivere registreringen, fjern rolletildelingen på vaulten, og slett
  enterprise-appen «Prosjektportalen Assistent» i Entra ID.

## Alle innstillingene

Hva hver innstilling gjør, alle feltene i AssistantConfig, operasjonsnøklene for `DisabledOperations` og
noen vanlige oppsett står samlet på [Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten).

## Vedlegg: manuelt oppsett uten skript

<details>
<summary>Vis stegene</summary>

Gjør steg 1 (alternativ B) og 3–5 over som beskrevet. Skriptets del (steg 2) gjøres slik:

**a) Key Vault.** Opprett (eller bruk) en Key Vault med RBAC-tilgangsmodell. Noter navnet.

![Key Vault](./setup-ai/media/image3.png)

**b) Secrets.** Legg inn disse secretene (navnene må være eksakt slik):

| Navn | Verdi |
| --- | --- |
| `apiBase` | Endepunkt-roten, f.eks. `https://<ressurs>.services.ai.azure.com` (uten `/openai/v1`) |
| `apiKey` | API-nøkkelen |
| `modelName` | Deployment-navnet for chatmodellen |
| `apiBaseImages`, `apiKeyImages`, `modelNameImages` | Tilsvarende for bildemodellen (valgfritt) |

![Secret](./setup-ai/media/image8.png) ![Secret-liste](./setup-ai/media/image9.png)

**c) Admin-consent.** Som Entra-administrator, åpne (bytt inn din tenant-id):

```
https://login.microsoftonline.com/<tenant-id>/adminconsent?client_id=b999a3f6-a817-41f9-a2ec-f695f59151f5&redirect_uri=https://pp365-ai-d2dge4fqc2bhbba9.norwayeast-01.azurewebsites.net/consent-done
```

Godkjenn. Du lander på en side som bekrefter at godkjenningen er fullført.
Dette gir consent til både «Prosjektportalen Assistent» og API-appens SharePoint-tilgang.

Tenant-id finner du i Entra ID → Overview, eller via `https://login.microsoftonline.com/<tenant>.onmicrosoft.com/v2.0/.well-known/openid-configuration` (`issuer`-feltet).

**d) Lesetilgang til vaulten.** Entra ID → Enterprise applications → **Prosjektportalen Assistent** → noter *Object ID*.
Key Vault → Access control (IAM) → Add role assignment → **Key Vault Secrets User** → velg appen via Object ID.

![Enterprise app](./setup-ai/media/image16.png) ![Rolletildeling](./setup-ai/media/image18.png)

**e) (Valgfritt) AllSites.FullControl** for «sett som prosjektlogo»: gis som en delegert tillatelse på appen
«Prosjektportalen Assistent» mot *Office 365 SharePoint Online* med tenant-omfattende consent. Den er av som standard –
enklest via `-GrantSharePointFullControl` på skriptet; manuelt via Graph (`oauth2PermissionGrants`) eller be
Prosjektportalen-teamet om bistand.

**f) Send informasjon til Prosjektportalen-teamet** (steg 4) med tenant-id, tenantnavn, hub-URL, vault-navn og virksomhetsnavn.

</details>
