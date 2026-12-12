# Open peer review for Quarto papers

A paper describing [quarto-opr](https://github.com/mitchelloharawild/quarto-opr),
open peer review for Quarto papers. The paper also serves as a demo of the
extension, and asks readers to test its review features by reviewing the
paper itself.

Read and review it at <https://mitchelloharawild.github.io/paper-quarto-opr/>.
Reviews are posted to this repository's
[Discussions](https://github.com/mitchelloharawild/paper-quarto-opr/discussions).

## Render locally

```sh
quarto preview --port 8080   # http://localhost:8080 is listed in .github/peer-review.json
```

`quarto render` makes both the HTML and the PDF, which is typeset with the
Typst that Quarto bundles. Both take their fonts and colours from
`_brand.yml`. The HTML adds `src/theme.scss`, with a sans body and light and
dark modes (`src/theme-dark.scss`) that follow the reader's system setting.
The PDF keeps the serif body and uses the title block and page style in
`src/typst/`. The PDF can't draw the
HTML mock-up figures, so it includes vector PDFs of them from `figures/`.
After changing a mock-up, update them (needs Node and Chrome):

```sh
quarto render --to html && node src/figures.mjs
```

In the HTML, `src/cite-formats.lua` adds BibTeX, BibLaTeX, CSL-JSON, CSL-YAML
and RIS versions of the paper's citation, made from the front matter, under the
appendix's formatted reference (with `src/cite-formats.js` and `.css`).

`_extensions/opr` is a copy of the extension; update it with
`quarto add mitchelloharawild/quarto-opr`.

## Repository setup

- Public, with Discussions enabled (reviews use the default `General` category).
- The [Open Peer Review GitHub App](https://github.com/apps/open-peer-review) installed.
- GitHub Pages set to deploy from GitHub Actions (`.github/workflows/publish.yml`).
