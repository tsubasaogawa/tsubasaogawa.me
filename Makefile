ifneq ($(shell command -v podman 2>/dev/null),)
	COMPOSE := podman-compose -f compose.yaml -f compose.podman.yaml
else
	COMPOSE := docker compose
endif

.PHONY: help image-build site-build up

help:
	@echo "Usage: make <target>"
	@echo ""
	@echo "Targets:"
	@echo "  image-build  Build the Jekyll container image"
	@echo "  site-build   Build the Jekyll site"
	@echo "  up           Serve the site locally at http://localhost:4000"

image-build:
	$(COMPOSE) build jekyll

site-build:
	$(COMPOSE) run --rm jekyll bundle exec jekyll build

up:
	$(COMPOSE) up jekyll-serve -d
