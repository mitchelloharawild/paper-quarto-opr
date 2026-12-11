# quarto-opr demo

A demonstration paper for [quarto-opr](https://github.com/mitchelloharawild/quarto-opr),
open peer review for Quarto papers. The paper describes the extension and asks
readers to test it by reviewing the paper itself.

Read and review it at <https://mitchelloharawild.github.io/quarto-opr-demo/>.
Reviews are posted to this repository's
[Discussions](https://github.com/mitchelloharawild/quarto-opr-demo/discussions).

## Render locally

```sh
quarto preview --port 8080   # http://localhost:8080 is listed in .github/peer-review.json
```

`_extensions/opr` is a copy of the extension; update it with
`quarto add mitchelloharawild/quarto-opr`.

## Repository setup

- Public, with Discussions enabled (reviews use the default `General` category).
- The [Open Peer Review GitHub App](https://github.com/apps/open-peer-review) installed.
- GitHub Pages set to deploy from GitHub Actions (`.github/workflows/publish.yml`).
