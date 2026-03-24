# tmux-logger

A tmux plugin for logging pane output with **interactive filename prompts**. Fork of [tmux-logging](https://github.com/tmux-plugins/tmux-logging) with the addition of asking for a custom filename before saving.

## Features

- **Toggle continuous logging** — prompts for a filename when starting, stops immediately when toggling off
- **Screen capture** — save visible pane content with a custom filename
- **Save complete history** — dump entire scrollback buffer with a custom filename
- **Clear pane history**

All files are saved with `.log` extension to the configured log directory.

## Installation

### With TPM

Add to your `tmux.conf`:

```bash
set -g @plugin 'bihari123/tmux-logger'
```

Then press `prefix + I` to install.

### Manual

```bash
git clone https://github.com/bihari123/tmux-logger.git ~/.tmux/plugins/tmux-logger
```

Add to your `tmux.conf`:

```bash
run-shell ~/.tmux/plugins/tmux-logger/logger.tmux
```

## Key Bindings

| Shortcut | Action |
|---|---|
| `prefix + shift+p` | Toggle logging (prompts for filename when starting) |
| `prefix + alt+p` | Screen capture (prompts for filename) |
| `prefix + alt+shift+p` | Save complete scrollback (prompts for filename) |
| `prefix + alt+c` | Clear pane history |

## Configuration

```bash
# Custom log directory (default: $HOME)
set -g @logging-path "$HOME/.tmux/logs"
set -g @screen-capture-path "$HOME/.tmux/logs"
set -g @save-complete-history-path "$HOME/.tmux/logs"
```

## License

[MIT](LICENSE)
