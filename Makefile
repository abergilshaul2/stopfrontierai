# One entry point for humans, agents and CI. `make check` is the merge gate.
BLOOD_VERSION := 0.0.30
BLOOD ?= blood
SKILL_SRC := $(HOME)/.blood/toolchains/v$(BLOOD_VERSION)/share/skill

.PHONY: check test lint build verify dev skill clean

check: test lint build verify

test:
	cd site && $(BLOOD) test

lint:
	cd site && $(BLOOD) check && $(BLOOD) lint

build:
	cd site && $(BLOOD) run -- $(CURDIR)/dist

# Static checks on the build output, then a wrangler dry run of the real deploy config.
verify:
	sh scripts/verify-dist.sh dist
	npx wrangler deploy --dry-run --env=""
	npx wrangler deploy --dry-run --env preview

dev: build
	npx wrangler dev --env=""

# Links the pinned toolchain's Blood skill so Claude Code loads it in this repo.
skill:
	mkdir -p .claude/skills
	ln -sfn $(SKILL_SRC) .claude/skills/blood

clean:
	rm -rf dist
