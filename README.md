# tsubasaogawa.me

`public/` is the GitHub Pages + Jekyll site.

## Local development

This repository now supports local Jekyll builds through local Bundler, Docker Compose, Podman Compose or a Dev Container.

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

Podman Compose accepts the same commands:

```sh
podman-compose -f compose.yaml -f compose.podman.yaml build jekyll
podman-compose -f compose.yaml -f compose.podman.yaml run --rm jekyll bundle exec jekyll build
podman-compose -f compose.yaml -f compose.podman.yaml up jekyll-serve
```

The Podman override uses `keep-id` so the `jekyll` user can update bind-mounted
files, and uses `slirp4netns` to avoid incompatible CNI networking in older
rootless Podman installations.

On older Podman installations, a CNI warning that a plugin does not support
config version `1.0.0` comes from the host's Podman/CNI package combination. It
does not come from this project. Remove any old generated Compose network with
`podman network rm <project>_default`; the Podman override will not recreate it.
Updating the host's Podman and CNI packages together is the permanent system
fix.

### Dev Container

Open the repository in a Dev Container, then run from `public/`:

```sh
cd public
bundle exec jekyll build
bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling
```
