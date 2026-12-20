#import "template.typ": *
#import "utils.typ": *

// Avkommentera för att se bounding boxes
//#debug.update(true)

// Inställningar
#show: project.with(
  höst: true,
  år: 2026,
  radavstånd: 6mm,
  kolumnavstånd: 10mm,
  data: csv("dfunk.csv", row-type: dictionary),
)
