#!/usr/bin/env bash

set -euo pipefail

echo "Initializing development environment..."

# Check required tools
for cmd in git python3; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Missing dependency: $cmd"
        exit 1
    fi
done

# Install pre-commit
if ! command -v pre-commit >/dev/null 2>&1; then
    python3 -m pip install --user pre-commit
fi

# Install Git hooks
pre-commit install

# Run initial checks
pre-commit run --all-files

echo "Environment successfully initialized."
