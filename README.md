# zsh-shift-select

像编辑器一样，在终端命令行中用 Shift+方向键 选中文本。

## 功能

| 快捷键 | 效果 |
|--------|------|
| `Shift+←/→` | 逐字符选中 |
| `Cmd+Shift+←` | 选中到行首 |
| `Cmd+Shift+→` | 选中到行尾 |
| `Cmd+C` | 复制选中内容 |
| `Backspace / Delete` | 删除选中内容 |
| `←` | 取消选中，光标跳到选区起始 |
| `→` | 取消选中，光标跳到选区结束 |

兼容 zsh-autosuggestions。

## 安装（Oh My Zsh）

**第一步：** 克隆插件

```bash
git clone https://github.com/songhanlin/zsh-shift-select ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-shift-select
```

**第二步：** 编辑 `~/.zshrc`，在 plugins 中加上 `zsh-shift-select`

```bash
plugins=(git zsh-autosuggestions zsh-shift-select)
```

**第三步：** 配置终端（根据你用的终端选一个）

<details>
<summary><b>Ghostty</b>（点击展开）</summary>

在 `~/.config/ghostty/config` 末尾加上：

```
keybind = shift+arrow_left=csi:1;2D
keybind = shift+arrow_right=csi:1;2C
keybind = cmd+shift+arrow_left=csi:1;2H
keybind = cmd+shift+arrow_right=csi:1;2F
keybind = cmd+c=csi:67;9~
```

或者直接运行一键脚本：

```bash
bash ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-shift-select/install-ghostty.sh
```

</details>

<details>
<summary><b>iTerm2</b>（点击展开）</summary>

打开 **Preferences → Profiles → Keys**，添加以下映射：

| 按键 | Action | 值 |
|------|--------|----|
| `Shift+←` | Send Escape Sequence | `[1;2D` |
| `Shift+→` | Send Escape Sequence | `[1;2C` |
| `Cmd+Shift+←` | Send Escape Sequence | `[1;2H` |
| `Cmd+Shift+→` | Send Escape Sequence | `[1;2F` |
| `Cmd+C` | Send Escape Sequence | `[67;9~` |

同时开启 **Preferences → General → Selection → Copy on select**。

</details>

**第四步：** 重启终端，完成！

## 其他插件管理器

```bash
# Zinit
zinit light songhanlin/zsh-shift-select

# Antigen
antigen bundle songhanlin/zsh-shift-select

# Zplug
zplug "songhanlin/zsh-shift-select"

# 手动安装
git clone https://github.com/songhanlin/zsh-shift-select ~/.zsh-shift-select
echo 'source ~/.zsh-shift-select/zsh-shift-select.plugin.zsh' >> ~/.zshrc
```

## License

MIT
