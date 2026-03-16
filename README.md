# zsh-shift-select

Editor-like shift+arrow text selection for zsh command line.

![demo](https://raw.githubusercontent.com/YOUR_USERNAME/zsh-shift-select/main/demo.gif)

## Features

- `Shift+Left/Right` — Select text character by character
- `Cmd+Shift+Left/Right` — Select to line start/end
- `Cmd+C` — Copy selection to system clipboard
- `Backspace/Delete` — Delete selected text
- Arrow keys after selection — Cancel selection and jump to correct position (left→start, right→end)
- Auto-deselect on any other key press
- Compatible with zsh-autosuggestions

## Installation

### 1. Install the plugin

<details>
<summary><b>Oh My Zsh</b></summary>

```bash
git clone https://github.com/YOUR_USERNAME/zsh-shift-select ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-shift-select
```

Add to `~/.zshrc`:

```bash
plugins=(... zsh-shift-select)
```

</details>

<details>
<summary><b>Zinit</b></summary>

```bash
zinit light YOUR_USERNAME/zsh-shift-select
```

</details>

<details>
<summary><b>Antigen</b></summary>

```bash
antigen bundle YOUR_USERNAME/zsh-shift-select
```

</details>

<details>
<summary><b>Zplug</b></summary>

```bash
zplug "YOUR_USERNAME/zsh-shift-select"
```

</details>

<details>
<summary><b>Manual</b></summary>

```bash
git clone https://github.com/YOUR_USERNAME/zsh-shift-select ~/.zsh-shift-select
echo 'source ~/.zsh-shift-select/zsh-shift-select.plugin.zsh' >> ~/.zshrc
```

</details>

### 2. Configure your terminal

This plugin requires the terminal to send specific CSI escape sequences for shift+arrow keys.

#### Ghostty

Add to `~/.config/ghostty/config`:

```
keybind = shift+arrow_left=csi:1;2D
keybind = shift+arrow_right=csi:1;2C
keybind = cmd+shift+arrow_left=csi:1;2H
keybind = cmd+shift+arrow_right=csi:1;2F
keybind = cmd+c=csi:67;9~
```

Or run the install script:

```bash
bash ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-shift-select/install-ghostty.sh
```

#### iTerm2

Go to **Preferences → Profiles → Keys** and add:

| Key | Action | Value |
|-----|--------|-------|
| `Shift+Left` | Send Escape Sequence | `[1;2D` |
| `Shift+Right` | Send Escape Sequence | `[1;2C` |
| `Cmd+Shift+Left` | Send Escape Sequence | `[1;2H` |
| `Cmd+Shift+Right` | Send Escape Sequence | `[1;2F` |
| `Cmd+C` | Send Escape Sequence | `[67;9~` |

> Enable **Copy on select** in Preferences → General → Selection to keep mouse copy working.

### 3. Restart your terminal

## How It Works

The plugin uses zsh's built-in `REGION_ACTIVE` and `set-mark-command` to manage text selection. The terminal sends CSI escape sequences for shift+arrow keys, and the plugin binds these sequences to selection widgets. A `zle-line-pre-redraw` hook handles auto-deselection when non-selection keys are pressed.

## License

MIT
