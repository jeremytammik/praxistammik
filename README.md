# Praxis Tammik website

Source code for the Praxis Tammik web site

- [https://jeremytammik.github.io/praxistammik/](https://jeremytammik.github.io/praxistammik/)

It is a Hugo-generated static site built with Markdown and CSS, 
intended to replace the official Squarespace-hosted web site

- [https://psychotherapie-tammik.de/](https://psychotherapie-tammik.de/)

## Site structure

The shared navigation and footer are in `layouts/partials/`; page text remains
in `content/`. The site imports the [Quint theme](https://github.com/victoriadrake/hugo-theme-quint);
its CSS is extended by `static/css/custom.css`.
The mobile navigation uses `static/js/navigation.js`; without JavaScript,
the navigation remains visible.

The team page uses the `team-profile` shortcode to keep each portrait and
biography together; set `imageSide="right"` to place the portrait on the right
on desktop.
The `photo-text-section` shortcode pairs practice photographs with related
text; `image` and `alt` specify the local image and its description, and
`portrait=true` limits the width of portrait-oriented images.

Headings use locally hosted Source Serif 4, the site name uses Oswald, and
body text uses Lato. All are available under the SIL Open Font License:
[Source Serif 4](static/fonts/OFL-SourceSerif4.txt),
[Oswald](static/fonts/OFL-Oswald.txt), and [Lato](static/fonts/OFL-Lato.txt).
No fonts are requested from Squarespace or a font CDN.

The home-page background is [Old oak in a buttercup meadow](https://commons.wikimedia.org/wiki/File:Old_oak_in_a_buttercup_meadow_-_geograph.org.uk_-_1880466.jpg)
by Pauline E, licensed under [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/).
The image has been converted to WebP; attribution also appears on the home page.

The practice and team photographs are hosted locally. The additional practice
photographs were retrieved from the original Squarespace site and resized as
WebP images for the site.
