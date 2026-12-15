# Sikkerhet i Prosjektportalen Assistenten

Prosjektportalen Assistenten er en KI-assistent i Prosjektportalen 365. Den hjelper prosjektledere og porteføljeansvarlige med
oppsummeringer, rapportutkast og analyser av virksomhetens egne prosjektdata. Dette dokumentet beskriver hvordan
løsningen er bygget, hvilke data som behandles hvor, hvilke tilganger dere godkjenner, og hva dere selv kan styre.
Beskrivelsen gjelder Prosjektportalen Assistenten 2.x, som har vært i produksjon siden 15. september 2026.

Den trinnvise oppsettsguiden står på [Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten).

## Kort fortalt

- **Assistenten handler alltid som den påloggede brukeren.** Alle tillatelser mot SharePoint og Microsoft Graph er
  delegerte. Assistenten ser og endrer aldri mer enn brukeren allerede har tilgang til i Prosjektportalen.
- **Ingen applikasjonstillatelser mot SharePoint eller Graph.** Løsningen har ingen stående tilgang til
  virksomhetens data.
- **KI-modellene er deres egne.** Kallene går til virksomhetens egne deployments i Microsoft Foundry, i
  virksomhetens eget Azure-abonnement og i regionen dere velger.
- **Nøklene ligger i deres egen Key Vault.** De sendes aldri til nettleseren og logges aldri.
- **Prosjektportalen-teamet lagrer ingen prosjektdata.** API-et behandler dataene i minnet mens kallet pågår, og
  lagrer verken spørsmål, dokumenttekst eller KI-svar.
- **Én vei ut av virksomheten:** erfaringsdeling, og bare når en bruker aktivt sender inn. Alt modereres manuelt før
  publisering, og funksjonen kan slås av.
- **Dere kan stoppe alt umiddelbart** ved å trekke tilbake godkjenningen i Entra ID.

## Slik henger det sammen

| Komponent | Driftes av | Hvor | Rolle |
| --- | --- | --- | --- |
| Assistenten (klienten) | – | Brukerens nettleser, i en ramme i Prosjektportalen | Leser Prosjektportalen med brukerens rettigheter, viser resultatene |
| Webappen | Prosjektportalen-teamet | Azure App Service, Norway East | Serverer programfilene til nettleseren. Ser ingen prosjektdata |
| API-et | Prosjektportalen-teamet | Azure Functions, Norway East | Validerer påloggingen, henter KI-konfigurasjonen fra deres Key Vault og videresender KI-kallet. Leser porteføljedata som brukeren |
| SharePoint og Planner | Dere | Microsoft 365 | Kilden til alle prosjektdata |
| Key Vault | Dere | Deres Azure-abonnement | Endepunkt, nøkler og modellnavn for KI-modellene |
| Microsoft Foundry | Dere | Deres Azure-abonnement, region dere velger | Språkmodellen og eventuelt bildemodellen |
| Erfaringsdeling | Prosjektportalen-teamet | prosjektportalen.no | Moderering og publisering av erfaringer brukerne velger å dele |
| Prosjektportalen Copilot og Copilot Pro (valgfrie) | Dere installerer | Microsoft 365 Copilot | Agenter som leser de samme dataene gjennom samme API. Pro viser porteføljekartet som en komponent i Copilot |

### Gangen i en KI-handling

1. Brukeren åpner assistenten fra bunnen av Prosjektportalen og logger inn med sin vanlige Microsoft-konto
   (Entra ID).
2. Assistenten leser det handlingen trenger fra SharePoint, direkte fra nettleseren og med brukerens egne
   rettigheter.
3. Assistenten sender teksten til API-et sammen med brukerens påloggingstoken.
4. API-et validerer tokenet og slår opp virksomheten i registeret over registrerte virksomheter. Ukjente eller
   deaktiverte virksomheter avvises.
5. API-et leser KI-konfigurasjonen fra deres Key Vault, sender teksten til deres modell i Microsoft Foundry og
   returnerer svaret. Ingenting lagres underveis.
6. Porteføljeoperasjonene og prosjektdypdykket henter data fra SharePoint og Planner i API-et, med et token som
   er vekslet på vegne av brukeren (On-Behalf-Of) og dermed har brukerens rettigheter.
7. Svaret vises i nettleseren. Skal noe lagres, for eksempel et sluttrapportutkast som Word-dokument eller nye
   listeelementer, skjer det først når brukeren velger det, og med brukerens rettigheter i deres SharePoint.

## Hvilke data som behandles, og hvor

| Data | Behandles | Lagres |
| --- | --- | --- |
| Prosjektdata brukeren har tilgang til: status, registre, fasesjekkliste og dokumenter brukeren velger | Brukerens nettleser, API-et (i minnet, under kallet), deres Microsoft Foundry | Bare i deres SharePoint, og bare når brukeren lagrer noe |
| Spørsmål brukeren skriver | Som over | Lagres ikke. Spørsmålsteksten logges ikke |
| Svar fra KI-modellen | Som over | Lagres ikke av Prosjektportalen-teamet |
| KI-endepunkt, nøkler og modellnavn | Deres Key Vault og API-et (i minnet) | Bare i deres Key Vault. Aldri i nettleseren, aldri i logger |
| Brukerens påloggingstoken | Nettleseren og API-et | I nettleserens sessionStorage, som tømmes når fanen lukkes. Ikke lagret i API-et |
| Bruksstatistikk (telemetri) | Prosjektportalen-teamets Application Insights | Se [Telemetri](#telemetri) |
| Erfaringer brukeren velger å dele | Webappen og moderatorene | Se [Erfaringsdeling](#erfaringsdeling--den-ene-veien-ut) |

**Om Microsoft Foundry.** Modellene kjører i deres eget abonnement, under deres avtale med Microsoft. Microsoft
bruker ikke data sendt til Azure OpenAI-modellene til å trene modeller. Hvordan Microsoft behandler forespørslene,
inkludert eventuell misbruksovervåking, står i
[Microsofts beskrivelse av databehandlingen](https://learn.microsoft.com/en-us/legal/cognitive-services/openai/data-privacy).

Hvor dataene behandles, avgjøres av to valg i Microsoft Foundry: **regionen** og **deploymenttypen**. Regionen
bestemmer hvor data lagres. Deploymenttypen bestemmer hvor modellen behandler forespørslene:

| Deploymenttype | Hvor forespørslene behandles |
| --- | --- |
| Standard | I den valgte regionen |
| Data Zone Standard | Innenfor datasonen, f.eks. EU |
| Global Standard | I hvilken som helst Azure-region, også utenfor EU |

Vil dere at dataene holder seg i EU/EØS, bruk Data Zone Standard (eller Standard) i en region i EU. Global Standard
gir størst kvote og får nye modeller først, men innebærer at det som sendes til modellen, kan bli behandlet utenfor
EU. Det må i så fall dekkes i virksomhetens personvernkonsekvensvurdering.

Når oppsettsskriptet oppretter modellene for dere (`-ProvisionFoundry`), bruker chatmodellen Data Zone Standard som
standard, og faller aldri tilbake til Global Standard. Bildemodellen bruker Data Zone Standard når det er mulig, og
ellers Global Standard. Bildemodellen får bare teksten brukeren skriver i logofeltet (forhåndsutfylt med tittelen på
prosjektområdet), aldri prosjektdata, brukeridentitet eller tenant-id. Se
[Oppsett → Hvor dataene behandles](Oppsett-av-PP-Assistenten#hvor-dataene-behandles). Hvilke modeller som finnes med
hvilke typer i hvilke regioner, endrer seg, så sjekk modellkatalogen i Foundry-portalen.

**Porteføljeoperasjonene** sender et sammendrag av alle prosjektene brukeren har tilgang til i porteføljen, typisk
siste publiserte status per prosjekt, til modellen. Brukere som ser mange prosjekter, sender dermed mer data per
kall.

### Telemetri

Prosjektportalen-teamet samler bruksstatistikk i Application Insights for å drifte og forbedre assistenten:

- hvilken operasjon som ble brukt, når og hvor lenge den tok, og om den feilet (feilkoden, ikke meldingen),
- tenant-id og id-en til prosjektområdet (ikke navnet), og hvilke filterkolonner som ble brukt (ikke verdiene),
- et pseudonym for brukeren: en saltet hash av bruker-id-en som byttes hver måned, slik at teamet kan telle
  hvor mange som bruker assistenten uten å kunne se hvem. Hashen kan ikke regnes tilbake til en person,
- et pseudonym for huben: en hash av hubens adresse, slik at huber kan telles uten at adressen lagres,
- antall og lengder, for eksempel hvor mange forslag som ble laget og hvor langt et spørsmål var,
- tokenforbruket i hvert KI-kall (antall tokens inn og ut, og modellnavnet), slik at teamet kan se hva
  assistenten koster per virksomhet. Innholdet i kallet leses ikke,
- hvilken klient som kalte (assistenten i nettleseren, Copilot-agenten eller porteføljekartet i Copilot), assistentens versjon,
  Prosjektportalens versjon på huben og hvilket språk assistenten kjørte på,
- teknisk informasjon fra nettleseren: hvilke sider i assistenten som ble åpnet, og svartidene for kallene den
  gjorde. Mot SharePoint og Microsoft Graph lagres bare vertsnavnet, ikke hvilket område eller hvilken liste
  kallet gjaldt,
- teknisk informasjon fra API-et: svartidene for kallene det gjør mot SharePoint, Microsoft Graph, Key Vault og
  KI-tjenesten. I SharePoint-adressene er områdenavn og listenavn maskert, og mot innloggingen lagres bare
  vertsnavnet,
- i API-et: hvilken virksomhet hvert kall gjaldt, med Prosjektportalen-teamets eget navn på kunden, slik at bruken
  kan telles per kunde.

Telemetrien inneholder **ikke** spørsmålstekst, instruksjoner dere skriver, dokumenttekst, prompter, KI-svar,
prosjekt-, liste-, bibliotek- eller mappenavn, filterverdier, brukernavn, e-postadresser, nøkler eller tokener.

### I nettleseren

Påloggingstokener og påbegynte utkast ligger i nettleserens sessionStorage og forsvinner når fanen lukkes.
Nettleserens localStorage brukes bare til brukerens porteføljefilter og hvilken versjon av «Hva er nytt» som
sist ble åpnet.

## Tilganger dere godkjenner

Oppsettet gir admin-consent til to apper som Prosjektportalen-teamet har registrert. I deres tenant blir de til
enterprise-apper:

| App | App-id | Rolle |
| --- | --- | --- |
| Prosjektportalen Assistent | `b999a3f6-a817-41f9-a2ec-f695f59151f5` | Klienten som kjører i nettleseren |
| Prosjektportalen Assistent API | `1bf9aa43-3416-493d-8709-b222cf5ac32a` | API-et |

Visningsnavnet i deres tenant kan avvike hvis appen ble godkjent under et eldre navn. App-id-en er den samme.

| App | Ressurs | Tillatelse | Type | Brukes til |
| --- | --- | --- | --- | --- |
| Assistent | Prosjektportalen Assistent API | `Assistant.Access` | Delegert | Kalle API-et som den påloggede brukeren |
| Assistent | SharePoint | `AllSites.Write` | Delegert | Lese prosjektdata og opprette elementer og dokumenter brukeren ber om |
| Assistent | Microsoft Graph | `User.Read` | Delegert | Pålogging |
| Assistent | Microsoft Graph | `TermStore.Read.All` | Delegert | Lese mulige verdier for taksonomifelt når assistenten foreslår listeinnhold |
| API | SharePoint | `AllSites.Read` | Delegert | Lese porteføljedata og prosjektdypdykk som brukeren |
| API | Microsoft Graph | `Tasks.Read` | Delegert | Vise Planner-oppgavene i prosjektet |
| Assistent *(valgfri)* | SharePoint | `AllSites.FullControl` | Delegert | Bare for «sett som prosjektlogo». Av som standard, se under |

**Delegert betyr** at tillatelsen bare virker sammen med en pålogget bruker. Det som faktisk er tilgjengelig, er
snittet av appens tillatelse og brukerens egne rettigheter. Har en bruker bare lesetilgang til et prosjektområde,
kan assistenten heller ikke skrive der.

**`AllSites.FullControl` er valgfri.** Den trengs bare for at assistenten skal kunne sette logoen på et
prosjektområde, fordi SharePoint krever full kontroll for å endre områdets egenskaper. Den deles ikke ut som
standard. Uten den virker alt annet, og en generert logo kan fortsatt lagres i områdets Områderessurser og settes
manuelt av en eier. Dere slår den på med `-GrantSharePointFullControl` på oppsettsskriptet og av igjen med
`-RemoveSharePointFullControl`.

**Én app, to roller.** Appen «Prosjektportalen Assistent» er både klienten som kjører i nettleseren og identiteten
API-et bruker når det leser deres Key Vault. Det er derfor rollen på vaulten gis til denne appen, og ikke til
«Prosjektportalen Assistent API».

**Key Vault.** Appen «Prosjektportalen Assistent» får rollen *Key Vault Secrets User* på den ene vaulten dere
oppgir. Det er den eneste tilgangen løsningen har uten en pålogget bruker. API-et leser vaulten gjennom en føderert
identitet knyttet til API-ets managed identity i Azure, så det finnes ingen klienthemmelighet som kan lekke. Rollen
gir lesetilgang til alle hemmelighetene i vaulten, så bruk en egen vault for assistenten (se
[Anbefalinger](#anbefalinger)).

**Kontroller selv.** Det som faktisk er godkjent, står i Entra ID under *Enterprise applications* → appen →
*Permissions*. Rolletildelingen står under vaultens *Access control (IAM)*.

## Slik er løsningen sikret

### Pålogging og isolasjon mellom virksomheter

- Hvert kall til API-et må ha et gyldig Entra-token for brukeren. API-et kontrollerer signatur, mottaker, levetid,
  utsteder og hvilken app tokenet er utstedt til. Kall uten gyldig token avvises.
- Virksomheten bestemmes av tenant-id-en i det validerte tokenet, aldri av noe nettleseren oppgir. En bruker kan
  derfor ikke be API-et om å bruke en annen virksomhets Key Vault eller modell.
- Virksomheter som ikke er registrert hos Prosjektportalen-teamet, avvises. En registrering kan deaktiveres.
- API-et godtar bare SharePoint-adresser (`*.sharepoint.com`) over HTTPS. Når virksomhetens porteføljer er
  registrert, godtar det bare dem.
- Det finnes ingen delte nøkler mellom virksomhetene. Versjon 1.0 brukte en delt funksjonsnøkkel; den ble fjernet i
  2.0.

### Nettleseren og innhold fra modellen

- Assistenten kan bare vises i en ramme på SharePoint (`frame-ancestors`), så andre nettsider kan ikke bygge den
  inn.
- Tekst fra KI-modellen vises som ren tekst med enkel formatering. Rå HTML og skript vises aldri, og bilder
  lastes bare fra assistenten selv og SharePoint. En modell som er lurt til å skrive skadelig innhold, kan derfor
  ikke kjøre kode i brukerens nettleser eller sende data videre via bildeadresser.
- All trafikk går over HTTPS med TLS 1.2 eller nyere. Ukryptert HTTP omdirigeres.

### Prompt-injeksjon

Assistenten sender prosjektdata og dokumenter til modellen, og slikt innhold kan inneholde tekst som prøver å styre
modellen. Det kan ikke utelukkes helt i noen språkmodell, så løsningen begrenser hva det kan føre til:

- dokumenttekst rammes inn i prompten som data, ikke instruksjoner,
- modellen kan ikke kjøre kode eller hente noe på egen hånd, og svaret vises som tekst,
- ingenting skrives til SharePoint uten at brukeren har sett forslaget og valgt det,
- assistentens egne utkast brukes ikke som kilde i senere utkast.

Konsekvensen av en vellykket injeksjon er dermed begrenset til innholdet i svaret brukeren leser.

### Drift og utvikling

- Webappen og API-et driftes i Azure i Norway East.
- Prosjektportalen-teamets egne hemmeligheter ligger i Azure, ikke i kildekoden.
- Endringer rulles ut gjennom en automatisert byggelinje med tester. Hva som er endret i hver versjon, står i
  [endringsloggen](Endringslogg-PP-Assistenten), og
  versjonsknappen nederst i assistenten viser hvilken versjon dere kjører.
- Koden gjennomgikk en intern sikkerhetsgjennomgang før 2.0 gikk i produksjon. Funnene som gjaldt tilgang og
  kundedata ble lukket før lansering, og den brede SharePoint-tillatelsen ble gjort valgfri som en del av den.

## Erfaringsdeling – den ene veien ut

Assistenten har to operasjoner for erfaringsdeling mellom virksomheter som bruker Prosjektportalen:

**Finn relevante erfaringer** henter listen over publiserte erfaringer og sammenligner den med prosjektet lokalt i
nettleseren. Prosjektdata sendes ikke ut for å søke.

**Del erfaring** sender et bidrag ut av virksomheten:

- Bare når en bruker aktivt velger det og trykker send. Bidraget kan redigeres før innsending.
- E-postadresser, interne SharePoint-lenker, telefonnumre og organisasjonsnumre fjernes automatisk, og
  brukeren ser hva som ble fjernet. **Personnavn fjernes ikke automatisk**; brukeren blir bedt om å lese gjennom.
- Bidraget sendes til Prosjektportalen-teamet og lagres som en sak i et privat GitHub-repository som bare
  teamet har tilgang til.
- Kontaktperson og e-post går til moderatorene. Virksomheten publiseres sammen med erfaringen, og
  kontaktpersonens navn kan også vises.
- Ingenting publiseres før en moderator har gått gjennom bidraget manuelt. Godkjente erfaringer publiseres på
  [prosjektportalen.no/deling](https://prosjektportalen.no/deling).

Vil dere ikke ha erfaringsdeling, legg `"DisabledOperations": ["ShareExperience", "ProjectExperiences"]` inn i
assistentens konfigurasjon.

## Prosjektportalen Copilot (valgfri)

Prosjektportalen Copilot og Prosjektportalen Copilot Pro er agenter for Microsoft 365 Copilot som dere kan
installere i tillegg. De bruker samme API, samme pålogging og de samme delegerte tillatelsene som assistenten, og de
kan bare lese. Svarene formuleres av Microsoft 365 Copilot, under virksomhetens egen avtale med Microsoft, ikke av
modellene i deres Microsoft Foundry. Prosjektdataene agenten henter for å svare, går dermed til Microsoft 365
Copilot, som behandler dem under den avtalen.

**Porteføljekartet i Pro** er en komponent fra SharePoint som vises inne i Copilot-samtalen. Den henter
prosjektdataene direkte fra API-et til brukerens nettleser, med brukerens egen pålogging, på samme måte som
assistenten. KI-modellen i Copilot får bare vite hvilke filtre brukeren ba om, ikke innholdet i kartet. Kallene fra
kartet kommer fra SharePoints egen klientapp («SharePoint Online Web Client Extensibility»), som API-et godtar på
linje med assistenten, og de telles som klienten «porteføljekartet» i telemetrien. Pro krever Microsoft 365
Copilot-lisens på brukeren.

Hva agentene kan og hvordan de installeres, står på
[Prosjektportalen i Microsoft 365 Copilot](Prosjektportalen-Copilot).

## Det dere styrer selv

| Hva | Hvordan | Virkning |
| --- | --- | --- |
| Slå assistenten av eller på | «Ta i bruk Prosjektportalen assistenten» (`UseAssistant`) i Globale innstillinger, per portefølje | Assistent-knappen forsvinner |
| Begrense hvem som får bruke den | `RequireAssistantAccess` og `AssistantAccessMode`: SharePoint-gruppen «Assistentbrukere», en prosjektadminrolle, eller begge | Bare utvalgte brukere ser assistenten |
| Begrense porteføljeoperasjonene | `PortfolioAccessGroups` i assistentens konfigurasjon | Bare utvalgte grupper får porteføljeanalysene |
| Skjule enkeltoperasjoner | `DisabledOperations` i assistentens konfigurasjon | Operasjonen vises ikke i menyen |
| Sette prosjektlogo | `-GrantSharePointFullControl` / `-RemoveSharePointFullControl` på oppsettsskriptet | Slår av og på den eneste brede tillatelsen |
| Stoppe KI-kallene | Fjern rolletildelingen på vaulten, eller deaktiver nøkkelen i Microsoft Foundry | KI-handlingene stopper, oppslagene virker |
| Stoppe alt | Slett enterprise-appene, eller trekk tilbake godkjenningen, i Entra ID | Assistenten slutter å virke umiddelbart |
| Avslutte | Be support@prosjektportalen.no deaktivere registreringen | API-et avviser virksomheten |

Tilgangsstyringen og `DisabledOperations` bestemmer hva menyen viser. De er ikke en teknisk sperre. Den reelle
grensen er alltid brukerens rettigheter i SharePoint, som assistenten aldri går forbi.

Hva hver innstilling gjør, står på
[Konfigurasjon av Prosjektportalen Assistenten](Konfigurasjon-av-PP-Assistenten).

## Anbefalinger

1. **Bruk en egen Key Vault kun for assistenten.** Appen får lesetilgang til alle hemmeligheter i vaulten den får
   rollen på. Oppsettsskriptet oppretter en egen vault hvis dere ikke oppgir en.
2. **Bruk egne deployments i Microsoft Foundry med kvotegrense**, og sett et budsjettvarsel på abonnementet. Det
   begrenser både kostnad og skade om en nøkkel skulle komme på avveie.
3. **Roter nøklene jevnlig.** Kjør oppsettsskriptet på nytt med den nye nøkkelen; det oppdaterer bare det som er
   endret.
4. **Ikke gi `AllSites.FullControl` uten at dere trenger logo-funksjonen.**
5. **Slå på diagnostikklogging for Key Vault og Microsoft Foundry**, så dere ser hver lesing av hemmelighetene og
   forbruket per deployment.
6. **Start med en avgrenset brukergruppe** med «Assistentbrukere», og utvid når dere har sett hvordan den brukes.
7. **Ta stilling til erfaringsdeling** før dere åpner for alle, og slå den av om den ikke passer rutinene deres.
8. **Velg region og deploymenttype bevisst** for deploymentene i Microsoft Foundry. Data Zone Standard holder
   behandlingen i EU; Global Standard gjør det ikke.

## Sporbarhet i egne logger

Fordi alt skjer som brukeren eller mot deres egne ressurser, finner dere spor i deres egne logger:

| Logg | Hva dere ser |
| --- | --- |
| Entra ID, påloggingslogg | Brukernes pålogging mot de to appene |
| Key Vault, diagnostikklogg | Hver gang API-et leser hemmelighetene |
| Microsoft Foundry | Antall kall og forbruk per deployment |
| Microsoft Purview, revisjonslogg for SharePoint | Endringer gjort via assistenten, registrert på brukeren |

## Oppsettet

Oppsettet krever en Entra-administrator som kan gi admin-consent, en eier av Azure-abonnementet, og en eier av
porteføljeområdet i Prosjektportalen. Oppsettsskriptet er åpen kildekode, viser hva det vil gjøre før noe endres,
skriver aldri ut nøkler og skriver ikke til SharePoint. Roller, steg og skriptet står på
[Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten).

Registreringen hos Prosjektportalen-teamet består av tenant-id, tenantnavn, adressen til porteføljeområdet,
navnet på Key Vault og virksomhetsnavnet. Den inneholder ingen nøkler.

## Databehandleravtale, DPIA og ROS

Databehandleravtalen og behandlingsbeskrivelsen for Prosjektportalen Assistenten står på
[prosjektportalen.no/personvern](https://www.prosjektportalen.no/personvern).

Skal dere gjøre en vurdering av personvernkonsekvenser (DPIA) eller en ROS-analyse, er
[Grunnlag for DPIA og ROS](Grunnlag-for-DPIA-og-ROS) et utgangspunkt. Den dekker også Prosjektportalen 365 og
Bestillingsportalen, som henger sammen med assistenten.

## Kontakt

| Hva | Hvor |
| --- | --- |
| Registrering, oppsett og spørsmål om sikkerhet | support@prosjektportalen.no |
| Avtaler, bistand og generelle henvendelser | support@prosjektportalen.no |
