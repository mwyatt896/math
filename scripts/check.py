"""Check the manuscript index, local Markdown links and executable examples."""
import difflib
from pathlib import Path
import re
import subprocess
import sys
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
INDEX = ROOT / "CONTENTS.md"


def check_links(page):
    """Check relative links and fragments to the simple headings used here."""
    for link in re.findall(r"\]\(([^)\s]+)\)", page.read_text(encoding="utf-8")):
        url = urlsplit(link)
        if url.scheme or url.netloc:
            continue
        dest = (page.parent / unquote(url.path)).resolve() if url.path else page
        if not dest.is_relative_to(ROOT) or not dest.exists():
            raise SystemExit(f"{page.name} has a broken link to {link}")
        if dest.is_dir():
            dest = dest / "README.md"
        if url.fragment and dest.suffix == ".md":
            titles = re.findall(r"^#+ (.+)$", dest.read_text(encoding="utf-8"), re.M)
            anchors = {re.sub(r"[^\w -]", "", t.lower()).replace(" ", "-") for t in titles}
            if unquote(url.fragment) not in anchors:
                raise SystemExit(f"{page.name} has an unknown heading in {link}")


def check_paper(paper):
    for name in ("README.md", "paper.pdf", "build/main.tex"):
        if not (paper / name).is_file():
            raise SystemExit(f"Missing {paper.name}/{name}")
    if str(paper.relative_to(ROOT) / "paper.pdf") not in INDEX.read_text(encoding="utf-8"):
        raise SystemExit(f"Missing {paper.name} from the manuscript map")
    if not (paper / "paper.pdf").read_bytes().startswith(b"%PDF-"):
        raise SystemExit(f"Invalid PDF for {paper.name}")
    code = paper / "code"
    if not code.exists():
        return
    output = []
    # A check.py driver imports and tests its sibling modules, including
    # command-line tools that otherwise require arguments.
    driver = code / "check.py"
    programs = [driver] if driver.is_file() else sorted(code.glob("*.py"))
    for program in programs:
        print("Running", program.relative_to(ROOT), flush=True)
        flags = ["-E", "-s", "-B"] if program == driver else ["-I"]
        result = subprocess.run([sys.executable, *flags, program.name], cwd=code,
                                stdout=subprocess.PIPE,
                                check=True, text=True, timeout=180)
        output.append(result.stdout)
    expected = (code / "expected.txt").read_text(encoding="utf-8")
    actual = "".join(output)
    if not actual or actual != expected:
        delta = difflib.unified_diff(expected.splitlines(True), actual.splitlines(True),
                                     fromfile="expected.txt", tofile="actual")
        raise SystemExit(f"Unexpected results for {paper.name}\n" + "".join(delta))
    print(actual, end="")


def main():
    if sys.version_info < (3, 10):
        raise SystemExit("Use Python 3.10 or later.")
    pages = [*ROOT.glob("*.md"), *ROOT.glob("preprints/*/*.md"),
             *ROOT.glob("notes/*/*.md"), *ROOT.glob("lean/*.md"), *ROOT.glob(".github/*.md")]
    for page in pages:
        check_links(page)
    papers = sorted(p for p in (ROOT / "preprints").iterdir() if p.is_dir())
    if not papers:
        raise SystemExit("Empty catalogue")
    for paper in papers:
        check_paper(paper)
    supplements = sorted(p.parent for p in (ROOT / "notes").glob("*/paper.pdf"))
    for supplement in supplements:
        check_paper(supplement)
    print(f"OK. Checked {len(papers)} manuscript directories, "
          f"{len(supplements)} supplements and {len(pages)} Markdown files.")


if __name__ == "__main__":
    main()
