VERSION = $(shell jq .version -r manifest.json)
DESCR = $(shell jq .description -r manifest.json)

.PHONY: build
build: style.css index.html sidebar.html
	npx rollup -c

style.css: style.scss
	./node_modules/.bin/sass style.scss:style.css

index.html sidebar.html: template.html
	PAGETYPE=popup   envsubst < template.html > index.html
	PAGETYPE=sidebar envsubst < template.html > sidebar.html

.PHONY: clean
clean:
	-rm *.zip
	-rm *.css
	-rm -rf js
	-rm index.html sidebar.html

.PHONY: lint lint-fix
lint:
	npx oxlint --config oxlint.config.mjs ts

lint-fix:
	npx oxlint --config oxlint.config.mjs --fix ts

.PHONY: format format-check
format:
	npx oxfmt --config oxfmt.config.mjs --write ts

format-check:
	npx oxfmt --config oxfmt.config.mjs --check ts

.PHONY: fix
fix: lint-fix format

.PHONY: install
install:
	npm ci

.PHONY: ci
ci:
	$(MAKE) install
	$(MAKE) lint
	$(MAKE) format-check
	$(MAKE) release

.PHONY: sync
sync:
	jq --arg V "${VERSION}" --arg D "${DESCR}" '.version = $$V | .description = $$D' -r package.json > package.json.tmp
	mv package.json.tmp package.json

.PHONY: release
release: sync release-${VERSION}.zip

release-${VERSION}.zip: clean build
	zip -r release-${VERSION}.zip manifest.json *.html *.css *.png *.js js *.md
