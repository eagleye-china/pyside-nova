# pyside-nova 2.0 语义 API 解封补齐 · 立项规格

> 提案稿 · 编制 2026-12-12 21:0x · 状态：**已立项，待 2.0 解封执行**；本轮只做规格、台账与账本登记，**不动 `src/`、不动公开面、不升版、不发布**。
> 触发：CSA「现在看着漂亮了👍 view prop、elevated/show-if-above/fit/padding 和 bg-* 语义 class 体系没进公开 API，1.20.0 冻结面禁止新增公开成员，得等 2.0 解封才能补齐，这项工作得做啊！你还没有回答 NovaLayout 等组件为什么没有 Dogfooding 呢？」
> 法源：`upstream/cache/usage-2.35.5/QDrawer.json`、`output/_qdrawer_src/*.vue`（9 份逐字留档）、`docs/API_FREEZE.md`（`1.20.0` / 指纹 `e3806f07d68ef65d`）、`api/nova-api-1.20.0.json`、`docs/USAGE_DEMO_FINDINGS.md` §7.34–§7.37、`docs/SESSION_HANDOFF.md` 置顶段。
> 关系声明：Inspired by Quasar (MIT)。Public API metadata + release notes only；无源码复用、无 fork/port 血缘。见 `docs/QUASAR_ACKNOWLEDGEMENT.md`。

---

## 0. 结论先行

**组件一直在 Dogfooding，没做到的是「语义层 Dogfooding」；两者被冻结面切开了。**

| 问题 | 回答 |
|---|---|
| `NovaLayout` / `NovaHeader` / `NovaToolbar` 为什么没有 Dogfooding？ | **用了，而且是被反向打磨过的**。`examples/_kit/DrawerRecipe.qml` 场景主体逐层声明 `NovaLayout` / `NovaHeader` / `NovaToolbar` / `NovaToolbarTitle` / `NovaBtn` / 双 `NovaDrawer` / `NovaPage` / `NovaScrollArea` / `NovaList` / `NovaItem` / `NovaSeparator` / `NovaText` / `NovaImg` / `NovaAvatar`；真机对象树实测 12 `NovaLayout` / 12 `NovaHeader` / 24 `NovaDrawer` / 42 `NovaIcon`，唯一裸 `Rectangle` 是 container 边框。B 路借写演示反向打磨组件 **10 处真缺陷**（`_drawers` 多抽屉、创建期 `width=0` 守卫、Avatar 圆裁、ScrollArea 绑定环、IconSet 归一化、ToolbarTitle `flex:1`、Drawer mini 语义、Header `elevated` 渐变、`hHh` z-order、`_requested` 去重）。 |
| 那「拼凑感」从哪来？ | 缺的不是组件，是**组件语义**。Quasar 把 `view` / `container` / `elevated` / `show-if-above` / `bg-*` / `fit` / `padding` 做进组件契约，一行 `class` 或 `prop` 即生效；1.20.0 冻结的 161 类型公开面只有 `tint` / `size` / `mini` / `overlay` / `bordered` / `open` 等**几何与状态量**。配方必须额外接线（`_qs*` 色板、`rightOpen`、`tint` 传参、`Loader` 宽高绑定），这部分看起来就像拼凑。 |
| 为什么不当时就补进组件？ | `docs/API_FREEZE.md` §3 与 CSA 定调：**1.20.0 发布后不动公开面**。B 路的定位是「零风险配方层」，所以缺陷按能否塞进**私有实现 / 函数体 / 内部渲染**分流：能塞的 10 处已上收 `src/`；需要**新增公开成员**的 6 类语义只能留在消费侧等效，并挂 2.0 待办。这就是「反向打磨」的边界，不是漏做。 |
| 2.0 补齐工作怎么落？ | 本文件 + `proposals/v2_semantic_api_todo.json` 把它从「一句如实标注」升级为**逐项可勾销的立项**：目标签名、落点文件、验收判据、解封流程、迁移策略、验收清单齐全。解封前零 API 风险，解封后按 §4 顺序执行。 |

**口径澄清（如实，不把政策说死）**：`docs/API_FREEZE.md` §3 规定「新增公共属性或方法（不改既有签名）」属**增量**，政策上允许 **minor（1.x）升版 + 重签清单**，门禁由红转绿即可，并非条款强制必须等 major。本次按 CSA 明确决定走 **2.0 解封**，且 `view` 会改变既有布局的默认覆盖行为、接近破坏性，归入 major 更稳妥。此差异写在这里，避免后来者误读为「冻结政策禁止增量」。

---

## 1. 现状盘点（冻结面逐项签名，`api/nova-api-1.20.0.json` 机读）

| 类型 | 公开 props | signals / methods | 与 Quasar Usage 的语义差 |
|---|---|---|---|
| `Nova.Controls.NovaLayout` | 11：`containerizedQlayout:bool`、`pageColor:color`、`understandingViewProp:bool`、`ro drawerItem/drawerOpen/footerItem/headerItem/pageArea/pushLeft/pushRight/t38CapsNovaLayout` | 0 / 3（`openDrawer/closeDrawer/toggleDrawer`） | `view` 被降级为 `understandingViewProp:bool` 的 **DOC_NOTE 状态位**、`container` 被降级为 `containerizedQlayout:bool` 的 **INTEGRATION 位**；没有可消费的 `view` 字符串契约，`_scan()` 私有 `z=12` 只能硬编码兑现 `hHh` |
| `Nova.Controls.NovaHeader` | 2：`tint:color`、`ro contentColor:color` | 0 / 0 | 无 `elevated`；20px 投影渐变是**内部渲染固定行为**，不可关、不可配 |
| `Nova.Controls.NovaDrawer` | 20：`open/side/size/mini/miniWidth/breakpoint/overlay/bordered/tint/autoCollapse/desktopMobileBehavior/keyboardDismissal/responsibilities/hovered` + 6 个 `ro` 派生 | 0 / 0 | 无 `show-if-above`、`elevated`、`padding`、`bg-*`；`show-if-above` 只能靠配方 `rightOpen:true` 默认值等效 |
| `Nova.Controls.NovaScrollArea` | 5：`controllingScrollbarVisibility/delay/scrollEvent/scrollPosition` + `ro t38Caps…` | 0 / 0 | 无 `fit`；配方里每个 `Loader` 手工写 `width/height: leftDrawer.width/height` |
| `Nova.Controls.NovaToolbar` / `NovaToolbarTitle` | 2 / 3 | 0 / 0 | `flex:1` 已由 `RowLayout` + `Layout.fillWidth` 在私有实现层兑现（附加属性不进冻结面），此项**已在 1.20.0 修好**，不在 2.0 补齐范围 |
| `NovaPage` / `NovaPageContainer` / `NovaList` | 均已有 `padding`（`int` / `int` / `bool`） | — | `padding` **并非全库缺失**：缺的是 `NovaDrawer` 的 padding 与 Quasar `q-pa-*` / scoped CSS 的**统一语义体系**，不是从零造属性 |

**消费侧等效的落点（1.20.0 现状，`examples/_kit/DrawerRecipe.qml`）**：`_qsDark` / `_qsPage` / `_qsText` / `_qsHeader` / `_qsLeft` / `_qsRight` / `_qsLeftText` / `_qsBorder` 8 个私有色板（≈ 20 行）+ 逐组件 `tint` / `pageColor` / `textColor` 传参；`rightOpen: true` 对标 `show-if-above`；`containerizedQlayout: true` + 裸 `Rectangle` 对标 `container` / `shadow-2 rounded-borders`；`NovaLayout._scan()` 的 `z=12` 对标 `hHh`；`NovaHeader` 内部渐变对标 `elevated`。**全部在消费侧或私有实现内，冻结指纹 `e3806f07d68ef65d` 零漂移。**

---

## 2. 为什么会这样：Dogfooding 的三层与冻结面切口

写 `drawer_demo` 完现 Quasar QDrawer Usage 时，Dogfooding 实际上分三层，**第 1、2 层做完了，第 3 层被冻结面挡住**：

1. **使用层（已完成）**：业务 UI 100% 由 Nova 自有组件搭成，不裸拼 `Rectangle`/`Text`。真机对象树 3213→3220 对象，12 `NovaLayout` / 24 `NovaDrawer` / 42 `NovaIcon` 可复核。
2. **实现层（已完成）**：在真实组装中撞出并修掉 10 处组件真缺陷，全部只动 `src/` 的私有成员 / 函数体 / 内部渲染，公开签名逐字不变。这正是 CSA 说的「实现演示程序的另一个目的是反向打磨对应的组件」。
3. **语义层（被挡住 → 本立项）**：`view` / `elevated` / `show-if-above` / `fit` / `padding` / `bg-*` 是**公开契约**，加一个就是冻结面「增量」，需升版重签。CSA 定 1.20.0 发布后不动公开面、B 路只做零风险配方层，于是这批只能由配方以参数 + 色板 + 私有渲染「等效」，并如实标注「不虚报 1:1 复刻」。

**所以「感觉在拼凑」的精确含义是**：不是组件没拿来用，而是组件还没有可声明的语义，消费侧得自己补一层语义适配。这层适配一旦上收到组件层，`DrawerRecipe` 里的 `_qs*` / `rightOpen` / 手工宽高绑定就能大幅收敛 —— 这就是 2.0 补齐工作的价值，也是 §7 把它设为可量化验收项的原因。

**另一层常被误读的开销**：Gallery 的演练条 / 状态行 / `DemoCard` / `snapshot(idx)` / `exercise(idx)` 是门禁契约开销（`verify_usage_gallery.py` 逐节取证），与组件效果无关，看截图时要与「业务 UI」分开，别把它算进拼凑感。

---

## 3. 六类语义的 2.0 目标规格

> 通用约束：`gen_api_freeze.py::_is_public()` 排除 `_` 前缀，故**新公开成员不得带 `_`**；`on*` 前缀属性 / `color` 撞名 / `palette`·`show`·`hide` 命名红线（`check_api_freeze.py`）必须避开；a11y 三分类需同步登记（新增类型或改分类时）。

### S1 `view` prop（QLayout 布局字符串）

- **Quasar 形态**：`view="hHh Lpr lff"`，三段各 3 字符，分别描述 header / left drawer / right drawer / footer / page 的覆盖关系（大写 = 覆盖，小写 = 让位）。
- **1.20.0 缺口**：只有 `understandingViewProp:bool`（DOC_NOTE）与 `containerizedQlayout:bool`（INTEGRATION）；`_scan()` 私有 `z=12` 硬编码兑现大写 `H`。
- **2.0 目标**：`NovaLayout` 新增 `property string view: "hHh Lpr lff"`；私有 `_parseView()` 解析三段并驱动 `_scan()` 的 `z` 与 `pageHost` 的 margins；保留既有 `pushLeft/pushRight` 语义不变。
- **影响面**：`NovaLayout.qml`；`examples/_kit/DrawerRecipe.qml` 去掉 `containerizedQlayout` 的裸 Rectangle 边框接线（或改由 `container` 语义承载，见 S6 附议）。
- **验收**：9 份 `.vue` 中出现的 view 组合逐项可配；对象树 `z` 与官方一致；`--page 38` 6/6 取证、全量 161/161 PASS。

### S2 `elevated`（QHeader / QDrawer）

- **Quasar 形态**：`q-header elevated`、`q-drawer elevated`（QDrawer Usage 的 `Basic.vue` 左抽屉带 `elevated`）；dark 下是**亮**渐变叠加，light 下是**暗**叠加（像素采样已确认）。
- **1.20.0 缺口**：`NovaHeader` 2 props、`NovaDrawer` 无此项；渐变是内部固定渲染，不可关/不可配。
- **2.0 目标**：`NovaHeader` 新增 `property bool elevated: false`；`NovaDrawer` 同步新增 `property bool elevated: false`；渐变颜色由 `NovaTheme` dark/light 内部计算，不新增 color prop 以免膨胀公开面。
- **验收**：`elevated=false` 无渐变带、`true` 有约 20px 渐变；`output/_probe_basic_dark.png` 与官方截图逐项一致；light 主题不出现反常白条。

### S3 `show-if-above`（QDrawer 桌面态自动显示）

- **Quasar 形态**：`show-if-above` 使 `v-model` 初值 `false` 的抽屉在 `width >= breakpoint` 时仍显示（右抽屉在 Basic 例默认可见）。
- **1.20.0 缺口**：`NovaDrawer` 20 props 无此项；配方靠 `rightOpen: true` 默认值等效，属**消费侧初值补偿**，不是组件行为。
- **2.0 目标**：`NovaDrawer` 新增 `property bool showIfAbove: false`；由 `belowBreakpoint` / `layoutWidth` 派生内部 `_autoShow()`，与 `open` 双状态并存（沿用 mini 与 v-model 独立的既有正解）；`NovaLayout._collapseIfBelow()` 需联动。
- **验收**：桌面态 `open=false && showIfAbove=true` 仍显示、窄态自动收起；`snapshot(1)`/`exercise(1)` 前≠后仍成立；配方 `rightOpen` 接线可删除。

### S4 `fit`（QScrollArea 撑满父容器）

- **Quasar 形态**：`q-scroll-area.fit`（`class="fit"`），`QDrawer Usage` 的 `Menu.vue` 用它让滚动区撑满抽屉。
- **1.20.0 缺口**：`NovaScrollArea` 5 props 无此项；配方里 3 个 `Loader` 各写 `width/height: leftDrawer.width/height`。
- **2.0 目标**：`NovaScrollArea` 新增 `property bool fit: false`，内部渲染 `anchors.fill: parent`（与现有 `inner.width: flick.width` 兼容，注意别重引入 §7.35 修掉的绑定环）。
- **验收**：`fit=true` 时消费侧无需给宽高；`_probe_drawer_recipe_0{1..8}_*.png` 8 张滚动截图与现状一致，`flick.contentHeight=5030` 不变。

### S5 `padding` 语义统一（QPage / QDrawer / scoped CSS）

- **现状（如实）**：`NovaPage.padding:int`、`NovaPageContainer.padding:int`、`NovaList.padding:bool` **已存在**，缺的是 `NovaDrawer` 的 padding 与 `q-pa-*` / `menu-list` 圆角等 scoped CSS 的**统一口径**。
- **2.0 目标**：`NovaDrawer` 新增 `property int padding: 0`；把 `NovaTheme` 的 spacing token 显式化供 padding 体系取值（若新增 token 属单例公开成员，需一并列入重签）；CSS class 体系归入 S6，不单独造第二个机制。
- **验收**：`MenuSeamless.vue` 的无缝菜单、`Basic.vue` 的 50 行内边距与官方一致；`NovaPage`/`NovaPageContainer`/`NovaList` 既有 `padding` 语义不回改、无回归。

### S6 `bg-*` / `text-*` 语义 class 体系

- **Quasar 形态**：`bg-secondary` / `bg-black`（header，随 `$q.dark` 切）、`bg-grey-9` / `bg-grey-3`（drawer）、`bg-primary text-white`（Basic 左抽屉）、`bg-cyan-8`（HeaderPicture）、`bg-primary`（MenuSeamless）、`$dark #1D1D1D`（页面）。
- **1.20.0 缺口**：无 class 体系，只有逐组件 `tint:color`；配方自建 8 个 `_qs*` 私有色板 + `textColor` 传参。
- **2.0 目标（建议方案 a）**：新增单例 `Nova.Design.NovaSemanticColor`（或并入 `NovaTheme`，需评估公开面膨胀），提供 `bg(name)` / `textOn(name)` 与 dark/light 自动切换；相关组件新增 `property string bg: ""` / `property string textColor: ""`（避开 `color` 命名红线），由内部把名字解析到 `tint` / `contentColor`。
- **备选方案 b**：QML 附加属性 `Nova.Bg.primary` 之类，语法更接近 class，但需先做 Qt 6.12 附加属性可行性验证，**不先写进承诺**。
- **验收**：`_qsHeader=#26A69A` / `_qsLeft=#3D78D0` / `_qsRight=#212121` / `_qsPage=#1D1D1D` 全部可由语义名解析得到；9 例逐项选色与官方 `class` 一致；`output/_probe_basic_dark.png` 与官方截图零差异。

> 六项合计：新增公开成员约 **7 个 prop + 0~1 个单例**（S1 1、S2 2、S3 1、S4 1、S5 1、S6 1~2 string prop + 可选单例）。**全部为增量，不改既有签名**，按 §4 重签清单即可，`check_api_freeze.py` 由红转绿。

---

## 4. 解封与执行流程（对齐 `docs/API_FREEZE.md` §3）

| 步 | 动作 | 产物 / 门禁 |
|---|---|---|
| 1 | CSA 拍板 2.0 解封 + 升 `pyproject.toml` / 版本印记到 `2.0.0` | 版本号、`check_version_imprint.py` |
| 2 | 按 §3 逐项实现 6 类语义（先 S1/S3 契约，再 S2/S4/S5 渲染，最后 S6 色板） | `src/pyside_nova/qml/Nova/**` 若干文件 |
| 3 | `python scripts/gen_api_freeze.py` **重签清单** | `api/nova-api-2.0.0.json`、`docs/API_FREEZE.md`（生成物勿手改）、**新指纹**（`e3806f07d68ef65d` → 新值） |
| 4 | `python scripts/check_api_freeze.py` 由红转绿 | 根层重扫 vs 冻结面逐组全等、命名红线、qmldir、清单指纹 |
| 5 | a11y 分类登记同步（`scripts/check_a11y.py`） | 161→162（若新增单例）分类一致 |
| 6 | 配方回收（§5）+ 全量门禁 | `verify_usage_gallery.py --static` / `--page 38` / 全量 161/161 PASS、qmllint 0 issue、`gen_usage_demos --check`、`refactor_usage_harness --check` |
| 7 | 迁移指南 + LTS 承诺书（`docs/API_FREEZE.md` §5 列明的 RC2 欠项一并评估） | 文档 |
| 8 | `python scripts/gen_prompt.py` 重投影 + `--check` 幂等 | `PROMPT.md` |
| 9 | **发布动作归 CSA**（commit / push / tag / PyPI / 站点） | 小诺不做 |

**红线**：第 3 步之前 `check_api_freeze.py` 必须是红的（新增公开成员未重签），这是**预期状态不是故障**；任何绕过重签直接改 `api/nova-api-1.20.0.json` 让它变绿的做法都属违规。

---

## 5. 迁移与兼容策略（消费侧怎么收敛）

| 1.20.0 消费侧等效 | 2.0 替代 | 回收判据 |
|---|---|---|
| `_qsHeader` / `_qsLeft` / `_qsRight` / `_qsPage` / `_qsText` / `_qsLeftText` / `_qsBorder` 8 个私有色板 | `NovaSemanticColor.bg("secondary")` / `bg="primary text-white"` 等语义名 | `_qs*` 定义行数归零，9 例选色不变 |
| `rightOpen: true` 默认初值 | `showIfAbove: true` | 配方参数删除，`stateLine` 的 `R1` 不变 |
| `Loader { width/height: leftDrawer.width/height }` 手工绑定 | `NovaScrollArea { fit: true }` | 3 处手工宽高绑定归零 |
| `containerizedQlayout: true` + 裸 `Rectangle` 边框 | `NovaLayout.view=...` + `container` 语义（见 S1 附议） | 唯一裸 Rectangle 是否退出配方，视 S1 落地口径定 |
| `understandingViewProp` / `containerizedQlayout` 两个 T38 状态位 | 按 §3 **废弃**流程标注 `// DEPRECATED 1.20: 用 view/container 取代，3.0 移除` + `_warnOnce` 单次 `console.warn`，**不改签名**、不立刻删 | 两个版本周期后移除 |

**目标形态**：2.0 后 `Basic.vue` 的 QLayout 场景在 Nova 侧可用接近 Quasar 的声明式写法落地 —— 一行 `view` + 语义色名 + `show-if-above` / `elevated` / `fit` 布尔位，`DrawerRecipe` 只保留 `variant` 数据驱动与 9 例片段库，不再承担语义适配。

---

## 6. 分期与任务台账

| 期 | 内容 | 状态 |
|---|---|---|
| P0 立项 | 本规格 + `proposals/v2_semantic_api_todo.json` + 三本账本登记 | **本轮完成**（零 API 风险） |
| P1 解封 | CSA 拍板 2.0、升版、重签清单、新指纹 | 待 CSA |
| P2 实现 | S1–S6 逐项落 `src/`，`check_api_freeze.py` 红→绿 | 待 2.0 |
| P3 回收 | 配方等效代码收敛、`DrawerRecipe` 接线下降、迁移指南 | 待 2.0 |
| P4 验收 | §7 全清单机检 + 9 例截图比对 + 全量 161/161 | 待 2.0 |

机器可读台账见 `proposals/v2_semantic_api_todo.json`，每条含 `id` / `quasar` / `frozenGap` / `workaround` / `target` / `owner` / `status` / `acceptance`，解封时逐条勾销。

---

## 7. 验收清单（2.0 解封时逐项机检）

- [ ] `gen_api_freeze.py` 重签 → `api/nova-api-2.0.0.json` 存在、`docs/API_FREEZE.md` 新指纹 ≠ `e3806f07d68ef65d`
- [ ] `check_api_freeze.py` 绿：根层重扫 vs 冻结面逐组全等、命名红线、qmldir、清单指纹
- [ ] 6 条台账 `status` 全 `done`，目标签名与冻结清单逐字一致（`_is_public()` 不排除）
- [ ] `check_a11y.py` 161→162（若新增单例）分类一致、`check_qmllint.py` 0 issue
- [ ] `verify_usage_gallery.py --static` PASS / `--page 38` `ok:true exercised=6 noise=0` / 全量 161/161 PASS
- [ ] `snapshot(1)` 前 `1:0/basic|L1|R1|…` 后 `1:1/basic|L0|R0|…` 前≠后仍成立
- [ ] `output/_probe_basic_dark.png` 与官方 dark 截图逐项比对零差异（青绿 Header + 渐变带、蓝色左抽屉白字、灰色右抽屉、`$dark` 页面 Lorem 折行、圆角容器）
- [ ] 9 份 `.vue` 的 view / class / `show-if-above` / `fit` / `padding` 组合逐项有对应 Nova 声明（`output/_qdrawer_src/` 复核）
- [ ] `DrawerRecipe.qml` 中 `_qs*` / `rightOpen` / 手工宽高绑定行数**下降**（可量化，作为「语义上收」的实证）
- [ ] `gen_usage_demos --check` 幂等、`refactor_usage_harness --check` 131 页、`gen_prompt --check` 同步
- [ ] 迁移指南 + 废弃标注（`// DEPRECATED 1.20`）就位，发布动作由 CSA 执行

---

## 8. 风险与不做清单

| 风险 / 诱惑 | 处置 |
|---|---|
| 为「看起来像 Quasar」在 1.20.0 偷偷加公开成员 | **不做**。冻结指纹会漂移，违反 CSA 定调；本轮只写提案与台账 |
| 把 `view` 做成真 CSS-like 字符串解析全套（含 RTL、SSR、滚动容器） | 2.0 只做 QDrawer Usage 9 例出现的组合，Qt Quick 语境无 1:1 对等的部分继续如实标注，不虚报 |
| S6 直接采用 QML 附加属性（更像 `class`） | 列为备选方案 b，先做可行性验证再承诺，不写进 2.0 必交 |
| 顺手删 `understandingViewProp` / `containerizedQlayout` | 走 §3 废弃两版本周期，不改签名、不立刻删 |
| 把 Gallery 演练条 / 状态行 / `DemoCard` 算进「拼凑」并改造 | 那是门禁契约开销，与组件语义无关，本立项不触碰 |
| 本轮顺带跑全量真机门禁、升版、提交 | 只做轻量门禁复核（冻结 / 静态 / 幂等），全量 161/161 是 2.0 解封时的验收项；commit / push / tag / PyPI 归 CSA |

---

## 9. 交叉引用

- 冻结与解封政策：`docs/API_FREEZE.md` §3 / §5、`api/nova-api-1.20.0.json`、`scripts/gen_api_freeze.py`、`scripts/check_api_freeze.py`
- 缺口发现过程：`docs/USAGE_DEMO_FINDINGS.md` §7.34（B 路配方层与 5 处反打磨）、§7.35（截图复核与 3 处反打磨）、§7.37（语义色板 + elevated/z-order，2.0 待办首次挂账）、`docs/SESSION_HANDOFF.md` 置顶段
- Quasar 法源：`upstream/cache/usage-2.35.5/QDrawer.json`（6 节 / 9 例）、`output/_qdrawer_src/*.vue`（9 份逐字留档）
- 消费侧实现：`examples/_kit/DrawerRecipe.qml`、`examples/drawer_demo/main.qml`、`examples/_kit/DemoHarness.qml`
- 门禁：`scripts/verify_usage_gallery.py`、`scripts/gen_prompt.py`

---

## 10. 实施留痕（2026-12-12 21:2x · CSA「就按节奏实现吧」· 上方正文为立项时点史料，逐字不回改）

**授权**：CSA 2026-12-12 21:19「小诺，就按节奏实现吧！…咱们的目标已经很明确的，在不牺牲性能的前提下，完全对标 Quasar 框架生态，反观基础没打好的就要修正🤝」，并明确 A/B 两路「若只是在演示程序实现时应用，就此作罢」。据此按 §6 的 P0–P4 节奏执行。

**P1 解封**：`src/pyside_nova/__about__.py` `1.20.0 → 2.0.0`；`sync_brand_version.py` 同步 6 枚徽标；README/README_zh 首屏 alt 版本字样同步；`gen_apidocs.py` 等生成器重投影站点活口径。

**P2 组件层实现（S1–S6，9 个公开 prop + 2 个公开方法，零删除零改签名）**：

| 类型 | 新增 | 实现方式（性能口径） |
|---|---|---|
| `NovaLayout` | `view:string`、`bg:string` | `onViewChanged` 只解析一次存私有 `_headerCoversDrawers`，`_scan()` 据此给 header `z=12/0`；`bg` 由 `pageHost.color` 三元取值，无额外绑定层 |
| `NovaHeader` | `elevated:bool`、`bg:string` | 既有 20px 渐变 `Rectangle` 加 `visible: elevated`；`bg` 走 `NovaTheme.semanticBg` 静态 switch |
| `NovaDrawer` | `elevated:bool`、`showIfAbove:bool`、`padding:int`、`bg:string` | `shadowEnabled` 纳入 elevated；`body.anchors.margins: padding`；`showIfAbove` 由宿主 `NovaLayout._collapseIfBelow()` 在宽度跨越时统一兑现（**不挂 `onBelowBreakpointChanged`**，实测那种写法会产生 Binding loop） |
| `NovaScrollArea` | `fit:bool` | 私有 `_applyFit()` 只在 fit 变化/完成时挂一次 `anchors.fill`，`inner.width: flick.width` 不变，不重引入绑定环 |
| `NovaTheme` | `semanticBg(name)`、`semanticText(name)` | 纯 switch 返回静态 color，无对象构造、无绑定重算 |

**P3 配方回收**：`examples/_kit/DrawerRecipe.qml` 删 `_qs*` 8 色板 / `containerizedQlayout` / `pageColor` / `tint` / 3 处 inline component 手工宽高绑定，改为 `view: "hHh Lpr lff"` / `bg` / `elevated` / `showIfAbove` / `fit` 声明式接线；颜色值统一由 `NovaTheme.semanticBg`/`semanticText` 解析。9 例像素与 `stateLine` 契约不变。

**P4 重签与级联**：`gen_api_freeze.py` 重签 `api/nova-api-2.0.0.json`（161 类型，指纹 `e3806f07d68ef65d → 2f9f10d8e1a993cb`）；`resign_chain` 15 生成器中 14 个已重跑（11 成功、2 需 `--apply`/`--dry-run` 参数、2 命中治理闸门）；`governance_rules.json` 登记 `T70-v2-semantic-api-unfreeze-2.0.0` calibration 注记与现行 `frozen_anchors`；章程 §7 追加 2.0 授权注记。

**如实边界（不虚报全绿）**：`parity/archive/governance-baseline-t69.json` 等史料基线**不回改**；archive 前移 / 6 份生成物签名 exact 锚 / `gen_parity_matrix.py`、`gen_parity_breadth.py` 的 `--force-resign` 属 `ratchet_policy.calibration_rule` 的 **D5 独立议题**，须 CSA 另行明示后按 `resign_chain` 执行。本轮只登记 calibration，不覆写史料快照。迁移指南 + `// DEPRECATED 1.20` 标注与发布动作同样归后续/CSA。明细 `proposals/v2_semantic_api_todo.json`（`completedChecks` / `pendingChecks`）+ `docs/USAGE_DEMO_FINDINGS.md` §7.39 + `docs/SESSION_HANDOFF.md` 置顶段。
