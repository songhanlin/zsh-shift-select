# zsh-shift-select: Editor-like shift+arrow text selection for zsh
# Requires terminal to send correct CSI sequences for shift+arrow keys.
# See README.md for terminal configuration (Ghostty, iTerm2, etc.)

# --- Selection state ---
_ss_cursor=-1
_ss_mark=-1

# --- Core functions ---
_ss_select() {
  ((REGION_ACTIVE)) || zle set-mark-command
  zle "$1"
  _ss_cursor=$CURSOR
  _ss_mark=$MARK
}

_ss_delregion() {
  if ((REGION_ACTIVE)); then
    zle kill-region
  else
    zle "$1"
  fi
}

_ss_copy() {
  if ((REGION_ACTIVE)); then
    zle copy-region-as-kill
    print -rn -- "$CUTBUFFER" | pbcopy
    zle set-mark-command -n -1
    _ss_cursor=-1; _ss_mark=-1
  fi
}

# --- Create widgets ---
# Selection widgets (shift+arrow)
for w in backward-char forward-char beginning-of-line end-of-line; do
  eval "_ss_s_$w() { _ss_select $w; }"
  zle -N _ss_s_$w
done

# Delete selection widgets
for w in backward-delete-char delete-char; do
  eval "_ss_d_$w() { _ss_delregion $w; }"
  zle -N _ss_d_$w
done

zle -N _ss_copy

# --- Auto-deselect on non-selection keys ---
# Arrow keys jump to correct end of selection (left→start, right→end)
_ss_line_pre_redraw() {
  if ((REGION_ACTIVE)) \
    && [[ "$LASTWIDGET" != _ss_s_* ]] \
    && [[ "$LASTWIDGET" != _ss_copy ]] \
    && [[ "$LASTWIDGET" != _ss_d_* ]] \
    && [[ "$LASTWIDGET" != _ss_line_pre_redraw ]]; then
    if ((_ss_mark >= 0)); then
      local start end
      if ((_ss_mark < _ss_cursor)); then
        start=$_ss_mark; end=$_ss_cursor
      else
        start=$_ss_cursor; end=$_ss_mark
      fi
      if [[ "$LASTWIDGET" == *backward* ]] || [[ "$LASTWIDGET" == *beginning* ]]; then
        CURSOR=$start
      elif [[ "$LASTWIDGET" == *forward* ]] || [[ "$LASTWIDGET" == *end* ]]; then
        CURSOR=$end
      fi
    fi
    zle set-mark-command -n -1
    _ss_cursor=-1; _ss_mark=-1
  fi
}
zle -N zle-line-pre-redraw _ss_line_pre_redraw

# --- Key bindings ---
# Shift+Left/Right: select char by char
bindkey $'\e[1;2D' _ss_s_backward-char
bindkey $'\e[1;2C' _ss_s_forward-char
# Cmd+Shift+Left/Right (or Shift+Home/End): select to line start/end
bindkey $'\e[1;2H' _ss_s_beginning-of-line
bindkey $'\e[1;2F' _ss_s_end-of-line
# Copy selection to system clipboard
bindkey $'\e[67;9~' _ss_copy
# Backspace/Delete: delete selection
bindkey "^?" _ss_d_backward-delete-char
bindkey "^[[3~" _ss_d_delete-char
