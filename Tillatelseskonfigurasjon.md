Med 'Tillatelseskonfigurasjon' åpnes det opp for muligheten til å gi brukere en generell tilgang til alle prosjekter.
## Funksjonalitet
Ved opprettelse av et nytt prosjekt vil det bli opprettet en SharePoint gruppe i det nye prosjektet.
Gruppens navn, medlemmer og deres rettighet i det nye prosjektet styres ut fra oppsettet som gjøres på 'Porteføljeområdet'

### Forutsetninger
* Tilgangen er sentralt styrt fra Porteføljeområdet og gis til alle prosjekter ved opprettelse.
* Allerede opprettede prosjekter vil måtte oppdateres manuelt.
* Siden dette gjøres kun ved opprettelse av prosjektet vil endringer som gjøres i det enkelte prosjektet etter opprettelsen ikke bli korrigert tilbake til utgangspunktet.
* Ingen endringer på konfigurasjonen vil ha tilbakevirkende kraft på eksisterende prosjekter
> Unntaket er der hvor det benyttes AD grupper som medlemmer i den sentrale gruppen. Her vil naturlig nok endringer som gjøres inne i selve AD gruppen slå gjennom til alle prosjekter hvor AD gruppen har blitt lagt til.

## Konfigurasjon gjøres med følgende steg:
(rekkefølgen dette gjøres i er ikke viktig)
* Opprett Sharepoint gruppe på Porteføljeområdet
* Legge til et tilhørende element i listen 'Tillatelseskonfigurasjon'
* Legge til brukere i Sharepoint gruppen

### Opprett Sharepoint gruppe på Porteføljeområdet
En ny Sharepoint gruppe opprettes fra https://**_domene_**.sharepoint.com/sites/**_sitenavn_**/_layouts/15/user.aspx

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



### Legge til brukere i Sharepoint gruppen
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