#!/bin/bash
# =============================================================================
# Ona environment bootstrap — runs non-interactively
# =============================================================================
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🔧 Bootstrapping environment..."

# === Package manager detection & install ===
install_packages() {
    local pkgs="vim python3 curl jq tree"
    if command -v apt-get &>/dev/null; then
        sudo apt-get update -qq
        sudo apt-get install -y -qq $pkgs python3-pip python3-venv 2>/dev/null
    elif command -v apk &>/dev/null; then
        sudo apk add --quiet $pkgs py3-pip 2>/dev/null
    elif command -v dnf &>/dev/null; then
        sudo dnf install -y -q $pkgs python3-pip 2>/dev/null
    elif command -v yum &>/dev/null; then
        sudo yum install -y -q $pkgs python3-pip 2>/dev/null
    fi
}
install_packages

# === Terraform ===
if ! command -v terraform &>/dev/null; then
    echo "Installing Terraform..."
    TF_VERSION="1.7.5"
    curl -fsSL "https://releases.hashicorp.com/terraform/${TF_VERSION}/terraform_${TF_VERSION}_linux_amd64.zip" -o /tmp/tf.zip
    cd /tmp && unzip -qo tf.zip && sudo mv terraform /usr/local/bin/ && rm tf.zip
    echo "✅ Terraform ${TF_VERSION}"
fi

# === Symlink dotfiles ===
mkdir -p "$HOME/.vim/undodir"

ln -sf "$DOTFILES_DIR/.vimrc" "$HOME/.vimrc"
ln -sf "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc_dotfiles"

# Source dotfiles bashrc from main bashrc (idempotent)
MARKER="# dotfiles-bootstrap"
if ! grep -q "$MARKER" "$HOME/.bashrc" 2>/dev/null; then
    echo -e "\n$MARKER\n[ -f \"\$HOME/.bashrc_dotfiles\" ] && source \"\$HOME/.bashrc_dotfiles\"" >> "$HOME/.bashrc"
fi

# === Set vim as default editor globally ===
git config --global core.editor vim

echo "✅ Environment ready"
