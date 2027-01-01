import { defineConfig } from "oxlint";

export default defineConfig({
	env: {
		browser: true,
		node: true,
		webextensions: true,
	},
	categories: {
		correctness: "error",
		suspicious: "error",
	},
	rules: {
		"no-underscore-dangle": "off",
		// Preserve in-place sorting and support the existing JavaScript target.
		"unicorn/no-array-sort": "off",
	},
});
