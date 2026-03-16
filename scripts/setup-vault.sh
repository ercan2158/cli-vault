#!/usr/bin/env bash
# Initialize the credential vault structure
# Safe to run multiple times. Will not overwrite existing files.

set -euo pipefail
SECRETS_DIR="${CLI_VAULT_DIR:-$HOME/.config/secrets}"

echo "Setting up credential vault at $SECRETS_DIR"

mkdir -p "$SECRETS_DIR"

# Create config.yaml if it does not exist
if [[ ! -f "$SECRETS_DIR/config.yaml" ]]; then
  cat > "$SECRETS_DIR/config.yaml" << 'YAML'
services: {}
YAML
  echo "Created $SECRETS_DIR/config.yaml"
else
  echo "config.yaml already exists, skipping"
fi

# Copy get-secret.sh into the vault for standalone use
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [[ ! -f "$SECRETS_DIR/get-secret.sh" ]]; then
  cp "$SCRIPT_DIR/get-secret.sh" "$SECRETS_DIR/get-secret.sh"
  chmod +x "$SECRETS_DIR/get-secret.sh"
  echo "Installed get-secret.sh to $SECRETS_DIR/"
else
  echo "get-secret.sh already exists, skipping"
fi

echo ""
echo "Vault ready at $SECRETS_DIR"
echo ""
echo "Next steps:"
echo "  1. Add a service:  $SECRETS_DIR/get-secret.sh --add <service-name>"
echo "  2. Edit credentials: \$EDITOR $SECRETS_DIR/<service-name>/credentials"
echo "  3. Register in config.yaml if you want env_var mapping"
echo ""
echo "Tip: add this to your shell profile for quick access:"
echo "  alias get-secret='$SECRETS_DIR/get-secret.sh'"
