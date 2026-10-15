# Idémodulen for Prosjektportalen

## Hva er idémodulen for Prosjektportalen?

Det er en samling av lister for å hente inn forslag og idéer til prosjekter, som kan utredes, diskuteres og anbefales. Organisasjoner kan bruke denne på ulike måter - og det er gjerne ikke noen "riktig måte". Benytt dere av listene og funksjonaliteten etter det som passer dere.

## Hva består løsningen av?

Løsningen består av to lister, Idéregistrering og Idébehandling. 

Den første listen er der du registrerer idéen. Organisasjonen styrer selv hvem som har rettigheter til listen. Vi har sett at mange velger å lage et Microsoft Form for idéregistrering, knytte en Power Automate Flow til nye innsendinger av skjemaet, og legge resultatet i denne listen. Det gjør at man kan oppfordre til idéer og forslag bredere, ved å kun dele en link til skjemaet. Microsoft Forms skjema kan være for innloggede Microsoft 365 brukere, eller anonyme.

![image](https://user-images.githubusercontent.com/1837390/215758069-97c393e9-849d-4b57-98c5-11314b109974.png)

Etter at innsendt idé er registrert, kan ansvarlige bearbeide idéen videre i samråd med innsender. Etterhvert kan idéen gis en anbefaling - skal den behandles eller skal den forkastes.

![image](https://user-images.githubusercontent.com/1837390/215758728-ed0a7fa7-b5d9-4d55-b68c-c69c1f91353c.png)

Dersom idéen anbefales opprettes et element i idébehandling-listen. Der kan ideen utredes videre og en endelig anbefaling gis. 

![image](https://user-images.githubusercontent.com/1837390/215761704-995c132f-4600-43e0-8fcb-612ad31b2287.png)

![image](https://user-images.githubusercontent.com/1837390/215760647-6d7a7509-5073-44bd-b4de-ddc367bb1c4c.png)

## Hvordan installerer vi idémodulen?

Fra versjon 1.7.2 er dette en del av standardinstallasjonen.

## Hvordan kan en idé opprettes som et prosjekt?

For å få til dette må løsningen integreres med en provisjoneringsløsning, for eksempel [Bestillingsportalen](https://bestillingsportalen.no). Dette gjøres gjerne via en Power Automate-flyt som tar en ferdigbehandlet idé og automatisk bestiller et prosjektområde. Dette er ikke noe som er med i standardløsningen per i dag, men ta kontakt med Prosjektportalen-teamet på [kontakt@prosjektportalen.no](mailto:kontakt@prosjektportalen.no) dersom det kan være aktuelt for dere.