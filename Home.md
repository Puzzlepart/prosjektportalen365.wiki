<!-- ⚠️ This README has been generated from the file(s) ".HOME" ⚠️--><p align="center">
  <img src="https://github.com/Puzzlepart/prosjektportalen365/blob/main/assets/PP365%20Piktogram%20Flat%20DIGITAL.png" alt="Logo" width="119" height="119" />
</p> <p align="center">
  <b>Prosjektportalen 365 er en samhandlingsløsning for Microsoft 365. Prosjektportalen er basert på Difis Prosjektveiviser. Dette er en implementasjon av Prosjektportalen for Microsoft 365, der porteføljeområdet settes opp som et hub-område og hvert prosjekt opprettes som en Microsoft 365 gruppe.  </b></br>
  <sub><sub>
</p>

<br />


<details>
<summary>📖 Table of Contents</summary>
<br />

[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#table-of-contents)

## ➤ Table of Contents

* [➤ Om Prosjektportalen 365](#-om-prosjektportalen-365)
* [➤ Fotavtrykk i Microsoft 365](#-fotavtrykk-i-microsoft-365)
* [➤ Om datatilgjengelighet, rettigheter og tilganger](#-om-datatilgjengelighet-rettigheter-og-tilganger)
	* [Hvem kan se hva, og hvor?](#hvem-kan-se-hva-og-hvor)
	* [På porteføljeområdet](#p-portefljeomrdet)
	* [I prosjektene](#i-prosjektene)
* [➤ Installasjonsveiledning](#-installasjonsveiledning)
* [➤ Feilsøking av løsningen etter installasjon](#-feilsking-av-lsningen-etter-installasjon)
</details>


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#om-prosjektportalen-365)

## ➤ Om Prosjektportalen 365

Løsningen er åpen kildekode uten lisensiering og bindinger, og alle står fritt til å ta løsningen i bruk og bruke den så mye som de ønsker. Merk at dette er ikke er et produkt som noen selger, og løsningen har derfor ingen garantier om feilretting, tid til retting av feil, oppgradering til nyere versjoner eller support. Puzzlepart tilbyr forvaltningsavtale for kunder som ønsker en slik sikkerhet, ta kontakt med [prosjektportalen@puzzlepart.com](mailto:prosjektportalen@puzzlepart.com).


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#fotavtrykk-i-microsoft-365)

## ➤ Fotavtrykk i Microsoft 365
Løsningen settes opp i kundens egen tenant, og har ikke avhengigheter til eksterne tjenester utenfor Microsoft 365. Løsningen bruker heller ikke Azure eller Flow, og er arkitekturmessig ganske enkel. Følgende blir installert i Microsoft 365-tenanten:
1. En Microsoft 365 gruppe settes opp som porteføljeområde og blir et hub-område for prosjektene
2. Site script og site design installeres i tenanten og blir tilgjengelig som områdemal for samhandling. Merk at tilgangen til områdemalen kan begrenses til en AD-gruppe med PowerShell-konfigurasjon.
3. App-pakker lastes opp i app-katalogen - disse inkluderer API-forespørsler som må godkjennes av Global Admin.
4. Taksonomigruppe med termset og Søkemappinger i søketjenesten på tenant-nivå.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#om-datatilgjengelighet-rettigheter-og-tilganger)

## ➤ Om datatilgjengelighet, rettigheter og tilganger
Prosjektområder settes opp som egne Microsoft 365 grupper, og dataene i prosjektet blir tilhørende området. Teams-samtaler, dokumenter, Planner-oppgaver, listelementer osv. er kun tilgjengelig for personer som har tilgang til prosjektet. Videre er det ikke mulig med "lesetilgang" til Teams og Planner, derfor krever dette medlemstilgang i prosjektet. Prosjektegenskaper lagres også i prosjektet, men synkroniseres opp til en skjult, sentral liste på porteføljeområdet. Dette gjøres automatisk i bakgrunnen av en bruker med tilgang. Prosjektstatuser lagres også i en skjult liste på porteføljeområdet. På grunn av dette anbefaler vi at brukere av Prosjektportalen 365 som skal rapportere prosjektegenskaper og prosjektstatus også får medlemstilgang på porteføljeområdet.

### Hvem kan se hva, og hvor?
### På porteføljeområdet
- Medlemmer og eiere av porteføljeområdet vil på forsiden se prosjektene de er medlemmer eller eiere av. Man kan se på dette som "Mine prosjekter".
- Medlemmer av porteføljeområdet vil på porteføljeoversikten se prosjektene de er medlemmer eller eiere av, samt "Offentlige" ("Public") prosjekter (Microsoft 365 grupper)
- Eiere av porteføljeområdet vil på porteføljeoversikten se alle prosjekter. De får kun navigert til prosjektene de er medlemmer eller eiere av, samt "Offentlige" prosjekter
- Medlemmer og eiere av porteføljeområdet vil på de andre oversiktsidene se innhold fra prosjektene de er medlemmer eller eiere av, samt "Offentlige" ("Public") prosjekter
- Medlemmer av SharePoint-gruppen "Porteføljeinnsyn" vil på porteføljeoversikten se alle prosjekter. De får kun navigert til prosjektene de er medlemmer eller eiere av, samt "Offentlige" prosjekter

### I prosjektene
I prosjektene gjelder vanlige Microsoft 365 rettigheteskonfigurasjon.


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#installasjonsveiledning)

## ➤ Installasjonsveiledning

Se [Installasjon](https://github.com/Puzzlepart/prosjektportalen365/wiki/Installasjon)


[![-----------------------------------------------------](https://raw.githubusercontent.com/andreasbm/readme/master/assets/lines/rainbow.png)](#feilsking-av-lsningen-etter-installasjon)

## ➤ Feilsøking av løsningen etter installasjon

Se [Feilsøking etter installasjon](https://github.com/Puzzlepart/prosjektportalen365/wiki/Feils%C3%B8king-etter-installasjon)