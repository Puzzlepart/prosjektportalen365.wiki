Løsningen settes opp i kundens egen tenant, og alle prosjektdata blir liggende der. Løsningen bruker ikke Azure eller Power Automate som standard. Noen få ting kommuniserer likevel med tjenester utenfor tenanten. Disse er beskrevet under, og i detalj i [Grunnlag for DPIA og ROS](Grunnlag-for-DPIA-og-ROS#hva-som-sendes-ut-av-tenanten).

## Oppsett i Microsoft 365

Følgende blir installert i Microsoft 365-tenanten:

1. En Microsoft 365-gruppe settes opp som porteføljeområde og blir et hub-område for prosjektene
2. Site script og site design installeres i tenanten og blir tilgjengelig som områdemal for samhandling. Merk at tilgangen til områdemalen kan begrenses til en sikkerhetsgruppe i Entra ID med parameteren `-SiteDesignSecurityGroupId` til installasjonsskriptet.
3. App-pakker lastes opp i app-katalogen - disse inkluderer API-forespørsler som må godkjennes av en Global Administrator.
4. Taksonomigruppe med termsett og søkemappinger i søketjenesten på tenant-nivå.
5. App-registreringen PnP Prosjektportalen godkjennes i Entra ID, slik at installasjonsskriptet kan kjøre med delegerte rettigheter. Se [Installasjon](Installasjon).

## Kommunikasjon ut av tenanten

- **Installasjonsmelding.** Installasjonsskriptet sender én melding til Prosjektportalen-teamet med adressen til porteføljeområdet, versjon og kanal. Fra versjon 1.15 kan den slås av med `-SkipPingback`.
- **Malkatalogen** sender telemetri om hvilke malpakker som installeres. Den kan slås av med `CatalogTelemetryEnabled` i Globale innstillinger.
- **Versjonsinformasjon og malkatalog** hentes fra GitHub i nettleseren.
- **Prosjektportalen Assistenten** er ikke installert som standard. Slås den på, går KI-kallene via Prosjektportalen-teamets API til virksomhetens egne modeller i Azure. Se [Sikkerhet i Prosjektportalen Assistenten](Sikkerhet-i-PP-Assistenten).
