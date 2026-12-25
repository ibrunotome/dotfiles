#!/bin/bash

set -e

if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  sudo -v
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$(/opt/homebrew/bin/brew shellenv)"

brew update

brew install --yes \
  antidote \
  awscli \
  bun \
  cloud-sql-proxy \
  composer \
  direnv \
  gh \
  go \
  hugo \
  kubectl \
  mole \
  oci-cli \
  php \
  rtk-ai/tap/rtk \
  starship \
  hashicorp/tap/terraform \
  uv \
  vite-plus \
  wget

brew install --yes --cask \
  anki \
  chatgpt \
  codex \
  dropbox \
  firefox \
  font-jetbrains-mono-nerd-font \
  google-chrome \
  gcloud-cli \
  orbstack \
  paw \
  sizzy \
  slack \
  spotify \
  tableplus \
  telegram \
  temurin \
  zed

mkdir -p ~/.config

cp .zshrc ~/.zshrc
cp .zsh_plugins.txt ~/.zsh_plugins.txt
cp -R .config/. ~/.config/

curl -fsSL https://laravel.com/install.sh | sh

terraform -install-autocomplete

echo "Done."
