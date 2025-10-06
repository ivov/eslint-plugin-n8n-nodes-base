#!/bin/bash

# This script prepares a stable testbed for performance benchmarking.
# It clones a specific, pinned version of the n8n repository.

set -e

DOWNLOAD_DIR="scripts/downloads"
N8N_REPO_URL="https://github.com/n8n-io/n8n.git"
N8N_VERSION_TAG="n8n@1.97.0"

echo "Setting up benchmark testbed for n8n version: ${N8N_VERSION_TAG}"

echo "Cleaning up old directory: ${DOWNLOAD_DIR}..."
rm -rf "${DOWNLOAD_DIR}"
mkdir -p "${DOWNLOAD_DIR}"

echo "Cloning repository..."
git clone --depth 1 --branch "${N8N_VERSION_TAG}" --filter=blob:none --sparse "${N8N_REPO_URL}" "${DOWNLOAD_DIR}"

echo "Configuring sparse-checkout to fetch only 'packages/nodes-base'..."
git -C "${DOWNLOAD_DIR}" sparse-checkout set packages/nodes-base

echo "✅ Testbed setup complete."
