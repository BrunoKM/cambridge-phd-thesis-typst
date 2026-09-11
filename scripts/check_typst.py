"""Compile all supported modes and check document structure and cross-references.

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


ROOT = Path(__file__).resolve().parents[1]


def run(*args):
    result = subprocess.run(args, cwd=ROOT, text=True, capture_output=True, check=True)
    if result.stderr.strip():
        raise AssertionError(result.stderr)
    return result.stdout


def normalized(text):
    return re.sub(r"\s+", " ", unicodedata.normalize("NFKC", text)).strip()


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


def check_full(pdf, text):
    require_text(text, "Declaration", "Acknowledgements", "Abstract", "Notation",
                 "Chapter 1", "Chapter 2", "Chapter 3", "Appendix A", "Appendix B",
                 "LaTeX class file, 1", "Read [6], Ancey et al. [2]",
                 "Fig. 2.2b", "Fig. 2.2c", "Table 3.3", "(1.1)")
    pages = text.split("\f")[:-1]
    for number in (1, 2, 3):
        physical = next(i for i, page in enumerate(pages, 1) if re.match(rf"\s*Chapter {number}\b", page))
        assert physical % 2 == 1, f"Chapter {number} does not begin on a recto"
    contents = next(page for page in pages if page.lstrip().startswith("Table of contents"))
    require_text(contents, "2.1 Short title", "3.1.3 Third subsection")
    assert "Hidden section" not in contents
    assert "First subsub section" not in contents
    figures = next(page for page in pages if page.lstrip().startswith("List of figures"))
    tables = next(page for page in pages if page.lstrip().startswith("List of tables"))
    require_text(figures, "2.1 Sierpiński triangle", "2.2 Successive subdivisions of the Sierpiński triangle")
    require_text(tables, "3.1 A badly formatted table", "3.2 A nice looking table", "3.3 Even better")
    assert "0.1" not in figures + tables
    assert "recursive subdivisions" not in figures
    assert "\\em" not in text and "\\," not in text
    # Page 10 is the intentional blank verso after the abstract, without a header.
    assert not pages[9].strip(), "A blank verso has acquired a header or footer"
    assert sum(page.lstrip().startswith("Index") for page in pages) == 1
    info = run("pdfinfo", "-f", "1", "-l", str(len(pages)), str(pdf))
    sizes = re.findall(r"Page\s+\d+ size:\s+([\d.]+) x ([\d.]+)", info)
    assert sum(float(w) > float(h) for w, h in sizes) == 1, "The subplots must fit on one landscape page"
    landscape = next(page for page in pages if "(a) One subdivision" in page)
    require_text(landscape, "Subplots", "(b) Three subdivisions", "(c) Five subdivisions",
                 "Fig. 2.2 Successive subdivisions of the Sierpiński triangle")
    references = next(page for page in pages if page.lstrip().startswith("References"))
    assert re.findall(r"(?m)^\s*\[(\d+)\]", references) == [str(i) for i in range(1, 7)]
    assert "Department of Engineering" not in pages[0]
    assert all(name not in text.lower() for name in ("minion", "tom and jerry", "wall-e"))
    assert "Nomenclature" not in text and "Acronyms / Abbreviations" not in text
    notation = next(page for page in pages if page.lstrip().startswith("Notation"))
    require_text(notation, "Sets and measures", "Probability", "Lebesgue measure",
                 "Radon-Nikodym derivative", "Conditional expectation", "Convergence in distribution")
    fonts = run("pdffonts", str(pdf))
    require_text(fonts, "XCharter-Roman", "XCharter-Bold", "XCharter-Italic", "XCharter-Math")
    assert "Libertinus" not in fonts and "NewCM" not in fonts


def check_modes(directory):
    _, abstract = compile_pdf(directory, "abstract", ("mode=abstract",))
    require_text(abstract, "Declaration", "This is where you write your abstract")
    assert "Chapter 1" not in abstract and "Table of contents" not in abstract
    for number, name in enumerate(("getting-started", "figures-and-lists", "tables"), 1):
        _, chapter = compile_pdf(directory, f"chapter-{number}", ("mode=chapter", f"chapter={number}"))
        _, named_chapter = compile_pdf(directory, name, ("mode=chapter", f"chapter={name}"))
        assert normalized(chapter) == normalized(named_chapter)
        require_text(chapter, f"Chapter {number}")
        assert "Declaration" not in chapter and "Table of contents" not in chapter
        assert all(f"Chapter {other}" not in chapter for other in (1, 2, 3) if other != number)
    _, online = compile_pdf(directory, "online", ("layout=online", "two-sided=false"))
    assert all(page.strip() for page in online.split("\f")[:-1]), "Unexpected blank page in one-sided mode"


def check_references(directory):
    _, text = compile_pdf(directory, "references", source="tests/references.typ")
    require_text(text, "Forward figure: Fig. 2.1.", "Forward equation: Equation (2.1).",
                 "Forward appendix: Fig. A.1.", "Backward figure: Fig. 1.1.",
                 "Backward equation: Equation (1.1).", "Earlier panel: 2.1a.",
                 "Earlier table: Table 2.1.", "1.1 First figure", "2.1 Second figure", "A.1 Appendix figure")


def main():
    for command in ("typst", "pdftotext", "pdfinfo", "pdffonts"):
        assert shutil.which(command), f"Install {command} before running these checks"
    with tempfile.TemporaryDirectory(prefix="cued-typst-check-") as temporary:
        directory = Path(temporary)
        pdf, text = compile_pdf(directory, "full")
        check_full(pdf, text)
        check_modes(directory)
        check_references(directory)
    print("Passed: full thesis, all build modes, portable fonts, contents, bibliography, landscape, and cross-chapter/appendix references.")


if __name__ == "__main__":
    main()
