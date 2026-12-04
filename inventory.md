# Praxis Tammik — Website Inventory

## Project objective

Reconstruct the existing Squarespace website as a
Hugo-generated static website.

The Markdown files in `content/` are the extracted
content reference. Original HTML files are preserved
in `original/`.

## Pages

| File | Purpose |
|---|---|
| `index.md` | Homepage: psychotherapy practice overview and services |
| `psychotherapie-bonn.md` | Psychotherapy, behavioural therapy, treatment process and costs |
| `adhs-diagnostik.md` | ADHD diagnostics for adults |
| `gruppenpsychotherapie.md` | Group psychotherapy and planned group offerings |
| `traumatherapie-emdr-bonn.md` | Trauma therapy and EMDR |
| `team.md` | Practice team, qualifications and professional biographies |
| `kontakt.md` | Contact information and directions |

## Page relationships

The homepage introduces the practice and links to
the principal service pages.

The service pages provide further information about:

- Psychotherapy
- ADHD diagnostics
- Group psychotherapy
- Trauma therapy and EMDR

The team page introduces the therapists.

The contact page provides contact and access information.

## Source material

| Location | Contents |
|---|---|
| `squarespace/` | Original downloaded Squarespace HTML files |
| `content/` | Markdown conversion of the website pages |
| `content/headings-overview.txt` | Extracted heading and list overview |
| `assets/images/` | Local website images |
| `assets/fonts/` | Local font files |
| `assets/icons/` | Icons and graphics |

## Technical architecture

- Hugo static site generator
- Markdown content in `content/`
- Hugo templates in `layouts/`
- CSS3 and vanilla JavaScript
- No frontend framework
- Responsive desktop and mobile layouts
- Static hosting
- GitHub as source control

## Migration principles

1. Preserve existing content.
2. Preserve existing page URLs where possible.
3. Reproduce the original visual design.
4. Keep assets locally where licensing permits.
5. Avoid unnecessary external dependencies.
6. Maintain semantic and accessible HTML.
7. Validate links, images and responsive layouts.

## Outstanding tasks

- [ ] Extract and catalogue all images.
- [ ] Identify and extract fonts.
- [ ] Document original colour palette and typography.
- [ ] Reconstruct shared header and navigation.
- [ ] Reconstruct shared footer.
- [ ] Implement individual pages.
- [ ] Compare desktop and mobile layouts.
- [ ] Validate SEO metadata.
- [ ] Test all internal links.
- [ ] Configure GitHub deployment.
