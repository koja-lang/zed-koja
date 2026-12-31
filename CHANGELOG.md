# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.7.1] - 2026-12-31

### Added

- Highlighting for a `match` or `receive` arm that matches by type and discards the value, such as `_: Null -> "null"`.

### Changed

- Updated to tree-sitter-koja 0.7.1.

## [0.7.0] - 2026-12-27

### Added

- Highlighting, outline entries, bracket matching, and auto-indent for the `def` keyword, which declares a function in Koja 0.22.
- Bracket matching and auto-indent for a `rescue` handler, which closes with `end` in Koja 0.22.

### Changed

- **Breaking change.** Updated to tree-sitter-koja 0.7.0, which parses the Koja 0.22 forms of a closure (`fn x -> x + 1 end`), a function type (`(Int -> Int ! ParseError)`), and a `rescue` handler. The forms that Koja 0.22 removed, such as `fn name(...)` and `fn (Int) -> Int`, no longer parse.
- The outline shows a function as `def name`, and a private function as `priv def name`.

### Removed

- Highlighting for the `%=` operator, which is not Koja syntax.

## [0.6.2] - 2026-12-16

### Changed

- Updated to tree-sitter-koja 0.6.2.

### Fixed

- The ternary `?` and `:` highlight as operators.

## [0.6.1] - 2026-12-01

### Changed

- Updated to tree-sitter-koja 0.6.1.

### Fixed

- ALL_CAPS enum variants (`HTTP1_0`, `HTTP1_1`, `HTTP2`) highlight as constructors in declarations, expressions, and patterns.
- ALL_CAPS types (`struct URI`, `HTTP.Version`), declaration owners (`enum IO.Error`), static method receivers (`IO.puts`), and enum pattern qualifiers (`HTTP.Version.HTTP1_0`) highlight as types.
- Single-letter type parameters (`T`, `E`) highlight as type parameters and types. Bare and declared ALL_CAPS constants (`MAX_SIZE`, `const Duration.ZERO`) stay constants.

## [0.6.0] - 2026-09-21

### Added

- Highlighting, outline entries, bracket matching, and auto-indent for `test "description" ... end` blocks. The outline shows the description.
- Highlighting for `assert` and for the function name in an `alias` of a package function (`alias Test.require as req`).

### Changed

- Updated to tree-sitter-koja 0.6.0, which parses `test` blocks, `assert`, nested and qualified `const` and `protocol` declarations, function aliases, and nested or generic trait bounds.

### Removed

- Highlighting and bracket matching for `unless`, removed from the language in Koja 0.19.

## [0.5.0] - 2026-08-25

### Added

- Highlighting for named function references (`&name/arity`).

### Changed

- Updated to tree-sitter-koja 0.5.0, adding named function references and default parameter values on functions and protocol methods.

## [0.4.0] - 2026-08-09

### Added

- Highlighting, outline entries, and bracket matching for `builtin` declarations.

### Changed

- Updated to tree-sitter-koja 0.4.0, adding conformance headers on `struct` and `enum` declarations and the `builtin` declaration kind.

## [0.3.0] - 2026-08-03

### Added

- Highlighting for the error channel keywords `try`, `fail`, and `rescue` and the `!` separator in `! E` signatures.

### Changed

- Updated to tree-sitter-koja 0.3.0, adding anonymous tuples, nested type declarations, and error channel parsing.

## [0.2.0] - 2026-07-10

### Changed

- Updated to tree-sitter-koja 0.2.0, adding support for `priv` on `struct`, `enum`, `const`, `type`, and `protocol` declarations, leading `and`/`or` line continuations, and dotted nested-type names.

### Fixed

- Comments are now highlighted.
- The outline panel shows the `priv` modifier on private declarations.

## [0.1.0] - 2026-06-27

Initial release.

[0.7.1]: https://github.com/koja-lang/zed-koja/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/koja-lang/zed-koja/compare/v0.6.2...v0.7.0
[0.6.2]: https://github.com/koja-lang/zed-koja/compare/v0.6.1...v0.6.2
[0.6.1]: https://github.com/koja-lang/zed-koja/compare/v0.6.0...v0.6.1
[0.6.0]: https://github.com/koja-lang/zed-koja/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/koja-lang/zed-koja/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/koja-lang/zed-koja/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/koja-lang/zed-koja/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/koja-lang/zed-koja/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/koja-lang/zed-koja/releases/tag/v0.1.0
