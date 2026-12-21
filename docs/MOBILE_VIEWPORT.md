# 移动端视口适配规范（12-15 真机实证）

> 法源：`nova-shizi` 在华为 TAS-AN00 / Android 12 上的装机取证（1080×2340 / density 480
> = **360×780 dp**）。本文件是 pyside-nova 组件库的知识沉淀与后续 additive 版本的设计依据。
> **本轮不改变公共 API 面**（qmldir 导出行 / 冻结清单 / 版本号全部不动）。

## 1. 反模式：桌面「手机模拟器外壳」直接搬真机

`nova-shizi/main.qml` 初版为桌面取证画了一个固定尺寸的手机外壳：

```qml
Window { width: 440; height: windowHeight
    Rectangle { id: phone; x: 10; y: 10; width: 420; height: win.height - 20
                radius: 38; ... }
}
```

Android 上 Qt 平台插件会把 `Window` 宽高接管为屏幕可用尺寸（实测 360dp），
但 `phone` 仍是 **420dp + 10dp 偏移** → 右侧 **60dp 被 viewport 裁切**：
"我的字库"卡、橙色"易读错"标签、"目标 20 字"、第五个 tab 全部只露一半。
同时假状态栏「9:41」叠在真状态栏下面，形成双层状态栏。

**结论**：适配问题不是 qrc、不是权限、不是组件尺寸，而是**设计稿宽度被当成运行时事实**。
Qt Quick 的 `parent.width` 才是唯一事实源；任何 `width: 420` 这类字面量都只能出现在
桌面 mock 形态里。

## 2. 本轮组件库侧的三处行为修复（零 API 漂移）

| 文件 | 缺陷 | 修复 |
| --- | --- | --- |
| `src/pyside_nova/runtime.py::_detect_os` | p4a 交叉编译的 CPython 3.12.9 `sys.platform == "linux"`，logcat BOOT 01 实测 `platform=linux android=True` → `NovaPlatform.isMobile/isAndroid` 在 Android 恒 false，所有移动端分流失效 | 优先读 `ANDROID_ROOT/ANDROID_DATA/ANDROID_BOOTLOGO`，再回落 `sys.platform` |
| `qml/Nova/Services/NovaPlatform.qml` | `os` 只信 `NovaRuntime.osName`，后端未注册/误报时无兜底 | 移动端一律以 `Qt.platform.os`（恒为 `android`/`ios`）为准，桌面仍走 Python 后端取 `osVersion/cpuArch` |
| `qml/Nova/Controls/NovaIcon.qml` | Qt for Android 轮子不含 `imageformats/libqsvg.so`，`Image` 加载 `.svg` 一律 `Image.Error`，整片图标空白 | 新增私有 `_pngFallback`：SVG 失败后自动切同名 `.png`；宿主由 `build_qrc.py` 预渲染 |

三处都只改**行为或私有（`_` 前缀）成员**，不新增/删除公共属性、不改 qmldir 导出行，
因此 `api/nova-api-2.0.0.json` 冻结面零漂移（`test_api_freeze` 的 no-drift 断言通过）。

## 3. 应用侧的统一几何（本轮落地，可复用到后续 APP）

`nova-shizi/ui/NovaMobileShell.qml` 把两种形态收敛成一套几何：

- `mockFrame = true`（桌面取证）：圆角外框 + 假状态栏 + 灰底，宽度按窗口夹逼；
- `mockFrame = false`（真机）：铺满窗口、零装饰、零假状态栏；
- 业务子项经 `default property alias content` 挂到 `contentArea`，
  一律用 `contentWidth` / `contentHeight`，不再引用设计稿宽度；
- `safeTop/safeBottom/safeLeft/safeRight` 留给刘海 / 手势条显式覆写。

真机安全区取值优先用 Python 侧 `QScreen.geometry()` 与 `availableGeometry()` 的差值；
Qt 平台不提供时按本机 cutout insets `105px / density 3 = 35dp` 兜底 36dp。
**edge-to-edge 下状态栏是覆盖式的**，不加 `safeTop` 品牌头会被遮住半截（12-15 第二张真机截图实证）。

页面内按 420dp 排列的绝对坐标也同步改为派生值：`WordPage` 底部三按钮均分、
`TracePage` 评分卡文本/双按钮、`ProgressPage` 环形图右侧文字区、`HomePage` 今日一字释义宽度。

## 4. 图标资产的跨通道口径

`pyside-nova` 的 `NovaIcon` 支持 `img:` 图片直出。Android 无 SVG 插件时：

1. `nova-shizi/scripts/render_icons.py::prerender_icon_bitmaps()` 用 `QSvgRenderer`
   把 `assets/icons/<color>/*.svg` 预渲染成同名 `.png`（96×96，幂等，按 mtime 跳过）；
2. `scripts/build_qrc.py` 把 `assets/icons/*/*.png` 纳入 `INCLUDE_GLOBS`，随 qrc 进包；
3. `main.py icon()` 在 `NovaPlatform.isAndroid` 时直接返回 `.png`，零失败重试；
4. 其他宿主若仍传 `.svg`，`NovaIcon._pngFallback` 自动兜底。

不引入 Pillow / cairosvg，渲染口径与 Qt 运行时一致。

## 5. 后续 additive 版本计划（**需 CSA 明示重签，本轮不动**）

把 `NovaMobileShell` 作为公共类型纳入 `Nova.Controls` 会新增 qmldir 导出行，
按宪法第 8 章属于 additive minor，需要走正式流程：

1. `__about__.__version__` 升 `2.1.0`；
2. `python scripts/gen_api_freeze.py` 生成 `api/nova-api-2.1.0.json`；
3. 更新 `parity/governance_rules.json::frozen_anchors`、`docs/API_FREEZE.md` 签署行、
   `tests/lint-baseline.json`（如需）、CHANGELOG、`parity` 矩阵；
4. 全量门禁复跑后由 CSA 执行 commit / tag / 发布。

在此之前，该组件保留在应用侧 `nova-shizi/ui/`，组件库只提供规范与行为修复。

## 6. 验收清单（12-15 全部通过）

- 本地 offscreen：`--width 360 --height 780 --device` 与 `--width 440 --height 920` 双形态截图，
  QML 运行时错误 0 条；
- 真机 clean `adb uninstall` + `adb install`：BOOT 01→11 全链、进程稳定存活、
  无 `ReferenceError` / `不支持的图像格式` / `ZipException`；
- 截图：右侧零裁切、状态栏安全留白生效、5 个 tab 齐全、图标全部显示、桌面端 UI 完整；
- `scripts/build_qrc.py --check` 一致（533 资源）、`py_compile`、`qmllint` 无语法 error。
