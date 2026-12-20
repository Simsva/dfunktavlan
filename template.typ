#import "utils.typ": *

#let project(
  body,
  år: 2027,
  höst: false,
  radavstånd: 6mm,
  kolumnavstånd: 10mm,
  data: (),
) = {
  set page(
    paper: "a1", flipped: true,
    margin: (
      x: 0mm,
      top: 50mm,
      bottom: 0mm,
    )
  )
  set align(center)
set text(font: "Roboto", fill: offblack, lang: "sv")
  show heading: it => {
    set text(
      size:
        if it.level == 1 {80pt}
        else {24pt},
      weight:
        if it.level == 1 {100}
        else {500},
      font: "PT Sans",
      // Use PT Sans Narrow
      stretch: 50%,
      fill:
        if it.level == 1 {cerise}
        else {offblack},
    )
    if it.level == 1 {upper(it)} else {it}
  }

  let period = [#if höst [Hösten] else [Våren] #år]
  [
    = Datasektionens funktionärer
    #v(-1em)
    == #period
    #v(2em)
  ]

  if data.len() > 0 {
    let tom-rad = data.at(0).map(_ => "")
    let rader = data.split(tom-rad)
    
    grid(
      row-gutter: radavstånd,
      ..for rad in rader {
        (dfunkrow(
          column-gutter: kolumnavstånd,
          ..for post in rad {
            (dfunk(
              bild: "img/" + post.bild,
              textproc(post.post),
              textproc(post.namn),
            ), )
          }
        ), )
      }
    )
  }

  body
}
