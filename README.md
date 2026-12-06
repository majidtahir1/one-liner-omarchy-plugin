# One Line

An [Omarchy](https://omarchy.org/) shell plugin that rewrites the clipboard as a
single line, so a long command copied from a terminal pastes and runs as one
command.

![The One Line widget on the bar](preview.png)

Commands copied out of a terminal app (a coding agent's output, for example)
often arrive with line breaks and indentation where the terminal wrapped them.
Pasted into a shell, each line runs as a separate command. Click the widget, or
press a hotkey, and the clipboard is fixed in place.

## What it does

- Joins wrapped lines with a single space, dropping indentation and trailing
  spaces.
- Removes `\` line continuations along with their line breaks.
- Glues a long token (a URL, a path) back together without a space when it was
  cut at the terminal's right edge. This is judged from the line widths.
- Drops a leading `!` in front of a command (Claude Code's "run this in the
  prompt" prefix). History shortcuts such as `!!` and `!$` are left alone.
- Leaves text with a here-document (`<<EOF`) untouched, since it needs its line
  breaks. The widget turns red and the tooltip says why.
- Never adds a trailing newline, so the command pastes without running.

Separate commands on separate lines are joined too, so use it for one wrapped
command, not a multi-command script.

## Requirements

- Omarchy with the Omarchy shell (plugin `schemaVersion` 1)
- `wl-clipboard` (`wl-paste`, `wl-copy`)
- `python3`

All three ship with Omarchy.

## Install

```bash
omarchy plugin add https://github.com/majidtahir1/one-liner-omarchy-plugin.git --enable
```

## Use

Copy the command, click the widget on the bar, paste. The icon shows a check
mark for a moment when the clipboard was rewritten.

### Hotkey (optional)

The plugin does not bind any key. To add one, put this in
`~/.config/hypr/bindings.lua` (pick any free key):

```lua
o.bind("SUPER + P", "Clipboard to one line", os.getenv("HOME") .. "/.config/omarchy/plugins/io.github.majidtahir1.one-line/bin/one-line --notify")
```

With `--notify`, a short desktop notification reports the result.

## Remove

```bash
omarchy plugin remove io.github.majidtahir1.one-line
```

If you added the hotkey, delete that line from `~/.config/hypr/bindings.lua`.

## Privacy

The clipboard is read and rewritten locally. Nothing is sent anywhere, and the
plugin runs only when you click it or press the hotkey.

## License

MIT
