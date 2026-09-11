# Cambridge PhD thesis in Typst

This is a standalone, editable Typst sample Cambridge PhD thesis.

## Build

With [Typst 0.15 or later](https://github.com/typst/typst/releases), compile from the project root:

```sh
typst compile --font-path fonts thesis.typ
```

This creates `thesis.pdf` alongside `thesis.typ`. For live recompilation:

```sh
typst watch --font-path fonts thesis.typ
```

Only Typst is needed for the document build. Charter text and matching math use the XCharter and XCharter Math fonts included in `fonts/`; pass `--font-path fonts` when compiling or watching. DejaVu Sans Mono remains the font for code examples. Font sources and licences are documented in [fonts/readme.md](fonts/readme.md). The demo figures use [CeTZ 0.4.2](https://typst.app/universe/package/cetz/0.4.2/).

## Edit

| File | Purpose |
| --- | --- |
| `thesis.typ` | Document order, build modes, bibliography, and appendices |
| `thesis-info.typ` | Title, author, university, crest, degree, date, and optional supervisors |
| `template.typ` | Page layout, typography, headings, numbering, captions, and index helpers |
| `chapters/*.typ` | Chapters with descriptive names: `getting-started`, `figures-and-lists`, and `tables` |
| `appendices/*.typ` | The `latex-installation` and `class-installation` appendices |
| `front-matter/*.typ` | Abstract, acknowledgements, declaration, and dedication |
| `front-matter/notation.typ` | Mathematical notation for sets, measures, and probability |
| `figures/fractal.typ` | Reusable CeTZ Sierpiński triangle, with configurable width and recursion depth |
| `bibliography/references.bib` | Full bibliography database for this edition |
| `bibliography/apalike-numbered.csl` | Alphabetical bibliography with numbered citations, matching the source's configuration |

Figures, tables, equations, and footnotes reset at each chapter. The `index-entry`, `subfigure`, `subfigure-ref`, and `prose-cite` helpers in `template.typ` are demonstrated in the chapters. Short contents/caption titles are handled in the `outline.entry` rule; extend its label mapping when adding more short titles.

## Options

```sh
# A compact online edition with coloured links and no blank verso pages
typst compile --font-path fonts --input layout=online --input two-sided=false thesis.typ thesis-online.pdf

# Title, declaration, and standalone abstract
typst compile --font-path fonts --input mode=abstract thesis.typ abstract.pdf

# A single chapter with its own references, retaining the chapter number
typst compile --font-path fonts --input mode=chapter --input chapter=figures-and-lists thesis.typ figures-and-lists.pdf

# Pin the submission date, which otherwise uses the current month/year
typst compile --font-path fonts --input date="September 2026" thesis.typ

# Use a locally installed Times font, closer to the LaTeX times option
typst compile --font-path fonts --input font="Times New Roman" thesis.typ thesis-times.pdf
```

The corresponding CLI inputs are `mode=full|abstract|chapter`, `chapter` (a name from the chapter list, or its one-based position for compatibility), `layout=print|online`, `two-sided=true|false`, `date`, and `font`. Defaults are `full`, the last chapter (`tables`), `print`, `true`, the current month/year, and `XCharter`. Math uses `XCharter Math`.

The default layout uses A4 paper, 12 pt serif text, approximately 1.2-line spacing, mirrored print margins (30.625 mm inside, 25.625 mm outside, 37.125 mm top/bottom), chapters on rectos, Roman front-matter page numbers, and Arabic page numbers starting at Chapter 1. Title/front-matter and chapter opening pages suppress visible page numbers; intentional blank pages have no headers. The subplot example occupies one actual landscape PDF page.


For syntax, see Typst's [guide for LaTeX users](https://typst.app/docs/guides/for-latex-users/) and [reference](https://typst.app/docs/reference/).
