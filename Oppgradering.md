# Oppgradering av Prosjektportalen

Denne siden beskriver hvordan Prosjektportalen oppgraderes. Les gjerne gjennom [Installasjonsbeskrivelsen](https://github.com/Puzzlepart/prosjektportalen365/wiki/Installasjon) for forutsetninger og mer detaljer om installasjonsskriptet.

Pakk ut den (siste) zip-pakken for installasjon som er lastet ned fra [releases](https://github.com/Puzzlepart/prosjektportalen365/releases). Filen du skal laste ned har navn på format pp365-X.X.X.XXXXXXX.zip. Eksempel:

![Eksempel på riktig pakke](releases.png)

I denne installasjonspakken finner du følgende filer

* Mappen 'Apps': Inneholder apper som installeres til app-katalogen i tenanten
* Mappen 'Scripts': Inneholder scripts som brukes av installasjonsskriptet. Inneholder også et eget oppgraderingsskript som kjøres on-demand.
* Mappen 'SharePointPnPPowerShellOnline': PnP PowerShell filene som brukes for å kommunisere med SharePoint Online
* Mappen 'SiteScripts': Inneholder konfigurasjon for Prosjektområdemal (site scripts og site designs)
* Mappen 'Templates': Inneholder en pakke med konfigurasjon for porteføljeområdet samt en egen pakke for taksonomi
* Filen Install.ps1: PowerShell-skriptet som installerer løsningen
* Filen SearchConfiguration.ps1: Søkeknofigurasjon for Prosjektportalen som lastes automatisk opp til søketjenesten i SharePoint Online

## Steg 1: Oppgrader løsningen med PowerShell

Kjør Install.ps1 med riktige parametere, se eksempler og mer detaljer nedenfor. I hovedsak er forskjellen at oppgradering kjøres med -Upgrade parameteren. Dette sikrer at man unngår endringer på taksonomi, overskriving av standarddata, duplikater og andre problemer som kan oppstå dersom installasjonen kjøres flere ganger.

### Eksempel på script for oppgradering

Oppgrader Prosjektportalen 365 til /sites/prosjektportalen og bruker weblogin for å autentisere (i tilfelle MFA).

```PowerShell
.\Install.ps1 -Url "https://tenant.sharepoint.com/sites/prosjektportalen" -UseWebLogin -Upgrade
```

## Steg 2 (optional): Oppgrader eksisterende prosjekter med PowerShell

Dette skriptet ble introdusert i versjon 1.3.1 for å støtte oppgradering av eksisterende prosjekter. Skriptet gjør følgende

1. Henter ut alle siter knyttet til Prosjektportalen-huben
2. Spør om brukeren som kjører skriptet skal legges til som admin på alle siter
3. Forsøker å oppgradere site for site med endringer (se oversikt i tabell under)
4. Spør om brukeren som kjører skriptet skal fjernes som admin fra alle siter

Kjør skriptet Scripts/UpgradeAllSitesToLatest.ps1. Dette kjøres med parameteren PortfolioUrl som er URL til Prosjektportalen-instansen som skal oppgraderes. Skriptet må kjøres med en konto som har SharePoint admin rollen. Skriptet støtter bare å connecte med -UseWeblogin parameteren.

### Eksempel på skriptkjøring

```PowerShell
.\UpgradeAllSitesToLatest.ps1 -PortfolioUrl "https://tenant.sharepoint.com/sites/prosjektportalen"
```

### Oversikt over endringer som blir lagt til i eksisterende prosjekter

| Introdusert  | Funksjonalitet  | Detaljer  |
|---|---|---|
| 1.3.0 | Prosjekttidslinje  | Legger til side, app og navigasjonssnarvei til Prosjekttidslinje-siden.  |
