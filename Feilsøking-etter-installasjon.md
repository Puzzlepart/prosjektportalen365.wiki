Prosjektportalen 365 (PP365) er installert, men du har noen utfordringer eller opplever problemer. Dette kan du da gjøre:

1. Se om problemet du opplever er beskrevet på denne siden
2. Se om problemet er beskrevet blant [aktive issues](https://github.com/Puzzlepart/prosjektportalen365/issues)
3. Se om problemet er beskrevet blant [lukkede issues](https://github.com/Puzzlepart/prosjektportalen365/issues?q=is%3Aissue+is%3Aclosed). Dersom det er tilfellet må du kanskje oppgradere til siste versjon.
4. Registrer en [ny issue](https://github.com/Puzzlepart/prosjektportalen365/issues/new). Inkluder gjerne feilmeldinger og skjermbilder som forklarer problemet.
5. Eventuelt send en e-post til [prosjektportalen@puzzlepart.com](mailto:prosjektportalen@puzzlepart.com)

## Du ser ikke 'Opprett område'-knappen på porteføljeområdet

Se [issue #129](https://github.com/Puzzlepart/prosjektportalen365/issues/129) for en forklaring på problemet og [Manage Site Creation på Technet](https://docs.microsoft.com/en-us/sharepoint/manage-site-creation) for hvordan dette konfigureres. Office 365 admin har slått av at alle brukere kan opprette områder, og dette kan være en god ting. Likevel oppstår det et problem når man vil opprette prosjektområder fra Prosjektportalen og ikke har denne muligheten. Når dette er slått av betyr det at Office 365 admins eller SharePoint admins må opprette prosjektområdene manuelt fra SharePoint admin center eller via PowerShell og deretter knytte området til Prosjektportalen-hubområdet.

### Hva annet kan vi gjøre?

Det finnes noen alternativer for å tilgjengeligjøre prosjektområdeopprettelse til brukere.

1. Alle brukere får tilgang til å lage områder og grupper. Innstillingen nevnt over endres altså tilbake. Dette vil ikke være aktuelt for mange organiasjoner
2. Brukerne som skal kunne opprette prosjekter (og andre rom) gis tilgang til dette (IT må gjøre dette administrativt). Se [Azure Active Directory cmdlets for configuring group settings](https://docs.microsoft.com/nb-no/azure/active-directory/users-groups-roles/groups-settings-cmdlets#template-settings). Merk at dette krever Azure AD Premium P1 lisenser for brukere som skal opprette områder.
3. Brukere får tilgang til å bestille rom fra en liste, IT oppretter basert på bestillingen. Det opprettes en bestillingsliste på prosjektporteføljeområdet som gir brukere tilgang til å "bestille" prosjektområder. Det settes opp en Flow som sender en e-post til O365/SP administrator med informasjon om bestillingen. O365/SP admin oppretter manuelt området.
4. Brukere får tilgang til å bestille rom fra en liste, rommet blir opprettet vha. en automatisert rutine. Det må settes opp en liste og Logic App som oppretter området og legger på hub-tilknytning.

Ta gjerne kontakt med oss på [prosjektportalen@puzzlepart.com](mailto:prosjektportalen@puzzlepart.com) dersom dere ønsker bistand eller råd knyttet til dette.

## Du ser ikke alle prosjektene i porteføljeområdet

Du ser bare prosjektene du selv har tilgang til, enten som medlem eller eier. Av og til kan prosjekter som er slettet fortsatt ligge i listen over Prosjekter. Slett de isåfall derfra også.
