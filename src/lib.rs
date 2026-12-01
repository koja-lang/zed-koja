//! Zed extension entry point for the Koja language.
//!
//! This crate configures two parts on top of the tree-sitter grammar.
//!   1. The `koja-lsp` language server, found on `$PATH` by default
//!      or overridden through per-language LSP settings in Zed.
//!   2. The `Koja` language registration that attaches the grammar
//!      queries to `.koja` files.

use zed_extension_api::{
    self as zed, settings::LspSettings, Command, LanguageServerId, Result, Worktree,
};

const LSP_NAME: &str = "koja-lsp";

pub struct KojaExtension;

impl zed::Extension for KojaExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        language_server_id: &LanguageServerId,
        worktree: &Worktree,
    ) -> Result<Command> {
        let binary = LspSettings::for_worktree(language_server_id.as_ref(), worktree)
            .ok()
            .and_then(|settings| settings.binary);

        let command = binary
            .as_ref()
            .and_then(|cmd| cmd.path.clone())
            .or_else(|| worktree.which(LSP_NAME))
            .ok_or_else(|| {
                format!(
                    "could not find `{LSP_NAME}` on $PATH. Install Koja with asdf \
                     (https://github.com/koja-lang/asdf-koja), which ships `{LSP_NAME}` \
                     with the compiler, or set `lsp.koja-lsp.binary.path` in your \
                     Zed settings."
                )
            })?;

        let args = binary
            .as_ref()
            .and_then(|cmd| cmd.arguments.clone())
            .unwrap_or_default();
        let env = binary
            .and_then(|cmd| cmd.env)
            .map(|env| env.into_iter().collect())
            .unwrap_or_default();

        Ok(Command { command, args, env })
    }
}

zed::register_extension!(KojaExtension);
