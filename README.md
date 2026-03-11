# dev-setup

Personal development environment configs. Copy what you need to a new machine — no cloning required.

## What's included

| File | Target path | Description |
|------|-------------|-------------|
| `.tmux.conf` | `~/.tmux.conf` | tmux config — Ctrl+a prefix, vim keybindings, ocean theme, mouse support |
| `claude/statusline-command.sh` | `~/.claude/statusline-command.sh` | Custom status line for Claude Code |

## Quick setup on a new machine

Grab individual files with `curl`:

```bash
# tmux config
curl -o ~/.tmux.conf https://raw.githubusercontent.com/jpspf/dev-setup/main/.tmux.conf

# Claude Code status line
mkdir -p ~/.claude
curl -o ~/.claude/statusline-command.sh https://raw.githubusercontent.com/jpspf/dev-setup/main/claude/statusline-command.sh
```

## Notes

- `.tmux.conf` uses `pbcopy` (macOS). On Linux, replace with `xclip -selection clipboard` or `xsel --clipboard`.
- The Claude Code status line requires `jq` and `bc` to be installed.
