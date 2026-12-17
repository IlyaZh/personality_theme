# Makefile for pulling updates from the parent template repository.

TEMPLATE_REMOTE ?= template
TEMPLATE_URL ?= https://github.com/IlyaZh/personality_theme.git
TEMPLATE_BRANCH ?= main
CURRENT_BRANCH := $(shell git rev-parse --abbrev-ref HEAD)

.PHONY: help setup-template fetch-template merge-template pull-template

help:
	@echo "Usage:"
	@echo "  make pull-template   # add template remote if needed, fetch and merge updates from template/main"
	@echo "  make setup-template # ensure $(TEMPLATE_REMOTE) remote exists and fetch it"
	@echo "  make fetch-template # fetch latest template branch"
	@echo "  make merge-template # merge $(TEMPLATE_REMOTE)/$(TEMPLATE_BRANCH) into current branch"

setup-template:
	@git remote get-url $(TEMPLATE_REMOTE) >/dev/null 2>&1 || { echo "Adding $(TEMPLATE_REMOTE) remote"; git remote add $(TEMPLATE_REMOTE) $(TEMPLATE_URL); }
	git fetch $(TEMPLATE_REMOTE)

fetch-template: setup-template
	git fetch $(TEMPLATE_REMOTE)

merge-template:
	@echo "Merging $(TEMPLATE_REMOTE)/$(TEMPLATE_BRANCH) into $(CURRENT_BRANCH)"
	git fetch $(TEMPLATE_REMOTE)
	git merge --no-ff --no-edit $(TEMPLATE_REMOTE)/$(TEMPLATE_BRANCH)

pull-template: setup-template fetch-template merge-template