# Nova 品牌与发行版结构

> **内核唯一，宿主双修。**

**状态**：2026-12-12 定案 · 命名约定与三处文案已落地（`README.md` / `README_zh.md` / `pyproject.toml` / `mkdocs.yml`）
**关联**：`docs/prescript/PLAN_DUAL_HOST.md`（双宿主落地实施方案）、`docs/prescript/ARCHIVE_BRAND_UMBRELLA_A.md`（方案 A 三处文案与决策存档）

---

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
        └── qt6-nova      Qt6 C++ 宿主发行版（CMake + conan 分发，待建）
```

## 分层与共享边界

| 层 | 内容 | 是否共享 |
| :--- | :--- | :--- |
| QML 组件层 | `.qml` / `qmldir` / 设计令牌 | **100% 共享，单一源码** |
| 组件契约层 | required property / signal / 单例 | **100% 共享** |
| 宿主绑定层 | Python 侧注册 / C++ 侧 `qt_add_qml_module` | 各自实现 |
| 构建分发层 | pip / CMake + conan | 各自实现 |

组件层实测无 Python 宿主注入依赖（165 个 QML 中 `setContextProperty` 命中 0，17 个
`pragma Singleton` 已就位），因此 C++ 宿主可直接加载同一份 `Nova.*` 模块 URI；
宿主层与工具链为**待建**而非不可建，落地需先过证伪型 PoC 与离线资源决策门。

## 命名约定

- 内核名 `nova-qml` 与 QML 模块 URI `Nova.*` **永不包含 Qt 主版本号**，承担跨世代的长期身份。
- 发行版名允许包含宿主世代标识（如 `qt6-nova`），用于如实标注其链接的 Qt 主版本 ABI；
  Qt 主版本更替时**另立新发行版名**（如 `qt7-nova`），不对既有发行版改名。
- `pyside-nova` 沿用当年决策不带版本（`PySide6>=6.12.0` 是依赖下限，库可跨 PySide 世代）；
  `qt6-nova` 带 6 是因为 C++ 宿主的 `find_package(Qt6)`、QML 模块注册与 ABI 必须绑定 Qt 主版本，
  属如实描述而非版本承诺。
- 事实基线：Qt 6.12 LTS 于 2026-09 发布，维护期 5 年；Qt 7 官方暂无路线图。

`pyside-nova` 的 2.0 照常作为 Py 发行版里程碑推进，不封版退场；
`nova-qml` 定位为内核 / 母品牌名，不新建与 `pyside-nova` 竞争的「双宿主版」项目。

## 许可边界

> 本文档描述品牌结构，不改变 `pyside-nova` 的许可（MIT）与分发方式。
> Qt C++ 商业许可由客户自行向 Qt 官方购置，本项目不含 Qt 授权。
