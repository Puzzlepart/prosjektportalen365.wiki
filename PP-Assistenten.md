# Prosjektportalen Assistenten

Denne siden forklarer hva assistenten er og hva den kan. Skal du sette den opp, gå til
[Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten).

## Hva er Prosjektportalen Assistenten?

Prosjektportalen Assistenten er et KI-drevet verktøy integrert i Prosjektportalen 365. Den hjelper prosjektledere og porteføljeansvarlige med å få oversikt, skrive utkast og finne mønstre i egne data — direkte fra Prosjektportalen.

Assistenten åpnes som et sidepanel fra bunnen av Prosjektportalen. Hva den tilbyr avhenger av hvor du står: i et **prosjektområde** får du prosjektoperasjonene, på **porteføljeområdet** får du porteføljeoperasjonene.

<!-- SKJERMBILDE: assistenten-knapp.png — Vis assistent-knappen i Prosjektportalen-footeren -->

**Alt bygger på virksomhetens egne data.** Assistenten leser statusrapporter, fasesjekklister og registre i deres egen Prosjektportalen, og sender dem til virksomhetens egen KI-modell i Azure. Ingen prosjektdata lagres hos Prosjektportalen-teamet.

## Slik kommer du i gang

Assistenten er **avslått som standard** og må aktiveres av en IT-administrator. Oppsettet krever Microsoft Foundry, en Key Vault og at virksomheten registreres hos Prosjektportalen-teamet.

Se [Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten). Det tar under en halvtime.

Når assistenten er aktivert, ser du en assistent-knapp i bunnen av Prosjektportalen. Første gang du klikker, blir du bedt om å logge inn — tillat popup hvis nettleseren blokkerer den.

> Er assistenten ikke klar for virksomheten deres, sier den hva som mangler – for eksempel at virksomheten ikke er registrert ennå, eller at en godkjenning mangler. Det kan bare en administrator ordne. Send [oppsettsguiden](Oppsett-av-PP-Assistenten) til den som administrerer Microsoft 365 hos dere, eller kontakt support@prosjektportalen.no.

## Funksjoner

Assistenten har 18 operasjoner, gruppert etter hva de handler om. Noen bruker KI, andre er rene oppslag i egne data — de er merket under.

Siden beskriver alltid nyeste versjon av assistenten, og virksomheten deres kan ligge bak. Versjonsknappen nederst i
assistenten viser hvilken versjon dere kjører, og «Hva er nytt» der viser hva som kom i den. Alle endringene per versjon
står i [Endringslogg for Prosjektportalen Assistenten](Endringslogg-PP-Assistenten).

Assistenten følger språket til området. På et engelsk område er menyen, veiledningen, KI-svarene og dokumentene den
lager på engelsk. I «Spør porteføljen» og «Spør om prosjektet» svarer den på språket du spør på, og ber du om nynorsk
eller et annet språk i instruksjonene, får du det. Endringsloggen finnes foreløpig bare på norsk.

Kjører Prosjektportalen en eldre versjon enn siste offisielle release, viser assistenten en anbefaling om å oppgradere
nederst, med lenke til den nye versjonen. Den vises bare for dem som kan redigere Globale innstillinger, og kan krysses
ut for økten. Eldre versjoner kan gi uforutsette feil, for eksempel når preferansene for porteføljeoperasjonene lagres.

### I et prosjektområde

**Status og rapportering**

| Operasjon | Hva den gjør |
| --- | --- |
| **Prosjektindikatorer** | Samlet dypdykk i ett prosjekt: status, signaler og fremdrift i fasesjekklista. *Uten KI* |
| **Oppsummer prosjektstatus** | KI-analyse av siste statusrapport: sammendrag, endringer siden forrige, anbefalinger og en utfyllingsscore. Analysen lagres på statusrapporten |
| **Lag sluttrapport** | Utkast til sluttrapport etter Prosjektveiviserens mal, bygget på prosjektets egne registre og lagret som Word-dokument |
| **Forbered faseovergang** | Utkast til beslutningsnotat før neste faseovergang, bygget på fasesjekklista |
| **Spør om prosjektet** | Still spørsmål med egne ord. Svaret bygges på status, fasesjekkliste og registrene for usikkerhet, interessenter, gevinster og leveranser |

**Innhold og logo**

| Operasjon | Hva den gjør |
| --- | --- |
| **Opprett listeinnhold** | Foreslår eksempelinnhold til en liste i prosjektet. Du velger hvilke forslag som faktisk opprettes |
| **Foreslå logo for prosjektet** | Lager logoforslag med KI. Valgt logo kan lagres i områdets Områderessurser (SiteAssets) med vanlig redigeringstilgang, og settes manuelt derfra. Å *sette* logoen direkte krever en tilleggstillatelse — se [oppsettsguiden](Oppsett-av-PP-Assistenten#valgfritt-sette-prosjektlogo-allsitesfullcontrol) |

**Erfaringsdeling**

| Operasjon | Hva den gjør |
| --- | --- |
| **Finn relevante erfaringer** | Matcher prosjektet mot erfaringer andre virksomheter har delt. Matchingen skjer lokalt i nettleseren — prosjektdata sendes ikke ut for å søke |
| **Del erfaring** | Del det prosjektet har lært. Dere velger selv hva som er med, og alt modereres før publisering |

### På porteføljeområdet

| Operasjon | Hva den gjør |
| --- | --- |
| **Vis prosjektportefølje** | Prosjektene med siste status, med mulighet for å dykke ned i ett |
| **Lag porteføljerapport** | PowerPoint til porteføljerådet for en valgt periode (30–365 dager): overordnet status, nøkkeltall, porteføljeoversikt, risiko og avhengigheter på tvers, utvikling i perioden, prosjekter som krever oppmerksomhet og lyspunkter. Du velger kapitler og rekkefølge, og kan laste ned fila eller lagre den i dokumentbiblioteket på huben |
| **Tidligvarsel** | Finner prosjekter som utvikler seg feil vei over tid |
| **Rapporteringsoppfølging** | Finner prosjekter som ikke rapporterer, med utkast til påminnelser |
| **Faseoverganger** | Dager i fase, åpne fasesjekkpunkter og kandidater for faseovergang |
| **Datakvalitet i porteføljen** | Manglende felt, ulogiske datoer og prosjekter uten status. *Uten KI* |
| **Spør porteføljen** | Still spørsmål med egne ord. Svaret bygges på siste publiserte status per prosjekt |

**Idémodul**

| Operasjon | Hva den gjør |
| --- | --- |
| **Prioritering av idéer** | Vurderer og prioriterer idéer opp mot strategiske mål |
| **Opprett idéer fra dokument** | Foreslår og oppretter prosjektidéer fra et dokument eller en beskrivelse |

**Opprett listeinnhold** finnes også på porteføljeområdet, for listene der.

Har virksomheten flere Prosjektportalen-huber, kan dere velge hvilken portefølje assistenten skal jobbe mot.

Alle porteføljeanalysene skriver først en oversikt regnet ut fra dataene, og legger KI-sammendraget oppå. Feiler
KI-kallet, beholder du oversikten og får en advarsel. Resultatet kan kopieres som markdown.

### Terskler i porteføljeoperasjonene

| Terskel | Verdi | Brukes av |
| --- | --- | --- |
| Utdatert statusrapport | 30 dager | Porteføljerapport, Tidligvarsel, Rapporteringsoppfølging |
| Tynn rapportering | utfyllingsscore under 50 | Rapporteringsoppfølging |
| Sammenligningsvindu | 30 dager | «Endring siden forrige periode» i Prosjektindikatorer |
| Periode i porteføljerapporten | 30, 45, 60, 90, 120, 180 eller 365 dager, standard 90 | «Utvikling i perioden» og endringen i porteføljen. Rapporteringsrytmen regnes alltid over 90 dager |
| Klar for faseovergang | ingen åpne sjekkpunkter og minst 14 dager i fasen | Faseoverganger |
| Prosjekter per kjøring | 40 | Faseoverganger (over dette vises fasevalg og filter) |
| Sluttdato langt passert | 90 dager | Datakvalitet |
| Gammel statusrapport | 180 dager | Datakvalitet |
| Styringsparameter regnes som valgt bort | tomt i alle publiserte rapporter, minst 3 rapporter | Alle operasjoner som bruker statusrapporten |
| Usikker helsescore | under halvparten av parameterne rapportert | Prosjektindikatorer, porteføljeoversikten, Porteføljerapport |

### Felter prosjektet har skjult

Felter som prosjektet har skjult, regnes ikke som mangler. Et felt regnes som skjult når det er
skjult i innholdstypen og tomt. Det kan for eksempel være «Status nytte/gevinst» i prosjektstatus
eller akseptansekriterier i prosjektleveransene.

Det samme gjelder et styringsparameter som er tomt i alle prosjektets publiserte statusrapporter
(minst tre), når prosjektet rapporterer på de andre parameterne.

Slike felter nevnes ikke som mangler i KI-svarene, i «Forbered faseovergang» eller i
påminnelsene fra «Rapporteringsoppfølging». De teller heller ikke i helsescoren. Har noen fylt ut
et skjult felt, regnes det som i bruk.

Mange prosjekter forenkler venstremenyen og fjerner lister de ikke bruker. En tom liste som ikke
ligger i venstremenyen, regnes derfor som en liste prosjektet ikke bruker. Det kan for eksempel
være prosjektleveranser eller gevinstanalysen. Assistenten nevner det, men sier at den ikke kan
ta stilling til området, i stedet for å konkludere med at prosjektet ikke har jobbet med det.

En liste med innhold regnes som i bruk, også når den ikke ligger i menyen. For fasesjekklista,
der punktene kopieres inn i alle prosjekter, er regelen at ingen punkter er krysset ut og at
lista ikke ligger i menyen. Er menyen slått av, gjelder ikke dette.

Helsescoren er snittet av styringsparameterne som er rapportert. Er ikke alle rapportert, viser
merkelappen hvor mange den bygger på, for eksempel «Helse 80/100 · 3/5». Bygger scoren på under
halvparten, vises den nedtonet. Vil du at assistenten skal se bort fra et felt i et prosjekt,
skjuler du det i innholdstypen prosjektet bruker.

«Spør porteføljen» og «Spør om prosjektet» svarer fra et tekstutdrag med begrenset lengde. Blir utdraget kappet,
sier svaret fra om hvor mye av porteføljen eller prosjektet det dekker. Spørsmålsteksten logges ikke.

## I Microsoft 365 Copilot

Det samme kan du spørre om i Microsoft 365 Copilot, med agentene **Prosjektportalen Copilot** (for alle) og
**Prosjektportalen Copilot Pro** (for brukere med Copilot-lisens, med porteføljekartet som et interaktivt kart i
samtalen). Hva de kan, hvordan de installeres og hva de koster, står på
[Prosjektportalen i Microsoft 365 Copilot](Prosjektportalen-Copilot).

## Tilgang og sikkerhet

Assistenten bruker **delegerte tilganger**. Den opererer alltid som den innloggede brukeren og har ingen egen stående tilgang til data — den ser og endrer kun det du selv har tilgang til i Prosjektportalen.

**Fra versjon 2.0** autentiseres hvert eneste API-kall med din egen Microsoft-pålogging. Tidligere gikk kallene via en delt nøkkel. Ingen nøkler sendes lenger til nettleseren.

Dette betyr at:

- Virksomheten beholder full kontroll over datatilgang
- Ingen data deles utenfor dine eksisterende tilgangsrettigheter
- Trekker virksomheten godkjenningen, stopper alt umiddelbart

Tilgangen til selve assistenten kan i tillegg begrenses til bestemte SharePoint-grupper eller prosjektadminroller — se [Tilgangsstyring](Oppsett-av-PP-Assistenten#tilgangsstyring-i-prosjektportalen).

Dataflyten, tilgangene, telemetrien og anbefalingene for sikkerhetsansvarlige står på [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten).

## Hva det koster

Selve assistenten koster ingenting fra Prosjektportalen-teamet. Virksomheten betaler for eget forbruk i Microsoft Foundry og for Key Vault (ubetydelig).

Merk at 2.0 har seks ganger så mange operasjoner som 1.0, så forbruket vil øke. Har dere stram kvote, ta kontakt.

Veiledningen, oppsettsskriptet og registreringen av virksomheten er gratis. Ønsker dere at vi gjør oppsettet for dere eller bistår utover dette, er det en konsulenttjeneste vi fakturerer etter avtale — kontakt **support@prosjektportalen.no**.

## Slik er den bygget

- **Assistenten** vises i bunnen av Prosjektportalen og kjører i en ramme fra Prosjektportalen-teamets webapp. Den
  leser Prosjektportalen direkte fra nettleseren, med den påloggede brukerens egne rettigheter.
- **API-et** driftes av Prosjektportalen-teamet i Azure. Det validerer brukerens Microsoft-pålogging på hvert kall,
  slår opp virksomheten i et register over registrerte virksomheter, og henter KI-konfigurasjonen fra virksomhetens
  egen Key Vault. Ukjente virksomheter avvises.
- **KI-modellene** er virksomhetens egne deployments i Microsoft Foundry. Prosjektdata sendes dit og ingen andre steder,
  og ingenting lagres hos Prosjektportalen-teamet.
- **Erfaringsdeling** er den ene veien data kan forlate virksomheten. Det skjer bare etter et eksplisitt valg, teksten
  er redigerbar før innsending, og alt modereres før det publiseres på prosjektportalen.no.
- **Prosjektportalen Copilot** og **Prosjektportalen Copilot Pro**, agentene for Microsoft 365 Copilot, bruker
  samme API og samme rettigheter som assistenten. Pro viser i tillegg porteføljekartet inne i Copilot. Se
  [Prosjektportalen i Microsoft 365 Copilot](Prosjektportalen-Copilot).

Diagram og hva som kreves av dere står i [Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten#slik-henger-det-sammen).

## Teknisk oppsett

Se [Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten) for oppsett, feilsøking og vedlikehold, og
[Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten) for hva hver innstilling gjør: hvem som ser
knappen, alle feltene i AssistantConfig og hvordan enkeltoperasjoner slås av.
