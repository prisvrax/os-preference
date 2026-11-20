# lf 

## Keymap

- `q` 退出
- `;` 唤起`shell`
- `.`/`Ctrl+h` 切换隐藏文件显示

| 按键 | 命令 | 说明 |
| --- | --- | --- |
| `j` / `↓` | down | 下一项 |
| `k` / `↑` | up | 上一项 |
| `h` / `←` | updir | 回上级目录 |
| `l` / `→` | open | 进入目录 / 打开文件 |
| `Home` | top | 第一项 |
| `End` | bottom | 最后一项 |
| `PgUp` / `PgDn` | page-up / page-down | 整页滚动 |
| `Ctrl+u` / `Ctrl+d` | half-up / half-down | 半页滚动 |
| `J` / `K` | toggle | 切换当前项选中 |
| `H` / `L` | invert | 反选当前目录全部项 |
| `y` | copy | 加入复制列表 |
| `d` | cut | 加入移动列表 |
| `p` | paste | 把复制/移动列表里的文件落到当前目录 |
| `:clear` | clear | 清空复制/移动列表 |
| `Delete` | delete | 删除 |
| `r` | rename | 重命名，在底部命令行编辑后回车 |
| `R` | reload | 重新读取当前目录 |
| `/` | search | 输入关键词，增量搜索 |
| `n` / `N` | search-next / search-prev | 下一个 / 上一个匹配 |

### 目录跳转

| 按键 | 命令 | 说明 |
| --- | --- | --- |
| `gr` | `/` |
| `gu` | `/usr` |
| `gh` | `~` |
| `gc` | `~/.config` |
| `gl` | `~/.local` |
| `gd` | `~/Downloads` |

### 命令行模式

| 按键 | 说明 |
| --- | --- |
| `:` | 执行 lf 命令，如 `set hidden!`、`cd /tmp`、`clear` |
| `$` | shell 命令，接管终端（适合 vim / less 等交互程序） |
| `%` | shell 命令，输出回显到 lf 消息栏 |
| `!` | shell 命令，执行完等你按一个键再回 lf |
| `&` | shell 命令，后台异步执行，不接管终端 |
| `Enter` | 执行 |
| `Esc` | 取消 |
| `←` / `→` | 移动光标 |
| `Home` / `End` | 行首 / 行尾 |
| `Backspace` / `Delete` | 向前 / 向后删除 |
| `↓` | 下一条历史 |
| `↑` | 上一条历史 |
