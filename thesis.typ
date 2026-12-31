#import "draft.typ": draft-section
#import "template.typ": chapter-break, chapter-numbering, citations, front-section, notation, running-header, thesis, title-page
#import "thesis-info.typ": info
#import "front-matter/notation.typ": groups

// Add or reorder chapters here; this order determines their numbering.
#let chapters = (
  "background",
  "estimation",
)

#let mode = sys.inputs.at("mode", default: "full")
#let layout = sys.inputs.at("layout", default: "print")
#let sides = sys.inputs.at("two-sided", default: if layout == "print" { "true" } else { "false" })
#let chapter = sys.inputs.at("chapter", default: chapters.last())
#let selected-chapter = chapters.enumerate().find(entry =>
  (entry.last(), str(entry.first() + 1)).contains(chapter))
#assert(("full", "abstract", "chapter").contains(mode), message: "mode must be full, abstract, or chapter")
#assert(("print", "online").contains(layout), message: "layout must be print or online")
#assert(("true", "false").contains(sides), message: "two-sided must be true or false")
#assert(selected-chapter != none, message: "chapter must be a name from chapters or its position in that list")
#let two-sided = sides == "true" and mode == "full"

#show: thesis.with(info, print: layout == "print", two-sided: two-sided,
  font: sys.inputs.at("font", default: "XCharter"))

#if mode != "chapter" {
  // Keep the compulsory pages consecutive, even in a two-sided build.
  title-page(info)
  front-section([Preface], two-sided: false)[
    #include "front-matter/preface.typ"
  ]
  front-section([Abstract], two-sided: false, abstract: true)[
    #include "front-matter/abstract.typ"
  ]
}

#if mode == "full" {
  // If approved, list additional materials here, immediately after the abstract.
  // front-section([Approved additional materials], two-sided: false)[...]

  chapter-break(two-sided: two-sided)
  v(40mm)
  align(center, include "front-matter/dedication.typ")
  front-section([Acknowledgements], two-sided: two-sided)[
    #include "front-matter/acknowledgements.typ"
  ]

  set page(header: running-header(two-sided: two-sided))
  heading(level: 1, numbering: none, outlined: false)[Table of contents]
  outline(title: none, depth: 3)
  {
    // Use concise descriptions in the lists and keep full captions in the chapters.
    show outline.entry: it => {
      let fig = it.element
      if fig.alt == none { return it }
      link(fig.location(), it.indented(it.prefix(), [
        #fig.alt #box(width: 1fr, it.fill)~#it.page()
      ]))
    }
    heading(level: 1, numbering: none)[List of figures]
    outline(title: none, target: figure.where(kind: image))
    heading(level: 1, numbering: none)[List of tables]
    outline(title: none, target: figure.where(kind: table))
  }
  draft-section(part: "Notation", notation(groups))
}

#if mode != "abstract" {
  chapter-break(two-sided: two-sided)
  set page(numbering: "1", header: running-header(two-sided: two-sided))
  counter(page).update(1)
  draft-section({
    if mode == "full" {
      for name in chapters {
        include "chapters/" + name + ".typ"
      }
    } else {
      counter(heading).update(selected-chapter.first())
      include "chapters/" + selected-chapter.last() + ".typ"
    }
  })

  heading(level: 1, numbering: none)[References]
  {
    set block(breakable: false)
    set par(spacing: 1.25em, first-line-indent: 0pt)
    // Avoid a second stop when the title already ends with a question mark.
    show regex("\\?\\."): [?]
    bibliography("bibliography/references.bib", title: none, style: "bibliography/" + citations + ".csl")
  }

  if mode == "full" {
    counter(heading).update(0)
    set heading(numbering: "A.1.1")
    show heading.where(level: 1): set heading(supplement: [Appendix])
    set figure(numbering: chapter-numbering.with("A.1"))
    set math.equation(numbering: chapter-numbering.with("(A.1)"))
    include "appendices/sample-mean.typ"
  }
}
