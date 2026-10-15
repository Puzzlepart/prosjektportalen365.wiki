## Bakgrunn for Prosjektportalen på engelsk

Siden Prosjektportalen så dagens lys i 2014 har særlig ett ønske stadig kommet tilbake: Engelsk versjon av Prosjektportalen. På et tidspunkt i versjon 2 av Prosjektportalen (storhetstid 2017-2020) hadde vi faktisk støtte for engelsk versjon. Siden Prosjektportalen 365 så dagens lys i 2019 har derimot engelsk språk i Prosjektportalen ikke vært på menyen. Det har likevel hele tiden vært etterspurt fra flere virksomheter, spesielt innen akademia og privat sektor. Vi har valgt å fokusere på å forbedre standardversjonen av løsningen, legge til de funksjonene vi mener er nødvendige, og fikse de utfordringene og feilene som er uheldige for brukeropplevelsen. Vi har tradisjonelt heller ikke ønsket å investere store summer i Prosjektportalen uten å ha med "kundesponsorer" - Prosjektportalen skal hovedsakelig være kundefinansiert og brukerbehovene skal drive løsningen fremover. Likevel gjorde vi et hederlig unntak for engelsk støtte i Prosjektportalen, og vi har siden april 2025 jobbet med denne funksjonaliteten. Endelig er vi klare for å slippe den engelske versjonen til våre deilige brukere! Engelsk språkstøtte er tilgjengelig fra versjon 1.12 av Prosjektportalen, lansert 05. november 2025.

## Teknisk implementasjon
 
Språkstøtten er implementert statisk. Det betyr at Prosjektportalen installeres på et valgt språk, og da vil denne installasjonen inkludert alle prosjektene i denne installasjonen være på installasjonsspråket. Dette valget har vi tatt av praktiske hensyn, da dynamisk språkstøtte ville vært en større oppgave på grunn av den noe komplekse oppbyggingen av Prosjektportalen som inkluderer mange ulike tekniske bestanddeler, og ikke alle har like god støtte for dynamisk språkstøtte. Vi mener at dette valget ikke går på bekostning av brukeropplevelsen - våre samtaler med brukere tilsier at kommunikasjonen foregår på et gitt språk i prosjektet. Om man har behov for et engelsk prosjektområde for å samhandle med forskere fra Malaysia og Spania er det ikke noe problem om venstremenyen er på engelsk også for norske brukere - kanskje snarere tvert imot.
 
Hver språkvariant vil ha en hovedressursfil som inneholder per versjon 1.12 cirka 1600 ord. I tillegg vil hvert språk ha en egen mal for standardinnhold (Planner-oppgaver, fasesjekkpunkter og dokumenter). I tillegg har vi en del ressursfiler som er spesifikke for webdeler og utvidelser i løsningen. Etter hvert kan disse også bygges inn i hoved-ressursfila.
 
## Installasjon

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
 
## Innhold og oversettelser

### Er standardinnholdet også tilgjengelig på engelsk?

Ja, standardinnholdet slik som Planner-oppgaver og fasesjekkpunkter er også tilgjengelig på engelsk ved installasjon. Faktisk har vi også oversatt standardinnholdet for bygg og anlegg-modulene. Om man vil bruke dette er opp til den enkelte virksomhet. Oversettelse av dette er i stor grad utført av generativ kunstig intelligens, og vi anbefaler at dette er utgangspunkt for tilpasning i den enkelte virksomhet. Vi har ikke oversatt dokumentmalene fra Prosjektveiviseren, som ligger i løsningen.
 
### Hva med språket? Hvilke metoderammeverk ligger til grunn for begreper brukt i engelsk versjon?

Vi har nok ikke hatt en konsekvent tilnærming til dette, og dette er noe vi er ydmyke på. Heldigvis er dette et område som er mulig for en stor andel brukere å kommentere og komme med tilbakemeldinger på! Vi tar gjerne imot forbedringsforslag (GitHub-issues eller på andre måter) og gjerne Pull Requests for de som er komfortable med å jobbe i GitHub!

### Hvilke regionale innstillinger kan jeg velge?

Som standard vil nye prosjekter opprettes med norsk som regionale innstillinger for alle prosjekter, dvs. vår måte å presentere klokkeslett og datoer på, og vår tidssone. Det er mulig å endre dette i oppsettet om ønskelig.
 
### Hva skjer med taksonomibegreper og termlagringsbehandling?

Faktisk har vi fra dag 1 inkludert oversettelser for både norsk og engelsk i termlagringsbehandlingen til Prosjektportalen. Vi har nå åpnet for at vi gjennomgående i løsningen benytter oss av de engelske navnene på termene i engelsk versjon. En bieffekt av dette er at termene må vedlikeholdes på begge språk dersom man benytter installasjoner på begge språk. Det betyr også at du ikke kan legge til en term som bare skal vises på engelsk versjon av Prosjektportalen - termen vil dukke opp for alle språk. For å unngå dette kan du selvsagt lage flere termsett og knytte taksonomifeltene mot disse.

## Fremtidige planer

### Hva med engelsk versjon av forskningsmalen?

Dette vil være en naturlig prioritering fremover, og vi har dialog med en kundesponsor. Mer informasjon kommer.

### Hva med engelsk versjon av Prosjektportalen Assistenten?

Vi har ikke støtte for engelsk versjon av Prosjektportalen Assistenten, men trolig er dette et behov som vil melde seg.

### Kommer Prosjektportalen på flere språk? Svensk, dansk, samisk, portugisisk?

Vi har ingen umiddelbare planer om å støtte flere språkvarianter, men nå har vi rammeverket for å kunne gjøre det. Meld gjerne interesse - kanskje finnes det noen ressurspersoner der ute som har lyst til å hjelpe å oversette ressursfilene til flere språk?

## Avslutning

Med lanseringen av versjon 1.12 og støtte for engelsk versjon tar vi et stort steg mot å gjøre Prosjektportalen mer tilgjengelig for virksomheter med internasjonale behov. Vi håper mange vil teste ut den engelske versjonen, gi tilbakemeldinger – og bidra til å gjøre løsningen enda bedre. Vi håper at ved å nå ut til enda flere potensielle brukere kan vi få med enda flere kundesponsorer - og bygge Prosjektportalen enda sterkere og smartere. 

Sharing is caring <3
