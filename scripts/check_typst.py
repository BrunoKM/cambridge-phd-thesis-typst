"""Compile the sample thesis and check its layouts, build modes and references.

Run with `uv run --no-project scripts/check_typst.py`.
Requires Typst >= 0.15 and Poppler's pdftotext/pdfinfo/pdffonts; no Python packages.
Builds are isolated in a temporary directory and do not replace the thesis PDF.
"""

from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unicodedata
from xml.etree import ElementTree


ROOT = Path(__file__).resolve().parents[1]
CHAPTERS = ("background", "estimation")


def run(*args):
    result = subprocess.run(args, cwd=ROOT, text=True, capture_output=True)
    if result.returncode or result.stderr.strip():
        raise AssertionError(f"{' '.join(args)}\n{result.stderr or result.stdout}")
    return result.stdout


def normalized(text):
    # Poppler preserves soft hyphens at line breaks and word joiners in outlines.
    text = re.sub(r"\u00ad\s*\n\s*", "", text)
    text = unicodedata.normalize("NFKC", text).replace("\u00ad", "").replace("\u2060", "")
    return re.sub(r"\s+", " ", text).strip()


def compile_pdf(directory, name, inputs=(), source="thesis.typ"):
    output = directory / f"{name}.pdf"
    flags = tuple(arg for value in inputs for arg in ("--input", value))
    run("typst", "compile", "--root", str(ROOT), "--ignore-system-fonts",
        "--font-path", str(ROOT / "fonts"), *flags, source, str(output))
    return output, run("pdftotext", "-layout", str(output), "-")


def require_text(text, *expected):
    plain = normalized(text)
    for phrase in expected:
        assert phrase in plain, f"Missing rendered text: {phrase}"


def page_starting_with(pages, heading):
    for page in pages:
        if page.lstrip().startswith(heading):
            return page
    raise AssertionError(f"Missing page headed {heading!r}")


def check_full(pdf, text, two_sided):
    check_opening(text)
    require_text(text, "Declaration", "Acknowledgements", "Abstract", "Notation",
                 "Chapter 1", "Chapter 2", "Appendix A", "Williams [2]", "Wasserman [1]",
                 "Fig. 2.1b", "Fig. 2.1c", "Table 2.1", "Equation (1.1)", "(A.1)")
    pages = text.split("\f")[:-1]
    openings = [
        (i, match[1]) for i, page in enumerate(pages, 1)
        if (match := re.search(r"(?m)^(Chapter \d+|Appendix [A-Z])\s*$", page))
    ]
    assert [title for _, title in openings] == ["Chapter 1", "Chapter 2", "Appendix A"], openings
    if two_sided:
        for i, title in openings:
            assert i % 2 == 1, f"{title} does not begin on a recto"
        # The sample abstract occupies one recto before the contents.
        abstract = page_starting_with(pages, "Abstract")
        assert not pages[pages.index(abstract) + 1].strip(), "Blank verso has a header or footer"
    else:
        assert all(page.strip() for page in pages), "Unexpected blank page in one-sided mode"
    contents = page_starting_with(pages, "Table of contents")
    require_text(contents, "1.1 Background", "1.2 Overview",
                 "2.1 Tables", "2.2 Figures", "A Supplementary material")
    figures = page_starting_with(pages, "List of figures")
    tables = page_starting_with(pages, "List of tables")
    require_text(figures, "Fig. 2.1 Three stages of the Sierpiński triangle .")
    assert "recursion depths" not in figures
    require_text(tables, "Table 2.1 Variance and standard error of the sample proportion")
    assert "0.1" not in figures + tables
    assert not any(page.lstrip().startswith("Index") for page in pages)
    info = run("pdfinfo", "-f", "1", "-l", str(len(pages)), str(pdf))
    sizes = re.findall(r"Page\s+\d+ size:\s+([\d.]+) x ([\d.]+)", info)
    assert len(sizes) == len(pages), "Missing PDF page dimensions"
    assert all(abs(w - 595.276) < 0.1 and abs(h - 841.89) < 0.1
               for w, h in (map(float, size) for size in sizes)), "Expected A4 portrait"
    panels = next(page for page in pages if "(a) First panel" in page)
    require_text(panels, "Figures", "(a) First panel", "(b) Second panel", "(c) Third panel",
                 "Fig. 2.1 Sierpiński triangles at recursion depths 1, 3 and 5")
    references = page_starting_with(pages, "References")
    assert re.findall(r"(?m)^\s*\[(\d+)\]", references) == ["1", "2"]
    require_text(references, "All of Statistics", "Probability with Martingales")
    appendix = page_starting_with(pages, "Appendix A")
    require_text(appendix, "Equation (1.2)", "Equation (1.3)", "(A.1)")
    notation = page_starting_with(pages, "Notation")
    require_text(notation, "Sets and measures", "Probability", "Lebesgue measure",
                 "Radon-Nikodym derivative", "Conditional expectation", "Convergence in distribution")
    fonts = run("pdffonts", str(pdf))
    require_text(fonts, "XCharter-Roman", "XCharter-Bold", "XCharter-Italic", "XCharter-Math")
    assert "Libertinus" not in fonts and "NewCM" not in fonts


def check_modes(directory, full_text):
    _, abstract = compile_pdf(directory, "abstract", ("mode=abstract",))
    check_opening(abstract)
    # Compare rendered text in the two builds, independent of the placeholder wording.
    abstract_page = page_starting_with(full_text.split("\f"), "Abstract")
    body = normalized(abstract_page).removeprefix("Abstract").strip()
    assert body, "Missing abstract text"
    require_text(abstract, "Declaration", body)
    assert "Chapter 1" not in abstract and "Table of contents" not in abstract
    for number, name in enumerate(CHAPTERS, 1):
        _, chapter = compile_pdf(directory, f"chapter-{number}", ("mode=chapter", f"chapter={number}"))
        _, named_chapter = compile_pdf(directory, name, ("mode=chapter", f"chapter={name}"))
        assert normalized(chapter) == normalized(named_chapter)
        require_text(chapter, f"Chapter {number}")
        assert "Declaration" not in chapter and "Table of contents" not in chapter
        assert all(f"Chapter {other}" not in chapter for other in range(1, len(CHAPTERS) + 1) if other != number)


def check_citations(directory):
    _, text = compile_pdf(directory, "author-date", ("citations=author-date",))
    require_text(text, "Williams (1991)", "Wasserman (2004)")
    references = page_starting_with(text.split("\f"), "References")
    require_text(references, "Larry Wasserman.", "David Williams.")
    assert "[1]" not in references
    _, fixture = compile_pdf(directory, "citations", source="tests/citations.typ")
    require_text(fixture, "(García et al., 2025a)", "(García et al., 2025b)",
                 "García et al. (2025a)", "(Reed and Lin, 2024)",
                 "(García et al., 2025a; García et al., 2025b)", "2025a, p. 7")
    publications, bibliography = fixture.split("Bibliography", 1)
    require_text(bibliography, "A second example. Translated by Ana Fernández.")
    assert [line.strip() for line in publications.strip().splitlines()[-3:]] == [
        "A first example", "Sample Journal, 2025", "Elena García, Morgan Reed and Camille Lin",
    ]


def check_opening(text):
    pages = [normalized(page) for page in text.split("\f")]
    require_text(pages[0], "This thesis is submitted for the degree of Doctor of Philosophy")
    assert "University of Cambridge" not in pages[0]
    assert pages[1].startswith("Preface Declaration")
    declaration = (ROOT / "front-matter/declaration.typ").read_text()
    wording = normalized(" ".join(line for line in declaration.splitlines() if not line.startswith("//")))
    require_text(pages[1], wording, "content generated by artificial intelligence",
                 "prescribed word limit for the relevant Degree Committee.",
                 "Describe any joint work and use of generative AI")
    abstract = next(i for i, page in enumerate(pages) if page.startswith("Abstract"))
    assert all(pages[:abstract]), "Blank page before the abstract"
    assert not any("Acknowledgements" in page or "dedicate this thesis" in page
                   for page in pages[:abstract])


def check_draft(directory, ordinary):
    assert "DRAFT" not in ordinary
    _, fixture = compile_pdf(directory, "word-count", ("draft=true", "word-limit=12345"),
                             source="tests/draft.typ")
    require_text(fixture, "Chapter 1 · 14 words", "Chapter 2 · 5 words", "Thesis · 19 / 12,345 words")
    _, draft = compile_pdf(directory, "draft", ("draft=true",))
    pages = draft.split("\f")
    assert len(pages) == len(ordinary.split("\f"))
    counts = {}
    totals = set()
    for page, original in zip(pages, ordinary.split("\f")):
        body, _, footer = page.partition("DRAFT")
        assert normalized(body) == normalized(original), "Draft mode changed the page contents"
        if footer:
            match = re.fullmatch(r"(Abstract|Notation|Chapter \d+) · ([\d,]+) words? "
                                 r"Thesis · ([\d,]+) / 65,000 words", normalized(footer))
            assert match, footer
            name, number, total = match.groups()
            count = int(number.replace(",", ""))
            assert counts.setdefault(name, count) == count
            totals.add(int(total.replace(",", "")))
    chapters = re.findall(r"(?m)^\s*(Chapter \d+)\s*$", ordinary)
    assert set(counts) == {"Abstract", "Notation", *chapters}
    assert totals == {sum(counts.values())}


    for mode, part in (("abstract", "Abstract"), ("chapter", "Chapter 2")):
        _, preview = compile_pdf(directory, "draft-" + mode, ("draft=true", "mode=" + mode))
        require_text(preview, f"DRAFT {part} · {counts[part]:,} words")
        assert "Thesis ·" not in preview


def check_rectos(directory):
    pdf, text = compile_pdf(directory, "layout", source="tests/layout.typ")
    bbox = run("pdftotext", "-f", "1", "-l", "1", "-bbox", str(pdf), "-")
    lines = [float(word.attrib["yMin"]) for word in ElementTree.fromstring(bbox).findall(".//{*}word")
             if word.text == "Baseline"]
    assert len(lines) == 3 and all(abs(b - a - 18) < 0.01 for a, b in zip(lines, lines[1:]))
    pages = text.split("\f")[:-1]
    openings = [i for i, page in enumerate(pages) if re.search(r"(?m)^Chapter \d+\s*$", page)]
    assert len(openings) == 2, "Missing fixture chapter"
    for i in openings:
        assert i > 0 and (i + 1) % 2 == 1, "Expected a recto after a blank verso"
        assert not pages[i - 1].strip(), "Blank verso has a header or footer"


def check_references(directory):
    pdf, text = compile_pdf(directory, "references", source="tests/references.typ")
    contents, figures, tables = text.split("\f")[:3]
    # Only top-level contents entries omit the dotted line to the page number.
    require_text(contents, "Figure list 2", "1 First 4", "2 Second 5", "A Supplementary material 7",
                 "2.1 A section .", "A.1 A subsection .")
    require_text(figures, "Fig. 1.1 First figure .")
    require_text(tables, "Table 2.1 Second table .")

    # Compare row spacing before and after the second chapter in this fixture.
    bounds = run("pdftotext", "-f", "1", "-l", "1", "-bbox", str(pdf), "-")
    y = {word.text: float(word.attrib["yMin"])
         for word in ElementTree.fromstring(bounds).findall(".//{*}word")}
    assert y["Second"] - y["First"] > y["section"] - y["Second"] + 1, "Missing chapter spacing"

    require_text(
        text,
        "Forward chapter: Chapter 2.", "Forward section: Section 2.1.",
        "Forward figure: Fig. 2.1.", "Forward equation: Equation (2.1).",
        "Forward appendix: Fig. A.1.", "Forward appendix heading: Appendix A.",
        "Forward appendix equation: Equation (A.1).", "Forward appendix table: Table A.1.",
        "Forward next appendix: Fig. B.1.", "Backward chapter: Chapter 1.",
        "Backward figure: Fig. 1.1.", "Backward equation: Equation (1.1).",
        "Custom supplement: Diagram 1.1.", "Bare figure number: 1.1.",
        "Float reference: Fig. 2.2.", "Custom numbering reference: Diagram I.",
        "After unnumbered reference: Fig. 2.3.", "Earlier panel: 2.1a.",
        "Earlier table: Table 2.1.", "Earlier listing: Listing 2.1.",
        "Earlier equation: Equation (2.1).", "Earlier float: Fig. 2.2.",
        "Appendix section: Section A.1.", "Figure page: page 5.",
        "Earlier appendix: Appendix A.", "Earlier appendix equation: Equation (A.1).",
        "Next appendix equation: Equation (B.1).", "Listing 1.1 First listing",
        "Listing 2.1 Second listing", "1First chapter footnote.", "1Second chapter footnote.",
    )
    pages = text.split("\f")[:-1]
    require_text(page_starting_with(pages, "Contents"),
                 "2.1 A section", "A.1 A subsection", "B Further material")
    require_text(page_starting_with(pages, "Figure list"),
                 "Fig. 1.1 First figure", "Fig. 2.1 Second figure", "Fig. 2.2 Floating figure",
                 "Fig. 2.3 After unnumbered figure", "Fig. A.1 Appendix figure",
                 "Fig. B.1 Next appendix figure")
    require_text(page_starting_with(pages, "Table list"),
                 "Table 2.1 Second table", "Table A.1 Appendix table")


def main():
    for command in ("typst", "pdftotext", "pdfinfo", "pdffonts"):
        assert shutil.which(command), f"Install {command} before running these checks"
    with tempfile.TemporaryDirectory(prefix="cambridge-thesis-check-") as temporary:
        directory = Path(temporary)
        pdf, text = compile_pdf(directory, "full")
        check_full(pdf, text, two_sided=True)
        check_modes(directory, text)
        check_draft(directory, text)
        for name, inputs, two_sided in (
            ("online", ("layout=online",), False),
            ("print-one-sided", ("two-sided=false",), False),
            ("online-two-sided", ("layout=online", "two-sided=true"), True),
        ):
            pdf, text = compile_pdf(directory, name, inputs)
            check_full(pdf, text, two_sided)
        check_rectos(directory)
        check_references(directory)
        check_citations(directory)
        _, helpers = compile_pdf(directory, "shorthands", source="tests/shorthands.typ")
        require_text(helpers, "Monospaced text: train.", "Drafting helpers are available.")
    print("Passed: four layouts, abstract and chapter builds, portable fonts, contents, "
          "citation styles, authoring helpers, draft counts, portrait pages, counters and cross-chapter/appendix references.")


if __name__ == "__main__":
    main()
