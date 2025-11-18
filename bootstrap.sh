#!/usr/bin/env bash
set -euo pipefail

echo "[Bootstrap] Installing prerequisites"
if command -v brew >/dev/null 2>&1; then
  brew bundle --file scripts/Brewfile || true
elif command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update
  sudo apt-get install -y git curl unzip jq
fi

echo "[Bootstrap] Installing Terraform"
if ! command -v terraform >/dev/null 2>&1; then
  curl -fsSL https://releases.hashicorp.com/terraform/1.9.5/terraform_1.9.5_linux_amd64.zip -o /tmp/terraform.zip
  unzip -o /tmp/terraform.zip -d /tmp
  sudo mv /tmp/terraform /usr/local/bin/terraform
fi

echo "[Bootstrap] Done"
