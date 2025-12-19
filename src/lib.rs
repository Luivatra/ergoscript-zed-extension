use zed_extension_api as zed;

struct ErgoScriptExtension;

impl zed::Extension for ErgoScriptExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &zed::LanguageServerId,
        worktree: &zed::Worktree,
    ) -> zed::Result<zed::Command> {
        // Get HOME from shell environment
        let home_dir = worktree
            .shell_env()
            .iter()
            .find(|(key, _)| key == "HOME")
            .map(|(_, value)| value.clone())
            .or_else(|| std::env::var("HOME").ok())
            .unwrap_or_else(|| "/home/luivatra".to_string());

        // Check for environment variable first, then fall back to default location
        let jar_path = worktree
            .shell_env()
            .iter()
            .find(|(key, _)| key == "ERGOSCRIPT_LSP_PATH")
            .map(|(_, value)| value.clone())
            .unwrap_or_else(|| {
                format!(
                    "{}/.local/share/ergoscript-lsp/ergoscript-compiler-lsp.jar",
                    home_dir
                )
            });

        // Use full path to java executable
        let java_path = worktree
            .shell_env()
            .iter()
            .find(|(key, _)| key == "JAVA_HOME")
            .map(|(_, value)| format!("{}/bin/java", value))
            .unwrap_or_else(|| "/usr/bin/java".to_string());

        Ok(zed::Command {
            command: java_path,
            args: vec!["-jar".to_string(), jar_path, "lsp".to_string()],
            env: Default::default(),
        })
    }

    fn language_server_initialization_options(
        &mut self,
        _language_server_id: &zed::LanguageServerId,
        _worktree: &zed::Worktree,
    ) -> zed::Result<Option<zed::serde_json::Value>> {
        Ok(Some(zed::serde_json::json!({
            "enableDiagnostics": true,
            "enableCompletion": true,
            "enableHover": true
        })))
    }
}

zed::register_extension!(ErgoScriptExtension);
