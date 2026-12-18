# KuringM 的 Neovim 配置

以 Colemak 键位、Markdown 和 LaTeX 写作为主. 空格是 Leader, 反斜杠是 LocalLeader.

## 升级与检查

1. 使用 Neovim 0.12+. 提前安装 Git、C 编译器、make、curl、tar 和 tree-sitter-cli
   0.26.1+. Tree-sitter CLI 请通过系统包管理器安装. macOS 可用
   `brew install tree-sitter-cli`.
2. 准备 Node.js、Yarn 和安装了 pynvim 的 Python 3.11+. 检查
   `lua/machine_specific.lua`
   中的 Python 路径. 首次启动会从模板创建这个文件, 已有配置会保留.
3. 启动后运行 `:Lazy sync`, 等待插件构建完成, 重启, 再运行
   `:TSUpdate`. 从 tree-sitter-manager 迁移时不必手动清空 parser 目录.
4. 用 `:checkhealth`、`:Mason`、`:CocInfo` 和 `:ConformInfo` 检查本机环境.
   Wilder 的 Python 后端若未注册, 可执行 `:UpdateRemotePlugins` 后重启.

插件安装钩子不会再执行 Homebrew、pip 或 LuaRocks 全局安装. 搜索使用 rg、fd 和 fzf. 剪贴板历史需要 SQLite. 其他外部工具按需安装, 例如 lazygit、Skim、VimTeX 所需的 TeX 工具链和 im-select.

## Python 与 UltiSnips

在仓库根目录运行 `sh scripts/setup-python.sh`. 测试配置使用
`NVIM_APPNAME=nvim-test sh scripts/setup-python.sh`. 若默认 Python 低于 3.11, 可在命令前指定已安装的解释器, 例如
`PYTHON=python3.13`. 脚本只在对应数据目录的 `py3nvim`
虚拟环境中安装或更新 pynvim, 已有环境版本过低时会停止.

完全重启后用 `:checkhealth vim.provider`
检查 Python 版本和路径. 若本机配置显式指定了
`vim.g.python3_host_prog`, 该路径优先. UltiSnips 初始化失败时可运行
`:lua vim.print(vim.g.UltiSnipsPythonDiagnostics)` 查看插件记录的诊断.

lazy.nvim 仍在后台检查更新. 使用 `:Lazy` 查看可更新的插件.

## 目录与加载顺序

| 路径                         | 职责                                               |
| ---------------------------- | -------------------------------------------------- |
| `init.lua`                   | 依次加载基础设置、保存前处理、插件和个人脚本       |
| `lua/config/`                | 选项、显式键位、自动命令、lazy.nvim 和本机配置模板 |
| `lua/plugin/init.lua`        | 固定顺序的模块清单. 添加插件模块时在这里登记       |
| `lua/plugin/editing/`        | 配对、注释、跳转、多光标、包围符号                 |
| `lua/plugin/language/`       | LSP、CoC、Tree-sitter、格式化和写作                |
| `lua/plugin/navigation/`     | 文件搜索、代码导航和 Git                           |
| `lua/plugin/ui/`             | 主题、状态栏、折叠、滚动条和命令行                 |
| `lua/plugin/utilities/`      | 剪贴板、对齐和其他独立工具                         |
| `lua/script/`                | 运行文件、输入法、标点转换、括号内排序             |
| `ftplugin/`                  | Lua 模块跳转与 Markdown 高亮                       |
| `UltiSnips/`、`pythonx/`     | 启用的片段与上下文辅助函数                         |
| `lua/optional/`、`LuaSnips/` | 未启用的 nvim-tree、LuaSnip、Rime 及备用片段       |

窗口工作目录优先取最近的 `__vim_project_root` 或 `.git`
所在目录, 找不到时使用当前文件目录. 启动不会自动执行项目的 `.vim.lua`.

## 语言与写作

- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
  使用 main 分支. 启动请求 bash、cpp、css、html、javascript、json、python、toml、typescript、yaml, 插件会解析额外依赖. 打开其他文件时优先使用现有解析器. 折叠交给 UFO.
- Mason 安装服务器并启用原生 LSP.
  CoC 提供补全、资源管理器、翻译和后备跳转. 两端的语言扩展可能同时运行. 发现重复诊断时, 对照
  `:CocList services` 和 `:checkhealth vim.lsp` 排查.
- Conform 负责手动格式化, 外部格式化器缺失时回退到 LSP. 按文件类型安装 prettierd、stylua、clang-format、tex-fmt、beautysh、black、rustfmt、gofumpt 和 goimports.
- 保存 `.md` 时, 普通模式下先转换中文标点, 再用 Python
  3 对全文做 NFKC 归一化, 最后执行格式化. 标点和归一化也会影响代码块. 切走或失焦时会格式化有修改的 Markdown 缓冲区, 不自动写盘.
- macOS 上检测到 im-select 时, 插入模式输入 `nei`
  切换中文, 退出插入模式切回 Colemak. 可在本机配置中设置
  `vim.g.default_input_method` 和 `vim.g.chinese_input_method`.

## 常用键位

| 键位                  | 功能                          |
| --------------------- | ----------------------------- |
| `u e n i`             | 上、下、左、右                |
| `k` / `l`             | 插入 / 撤销                   |
| `r`                   | 保存并运行或预览当前文件      |
| `Space h`             | 查看帮助或悬浮文档            |
| `Space f` / `\f`      | 格式化文件或选区 / 格式化文件 |
| `Ctrl-E` / `Ctrl-U`   | 插入模式展开片段或前进 / 后退 |
| `tt` / `ts`           | 打开 CoC 文件树 / 翻译        |
| `Space y` / `Space ;` | 剪贴板历史 / 通知历史         |
| `Space sb`            | 排序当前行括号内的英文字母    |
| `Space pl`            | 打开 Lazy                     |

## 验证

在仓库根目录执行 `lua tests/smoke.lua` 或
`texlua tests/smoke.lua`. 测试使用模拟的 Neovim
API, 覆盖模块注册、片段引擎选择、输入法回退、标点过滤、排序和解析器安装队列.

实际启动后分别打开 Lua、JSON、Markdown 和 TeX 文件. 用 `:InspectTree`
验证解析器, 测试补全回车、数学环境展开、预览和折叠. 检查 `:messages`
和缓存目录中的 `lazy_load_errors.log` 是否有新错误.
