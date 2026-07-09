# tsubasaogawa.me

`public/` is the GitHub Pages + Jekyll site.

## Local development

This repository now supports local Jekyll builds through local bundler, Docker Compose or a Dev Container.

### Local

```sh
bundle install

bundle exec jekyll build
bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling
```

### Docker Compose

Build the image:

```sh
docker compose build jekyll
```

Build the site:

```sh
docker compose run --rm jekyll bundle exec jekyll build
```

Serve the site locally:

```sh
docker compose up jekyll-serve
```

The site will be available at `http://localhost:4000`.

### Dev Container

Open the repository in a Dev Container, then run from `public/`:

```sh
cd public
bundle exec jekyll build
bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling
```
