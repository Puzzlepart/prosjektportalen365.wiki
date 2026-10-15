Denne siden beskriver hvordan Prosjektportalen oppgraderes. Oppgraderingen gjøres med det samme skriptet og de samme forutsetningene som installasjonen, så les gjerne gjennom [Installasjonsveiledningen](Installasjon) først.

## Før du oppgraderer

- **Les endringsnotatene** for versjonen under [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Der står det om noe må gjøres før eller etter oppgraderingen.
- **Noter egne tilpasninger.** Oppgraderingen tilbakestiller en del standardlister, områdekolonner og innholdstyper. Se avsnittet *Hva blir påvirket ved oppgradering* lenger ned, og noter endringene dere har gjort i disse, slik at de kan legges inn igjen.
- **Oppgrader alle instansene.** Har dere flere installasjoner av Prosjektportalen i tenanten, bør alle oppgraderes samtidig, fordi app-pakkene i app-katalogen deles mellom dem. Unntaket er installasjoner i ulike kanaler, som kan oppgraderes uavhengig av hverandre (se [Om kanaler](Installasjon#om-kanaler)). Skriptet kjøres én gang per instans.
- **Test gjerne først.** Med en installasjon i test-kanalen kan dere prøve neste versjon før produksjon oppgraderes.
- **Bruk samme språk og kanal.** Skriptet stopper hvis du prøver å oppgradere med et annet språk (`-Language`) eller en pakke for en annen kanal enn den installasjonen ble gjort med.

## Hente pakken

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen du skal laste ned har navn på formatet `pp365-<versjon>.zip`, for eksempel `pp365-1.14.0.zip`. Pakker med kanalnavn til slutt (for eksempel `-test`) er for andre kanaler. Eksempel:

![Eksempel på riktig pakke](releases.png)

## Steg 1: Oppgrader løsningen med PowerShell

Kjør Install.ps1 med riktige parametere, se eksempler og mer detaljer nedenfor. I hovedsak er forskjellen at oppgradering kjøres med -Upgrade parameteren. Dette sikrer at man unngår endringer på taksonomi, overskriving av standarddata, duplikater og andre problemer som kan oppstå dersom installasjonen kjøres flere ganger.

### Eksempel på script for oppgradering

Oppgrader Prosjektportalen til /sites/prosjektportalen.

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -Upgrade
```

## Steg 2 (valgfritt): Oppgrader eksisterende prosjekter med PowerShell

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

## Etter oppgraderingen

1. **Godkjenn eventuelle nye API-forespørsler.** Ber den nye versjonen om nye tillatelser, ligger de som ventende på siden API-administrasjon i SharePoint admin-senteret, og må godkjennes av en Global Administrator. Se [API-godkjenninger](API‐godkjenninger).
2. **Legg inn igjen egne tilpasninger** i listene som ble tilbakestilt.
3. **Verifiser** at porteføljeområdet og et par prosjektområder fungerer uten feilmeldinger.

## Hva blir påvirket ved oppgradering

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
