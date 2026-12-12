# Nova 品牌伞（方案 A）· 三处文案 · 定案 v1.1

**状态**：**2026-12-12 已定案 · 三处文案已落地**（下文本稿的 old→new 对照作为决策存档逐字保留）
**日期**：2026-12-12
**归档**：`pyside-nova/docs/prescript/ARCHIVE_BRAND_UMBRELLA_A.md`
**关联**：`Nova双宿主发行版落地实施方案.md` V2.0（归档 `docs/prescript/PLAN_DUAL_HOST.md`）· 命名约定见本稿 §1

> **落地记录（12-12 16:0x）**：方案 A 三处文案已在 `pyside-nova` 落地——
> `README.md` / `README_zh.md` 增品牌伞两行；`pyproject.toml` 的 `description` 扩句（`name` 不动）；
> `mkdocs.yml` 的 `site_description` 改为「双宿主发行版矩阵中的 PySide6 宿主版」；
> 新增独立品牌说明页 `docs/BRAND.md`（含三层结构、共享边界与命名约定）。
> 同轮版本号升至 **1.20.0**（`__about__.py`、两处 logo `alt`、`api/nova-api-1.20.0.json`、
> `docs/API_FREEZE.md`、生成器版本印记重投影），发布动作（commit / push / tag / PyPI）由 CSA 执行。

---

## 1. 命名约定（先定规则，再写文案）

| 层 | 名字 | 主版本号 | Qt 7 世代 |
| :--- | :--- | :--- | :--- |
| 内核 / 母品牌 | `nova-qml` | **不带**（永不带） | 仍适用 |
| QML 模块 URI | `Nova.Controls` / `Nova.Design` / `Nova.Services` / `Nova.Behaviors` / `Nova.Composite.LayoutShell` | 不带 | 仍适用 |
| PySide6 宿主发行版 | `pyside-nova` | 不带（沿用当年决策） | 仍适用 |
| Qt6 C++ 宿主发行版 | `qt6-nova` | 带 6（宿主世代事实） | 另立 `qt7-nova`，**不改名** |

**约定正文（建议写入品牌说明页）**：

> 内核名 `nova-qml` 与 QML 模块 URI `Nova.*` 永不包含 Qt 主版本号，承担跨世代的长期身份。
> 发行版名允许包含宿主世代标识（如 `qt6-nova`），用于如实标注其链接的 Qt 主版本 ABI；
> Qt 主版本更替时**另立新发行版名**（如 `qt7-nova`），不对既有发行版改名。
> 事实基线：Qt 6.12 LTS 于 2026-09 发布，维护期 5 年；Qt 7 官方暂无路线图。

**为什么 `qt6-nova` 不违背当年否掉 `pyside6-nova` 的理由**：`PySide6>=6.12.0` 是依赖下限，库可跨 PySide 世代，写 6 是自我锁死；C++ 宿主的 `find_package(Qt6)`、QML 模块注册与 ABI 必须绑定 Qt 主版本，写 6 是如实描述。跨世代身份由内核名承担，发行版名可随世代更替。

---

## 2. 三处文案（精确 old → new）

### 文案一 · README 标题区（`README.md` + `README_zh.md`）

**只增两行，不改动任何原有描述**（`for PySide6` 是 pyside-nova 发行版的准确说明，保留）。

`README.md` 现状：
```markdown
# pyside-nova

> **pyside-nova is the Quasar of the QML world.**
> **pyside-nova，QML 世界的 Quasar.**

**An enterprise-grade, cross-platform Qt Quick component library for PySide6.**
*Inspired by Quasar · Built on Qt Quick for PySide6.*
```

改为（在两句 Quasar 之后插入两行）：
```markdown
# pyside-nova

> **pyside-nova is the Quasar of the QML world.**
> **pyside-nova，QML 世界的 Quasar.**
>
> **Nova — one QML core, two host distributions: PySide6 and Qt6 C++.**
> **Nova · 同一套 QML 内核，PySide6 与 Qt6 C++ 双宿主发行版。**

**An enterprise-grade, cross-platform Qt Quick component library for PySide6.**
*Inspired by Quasar · Built on Qt Quick for PySide6.*
```

`README_zh.md` 同位置插入同一组两行（顺序按中文版习惯可中文在前）。

> 说明：品牌伞句用 `> ` 引用块，与现有 Quasar 句同层级；不新增徽章、不改 logo、不动 `alt` 文本。

---

### 文案二 · `pyproject.toml` 的 `description`

**`name` 字段不动**（`name = "pyside-nova"` 原样保留）。

现状：
```toml
description = "pyside-nova is the Quasar of the QML world — an enterprise-grade Qt Quick component library for PySide6."
```

改为：
```toml
description = "pyside-nova is the Quasar of the QML world — an enterprise-grade Qt Quick component library for PySide6, sharing one QML core with the Qt6 C++ host distribution."
```

可选（不阻断）：`keywords` 增补 `"qt6"` / `"dual-host"`；`dependencies` 保持 `PySide6>=6.12.0` 不动。

> 说明：只改一句话，不改包名/版本/依赖/作者/分类器，构建产物与 PyPI 元数据字段结构零变化。

---

### 文案三 · 文档站与品牌说明（三层结构）

**3a. `mkdocs.yml` 的 `site_description`**（`site_name` / `site_url` / `repo_name` 全部不动）

现状：
```yaml
site_description: 面向 PySide6 的企业级 QML 组件库（对标 Quasar Framework）
```
改为：
```yaml
site_description: Nova 双宿主发行版矩阵中的 PySide6 宿主版 — 企业级 QML 组件库（对标 Quasar Framework）
```

**3b. 新增独立品牌说明页 `docs/BRAND.md`**（不改 `docs/index.md` 等可能由生成器管理的首页）

```markdown
# Nova 品牌与发行版结构

> **内核唯一，宿主双修。**

Nova 是 QML 组件内核的母品牌。同一套 QML 组件源码只存在一份，由两个宿主发行版共享，
不因宿主语言不同而复制或分叉。

```text
Nova（内核 / 母品牌，内核名 nova-qml）
└── Nova.* 模块 URI（5 个，语言无关）
    ├── Nova.Controls
    ├── Nova.Design
    ├── Nova.Services
    ├── Nova.Behaviors
    └── Nova.Composite.LayoutShell
        │
        ├── pyside-nova   PySide6 宿主发行版（pip 分发，本站）
        └── qt6-nova      Qt6 C++ 宿主发行版（CMake + conan 分发）
```

| 层 | 内容 | 是否共享 |
| :--- | :--- | :--- |
| QML 组件层 | `.qml` / `qmldir` / 设计令牌 | **100% 共享，单一源码** |
| 组件契约层 | required property / signal / 单例 | **100% 共享** |
| 宿主绑定层 | Python 侧注册 / C++ 侧 `qt_add_qml_module` | 各自实现 |
| 构建分发层 | pip / CMake + conan | 各自实现 |

**命名约定**：内核名与模块 URI 永不包含 Qt 主版本号；发行版名允许包含宿主世代标识
（`qt6-nova`），Qt 主版本更替时另立新发行版名，不对既有发行版改名。
事实基线：Qt 6.12 LTS（2026-09 发布，5 年维护期），Qt 7 官方暂无路线图。

> 本文档描述品牌结构，不改变 `pyside-nova` 的许可（MIT）与分发方式。
> Qt C++ 商业许可由客户自行向 Qt 官方购置，本项目不含 Qt 授权。
```

> 说明：新增独立页而非改首页，避开文档站生成物与 `nav` 门禁；是否挂入 `mkdocs.yml` 的 `nav`
> 待确认后再动（属第四处改动，不在本版三处之内）。

---

## 3. 明确不动的部分（落地时遵守的纪律）

- `pyproject.toml` 的 `name` / `dependencies` / `authors` / `classifiers`
- README 的 logo 路径、徽章、`for PySide6` 描述句（仅两处 `alt` 版本印记随升版同步 v1.19.0→v1.20.0）
- `mkdocs.yml` 的 `site_name` / `site_url` / `repo_url` / `repo_name` / `nav`
- `docs/index.md` 等首页（新增独立 `docs/BRAND.md` 而不改首页）
- 仓库名 `eagleye-china/pyside-nova`、PyPI 包 `pypi.org/project/pyside-nova/`、`import pyside_nova`
- LICENSE（MIT 原样不动）

> **状态更新**：落地时本轮已升版至 1.20.0，原「零发布状态（v1.19.0 / HEAD `751ed38`）」不再成立；
> 但 **commit / push / tag / PyPI 发布动作仍由 CSA 执行**，本轮不做提交或推送。

---

## 4. CSA 确认结果（2026-12-12 全部定案）

- [x] **采纳 `qt6-nova`**（带世代标识、更响亮；起点 Qt 6.12.1，C++ 宿主 ABI 绑定 Qt 主版本属如实描述）
- [x] **`nova-qml` 定位为内核 / 母品牌名**（而非新建与 `pyside-nova` 竞争的"双宿主版"项目）
- [x] **`pyside-nova` 2.0 作为 Py 发行版里程碑照常推进，不封版退场**
- [x] **三处文案已由小诺落地**；`docs/BRAND.md` 暂不挂入 `nav`（新增独立页，避开首页与 nav 门禁），后续另议
