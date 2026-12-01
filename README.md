# Tabasco

![Node.js CI](https://github.com/donatj/tabasco/workflows/Node.js%20CI/badge.svg)

Tabasco is a spicy Chrome Extension to Manage Tabs!

## Tabasco will help you do the following with your tabs:

- Search Tabs
- Move Search Results to a New Window
- Merge All Windows
- Close Duplicate Tabs (by URL)
- View All Tabs of a Single Domain
- Close Groups of Tabs:
	- Entire Domains
	- Entire Search Results

## Examples Searches

By default the text of the tab title and URL will be searched.

Additionally you can:

- Find noisy tabs with: `is:audible`
- Find pinned tabs with: `is:pinned`
- Find tabs on a specific host with `host:example.com`

## Installation

Tabasco can be installed from the [Chrome Store](https://chrome.google.com/webstore/detail/tabasco/apnefdpgaignkblccanndkelkjabjgjh).

## Building

Install Node.js 24 and npm. Run `make install` and `make build`.
The build also requires `make` and `envsubst`.
Run `make release` to create a release ZIP file. This also requires `jq` and `zip`.
Run `make lint` and `make format-check` to check the source.
Run `make lint-fix` and `make format` to apply fixes.
