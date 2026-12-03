# Eloïs's Blog

Personal technical blog and public resume built with [Zola](https://www.getzola.org/) and published at [librelois.github.io/blog](https://librelois.github.io/blog/).

## Why Zola

Zola ships as a single static binary, builds fast, and handles Markdown, Sass, Atom feeds, sitemaps, and syntax highlighting out of the box without requiring a Node or Ruby runtime.

## Local Development

Install [Zola](https://www.getzola.org/documentation/getting-started/installation/) (`v0.22.1` or compatible), then start the dev server:

```sh
zola serve
```

The site is served at `http://127.0.0.1:1111`.

To check links and build the static site:

```sh
zola check --skip-external-links
zola build
```

To regenerate the downloadable resume PDF while `zola serve` is running:

```sh
scripts/generate-resume-pdf.sh 1111
```

You can also pass a full URL and custom output path:

```sh
scripts/generate-resume-pdf.sh http://127.0.0.1:1111/resume/ static/files/resume.pdf
```

## License

- **Code**: [MIT License](LICENSE).
- **Content** (unless otherwise stated): [Creative Commons Attribution-ShareAlike 4.0 International](LICENSE-CONTENT.md).

Copyright © Eloïs SANCHEZ 2026-present.
