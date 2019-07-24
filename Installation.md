# Installasjon ved hjelp av installasjonsskriptet

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases] (https://github.com/Puzzlepart//prosjektportalen365/releases). Filen er et format prosjektportalen365-1.X.X.56e9650b.zip.

I installasjonspakken finner du:

* Install.ps1
* SearchConfiguration_tenant.xml
* SetupSearchSchemaOnPrem.ps1
* Ytterligere installasjonsfiler

## Før du installerer

[Read this before installing](https://github.com/Puzzlepart/prosjektportalen365/wiki/Read-before-installing)

## Feilsøk installasjonen

[See installation troubleshooting](https://github.com/Puzzlepart/prosjektportalen365/wiki/Installation-troubleshooting)

## Installasjonsprosessen

* Spørsmål om at term store er på riktig språk [Les mer](https://github.com/Puzzlepart/prosjektportalen365/wiki/Read-before-installing)
* Kjør Install.ps1 med riktige parametere (se nedenfor)
* Konfigurer administrerte egenskaper i søk (se nedenfor)

## Install.ps1

## Syntax

```powershell
Install.ps1 [-Url <String>]
            [-Title <String>]
            [-SkipTemplate <switch>]
            [-SkipSiteDesign <switch>]
            [-SkipAppPackages <switch>]
            [-SkipSiteCreation <switch>]
            [-GenericCredential <String>]
            [-UseWebLogin <switch>]
            [-PSCredentials <String>]
            [-SiteDesignName <String>]
            [-SiteDesignSecurityGroupId <String>]
```

## Parameters

Parameter|Type|Required|Description
---------|----|--------|-----------
|Url|String|True|URL for rotområdet.|
|Title|String|False|Tittel for rotområdet. Om ingenting spesifiseres, brukes 'Prosjektportalen'.|
|SkipTemplate|switch|False|Ikke installer malverk. Brukes gjerne om du allerede har lagt på malverket.|
|SkipSiteDesign|switch|False|Ikke installer site design og site scripts. Brukes gjerne om du allerede har installert disse.|
|SkipAppPackages|switch|False|Ikke installert app-pakker. Brukes gjerne om du allerede har installert disse.|
|SkipSiteCreation|switch|False|Ikke opprett området. Brukes om du har opprettet dette selv.|
|GenericCredential|String|False|Angi navnet på en generell legitimasjon hvis du har konfigurert en.|
|UseWebLogin|switch|False|Bruk nettpålogging for å koble til SharePoint. Nyttig for f.eks. ADFS-miljøer og skjemabasert pålogging.|
|SiteDesignName|String|False|Navn på Site Design. Om ingenting spesifiseres, brukes 'Prosjektområde'.|
|SiteDesignSecurityGroupId|String|False|Sikkerhetsgruppe ID om du vil styre hvem som skal kunne opprette prosjektområder.|

## Manual configuration after installation

Det kreves et manuelt trinn før installasjonen er fullført. Se [Configuring Search Mappings](https://github.com/Puzzlepart/prosjektportalen365/wiki/Configuring-Search-Mapping).