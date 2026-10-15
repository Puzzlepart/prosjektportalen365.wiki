<!-- ⚠️ This README has been generated from the file(s) ".HOME" ⚠️--><p align="center">
  <img src="https://github.com/Puzzlepart/prosjektportalen365/blob/main/assets/pp365_logo.png" alt="Logo" width="119" height="119" />
</p> <p align="center">
  <b>Prosjektportalen er en samhandlingsløsning for Microsoft 365. Prosjektportalen er basert på Prosjektveiviseren fra Digitaliseringsdirektoratet (Digdir). Dette er en implementasjon av Prosjektportalen for Microsoft 365, der porteføljeområdet settes opp som et hub-område og hvert prosjekt opprettes som en Microsoft 365-gruppe.</b></br>
  <sub><sub>
</p>

<br />


<details>
<summary>📖 Table of Contents</summary>


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#table-of-contents)

## ➤ Table of Contents

* [➤ Om Prosjektportalen](#-om-prosjektportalen)
* [➤ Eierskap, drift og forvaltning](#-eierskap-drift-og-forvaltning)
	* [➤ Åpen kildekode](#-pen-kildekode)
	* [➤ Hvem forvalter løsningen](#-hvem-forvalter-lsningen)
	* [➤ Hvem drifter hva](#-hvem-drifter-hva)
	* [➤ Support og forvaltningsavtale](#-support-og-forvaltningsavtale)
* [➤ Arkitektur](#-arkitektur)
	* [➤ 1. Det sentrale styringsområdet (Porteføljeområdet)](#-1-det-sentrale-styringsomrdet-portefljeomrdet)
	* [➤ 2. De desentraliserte arbeidsområdene (Prosjekt)](#-2-de-desentraliserte-arbeidsomrdene-prosjekt)
	* [➤ 3. Teknisk Rammeverk og Backend-støtte](#-3-teknisk-rammeverk-og-backend-sttte)
* [➤ Fotavtrykk i Microsoft 365](#-fotavtrykk-i-microsoft-365)
	* [➤ Oppsett i Microsoft 365](#-oppsett-i-microsoft-365)
	* [➤ Kommunikasjon ut av tenanten](#-kommunikasjon-ut-av-tenanten)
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
	* [➤ Steg 2 (valgfritt): Oppgrader eksisterende prosjekter med PowerShell](#-steg-2-valgfritt-oppgrader-eksisterende-prosjekter-med-powershell)
		* [Eksempel på skriptkjøring](#eksempel-p-skriptkjring)
	* [➤ Hva blir påvirket ved oppgradering](#-hva-blir-pvirket-ved-oppgradering)
		* [Lister](#lister)
			* [Maloppsett](#maloppsett)
			* [Planneroppgaver](#planneroppgaver)
			* [Hjelpeinnhold](#hjelpeinnhold)
			* [Prosjektadministrasjonstilganger](#prosjektadministrasjonstilganger)
			* [Prosjektinnholdskolonner](#prosjektinnholdskolonner)
			* [Prosjektkolonner](#prosjektkolonner)
			* [Tillatelseskonfigurasjon](#tillatelseskonfigurasjon)
		* [Områdekolonner](#omrdekolonner)
		* [Innholdstyper](#innholdstyper)
		* [Konfigurasjon](#konfigurasjon)
* [➤ Feilsøking av løsningen etter installasjon](#-feilsking-av-lsningen-etter-installasjon)
	* [➤ Du ser ikke 'Opprett område'-knappen på porteføljeområdet](#-du-ser-ikke-opprett-omrde-knappen-p-portefljeomrdet)
		* [Hva annet kan vi gjøre?](#hva-annet-kan-vi-gjre)
	* [➤ Du ser ikke alle prosjektene i porteføljeområdet](#-du-ser-ikke-alle-prosjektene-i-portefljeomrdet)
* [➤ Tilpasninger i Prosjektportalen](#-tilpasninger-i-prosjektportalen)
	* [➤ Egne prosjektegenskaper](#-egne-prosjektegenskaper)
	* [➤ Tillatelseskonfigurasjon](#-tillatelseskonfigurasjon)
		* [Funksjonalitet](#funksjonalitet)
			* [Forutsetninger](#forutsetninger-1)
		* [Konfigurasjon gjøres med følgende steg:](#konfigurasjon-gjres-med-flgende-steg)
			* [Opprett SharePoint-gruppe på Porteføljeområdet](#opprett-sharepoint-gruppe-p-portefljeomrdet)
			* [Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'](#legge-til-et-tilhrende-element-i-listen-tillatelseskonfigurasjon)
			* [Legge til brukere i SharePoint gruppen](#legge-til-brukere-i-sharepoint-gruppen)
* [➤ Prosjektportalen på engelsk](#-prosjektportalen-p-engelsk)
	* [➤ Bakgrunn for Prosjektportalen på engelsk](#-bakgrunn-for-prosjektportalen-p-engelsk)
	* [➤ Teknisk implementasjon](#-teknisk-implementasjon)
	* [➤ Installasjon](#-installasjon)
		* [Hvordan installeres Prosjektportalen på engelsk?](#hvordan-installeres-prosjektportalen-p-engelsk)
		* [Er det mulig å bytte språk på Prosjektportalen etter installasjonen?](#er-det-mulig--bytte-sprk-p-prosjektportalen-etter-installasjonen)
		* [Kan man installere både norsk og engelsk Prosjektportalen i samme Microsoft 365 organisasjon?](#kan-man-installere-bde-norsk-og-engelsk-prosjektportalen-i-samme-microsoft-365-organisasjon)
	* [➤ Innhold og oversettelser](#-innhold-og-oversettelser)
		* [Er standardinnholdet også tilgjengelig på engelsk?](#er-standardinnholdet-ogs-tilgjengelig-p-engelsk)
		* [Hva med språket? Hvilke metoderammeverk ligger til grunn for begreper brukt i engelsk versjon?](#hva-med-sprket-hvilke-metoderammeverk-ligger-til-grunn-for-begreper-brukt-i-engelsk-versjon)
		* [Hvilke regionale innstillinger kan jeg velge?](#hvilke-regionale-innstillinger-kan-jeg-velge)
		* [Hva skjer med taksonomibegreper og termlagringsbehandling?](#hva-skjer-med-taksonomibegreper-og-termlagringsbehandling)
	* [➤ Fremtidige planer](#-fremtidige-planer)
		* [Hva med engelsk versjon av forskningsmalen?](#hva-med-engelsk-versjon-av-forskningsmalen)
		* [Hva med engelsk versjon av Prosjektportalen Assistenten?](#hva-med-engelsk-versjon-av-prosjektportalen-assistenten)
		* [Kommer Prosjektportalen på flere språk? Svensk, dansk, samisk, portugisisk?](#kommer-prosjektportalen-p-flere-sprk-svensk-dansk-samisk-portugisisk)
	* [➤ Avslutning](#-avslutning)
* [➤ Prosjektportalen Assistenten](#-prosjektportalen-assistenten)
* [➤ Bestillingsportalen](#-bestillingsportalen)
</details>


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#om-prosjektportalen)

# ➤ Om Prosjektportalen

Prosjektportalen er et prosjektstyringsverktøy for Microsoft 365, bygget på [Prosjektveiviseren](https://prosjektveiviseren.digdir.no/), Digitaliseringsdirektoratets anbefalte prosjektmodell. Løsningen gir prosjektledere et ferdig oppsatt arbeidsområde for hvert prosjekt, og gir ledelsen og porteføljeansvarlige oversikt over alle prosjektene på ett sted.

Prosjektportalen installeres i virksomhetens egen Microsoft 365-tenant og består av to deler:

- **Porteføljeområdet** er et SharePoint-hubområde der nye prosjekter opprettes fra maler, og der porteføljeoversikten samler prosjektinformasjon og statusrapporter fra alle prosjektene.
- **Prosjektområdene** opprettes som Microsoft 365-grupper, med Teams, Planner og SharePoint. Hvert prosjekt får lister og standardinnhold for å gjennomføre prosjektet etter Prosjektveiviseren: faser og fasesjekkpunkter, statusrapportering, usikkerheter, interessenter, nytte, leveranser og Planner-oppgaver.

I tillegg følger det med en idémodul for å samle inn og behandle prosjektidéer, maler for program og overordnede prosjekter, og tilleggsinnhold for bygg- og anleggsprosjekter. Prosjektportalen kan installeres på norsk eller engelsk.

To tilleggsløsninger fra Prosjektportalen-teamet henger tett sammen med Prosjektportalen: [Prosjektportalen Assistenten](#-prosjektportalen-assistenten), en KI-assistent i prosjekt- og porteføljeområdene, og [Bestillingsportalen](#-bestillingsportalen), for styrt bestilling av prosjektområder og andre samarbeidsområder.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#eierskap-drift-og-forvaltning)

# ➤ Eierskap, drift og forvaltning


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#pen-kildekode)

## ➤ Åpen kildekode

Prosjektportalen er åpen kildekode under [MIT-lisensen](https://github.com/Puzzlepart/prosjektportalen365/blob/main/LICENSE). Alle står fritt til å ta løsningen i bruk, uten lisenskostnader eller bindinger. Kildekoden ligger på [GitHub](https://github.com/Puzzlepart/prosjektportalen365).

Første versjon ble utviklet for Asker kommune og KommIT av Puzzlepart, som senere ble en del av Crayon og i dag er en del av SoftwareOne. Siden har videreutviklingen vært et spleiselag mellom Prosjektportalen-teamet og kundene, i perioder med støtte fra SkatteFunn. Ny funksjonalitet finansieres i stor grad av *kundesponsorer*: virksomheter som betaler for en forbedring de trenger, som deretter blir tilgjengelig for alle.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hvem-forvalter-lsningen)

## ➤ Hvem forvalter løsningen

Prosjektportalen forvaltes og videreutvikles av **Prosjektportalen-teamet**, som primært består av ansatte hos SoftwareOne. Teamet lager nye versjoner, retter feil, holder løsningen oppdatert mot endringer i Microsoft 365 og vedlikeholder denne wikien.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hvem-drifter-hva)

## ➤ Hvem drifter hva

Prosjektportalen kjører i virksomhetens egen tenant. Virksomheten drifter derfor sin egen installasjon: installasjon og oppgradering, tilganger, konfigurasjon og innhold.

Prosjektportalen-teamet drifter de få sentrale tjenestene som løsningene bruker:

- webappen og API-et til Prosjektportalen Assistenten
- erfaringsdelingen på [prosjektportalen.no](https://prosjektportalen.no)
- mottaket av installasjonsmeldinger og telemetri fra malkatalogen

Hva som sendes til disse tjenestene, står i [Grunnlag for DPIA og ROS](Grunnlag-for-DPIA-og-ROS).


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#support-og-forvaltningsavtale)

## ➤ Support og forvaltningsavtale

Prosjektportalen er ikke et produkt som selges, og løsningen har derfor ingen garantier for feilretting, tid til retting av feil, oppgradering til nyere versjoner eller support. Prosjektportalen-teamet tilbyr forvaltningsavtale for virksomheter som ønsker en slik sikkerhet. Bistand utover dokumentasjonen er en fakturerbar tjeneste.

| Hva | Hvor |
| --- | --- |
| Forvaltningsavtale, bistand, videreutvikling og kundesponsing | [kontakt@prosjektportalen.no](mailto:kontakt@prosjektportalen.no) |
| Tekniske spørsmål om installasjon og oppsett | [setup@prosjektportalen.no](mailto:setup@prosjektportalen.no) |
| Feil og forslag til forbedringer | [Issues på GitHub](https://github.com/Puzzlepart/prosjektportalen365/issues) |

Bidrag i form av issues og pull requests er velkomne.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#arkitektur)

# ➤ Arkitektur
![arkitektur](arkitektur.png)

Prosjektportalens arkitektur er bygget direkte på **Microsoft 365-plattformen**, og sikrer at all data og funksjonalitet bor i kundens egen tenant. Løsningen oppretter en struktur med ett **sentralt styringsområde** som koordinerer og rapporterer fra en rekke **individuelle prosjektområder**.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#1-det-sentrale-styringsomrdet-portefljeomrdet)

## ➤ 1. Det sentrale styringsområdet (Porteføljeområdet)

Porteføljeområdet er det sentrale, overordnede kontrollpunktet i løsningen.

* **Opprettelse og Malstyring:**
    * Området inneholder **Prosjektmaler**
    * Dette sikrer at alle nye prosjekter opprettes konsistent.
    * Den håndterer prosessen for **opprettelse av prosjekt**.
* **Aggregering:**
    * Hovedfunksjonen er å levere **Aggregerte oversikter og porteføljeoversikt**.
    * Dette gjøres primært ved å hente metadata fra de individuelle prosjektene.
* **Datakilde:**
    * Aggregeringen er sterkt avhengig av **SharePoint Søkeskjema**, som indekserer og henter ut statusdata fra alle tilknyttede prosjektområder.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#2-de-desentraliserte-arbeidsomrdene-prosjekt)

## ➤ 2. De desentraliserte arbeidsområdene (Prosjekt)

Hvert prosjekt er et selvstendig, komplett arbeidsområde for prosjektteamet.

* **Grunnmuren (M365-gruppe):**
    * Hvert prosjektområde opprettes som en **Microsoft 365-gruppe** og benytter et **site design** (med SharePoint Site Scripts) for oppsett. Området er knyttet til huben.
    * Dette er kjernen i arkitekturen for identitets- og tilgangsstyring.
* **Integrerte Samarbeidstjenester:**
    * Gjennom M365-gruppen får teamet umiddelbar tilgang til en rekke integrerte tjenester:
        * **Teams:** Kommunikasjon og møter.
        * **Planner:** Oppgaveplanlegging og -styring.
        * **Outlook:** E-post og kalender.
        * **SharePoint-område:** Dokumentlagring og prosjektspesifikke lister.
* **Synkronisering:**
    * Informasjon fra prosjektområdet (status, metadata) **synkroniseres** tilbake til det sentrale Porteføljeområdet for å oppdatere den overordnede oversikten.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#3-teknisk-rammeverk-og-backend-sttte)

## ➤ 3. Teknisk Rammeverk og Backend-støtte

Løsningen binder sammen funksjonalitet gjennom felles ressurser:

| Komponent | Formål i Arkitekturen |
| :--- | :--- |
| **Appkatalog** | Fungerer som en sentral kilde for funksjonalitet (SPFx Webdeler). Dette muliggjør sentralisert kodevedlikehold og oppdatering av alle områder. |
| **Termlagring** | Sikrer enhetlig og strukturert **metadata** (taksonomi). Dette er kritisk for konsistent filtrering og pålitelig rapportering på tvers av prosjekter. |
| **Søkeskjema** | Standard SharePoint Search er **motoren** for datainnsamling. Den indekserer og gjør prosjektdata tilgjengelig for aggregerte visninger. |
| **Microsoft Graph** | Benyttes som grensesnittet for systemtilgang og uthenting av basisinformasjon om områdene i M365. |
| **Power BI Rapporter** | Visualiserer data som er samlet inn via Søkeskjemaet, og gir innsikt for ledelsen. Kommer ikke med som standard.|

[_[Arkitektur](Arkitektur)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#fotavtrykk-i-microsoft-365)

# ➤ Fotavtrykk i Microsoft 365
Løsningen settes opp i kundens egen tenant, og alle prosjektdata blir liggende der. Løsningen bruker ikke Azure eller Power Automate som standard. Noen få ting kommuniserer likevel med tjenester utenfor tenanten. Disse er beskrevet under, og i detalj i [Grunnlag for DPIA og ROS](Grunnlag-for-DPIA-og-ROS#hva-som-sendes-ut-av-tenanten).


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#oppsett-i-microsoft-365)

## ➤ Oppsett i Microsoft 365

Følgende blir installert i Microsoft 365-tenanten:
1. En Microsoft 365-gruppe settes opp som porteføljeområde og blir et hub-område for prosjektene
2. Site script og site design installeres i tenanten og blir tilgjengelig som områdemal for samhandling. Merk at tilgangen til områdemalen kan begrenses til en sikkerhetsgruppe i Entra ID med parameteren `-SiteDesignSecurityGroupId` til installasjonsskriptet.
3. App-pakker lastes opp i app-katalogen - disse inkluderer API-forespørsler som må godkjennes av en Global Administrator.
4. Taksonomigruppe med termsett og søkemappinger i søketjenesten på tenant-nivå.
5. App-registreringen PnP Prosjektportalen godkjennes i Entra ID, slik at installasjonsskriptet kan kjøre med delegerte rettigheter. Se [Installasjon](Installasjon).


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#kommunikasjon-ut-av-tenanten)

## ➤ Kommunikasjon ut av tenanten

- **Installasjonsmelding.** Installasjonsskriptet sender én melding til Prosjektportalen-teamet med adressen til porteføljeområdet, versjon og kanal. Fra versjon 1.15 kan den slås av med `-SkipPingback`.
- **Malkatalogen** sender telemetri om hvilke malpakker som installeres. Den kan slås av med `CatalogTelemetryEnabled` i Globale innstillinger.
- **Versjonsinformasjon og malkatalog** hentes fra GitHub i nettleseren.
- **Prosjektportalen Assistenten** er av som standard. Slås den på, går KI-kallene via Prosjektportalen-teamets API til virksomhetens egne modeller i Azure. Se [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten).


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


[_[Installasjonsveiledning](Installasjon)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#oppgradering)

# ➤ Oppgradering
Denne siden beskriver hvordan Prosjektportalen oppgraderes. Les gjerne gjennom [Installasjonsbeskrivelsen](https://github.com/Puzzlepart/prosjektportalen365/wiki/Installasjon) for forutsetninger og mer detaljer om installasjonsskriptet.

Det kan være lurt å ta en sjekk på hva som kan blir påvirket ved en oppgradering, sjekk ut [Hva blir påvirket ved oppgradering](#hva-blir-påvirket-ved-oppgradering).

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen du skal laste ned har navn på formatet `pp365-<versjon>.zip`, for eksempel `pp365-1.14.0.zip`. Pakker med kanalnavn til slutt (for eksempel `-test`) er for andre kanaler. Eksempel:

![Eksempel på riktig pakke](releases.png)


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#steg-1-oppgrader-lsningen-med-powershell)

## ➤ Steg 1: Oppgrader løsningen med PowerShell

Kjør Install.ps1 med riktige parametere, se eksempler og mer detaljer nedenfor. I hovedsak er forskjellen at oppgradering kjøres med -Upgrade parameteren. Dette sikrer at man unngår endringer på taksonomi, overskriving av standarddata, duplikater og andre problemer som kan oppstå dersom installasjonen kjøres flere ganger.

### Eksempel på script for oppgradering

Oppgrader Prosjektportalen til /sites/prosjektportalen.

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -Upgrade
```


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#steg-2-valgfritt-oppgrader-eksisterende-prosjekter-med-powershell)

## ➤ Steg 2 (valgfritt): Oppgrader eksisterende prosjekter med PowerShell

Dette skriptet ble introdusert i versjon 1.3.1 for å støtte oppgradering av eksisterende prosjekter. Skriptet gjør følgende

1. Henter ut alle områder knyttet til Prosjektportalen-huben
2. Spør om brukeren som kjører skriptet skal legges til som admin på alle områdene. Svarer du nei, oppgraderes bare områdene du allerede er eier av
3. Forsøker å oppgradere område for område
4. Spør om brukeren som kjører skriptet skal fjernes som admin fra alle områdene

Kjør skriptet Scripts/UpgradeAllSitesToLatest.ps1 med parameteren `-Url`, som er URL til Prosjektportalen-instansen (porteføljeområdet) som skal oppgraderes. Skriptet må kjøres med en konto som har SharePoint admin-rollen. Som installasjonsskriptet støtter det `-ClientId` for egen app-registrering, og `-Tenant` og `-CertificateBase64Encoded` for sertifikatbasert pålogging.

Med bryteren `-GevinstTilNytte` oppdateres visningsnavnene på prosjektområdene fra gevinst- til nytteterminologien i Prosjektveiviseren v6. Bare visningsnavn og navigasjonstitler endres. Interne feltnavn, URL-er og listedata røres ikke. Uten bryteren beholder prosjektområdene dagens terminologi.

### Eksempel på skriptkjøring

```PowerShell
.\UpgradeAllSitesToLatest.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen"
```


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hva-blir-pvirket-ved-oppgradering)

## ➤ Hva blir påvirket ved oppgradering

Ved oppgradering av Prosjektportalen blir områdekolonner, innholdstyper og noe listeinnhold påvirket. Det er viktig å være klar over hva som blir påvirket ved oppgradering, under følger en oversikt over hva som blir påvirket.

### Lister

Det er en rekke lister som blir påvirket ved oppgradering. Dette er lister som følger med Prosjektportalen og som er nødvendige for at Prosjektportalen skal fungere som forventet. Noe av innholdet i disse listene blir tilbakestilt til standardverdier.

* [Maloppsett](#maloppsett)
* [Planneroppgaver](#planneroppgaver)
* [Hjelpeinnhold](#hjelpeinnhold)
* [Prosjektadministrasjonstilganger](#prosjektadministrasjonstilganger)
* [Prosjektinnholdskolonner](#prosjektinnholdskolonner)
* [Prosjektkolonner](#prosjektkolonner)
* [Tillatelseskonfigurasjon](#tillatelseskonfigurasjon)

#### Maloppsett

Malene: `Standardmal`, `Overordnet mal`, `Programmal`, `Byggprosjekt`, `Anleggsprosjekt` blir resatt til standard. Hvis noen av disse malene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Dersom ingen av deres maler er satt til standard, vil `Standardmal` blir satt som standard mal i listen.

#### Planneroppgaver

Oppgaver, hvor `Tittel` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse oppgavene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Grunnen til dette er introduksjonen av rekkefølge i oppgavelisten.

#### Hjelpeinnhold

Hjelpennhold, hvor `Tittel` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Grunnen til dette er for å få med eventuelle endringer gjort på hjelpeinnholdet for de ulike sidene.

#### Prosjektadministrasjonstilganger

Prosjektadministrasjonstilganger, hvor `Tittel` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Tittel` vil de bli gjenopprettet. Grunnen til dette er for å få med eventuelle endringer som er gjort på tilgangene.

#### Prosjektinnholdskolonner

Prosjektinnholdskolonner, hvor `Internt feltnavn` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Internt feltnavn`, vil de bli gjenopprettet. Dette gjøres for å inkludere eventuelle endringer som er gjort på kolonnene.

#### Prosjektkolonner

Prosjektkolonner, hvor `Internt feltnavn` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `Internt feltnavn`, vil de bli gjenopprettet. I denne listen styres det hvilke kolonner som skal vises på prosjektstatussiden, hva som skal vises på prosjektets forside og hvilke kolonner som skal vises i porteføljeoversikten. Dersom det er gjort tilpasninger er det viktig å være klar over at dette blir tilbakestilt.

#### Tillatelseskonfigurasjon

Tillatelseskonfigurasjon, hvor `SharePoint gruppenavn` er lik oppsettet som følger med Prosjektportalen, blir tilbakestilt til standardverdier. Hvis noen av disse elementene er fjernet eller har endret `SharePoint gruppenavn`, vil de bli gjenopprettet. Dette gjøres for å inkludere eventuelle endringer som er gjort på tilgangene.

### Områdekolonner

Alle områdekolonner som følger med Prosjektportalen blir tilbakestilt til standardverdier.

### Innholdstyper

Alle innholdstyper som følger med Prosjektportalen blir tilbakestilt til standard. Dette betyr at rekkefølgen på områdekolonner tilbakestilles. Egne områdekolonner som er lagt til i innholdstypene vil ikke bli fjernet, men legger seg i bunnen av innholdstypen.

### Konfigurasjon

Risiko- og mulighetsmatrise oppsett `standard-konfigurasjon.json` filen vil bli overskrevet ved oppgradering.


[_[Oppgraderingsveiledning](Oppgradering)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#feilsking-av-lsningen-etter-installasjon)

# ➤ Feilsøking av løsningen etter installasjon
Prosjektportalen er installert, men du har noen utfordringer eller opplever problemer. Dette kan du da gjøre:

1. Se om problemet du opplever er beskrevet på denne siden
2. Se om problemet er beskrevet blant [aktive issues](https://github.com/Puzzlepart/prosjektportalen365/issues)
3. Se om problemet er beskrevet blant [lukkede issues](https://github.com/Puzzlepart/prosjektportalen365/issues?q=is%3Aissue+is%3Aclosed). Dersom det er tilfellet må du kanskje oppgradere til siste versjon.
4. Registrer en [ny issue](https://github.com/Puzzlepart/prosjektportalen365/issues/new). Inkluder gjerne feilmeldinger og skjermbilder som forklarer problemet.
5. Eventuelt send en e-post til Prosjektportalen-teamet på [setup@prosjektportalen.no](mailto:setup@prosjektportalen.no)


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#du-ser-ikke-opprett-omrde-knappen-p-portefljeomrdet)

## ➤ Du ser ikke 'Opprett område'-knappen på porteføljeområdet

Se [issue #129](https://github.com/Puzzlepart/prosjektportalen365/issues/129) for en forklaring på problemet og [Manage site creation in SharePoint på Microsoft Learn](https://learn.microsoft.com/en-us/sharepoint/manage-site-creation) for hvordan dette konfigureres. En Microsoft 365-administrator har slått av at alle brukere kan opprette områder, og dette kan være en god ting. Likevel oppstår det et problem når man vil opprette prosjektområder fra Prosjektportalen og ikke har denne muligheten. Når dette er slått av betyr det at Microsoft 365-administratorer eller SharePoint-administratorer må opprette prosjektområdene manuelt fra SharePoint admin center eller via PowerShell og deretter knytte området til Prosjektportalen-hubområdet.

### Hva annet kan vi gjøre?

Det finnes noen alternativer for å gjøre opprettelse av prosjektområder tilgjengelig for brukere.

1. Alle brukere får tilgang til å lage områder og grupper. Innstillingen nevnt over endres altså tilbake. Dette vil ikke være aktuelt for mange organisasjoner
2. Brukerne som skal kunne opprette prosjekter (og andre rom) gis tilgang til dette (IT må gjøre dette administrativt). Se [Configure group settings using PowerShell](https://learn.microsoft.com/en-us/entra/identity/users/groups-settings-cmdlets#template-settings) (innstillingen `GroupCreationAllowedGroupId`). Merk at dette krever Microsoft Entra ID P1-lisenser for brukere som skal opprette områder.
3. Brukere får tilgang til å bestille rom fra en liste, IT oppretter manuelt basert på bestillingen. Det opprettes en bestillingsliste på prosjektporteføljeområdet som gir brukere tilgang til å "bestille" prosjektområder. Det settes opp en Power Automate-flyt som sender en e-post til O365/SP administrator med informasjon om bestillingen. O365/SP admin oppretter manuelt området.
4. Brukere bestiller prosjektområder i [Bestillingsportalen](https://bestillingsportalen.no), og området opprettes automatisk etter godkjenning. Bestillingsportalen er Prosjektportalen-teamets løsning for styrt selvbetjening, og et prosjektområde fra Prosjektportalen kan registreres som en områdetype der. Prosjektportalen-teamet anbefaler dette alternativet når fri gruppeopprettelse er slått av.

Ta gjerne kontakt med Prosjektportalen-teamet på [kontakt@prosjektportalen.no](mailto:kontakt@prosjektportalen.no) dersom dere ønsker bistand eller råd knyttet til dette.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#du-ser-ikke-alle-prosjektene-i-portefljeomrdet)

## ➤ Du ser ikke alle prosjektene i porteføljeområdet

Hvilke prosjekter du ser, avhenger av rollen din. Medlemmer av porteføljeområdet ser prosjektene de selv er medlem eller eier av, samt offentlige prosjekter. Eiere av porteføljeområdet og medlemmer av gruppen Porteføljeinnsyn ser alle prosjektene i porteføljeoversikten. Se [Hvem kan se hva, og hvor?](Hvem-kan-se-hva,-og-hvor).

Av og til kan prosjekter som er slettet fortsatt ligge i listen over Prosjekter. Slett dem i så fall derfra også.


[_[Feilsøking av løsningen etter installasjon](Feilsøking-etter-installasjon)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#tilpasninger-i-prosjektportalen)

# ➤ Tilpasninger i Prosjektportalen
_Det er mulig å gjøre en rekke tilpasninger i Prosjektportalen. Her kommer diverse guider på det som kan konfigureres og skrues på._


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#egne-prosjektegenskaper)

## ➤ Egne prosjektegenskaper
Det er mulig å legge til sine egne prosjektegenskaper i tillegg til de som kommer med når man installerer Prosjektportalen.

![image-20210317221642891](assets/image-20210317221642891.png)

Man legger til en ny prosjektegenskap (_ett nytt felt_) ved å legge til en områdekolonne på innholdstypen `Prosjekt`på porteføljeområdet. Innholdstypen finner du på følgende link: https://{tenant}.sharepoint.com/sites/{prosjektportalen}/_layouts/15/ManageContentType.aspx?ctype=0x0100805E9E4FEAAB4F0EABAB2600D30DB70C 

`{tenant}` og `{prosjektportalen}` avhenger av hvor Prosjektportalen er installert.

For at feltet skal synkroniseres til prosjektene må feltet ligge i gruppen **Egendefinerte kolonner for Prosjektportalen**. Det er også viktig å passe på at feltnavnet ikke blir for langt grunnet begrensninger i plattformen (Microsoft 365). 

Kolonnenavnet som brukes når man oppretter feltet i SharePoint blir det vi kaller **det interne feltnavnet**. Det er viktig at lengden på det interne feltnavnet ikke er over **25** tegn. 

Det er derfor anbefalt å gjøre det på følgende måte:

- Opprett feltet med et kortere kolonnenavn uten mellomrom
- Rediger feltet og sett ønsket kolonnenavn for feltet - det interne feltnavnet vil ikke endre seg

**Eksempel**

Du vil legge til valuta-feltet **Støtte fra Digdir**.

1. Opprett feltet med kolonnenavn **StotteDigdir** og gruppe **Egendefinerte kolonner for Prosjektportalen**
2. Rediger feltet og sett kolonnenavn til **Støtte fra Digdir**
3. Feltet blir synkronisert til nye prosjekter neste gang du gjør en endring på egenskapene


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#tillatelseskonfigurasjon)

## ➤ Tillatelseskonfigurasjon

Med 'Tillatelseskonfigurasjon' åpnes det opp for muligheten til å gi brukere en generell tilgang til alle prosjekter.

### Funksjonalitet
Ved opprettelse av et nytt prosjekt vil det bli opprettet en SharePoint gruppe i det nye prosjektet.
Gruppens navn, medlemmer og deres rettighet i det nye prosjektet styres ut fra oppsettet som gjøres på 'Porteføljeområdet'

#### Forutsetninger
* Tilgangen er sentralt styrt fra Porteføljeområdet og gis til alle prosjekter ved opprettelse.
* Allerede opprettede prosjekter vil måtte oppdateres manuelt.
* Siden dette gjøres kun ved opprettelse av prosjektet vil endringer som gjøres i det enkelte prosjektet etter opprettelsen ikke bli korrigert tilbake til utgangspunktet.
* Ingen endringer på konfigurasjonen vil ha tilbakevirkende kraft på eksisterende prosjekter
> Unntaket er der hvor det benyttes Entra ID-grupper som medlemmer i den sentrale gruppen. Her vil naturlig nok endringer som gjøres inne i selve Entra ID-gruppen slå gjennom til alle prosjekter hvor gruppen har blitt lagt til.

### Konfigurasjon gjøres med følgende steg:
(rekkefølgen dette gjøres i er ikke viktig)
* Opprett SharePoint gruppe på Porteføljeområdet
* Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'
* Legge til brukere i SharePoint gruppen

#### Opprett SharePoint-gruppe på Porteføljeområdet
En ny SharePoint gruppe opprettes fra https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/_layouts/15/user.aspx

* Velg 'Opprett gruppe'
* Gi gruppen et valgfritt navn (navnet benyttes i neste steg)
* Øvrige valg og innstillinger kan la stå som default
 
 
 
#### Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'
Et nytt element legges til i listen 'Tillatelseskonfigurasjon' som nås fra konfigurasjonssiden på https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/SitePages/Konfigurasjon.aspx
(Eller denne direkte lenken: https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/Lists/Tillatelseskonfigurasjon/AllItems.aspx)

* Inne i listen 'Tillatelseskonfigurasjon' velger du '+Ny'

Det nye elementet fylles ut med:
* 'SharePoint gruppenavn'; som skal være det samme som ble benyttet i forrige steg
> Navnet benyttes som navn på et nytt SharePoint gruppenavn i det enkelte nye prosjektet. Og som referanse til den sentrale gruppen hvor medlemmer hentes fra og legges til i den nye gruppen i prosjektet.
* 'Rettighetsnivå'; benyttes for å velge rettighetsnivå på den nye gruppen som da blir opprettet i prosjektet
> Ergo det er ingen sammenheng mellom et eventuelt rettighetsnivå på den sentrale gruppen som det refereres til og den nye gruppen i prosjektet.



#### Legge til brukere i SharePoint gruppen
I den nyopprettede SharePoint gruppen må det legges til medlemmer. Det er disse medlemmene som også blir lagt til i prosjektene ved oppstart.
Det finnes 2 typer 'medlemmer' som kan legges til:
* Navngitte enkelt medlemmer
* Entra ID-grupper (sikkerhetsgrupper eller Microsoft 365-grupper)
> For å kunne administrere medlemskap over tid vil vi for dette formålet anbefale å benytte Entra ID-grupper.

* Klikk på gruppen du opprettet i steg 1 slik at du kommer inn i denne
* Velg 'Ny' -> 'Legg til medlemmer i gruppen'
* Søk deg frem til ønsket Entra ID-gruppe (eller enkelt medlem) og velg denne. (Om ønskelig kan flere grupper og/ eller medlemmer velges)
* Velg 'Del'


[_[Tilpasninger i Prosjektportalen](Tilpasninger-i-Prosjektportalen-365)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#prosjektportalen-p-engelsk)

# ➤ Prosjektportalen på engelsk

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#bakgrunn-for-prosjektportalen-p-engelsk)

## ➤ Bakgrunn for Prosjektportalen på engelsk

Siden Prosjektportalen så dagens lys i 2014 har særlig ett ønske stadig kommet tilbake: Engelsk versjon av Prosjektportalen. På et tidspunkt i versjon 2 av Prosjektportalen (storhetstid 2017-2020) hadde vi faktisk støtte for engelsk versjon. Siden Prosjektportalen 365 så dagens lys i 2019 har derimot engelsk språk i Prosjektportalen ikke vært på menyen. Det har likevel hele tiden vært etterspurt fra flere virksomheter, spesielt innen akademia og privat sektor. Vi har valgt å fokusere på å forbedre standardversjonen av løsningen, legge til de funksjonene vi mener er nødvendige, og fikse de utfordringene og feilene som er uheldige for brukeropplevelsen. Vi har tradisjonelt heller ikke ønsket å investere store summer i Prosjektportalen uten å ha med "kundesponsorer" - Prosjektportalen skal hovedsakelig være kundefinansiert og brukerbehovene skal drive løsningen fremover. Likevel gjorde vi et hederlig unntak for engelsk støtte i Prosjektportalen, og vi har siden april 2025 jobbet med denne funksjonaliteten. Endelig er vi klare for å slippe den engelske versjonen til våre deilige brukere! Engelsk språkstøtte er tilgjengelig fra versjon 1.12 av Prosjektportalen, lansert 05. november 2025.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#teknisk-implementasjon)

## ➤ Teknisk implementasjon
 
Språkstøtten er implementert statisk. Det betyr at Prosjektportalen installeres på et valgt språk, og da vil denne installasjonen inkludert alle prosjektene i denne installasjonen være på installasjonsspråket. Dette valget har vi tatt av praktiske hensyn, da dynamisk språkstøtte ville vært en større oppgave på grunn av den noe komplekse oppbyggingen av Prosjektportalen som inkluderer mange ulike tekniske bestanddeler, og ikke alle har like god støtte for dynamisk språkstøtte. Vi mener at dette valget ikke går på bekostning av brukeropplevelsen - våre samtaler med brukere tilsier at kommunikasjonen foregår på et gitt språk i prosjektet. Om man har behov for et engelsk prosjektområde for å samhandle med forskere fra Malaysia og Spania er det ikke noe problem om venstremenyen er på engelsk også for norske brukere - kanskje snarere tvert imot.
 
Hver språkvariant vil ha en hovedressursfil som inneholder per versjon 1.12 cirka 1600 ord. I tillegg vil hvert språk ha en egen mal for standardinnhold (Planner-oppgaver, fasesjekkpunkter og dokumenter). I tillegg har vi en del ressursfiler som er spesifikke for webdeler og utvidelser i løsningen. Etter hvert kan disse også bygges inn i hoved-ressursfila.
 

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#installasjon)

## ➤ Installasjon

### Hvordan installeres Prosjektportalen på engelsk?

Fra versjon 1.12 kan engelsk Prosjektportal settes opp ved å bruke installasjonsparameteren Language og verdien "English" ("Norwegian" er standard og trenger ikke spesifiseres).
 
Slik installerer du Prosjektportalen på engelsk:
```powershell
.\Install.ps1 -Url "https://prosjektportalen.sharepoint.com/sites/pp-eng" -Title "Global projects" -Language English
```
 
### Er det mulig å bytte språk på Prosjektportalen etter installasjonen?

Nei, det er dessverre ikke mulig å bytte språk, hverken på selve installasjonen eller på enkeltprosjektene. Du må installere Prosjektportalen på nytt.
 
### Kan man installere både norsk og engelsk Prosjektportalen i samme Microsoft 365 organisasjon?

Ja, absolutt, norsk og engelsk kan leve side om side. Da kan man for eksempel ha en norsk installasjon av Prosjektportalen for organisasjonsutvikling og administrative prosjekter, og en engelsk versjon for forskningsprosjekter. 
 

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#innhold-og-oversettelser)

## ➤ Innhold og oversettelser

### Er standardinnholdet også tilgjengelig på engelsk?

Ja, standardinnholdet slik som Planner-oppgaver og fasesjekkpunkter er også tilgjengelig på engelsk ved installasjon. Faktisk har vi også oversatt standardinnholdet for bygg og anlegg-modulene. Om man vil bruke dette er opp til den enkelte virksomhet. Oversettelse av dette er i stor grad utført av generativ kunstig intelligens, og vi anbefaler at dette er utgangspunkt for tilpasning i den enkelte virksomhet. Vi har ikke oversatt dokumentmalene fra Prosjektveiviseren, som ligger i løsningen.
 
### Hva med språket? Hvilke metoderammeverk ligger til grunn for begreper brukt i engelsk versjon?

Vi har nok ikke hatt en konsekvent tilnærming til dette, og dette er noe vi er ydmyke på. Heldigvis er dette et område som er mulig for en stor andel brukere å kommentere og komme med tilbakemeldinger på! Vi tar gjerne imot forbedringsforslag (GitHub-issues eller på andre måter) og gjerne Pull Requests for de som er komfortable med å jobbe i GitHub!

### Hvilke regionale innstillinger kan jeg velge?

Som standard vil nye prosjekter opprettes med norsk som regionale innstillinger for alle prosjekter, dvs. vår måte å presentere klokkeslett og datoer på, og vår tidssone. Det er mulig å endre dette i oppsettet om ønskelig.
 
### Hva skjer med taksonomibegreper og termlagringsbehandling?

Faktisk har vi fra dag 1 inkludert oversettelser for både norsk og engelsk i termlagringsbehandlingen til Prosjektportalen. Vi har nå åpnet for at vi gjennomgående i løsningen benytter oss av de engelske navnene på termene i engelsk versjon. En bieffekt av dette er at termene må vedlikeholdes på begge språk dersom man benytter installasjoner på begge språk. Det betyr også at du ikke kan legge til en term som bare skal vises på engelsk versjon av Prosjektportalen - termen vil dukke opp for alle språk. For å unngå dette kan du selvsagt lage flere termsett og knytte taksonomifeltene mot disse.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#fremtidige-planer)

## ➤ Fremtidige planer

### Hva med engelsk versjon av forskningsmalen?

Dette vil være en naturlig prioritering fremover, og vi har dialog med en kundesponsor. Mer informasjon kommer.

### Hva med engelsk versjon av Prosjektportalen Assistenten?

Vi har ikke støtte for engelsk versjon av Prosjektportalen Assistenten, men trolig er dette et behov som vil melde seg.

### Kommer Prosjektportalen på flere språk? Svensk, dansk, samisk, portugisisk?

Vi har ingen umiddelbare planer om å støtte flere språkvarianter, men nå har vi rammeverket for å kunne gjøre det. Meld gjerne interesse - kanskje finnes det noen ressurspersoner der ute som har lyst til å hjelpe å oversette ressursfilene til flere språk?


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#avslutning)

## ➤ Avslutning

Med lanseringen av versjon 1.12 og støtte for engelsk versjon tar vi et stort steg mot å gjøre Prosjektportalen mer tilgjengelig for virksomheter med internasjonale behov. Vi håper mange vil teste ut den engelske versjonen, gi tilbakemeldinger – og bidra til å gjøre løsningen enda bedre. Vi håper at ved å nå ut til enda flere potensielle brukere kan vi få med enda flere kundesponsorer - og bygge Prosjektportalen enda sterkere og smartere. 

Sharing is caring <3


[_[Prosjektportalen på engelsk](Prosjektportalen-på-engelsk)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#prosjektportalen-assistenten)

# ➤ Prosjektportalen Assistenten

Prosjektportalen Assistenten er en KI-assistent integrert i Prosjektportalen. Den hjelper prosjektledere og porteføljeansvarlige med å få oversikt, skrive utkast og finne mønstre i egne data — direkte fra prosjekt- eller porteføljeområdet. Den lager blant annet utkast til sluttrapport etter Prosjektveiviserens mal, samler status og fasesjekkliste i ett dypdykk, forbereder faseoverganger, og svarer på spørsmål stilt med egne ord. På porteføljenivå følger den opp rapportering, varsler om prosjekter på vei feil vei og finner hull i datakvaliteten.

Assistenten er **avslått som standard** og må aktiveres av en IT-administrator. Den er en opt-in-funksjon på toppen av Prosjektportalen: virksomheten tar med sine egne KI-modeller i Microsoft Foundry og sin egen Key Vault, og alt bygger på virksomhetens egne data. Assistenten opererer med **delegerte tilganger** — den ser og endrer kun det den påloggede brukeren selv har tilgang til.

[_[Om Prosjektportalen Assistenten — hva den er og hva den kan](PP-Assistenten)_]

[_[Oppsett av Prosjektportalen Assistenten — teknisk veiledning](Oppsett-av-PP-Assistenten)_]

[_[Konfigurasjon av Prosjektportalen Assistenten — hva hver innstilling gjør](Konfigurasjon-av-PP-Assistenten)_]

[_[Sikkerhet i Prosjektportalen Assistenten — for sikkerhetsansvarlige](Sikkerhet-i-PP-Assistenten)_]

[_[Endringslogg for Prosjektportalen Assistenten](Endringslogg-PP-Assistenten)_]

[_[Grunnlag for DPIA og ROS — Prosjektportalen, Bestillingsportalen og assistenten](Grunnlag-for-DPIA-og-ROS)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#bestillingsportalen)

# ➤ Bestillingsportalen

Bestillingsportalen er en egen løsning fra Prosjektportalen-teamet for styrt selvbetjening av samarbeidsområder i Microsoft 365. Brukerne bestiller Teams, Microsoft 365-grupper, SharePoint-områder og Viva Engage-fellesskap fra en webdel eller en Teams-app. Bestillingen godkjennes i en konfigurerbar Power Automate-flyt, og området opprettes automatisk med navnekonvensjoner, maler og merker virksomheten har bestemt. Løsningen kan også invitere eksterne gjester, med bestilleren registrert som sponsor i Entra ID.

Sammen med Prosjektportalen passer den for virksomheter som har slått av fri opprettelse av grupper og områder: et prosjektområde fra Prosjektportalen kan registreres som en områdetype og bestilles gjennom den samme godkjenningsflyten, uten at brukerne selv trenger rettigheter til å opprette grupper. Se også [Du ser ikke 'Opprett område'-knappen](Feilsøking-etter-installasjon#du-ser-ikke-opprett-område-knappen-på-porteføljeområdet).

Bestillingsportalen er åpen kildekode, installeres separat og kjører i virksomhetens egen tenant og eget Azure-abonnement, med Logic Apps og Azure Automation som autentiserer med managed identities, uten hemmeligheter.

[_[Om Bestillingsportalen — bestillingsportalen.no](https://bestillingsportalen.no)_]

[_[Grunnlag for DPIA og ROS — Prosjektportalen, Bestillingsportalen og assistenten](Grunnlag-for-DPIA-og-ROS)_]
