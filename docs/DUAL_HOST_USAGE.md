# pyside-nova 双宿主使用说明（PySide6 / Qt6 C++）

> **状态**：1.20.0 · 2026-12-12 定案
> **一句话**：**PySide6 侧已实现、可直接用；Qt6 C++ 侧机制成立但一行代码未写、未验证。**
> **配套**：流程见 `DUAL_HOST_FLOW.html`；决策与止损见 `prescript/PLAN_DUAL_HOST.md`；命名见 `BRAND.md`。

---

## 0. 先分清三层，再谈"怎么用"

| 层 | 名字 | 是否带 Qt 主版本 | 现状 |
| :--- | :--- | :--- | :--- |
| 内核 / 母品牌 | `nova-qml` | 永不带 | 单一源码 `src/pyside_nova/qml/Nova/**`，165 个 QML |
| QML 模块 URI | `Nova.Controls` 等 5 个 | 不带 | 已就位，`qmldir` 齐全，语言无关 |
| PySide6 宿主发行版 | `pyside-nova` | 不带 | **已发布可用**（pip），本文 §1 |
| Qt6 C++ 宿主发行版 | `qt6-nova` | 带 6（宿主 ABI 事实） | **待建**，本文 §2 |

所以"pyside-nova 在 Qt6 环境下如何使用"要拆成两问：**Qt6 的 Python 绑定（PySide6）怎么用** → 已实现；**Qt6 的 C++ 宿主怎么用** → 待建，只能给机制与门槛，不给假装有成品的示例。

---

## 1. PySide6 环境（已实现，可直接用）

### 1.1 环境与安装

| 项 | 值 |
| :--- | :--- |
| Python | `>=3.10` |
| 依赖下限 | `PySide6>=6.12.0`（地板，见 `QT_COMPATIBILITY.md`） |
| 开发 / CI 验证版本 | `PySide6 6.12.1` / `Qt 6.12.1` |
| 本机实测 | PySide6 6.12.1、Qt 6.12.1 |

```bash
pip install pyside-nova          # 从 PyPI
pip install -e ".[dev]"          # 本地开发
```

### 1.2 最小可运行示例

```python
# main.py
import sys
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
from pyside_nova import init_nova

app = QGuiApplication(sys.argv)
engine = QQmlApplicationEngine()
init_nova(engine)          # 必须在 engine.load 之前
engine.load("main.qml")
sys.exit(app.exec())
```

```qml
// main.qml
import QtQuick
import QtQuick.Controls.Basic
import Nova.Services
import Nova.Controls
import Nova.Behaviors

ApplicationWindow {
    visible: true
    color: NovaTheme.page
    Column {
        anchors.centerIn: parent
        spacing: 12
        NovaBtn { text: "Primary action" }
        NovaChip { text: "QML"; removable: true }
        Rectangle {
            width: 140; height: 60; radius: 8
            color: NovaTheme.primary
            NovaRipple { }
        }
    }
}
```

整应用框架可从布局壳起步：`import Nova.Composite.LayoutShell` 后用 `NovaSidebar` 等 12 项组合根。

### 1.3 `init_nova(engine)` 到底做了什么

来自 `src/pyside_nova/__init__.py`，共三件事，**缺一不可**：

1. `engine.addImportPath(QML_ROOT)` —— 把 `.../pyside_nova/qml` 加入 QML 导入路径，使 `import Nova.*` 可解析；
2. `_ensure_runtime()` —— 用 `qmlRegisterSingletonType(NovaRuntime, "Nova.Runtime", 1, 0, "NovaRuntime", factory)` 注册 **Python 侧单例**（工厂式，多引擎安全；不是 `qmlRegisterSingletonInstance`，避免 PySide6 下对象被 QML 树 delete）；
3. `install_input_modality_filter()` —— 安装应用级事件过滤器，维护 focus-visible 输入模态。

> **高频坑**：跳过 `init_nova(engine)` 直接 `engine.load(...)`，Qt 会报 `module "Nova.Controls" is not installed`。

### 1.4 五个模块 URI（现状，冻结面 161 类型）

| URI | 导出数 | 代表内容 | qmldir 位置 |
| :--- | ---: | :--- | :--- |
| `Nova.Controls` | 116 | `NovaBtn` / `NovaCard` / `NovaAvatar` / `NovaIcon` … | `qml/Nova/Controls/qmldir` |
| `Nova.Services` | 16 | `NovaTheme` / `NovaScreen` / `NovaNotify` / `NovaStorage` … | `qml/Nova/Services/qmldir` |
| `Nova.Behaviors` | 13 | `NovaRipple` 等 attached 行为 | `qml/Nova/Behaviors/qmldir` |
| `Nova.Design` | 4 | `NovaIconSet` / `NovaMotion` / `NovaUtils` / `NovaA11y` | `qml/Nova/Design/qmldir` |
| `Nova.Composite.LayoutShell` | 12 | `NovaSidebar` 等组合根 | `qml/Nova/Composite/LayoutShell/qmldir` |

17 个 `pragma Singleton`（`NovaTheme`、`NovaIconSet`、`NovaA11y`、`NovaMotion`、`NovaUtils`、`NovaScreen`、`NovaNotify`、`NovaStorage` 等）直接以 `import Nova.Services` / `Nova.Design` 引用，无需实例化。

### 1.5 Python 侧高频坑位

- **顺序**：`init_nova` 必须在 `engine.load` 之前。
- **图标走在线资源**：`NovaIconSet._providers` 全指向 `api.iconify.design`（本机 jsdelivr 握手失败 000，故已切换）；`NovaIcon` 对在线 SVG 按 `root.color` 追加 `?color=`，自带色在线 SVG 跳过本机失效的 MultiEffect 着色。
- **离线图标通道**：`NovaTheme.iconLocalRoot` 指向本地 SVG 根目录时优先本地；`examples/gallery/main.py` 会检测 `/icons/` 目录注入 `novaIconLocalRoot`。`/icons/` 被 gitignore，通常不存在，故默认在线。
- **演示配图**：avatar / card 演示页用 `cdn.quasar.dev` 在线 URL；本轮已删掉不再使用的本地副本。
- **版本地板**：不要把地板抬到 `>=6.12.1`（理由见 `QT_COMPATIBILITY.md` §1）。
- **判据口径**：`pyside6-qmlcachegen` 只做字节码预编译，**不能**证明无上下文依赖；`check_api_freeze.py` 才是冻结面判据。

### 1.6 验证命令

```bash
python scripts/check_api_freeze.py --quiet     # 161 类型零漂移
python scripts/check_a11y.py --quiet           # 161/161
python scripts/verify_usage_gallery.py --static
python examples/gallery_launch.py --list       # demo 清单与覆盖率
python examples/gallery_launch.py --demo btn_demo
```

---

## 2. Qt6 C++ 环境（待建，机制成立但未验证）

### 2.1 现状声明（实测，勿当成已实现）

| 项 | 实测结果 |
| :--- | :--- |
| C++ 工具链 | **无** cmake / qmake / moc / conan / g++ / ninja |
| 项目 C++ 源文件 | **0** 个 `.cpp` / `.h` / `CMakeLists.txt` |
| C++ 宿主骨架 | 不存在，未编译、未运行、未跑过 PoC |
| 组件层 QML | 165 个，`setContextProperty` 注入 **0 处**，17 个 `pragma Singleton` 已就位 |

结论：**QML 内核具备双宿主能力（语言无关），C++ 宿主是"待建"而非"不可建"**。本节描述的是 Qt 官方标准机制与落地门槛，不是可复制粘贴的成品。

### 2.2 正确的机制：注册同一份 QML，不复制

`qt_add_qml_module`（Qt 6 官方 CMake API）把 5 个真实 URI 指到**同一份** `src/pyside_nova/qml/Nova`，宿主层只做注册与加载：

```cmake
# 示意骨架 · 未经编译验证，参数须按 Qt 6.12 官方文档核对
find_package(Qt6 6.12 REQUIRED COMPONENTS Quick Qml)
qt_add_executable(qt6_nova_host main.cpp)
qt_add_qml_module(qt6_nova_host
    URI Nova.Controls
    VERSION 1.0
    QML_FILES ${NOVA_QML_ROOT}/Controls/NovaBtn.qml
    # 其余 115 个类型按 qmldir 逐项登记，RESOURCES 不得复制组件源码
)
```

`main.cpp` 侧用 `QQmlApplicationEngine` 加载同一个 `main.qml`（`import Nova.Controls` 等 URI 不变）。`qmldir` 已声明 `module Nova.Controls` 且版本 `1.0`，QML 侧**零改动**。

> **不能做的事**：不建 `qt6-nova/qml/` 组件副本、不改 `qmldir`、不改组件源码来"适配 C++"——单一源码是阻断级纪律（方案 §7）。

### 2.3 唯一真实的组件层宿主依赖：`Nova.Runtime`

这是核查中发现的、比"上下文注入"更关键的一点：

- 4 个核心 QML `import Nova.Runtime`：`NovaDialogShell.qml`、`NovaA11y.qml`、`NovaPlatform.qml`、`NovaStorage.qml`；
- 该单例由 PySide 侧 `qmlRegisterSingletonType(NovaRuntime, ...)` 注册，是 **Python `QObject`**（`src/pyside_nova/runtime.py`），提供 `keyboardMode`、`storagePath`、`readBlob` / `writeBlob` / `clearBlob`、`osName` 等属性与槽；
- C++ 宿主必须**提供等价的 `Nova.Runtime` 单例实现**，或 PoC 阶段明确避开依赖它的组件（S1 选的是 `NovaBtn` + `NovaCard` + `NovaTheme`，不碰这 4 个文件）。

这一项应写入 S1 PoC 报告，作为"宿主绑定层各自实现"的具体清单，而不是笼统地说"组件层无依赖"。

### 2.4 D1 离线资源决策门

图标走 `api.iconify.design`、演示配图走 `cdn.quasar.dev`；而 C++ 企业客户（工业 / 汽车 / 军工）常为内网或离线部署，**断网即图标全空，"双宿主渲染一致"直接失效**。Gate 1 必须实测"断网 + `novaIconLocalRoot` 本地图标根"路径，再在两条策略中选一：

1. 开发态在线 + 发行态本地兜底（双轨）；
2. `qt6-nova` 明确只支持离线资源，放弃在线图标卖点。

### 2.5 从"能"到"发布"隔着什么

| 门槛 | 内容 |
| :--- | :--- |
| S0 | 装 C++ 工具链（见 `prescript/GUIDE_CPP_TOOLCHAIN.md`，**本轮只写文档、未安装**） |
| S1 | 证伪型 PoC，≤120 行宿主层，五项判据实测 |
| Gate 1 | CSA 行权 + D1 离线资源实测 |
| S2 / S3 | 仅行权后启动；MIT 边界，不含 Qt 授权 |

流程全图见 `DUAL_HOST_FLOW.html`，阶段出口与止损条件见 `prescript/PLAN_DUAL_HOST.md` §6。

---

## 3. 共享边界（一句话记住）

| 层 | 是否共享 |
| :--- | :--- |
| QML 组件层 `.qml` / `qmldir` / 设计令牌 | **100% 共享，单一源码** |
| 组件契约层 required property / signal / 单例 | **100% 共享** |
| 宿主绑定层 Python `init_nova` / C++ `qt_add_qml_module` + `Nova.Runtime` | 各自实现 |
| 构建分发层 pip / CMake + conan | 各自实现 |

---

## 4. 参考

- `BRAND.md` —— 三层品牌结构与命名约定
- `prescript/PLAN_DUAL_HOST.md` —— 事实基线、决策记录、分阶段路线与止损
- `prescript/ARCHIVE_BRAND_UMBRELLA_A.md` —— 方案 A 三处文案决策存档
- `prescript/GUIDE_CPP_TOOLCHAIN.md` —— S0 工具链安装指南（待执行）
- `QT_COMPATIBILITY.md` —— PySide6 版本地板与验证矩阵
- `API_FREEZE.md` / `api/nova-api-1.20.0.json` —— 161 类型冻结面

> 许可边界：本项目 MIT 原样不动；Qt C++ 商业许可由客户自行向 Qt 官方购置，本项目不含 Qt 授权。
