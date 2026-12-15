# Prosjektportalen i Microsoft 365 Copilot

Prosjektportalen Assistenten finnes også som agenter i Microsoft 365 Copilot. Da kan du spørre om prosjekter,
portefølje og idéer der du allerede jobber, i Copilot i Teams, i nettleseren eller i Microsoft 365-appen, uten å
åpne Prosjektportalen først. Agentene bruker samme API, samme pålogging og de samme rettighetene som assistenten:
du ser bare det du har tilgang til i SharePoint, og agentene kan bare lese.

Denne siden beskriver alltid nyeste versjon. Skal du sette opp assistenten selv, start med
[Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten): agentene krever at assistenten er satt opp
og at virksomheten er registrert hos Prosjektportalen-teamet.

## To agenter

| Agent | Hvem den er for | Hva den gir | Installeres av |
| --- | --- | --- | --- |
| **Prosjektportalen Copilot** | Alle brukere, også uten Microsoft 365 Copilot-lisens når virksomheten har skrudd på forbruksbasert betaling (pay-as-you-go) for agenter | Svar i tekst om portefølje, prosjekter og idéer | Teams-administrator, fra organisasjonskatalogen |
| **Prosjektportalen Copilot Pro** | Brukere med Microsoft 365 Copilot-lisens | Det samme, pluss **porteføljekartet** som et interaktivt kart inne i samtalen | SharePoint-administrator, fra appkatalogen |

De to svarer likt på spørsmål. Forskjellen er kartet, og at Pro krever lisens på brukeren: en bruker uten lisens
som prøver Pro, får beskjed om å bruke Prosjektportalen Copilot i stedet. Lisensierte brukere kan ha begge, men
trenger bare Pro.

## Hva du kan spørre om

Agentene har samtalestartere du kan ta utgangspunkt i, og du kan skrive fritt.

| Spør om | Eksempel | Agent |
| --- | --- | --- |
| Porteføljekartet | «Vis meg porteføljekartet», «vis mine prosjekter i kartet», «alle med byggmal» | Pro |
| Porteføljestatus | «Gi meg porteføljeoversikten og pek ut prosjektene som er røde eller gule» | Begge |
| Status for ett prosjekt | «Hva er status for prosjektet Nytt rådhus? Vis styringsparameterne og hva som har endret seg» | Begge |
| Faseovergang | «Hva gjenstår i fasesjekklista for prosjektet før neste faseovergang?» | Begge |
| Planner-oppgaver | «Hvilke oppgaver er forfalt i prosjektet?» | Begge |
| Idéer | «Hent idé 42 og vurder om den er klar for beslutning», «hvilke idéer mangler viktig informasjon?» | Begge |

Har virksomheten flere porteføljer, spør agenten hvilken du mener, og sier alltid hvilken portefølje tallene
gjelder. Svarene bygger på de samme deterministiske signalene som assistenten (status per styringsparameter,
endringer siden forrige rapport, fasesjekkliste, tidslinje og registre), og agenten finner ikke opp verdier som
mangler.

### Porteføljekartet

Kartet viser prosjektene som rader og styringsparametrene som kolonner, med status og trend per rute. Du kan
filtrere på det samme som i assistenten (mal, fase, prosjekttype, tjenesteområde, eier og leder), bruke hurtigfiltre
for endringer, utdaterte rapporter, forfalte frister og budsjettavvik, og åpne et detaljpanel per prosjekt med
fasestripe og trafikklys ved siste rapport, sluttdato og budsjett. Parametere ingen prosjekter rapporterer på,
skjules, med en lenke for å vise dem.

Avgrensninger du skriver i samme setning («vis mine prosjekter i kartet», «alle med byggmal») blir startfiltre i
kartet. Kartet matcher selv mot porteføljen, og sier fra i bunnteksten hvis ingenting ligner.

Prosjektdataene i kartet hentes direkte fra API-et til nettleseren din. KI-modellen i Copilot får bare vite hvilke
filtre du ba om, ikke innholdet i kartet.

## Slik installerer dere

Forutsetninger for begge agentene:

- Assistenten er satt opp, og virksomheten er registrert hos Prosjektportalen-teamet (steg 4 i oppsettsguiden).
  Før det svarer API-et `tenant_not_onboarded` på alt.
- Agentpakkene får dere fra Prosjektportalen-teamet. Skriv til **support@prosjektportalen.no** og si hvilken av
  agentene dere vil ha, eller begge. Når dere ber om Pro, åpner vi samtidig API-et for SharePoint-adressen deres
  (`https://<tenant>.sharepoint.com`), som kartet kaller fra.

### Prosjektportalen Copilot (organisasjonskatalogen)

Gjøres av en Teams-administrator:

1. Åpne Teams admin center → Teams apps → Manage apps → **Upload new app**, og last opp pakken.
2. Godkjenn appen og gjør den tilgjengelig for brukerne som skal ha den (eller alle).
3. Brukerne åpner Microsoft 365 Copilot, velger **Agenter** → **Hent agenter**, og legger til
   **Prosjektportalen Copilot**. Første gang godkjenner de at agenten får bruke påloggingen deres.

### Prosjektportalen Copilot Pro (appkatalogen)

Gjøres av en SharePoint-administrator:

1. Åpne appkatalogen (Apps for SharePoint) og last opp `prosjektportalen-copilot.sppkg`. Velg **Enable this app
   and add it to all sites**, og trykk Deploy. Pakken legger ikke noe på områdene deres; valget trengs for at
   Copilot skal finne kartet.
2. Gå til **API access** i SharePoint admin center og godkjenn forespørselen fra pakken: **Prosjektportalen
   Assistent API** med rettigheten **Assistant.Access**. Det er samme tilgang som assistenten bruker, og den gir
   ingen rettigheter utover brukerens egne.
3. Tilbake i appkatalogen: velg løsningen og trykk **Add to Teams**. Det tar noen minutter før agenten er
   tilgjengelig.
4. Brukere med Microsoft 365 Copilot-lisens legger til **Prosjektportalen Copilot Pro** i Copilot. Første gang
   kartet vises, godkjenner de at komponenten får kalle API-et.

Nye versjoner av Pro installeres ved å laste opp den nye pakken over den gamle og trykke Deploy. Er agenten
endret, sier vi fra at dere må trykke **Add to Teams** på nytt.

## Hva det koster

Agentene koster ikke noe fra Prosjektportalen-teamet utover assistenten. Det Microsoft tar betalt for, er bruken
av Microsoft 365 Copilot: lisens per bruker, eller forbruksbasert betaling for agenter for brukere uten lisens.
Porteføljekartet krever lisens; forbruksbasert betaling dekker det ikke. Svarene i agentene formuleres av
Microsoft 365 Copilot, ikke av modellene i deres Microsoft Foundry, så de belaster ikke Foundry-kvoten.

## Feilsøking

| Du ser | Årsak | Løsning |
| --- | --- | --- |
| «Kunne ikke hente porteføljen: HTTP 400» med `tenant_not_onboarded`, eller agenten sier at den ikke fikk hentet porteføljen | Virksomheten er ikke registrert hos Prosjektportalen-teamet | Steg 4 i oppsettsguiden. Samme pakke virker når registreringen er gjort |
| Pro svarer at den krever Microsoft 365 Copilot-lisens | Brukeren har ikke lisens | Bruk Prosjektportalen Copilot, eller gi brukeren lisens |
| Kartet laster ikke, og nettleseren viser en CORS-feil | API-et er ikke åpnet for SharePoint-adressen deres | Send tenantnavnet til support@prosjektportalen.no |
| Forespørselen i API access finnes ikke, eller har et annet navn | Appen «Prosjektportalen Assistent API» har et eldre visningsnavn i deres Entra ID | Finn appen med ID `1bf9aa43-3416-493d-8709-b222cf5ac32a` under Enterprise applications, og gi oss beskjed |
| Agenten ber om pålogging eller feiler med `TokenFetchFailed` | Påloggingen fra deres tenant til API-et er ikke på plass | Kontakt support@prosjektportalen.no. Dette avklares med de første virksomhetene som tar agentene i bruk |

Ved andre feil: skriv `-developer on` i samtalen før du spør. Da vises «Agent debug info» under svaret, med hvilke
kall som ble gjort og hva de svarte. Send et skjermbilde av den til support@prosjektportalen.no.

## Sikkerhet

Agentene bruker brukerens egen pålogging mot samme API som assistenten, og leser SharePoint med brukerens egne
rettigheter. Hva som sendes hvor, og hva som ikke lagres, står på
[Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten#prosjektportalen-copilot-valgfri).
