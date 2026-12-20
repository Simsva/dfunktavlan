# dFunktavlan

Det här är en omskrivning av den gamla dFunktavlan (som var gjord i HTML+CSS) i
Typst. Målet är att det ska vara smidigare att ändra poster genom att Typst
automatiskt genererar det mesta från en CSV-fil.

## Användning

Man måste lägga in en lista av funktionärer som ska vara med i `dfunk.csv`, där
tomma rader betyder radbrytning, för att projektet ska kompilera. Därefter kan
man använda `make` eller `make watch` för att antingen kompilera en gång eller
automatiskt kompilera efter varje ändring. Se avsnittet nedan för information
om hur CSV-filen ska se ut.

Till `make` kan man ge ett argument `VIEWER=xyz`, där `xyz` är ett program som
kommer användas för att öppna PDF:en som produceras.

Har man inte make kan man manuellt köra Typst med kommandot `typst compile
--font-path=./fonts main.typ dFunktavla.pdf`. Eller byta ut `compile` mot
`watch`.

För att ändra år och termin (och andra inställningar som avstånd mellan poster)
kan man ämndra i `main.typ`. Det borde vara ganska självförklarligt hur den
fungerar.

## Spex

Vill man lägga till roliga saker runtom tavlan är det lättast att göra via
`place`-funktionen i Typst i slutet av `main.typ`. Se
[dokumentationen](https://typst.app/docs/reference/layout/place/) för den
online.

Om man vill göra något mer involverat kan man behöva modifiera `template.typ`.

## CSV-specifikation

CSV:n måste innehålla tre kolumner: *post*, *namn* och *bild*, där *post* är
namnet på posten, *namn* namnet på personen och *bild* ett filnamn på en bild
som ligger i `./img/` (inklusive filändelse). I fälten för post och namn kan
man använda följande teckenkombinationer för att "formattera" texten:

| Sträng | Funktion                                        |
| ------ | ----------------------------------------------- |
| \n     | Tvinga en ny rad.                               |
| --     | Byts ut mot ett bindestreck och en radbrytning. |

Typst kommer inte automatiskt att bryta ord över flera rader, så för långa
funktionärsnamn, t.ex. Kårfullmäktigesuppleant, är det viktigt att manuellt
lägga till bindestreck. Nya rader kan främst vara användbara för att texten ska
bli lite finare. Ett tips är att sätta igång debugläge (i `main.typ`) och kolla
vilka poster som går utanför gränsen.

Det finns ett exempel på hur `dfunk.csv` kan se ut i `dfunk-example.csv`. Man
kan med fördel kopiera den till `dfunk.csv` för att testa. Det enklaste i
praktiken är nog att använda Google Sheets eller liknande och exportera en CSV
därifrån.
