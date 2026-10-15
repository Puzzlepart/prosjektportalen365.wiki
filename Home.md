<!-- ⚠️ This README has been generated from the file(s) ".HOME" ⚠️--><p align="center">
  <img src="https://github.com/Puzzlepart/prosjektportalen365/blob/main/assets/pp365_logo.png" alt="Logo" width="119" height="119" />
</p> <p align="center">
  <b>Prosjektportalen er en samhandlingsløsning for Microsoft 365. Prosjektportalen er basert på Difis Prosjektveiviser. Dette er en implementasjon av Prosjektportalen for Microsoft 365, der porteføljeområdet settes opp som et hub-område og hvert prosjekt opprettes som en Microsoft 365 gruppe.  </b></br>
  <sub><sub>
</p>

<br />


<details>
<summary>📖 Table of Contents</summary>


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#table-of-contents)

## ➤ Table of Contents

* [➤ Om Prosjektportalen](#-om-prosjektportalen)
* [➤ Fotavtrykk i Microsoft 365](#-fotavtrykk-i-microsoft-365)
	* [➤ Oppsett i Microsoft 365](#-oppsett-i-microsoft-365)
* [➤ Om datatilgjengelighet, rettigheter og tilganger](#-om-datatilgjengelighet-rettigheter-og-tilganger)
	* [➤ Hvem kan se hva, og hvor?](#-hvem-kan-se-hva-og-hvor)
		* [På porteføljeområdet](#p-portefljeomrdet)
		* [I prosjektene](#i-prosjektene)
* [➤ Installasjonsveiledning](#-installasjonsveiledning)
	* [➤ Installasjon ved hjelp av installasjonsskriptet](#-installasjon-ved-hjelp-av-installasjonsskriptet)
		* [Om kanaler](#om-kanaler)
		* [Hente siste pakke](#hente-siste-pakke)
		* [Forutsetninger](#forutsetninger)
		* [Steg 1: Verifiser termlager](#steg-1-verifiser-termlager)
		* [Steg 2: Verifiser app-katalogen](#steg-2-verifiser-app-katalogen)
		* [Steg 3: Klargjøring av PowerShell](#steg-3-klargjring-av-powershell)
		* [Steg 3a: Oppsett av PnP Prosjektportalen app for installasjon](#steg-3a-oppsett-av-pnp-prosjektportalen-app-for-installasjon)
		* [Steg 3b: Installer løsningen med PowerShell](#steg-3b-installer-lsningen-med-powershell)
		* [Install.ps1 Syntaks](#installps1-syntaks)
		* [Steg 4: Manuelle steg etter installasjonen](#steg-4-manuelle-steg-etter-installasjonen)
			* [API-administrasjon](#api-administrasjon)
			* [Verifiser hvem som kan gjøre hub-tilknytning](#verifiser-hvem-som-kan-gjre-hub-tilknytning)
			* [Verifisering](#verifisering)
* [➤ Oppgradering](#-oppgradering)
	* [➤ Steg 1: Oppgrader løsningen med PowerShell](#-steg-1-oppgrader-lsningen-med-powershell)
		* [Eksempel på script for oppgradering](#eksempel-p-script-for-oppgradering)
	* [➤ Steg 2 (optional): Oppgrader eksisterende prosjekter med PowerShell](#-steg-2-optional-oppgrader-eksisterende-prosjekter-med-powershell)
		* [Eksempel på skriptkjøring](#eksempel-p-skriptkjring)
* [➤ Hva blir påvirket ved oppgradering](#-hva-blir-pvirket-ved-oppgradering)
	* [➤ Lister](#-lister)
		* [Maloppsett](#maloppsett)
		* [Planneroppgaver](#planneroppgaver)
		* [Hjelpeinnhold](#hjelpeinnhold)
		* [Prosjektadministrasjonstilganger](#prosjektadministrasjonstilganger)
		* [Prosjektinnholdskolonner](#prosjektinnholdskolonner)
		* [Prosjektkolonner](#prosjektkolonner)
		* [Tillatelseskonfigurasjon](#tillatelseskonfigurasjon)
	* [➤ Områdekolonner](#-omrdekolonner)
	* [➤ Innholdstyper](#-innholdstyper)
	* [➤ Konfigurasjon](#-konfigurasjon)
* [➤ Feilsøking av løsningen etter installasjon](#-feilsking-av-lsningen-etter-installasjon)
	* [➤ Du ser ikke 'Opprett område'-knappen på porteføljeområdet](#-du-ser-ikke-opprett-omrde-knappen-p-portefljeomrdet)
		* [Hva annet kan vi gjøre?](#hva-annet-kan-vi-gjre)
	* [➤ Du ser ikke alle prosjektene i porteføljeområdet](#-du-ser-ikke-alle-prosjektene-i-portefljeomrdet)
* [➤ Tilpasninger i Prosjektportalen](#-tilpasninger-i-prosjektportalen)
	* [➤ Egne prosjektegenskaper](#-egne-prosjektegenskaper)
	* [➤ Tillatelseskonfigurasjon](#-tillatelseskonfigurasjon)
	* [➤ Funksjonalitet](#-funksjonalitet)
		* [Forutsetninger](#forutsetninger-1)
	* [➤ Konfigurasjon gjøres med følgende steg:](#-konfigurasjon-gjres-med-flgende-steg)
		* [Opprett SharePoint gruppe på Porteføljeområdet](#opprett-sharepoint-gruppe-p-portefljeomrdet)
		* [Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'](#legge-til-et-tilhrende-element-i-listen-tillatelseskonfigurasjon)
		* [Legge til brukere i SharePoint gruppen](#legge-til-brukere-i-sharepoint-gruppen)
* [➤ PP Assistenten](#-pp-assistenten)
</details>


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#om-prosjektportalen)

# ➤ Om Prosjektportalen

Løsningen er åpen kildekode uten lisensiering og bindinger, og alle står fritt til å ta løsningen i bruk og bruke den så mye som de ønsker. Merk at dette er ikke er et produkt som noen selger, og løsningen har derfor ingen garantier om feilretting, tid til retting av feil, oppgradering til nyere versjoner eller support. Vi tilbyr forvaltningsavtale for kunder som ønsker en slik sikkerhet, ta kontakt med [tarjei.ormestoyl@crayon.no](mailto:tarjei.ormestoyl@crayon.no).


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#fotavtrykk-i-microsoft-365)

# ➤ Fotavtrykk i Microsoft 365
Løsningen settes opp i kundens egen tenant, og har ikke avhengigheter til eksterne tjenester utenfor Microsoft 365. Løsningen bruker heller ikke Azure eller Power Automate som standard.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#oppsett-i-microsoft-365)

## ➤ Oppsett i Microsoft 365

Følgende blir installert i Microsoft 365-tenanten:
1. En Microsoft 365 gruppe settes opp som porteføljeområde og blir et hub-område for prosjektene
2. Site script og site design installeres i tenanten og blir tilgjengelig som områdemal for samhandling. Merk at tilgangen til områdemalen kan begrenses til en AD-gruppe med PowerShell-konfigurasjon.
3. App-pakker lastes opp i app-katalogen - disse inkluderer API-forespørsler som må godkjennes av Global Admin.
4. Taksonomigruppe med termset og Søkemappinger i søketjenesten på tenant-nivå.

[_[Fotavtrykk i Microsoft 365](Fotavtrykk-i-Microsoft-365)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#om-datatilgjengelighet-rettigheter-og-tilganger)

# ➤ Om datatilgjengelighet, rettigheter og tilganger
Prosjektområder settes opp som egne Microsoft 365 grupper, og dataene i prosjektet blir tilhørende området. Teams-samtaler, dokumenter, Planner-oppgaver, listelementer osv. er kun tilgjengelig for personer som har tilgang til prosjektet. Videre er det ikke mulig med "lesetilgang" til Teams og Planner, derfor krever dette medlemstilgang i prosjektet. Prosjektegenskaper lagres også i prosjektet, men synkroniseres opp til en sentral liste på porteføljeområdet. Dette gjøres automatisk i bakgrunnen av en bruker med tilgang. Prosjektstatuser lagres også i en liste på porteføljeområdet. På grunn av dette anbefaler vi at brukere av Prosjektportalen som skal rapportere prosjektegenskaper og prosjektstatus også får medlemstilgang på porteføljeområdet. Av samme grunn bør man ikke skrive sensitiv informasjon i Prosjektinformasjon eller Prosjektstatus, da dette vil være tilgjengelig for alle som har tilgang på porteføljeområdet.

[_[Om datatilgjengelighet, rettigheter og tilganger](Datatilgjengelighet-rettigheter-og-tilganger)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hvem-kan-se-hva-og-hvor)

## ➤ Hvem kan se hva, og hvor?
### På porteføljeområdet

- Medlemmer og eiere av porteføljeområdet vil på forsiden se prosjektene de er medlemmer eller eiere av. Man kan se på dette som "Mine prosjekter".
- Medlemmer av porteføljeområdet vil på porteføljeoversikten se prosjektene de er medlemmer eller eiere av, samt "Offentlige" ("Public") prosjekter (Microsoft 365 grupper)
- Eiere av porteføljeområdet vil på porteføljeoversikten se alle prosjekter. De får kun navigert til prosjektene de er medlemmer eller eiere av, samt "Offentlige" prosjekter
- Medlemmer og eiere av porteføljeområdet vil på de andre oversiktsidene se innhold fra prosjektene de er medlemmer eller eiere av, samt "Offentlige" ("Public") prosjekter
- Medlemmer av SharePoint-gruppen "Porteføljeinnsyn" vil på porteføljeoversikten se alle prosjekter. De får kun navigert til prosjektene de er medlemmer eller eiere av, samt "Offentlige" prosjekter

### I prosjektene

I prosjektene gjelder vanlig Microsoft 365 rettighetskonfigurasjon.

[_[Hvem kan se hva, og hvor?](Hvem-kan-se-hva,-og-hvor)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#installasjonsveiledning)

# ➤ Installasjonsveiledning

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#installasjon-ved-hjelp-av-installasjonsskriptet)

## ➤ Installasjon ved hjelp av installasjonsskriptet

Det er greit å være klar over at dersom du har flere instanser av Prosjektportalen i tenanten bør alle Prosjektportalen-instanser oppgraderes når Prosjektportalen skal oppgraderes. Dette skyldes at flere komponenter i løsningen deles på tvers av PP-instanser, slik som app-pakkene. Unntaket er installasjoner i ulike kanaler (se neste avsnitt). Oppgraderingen gjøres på samme måte som for installasjon, men ved at skriptet kjøres med -Upgrade switchen. Skriptet kjøres per instans av Prosjektportalen-installasjonen. 

### Om kanaler

Kanaler er en måte å kunne ha flere installasjoner av Prosjektportalen samtidig på ulike versjoner. Dersom du benytter deg av ulike kanaler (main og test) så kan kanal-instansene oppgraderes uavhengig av hverandre. Du kan for eksempel installere versjon 1.12 i et område i test-kanal, mens produksjon kjører versjon 1.10. Dette er en fin måte å kunne teste neste release i en egen installasjon før produksjon oppgraderes.

### Hente siste pakke

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen du skal laste ned har navn på format pp365-v.v.v.kanal.zip. Om du er usikker skal du laste ned pakken uten kanalnavn, markert med rød pil under. Pakken markert med gul pil er intallasjonspakken for testkanalen.

![Eksempel på riktig pakke](releases.png)

I denne installasjonspakken finner du følgende filer

* Mappen 'Apps': Inneholder apper som installeres til app-katalogen i tenanten
* Mappen 'PnP.PowerShell': PnP PowerShell filene som brukes for å kommunisere med SharePoint Online
* Mappen 'Scripts': Inneholder scripts som brukes av installasjonsskriptet. Inneholder også et eget oppgraderingsskript som kjøres on-demand.
* Mappen 'SiteScripts': Inneholder konfigurasjon for Prosjektområdemal (site scripts og site designs)
* Mappen 'Templates': Inneholder en pakke med konfigurasjon for porteføljeområdet samt andre støttepakker som brukes av installasjonsskriptet
* Filen Install.ps1: PowerShell-skriptet som installerer løsningen
* Filene Resources.en-US.resx og Resources.nb-NO.resx: Ressursfiler for språkvariasjoner av løsningen
* Filen SearchConfiguration.ps1: Søkeknofigurasjon for Prosjektportalen som lastes automatisk opp til søketjenesten i SharePoint Online

### Forutsetninger

* PowerShell 7 er tilgjengelig for installasjon
* Brukeren det installeres med er SharePoint Admin
* Brukeren det installeres med er Term Store Admin (se steg 1 under)
* Det finnes et appkatalogområde i tenanten (se steg 2 under), som brukeren må ha tilgang til
* En global admin kan godkjenne Prosjektportalen Multi-tenant appen før installasjon (se steg 3a under)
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

Denne løsningen er en app-registrering, og ikke en selvstendig applikasjon som kjører autonomt med egne rettigheter. App-registreringen gir skriptene mulighet til å kjøre på vegne av en bruker, ved bruk av delegerte rettigheter. Dette betyr at appen arver rettighetene fra brukeren som initierer skriptet, og kun får tilgang til ressursene brukeren selv har tillatelser til som er innenfor brukerens eksisterende tilgangsnivåer. Det er verdt å merke seg at appen ikke gir oss i Puzzlepart noe innsyn eller tilgang til deres miljø.

Les mer om endringene som tredde i kraft fra september 2024:

- [Register an Entra ID Application to use with PnP PowerShell](https://pnp.github.io/powershell/articles/registerapplication.html)
- [PnP PowerShell og Endringer i autentiseringsmetode PnP PowerShell](https://puzzlepart.com/blogg/endringer-i-autentiseringsmetode-pnp-powershell).

 Denne modulen benytter API'er som krever at vi har en registrering i AD som tillater at appen blir kjørt overhode. Dette er en fordel, siden dere kan ved et senere tidspunkt fjerne appen igjen og dermed skru av muligheten til å kjøre PnP PowerShell mot deres Tenant. Ved at det er delegerte rettigheter er det kun de rettighetene brukeren har i det de kjører scriptet som blir brukt.

 Merk at dersom man ikke ønsker å godkjennne PnP Prosjektportalen-appen er det fullt mulig å registrere sin egen app for Interactive login, og angi denne IDen til installasjonsskriptet. Metoden for å gjøre dette er å først kjøre

```powershell
Register-PnPEntraIDAppForInteractiveLogin -ApplicationName "Min virksomhet PnP Interactive Login" -Tenant minvirksomhet.onmicrosoft.com -Interactive
```

Deretter må man gjennom en consent-runde for å først logge inn med en global/application admin, deretter for å godkjenne den nye appregistreringen. Merk at kommandoen over også tillater å spesifiere andre rettigheter, dersom man f.eks. ønsker å gi appen færre rettigheter enn default. Etter at appregistreringen er etablert er det viktig å ta vare på clientid som kommer som output fra kommandoen over. Ta vare på den i et passordvelv eller lignende, den kan brukes for videre kommunikasjon med virksomhetens Microsoft 365, inkludert fremtidige oppgraderinger av Prosjektportalen. Denne clientid kan brukes rett inn i Prosjektportalen-installasjonsskriptet, eksempel:

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -ClientId "da6c31a6-b557-4ac3-9994-7315da06ea3a"
```

### Steg 3b: Installer løsningen med PowerShell

Kjør Install.ps1 med riktige parametere, se eksempler og mer detaljer nedenfor. 

**Eksempel 1**

Installerer Prosjektportalen til /sites/prosjektportalen.

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen"
```

**Eksempel 2**

Installerer Prosjektportalen til /sites/prosjektportalen og bruker en egen App Registrering for å autentisere.

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -ClientId "da6c31a6-b557-4ac3-9994-7315da06ea3a"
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
Install.ps1 [-Url <String>]
            [-Title <String>]
            [-GenericCredential <String>]
            [-ClientId <switch>]
            [-Language <String>]
            [-SkipTemplate <switch>]
            [-SkipSiteDesign <switch>]
            [-SkipAppPackages <switch>]
            [-SkipSiteCreation <switch>]
            [-SkipSearchConfiguration <switch>]
            [-SkipLoadingBundle <switch>]
            [-Upgrade <String>]
            [-SiteDesignName <String>]
            [-SiteDesignSecurityGroupId <String>]
            [-TenantAppCatalogUrl <String>]
```

**Parametere**

Parameter|Type|Required|Description
---------|----|--------|-----------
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
|Tenant|String|False|Tenant i tilfelle sertifikat-basert autentisering.|
|CertificateBase64Encoded|String|False|Base64 encoded sertifikat.|
|IncludeBAContent|switch|False|Inkluder Bygg & Anlegg innhold (kun ved oppgradering).|
|UpgradeExcludeHandlers|String[]|False|Hvilke handlers som skal ekskluderes ved oppgradering.|
|SkipPingback|switch|False|Ikke send installasjonsmeldingen til Prosjektportalen-teamet (fra versjon 1.15). Se under.|

**Installasjonsmelding.** På slutten av installasjonen sender skriptet én melding til Prosjektportalen-teamet, slik at
teamet ser hvilke versjoner som er i bruk: adressen til porteføljeområdet, versjon, kanal, tidspunkt og navnene på
parameterne som ble brukt. Fra versjon 1.15 inneholder den ingen brukernavn og ingen parameterverdier, og
`-SkipPingback` slår den av. Se også [Grunnlag for DPIA og ROS](Grunnlag-for-DPIA-og-ROS).

### Steg 4: Manuelle steg etter installasjonen

#### API-administrasjon

Global admin må godkjenne to API-forespørsler på API Administrasjon-siden under SharePoint i Office 365 admin center. URL vil være på formen https://tenant-admin.sharepoint.com/_layouts/15/online/AdminHome.aspx#/webApiPermissionManagement.

![Godkjenn API-forespørsler](apiadmin_approve.png)

For mer informasjon rundt API-forespørselene som må godkjennes sjekk ut [API‐godkjenninger](https://github.com/Puzzlepart/prosjektportalen365/wiki/API%E2%80%90godkjenninger), for å lese om hvorfor og hva de forskjellige API-ene brukes til.

#### Verifiser hvem som kan gjøre hub-tilknytning

Global admin / SharePoint admin må angi tilganger til hvem som kan assosiere Prosjektområdene med Prosjektportalen-hubområdet. Dette gjøres under "Active sites"/"Aktive områder" i SharePoint admin senteret, URL vil være på formen https://tenant-admin.sharepoint.com/_layouts/15/online/AdminHome.aspx#/siteManagement. Velg Prosjektportalen-hubsiten og velg "Hub" --> "Rediger innstillinger for hubområde".

![Rediger innstillinger for hubområde](hubpermissions.png)

Gi tilgang til de som skal kunne knytte prosjekter til hubområdet, du kan f.eks. velge Office 365 gruppen som ble opprettet som en del av porteføljeområdet, eller "Employees" for å gi alle muligheten.

![Rediger innstillinger for hubområde](hubpermissions2.png)

#### Verifisering

Gå til porteføljeområdet og sjekk at løsningen er installert og du ikke får noen feilmeldinger.


[_[Installasjonsveiledning](Installasjon)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#oppgradering)

# ➤ Oppgradering
Denne siden beskriver hvordan Prosjektportalen oppgraderes. Les gjerne gjennom [Installasjonsbeskrivelsen](https://github.com/Puzzlepart/prosjektportalen365/wiki/Installasjon) for forutsetninger og mer detaljer om installasjonsskriptet.

Det kan være lurt å ta en sjekk på hva som kan blir påvirket ved en oppgradering, sjekk ut [Hva blir påvirket ved oppgradering](#hva-blir-påvirket-ved-oppgradering).

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen du skal laste ned har navn på format pp365-X.X.X.XXXXXXX.zip. Eksempel:

![Eksempel på riktig pakke](releases.png)


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#steg-1-oppgrader-lsningen-med-powershell)

## ➤ Steg 1: Oppgrader løsningen med PowerShell

Kjør Install.ps1 med riktige parametere, se eksempler og mer detaljer nedenfor. I hovedsak er forskjellen at oppgradering kjøres med -Upgrade parameteren. Dette sikrer at man unngår endringer på taksonomi, overskriving av standarddata, duplikater og andre problemer som kan oppstå dersom installasjonen kjøres flere ganger.

### Eksempel på script for oppgradering

Oppgrader Prosjektportalen til /sites/prosjektportalen.

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -Upgrade
```


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#steg-2-optional-oppgrader-eksisterende-prosjekter-med-powershell)

## ➤ Steg 2 (optional): Oppgrader eksisterende prosjekter med PowerShell

Dette skriptet ble introdusert i versjon 1.3.1 for å støtte oppgradering av eksisterende prosjekter. Skriptet gjør følgende

1. Henter ut alle siter knyttet til Prosjektportalen-huben
2. Spør om brukeren som kjører skriptet skal legges til som admin på alle siter
3. Forsøker å oppgradere site for site med endringer (se oversikt i tabell under)
4. Spør om brukeren som kjører skriptet skal fjernes som admin fra alle siter

Kjør skriptet Scripts/UpgradeAllSitesToLatest.ps1. Dette kjøres med parameteren PortfolioUrl som er URL til Prosjektportalen-instansen som skal oppgraderes. Skriptet må kjøres med en konto som har SharePoint admin rollen. Skriptet støtter bare å connecte med -Interactive parameteren.

### Eksempel på skriptkjøring

```PowerShell
.\UpgradeAllSitesToLatest.ps1 -PortfolioUrl "https://tenant.sharepoint.com/sites/prosjektportalen"
```


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hva-blir-pvirket-ved-oppgradering)

# ➤ Hva blir påvirket ved oppgradering

Ved oppgradering av Prosjektportalen blir områdekolonner, innholdstyper og noe listeinnhold påvirket. Det er viktig å være klar over hva som blir påvirket ved oppgradering, under følger en oversikt over hva som blir påvirket.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#lister)

## ➤ Lister

Det er en rekke lister som blir påvirket ved oppgradering. Dette er lister som følger med Prosjektportalen og som er nødvendige for at Prosjektportalen skal fungere som forventet. Noe av innholdet i disse listene blir tilbakestilt til standardverdier.

* [Maloppsett](#maloppsett)
* [Planneroppgaver](#planneroppgaver)
* [Hjelpeinnhold](#hjelpeinnhold)
* [Prosjektadministrasjonstilganger](#prosjektadministrasjonstilganger)
* [Prosjektinnholdskolonner](#prosjektinnholdskolonner)
* [Prosjektkolonner](#prosjektkolonner)
* [Tillatelseskonfigurasjon](#tillatelseskonfigurasjon)

### Maloppsett

Malene: `Standardmal`, `Overordnet mal`, `Programmal`, `Byggprosjekt`, `Anleggsprosjekt` blir resatt til standard. Hvis noen av disse malene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Dersom ingen av deres maler er satt til standard, vil `Standardmal` blir satt som standard mal i listen.

### Planneroppgaver

Oppgaver, hvor `Tittel` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse oppgavene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Grunnen til dette er introduksjonen av rekkefølge i oppgavelisten.

### Hjelpeinnhold

Hjelpennhold, hvor `Tittel` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Grunnen til dette er for å få med eventuelle endringer gjort på hjelpeinnholdet for de ulike sidene.

### Prosjektadministrasjonstilganger

Prosjektadministrasjonstilganger, hvor `Tittel` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Grunnen til dette er for å få med eventuelle endringer som er gjort på tilgangene.

### Prosjektinnholdskolonner

Prosjektinnholdskolonner, hvor `Internt feltnavn` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Internt feltnavn`, vil de bli gjenopprettet. Dette gjøres for å inkludere eventuelle endringer som er gjort på kolonnene.

### Prosjektkolonner

Prosjektkolonner, hvor `Internt feltnavn` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Internt feltnavn`, vil de bli gjenopprettet. I denne listen styres det hvilke kolonner som skal vises på prosjektstatussiden, hva som skal vises på prosjektets forside og hvilke kolonner som skal vises i porteføljeoversikten. Dersom det er gjort tilpasninger er det viktig å være klar over at dette blir tilbakestilt.

### Tillatelseskonfigurasjon

Tillatelseskonfigurasjon, hvor `SharePoint gruppenavn` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `SharePoint gruppenavn`, vil de bli gjenopprettet. Dette gjøres for å inkludere eventuelle endringer som er gjort på tilgangene.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#omrdekolonner)

## ➤ Områdekolonner

Alle områdekolonner som følger med Prosjektportalen blir tilbakestilt til standardverdier.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#innholdstyper)

## ➤ Innholdstyper

Alle innholdstyper som følger med Prosjektportalen blir tilbakestilt til standard. Dette betyr at rekkefølgen på områdekolonner tilbakestilles. Egne områdekolonner som er lagt til i innholdstypene vil ikke bli fjernet, men legger seg i bunnen av innholdstypen.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#konfigurasjon)

## ➤ Konfigurasjon

Risiko- og mulighetsmatrise oppsett `standard-konfigurasjon.json` filen vil bli overskrevet ved oppgradering.


[_[Oppgraderingsveiledning](Oppgradering)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#feilsking-av-lsningen-etter-installasjon)

# ➤ Feilsøking av løsningen etter installasjon
Prosjektportalen er installert, men du har noen utfordringer eller opplever problemer. Dette kan du da gjøre:

1. Se om problemet du opplever er beskrevet på denne siden
2. Se om problemet er beskrevet blant [aktive issues](https://github.com/Puzzlepart/prosjektportalen365/issues)
3. Se om problemet er beskrevet blant [lukkede issues](https://github.com/Puzzlepart/prosjektportalen365/issues?q=is%3Aissue+is%3Aclosed). Dersom det er tilfellet må du kanskje oppgradere til siste versjon.
4. Registrer en [ny issue](https://github.com/Puzzlepart/prosjektportalen365/issues/new). Inkluder gjerne feilmeldinger og skjermbilder som forklarer problemet.
5. Eventuelt send en e-post til [tarjei.ormestoyl@crayon.no](mailto:tarjei.ormestoyl@crayon.no)


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#du-ser-ikke-opprett-omrde-knappen-p-portefljeomrdet)

## ➤ Du ser ikke 'Opprett område'-knappen på porteføljeområdet

Se [issue #129](https://github.com/Puzzlepart/prosjektportalen365/issues/129) for en forklaring på problemet og [Manage Site Creation på Technet](https://docs.microsoft.com/en-us/sharepoint/manage-site-creation) for hvordan dette konfigureres. Office 365 admin har slått av at alle brukere kan opprette områder, og dette kan være en god ting. Likevel oppstår det et problem når man vil opprette prosjektområder fra Prosjektportalen og ikke har denne muligheten. Når dette er slått av betyr det at Office 365 admins eller SharePoint admins må opprette prosjektområdene manuelt fra SharePoint admin center eller via PowerShell og deretter knytte området til Prosjektportalen-hubområdet.

### Hva annet kan vi gjøre?

Det finnes noen alternativer for å tilgjengeligjøre prosjektområdeopprettelse til brukere.

1. Alle brukere får tilgang til å lage områder og grupper. Innstillingen nevnt over endres altså tilbake. Dette vil ikke være aktuelt for mange organiasjoner
2. Brukerne som skal kunne opprette prosjekter (og andre rom) gis tilgang til dette (IT må gjøre dette administrativt). Se [Azure Active Directory cmdlets for configuring group settings](https://docs.microsoft.com/nb-no/azure/active-directory/users-groups-roles/groups-settings-cmdlets#template-settings). Merk at dette krever Azure AD Premium P1 lisenser for brukere som skal opprette områder.
3. Brukere får tilgang til å bestille rom fra en liste, IT oppretter basert på bestillingen. Det opprettes en bestillingsliste på prosjektporteføljeområdet som gir brukere tilgang til å "bestille" prosjektområder. Det settes opp en Flow som sender en e-post til O365/SP administrator med informasjon om bestillingen. O365/SP admin oppretter manuelt området.
4. Brukere får tilgang til å bestille rom fra en liste, rommet blir opprettet vha. en automatisert rutine. Det må settes opp en liste og Logic App som oppretter området og legger på hub-tilknytning.

Ta gjerne kontakt med oss på [tarjei.ormestoyl@crayon.no](mailto:tarjei.ormestoyl@crayon.no) dersom dere ønsker bistand eller råd knyttet til dette.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#du-ser-ikke-alle-prosjektene-i-portefljeomrdet)

## ➤ Du ser ikke alle prosjektene i porteføljeområdet

Du ser bare prosjektene du selv har tilgang til, enten som medlem eller eier. Av og til kan prosjekter som er slettet fortsatt ligge i listen over Prosjekter. Slett de isåfall derfra også.


[_[Feilsøking av løsningen etter installasjon](Feilsøking-etter-installasjon)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#tilpasninger-i-prosjektportalen)

# ➤ Tilpasninger i Prosjektportalen
_Det er mulig å gjøre en rekke tilpasninger i Prosjektportalen. Her kommer diverse guider på det som kan konfigureres og skrues på._


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#egne-prosjektegenskaper)

## ➤ Egne prosjektegenskaper
Det er mulig å legge til sine egne prosjektegenskaper i tillegg til de som kommer med når man installerer Prosjektportalen.

![image-20210317221642891](assets/image-20210317221642891.png)

Man legger til en ny prosjektegenskap (_ett nytt felt_) ved å legge til en områdekolonne på innholdstypen `Prosjekt`på porteføljeområdet. Innholdstypen finner du på følgende link: https://{tenant}.sharepoint.com/sites/{prosjektportalen}/_layouts/15/ManageContentType.aspx?ctype=0x0100805E9E4FEAAB4F0EABAB2600D30DB70C 

`{tenant}`og `{url}` avhenger av hvor Prosjektportalen er installert.

For at feltet skal synkroniseres til prosjektene må feltet ligge i gruppen **Egendefinerte kolonner for Prosjektportalen**. Det er også viktig å passe på at feltnavnet ikke blir for langt grunnet begrensninger i platformen (Microsoft 365). 

Kolonnenavnet som brukes når man oppretter feltet i SharePoint blir det vi kaller **det interne feltnavnet**. Det er viktig at lengden på det interne feltnavnet ikke er over **25** tegn. 

Det er derfor anbefalt å gjøre det på følgende måte:

- Opprett feltet med et kortere kolonnenavn uten mellomrom
- Rediger feltet og sett ønsket kolonnenavn for feltet - det interne feltnavnet vil ikke endre seg

**Eksempel**

Du vil legge til valuta-feltet **Støtte fra Difi**.

1. Opprett feltet med kolonnenavn **StotteDifi** og gruppe **Egendefinerte kolonner for Prosjektportalen**
2. Rediger feltet og sett kolonnenavn til **Støtte fra Difi**
3. Feltet blir synkronisert til nye prosjekter neste gang du gjør en endring på egenskapene


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#tillatelseskonfigurasjon)

## ➤ Tillatelseskonfigurasjon

Med 'Tillatelseskonfigurasjon' åpnes det opp for muligheten til å gi brukere en generell tilgang til alle prosjekter.

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#funksjonalitet)

## ➤ Funksjonalitet
Ved opprettelse av et nytt prosjekt vil det bli opprettet en SharePoint gruppe i det nye prosjektet.
Gruppens navn, medlemmer og deres rettighet i det nye prosjektet styres ut fra oppsettet som gjøres på 'Porteføljeområdet'

### Forutsetninger
* Tilgangen er sentralt styrt fra Porteføljeområdet og gis til alle prosjekter ved opprettelse.
* Allerede opprettede prosjekter vil måtte oppdateres manuelt.
* Siden dette gjøres kun ved opprettelse av prosjektet vil endringer som gjøres i det enkelte prosjektet etter opprettelsen ikke bli korrigert tilbake til utgangspunktet.
* Ingen endringer på konfigurasjonen vil ha tilbakevirkende kraft på eksisterende prosjekter
> Unntaket er der hvor det benyttes AD grupper som medlemmer i den sentrale gruppen. Her vil naturlig nok endringer som gjøres inne i selve AD gruppen slå gjennom til alle prosjekter hvor AD gruppen har blitt lagt til.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#konfigurasjon-gjres-med-flgende-steg)

## ➤ Konfigurasjon gjøres med følgende steg:
(rekkefølgen dette gjøres i er ikke viktig)
* Opprett SharePoint gruppe på Porteføljeområdet
* Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'
* Legge til brukere i SharePoint gruppen

### Opprett SharePoint gruppe på Porteføljeområdet
En ny SharePoint gruppe opprettes fra https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/_layouts/15/user.aspx

* Velg 'Opprett gruppe'
* Gi gruppen et valgfritt navn (navnet benyttes i neste steg)
* Øvrige valg og innstillinger kan la stå som default
 
 
 
### Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'
Et nytt element legges til i listen 'Tillatelseskonfigurasjon' som nås fra konfigurasjonssiden på https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/SitePages/Konfigurasjon.aspx
(Eller denne direkte lenken: https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/Lists/Tillatelseskonfigurasjon/AllItems.aspx)

* Inne i listen 'Tillatelseskonfigurasjon' velger du '+Ny'

Det nye elementet fylles ut med:
* 'SharePoint gruppenavn'; som skal være det samme som ble benyttet i forrige steg
> Navnet benyttes som navn på et nytt SharePoint gruppenavn i det enkelte nye prosjektet. Og som referanse til den sentrale gruppen hvor medlemmer hentes fra og legges til i den nye gruppen i prosjektet.
* 'Rettighetsnivå'; benyttes for å velge rettighetsnivå på den nye gruppen som da blir opprettet i prosjektet
> Ergo det er ingen sammenheng mellom et eventuelt rettighetsnivå på den sentrale gruppen som det refereres til og den nye gruppen i prosjektet.



### Legge til brukere i SharePoint gruppen
I den nyopprettede SharePoint gruppen må det legges til medlemmer. Det er disse medlemmene som også blir lagt til i prosjektene ved oppstart.
Det finnes 2 typer 'medlemmer' som kan legges til:
* Navngitte enkelt medlemmer
* AD grupper
> For å kunne administrere medlemskap over tid vil vi for dette formålet anbefale å benytte AD grupper.

* Klikk på gruppen du opprettet i steg 1 slik at du kommer inn i denne
* Velg 'Ny' -> 'Legg til medlemmer i gruppen'
* Søk deg frem til ønsket AD gruppe (eller enkelt medlem) og velg denne. (Om ønskelig kan flere grupper og/ eller medlemmer velges)
* Velg 'Del'


[Tilbake til hovedsiden for tilpasninger](https://github.com/Puzzlepart/prosjektportalen365/wiki/Tilpasninger-i-Prosjektportalen-365)

[_[Tilpasninger i Prosjektportalen](Tilpasninger-i-Prosjektportalen-365)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#pp-assistenten)

# ➤ PP Assistenten

PP Assistenten er en KI-assistent integrert i Prosjektportalen. Den hjelper prosjektledere og porteføljeansvarlige med å få oversikt, skrive utkast og finne mønstre i egne data — direkte fra prosjekt- eller porteføljeområdet. Den lager blant annet utkast til sluttrapport etter Prosjektveiviserens mal, samler status og fasesjekkliste i ett dypdykk, forbereder faseoverganger, og svarer på spørsmål stilt med egne ord. På porteføljenivå følger den opp rapportering, varsler om prosjekter på vei feil vei og finner hull i datakvaliteten.

Assistenten er **avslått som standard** og må aktiveres av en IT-administrator. Den er en opt-in-funksjon på toppen av Prosjektportalen: virksomheten tar med sine egne KI-modeller i Microsoft Foundry og sin egen Key Vault, og alt bygger på virksomhetens egne data. Assistenten opererer med **delegerte tilganger** — den ser og endrer kun det den påloggede brukeren selv har tilgang til.

[_[Om PP Assistenten — hva den er og hva den kan](PP-Assistenten)_]

[_[Oppsett av PP Assistenten — teknisk veiledning](Oppsett-av-PP-Assistenten)_]

[_[Konfigurasjon av PP Assistenten — hva hver innstilling gjør](Konfigurasjon-av-PP-Assistenten)_]

[_[Sikkerhet i PP Assistenten — for sikkerhetsansvarlige](Sikkerhet-i-PP-Assistenten)_]

[_[Grunnlag for DPIA og ROS — Prosjektportalen, Bestillingsportalen og assistenten](Grunnlag-for-DPIA-og-ROS)_]