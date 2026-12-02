#!/usr/bin/env python3
"""Rewrite Quartz <object type="image/svg+xml"> embeds to <img>.

Quartz v5 OFM emits SVG wikilinks as <object>. Chromium paints those with
an opaque white backdrop, and filter: invert(1) turns that backdrop into
a solid black rectangle. <img> keeps the SVG's transparent background
through the invert filter, so figures blend into the page.

`npx quartz build` now runs this step itself (see
quartz/processors/rewriteSvgEmbeds.ts). This script is the same rewrite
for a public/ folder built without that hook, and it writes public/_headers
so HTML is not cached for long on Cloudflare Pages.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

OBJECT = re.compile(
    r"<object\s+([^>]*?)\s*(?:/>|>(\s*)</object>)",
    re.IGNORECASE,
)
ATTR = re.compile(
    r'([\w:-]+)(?:\s*=\s*(?:"([^"]*)"|\'([^\']*)\'|([^\s"\'=<>`]+)))?'
)

HEADERS = """# HTML pages, including pretty URLs that have no .html suffix.
# Keep documents short-lived so a new deploy is visible immediately.
/*
  X-Content-Type-Options: nosniff
  Cache-Control: public, max-age=0, must-revalidate
"""


def parse_attrs(raw: str) -> list[tuple[str, str | None]]:
    return [(m.group(1), m.group(2) or m.group(3) or m.group(4)) for m in ATTR.finditer(raw)]


def svg_src(attrs: list[tuple[str, str | None]]) -> str | None:
    amap = {n.lower(): (v or "") for n, v in attrs}
    typ, data = amap.get("type", ""), amap.get("data", "")
    if typ.lower() == "image/svg+xml" or re.search(r"\.svg(?:[?#].*)?$", data, re.I):
        return data
    return None


def to_img(src: str, attrs: list[tuple[str, str | None]]) -> str:
    parts = [f'src="{src}"']
    has_alt = has_class = False
    for name, value in attrs:
        lname = name.lower()
        if lname in {"data", "type"}:
            continue
        if lname == "aria-label":
            parts.append(f'alt="{value or ""}"')
            has_alt = True
            continue
        if lname == "class":
            classes = set((value or "").split())
            classes.add("inkfig")
            parts.append(f'class="{" ".join(classes)}"')
            has_class = True
            continue
        if lname == "alt":
            has_alt = True
        if value is None:
            parts.append(name)
        else:
            parts.append(f'{name}="{value}"')
    if not has_alt:
        parts.append('alt=""')
    if not has_class:
        parts.append('class="inkfig"')
    return "<img " + " ".join(parts) + ">"


def rewrite(html: str) -> tuple[str, int]:
    count = 0

    def sub(match: re.Match[str]) -> str:
        nonlocal count
        attrs = parse_attrs(match.group(1))
        src = svg_src(attrs)
        if src is None:
            return match.group(0)
        count += 1
        return to_img(src, attrs)

    return OBJECT.sub(sub, html), count


def write_headers(root: Path) -> None:
    (root / "_headers").write_text(HEADERS)


def main(root: Path) -> None:
    total_files = total_tags = 0
    for path in root.rglob("*.html"):
        text = path.read_text()
        updated, n = rewrite(text)
        if n:
            path.write_text(updated)
            total_files += 1
            total_tags += n
    write_headers(root)
    print(f"rewrote {total_tags} SVG object embeds in {total_files} HTML files under {root}")


if __name__ == "__main__":
    main(Path(sys.argv[1] if len(sys.argv) > 1 else "public"))
