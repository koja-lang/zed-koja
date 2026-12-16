# zed-koja

[![CI](https://github.com/koja-lang/zed-koja/actions/workflows/ci.yml/badge.svg)](https://github.com/koja-lang/zed-koja/actions/workflows/ci.yml)
[![GitHub Release](https://img.shields.io/github/v/release/koja-lang/zed-koja)](https://github.com/koja-lang/zed-koja/releases)
[![Last Updated](https://img.shields.io/github/last-commit/koja-lang/zed-koja.svg)](https://github.com/koja-lang/zed-koja/commits/main)

A [Zed](https://zed.dev) extension for the [Koja programming language](https://kojalang.org).

## Getting started

**1. Install Koja.** The extension looks up `koja-lsp` on your `$PATH`. The install script puts it there with the `koja` compiler:

```sh
curl -fsSL https://get.kojalang.org | sh
```

- For Homebrew or asdf, see the [installation guide](https://kojalang.org/install/). Every prebuilt install includes a `koja-lsp` that matches the compiler.
- If you build Koja from source, install the server from the [Koja workspace](https://github.com/koja-lang/koja):

  ```sh
  cargo install --path crates/koja-lsp
  ```

- To use a specific binary, set its path in your Zed settings:

  ```json
  {
    "lsp": {
      "koja-lsp": {
        "binary": { "path": "/absolute/path/to/koja-lsp" }
      }
    }
  }
  ```

**2. Install the extension.** The extension is not in the Zed extension registry yet, so install it locally. Clone this repository, open the Zed command palette, and run **`zed: install dev extension`** on the cloned folder. Zed compiles the extension to WASM and fetches the grammar from the pinned commit in `extension.toml`.

## Contributing

Repository layout:

- `extension.toml` is the extension manifest. It pins the tree-sitter grammar to a `tree-sitter-koja` commit so the grammar is not vendored here.
- `src/lib.rs` is the WASM entry point. It configures the `koja-lsp` language server.
- `languages/koja/` holds the Zed language configuration and tree-sitter queries (`highlights`, `indents`, `outline`, `injections`, `brackets`).

To reload local changes, run **`zed: install dev extension`** again. Git ignores the build outputs (`target/`, `grammars/`, `extension.wasm`).

### Updating the grammar

Update the `commit` under `[grammars.koja]` in `extension.toml` to the target [`tree-sitter-koja`](https://github.com/koja-lang/tree-sitter-koja) revision. Then refresh the highlights query from that revision:

```sh
./scripts/sync-highlights.sh
```

`languages/koja/highlights.scm` is a synced copy of [`tree-sitter-koja/queries/highlights.scm`](https://github.com/koja-lang/tree-sitter-koja/blob/main/queries/highlights.scm). Edit the grammar repository as the source of truth. This repository maintains the other query files (`indents`, `outline`, `injections`, `brackets`) for Zed.
