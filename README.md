## My Typst resume(s)

Source of truth is `JBonham_Resume.typ`, built against `template.typ`.

To build locally, install Typst (>= 0.13) and run:

```sh
typst compile JBonham_Resume.typ JBonham_Resume.pdf --font-path fonts/
```

`--font-path fonts/` supplies the Font Awesome faces used by the icons in the contact
row; the icons themselves come from the `@preview/fontawesome` package imported at the top
of the `.typ` file, which Typst downloads on first compile. Use `typst watch` instead of
`compile` for live rebuilds.

The PDF is not tracked — `.github/workflows/deploy.yml` compiles it on every push to `main`
and publishes it to GitHub Pages, which `jwillb.net/resume/JBonham_Resume.pdf` serves.
