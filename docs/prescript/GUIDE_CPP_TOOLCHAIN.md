# S0 前置 · C++ 工具链安装与验证指南

> **状态**：**待执行 · 本轮只写文档、未安装任何工具链**（伙伴 12-12 明确「这项工作往后放一放」）
> **归属**：双宿主流程 S0「工具链与基线对齐」，1 天工作量
> **关联**：`PLAN_DUAL_HOST.md` §6 / `../DUAL_HOST_USAGE.md` §2 / `../DUAL_HOST_FLOW.html`

---

## 0. 为什么现在不装

- 双宿主已定案、路线已明确，但 S0 之前还有更重要的事（伙伴本轮要求先出文档、升版、收口）；
- 安装工具链是**不可逆的环境变更**（Qt C++ 体积大、涉及许可与系统 PATH），应在 S0 正式启动时由 CSA 拍板后一次性做对；
- 本文档把"装什么、装到哪个版本、怎么验收"先固定下来，避免 S0 启动时临时选型。

**本轮边界**：不改任何环境、不装任何包、不建 `qt6-nova` 仓库、不写 C++ 源文件、不动组件层 QML。

---

## 1. 本机现状（12-12 实测）

| 项 | 结果 |
| :--- | :--- |
| `cmake` / `qmake` / `qmake6` / `moc` / `conan` / `g++` / `clang++` / `ninja` | **全部未命中** |
| 项目 `.cpp` / `.h` / `CMakeLists.txt` | **0 个** |
| Python 侧 | PySide6 `6.12.1` / Qt `6.12.1`（`pyside6_nova` 环境） |
| 版本地板 | `PySide6>=6.12.0`；开发/CI 验证 `6.12.1` |
| Qt 6.12 | 2026-09 发布的 LTS，5 年维护期；Qt 7 官方暂无路线图 |

复跑核查：

```bash
command -v cmake qmake qmake6 moc conan g++ clang++ ninja || echo "无 C++ 工具链"
find . \( -name "*.cpp" -o -name "*.h" -o -name "CMakeLists.txt" \) | grep -v /.git/ | wc -l
```

---

## 2. 目标：与 Python 侧对齐的一套工具链

**硬要求只有一条**：C++ 侧的 Qt 主版本 / patch 与 PySide6 侧的 `Qt 6.12.1` 对齐。版本不齐会直接破坏"同一份 QML 双宿主渲染一致"的前提，也让 S1 PoC 结论失去意义。

| 组件 | 用途 | 选型口径 |
| :--- | :--- | :--- |
| Qt 6 C++ SDK（含 `QtQuick` / `QtQml` / `qt_add_qml_module`） | 编译与 QML 模块注册 | **6.12.1**，与 PySide6 侧一致；走 Qt 官方 Online Installer 或 `aqtinstall`（社区 CLI，拉官方分发镜像） |
| CMake | 构建系统，`qt_add_qml_module` 所在层 | Qt 6 官方要求的最低版本（按所装 Qt 的文档核对） |
| C++ 编译器 | 编译宿主 | Windows 用 MSVC Build Tools 或 Qt 安装器自带的 MinGW；须与 Qt SDK 的 ABI 匹配，**不要混用** |
| Ninja（推荐） | CMake 生成器 | 可选，但能显著缩短 PoC 迭代 |
| Conan 2 | 发行阶段依赖分发 | S0 只确认可用即可，S2 才实际建包 |

> **许可提示**：使用 Qt C++ 需遵守 Qt 官方许可（LGPL / 商业），由客户自行向 Qt 官方购置商业授权；本项目 MIT 不含 Qt 授权。工具链安装前请确认所用 Qt 分发渠道与许可口径。

---

## 3. Windows 安装顺序（S0 启动时执行）

1. **装编译器**：MSVC Build Tools（或 Qt 安装器内勾选 MinGW），记下 ABI（如 `msvc2022_64` / `mingw_64`）。
2. **装 Qt 6.12.1 C++ SDK**：勾选与编译器 ABI 匹配的组件，确保含 `Qt Quick`、`Qt Qml`、`Qt Core`、`Qt Gui`。
3. **装 CMake 与 Ninja**，加入 `PATH`；确认 `cmake --version` / `ninja --version` 可用。
4. **对齐环境变量**：`CMAKE_PREFIX_PATH` 指向 Qt 的 `lib/cmake`（或 `qt-cmake` 所在目录）。
5. **验证 Qt 模块**：`qt-cmake` 或 `cmake -DQt6_DIR=...` 能找到 `Qt6::Quick` / `Qt6::Qml`。
6. **Conan 2**（可选）：`pip install conan && conan --version`，仅确认可用。

Linux / macOS 同口径：系统编译器（gcc / clang）+ 对齐版本 Qt 6.12.1 + CMake + Ninja，路径与包名按各平台 Qt 官方文档核对。

---

## 4. S0 出口准则（逐项验收，写进 S0 报告）

| # | 判据 | 通过标准 |
| :--- | :--- | :--- |
| 1 | 工具链齐备 | `cmake` / `qt-cmake` / 编译器 / `moc` 全部可调用 |
| 2 | 版本对齐 | C++ Qt 版本 == PySide6 侧 `Qt 6.12.1` |
| 3 | 空应用编译 | `find_package(Qt6 6.12 REQUIRED COMPONENTS Quick Qml)` + `qt_add_executable` 能编译出一个空 Qt Quick 窗口 |
| 4 | QML 可加载 | 该空应用能加载现网 `examples/gallery/usage_host.qml` 的**参数化精简版**（去掉 demo 清单注入，仅保留 `import Nova.*` 的最小壳） |
| 5 | 模块 URI 核对 | 5 个 `Nova.*` URI 与 `qmldir` 导出清单逐项一致 |

> 注意：判据 3/4 用的是**同一份** `src/pyside_nova/qml/Nova` 文件，不允许复制组件源码到 C++ 侧。

---

## 5. 止损与不做清单

- **止损**：目标平台无法获得与 6.12.1 对齐的 Qt 模块 → 暂停 S0，报告阻塞，不进入 S1。
- **不做**：不建 `qt6-nova/qml/` 组件副本；不改 `qmldir`；不改组件层 QML 去"适配 C++"；不在 S0 阶段写超过空应用的 C++ 业务代码（那是 S1 的 ≤120 行）。
- **不混淆**：`pyside6-qmlcachegen` 只做字节码预编译，**不能**用来证明无上下文依赖；上下文判据是 `check_api_freeze.py` + PoC 阶段的 `check_qml_context.py`。

---

## 6. 与后续阶段的衔接

S0 通过后进入 **S1 证伪型 PoC**（`NovaBtn` + `NovaCard` + `NovaTheme`，`qt_add_qml_module` 注册 2 个 URI，宿主层 ≤120 行），五项实测判据含 **D1 断网 + 本地图标根**；再由 **Gate 1** 由 CSA 行权决定是否进入 S2 发行工程。完整流程见 `../DUAL_HOST_FLOW.html` 与 `PLAN_DUAL_HOST.md` §6。
