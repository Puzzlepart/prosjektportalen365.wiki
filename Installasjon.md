## Installasjon ved hjelp av installasjonsskriptet

Det er greit å være klar over at dersom du har flere instanser av Prosjektportalen i tenanten bør alle Prosjektportalen-instanser oppgraderes når Prosjektportalen skal oppgraderes. Dette skyldes at flere komponenter i løsningen deles på tvers av PP-instanser, slik som app-pakkene. Unntaket er installasjoner i ulike kanaler (se neste avsnitt). Oppgraderingen gjøres på samme måte som for installasjon, men ved at skriptet kjøres med -Upgrade switchen. Skriptet kjøres per instans av Prosjektportalen-installasjonen. 

### Om kanaler

Kanaler er en måte å kunne ha flere installasjoner av Prosjektportalen samtidig på ulike versjoner. Dersom du benytter deg av ulike kanaler (main og test) så kan kanal-instansene oppgraderes uavhengig av hverandre. Du kan for eksempel installere neste versjon i et område i test-kanal, mens produksjon fortsatt kjører gjeldende versjon. Dette er en fin måte å kunne teste neste release i en egen installasjon før produksjon oppgraderes.

### Hente siste pakke

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen du skal laste ned har navn på formatet `pp365-<versjon>.zip`, for eksempel `pp365-1.14.0.zip`. Pakker for andre kanaler har kanalnavnet til slutt, for eksempel `pp365-1.14.0-test.zip`. Om du er usikker skal du laste ned pakken uten kanalnavn, markert med rød pil under. Pakken markert med gul pil er installasjonspakken for testkanalen.

![Eksempel på riktig pakke](releases.png)

I denne installasjonspakken finner du følgende filer

* Mappen 'Apps': Inneholder apper som installeres til app-katalogen i tenanten
* Mappen 'PnP.PowerShell': PnP PowerShell filene som brukes for å kommunisere med SharePoint Online
* Mappen 'Scripts': Inneholder scripts som brukes av installasjonsskriptet. Inneholder også et eget oppgraderingsskript som kjøres on-demand.
* Mappen 'SiteScripts': Inneholder konfigurasjon for Prosjektområdemal (site scripts og site designs)
* Mappen 'Templates': Inneholder en pakke med konfigurasjon for porteføljeområdet samt andre støttepakker som brukes av installasjonsskriptet
* Filen Install.ps1: PowerShell-skriptet som installerer løsningen
* Filene Resources.en-US.resx og Resources.no-NB.resx: Ressursfiler for språkvariasjoner av løsningen
* Filen SearchConfiguration.xml: Søkekonfigurasjon for Prosjektportalen som lastes automatisk opp til søketjenesten i SharePoint Online

### Forutsetninger

* PowerShell 7 er tilgjengelig for installasjon
* Brukeren det installeres med er SharePoint Admin
* Brukeren det installeres med er Term Store Admin (se steg 1 under)
* Det finnes et appkatalogområde i tenanten (se steg 2 under), som brukeren må ha tilgang til
* En Global Administrator eller Application Administrator kan godkjenne PnP Prosjektportalen-appen før installasjon (se steg 3a under)
* En global admin kan godkjenne API-forespørsler etter installasjon


### Steg 1: Verifiser termlager

I SharePoint admin-senteret, sjekk at termlageret er på riktig språk (sannsynligvis bør standardspråk være på norsk. Organisasjonen bør selv vurdere hva som er riktig). Verifiser også at brukeren som skal installere løsningen er Administrator for termlager.

PS: For å endre språk må man først sette administrator og lagre siden.

![termlager](termlager.png)

### Steg 2: Verifiser app-katalogen

I SharePoint admin-senteret, gå til More Features og velg "Apps". Bekreft at området eksisterer eller vent på at det blir satt opp første gang.

### Steg 3: Klargjøring av PowerShell

Prosjektportalen installeres med et PowerShell-script som kjøres lokalt på maskinen som skal installere løsningen. For å kjøre scriptet kreves det at det gis tilgang til å kjøre PowerShell-script. Dette kan gjøres ved å åpne PowerShell og kjøre følgende kommando:

```powershell
Set-ExecutionPolicy RemoteSigned
```

eller

```powershell
Set-ExecutionPolicy Unrestricted
```

Merk at oppdateringer og installasjoner må gjøres med PowerShell 7.

### Steg 3a: Oppsett av PnP Prosjektportalen app for installasjon

Fra 9. september 2024 kreves det godkjenning av en ny app-registrering ved installasjon eller oppgradering av Prosjektportalen. Dette skyldes at den tidligere PnP Management Shell-appen ikke lenger er tilgjengelig. PnP Prosjektportalen-appen må godkjennes av en Global Administrator eller Application Administrator. Godkjenningsprosessen vil automatisk starte ved installasjon. 

![image](./apppermissionsrequested.png)

Denne løsningen er en app-registrering, og ikke en selvstendig applikasjon som kjører autonomt med egne rettigheter. App-registreringen gir skriptene mulighet til å kjøre på vegne av en bruker, ved bruk av delegerte rettigheter. Dette betyr at appen arver rettighetene fra brukeren som initierer skriptet, og kun får tilgang til ressursene brukeren selv har tillatelser til som er innenfor brukerens eksisterende tilgangsnivåer. Det er verdt å merke seg at appen ikke gir Prosjektportalen-teamet noe innsyn eller tilgang til deres miljø.

Les mer om endringene som tredde i kraft fra september 2024:

- [Register an Entra ID Application to use with PnP PowerShell](https://pnp.github.io/powershell/articles/registerapplication.html)
- [PnP PowerShell og Endringer i autentiseringsmetode PnP PowerShell](https://puzzlepart.com/blogg/endringer-i-autentiseringsmetode-pnp-powershell).

 PnP PowerShell benytter API-er som krever at det finnes en app-registrering i Entra ID som tillater at modulen blir kjørt overhodet. Dette er en fordel, siden dere kan ved et senere tidspunkt fjerne appen igjen og dermed skru av muligheten til å kjøre PnP PowerShell mot deres Tenant. Ved at det er delegerte rettigheter er det kun de rettighetene brukeren har i det de kjører scriptet som blir brukt.

 Merk at dersom man ikke ønsker å godkjenne PnP Prosjektportalen-appen er det fullt mulig å registrere sin egen app for Interactive login, og angi denne IDen til installasjonsskriptet. Metoden for å gjøre dette er å først kjøre

```powershell
Register-PnPEntraIDAppForInteractiveLogin -ApplicationName "Min virksomhet PnP Interactive Login" -Tenant minvirksomhet.onmicrosoft.com -Interactive
```

Deretter må man gjennom en consent-runde for å først logge inn med en global/application admin, deretter for å godkjenne den nye appregistreringen. Merk at kommandoen over også tillater å spesifisere andre rettigheter, dersom man f.eks. ønsker å gi appen færre rettigheter enn default. Etter at appregistreringen er etablert er det viktig å ta vare på clientid som kommer som output fra kommandoen over. Ta vare på den i et passordvelv eller lignende, den kan brukes for videre kommunikasjon med virksomhetens Microsoft 365, inkludert fremtidige oppgraderinger av Prosjektportalen. Denne clientid kan brukes rett inn i Prosjektportalen-installasjonsskriptet, eksempel:

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -ClientId "<client-id fra din app-registrering>"
```

### Steg 3b: Installer løsningen med PowerShell

Kjør Install.ps1 med riktige parametere, se eksempler og mer detaljer nedenfor. 

**Eksempel 1**

Installerer Prosjektportalen til /sites/prosjektportalen.

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen"
```

**Eksempel 2**

Installerer Prosjektportalen til /sites/prosjektportalen og bruker en egen app-registrering for å autentisere (se steg 3a).

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -ClientId "<client-id fra din app-registrering>"
```

**Eksempel 3**

Installerer Prosjektportalen til /sites/prosjektportalen. Skipper loading av PnP PowerShell fordi det allerede er installert på maskinen

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -SkipLoadingBundle
```

**Eksempel 4**

Installerer Prosjektportalen til /sites/pp-eng. Installerer engelsk versjon av Prosjektportalen

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/pp-eng" -Language English
```

**Eksempel 5**

Oppgraderer Prosjektportalen (/sites/prosjektportalen)

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -Upgrade
```

### Install.ps1 Syntaks

```powershell
Install.ps1 -Url <String>
            [-Title <String>]
            [-ClientId <String>]
            [-Language <String>]
            [-SkipTemplate]
            [-SkipTaxonomy]
            [-SkipSiteDesign]
            [-SkipDefaultSiteDesignAssociation]
            [-SkipAppPackages]
            [-SkipSiteCreation]
            [-SkipSearchConfiguration]
            [-SkipLoadingBundle]
            [-SkipPingback]
            [-Upgrade]
            [-UpgradeExcludeHandlers <String[]>]
            [-SiteDesignName <String>]
            [-SiteDesignDescription <String>]
            [-SiteDesignDescriptionChannel <String>]
            [-SiteDesignSecurityGroupId <String>]
            [-TenantAppCatalogUrl <String>]
            [-Tenant <String>]
            [-CertificateBase64Encoded <String>]
            [-CI]
```

**Parametere**

Parameter|Type|Påkrevd|Beskrivelse
---------|----|-------|-----------
|Url|String|True|URL for portalområdet.|
|Title|String|False|Tittel for portalområdet. Om ingenting spesifiseres, brukes 'Prosjektportalen'.|
|ClientId|String|False|Client ID av Entra ID applikasjonen brukt for interactive logins. Default brukes multi-tenant Prosjektportalen appen.|
|SkipTemplate|switch|False|Ikke installer malverk. Brukes gjerne om du allerede har lagt på malverket.|
|SkipTaxonomy|switch|False|Ikke installer taksonomi. Brukes gjerne om du allerede har lagt på taksonomien.|
|SkipSiteDesign|switch|False|Ikke installer site design og site scripts. Brukes gjerne om du allerede har installert disse.|
|SkipDefaultSiteDesignAssociation|switch|False|Ikke sett standard site design association.|
|SkipAppPackages|switch|False|Ikke installert app-pakker. Brukes gjerne om du allerede har installert disse.|
|SkipSiteCreation|switch|False|Ikke opprett området. Brukes om du har opprettet dette selv.|
|SkipSearchConfiguration|switch|False|Ikke importer søkekonfigurasjon.|
|SkipLoadingBundle|switch|False|Hvis du har PnP-PowerShell installert på maskinen allerede, kan du droppe å laste PnP-PowerShell fra installasjonspakken.|
|Upgrade|switch|False|Hvis du skal oppgradere en eksisterende installasjon.|
|SiteDesignName|String|False|Navn på Site Design. Om ingenting spesifiseres, brukes 'Prosjektområde'.|
|SiteDesignDescription|String|False|Beskrivelse for Site Design.|
|SiteDesignDescriptionChannel|String|False|Beskrivelse for Site Design for kanal-installasjoner.|
|SiteDesignSecurityGroupId|String|False|Sikkerhetsgruppe ID om du vil styre hvem som skal kunne opprette prosjektområder.|
|TenantAppCatalogUrl|String|False|URL til app-katalogen. Kan være grei å bruke dersom du nettopp har opprettet en app-katalog.|
|Language|String|False|Definer English eller Norwegian. Default Norwegian.|
|CI|switch|False|Brukt av Continuous Integration.|
|Tenant|String|False|Tenant i tilfelle sertifikatbasert autentisering.|
|CertificateBase64Encoded|String|False|Base64-kodet sertifikat for sertifikatbasert autentisering.|
|UpgradeExcludeHandlers|String[]|False|Hvilke handlers som skal ekskluderes ved oppgradering. Standard: `Navigation`, `SupportedUILanguages` og `Files`.|
|SkipPingback|switch|False|Ikke send installasjonsmeldingen til Prosjektportalen-teamet (fra versjon 1.15). Se under.|

**Installasjonsmelding.** På slutten av installasjonen sender skriptet én melding til Prosjektportalen-teamet, slik at
teamet ser hvilke versjoner som er i bruk: adressen til porteføljeområdet, versjon, kanal, tidspunkt og navnene på
parameterne som ble brukt. Fra versjon 1.15 inneholder den ingen brukernavn og ingen parameterverdier, og
`-SkipPingback` slår den av. Se også [Grunnlag for DPIA og ROS](Grunnlag-for-DPIA-og-ROS).

### Steg 4: Manuelle steg etter installasjonen

#### API-administrasjon

Global admin må godkjenne tre API-forespørsler (`Directory.Read.All`, `User.Read.All` og `Group.ReadWrite.All` mot Microsoft Graph) på siden API-administrasjon i SharePoint admin-senteret. URL vil være på formen https://tenant-admin.sharepoint.com/_layouts/15/online/AdminHome.aspx#/webApiPermissionManagement.

![Godkjenn API-forespørsler](apiadmin_approve.png)

For mer informasjon rundt API-forespørselene som må godkjennes sjekk ut [API‐godkjenninger](https://github.com/Puzzlepart/prosjektportalen365/wiki/API%E2%80%90godkjenninger), for å lese om hvorfor og hva de forskjellige API-ene brukes til.

#### Verifiser hvem som kan gjøre hub-tilknytning

Global admin / SharePoint admin må angi tilganger til hvem som kan assosiere Prosjektområdene med Prosjektportalen-hubområdet. Dette gjøres under "Active sites"/"Aktive områder" i SharePoint admin senteret, URL vil være på formen https://tenant-admin.sharepoint.com/_layouts/15/online/AdminHome.aspx#/siteManagement. Velg Prosjektportalen-hubsiten og velg "Hub" --> "Rediger innstillinger for hubområde".

![Rediger innstillinger for hubområde](hubpermissions.png)

Gi tilgang til de som skal kunne knytte prosjekter til hubområdet, du kan f.eks. velge Microsoft 365-gruppen som ble opprettet som en del av porteføljeområdet, eller "Employees" for å gi alle muligheten.

![Rediger innstillinger for hubområde](hubpermissions2.png)

#### Verifisering

Gå til porteføljeområdet og sjekk at løsningen er installert og du ikke får noen feilmeldinger.
