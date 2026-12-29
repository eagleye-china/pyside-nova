# SPEC · #112 跨仓 NovaSegment 接入方案（方案稿，待 CSA 拍板）

> 状态：**方案阶段 · 12-28 20:0x · 零产品代码改动 · 零账本锚点改动 · 零销号 · 零发布**
> 活动项目：pyside-nova ｜ 跨仓对象：`pyside-orbit` ｜ 目标组件：`NovaSegmented`（「三象 / Trinity」）
> 事实源：根 `PROMPT.md` §A.2（12-10 17:3x 现行待办池）、`docs/SESSION_HANDOFF.md`（12-10 17:3x 调研成果 / 17:4x 三项闭环 / T101 转 page 标杆）、`pyside-orbit/src/pyside_orbit/qml/Nova/Orbit/Controls/NovaSegmented.qml`、`examples/gallery/usage_host.qml`、`examples/gallery_launch.py`、`pyproject.toml`、`scripts/verify_usage_gallery.py`
> 现行门禁基线（12-28 20:0x 实测）：`check_api_freeze --quiet` 161 类型零漂移 / 清单指纹 `4e1ffe57aa1352d7`；`check_a11y` 161/161；`verify_usage_gallery --static` PASS；`gen_prompt.py --check` 同步 ✓（指纹 `995802548e7b`）；pyside-orbit HEAD `1e7dc55` / `0.5.0`、工作树 clean。

---

## 0. 范围复述与账实校准（必读，先定性再动手）

**伙伴指令**：「#112 接入 NovaSegment 先出个方案」→ 按 §A.1「给编号 → 聚焦该任务先复述范围」，且明确「先出个方案」，故本轮**只出方案、不开工、零产品代码改动、零销号、零发布**。

**#112 原始定义（根 `PROMPT.md` §A.2 · 12-10 17:3x）**：「③ **#112 接入 NovaSegment** —— orbit `NovaSegmented`，跨仓依赖须 CSA 拍板。」

**账实校准（如实标注，不圆场）**：

1. **17:3x 调研成果**（`SESSION_HANDOFF.md:626`）：全工作区唯一 QML 真身为 `pyside-orbit/src/pyside_orbit/qml/Nova/Orbit/Controls/NovaSegmented.qml`（「三象 / Trinity」分段选择器；受控 `modelValue` + `options` + `valueChanged(var)`，内部复用 `NovaBtn` 命中区 + `NovaIcon` + `NovaFocusRing`，坑位 70 array-like 兜底）；pyside-nova 仓无此件，画廊要用须改 `main.py` 走 `init_orbit()`（自动 `init_nova` + 双根，坑位 42）并挂 orbit QML import 根 —— **跨仓依赖、须 CSA 拍板**。
2. **17:4x 已完现**（`SESSION_HANDOFF.md:604`）：「③ #112 跨仓 NovaSegment 接入：顶栏接 `NovaSegmented`『三象』（亮色/深空/暗色，真身 orbit）；`main.py` / `verify_offscreen.py` 由 `init_nova` → `init_orbit()`（自动 init_nova + 双根，坑位 42），受控 `modelValue` + `valueChanged` → `st.applyTheme()` → `NovaTheme.setDark()`。边界：NovaTheme 只明/暗二面，深空无独立令牌（色板归 forge AppTheme），只演示受控切换、不虚报配色（verified 三象 options=3、受控驱动暗色）。」同段 ① #113、② #111 亦闭环。
3. **该能力未退场，且随 T101 上收到统一宿主**（与 #111 顶栏退场不同）：`examples/gallery_launch.py:35,194` 已 `from pyside_orbit import init_orbit` → `init_orbit(engine)`（自动 `init_nova` + 双根）；`examples/gallery/usage_host.qml:11` `import Nova.Orbit 1.0`、`:165-178` `NovaSegmented { id: themeSegment; modelValue: host.themeMode; options: host.themeOptions; onValueChanged: host.themeMode = code; host.applyTheme(code) }`；`:77-84` `applyTheme()` → `appPal.mode = code` + `NovaTheme.setDark(code !== "light")` + `NovaTheme.setBrand(appPal.primary)` + `syncSystemTitleBar(code)`；`:106-111` `themeOptions` 三档 `亮色/深空/暗色`。`pyproject.toml:35` 已声明 `[project.optional-dependencies] orbit = ["pyside-orbit>=0.2"]`、`:80` `pythonpath = ["../pyside-orbit/src"]`。跨仓依赖在现行统一宿主 + 全量门禁路径中**已经成立并长期运行**。
4. **退场留残影（如实挂账）**：T101 转 page 标杆剥离 `toggle_demo/main.qml` 自带顶栏后，该页 `NovaSegmented` / `themeSegment` 已不在（全文仅 64/77 行注释提及），但 `st.themeMode` / `st.themeOptions` / `st.applyTheme()`（`:64-81`）仍留在状态对象；`examples/controls/toggle_demo/verify_offscreen.py:120-121,219` 仍按旧顶栏求值 `st.themeOptions.length` / `themeSegment.modelValue` 并断言 `seg_driven`。同一页 `main.py` / `verify_offscreen.py` 仍走 `init_orbit()`。按「退场不留残影」账本纪律，这是**唯一可清理的实质残留**，但不属于「接入」本身。
5. **A.2 待办池**仍是 12-10 17:3x 时点版本，未随 17:4x 闭环更新；按「史料逐字不回改」，本方案不回改该段，仅在对话与当日日志做账实校准说明。

**结论**：#112 与 #111 同属「A.2 时点段未同步闭合」，但 **#112 成果未退场**——`NovaSegmented` 三象受控切换已由统一宿主 `usage_host.qml` 承载并随全量 161 页门禁运行。故本次实质不是「从零接入」，而是**核对跨仓依赖现状、清理退场残影（可选）、并由 CSA 决定是否销号**。

---

## 1. 事实源与跨仓依赖现状（逐项核对，不虚报）

| 维度 | 事实 | 证据 |
|---|---|---|
| 组件真身 | `pyside-orbit/src/pyside_orbit/qml/Nova/Orbit/Controls/NovaSegmented.qml`（324 行），`import Nova.Controls` / `Nova.Services` / `Nova.Behaviors`，`Accessible.role: RadioButton`（单一 radio 语义） | 真机文件实读 |
| 受控契约 | `modelValue: var`（单值）、`options: var`（`[{label,value,icon,disable}]` 或标量）、`signal valueChanged(var value)`、`select(value)` / `clear()`；写回由宿主承担 | `NovaSegmented.qml:59-61,82,154-164` |
| 交互复用 | 命中区用 `NovaBtn { variant:"flat"; opacity:0; Accessible.ignored:true }` + `hoverMa`（`acceptedButtons: Qt.NoButton` 只探 hover）+ `NovaFocusRing`；`_` 私有 `_hovered` 不进冻结面 | `:67-70,262-277,314-323` |
| 坑位 70 兜底 | `_items` 同时接受真 JS 数组与 array-like（读 `.length` 逐项取），Python QVariantList 注入无需预转换 | `:84-107` |
| 双根注册 | `pyside_orbit.init_orbit(engine)` 自动先 `init_nova(engine)` 再 `engine.addImportPath(orbit QML_ROOT)`，单引擎同时拿 `Nova.*` + `Nova.Orbit.*`（坑位 42） | `pyside-orbit/src/pyside_orbit/__init__.py:65,89`；`pyside-nova/src/pyside_nova/__init__.py:60-71` |
| 跨仓依赖声明 | `pyproject.toml` `[project.optional-dependencies] orbit = ["pyside-orbit>=0.2"]`；`[tool.pytest.ini_options] pythonpath = ["../pyside-orbit/src"]`；生产安装用法 `pip install "pyside-nova[orbit]"` | `pyproject.toml:31-35,76-80` |
| pyside-nova 冻结面 | 本仓无 `NovaSegmented`，接入不改冻结面；161 类型 / `2.0.0` / `4e1ffe57aa1352d7` 不变；`check_a11y` 161/161 不变 | `check_api_freeze.py --quiet` / `check_a11y.py` 实测 |
| 配色边界 | `NovaTheme` 仅明/暗二面，`setDark(code !== "light")`；深空档的色板由 `DemoPalette`/`AppTheme` 提供（`appPal.mode = code`），**不虚报 NovaTheme 有独立深空令牌** | `usage_host.qml:77-84`、`toggle_demo/main.qml:71-81`、`SESSION_HANDOFF.md:604` |

> **跨仓依赖的「须 CSA 拍板」如何界定**：17:3x 时点「须拍板」的对象是**在 pyside-nova 画廊引入 pyside-orbit 运行时依赖**。该依赖已于 17:4x 落地并由 `pyproject.toml` `[orbit]` extras 与 `gallery_launch.py` 正式化，至今随全量门禁稳定运行。因此本轮需 CSA 拍板的是**销号与残影处置口径**，而非是否允许引入跨仓依赖（既成事实）；若 CSA 希望把依赖升级为 pyside-nova 强制依赖或把 `NovaSegmented` 吸纳进本仓冻结面，则属新的独立议题，见 §2 路线 C。

---

## 2. 三条路线的客观对比

| 路线 | 做法 | 优点 | 代价 / 风险 |
|---|---|---|---|
| **A（推荐）· 账实校准 + 销号归档** | 不改任何产品代码；把 #112 17:4x 已完现、现行宿主承载、跨仓依赖声明的实证写当日 memory 与账本，按 CSA 口径销号并标注归档；`toggle_demo` 残留由账本如实挂账 | 零代码风险、零回归面；与 #111 同范式收口 A.2 时点欠账；冻结面/门禁零漂移 | 不清理 `toggle_demo` 顶栏退场残影（历史脚本仍存，如实挂账） |
| **B · 残影清理（可选，独立小步）** | 在 A 基础上，把 `toggle_demo/main.qml` 已无 UI 承载的 `st.themeMode`/`themeOptions`/`applyTheme`（`:64-81`）及 `verify_offscreen.py` 对 `themeSegment` 的旧求值（`:120-121,219`）校准为统一宿主口径或移除，并复核 `verify_offscreen.py` 实跑 | 兑现「退场不留残影」纪律；消除潜在脚本失效 | 改动 `examples/` + 专项验证脚本，需额外跑 `verify_offscreen.py` 与全量门禁；属**清理**而非「接入」，须 CSA 明示才做 |
| **C · 依赖升格 / 吸纳组件** | 把 `pyside-orbit` 升为 pyside-nova 强制依赖，或把 `NovaSegmented` 复制/吸纳进 `pyside-nova` 冻结面（161 → 162 类型） | 消除跨仓运行时依赖 | **additive 重签、破 161 类型零漂移**；且违背「全工作区唯一真身在 orbit」定位，属 2.0 解封议题，不得借 #112 之名扩面 |

**推荐 A**：#112 的实质目标已落地且现行有效，无需二次施工；以账实校准 + 销号归档收口，把 B 作为 CSA 可选独立小步、C 明确排除在本议题外。

---

## 3. 推荐路线 A 的执行与验收（待 CSA 拍板后执行，本轮不动手）

### 3.1 执行步骤

1. **不改产品代码**：`examples/gallery_launch.py` / `usage_host.qml` / `toggle_demo/main.qml` / `pyproject.toml` / `src/` 全部零改动。
2. **账本同步（按 §A.3）**：当日 memory 追加 #112 账实校准与销号记录；如 CSA 拍板销号，根 `PROMPT.md` 置顶追加销号段 + §A.2 归档条目（标注「CSA 结案特例 · 议题结案」或按真实交付口径，由 CSA 定），`pyside-nova/docs/SESSION_HANDOFF.md` 追加对应现行段 → `gen_prompt.py` 重投影 → 同步根 §1 指纹。
3. **现行待办池校准**：#112 出池后，A.2 12-10 17:3x 三项中仅剩 **① #113 hover 死气沉沉（重点）**；A.2 原时点段逐字不回改。

### 3.2 验收判据（沿用现行门禁口径）

| 判据 | 期望 |
|---|---|
| `check_api_freeze.py --quiet` | 161 类型零漂移 / `4e1ffe57aa1352d7` |
| `check_a11y.py` | 161/161（interactive 44 · semantic 35 · decorative 82） |
| `verify_usage_gallery.py --static` / `--page 143` | PASS / `ok:true, exercised:14, messages:0, noise:0` |
| `gen_prompt.py --check` | 同步 ✓（重投影后指纹一致） |
| 三象实证（只读复核） | `usage_host.qml` `themeOptions` 3 档、`NovaSegmented` 受控管道、`applyTheme` 同步 `appPal.mode`/`NovaTheme.setDark`/`setBrand`；深空独立色板归 `DemoPalette`、不虚报 NovaTheme 令牌 |
| 全量真机门禁 | 161/161 PASS、真机失败 0、噪声 0（如仅记账，沿用 P3 实测结论并复核静态项即可） |

### 3.3 若 CSA 选 B（残影清理）的附加判据

- `examples/controls/toggle_demo/verify_offscreen.py` 实跑 PASS（14/14 + 三象 + Qt 0/0/0 + 截图目检；须先核对该脚本现行是否仍与 T101 page 标杆兼容）；
- 改动文件 `qmllint -I` 0 error / 0 warning（新增必净）；
- 全量 161/161 PASS、冻结面零漂移、告警零新增。

---

## 4. 边界与待 CSA 拍板项

- 本方案为**文档交付**：零产品代码改动、零生成器/快照源改动、零账本锚点改动、零销号。
- 零 commit / push / tag / 升版 / PyPI / 站点发布；改动全留工作树。
- 冻结面 `2.0.0` / 161 类型 / `4e1ffe57aa1352d7` / Gate 1 + R4 不变；史料段与 A.2 12-10 17:3x 时点段逐字不回改。
- `check_qmllint.py` 6 类超预算为存量挂账（1079 warning / 0 error），非本议题引入。

**请 CSA 拍板**：① 按推荐 A 做账实校准 + 销号归档（并定销号标注口径：真实交付 vs CSA 结案特例）；② A + B 一并清理 `toggle_demo` 退场残影；③ 其他口径（含是否另立 C 类 2.0 解封议题）。
