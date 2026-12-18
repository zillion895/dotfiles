# Git and SSH

## Git

`~/.gitconfig` contains only the identity:

```ini
[user]
	email = zillion895@gmail.com
	name = zillion895
```

There are **no** global settings for:

- `core.editor` (falls back to the environment: `EDITOR=nvim`)
- pager, aliases, `pull.rebase`, `init.defaultBranch`
- commit signing (`commit.gpgsign`, `user.signingkey`)
- line-ending conversion (`core.autocrlf`)
- `core.excludesFile` / global ignore file

`git config --list --show-origin` therefore reports only those two keys. Project
repositories may add their own local config.

Because `EDITOR`/`VISUAL` are `nvim` (bashrc, `environment.d`, and Hyprland),
interactive Git commands open Neovim. `lazygit` is installed for a TUI workflow.

Useful checks:

```sh
git config --list --show-origin
git config --global --edit
```

## SSH

`~/.ssh/config`:

```sshconfig
host github.com
  Hostname github.com
  User git
  IdentityFile ~/.ssh/git-ssh
  IdentitiesOnly yes
  AddKeysToAgent yes
```

| File | Mode | Purpose |
|---|---|---|
| `~/.ssh/config` | `0600` | GitHub host config |
| `~/.ssh/git-ssh` | `0600` | ED25519 private key |
| `~/.ssh/git-ssh.pub` | `0644` | Public key |
| `~/.ssh/known_hosts` | `0600` | Known hosts |
| `~/.ssh/agent/` | `0700` | Agent-related state |

Public key fingerprint:

```
SHA256:XAz7IbTFY2MTWU2ayOd+o8W928z1wQzZ+fZHBFyYhhE  zillion895@gmail.com (ED25519)
```

The private key is not reproduced here. `IdentityFile` + `IdentitiesOnly yes`
means only `git-ssh` is offered to GitHub, even if the agent holds other keys.

### Agent

- User unit `ssh-agent.socket` is enabled and creates
  `$XDG_RUNTIME_DIR/ssh-agent.socket`.
- `~/.config/fish/config.fish` exports that path as `SSH_AUTH_SOCK` when the
  variable is empty.
- `AddKeysToAgent yes` adds the key on first use.

Test with:

```sh
ssh -T git@github.com
ssh-add -l
ssh-keygen -lf ~/.ssh/git-ssh.pub
```

## Notes

- No GPG/SSH commit signing is configured. If signing is added later, document
  the key and the `[user] signingkey` / `[commit] gpgsign` settings here.
- `~/.ssh/git-ssh` and `~/.ssh/config` are `0600`; keep it that way.
- The GitHub host alias is lowercase `host github.com`; OpenSSH accepts it, but
  `Host github.com` is the conventional spelling.
