#import "draft.typ": draft, draft-footer, count-words, uncounted, counted-caption

// Page design and typography. Document order lives in thesis.typ.

// Typst calls numbering functions in the target element's context, including
// in references and outlines. An extra `context` here would lose that location.
#let chapter-numbering(pattern, n) = numbering(pattern, counter(heading).get().first(), n)

#let chapter-break(two-sided: true) = {
  // This scope also clears the header/footer on an inserted verso page.
  set page(header: none, footer: none)
  pagebreak(weak: true, to: if two-sided { "odd" } else { none })
}

// Find the current chapter and section for the running header.
#let running-header(two-sided: true) = context {
  let physical-page = here().page()
  let chapters = query(heading.where(level: 1)).filter(it => it.location().page() <= physical-page)
  // Chapter openings suppress running headers.
  if chapters.len() > 0 and chapters.last().location().page() != physical-page {
    let chapter = chapters.last()
    let sections = query(heading.where(level: 2).after(chapter.location())).filter(
      it => it.numbering != none and it.location().page() <= physical-page,
    )
    let chapter-title = chapter.body
    let section-title = if sections.len() == 0 { chapter-title } else {
      let section = sections.last()
      [#numbering(section.numbering, ..counter(heading).at(section.location())) #section.body]
    }
    set text(size: 12pt)
    set par(justify: false, leading: 0pt, spacing: 0pt, first-line-indent: 0pt)
    let number = strong(counter(page).display())
    let row = if not two-sided or calc.odd(physical-page) {
      grid(columns: (1fr, auto), column-gutter: 1em, section-title, number)
    } else {
      grid(columns: (auto, 1fr), column-gutter: 1em, number, align(right, chapter-title))
    }
    uncounted(stack(dir: ttb, spacing: 4pt, row, line(length: 100%, stroke: 0.4pt)))
  }
}

#let thesis(
  info,
  print: true,
  two-sided: true,
  font: "XCharter",
  font-size: 12pt,
  body,
) = {
  set document(
    title: info.at("pdf-title", default: info.title),
    author: info.author,
    description: info.subject,
    keywords: info.keywords,
  )
  // Ordinary body lines are 1.5em apart, including the 0.8em leading.
  set text(font: font, size: font-size, lang: "en", region: "GB",
    top-edge: 0.7em, bottom-edge: "baseline")
  show math.equation: set text(font: "XCharter Math")
  // Typst's paragraph spacing replaces the line gap: include the leading plus
  // the extra 0.6em of separation used between paragraphs and list items.
  set par(justify: true, leading: 0.8em, first-line-indent: 0pt, spacing: 1.4em)
  set page(
    paper: "a4",
    margin: if print and two-sided {
      (inside: 30.625mm, outside: 25.625mm, y: 37.125mm)
    } else if print {
      (left: 30.625mm, right: 25.625mm, y: 37.125mm)
    } else { (x: 26.25mm, y: 37.125mm) },
    binding: left,
    numbering: "i",
    header: none,
    footer: none,
    header-ascent: 9mm,
  )
  set heading(numbering: "1.1.1", supplement: [Section])
  show heading: set text(hyphenate: false)
  show heading: set par(justify: false)
  show heading.where(level: 1): set heading(supplement: [Chapter])
  show heading.where(level: 4): set heading(numbering: none, outlined: false)
  // Keep style in show-set rules so later rules can override it normally.
  show heading.where(level: 1): set text(size: 24.8pt, weight: "bold")
  show heading.where(level: 1): set par(first-line-indent: 0pt, spacing: 0pt)
  show heading.where(level: 1): set block(above: 0pt, below: 65.5pt, sticky: true)
  show heading.where(level: 1, numbering: none): set block(below: 56pt)
  show heading.where(level: 1): it => {
    chapter-break(two-sided: two-sided)
    if it.numbering != none {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      counter(figure.where(kind: raw)).update(0)
      counter(math.equation).update(0)
      counter(footnote).update(0)
    }
    block[
      #v(if it.numbering != none { 82.5pt } else { 73.5pt })
      #if it.numbering != none {
        stack(
          dir: ttb,
          spacing: 46.4pt,
          [#it.supplement #counter(heading).display(it.numbering)],
          it.body,
        )
      } else {
        it.body
      }
    ]
  }
  show heading.where(level: 2): set text(size: 17pt)
  show heading.where(level: 3): set text(size: 14pt)
  show heading.where(level: 4): set text(size: 12pt)
  show heading.where(level: 2): set block(above: 1.8em, below: 1.25em)
  show heading.where(level: 3): set block(above: 1.2em, below: 0.8em)
  set math.equation(numbering: chapter-numbering.with("(1.1)"), supplement: [Equation])
  set figure(numbering: chapter-numbering.with("1.1"), gap: 0.65em)
  show figure.where(kind: image): set figure(supplement: [Fig.])
  show figure.where(kind: table): set figure(supplement: [Table])
  show figure.where(kind: table): set figure.caption(position: top)
  set figure.caption(separator: [ ])
  show figure.caption: set text(size: 11pt)
  show figure.caption: set par(leading: 0.35em, first-line-indent: 0pt)
  set enum(numbering: "1.", indent: 1.5em, body-indent: 0.5em)
  set list(indent: 1.6em, body-indent: 0.25em, spacing: 1.4em)
  set raw(theme: none)
  show raw: set text(font: "DejaVu Sans Mono", size: 8.5pt)
  show raw.where(block: true): set block(above: 0.6em, below: 0.6em)
  show link: set text(fill: if print { black } else { rgb("174b91") })
  show outline: set par(first-line-indent: 0pt, leading: 0.4em, spacing: 0.6em)
  // Distinguish chapters only in the contents. Figure and table lists keep their leaders.
  show outline.where(target: selector(heading)): it => {
    show outline.entry.where(level: 1): set text(weight: "bold")
    show outline.entry.where(level: 1): set outline.entry(fill: none)
    show outline.entry.where(level: 1): set block(above: 1.75em, sticky: true)
    it
  }
  body
}

#let title-page(info) = page(
  // Centre the cover on the sheet, independently of the binding margin.
  margin: (x: 30mm, top: 69mm, bottom: 32.5mm),
  header: none,
  footer: none,
)[
  #set text(hyphenate: false)
  #set par(justify: false, leading: 0.9em)
  #align(center)[
    #text(size: 27.5pt, weight: "bold", info.title)
    #block(above: 46pt, text(size: 16pt, style: "italic", info.subtitle))
    #v(1.1fr)
    #image("figures/university-logo.pdf", width: 48mm, alt: "University of Cambridge")
    #v(0.9fr)
    #text(size: 18pt, weight: "bold", info.author)
    #block(above: 13pt)[
      #set text(size: 13pt)
      #info.college \
      #info.date
    ]
    #v(1fr)
    #text(size: 10pt, smallcaps(info.submission-text)) \
    #emph(info.degree)
  ]
]

#let front-section(title, two-sided: true, abstract: false, body) = {
  set page(footer: draft-footer(part: "Abstract")) if draft and abstract
  show heading.where(level: 1): set text(size: 16pt, weight: "bold")
  show heading.where(level: 1): set block(width: 100%, above: 0pt, below: 33.6pt, sticky: true)
  show heading.where(level: 1): it => {
    chapter-break(two-sided: two-sided)
    block(align(center, it.body))
  }
  heading(level: 1, numbering: none, outlined: false, bookmarked: true, title)
  if abstract { count-words(part: "Abstract", body) } else { body }
}

#let notation(groups) = {
  heading(level: 1, numbering: none)[Notation]
  for group in groups {
    block(above: 1em, below: 0.65em, sticky: true, strong(group.title))
    table(
      columns: (42mm, 1fr),
      inset: (x: 0pt, y: 4pt),
      column-gutter: 3mm,
      stroke: none,
      align: left,
      ..group.entries.flatten(),
    )
  }
}

// Keep the author's surname in prose when switching bibliography styles.
#let citations = sys.inputs.at("citations", default: "numbered")
#assert(("numbered", "author-date").contains(citations),
  message: "citations must be numbered or author-date")
#let prose-cite(key) = {
  set text(hyphenate: false)
  if citations == "numbered" {
    [#cite(key, form: "author", style: "apa")~#cite(key)]
  } else {
    cite(key, form: "prose")
  }
}

#let index-entry(key, body) = [
  #metadata(key) <thesis-index-entry>
  #body
]

#let print-index() = context {
  let entries = query(<thesis-index-entry>)
  let keys = entries.map(it => it.value).dedup().sorted()
  for key in keys {
    let occurrences = entries.filter(it => it.value == key)
    let pages = occurrences.map(it => counter(page).at(it.location()).first()).dedup()
    block[
      #key, #pages.map(n => {
        let occurrence = occurrences.find(it => counter(page).at(it.location()).first() == n)
        link(occurrence.location(), str(n))
      }).join([, ])
    ]
  }
}

#let subfigure(body, caption, letter, target, parent: auto) = block[
  #metadata((parent: parent, letter: letter))#target
  #align(center, body)
  #v(0.4em)
  #align(center)[(#letter) #counted-caption(caption)]
]

#let subfigure-ref(target) = context {
  let item = query(target).first()
  // The enclosing figure precedes its panels in document order.
  let parent = if item.value.parent == auto {
    query(selector(figure).before(item.location())).last().label
  } else { item.value.parent }
  link(item.location())[#ref(parent, supplement: none)#item.value.letter]
}
