#!/usr/bin/env bash

DOTFILES_DIR="$HOME/dotfiles"
TARGET="$HOME/.jskim.bashrc"
SOURCE="$DOTFILES_DIR/.jskim.bashrc"
BASHRC="$HOME/.bashrc"

echo "🚀 Setting up dotfiles using symlink"

# 1. 기존 ~/.jskim.bashrc 백업 (있으면)
if [ -f "$TARGET" ] || [ -L "$TARGET" ]; then
    mv "$TARGET" "$TARGET.backup.$(date +%s)"
    echo "🔒 Existing .jskim.bashrc backed up"
fi

# 2. symlink 생성
ln -sf "$SOURCE" "$TARGET"
echo "🔗 Symlink created: $TARGET → $SOURCE"

# 3. ~/.bashrc에 source 줄 추가 (중복 방지)
if ! grep -q '.jskim.bashrc' "$BASHRC"; then
    echo '[ -f "$HOME/.jskim.bashrc" ] && . "$HOME/.jskim.bashrc"' >> "$BASHRC"
    echo "📌 Added source command to ~/.bashrc"
else
    echo "ℹ ~/.bashrc already sources .jskim.bashrc"
fi

echo "✨ Installation complete."
echo "👉 Run:  source ~/.bashrc"
