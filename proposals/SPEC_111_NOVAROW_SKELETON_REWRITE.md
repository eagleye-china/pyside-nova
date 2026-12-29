# SPEC · #111 布局 Dogfooding — NovaRow 骨架重写方案（方案稿，待 CSA 拍板）

> 状态：**方案阶段 · 12-24 21:0x 按 CSA「按①校准」补红线与去留判据（§3.4 / §4.1 / §5 P1 探针）· 零产品代码改动 · 零账本锚点改动 · 零发布**
> 活动项目：pyside-nova ｜ 目标文件：`examples/controls/toggle_demo/main.qml`
> 事实源：`docs/SESSION_HANDOFF.md`（17:3x 调研成果 / 17:4x 三项闭环）、`docs/ai/api/Nova.Controls.Nova{Col,Grid}.json`、`src/pyside_nova/qml/Nova/Controls/Nova{Row,Col}.qml`、`scripts/verify_usage_gallery.py`
> 现行门禁基线（12-24 20:3x 实测）：`check_api_freeze --quiet` 161 类型零漂移 / 清单指纹 `4e1ffe57aa1352d7`；`check_a11y` 161/161（interactive 44 · semantic 35 · decorative 82）；`verify_usage_gallery --static` PASS。

---

## 0. 范围复述与账实校准（必读，先定性再动手）

**伙伴指令**：「#111 换库骨架，先出个 NovaRow 重写方案」→ 按 §A.1「给编号 → 聚焦该任务先复述范围」，本轮只出方案、不开工。

**#111 原始定义（A.2 现行待办池 12-10 17:3x）**：`toggle_demo` 的 `QtQuick.Layouts` 换库内组件须重写骨架（`NovaRow`/`NovaCol` 是 12 栅格非 Layout 容器）。

**账实不符点（如实标注，不圆场）**：

1. 事实源 `SESSION_HANDOFF.md:593`（12-10 17:4x「三项按节奏闭环」）记载 **#111 已完现**：删 `import QtQuick.Layouts`；顶层 `ColumnLayout` → `Column` + 显式高度；顶栏 `RowLayout` → `NovaRow`×`NovaCol`（cols 5/2/2/3）；主体 → NovaRow 骨架 + anchors（左 248px 固定 + 右 fill）；底栏 `Layout.*` → `width/height`；14 组卡片与交互链零改动、截图目检无走样。同段 ① #113、③ #112 亦闭环。
2. **该成果已随结构重构退场**：`SESSION_HANDOFF.md:396`（12-11 14:3x T101）把 T96 window 深度页转为 page 标杆结构，剥离自带顶栏/导航/底栏、主题改由 `usage_host` 主导。当前文件头注释与 `demo.json.note` 均明示此转换。顶栏既是 `NovaRow`×`NovaCol` 的载体，骨架随剥离一并退场。
3. **当前实况（12-24 20:3x 实测）**：`examples/controls/toggle_demo/main.qml` 共 1004 行，`tier: interactive-handcrafted`、14 节、`snapshot(idx)/exercise(idx)`；骨架为 `Flickable`(演练条) + `Row`(barRow) + `Flickable`(主体) + `Column`(cardsCol) + 节内 `Flow`/`Column`/`Row`，**全文无 `QtQuick.Layouts`、无 `Layout.*`、无 `NovaRow`/`NovaCol`**。即「删 Layouts」目标事实上已由 T101 顺带达成，但「库内组件 Dogfooding」未落地。
4. A.2 待办池仍是 12-10 17:3x 时点版本，未随 17:4x 闭环更新；按「史料不圆场、逐字不回改」，本方案不回改该段，仅在对话与当日日志中做账实校准说明。

**结论**：本次指令实质 = **针对当前 T101 page 标杆结构，重新做一次 NovaRow×NovaCol 骨架 Dogfooding**，而非修复一个未完成任务。方案据此编写。

---

## 1. NovaRow / NovaCol 能力边界（据实现逐字核对，不虚报）

| 维度 | 事实 | 对本方案的含义 |
|---|---|---|
| 根类型 | `Item`（`Nova/Controls/NovaRow.qml`），默认槽即 `Item.data` | 非 `Layout` 容器，**不提供** `Layout.fillWidth` / `Layout.*` 附加属性 |
| 定位机制 | `relayout()` 手动计算 `c.x`/`c.y`；触发 = `onWidthChanged` / `onChildrenChanged` / `Component.onCompleted`；`NovaCol.onColsChanged`/`onOffsetChanged` 回调 `parent.relayout()` | 子项增删、宽度变化可自愈；**高度需消费 `implicitHeight`**，否则父级 Flickable 取不到内容高 |
| 栅格语义 | `NovaCol.width = parent.width * cols / 12`（仅当 `parent instanceof NovaRow`），`offset` 按 `root.width * offset / 12` 右移，`gutter` 四周内边距（`_gutter` 钳制非负且不超父半尺寸） | 12 栅格横向等分；`offset` 在 `relayout` 内同时计入 `x` 与 `cx` 推进 |
| 对齐/换行 | `justify: start\|center\|end\|between`、`align: top\|center\|bottom`、`wrap: bool`、`spacing: real`（默认 `NovaTheme.spacingM`） | `wrap` 分行时 `lineWidths`/`lineHeights` 逐行累计，`implicitHeight = y` |
| 普通子项 | 非 `NovaCol` 子项按自身 `width` 排布，`off = 0` | 可混排，但混排时 `sumW` 与 `justify` 计算不按栅格归一 |
| a11y | `decorative` —— 故意不挂 `Accessible.*` | 换骨架不触碰 a11y 分类（161/161 不变） |
| 冻结面 | 公共属性 4 个（`spacing`/`justify`/`align`/`wrap`）、方法 `relayout()`、无信号 | **新增公共属性/方法 = additive 重签、破坏 161 类型零漂移，禁止**；按 12-12 19:4x B 路口径**允许改私有实现/函数体/内部渲染**（`relayout()` 内部、`_gutter` 钳制、`implicitHeight` 累计等），公开签名逐字不变、冻结指纹不变 —— 此为「反向打磨」唯一出口，详见 §3.4 |

**其余相关事实**：`examples/gallery/main.qml:228+` 已有 `NovaRow`×`NovaCol` 既有范式（4/4/4、3/3/6、4/8、6/6+offset 6），可直接复用写法；`NovaSpace.qml` 自身仍 `import QtQuick.Layouts` 且用 `Layout.fillWidth/fillHeight`（存量事实，不在本方案改动范围，如实标注）。

---

## 2. 三条路线的客观对比

| 路线 | 做法 | 优点 | 代价 / 风险 |
|---|---|---|---|
| **A（推荐）· 定点植入** | 只把「演练条」与「节内横排区」两处改为 `NovaRow`×`NovaCol` 12 栅格；竖向堆叠保留 `Column`/`Flickable` | 12 栅格语义有用武之地；侵入面小；14 节交互链、`cards` 数组、`snapshot`/`exercise` 全部零改动；冻结面/a11y 零漂移 | 演练条 14 个按钮与 12 栅格不整除，须设计分行/分组；节内 `Flow` 换成栅格后换行行为改变，需逐节截图目检 |
| **B · 全量骨架** | `cardsCol` 整体换 `NovaRow`，每行一个 `NovaCol { cols: 12 }` 包一张卡 | 形式最彻底 | `NovaRow` 是**横向**栅格，竖向堆叠属语义错配；`relayout` 只按 `children.length` 分行、`implicitHeight` 需手工传导给 Flickable；1004 行大改，收益低、回归面大 |
| **C · 增强库组件** | 给 `NovaRow` 加 vertical/flow/auto-fill 能力后再平替 | 未来可复用 | **新增公共属性 → additive 重签、161 类型零漂移破防**，违反 #111 既有零漂移口径；须 CSA 明示重签；超出「换库骨架」范围 |

**推荐 A**：在不改冻结面、不改交互链的前提下，让 `NovaRow`/`NovaCol` 在真正需要「12 栅格横向分栏」的位置落地 Dogfooding，避免 B 的语义错配与 C 的冻结面破防。

> **立意校准（CSA 12-24 21:0x「按①校准」）**：Dogfooding 是**手段/探针**，不是目的。事实源口径：`SESSION_HANDOFF.md:55`「为什么要完现 Quasar 组件的 Usage，就是看看咱们创建的组件效果如何」；`:81`（12-12 19:4x）「要求 Dogfooding」+「实现演示程序的另一个目的是反向打磨对应的组件🤝」；`:47`（12-12 21:0x 三层 Dogfooding）「② 实现层已完成：写演示反向打磨 10 处组件真缺陷，全部只动私有实现 / 函数体 / 内部渲染、公开签名逐字不变」。故因果链为 **Dogfooding 真实组装 → 检验组件效果 → 撞到缺陷才反向打磨 → 无需打磨则作罢**；路线 C 属 2.0 解封议题，不得借 Dogfooding 之名扩面。

---

## 3. 推荐路线 A 的改写设计

### 3.1 改写点清单（限 3 处，其余零改动）

| # | 现状 | 目标 | 说明 |
|---|---|---|---|
| ① | 演练条 `Flickable` → `Row { id: barRow; spacing: 6; Repeater { model: 14; NovaBtn } }`（约 230–258 行） | 保留 `Flickable` 横向滚动外壳，内层 `Row` → `NovaRow`，14 个按钮按 **cols 均分 + `wrap`** 或 **分组 `NovaCol`** 承载 | 须解决 14 与 12 栅格不整除；建议 `NovaRow { wrap: true }` + 每按钮 `NovaCol { cols: 2 }`（6 列/行 × 3 行 = 18 容量，14 个占 3 行），或保留 14 个普通子项按自身 width 排布、仅把容器换 `NovaRow`（`spacing` 取代 `Row.spacing`） |
| ② | 主体 `Flickable` → `Column { id: cardsCol; ... }` + 14 × `DemoCard` | **不动** | `NovaRow` 横向语义不适用；`Column` 是 QtQuick 基础定位器，本就非 `QtQuick.Layouts`，不违反 Dogfooding 目标 |
| ③ | 节内 `Flow`/`Row` 横排控件区（如 ① Basic 的 6 色 `NovaToggle`、② With labels 的 4+4） | 选 **2–3 个代表性节** 换 `NovaRow`×`NovaCol`（例：6 色 → `NovaCol { cols: 2 }` × 6；4+4 → `NovaCol { cols: 3 }` × 4 两组） | 逐节验证 `snapshot(i)`→`exercise(i)`→`snapshot(i)` 前≠后；`Flow` 的自动换行改由 `NovaRow.wrap` 承担，宽度绑定改 `cols` |

### 3.2 关键尺寸与绑定约束

- `NovaRow` 必须显式给 `width`（如 `width: parent.width` 或 `anchors { left: parent.left; right: parent.right }`），否则 `relayout()` 中 `root.width` 为 0，`NovaCol.width` 与 `justify` 计算失效。
- 竖向容器需消费 `NovaRow.implicitHeight`（`height: row.implicitHeight`），否则 `Flickable.contentHeight` / `Column` 高度链断裂 —— 这是 `Layout` 容器换基础 Item 最容易踩的坑（与 17:4x「Column + 显式高度」同一口径）。
- 演练条保留 `Flickable { contentWidth: ...; clip: true }`；若 ① 采用 `wrap: true` 多行，则 `contentWidth` 应改为固定 `width`、`contentHeight` 取 `implicitHeight`，并复核条高 44px 是否容纳 3 行（可能需调高条高，属观感改动须目检）。
- `NovaCol.gutter` 取代手写 `spacing`/`margins`；`spacing` 用 `NovaTheme.spacingM` 默认值，避免硬编码 6/8/14 与主题令牌脱节。
- `NovaRow`/`NovaCol` 均 `decorative`，不加 `Accessible.*`；`DemoCard` 的 `pal: appPal` 绑定、`note`/`status` 文本一字不改。

### 3.3 明确不改的部分（红线）

- `page.cards` 数组（`card1`…`card14`）与 14 个 `DemoCard` 的 `id`；
- `snapshot(idx)` / `exercise(idx)` 函数体、`st` 状态对象、`onValueChanged`/`onClicked` 接线、14 个演练按钮的 `page.exercise(index + 1)` 路径；
- `sections` 字面量、`componentName`、`demo.json` 全部字段（静态门禁逐字对齐 `QToggle.json` 14 节）；
- `src/pyside_nova/qml/` 下任何库组件的**公开成员/公开签名**（冻结面 161 类型 / `4e1ffe57aa1352d7` 不变）；
- `NovaSpace.qml` 的存量 `QtQuick.Layouts` 依赖（如实挂账，非本方案范围）。

> **红线校准（CSA 12-24 21:0x「按①校准」）**：原稿「`src/` 下任何库组件禁改」口径过严，会把反向打磨出口一并堵死 —— §1/§3.2 已列 `relayout()` 自愈、`implicitHeight` 传导、`wrap` 分行累计、`_gutter` 钳制、混排 `justify` 等最可能暴露缺陷的点，撞到了却不能修，则本次只剩「落户 + 忠实演示」，不构成反向打磨。现按 12-12 19:4x B 路实证口径校准为：**仅禁新增公共成员/公开签名；私有实现/函数体/内部渲染修复放行**，条件见 §3.4。

### 3.4 红线校准：打磨出口（B 路口径，可证伪）

| 项 | 口径 |
|---|---|
| 禁止 | 新增公共属性 / 方法 / 信号、改既有公开签名、动 `qmldir` / `api/nova-api-*.json` / 生成器模板 → additive 重签、破 161 类型零漂移 |
| 放行 | 仅修 `NovaRow`/`NovaCol` 的**私有实现 / 函数体 / 内部渲染**（如 `relayout()` 内部定位与自愈、`implicitHeight` 累计、`_gutter` 钳制、`wrap` 分行、`justify` 归一），公开签名逐字不变 |
| 验收 | `check_api_freeze.py --quiet` 仍 161 类型零漂移 / `4e1ffe57aa1352d7`；`qmllint -I` 该组件 0 error / 0 warning；`check_a11y` 161/161；全量 161/161 PASS |
| 溯源 | 事实源 `SESSION_HANDOFF.md:86`「B 路证明『零 API 风险 + Dogfooding + 反向打磨』可并行成立；`src/` 4 文件均为私有实现/内部渲染改动，冻结指纹不变」；`:47` 实现层 10 处真缺陷 |

**若撞到的缺陷必须新增公共成员才能修**（如 `vertical` / `flow` / `auto-fill` 能力）→ 属路线 C / 2.0 解封议题，超出 #111 范围，**A 止步并交 CSA 明示重签**，不得借 Dogfooding 扩面。

---

## 4. 判据与验收（沿用现行门禁口径）

| 判据 | 期望 |
|---|---|
| `verify_usage_gallery.py --static` | PASS：`sections` 逐字对齐 / `DemoCard` 数 == 14 / `component` 在冻结面内 / `entry` 齐备 / `function snapshot(`+`function exercise(` 在 / `on[A-Z]` 锚点 ≥ 14 |
| `verify_usage_gallery.py --page 144` | `ok: true`、`exercised: 14/14`（逐节 snapshot→exercise→snapshot 前≠后）、`cards.length == 14`、`sections.length == 14` |
| `qmllint -I src/pyside_nova/qml`（双根口径） | 该文件 0 error / 0 warning（新增必净） |
| `check_qmllint.py` / `check_api_freeze.py --quiet` | 161 类型零漂移、`4e1ffe57aa1352d7` 不变 |
| `check_a11y.py` | 161/161（interactive 44 · semantic 35 · decorative 82） |
| 三象截图目检 | 亮色 / 深空 / 暗色下演练条、各节控件区无走样、无裁切、无零尺寸（沿用 17:4x「截图目检布局无走样」口径） |
| 全量 `verify_usage_gallery.py` | 161/161 PASS、真机失败 0 |

### 4.1 打磨去留判据（A 的成败/止损判据，可证伪）

**目的**（CSA 12-24 21:0x 定调）：A 是为落实 Dogfooding，而 Dogfooding 的目的是**反向打磨组件**；**若组件不需要打磨，就此作罢**。故不把「改完骨架、门禁全绿」当目的，而把「是否撞到组件真缺陷、是否需要私有修复」设为 A 的去留判据，且必须在 P1 结束当场判定，不做全链事后追认。

| 真实组装结果 | 判定 | 动作 |
|---|---|---|
| 撞到组件真缺陷，且可**只修私有实现/函数体/内部渲染** | 反向打磨兑现，A 成立 | 按 §3.4 修库组件私有实现，冻结指纹 `4e1ffe57aa1352d7` 零漂移、六项门禁全绿；照常写当日 memory 记账，**不销号、发布归 CSA** |
| 平替零缺陷、`NovaRow`/`NovaCol` 行为完全达标 | 组件已打磨到位，打磨目的落空 | **就此作罢**：不铺开 P2/P3、不改产品代码、不销号；方案留档为「组件经真实组装验证无需打磨」实证，仅当日日志记一笔 |
| 撞到缺陷但必须新增公共成员才能修 | 属路线 C / 2.0 解封 | **A 同样止步**，交 CSA 明示重签，不借 Dogfooding 扩面 |

如实标注：门禁全绿只证明「消费侧改写无回归」，**不等于**组件被打磨；反向打磨成立的唯一凭据是「真实组装暴露缺陷 → 私有实现修复 → 公开签名与冻结指纹零漂移」。

---

## 5. 分批实施步骤（待 CSA 拍板后执行，本轮不动手）

1. **P1 · 一次性探针（决定去留）**：只做最小一处 —— 演练条 `Row` → `NovaRow`，14 按钮「普通子项按自身 width 排布」，绑定显式 `width`、消费 `implicitHeight`、`gutter`/`spacing` 按主题令牌；跑 `--static` + `--page 144` + `qmllint -I` + 真机截图三象目检。**当场按 §4.1 三分法判定「打磨 / 作罢 / 转 C」并落账**：判定「作罢」或「转 C」即止步，不进入 P2；判定「打磨」则按 §3.4 修私有实现、复核指纹零漂移后继续。
2. **P2 · 代表性 2–3 节**（仅 P1 判定「打磨/继续」后）：`Flow` → `NovaRow`×`NovaCol`，逐节核 `snapshot/exercise` 与状态行；三象截图目检。若 P1 判「作罢」，本节不执行，方案按 §4.1 留档。
3. **P3 · 全链复核**（同上前提）：六项门禁 + 全量 161 页；如实记录噪声与告警净变化（对照 git HEAD）。
4. **P4 · 账本**（同上前提）：仅在交付后按「交付即记账」写当日 memory、并据 A.3 判断是否需要更新活动项目快照源 + 重投影；**发布动作一律归 CSA**。若 P1 判「作罢」，改为仅记一笔「经真实组装验证无需打磨，A 就此作罢」，零代码改动、零销号。

---

## 6. 边界

- 本方案为**文档交付**：零产品代码改动、零生成器/快照源改动、零账本锚点改动、零销号。
- 零 commit / push / tag / 升版 / PyPI / 站点发布；改动全留工作树。
- 冻结面 `2.0.0` / 161 类型 / `4e1ffe57aa1352d7` / Gate 1 + R4 不变；新增 pyside-nova 公共类型需 CSA 明示重签。
- 史料段逐字不回改；A.2 待办池 12-10 17:3x 时点段不回改，账实校准仅在对话与当日日志说明。
- **校准项（12-24 21:0x）**：红线按 §3.4 仅禁新增公共成员/公开签名，私有实现修复按 B 路口径放行；A 的去留由 §4.1「打磨去留判据」在 P1 当场裁定，判「作罢」即零代码改动、零销号、零发布。本次校准为**方案文档改动**，零产品代码、零账本锚点、零生成器/快照源改动；冻结面 `4e1ffe57aa1352d7` 不变。
