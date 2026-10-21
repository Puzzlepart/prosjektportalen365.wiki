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
	* [➤ Før du oppgraderer](#-fr-du-oppgraderer)
	* [➤ Hente pakken](#-hente-pakken)
	* [➤ Steg 1: Oppgrader løsningen med PowerShell](#-steg-1-oppgrader-lsningen-med-powershell)
		* [Eksempel på script for oppgradering](#eksempel-p-script-for-oppgradering)
	* [➤ Steg 2 (valgfritt): Oppgrader eksisterende prosjekter med PowerShell](#-steg-2-valgfritt-oppgrader-eksisterende-prosjekter-med-powershell)
		* [Eksempel på skriptkjøring](#eksempel-p-skriptkjring)
	* [➤ Etter oppgraderingen](#-etter-oppgraderingen)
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
* [➤ Feilsøking under installasjon](#-feilsking-under-installasjon)
	* [➤ Skriptet kjøres i Windows PowerShell 5.1](#-skriptet-kjres-i-windows-powershell-51)
		* [Løsning](#lsning)
	* [➤ Du støter på sikkerhetsadvarselen "Run only scripts that you trust. (...)" eller "Could not load file or assembly"](#-du-stter-p-sikkerhetsadvarselen-run-only-scripts-that-you-trust--eller-could-not-load-file-or-assembly)
		* [Løsning](#lsning-1)
	* [➤ PnP.PowerShell lastes ikke fra pakken](#-pnppowershell-lastes-ikke-fra-pakken)
		* [Løsning](#lsning-2)
	* [➤ Påloggingen feiler med «Need admin approval» eller AADSTS65001](#-ploggingen-feiler-med-need-admin-approval-eller-aadsts65001)
		* [Løsning](#lsning-3)
	* [➤ Skriptet sier at adressen er ugyldig eller et rotområde](#-skriptet-sier-at-adressen-er-ugyldig-eller-et-rotomrde)
		* [Løsning](#lsning-4)
	* [➤ Oppgraderingen stopper på språk, kanal eller manglende område](#-oppgraderingen-stopper-p-sprk-kanal-eller-manglende-omrde)
	* [➤ Du støter på feilmeldinger "Creating list Konfigurasjonsfiler failed (...)"](#-du-stter-p-feilmeldinger-creating-list-konfigurasjonsfiler-failed-)
		* [Løsning](#lsning-5)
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
* [➤ Idémodulen](#-idmodulen)
	* [➤ Hva er idémodulen for Prosjektportalen?](#-hva-er-idmodulen-for-prosjektportalen)
	* [➤ Hva består løsningen av?](#-hva-bestr-lsningen-av)
	* [➤ Hvordan installerer vi idémodulen?](#-hvordan-installerer-vi-idmodulen)
	* [➤ Idémodulen og Prosjektportalen Assistenten](#-idmodulen-og-prosjektportalen-assistenten)
	* [➤ Hvordan kan en idé opprettes som et prosjekt?](#-hvordan-kan-en-id-opprettes-som-et-prosjekt)
* [➤ Prosjektportalen på engelsk](#-prosjektportalen-p-engelsk)
	* [➤ Bakgrunn](#-bakgrunn)
	* [➤ Teknisk implementasjon](#-teknisk-implementasjon)
	* [➤ Installasjon](#-installasjon)
		* [Hvordan installeres Prosjektportalen på engelsk?](#hvordan-installeres-prosjektportalen-p-engelsk)
		* [Er det mulig å bytte språk etter installasjonen?](#er-det-mulig--bytte-sprk-etter-installasjonen)
		* [Kan norsk og engelsk Prosjektportalen installeres i samme Microsoft 365-tenant?](#kan-norsk-og-engelsk-prosjektportalen-installeres-i-samme-microsoft-365-tenant)
	* [➤ Innhold og oversettelser](#-innhold-og-oversettelser)
		* [Er standardinnholdet også tilgjengelig på engelsk?](#er-standardinnholdet-ogs-tilgjengelig-p-engelsk)
		* [Hvilket metoderammeverk bygger de engelske begrepene på?](#hvilket-metoderammeverk-bygger-de-engelske-begrepene-p)
		* [Hvilke regionale innstillinger brukes?](#hvilke-regionale-innstillinger-brukes)
		* [Hva skjer med termene i termlageret?](#hva-skjer-med-termene-i-termlageret)
	* [➤ Planer](#-planer)
		* [Kommer det en engelsk versjon av forskningsmalen?](#kommer-det-en-engelsk-versjon-av-forskningsmalen)
		* [Virker Prosjektportalen Assistenten på engelsk?](#virker-prosjektportalen-assistenten-p-engelsk)
		* [Kommer Prosjektportalen på flere språk?](#kommer-prosjektportalen-p-flere-sprk)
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

Første versjon ble utviklet for Asker kommune og KommIT av Puzzlepart, som senere ble en del av Crayon og i dag er en del av SoftwareOne. Siden har videreutviklingen vært et spleiselag mellom Prosjektportalen-teamet og kundene. Ny funksjonalitet finansieres i stor grad av *kundesponsorer*: virksomheter som betaler for en forbedring de trenger, som deretter blir tilgjengelig for alle.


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
- **Prosjektportalen Assistenten** er ikke installert som standard. Slås den på, går KI-kallene via Prosjektportalen-teamets API til virksomhetens egne modeller i Azure. Se [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten).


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

Prosjektportalen installeres med et PowerShell-skript som følger med installasjonspakken. Det samme skriptet brukes til oppgradering, med bryteren `-Upgrade`. Se [Oppgradering](Oppgradering).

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

`-SkipPingback` finnes fra versjon 1.15. På eldre versjoner gir parameteren en feil.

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
Denne siden beskriver hvordan Prosjektportalen oppgraderes. Oppgraderingen gjøres med det samme skriptet og de samme forutsetningene som installasjonen, så les gjerne gjennom [Installasjonsveiledningen](Installasjon) først.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#fr-du-oppgraderer)

## ➤ Før du oppgraderer

- **Les endringsnotatene** for versjonen under [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Der står det om noe må gjøres før eller etter oppgraderingen.
- **Noter egne tilpasninger.** Oppgraderingen tilbakestiller en del standardlister, områdekolonner og innholdstyper. Se avsnittet *Hva blir påvirket ved oppgradering* lenger ned, og noter endringene dere har gjort i disse, slik at de kan legges inn igjen.
- **Oppgrader alle instansene.** Har dere flere installasjoner av Prosjektportalen i tenanten, bør alle oppgraderes samtidig, fordi app-pakkene i app-katalogen deles mellom dem. Unntaket er installasjoner i ulike kanaler, som kan oppgraderes uavhengig av hverandre (se [Om kanaler](Installasjon#om-kanaler)). Skriptet kjøres én gang per instans.
- **Test gjerne først.** Med en installasjon i test-kanalen kan dere prøve neste versjon før produksjon oppgraderes.
- **Bruk samme språk og kanal.** Skriptet stopper hvis du prøver å oppgradere med et annet språk (`-Language`) eller en pakke for en annen kanal enn den installasjonen ble gjort med.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hente-pakken)

## ➤ Hente pakken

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


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#etter-oppgraderingen)

## ➤ Etter oppgraderingen

1. **Godkjenn eventuelle nye API-forespørsler.** Ber den nye versjonen om nye tillatelser, ligger de som ventende på siden API-administrasjon i SharePoint admin-senteret, og må godkjennes av en Global Administrator. Se [API-godkjenninger](API‐godkjenninger).
2. **Legg inn igjen egne tilpasninger** i listene som ble tilbakestilt.
3. **Verifiser** at porteføljeområdet og et par prosjektområder fungerer uten feilmeldinger.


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


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#feilsking-under-installasjon)

# ➤ Feilsøking under installasjon
Dette er en samling av typiske problemer du kan støte på når du installerer eller oppgraderer Prosjektportalen. Skriptet skriver feil med `[ERROR]` foran og advarsler med `[WARNING]`. Finner du ikke feilen her, se [Feilsøking etter installasjon](Feilsøking-etter-installasjon) for hvor du kan melde den.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#skriptet-kjres-i-windows-powershell-51)

## ➤ Skriptet kjøres i Windows PowerShell 5.1

Installasjonen og oppgraderingen må kjøres i PowerShell 7. Startes skriptet fra Windows PowerShell 5.1 (det blå vinduet som følger med Windows), feiler lastingen av PnP.PowerShell, ofte med `[ERROR] Failed to load bundled PnP.PowerShell` eller «Could not load file or assembly».

### Løsning

Sjekk versjonen med `$PSVersionTable.PSVersion`. Installer [PowerShell 7](https://learn.microsoft.com/en-us/powershell/scripting/install/installing-powershell-on-windows) om nødvendig, start `pwsh` og kjør skriptet derfra.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#du-stter-p-sikkerhetsadvarselen-run-only-scripts-that-you-trust--eller-could-not-load-file-or-assembly)

## ➤ Du støter på sikkerhetsadvarselen "Run only scripts that you trust. (...)" eller "Could not load file or assembly"

Full advarsel:
> Run only scripts that you trust. While scripts from the internet can be useful, this script can potentially harm your computer. If you trust this script, use the Unblock-File cmdlet to allow the script to run without this warning message.

### Løsning

Du må enten fjerne blokkeringen av zip-filen før du pakker den ut (høyreklikk → Egenskaper → Fjern blokkering, eller `Unblock-File` i PowerShell), eller bruke 7-Zip for å pakke ut filen.

Får du «Could not load file or assembly» selv om filene ikke er blokkert, er det ofte en annen versjon av PnP.PowerShell som allerede er lastet i sesjonen. Start en ny `pwsh`-sesjon og kjør skriptet på nytt.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#pnppowershell-lastes-ikke-fra-pakken)

## ➤ PnP.PowerShell lastes ikke fra pakken

Skriptet stopper med `[ERROR] Failed to load bundled PnP.PowerShell`, `[ERROR] -SkipLoadingBundle was specified but PnP.PowerShell is not available in this session` eller `[ERROR] PnP.PowerShell v… is too old`.

### Løsning

Kontroller at mappen `PnP.PowerShell` fulgte med da zip-filen ble pakket ut. Alternativt kan du installere modulen selv med kommandoen skriptet skriver ut (`Install-Module -Name PnP.PowerShell -Scope CurrentUser -RequiredVersion …`) og kjøre skriptet med `-SkipLoadingBundle`.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#ploggingen-feiler-med-need-admin-approval-eller-aadsts65001)

## ➤ Påloggingen feiler med «Need admin approval» eller AADSTS65001

Appen PnP Prosjektportalen, som skriptet logger inn med, er ikke godkjent i tenanten.

### Løsning

En Global Administrator eller Application Administrator må godkjenne appen. Godkjenningen starter automatisk ved første pålogging når en administrator kjører skriptet. Se [Steg 3a i installasjonsveiledningen](Installasjon#steg-3a-oppsett-av-pnp-prosjektportalen-app-for-installasjon), som også beskriver hvordan dere kan bruke en egen app-registrering med `-ClientId`.

Åpnes påloggingen i feil nettleserprofil, kan du kopiere påloggingsadressen skriptet viser og åpne den i riktig profil.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#skriptet-sier-at-adressen-er-ugyldig-eller-et-rotomrde)

## ➤ Skriptet sier at adressen er ugyldig eller et rotområde

`[ERROR] Invalid -Url …` eller `[ERROR] It looks like you're trying to install to a root site or an invalid site.`

### Løsning

Prosjektportalen må installeres på et område under `/sites/` eller `/teams/`, for eksempel `https://tenant.sharepoint.com/sites/prosjektportalen`. Rotområdet og adresser med `-admin` støttes ikke.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#oppgraderingen-stopper-p-sprk-kanal-eller-manglende-omrde)

## ➤ Oppgraderingen stopper på språk, kanal eller manglende område

- `already installed using language …`: Installasjonen ble gjort på et annet språk. Kjør med samme `-Language` som ved installasjonen.
- `already installed using channel …`: Pakken er for en annen kanal enn installasjonen. Last ned pakken for riktig kanal.
- `You specified -Upgrade, but no existing site was found`: Adressen i `-Url` peker ikke på en eksisterende installasjon. Kontroller adressen.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#du-stter-p-feilmeldinger-creating-list-konfigurasjonsfiler-failed-)

## ➤ Du støter på feilmeldinger "Creating list Konfigurasjonsfiler failed (...)"

Gjelder oppgradering fra eldre versjoner.

### Løsning

Kjør følgende snippet i PowerShell før du oppgraderer:

(Du kobler til Porteføljeområdet)

```powershell
Connect-PnPOnline https://tenant.sharepoint.com/sites/..
$folder = Get-PnPFolder Konfigurasjonsfiler
$folder.DeleteObject()
$folder.Context.ExecuteQuery()
```


[_[Feilsøking under installasjon](Feilsøking-installasjon)_]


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


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#idmodulen)

# ➤ Idémodulen

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hva-er-idmodulen-for-prosjektportalen)

## ➤ Hva er idémodulen for Prosjektportalen?

Det er en samling av lister for å hente inn forslag og idéer til prosjekter, som kan utredes, diskuteres og anbefales. Organisasjoner kan bruke denne på ulike måter - og det er gjerne ikke noen "riktig måte". Benytt dere av listene og funksjonaliteten etter det som passer dere.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hva-bestr-lsningen-av)

## ➤ Hva består løsningen av?

Løsningen består av to lister, Idéregistrering og Idébehandling. 

Den første listen er der du registrerer idéen. Organisasjonen styrer selv hvem som har rettigheter til listen. Mange velger å lage et Microsoft Forms-skjema for idéregistrering, knytte en Power Automate-flyt til nye innsendinger av skjemaet, og legge resultatet i denne listen. Det gjør at man kan oppfordre til idéer og forslag bredere, ved å kun dele en link til skjemaet. Skjemaet kan være for innloggede Microsoft 365-brukere eller åpent for anonyme.

![Ny idé i listen Idéregistrering](assets/idemodul/idemodul-1.png)

Etter at innsendt idé er registrert, kan ansvarlige bearbeide idéen videre i samråd med innsender. Etterhvert kan idéen gis en anbefaling - skal den behandles eller skal den forkastes.

![Sett anbefaling i Idéregistrering](assets/idemodul/idemodul-2.png)

Dersom idéen anbefales opprettes et element i idébehandling-listen. Der kan ideen utredes videre og en endelig anbefaling gis. 

![Idé i listen Idébehandling](assets/idemodul/idemodul-3.png)

![Dialogen Sett anbefaling](assets/idemodul/idemodul-4.png)


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hvordan-installerer-vi-idmodulen)

## ➤ Hvordan installerer vi idémodulen?

Fra versjon 1.7.2 er dette en del av standardinstallasjonen.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#idmodulen-og-prosjektportalen-assistenten)

## ➤ Idémodulen og Prosjektportalen Assistenten

Med [Prosjektportalen Assistenten](PP-Assistenten) på porteføljeområdet kan idéer prioriteres opp mot strategiske mål (*Prioritering av idéer*), og nye idéer kan foreslås fra et dokument eller en beskrivelse (*Opprett idéer fra dokument*).


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#hvordan-kan-en-id-opprettes-som-et-prosjekt)

## ➤ Hvordan kan en idé opprettes som et prosjekt?

For å få til dette må løsningen integreres med en provisjoneringsløsning, for eksempel [Bestillingsportalen](https://bestillingsportalen.no). Dette gjøres gjerne via en Power Automate-flyt som tar en ferdigbehandlet idé og automatisk bestiller et prosjektområde. Dette er ikke noe som er med i standardløsningen per i dag, men ta kontakt med Prosjektportalen-teamet på [kontakt@prosjektportalen.no](mailto:kontakt@prosjektportalen.no) dersom det kan være aktuelt for dere.

[_[Idémodulen](Idémodulen-i-Prosjektportalen)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#prosjektportalen-p-engelsk)

# ➤ Prosjektportalen på engelsk
Fra versjon 1.12, lansert 5. november 2025, kan Prosjektportalen installeres på engelsk. Denne siden beskriver hvordan språkstøtten fungerer, hvordan den installeres, og hva som er oversatt.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#bakgrunn)

## ➤ Bakgrunn

Engelsk versjon har vært etterspurt siden Prosjektportalen kom i 2014, særlig fra akademia og privat sektor. Prosjektportalen 2 hadde en periode støtte for engelsk, men den første versjonen for Microsoft 365, fra 2019, var bare på norsk.

Prosjektportalen er i hovedsak kundefinansiert, og ny funksjonalitet utvikles vanligvis med kundesponsorer. Engelsk språkstøtte er et unntak: Prosjektportalen-teamet har utviklet den fra april 2025 uten en egen sponsor.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#teknisk-implementasjon)

## ➤ Teknisk implementasjon

Språket velges ved installasjonen. Hele installasjonen, med alle prosjektene, er da på det språket. Dynamisk språkstøtte, der hver bruker ser sitt eget språk, ville vært en langt større jobb, fordi Prosjektportalen består av mange tekniske deler som ikke alle støtter det like godt. I praksis foregår samarbeidet i et prosjekt på ett språk. Et engelsk prosjektområde for et internasjonalt forskningssamarbeid fungerer fint også for de norske deltakerne.

Hver språkvariant har en hovedressursfil, som i versjon 1.12 inneholder om lag 1 600 ord. I tillegg har hvert språk en egen mal for standardinnhold (Planner-oppgaver, fasesjekkpunkter og dokumenter), og noen webdeler og utvidelser har egne ressursfiler. Disse kan etter hvert samles i hovedressursfilen.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#installasjon)

## ➤ Installasjon

### Hvordan installeres Prosjektportalen på engelsk?

Bruk installasjonsparameteren `-Language` med verdien `English`. `Norwegian` er standard og trenger ikke oppgis.

```powershell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/pp-eng" -Title "Global projects" -Language English
```

### Er det mulig å bytte språk etter installasjonen?

Nei. Språket kan ikke byttes, verken for hele installasjonen eller for enkeltprosjekter. Prosjektportalen må i så fall installeres på nytt.

### Kan norsk og engelsk Prosjektportalen installeres i samme Microsoft 365-tenant?

Ja. En virksomhet kan for eksempel ha en norsk installasjon for organisasjonsutvikling og administrative prosjekter, og en engelsk for forskningsprosjekter.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#innhold-og-oversettelser)

## ➤ Innhold og oversettelser

### Er standardinnholdet også tilgjengelig på engelsk?

Ja. Standardinnholdet, som Planner-oppgaver og fasesjekkpunkter, følger med på engelsk, også innholdet for bygg- og anleggsprosjekter. Oversettelsen er i stor grad gjort med generativ kunstig intelligens, og bør brukes som et utgangspunkt som virksomheten tilpasser. Dokumentmalene fra Prosjektveiviseren er ikke oversatt.

### Hvilket metoderammeverk bygger de engelske begrepene på?

Begrepsbruken i den engelske versjonen følger ikke ett bestemt rammeverk konsekvent. Forslag til bedre begreper tas gjerne imot som [issues på GitHub](https://github.com/Puzzlepart/prosjektportalen365/issues) eller som pull requests.

### Hvilke regionale innstillinger brukes?

Som standard opprettes nye prosjekter med norske regionale innstillinger, det vil si norsk dato- og tidsformat og norsk tidssone. Dette kan endres i oppsettet.

### Hva skjer med termene i termlageret?

Termlageret i Prosjektportalen har hatt både norske og engelske navn på termene fra starten. Den engelske versjonen bruker de engelske navnene gjennomgående. Det betyr at termene må vedlikeholdes på begge språk hvis virksomheten har installasjoner på begge språk. En term kan heller ikke vises bare i den engelske versjonen, fordi den dukker opp for alle språk. Trenger dere det, kan dere lage egne termsett og knytte taksonomifeltene til dem.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#planer)

## ➤ Planer

### Kommer det en engelsk versjon av forskningsmalen?

Det er en naturlig prioritering, og Prosjektportalen-teamet er i dialog med en kundesponsor om den.

### Virker Prosjektportalen Assistenten på engelsk?

Neste versjon av assistenten følger språket til området. På et engelsk område er da hele assistenten på engelsk, også KI-svarene og utkastene. Se [Endringslogg for Prosjektportalen Assistenten](Endringslogg-PP-Assistenten) når versjonen er ute.

### Kommer Prosjektportalen på flere språk?

Det er ingen konkrete planer om flere språk, men rammeverket gjør det mulig. Virksomheter som ønsker et annet språk, eller som kan bidra med oversettelse av ressursfilene, kan ta kontakt på [kontakt@prosjektportalen.no](mailto:kontakt@prosjektportalen.no).


[_[Prosjektportalen på engelsk](Prosjektportalen-på-engelsk)_]


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#prosjektportalen-assistenten)

# ➤ Prosjektportalen Assistenten

Prosjektportalen Assistenten er en KI-assistent integrert i Prosjektportalen. Den hjelper prosjektledere og porteføljeansvarlige med å få oversikt, skrive utkast og finne mønstre i egne data — direkte fra prosjekt- eller porteføljeområdet. Den lager blant annet utkast til sluttrapport etter Prosjektveiviserens mal, samler status og fasesjekkliste i ett dypdykk, forbereder faseoverganger, og svarer på spørsmål stilt med egne ord. På porteføljenivå følger den opp rapportering, varsler om prosjekter på vei feil vei og finner hull i datakvaliteten.

Assistenten er **avslått som standard** og må aktiveres av en IT-administrator. Den er en opt-in-funksjon på toppen av Prosjektportalen: KI-modellene i Microsoft Foundry og Key Vault ligger i virksomhetens eget Azure-abonnement (oppsettsskriptet kan opprette dem), og alt bygger på virksomhetens egne data. Assistenten opererer med **delegerte tilganger** — den ser og endrer kun det den påloggede brukeren selv har tilgang til.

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
