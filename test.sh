#!/usr/bin/env bash

set -euo pipefail

current_script_path=${BASH_SOURCE[0]}
plugin_dir=$(dirname "$current_script_path")

# Test list-all
echo "Testing list-all..."
versions=$("$plugin_dir/bin/list-all")
echo "Available versions: $versions"

# Test that we can find version 0.5.1
if echo "$versions" | grep -q "0.5.1"; then
  echo "✓ Found version 0.5.1"
else
  echo "✗ Version 0.5.1 not found"
  exit 1
fi

echo "✓ All tests passed!"