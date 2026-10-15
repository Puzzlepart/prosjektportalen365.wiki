# Oppsett av Prosjektportalen Assistenten

> ### Kom du hit fra meldingen «virksomheten deres er ikke registrert»?
>
> Da er ingenting ødelagt. Assistenten ble oppdatert til **versjon 2.0** 15. september 2026, og hver virksomhet må
> registreres én gang før KI-handlingene virker. Resten av Prosjektportalen er upåvirket.
>
> Jobben tar under en halvtime og krever en Microsoft 365-administrator. Veiledningen under er alt dere trenger,
> og selve registreringen hos oss er gratis – send opplysningene til **setup@prosjektportalen.no**.
>
> Vil dere at vi gjør jobben sammen med dere, er det en konsulenttjeneste vi fakturerer.
> Kontakt **kontakt@prosjektportalen.no** for avtale.

**Prosjektportalen Assistenten** er en KI-assistent integrert i Prosjektportalen. Den er **avslått som standard**
ved installasjon og oppgradering, og slås på per porteføljeområde etter oppsettet under.

**Nytt i 2.0:** hvert API-kall autentiseres nå med den påloggede brukerens egen Entra-pålogging, i stedet for en delt
nøkkel. Det er en sikkerhetsforbedring, men den forutsetter at virksomheten registreres hos Prosjektportalen-teamet
(steg 4). Var assistenten satt opp før 2.0, se [Allerede satt opp fra før?](#allerede-satt-opp-fra-før).

Assistenten driftes av Prosjektportalen-teamet. Du trenger ikke hoste noe selv – men du **tar med dine egne
KI-modeller og din egen Key Vault** (nye eller eksisterende). Et PowerShell-skript gjør Azure- og Entra-delen for deg;
resten er to innstillinger i Prosjektportalen og én e-post til oss.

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
| Microsoft Foundry-ressurs med modell-deployments | Eier av Azure-abonnement (opprett, eller bruk eksisterende) |
| Key Vault (opprette, skrive secrets, gi appen lesetilgang) | **Owner** eller **User Access Administrator** på abonnementet/ressursgruppen. Skriptet oppretter vault og ressursgruppe ved behov og tildeler deg selv *Key Vault Secrets Officer* før det skriver secrets. Bruker du en eksisterende vault, må du ha *Key Vault Secrets Officer* på den. |
| Admin-consent for «Prosjektportalen Assistent» | **Global Administrator**, **Privileged Role Administrator** eller **Cloud Application Administrator** i Entra ID |
| Innstillinger i Prosjektportalen | Eier av porteføljeområdet (hub-siten) |
| Arbeidsstasjon | PowerShell 7 + modulene `Az.Accounts`, `Az.KeyVault`, `Az.Resources` |

Ofte er dette to personer: én med Azure/Entra-rettigheter (kjører skriptet) og én Prosjektportalen-eier (limer inn
konfigurasjonen). Skriptet kan kjøres av begge i fellesskap.

## Kostnader

Du betaler for eget forbruk i Microsoft Foundry (tokens/bilder) og for Key Vault (ubetydelig). Erfaringen er at
kostnadene er beskjedne og avhenger av antall brukere og bruksmønster. Ingenting hostes av deg utover dette.

**Bistand fra oss.** Denne veiledningen, skriptet og selve registreringen av virksomheten er gratis. Trenger dere at vi
gjør oppsettet for dere, feilsøker i deres miljø eller bistår utover dette, er det en konsulenttjeneste vi fakturerer
etter avtale.

| Hva | Hvor |
| --- | --- |
| Registrering av virksomheten, og spørsmål om selve oppsettet | setup@prosjektportalen.no |
| Avtale om bistand, priser og konsulenttimer | **kontakt@prosjektportalen.no** |

---

## Steg 1: Klargjør Microsoft Foundry (modeller)

Du kan bruke en eksisterende Foundry-ressurs, eller opprette en ny etter
[Microsofts veiledning](https://learn.microsoft.com/en-us/azure/foundry/what-is-foundry).

![Foundry-ressurs](./setup-ai/media/image1.png)

Du trenger:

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
> samme familie (`gpt-5.6-luna`), eller be om kvoteøkning i Quota-bladet.

Noter fra Foundry-portalen, for chat (og eventuelt bilder):

- **Endepunkt-roten** – f.eks. `https://<ressurs>.services.ai.azure.com` eller `https://<ressurs>.openai.azure.com`.
  **Ikke** ta med `/openai/v1`, `deployments` eller `api-version` – skriptet avviser det.
- **API-nøkkelen**
- **Deployment-navnet**

Alle tre står i Foundry-portalens «Call … in code»-dialog for deploymenten. Merk at endepunktet der vises **med**
`/openai/v1` på slutten — det er roten foran den skriptet skal ha:

![Endepunkt, nøkkel og deployment-navn i Foundry](./setup-ai/media/image7a.png)

## Steg 2: Kjør oppsettsskriptet

Skriptet [`Setup-PPAssistant.ps1`](https://github.com/Puzzlepart/prosjektportalen365/blob/main/Install/Scripts/Setup-PPAssistant.ps1)
gjør følgende – og er trygt å kjøre flere ganger (det endrer bare det som avviker, og skriver aldri ut nøkler):

1. Validerer endepunktet og tester chatmodellen med ett lite kall.
2. Finner tenant-id fra hub-URL-en.
3. Gir **admin-consent** for «Prosjektportalen Assistent» – nettleseren åpnes én gang, du godkjenner som administrator
   og lander på en bekreftelsesside. Samme godkjenning dekker API-appens SharePoint-tilgang og Microsoft Graph
   `Tasks.Read`, som brukes til å vise Planner-oppgaver i prosjektet.
4. Skriver secretene `apiKey`, `apiBase`, `modelName` (og `apiKeyImages`, `apiBaseImages`, `modelNameImages`) til
   din Key Vault. Finnes ikke vaulten, opprettes den (standardnavn `pp365-<tenant>-kv`, ressursgruppe
   `rg-prosjektportalen` – opprettes også ved behov). Oppgi `-KeyVaultName` for å bruke en eksisterende.
5. Gir deg selv **Key Vault Secrets Officer** (for å kunne skrive) og «Prosjektportalen Assistent» rollen
   **Key Vault Secrets User** (for å kunne lese) på vaulten. RBAC-propagering kan ta noen minutter – skriptet venter.
6. Rapporterer hvilken SharePoint-tillatelse appen har. `AllSites.FullControl` – som kun trengs for
   «sett som prosjektlogo» – deles **ikke** ut automatisk; be om den med `-GrantSharePointFullControl`
   (se [Valgfritt: sette prosjektlogo](#valgfritt-sette-prosjektlogo-allsitesfullcontrol)).
7. Skriver ut konfigurasjonen du skal lime inn i Prosjektportalen (steg 3) og informasjonen du sender oss (steg 4).

Utelater du AI-parametrene, hopper skriptet over modelltesten, Key Vault og secretene (punkt 1, 4 og 5). Det er
modusen for en virksomhet som allerede er satt opp – se [Allerede satt opp fra før?](#allerede-satt-opp-fra-før).

Kjør i PowerShell 7 (installer moduler første gang med `Install-Module Az.Accounts, Az.KeyVault, Az.Resources -Scope CurrentUser`):

```powershell
Invoke-WebRequest https://raw.githubusercontent.com/Puzzlepart/prosjektportalen365/main/Install/Scripts/Setup-PPAssistant.ps1 -OutFile Setup-PPAssistant.ps1

./Setup-PPAssistant.ps1 `
  -HubUrl https://<tenant>.sharepoint.com/sites/<hub> `
  -KeyVaultName <vault-navn> `              # valgfri – utelat for standardnavn
  -ChatApiBase https://<ressurs>.services.ai.azure.com `
  -ChatApiKey (Read-Host -AsSecureString "Chat-nøkkel") `
  -ChatDeployment gpt-5.6-terra `
  -ImagesApiBase https://<bilderessurs>.services.ai.azure.com `
  -ImagesApiKey (Read-Host -AsSecureString "Bilde-nøkkel") `
  -ImagesDeployment gpt-image-1.5 `
  -CustomerName "<Virksomhet>"
```

- Egen ressursgruppe/region for ny vault: `-ResourceGroupName <rg> -Location <region>`. Vil du *ikke* at skriptet
  skal opprette noe: `-NoCreate`.
- Uten bildemodell: dropp de tre `-Images*`-parametrene (logo-generering blir da utilgjengelig).
- Vil du bare se om alt er på plass, uten å endre noe: `-Preflight`.

### Skriptet spør før det gjør noe

Alt før bekreftelsen er lesing. Først kjøres en forhåndssjekk som samler **alle** funn i én kjøring — mangler både
nøkkelen og en rolle, ser du begge med én gang, i stedet for å rette én ting av gangen. Med `-Preflight` stopper
skriptet etter den. Deretter kommer en oppsummering med de **oppløste** verdiene — ikke det du skrev, men det skriptet
faktisk fant:

![Forhåndssjekk og oppsummering før noe skrives](./setup-ai/media/SetupAI-Full.png)

En linje merket **MANGLER** stopper kjøringen, med et forslag til fiks under. **ADVARSEL** gjør det ikke. I eksempelet
over er chat-deploymenten `gpt-4o`, og skriptet advarer fordi navnet ikke inneholder `gpt-5`: alt virker, men
filvedlegg (PDF) blir utilgjengelig i assistenten.

Oppsummeringen viser hub-URL, tenant, kontoen du er logget inn med og abonnementet, og under «Dette blir gjort» hva
som faktisk skjer: om vaulten opprettes eller gjenbrukes, hvilke secrets som skrives, endepunkt og deployment for
chat- og bildemodellen, og hvilken rolle appen får på vaulten. Uten AI-parametre står Key Vault og secrets som
«hoppes over». Eksempelet er kjørt med `-WhatIf`, så skriptet viser hva det ville gjort uten å gjøre det.

**Les de tre linjene om tenant, konto og Key Vault.** Det er der du oppdager at du er logget inn i feil tenant, eller
er i ferd med å skrive secrets til en annen vault enn den dere mente. Svarer du noe annet enn `j`, er ingenting endret.

Etter bekreftelsen rapporterer skriptet hvert steg etter hvert som det gjøres: admin-consent (nettleseren åpnes med
lenken som vises), Key Vault, secrets, lesetilgangen for «Prosjektportalen Assistent» og hvilken SharePoint-tilgang
appen har:

![Kjøringen etter bekreftelsen](./setup-ai/media/SetupAI-Full-cont.png)

Til slutt skriver det ut det du trenger til steg 3 og 4 — konfigurasjonen som limes inn i Prosjektportalen, og blokken
som sendes til oss. Den kommer i begge moduser:

![Konfigurasjon og hand-off til Prosjektportalen-teamet](./setup-ai/media/SetupAI-Confirmation.png)

Kjører du uovervåket, hopp over spørsmålet med `-SkipConfirmation` — men ikke første gang mot en ny tenant.

Kan du ikke kjøre skriptet? Se [Vedlegg: manuelt oppsett](#vedlegg-manuelt-oppsett-uten-skript).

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

   Har du allerede andre nøkler der (f.eks. `PortfolioAccessGroups`), behold dem og legg til `TenantId` og `ApiScope`.
   Feltet `KeyVaultName` fra eldre oppsett kan stå, men brukes ikke lenger. Alle feltene, også de
   valgfrie, står på [Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten#assistantconfig).

   ![AssistantConfig](./setup-ai/media/image12.png)

3. Sett **«Ta i bruk Prosjektportalen assistenten»** til `1`.

> Innstillingene caches i nettleseren. Vent noen minutter eller tøm nettleserens applikasjonsbuffer før du tester.

## Steg 4: Send informasjon til Prosjektportalen-teamet

Prosjektportalen-teamet må registrere tenanten din før assistenten svarer (til da får brukerne meldingen
`tenant_not_onboarded`). Send blokken skriptet skrev ut til **setup@prosjektportalen.no** med emne
**`Assistent: <Virksomhet>`**. Den inneholder:

- virksomhetsnavn
- tenant-id og tenantnavn (`<tenant>.onmicrosoft.com`)
- hub-URL
- navn på Key Vault
- om bildemodell er satt opp

Du får bekreftelse på e-post når registreringen er gjort.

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
   **Vis prosjektportefølje**, **Lag styringsrapport**, **Tidligvarsel**, **Spør porteføljen** med flere.
6. Kjør **Vis prosjektportefølje**. Den henter prosjektene med siste status.

> Ser du ingen porteføljeoperasjoner, er det tilgangsstyring og ikke oppsettet. Uten `PortfolioAccessGroups` krever
> de at du er områdesamlingsadministrator på huben, eier av porteføljeområdet eller medlem av
> **Porteføljeadministratorer** (**Portfolio Managers** på engelsk installasjon) — se
> [Tilgangsstyring](#tilgangsstyring-i-prosjektportalen) for hvordan `PortfolioAccessGroups` overstyrer det.

![Verifisering](./setup-ai/media/image19.png)

Eksempel på en KI-handling («Opprett listeinnhold») med forslag klare til å legges inn:

![Opprett listeinnhold](./setup-ai/media/image20.png)

## Tilgangsstyring i Prosjektportalen

| Innstilling (Globale innstillinger) | Betydning |
| --- | --- |
| `UseAssistant` («Ta i bruk Prosjektportalen assistenten») | `1` viser Assistent-knappen. |
| `RequireAssistantAccess` | `1` begrenser assistenten til brukere med tilgang. |
| `AssistantAccessMode` | `group` (medlem av SharePoint-gruppen **Assistentbrukere**), `role` (prosjektadminrolle med tilgangen *Assistenttilgang*) eller `both`. |
| `PortfolioAccessGroups` (i AssistantConfig) | SharePoint-grupper som får porteføljeoperasjoner. Anbefalt: `["Porteføljeadministratorer"]`. Uten feltet får Porteføljeadministratorer/Portfolio Managers og eierne av porteføljeområdet dem. Områdesamlingsadministratorer får dem alltid. |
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
./Setup-PPAssistant.ps1 -HubUrl https://<tenant>.sharepoint.com/sites/<hub> -WhatIf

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
| «Virksomheten deres er ikke registrert …» / `tenant_not_onboarded` | Prosjektportalen-teamet har ikke registrert tenanten ennå (eller feil tenant-id). Dette er den vanligste meldingen etter oppgraderingen til 2.0. | Fullfør steg 4 og vent på bekreftelse. Er dere allerede satt opp fra før, se [Allerede satt opp fra før?](#allerede-satt-opp-fra-før). |
| `tenant_disabled` | Registreringen er deaktivert. | Kontakt setup@prosjektportalen.no. |
| `ai_configuration_incomplete` | En av de seks secretene mangler – **eller** API-et får ikke lest vaulten i det hele tatt: manglende rolletildeling, RBAC-propagering (opptil ~10 min), vault med nettverksbegrensning, feil vault-navn sendt til oss, eller slettet vault. | Kjør skriptet igjen. Sjekk at «Prosjektportalen Assistent» har *Key Vault Secrets User* på vaulten. Vent 10 min. Sjekk vaultens nettverksinnstillinger. Bekreft vault-navnet i steg 4. |
| `ApiScope mangler i assistent-konfigurasjonen` | AssistantConfig mangler `ApiScope` (eldre oppsett). | Legg inn JSON-en fra steg 3 og tøm nettleserbufferen. |
| `consent_required` / `AADSTS65001` | Admin-consent mangler eller er gitt før siste endring. Gjelder ofte kun Planner-oppgaver: tenanter satt opp før september 2026 mangler Graph `Tasks.Read`, og da virker alt annet. | Kjør skriptet uten AI-parametrene, eller med `-ForceConsent`. |
| `AADSTS50194` | `TenantId` i AssistantConfig stemmer ikke med tenanten. | Rett `TenantId` (skriptet skriver ut riktig verdi). |
| `missing_bearer_token` / `invalid_token` | Ikke pålogget, popup blokkert, eller feil `TenantId`. | Tillat popup, last siden på nytt, sjekk `TenantId`. |
| «Å sette logoen krever tillatelsen `AllSites.FullControl` …» | Tillatelsen er av som standard i 2.0. | Kjør med `-GrantSharePointFullControl`, eller lev med begrensningen – resten virker. |
| «Vi finner ikke rettigheten Behandle nettsted …» | Appen har `AllSites.FullControl`, men du er ikke eier av prosjektområdet. | Be en områdeeier sette logoen, eller om å bli lagt til som eier. |
| Assistent-knappen vises ikke | `UseAssistant` ≠ `1`, buffer i nettleser, eller tilgangsstyring slår inn. | Sjekk innstillingene over; tøm buffer; sjekk gruppemedlemskap/rolle. |
| Skript: `Chat-deploymenten svarte ikke (401/404)` | Feil nøkkel (401) eller feil deployment-navn/endepunkt (404). | Kontroller verdiene fra steg 1. |
| Skript: 403 ved skriving av secret | Du mangler *Key Vault Secrets Officer* på vaulten. | Gi deg selv rollen, vent noen minutter, kjør igjen. |
| Skript: vault-navnet er «opptatt» | En slettet (soft-deleted) vault har samme navn. | Gjenopprett den eller velg nytt navn. |
| Skript: `Get-AzContext` ikke gjenkjent | Az-modulene lastet ikke (versjonskonflikt). | Ny `pwsh`-sesjon, ev. `Update-Module Az.Accounts, Az.KeyVault, Az.Resources -Force`. |
| Foundry: «Insufficient quota» ved deployment | Ingen TPM-kvote for modellen i valgt region/abonnement. | Global Standard-deployment, annen region (se Quota-bladet), mindre modell i gpt-5-familien, eller be om kvoteøkning. |

## Vedlikehold

- **Rotere nøkkel / bytte modell:** kjør oppsettsskriptet igjen med nye verdier – det oppdaterer kun det som er endret.
- **Fornye godkjenninger:** kjør skriptet uten AI-parametrene – da røres verken Key Vault eller secrets.
- **Slå av assistenten:** sett `UseAssistant` til `0`.
- **Avslutte:** be setup@prosjektportalen.no deaktivere registreringen, fjern rolletildelingen på vaulten, og slett
  enterprise-appen «Prosjektportalen Assistent» i Entra ID.

## Alle innstillingene

Hva hver innstilling gjør, alle feltene i AssistantConfig, operasjonsnøklene for `DisabledOperations` og
noen vanlige oppsett står samlet på [Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten).

## Vedlegg: manuelt oppsett uten skript

<details>
<summary>Vis stegene</summary>

Gjør steg 1 og 3–5 over som beskrevet. Skriptets del (steg 2) gjøres slik:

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
