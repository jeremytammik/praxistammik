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

    def handle_starttag(self, tag, attributes):
        attrs = dict(attributes)
        classes = attrs.get("class", "").split()
        if tag in {"h1", "h2", "h3", "h4", "h5", "h6"}:
            self.headings.append(int(tag[1]))
        if tag == "section" and "home-hero" in classes:
            self.hero_depth = 1
        elif tag == "section" and self.hero_depth:
            self.hero_depth += 1
        if self.hero_depth and tag == "a" and attrs.get("href") == "kontakt.html":
            self.hero_contact = True
        if tag == "button" and "site-navigation-toggle" in classes:
            self.menu_button = attrs
        if tag == "nav" and attrs.get("id") == "primary-navigation":
            self.menu = attrs

    def handle_endtag(self, tag):
        if tag == "section" and self.hero_depth:
            self.hero_depth -= 1


page = Homepage()
page.feed(Path(sys.argv[1]).read_text(encoding="utf-8"))

if not page.headings or page.headings[0] != 1 or page.headings.count(1) != 1:
    sys.exit("Homepage must have exactly one H1 as its first heading")
if any(current > previous + 1 for previous, current in zip(page.headings, page.headings[1:])):
    sys.exit("Homepage heading hierarchy skips a level")
if not page.hero_contact:
    sys.exit("Homepage hero is missing its contact link")
if (
    page.menu_button is None
    or page.menu is None
    or page.menu_button.get("aria-controls") != page.menu.get("id")
    or page.menu_button.get("aria-expanded") != "false"
    or "hidden" not in page.menu_button
    or "hidden" in page.menu
):
    sys.exit("Navigation must have a progressive-enhancement disclosure button")
