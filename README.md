# ErgoScript for Zed

Syntax highlighting and Language Server Protocol (LSP) support for 
[ErgoScript](https://ergoplatform.org), the smart contract language 
for the Ergo blockchain.

## Features

- 🎨 Syntax highlighting for ErgoScript (.es files)
- ✅ Real-time error diagnostics
- 💡 Code completion for keywords, types, and built-ins
- 📖 Hover information for types and documentation
- 🔍 Bracket matching and auto-indentation

## Installation

### From Zed Extensions

1. Open Zed
2. Go to Extensions (Cmd+Shift+X / Ctrl+Shift+X)
3. Search for "ErgoScript"
4. Click Install

### LSP Server Setup

For full LSP functionality, install the ErgoScript LSP server:

```bash
# Requires Java 11+ and SBT
git clone https://github.com/ergoplatform/ergoscript-compiler-lsp.git
cd ergoscript-compiler-lsp
sbt assembly

# Copy JAR to standard location
mkdir -p ~/.local/share/ergoscript-lsp
cp target/scala-2.13/ergoscript-compiler-lsp.jar ~/.local/share/ergoscript-lsp/
```

Or set a custom path:
```bash
export ERGOSCRIPT_LSP_PATH="/path/to/ergoscript-compiler-lsp.jar"
```

## File Associations

The extension associates with:
- `.es`
- `.ergo`
- `.ergoscript`

## ErgoScript Resources

- [ErgoScript Language Specification](https://github.com/ergoplatform/sigmastate-interpreter/blob/develop/docs/LangSpec.md)
- [ErgoScript by Example](https://github.com/ergoplatform/ergoscript-by-example)
- [Ergo Platform Documentation](https://docs.ergoplatform.com/)

## License

MIT License
