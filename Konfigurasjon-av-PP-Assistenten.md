# Konfigurasjon av Prosjektportalen Assistenten

Denne siden beskriver alle innstillingene som styrer Prosjektportalen Assistenten: hva de gjør, hva standardverdien er, og
hvem som bør endre dem. Skal du sette opp assistenten første gang, følg [Oppsett av Prosjektportalen Assistenten](Oppsett-av-PP-Assistenten)
først. Denne siden er oppslagsverket etterpå.

Innstillingene ligger på tre nivåer:

1. **Globale innstillinger** i Prosjektportalen avgjør *om* og *for hvem* Assistent-knappen vises, og hvilken utgave
   som lastes. Disse leses av Prosjektportalen selv.
2. **AssistantConfig** er ett av elementene i Globale innstillinger, og inneholder et JSON-objekt som assistenten leser
   når den starter. Det styrer pålogging, tilgang til porteføljeoperasjoner, hvilke operasjoner som vises og
   erfaringsdeling.
3. **Tilgang til data** styres ikke av assistenten i det hele tatt. Den leser og skriver alltid som den påloggede
   brukeren, med brukerens egne rettigheter i SharePoint og Planner.

Alle innstillingene gjelder per porteføljeområde (hub). Har virksomheten flere porteføljer, konfigureres hver for seg.

## Globale innstillinger

Gå til Prosjektportalen-konfigurasjonen → **Globale innstillinger** på porteføljeområdet. Innstillingene for
assistenten ligger under kategorien **Assistent**. Endringer krever at du er eier av porteføljeområdet.

| Nøkkel | Tittel i lista | Standard | Hva den gjør |
| --- | --- | --- | --- |
| `UseAssistant` | Ta i bruk Prosjektportalen assistenten | `0` | `1` viser Assistent-knappen i bunnen av porteføljeområdet og alle prosjektområdene i huben. `0` skjuler den helt, og ingen kall gjøres. |
| `AssistantConfig` | Konfigurasjonsoppsett for assistenten | tom JSON | JSON-objektet assistenten leser ved oppstart. Alle feltene står i [AssistantConfig](#assistantconfig) under. |
| `RequireAssistantAccess` | Krev tilgang for å bruke assistenten | `0` | `0`: alle som ser Prosjektportalen ser knappen. `1`: bare brukere som passerer tilgangssjekken i `AssistantAccessMode`. |
| `AssistantAccessMode` | Tilgangsmodus for assistenten (group, role eller both) | `group` | Hvordan tilgangen sjekkes når `RequireAssistantAccess` er `1`. Se [Hvem ser knappen](#hvem-ser-knappen). |
| `UseBetaChannel` | Bruk beta-kanal for assistenten | `0` | `1` laster assistenten fra `BetaEndpointUrl` i stedet for `EndpointUrl`. For virksomheter som vil prøve nye funksjoner før de er stabile. |
| `EndpointUrl` | Endepunkt URL for assistenten | satt ved installasjon | Adressen til produksjonsutgaven av assistenten, driftet av Prosjektportalen-teamet. Endre bare etter avtale med oss. |
| `BetaEndpointUrl` | Beta-endepunkt URL for assistenten | satt ved installasjon | Adressen til beta-utgaven. Samme forbehold. |

To ting å vite:

- **Footeren må være på.** Assistent-knappen er en del av Prosjektportalens footer. Er `ShowFooter` satt til `0`
  under kategorien Generelt, vises heller ikke assistenten, uansett hva `UseAssistant` sier.
- **Innstillingene bufres i nettleseren.** Etter en endring kan det ta noen minutter før den slår inn. Tøm
  nettleserens applikasjonsbuffer om du vil teste med én gang.

## Hvem ser knappen

Med `RequireAssistantAccess` på `0` ser alle brukere av Prosjektportalen knappen. Sett den til `1` for å begrense,
og velg hvordan med `AssistantAccessMode`:

| Modus | På porteføljeområdet | På et prosjektområde |
| --- | --- | --- |
| `group` | Medlem av SharePoint-gruppen **Assistentbrukere** på porteføljeområdet | Samme gruppe |
| `role` | Medlem av **Assistentbrukere** (rollesjekk finnes ikke på porteføljenivå) | Har en prosjektadministrasjonsrolle i prosjektet som gir tilgangen **Assistenttilgang** |
| `both` | Medlem av **Assistentbrukere** | Må oppfylle både gruppe- og rollekravet |

**Gruppen Assistentbrukere** opprettes av Prosjektportalen ved installasjon, på porteføljeområdet. Legg brukere inn
der som i enhver annen SharePoint-gruppe. Den styrer bare om knappen vises; den gir ingen rettigheter til data.

**Rollene** defineres i lista **Prosjektadministrasjonsroller** på porteføljeområdet. En rolle peker på et felt i
prosjektinformasjonen (for eksempel Prosjektleder eller Prosjekteier) eller på en SharePoint-gruppe, og har et sett
tilganger fra lista **Prosjektadministrasjonstilganger**. Gi rollen tilgangen **Assistenttilgang**, så får alle som
har den rollen i et prosjekt se assistenten der. Eiere av prosjektområdet har alle tilganger.

Hva som vises *inne i* assistenten styres av AssistantConfig under: porteføljeoperasjonene krever medlemskap i
en av gruppene i `PortfolioAccessGroups` (eller at du er områdesamlingsadministrator på huben), og enkeltoperasjoner
kan skjules for alle med `DisabledOperations`. Står feltet tomt, gjelder i stedet Porteføljeadministratorer og eiergruppen
på porteføljeområdet; fyller du det ut, er det bare gruppene i lista som teller.

## AssistantConfig

`AssistantConfig` er JSON-objektet i elementet «Konfigurasjonsoppsett for assistenten». `TenantId` og `ApiScope` er de
eneste obligatoriske feltene; oppsettsskriptet skriver dem ut for deg. Resten er valgfrie.

| Felt | Type | Påkrevd | Beskrivelse |
| --- | --- | --- | --- |
| `TenantId` | tekst | **Ja** | Entra tenant-id som eier porteføljeområdet. Brukes ved pålogging mot API-et. |
| `ApiScope` | tekst | **Ja** | Alltid `api://1bf9aa43-3416-493d-8709-b222cf5ac32a/Assistant.Access`. Ett token dekker alle operasjonene. |
| `PortfolioAccessGroups` | liste av tekst | Nei | SharePoint-grupper på porteføljeområdet som får porteføljeoperasjonene. Nye installasjoner får feltet ferdig utfylt med `["Porteføljeadministratorer"]` (`["Portfolio administrators"]` på engelsk installasjon), standardgruppen Prosjektportalen oppretter. Mangler feltet, slik det gjør i eldre oppsett, får medlemmer av Porteføljeadministratorer og eiergruppen på porteføljeområdet tilgang. En utfylt liste erstatter denne standarden: eiergruppen får da ikke porteføljeoperasjonene med mindre den står i lista. Områdesamlingsadministratorer på huben får alltid tilgang. |
| `DisabledOperations` | liste av tekst | Nei | Operasjoner som skjules i menyen for alle brukere, i både prosjekt- og porteføljescope. Nøklene står i [Operasjonsnøkler](#operasjonsnøkler-for-disabledoperations). Tom eller manglende betyr at alt er på. |
| `PlannerTasksEnabled` | ja/nei | Nei | Om prosjektoperasjonene skal hente Planner-oppgaver. Standard `true`. Sett `false` hvis dere ikke bruker Planner eller ikke har godkjent Graph-tillatelsen `Tasks.Read`. |
| `FinalReportFolder` | tekst | Nei | Mappe i prosjektets dokumentbibliotek der sluttrapporten lagres. Standard `Sluttrapport`. Opprettes ved behov. |
| `FinalReportMaxDocumentChars` | tall | Nei | Tak for hvor mye tekst valgte prosjektdokumenter kan bidra med til sluttrapporten, i tegn. Standard `120000` (om lag 40 000 tokens). Senk den hvis KI-modellen har lav kvote. |
| `Organisasjonsnavn` | tekst | Nei | Virksomhetens navn slik det skal stå i en erfaringsdeling, f.eks. `Asker kommune`. Forhåndsutfyller delingsskjemaet; brukeren kan endre det. |
| `Virksomhetstype` | tekst | Nei | `kommune`, `fylkeskommune`, `helseforetak`, `stat` eller `privat`. Gjør at «Finn relevante erfaringer» rangerer erfaringer fra liknende virksomheter høyere. Uten feltet er dette signalet i praksis inaktivt. |
| `IdeaApiScope` | tekst | Nei | Utgått navn på `ApiScope` fra versjon 1.0. Leses fortsatt, men bør erstattes. |
| `KeyVaultName` | tekst | Nei | Fra versjon 1.0. Brukes ikke lenger; vault-navnet sendes til Prosjektportalen-teamet ved registrering. |

Eksempel med de vanligste valgfrie feltene:

```json
{
  "TenantId": "00000000-0000-0000-0000-000000000000",
  "ApiScope": "api://1bf9aa43-3416-493d-8709-b222cf5ac32a/Assistant.Access",
  "PortfolioAccessGroups": ["Porteføljeadministratorer"],
  "DisabledOperations": [],
  "Organisasjonsnavn": "Asker kommune",
  "Virksomhetstype": "kommune"
}
```

Ugyldig JSON gjør at assistenten ikke starter, og sier fra om det. Ukjente felt ignoreres.

## Operasjonsnøkler for DisabledOperations

Hver operasjon i assistenten har et teknisk navn. Fører du navnet opp i `DisabledOperations`, forsvinner operasjonen
fra menyen for alle brukere, uavhengig av hvem som ellers har tilgang. Store og små bokstaver spiller ingen rolle.
En feilstavet nøkkel ignoreres og varsles i nettleserens konsoll.

```json
{
  "TenantId": "…",
  "ApiScope": "…",
  "DisabledOperations": ["ProjectLogo", "ShareExperience", "PortfolioEarlyWarning"]
}
```

| Nøkkel | Operasjon | Vises |
| --- | --- | --- |
| `ListContent` | Opprett listeinnhold | Prosjekt og portefølje |
| `ProjectLogo` | Foreslå logo for prosjektet | Prosjekt |
| `ProjectStatus` | Oppsummer prosjektstatus | Prosjekt |
| `ProjectIndicators` | Prosjektindikatorer | Prosjekt |
| `ProjectAsk` | Spør om prosjektet | Prosjekt |
| `PhaseTransition` | Forbered faseovergang | Prosjekt |
| `FinalReport` | Lag sluttrapport | Prosjekt |
| `ProjectExperiences` | Finn relevante erfaringer | Prosjekt |
| `ShareExperience` | Del erfaring | Prosjekt |
| `PortfolioProjects` | Vis prosjektportefølje | Portefølje |
| `PortfolioEarlyWarning` | Tidligvarsel | Portefølje |
| `PortfolioReportingFollowUp` | Rapporteringsoppfølging | Portefølje |
| `PortfolioPhaseGates` | Faseoverganger | Portefølje |
| `PortfolioDataQuality` | Datakvalitet i porteføljen | Portefølje |
| `PortfolioAsk` | Spør porteføljen | Portefølje |
| `PortfolioReport` | Lag porteføljerapport | Portefølje |
| `IdeaPrioritization` | Prioritering av idéer | Portefølje |
| `IdeaGeneration` | Opprett idéer fra dokument | Portefølje |

`PortfolioSummary` (den tidligere «Lag styringsrapport», slått sammen med porteføljerapporten i 2.5.0) godtas fortsatt i
lista, men har ingen virkning.

## Vanlige oppsett

**Pilot i én portefølje.** Sett `UseAssistant` til `1` bare på den porteføljen som skal prøve. Hver
Prosjektportalen-installasjon har sine egne Globale innstillinger.

**Pilot med en håndfull brukere.** `UseAssistant = 1`, `RequireAssistantAccess = 1`, `AssistantAccessMode = group`,
og legg pilotbrukerne i gruppen **Assistentbrukere**.

**Bare prosjektledere og prosjekteiere.** `RequireAssistantAccess = 1`, `AssistantAccessMode = role`, og gi rollene
Prosjektleder og Prosjekteier tilgangen **Assistenttilgang** i Prosjektadministrasjonsroller. På porteføljeområdet
gjelder fortsatt gruppen.

**Uten erfaringsdeling ut av virksomheten.** `"DisabledOperations": ["ShareExperience", "ProjectExperiences"]`.
Da kan erfaringer heller ikke deles fra sluttrapportutkastet. Selve sluttrapporten lagres bare i prosjektet og sender
ingenting ut av virksomheten.

**Uten Planner.** `"PlannerTasksEnabled": false`. Sparer ett Graph-kall per prosjektoppslag og fjerner meldingen om
manglende godkjenning.

**Lav KI-kvote.** Senk `FinalReportMaxDocumentChars`, for eksempel til `60000`, så sluttrapporten aldri sender mer enn
det til modellen. Se også [Oppsett → Kostnader](Oppsett-av-PP-Assistenten#kostnader).

## Det som ikke kan konfigureres her

- **Hvilken KI-modell som brukes** ligger i virksomhetens egen Key Vault, ikke i Prosjektportalen. Bytt modell ved å
  kjøre oppsettsskriptet igjen med nytt modellnavn. Se [Oppsett → Vedlikehold](Oppsett-av-PP-Assistenten#vedlikehold).
- **Terskler** som «utdatert statusrapport = 30 dager» er faste i denne versjonen. De står i
  [Prosjektportalen Assistenten → Terskler](PP-Assistenten#terskler-i-porteføljeoperasjonene).
- **Hva brukeren får se av data** følger SharePoint-rettighetene. Assistenten kan ikke gi mer, og ikke mindre.
