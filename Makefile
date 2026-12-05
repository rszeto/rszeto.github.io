# Serve this site locally with live reload
.PHONY: serve
serve:
	docker run --rm \
		--volume "$$(pwd):/srv/jekyll" \
		--publish 4000:4000 \
		--publish 35729:35729 \
		jekyll/jekyll \
		jekyll serve --host 0.0.0.0 --livereload

# Build Docker image that builds bibliography
.PHONY: build-bib-image
build-bib-image:
	docker build -t bib-builder:local bib-builder

# Build bibliography stubs for website
.PHONY: build-bib
build-bib: build-bib-image
	docker run --rm -it -v $$(pwd)/_includes/pubs:/app/pubs bib-builder:local make all

# Clear bibliography stubs for website
.PHONY: clean-bib
clean-bib: build-bib-image
	docker run --rm -it -v $$(pwd)/_includes/pubs:/app/pubs bib-builder:local make clean
