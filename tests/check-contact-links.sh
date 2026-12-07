#!/bin/sh
set -eu

site=${1:?Usage: sh tests/check-contact-links.sh SITE_DIRECTORY}

if ! grep -Eq 'href="?kontakt\.html"?>Kontakt (&|&amp;) Anfrage' "$site/adhs-diagnostik.html"; then
  echo "ADHS contact link does not lead to the contact page" >&2
  exit 1
fi

if ! grep -Eq 'href="?kontakt\.html"?>Kontakt (&|&amp;) Sprechzeit' "$site/gruppenpsychotherapie.html"; then
  echo "Group therapy contact link does not lead to the contact page" >&2
  exit 1
fi

if ! grep -Eq '<strong>Telefon:</strong>[[:space:]]*<a href="?tel:(\+|&#43;)492289085705"?>0228 9085705' "$site/kontakt.html"; then
  echo "Contact page phone link is not callable" >&2
  exit 1
fi

if grep -q '#ZgotmplZ' "$site"/*.html; then
  echo "A generated page contains a rejected link" >&2
  exit 1
fi

python3 - "$site" <<'PY'
import sys
from html.parser import HTMLParser
from pathlib import Path


class AddressLinks(HTMLParser):
    def __init__(self):
        super().__init__()
        self.current = None
        self.links = []
        self.in_footer = False

    def handle_starttag(self, tag, attrs):
        if tag == "footer":
            self.in_footer = True
        elif tag == "a":
            self.current = [dict(attrs).get("href"), "", 0, self.in_footer]
        elif tag == "br" and self.current is not None:
            self.current[1] += " "
            self.current[2] += 1

    def handle_data(self, data):
        if self.current is not None:
            self.current[1] += data

    def handle_endtag(self, tag):
        if tag == "a" and self.current is not None:
            self.links.append(self.current)
            self.current = None
        elif tag == "footer":
            self.in_footer = False


url = "https://www.google.com/maps/place/bruedergasse+2+d-53111+bonn+germany"
for page in Path(sys.argv[1]).glob("*.html"):
    parser = AddressLinks()
    parser.feed(page.read_text(encoding="utf-8"))
    links = [
        (href, breaks)
        for href, text, breaks, in_footer in parser.links
        if in_footer and " ".join(text.split()) == "Brüdergasse 2 · 53111 Bonn"
    ]
    if links != [(url, 0)]:
        sys.exit(f"{page.name}: footer address link is missing or incorrect: {links}")

for filename, expected_count, expected_breaks in (
    ("index.html", 1, 0),
    ("kontakt.html", 2, 1),
):
    parser = AddressLinks()
    parser.feed((Path(sys.argv[1]) / filename).read_text(encoding="utf-8"))
    links = [
        (href, breaks)
        for href, text, breaks, in_footer in parser.links
        if not in_footer and " ".join(text.split()) in {"Brüdergasse 2 · 53111 Bonn", "Brüdergasse 2 53111 Bonn"}
    ]
    if links != [(url, expected_breaks)] * expected_count:
        sys.exit(f"{filename}: address links are missing or incorrectly rendered: {links}")
PY
