# Van Gogh — Obsidian Theme

**星月夜 · 麦田群鸦 — 卡片式浸染毛玻璃 Obsidian 主题（v2.1.0）**

A floating card-layout Obsidian theme ported from [AgyTheme](https://github.com/Spanless/AgyTheme)'s `vangogh` theme pack, refactored into a modular SCSS architecture inspired by [AnuPpuccin](https://github.com/AnubisNekhet/AnuPpuccin). Fully self-contained pure CSS with zero external network requests.

## 主题特色 / Features

- **双模式油画背景（内置 AVIF 原画，零外链）**
  - **深色模式 ·《星月夜》(1889)**：普鲁士夜蓝与奥维尔麦金四阶色块层级，象牙白正文 `#F4F1E4`、麦金加粗 `#F4CE62`、青蓝行内代码 `#7AD4DC`。
  - **浅色模式 ·《麦田群鸦》(1890)**：暖调晴空与奥维尔羊皮纸四阶色块层级，赭石主强调 `#A64E12`、普鲁士青行内代码 `#1D5878`。
- **卡片式布局 + Squircle 连续曲率 + 侧边栏浸染毛玻璃**
  - 左栏、右栏（含堆叠面板）与中心编辑区全部独立悬浮，卡片间隙自然露出油画底图。
  - 原生 `corner-shape: squircle` + `-electron-corner-smoothing` 连续曲率圆角（旧版自动回退）。
  - 分层材质与阴影体系：大面积浮层/弹窗使用更深模糊与顶边受光高光（`@starting-style` 具象化入场），并避免弹窗内双层半透明叠透。
- **多风格 Callout 标注框（默认 Floating Card 悬浮卡片）**
  - 内置 `Floating Card`（三层柔和悬浮阴影 + 丝绒不透明底色 + Live Preview `contain: layout` 防阴影裁切）、`Minimal Float`（极简微浮雕）、`Sleek`（虚线分割）、`Block`（左侧厚涂条）、`Flat`（扁平线框）。
  - 梵高特调低刺眼矿物/星夜色盘（使用原生 `R, G, B` 三元组，完美兼容核心与插件 Callout）。
  - 支持单个 Callout 元数据覆盖：`|card`、`|floating-card`、`|minimal-float`、`|sleek`、`|block`、`|flat`、`|border`、`|border-1`..`4`、`|no-border`、`|square`、`|radius-0`..`24`、`|accent-border`、`|revert`。
- **Card Tables 精致圆角表格**
  - 清空 Live Preview 外层 `.table-editor` 干扰，由 `.table-wrapper` 独家承担圆角外框与裁切，彻底消除双层边框/圆角。
  - 同心内圆角计算，兼容常规表格、无表头表格、仅表头表格、`tfoot` 及 Dataview 表格，Nested Callout 内自动弱化融合。
- **光学排版：可自定义行高与标题行距**
  - 遵循 Apple Typography 原则：分级字距（H1 `-0.022em` → H5/H6 `0`）、反向行高（标题紧凑、正文舒朗）、`font-optical-sizing: auto`。
  - 所有 Style Settings 变量默认声明于 `:root`，确保用户在 Style Settings 中的滑块实时覆盖且不被主题加载顺序抢占。
- **流体微交互与无障碍适配**
  - 弹性按压反馈、标签悬浮微起、任务框回弹、双链滑入下划线、可选悬浮行高亮与当前行胶囊高亮。
  - 完整适配 `prefers-reduced-motion`、`prefers-reduced-transparency` 与 `prefers-contrast: more`。

## 项目结构 / Project Structure

```text
obsidian-van-gogh-theme/
├── Makefile
├── manifest.json
├── theme.css                  # 编译产物（内嵌双模式 AVIF 原画，可直接安装）
├── src/
│   ├── base.scss              # 入口文件（6 模块顺序导入）
│   └── modules/
│       ├── Core/              # style-settings, _squircle, _assets, default-variables, palettes
│       ├── Base/              # editor, graph, print
│       ├── Workspace/         # canvas, floating-cards, general-ui, status-bar
│       ├── Markdown-Elements/ # Callouts/, headers, hr, blockquotes, codeblocks, tables
│       ├── Features/          # lively-interactions & accessibility
│       └── Integrations/      # Notebook Navigator, Dataview, Style Settings
└── README.md
```

## 安装 / Installation

1. 将仓库中的 `manifest.json` 和 `theme.css` 复制到你的库目录：
   ```text
   <Vault>/.obsidian/themes/Van Gogh/
   ├── manifest.json
   └── theme.css
   ```
2. 在 Obsidian 中打开 **设置 → 外观 → 主题**，选择 **`Van Gogh`**。
3. 切换深/浅色模式即可在《星月夜》与《麦田群鸦》之间自动切换。

## 本地开发与构建 / Build

需要安装 [Dart Sass](https://sass-lang.com/)（`sass` CLI），无 Node/npm 依赖：

```bash
make build    # 编译 src/base.scss -> theme.css
make watch    # 监听 src/ 变动并自动重新编译
```

## 可调选项 / Style Settings

安装 [Style Settings](https://github.com/mgmeyers/obsidian-style-settings) 插件后，可在 **设置 → Style Settings → Van Gogh** 中实时调节：

| 分组 | 主要选项 | 说明 |
| :--- | :--- | :--- |
| 卡片与油画浸染 | 底图浓度、卡片间距/圆角、Squircle 曲率、加深阴影、毛玻璃模糊、侧栏/编辑区不透明度、状态栏自动收起 | 自由控制通透度与卡片质感 |
| 排版 · 行高与标题行距 | 正文行高、紧凑行高、段落间距、标题全局段前间距、自定义标题上下间距 (px)、H1–H6 独立字号/字重/行高 | 阅读视图与实时预览同步生效 |
| Callout 标注框 | 全局样式（5 种）、外边框开关/宽度/不透明度、圆角、折叠位置、关闭特调配色 | 支持单个 Callout 元数据覆盖 |
| 表格样式 | 圆角、外框厚度、单元格内边距、自定义宽度/居中、对齐方式、斑马纹/交替列/棋盘格、关闭阴影 | 兼容原生表格与 Dataview |
| 笔触装饰与交互质感 | 顶缘厚涂条、标题笔触下划线、下划线跟随标题色、弹性微交互、悬浮行高亮/淡出、当前行胶囊、代码块圆点 | 可按喜好开启或关闭 |

## 致谢与协议 / Credits & License

- Code & theme CSS: [MIT License](LICENSE).
- 配色层级与笔触细节移植自 [Spanless/AgyTheme](https://github.com/Spanless/AgyTheme) 的 `vangogh` 拓展主题（MIT License）。
- SCSS 模块架构及 Callout / Card Table / Floating Card / Squircle / 排版与微交互设计模式参考自 [AnubisNekhet/AnuPpuccin](https://github.com/AnubisNekhet/AnuPpuccin)（GPL-3.0）。
- 油画原作为文森特·梵高《星月夜》(1889) 与《麦田群鸦》(1890)，均属于公共领域（Public Domain）。
