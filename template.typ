#import "utils.typ": *

#let project(
  body,
  höst: false,
  år: 2027,
  radavstånd: 72mm,
  kolumnavstånd: 57mm,
  data: (),
) = {
  set page(
    paper: "a1", flipped: true,
    margin: (
      x: 0mm,
      top: 54mm,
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
        if it.level == 1 {offcerise}
        else {offblack},
    )
    if it.level == 1 {upper(it)} else {it}
  }

  let period = [#if höst [Hösten] else [Våren] #år]
  [
    = Datasektionens funktionärer
    #v(-6mm)
    == #period
    #v(10mm)
  ]

  if data.len() > 0 { context {
    let tom-rad = data.at(0).map(_ => "")
    let rader = data.split(tom-rad)

    let radercontent = for rad in rader {
      let poster = for post in rad {
        (dfunk(
          bild: "img/" + post.bild,
          textproc(post.post),
          textproc(post.namn),
        ), )
      }
      let radw = measure(poster.at(0)).width
      (dfunkrow(
        column-gutter: kolumnavstånd - radw,
        ..poster,
      ), )
    }
    
    let maxh = calc.max(..radercontent.map(rad => measure(rad).height))
    grid(
      // Se till att alla rader har samma avstånd mellan bilderna så att rader
      // med långa namn inte får ett större mellanrum
      rows: (maxh, )*rader.len(),
      row-gutter: radavstånd - maxh,
      ..radercontent,
    )
  }}

  body
}
