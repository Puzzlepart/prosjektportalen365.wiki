Dette er en samling av typiske problemer du kan støte på når du prøver å installere Prosjektportalen.

# Du støter på sikkerhetsadvarselen "Run only scripts that you trust. (...)" #

Full advarsel:
> Run only scripts that you trust. While scripts from the internet can be useful, this script can potentially harm your computer. If you trust this script, use the Unblock-File cmdlet to allow the script to run without this warning message.

## Solution ##

Du må enten fjerne blokkeringen av zip-filen før du pakker ut den, eller bruke 7zip for å pakke ut filen.

# Du støter på feilmeldinger "Creating list Konfigurasjonsfiler failed (...)" #

## Solution ##

Kjør følgende snippet i PowerShell før du oppgraderer:

```powershell
$folder = Get-PnPFolder Konfigurasjonsfiler
$folder.DeleteObject()
$folder.Context.ExecuteQuery()
```