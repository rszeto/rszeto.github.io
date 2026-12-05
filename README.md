# Ryan Szeto's Personal Website

This is a GitHub Pages website powered by Jekyll.

## Requirements

* Docker: [Installation instructions](https://docs.docker.com/engine/install/)

## Local development

The main workflows are defined in `Makefile`.

### Serve locally

The `serve` target launches the site locally via Jekyll. Live reload is enabled, so any changes to source files will be reflected immediately.

```shell
make serve
```

### Build bibliography

The bibliography is defined in `bib-builder/_pub/*.bib`; these serve as the source of truth for this site's academic references. To add a reference, update the corresponding `.bib` file.

The bibliography needs to be compiled into stubs that the website will consume. The image used to build these stubs is defined in `bib-builder/Dockerfile`. The targets used to build these stubs (inside the Docker container) is defined in `bib-builder/Makefile`. The stubs will then appear/update in `includes/pubs/`.

To compile the stubs, run this command from the project root:

```shell
make build-bib
```

If you need to clear out the stubs, run this command:

```shell
make clean-bib
```

If you update the bibliography, remember to re-compile the stubs and commit the stubs (in `includes/pubs`) to the repo.
