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

# Print the value of a key under [grammars.koja]. The top-level `repository`
# key names this extension, not the grammar.
grammar_value() {
  sed -n "/^\[grammars\.koja\]/,/^\[/s/^$1[[:space:]]*=[[:space:]]*\"\(.*\)\"/\1/p" "$manifest"
}

repository="$(grammar_value repository)"
commit="$(grammar_value commit)"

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
