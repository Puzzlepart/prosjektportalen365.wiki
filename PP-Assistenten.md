# PP Assistenten

> **Merk:** PP Assistenten er under aktiv utvikling, og nye funksjoner legges til fortløpende. Denne siden beskriver **versjon 2.0**, satt i produksjon 15. september 2026.

Denne siden forklarer hva assistenten er og hva den kan. Skal du sette den opp, gå til
[Oppsett av PP Assistenten](Oppsett-av-PP-Assistenten).

## Hva er PP Assistenten?

PP Assistenten er et KI-drevet verktøy integrert i Prosjektportalen 365. Den hjelper prosjektledere og porteføljeansvarlige med å få oversikt, skrive utkast og finne mønstre i egne data — direkte fra Prosjektportalen.

Assistenten åpnes som et sidepanel fra bunnen av Prosjektportalen. Hva den tilbyr avhenger av hvor du står: i et **prosjektområde** får du prosjektoperasjonene, på **porteføljeområdet** får du porteføljeoperasjonene.

<!-- SKJERMBILDE: assistenten-knapp.png — Vis assistent-knappen i Prosjektportalen-footeren -->

**Alt bygger på virksomhetens egne data.** Assistenten leser statusrapporter, fasesjekklister og registre i deres egen Prosjektportalen, og sender dem til virksomhetens egen KI-modell i Azure. Ingen prosjektdata lagres hos Prosjektportalen-teamet.

## Slik kommer du i gang

Assistenten er **avslått som standard** og må aktiveres av en IT-administrator. Oppsettet krever Azure AI Foundry, en Key Vault og at virksomheten registreres hos Prosjektportalen-teamet.

Se [Oppsett av PP Assistenten](Oppsett-av-PP-Assistenten). Det tar under en halvtime.

Når assistenten er aktivert, ser du en assistent-knapp i bunnen av Prosjektportalen. Første gang du klikker, blir du bedt om å logge inn — tillat popup hvis nettleseren blokkerer den.

> Ser du meldingen **«Virksomheten deres er ikke registrert for Prosjektportalen Assistenten ennå»**, er ingenting ødelagt. Virksomheten må registreres én gang etter oppgraderingen til 2.0. Send [oppsettsguiden](Oppsett-av-PP-Assistenten) til den som administrerer Microsoft 365 hos dere, eller kontakt setup@prosjektportalen.no.

## Funksjoner

Assistenten har 18 operasjoner, gruppert etter hva de handler om. Noen bruker KI, andre er rene oppslag i egne data — de er merket under.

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
| **Foreslå logo for prosjektet** | Lager logoforslag med KI. Å *sette* logoen krever en tilleggstillatelse — se [oppsettsguiden](Oppsett-av-PP-Assistenten#valgfritt-sette-prosjektlogo-allsitesfullcontrol) |

**Erfaringsdeling**

| Operasjon | Hva den gjør |
| --- | --- |
| **Finn relevante erfaringer** | Matcher prosjektet mot erfaringer andre virksomheter har delt. Matchingen skjer lokalt i nettleseren — prosjektdata sendes ikke ut for å søke |
| **Del erfaring** | Del det prosjektet har lært. Dere velger selv hva som er med, og alt modereres før publisering |

### På porteføljeområdet

| Operasjon | Hva den gjør |
| --- | --- |
| **Vis prosjektportefølje** | Prosjektene med siste status, med mulighet for å dykke ned i ett |
| **Lag styringsrapport** | Porteføljesammendrag til styringsmøtet |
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

Har virksomheten flere Prosjektportalen-huber, kan dere velge hvilken portefølje assistenten skal jobbe mot.

## Tilgang og sikkerhet

Assistenten bruker **delegerte tilganger**. Den opererer alltid som den innloggede brukeren og har ingen egen stående tilgang til data — den ser og endrer kun det du selv har tilgang til i Prosjektportalen.

**Fra versjon 2.0** autentiseres hvert eneste API-kall med din egen Microsoft-pålogging. Tidligere gikk kallene via en delt nøkkel. Ingen nøkler sendes lenger til nettleseren.

Dette betyr at:

- Virksomheten beholder full kontroll over datatilgang
- Ingen data deles utenfor dine eksisterende tilgangsrettigheter
- Trekker virksomheten godkjenningen, stopper alt umiddelbart

Tilgangen til selve assistenten kan i tillegg begrenses til bestemte SharePoint-grupper eller prosjektadminroller — se [Tilgangsstyring](Oppsett-av-PP-Assistenten#tilgangsstyring-i-prosjektportalen).

## Hva det koster

Selve assistenten koster ingenting fra Prosjektportalen-teamet. Virksomheten betaler for eget forbruk i Azure AI Foundry og for Key Vault (ubetydelig).

Merk at 2.0 har seks ganger så mange operasjoner som 1.0, så forbruket vil øke. Har dere stram kvote, ta kontakt.

Veiledningen, oppsettsskriptet og registreringen av virksomheten er gratis. Ønsker dere at vi gjør oppsettet for dere eller bistår utover dette, er det en konsulenttjeneste vi fakturerer etter avtale — kontakt **info@prosjektportalen.no**.

## Teknisk oppsett

Se [Oppsett av PP Assistenten](Oppsett-av-PP-Assistenten) for oppsett, tilgangsstyring, feilsøking og vedlikehold.
