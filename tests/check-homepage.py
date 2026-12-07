#!/usr/bin/env python3
import sys
from html.parser import HTMLParser
from pathlib import Path


class Homepage(HTMLParser):
    def __init__(self):
        super().__init__()
        self.headings = []
        self.hero_depth = 0
        self.hero_contact = False
        self.menu_button = None
        self.menu = None
        self.sections = []
        self.current_section = None

    def handle_starttag(self, tag, attributes):
        attrs = dict(attributes)
        classes = attrs.get("class", "").split()
        if tag in {"h1", "h2", "h3", "h4", "h5", "h6"}:
            self.headings.append(int(tag[1]))
        if tag == "section" and "home-hero" in classes:
            self.hero_depth = 1
        elif tag == "section" and self.hero_depth:
            self.hero_depth += 1
        if tag == "section":
            self.current_section = {"classes": classes, "images": [], "text": ""}
            self.sections.append(self.current_section)
        if tag == "img" and self.current_section is not None:
            self.current_section["images"].append(attrs)
        if self.hero_depth and tag == "a" and attrs.get("href") == "kontakt.html":
            self.hero_contact = True
        if tag == "button" and "site-navigation-toggle" in classes:
            self.menu_button = attrs
        if tag == "nav" and attrs.get("id") == "primary-navigation":
            self.menu = attrs

    def handle_endtag(self, tag):
        if tag == "section" and self.hero_depth:
            self.hero_depth -= 1
        if tag == "section":
            self.current_section = None

    def handle_data(self, data):
        if self.current_section is not None:
            self.current_section["text"] += data


page = Homepage()
page.feed(Path(sys.argv[1]).read_text(encoding="utf-8"))

if not page.headings or page.headings[0] != 1 or page.headings.count(1) != 1:
    sys.exit("Homepage must have exactly one H1 as its first heading")
if any(current > previous + 1 for previous, current in zip(page.headings, page.headings[1:])):
    sys.exit("Homepage heading hierarchy skips a level")
if not page.hero_contact:
    sys.exit("Homepage hero is missing its contact link")
photo_sections = [
    (index, section) for index, section in enumerate(page.sections)
    if "photo-text-section" in section["classes"]
]
expected_photos = [
    ("praxis.jpg", "Unsere therapeutische Arbeit"),
    ("img/matroschkas.webp", "Wann kann Psychotherapie hilfreich sein?"),
]
if (
    len(photo_sections) != len(expected_photos)
    or any(
        len(section["images"]) != 1
        or not section["images"][0].get("src", "").endswith(src)
        or not section["images"][0].get("alt")
        or heading not in section["text"]
        for (_, section), (src, heading) in zip(photo_sections, expected_photos)
    )
    or not any(
        "offers-section" in section["classes"]
        for section in page.sections[photo_sections[0][0] + 1:photo_sections[1][0]]
    )
):
    sys.exit("Homepage practice photos must each accompany text, with the offers section between them")
if (
    page.menu_button is None
    or page.menu is None
    or page.menu_button.get("aria-controls") != page.menu.get("id")
    or page.menu_button.get("aria-expanded") != "false"
    or "hidden" not in page.menu_button
    or "hidden" in page.menu
):
    sys.exit("Navigation must have a progressive-enhancement disclosure button")
