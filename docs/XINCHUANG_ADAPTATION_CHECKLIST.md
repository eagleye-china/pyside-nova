# 信创适配清单：pyside-nova × 银河麒麟 / 统信 UOS

> 12-17 · S1 摸底阶段产物（对应 `nova-shizi/docs/DESIGN_PROPOSAL_HANZI_CULTURE.html` §6）
> **状态：摸底清单 + 本机 Linux 侧静态实证，不含麒麟 / UOS 实机验证，不得据此宣称「已适配」。**

## 0. 结论先行

pyside-nova 是纯 Qt Quick / PySide6 组件库（`Python ≥ 3.10`、`PySide6 ≥ 6.12`，元数据声明 `POSIX::Linux`，CI 覆盖 Win + Linux），**无 Windows 专有 API**，银河麒麟 V10 / 统信 UOS 同为 Linux 桌面，路线天生通；信创桌面最缺的恰是「成套、可换肤、带 a11y 契约的企业级 Qt Quick 组件库」，对应本库 155 类型 + 主题令牌 + 冻结面门禁。

但要分清 **「能跑」** 与 **「能交付」**：目前只完成 S1 摸底，四个真实缺口未闭合 —— ① 国产 CPU 架构的 PySide6 wheel；② 中文字体回退链与输入法；③ 零麒麟 / UOS 实机验证；④ deb / rpm 与应用商店规范属发布动作，受零发布边界。

## 1. 目标系统版本矩阵

| 目标 | 版本基线 | 内核 / 桌面 | 备注 |
|---|---|---|---|
| 银河麒麟桌面操作系统 V10 | SP1 / SP3（含 SP1 2403 更新） | Linux 4.19 / 5.4+，UKUI | 政企存量最大，arm64 与 x86_64 双发行 |
| 银河麒麟高级服务器 V10 | SP3 | Linux 4.19，可装 UKUI | 服务端部署形态，无桌面时不适用本库 |
| 统信 UOS 桌面专业版 | 20 / 1050 起 | Linux 5.x，DDE（Deepin Desktop Environment） | 应用商店为 `.deb` + 玲珑（linglong）双形态 |
| 统信 UOS 家庭版 | 21+ | DDE | 非央企主场景，仅作兼容性参考 |

**共同点**：均为 glibc 系 Linux 桌面、X11 / Wayland 混用、系统 Qt 多为 Qt 5.11~5.15 —— 与本库要求的 Qt 6 不同，**不得直接链接系统 Qt5**，须自带 PySide6 的 Qt 6 运行时或独立安装 Qt 6。

## 2. CPU 架构与 PySide6 wheel 矩阵（核心缺口）

| 架构 | 代表 CPU | PySide6 官方 wheel | 风险 / 处置 |
|---|---|---|---|
| x86_64 | 兆芯 KX-6000 / 海光 C86 | ✅ 有（`PySide6_*_x86_64.whl`） | 最低风险，可作首个实机靶场 |
| aarch64 (arm64) | 飞腾 FT-2000/4、腾锐 D2000；鲲鹏 920 | ⚠️ 官方 wheel 覆盖有限（多为 manylinux aarch64 版，需核版本 ≥ 6.12） | 需核实麒麟源 / 统信源是否提供 PySide6 6.12+；否则源码构建（shiboken6 + PySide6，耗时且需 clang / llvm） |
| loongarch64 | 龙芯 3A5000 / 3A6000（LA464/LA664） | ❌ 基本无官方 wheel | 大概率走龙芯源系统包或源码构建；**本轮明确标为未解决** |
| mips64el | 龙芯 3A4000 及更早 | ❌ | 存量系统，建议不纳入首轮目标 |

**判断**：x86_64 靶场可立即推进；arm64 需先做「源上是否有 PySide6 6.12+」核查；loongarch64 属硬缺口，不能靠文档承诺。

## 3. Python / PySide6 / Qt 版本对应

| 项 | 本库要求 | 麒麟 V10 常见自带 | 统信 UOS 常见自带 | 处置 |
|---|---|---|---|---|
| Python | ≥ 3.10 | 3.7 / 3.8（部分 3.9） | 3.7~3.11 | 系统 Python 常不达标 → venv / pyenv / 独立 runtime，不改系统 Python |
| PySide6 | ≥ 6.12 | 多为无 / 6.4 以下 | 多为无 | 随应用分发离线 wheel + 依赖，禁止依赖系统包版本 |
| Qt | Qt 6（随 PySide6） | 系统 Qt 5.11~5.15 | 系统 Qt 5.15 | 运行时隔离（`QT_QPA_PLATFORM`、插件路径），避免 Qt5/Qt6 混链 |
| 平台插件 | `libqoffscreen.so` / xcb / wayland | 需核 | 需核 | offscreen 取证是 S2 的最小可判定项 |

## 4. 中文字体回退链与输入法（汉字书写类应用敏感）

**字体**（Linux 默认无宋体，汉字书写类应用对此极敏感）：
- 建议回退链：`Source Han Serif SC / Noto Serif CJK SC`（宋体）→ `Source Han Sans SC / Noto Sans CJK SC`（黑体）→ 系统 `WenQuanYi` → `sans-serif`；
- 应用内 88px 宋体汉字、诗句大字、田字格笔顺依赖衬线字形，须在麒麟 / UOS 上实测 `QFontDatabase.families()` 与 `fc-match "SimSun"` 的回退结果；
- 字形资产（甲骨文/金文/小篆）当前在 `nova-shizi/scripts/culture_data.py` 仅为**文字描述**，无矢量字库，与信创字体链无耦合。

**输入法**：fcitx5（+ `fcitx5-chinese-addons`）/ 小企鹅、ibus-libpinyin；Qt 6 需 `libfcitx5platforminputcontextplugin.so` 或 ibus 平台插件，路径由 `QT_IM_MODULE` 指定。Qt for Android 与桌面输入法栈不同，不能互相推断。

## 5. 交付形态（S3 范围，仅本地，不发布）

- `.deb`（统信 UOS / 麒麟 Debian 系）：`control`、`copyright`、desktop 文件、图标、`postinst`；
- `.rpm`（麒麟 RPM 系）：spec 文件、`%files`、依赖 `Requires`；
- 离线依赖清单：PySide6 + shiboken6 + `hanzi-writer-data` 静态数据（已本地化，无联网）、中文字体包；
- 玲珑（linglong）包为统信商店形态，属上架动作；
- **边界**：只写本地构建脚本与 spec，**不上传、不进商店、不发布**；等 CSA 明示发布再动。

## 6. S1 本机摸底实证（12-17）

在本机 WSL（宿主可调用的 Linux 侧）跑出的**可复现事实**，非麒麟 / UOS 实机：

| 项 | 命令 / 结果 |
|---|---|
| 发行版 | `Ubuntu 24.04.5 LTS (Noble)`，`x86_64`，内核 `5.10.16.3-microsoft-standard-WSL2` |
| Python | `Python 3.12.3`（满足 ≥ 3.10） |
| PySide6 | `import PySide6` 成功但 `__file__ = None`、`dir()` 为空 → **空 namespace 包**；`PySide6.QtCore` 缺失、`__version__` 无 → 仅有打包工具链，**无法跑 Qt Quick / 画廊 offscreen** |
| 静态门禁 | `python3 scripts/check_all.py`（pyside-orbit）在 Linux 侧 **59 项 / 59 PASS / 0 FAIL / ALL GREEN** → 冻结面、qmldir、目录纪律等纯静态门禁**跨平台通过** |
| 中文字体 | `fc-list :lang=zh family` → **0 项** |
| 输入法 | `which fcitx fcitx5 ibus` → **0 项** |
| locale | `LANG=C.UTF-8`，`LANGUAGE=` |

**推论**：静态治理层（门禁、冻结面、目录纪律）已具备 Linux 侧可移植性；运行时层（Qt 6 插件、中文字体、输入法）必须在真实麒麟 / UOS 桌面取证，WSL 不能替代。§2 的 arm64 / loongarch64 wheel 缺口也无法由 x86_64 WSL 验证。

## 7. S2 / S3 待办（需实机与明示，本轮不做）

1. **S2-1**：取一台麒麟 V10（x86_64 优先）实机，装 Python 3.10+ 与 PySide6 6.12+，跑 `check_all.py` + 组件画廊 `--device` offscreen 取证，记录 QML warnings、字体回退、`QFontDatabase` 结果、输入法表现；
2. **S2-2**：nova-shizi 同一套 QML 内核在该机跑 8 页取证（含「一字一世界」文化页），核对宋体大字、田字格笔顺、双语切换；
3. **S2-3**：arm64（飞腾 / 鲲鹏）实机复现；loongarch64 单列未解决项；
4. **S3**：本地 deb / rpm spec + 离线依赖清单 + 构建脚本（不发布）；
5. **产出**：《信创实机验证报告》，逐项给出可判定结论，替换本文的「未验证」标注。

## 8. 边界声明

零项目仓库 commit / push / tag / PyPI / 上架 / 发布；冻结面 V1.3.0、Gate 1+R4、pyside-nova 与 pyside-orbit 公共面均未改动；本文仅新增一份 `docs/` 文档与本机只读实证，**未安装任何系统包、未改任何运行时配置、未做任何发布动作**。设计稿 §6 的 S1 目标（清单 + Linux 侧静态门禁）至此闭合，S2 需实机、S3 需明示。
