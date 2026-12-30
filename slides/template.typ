// Kein Backup, kein Mitleid! – Schlankes, projektorfreundliches Typst-Präsentationstemplate (16:9)
// Kompatibel mit Typst 0.15+, komplett offline (keine externen Pakete nötig).
// Darkmode: per CLI (--input dark=true) oder direkt via homelab-slides(dark: true) umschaltbar.

// ── Farbpaletten & Typografie ─────────────────────────────────────────────────
#let light-theme = (
  bg: rgb("#FFFFFF"),
  bg-section: rgb("#F4F7FB"),
  card-bg: rgb("#FFFFFF"),
  code-bg: rgb("#F1F5F9"),
  obsidian-bg: rgb("#F5F3FF"),
  obsidian-border: rgb("#DDD6FE"),
  obsidian-text: rgb("#6D28D9"),
  badge-bg: rgb("#FEF3C7"),
  badge-border: rgb("#FDE68A"),
  badge-text: rgb("#92400E"),
  accent: rgb("#2563EB"),
  accent-solid: rgb("#2563EB"),
  accent-soft: rgb("#EFF6FF"),
  accent-border: rgb("#BFDBFE"),
  ink: rgb("#0F172A"),
  muted: rgb("#475569"),
  subtle: rgb("#64748B"),
  line: rgb("#E2E8F0"),
)

#let dark-theme = (
  bg: rgb("#0B1120"),
  bg-section: rgb("#111827"),
  card-bg: rgb("#151F32"),
  code-bg: rgb("#1E293B"),
  obsidian-bg: rgb("#231942"),
  obsidian-border: rgb("#5B21B6"),
  obsidian-text: rgb("#C4B5FD"),
  badge-bg: rgb("#3B2A0C"),
  badge-border: rgb("#92400E"),
  badge-text: rgb("#FCD34D"),
  accent: rgb("#60A5FA"),
  accent-solid: rgb("#2563EB"),
  accent-soft: rgb("#172554"),
  accent-border: rgb("#1E40AF"),
  ink: rgb("#F8FAFC"),
  muted: rgb("#CBD5E1"),
  subtle: rgb("#94A3B8"),
  line: rgb("#243247"),
)

#let font-sans = ("Avenir Next", "Helvetica Neue", "Roboto", "Arial")
#let font-mono = ("SF NS Mono", "Menlo", "DejaVu Sans Mono")

// ── Globaler Zustand (Kurstitel, aktiver Abschnitt, Darkmode) ─────────────────
#let course-title-state = state("course-title", "Kein Backup, kein Mitleid!")
#let section-label-state = state("slide-section", "")
#let dark-mode-state = state("slide-dark", false)

#let get-theme() = if dark-mode-state.get() { dark-theme } else { light-theme }

// ── Wiederverwendbare UI-Bausteine ────────────────────────────────────────────

#let obsidian-pill(doc, t, compact: false) = {
  let pad-x = if compact { 6pt } else { 10pt }
  let pad-y = if compact { 3pt } else { 4.5pt }
  let size = if compact { 8.5pt } else { 9.5pt }

  box(
    fill: t.obsidian-bg,
    stroke: 0.75pt + t.obsidian-border,
    radius: 4pt,
    inset: (x: pad-x, y: pad-y),
  )[
    #set text(size: size, fill: t.obsidian-text)
    #if not compact [
      #text(fill: t.subtle, weight: "regular")[Obsidian:]#h(3.5pt)
    ]
    #text(weight: "semibold")[\[\[#doc\]\]]
  ]
}

#let pill-badge(label, t, fill: auto, stroke-color: auto, text-color: auto) = {
  let bg = if fill == auto { t.accent-soft } else { fill }
  let border = if stroke-color == auto { t.accent-border } else { stroke-color }
  let fg = if text-color == auto { t.accent } else { text-color }

  box(
    fill: bg,
    stroke: 0.75pt + border,
    radius: 4pt,
    inset: (x: 8pt, y: 3.5pt),
  )[
    #text(size: 8.5pt, weight: "bold", fill: fg, tracking: 0.06em)[#upper(label)]
  ]
}

#let slide-footer(t, next: none, show-page: true) = {
  block(
    width: 100%,
    stroke: (top: 0.75pt + t.line),
    inset: (top: 9pt),
  )[
    #grid(
      columns: (1fr, auto),
      align: horizon,
      column-gutter: 16pt,
      text(size: 9.5pt, fill: t.subtle)[
        #course-title-state.get()
        #if show-page [
          #h(5pt)·#h(5pt)Folie #counter(page).display("1 / 1", both: true)
        ]
      ],
      if next != none {
        text(size: 9.5pt)[
          #text(fill: t.subtle)[Als Nächstes:]
          #h(4pt)#text(fill: t.accent, weight: "bold")[→]#h(4pt)
          #text(fill: t.ink, weight: "semibold")[#next]
        ]
      },
    )
  ]
}

#let bullet-list(bullets, t, text-size: 18pt, gap: 18pt) = {
  stack(
    dir: ttb,
    spacing: gap,
    ..bullets.map(item => grid(
      columns: (16pt, 1fr),
      column-gutter: 8pt,
      align: (center + top, left + top),
      box(inset: (top: text-size * 0.36))[
        #box(width: 7pt, height: 7pt, radius: 3.5pt, fill: t.accent)
      ],
      text(size: text-size, fill: t.ink, weight: "regular")[
        #set par(leading: 0.55em)
        #item
      ],
    )),
  )
}

#let cheatsheet-card(items, t, title: "Cheat Sheet", doc: none) = {
  set align(left)
  block(
    width: 100%,
    fill: t.card-bg,
    stroke: (top: 2.5pt + t.accent, rest: 0.85pt + t.line),
    radius: (bottom: 7pt, top: 2pt),
    inset: (x: 15pt, top: 13pt, bottom: 14pt),
  )[
    #set par(leading: 0.45em)
    #grid(
      columns: (1fr, auto),
      align: horizon,
      column-gutter: 8pt,
      text(size: 9pt, weight: "bold", fill: t.accent, tracking: 0.08em)[#upper(title)],
      if doc != none { obsidian-pill(doc, t, compact: true) },
    )
    #v(0pt)
    #block(width: 100%, above: 8pt, below: 0pt, stroke: (top: 0.75pt + t.line), inset: (top: 0pt))[
      #grid(
        columns: (1fr,),
        row-gutter: 0pt,
        ..items.enumerate().map(((idx, entry)) => {
          let cmd = if type(entry) == dictionary { entry.cmd } else { entry.at(0) }
          let desc = if type(entry) == dictionary { entry.desc } else { entry.at(1) }
          block(
            width: 100%,
            above: 0pt,
            below: 0pt,
            stroke: if idx > 0 { (top: 0.5pt + t.line) } else { none },
            inset: (top: 9pt, bottom: if idx == items.len() - 1 { 0pt } else { 9pt }),
          )[
            #block(
              width: 100%,
              fill: t.code-bg,
              radius: 3.5pt,
              inset: (x: 8pt, y: 4.5pt),
              above: 0pt,
              below: 4pt,
            )[
              #text(font: font-mono, size: 9.2pt, fill: t.ink, weight: "medium")[#cmd]
            ]
            #text(size: 10pt, fill: t.muted)[#desc]
          ]
        }),
      )
    ]
  ]
}

// ── Haupt-Wrapper (#show: homelab-slides.with(...)) ───────────────────────────

#let homelab-slides(course: "Kein Backup, kein Mitleid!", dark: auto, doc) = {
  let is-dark = if dark == auto {
    sys.inputs.at("dark", default: "false") in ("true", "1", "yes")
  } else {
    dark
  }
  let t = if is-dark { dark-theme } else { light-theme }

  set document(title: course)
  set page(paper: "presentation-16-9", margin: 0pt, fill: t.bg)
  set text(
    font: font-sans,
    lang: "de",
    region: "DE",
    fill: t.ink,
    size: 16pt,
  )
  set par(leading: 0.5em)

  // Inline-Code im Fließtext dezent hervorheben
  show raw.where(block: false): it => box(
    fill: t.code-bg,
    radius: 3pt,
    inset: (x: 4pt, y: 1.5pt),
    outset: (y: 1pt),
    text(font: font-mono, size: 0.86em, fill: t.ink, it),
  )

  course-title-state.update(course)
  dark-mode-state.update(is-dark)
  doc
}

// ── Titelfolie ────────────────────────────────────────────────────────────────

#let title-slide(
  title: "Kein Backup, kein Mitleid!",
  subtitle: none,
  kicker: "4-Tage-Praxiskurs",
  meta: (),
  doc: none,
  next: none,
) = {
  pagebreak(weak: true)
  context {
    let t = get-theme()
    block(
      width: 100%,
      height: 100%,
      fill: t.bg,
      inset: (x: 52pt, top: 34pt, bottom: 22pt),
    )[
      #place(top + left, hide(heading(level: 1, outlined: true, bookmarked: true)[#title]))
      #grid(
        rows: (auto, 1fr, auto),
        // Kopfzeile
        grid(
          columns: (1fr, auto),
          align: horizon,
          pill-badge(kicker, t),
          if doc != none { obsidian-pill(doc, t) },
        ),
        // Hauptbereich
        align(left + horizon)[
          #block(width: 82%)[
            #text(size: 46pt, weight: "bold", fill: t.ink, tracking: -0.02em)[#title]
            #v(14pt)
            #rect(width: 56pt, height: 3.5pt, radius: 1.75pt, fill: t.accent)
            #if subtitle != none [
              #v(16pt)
              #text(size: 19pt, fill: t.muted, weight: "regular")[
                #set par(leading: 0.55em)
                #subtitle
              ]
            ]
            #if meta.len() > 0 [
              #v(24pt)
              #stack(
                dir: ltr,
                spacing: 18pt,
                ..meta.map(m => text(size: 12pt, fill: t.subtle)[#m]),
              )
            ]
          ]
        ],
        // Fußzeile
        slide-footer(t, next: next, show-page: false),
      )
    ]
  }
}

// ── Abschnitts- / Tagesfolie ──────────────────────────────────────────────────

#let section-slide(
  label: "Tag 1",
  title: "",
  topics: (),
  doc: none,
  next: none,
) = {
  assert(topics.len() <= 4, message: "Maximal 4 Themenblöcke pro Abschnittsfolie erlaubt.")
  section-label-state.update(if title != "" { label + " · " + title } else { label })

  pagebreak(weak: true)
  context {
    let t = get-theme()
    let toc-label = if title != "" { label + ": " + title } else { label }
    block(
      width: 100%,
      height: 100%,
      fill: t.bg-section,
      inset: (x: 52pt, top: 34pt, bottom: 22pt),
    )[
      #place(top + left, hide(heading(level: 1, outlined: true, bookmarked: true)[#toc-label]))
      #grid(
        rows: (auto, 1fr, auto),
        // Kopfzeile
        grid(
          columns: (1fr, auto),
          align: horizon,
          pill-badge(label, t, fill: t.accent-solid, stroke-color: t.accent-solid, text-color: white),
          if doc != none { obsidian-pill(doc, t) },
        ),
        // Titel + Themenübersicht
        align(left + horizon)[
          #text(size: 35pt, weight: "bold", fill: t.ink, tracking: -0.015em)[#title]
          #if topics.len() > 0 [
            #v(24pt)
            #grid(
              columns: if topics.len() > 1 { (1fr, 1fr) } else { (1fr,) },
              column-gutter: 18pt,
              row-gutter: 14pt,
              ..topics.enumerate().map(((i, topic)) => block(
                width: 100%,
                height: 58pt,
                fill: t.card-bg,
                stroke: 0.75pt + t.line,
                radius: 6pt,
                inset: (x: 16pt, y: 10pt),
              )[
                #grid(
                  columns: (28pt, 1fr),
                  column-gutter: 8pt,
                  align: (left + horizon, left + horizon),
                  text(size: 13pt, weight: "bold", fill: t.accent, font: font-mono)[0#(i + 1)],
                  text(size: 14.5pt, weight: "medium", fill: t.ink)[#topic],
                )
              ]),
            )
          ]
        ],
        // Fußzeile
        slide-footer(t, next: next),
      )
    ]
  }
}

// ── Inhaltsfolie (maximal 4 Stichpunkte!) ─────────────────────────────────────

#let slide(
  title: "",
  section: auto,
  doc: none,
  next: none,
  bullets: (),
  cheatsheet: none,
  cheatsheet-title: "Cheat Sheet",
  cheatsheet-doc: none,
  badge: none,
) = {
  assert(
    bullets.len() <= 4,
    message: "Maximal 4 Stichpunkte pro Folie erlaubt (keine Textwand)!",
  )

  pagebreak(weak: true)
  context {
    let t = get-theme()
    block(
      width: 100%,
      height: 100%,
      fill: t.bg,
      inset: (x: 42pt, top: 26pt, bottom: 20pt),
    )[
      #place(top + left, hide(heading(level: 2, outlined: true, bookmarked: true)[#title]))
      #grid(
        rows: (auto, 1fr, auto),
        row-gutter: 18pt,
        // 1. Header
        block(width: 100%)[
          #grid(
            columns: (1fr, auto),
            align: horizon,
            column-gutter: 12pt,
            grid(
              columns: (auto, auto),
              column-gutter: 10pt,
              align: horizon,
              {
                let sec = if section == auto { section-label-state.get() } else { section }
                if sec != "" {
                  text(size: 10pt, weight: "bold", fill: t.accent, tracking: 0.07em)[#upper(sec)]
                }
              },
              if badge != none {
                pill-badge(
                  badge,
                  t,
                  fill: t.badge-bg,
                  stroke-color: t.badge-border,
                  text-color: t.badge-text,
                )
              },
            ),
            if doc != none { obsidian-pill(doc, t) },
          )
          #v(8pt)
          #block(width: 100%, above: 0pt, below: 0pt, stroke: (bottom: 0.85pt + t.line), inset: (bottom: 12pt))[
            #text(size: 27pt, weight: "bold", fill: t.ink, tracking: -0.015em)[#title]
          ]
        ],
        // 2. Body (einspaltig oder mit Cheat-Sheet-Spalte rechts)
        if cheatsheet == none {
          align(left + horizon)[
            #block(width: 90%)[
              #bullet-list(bullets, t, text-size: 19pt, gap: 22pt)
            ]
          ]
        } else {
          grid(
            columns: (1.35fr, 1fr),
            column-gutter: 28pt,
            align: (left + horizon, left + horizon),
            bullet-list(bullets, t, text-size: 17pt, gap: 18pt),
            cheatsheet-card(cheatsheet, t, title: cheatsheet-title, doc: cheatsheet-doc),
          )
        },
        // 3. Footer
        slide-footer(t, next: next),
      )
    ]
  }
}


// ── Stichwort-Folie (wenige Schlagworte zum freien Sprechen) ──────────────────

#let keyword-slide(
  title: "",
  section: auto,
  doc: none,
  next: none,
  badge: none,
  headline: none,
  keywords: (),
) = {
  assert(
    keywords.len() <= 4,
    message: "Maximal 4 Stichwort-Karten pro Stichwort-Folie erlaubt!",
  )

  pagebreak(weak: true)
  context {
    let t = get-theme()
    let cols = if keywords.len() == 3 {
      (1fr, 1fr, 1fr)
    } else if keywords.len() >= 2 {
      (1fr, 1fr)
    } else {
      (1fr,)
    }
    let is-three = keywords.len() == 3

    block(
      width: 100%,
      height: 100%,
      fill: t.bg,
      inset: (x: 42pt, top: 26pt, bottom: 20pt),
    )[
      #place(top + left, hide(heading(level: 2, outlined: true, bookmarked: true)[#title]))
      #grid(
        rows: (auto, 1fr, auto),
        row-gutter: 18pt,
        // 1. Header (identisch zu slide)
        block(width: 100%)[
          #grid(
            columns: (1fr, auto),
            align: horizon,
            column-gutter: 12pt,
            grid(
              columns: (auto, auto),
              column-gutter: 10pt,
              align: horizon,
              {
                let sec = if section == auto { section-label-state.get() } else { section }
                if sec != "" {
                  text(size: 10pt, weight: "bold", fill: t.accent, tracking: 0.07em)[#upper(sec)]
                }
              },
              if badge != none {
                pill-badge(
                  badge,
                  t,
                  fill: t.badge-bg,
                  stroke-color: t.badge-border,
                  text-color: t.badge-text,
                )
              },
            ),
            if doc != none { obsidian-pill(doc, t) },
          )
          #v(8pt)
          #block(width: 100%, above: 0pt, below: 0pt, stroke: (bottom: 0.85pt + t.line), inset: (bottom: 12pt))[
            #text(size: 27pt, weight: "bold", fill: t.ink, tracking: -0.015em)[#title]
          ]
        ],
        // 2. Body: optional große Kernaussage + 2–4 luftige Stichwort-Karten
        align(left + horizon)[
          #if headline != none [
            #block(width: 100%, below: 20pt)[
              #text(size: 22pt, weight: "semibold", fill: t.ink, tracking: -0.01em)[#headline]
            ]
          ]
          #if keywords.len() > 0 [
            #grid(
              columns: cols,
              column-gutter: if is-three { 16pt } else { 18pt },
              row-gutter: 16pt,
              ..keywords.map(entry => {
                let is-pair = type(entry) == array
                let term = if is-pair { entry.at(0) } else { entry }
                let sub = if is-pair and entry.len() > 1 { entry.at(1) } else { none }
                block(
                  width: 100%,
                  fill: t.card-bg,
                  stroke: if is-three {
                    (top: 3.5pt + t.accent, rest: 0.85pt + t.line)
                  } else {
                    (left: 3.5pt + t.accent, rest: 0.85pt + t.line)
                  },
                  radius: 6pt,
                  inset: (x: 18pt, y: if is-three { 20pt } else { 16pt }),
                )[
                  #text(size: if is-three { 20pt } else { 19pt }, weight: "bold", fill: t.ink)[#term]
                  #if sub != none [
                    #v(6pt)
                    #text(size: 13.5pt, fill: t.muted)[
                      #set par(leading: 0.45em)
                      #sub
                    ]
                  ]
                ]
              }),
            )
          ]
        ],
        // 3. Footer
        slide-footer(t, next: next),
      )
    ]
  }
}
