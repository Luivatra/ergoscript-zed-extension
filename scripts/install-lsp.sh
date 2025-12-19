#!/bin/bash
# Install ErgoScript LSP Server

LSP_VERSION="0.1.0"
INSTALL_DIR="$HOME/.local/share/ergoscript-lsp"

mkdir -p "$INSTALL_DIR"

# Option 1: Download pre-built JAR (when available)
# curl -L "https://github.com/ergoplatform/ergoscript-compiler-lsp/releases/download/v${LSP_VERSION}/ergoscript-compiler-lsp.jar" \
#   -o "$INSTALL_DIR/ergoscript-compiler-lsp.jar"

# Option 2: Build from source
echo "Building LSP server from source..."
cd /tmp
git clone https://github.com/ergoplatform/ergoscript-compiler-lsp.git
cd ergoscript-compiler-lsp
sbt assembly
cp target/scala-2.13/ergoscript-compiler-lsp.jar "$INSTALL_DIR/"

echo "Installed to: $INSTALL_DIR/ergoscript-compiler-lsp.jar"
echo "Add to your shell config:"
echo "  export ERGOSCRIPT_LSP_PATH=\"$INSTALL_DIR/ergoscript-compiler-lsp.jar\""
