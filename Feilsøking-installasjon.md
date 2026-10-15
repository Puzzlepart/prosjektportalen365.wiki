Dette er en samling av typiske problemer du kan støte på når du installerer eller oppgraderer Prosjektportalen. Skriptet skriver feil med `[ERROR]` foran og advarsler med `[WARNING]`. Finner du ikke feilen her, se [Feilsøking etter installasjon](Feilsøking-etter-installasjon) for hvor du kan melde den.

## Skriptet kjøres i Windows PowerShell 5.1

Installasjonen og oppgraderingen må kjøres i PowerShell 7. Startes skriptet fra Windows PowerShell 5.1 (det blå vinduet som følger med Windows), feiler lastingen av PnP.PowerShell, ofte med `[ERROR] Failed to load bundled PnP.PowerShell` eller «Could not load file or assembly».

### Løsning

Sjekk versjonen med `$PSVersionTable.PSVersion`. Installer [PowerShell 7](https://learn.microsoft.com/en-us/powershell/scripting/install/installing-powershell-on-windows) om nødvendig, start `pwsh` og kjør skriptet derfra.

## Du støter på sikkerhetsadvarselen "Run only scripts that you trust. (...)" eller "Could not load file or assembly"

Full advarsel:
> Run only scripts that you trust. While scripts from the internet can be useful, this script can potentially harm your computer. If you trust this script, use the Unblock-File cmdlet to allow the script to run without this warning message.

### Løsning

Du må enten fjerne blokkeringen av zip-filen før du pakker den ut (høyreklikk → Egenskaper → Fjern blokkering, eller `Unblock-File` i PowerShell), eller bruke 7-Zip for å pakke ut filen.

Får du «Could not load file or assembly» selv om filene ikke er blokkert, er det ofte en annen versjon av PnP.PowerShell som allerede er lastet i sesjonen. Start en ny `pwsh`-sesjon og kjør skriptet på nytt.

## PnP.PowerShell lastes ikke fra pakken

Skriptet stopper med `[ERROR] Failed to load bundled PnP.PowerShell`, `[ERROR] -SkipLoadingBundle was specified but PnP.PowerShell is not available in this session` eller `[ERROR] PnP.PowerShell v… is too old`.

### Løsning

Kontroller at mappen `PnP.PowerShell` fulgte med da zip-filen ble pakket ut. Alternativt kan du installere modulen selv med kommandoen skriptet skriver ut (`Install-Module -Name PnP.PowerShell -Scope CurrentUser -RequiredVersion …`) og kjøre skriptet med `-SkipLoadingBundle`.

## Påloggingen feiler med «Need admin approval» eller AADSTS65001

Appen PnP Prosjektportalen, som skriptet logger inn med, er ikke godkjent i tenanten.

### Løsning

En Global Administrator eller Application Administrator må godkjenne appen. Godkjenningen starter automatisk ved første pålogging når en administrator kjører skriptet. Se [Steg 3a i installasjonsveiledningen](Installasjon#steg-3a-oppsett-av-pnp-prosjektportalen-app-for-installasjon), som også beskriver hvordan dere kan bruke en egen app-registrering med `-ClientId`.

Åpnes påloggingen i feil nettleserprofil, kan du kopiere påloggingsadressen skriptet viser og åpne den i riktig profil.

## Skriptet sier at adressen er ugyldig eller et rotområde

`[ERROR] Invalid -Url …` eller `[ERROR] It looks like you're trying to install to a root site or an invalid site.`

### Løsning

Prosjektportalen må installeres på et område under `/sites/` eller `/teams/`, for eksempel `https://tenant.sharepoint.com/sites/prosjektportalen`. Rotområdet og adresser med `-admin` støttes ikke.

## Oppgraderingen stopper på språk, kanal eller manglende område

- `already installed using language …`: Installasjonen ble gjort på et annet språk. Kjør med samme `-Language` som ved installasjonen.
- `already installed using channel …`: Pakken er for en annen kanal enn installasjonen. Last ned pakken for riktig kanal.
- `You specified -Upgrade, but no existing site was found`: Adressen i `-Url` peker ikke på en eksisterende installasjon. Kontroller adressen.

## Du støter på feilmeldinger "Creating list Konfigurasjonsfiler failed (...)"

Gjelder oppgradering fra eldre versjoner.

### Løsning

Kjør følgende snippet i PowerShell før du oppgraderer:

(Du kobler til Porteføljeområdet)

```powershell
Connect-PnPOnline https://tenant.sharepoint.com/sites/..
$folder = Get-PnPFolder Konfigurasjonsfiler
$folder.DeleteObject()
$folder.Context.ExecuteQuery()
```
