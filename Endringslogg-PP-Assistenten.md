# Endringslogg for Prosjektportalen Assistenten

Endringene i [Prosjektportalen Assistenten](PP-Assistenten) per versjon, nyeste først. Siden oppdateres når en ny
versjon er ute.

Versjonsknappen nederst i assistenten viser hvilken versjon dere kjører, og «Hva er nytt» der viser
endringene i den versjonen. Wikien beskriver alltid nyeste versjon, så ligger dere bak, kan noe av
det som står her mangle hos dere ennå.

## 2.6.0 – 2026-11-05

### ✨ Ny funksjonalitet

- Porteføljekartet i Microsoft 365 Copilot. Den nye agenten Prosjektportalen Copilot Pro viser
  porteføljekartet inne i Copilot: prosjektene som rader, styringsparametrene som kolonner med status og trend,
  hurtigfiltre, de samme porteføljefiltrene som i assistenten, og et detaljpanel med fasestripe og
  trafikklys ved siste rapport, sluttdato og budsjett. Parametere ingen prosjekter rapporterer på
  skjules, med lenke for å vise dem. Si «Vis meg porteføljekartet», be om kartet for ett
  prosjekt, eller avgrens i samme setning: «vis mine prosjekter i kartet», «alle med byggmal». Pro
  har de samme svarene som Prosjektportalen Copilot og krever Microsoft 365 Copilot-lisens; brukere
  uten lisens fortsetter med Prosjektportalen Copilot. Pro deployes fra appkatalogen i SharePoint;
  oppsettet står i wikien.

## 2.5.1 – 2026-11-02

### 🔧 Forbedringer

- Bruksstatistikken som sendes til Prosjektportalen-teamet inneholder ikke lenger navnet på
  dokumentbiblioteket når en porteføljerapport lagres. Teamet teller nå i stedet unike brukere og
  huber med pseudonymer som ikke kan føres tilbake til en person eller et område, og tokenforbruket
  per operasjon, slik at kostnaden ved assistenten kan følges per virksomhet. Hva som logges står i
  wikien under «Sikkerhet i PP Assistenten».

## 2.5.0 – 2026-11-02

### ✨ Ny funksjonalitet

- Assistenten følger språket til området. På et engelsk område er hele assistenten på engelsk:
  menyen, veiledningen, knapper og meldinger, KI-svar og -utkast, sluttrapporten og
  Word-dokumentet, porteføljerapporten i PowerPoint, påminnelser til prosjektledere, idéer og
  listeelementer, og rapportene du kopierer. Ber du om et annet språk eller nynorsk i
  instruksjonene, får du det. I «Spør porteføljen» og «Spør om prosjektet» svarer assistenten på
  språket du spør på. Endringsloggen finnes foreløpig bare på norsk.
- Kjører Prosjektportalen en eldre versjon enn siste offisielle release, viser assistenten en
  anbefaling om å oppgradere nederst, med lenke til den nye versjonen. Anbefalingen vises bare for
  dem som kan redigere «Globale innstillinger». Du kan krysse den ut; da holder den seg borte til
  du åpner assistenten i en ny fane, eller til det kommer en nyere versjon. Eldre versjoner kan
  gi uforutsette feil, for eksempel når preferansene for porteføljeoperasjonene lagres.
- «Lag porteføljerapport» lager en PowerPoint til porteføljerådet for prosjektene i porteføljefilteret.
  Du velger perioden når du lager rapporten: 30, 45, 60, 90, 120, 180 eller 365 dager (standard 90).
  Rapporten har nøkkeltall og «Utvikling i perioden»: helsescore for de ti svakeste prosjektene som
  linjediagram, og deretter en tabell over alle prosjektene med status og helse ved periodens start
  og nå, trendpiler og styringsparametere. Den har også hvilke prosjekter som krever oppmerksomhet,
  lyspunkter og hvor godt prosjektene rapporterer. Assistenten foreslår også inntil fem bekymringer og fem
  lyspunkter, alle med tallene de bygger på.
- Rapporten skiller mellom prosjekter som har rapportert uten endring og prosjekter som ikke har
  rapportert. Et prosjekt uten ny rapport vises som det, ikke som stabilt.
- Rapporten starter med «Overordnet status»: hovedstatus, «Vær klar over», «Bør løftes» og et
  styringsperspektiv, skrevet av assistenten.
- «Porteføljeoversikt» viser alle prosjektene med tjenesteområde, prosjektleder, fase, prosjektleders
  statuskommentar og status for fremdrift, økonomi, kvalitet og usikkerhet – slik prosjektet har
  rapportert dem. Parametere som ikke er rapportert, står som «Mangler».
- «Risiko og avhengigheter på tvers» samler temaer som går igjen i flere prosjekter, som nøkkelpersoner
  og kapasitet hos IT-drift, med konsekvens, foreslått håndtering og om saken er til info eller bør
  løftes. Assistenten finner temaene i statuskommentarene.
- Du velger hvilke kapitler som skal med i porteføljerapporten, og bestemmer rekkefølgen ved å dra dem
  eller med pilknappene. Valget huskes til neste gang.
- Før du laster ned, viser assistenten hele vurderingen som en oppsummert porteføljerapport. Den går
  rett inn i PowerPoint-fila, uten at du må velge eller redigere noe. Nøkkeltall, tabeller og
  diagrammer ligger i fila, ikke i assistenten.
- Du kan laste ned rapporten til PC-en eller lagre den i mappa «Porteføljerapporter» i dokumentbiblioteket
  på huben. Før den lagres, får du vite at alle med tilgang til huben da kan lese den.
- Forsiden viser dato, navnet ditt og utvalget fra porteføljefilteret. Nøkkeltallene viser
  fordelingen på fase og tjenesteområde.

### 🔧 Forbedringer

- I «Vis prosjektportefølje» kan du sortere på budsjettoverskridelse, med størst overskridelse først.
  Prosjekter uten budsjett eller kostnader havner sist.
- Felter som prosjektet har skjult, regnes ikke lenger som mangler. Det kan for eksempel være
  «Status nytte/gevinst» i prosjektstatus eller akseptansekriterier i prosjektleveransene. Det
  samme gjelder et styringsparameter som aldri er rapportert, når prosjektet rapporterer på de
  andre. KI-svarene, «Forbered faseovergang» og påminnelsene i «Rapporteringsoppfølging» nevner
  dem ikke, og prosjektet teller ikke med i «mangler i siste rapport» i porteføljerapporten.
- Mange prosjekter forenkler venstremenyen og fjerner lister de ikke bruker, mens listene blir
  liggende. En tom liste som ikke ligger i venstremenyen, regnes nå som at prosjektet ikke bruker
  den. Assistenten nevner det, men sier at den ikke kan ta stilling til området, i stedet for å
  konkludere med at prosjektet ikke har jobbet med det. Det gjelder for eksempel prosjektleveranser,
  gevinster, usikkerhet og interessenter. En liste med innhold regnes som i bruk uansett. Det
  samme gjelder fasesjekklista når ingen punkter er krysset ut og den ikke ligger i menyen.
- Helsescoren viser hvor mye den bygger på, for eksempel «Helse 80/100 · 3/5» når tre av fem
  parametere er rapportert. Bygger den på under halvparten, vises den nedtonet, og prosjektet
  kommer ikke med blant de sunneste i porteføljerapporten. Felter prosjektet har skjult, teller
  ikke med.
- I «Opprett listeinnhold» velger du nå hvem som skal inn i personfeltene, som ansvarlig og eier:
  ingen, deg selv, tilfeldige brukere fra prosjektet eller tilfeldige brukere fra
  porteføljeområdet. Valget huskes i nettleseren din, så du slipper å velge på nytt hver gang.
  Tidligere var det én avkrysning, og den var låst til du hadde valgt liste.
- Bruksstatistikken Prosjektportalen-teamet samler inn er slanket. Den sier nå hvilken operasjon
  som ble brukt og hvor mye, men ikke lenger prosjektnavnet, navn på lister og mapper, hvilke
  verdier du filtrerte på, eller instruksjonene du skrev. Statusanalysen sendte tidligere med
  innholdet den analyserte; det er rettet. Hva som samles inn står i wikiens «Sikkerhet i PP
  Assistenten».
- Er assistenten ikke klar for virksomheten, sier beskjeden tydeligere hva som mangler og hvem som
  ordner det: registrering, godkjenning, et felt i konfigurasjonen eller en deaktivert registrering.
  Lenken til oppsettsguiden er klikkbar.
- «Lag styringsrapport» er slått sammen med «Lag porteføljerapport», så det er én operasjon for
  porteføljerapportering. Porteføljerapporten viser nå også hvordan porteføljen har endret seg i
  perioden (antall kritiske, følg opp og på plan, og medianhelse), og hvilke prosjekter som nylig har
  gått forbi sluttdato eller fått utdatert rapport. Står «PortfolioSummary» i listen over deaktiverte
  operasjoner, har den ikke lenger noen virkning.
- Porteføljefilteret viser hvor mange av prosjektene i utvalget du har tilgang til prosjektområdet
  for, likt i alle porteføljeoperasjonene. Prosjektinformasjon og statusrapporter er med for alle
  prosjektene, men fasesjekkliste, risiko, gevinster og andre lister på prosjektområdet ser du bare
  der du har tilgang. I «Vis prosjektportefølje» er prosjektene du ikke har tilgang til, markert med
  en lås.
- Det er lettere å se at assistenten jobber. Under knappen står nå et tydelig fremdriftspanel som sier
  hva som skjer («Henter data», «Spør KI-modellen», «Steg 2 av 2») og hvor lenge det har gått.
- Når du starter en analyse, flyttes visningen ned til fremdriften og resultatet, så du slipper å
  scrolle forbi introen og filteret for å se at noe kommer.
- Der resultatet skal komme, står en grå plassholder som fylles når dataene er klare. KI-sammendraget
  har plassen sin fra starten av, så det du leser hopper ikke ned når teksten kommer. Det samme gjelder
  seksjonene i «Oppsummer prosjektstatus», begrunnelsene i «Finn relevante erfaringer» og utkastene i
  «Rapporteringsoppfølging».
- I «Spør porteføljen» og «Spør om prosjektet» vises svaret som er på vei som en egen boble under
  spørsmålet ditt, og visningen flyttes til spørsmålet når du sender det.
- I «Lag sluttrapport», «Del erfaring» og «Vis prosjektportefølje» starter du øverst når du går til
  neste steg eller åpner et prosjekt.

### 🐛 Feilrettinger

- Assistenten virker nå på Prosjektportalen installert på engelsk. Før stoppet den allerede ved
  oppstart, fordi den bare kjente de norske navnene på listene. Den finner nå prosjekter,
  statusrapporter, innstillinger og idéer uansett om installasjonen er norsk eller engelsk.
- «Faseoverganger» skiller prosjekter du ikke har tilgang til fra prosjekter uten fasesjekkliste.
  Før ble de regnet som «uten sjekkliste». Nå står de i en egen gruppe, og dager i fase er med for
  dem.
- Dypdykket i et prosjekt sier fra når du ikke har tilgang til prosjektområdet. Før så det ut som om
  prosjektet ikke hadde risiko, gevinster eller sjekkliste.
- Porteføljeoperasjonene leser statusrapportene i store porteføljer nyeste først og følger alle sidene,
  så siste status blir riktig også når det finnes mange rapporter.
- Porteføljer der statuslista har mer enn 5000 elementer gir ikke lenger feil.
- Mens KI-modellen skrev sammendraget, kunne fremdriftsteksten si «Henter porteføljedata…» eller
  «Henter prosjektinformasjon…». Nå sier den hva modellen faktisk gjør.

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
