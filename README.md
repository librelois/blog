# Eloïs's Blog

Personal technical blog and public resume built with [Zola](https://www.getzola.org/) and deployed to GitHub Pages.

## Why Zola

Zola ships as a single static binary, builds fast, and handles Markdown, Sass, Atom feeds, sitemaps, and syntax highlighting out of the box without requiring a Node or Ruby runtime.

## Project Structure

- `zola.toml`: site configuration and metadata.
- `content/articles/`: published articles.
- `content/resume.md`: public resume page entry.
- `templates/`: Tera HTML templates.
- `sass/site.scss`: light/dark theme and print stylesheet.
- `static/theme-toggle.js`: client-side light/dark theme switcher.
- `static/images/`: portrait and theme toggle icons.
- `static/files/resume.pdf`: downloadable resume PDF (also regenerated automatically in CI).
- `scripts/generate-resume-pdf.sh`: headless Chrome script to print `/resume/` to PDF.
- `.github/workflows/pages.yml`: GitHub Actions workflow that regenerates the resume PDF, checks internal links, builds the site, and deploys to GitHub Pages.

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

## GitHub Pages Deployment

To enable deployment on GitHub:

1. Open the repository on GitHub and go to **Settings → Pages**.
2. Under **Build and deployment**, set **Source** to **GitHub Actions**.
3. Push to `main` (or trigger the **Deploy Zola site to GitHub Pages** workflow manually from the **Actions** tab).

During CI, the workflow reads the resolved `base_url` from `actions/configure-pages` and passes it to Zola (whether using `https://librelois.github.io/blog` or a custom domain configured in GitHub Pages settings).

## License

- **Code**: [MIT License](LICENSE).
- **Content** (unless otherwise stated): [Creative Commons Attribution-ShareAlike 4.0 International](LICENSE-CONTENT.md).

Copyright © Eloïs SANCHEZ 2026-present.
