Prosjektportalen 365 er en samhandlingsløsning for Office 365. Prosjektportalen er basert på Difis Prosjektveiviser. Dette er en implementasjon av Prosjektportalen for Office 365, der porteføljeområdet settes opp som et hub-område og hvert prosjekt opprettes som en Office 365 gruppe.

## Om Prosjektportalen 365

Løsningen er åpen kildekode uten lisensiering og bindinger, og alle står fritt til å ta løsningen i bruk og bruke den så mye som de ønsker. Merk at dette er ikke er et produkt som noen selger, og løsningen har derfor ingen garantier om feilretting, tid til retting av feil, oppgradering til nyere versjoner eller support. Puzzlepart tilbyr forvaltningsavtale for kunder som ønsker en slik sikkerhet, ta kontakt med [prosjektportalen@puzzlepart.com](mailto:prosjektportalen@puzzlepart.com).

## Fotavtrykk i Office 365

Løsningen settes opp i kundens egen tenant, og har ikke avhengigheter til eksterne tjenester utenfor Office 365. Løsningen bruker heller ikke Azure eller Flow, og er arkitekturmessig ganske enkel. Følgende blir installert i Office 365-tenanten:
1. En Office 365 gruppe settes opp som porteføljeområde og blir et hub-område for prosjektene
2. Site script og site design installeres i tenanten og blir tilgjengelig som områdemal for samhandling. Merk at tilgangen til områdemalen kan begrenses til en AD-gruppe med PowerShell-konfigurasjon.
3. App-pakker lastes opp i app-katalogen - disse inkluderer API-forespørsler som må godkjennes av Global Admin.
4. Taksonomigruppe med termset og Søkemappinger i søketjenesten på tenant-nivå.

## Installasjonsveiledning

Se [Installasjon](https://github.com/Puzzlepart/prosjektportalen365/wiki/Installasjon)

## Feilsøking av løsningen etter installasjon

Se [Feilsøking etter installasjon](https://github.com/Puzzlepart/prosjektportalen365/wiki/Feils%C3%B8king-etter-installasjon)