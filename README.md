# Resume

Shanzid Shaiham's one-page resume, typeset with [Typst](https://typst.app).

- `resume.yaml` holds all content and links.
- `resume.typ` is the layout and typography template.
- `fonts/` bundles [IBM Plex Sans and IBM Plex Mono](https://github.com/IBM/plex) (SIL OFL 1.1, see `fonts/OFL.txt`) for reproducible builds.

## Build

```sh
./scripts/install-typst.sh   # once, if Typst isn't installed
make                         # dist/Shanzid-Shaiham-Resume.pdf
make png                     # dist/preview-1.png
make watch                   # rebuild on save
```

## CI

`.github/workflows/build.yml` compiles the PDF reproducibly on every push and pull request. On `main`, it publishes a content-addressed release (tagged by the PDF's short SHA-256) and deploys the PDF to GitHub Pages for inline browser viewing.
