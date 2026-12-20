#let cerise = rgb("#e83d84")
#let cerises = rgb("#ee2a7b")
#let offcerise = rgb("#e2007f")
#let offblack = rgb("#111")

#let debug = state("debug", false)

#let textproc(t) = {
  let t = t.replace("--", "-\n")
  let t = t.replace("\\n", "\n")
  return t
}

#let dfunk(post, namn, bild: "img/missing.svg") = context {
  set text(
    font: "Roboto",
    weight: 500,
  )
  
  let wid = 40mm
  let overhang = 10mm
  box(
    width: wid + overhang,
    stroke: if debug.get() {green + 2pt},
    fill: if debug.get() {green.transparentize(80%)},
    {
      box(width: wid, height: wid, clip: true, radius: 50%, stroke: 2pt + offcerise, image(bild, width: wid, height: wid))
      v(-.3em)
      text(offcerise, 12pt, upper(post))
      v(-.3em)
      text(12pt, weight: 400, namn)
    })
}

#let dfunkrow(..args) = {
  grid(columns: args.len(), column-gutter: 10mm, ..args)
}
#let imgrow = dfunkrow
