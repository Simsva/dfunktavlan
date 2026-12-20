#import "template.typ": *
#import "utils.typ": *

// Avkommentera för att se bounding boxes
//#debug.update(true)

// Inställningar
#show: project.with(
  höst: true,
  år: 2026,
  // Avstånden är bild till bild
  radavstånd: 70mm,
  kolumnavstånd: 57mm,
  data: csv("dfunk.csv", row-type: dictionary),
)
