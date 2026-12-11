# Usage 演示程序 · 组件打磨发现清单（T98）

> 本清单由「写 Quasar QImg Usage 真交互演示」的过程中逐条发现；史料不圆场、账实必校准。
> **口径修正**：实例化覆盖 ≠ Usage 交互完现。T97 所报 161/161 仅指「页面可加载 +
> 节标题逐字对齐」，不含示例交互；交互完现按 `verify_usage_gallery.py` 的
> `snapshot(idx)/exercise(idx)` 真机取证重新计量。

## 一、已修（本轮私有 PATCH · API 冻结面 161 零漂移）

### F-01 切 src 时旧图闪暗（QImg Basic「CHANGE IMAGE」）

- **发现**：实现点击 CHANGE IMAGE 循环切图时，`NovaImg` 主图原式
  `opacity: status === "loaded" ? 1.0 : 0.35` 会在 `Image.status` 由
  Ready → Loading 的瞬间把**已显示的旧图**降到 0.35，产生变暗闪烁；本地图尚可，
  远程/慢加载图更明显。真机取证 `BASIC_STATUS=loading` 时复现。
- **修**：`NovaImg.qml` 增私有 `_hasContent` / `_switching`（`_` 前缀不进冻结面）；
  `onSrcChanged` 在已有内容时置 `_switching=true`，`onStatusChanged` 在
  Ready / Error 复位；opacity 改为 `(status === "loaded" || _switching) ? 1.0 : 0.35`。
  切图期间保持 1.0，旧图平稳过渡到新图。
- **取证**：干净场景（正常态 → 切 slow，src 清空且 1.2s 内 `status=loading`）
  读到 `_switching=True`、主图 opacity **1.0**（打磨前为 0.35）。
- **复核**：`check_api_freeze` 161 类型零漂移（指纹 `e3806f07d68ef65d`）、
  `check_a11y` 161/161、qmllint 双根 0/0。

### F-02 spinner Canvas 的 unqualified 存量债

- **发现**：写演示前扫描 `NovaImg.qml`，qmllint 有 1 条存量
  `Unqualified access [unqualified]`（`Connections` 内 `parent.requestPaint()`）。
- **修**：给 Canvas 加 `id: spinnerCanvas`，改 `spinnerCanvas.requestPaint()`。
- **复核**：该文件 qmllint 由 1 warning 降为 **0/0**（预算只降不升）。

## 二、如实挂账（不擅自改公共面 / 不虚报复刻）

### F-03 `captions` 是空壳状态镜像位

`NovaImg.captions`（T38 CAPABILITY）仅被 `t38CapsNovaImg` 读取，组件内**无 caption
渲染层**；Quasar QImg「Captions」节的真实能力来自 default slot。演示已用默认槽
复现并在卡片内如实标注。补内置 caption 便捷层属 additive 公共面变更，
**须 CSA 拍板 + 升 minor 重签，本轮不动**。

### F-04 `responsive` 同为状态镜像位；srcset / sizes 不适用

组件源码已声明 QML Image 无 srcset / sizes 语义。演示以「拖动滑块改宽度并按阈值
切换本地图」等效复现 Responsive 节，不虚报 1:1。

### F-05 `scale-down` 与 `contain` 同映射

`_fitMode()` 中二者都返回 `Image.PreserveAspectFit`（QML 无 scale-down 枚举），与
QImg「不放大超过原图」语义有差异。已在源码补注释、在 Fit mode 卡片如实标注，
**未假装修复**；真区分须改私有实现并重取验收证，列为待办。

### F-06 无 img-class / img-style 通道

QImg「Image style」节的 CSS blur / sepia / rounded 在 QML 无对等语义，组件源码亦明确
不提供该通道。演示以赭色叠层近似 sepia、圆角容器近似 rounded，**blur 未复刻**，
如实标注。补 `imgStyle` 便捷属性属 additive，须 CSA 拍板。

### F-07 离线 CDN 图不可用

Quasar 官网示例图走 CDN，离屏真机会触发 `QML Image:` 资源噪声且永不加载。
`scripts/gen_demo_assets.py` 用纯标准库确定性生成 6 张本地 PNG
（4 张不同比例场景图 + placeholder + error），演示零 CDN 依赖，
本页门禁 `RESOURCE_NOISE` 计数为 0。

## 三、门禁口径修正（防止再次退化成说明卡片）

`verify_usage_gallery.py` 新增：① 交互锚点静态判据（`on<Signal>` 数 ≥ 节数 +
`snapshot/exercise` 契约）；② 逐节真机 exercise 取证，断言操作前后状态确实变化；
③ 覆盖率双口径输出。**未声明 `interactive` 的 142 个 T97 基线页如实记为
「说明基线，未完现」，不再计入 100% 完现。**

## 四、F-08 picsum URL 机制校准（curl -I 实测取证）

**触发**：伙伴贴出 `https://picsum.photos/500/300?t=109` 在网络面板里的实际网址
`https://fastly.picsum.photos/id/563/500/300.jpg?hmac=WLGz…`（「你搞清楚咋回事」），
随后补充 Lorem Picsum 科普（尺寸占位图、`/id/{n}`、`/seed/{word}`、`?grayscale`、`?blur`）。

**实测（2026-12-11 `curl -I`，取 302 `Location`）**：

| 请求 | Location / 结果 |
|---|---|
| `?t=109` 第 1 次 | `id/869/…?hmac=xvBg…` |
| `?t=110` | `id/258/…?hmac=yGct…` |
| `?t=111` | `id/63/…?hmac=wdgq…` |
| `?t=109` 第 2 次 | `id/996/…?hmac=4qoz…` |
| 不带 `t` ×3 | `id/19`、`id/868`、`id/777` |
| `/id/237` ×2 | `id/237/…?hmac=31zB7C…`（**两次完全相同**） |
| `/seed/xiaonuo` ×2 | `id/781/…?hmac=SlEwLs…`（恒定） |
| `?grayscale` | `id/237/…?grayscale&hmac=DeGZ…`（透传且签名变化） |
| `?blur=2` | `id/237/…?blur=2&hmac=HNk1…` |
| `?t=109&grayscale` | `id/651/…?grayscale&hmac=Tnp5…`（**`t` 未进 Location**） |
| fastly 去掉 `hmac` | **HTTP 400** |
| fastly 带 `hmac` | **HTTP 200** `image/jpeg` 18646 B |

**结论**：`picsum.photos/500/300` 是 302 网关而非图片本体；每次请求由网关随机抽图片
id，算出**确定性** `hmac` 签名（同 id 两次签名相同，防篡改而非防重放），`Location`
指向 Fastly CDN。`?t=` 不透传进 `Location`，只改第一跳 URL／浏览器缓存键 =
**cache-buster**，让浏览器不复用旧响应、网关的随机才重新发生；`grayscale` / `blur`
是业务参数，会透传并参与签名。`/id/{n}` 与 `/seed/{word}` 则绕过随机、固定返回同一张。
科普所述「刷新页面图片就会变」须补前提：**URL 变化 / 未命中缓存时才变**；`/id/237`
刷新不变。科普提到的网络错误在本机未复现（302 / 200 全通），按实测如实标注。

**据此校准 `img_demo`（账实必校准）**：上一版 `Change image` 只给同一张本地图加
`?t=`、画面不变，仅复现了 cache-buster 的一半，与 Quasar「点一次真换一张图」不符。
现改为两跳显式建模：

- `st.imageUrl` = 恒定 base + `?t=Math.random()`（第一跳，逐字对标 Vue 的 `url`）；
- `st.resolvedUrl` = 随机抽一张本地图（等效网关 302 到不同 `id` 的 Fastly 地址），
  真正绑给 `NovaImg.src`；`st.lastResolved` 显示 `fastly…/id/<id>/…?hmac=<签名>`；
- 新增「仅刷新（同 URL）」对照按钮：只换 `?t=`、不重抽 id，证明 cache-buster 单独
  作用只重载、画面不变；
- 06 节 `LoadingState.vue` 的 5 张变体改共用 `st.resolvedUrl`，跟 Change image 一起换图；
- 离线池仅 4 张（picsum 真实图库上千张），强制避开上一张以免随机重复被误读为
  「没换图」，如实标注、不虚报联网随机性。

## 四之二、F-09 / F-07 勘误：QML 联网实测推翻「离线 CDN 不可用」（T98b · 12-11）

> 史料不圆场：`F-07` 与 `第四节 F-08 的两跳等效建模` 上文逐字保留，此处 append 勘误，不回改。
> 触发：CSA 明确「把 `_kit/assets/` 下你创建的图片删除，`https://picsum.photos/500/300?t=' + Math.random()`
> 使用这种方式动态显示图片」—— 即完现 QImg Usage 必须用**真实联网 URL**，不是离线等效。

**实测（2026-12-11，offscreen 真机 `QQmlComponent` + `Image`）**：

| 场景 | 结果 |
|---|---|
| `Image.source = https://picsum.photos/500/300?t=0.123456` | 1.5s 内 `Ready`，`sourceSize 500x300` |
| 换 `?t=` 三次 | `loads 1→2→3→4`，每次重新请求，0 error / 0 噪声 |
| 完整 `usage_host` + 8 节 ~25 张联网图 + pump 2s | EXIT=0（多脚本各跑 3 次稳定） |
| `/id/237/500/300`、`/seed/nova/500/300` | 302 → fastly，QML 自动跟随 |
| `/500/300/this-does-not-exist` | **404**（ErrorState 坏图用） |

**结论**：QML `Image` 的 Qt Network 栈能跟随 302、SSL 全通、离线 CDN 图**可用**。
`F-07`「离屏真机会触发 `QML Image:` 资源噪声且永不加载」是**未实测的错误结论**，撤回。

**据此改造 `img_demo`（账实必校准，回退到最忠实口径）**：

- 删除 `examples/_kit/assets/` 6 张本地 PNG 与 `scripts/gen_demo_assets.py`（全仓门禁零引用）；
- 撤除 `F-08` 的 `idPool` / `setBase` / `resolvedUrl` / `lastResolved` / 「仅刷新对照」两跳脚手架，
  回归 Quasar `Basic.vue` 原始两行：`url = base + '?t=' + Math.random()` 直接绑 `NovaImg.src`；
- 8 节图源全改为真实 picsum：`/id/{n}/{w}/{h}` 固定图（Ratio / Captions / Fit / ContextMenu）、
  `?blur` / `?grayscale` 占位与错误图、404 坏 URL（ErrorState）、
  Responsive 改为按容器宽度请求 `.../id/237/<w>/300`（比本地两张图更贴 srcset 语义）。
- 真机取证：`--page 57` PASS（8 节 exercise 全变化 / 0 噪声 / 0 错误）；
  独立进程连点 CHANGE IMAGE：`url` 由 base → `?t=0.375…` → `?t=0.669…`，`src` 同步、
  `loaded` 递增，截图主图从「雾中森林公路」真换成「暖光木质室内」两张不同照片。

### F-10 系统原生标题栏不跟随三象主题（T99 · 12-11）

- **发现**：CSA 指出深空/暗色下「标题栏」仍亮。内部 `usage_host` 顶栏已绑 `appPal.surface`
  （深空 `#111932` / 暗色 `#1C1C21`），故亮的是 **Windows DWM 绘制的系统原生标题栏**
  （`ApplicationWindow.title` 那条），它不读 QML 色板。
- **修**：`gallery_launch.py` 增 `TitleBarBridge(QObject)`，经 `DwmSetWindowAttribute` 设
  `DWMWA_USE_IMMERSIVE_DARK_MODE`（20/19 双值兼容）+ `DWMWA_CAPTION_COLOR`（35，
  Win11；颜色对齐 `DemoPalette.surface`），`SetWindowPos(FRAMECHANGED)` 强制重绘；
  `usage_host.qml` 的 `applyTheme()` / `Component.onCompleted` 调 `syncTheme(code)`，
  `typeof` 守卫保证门禁子进程（未注入桥）安全；非 Windows / offscreen 静默 no-op。
- **取证**：真窗口跑 `applyTheme('light'→'deepspace'→'dark'→'light')`，
  `DwmGetWindowAttribute` 读回沉浸式暗色标志精确 `0→1→1→0`；
  `captionColor` 在本机返回 `hr=0x80070057`（该版本不支持 caption 精确色，静默降级为
  系统标准暗色），如实标注、不虚报。
- **复核**：`usage_host.qml` / `img_demo/main.qml` qmllint 双根 0/0、
  `ruff` 净、`--page 57` PASS、`gallery_launch.py --list` 正常（161 demo / 1092 节）。

### 新坑位（130~132）

- **130**：PySide6 6.12 下 `win.grabWindow()` 直接调会段错误（QML 根对象运行时是
  `QQuickWindow` 但被包装为 `QWindow`）；须用 `QQuickWindow.grabWindow(win)` 静态形式。
- **131**：装 `qInstallMessageHandler` 的 Python 回调 + 真窗口/联网长 `pump` 时，
  Qt 日志线程回调 Python 会段错误；截图/联网取证脚本不要装消息回调，日志改由外部
  stderr 统计。门禁子进程因只 `processEvents` 40 次、网络回调未进入而未触发。
- **132**：`gl.discover()` 内含 `QUrl.fromLocalFile`，须在 `QGuiApplication` 创建**之后**
  调用；Qt 对象先于 app 建立会污染后续真实事件循环（此处非崩溃主因，但仍按门禁骨架对齐）。

## 五、进度（不虚报全量）

- 交互完现：**1 / 161 demo**、**8 / 1092 节**（QImg / NovaImg 全 8 节）。
- 其余 160 个组件 / 1084 节按同一「每节真交互 + 写中发现即打磨」范式分批推进；
  每批沿用 `demo.json` 约定（`interactive: true` + `snapshot/exercise` 契约），
  自动进宿主与门禁。
- **零发布**：无 commit / push / 升版 / tag / PyPI / 站点发布。

---

## 六、T99 · `rating_demo` 逐节真交互 + 组件打磨（12-11）

> 上文「五、进度」是 **T98b 时点快照**（1/161 demo · 8/1092 节），逐字保留、不回改；
> 本节为 T99 时点增量，进度以本节末尾为准。事实源：Quasar `dev` 分支
> `docs/src/examples/QRating/` 的 **12 份 `.vue`**（Basic / Max / ArrayIcon / Images /
> SelectedIcon / Colors / HalfSelected / NoDimming / SlotTip / StandardSizes /
> ReadonlyDisable / NativeForm），逐字留档 `output/_qrating_src/`；节标题逐字对齐
> `upstream/cache/usage-2.35.5/QRating.json` 的 10 节。

### 6.1 已修（本轮私有 PATCH · API 冻结面 161 零漂移）

#### F-11 点击星星后不聚焦 → 键盘 ←/→ / Home / End 失效

- **发现**：手写 02「Accessibility v2.25+」（对标官方 WAI-ARIA radio group 的
  roving tabindex 语义）时，真机探针 `QTest.mouseClick` 点中第 4 颗星后
  `rating.activeFocus === false`。原因是 `MouseArea.onClicked` 只调
  `rating.tapAt(...)`，未把焦点交回评分根；`Keys.onLeftPressed/onRightPressed`
  挂在根 `Item` 上，无焦点即不触发。改前取证：`A4 activeFocus=False`；
  Quasar 的 radiogroup 是「选中星即获得焦点」。
- **修**：`NovaRating.qml` 的 `onClicked` 内，非 readonly 时先
  `rating.forceActiveFocus()` 再 `tapAt()`；readonly 态不抢焦点（避免只读
  展示态出现键盘焦点环）。**未动任何公共 property / signal / function**。
- **取证**（`output/_t99_rating_probe.py`，真实鼠标 + 真键盘）：
  `A3 点击后 modelValue=3.5`（点左半取半星）、`A4 activeFocus=True`、
  `A5 键盘 ← 后 3.5→3.0`（F-11 焦点链打通）。组件只改局部逻辑，
  `check_api_freeze` 161 零漂移（指纹 `e3806f07d68ef65d`）、`check_a11y` 161/161、
  该文件 qmllint 0/0。

#### F-12 `readonly` 态 `MouseArea.enabled=false` → tips 气泡死链

- **发现**：手写 07「Tooltips」（对标 `SlotTip.vue` 的 `#tip-1/2/3` + q-tooltip）
  时发现，T97 基线页把该节实例写成 `readonly: true`，而组件内
  `MouseArea.enabled: !disable && !readonly` 会同时关掉 `onEntered`，
  `_hoverIndex` 恒 -1、气泡永不显示 —— **整节是死链**。改前探针
  `B2 readonly hoverIndex=-1`（可编辑态 `B1=3`）。只读评分 + 悬停看每档含义
  是常见用法，tooltip 与取值能力应解耦。
- **修**：`enabled` 改为 `!rating.disable`（hover 探测不再连带 readonly）；
  取值拦截仍由 `tapAt()` 内部的 `if (disable || readonly) return` 守卫承担，
  职责分离。同样零公共面改动。
- **取证**：改后探针 `B2 readonly hoverIndex=3`、`B3 readonly 点击后
  modelValue 不变`（3.0→3.0，守卫生效）；真实宿主内
  `rateTips.readonly=True / hoverIndex=2 / tipOf(2)="Very good!"`，
  状态行「气泡 = Very good!」可见。
- **探针自身勘误（账实必校准）**：首轮 F-12 改后仍报 -1，是探针未把鼠标
  移出星星就重置 `_hoverIndex`，同 `MouseArea` 内位移不会重发 `onEntered`；
  补「先移到 (500,155) 再移回」后复现真实结果。不把探针 bug 记成组件未修。

### 6.2 如实挂账（不擅自改公共面 / 不虚报复刻）

- **F-13 部分 Unicode 字形被系统 emoji 字体接管，`tint` 失效**：01 节初版用
  `♡ ♥ ✎ ✍ ☹ ☺` 等字形，真机截图出现**彩色手掌 emoji / 彩色音符**，
  `NovaRating.tint` 完全不起作用、视觉杂乱。这是坑位 126（NovaRating 改字形
  直出）的延伸：字形直出虽零外部资源，但字符选择须避开 emoji 呈现样式。
  改 `rating_demo` 仅用几何/星形字形（`△▲ ◇◆ □■ ○● ☆★` 及半态
  `◐ ◈ ◧ ◩`），5 组 tint 红/紫/棕/绿/蓝全部生效，截图目检通过。
  **属 demo 层字形选择，不改组件**；若库要提供 MDI 图标集属 additive，须 CSA 拍板。
- 其余如实标注（组件能力缺口，均等效复现、不虚报 1:1）：Qt `Accessible.Role`
  **无 Rating**（库取 Slider，源码已声明）；QML 无原生 `<form>` / `FormData`
  （10 节用 `name` 派生 `objectName` + 宿主序列化串等效）；无 Vue `#tip-N`
  命名槽 / `q-tooltip`（`tips` 数组 + `tipOf()` + 内置气泡）；`icon` 与
  `color-selected` **不支持数组**（`ArrayIcon.vue` / `Colors.vue` 用 Repeater
  单星实例等效呈现）；无 `img:` 图片图标通道（`Images.vue` 用字形代）；
  `size` 是 real 像素而非 `xs..xl` 字符串档；数值管道 `step 0.5` 量化使官方
  `2.3 → 2.5`。

### 6.3 判据（T99 增量，全部实测）

| 判据 | 结果 |
|---|---|
| 门禁 `--static` | PASS（sections 逐字对齐 / DemoCard=10 / 冻结面 / entry） |
| 门禁 `--page 103` 真机逐节 | **10/10 节 exercise 全变化**、0 消息 / 0 噪声 / 0 错误 |
| 真实宿主内端到端 | 10/10 节 **状态行可见反馈**都变化；F-11/F-12 复核通过；`sections=10 / cards=10 / component=NovaRating / pal 注入` |
| qmllint 双根 | `rating_demo/main.qml` 0/0、`img_demo/main.qml` 0/0、`NovaRating.qml` 0/0 |
| 冻结面 / a11y | 161 零漂移（`e3806f07d68ef65d`）/ 161/161 |
| 截图目检 | 亮色初始 / 亮色交互 / 深空 3 张；几何字形 tint 生效、深空指示器同步、零遮挡 |
| 全量 161/161 | 见 `output/_full_gate_t99.log`（后台回归） |

### 6.4 进度与分批计划（不虚报全量）

- **交互完现：2 / 161 demo、18 / 1092 节**（`img_demo` 8 节 + `rating_demo` 10 节），
  其余 159 个组件 / 1074 节仍为说明基线或 T96 手写深度页（未取证），如实挂账。
- 分批按「同一范式 + 写中发现即打磨」推进，每批沿用 `demo.json` 约定
  （`tier: interactive-handcrafted` + `interactive: true` + `snapshot/exercise`），
  自动进宿主与门禁。建议优先级：① 高交互价值控件（Toggle / Checkbox / Slider /
  Select / ColorPicker / Date / Input）；② 状态展示类（Avatar / Badge / Chip /
  LinearProgress / Skeleton）；③ 容器与布局（Card / Table / ExpansionItem /
  Stepper / Tab）；④ 服务/复合类收尾。每批交付含：官方 `.vue` 事实源留档、
  逐节真交互页、组件打磨挂账、门禁取证、截图目检、账本同步。
- **零发布**：无 commit / push / 升版 / tag / PyPI / 站点发布；封版 / 发布须 CSA 拍板。

## 七、T100 中段转场（12-11 13:1x）· `card_demo` 未完现认账 + QCard 事实源 + 组件探针（进行中，非成果）

- **方向纠偏（伙伴）**：「我看了一下 NovaCard 演示程序，没有按要求完现啊！」→ 核实 `examples/card_demo/demo.json` 无 `tier` / `interactive` / `exerciseContract`；`main.qml`（176 行）为 T97 生成基线页，6 节中 5 节是静态 `NovaCard` + T38 状态镜像 JSON 文案，仅 06 节一个按钮，**无 `snapshot/exercise` 契约、无逐节交互、无信号接线**。认账，未按「逐节真交互（NovaImg 同款）」标准完现，不虚报覆盖。
- **事实源（法源链不悬空）**：Quasar `dev` 分支 `docs/src/examples/QCard/` 12 份 `.vue` 经 Contents API 列全 + `WebFetch` 逐字取回，落盘 `output/_qcard_src/`，**12/12 字节数与 API size 逐一吻合**；`usage-2.35.5/QCard.json` = 6 节 / 12 例。门禁索引 `card_demo = 18`。
- **真机组件探针（`output/_t100_card_probe2/3.py`，offscreen + `init_orbit` 双根 + `QQmlExpression` 逐态读回）**：
  - **B 组真生效**：`flat=true` → `border.width 1→0`；`bordered=true` → 回 1；`elevation 2→5` → `border.color #ced0d6→#b6b7bc`。视觉属性可被交互驱动。
  - **C 组真生效**：`NovaCardActions.align` right→left→right → 内部 `Row.x` `278→8→278`。
  - **F-14（真实缺陷，待修）**：`QCard Expandable` 展开时 `plain.height` / `NovaSlideTransition.height` `0→72`，但 `NovaCard.height` 恒 **100**、`body.childrenRect.height` 恒 **100**、含薄壳的 `cardS.height` 恒 **56**。根因：`NovaCard.implicitHeight: body.implicitHeight` 只累加子项 `implicitHeight`；`NovaSlideTransition` 薄壳无 `implicitHeight`，普通 `Item`/`Rectangle` 只给 `height` 也不计入 Column 隐式高度 → **点展开卡片不长高，展开内容溢出卡片**。对照组显式给 `implicitHeight: 64` 后卡片高度 80 正常。Quasar `q-slide-transition` 为块级元素可自动撑开 `QCard`，本库此路径不通。
- **实验性 PATCH 勘误（半成品不入库）**：曾对 `NovaSlideTransition.qml` 试加私有 `_contentHeight` / `implicitHeight` / `visible: show||_leaving`，同一探针复跑证明**完全未生效**（`cardS.height` 仍 56、`slide.visible` 恒 True）→ **整段回退**，`git diff` 该文件为空、组件零改动；冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161。F-14 仍挂账待修，下一轮须换正确方案（优先 `NovaCard.qml` 私有层按 `childrenRect` 重算隐式高度，或给展开内容显式 `implicitHeight`；改公共面须 CSA 拍板）。不把未奏效的试验记成组件已修。
- **未完成（13:1x 时点，已于 13:4x 完成）**：#50 重写 `card_demo/main.qml` 为 6 节逐节真交互；`demo.json` 升级 `interactive-handcrafted`；#51 自验（`--static` / `--page 18` / qmllint 双根 / 冻结面 / a11y / 全量 161/161 / 三象截图 / 六处账本收口）+ 进度口径 3/161 demo。
- **零发布**：无 commit / push / 升版 / tag / PyPI / 站点发布。

### 7.1 T100 收口补记（12-11 13:4x）· `card_demo` 完现 + F-14 规避落地

- **`card_demo` 完现**：6 节逐字对标 QCard 12 例，每节真实 `NovaCard` + 可操作控件 + 状态行可见反馈 + `on[A-Z]` 接线；页级 `snapshot(idx)/exercise(idx)`，按钮与 exercise 同路径；`demo.json` 升 `interactive-handcrafted` / `interactive:true` / `interactiveSections:6`。真机 `--page 18` `exercised:6`，端到端宿主内 6/6 节状态行 `status` 前≠后（e2e 探针逐节读回）。
- **F-14 规避落地（demo 层，非组件修复）**：13:1x 已坐实根因——`NovaCard.implicitHeight: body.implicitHeight` 只累加子项 `implicitHeight`，`NovaSlideTransition` 薄壳无 `implicitHeight`，故 06 节展开内容不撑高卡片（`s6Card.height` 曾恒 100/56）。本轮**不改组件**（实验 PATCH 早已回退、零 diff），在 06 节展开区外包一层显式 `implicitHeight: st.s6Expanded ? 72 : 0` 的 `Item` 承担高度传导；真机端到端取证 `s6Card.height` **展开前 70 → 展开后 142**（+72）、`implicitHeight` 同步 70→142。**F-14 库内根因仍在**（薄壳不传导），公共面修复须 CSA 拍板，不虚报组件已修；demo 层规避为当前可用解。
- **探针勘误（账实必校准）**：首轮 e2e 读 `s6Card.height` 恒 70 判为「规避无效」，实为探针缺 `app.processEvents()` 布局刷新；补事件循环后 70→142，勘误如实、不记成规避失效。
- **环境修复（工作空间迁移善后）**：conda `pyside6_nova` 的 `__editable__.pyside_orbit-0.3.0.pth` 原指旧路径 `D:\Porjects\PyCharm\...`，致全量门禁子进程 `No module named pyside_orbit`（首轮 161 页全 FAIL）；Python 改写 `.pth` → `D:\Porjects\Nova\PySide6\pyside-orbit\src`（坑位 90：bash 写反斜杠被吞须走 Python），重跑全量 **161/161 PASS 真机失败 0**、交互完现 24/1092 节。非代码缺陷。
