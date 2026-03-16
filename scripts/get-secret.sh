#!/usr/bin/env bash
# Credential vault helper for AI agents and CLI tools
# Usage:
#   get-secret <service>              # print all key=value pairs
#   get-secret <service> <KEY_NAME>   # print just the value
#   get-secret --list                 # list available services
#   get-secret --load <service>       # output as export statements (eval-able)
#   get-secret --add <service>        # create a new service directory

set -euo pipefail
SECRETS_DIR="${CLI_VAULT_DIR:-$HOME/.config/secrets}"

if [[ "${1:-}" == "--list" ]]; then
  if [[ -f "$SECRETS_DIR/config.yaml" ]]; then
    yq '.services | keys | .[]' "$SECRETS_DIR/config.yaml" 2>/dev/null \
      || ls -1 "$SECRETS_DIR" | grep -v -E '^\.|config\.yaml|get-secret\.sh|setup-vault\.sh'
  else
    ls -1 "$SECRETS_DIR" 2>/dev/null | grep -v -E '^\.|config\.yaml|get-secret\.sh|setup-vault\.sh'
  fi
  exit 0
fi

if [[ "${1:-}" == "--load" ]]; then
  SERVICE="${2:?Usage: get-secret --load <service>}"
  FILE="$SECRETS_DIR/$SERVICE/credentials"
  [[ -f "$FILE" ]] || { echo "Unknown service: $SERVICE" >&2; exit 1; }
  grep -v '^#' "$FILE" | grep -v '^$' | sed 's/^/export /'
  exit 0
fi

if [[ "${1:-}" == "--add" ]]; then
  SERVICE="${2:?Usage: get-secret --add <service>}"
  DIR="$SECRETS_DIR/$SERVICE"
  if [[ -d "$DIR" ]]; then
    echo "Service '$SERVICE' already exists at $DIR" >&2
    exit 1
  fi
  mkdir -p "$DIR"
  touch "$DIR/credentials"
  chmod 600 "$DIR/credentials"
  echo "Created $DIR/credentials"
  echo "Add your keys in KEY=value format, one per line."
  echo "Then register in $SECRETS_DIR/config.yaml under services.$SERVICE"
  exit 0
fi

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  echo "Usage:"
  echo "  get-secret <service>              Print all key=value pairs"
  echo "  get-secret <service> <KEY_NAME>   Print just the value"
  echo "  get-secret --list                 List available services"
  echo "  get-secret --load <service>       Output as export statements"
  echo "  get-secret --add <service>        Create a new service"
  echo ""
  echo "Vault location: $SECRETS_DIR"
  exit 0
fi

SERVICE="${1:?Usage: get-secret <service> [KEY_NAME]}"
KEY="${2:-}"
FILE="$SECRETS_DIR/$SERVICE/credentials"

if [[ ! -f "$FILE" ]]; then
  echo "Unknown service: $SERVICE" >&2
  echo "Run: get-secret --list" >&2
  exit 1
fi

if [[ -z "$KEY" ]]; then
  cat "$FILE"
else
  grep "^${KEY}=" "$FILE" | cut -d= -f2-
fi
