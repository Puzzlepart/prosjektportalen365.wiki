# Installasjon ved hjelp av installasjonsskriptet

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen er et format prosjektportalen365-X.X.X.XXXXXXX.zip.

I installasjonspakken finner du:

* Install.ps1
* SearchConfiguration_tenant.xml
* Ytterligere installasjonsfiler

## Feilsøk installasjonen

Se [Feilsøking installasjon](https://github.com/Puzzlepart/prosjektportalen365/wiki/Feilsøking-installasjon)

## Forutsetninger
* Brukeren det installeres med er SharePoint Admin
* Brukeren det installeres med er Term Store Admin
* Det finnes et appkatalogområde i tenanten

## Installasjonsprosessen

* Sjekk at termlageret er på riktig språk
* Kjør Install.ps1 med riktige parametere (se nedenfor)
* Godkjenn API-requestene (Må gjøres av en bruker som er Global Admin)

## Install.ps1

## Syntaks

```powershell
Install.ps1 [-Url <String>]
            [-Title <String>]
            [-GenericCredential <String>]
            [-UseWebLogin <switch>]
            [-SkipTemplate <switch>]
            [-SkipSiteDesign <switch>]
            [-SkipAppPackages <switch>]
            [-SkipSiteCreation <switch>]
            [-SkipSearchConfiguration <switch>]
            [-SkipLoadingBundle <switch>]
            [-Upgrade <String>]
            [-SiteDesignName <String>]
            [-SiteDesignSecurityGroupId <String>]
```

## Parametre

Parameter|Type|Required|Description
---------|----|--------|-----------
|Url|String|True|URL for portalområdet.|
|Title|String|False|Tittel for portalområdet. Om ingenting spesifiseres, brukes 'Prosjektportalen'.||GenericCredential|String|False|Angi navnet på en generell legitimasjon hvis du har konfigurert en.|
|UseWebLogin|switch|False|Bruk nettpålogging for å koble til SharePoint. Nyttig for f.eks. ADFS-miljøer og skjemabasert pålogging.|
|SkipTemplate|switch|False|Ikke installer malverk. Brukes gjerne om du allerede har lagt på malverket.|
|SkipSiteDesign|switch|False|Ikke installer site design og site scripts. Brukes gjerne om du allerede har installert disse.|
|SkipAppPackages|switch|False|Ikke installert app-pakker. Brukes gjerne om du allerede har installert disse.|
|SkipSiteCreation|switch|False|Ikke opprett området. Brukes om du har opprettet dette selv.|
|SkipSearchConfiguration|switch|False|Ikke importer søkekonfigurasjon.|
|SkipLoadingBundle|switch|False|Hvis du har PnP-PowerShell installert på maskinen allerede, kan du droppe å laste PnP-PowerShell fra installasjonspakken.|
|Upgrade|switch|False|Hvis du skal oppgradere en eksisterende installasjon.|
|SiteDesignName|String|False|Navn på Site Design. Om ingenting spesifiseres, brukes 'Prosjektområde'.|
|SiteDesignSecurityGroupId|String|False|Sikkerhetsgruppe ID om du vil styre hvem som skal kunne opprette prosjektområder.|

## API-administrasjon

Godkjenn to API-forespørsler på API Administrasjon-siden under SharePoint i Office 365 admin center.