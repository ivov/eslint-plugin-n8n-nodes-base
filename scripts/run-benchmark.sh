#!/bin/bash

# This script runs the ESLint benchmark against the stable testbed.
# It's designed to be called by a timing tool like `time` or `hyperfine`.

# Exit immediately if a command exits with a non-zero status.
set -e

# The directory where the test files are stored.
TARGET_DIR="scripts/downloads/packages/nodes-base"

# Ensure the target directory exists before running.
if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: Testbed not found at ${TARGET_DIR}."
  echo "Please run 'scripts/setup-benchmark-testbed.sh' first."
  exit 1
fi

# Run ESLint.
# We redirect stdout to /dev/null to hide the linting output and only see the timing results.
echo "Running ESLint benchmark... (output is hidden)"

./node_modules/eslint/bin/eslint.js \
  --no-eslintrc \
  --config .eslintrc.lc.js \
  --ext .ts \
  "${TARGET_DIR}" >/dev/null
