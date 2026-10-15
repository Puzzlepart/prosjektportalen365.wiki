# Endringslogg for Prosjektportalen Assistenten

Endringene i [Prosjektportalen Assistenten](PP-Assistenten) per versjon, nyeste først. Siden oppdateres når en ny
versjon er ute.

Versjonsknappen nederst i assistenten viser hvilken versjon dere kjører, og «Hva er nytt» der viser
endringene i den versjonen. Wikien beskriver alltid nyeste versjon, så ligger dere bak, kan noe av
det som står her mangle hos dere ennå.

## 2.4.1 – 2026-10-08

### ✨ Ny funksjonalitet

- Foreslå logo har fått «Lagre i Områderessurser». Logoen lagres på prosjektområdet uten å bli satt
  som prosjektlogo. Det krever bare skrivetilgang, så den virker også der assistenten ikke kan sette
  logoen, og en eier kan sette den selv etterpå.

### 🐛 Feilrettinger

- Når du deler en erfaring, velger du selv om navnet og e-postadressen din kan vises sammen med
  delingen, som i skjemaet på prosjektportalen.no. Før ble navnet ditt vist i andre virksomheters
  assistent uten at du ble spurt. Kontaktopplysningene sendes uansett privat til
  Prosjektportalen-teamet.
- «Finn relevante erfaringer» viser også delinger der kontaktpersonen har valgt å ikke stå offentlig.
  Før falt de bort.
- Utfordringen du skriver når du deler en erfaring, vises nå også på prosjektportalen.no. Før falt den
  bort der.
- Sluttrapport, Del erfaring, Forbered faseovergang og Spør om prosjektet finner gevinstene igjen på
  prosjekter som bruker nytteterminologien fra Prosjektportalen 1.14 («Nytteanalyse og plan for
  nyttestyring» og «Nytteoppfølging»). Prosjekter med de gamle gevinsttitlene virker som før.
- «Åpne dokumentet» etter at sluttrapporten er lagret åpner rapporten i Word i nettleseren. Før ga
  lenka en feilside. Den er nå en knapp i kvitteringen, som i de andre operasjonene.

## 2.4.0 – 2026-09-22

### ✨ Ny funksjonalitet

- Opprett listeinnhold, Foreslå logo og Opprett idéer har lik skrivelinje: knappen sier hvor mange
  som opprettes hvor, og kvitteringen lenker dit det ble skrevet. Forslagene blir stående etter
  skriving, så du ser hva som ble opprettet.
- Forslag, samtaler og utkast overlever «Tilbake» i samme økt. Åpne operasjonen igjen og fortsett
  der du slapp. Gjelder Sluttrapport, Del erfaring, Prioritering av idéer, Spør om prosjektet, Spør
  porteføljen, Opprett listeinnhold og Opprett idéer.
- Sluttrapport og Del erfaring starter kortere, med forklaringen samlet under «Slik virker det».
  Del erfaring har fått «Fortsett med utkastet» når et utkast finnes.
- «Hva er nytt» (versjonsknappen nederst) viser bare det som er nytt i versjonen du bruker, og
  «Se hele endringsloggen» åpner alle versjonene på egen side.

### 🔧 Forbedringer

- Foreslå logo lukkes ikke lenger etter «Angi logo». Kvitteringen står i operasjonen, og feil vises
  der i stedet for bare som en melding som forsvinner.

## 2.3.0 – 2026-09-20

### ✨ Ny funksjonalitet

- Prosjektoperasjonene har samme oppbygning som porteføljen: info, spissing, én kjør-knapp,
  forbehold og «Kopier rapporten» på samme sted.
- Finn relevante erfaringer, Prioritering av idéer, Sluttrapport og Del erfaring kan kopieres.

### 🔧 Forbedringer

- Kjør-knappene bruker samme verb etter type: Analyser, Foreslå, Lag, Send, Finn og Oppdater. «… på
  nytt» ved ny kjøring, og teksten endres ikke mens den jobber.
- Forbeholdet («Om analysen», «Om svarene», «Om treffene») står på samme sted i alle operasjonene.

## 2.2.0 – 2026-09-19

### ✨ Ny funksjonalitet

- «Kopier rapporten» legger resultatet på utklippstavlen. Med Prosjektportalen 1.15 eller nyere limes
  det formatert inn i Word, Outlook og Teams; på eldre versjoner kommer det som markdown, og
  assistenten sier fra. Menyen ved siden av gir «Kopier som markdown».
- Samtalene, prosjektlista og prosjektstatusen kan også kopieres.

## 2.1.0 – 2026-09-18

### ✨ Ny funksjonalitet

- Porteføljefilter i alle porteføljeoperasjonene: snevre inn på prosjektstatus, fase, prosjekttype,
  tjenesteområde og prosjektmal, og lagre dine egne preferanser i nettleseren.
- Preferanser (tannhjulet nederst): porteføljeadministrator velger filtrerbare kolonner og
  standardverdier for alle brukere.
- Alle porteføljeoperasjonene har samme oppbygning: info, filter, spissing, instruksjoner, knapp og
  resultat.

### 🔧 Forbedringer

- Spør porteføljen bruker prosjektinformasjon og statuskommentarer som grunnlag, ikke bare
  statusverdiene.
- Forbered faseovergang viser hvilke datakilder som er lest, med forklaring når en kilde mangler.

## 2.0.0 – 2026-09-15

### ✨ Ny funksjonalitet

- Lag sluttrapport: utkast etter Prosjektveiviserens mal, bygget på prosjektets egne registre, med
  inntil tre styringsdokumenter som valgfritt tilleggsgrunnlag. Lagres som Word-dokument i
  prosjektet.
- Prosjektindikatorer: samlet dypdykk i ett prosjekt, tilgjengelig både fra prosjektområdet og fra
  porteføljen.
- Planner-oppgaver: åpne, forfalte og utildelte oppgaver fra prosjektets plan i Prosjektindikatorer,
  Spør om prosjektet, Forbered faseovergang og sluttrapporten.
- Forbered faseovergang: utkast til beslutningsnotat før neste beslutningspunkt, bygget på
  fasesjekklista.
- Spør om prosjektet: still spørsmål om status, fasesjekkliste og registre på prosjektområdet.
- Spør porteføljen: fritekstspørsmål på tvers av prosjektene i porteføljen.
- Erfaringsdeling: «Del erfaring» sender et erfaringsbidrag til Prosjektportalen-miljøet, og «Finn
  relevante erfaringer» matcher prosjektet mot delte erfaringer fra andre virksomheter. Nettopp
  lansert, så regn med få treff til flere har delt.
- Rapporteringsoppfølging: finn prosjekter uten fersk status, med utkast til påminnelse.
- Faseoverganger: dager i fase, åpne fasesjekkpunkter og kandidater for faseovergang.
- Datakvalitet i porteføljen: manglende felt, ulogiske datoer og prosjekter uten status.
- Flere porteføljer: virksomheter med mer enn én Prosjektportalen-hub kan velge hvilken portefølje
  assistenten skal jobbe mot.
- Styringsrapporten viser endringen siste 30 dager.
- Analyseresultater kan kopieres som markdown.

### 🔧 Forbedringer

- Signalene dekker alle Prosjektveiviserens sju styringsparametere, også omfang og bærekraft.
- «Faseoverganger» viser neste fase slik prosjektets egen sjekkliste definerer den.
- Fasenavn og faserekkefølge hentes fra hubens Fasesjekkliste (malen), så «neste fase» blir riktig
  også når prosjektets egen sjekkliste mangler en fase eller har sorteringen i ustand.
- Tidligvarsel viser trend for alle utsatte prosjekter, og er raskere.
- Ryddet bort porteføljeoperasjoner som ikke ga nok verdi (tidslinje, ressurs, datakilder).
- Sikkerhet: alle kall mot assistentens API bruker din egen Entra-pålogging. Ingen delte nøkler
  sendes til nettleseren.
- «Angi logo for prosjektet» ligger inne i operasjonen, som de andre knappene. Å sette logoen krever
  en tillatelse som er av som standard, og knappen forklarer hva som mangler.
- Administratoren kan slå av enkeltoperasjoner for alle brukere (DisabledOperations i Globale
  innstillinger).

### 🐛 Feilrettinger

- Nettstedskonteksten valideres før handlinger.
- Er virksomheten ikke registrert for assistenten ennå, får du en forklaring på norsk med lenke til
  oppsettsguiden, ikke «Network response was not ok».
- Assistenten tåler at den åpnes med en side-URL (…/SitePages/…) i stedet for områdets URL. Før ga
  det «Ingen lister funnet».
