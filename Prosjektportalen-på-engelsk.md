Fra versjon 1.12, lansert 5. november 2025, kan Prosjektportalen installeres på engelsk. Denne siden beskriver hvordan språkstøtten fungerer, hvordan den installeres, og hva som er oversatt.

## Bakgrunn

Engelsk versjon har vært etterspurt siden Prosjektportalen kom i 2014, særlig fra akademia og privat sektor. Prosjektportalen 2 hadde en periode støtte for engelsk, men den første versjonen for Microsoft 365, fra 2019, var bare på norsk.

Prosjektportalen er i hovedsak kundefinansiert, og ny funksjonalitet utvikles vanligvis med kundesponsorer. Engelsk språkstøtte er et unntak: Prosjektportalen-teamet har utviklet den fra april 2025 uten en egen sponsor.

## Teknisk implementasjon

Språket velges ved installasjonen. Hele installasjonen, med alle prosjektene, er da på det språket. Dynamisk språkstøtte, der hver bruker ser sitt eget språk, ville vært en langt større jobb, fordi Prosjektportalen består av mange tekniske deler som ikke alle støtter det like godt. I praksis foregår samarbeidet i et prosjekt på ett språk. Et engelsk prosjektområde for et internasjonalt forskningssamarbeid fungerer fint også for de norske deltakerne.

Hver språkvariant har en hovedressursfil, som i versjon 1.12 inneholder om lag 1 600 ord. I tillegg har hvert språk en egen mal for standardinnhold (Planner-oppgaver, fasesjekkpunkter og dokumenter), og noen webdeler og utvidelser har egne ressursfiler. Disse kan etter hvert samles i hovedressursfilen.

## Installasjon

### Hvordan installeres Prosjektportalen på engelsk?

Bruk installasjonsparameteren `-Language` med verdien `English`. `Norwegian` er standard og trenger ikke oppgis.

```powershell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/pp-eng" -Title "Global projects" -Language English
```

### Er det mulig å bytte språk etter installasjonen?

Nei. Språket kan ikke byttes, verken for hele installasjonen eller for enkeltprosjekter. Prosjektportalen må i så fall installeres på nytt.

### Kan norsk og engelsk Prosjektportalen installeres i samme Microsoft 365-tenant?

Ja. En virksomhet kan for eksempel ha en norsk installasjon for organisasjonsutvikling og administrative prosjekter, og en engelsk for forskningsprosjekter.

## Innhold og oversettelser

### Er standardinnholdet også tilgjengelig på engelsk?

Ja. Standardinnholdet, som Planner-oppgaver og fasesjekkpunkter, følger med på engelsk, også innholdet for bygg- og anleggsprosjekter. Oversettelsen er i stor grad gjort med generativ kunstig intelligens, og bør brukes som et utgangspunkt som virksomheten tilpasser. Dokumentmalene fra Prosjektveiviseren er ikke oversatt.

### Hvilket metoderammeverk bygger de engelske begrepene på?

Begrepsbruken i den engelske versjonen følger ikke ett bestemt rammeverk konsekvent. Forslag til bedre begreper tas gjerne imot som [issues på GitHub](https://github.com/Puzzlepart/prosjektportalen365/issues) eller som pull requests.

### Hvilke regionale innstillinger brukes?

Som standard opprettes nye prosjekter med norske regionale innstillinger, det vil si norsk dato- og tidsformat og norsk tidssone. Dette kan endres i oppsettet.

### Hva skjer med termene i termlageret?

Termlageret i Prosjektportalen har hatt både norske og engelske navn på termene fra starten. Den engelske versjonen bruker de engelske navnene gjennomgående. Det betyr at termene må vedlikeholdes på begge språk hvis virksomheten har installasjoner på begge språk. En term kan heller ikke vises bare i den engelske versjonen, fordi den dukker opp for alle språk. Trenger dere det, kan dere lage egne termsett og knytte taksonomifeltene til dem.

## Planer

### Kommer det en engelsk versjon av forskningsmalen?

Det er en naturlig prioritering, og Prosjektportalen-teamet er i dialog med en kundesponsor om den.

### Virker Prosjektportalen Assistenten på engelsk?

Neste versjon av assistenten følger språket til området. På et engelsk område er da hele assistenten på engelsk, også KI-svarene og utkastene. Se [Endringslogg for Prosjektportalen Assistenten](Endringslogg-PP-Assistenten) når versjonen er ute.

### Kommer Prosjektportalen på flere språk?

Det er ingen konkrete planer om flere språk, men rammeverket gjør det mulig. Virksomheter som ønsker et annet språk, eller som kan bidra med oversettelse av ressursfilene, kan ta kontakt på [kontakt@prosjektportalen.no](mailto:kontakt@prosjektportalen.no).
