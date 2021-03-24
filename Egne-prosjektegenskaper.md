Det er mulig å legge til sine egne prosjektegenskaper i tillegg til de som kommer med når man installerer Prosjektportalen 365.

![image-20210317221642891](assets/image-20210317221642891.png)

Man legger til en ny prosjektegenskap (_ett nytt felt_) ved å legge til en områdekolonne på innholdstypen `Prosjekt`på porteføljeområdet. Innholdstypen finner du på følgende link: https://{tenant}.sharepoint.com/sites/{prosjektportalen}/_layouts/15/ManageContentType.aspx?ctype=0x0100805E9E4FEAAB4F0EABAB2600D30DB70C 

`{tenant}`og `{url}` avhenger av hvor Prosjektportalen er installert.

For at feltet skal synkroniseres til prosjektene må feltet ligge i gruppen **Egendefinerte kolonner for Prosjektportalen**. Det er også viktig å passe på at feltnavnet ikke blir for langt grunnet begrensninger i platformen (Microsoft 365). 

Kolonnenavnet som brukes når man oppretter feltet i SharePoint blir det vi kaller **det interne feltnavnet**. Det er viktig at lengden på det interne feltnavnet ikke er over **25** tegn. 

Det er derfor anbefalt å gjøre det på følgende måte:

- Opprett feltet med et kortere kolonnenavn uten mellomrom
- Rediger feltet og sett ønsket kolonnenavn for feltet - det interne feltnavnet vil ikke endre seg

**Eksempel**

Du vil legge til valuta-feltet **Støtte fra Difi**.

1. Opprett feltet med kolonnenavn **StotteDifi** og gruppe **Egendefinerte kolonner for Prosjektportalen**
2. Rediger feltet og sett kolonnenavn til **Støtte fra Difi**
3. Feltet blir synkronisert til nye prosjekter neste gang du gjør en endring på egenskapene

