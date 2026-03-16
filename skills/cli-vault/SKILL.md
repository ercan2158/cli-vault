---
name: cli-vault
description: Manage the credential vault. List services, check API key status, load environment variables. Use when the user asks about credentials, API keys, secrets, or which services are configured.
user-invocable: false
---

# Credential Vault

This project uses a file-based credential vault for CLI tools and services.

## Vault location

The vault is at `~/.config/secrets/`. Each service has its own directory with a `credentials` file using simple `KEY=value` format.

## Available commands

```bash
# List all configured services
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --list

# Get all credentials for a service
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh <service>

# Get a specific key
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh <service> <KEY_NAME>

# Load all env vars for a service (eval-able)
eval $(bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --load <service>)

# Add a new service
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --add <service>

# Initialize vault from scratch
bash ${CLAUDE_PLUGIN_ROOT}/scripts/setup-vault.sh
```

## Structure

```
~/.config/secrets/
├── config.yaml            # Service registry
├── get-secret.sh          # Standalone helper (installed by setup)
├── <service>/credentials  # KEY=value per line
```

## Rules

- Never hardcode API keys in source code, CLAUDE.md, or shell history.
- Always use get-secret.sh to fetch credentials at runtime.
- Ask the user for key values. Never guess or fabricate credentials.
- Credentials files use plain `KEY=value` format, one per line. Lines starting with `#` are comments.
