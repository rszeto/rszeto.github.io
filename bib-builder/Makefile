PYTHON=python
SOURCE_DIR=_pub
TARGET_DIR=pubs

.PHONY: all
all: all-pubs all-preprints dissertation individual-pubs

.PHONY: check-source-files-exist
check-source-files-exist:
	@for f in \
		$(SOURCE_DIR)/pubs.bib \
		$(SOURCE_DIR)/preprints.bib \
		$(SOURCE_DIR)/dissertation.bib \
		$(SOURCE_DIR)/all-publications.tmpl \
		$(SOURCE_DIR)/one-publication.tmpl \
	; do \
		if [ ! -f "$$f" ]; then \
			echo "Source file \`$$f\` does not exist" >&2; exit 1; \
		fi; \
	done
	@echo "All source files in \`$(SOURCE_DIR)\` were found"

.PHONY: check-target-dir-exists
check-target-dir-exists:
	@if [ -d $(TARGET_DIR) ]; then echo "Target folder \`$(TARGET_DIR)\` exists"; else echo "Target folder \`$(TARGET_DIR)\` does not exist" && exit 1; fi

.PHONY: check-source-and-target-exist
check-source-and-target-exist: check-source-files-exist check-target-dir-exists

.PHONY: all-pubs
all-pubs: check-source-and-target-exist
	$(PYTHON) bibble/bibble.py $(SOURCE_DIR)/pubs.bib $(SOURCE_DIR)/all-publications.tmpl $(TARGET_DIR)/all-pubs.html

.PHONY: all-preprints
all-preprints: check-source-and-target-exist
	$(PYTHON) bibble/bibble.py $(SOURCE_DIR)/preprints.bib $(SOURCE_DIR)/all-publications.tmpl $(TARGET_DIR)/all-preprints.html

.PHONY: dissertation
dissertation: check-source-and-target-exist
	$(PYTHON) bibble/bibble.py $(SOURCE_DIR)/dissertation.bib $(SOURCE_DIR)/all-publications.tmpl $(TARGET_DIR)/dissertation.html

.PHONY: individual-pubs
individual-pubs: check-source-and-target-exist
	$(PYTHON) bibble/bibble.py $(SOURCE_DIR)/pubs.bib $(SOURCE_DIR)/one-publication.tmpl $(TARGET_DIR) --save_individual
	$(PYTHON) bibble/bibble.py $(SOURCE_DIR)/preprints.bib $(SOURCE_DIR)/one-publication.tmpl $(TARGET_DIR) --save_individual

.PHONY: clean
clean: check-target-dir-exists
	$(RM) -r $(TARGET_DIR)/*
