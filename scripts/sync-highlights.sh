#!/usr/bin/env bash
# Refresh languages/koja/highlights.scm from the tree-sitter-koja
# repository at the commit pinned in extension.toml.
#
# The grammar repository is the source of truth for highlight queries.
# This repository maintains the other query files in languages/koja/.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
manifest="$repo_root/extension.toml"
dest="$repo_root/languages/koja/highlights.scm"

# Pull the pinned grammar repository and commit from [grammars.koja] in extension.toml.
repository="$(sed -n 's/^repository[[:space:]]*=[[:space:]]*"\(.*\)"/\1/p' "$manifest" | head -n1)"
commit="$(sed -n 's/^commit[[:space:]]*=[[:space:]]*"\(.*\)"/\1/p' "$manifest" | head -n1)"

if [[ -z "$repository" || -z "$commit" ]]; then
  echo "Failed to read grammar repository or commit from $manifest" >&2
  exit 1
fi

slug="${repository#https://github.com/}"
slug="${slug%.git}"
url="https://raw.githubusercontent.com/$slug/$commit/queries/highlights.scm"

echo "Fetching $url"
curl --fail --location --silent --show-error "$url" -o "$dest"
echo "Updated $dest"
