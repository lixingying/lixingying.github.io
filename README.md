# Xingying Li's website

Source for [www.xingyingli.com](https://www.xingyingli.com), built with Jekyll and the Academic Pages theme.

## Repository layout

- `_pages/`: the site's published pages.
- `_data/`, `_includes/`, `_layouts/`, and `_sass/`: theme configuration and presentation.
- `assets/` and `images/`: shared site assets.
- `Xingying_Li_CV.pdf`: the published CV download.
- `snake3D/`: a standalone game published at `/snake3D/`; keep its gameplay code independent from routine site maintenance.
- `_examples/`: archived upstream examples and generators. Jekyll excludes this directory, so its placeholder content is not published.

## Local development

Ruby 3.4 and Bundler are the supported local toolchain.

```bash
bundle install
bundle exec jekyll serve --livereload
```

Open <http://localhost:4000>. To run the same server in Docker instead:

```bash
docker compose up --build
```

## Checks

Build the production site with strict front-matter validation:

```bash
bundle exec jekyll build --strict_front_matter
```

The same build runs in GitHub Actions for pushes and pull requests. If the theme JavaScript sources change, rebuild the minified bundle separately:

```bash
npm install
npm run build:js
```

Commit `Gemfile.lock` and `package-lock.json` when those dependency commands create or update them.
