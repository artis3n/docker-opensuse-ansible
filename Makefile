#!/usr/bin/env make

.PHONY: install
install:
	if [ ! -f /usr/local/bin/goss ]; then curl -fsSL https://goss.rocks/install | sh; fi

.PHONY: lint
lint:
	pre-commit run -a
	cd tumbleweed && make lint

.PHONY: size
size: build
	cd tumbleweed && make size

.PHONY: test
test: build
	cd tumbleweed && make test

.PHONY: test-edit
test-edit: build
	cd tumbleweed && make test-edit

.PHONY: build
build:
	cd tumbleweed && make build
