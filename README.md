# Praxis Tammik website

Web site source code for 

- [https://psychotherapie-tammik.de/](https://psychotherapie-tammik.de/)

The Praxis Tammik web site is a Hugo-generated static site built with 
Markdown and CSS.

## Local development

Install Hugo and initialize the pinned [Quint theme](https://github.com/victoriadrake/hugo-theme-quint)
submodule after cloning:

```sh
git submodule update --init --recursive
```

Then run:

```sh
hugo server
```

Generate the static site with:

```sh
hugo
```

The generated site is written to `public/`, which is excluded from version
control. To check the contact links after building, run:

```sh
sh tests/check-contact-links.sh public
python3 tests/check-homepage.py public/index.html
```

The shared navigation and footer are in `layouts/partials/`; page text remains
in `content/`. Quint's CSS is extended by `static/css/custom.css`. Only its
layouts, stylesheet and fonts are published, not its demo images.
The mobile navigation uses `static/js/navigation.js`; without JavaScript,
the navigation remains visible.

The team page uses the `team-profile` shortcode to keep each portrait and
biography together; set `imageSide="right"` to place the portrait on the right
on desktop.

Headings use locally hosted Source Serif 4, the site name uses Oswald, and
body text uses Lato. All are available under the SIL Open Font License:
[Source Serif 4](static/fonts/OFL-SourceSerif4.txt),
[Oswald](static/fonts/OFL-Oswald.txt), and [Lato](static/fonts/OFL-Lato.txt).
No fonts are requested from Squarespace or a font CDN.

The home-page background is [Old oak in a buttercup meadow](https://commons.wikimedia.org/wiki/File:Old_oak_in_a_buttercup_meadow_-_geograph.org.uk_-_1880466.jpg)
by Pauline E, licensed under [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/).
The image has been converted to WebP; attribution also appears on the home page.

## Draft deployment

The `main` branch is deployed to [GitHub Pages](https://jeremytammik.github.io/praxistammik/)
with GitHub Actions. The deployment is an in-progress draft and updates on
each push to `main`.
