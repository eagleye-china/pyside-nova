# NovaToggle · 专门画廊

> 完全对标 [Quasar QToggle Usage](https://quasar.dev/vue-components/toggle#usage) 的 **14 组示例**，
> 用 `Nova.Controls` 库组件 1:1 复刻，相当于一个 NovaToggle 专属的 doc 画廊页。
> 与 `examples/controls/markdown_demo` / `carousel_demo` 同骨架；零第三方依赖，
> 几何/字体走 `NovaTheme` 令牌，颜色走本画廊的**三象应用色板** `appPal`（深空独立配色），
> 图标走 `NovaIconSet` 的 SVG path 直出通道（无需外部图标资源）。
> **四轮迭代（按节奏自主闭环）**：① 从根上修 hover 断链（基类 `_hovered` 私有状态 + halo）；
> ② 布局 Dogfooding（零 `QtQuick.Layouts`，`NovaRow`×`NovaCol` + 纯 anchors）；
> ③ 顶栏接入跨仓 `NovaSegmented`「三象」+ 真三档色板；
> ④ hover 观感定稿——先对齐 Quasar 双层柔光，再由用户从 6 种风格中选 **Neon 霓虹辉光**：
> **三层同心柔光**（内→外 alpha .24/.13/.07、直径基准×3.0、三层 100%/74%/50%、
> 400ms OutQuart + scale 0.7→1，滑块/勾选框 z:1 压在辉光上保持清晰）。
> **深空不再等于暗色**（`appPal` 三套独立色板，深空取 MDD-Studio 青光紫罗兰，绝非 `setDark(true)` 别名）。

## 运行

```bash
# conda pyside6_nova 环境（PySide6 6.12+ · 编辑态 pyside_nova + pyside-orbit）
# 顶栏三象选择器 NovaSegmented 真身在 orbit 仓，启动器走 init_orbit()（自动 init_nova）
python examples/controls/toggle_demo/main.py

# 离屏真机自检（截图 + 交互 + 0 坏 Qt 消息）
QT_QPA_PLATFORM=offscreen python examples/controls/toggle_demo/verify_offscreen.py
```

左侧 14 节导航点击即滚动到对应卡片；顶栏右侧三象分段选择器切换主题档：

| 档 | 底色 `page` | 品牌色 `primary` | 说明 |
| :-- | :-- | :-- | :-- |
| 亮色 | `#F2F4F7` | `#5B6EF5` | NovaTheme 亮面 |
| 深空 | `#070B18` | `#38E8FF` | MDD-Studio 立项书 `:root`：深空底 + 青色主光 + 紫罗兰补光 |
| 暗色 | `#121216` | `#5B6EF5` | NovaTheme 暗面（中性灰黑 + 品牌蓝） |

三档**真·互异**：此前深空/暗色都走 `NovaTheme.setDark(true)` 导致视觉无差别，现已改为
`appPal`（demo 层应用色板）逐档取三套色值，库组件经 `setBrand`/`setDark` 同步色相与明暗——
按 `nova-forge` prescript 既定架构（库表面组是冻结只读令牌，应用色板下沉宿主，不污染库）。
亮/暗共用品牌蓝符合 `NovaTheme` 明暗两面同品牌色的事实，深空独用青光。

## 14 组对照表

| # | Quasar Usage | 本库真实 API | 复刻方式与边界 |
| :-- | :-- | :-- | :-- |
| 01 | Basic | `tint` 对标 `color` | 6 色全取自 `NovaTheme`（primary / secondary / positive / negative / warning / accent），1:1 |
| 02 | With labels | `label` / `leftLabel` | On Right × 4 + On Left × 4，1:1 |
| 03 | Keeping color | `keepColor` | **本轮打磨接线**：关态轨道/滑块仍以 tint 着色（此前换装外观未读该属性） |
| 04 | With icons | `checkedIcon` / `uncheckedIcon` / `indeterminateIcon` / `icon` / `iconColor` | **本轮打磨接线**：三态图标优先于单一 `icon`；SVG path 直出，零外部资源 |
| 05 | Custom model values | `trueValue` / `falseValue` | 默认 bool、`"Agreed"`、`42`、flipped boolean 四例，1:1 |
| 06 | Indeterminate state | `indeterminateValue` / `toggleIndeterminate` | 两例 + Reset；Quasar 默认 `null` 半选值在本库以非 null 的 `"maybe"` 表达（如实标注） |
| 07 | Toggle order | `toggleOrder`（0=tf / 1=ft） | 4 例 + Reset models，1:1 |
| 08 | Array model | `val` + 数组 `modelValue` | **本轮打磨**：`checked` 改为「数组包含 val」判定，`toggle()` 增删 val 后回写新数组；须 QML 字面量真数组（坑位 70） |
| 09 | Dark design | 局部深色容器 + `tint` / `keepColor` | Qt Quick 无组件级 `dark` prop，用宿主容器近似；全局明暗走 `NovaTheme.toggleDark()`（如实标注） |
| 10 | Disable | `disable` / `readonly` | 禁用两态 + 只读对照，1:1 |
| 11 | Sizes | `dense` + `scale` | 本库未开放 `size` 公开属性，以 dense 两档 + scale 近似 6 档；数组模型仍真实联动（如实标注） |
| 12 | With QOptionGroup | `NovaOptionGroup { type: "toggle" }` | 直接用库组件，三个选项，1:1 |
| 13 | With QItem | `NovaItem` 的 `trailing` 插槽 | 5 行列表项，开关独立受控，1:1 |
| 14 | Native form submit | `objectName` + 宿主序列化 | Qt Quick 无原生 form / `name` prop，用 `objectName` 对标并由宿主产出 formData 字符串（如实标注） |

**组件能力（本轮打磨）**，均在 `src/pyside_nova/qml/Nova/Controls/`：

- `NovaToggle.qml`：换装 `visual` 现在真实读取基类的 `keepColor`、`checkedIcon`、`uncheckedIcon`、`indeterminateIcon`；
  `icon` 作为三态全空时的回落（保持原有「仅开态显示」行为）。
- `NovaCheckbox.qml`：`checked` 判定支持数组模型，`toggle()` 在数组模型下增删 `val` 并返回**新数组**
  （不就地改共享模型，仍只发 `valueChanged` 由宿主写回，与 `use-checkbox` 语义一致）。
- **hover 断链修复（基类）**：`NovaCheckbox` / `NovaRadio` 的 MouseArea 早已 `hoverEnabled: true`
  却无 `containsMouse` 消费方——输入层到视觉层完全断链。本轮加私有 `readonly bool _hovered: ma.containsMouse`
  （`_` 前缀不进冻结面），视觉层 `NovaToggle` thumb / `NovaCheckbox` box / `NovaRadio` ring 各加
  **Neon 霓虹辉光 halo**（四轮迭代定稿，用户从 6 种候选中选定）：**三层同心柔光**——内→外
  alpha `.24 / .13 / .07`、直径按各控件真实基准 `×3.0`、三层占比 `100% / 74% / 50%`；
  `scale` 走 400ms `Easing.OutQuart` 缓出、0.7→1 展开；滑块/方框/圆环 `z:1`、图标/勾选标记 `z:2`
  压在辉光之上，保证主体清晰不被糊。仅 hover 且非 disable/readonly 时显形，静态态全隐。
  候选对比见 `output/hover_lab/`（临时选型样机，不入库）。范式取自 `NovaBtn`，`_` 私有通道落实
  「`_` 私有 PATCH 优先」铁律——**零新增公开属性、冻结面零漂移**。

> 两处打磨**没有新增任何公开属性**（只改内部表达式与函数体），因此 API 冻结面
> `e3806f07d68ef65d` / 161 类型逐成员零漂移，a11y 161/161 仍合规。
> 这也意味着 `size` / 组件级 `dark` / 原生 form `name` 未被「假实现」——按仓库口径，
> 说明性用法（DOC_NOTE）与宿主集成（INTEGRATION）如实标注，不虚报复刻。

## 验证判据

| 项 | 结果 |
| :-- | :-- |
| demo 两 QML + 三改组件 qmllint | 0 error / 0 warning / 0 info（双根 `-I`） |
| `verify_offscreen.py` | 14/14 卡片 · 数组增删 · 三态循环 · formData · 三象分段（options=3）· **三档色板互异硬断言**（三底色互异 + 深空青光独特 + 深空≠暗色）· 亮/深空/暗/滚动四张截图 · Qt 消息 0/0/0 · **PASS** |
| `scripts/check_api_freeze.py` | 161 类型零漂移，指纹 `e3806f07d68ef65d` |
| `scripts/check_a11y.py` | 161/161 合规 |
| `scripts/check_all.py` | a11y + API 冻结 **2 PASS**；qmllint 预算为 **存量 FAIL**（1112 warning / 0 error、6 类超预算，PySide6 6.12 升级后的全库旧债；本轮 hover/色板改动五文件告警数不变，hover 改动区间零新增） |

> **本轮「新增必净」**：hover 三层辉光统一走 `v.host` / `card.pal` 显式限定（避免嵌套 Component 内
> `root.xxx` 与隐式自身属性访问被判 `unqualified`）；`DemoCard.qml` 的 `pal` 宿主色板属性访问加
> `card.` 前缀收敛。五改动文件双根口径 **0 error**（main/DemoCard 0 warning；三组件告警与上一轮
> 末态一致），全库 **1112 warning / 0 error** 与 17:4x 基线**完全相同**（零新增、零净增），只降不升。

## 账实同源

- 上游章节事实源：`upstream/cache/usage-2.35.5/QToggle.json`（`example_total: 14`、
  `section_count: 14`）；页面顺序与标题取自 Quasar 官网 Usage。
- 组件 API 事实源：`docs/ai/api/Nova.Controls.NovaToggle.json` 与
  `src/pyside_nova/qml/Nova/Controls/NovaCheckbox.qml`。
- 功能对标、自研实现，非 Quasar 移植（见 `docs/QUASAR_ACKNOWLEDGEMENT.md`）。

## 边界

- 零 commit / push / tag / PyPI；本轮只改工作树。
- `examples/` 不进 qmllint 门禁扫描范围（与既有 demo 一致），但本画廊仍单独跑 qmllint 保证 0 error。
