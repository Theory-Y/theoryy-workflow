"""Render a briefing Markdown file to a themed PDF.

Markdown -> HTML (python-markdown) -> PDF (Playwright Chromium), styled by
references/pdf-theme.css. First run builds a private venv and downloads
Chromium; later runs reuse both. Needs only python3 (+ network once).

Usage: python3 render_pdf.py <briefing.md> [out.pdf]
"""

import html
import os
import re
import subprocess
import sys
import venv
from pathlib import Path

HERE = Path(__file__).resolve().parent
THEME = HERE.parent / "references" / "pdf-theme.css"
DEPS = ["markdown>=3.5", "playwright>=1.40"]


def cache_dir() -> Path:
    # Windows: not AppData. Microsoft Store Python redirects AppData writes to a
    # private folder, so the venv it creates there cannot be launched by path.
    if os.name == "nt":
        return Path.home() / ".cache" / "theoryy-workflow"
    return Path(os.environ.get("XDG_CACHE_HOME", Path.home() / ".cache")) / "theoryy-workflow"


def venv_dir() -> Path:
    return cache_dir() / "pdf-venv"


if os.name == "nt":  # Chromium also defaults to AppData; keep it beside the venv
    os.environ.setdefault("PLAYWRIGHT_BROWSERS_PATH", str(cache_dir() / "ms-playwright"))


def venv_python(root: Path) -> Path:
    return root / ("Scripts/python.exe" if os.name == "nt" else "bin/python")


def bootstrap() -> None:
    """Create venv + deps + Chromium, then re-exec this script inside it."""
    root = venv_dir()
    py = venv_python(root)
    ready = root / ".ready"  # written only after a full install
    if Path(sys.executable).resolve() == py.resolve() and ready.exists():
        sys.exit(f"ERROR: deps missing from {root}; delete it and retry.")
    if not ready.exists():
        print(f"· first run: building venv at {root}", file=sys.stderr)
        try:
            venv.create(root, with_pip=True, clear=True)
        except Exception as exc:  # e.g. Debian without python3-venv
            sys.exit(f"ERROR: cannot create venv ({exc}). Install python3-venv and retry.")
        subprocess.run([py, "-m", "pip", "install", "-q", "--disable-pip-version-check",
                        *DEPS], check=True)
        install_chromium(py)
        ready.touch()
    sys.exit(subprocess.run([py, __file__, *sys.argv[1:]]).returncode)


def install_chromium(py) -> None:
    subprocess.run([py, "-m", "playwright", "install", "chromium"], check=True,
                   stdout=subprocess.DEVNULL)


def build_html(md_text: str, title: str) -> str:
    import markdown

    body = markdown.markdown(md_text, extensions=["extra", "sane_lists"])
    body = re.sub(r"<h1\b", '<h1 class="title"', body, count=1)  # hero title style
    body = re.sub(r"(</h1>\s*)<p><em>(.*?)</em></p>", r'\1<p class="subtitle">\2</p>',
                  body, count=1, flags=re.DOTALL)
    return (
        '<!doctype html><html lang="en"><head><meta charset="utf-8">'
        f"<title>{html.escape(title)}</title>"
        f"<style>{THEME.read_text(encoding='utf-8')}</style>"
        f"</head><body>{body}</body></html>"
    )


def is_font(request) -> bool:
    return request.resource_type in ("stylesheet", "font")


def render(html_text: str, pdf_path: Path) -> None:
    from playwright.sync_api import TimeoutError as PlaywrightTimeout, sync_playwright

    with sync_playwright() as p:
        try:
            browser = p.chromium.launch()
        except Exception:  # browser cache cleared: fetch Chromium once, retry
            install_chromium(sys.executable)
            browser = p.chromium.launch()
        page = browser.new_page()
        failed = {}  # font URL -> reason; fallback fonts apply for each
        page.on("requestfailed", lambda r: failed.setdefault(r.url, r.failure or "failed")
                if is_font(r) else None)
        page.on("response", lambda r: failed.setdefault(r.url, f"HTTP {r.status}")
                if r.status >= 400 and is_font(r.request) else None)
        try:
            page.set_content(html_text, wait_until="networkidle", timeout=15000)
        except PlaywrightTimeout:
            failed.setdefault("theme fonts", "timed out after 15 s")
        for url, reason in failed.items():
            print(f"WARNING: fallback font used; {url} did not load ({reason})", file=sys.stderr)
        page.pdf(path=str(pdf_path), print_background=True,
                 prefer_css_page_size=True, display_header_footer=False)
        browser.close()


def main() -> None:
    if len(sys.argv) not in (2, 3):
        sys.exit(__doc__.strip().splitlines()[-1])
    try:
        import markdown  # noqa: F401
        import playwright  # noqa: F401
    except ImportError:
        bootstrap()
        return

    md_path = Path(sys.argv[1])
    pdf_path = Path(sys.argv[2]) if len(sys.argv) == 3 else md_path.with_suffix(".pdf")
    render(build_html(md_path.read_text(encoding="utf-8"), md_path.stem), pdf_path)
    print(pdf_path)


if __name__ == "__main__":
    main()
