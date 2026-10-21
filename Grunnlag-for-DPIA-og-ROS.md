# Grunnlag for DPIA og ROS

> **Dette er ikke en DPIA eller en ROS-analyse.** Vurderingen av personvernkonsekvenser (DPIA, personvernforordningen
> artikkel 35) og risiko- og sårbarhetsanalysen (ROS) er virksomhetens egne. Bare dere kjenner formålet, dataene,
> brukerne og hva dere tåler av risiko. Siden gir fakta om løsningene, risikoene slik vi ser dem, tiltakene som er
> bygget inn, og spørsmålene dere må svare på selv. Strukturen følger
> [Datatilsynets veiledning om DPIA](https://www.datatilsynet.no/rettigheter-og-plikter/virksomhetenes-plikter/vurdering-av-personvernkonsekvenser/),
> så avsnitt kan løftes rett inn i deres egen vurdering.

Siden dekker tre løsninger som ofte brukes sammen: **Prosjektportalen 365**, **Bestillingsportalen** og
**Prosjektportalen Assistenten**. Bruker dere flere av dem, bør de vurderes samlet, fordi de henger sammen.

## Hvordan løsningene henger sammen

| Løsning | Hva den gjør | Hvor den kjører |
| --- | --- | --- |
| Prosjektportalen 365 | Prosjekt- og porteføljestyring i SharePoint og Microsoft 365-grupper | Deres Microsoft 365-tenant |
| Bestillingsportalen | Bestilling, godkjenning og opprettelse av Teams, grupper og områder, og invitasjon av gjester | Deres tenant og deres Azure-abonnement |
| Prosjektportalen Assistenten | KI-assistent som oppsummerer, skriver utkast og analyserer prosjekter og porteføljer | Klient i deres tenant, API hos Prosjektportalen-teamet, KI-modell og Key Vault i deres Azure-abonnement |

Tre sammenhenger er viktige for vurderingen:

1. **Tilgangen settes ett sted og gjelder overalt.** Bestillingsportalen kan opprette områdene prosjektene ligger
   i, og setter eiere, medlemmer og gjester. Det medlemskapet bestemmer hva Prosjektportalen viser en bruker, og
   dermed hva assistenten kan lese og sende til KI-modellen på brukerens vegne. Feil i tilgangen ett sted slår ut
   i alle tre.
2. **Personopplysningene ligger i Prosjektportalen.** Assistenten lagrer ikke data selv. Den leser det som allerede
   er registrert i Prosjektportalen, blant annet statusrapporter, interessentregisteret og prosjektloggen. Hva dere
   registrerer der, avgjør hva som kan nå KI-modellen.
3. **Alle tre sender noe til Prosjektportalen-teamet.** Installasjonsskriptene til Prosjektportalen og
   Bestillingsportalen sender en installasjonsmelding, malkatalogen i Prosjektportalen sender telemetri, og
   assistentens API behandler data mens et kall pågår. Se [Hva som sendes ut](#hva-som-sendes-ut-av-tenanten).

## Roller

| Løsning | Prosjektportalen-teamets rolle |
| --- | --- |
| Prosjektportalen 365 | Leverandør av programvaren (åpen kildekode). Ingen tilgang til dataene deres |
| Bestillingsportalen | Leverandør av programvaren (åpen kildekode). Ingen tilgang til dataene deres |
| Prosjektportalen Assistenten | Databehandler, etter [standard databehandleravtale](https://www.prosjektportalen.no/personvern) |
| Installasjonsmeldinger og katalogtelemetri | Behandlingsansvarlig, for innsikt i hvilke versjoner og maler som er i bruk |

Bistand der Prosjektportalen-teamet får tilgang til tenanten deres, reguleres i egen avtale.

## Systematisk beskrivelse av behandlingen

### Prosjektportalen 365

**Personopplysninger som registreres i deres SharePoint**

- Prosjektinformasjon: prosjektleder, prosjekteier og andre roller.
- Statusrapporter og prosjektlogg, med fritekst.
- Interessentregisteret: navn, rolle og kontaktopplysninger, og *vurderinger* av hver interessents innflytelse,
  interesse og strategi.
- Usikkerheter, gevinster, leveranser og idéer, med ansvarlige personer.
- Ressursallokering: hvem som er allokert, og fravær med type (linjeoppgaver, permisjon, kompetanse, andre oppdrag,
  annet) og en fritekstkommentar.

**Tilganger.** Brukerne ser det SharePoint-rettighetene og gruppemedlemskapet gir dem. Webdelene bruker Microsoft
Graph med de delegerte tillatelsene `Directory.Read.All`, `User.Read.All` og `Group.ReadWrite.All`, beskrevet på
[API-godkjenninger](API‐godkjenninger). Slike tillatelser gis til tenantens felles SharePoint Framework-identitet, og
kan derfor også brukes av andre SharePoint Framework-løsninger som publiseres i app-katalogen.

### Bestillingsportalen

**Personopplysninger som lagres i deres SharePoint og Azure**

- Bestillinger: hvem som bestilte, eiere, medlemmer og tilleggsinformasjon bestilleren skriver.
- Gjesteforespørsler: e-post, navn og selskap for eksterne gjester, og hvem som inviterte. Bestilleren registreres
  som gjestens sponsor i Entra ID.
- Kjørehistorikken i Logic Apps inneholder bestillingsdataene, med Azures standard oppbevaringstid.

**Tilganger.** Løsningen kjører med applikasjonstillatelser gjennom managed identities, uten hemmeligheter. De
bredeste er `Sites.FullControl.All` (SharePoint) og `Group.ReadWrite.All`; gjesteinvitasjon bruker i tillegg
`User.Invite.All` og `User.ReadWrite.All`. Hver tillatelse er koblet til kallene som bruker den i
[Datatilgang og sikkerhet](https://github.com/Puzzlepart/bestillingsportalen/blob/main/Data-access-security.md), og
alle lister og felt står i [Datalagre](https://github.com/Puzzlepart/bestillingsportalen/blob/main/Data-stores.md).

### Prosjektportalen Assistenten

Assistenten leser med brukerens rettigheter fra Prosjektportalen og Planner, og sender teksten via
Prosjektportalen-teamets API til KI-modellen i deres eget Azure-abonnement. Den leser blant annet statusrapporter,
fasesjekklister, interessentregisteret, usikkerheter, gevinster, leveranser, prosjektloggen og dokumenter brukeren
velger. Den leser ikke ressursallokeringen. Spørsmål, dokumenttekst og svar lagres ikke hos Prosjektportalen-teamet.

Hele beskrivelsen står på [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten) og i
[behandlingsbeskrivelsen](https://www.prosjektportalen.no/personvern/pp-assistenten-behandlingsbeskrivelse).

### Hva som sendes ut av tenanten

| Fra | Hva | Til | Kan slås av |
| --- | --- | --- | --- |
| Installasjonsskriptet til Prosjektportalen | Adressen til porteføljeområdet, versjon, kanal, tidspunkt og navnene på parameterne som ble brukt. Til og med versjon 1.14 også innloggingsnavnet til den som installerte og hele kommandolinjen | Prosjektportalen-teamets Azure-abonnement | Fra versjon 1.15: `-SkipPingback` |
| Installasjonsskriptet til Bestillingsportalen | Adressen til bestillingsområdet, versjon, tidspunkt og navnene på parameterne som ble brukt. Til og med versjon 1.0.0 også brukernavnet til den som installerte og hele kommandolinjen | Samme mottaker | Fra versjonen etter 1.0.0: `-SkipPingback` |
| Malkatalogen i Prosjektportalen | Tenant-id, adressen til porteføljeområdet, hvilken malpakke og versjon som ble installert, oppdatert eller fjernet, og en avkortet feilmelding. Ingenting om sluttbrukere eller prosjektinnhold | Prosjektportalen-teamets tjeneste for katalogtelemetri, lagret i EU (Frankfurt) | Ja: `CatalogTelemetryEnabled` = `0` i Globale innstillinger |
| Prosjektportalen Assistenten | Prosjektdata brukeren ber om, behandlet i minnet og videresendt til deres KI-modell; bruksstatistikk | Prosjektportalen-teamets API i Azure Norway East | Ja, ved å slå av assistenten |
| Prosjektportalen Assistenten, «Del erfaring» | Erfaringen brukeren aktivt sender inn | Moderering hos Prosjektportalen-teamet, publisering på prosjektportalen.no | Ja: `DisabledOperations` |

Prosjektportalen henter i tillegg versjonsinformasjon og malkatalogen fra GitHub i nettleseren. Det sendes ingen
data om virksomheten utover en vanlig nettleserforespørsel.

## Risikoer og innebygde tiltak

Tabellen kan brukes både i DPIA-en (risiko for de registrerte) og i ROS-analysen (informasjonssikkerhet). Dere setter
sannsynlighet og konsekvens ut fra deres egen bruk.

| # | Risiko | Gjelder | Innebygd i løsningen | Det dere kan gjøre |
| --- | --- | --- | --- | --- |
| 1 | Personer får tilgang til prosjektdata de ikke skal ha, gjennom feil medlemskap eller gjester | Alle tre | Prosjektportalen og assistenten følger SharePoint-rettighetene. Bestillingsportalen har godkjenningsflyt og registrerer sponsor for gjester | Godkjenn bestillinger bevisst, gjennomgå tilganger jevnlig, og bruk tilgangsgjennomganger i Entra ID for gjester |
| 2 | Assistenten sammenstiller data brukeren har tilgang til, men aldri ville funnet selv, for eksempel på tvers av porteføljen | Prosjektportalen Assistenten | Delegert tilgang. Porteføljeoperasjonene er begrenset til porteføljegruppene | Rydd i overdeling før utrulling, begrens porteføljetilgangen, og slå av operasjoner dere ikke trenger |
| 3 | Særlige kategorier personopplysninger havner i fritekst, for eksempel helseopplysninger i en fraværskommentar eller i prosjektloggen | Prosjektportalen, Prosjektportalen Assistenten | Assistenten leser ikke ressursallokeringen. Spørsmål og svar lagres ikke | Gi retningslinjer for hva som skrives i fritekstfelt |
| 4 | Vurderinger av enkeltpersoner i interessentregisteret sendes til KI-modellen og gjengis i utkast | Prosjektportalen, Prosjektportalen Assistenten | Utkast lagres bare når brukeren velger det | Vurder hvordan interessentregisteret brukes, og om personvurderinger hører hjemme der |
| 5 | Feil eller oppdiktede KI-svar brukes som beslutningsgrunnlag | Prosjektportalen Assistenten | Porteføljeoversiktene beregnes fra dataene før KI legges på. Svar er forslag, og ingenting skrives uten at brukeren godkjenner | Opplæring, og ingen automatiserte avgjørelser om personer |
| 6 | Tekst i et dokument prøver å styre KI-modellen (prompt-injeksjon) | Prosjektportalen Assistenten | Dokumenttekst rammes inn som data, modellen kan ikke kjøre kode, og svar vises som tekst | Opplæring |
| 7 | Data forlater virksomheten gjennom erfaringsdeling | Prosjektportalen Assistenten | Bare ved aktiv innsending, automatisk vasking, samtykke for kontaktopplysninger og manuell moderering | Slå av erfaringsdeling om den ikke passer rutinene |
| 8 | KI-nøkkelen kommer på avveie og modellen misbrukes | Prosjektportalen Assistenten | Nøkkelen ligger bare i deres Key Vault, og sendes aldri til nettleseren | Egen Key Vault, kvotegrense og budsjettvarsel, og jevnlig rotasjon |
| 9 | Prosjektportalen-teamets driftsmiljø kompromitteres | Prosjektportalen Assistenten | Ingen lagring av innhold, føderert identitet uten hemmelighet, og tenant-isolasjon i API-et | Overvåk lesingen av Key Vault, og trekk tilbake godkjenningen i Entra ID ved mistanke |
| 10 | De brede applikasjonstillatelsene misbrukes ved at noen endrer Logic Apps eller runbooks | Bestillingsportalen | Managed identities, ingen hemmeligheter som kan lekke | Begrens hvem som har Contributor-roller på ressursgruppen, og behandle dem som SharePoint-administratorer |
| 11 | En annen SharePoint Framework-løsning bruker Graph-tillatelsene Prosjektportalen har fått | Prosjektportalen | – | Kontroller hvem som kan publisere i app-katalogen |
| 12 | Gjester blir liggende med tilgang etter at behovet er borte | Bestillingsportalen | Sponsor registreres på gjestekontoen. Valgfri felles gruppe for gjester | Livssyklus og tilgangsgjennomgang for gjester |
| 13 | Eldre installasjonsskript sender brukernavnet til den som installerte og hele kommandolinjen ut av tenanten | Prosjektportalen, Bestillingsportalen | Fra Prosjektportalen 1.15 og versjonen av Bestillingsportalen etter 1.0.0 sendes verken brukernavn eller parameterverdier, og meldingen kan slås av | Oppgrader, eller kjør med `-SkipPingback`. Ikke lim inn hemmeligheter som sertifikater direkte på kommandolinjen |
| 14 | Assistentens API er utilgjengelig | Prosjektportalen Assistenten | Prosjektportalen og Bestillingsportalen virker uavhengig av API-et | Ingen tiltak nødvendig for resten av løsningen |

## Spørsmål dere må svare på selv

- **Formål og behandlingsgrunnlag.** Hva skal KI brukes til i prosjektstyringen, og hva er behandlingsgrunnlaget
  (artikkel 6)? Hvordan informeres de ansatte og andre som er registrert i prosjektdataene (artikkel 13 og 14)?
- **Nødvendighet og forholdsmessighet.** Hvilke operasjoner trenger dere, og hvilke kan slås av?
- **Hvilke personopplysninger registreres i Prosjektportalen?** Er det særlige kategorier, og hvem bestemmer hva som
  skrives i fritekst og i interessentregisteret?
- **Hvem skal ha tilgang?** Gjelder det også gjester, og hvem godkjenner bestillinger og gjesteinvitasjoner?
- **Hvor skal KI-modellen kjøre?** Hvilken region og deploymenttype (Data Zone Standard holder behandlingen i EU, Global Standard gjør det ikke), og hvordan forholder dere dere til Microsofts misbruksovervåking? Se [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten).
- **Erfaringsdeling:** på eller av?
- **Oppbevaring.** Hvor lenge skal bestillinger, gjesteforespørsler og kjørehistorikk i Logic Apps ligge?
- **Logging og oppfølging.** Hvem følger med på påloggingslogger, Key Vault, Microsoft Foundry og revisjonsloggen i
  Microsoft Purview?

## Mer dokumentasjon

| Hva | Hvor |
| --- | --- |
| Sikkerhet i assistenten | [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten) |
| Databehandleravtale og behandlingsbeskrivelse for assistenten | [prosjektportalen.no/personvern](https://www.prosjektportalen.no/personvern) |
| Graph-tillatelsene i Prosjektportalen | [API-godkjenninger](API‐godkjenninger) |
| Komponenter og tilganger i Bestillingsportalen | [Teknisk løsningsbeskrivelse](https://github.com/Puzzlepart/bestillingsportalen/blob/main/Teknisk-losningsbeskrivelse.md) |
| Datatilsynets veiledning og sjekkliste | [Vurdering av personvernkonsekvenser](https://www.datatilsynet.no/rettigheter-og-plikter/virksomhetenes-plikter/vurdering-av-personvernkonsekvenser/) |
