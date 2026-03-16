# cli-vault

A Claude Code plugin that installs CLI tools, manages API keys, and onboards new services. Works with any CLI tool your agent skills need.

## What it does

When you install a skill that needs a CLI tool (like kubectl, terraform, gh, or anything else), this plugin teaches Claude Code how to:

1. Check if the tool is installed
2. Install it (brew, npm, pip, cargo, or direct binary)
3. Set up API keys in a local credential vault
4. Verify everything works

It also gives you a `/vault` command to manage your credentials.

## Install

```
/plugin marketplace add ercan2158/cli-vault
```

Or clone and add locally:

```bash
git clone https://github.com/ercan2158/cli-vault.git
# Then in Claude Code:
/plugin add ./cli-vault
```

## Setup

Run `/vault setup` to initialize the credential vault at `~/.config/secrets/`. This is safe to run multiple times.

Or run the script directly:

```bash
bash ./scripts/setup-vault.sh
```

## Usage

### Onboard a new CLI tool

Say `/cli-onboard kubectl` or just mention that you need a tool and Claude will pick up the skill automatically.

Claude will:
- Install the CLI if missing
- Ask you for API keys if needed
- Store them securely in the vault
- Verify the tool works

### Manage credentials

```
/vault list              # Show configured services
/vault add github        # Add a new service
/vault check github      # Check a service's keys
/vault setup             # Initialize vault from scratch
```

### Use credentials in scripts

```bash
# Get all keys for a service
~/.config/secrets/get-secret.sh github

# Get a specific key
~/.config/secrets/get-secret.sh github GITHUB_TOKEN

# Load as environment variables
eval $(~/.config/secrets/get-secret.sh --load github)
```

## Vault structure

```
~/.config/secrets/
├── config.yaml            # Service registry with env_var mappings
├── get-secret.sh          # Standalone helper script
├── github/credentials     # KEY=value format
├── openai/credentials
└── ...
```

Credentials files use a simple format:

```
API_KEY=sk-abc123
ORG_ID=org-xyz
```

## Plugin structure

```
cli-vault/
├── .claude-plugin/
│   └── plugin.json
├── commands/
│   └── vault.md           # /vault command
├── skills/
│   ├── cli-onboard/
│   │   └── SKILL.md       # Auto-activates when a CLI is needed
│   └── cli-vault/
│       └── SKILL.md       # Background knowledge about the vault
└── scripts/
    ├── get-secret.sh       # Credential helper
    └── setup-vault.sh      # Vault initializer
```

## Works with ClawHub

If you use [ClawHub](https://clawhub.ai) to install agent skills, this plugin handles the CLI dependencies those skills need. Set `CLAWHUB_WORKDIR=~/.claude` to install ClawHub skills directly into Claude Code.

## License

MIT
