# Cambridge PhD thesis in Typst

[Preview the sample thesis (PDF)](output/pdf/thesis.pdf) · [Edit the title page](thesis-info.typ) · [Change the chapter order](thesis.typ)

An editable Cambridge-style dissertation with a title page, front matter, a three-level table of contents, lists of figures and tables, notation, references and appendices. The sample includes a three-panel figure on a portrait page, a table and numbered equations.

## Build the sample

Install [Typst](https://github.com/typst/typst/releases) 0.15 or later. Run either command from the repository root. Both write `thesis.pdf` next to `thesis.typ`.

```sh
typst compile --font-path fonts thesis.typ
typst watch --font-path fonts thesis.typ
```

The [bundled fonts](fonts/readme.md) supply XCharter text and XCharter Math. The example figure uses [CeTZ 0.4.2](https://typst.app/universe/package/cetz/0.4.2/). Typst needs network access the first time it downloads a package.

## Start your own thesis

1. Edit [thesis-info.typ](thesis-info.typ) to set your full legal name, title, college, degree and date. The title also supplies the PDF title. An optional `pdf-title` field overrides it if you use formatted content on the cover.
2. Edit the [front matter](front-matter/). Replace the note at the foot of the [preface](front-matter/preface.typ) with your own disclosures. Preserve the required declaration. Check your department's current requirements for the declaration, word limits and layout.
3. Replace the examples in [chapters/](chapters/) and edit the `chapters` tuple at the top of [thesis.typ](thesis.typ). Use filenames without the `.typ` extension, in reading order. The sample uses `background` for Chapter 1 (Introduction) and `estimation` for Chapter 2 (Methods).
4. Add your sources to [bibliography/references.bib](bibliography/references.bib). Replace the [sample appendix](appendices/sample-mean.typ) or remove its include at the end of `thesis.typ`.
5. Adjust margins, typography, running headers and chapter openings in [template.typ](template.typ). For a local style change, add a show-set rule after `#show: thesis.with(...)` in `thesis.typ`.

Use ordinary Typst headings and labels in chapter files. The contents and cross-references update when you reorder chapters. In the table of contents, chapter titles and page numbers are bold, with extra space above each chapter. Dotted lines connect sections and subsections to their page numbers.

```typst
= Methods <chap:methods>

== Estimation <sec:estimation>

=== Sample mean

$ overline(x) = 1/n sum_(i=1)^n x_i $ <eq:mean>

We use @eq:mean throughout @sec:estimation.
```

Figure, table, listing, equation and footnote counters restart in each numbered chapter. Appendix labels use letters. See [the reference examples](tests/references.typ) for cross-chapter references, panels, custom numbering and multiple appendices.

The lists of figures and tables use each item’s `alt` text if available, or its caption otherwise. Use a short description that also works for screen readers. The [examples](chapters/estimation.typ) show both cases.

## Draft word counts

Keep a separate PDF open while writing. The footer updates after each successful compilation.

```sh
typst watch --font-path fonts --input draft=true thesis.typ thesis-draft.pdf
```

Replace `watch` with `compile` for one build. The footer shows the final count for the current chapter, abstract or notation section and the estimated thesis total. Standalone abstract and chapter previews show just the selected part. The total changes colour above the target. For a breakdown in the terminal, run

```sh
typst eval --font-path fonts --input draft=true --in thesis.typ --format yaml \
  '{ import "draft.typ": word-counts; word-counts() }'
```

The default target follows [Cambridge Engineering's 65,000-word limit](https://www.graduate.eng.cam.ac.uk/phd-thesis-submission-and-examination). Set `--input word-limit=80000` to use a different department's target. A change to this setting does not grant permission to exceed your limit.

- [The counter](draft.typ) includes the abstract, notation and chapters, including headings, citations, footnotes and image captions. It counts words and numbers in rendered text, keeping hyphenated words together within a text run.
- It skips running headers, footers, tables and their captions, diagram contents, other preliminary pages, the bibliography and appendices. The notation tables count as nomenclature.
- Treat this as a writing estimate. The counter skips superscripts and equations. Engineering gives no conversion for maths. Generated labels, text split by formatting, and material outside the counted sections can affect the result. Check the final count before signing the separate length declaration.

## Before submission

Use the [University checklist](https://www.cambridgestudents.cam.ac.uk/files/pgr_thesis_submission_checklist.pdf) and [submission instructions](https://www.cambridgestudents.cam.ac.uk/your-course/research-students-pgr/postgraduate-exam-information/writing-submitting-and-examination/phd/submit). The first pages are the title page, preface and abstract. If submitting approved additional materials, put their list immediately after the abstract, before the dedication and acknowledgements.

Keep the [prescribed declaration](front-matter/declaration.typ) intact. Complete the [preface](front-matter/preface.typ) with your contributions to joint work, the extent of generative AI use, any overlapping submissions and applicable ethics approval details. Identify collaborative and AI-generated material where it appears. Verify the approved title, full legal name, college and submission month. Finalise the acknowledgements before examination and submit the checklist and signed length declaration separately.

## Build options

```sh
# One-sided layout with coloured links
typst compile --font-path fonts --input layout=online thesis.typ online.pdf

# Choose print margins without blank versos
typst compile --font-path fonts --input two-sided=false thesis.typ single-sided.pdf

# Title page, preface and abstract
typst compile --font-path fonts --input mode=abstract thesis.typ abstract.pdf

# Chapter 2 with its original number and its own references
typst compile --font-path fonts --input mode=chapter --input chapter=estimation thesis.typ methods.pdf

# Author–date citations and a fixed submission date
typst compile --font-path fonts --input citations=author-date --input date="September 2026" thesis.typ author-date.pdf
```

| Input | Choices and defaults |
| --- | --- |
| `draft` | `false` (default) or `true` for word counts |
| `word-limit` | Positive integer, default `65000` |
| `mode` | `full` (default), `abstract` or `chapter` |
| `chapter` | A filename stem or one-based position. Defaults to the last chapter. |
| `layout` | `print` (default) or `online` |
| `two-sided` | `true` for print and `false` for online by default. Override either for a full build. Previews are one-sided. |
| `citations` | `numbered` (default) or `author-date` |
| `date` | Text for the submission date. Defaults to the current month and year. |
| `font` | Body font family. Defaults to `XCharter`. The math font stays `XCharter Math`. |

A standalone chapter can only resolve labels present in that build. Use the full build to check references to other chapters and appendices.

## Citations and optional helpers

Use `@williams1991` for a citation. For prose, import `prose-cite` from `../template.typ` in the chapter and write `#prose-cite(<williams1991>)`. This renders as “Williams [2]” in the full numbered sample and “Williams (1991)” with author–date citations. [The citation examples](tests/citations.typ) show page locators, year suffixes and full entries for a publication list.

[shorthands.typ](shorthands.typ) provides mathematical notation, colours, a compact fraction and [drafting](https://typst.app/universe/package/drafting/0.2.2/) helpers. Import only the names you use. The main sample builds without this module.

For plots, use `palette1`–`palette7` and `palette5-high-contrast`. The coral formerly called `palette4` is now `palette7`. The new `palette4` is purple.

```typst
#import "../shorthands.typ": argmin, btheta, loss, dataset

$ btheta^star = argmin_(btheta in RR^d) loss(btheta; dataset) $
```

## Check changes to the template

With [uv](https://docs.astral.sh/uv/), Typst and Poppler (`pdfinfo`, `pdffonts`, `pdftotext`) available, run the sample checks from the repository root.

```sh
uv run --no-project scripts/check_typst.py
```

The checks compile into a temporary directory with system fonts disabled. They verify the sample chapters, all four layout and side combinations, abstract and chapter previews, both citation styles, the contents and figure lists, references, counters, draft counts and the portrait layout. Update sample-specific expectations if you replace the examples.

The template uses the [MIT licence](LICENSE). The [font licences](fonts/readme.md) are included separately.
