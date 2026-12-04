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

## Draft deployment

The `main` branch is deployed to [GitHub Pages](https://jeremytammik.github.io/praxistammik/)
with GitHub Actions. The deployment is an in-progress draft and updates on
each push to `main`.
