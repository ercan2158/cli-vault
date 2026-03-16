---
name: vault
description: Manage the credential vault. List, add, or check API keys and services.
argument-hint: "[list|add|check] [service-name]"
disable-model-invocation: true
---

Manage the credential vault using the helper script.

Based on the argument:

**No argument or "list"**: List all configured services.
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --list
```

**"add <service>"**: Create a new service and guide the user through adding credentials.
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --add $1
```
Then ask the user what keys this service needs and help them write the credentials file.

**"check <service>"**: Show the credentials for a service (keys only, mask values if they look sensitive).
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh $1
```

**"setup"**: Initialize the vault from scratch.
```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/setup-vault.sh
```
