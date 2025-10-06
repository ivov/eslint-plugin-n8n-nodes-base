/**
 * ESLint config for the `lint-codebase` command.
 * This version directly loads the local plugin rules.
 *
 * @type {import('eslint').Linter.Config}
 */
const allRules = require("./dist/index"); // Load our built plugin

module.exports = {
	root: true,
	parser: "@typescript-eslint/parser",
	parserOptions: {
		ecmaVersion: "latest",
		sourceType: "module",
	},
	// We define our plugin inline, giving it the name 'n8n-nodes-base'
	plugins: ["n8n-nodes-base"],
	// We provide the rules object directly to the linter
	rules: {
		...allRules.configs.nodes.rules,
		...allRules.configs.credentials.rules,
	},
};
