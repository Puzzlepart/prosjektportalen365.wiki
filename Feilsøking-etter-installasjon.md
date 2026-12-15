Prosjektportalen er installert, men du har noen utfordringer eller opplever problemer. Dette kan du da gjøre:

1. Se om problemet du opplever er beskrevet på denne siden
2. Se om problemet er beskrevet blant [aktive issues](https://github.com/Puzzlepart/prosjektportalen365/issues)
3. Se om problemet er beskrevet blant [lukkede issues](https://github.com/Puzzlepart/prosjektportalen365/issues?q=is%3Aissue+is%3Aclosed). Dersom det er tilfellet må du kanskje oppgradere til siste versjon.
4. Registrer en [ny issue](https://github.com/Puzzlepart/prosjektportalen365/issues/new). Inkluder gjerne feilmeldinger og skjermbilder som forklarer problemet.
5. Eventuelt send en e-post til Prosjektportalen-teamet på [support@prosjektportalen.no](mailto:support@prosjektportalen.no)

## Du ser ikke 'Opprett område'-knappen på porteføljeområdet

Se [issue #129](https://github.com/Puzzlepart/prosjektportalen365/issues/129) for en forklaring på problemet og [Manage site creation in SharePoint på Microsoft Learn](https://learn.microsoft.com/en-us/sharepoint/manage-site-creation) for hvordan dette konfigureres. En Microsoft 365-administrator har slått av at alle brukere kan opprette områder, og dette kan være en god ting. Likevel oppstår det et problem når man vil opprette prosjektområder fra Prosjektportalen og ikke har denne muligheten. Når dette er slått av betyr det at Microsoft 365-administratorer eller SharePoint-administratorer må opprette prosjektområdene manuelt fra SharePoint admin center eller via PowerShell og deretter knytte området til Prosjektportalen-hubområdet.

### Hva annet kan vi gjøre?

Det finnes noen alternativer for å gjøre opprettelse av prosjektområder tilgjengelig for brukere.

1. Alle brukere får tilgang til å lage områder og grupper. Innstillingen nevnt over endres altså tilbake. Dette vil ikke være aktuelt for mange organisasjoner
2. Brukerne som skal kunne opprette prosjekter (og andre rom) gis tilgang til dette (IT må gjøre dette administrativt). Se [Configure group settings using PowerShell](https://learn.microsoft.com/en-us/entra/identity/users/groups-settings-cmdlets#template-settings) (innstillingen `GroupCreationAllowedGroupId`). Merk at dette krever Microsoft Entra ID P1-lisenser for brukere som skal opprette områder.
3. Brukere får tilgang til å bestille rom fra en liste, IT oppretter manuelt basert på bestillingen. Det opprettes en bestillingsliste på prosjektporteføljeområdet som gir brukere tilgang til å "bestille" prosjektområder. Det settes opp en Power Automate-flyt som sender en e-post til O365/SP administrator med informasjon om bestillingen. O365/SP admin oppretter manuelt området.
4. Brukere bestiller prosjektområder i [Bestillingsportalen](https://bestillingsportalen.no), og området opprettes automatisk etter godkjenning. Bestillingsportalen er Prosjektportalen-teamets løsning for styrt selvbetjening, og et prosjektområde fra Prosjektportalen kan registreres som en områdetype der. Prosjektportalen-teamet anbefaler dette alternativet når fri gruppeopprettelse er slått av.

Ta gjerne kontakt med Prosjektportalen-teamet på [support@prosjektportalen.no](mailto:support@prosjektportalen.no) dersom dere ønsker bistand eller råd knyttet til dette.

## Du ser ikke alle prosjektene i porteføljeområdet

Hvilke prosjekter du ser, avhenger av rollen din. Medlemmer av porteføljeområdet ser prosjektene de selv er medlem eller eier av, samt offentlige prosjekter. Eiere av porteføljeområdet og medlemmer av gruppen Porteføljeinnsyn ser alle prosjektene i porteføljeoversikten. Se [Hvem kan se hva, og hvor?](Hvem-kan-se-hva,-og-hvor).

Av og til kan prosjekter som er slettet fortsatt ligge i listen over Prosjekter. Slett dem i så fall derfra også.
