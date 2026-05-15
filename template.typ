// ============================================================
// template.typ — Professional Engineering Report Template
// Gujarat Technological University | Civil Engineering
// ============================================================
//
// Usage in main.typ:
//   #import "template.typ": report
//   #show: report.with(
//     title:         "...",
//     subtitle:      "...",
//     logo:          image("logo.png", width: 40%),   // pass none to omit
//     course-code:   "CE6XXX",
//     course-title:  "...",
//     academic-year: "2025–26",
//     semester:      "VI",
//     group-members: ("1. Name — ID", "2. Name — ID"),
//     study-area:    "...",
//     submitted-to:  "...",
//     date:          "March 2026",
//     show-lof:      true,   // include List of Figures page
//     show-lot:      true,   // include List of Tables page
//   )
//
// NOTE — List of Tables (show-lot):
//   For a table to appear in the LOT, wrap it in a figure:
//     #figure(tablex(...), kind: table, caption: [Table caption])
//   Plain #tablex() calls are NOT captured by the outline.
// ============================================================

#let report(
  title:          "Engineering Report",
  subtitle:       "",
  logo:           none,
  course-code:    "",
  course-title:   "",
  academic-year:  "",
  group-members:  (),
  study-area:     "",
  submitted-to:   "",
  date:           "",
  show-lof:       true,
  show-lot:       true,
  body,
) = {

  // ══════════════════════════════════════════════════════════
  // GLOBAL SETTINGS
  // ══════════════════════════════════════════════════════════

  set document(title: title, date: datetime.today())

  // Base page geometry (overridden per section below)
  set page(
    paper:   "a4",
    margin:  (top: 1.5cm, bottom: 1.5cm, left: 2cm, right: 2cm),
    header: none,
    numbering: none,
  )

  // Typography
  set text(size: 11pt, lang: "en")
  set par(justify: true, leading: 0.75em, spacing: 1.2em)
  set list(indent: 1.5em, marker: [•])
  set enum(indent: 1.5em)

  // Headings — numbering is manual (embedded in heading text)
  set heading(numbering: none)

  // ── Accent colour (dark navy) ──────────────────────────
  let accent = rgb("#1a3a5c")

  // ── Heading show rules ─────────────────────────────────
  // Level 1 — Chapter titles: bold, dark blue, with rule, page break
  show heading.where(level: 1): it => {
    v(1.2cm)
    text(size: 16pt, weight: "bold", fill: accent)[#it.body]
    v(0.2em)
    line(length: 100%, stroke: 1.5pt + accent)
    v(0.35cm)
  }

  // Level 2 — Section headings: bold, slightly larger than body
  show heading.where(level: 2): it => {
    v(0.6cm)
    text(size: 13pt, weight: "bold")[#it.body]
    v(0.2cm)
  }

  // Level 3 — Subsection headings: bold
  show heading.where(level: 3): it => {
    v(0.4cm)
    text(size: 12pt, weight: "bold")[#it.body]
    v(0.15cm)
  }

  // Level 4 — Sub-subsection: bold italic
  show heading.where(level: 4): it => {
    v(0.3cm)
    text(size: 11pt, weight: "bold", style: "italic")[#it.body]
    v(0.1cm)
  }

  // Level 5 — Deep headings: underlined bold
  show heading.where(level: 5): it => {
    v(0.2cm)
    underline(text(size: 11pt, weight: "bold")[#it.body])
    v(0.1cm)
  }

  // ── Figure & table captions ────────────────────────────
  set figure.caption(position: bottom, separator: [ — ])
  show figure.caption: it => {
    set text(size: 9.5pt, style: "italic")
    it
  }
  // Tables: caption goes on top
  show figure.where(kind: table): set figure.caption(position: top)

  // ── Outline entry styling (TOC/LOF/LOT) ───────────────
  show outline.entry.where(level: 1): it => {
    v(0.35em, weak: true)
    strong(it)
  }


  // ══════════════════════════════════════════════════════════
  // COVER PAGE
  // ══════════════════════════════════════════════════════════
  page(
    margin:    (top: 1.5cm, bottom: 1.5cm, left: 2cm, right: 2cm),
    numbering: none,
    header:    none,
    footer:    none,
  )[
    #box(width: 100%, height: 100%, stroke: 2pt + accent)[
      #pad(x: 1.5cm, y: 1.2cm)[
        #set align(center)

        
        // ── Title banner ────────────────────────────────
        #block(
          width:  100%,
          fill:   accent,
          inset:  (x: 1cm, y: 0.8cm),
          radius: 4pt,
        )[
          #set text(fill: white)
          #text(size: 20pt, weight: "bold")[#title]
          #if subtitle != "" [
            #v(0.35em)
            #text(size: 11.5pt, style: "italic")[#subtitle]
          ]
        ]

        #v(1cm)

        // ── Course & academic info ───────────────────────
        #block(
          width:  82%,
          stroke: 0.5pt + silver,
          inset:  (x: 0.9cm, y: 0.55cm),
          radius: 3pt,
        )[
          #set align(center)
          #set text(size: 11pt)
          #if course-code != "" or course-title != "" [
            *Course:* #course-code — #course-title \
          ]
        ]

        #v(0.8cm)

        // ── Group members ────────────────────────────────
        #if group-members.len() > 0 {
          block(
            width:  44%,
            stroke: 0.5pt + silver,
            inset:  (x: 0.3em, y: 1em),
            radius: 3pt,
          )[
            #set align(center)
            #text(weight: "bold")[Project Group Members]
            #v(0.4em)
            #for m in group-members [#m \ ]
          ]
          v(0.8cm)
        }

        // ── Study area ───────────────────────────────────
        #if study-area != "" [
          #text(size: 11pt)[*Study Area:* #study-area]
          #v(0.35cm)
        ]

        // ── Submitted-to note ────────────────────────────
        #if submitted-to != "" [
          #text(size: 10pt, style: "italic")[#submitted-to]
          #v(0.35cm)
        ]

        // ── Submission date ──────────────────────────────
        #if date != "" [
          #text(size: 11pt)[*Date of Submission:* #date]
        ]
        #v(1fr)
  // ── Institute logo ──────────────────────────────
          #if logo != none {
            logo
            v(0.6em)
          } else {
            v(1cm)
          }

        

        // ── Bottom rule & institute note ─────────────────
        // #line(length: 55%, stroke: 0.7pt + silver)
        #v(0.1em)
        #text(size: 14pt, weight: "bold")[
          Indian Institute of Technology Gandhinagar
        ]
      ]
    ]
  ]


  // ══════════════════════════════════════════════════════════
  // FRONT MATTER — Roman page numbers (i, ii, iii …)
  // ══════════════════════════════════════════════════════════
  set page(
    numbering:    "i",
    number-align: center,
    header:       none,
    footer: context [
      #line(length: 100%, stroke: 0.3pt + silver)
      #v(4pt)
      #align(center)[#text(size: 9pt)[#counter(page).display("i")]]
    ],
  )
  counter(page).update(1)

  // ── Table of Contents ──────────────────────────────────
  {
    show outline.entry.where(level: 1): it => {
      v(1em, weak: true)
      strong(it)
    }
    align(center)[
      #text(size: 15pt, weight: "bold", fill: accent)[Table of Contents]
      #v(0.15em)
      #line(length: 48%, stroke: 1.2pt + accent)
    ]
    v(0.5cm)
    outline(title: none, indent: 2em, depth: 3)
  }

  // ── List of Figures ────────────────────────────────────
  if show-lof {
    pagebreak()
    show outline.entry.where(level: 1): it => {
      v(1em, weak: true)
      strong(it)
    }
    align(center)[
      #text(size: 15pt, weight: "bold", fill: accent)[List of Figures]
      #v(0.15em)
      #line(length: 48%, stroke: 1.2pt + accent)
    ]
    v(0.7cm)
    outline(title: none, target: figure.where(kind: image))
  }

  // ── List of Tables ─────────────────────────────────────
  if show-lot {
    pagebreak()
    show outline.entry.where(level: 1): it => {
      v(0.8em, weak: true)
      strong(it)
    }
    align(center)[
      #text(size: 15pt, weight: "bold", fill: accent)[List of Tables]
      #v(0.19em)
      #line(length: 48%, stroke: 1.2pt + accent)
    ]
    v(0.7cm)
    outline(title: none, target: figure.where(kind: table))
  }


  // ══════════════════════════════════════════════════════════
  // BODY — Arabic page numbers (1, 2, 3 …) with running header
  // ══════════════════════════════════════════════════════════
  set page(
    numbering:    "1",
    number-align: center,
    // footer:       none,
    footer: context [
       #line(length: 100%, stroke: 0.3pt + silver)
      #v(0pt)
      #align(center)[#text(size: 9pt)[#counter(page).display("1")]]
    ],
  )
  counter(page).update(1)

  body
}
