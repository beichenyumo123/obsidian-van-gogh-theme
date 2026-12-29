# Van Gogh — Obsidian Theme

**星月夜 · 麦田群鸦 — 卡片式浸染毛玻璃 Obsidian 主题**

A floating card-layout Obsidian theme ported from [AgyTheme](https://github.com/Spanless/AgyTheme)'s `vangogh` theme pack. Fully self-contained pure CSS with zero external network requests.

## 主题特色 / Features

- **双模式油画背景（内置 AVIF 原画，零外链）**
  - **深色模式 ·《星月夜》(1889)**：普鲁士夜蓝与奥维尔麦金四阶色块层级（`#0A101E` → `#10182A` → `#18233B` → `#1F2D4A`），象牙白正文 `#F4F1E4`、麦金加粗 `#F4CE62`、青蓝行内代码 `#7AD4DC`。
  - **浅色模式 ·《麦田群鸦》(1890)**：暖调晴空与奥维尔羊皮纸四阶色块层级（`#EFE4CE` → `#FCF7EC` → `#F5ECDA` → `#FFFDF8`），赭石主强调 `#A64E12`、普鲁士青行内代码 `#1D5878`。
- **卡片式布局 + 侧边栏浸染毛玻璃**
  - 左栏、右栏（含堆叠面板）与中心编辑区全部独立悬浮，卡片间隙自然露出油画底图。
  - 左右侧栏采用**单层**半透明毛玻璃（`backdrop-filter: blur(16px) saturate(1.22)`），背景笔触柔和地浸染进侧栏；已兼容 `notebook-navigator` 等常见侧栏插件容器透明化。
  - 中心阅读/编辑卡片采用更深一层的丝绒磨砂玻璃（`blur(22px)`），避免亮色漩涡干扰正文可读性；空白新标签页保持通透以完整呈现画作。
- **厚涂笔触排版细节**
  - 顶部多色厚涂颜料镶边条，随卡片圆角自动裁剪。
  - `H1` / `H2`（阅读视图 + 实时预览）采用渐隐笔触下划线。
  - `hr` 分隔线采用两端渐隐 + 居中星点 / 赭石圆点。
  - 统一适配引用块、Callout、通透表格、代码块、关系图谱、悬浮状态栏胶囊与打印/PDF 导出（自动隐藏背景画布）。
- **尊重用户字体设置**：不强制覆盖 Obsidian 的界面、正文与等宽字体配置。

## 安装 / Installation

1. 将仓库中的 `manifest.json` 和 `theme.css` 复制到你的库目录：
   ```text
   <Vault>/.obsidian/themes/Van Gogh/
   ├── manifest.json
   └── theme.css
   ```
2. 在 Obsidian 中打开 **设置 → 外观 → 主题**，选择 **`Van Gogh`**。
3. 切换 Obsidian 的深/浅色模式即可在《星月夜》与《麦田群鸦》之间自动切换。

## 可调选项 / Style Settings

安装 [Style Settings](https://github.com/mgmeyers/obsidian-style-settings) 插件后，可在 **设置 → Style Settings → Van Gogh** 中实时调节：

| 选项 | 默认值 | 说明 |
| :--- | :--- | :--- |
| 隐藏油画背景 | `false` | 切换为纯色块无框卡片模式 |
| 油画底图浓度 | `0.96` | 控制底层画布整体透明度 |
| 卡片间距 | `8px` | 控制卡片之间露出的画布缝隙宽度 |
| 卡片圆角 | `14px` | 控制悬浮卡片圆角半径 |
| 侧栏浸染毛玻璃模糊 | `16px` | 控制左右侧栏模糊强度 |
| 编辑区毛玻璃模糊 | `22px` | 控制中心阅读/编辑卡片模糊强度 |
| 深/浅色侧栏浸染不透明度 | `0.56` / `0.62` | 越低越通透，画作浸染越明显 |
| 深/浅色编辑卡片不透明度 | `0.80` / `0.84` | 控制编辑区遮罩浓度与文字对比度 |
| 隐藏顶部厚涂颜料镶边条 | `false` | 关闭卡片与弹窗顶缘的渐变笔触条 |
| 关闭标题笔触下划线与星点分隔线 | `false` | 恢复简约标题下划线与分隔线 |

## 致谢与协议 / Credits & License

- Code & theme CSS: [MIT License](LICENSE).
- 配色层级与笔触细节移植自 [Spanless/AgyTheme](https://github.com/Spanless/AgyTheme) 的 `vangogh` 拓展主题（MIT License）。
- 油画原作为文森特·梵高《星月夜》(1889) 与《麦田群鸦》(1890)，均属于公共领域（Public Domain）。
