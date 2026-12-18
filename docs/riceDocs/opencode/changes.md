# OpenCode changes

Snapshot: **2026-11-06**. Installed version: `opencode 2.2.4` (Arch `extra`).

## 1. Installation

```sh
sudo pacman -S opencode
```

The binary is `/usr/bin/opencode` (a 252 MB self-contained executable). No
wrapper script, alias, or systemd unit was added for it. It is started in the
terminal, and it starts or discovers its background service automatically.

## 2. Files created or modified

| Path | Purpose |
|---|---|
| `~/.config/opencode/AGENTS.md` | Global instructions: rice docs + Neovim/Zed/vim-app keybinding parity |
| `~/.config/opencode/service.json` | Auto-generated service auth password (`0600`) |
| `~/.config/opencode/plugins/friction/index.ts` | The friction gate plugin |
| `~/.local/bin/opencode-friction` | POSIX-sh helper to show/rotate/toggle the gate |
| `~/.config/fish/functions/gate.fish` | Fish wrapper: `gate ...` → `opencode-friction ...` |
| `~/.local/state/opencode/friction/code` | Current one-time code (`0600`) |
| `~/.local/state/opencode/friction/off` | Existence disables the gate |
| `~/.local/state/opencode/friction/quiet` | Existence disables notifications |
| `~/.local/state/opencode/prompt-history.jsonl` | OpenCode's prompt history |
| `~/.local/state/opencode/model.json` | Last-used model state |
| `~/.local/share/opencode/opencode.db` | Sessions and persistent OpenCode data |
| `~/.local/share/opencode/log/opencode.log` | Main log (`role=cli` / `role=server`) |
| `~/.local/share/opencode/tool-output/` | Saved large tool outputs |
| `~/.local/share/opencode/shell/` | Shell snapshots |
| `~/.local/share/opencode/repos/` | Repository cache |

There is **no** `~/.config/opencode/opencode.json` and no custom agents,
commands, skills, providers, themes, or MCP servers. Custom instructions live in
`~/.config/opencode/AGENTS.md`; all other custom behaviour is in the friction
plugin and its helper.

## 2a. Global instructions (`AGENTS.md`)

OpenCode loads `~/.config/opencode/AGENTS.md` for every session. It tells the
agent to:

- update the rice documentation whenever a rice config file changes;
- keep Neovim and Zed keybindings in parity;
- ask how to preserve parity before editing a Neovim keybinding;
- check vim-like apps (Yazi, Helix, etc.) for parity and ask before changing
  them when a conflict exists;
- stop and ask when a key has conflicting meanings or an editor cannot
  represent the binding.

## 3. What the friction gate does

`plugins/friction/index.ts` hooks every `prompt` event:

1. Skips entirely if `OPENCODE_FRICTION=off` or the `off` file exists.
2. Skips child sessions (`session.parentID` is set), so subagents and the
   `task` tool are not blocked.
3. Reads the expected code from
   `~/.local/state/opencode/friction/code`. If missing or invalid, it rotates a
   new one (`recovered`).
4. Requires the prompt to start with the code, case-insensitive, followed by
   whitespace or end of input.
5. Removes the code (and surrounding whitespace) from the prompt, and shifts
   `@file` mention offsets so they still point at the right text.
6. Rejects empty prompts ("message is empty").
7. On success, rotates a new code (`unlocked`) and sends a notification.
8. On any unexpected internal error, it **fails open**: the prompt is allowed
   and the error is logged, so a bug cannot lock you out.

The code is single-use: every accepted prompt consumes it. A rejected prompt
does not consume it; the notification repeats the current code.

### Generators and alphabet

- Alphabet: `abcdefghjkmnpqrstuvwxyz23456789` — no `i`, `l`, `o`, `0`, `1`, to
  avoid visual ambiguity.
- Generation uses `crypto.randomBytes(32)` per chunk and rejects bytes `>= 248`
  so each character is uniformly likely (31 × 8 = 248).
- Length: **48 characters by default**. Override with
  `OPENCODE_FRICTION_LENGTH` (integer **32–64**). Invalid or out-of-range values
  fall back to 48 in both the plugin and the helper.

### Notification behaviour

- Sent with `notify-send -a opencode -t 600000`.
- Timeout is **10 minutes** (`NOTIFY_MS = 600_000` in the plugin). Previously it
  was 12 seconds, which made the code disappear before it could be read.
- Title: `opencode · new code`; body: the code plus the reason
  (`startup`, `unlocked`, `recovered`).
- A rejected prompt sends `opencode · locked` with the reason and the code.
- `quiet` file (or `gate quiet`) suppresses notifications without disabling the
  gate.

### Bypass and exemptions

| Control | Effect |
|---|---|
| `OPENCODE_FRICTION=off` (environment) | Plugin does nothing |
| `~/.local/state/opencode/friction/off` | Gate disabled |
| `~/.local/state/opencode/friction/quiet` | Gate on, notifications off |
| Child session (`parentID`) | Never gated |
| Plugin internal error | Fails open, prompt allowed |

## 4. Helper: `opencode-friction` / `gate`

`~/.local/bin/opencode-friction` is a POSIX-sh script. The fish function
`gate` calls it by absolute path, so no `PATH` change is required.

```sh
gate show      # print the current code (default)
gate rotate    # generate a new code now
gate off       # disable the gate
gate on        # re-enable the gate
gate quiet     # stop desktop notifications
gate loud      # resume desktop notifications
gate status    # gate state, notification state, current code
```

The helper writes the code with `umask 077` (file mode `0600`). Its generator now
uses the same 48-character default and the same `OPENCODE_FRICTION_LENGTH`
override as the plugin. **Before this change the helper still generated 16
characters**, which the 48-character plugin would have rejected; lengths are now
in sync.

## 5. Service authentication

OpenCode's background service uses a generated password stored at
`~/.config/opencode/service.json` (mode `0600`). The file contains a single
`password` field generated by OpenCode itself (32 random bytes, base64url, 43
characters). It was **not** changed as part of the friction work and is
intentionally not copied into this document. The TUI/client discovers it
automatically; do not pass it around in command lines.

## 6. Change log

| Date | Change |
|---|---|
| 2026-10-24 | `service.json` created by OpenCode (mode `0600`) |
| — | `friction` plugin added: 16-character single-use prompt gate |
| — | `opencode-friction` helper and fish `gate` wrapper added |
| 2026-11-06 | Gate length increased **16 → 48**, configurable 32–64 via `OPENCODE_FRICTION_LENGTH`; all hard-coded `16`s replaced by `LENGTH` |
| 2026-11-06 | Notification timeout increased **12 s → 10 min** (`NOTIFY_MS = 600_000`) |
| 2026-11-06 | Helper script synced to 48 characters and the same 32–64 override |
| 2026-11-07 | `AGENTS.md` added: rice documentation upkeep, Neovim/Zed parity, vim-like app parity, conflict questions |

## 7. Known quirks

- The plugin's fail-open path logs to stderr; check the OpenCode log if a prompt
  unexpectedly goes through without the code.
- A changed `OPENCODE_FRICTION_LENGTH` only takes effect when the plugin reloads;
  an existing code of a different length is treated as invalid and replaced on
  the next prompt (`recovered`).
- Because the code is single-use, opening several root sessions at once does not
  give each session its own code; they share the state file. The newest
  rotation wins.
- The code is a speed bump, not cryptographic access control. It lives in a
  world-readable-to-you state file, and the plugin can be bypassed with
  `OPENCODE_FRICTION=off`.
