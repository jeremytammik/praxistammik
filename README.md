# Praxis Tammik website

This project rebuilds the Praxis Tammik website as a Hugo-generated static
site. The extracted Markdown pages are in `content/`; the downloaded and
original source HTML is retained in `squarespace/` and `original/`.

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
control. See [inventory.md](inventory.md) for the page list and remaining
migration work.

The shared navigation and footer are in `layouts/partials/`; page text remains
in `content/`. Quint's CSS is extended by `static/css/custom.css`. Only its
layouts, stylesheet and fonts are published, not its demo images.

The team page uses the `team-profile` shortcode to keep each portrait and
biography together; set `imageSide="right"` to place the portrait on the right
on desktop.

Headings use locally hosted Source Serif 4, the site name uses Oswald, and
body text uses Lato. All are available under the SIL Open Font License:
[Source Serif 4](static/fonts/OFL-SourceSerif4.txt),
[Oswald](static/fonts/OFL-Oswald.txt), and [Lato](static/fonts/OFL-Lato.txt).
No fonts are requested from Squarespace or a font CDN.

## Draft deployment

The `main` branch is deployed to [GitHub Pages](https://jeremytammik.github.io/praxistammik/)
with GitHub Actions. The deployment is an in-progress draft and updates on
each push to `main`.
