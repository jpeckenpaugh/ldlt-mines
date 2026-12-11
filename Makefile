# ldlt-mines — common commands.

SHELL := /bin/sh
CARGO ?= cargo

.PHONY: help check test test-release test-exhaustive lint fmt fmt-check clippy package clean

help:
	@printf '%s\n' \
	  'ldlt-mines targets:' \
	  '  make check           test + lint' \
	  '  make test            fast default tests' \
	  '  make test-release    optimized tests' \
	  '  make test-exhaustive release exhaustive suites' \
	  '  make lint            fmt check + clippy -D warnings' \
	  '  make fmt             format sources' \
	  '  make fmt-check       verify formatting' \
	  '  make clippy          clippy with warnings denied' \
	  '  make package         package list + verification' \
	  '  make clean           remove build artifacts'

check: test lint

test:
	$(CARGO) test

test-release:
	$(CARGO) test --release

test-exhaustive:
	$(CARGO) test --release -- --ignored

lint: fmt-check clippy

fmt:
	$(CARGO) fmt

fmt-check:
	$(CARGO) fmt --check

clippy:
	$(CARGO) clippy --all-targets -- -D warnings

package:
	$(CARGO) package --list
	$(CARGO) package

clean:
	$(CARGO) clean
