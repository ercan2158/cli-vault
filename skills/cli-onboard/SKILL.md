---
name: cli-onboard
description: Onboard a new CLI tool. Install it, configure API keys in the credential vault, and verify it works. Use when a skill or task requires a CLI that is not installed, when setting up a new tool, or when the user says "set up <tool>".
argument-hint: "[tool-name]"
---

# CLI Onboarding

When you need to use a CLI tool that may not be installed or configured, follow this procedure.

## 1. Check if installed

```bash
which $ARGUMENTS 2>/dev/null || echo "NOT_INSTALLED"
```

If installed, skip to step 4 (verify). If not, continue.

## 2. Install the CLI

Determine the best install method for the current OS. Prefer in this order:
1. `brew install <tool>` (macOS, Homebrew)
2. `apt install <tool>` or `dnf install <tool>` (Linux)
3. `npm i -g <package>` (Node CLI tools)
4. `pip install <package>` (Python CLI tools)
5. `cargo install <package>` (Rust CLI tools)
6. Direct binary download to `~/.local/bin/`

If unsure which package name to use, search first: `brew search <tool>` or check the tool's official install docs.

**Always confirm with the user before installing.**

## 3. Configure credentials

Check if the tool needs API keys or authentication:

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --list
```

If the tool needs credentials that don't exist yet:

### 3a. Create the service directory and credentials file

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh --add <service-name>
```

This creates the directory structure. Then write the credentials file at the vault location shown in the output, using this format:

```
KEY_NAME=value
ANOTHER_KEY=value
```

**Ask the user for the actual key values. Never guess or generate fake keys.**

### 3b. Register in config.yaml

Add an entry to the vault config:

```yaml
<service-name>:
  credentials: <service-name>/credentials
  env_vars: [KEY_NAME, ANOTHER_KEY]
```

### 3c. Verify the secret is accessible

```bash
bash ${CLAUDE_PLUGIN_ROOT}/scripts/get-secret.sh <service-name>
```

## 4. Verify the CLI works

Run the tool's version or help command to confirm it is functional:

```bash
$ARGUMENTS --version 2>/dev/null || $ARGUMENTS version 2>/dev/null || $ARGUMENTS help
```

If the tool needs auth, run a minimal authenticated command (e.g., `gh auth status`, `kubectl cluster-info`, `aws sts get-caller-identity`).

## 5. Report

Summarize what was done:
- Tool: name and version installed
- Install method: brew/npm/pip/etc.
- Credentials: which service was added (if any)
- Status: working / needs user action
