#import "@preview/curryst:0.6.0": rule, rule-set, prooftree
#import "@preview/showybox:2.0.4": *
#import "@preview/hydra:0.6.3": hydra
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

// Shared counter for Theorems, Lemmas, and Propositions
#let math-counter = counter("math-env")

#let conf(
  title: (),
  profs: (),
  accademic_year: (),
  accent-color: rgb("#1d3557"),
  uni: "Università degli Studi di Verona",
  author: (
    (
      name: "Imbriani Paolo",
      email: "paolo.imbriani@studenti.univr.it",
      mat: "VR553697",
    )
  ),
  doc,
) = {

  // Global document setup
  set document(title: title, author: author.name)
  set page(paper: "a4", margin: (y: 5em), numbering: "1", header: context {
    if calc.odd(here().page()) {
      align(right, emph(hydra(1)))
    } else {
      align(left, emph(hydra(2)))
    }
    line(length: 100%)
  })
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    math-counter.update(0) // Reset theorem/lemma/prop counter on new chapter/section
    pagebreak(weak: true) + it
  }
  set text(font: "New Computer Modern", size: 11pt, lang: "it")
  set par(justify: true, leading: 0.75em)
  show heading: smallcaps
  show title: set text(weight: "thin", size: 18pt)

  // Heading styling
  show heading: it => {
    v(14pt)
    it
    v(7pt)
  }

  place(
    top + center,
    clearance: 2em,
    {
      v(3cm)
      image("UniversityofVerona.png", width: 30%)
      v(30pt)
      title
      par(justify: true)[
        #uni \
        #author.name, #author.mat \
        #link("mailto: " + author.email)[#author.email] \
        Professor #profs
      ]
    },
  )

  place(bottom + center, {
    v(20pt)
    text(size: 9pt, fill: luma(120))[Anno Accademico #accademic_year]
  })

  // Table of contents
  show outline.entry: it => link(
    it.element.location(),
    it.indented(it.prefix(), it.inner()),
  )
  outline()
  pagebreak()

  doc
}

// Helper to format "1.1" using current level-1 heading + math-counter
#let _math-num() = context {
  let h-num = counter(heading).get().first()
  let m-num = math-counter.get().first()
  if h-num > 0 {
    [#h-num.#m-num]
  } else {
    [#m-num]
  }
}

// THEOREM (Boxed, bold header, italic body)
#let thm(title: none, content) = {
  math-counter.step()
  let accent = rgb("#1d3557")
  let header = strong[
    Theorem #_math-num()#if title != none [ (#title)]
  ]
  v(8pt)
  showybox(
    title: header,
    frame: (
      border-color: accent,
      title-color: accent,
      body-color: accent.lighten(95%),
    ),
    title-style: (
      color: white,
      weight: "bold",
    ),
    breakable: true,
  )[
    #emph(content)
  ]
  v(8pt)
}

// LEMMA (Unboxed, bold header, italic body)
#let lemma(title: none, content) = {
  math-counter.step()
  v(8pt)
  block(breakable: true)[
    #strong[Lemma #_math-num()#if title != none [ (#title)].] #emph(content)
  ]
  v(8pt)
}

// PROPOSITION (Unboxed, bold header, italic body)
#let prop(title: none, content) = {
  math-counter.step()
  v(8pt)
  block(breakable: true)[
    #strong[Proposition #_math-num()#if title != none [ (#title)].] #emph(content)
  ]
  v(8pt)
}

// Corollary (Unboxed, bold header, italic body)
#let cor(title: none, content) = {
  math-counter.step()
  v(8pt)
  block(breakable: true)[
    #strong[Corollary #_math-num()#if title != none [ (#title)].] #emph(content)
  ]
  v(8pt)
}

// DEFINITION (Kept boxed, made title optional)
#let def(title: none, content) = {
  v(8pt)
  showybox(
    title: strong[Definition#if title != none [: #title]],
    frame: (
      border-color: green.darken(20%),
      title-color: green.darken(20%),
      body-color: green.lighten(95%),
    ),
    breakable: true,
  )[
    #content
  ]
  v(8pt)
}

// EXAMPLE (Kept boxed, made title optional)
#let ex(title: none, content) = {
  v(8pt)
  showybox(
    title: strong[Example#if title != none [: #title]],
    frame: (
      border-color: orange.darken(10%),
      title-color: orange.darken(10%),
      body-color: orange.lighten(95%),
    ),
    breakable: true,
  )[
    #content
  ]
  v(8pt)
}