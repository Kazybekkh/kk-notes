#!/usr/bin/env python3
"""Rewrite Quartz <object type="image/svg+xml"> embeds to <img>.

Quartz v5 OFM emits SVG wikilinks as <object>. Chromium paints those with
an opaque white backdrop, and filter: invert(1) turns that backdrop into
a solid black rectangle. <img> keeps the SVG's transparent background
through the invert filter, so figures blend into the page.
Run this after `npx quartz build` and before deploy.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

OBJECT = re.compile(
    r'<object\s+data="([^"]+\.svg)"\s+type="image/svg\+xml"([^>]*)></object>',
    re.IGNORECASE,
)


def attrs_to_keep(extra: str) -> str:
    parts = []
    for m in re.finditer(r'([\w:-]+)(?:="([^"]*)")?', extra):
        name, value = m.group(1), m.group(2)
        lname = name.lower()
        if lname in {"data", "type"}:
            continue
        if lname == "aria-label":
            parts.append(f'alt="{value or ""}"')
            continue
        if value is None:
            parts.append(name)
        else:
            parts.append(f'{name}="{value}"')
    if not any(p.startswith("alt=") for p in parts):
        parts.append('alt=""')
    parts.append('class="inkfig"')
    return " ".join(parts)


def rewrite(html: str) -> tuple[str, int]:
    count = 0

    def sub(match: re.Match[str]) -> str:
        nonlocal count
        count += 1
        src, extra = match.group(1), match.group(2)
        return f'<img src="{src}" {attrs_to_keep(extra)}>'

    return OBJECT.sub(sub, html), count


def main(root: Path) -> None:
    total_files = total_tags = 0
    for path in root.rglob("*.html"):
        text = path.read_text()
        updated, n = rewrite(text)
        if n:
            path.write_text(updated)
            total_files += 1
            total_tags += n
    print(f"rewrote {total_tags} SVG object embeds in {total_files} HTML files under {root}")


if __name__ == "__main__":
    main(Path(sys.argv[1] if len(sys.argv) > 1 else "public"))
