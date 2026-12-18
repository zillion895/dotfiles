# OpenCode

OpenCode is the coding agent installed on this machine (`opencode` 2.2.4 from the
Arch repositories). This folder documents every change made to it, because the
default install has been extended with a custom **friction gate**.

| Document | Contents |
|---|---|
| [`changes.md`](changes.md) | Full inventory of files, behaviour, toggles, and the change log |
| [`research-notes/`](research-notes/README.md) | Space for future OpenCode experiments and notes |

## At a glance

- OpenCode runs as a client plus a shared background service.
- A global config directory exists at `~/.config/opencode/`, but there is **no**
  `opencode.json` — no custom agents, commands, skills, providers, or MCP servers.
- The one custom plugin is `~/.config/opencode/plugins/friction/index.ts`.
- The plugin requires a fresh **48-character code** at the start of every prompt
  in a root session. The code is single-use.
- `~/.local/bin/opencode-friction` (wrapped by the fish function `gate`) reads,
  rotates, and toggles the gate.
- The service password lives in `~/.config/opencode/service.json`. It is not
  reproduced in these docs.

## Common commands

```sh
# Current code
cat ~/.local/state/opencode/friction/code
gate show

# Gate controls
gate status
gate rotate
gate off / gate on
gate quiet / gate loud

# OpenCode itself
opencode service status
opencode api get /api/info
opencode --version

# Logs
tail -f ~/.local/share/opencode/log/opencode.log
```

## Security model

| Asset | Mode | Notes |
|---|---|---|
| `~/.config/opencode/service.json` | `0600` | Service auth password |
| `~/.local/state/opencode/friction/code` | `0600` | Live one-time gate code |
| `~/.local/state/opencode/friction/` | `0700` | Gate state directory |
| `~/.ssh/git-ssh` | `0600` | Unrelated to OpenCode; listed for contrast |

The friction code is intentionally short-lived, not a password manager secret.
Do not commit it, paste it into prompts, or store it in shell history.
