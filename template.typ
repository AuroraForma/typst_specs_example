// template.typ — template di esempio, NEUTRO (azienda inventata: ACME Srl).
// In aula si usa «il vostro template», preparato prima del corso.
#let rosso = rgb("#C8102E")
#let rosso-scuro = rgb("#9E0C24")
#let chiaro = rgb("#FDEEE6")

#let logo = box(fill: rosso, inset: (x: 7pt, y: 4pt), radius: 2pt,
  text(fill: white, weight: "bold", tracking: 1.5pt, size: 11pt)[ACME])

// il documento: intestazione, piè di pagina, stile dei titoli
#let specifica(progetto: "", versione: "", destinatario: "", data: "", body) = {
  set document(title: progetto)
  set text(font: ("Helvetica Neue", "Helvetica", "Arial"), size: 10pt, lang: "it")
  set par(justify: true, leading: .7em)
  set page(paper: "a4", margin: (x: 2cm, top: 2.6cm, bottom: 2.2cm),
    header: grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      logo, text(size: 8pt, fill: luma(90))[#progetto · v#versione]),
    footer: context grid(columns: (1fr, auto),
      text(size: 7.5pt, fill: luma(120))[ACME Srl · documento riservato · per #destinatario],
      text(size: 7.5pt, fill: luma(120))[pag. #counter(page).display()]))
  set heading(numbering: "1.")
  show heading.where(level: 1): it => block(below: .9em,
    text(size: 13pt, weight: "bold", fill: rosso-scuro, it))

  block(width: 100%, fill: chiaro, inset: 12pt, radius: 3pt, {
    text(size: 8pt, tracking: 1.5pt, fill: rosso)[SPECIFICA DEI REQUISITI]
    v(2pt)
    text(size: 18pt, weight: "bold")[#progetto]
    v(2pt)
    text(size: 9pt, fill: luma(70))[Versione #versione · #data · per #destinatario]
  })
  v(10pt)
  body
}

// un requisito: codice, titolo e criterio «dato, quando, allora»
#let requisito(codice, titolo, dato: "", quando: "", allora: "") = block(
  width: 100%, breakable: false, stroke: (left: 3pt + rosso), inset: (left: 10pt, y: 6pt), below: 10pt, {
    text(weight: "bold", fill: rosso)[#codice] + h(6pt) + text(weight: "bold")[#titolo]
    v(4pt)
    grid(columns: (52pt, 1fr), row-gutter: 5pt,
      text(fill: luma(100))[Dato], dato,
      text(fill: luma(100))[Quando], quando,
      text(fill: luma(100))[Allora], allora)
  })

// ── Documenti finti per le esercitazioni (verbali, offerte, bandi) ──────────
// Stessa grafica della specifica; il marchio in alto si cambia con `marchio`
// e `colore` (un bando ha l'ente, non ACME). In alto a destra, piccola, la
// dicitura che il documento è finto: non va mai tolta.
#let fittizio = text(size: 7pt, fill: luma(110))[Documento fittizio per esercitazione – AuroraForma]

#let documento(tipo: "", titolo: "", sotto: "", marchio: "ACME", colore: rosso,
  fondo: chiaro, piede: "", body) = {
  set document(title: titolo)
  set text(font: ("Helvetica Neue", "Helvetica", "Arial"), size: 10pt, lang: "it")
  set par(justify: true, leading: .7em)
  let segno = box(fill: colore, inset: (x: 7pt, y: 4pt), radius: 2pt,
    text(fill: white, weight: "bold", tracking: 1.2pt, size: 10pt, marchio))
  set page(paper: "a4", margin: (x: 2cm, top: 2.6cm, bottom: 2.2cm),
    header: grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      segno, fittizio),
    footer: context grid(columns: (1fr, auto),
      text(size: 7.5pt, fill: luma(120), piede),
      text(size: 7.5pt, fill: luma(120))[pag. #counter(page).display() di #counter(page).final().first()]))
  show heading.where(level: 1): it => block(above: 1.3em, below: .8em,
    text(size: 12pt, weight: "bold", fill: colore, it))
  show heading.where(level: 2): it => block(above: 1em, below: .6em,
    text(size: 10.5pt, weight: "bold", it))
  block(width: 100%, fill: fondo, inset: 12pt, radius: 3pt, {
    text(size: 8pt, tracking: 1.5pt, fill: colore, upper(tipo))
    v(2pt)
    text(size: 17pt, weight: "bold", titolo)
    v(2pt)
    text(size: 9pt, fill: luma(70), sotto)
  })
  v(8pt)
  body
}
