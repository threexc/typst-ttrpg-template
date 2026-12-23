// Game document template (Typst)
// Edit the settings below, then replace the placeholder content.

#let doc-title = "Game Title"
#let doc-version = "v0.1"
#let doc-author = "Author Name"
#let doc-license = "License Name"
#let full-title = doc-title + " " + doc-version

// ===================== STYLE =====================
#let accent = rgb("#357a0c")
#let paper = rgb("#f3efe6")

#set document(title: full-title, author: doc-author)
#set page(
  numbering: "1",
  footer: context align(center)[
    #doc-license \
    #counter(page).display()
  ],
  paper: "us-letter",
  margin: (x: 0.7in, top: 0.8in, bottom: 0.8in),
  columns: 2,
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 9pt, fill: luma(110))
      #emph(full-title) #h(1fr) #counter(page).display()
      #v(-0.5em)
      #line(length: 100%, stroke: 0.4pt + luma(180))
    ]
  },
)
#set columns(gutter: 0.3in)
#set text(font: ("Libertinus Serif", "New Computer Modern"), size: 10pt, lang: "en", hyphenate: true)
#set par(justify: true, leading: 0.55em, spacing: 0.7em)
#set list(tight: true, indent: 0.4em, body-indent: 0.5em, marker: [•])
#set enum(tight: true, indent: 0.4em, body-indent: 0.5em)
#show list: set block(above: 0.55em, below: 0.75em)
#show enum: set block(above: 0.55em, below: 0.75em)
#show link: set text(fill: rgb("#1f4e7a"))
#show link: underline

#show heading.where(level: 1): it => {
  v(1.1em, weak: true)
  block(sticky: true, below: 0.7em, width: 100%)[
    #set text(size: 24pt, weight: "bold", fill: accent, tracking: 0.04em)
    #it.body
    #v(-0.55em)
    #line(length: 100%, stroke: 1.2pt + accent)
  ]
}
#show heading.where(level: 2): it => {
  v(1em, weak: true)
  block(sticky: true, below: 0.5em, text(size: 18pt, weight: "bold", fill: accent, it.body))
}
#show heading.where(level: 3): it => {
  v(0.8em, weak: true)
  block(sticky: true, below: 0.6em, text(size: 16pt, weight: "bold", style: "italic", it.body))
}
#show heading.where(level: 4): it => {
  v(0.7em, weak: true)
  block(sticky: true, below: 0.6em, text(size: 14pt, weight: "bold", style: "italic", fill: luma(60), it.body))
}

// ===================== HELPERS =====================
// Page number of a labelled element
#let pg(l) = context counter(page).at(l).first()

// Full-width title banner
#let maketitle(t) = place(top + center, scope: "parent", float: true, clearance: 1.2em)[
  #block(width: 100%, stroke: (y: 2pt + accent), inset: (y: 0.8em))[
    #set align(center)
    #text(size: 30pt, weight: "bold", fill: accent, tracking: 0.03em, t)
  ]
]

// Boxed aside
#let callout(body) = block(
  width: 100%, breakable: false, fill: paper, stroke: 0.6pt + accent,
  radius: 2pt, inset: 7pt, above: 0.8em, below: 0.8em,
  { set par(justify: false); body },
)

// Styled table; the header row is bolded automatically.
// All-auto columns are centred; tables with more than 60 children may break.
#let gtable(cols, aligns, size: none, ..children) = {
  let tight = cols.all(c => c == auto)
  let t = {
    set par(justify: false)
    set text(hyphenate: false)
    set text(size: size) if size != none
    show table.cell.where(y: 0): strong
    table(
      columns: cols,
      align: (x, y) => aligns.at(x),
      inset: (x: 5pt, y: 3.5pt),
      stroke: (x, y) => (bottom: 0.4pt + luma(190), top: if y == 0 { 0.8pt + accent }),
      fill: (x, y) => if y == 0 { paper },
      ..children,
    )
  }
  block(breakable: children.pos().len() > 60, above: 0.8em, below: 0.9em, if tight { align(center, t) } else { t })
}

// Heading, signature ability and numbered list. `spells` is comma-separated.
#let school(name, cantrip, effect, spells) = [
  === #name
  #strong(cantrip): #effect

  #enum(tight: true, ..spells.split(", "))
]

// A condition with a roll-on-failure list
#let injury(name, passed, ..outcomes) = [
  #strong[#name:] Save. If failed, roll on the table below. If passed, #passed
  #enum(..outcomes)
]

// Numbered roll table; pass one result per die face
#let d6-table(title, ..results) = gtable((auto, 1fr,), (left, left,),
  table.header([d6], title),
  ..results.pos().enumerate(start: 1).map(((i, r)) => ([#i], r)).flatten())

// ===================== CONTENT =====================
#maketitle(full-title)

= INTRODUCTION

Describe your game in a paragraph: its premise, its tone and what players do.

#strong[To play, you need]:

#enum(
  [#strong[Players] (state how many)],
  [#strong[Dice] (state which)],
  [#strong[Character sheets and writing tools]],
  [#strong[Anything else required/useful]])

== Credits
This game is based on #link("https://example.com")[#strong[Source Title]], written by Original Author.

== License
#doc-title © Year by #doc-author is licensed under #doc-license. #link("https://example.com")[License terms].

#pagebreak()
= CHARACTERS
== Attributes
Explain how scores are generated. Cross-reference another section like this: see page #pg(<conditions>).

#gtable((auto, auto,), (left, right,),
  table.header([Score], [Modifier]),
  [Low], [-1],
  [Average], [0],
  [High], [+1])

== Classes <classes>
#strong[Gear]: List starting equipment.

#strong[Skill]: #emph[Option A, Option B,] or #emph[Option C]

#enum(numbering: "A.",
  [First feature],
  [Second feature])

#strong[Feature Name]: Describe the feature. Escape brackets for variables, such as \[dice\] or \[sum\].

=== Archetype Name
#emph["A short thematic quote (optional)."]

#strong[Ability Name]: Describe the ability.

#colbreak()

This part is part of a second column on the page, following a \#colbreak\(\).

== Abilities <abilities>

#school("Category Name", "Basic Ability",
  [Describe what it does.],
  "First Ability, Second Ability, Third Ability")

#pagebreak()
= RULES
== Core Roll
Explain the main roll and any other fundamental mechanics. Highlight
#strong[key terms] on first use.

=== A Subsection
Use level 3 headings for individual rules.

==== A Minor Heading
- Markup lists work for short items.
- So does a second item.

== Conditions <conditions>

#strong[Simple Condition:] Describe its effect.

#injury("Severe Condition")[describe the lesser effect.][First outcome.][Second outcome.]

== Damage Table
A wider table with smaller text and a spanning cell:

#gtable((auto, 1fr, 1fr,), (center, center, center,), size: 9.5pt,
  table.header([RESULT], [1-3 \ TYPE A], [4-6 \ TYPE B]),
  [1+], [Minor effect], [Minor effect],
  [11+], [Major effect], [Major effect],
  [16+], table.cell(colspan: 2)[Shared effect])

== Random Events

#d6-table([Event],
  [Result one.], [Result two.], [Result three.],
  [Result four.], [Result five.], [Result six.])

#pagebreak()
= EQUIPMENT

#let market-items = (
  ([Item One], [1], [5 SP]),
  ([Item Two], [1/3], [1 SP]),
  ([Item Three], [\-], [2 SP]),
)

#gtable((1fr, auto, auto,), (left, left, left,),
  table.header([ITEM], [SLOTS], [COST]),
  ..market-items.flatten())

#callout[#strong[SPECIAL EFFECTS]\
  #strong[Effect Name], #emph[item types,] describe the effect.]

#strong[Item Name], 1 Slot, 10 SP, d6

= REFERENCE
#strong[Entry Name]: One paragraph per entry, listed alphabetically.

#strong[Another Entry]: A second paragraph.

// ===================== CHARACTER SHEET (single page, front only) =====================
#let cs-tint = accent.lighten(82%)
#let cs-ink = luma(110)

#let cs-head(t) = block(
  width: 100%, fill: cs-tint, stroke: (bottom: 0.8pt + accent),
  inset: (x: 4pt, y: 2.2pt), below: 3pt,
  align(center, text(size: 9pt, weight: "bold", tracking: 0.08em, fill: accent.darken(35%), upper(t))),
)

// A write-on line with a tiny label underneath
#let cs-fld(label, h: 2em) = stack(spacing: 1.5pt,
  block(width: 100%, height: h, stroke: (bottom: 0.5pt + cs-ink)),
  text(size: 5.8pt, fill: luma(80), tracking: 0.05em, upper(label)),
)

// A single ruled line, and n of them
#let cs-rule(h: 0.5cm) = block(width: 100%, height: h, stroke: (bottom: 0.35pt + luma(170)))
#let cs-lines(n, h: 0.5cm) = stack(..range(n).map(_ => cs-rule(h: h)))

// Fills whatever height is left with ruled lines
#let cs-fill(h: 0.5cm) = layout(size => cs-lines(calc.max(1, calc.floor(size.height / h)), h: h))

// Ruled lines filling the remaining height, split into equal columns
#let cs-cols(cols: 2, h: 0.5cm, gutter: 9pt) = layout(size => {
  let n = calc.max(1, calc.floor(size.height / h))
  grid(columns: (1fr,) * cols, column-gutter: gutter,
    ..range(cols).map(_ => cs-lines(n, h: h)))
})

// A numbered two-field row, and rows filling the remaining height
#let cs-row(i, h: 0.5cm, side: left) = grid(columns: (0.5cm, 1fr, 1.2cm), column-gutter: 3pt, align: bottom,
  align(side, text(size: 6pt, fill: luma(130))[#i]), cs-rule(h: h), cs-rule(h: h))
#let cs-rows(h: 0.5cm) = layout(size => {
  let n = calc.max(1, calc.floor(size.height / h))
  stack(..range(1, n + 1).map(i => cs-row(i, h: h)))
})

// A titled panel whose body takes the remaining height
#let cs-section(title, body) = grid(rows: (auto, 1fr), row-gutter: 3pt, cs-head(title), body)

#let cs-box = box(width: 7pt, height: 7pt, stroke: 0.6pt + luma(90), radius: 1pt, baseline: 1pt)

#let cs-stat(label, sub: none, h: 1.05cm) = block(
  width: 100%, height: h, stroke: 0.7pt + accent, radius: 2pt, inset: 2.5pt,
)[
  #text(size: 7pt, weight: "bold", fill: accent.darken(30%), tracking: 0.05em, upper(label))
  #if sub != none { place(bottom + right, text(size: 5pt, fill: luma(100), sub)) }
]

#let cs-abil(short, name) = grid(
  columns: (1fr, 1.3cm, 1.1cm), column-gutter: 4pt, align: horizon,
  [#text(weight: "bold", size: 9.5pt)[#short] #h(2pt) #text(size: 6pt, fill: luma(90))[#upper(name)]],
  block(width: 100%, height: 0.78cm, stroke: 0.7pt + accent, radius: 2pt),
  ellipse(width: 100%, height: 0.78cm, stroke: 0.7pt + luma(90)),
)

// A die box with a caption
#let cs-die(die, caption) = align(center, stack(spacing: 3pt,
  box(width: 0.85cm, height: 0.85cm, stroke: 0.9pt + accent, radius: 3pt,
    align(center + horizon, text(size: 8pt, fill: luma(150), die))),
  text(size: 5.5pt, fill: luma(90), caption)))

#page(columns: 1, header: none, footer: none, margin: (x: 0.4in, y: 0.4in))[
  #set text(size: 8pt)
  #set par(justify: false, leading: 0.5em, spacing: 0.5em)
  #set block(spacing: 0pt)

  #block(width: 100%, height: 100%)[
    #grid(
      rows: (auto, 1fr), row-gutter: 6pt,

      // ---------- HEADER ----------
      [
        #grid(columns: (1fr, auto), align: bottom,
          text(size: 14pt, weight: "bold", fill: accent, tracking: 0.04em, upper(doc-title)),
          text(size: 14pt, weight: "bold", fill: accent, tracking: 0.04em)[CHARACTER SHEET])
        #v(3pt)
      ],

      // ---------- MAIN: 3 COLUMNS ----------
      grid(columns: (1fr, 2.3in, 1fr), column-gutter: 9pt,

        // LEFT
        grid(rows: (auto, auto, 2fr, 1fr), row-gutter: 5pt,
          [
            #cs-head("Identity")
            #stack(spacing: 3.5pt,
              ..("Name", "Background", "Class", "Level", "Faction", "XP").map(l => cs-fld(l)))
            #v(3pt)
          ],
          [
            #cs-head("Class Features")
            #for l in ("A", "B", "C", "D") [
              #grid(columns: (auto, auto, 1fr), column-gutter: 3pt, align: top,
                cs-box, text(weight: "bold", size: 8pt)[#l], cs-lines(2, h: 0.46cm))
              #v(2pt)
            ]
          ],
          cs-section("Features", cs-fill()),
          cs-section("Skills", cs-cols()),
        ),

        // MIDDLE
        grid(rows: (auto, auto, auto, auto, 1fr), row-gutter: 5pt,
          [
            #cs-head("Attributes")
            #grid(columns: (1fr, 1.3cm, 1.1cm), column-gutter: 4pt,
              [], align(center, text(size: 5.5pt, fill: luma(90))[SCORE]), align(center, text(size: 5.5pt, fill: luma(90))[MOD]))
            #v(1pt)
            #stack(spacing: 3.5pt,
              ..range(1, 7).map(i => cs-abil("AT" + str(i), "Attribute")))
          ],
          [
            #cs-head("Vitals")
            #grid(columns: (1fr, 1fr), column-gutter: 4pt, row-gutter: 4pt,
              cs-stat("Health", sub: "formula"), cs-stat("Defence", sub: "formula"),
              cs-stat("Initiative", sub: "formula"), cs-stat("Move", sub: "distance"),
              cs-stat("Resource"), cs-stat("Save", sub: "formula"))
          ],
          [
            #cs-head("Stress Track")
            #grid(columns: (1fr,) * 13, column-gutter: 1.5pt,
              ..range(1, 14).map(i => box(width: 100%, height: 0.5cm, stroke: 0.6pt + luma(90), radius: 1pt,
                align(center + horizon, text(size: 5.5pt, fill: luma(130))[#i]))))
          ],
          grid(rows: (auto, auto, auto, auto), row-gutter: 3pt,
            cs-head("Wounds"),
            grid(columns: (1fr, 1fr, 1fr), column-gutter: 4pt,
              ..range(3).map(_ => align(center, stack(spacing: 1pt,
                ellipse(width: 0.6cm, height: 0.6cm, stroke: 0.7pt + luma(90)),
                text(size: 5.5pt, fill: luma(90))[WOUND])))),
            cs-fld("Condition"),
            cs-fld("Condition")),
          grid(rows: (auto, auto, 1fr, 9fr), row-gutter: 4pt,
            cs-head("Powers"),
            [
              #grid(columns: (1fr,) * 4, column-gutter: 4pt,
                ..range(4).map(_ => cs-die("d6", "DIE")))
              #v(4pt)
              #cs-fld("Focus")
              #v(2pt)
              #cs-fld("Category")
            ],
            cs-head("Known Abilities"),
            cs-rows()),
        ),

        // RIGHT
        grid(rows: (auto, auto, 1fr, 2fr), row-gutter: 5pt,
          [
            #cs-head("Inventory")
            #grid(columns: (0.5cm, 1fr, 1.2cm), column-gutter: 3pt,
              [], text(size: 5.8pt, fill: luma(80), tracking: 0.05em)[ITEM],
              align(center, text(size: 5.8pt, fill: luma(80), tracking: 0.05em)[SLOTS]))
            #for i in range(1, 17) { cs-row(i, side: right) }
            #v(2pt)
            #grid(columns: (1fr, 1.2cm, auto, 1.2cm), column-gutter: 3pt, align: horizon,
              align(right, text(size: 6.5pt, weight: "bold")[SLOTS USED]),
              block(width: 100%, height: 0.5cm, stroke: 0.7pt + accent, radius: 2pt),
              text(size: 6.5pt, weight: "bold")[/],
              block(width: 100%, height: 0.5cm, stroke: 0.7pt + accent, radius: 2pt))
          ],
          [
            #cs-head("Wealth")
            #grid(columns: (1fr, 1fr), column-gutter: 6pt, cs-stat("GP", h: 0.8cm), cs-stat("SP", h: 0.8cm))
          ],
          cs-section("Companions", cs-fill()),
          cs-section("Notes", cs-fill()),
        ),
      ),
    )
  ]
]
