# Dotfiles

## tmux on macOS

Install tmux with `brew install tmux` if needed. From the repository root,
copy the config and its hardware status script into place.

```sh
mkdir -p "$HOME/.config/tmux/scripts"
install -m 0644 tmux/tmux.conf "$HOME/.config/tmux/tmux.conf"
install -m 0755 tmux/scripts/hw-status.sh "$HOME/.config/tmux/scripts/hw-status.sh"
```

Start a session with `tmux`. For a running server, reload with
`tmux source-file "$HOME/.config/tmux/tmux.conf"`.

The prefix is `Ctrl-a`. Press `Ctrl-a` twice to switch to the previous
window. The bottom bar shows CPU, RAM, disk usage, and the power source
(`AC` or `BAT`) with the battery charge when available.
