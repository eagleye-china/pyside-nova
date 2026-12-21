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



### 7.2 T101（12-11 14:3x）· `toggle_demo` 完现（第 4 个逐节真交互标杆 · 高交互控件批起手）



- **交付**：伙伴「下一批先做高交互控件，状态展示接着来」→ 四批计划第一批从 NovaToggle 起手。`examples/controls/toggle_demo/main.qml`（1003 行）原为 T96 window 深度页（14 节全真交互但 `mode=window`、`demo.json` generated-baseline、无 snapshot/exercise）；因门禁逐节取证只对 `mode=page` 生效（`verify_usage_gallery.py:190`），转 page 标杆结构：**14 节交互原文逐字保留**（脚本提取拼接、非手抄），剥离自带顶栏/导航/底栏/三象分段器，主题改由宿主 usage_host 主导（本地 `appPal.mode` 经 `Binding` 同步宿主注入 `page.pal.mode`，与 `DemoPalette` 逐值同源——规避 qmllint id-shadow 警告）；新增页级 `snapshot(idx)/exercise(idx)` + 14 个「演练 N」按钮（`onClicked: page.exercise(i)` 与门禁 exercise 走同一页函数，不虚报）。`demo.json` `mode:window→page` + `interactive-handcrafted`/`interactive:true`/`interactiveSections:14`/`exerciseContract`，节标题逐字对齐 `QToggle.json`（14 节/14 例）。非生成物。

- **可见反馈校准（写演示中发现，账实必校准）**：端到端探针首轮 7 节（02/03/04/05/09/10/13）status 为 T96 静态说明、不随 exercise 变——虽门禁 snapshot 逐节取证已 14/14 通过（`exercise` 确实改了 st 状态），但不满足「每节状态行可见反馈」标杆要求。逐节把 status 补入动态值（`l1`/`k1`/`i1`/`c2`/`dk1`/`ds3`/`it1`），复跑端到端 **14/14 节状态行前≠后**。如实标注：10 Disable 节演练走模型回写（toggle 本身 disable/readonly 不可点）。

- **判据**：`--static` 事实源零漂移 PASS / `--page 143` `{"ok":true,"sections":14,"mode":"page","exercised":14,"interactive":true}`（0 消息 0 噪声）/ 真实宿主端到端 14/14 节状态行变化 + 三象主题 `appPal.mode` 随宿主 `light/deepspace/dark` 全同步 / qmllint 双根 `toggle_demo/main.qml` **0 error / 0 warning**（清掉 window 化后残留的 `QtQuick.Controls`/`Nova.Orbit` 未用 import + appPal boards.page 键名 id-shadow）/ 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS、真机失败 0**、交互完现 **4/161 demo · 38/1092 节**（img 8 + rating 10 + card 6 + toggle 14）、151 条资源噪声如实 / 三张 `t101_toggle_*.png`（亮初始/亮全演练/深空）目检通过。

- **顶栏指示器 quirk（如实，非本批改动对象）**：深空截图内容区三象配色正确（深蓝底浅字、卡片/演练条/状态行随动）、readback `host.themeMode`/`appPal.mode` 均 deepspace，但顶栏分段器 thumb 停在「亮色」——宿主 `NovaSegmented` 对程序化 `modelValue` 变更 thumb 动画不跟随的既有 quirk（T100 同款观察），本批未改宿主/分段器，不虚报指示器同步。

- **环境复发（账实校准）**：上批改写的 `__editable__.pyside_orbit-0.3.0.pth` 跨会话后**消失**（首轮全量 27 页 `No module named pyside_orbit` FAIL、非代码问题）；Python 重建 `.pth` → `D:\Porjects\Nova\PySide6\pyside-orbit\src`，验证子进程覆盖 PYTHONPATH 后仍可见、重跑全量 PASS。**跨会话持久性待 CSA 关注**（建议正规 `pip install -e pyside-orbit` 固化），非代码缺陷。

- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。下一批按四批计划为「状态展示」（Avatar/Badge/Chip/LinearProgress/Skeleton）。



### 7.3 T102（12-11 14:5x）· `checkbox_demo` 完现（第 5 个逐节真交互标杆 · 高交互控件批继续）



- **口径校准（账实必校准）**：伙伴「按节奏继续后续任务，不再请示」→ 高交互控件批（Toggle/Checkbox/Slider/Select/ColorPicker/Date/Input）7 个仅完成 Toggle 1 个（T101 是起手），按原始「先做高交互控件，状态展示接着来」继续 Checkbox；T101 日志末尾「下一批状态展示」为判断过早，7.3 校准：状态展示仍排队在后。

- **交付**：`examples/checkbox_demo/main.qml` 原为 T97 生成基线页（353 行、15 节全静态两实例卡片、`forceDarkMode:"示例"` 乱填、无 modelValue 绑定 / 无 on 接线 / 无 snapshot-exercise）→ 重写为逐节真交互。15 节逐字对齐 `QCheckbox.json`（Standard / With custom icons / Label / Coloring / Dense / Force dark mode / Sizes / Indeterminate state / Toggle order / Array model / Custom model values / With QOptionGroup / With QItem / Disable / Native form submit），每节 = 真实 `NovaCheckbox` 实例 + 可操作控件 + 状态行可见反馈 + `onValueChanged`/`onToggled` 写回共享状态；新增页级 `snapshot(idx)/exercise(idx)` + 15 个「演练 N」按钮（`onClicked: page.exercise(i)` 同路径，不虚报）。`demo.json` `tier:interactive-handcrafted`/`interactive:true`/`interactiveSections:15`/`exerciseContract`。非生成物。

- **受控语义（与 Quasar use-checkbox 1:1）**：`NovaCheckbox.toggle()` 只发 `valueChanged`/`toggled` 不写自身 `modelValue`，宿主 `onValueChanged` 写回 `st.vals`（坑位 22）；数组模型（10/12/13/15 节）组件回传真 JS 数组（坑位 70 已由组件内处理），外层写回。三态循环（01/08 节）用 `indeterminateValue` + `toggleIndeterminate` 真属性驱动；`toggleOrder` 0=tf/1=ft（09 节）；`trueValue`/`falseValue` 字符串 yes/no（11 节）；`tint`/`keepColor`/`dense`/`leftLabel`/`disable`/`readonly` 均为组件真属性，非文案镜像。

- **事实源留档**：Quasar `dev` 分支 `docs/src/examples/QCheckbox/` **15 份 `.vue`** 逐字留档 `output/_qcheckbox_src/`——文件名按上游真实 PascalCase（如 `example--inalist--with-qitem` → `InaList.vue`，非想当然 `InAList.vue`），每份字节数与 GitHub API size 吻合、git blob SHA-1 15/15 与 API sha 一致（曾 `StandardSizes.vue` 转录错误致 SHA 不符，已重取修正）。

- **勘误（写演示中发现的页面层错误，非组件缺陷）**：首轮真机 `--page 25` 报 `main.qml:359 ReferenceError: cb7a is not defined`——我在 5 处（c4/c5/c7/c8/c11）用 `property alias cbX: cXa` 并在 status 表达式 / 组件内部引用 alias 名，QML 子作用域看不到父对象 alias 属性；删掉全部 alias、status 直接引用组件 id（c4a/c5a/c7a/c8b/c11a）、组件内部引用自身 id 后 qmllint 0/0、真机 PASS。`NovaCheckbox.qml` 零改动，冻结面 161 零漂移。

- **如实标注等效而非 1:1**：Qt Quick 无 `QOptionGroup` 组件（12 节）→ 以共享 modelValue 数组 + 三个 val 复选框等效；无原生 `FormData`（15 节）→ 以受控状态镜像拼装 `name=value` 行 + 提交计数真实刷新；Force dark mode（06 节）用深色容器 + `forceDarkMode` DOC_NOTE 位模拟 Quasar `dark` prop（非组件属性）；02 节图标用几何字形 `★◇△`（F-13：emoji 被字体接管致 tint 失效），不用 star 名。

- **判据**：`--static` 事实源零漂移 PASS / `--page 25` `{"ok":true,"sections":15,"mode":"page","exercised":15,"interactive":true}`（0 消息 0 噪声）/ 真实宿主端到端 **15/15 节状态行前≠后**（含第 15 节 Submit 后展示真实非空 formData）/ 三象主题页面色板随宿主 `light/deepspace/dark` 全同步（本批顶栏指示器亦同步「深空」，未复现 T100/T101 的 thumb quirk）/ qmllint 双根 **0 error / 0 warning**（2 处块作用域 `var` 改 `let`）/ 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS、真机失败 0**、交互完现 **5/161 demo · 53/1092 节**（img 8 + rating 10 + card 6 + toggle 14 + checkbox 15）、64 条资源噪声如实 / 三张 `t102_checkbox_*.png`（亮初始/亮全演练/深空）目检通过。

- **残影**：一次性探针 `output/_t102_checkbox_e2e.py`/`_t102_checkbox_shot.py` 交付前清理（untracked，退场不留残影；不同于 T101 探针为 HEAD 已跟踪文件）；法源 15 份源码 + 三张截图 + 全量日志 `output/_full_gate_t102.log` 保留。`__editable__.pyside_orbit-0.3.0.pth` 本会话完好未复发（跨会话持久性仍待 CSA，非代码缺陷）。

- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。下一批继续高交互控件批（Slider/Select/ColorPicker/Date/Input），状态展示排队在后。
### 7.4 T103（12-11 15:1x）· `slider_demo` 完现（第 6 个逐节真交互标杆 · 高交互控件批继续 · 真打磨 F-15）

- **交付**：`examples/slider_demo/main.qml` 原为 T97 生成基线页（15 节全静态两实例卡片、`trackImg:"示例"` 乱填、无 modelValue 绑定 / 无 on 接线 / 无 snapshot-exercise）→ 重写为 15 节逐节真交互。15 节逐字对齐 `QSlider.json`（Standard / Vertical / With inner min/max / With step / With label / Markers / Marker labels / Other customizations / Lazy input / Null value / Reverse / Force dark mode / Readonly and disable / With QItem / Native form submit），每节 = 真实 `NovaSlider` 实例 + 可操作控件 + 状态行可见反馈 + `onValueChanged`/`onChanged` 写回共享状态；新增页级 `snapshot(idx)/exercise(idx)` + 15「演练 N」按钮（`onClicked: page.exercise(i)` 同路径，不虚报）。`demo.json` `tier:interactive-handcrafted`/`interactive:true`/`interactiveSections:15`/`exerciseContract`。非生成物。
- **受控语义与取值数学（真机探针取证）**：`NovaSlider.setValue()` 写自身 modelValue 并发 `valueChanged`、宿主 `onValueChanged` 写回 `st.vals`（坑位 22）；探针实测 step 量化（step10 setValue 33→30 / 35→40）、innerMin/Max 钳制（inner[20,55] set 5→20 / 80→55）、reverse（set 25 → thumbPos≈160 而正向≈60）、null（modelValue=null → `_labelText='null'`）、markers（true step1/0..10 → 11 刻点；:4 step2/0..16 → 9 刻点）。disable/readonly 下 MouseArea 真守卫拖拽（组件 `enabled:!disable` + `MouseArea.enabled:!disable&&!readonly`），按钮演练走 setValue 受控回写、如实标注非 UI 拖拽。
- **真打磨组件 `NovaSlider.qml` F-15（私有渲染逻辑，公共面零改动）**：写 05 With label 节时发现 `labelAlways=true` 单独（无 `label`）气泡恒隐——原可见条件 `visible: root.label && (root.labelAlways || root._focused)` 把 Quasar `label-always` 从属于 `label`，而 `LabelAlways.vue`/`LabelValue.vue`/`LabelLong.vue`/`NativeForm.vue` 均只写 `label-always`（无 `label`）。改为 `visible: root.labelAlways || (root.label && root._focused)`；真机取证前 `label=false,labelAlways=true` visible=**False** → 后 **True**、`label=true,labelAlways=false` 仍由 `_focused` 控制。仅改气泡子项内部渲染，未动根层成员：冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161、组件 qmllint 无新增警告（存量 unqualified 属 T38 生成物旧债）。第 05/15 节可见取证。
- **事实源留档**：Quasar `dev` 分支 `docs/src/examples/QSlider/` **25 份 `.vue`** 逐字落盘 `output/_qslider_src/`，每份字节数与 GitHub API `size` 吻合（25/25）；本机 curl(schannel)/urllib(代理) 直连 raw 仍 SSL EOF，走 WebFetch 通道逐字取回。
- **如实标注等效而非 1:1**：Quasar 具名色（green/red/purple/light-green…）本库以 `tint` 颜色值等效；`track-img`/`selection-img`/`inner-track-img` 为 T47 additive 可配置可观测位（非图片资源渲染，状态行如实标注 `img=true`）；`marker-label-group` slot 与 `fnMarkerLabel`/`objMarkerLabel` 函数·对象映射在 Qt Quick 无对应组件，以数组标签等效；原生 FormData（15 节）以 `name=objectName` + 状态镜像拼 `speed=…` 行 + 提交计数真实刷新；Force dark mode（12 节）用深色容器模拟 Quasar `dark`，非组件属性。
- **判据**：`--static` 事实源零漂移 PASS / `--page 121` `{"ok":true,"sections":15,"mode":"page","exercised":15,"interactive":true}`（0 消息 0 噪声）/ 真实宿主端到端 **15/15 节状态行前≠后** + 三象 `pal.mode` 随宿主 `light/deepspace/dark` 全同步 / qmllint 双根 **0 error / 0 warning** / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS、真机失败 0**、交互完现 **6/161 demo · 68/1092 节**（img 8 + rating 10 + card 6 + toggle 14 + checkbox 15 + slider 15）、116 条资源噪声如实 / 三张 `t103_slider_*.png`（亮初始/亮全演练/深空）目检通过。
- **顶栏指示器 quirk（如实，非本批对象）**：深空内容区三象配色正确、readback `host.themeMode`/`page.pal.mode` 均 deepspace，但顶栏分段器 thumb 停在「亮色」——宿主 `NovaSegmented` 对程序化 `modelValue` 不跟随的既有 quirk（T100/T101 同款），本批未改宿主。左侧导航高亮 `breadcrumbs_demo` 为宿主 initialDemo 直达时导航高亮未跟随的既定行为，内容区底栏「NovaSlider ↔ QSlider · 15 节」为准。
- **残影**：一次性探针 `output/_t103_slider_probe*.py` / `_t103_slider_e2e.py` / `_t103_slider_shot.py` / `_write_qslider_src.py` / `_t103_append_*.py` 交付前清理（退场不留残影）；法源 25 份源码 + 三张截图 + 全量日志 `output/_full_gate_t103.log` 保留；`NovaSlider.qml` F-15 代码改动保留（真打磨成果）。
- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。下一批继续高交互控件批（Select/ColorPicker/Date/Input），状态展示排队在后。

### 7.5 T104–T107（12-11 15:5x）· 高交互控件批一口气收尾 4 个（+79 节 · F-16 真打磨）

伙伴「一气呵成后续任务」「请继续完成未完成的任务」→ Select/ColorPicker/Date/Input 四页连续闭环，状态展示批仍排队在后。

- **四页交付**：`select_demo` 25 节（QSelect 25 节/43 例）、`color_picker_demo` 11 节（QColor 11/11）、`date_demo` 17 节（QDate 17/27）、`input_demo` 26 节（QInput 26/32）；均由 T97 全静态基线重写，合计 **79 节**逐节真交互。`demo.json` 升 `interactive-handcrafted` + `exerciseContract`。
- **法源链（不悬空）**：Quasar dev 四目录 **118 份 `.vue`** 逐字落盘 `output/_qselect_src/`(43) / `_qcolor_src/`(11) / `_qdate_src/`(27) / `_qinput_src/`(37)，每份字节与 GitHub API `size` 100% 吻合；本机直连 raw SSL EOF 走 WebFetch 通道，4 个独立子代理并行抓取核对。QInput 目录实际 37 文件 > 缓存 32 例，如实登记不硬凑。
- **F-16 · `NovaSelect.qml` 真缺陷（写演示中发现并修复）**：`NovaField.clear()` 只发 `cleared()` 信号、子类须自行清值；NovaInput 早有 `onCleared`（`_setText("")` + `_emitChange()` + `resetValidation()`），**NovaSelect 全文无 onCleared 接线** → `clearable` 清除按钮点了值不变。真机探针 `clear() -> modelValue="b" clearedSig=1` 坐实；补 `onCleared: { root.modelValue = root.multiple ? [] : null; popup.close() }`，复核 `clear() -> modelValue=null`。仅新增信号处理器、零新增公共成员 → 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 组件 qmllint 无新增警告（存量 unqualified 属 T38 生成物旧债）。第 04 节 Clearable 可见取证。
- **受控语义坑位 22 新形态**：本批四个组件与 NovaCheckbox 不同 —— `_pick`/`_emit`/`_emitChange` **内部直接写 root.modelValue**（不是只发信号），会断开 `modelValue: st.xxx` 声明式绑定。统一解法：不给 modelValue 写绑定，`Component.onCompleted` 赋初值 + 信号回写 st；且 NovaInput/NovaColorPicker/NovaDate 组件内部**已定义** onModelValueChanged，实例上同名 handler 会覆盖并破坏组件值同步，故改用 `Connections { function onModelValueChanged() }` 或显式 `valueChanged(var)` 信号；NovaSelect 无内部 handler，实例 `onModelValueChanged` 安全。NovaInput 的 `onCleared` 同样用 Connections 观测（不覆盖组件内清值）。
- **判据全实测**：`--static` 事实源零漂移 PASS / `--page 115` `{"ok":true,"sections":25,"exercised":25}`、`--page 30` 11、`--page 33` 17、`--page 60` 26（四页均 exercised 达标、图标资源噪声 7/10 条如实、0 QML 错误）/ 真实宿主端到端 **79/79 节状态行前≠后** + 三象 `pal.mode` 随 light/deepspace/dark 全同步 / qmllint 双根四页 **0 error 0 warning** / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（`output/_full_gate_t104_107.log`）/ 交互完现 **6/161·68 节 → 10/161·147 节**（13.5%）/ 137 条资源噪声如实 / 12 张 `t104_select_*`/`t105_color_*`/`t106_date_*`/`t107_input_*` 截图（亮初始/亮全演练/深空）目检通过。
- **如实标注等效而非 1:1**：QSelect — dialog 行为、QBtn submit 槽、原生 FormData、HTML sanitization、100k 渲染（本页上限 1000）、#option 命名槽均以状态镜像 + 容器 + 数组标签等效，第 06 节 Quasar examples=0；QColor — #palette 命名槽、.lazy、dark prop、原生 FormData 等效；QDate — QSplitter+QTabPanels、波斯历、ad-hoc locale、`options` 限制回调（组件 `_dayEnabled` 内 typeof 保护）等效，mask 仅换分隔符；QInput — HTML 原生属性、#label/#error 命名槽、第三方 mask 处理器、异步校验、原生 FormData 等效，第 10/17/23 节 Quasar examples=0。具名色以 tint 值等效。深空顶栏分段器 thumb 停「亮色」为宿主 NovaSegmented 既有 quirk（T100/T101/T103 同款，内容区三象正确为准）。
- **残影**：4 组法源中间文件（`_raw/`、`_sizes.json`、`_srcfetch_q*_verify.py`）与本轮探针/收口脚本交付前清理，保留 118 份 `.vue` + 12 张截图 + 全量日志。
- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。

### 7.6 T108–T112（12-11 16:3x）· 状态展示批 5 个全部做完（+14 节 · 单节页逐例真交互 · 零发布）

伙伴「继续，下一批状态展示类全部做完」「请继续完成未完成的任务」→ 一口气闭环 Avatar/Badge/Chip/LinearProgress/Skeleton 五页，容器布局/服务复合两批仍排队在后。

- **五页交付**：`avatar_demo`(1 节/6 例)、`badge_demo`(1/7)、`chip_demo`(1/9) 三个 T96 手写深度页重写为「唯一节内逐例真交互」；`linear_progress_demo`(6/10)、`skeleton_demo`(5/13) 两个 T97 生成基线页重写为逐节真交互；合计 **14 节**。五页 `demo.json` 升 `interactive-handcrafted`/`interactive:true`/`interactiveSections`/`exerciseContract`，页级 `snapshot(idx)/exercise(idx)`，演练按钮与各例按钮走同一路径，状态行可见反馈前≠后。
- **单节页设计约束（本批关键）**：`verify_usage_gallery.py --static` 硬性要求 `sections` 与 Usage 缓存逐字一致、`DemoCard` 数 = 节数，三个 1 节页不能新增 sections 或卡片；故在唯一 DemoCard 内按官方 6/7/9 例逐例分区（每例真实组件 + 例内按钮 + 状态行汇总），`exercise(1)` 依次调用 ex1..ex7/ex9 令 `snapshot(1)` 必变，静态 `on[A-Z]` 锚点远超 1 个下限。
- **法源链（不悬空）**：Quasar dev `docs/src/examples/` 五目录 **47 份 `.vue`** 逐字落盘 `output/_qavatar_src/`(7) / `_qbadge_src/`(7) / `_qchip_src/`(9) / `_qlinearprogress_src/`(10) / `_qskeleton_src/`(14)，47/47 字节与 GitHub API `size` 吻合、git blob SHA-1 47/47 一致；本机直连 raw SSL EOF 走 WebFetch，5 个独立子代理并行抓取核对。如实标注 `QAvatar` 目录 7 文件 > JSON 6 例（多 `Squarish.vue`，已在 01 节附例登记）、`QSkeleton` 14 文件 > 13 例（多 `Card.vue` 组合示例），不硬凑 1:1；`QBadge`/`QChip`/`QLinearProgress` 文件名与 example id 精确对应。
- **受控语义（坑位 22）**：五组件均无对外交互信号；NovaChip `clicked()`/`removed()` 只发信号、`selected` 与 `visible` 由宿主写回（Quasar `v-model`/`v-model:selected` 等效），`ex2()` 直接 `chip2a.clicked()` 触发真信号；NovaLinearProgress 组件内已有 `onIndeterminateChanged`/`onQueryChanged`/`onStripeChanged`（`_warnExclusive` / `requestPaint`），实例不得覆盖同名 handler、只写属性；`t49CapsNovaLinearProgress`（13 位）与 `t38CapsNovaSkeleton`（3 位）只读镜像真实读回并进状态行/快照，非空壳声明。
- **页面层勘误（如实，非组件缺陷）**：① T111 首轮 `--page 68` 报「交互取证 5/6 节无状态变化」→ 临时探针 `_t111_probe.py` 定位第 4 节 `s4Next()` 误写 `st.s4Write(...)`（应为 `page.s4Write`，QtObject 无此函数）致 `TypeError` 被门禁 `except RuntimeError: pass` 吞掉，改后 `--page 68` exercised:6；② T112 首轮 `Loader.item 为空` → qmllint 报 7 处 `Unexpected token ';'`，根因是紧凑单行里用 `;` 分隔**对象声明**（属性之间用 `;` 合法、对象之间非法），05 节 Recipes 全部展开为标准多行后 qmllint 0/0、真机 PASS。组件 `src/` 零改动，冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161。
- **判据全实测**：`--static` 事实源零漂移 PASS / `--page 4` exercised:1、`--page 5` 1、`--page 26` 1、`--page 68` 6、`--page 118` 5 / 真实宿主端到端（`_t108_112_e2e_shot.py`）**14/14 节状态行前≠后** + 三象 `pal.mode` 随 light/deepspace/dark 全同步 / qmllint 双根五页 **0 error 0 warning** / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / `gen_usage_demos.py --check` 272 生成 + 25 手写 PASS / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（`output/_full_gate_t108_112.log`）/ 交互完现 **10→15/161 demo · 147→161/1092 节** / 7 张 `t108_avatar_light_1.png`/`t109_badge_light_1.png`/`t110_chip_light_1.png`/`t110_chip_dark.png`/`t111_linear_light_1.png`/`t112_skeleton_light_1.png`/`t112_skeleton_deepspace.png` 逐张目检通过。
- **如实标注等效而非 1:1**：**NovaAvatar** 无 icon/font-size/rounded/xs..xl 档/CDN `<img>` 默认槽 → 几何字形（F-13 避 emoji tint 失效）、size 比例字号、Rectangle.radius、像素数组、仓库内本地 PNG 经真实 `source` 通道加载（离线自足）等效；**NovaBadge** 无 align/outline/transparent/rounded/label/icon → 宿主内 y（或 offsetY）、`color: transparent`+`border`、Item.opacity、恒圆 radius=height/2、text、几何字形/默认槽等效；**NovaChip** 无 size 枚举档/square/icon-right/glossy/label/q-tooltip → 显式 height 像素档、Rectangle.radius、左侧 icon 几何字形、width+clip 截断等效，removed→visible 与 selected 汇总为真实受控写回；**NovaLinearProgress** 具名色/xs..xl 档/默认槽 absolute-full badge/setInterval 自动缓冲 → tint 颜色值、显式 size 像素、宿主 Text/NovaBadge 叠加、按钮手动推进等效，indeterminate/query 循环周期组件内固定、`animationSpeed` 仅驱动 width 补间；**NovaSkeleton** 14 型/7 动画/具名色 class/自定义 border-radius/QMarkupTable 默认槽组合 → 6 型/4 档/Rectangle.color 覆盖/Rectangle.radius 覆盖/多 NovaSkeleton 拼装（6 个 Recipe 互斥轮换）等效，T38 `predefinedTypes`/`sizingMode`/`recipes` 为文档层状态镜像非视觉复刻。
- **存量挂账（非本批引入）**：`check_qmllint.py` 全库预算门禁仍报 6 类超预算（现网 **1111 warning / 0 error** vs 基线 593，scope 仅 `src/pyside_nova/qml` 165 文件），本批只改 `examples/` 与 `output/`、未动 src，按存量欠债如实标注、不动基线；深空/暗色顶栏分段器 thumb 为宿主 `NovaSegmented` 既有 quirk（内容区三象正确为准）。
- **残影**：`output/_t111_probe.py`/`_t108_112_e2e_shot.py`/`_t108_112_e2e.json`/`_t108_112_ledger.py` 交付前清理；保留 47 份 `.vue` 法源 + 7 张截图 + 全量日志。
- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。

### 7.7 T113/T114（12-11 18:0x）· 容器布局批 ExpansionItem + Stepper 收口（+13 节 · 零发布）

伙伴「接续…继续完成容器布局批」→ 继 Card(T100) 后完成 ExpansionItem(T113) 与 Stepper(T114)，Tab/Table 排队在后。

- **两页交付**：`expansion_item_demo`(INDEX=42, 5 节/11 例 Basic / Controlling expansion state / Style / Options / Behavior)、`stepper_demo`(INDEX=126, 8 节/13 例 Horizontal / Vertical / Responsive / Header navigation / Accessibility v2.25+ / Header options / Style / Message slot) 均由 T97 生成基线页重写为逐节真交互；每节 = 真实组件 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练按钮同路径；`demo.json` 升 `interactive-handcrafted`/`interactive:true`/`interactiveSections`/`exerciseContract`。交互完现 **15→17/161 demo · 161→174/1092 节**（+13 节）。
- **法源链（不悬空）**：Quasar dev `docs/src/examples/` 四目录 `.vue` 逐字留档 `output/_qexpansionitem_src/`(11) / `_qstepper_src/`(13) / `_qtabs_src/`(13) / `_qtable_src/`(47)，各目录 `.vue` 数与 GitHub API `size` 双校验吻合（11/11、13/13、13/13、47/47），四组独立子代理并行抓取核对。如实标注 `QStepper` 的 Accessibility v2.25+ 节 examples=0 为说明性用法、`QTabs` 3 节 examples=0、`QTable` 目录 47 文件 > JSON 46 例（多组合示例），不硬凑 1:1。
- **受控语义（坑位 22）**：`NovaExpansionItem` `show()`/`hide()`/`toggle()` 只发 `updateModelValue(bool)` 不自写 expanded，宿主 `onUpdateModelValue` 写回；`group` 经 `ExpansionGroups.js` 注册表互斥收起、组内收起同样走各自 `updateModelValue(false)`。`NovaStepper` `goTo()`/`next()`/`previous()` 只发 `updateModelValue(var name)` 不自写 modelValue，宿主写回，`currentIndex` 由 `_indexOfValue(modelValue)` 派生、`_steps` 由 `_refreshSteps` 从 NovaStep 子项筛 isNovaStep 平铺（坑位 28 显式失效），`beforeTransition({newIndex,oldIndex,direction})` 即时发、transition 经 `_afterTimer` 延迟。`t38CapsNovaExpansionItem`(2 位)/`t38CapsNovaStep`(4 位) 只读镜像真实读回进状态行/快照，非空壳。
- **写演示中发现 → 勘误（如实，非组件缺陷）**：T113 首轮 `--page 42` 报 12 消息/7 噪声，经核为图标资源噪声、非真实 QML 错误；真问题是两处 `Flow` 内 `Text` 误用 `anchors.verticalCenter`（QML 明确告警 `Flow will not function`），改为普通定位后复跑 0 消息 0 噪声。本轮两页 exercised 达标、0 QML 错误，图标资源噪声随缓存状态偶发（热态 0 条、冷启动复测 7/10 条 `QML Image:` 前缀、非错误）如实标注；组件 `src/` 零改动、冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161。
- **判据全实测**：`--static` 事实源零漂移 PASS / `gen_usage_demos.py --check` 268 生成 + 27 手写 PASS / `--page 42` `{"ok":true,"sections":5,"exercised":5,"interactive":true}`、`--page 126` `{"ok":true,"sections":8,"exercised":8,"interactive":true}`（均 exercised 达标、图标资源噪声 7/10 条如实、0 QML 错误）/ 真实宿主端到端（`_t114_stepper_e2e.py`）**8/8 节状态行前≠后**（s1 写回 0→1 + beforeTransition 1/next、s2 v1→v2、s3 vertical false→true、s4 headerNav true→false、s5 a11yLabel 空→实、s6 altLabels→contracted、s7 coloring→forceDark + 4 位能力镜像、s8 message false→true）+ 三象 `pal.mode` 随 light/deepspace/dark 全同步 / qmllint 双根两页 **0 error 0 warning** / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（`output/_full_gate_t114.log`）、95 条 Qt 资源噪声如实 / 三张 `t114_stepper_light_0.png`/`t114_stepper_light_1.png`/`t114_stepper_deepspace.png` 逐张目检通过（亮全演练步骤条 1→2 真前进、深空青蓝配色正确无遮挡；中文方块为取证环境缺字体、非 demo 缺陷）。
- **如实标注等效而非 1:1**：Quasar header 默认槽 QItem/QIcon/QBtn 组合、dark prop、to/href 路由、QSlideTransition 曲线以 label/caption/icon 便捷属性 + 默认槽子项、宿主色板、height `NumberAnimation(duration)` 等效；Stepper md 断点响应式 / dark prop / header-class / keep-alive / Vue 命名槽以按钮切 vertical、flat+bordered、宿主深色容器、`NovaStep.prefix` / `Component message` 命名槽等效，均不虚报独立 prop 或 1:1。
- **残影与边界**：临时探针 `output/_t114_stepper_e2e.py`/`_t114_stepper_shot.py`/`_t113_t114_ledger.py` 交付前清理；保留 84 份 `.vue` 法源 + 3 张截图 + 全量日志。**零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。

### 7.8 T115/T116（12-11 18:2x）· 容器布局批 Tab + Table 收尾（+42 节 · 零发布）

- **交付**：容器布局批最后两页 `tab_demo`(INDEX=129, 16 节/13 例) 与 `table_demo`(INDEX=133, 26 节/46 例) 由 T97 生成基线页重写为逐节真交互标杆；每节 = 真实 NovaTabs/NovaTab/NovaRouteTab/NovaTabPanels/NovaTable + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练按钮同路径；`demo.json` 升 `interactive-handcrafted`/`interactive:true`/`interactiveSections`/`exerciseContract`。交互完现 **17→19/161 demo · 174→216/1092 节**（+42 节），容器布局批 Card/ExpansionItem/Stepper/Tab/Table 五页全部完现。
- **法源链**：Quasar dev `docs/src/examples/` `_qtabs_src/`(13 份 .vue)/`_qtable_src/`(47 份 .vue) 逐字留档（T113/T114 批已抓取，字节 + GitHub API size 双校验 13/13、47/47 吻合）。如实标注 QTab 的 Accessibility v2.25+ / Matching QRouteTab to current route / Handling custom navigation 三节 examples=0 为说明性用法、QTable 目录 47 文件 > JSON 46 例（多组合示例），不硬凑 1:1。
- **受控语义（坑位 22）**：`NovaTabs._goToTab()` 只发 `updateModelValue(var name)` 不自写 modelValue，宿主 `onUpdateModelValue` 写回，`currentIndex` 由 `_indexOfValue(modelValue)` 派生、`_tabs` 由 `_collectTabs` 从 `isNovaTab` 子项平铺（坑位 28 显式失效）；`NovaTable` 的 `requestSort`→`sortChanged`、`toggleRowSelection`→`updateSelected`、`toggleRowExpand`→`updateExpanded`、`requestPage`→`pageRequested`、`requestRowsPerPage`→`rowsPerPageRequested` 只发信号不自写，宿主在 on<Signal> 写回（离屏探针 `_t116_probe.py` 实证 sort/selected/page/expand 四回路真实生效）。`t38CapsNovaTable`(2 位)/`t47CapsNovaTable`(4 位)/`t49CapsNovaRouteTab` 只读镜像真实读回进状态行/快照，非空壳。
- **写演示中发现 → 勘误（如实、库既有、SOP 不改库）**：T115 四处库组件绑定循环触发条件均改为等效写法——第 8 节 `narrowIndicator=true` 触发 NovaTabs.indicator.narrowW↔width 循环→改 `indicatorColor`/`switchIndicator`/`inlineLabel` 切档并固定 narrowIndicator=false；第 11 节浮层放 NovaTab 默认槽触发 slotBox.childrenRect.height 循环→下拉按钮置于 NovaTabs 外侧（贴合法源 q-btn-dropdown）；第 13 节 Repeater 动态增删触发 narrowW 循环→固定四 NovaTab + visible 开关模拟可见增删并读回每项 visible；第 16 节 NovaRouteTab 无 requestClick()→改用带 disable 的 NovaTab。T116 槽位组件根声明 `slotData`/`cellData` 属性接住 NovaTable 注入，消除 3 条 QML Binding 警告。
- **判据全实测**：`--static` 事实源零漂移 PASS / `--page 129` `{"ok":true,"sections":16,"exercised":16,"interactive":true}`（图标资源噪声 42 条如实、0 QML 错误）、`--page 133` `{"ok":true,"sections":26,"exercised":26,"interactive":true}`（0 消息 0 噪声）/ 真实宿主端到端（`_t115_tab_e2e.py`/`_t116_table_e2e.py`）**16/16 + 26/26 节状态行前≠后** + 三象 `pal.mode` 随 light/deepspace/dark 全同步 / qmllint 双根两页 **0 error 0 warning** / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（`output/_full_gate_t115.log`、`output/_full_gate_t116.log`，132 条 Qt 资源噪声如实、交互完现 216/1092）/ 六张 `t115_tab_*`/`t116_table_*` 三象截图逐张目检通过（亮全演练标签/表格真实变化、深空青蓝配色正确无遮挡；中文方块为取证环境缺字体、非 demo 缺陷）。
- **如实标注等效而非 1:1**：Quasar CSS 配色 class / 外部 QBadge 通知 / QMenu 下拉 / QToolbar 集成 / Vue 路由匹配 / 自定义导航以 activeColor·activeBgColor·indicatorColor / alert·alertIcon / 默认槽浮层 / 集成容器命中位 / NovaRouteTab.activeRoute·exact / disable + 程序化写回等效；NovaTable CSS 视觉类 / QMenu 编辑弹窗 / Vue 响应式断点 / 服务端分页请求以属性位与 signal 等效，均不虚报 1:1。
- **残影与边界**：临时探针 `output/_t115_diag.py`/`_t115_tab_e2e.py`/`_t115_tab_shot.py`/`_t116_probe.py`/`_t116_diag.py`/`_t116_gen.py`/`_t116_table_e2e.py`/`_t116_table_shot.py`/`_t115_t116_ledger.py`/`_t115_t116_ledger2.py` 交付前清理；保留 60 份 `.vue` 法源 + 6 张截图 + 全量日志。**零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。

### 7.9 T117（12-11 19:2x）· 服务/复合类批 6 页（+69 节 · 零发布）

- **口径**：核实容器布局批（③ Card/ExpansionItem/Stepper/Tab/Table）已 5/5 全部完现、无剩余；按四批计划推进 ④ 服务/复合类。
- **六页交付**：`menu_demo`(INDEX=77, 12 节/12 例)、`dialog_shell_demo`(37, 8/12)、`modal_demo`(78, 8/12)、`editor_demo`(41, 12/9)、`uploader_demo`(155, 14/12)、`tree_demo`(154, 15/16) 由 T97 生成基线页重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **19→25/161 demo · 216→285/1092 节**。
- **法源链（不悬空）**：Quasar dev `docs/src/examples/` 五目录 `.vue` 逐字留档 `output/_qmenu_src/`(12)/`_qdialog_src/`(12)/`_qeditor_src/`(9)/`_quploader_src/`(12)/`_qtree_src/`(16)，五组法源子代理并行；字节数 + GitHub API `size` 双校验逐一吻合（QMenu/QDialog 另做 git blob SHA-1 内容校验 12/12 全吻合；QUploader 远端 hash 交叉校验受环境代理限制未完成，如实标注）；`dialog_shell`/`modal` 共用 QDialog 法源；目录数 > JSON 例数如实不硬凑 1:1。
- **受控语义（坑位 22）**：`NovaMenu`/`NovaDialogShell` `show`/`hide`/`toggle`/`requestDismiss` 只发 `updateModelValue(bool)` 不自写，宿主 `onUpdateModelValue` 写回；`NovaTree` `expandAll`/`selectNode`/`toggleTicked` 只发 `updateExpanded`/`updateSelected`/`updateTicked`；`NovaUploader` `open`/`upload` 发意图信号；`NovaModal.open`/`NovaEditor` 属性位直接切换读回。
- **写演示中发现 → 页面层勘误（如实、SOP 不改库）**：`NovaDialogShell`/`NovaModal` 无 `title`（用 `titleSlot` alias）→ 删误用赋值；`NovaTree` 无 `virtualScrollPosition`/`accordion`/`toggleExpand`/`toggleTick` → 改用 `virtualScroll`/`dense`/`expandAll`/`toggleTicked('0')`；补 `treeNodes` 页级共享数据（首轮 undefined 触发 `NovaTree.qml:185 TypeError`）；editor 第 1/5 节改状态位驱动（受控 modelValue / focusEditor 无可观测变化）。
- **判据全实测**：`--static` 零漂移 PASS / `--page 77/37/78/41/155/154` 全 `ok:true`、exercised 12/8/8/12/14/15（0 QML 错误 0 噪声；menu 1 / dialog_shell 2 条提示性消息） / 真实宿主端到端 **69/69 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 0/0 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0** / 18 张三象截图目检通过。
- **如实标注等效而非 1:1**：Quasar 版本化/说明性用法（hover v2.26+/v2.30+、v2.25+ 虚拟滚动/部分勾选、semantics、anchor semantics、后端 Node/ASP.NET/Spring/PHP/Python/Julia/Perl 服务端示例）Qt 无对等，本库以属性位与 signal 等效；截图中文方块为取证环境缺字体、非 demo 缺陷。
- **残影与边界**：临时探针 `output/_t117_gen.py`/`_t117_diag.py`/`_t117_e2e.py`/`_t117_shot.py`/`_t117_ledger.py` 交付前清理；保留 61 份 `.vue` 法源 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。

### 7.10 T118（12-11 20:0x）· 容器布局续批 7 页（+27 节 · 零发布）

- **口径**：伙伴「继续第③批，容器布局那批」→ 核实第 ③ 批核心五页（Card/ExpansionItem/Stepper/Tab/Table）已 5/5 全完现无剩余，按同主题续批推进布局/容器类剩余 7 页。
- **七页交付**：`drawer_demo`(INDEX=38, 6 节)、`splitter_demo`(124, 10)、`layout_demo`(67, 2)、`page_demo`(89, 2)、`page_container_demo`(88, 2)、`page_scroller_demo`(90, 3)、`page_sticky_demo`(91, 2) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **25→32/161 demo · 285→312/1092 节**；生成说明基线页 126→119、`gen_usage_demos.py --check` 手写页 35→42。
- **法源链（不悬空）**：Quasar dev 七组 `.vue` 逐字留档 `_qdrawer_src`(9)/`_qsplitter_src`(10)/`_qlayout_src`(2)/`_qpage_src`(1)/`_qpagecontainer_src`(0)/`_qpagescroller_src`(3)/`_qpagesticky_src`(2)，合计 27 份；QPageScroller/QPageSticky 字节数 + git blob SHA-1 双校验 5/5 吻合、无空目录；**QPageContainer 上游无独立 examples 目录、留档 0 份，如实标注不硬凑 1:1**；其余五组未逐一做远端 hash 交叉校验（环境代理限制，与 T117 QUploader 同口径）。
- **受控语义（坑位 22）**：`NovaSplitter.stepBy()` 只发 `updateModelValue(size)` 不自写，宿主 `onUpdateModelValue` 写回状态位；`NovaLayout.toggleDrawer()`/`NovaPageScroller.refresh()` 只发意图/无属性自写；`onResized` 仅拖拽结束一次性上报；`limits`/`unit`/`reverse`/`separatorAriaLabel`/`dark`/`disable`/`a11yLabel`/`padding`/`clipContent`/`position`/`expand`/`offset`/`scrollOffset` 等为可观测属性位，状态行与 `snapshot` 真实读回。
- **写演示中发现 → 页面层勘误（如实、SOP 不改库）**：首轮 3 页 exercised 不达标——layout 第 2 节 `toggleDrawer()` 无 `drawerItem` 时 `drawerOpen` 恒 false、page_scroller 第 3 节 `refresh()` 不改属性、splitter 第 9 节 `stepBy(-15)` 不发 `resized`，均改「状态位 + 真调用」双驱动；**`splitter_demo` 库既有绑定循环规避**为本次重点：完整 Qt 栈定位 `NovaSplitter.qml:198:13 → 204:9`（`handle.implicitHeight: splitter.horizontal ? splitter.height : splitter._thickness`），四支隔离探针逐层二分（`_t118_loop.py` 完整栈 / `_t118_bisect.py` 脱离宿主加载仍环且单卡仍环 / `_t118_struct.py` 增量结构全不环 / `_t118_attrs.py` 属性归零 `all plain` loop=0 且单实例二分唯 `sp2` 触发），确认 `horizontal: st.c2===1` 绑定是唯一触发条件；改 `horizontal: false` 常量初值 + `s2()` 内命令式赋值 `sp2.horizontal = (st.c2===1)`，生成器 `_t118_gen.py` 同步，复跑 `--page 124` `ok:true` 10/10、0 消息 0 噪声；**未改 `src/`**。一次正则「plain 化」误破坏 QML 已从备份恢复。
- **判据全实测**：`--static` 零漂移 PASS / 七页 `--page 38/67/88/89/90/91/124` 全 `ok:true`、exercised 6/2/2/2/3/2/10（0 QML 错误 0 噪声）/ 真实宿主端到端 **27/27 节状态行前≠后** + 七页各三象 `pal.mode` 3/3 同步 / qmllint 双根七页 0/0 / `gen_usage_demos.py --check` 238 生成文件·42 手写页·PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（`output/_full_gate_t118.log`，86 条 Qt 图标资源噪声如实、交互完现 312/1092）/ 21 张三象截图（7 页 × 亮初始/亮滚动/深空，1360×920）目检通过；指定 `QT_QPA_FONTDIR` 后中文可读（与 T117 取证环境方块差异如实标注）。
- **如实标注等效而非 1:1**：Quasar `view` prop / containerized QLayout / `style-fn` / CSS class / 服务端与路由语义 Qt 无对等，本库以属性位与 signal 等效、不虚报；`check_qmllint.py` 1111 warning vs 基线 593 为 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t118_gen.py`/`_t118_diag.py`/`_t118_probe.py`/`_t118_loop.py`/`_t118_geom.py`/`_t118_bisect.py`/`_t118_struct.py`/`_t118_attrs.py`/`_t118_e2e.py`/`_t118_shot.py`/`_t118_ledger.py` 交付前清理；保留 27 份 `.vue` 法源 + 21 张截图 + 全量日志。零发布（仍 1.19.0）。

### 7.11 T119（12-11 20:4x）· 第④批续批 6 页（+43 节 · 零发布）

- **口径**：伙伴「继续第④批，按同范式推进」→ 核实四批计划 ①②③ 收官、④ 服务/复合类由 T117 推进 6 页（menu/dialog_shell/modal/editor/uploader/tree），按同主题续批；先落 T119 转场锚点（指纹 `d0b97b850e0d` → `3f3eaaf6ad77`）再实现。
- **六页交付**：`scroll_area_demo`(INDEX=110, 7 节/10 例)、`virtual_scroll_demo`(158, 8/15)、`popup_edit_demo`(98, 7/8)、`tooltip_demo`(146, 4/6)、`popup_proxy_demo`(99, 4/4)、`carousel_demo`(22, 13/17) 由 T97 生成基线/手写深度页重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>`/`onClicked` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **32→38/161 demo · 312→355/1092 节**；生成说明基线页 119→114、手写深度页（未取证）10→9。
- **法源链（不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `_qscrollarea_src`(10)/`_qvirtualscroll_src`(15)/`_qpopupedit_src`(8)/`_qtooltip_src`(8)/`_qpopupproxy_src`(4)/`_qcarousel_src`(17)，合计 62 份；六组法源子代理并行；字节数 + API `size` 逐一吻合、git blob SHA-1 与 API `sha` 逐一吻合（六组全通过）；目录数 vs JSON 例数：QScrollArea 10/10、QVirtualScroll 15/15、QPopupEdit 8/8、QPopupProxy 4/4、QCarousel 17/17、**QTooltip 8 > 6 例、不硬凑 1:1**。
- **受控语义（坑位 22）**：`NovaVirtualScroll.scrollToIndex()` 真调用 + 状态位读回；`NovaPopupEdit`/`NovaTooltip`/`NovaPopupProxy`/`NovaCarousel` 的 `modelValue`/`updateModelValue` 为受控契约（组件只发信号不自写，宿主状态位驱动）；`itemSize`/`horizontalVariant`/`templates`/`tableType`/`anchor`/`breakpoint`/`title`/`buttons`/`modelValue`/`navigationPosition`/`controls`/`fullscreen` 等可观测属性位由 `snapshot` 与状态行真实读回。
- **写演示中发现 → 页面层勘误与取证环境（如实、SOP 不改库）**：e2e 单进程切页在 `popup_proxy_demo` 卡住（Popup 系组件于 `Loader` 切换时销毁残留），改**每页独立进程**取证（与 `--page` 门禁同机制）、截图同步改独立进程；`carousel_demo` 冷启动 26 条 `QML Image:` 图标资源噪声、`popup_proxy_demo` 1 条 `Member implicitHeight ... overrides a member of the base object` 库既有属性覆盖提示、`QFontDatabase` 字体目录提示均非 QML 错误；深空顶栏 thumb 停亮色为宿主既有 quirk；**未改 `src/`**。
- **判据全实测**：`--static` 零漂移 PASS / 六页 `--page 22/98/99/110/146/158` 全 `ok:true`、exercised 13/7/4/7/4/8（0 QML 错误）/ 真实宿主端到端 **43/43 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 0/0 / `gen_usage_demos.py --check` 228 生成文件·47 手写页·PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（`output/_full_gate_t119.log`，1 条 Qt 资源噪声如实、交互完现 355/1092）/ 18 张三象截图（6 页 × 亮初始/亮滚动/深空，1360×920）目检通过。
- **如实标注等效而非 1:1**：Quasar 版本化/说明性用法（Accessibility v2.25+、Sync and async、Utility classes、CSS class、Vue 默认槽、With QTable/With QScrollArea 组合示例、服务端与响应式语义）Qt 无对等，本库以属性位与 signal 等效；`check_qmllint.py` 1111 warning vs 基线 593 为 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t119_gen.py`/`_t119_diag.py`/`_t119_e2e.py`/`_t119_e2e_page.py`/`_t119_shot_page.py`/`_t119_ledger.py`/`_t119_anchor.py`/`_t119_e2e.log` 交付前清理；保留 62 份 `.vue` 法源 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。

### 7.12 T120（12-11 21:0x）· 第⑤批按钮/动作类续批 6 页（+50 节 · 零发布）

- **口径**：伙伴「继续第⑤批，按同范式推进」→ 核实 T119 收口（38/161 demo · 355/1092 节 · 指纹 `30ea1b6a0565`）、四批计划 ①②③④ 全部收官；先落 T120 转场锚点（指纹 `30ea1b6a0565` → `0455632eda9a`），登记四批计划收官后按编号续批 ⑤。
- **六页交付**：`btn_demo`(INDEX=12, 16 节/20 例)、`btn_dropdown_demo`(13, 5/11)、`btn_group_demo`(14, 1/4)、`btn_toggle_demo`(15, 4/6)、`fab_demo`(44, 12/16)、`fab_action_demo`(43, 12/16) 由 T97 生成基线/手写深度页重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **38→44/161 demo · 355→405/1092 节**；生成说明基线页 114→109、手写深度页 9→8（`btn_demo` tier=None 转完现，账实校准）。
- **法源链（不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `_qbtn_src`(20)/`_qbtndropdown_src`(11)/`_qbtngroup_src`(4)/`_qbtntoggle_src`(7)/`_qfab_src`(16)/`_qfabaction_src`(0)，合计 58 份；六组法源子代理并行；字节数 + API `size`、git blob SHA-1 + API `sha` 双校验五组非空目录全吻合、CR 计数 0。目录数 vs JSON 例数：QBtn 20/20、QBtnDropdown 11/11、QBtnGroup 4/4、QFab 16/16、**QBtnToggle 7 > 6 例**、**QFabAction 0/16**——上游 `docs/src/examples/QFabAction` Contents API 404、仓库 tree 明示不存在，16 例并入 QFab 目录，空目录留档、不硬凑 1:1。
- **受控语义（坑位 22）**：`NovaFab`/`NovaBtnDropdown` 的 `updateModelValue(bool)` 只发信号不自写 `modelValue`，宿主 `onUpdateModelValue` 写回（`fb2`/`bd1` 实证）；`NovaBtnToggle.valueChanged(var)`（由 `select()`/`clear()` 发）、`NovaFabAction.clicked()`（由 `click()` 发）宿主状态位驱动；`NovaBtnGroup` 默认槽注入 3 个 `NovaBtn` 子项后 `_layout()` 迁入 `groupRow`/`groupCol` 可见。属性位读回覆盖 `text`/`tint`/`icon`/`round`/`square`/`stack`/`variant`/`halign`/`size`/`margin`/`percentage`/`ripple`/`glossy`/`label`/`split`/`hover`/`persistent`/`outline`/`dense`/`nonExpandable`/`expandableMode`/`externalLabel`/`hideIcon`/`inset`/`stagger`/`slots`/`qpagesticky`/`draggable`/`revealed`/`delay`/`anchor`。
- **页面层勘误（不改 `src/`）**：截图目检发现 3 处标杆质量缺陷——`btn_demo` 2–16 节、`btn_dropdown_demo` 2–5 节组件缺文字初值显示纯色块，`btn_group_demo` 无默认槽子项导致零尺寸不可见；生成器补公共初值（`text`/`label`，与 per-section 属性按名去重避免重复赋值）并注入 3 个 `NovaBtn` 子项，重生成后全部可见、qmllint 双根 0/0、六页 `--page` 全绿。沿用 T119 每页独立进程 e2e/截图范式（坑位 130：`QQuickWindow.grabWindow` 静态形式、applyTheme 双设、不装消息回调）。`fab_demo` 冷启动首轮 12 条非噪声提示消息、`btn_dropdown_demo` 5 条 `QML Image:` 噪声均为冷/热态偶发，热态复跑六页 0 消息 0 噪声。
- **判据**：`--static` PASS / 六页 `--page 12/13/14/15/44/43` exercised 16/5/1/4/12/12（50/50 节、0 QML 错误）/ 真实宿主 e2e **50/50 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 218 生成 · 52 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（107 条图标噪声如实，`output/_full_gate_t120.log`）/ 18 张截图目检通过。
- **如实标注与边界**：Quasar 版本化/说明性用法（Hover v2.26+/v2.27+、Animating the actions v2.30+、Vue Router 组合、原生表单提交、CSS class、服务端语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；QFabAction 空目录不硬凑；门禁报告「手写深度页（未取证）8 个 —— T96 逐节设计（含 toggle_demo / btn_demo）」为脚本静态描述文本（btn_demo 本批已转完现），如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t120_anchor.py`/`_t120_gen.py`/`_t120_diag.py`/`_t120_e2e_page.py`/`_t120_shot_page.py`/`_t120_ledger.py` 交付前清理；保留 58 份 `.vue` 法源 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。

### 7.13 T121（12-12 06:1x）· 第⑥批表单/输入控件类续批 6 页（+77 节 · 零发布）

- **口径**：伙伴「继续第⑥批，按同范式推进」+「请继续完成未完成的任务。」→ 核实 T120 收口（44/161 demo · 405/1092 节 · 指纹 `7ebd7a224b5c`）；先落 T121 转场锚点（指纹 `7ebd7a224b5c` → `6d35364f002b`），登记四批计划收官后按编号续批 ⑥。用 GitHub Contents API `docs/src/examples?ref=dev` 根清单核实 QField/QRadio/QOptionGroup/QRange/QKnob/QFile 六目录均存在，规避空目录风险。
- **六页交付**：`field_demo`(INDEX=45, 18 节/22 例)、`radio_demo`(101, 11/11)、`option_group_demo`(86, 12/12)、`range_demo`(102, 17/30)、`knob_demo`(66, 8/8)、`file_demo`(46, 11/14) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **44→50/161 demo · 405→482/1092 节**；生成说明基线页 109→103、手写深度页 8→8（本批 6 页均为 `generated-baseline`，无 tier=None 转换）。
- **法源链（不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `_qfield_src`(22)/`_qradio_src`(12)/`_qoptiongroup_src`(12)/`_qrange_src`(30)/`_qknob_src`(8)/`_qfile_src`(15)，合计 **99 份**；六组法源子代理并行；字节数 + API `size`、git blob SHA-1 + API `sha` 双校验六组全吻合、CR 计数 0。目录数 vs JSON 例数：QField 22/22、QOptionGroup 12/12、QRange 30/30、QKnob 8/8、**QRadio 12 > 11 例**、**QFile 15 > 14 例**，超出份数如实标注不硬凑 1:1；本批无 404 空目录（对照 T120 QFabAction / T118 QPageContainer）。
- **受控语义（坑位 22）**：`NovaRadio`/`NovaOptionGroup`/`NovaRange`/`NovaKnob`/`NovaFile` 的 `valueChanged(var)` 只发信号不自写 `modelValue`；`NovaKnob.dragging`/`changed`、`NovaRange.changed`、`NovaFile.selectRequested`/`rejected`、`NovaField.cleared`/`validated`、`NovaRadio.selected` 同理。本批采用「属性位绑定读回 + `on<Signal>` 状态位驱动」等效接线（每页 2–3 处实证），**不宣称全链路 v-model 复刻**；`NovaFile.selectRequested(filters)` 按组件设计只发意图不写盘。属性位读回覆盖 `label`/`tint`/`filled`/`outlined`/`standout`/`borderless`/`rounded`/`square`/`forceDark`/`clearable`/`customControlH`/`prefix`/`labelSlot`/`bottomSlots`/`loading`/`error`/`errorMessage`/`checked`/`checkedIcon`/`dense`/`leftLabel`/`sizes`/`type`/`options`/`optionLabel`/`optionValue`/`optionDisable`/`inline`/`keyboardNavigation`/`step`/`vertical`/`min`/`maxRange`/`snap`/`markers`/`markerLabels`/`trackSize`/`dragRange`/`lazyInput`/`nullValues`/`reverse`/`dark`/`leftLabelValue`/`modelValue`/`showValue`/`max`/`innerMin`/`angle`/`name`/`hint`/`tintColor`/`multiple`/`fileCount`/`maxFiles`/`accept`/`maxFileSize`。
- **页面层与取证环境（不改 `src/`）**：生成器内置**公共初值按名去重**（`prop_key` 取 `:` 前键名，per-section 优先），避免 T120 目检发现的纯色块 / 零尺寸缺陷重现；沿用 T119/T120 每页独立进程 e2e/截图范式（坑位 130：`QQuickWindow.grabWindow` 静态形式、applyTheme 双设、不装消息回调）。本批六页 `--page` 与 e2e 全程 0 消息 0 噪声，无冷/热态差异需标注；仅全量累计 153 条 `QML Image:` 图标资源噪声（如实、非 QML 错误）。截图前缀 `t121_`，18 张（1360×920）目检通过、中文可读。
- **判据**：`--static` PASS / 六页 `--page 45/101/86/102/66/46` exercised 18/11/12/17/8/11（77/77 节、0 QML 错误 0 噪声）/ 真实宿主 e2e **77/77 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 206 生成 · 58 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ 全量 **161/161 PASS 真机失败 0**（153 条图标噪声如实，`output/_full_gate_t121.log`）。
- **如实标注与边界**：Quasar 版本化/说明性用法（Range width limits v2.26+、Custom Label/Value/Disable props v2.17+、Vue 组合/原生表单提交、CSS class、服务端语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；QRadio 12>11、QFile 15>14 不硬凑；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 50 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t121_anchor.py`/`_t121_gen.py`/`_t121_e2e_page.py`/`_t121_shot_page.py`/`_t121_ledger.py` 交付前清理；保留 99 份 `.vue` 法源 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。

### 7.14 T122（12-12 06:3x）· 第⑦批信息与导航展示类续批 6 页（+37 节 · 零发布）

- **口径**：伙伴「小诺，后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T121 收口（50/161 demo · 482/1092 节 · 指纹 `570da3a11f57`）；先落 T122 转场锚点（指纹 `570da3a11f57` → `ba6b2b9df26d`），登记续批编号 ⑦。用 GitHub Contents API `docs/src/examples?ref=dev` 根清单核实 QIcon/QTime/QTimeline/QPagination/QBreadcrumbs/QMarkupTable 六目录均存在、规避空目录风险。
- **六页交付**：`icon_demo`(INDEX=54, 10 节/3 例)、`time_demo`(140, 10/16)、`timeline_demo`(141, 6/6)、`pagination_demo`(92, 7/12)、`breadcrumbs_demo`(10, 3/7)、`markup_table_demo`(75, 1/4) 由 T97 生成基线/手写深度页重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **50→56/161 demo · 482→519/1092 节**；生成说明基线页 103→99、手写深度页 8→6（`breadcrumbs_demo`/`pagination_demo` 由 tier=None 转完现，账实校准）。
- **法源链（不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `_qicon_src`(3)/`_qtime_src`(16)/`_qtimeline_src`(6)/`_qpagination_src`(12)/`_qbreadcrumbs_src`(7)/`_qmarkuptable_src`(4)，合计 **48 份**；六组法源子代理并行；字节数 + API `size`、git blob SHA-1 + API `sha` 双校验六组全吻合、CR 计数 0。**本批六组目录数与 JSON 例数精确 1:1**（3/3、16/16、6/6、12/12、7/7、4/4），无空目录、无超出份数；对照 T120 QFabAction / T118 QPageContainer 404 空目录、T121 QRadio 12>11 / QFile 15>14 超出，均如实标注不硬凑。
- **受控语义（坑位 22）**：`NovaTime.valueChanged(var)` 与 `NovaPagination.pageRequested(int)` 只发信号不自写 `modelValue`/`page`；本批采用「属性位绑定读回 + `on<Signal>` 状态位驱动」等效接线（`tm1`/`pg5` 实证），**不宣称全链路 v-model 复刻**。属性位读回覆盖 `size`/`icon`/`color`/`monochrome`/`cloudFallback`/`materialSymbolsVariations`/`namingConvention`/`importGuide`/`a11yLabel`/`modelValue`/`format24h`/`withSeconds`/`tint`/`hourOptions`/`additional`/`hint`/`layout`/`side`/`propsOnly`/`responsiveVariant`/`activeColor`/`inputStyle`/`maxPages`/`boundaryLinks`/`ellipses`/`arrows`/`separator`/`gutter`/`align`/`dense`/`title`/`columns`/`rows`。
- **页面层勘误（不改 `src/`）**：生成器新增 **`children` 注入支持**（默认槽子项）——`timeline_demo` 截图目检发现 `NovaTimelineEntry` 在 `NovaTimeline` 的 `Column` 默认槽中不自动获得宽度（宽 0 → 条目文字不可见），注入时补 `width: parent.width` 后重拍目检通过（节点 A/B、日期、正文、轴点连线全可见）；`breadcrumbs_demo` 注入 3 个 `NovaBreadcrumbsEl` 子项（宿主 `_layout()` 会设 `el.width`/`el.crumbsRef`），目检「首页 / 组件 / 面包屑」与分隔符可见。`pagination_demo` 第 2 节误用 `label`（`NovaPagination` 内部按钮属性、非根属性），真机报 `Cannot assign to non-existent property "label"`、exercised 0/7 → 改根上 `a11yLabel` 属性位，复跑六页全绿。沿用 T119–T121 每页独立进程 e2e/截图范式（坑位 130）。六页 `--page` 与 e2e 全程 0 消息 0 噪声，无冷/热态差异；仅全量累计 69 条 `QML Image:` 图标资源噪声（如实、非 QML 错误）。截图前缀 `t122_`，18 张（1360×920）目检通过、中文可读。
- **判据**：`--static` PASS / 六页 `--page 54/140/141/92/10/75` exercised 10/10/6/7/3/1（37/37 节、0 QML 错误 0 噪声）/ 真实宿主 e2e **37/37 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 198 生成 · 62 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ 全量 **161/161 PASS 真机失败 0**（69 条图标噪声如实，`output/_full_gate_t122.log`，timeline 修正后重跑最终态）。
- **如实标注与边界**：Quasar 版本化/说明性用法（Accessibility v2.25+、Custom ellipsis v2.30+、Localized digits v2.31+、Material Symbols variations、Webfont/SVG 导入与图片格式、Custom ad-hoc locale、QInput/With additional buttons/Vue Router 组合、原生表单提交、CSS class、服务端语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 56 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t122_anchor.py`/`_t122_gen.py`/`_t122_gen_skeleton.py`/`_t122_e2e_page.py`/`_t122_shot_page.py`/`_t122_ledger.py` 交付前清理；保留 48 份 `.vue` 法源 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。

### 7.15 T123（12-12 06:5x）· 第⑧批 Item/List 列表项类续批 6 页（+29 节 · 零发布）

- **口径**：伙伴「小诺，后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T122 收口（56/161 demo · 519/1092 节 · 指纹 `87abadf5d635`）；先落 T123 转场锚点（指纹 `87abadf5d635` → `555e6238604a`），登记续批编号 ⑧。从剩余 99 生成说明基线页 + 6 手写深度页中择主题统一、组件契约充足的 Item/List 列表项类 6 页。
- **六页交付**：`item_demo`(INDEX=63, 6 节/14 例)、`item_label_demo`(64, 6/14)、`item_section_demo`(65, 6/14)、`list_demo`(69, 6/14)、`slide_item_demo`(119, 1/5)、`chat_message_demo`(24, 4/10) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **56→62/161 demo · 519→548/1092 节**；生成说明基线页 99→93、手写深度页 6→6（本批 6 页均为 `generated-baseline`，无 tier=None 转换）。
- **法源链（不悬空）**：Quasar dev `.vue` 逐字留档 `_qitem_src`(14)/`_qitemlabel_src`(0)/`_qitemsection_src`(0)/`_qlist_src`(0)/`_qslideitem_src`(5)/`_qchatmessage_src`(10)，合计 **29 份**；三组非空目录本地字节数 + git blob SHA-1 复核 29/29，字节数 + API `size`、blob SHA-1 + API `sha` 双校验全吻合、CR 计数 0。**上游三重依据**：GitHub Contents API `docs/src/examples?ref=dev` 根清单逐字回收，仅 QItem/QSlideItem/QChatMessage 存在，QItemLabel/QItemSection/QList 三项均不存在；QList 子代理另报目录 API 404 + 根清单无 QList；`_qitem_src/` 14 份中含 `ItemLabel.vue` 与 `SideSection.vue`，直接证明子组件示例并入 QItem 目录。三个 0 份空目录如实留档、不复制充数、不硬凑 1:1（对照 T118 QPageContainer、T120 QFabAction）；目录数 vs JSON 例数 QItem 14/14、QSlideItem 5/5、QChatMessage 10/10 精确 1:1，三页各 14 例共用 `_qitem_src/` 法源、其 `demo.json` note 指向的空目录系上游无独立目录，账本如实标注。
- **受控语义（坑位 22）**：以「属性位切换 + `on<Signal>` 状态位驱动」等效接线为主，信号实证 `NovaItem.clicked`/`NovaItem.expandRequested`/`NovaSlideItem.slideClosed`（`st.hits++` 计数读回）；`NovaList`/`NovaItemLabel`/`NovaItemSection`/`NovaChatMessage` 为展示型组件，属性位由 `snapshot` 与状态行真实读回，**不宣称全链路 v-model 复刻**。属性位读回覆盖 `label`/`caption`/`icon`/`active`/`expandable`/`clickable`/`text`/`overline`/`header`/`lines`/`avatar`/`thumbnail`/`trailing`/`topAligned`/`separator`/`dense`/`padding`/`accordion`/`a11yLabel`/`name`/`stamp`/`tint`/`size`/`sanitization`，每节 `snapshot→exercise→snapshot` 前≠后。
- **页面层与取证环境（不改 `src/`）**：沿用 T122 `children` 默认槽注入——`NovaList` 注入 2 个 `NovaItem`、`NovaItemSection` 注入 1 个 `Text`、`NovaSlideItem` 注入 1 个 `NovaItem`，均补 `width: parent.width` 避免 Column 默认槽零尺寸；公共初值与 per-section 属性继续按名去重（`prop_key`），未复现 T120 纯色块/零尺寸缺陷。沿用 T119–T122 每页独立进程 e2e/截图范式（坑位 130），指定 `QT_QPA_FONTDIR=C:/Windows/Fonts` 后中文可读；`t123_item_light_0.png`/`t123_list_light_0.png`/`t123_chat_message_deepspace.png` 三张代表截图目检通过（组件实例、状态行、演练按钮可见，深空深底浅字对比正常，无空白卡片/纯色块）。六页 `--page` 与 e2e 全程 0 QML 错误；仅全量累计 133 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。
- **判据**：`--static` PASS / 六页 `--page 63/64/65/69/119/24` exercised 6/6/6/6/1/4（29/29 节、0 QML 错误）/ 真实宿主 e2e **29/29 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 186 生成 · 68 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态 `555e6238604a` 同步 ✓ / 全量 **161/161 PASS 真机失败 0**（133 条图标噪声如实，`output/_full_gate_t123.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **如实标注与边界**：Quasar 说明性/版本化用法（QItem 的 Vue Router / QList 组合、QSlideItem 手势触摸语义、QChatMessage 的 slot/sanitize 文本语义、CSS class、服务端语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；三个 0 份空目录不硬凑；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 62 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t123_anchor.py`/`_t123_skeleton.py`/`_t123_gen.py`/`_t123_e2e_page.py`/`_t123_shot_page.py`/`_t123_ledger.py`/`output/__pycache__` 交付前清理；保留 29 份 `.vue` 法源 + 3 个 0 份空目录 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。
- **下一批方向**：剩余 **93 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.16 T124（12-12 07:1x）· 第⑨批 滚动/视口观察/反馈类续批 6 页（+24 节 · 零发布）

- **口径**：伙伴「小诺，后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T123 收口（62/161 demo · 548/1092 节 · 指纹 `3053713944c9`）；落 T124 转场锚点（`992b7854f4b6`），按账实必校准修正 INDEX 口径后得 `e1a3f284b819`。从剩余 99 页（93 生成说明基线页 + 6 手写深度页）择主题统一、法源独立的滚动/视口观察/反馈类 6 页。
- **六页交付**：`infinite_scroll_demo`(INDEX=58, 2 节)、`intersection_demo`(61, 6 节)、`parallax_demo`(94, 5 节)、`pull_to_refresh_demo`(100, 5 节)、`resize_observer_demo`(104, 1 节)、`scroll_observer_demo`(112, 5 节) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **62→68/161 demo · 548→572/1092 节**；生成说明基线页 93→87、手写深度页 6→6（本批 6 页均为 `generated-baseline`）。
- **法源链（不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `_qinfinitescroll_src`(5)/`_qscrollobserver_src`(1)/`_qresizeobserver_src`(1)/`_qintersection_src`(6)/`_qparallax_src`(4)/`_qpulltorefresh_src`(4)，合计 **21 份 · 23081 字节**；六组子代理并行；字节数 + API `size`、git blob SHA-1 + API `sha` 双校验 **21/21 全吻合**、CR 计数 0、无 404 空目录（根清单逐字核实六目录全部存在）。三页 `usageSource` 为 `examples/_catalog/native-usage/NovaScrollObserver.json`/`NovaIntersection.json`/`NovaPullToRefresh.json`（自研契约逐字），与 Quasar dev 目录并列留档、如实标注不混为一谈、不硬凑 1:1；两类事实源口径不同，不宣称目录数 vs JSON 例数精确对应。
- **受控语义（坑位 22）**：以「属性位切换 + `on<Signal>` 状态位驱动」等效接线为主，信号实证 `NovaInfiniteScroll.load(int,var)`/`NovaScrollObserver.scroll(var)`/`NovaResizeObserver.resize(real,real)`/`NovaIntersection.intersect(var)`/`NovaPullToRefresh.refresh()`（`st.hits++` 计数读回）；`NovaParallax` 以属性位与 readonly `progress` 读回，**不宣称全链路 v-model 复刻**。属性位读回覆盖 `offset`/`tips`/`disable`/`trackHorizontal`/`verticalPosition`/`horizontalPosition`/`scrollRoot`/`debounce`/`once`/`threshold`/`interactive`/`advanced`/`rootMarginTop`/`intersectionRatio`/`transition`/`object`/`speed`/`videoBackground`/`refreshing`/`progress`/`side`/`pullDist`/`pullProgress`/`icon`/`a11yLabel`，每节 `snapshot→exercise→snapshot` 前≠后。
- **页面层与取证环境（不改 `src/`）**：三页为无视觉行为观察器（NovaResizeObserver 根 `width:0;height:0;visible:false`、NovaScrollObserver 内 `anchors.fill: parent`、NovaIntersection 为 L3 行为层 Item），生成器新增 **`visual` 可视化占位 + `wrap` 包装**（避免 Column 内 anchors.fill 布局冲突），组件实例与信号接线真实存在、占位为 demo 层可视化并如实标注；其余三页靠 `children` 默认槽注入可见中文内容（无限滚动 3 条 Text、视差前景 Text、下拉刷新列表占位），沿用 `prop_key` 按名去重，未复现 T120 纯色块/零尺寸缺陷；`import Nova.Behaviors` 仅两页保留，qmllint 双根 0 error / 0 warning / 0 Info。沿用 T119–T123 每页独立进程 e2e/截图（坑位 130），`QT_QPA_FONTDIR` 中文可读；三张代表截图目检通过。六页 `--page`/e2e 全程 0 消息 0 噪声；仅全量累计 105 条 `QML Image:` 图标资源噪声（如实、非 QML 错误）。
- **判据**：`--static` PASS / 六页 `--page 58/61/94/100/104/112` exercised 2/6/5/5/1/5（24/24 节、0 QML 错误 0 噪声）/ 真实宿主 e2e **24/24 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 174 生成 · 74 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 校准态 `e1a3f284b819` 同步 ✓ / 全量 **161/161 PASS 真机失败 0**（105 条图标噪声如实，`output/_full_gate_t124.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **账实校准勘误**：首轮锚点误用全量日志 1-based 编号（59/62/95/101/105/113）登记 INDEX，经 `--page` 实测定位为 0-based（恒差 1），修正为 58/61/94/100/104/112 并在现行锚点留痕，重投影后指纹 `992b7854f4b6` → `e1a3f284b819`；正确 INDEX 六页实测全绿。
- **如实标注与边界**：Quasar 说明性/版本化用法（QInfiniteScroll Tips、QParallax Video background / Refreshing v2.32+、Intersection Object form / Once、QScrollObserver 组合、CSS class、服务端语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；三页 native-usage 与 Quasar dev 目录并列不混；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 68 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t124_anchor.py`/`_t124_fix_index.py`/`_t124_gen.py`/`_t124_e2e_page.py`/`_t124_shot_page.py`/`_t124_ledger.py`/`output/__pycache__` 交付前清理；保留 21 份 `.vue` 法源 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。
- **下一批方向**：剩余 **87 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.17 T125（12-12 07:4x）· 第⑧批同主题续批 复合容器子项/分区类 6 页（+44 节 · 零发布）

- **口径**：伙伴「继续第 ⑧ 批，按同范式续批」→ 第 ⑧ 批 T123 已完整收口，按 T118/T119 先例判为**同主题续批**（非编号续批），编号顺延 T125；核实 T124 收口（68/161 demo · 572/1092 节 · 指纹 `635e663a581d`），落 T125 转场锚点（`8b6f10c1bab7`）。从剩余 87 基线页 + 6 手写深度页择复合容器子项/分区类 6 页。
- **六页交付**：`card_actions_demo`(INDEX=17, 6 节)、`card_section_demo`(20, 6)、`step_demo`(125, 8)、`stepper_navigation_demo`(127, 8)、`tab_panel_demo`(130, 8)、`tab_panels_demo`(131, 8) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **68→74/161 demo（46.0%）· 572→616/1092 节（56.4%）**；基线页 87→81、手写深度页 6→6。
- **法源链（不悬空）**：六组子代理并行核实 Quasar dev；仅 `QTabPanels` 有独立目录 → `output/_qtabpanels_src/` 8 份 `.vue` / 18281 字节，字节 + API `size`、blob SHA-1 + API `sha` 双校验 8/8、CR=0；`QCardActions`/`QCardSection`/`QStep`/`QStepperNavigation`/`QTabPanel` 五项 **404 + 0 份空目录**，三重依据（目标 404 + 根清单无该目录项 + 根清单通道返回数组正常）。主组件目录佐证（仅报告不复制）：`QCard/Actions.vue` + `ActionsAlignment.vue`、`QCard/Basic.vue` 内含 `<q-card-section>`、`QStepper` 13 份含 `StepError.vue`、`QStepper/LinearNavigation.vue` + `NonLinearNavigation.vue` + `HeaderClass.vue`、`QTabPanels` 8 份；本地既有 `_qcard_src`/`_qstepper_src`/`_qtabs_src` 同源佐证。**如实标注**：各子代理根清单项数报告 93/122/130/132 不一，不采信具体计数，仅取定性结论；两类事实源口径不同，不宣称目录数 vs JSON 例数精确 1:1。
- **受控语义（坑位 22）**：`NovaTabPanels.updateModelValue(var name)` 只发信号不自写 `modelValue`，采用「属性位绑定读回 + `on<Signal>` 状态位驱动」等效接线（`tps3` 实证）、`onBeforeTransition` 计数读回；其余以属性位切换读回为主，**不宣称全链路 v-model 复刻**。属性位覆盖 `align`/`padding`/`horizontalMode`/`vertical`/`responsiveMode`/`headerNav`/`a11yLabel`/`prefix`/`icon`/`color`/`doneColor`/`caption`/`done`/`spacing`/`name`/`accessibility`/`qtabs`/`disable`/`verticalQtabsQsplitter`/`swipeableInfinite`/`verticalSwipeableInfinite`/`animated`/`transitionDuration`/`infinite`/`swipeable`/`modelValue`/`count`/`currentIndex`。
- **页面层与取证环境（不改 `src/`）**：六组件均有默认槽，沿用 `children` 注入可见中文内容（操作按钮 / 说明文本 / 两个 `NovaTabPanel` 子项）+ `prop_key` 按名去重；`NovaStepperNavigation` 契约属性仅 `a11yLabel`，8 节以三档切换 + `spacing`（Row 公开属性）等效驱动并如实标注；`NovaStep.messageSlot` 为状态镜像 var 不触发 createObject，第 8 节以 `caption`/`done` 等效切换。qmllint 双根 0/0/0，六页 --page/e2e 全程 0 消息 0 噪声，仅全量累计 107 条 `QML Image:` 图标噪声（如实）。独立进程 e2e/截图（坑位 130）+ `QT_QPA_FONTDIR` 中文可读；三张代表截图目检通过。
- **判据**：`--static` PASS / 六页 `--page 17/20/125/127/130/131` exercised 6/6/8/8/8/8（44/44 节、0 QML 错误 0 噪声）/ 真实宿主 e2e **44/44 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 162 生成 · 80 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态 `8b6f10c1bab7` 同步 ✓ / 全量 **161/161 PASS 真机失败 0**（107 条图标噪声如实，`output/_full_gate_t125.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **账实核查留痕**：转场核实时见根 `PROMPT.md` 前部史料长行含 `f78476459c5e` / `8947c20ba533` 旧指纹，逐行定位确认 §1 表格现行值在 L395 为 `635e663a581d`、与 `gen_prompt.py --check` 权威值自洽 → **账本无损坏、不回改、不虚报校准**；口径判定（第⑧批同主题续批）亦在现行锚点留痕。
- **如实标注与边界**：Quasar 说明性/版本化/组合用法（Accessibility v2.25+、With QTabs / QSplitter、Custom transitions、Swipeable and infinite、Card 组合、CSS class、服务端语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；五个 0 份空目录不硬凑；a11y `interactive 44` 为分类口径、与交互完现 74 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/`+`output/`）。
- **残影与边界**：临时探针 `output/_t125_anchor.py`/`_t125_gen.py`/`_t125_e2e_page.py`/`_t125_shot_page.py`/`_t125_ledger.py`/`output/__pycache__` 交付前清理；保留 8 份 `.vue` 法源 + 5 个 0 份空目录 + 18 张截图 + 全量日志。零发布（仍 1.19.0）。
- **下一批方向**：剩余 **81 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.18 T126（12-12 08:2x）· 第⑩批 布局壳/分区容器类续批 6 页（+24 节 · 零发布）

- **口径**：伙伴「后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T125 收口（74/161 demo · 616/1092 节 · 指纹 `7d5d3752e688`），清理 T125 探针并跑清理后全链复核，落 T126 转场锚点（`3012c6e7ca2b`）；按**同范式续批编号 ⑩** 连续推进，从剩余 81 基线页 + 6 手写深度页择布局壳/分区容器类 6 页。
- **六页交付**：`drawer_panel_demo`(INDEX=39, 5 节)、`dual_side_demo`(40, 5)、`panel_demo`(93, 6)、`sidebar_demo`(117, 2)、`three_column_demo`(139, 4)、`top_navigation_demo`(147, 2) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **74→80/161 demo（49.7%）· 616→640/1092 节（58.6%）**；基线页 81→75、手写深度页 6→6。
- **法源链（不悬空）**：三组子代理并行；`QLayout` 有独立目录 → `output/_qlayout_src/` 2 份 `.vue` / 7771 字节（Container.vue 3934 / ContainerDialog.vue 3837），字节 + API `size`、blob SHA-1 + API `sha` 双校验 2/2、CR=0、Git Trees `truncated:false` 交叉核对；`QDualSide`/`QThreeColumn`/`QDrawerPanel`/`QPanel` 四项 **404 + 0 份空目录**（三重依据：目标 404、根清单无该项、根清单通道正常）。四份 native-usage 自研契约事实源逐字留档 `output/_t126_native_usage/` 6894 字节、`cmp` 与源一致，与 Quasar dev 目录并列不混、不硬凑 1:1。**如实标注**：curl 通道 502 / 直连超时，`_qlayout_src/` 为前序留档精确字节、本批经 WebFetch 核实 + 硬校验确认逐字一致，非本批 curl 下载；子代理根清单项数报告 96/122/122 不一，不采信具体计数、仅取定性结论；`NovaPanel` docs/ai/api 描述「对标 Quasar QPanel」属概念性描述、上游无目录。
- **受控语义（坑位 22）**：`toggleLeft`/`toggleRight`/`toggleSidebar`/`toggleMenu`/`requestClose` 只发信号不自写属性 → 属性位绑定读回 + `on<Signal>` 状态位计数驱动等效接线（`onLeftToggled`/`onRightToggled`/`onSidebarToggled`/`onMenuToggled`/`onCloseRequested`/`onCollapseRequested`/`onColumnResized` 实证）；`NovaPanel.toggleCollapse()` 自写 `collapsed` 并发信号；`NovaThreeColumn.columnResized` 组件内部不触发、demo 层等效驱动如实标注；**不宣称全链路 v-model 复刻**。属性/派生位覆盖 `open`/`side`/`bySide`/`showTitle`/`showActions`/`leftCollapsed`/`leftSize`/`showFooter`/`rightCollapsed`/`bordered`/`title`/`padding`/`_expanded`/`_hasHeader`/`collapsed`/`sidebarCollapsed`/`sidebarSize`/`showHeader`/`treeSize`/`_headerH`/`menuOpen`/`menuHeight`。
- **页面层与账实校准（不改 `src/`）**：五个布局壳无默认槽、用 `contentSlot`/`listSlot` alias 槽赋值注入可见中文（顶层 anchors.fill），`NovaPanel` 用默认槽 `children`；`prop_key` 按名去重。**勘误**：three_column 第 3 节原读 `_dw` 受 `width/3` 钳制恒 160 → `--page 139` 首轮 3/4，改读 `_headerH`（headerHeight 40/56/80 三档）后 4/4 全绿，如实留痕。qmllint 双根 0/0/0；六页 --page/e2e 全程 0 消息 0 噪声，仅全量累计 98 条 `QML Image:` 图标噪声（如实）。独立进程 e2e/截图（坑位 130）+ `QT_QPA_FONTDIR` 中文可读；三张代表截图目检通过。
- **判据**：`--static` PASS / 六页 `--page 39/40/93/117/139/147` exercised 5/5/6/2/4/2（24/24 节、0 QML 错误 0 噪声）/ 真实宿主 e2e **24/24 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 150 生成 · 86 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态 `3012c6e7ca2b` 同步 ✓ / 全量 **161/161 PASS 真机失败 0**（98 条图标噪声如实，`output/_full_gate_t126.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **边界**：零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）；a11y `interactive 44` 为分类口径、与交互完现 80 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；下一批续补 75 基线页 + 6 手写深度页。

### 7.19 T127（12-12 08:5x）· 第⑧批同主题续批第三次 复合容器子项/条目/骨架附属类 6 页（+43 节 · 零发布）

- **口径**：伙伴「继续第 ⑧ 批，从转场锚点恢复接续」→ T123（Item/List 列表项类）与 T125（同主题续批 · 复合容器子项/分区类）均已收口，按 T118/T119/T125 先例判为**同主题续批第三次**，编号顺延 T127；从现行 T126 转场锚点/收口段核实状态、确认口径、登记方向，史料逐字不回改。核实 T126 收口（80/161 demo · 640/1092 节 · 指纹 `61f3abe6c58f`），落 T127 转场锚点（`839f5e0ed019`）。
- **六页交付**：`breadcrumbs_el_demo`(INDEX=11, 3 节)、`carousel_control_demo`(21, 13)、`carousel_slide_demo`(23, 13)、`footer_demo`(49, 4)、`header_demo`(52, 4)、`timeline_entry_demo`(142, 6) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **80→86/161 demo（53.4%）· 640→683/1092 节（62.5%）**；基线页 75→69、手写深度页 6→6。
- **法源链（不悬空）**：三组子代理并行 + WebFetch 根清单直核；`QBreadcrumbsEl`/`QCarouselControl`/`QCarouselSlide`/`QFooter`/`QTimelineEntry` 五项 404 + 0 份空目录（三重依据：目标 404、根清单无该项、根清单通道正常）。**`QHeader` 目录确实存在**：子清单 8 份 `.vue` / API size 合计 13516 字节、Git Blobs API 8 sha 全部 base64 且 sha/size 一致、raw Basic.vue 完整；但 curl 代理 502 / 直连连接重置 / TLS 握手失败，**本批未逐字下载、不写近似内容**，`_qheader_src/` 保持 0 份空目录并留待补做双校验。主组件目录佐证（仅报告不复制）：`_qbreadcrumbs_src/` 7（含 Toolbar.vue）、`_qcarousel_src/` 17（Controls.vue / ControlType.vue 远端 size/sha 一致）、`_qtimeline_src/` 6 全部含 `<q-timeline-entry>`、`_qlayout_src/` 2。**如实**：根清单项数报告 117/122/103/122 不一，不采信具体计数、仅取定性结论；两类事实源不宣称精确 1:1。
- **受控语义（坑位 22）**：`NovaBreadcrumbsEl.clicked()` + `requestClick()` 第 3 节 `onClicked` 计数读回实证；其余五组件以属性位三档切换读回为主，**不宣称全链路 v-model 复刻**。属性位覆盖 `label`/`disable`/`icon`/`offset`/`position`/`a11yLabel`/`name`/`desktopAppLook`/`iosLookFeel`/`revealProperty`/`tint`/`title`/`subtitle`/`body`/`heading`/`side`。**如实**：CarouselControl 仅 3 属性 / 13 节、CarouselSlide 仅 2 可用属性 / 13 节、Header 可写属性仅 tint / 4 节，均三档轮换读回、不虚报契约扩展；避开 imgSrc/avatar 等 url 属性防噪声。
- **页面层与取证环境（不改 `src/`）**：六组件均在 `Nova.Controls` 且都有默认槽，沿用 `children` 注入可见中文 + `prop_key` 按名去重；生成器 `pool` 属性位轮换 + 三档值自动派生 43 节（脚本用完清理）。qmllint 双根 0/0/0；六页 --page 全程 0 消息 0 噪声；独立进程 e2e 出现 2 条 `QML Image:` 离线图标噪声（icon 属性轮换命中图标集缺失，RESOURCE_NOISE 非 QML 错误，如实标注冷/热态差异），全量累计 69 条同型噪声。独立进程 e2e/截图（坑位 130）+ `QT_QPA_FONTDIR` 中文可读；三张代表截图目检通过。
- **判据**：`--static` PASS / 六页 `--page 11/21/23/49/52/142` exercised 3/13/13/4/4/6（43/43 节、0 QML 错误 0 噪声）/ 真实宿主 e2e **43/43 节状态行前≠后** + 六页三象 3/3 / qmllint 双根 0/0 / `gen_usage_demos.py --check` 138 生成 · 92 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态 `839f5e0ed019` 同步 ✓ / 全量 **161/161 PASS 真机失败 0**（69 条图标噪声如实，`output/_full_gate_t127.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **账实核查与边界**：本地 `examples/*_demo/demo.json` 扫描 79 个 interactive 与全量 80/161 差 1，逐项核实为 `examples/controls/toggle_demo/` 兼容路径未被 glob 覆盖，discover 与门禁口径一致 → 账本无损坏、不回改、不虚报校准；a11y `interactive 44` 为分类口径、与交互完现 86 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
### 7.20 T128（12-12 09:4x）· 第⑧批同主题续批第四次 交互指令/手势反馈类 6 页（+34 节 · 零发布）

- **口径**：伙伴「小诺，小诺，接续」+「继续做 T128，收口后剩下的 63 页按同样范式往下做」→ 从 09:1x T128 转场准备/中断锚点恢复接续，按 T119–T127 同范式一气闭环、不再逐项请示；核实锚点态（指纹 `dd06d557c171`、零发布、六页仍 generated-baseline），史料逐字不回改。
- **六页交付**：`close_popup_demo`(INDEX=28, 6 节)、`ripple_demo`(106, 5)、`touch_hold_demo`(148, 5)、`touch_pan_demo`(149, 6)、`touch_repeat_demo`(150, 6)、`touch_swipe_demo`(151, 6) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **86→92/161 demo（57.1%）· 683→717/1092 节（65.7%）**；基线页 69→63、手写深度页 6→6。
- **法源链（不悬空）**：Quasar dev 根清单无 Q 前缀指令示例目录 `ClosePopup`/`Ripple`/`TouchHold`/`TouchPan`/`TouchRepeat`/`TouchSwipe`（`Q*` 为 404）逐字留档，共 **25 份** —— `_qclosepopup_src`(5/7430)/`_qripple_src`(5/3351)/`_qtouchhold_src`(3/2483)/`_qtouchpan_src`(5/7230)/`_qtouchrepeat_src`(3/2582)/`_qtouchswipe_src`(3/2807)；Git Blobs API base64 + raw 双通道，字节 + API `size`、blob SHA-1 + API `sha` **25/25 全吻合**、CR=0。本批补齐前序中断的 TouchHold(3)/TouchPan(5) 双校验（本地 `git hash-object` 8/8 OK）与 TouchRepeat(3)/TouchSwipe(3) 逐字下载；TouchRepeat `Basic.vue`/`Buttons.vue` 首次 base64 转录错位（792≠791、SHA 不符），经 raw 原文重写后复算吻合、如实留痕（T127 `MenuTree.vue` 同类）。native-usage 6 份逐字 `cmp` 一致、并列留档不混为一谈。**如实**：curl `schannel` 握手失败，下载以 WebFetch + Blobs API base64 为准。
- **受控语义（坑位 22）**：`NovaClosePopup.closed`/`NovaTouchHold.hold`/`cancel`/`NovaTouchPan.pan`/`NovaTouchRepeat.repeat`/`NovaTouchSwipe.swipe` 信号以 `on<Signal> → st.hits++` 计数读回实证（信号节 exercise 主动 emit）；`NovaRipple` 无信号、以 `open`/`settle`/`removeAt` 方法驱动；其余属性位三档切换读回，**不宣称全链路 v-model 复刻**。属性位覆盖 `closingLevels`/`depth`/`reason`/`keyboard`/`usePointer`/`duration`/`disabled`/`positioning`/`triggeringEarly`/`touchSensitivity`/`mouseSensitivity`/`preventStealing`/`horizontal`/`vertical`/`allDirections`/`threshold`/`delays`/`keyRepeat`/`keys`/`_active`/`_count`/`minVelocity`/`touchMinDistance`/`mouseMinDistance`/`directions`。
- **页面层与取证环境（不改 `src/`）**：六组件均在 `Nova.Behaviors`、无默认槽、`anchors.fill: parent`，沿用 T124 `visual` 可视化占位 + `Item` wrap 包装（T124 观察器同型），generator `_t128_gen.py` 属性位池轮换派生 34 节（用完清理）；qmllint 双根（带 `-I`）0/0/0，裸跑缺 import path 的告警为环境噪声；六页 --page/e2e 全程 0 消息 0 噪声，全量累计 77 条图标噪声（如实）。独立进程 e2e/截图（坑位 130）+ `QT_QPA_FONTDIR` 中文可读；两张代表截图目检通过（深空顶栏分段器 thumb 停亮色为 T101 既有 quirk、非本批对象）。
- **判据**：`--static` PASS / 六页 `--page 28/106/148/149/150/151` exercised 6/5/5/6/6/6（34/34 节、0 消息 0 噪声）/ 真实宿主 e2e **34/34 节状态行前≠后** + 六页三象 3/3（`output/_t128_e2e.log`）/ qmllint 双根 0/0 / `gen_usage_demos.py --check` 126 生成 · 98 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 收口态同步 ✓ / 全量 **161/161 PASS 真机失败 0**（77 条图标噪声如实，`output/_full_gate_t128.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **如实标注与边界**：Quasar 指令用法（v-close-popup 层级 / v-ripple 颜色·早触发 / v-touch-* 手势语义）Qt 无 1:1，以属性位与 signal 等效、不虚报；native-usage 与 Quasar dev 目录并列不混；a11y `interactive 44` 为分类口径、与交互完现 92 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
- **残影与边界**：临时探针 `output/_t128_decode_sources.py`/`_t128_fix_2.py`/`_t128_gen.py`/`_t128_e2e.py`/`_t128_shot.py`/`output/__pycache__` 交付前清理；保留 25 份 `.vue` 法源 + 6 份 native-usage + 18 张截图 + 全量日志 + e2e 日志。
- **下一批方向**：剩余 **63 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.21 T129（12-12 09:5x）· 第⑧批同主题续批第五次 媒体与富内容展示类 6 页（+34 节 · 零发布）

- **口径**：伙伴「继续做 T128，收口后剩下的 63 页按同样范式往下做」为连续推进指令；T128 已收口，按同范式编号顺延 T129、不再逐项请示。核实锚点态（92/161 demo · 717/1092 节 · 基线页 63 · 零发布 1.19.0）后从剩余 63 页择媒体与富内容展示类 6 页 34 节，史料逐字不回改。
- **六页交付**：`audio_demo`(INDEX=3, 6 节)、`media_player_demo`(76, 6)、`pdf_viewer_demo`(95, 6)、`flashcard_demo`(47, 6)、`compare_demo`(31, 5)、`transition_demo`(153, 5) 由 T97 生成基线重写为逐节真交互；每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`。交互完现 **92→98/161 demo（60.9%）· 717→751/1092 节（68.8%）**；基线页 63→57、手写深度页 6→6。
- **法源链（不悬空）**：native-usage 6 份逐字留档 `output/_t129_native_usage/` 11441 字节、`cmp` 一致；Quasar `QVideo` 目录实存，3 份 `.vue` / 510 字节 raw 原文双校验 3/3（size/sha/CR=0），仅作 `NovaTransition` 媒体展示佐证；`QAudio`/`QMediaPlayer`/`QPdfViewer`/`QFlashcard`/`QCompare` 五项 404 + 0 份空目录（三重依据）。两类事实源并列不混、不硬凑 1:1。**如实**：curl `schannel` 握手失败，逐字下载以 WebFetch raw 原文为准。
- **受控语义（坑位 22）**：六个信号 `playRequested`(×2)/`pageChangedByUser`/`revealRequested`/`syncScrollToggled`/`entered` 以 `on<Signal> → st.hits++` 计数读回实证；四组方法 `play/stop`、`play/pause`、`nextPage/goToPage`、`reveal/conceal` 命令式驱动；其余属性位三档切换读回，**不宣称全链路 v-model 复刻**。属性覆盖 `volume`/`loop`/`autoPlay`/`mute`/`disable`/`playing`/`showFullscreen`/`alarmPriority`/`currentPage`/`zoom`/`allowRemote`/`a11yLabel`/`revealed`/`requireConfirm`/`duration`/`perspective`/`showControl`/`showFooter`/`syncScroll`/`controlHeight`/`divider`/`show`/`clipContent`/`name`。
- **页面层与账实校准**：首轮全量门禁静态段 `compare_demo`/`transition_demo` sections 与 native-usage 漂移（5 vs 5，标题误用 `状态镜像`，事实源为 `只读派生`/`方法契约`），真机 161/161 仍 PASS；按事实源逐字改回，并把信号/方法节移到第 4/5 节、方法改为 `toggleSyncScroll()`/`_applyFinal()`，重生成后 `--static` PASS、六页与全量复跑全绿，如实留痕。按组件实际归属补 `import`（`NovaMediaPlayer`/`NovaCompare` 在 `Nova.Composite.LayoutShell`）；可视 Item 用显式 width/height 避免 Column 冲突；生成器 `_t129_gen.py` 属性位池轮换派生 34 节（用完清理）。**勘误**：信号 handler 首轮 `.capitalize()` 生成 `onPlayrequested` 等无效属性 → 改为首字母大写；`NovaTransition` 实际信号 `entered`（非 `showRequested`）、`NovaPdfViewer` 无 `close()`、`NovaFlashcard` 无 `reset()`，均按冻结面契约修正。qmllint 双根 0/0/0；`t129_compare_demo_deepspace.png`/`t129_transition_demo_light_1.png` 代表截图目检通过（compare 深灰双栏为 tint 默认渲染、非 T120 零尺寸缺陷）。
- **判据**：`--static` PASS / 六页 `--page 3/76/95/47/31/153` exercised 6/6/6/6/5/5（34/34 节）/ 真实宿主 e2e **34/34 节状态行前≠后** + 六页三象 3/3（`output/_t129_e2e.log`）/ qmllint 双根 0/0 / `gen_usage_demos.py --check` 114 生成文件 · 104 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（184 条图标噪声如实，`output/_full_gate_t129.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **边界与残影**：Quasar 媒体用法与 Qt 无 1:1、以属性位与 signal 等效；a11y `interactive 44` 为分类口径、与交互完现 98 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；临时探针 `output/_t129_gen.py`/`_t129_qvideo.py`/`_t129_e2e.py`/`_t129_shot.py`/`_t129_ledger.py`/`__pycache__` 交付前清理；保留 3 份 `.vue` 法源 + 5 个 0 份空目录 + 6 份 native-usage + 18 张截图 + 全量/e2e 日志。**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
- **下一批方向**：剩余 **57 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.22 T130（12-12 10:0x）· 第⑧批同主题续批第六次 通知与浮层反馈类 6 页（+28 节 · 零发布）

- **口径**：伙伴「收口后剩下的 63 页按同样范式往下做」为连续推进指令；T129 已收口，按同范式编号顺延 T130、不再逐项请示。核实锚点态（98/161 demo · 751/1092 节 · 基线页 57 · 零发布 1.19.0）后从剩余 57 页择通知与浮层反馈类 6 页 28 节，史料逐字不回改。
- **六页交付**：`notify_demo`(INDEX=84, 5 节)、`notify_action_demo`(83, 3)、`notify_handle_demo`(85, 4)、`dialog_demo`(35, 5)、`dialog_handle_demo`(36, 5)、`popover_demo`(97, 6) 由 T97 生成基线重写为逐节真交互（singleton 直接读写 + 真实实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径）；`demo.json` 升 `interactive-handcrafted`。交互完现 **98→104/161 demo（64.6%）· 751→779/1092 节（71.3%）**；基线页 57→51、手写深度页 6→6。
- **法源链（不悬空）**：native-usage 6 份逐字留档 `output/_t130_native_usage/` 9730 字节、`cmp` 一致；Quasar `QDialog` 12 份 `.vue` / 24892 字节逐字留档 `output/_qdialog_src/`，size/sha 双校验 12/12、CR=0；`QNotify`/`QNotifyAction`/`QNotifyHandle`/`QDialogHandle`/`QPopover` 五项 404 + 0 份空目录（三重依据：Contents 404、Git Trees 根清单无该项、QDialog 同通道正常）。两类事实源并列不混、不硬凑 1:1；curl/urllib TLS 失败、以 WebFetch raw 原文为准。
- **受控语义（坑位 22）**：`triggered`/`accepted`/`shown` 三信号 `on<Signal> → st.hits++` 实证；`NovaNotify.countAt/totalCount`、`NovaDialog.count/activeDialogs` 内省调用；句柄 `update({})` 用带早退桩的哑对象只验方法可达、不触真实 API；`NovaPopover.hide()` 命令式驱动；`NovaNotify`/`NovaDialog` singleton 直读直写。属性覆盖 `multiline`/`grouping`/`predefined`/`maxVisible`/`programmaticallyClosing`/`label`/`noDismiss`/`closeReason`/`item`/`valid`/`dismissalReason`/`progress`/`userInputValidation`/`_defaults`/`anchor`/`disable`/`opened`/`noBackdropDismiss`/`offset`，**不宣称全链路 v-model 复刻**。
- **页面层与账实校准**：五个 QtObject 组件用 visual 占位 + Item wrap（坑位 128），NovaPopover 可视 Item 直接实例化；勘误依次为补 `import Nova.Controls`、singleton 改直读直写、快照覆盖码分流（`opened`/`item.caption`/`_defaults.mode`）、单例三档顺序、e2e `QJSValue` 改 `qeval`。qmllint 双根 0/0/0；`popover_demo` 1 条 `implicitHeight` 告警源自 `src/.../NovaPopover.qml:77` 存量声明（零 `src/` 改动），如实挂账。两张代表截图目检通过。
- **判据**：`--static` PASS / 六页 `--page 84/83/85/35/36/97` exercised 5/3/4/5/5/6（28/28 节）/ 真实宿主 e2e **28/28 节状态行前≠后** + 六页三象 3/3（`output/_t130_e2e.log`）/ qmllint 双根 0/0 / `gen_usage_demos.py --check` 102 生成 · 110 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（146 条图标噪声如实，`output/_full_gate_t130.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **边界与残影**：Quasar 弹层/通知用法与 Qt 无 1:1、以属性位与 signal 等效；句柄哑对象只验方法可达；a11y `interactive 44` 为分类口径、与交互完现 104 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；临时探针 `output/_t130_gen.py`/`_t130_qdialog.py`/`_t130_e2e.py`/`_t130_shot.py`/`_t130_ledger.py`/`__pycache__` 交付前清理；保留 12 份 `.vue` 法源 + 5 个 0 份空目录 + 6 份 native-usage + 18 张截图 + 全量/e2e 日志。**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
- **下一批方向**：剩余 **51 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.23 T131（12-12 10:1x）· 第⑧批同主题续批第七次 加载与异步进度反馈类 6 页（+22 节 · 零发布）

- **口径**：伙伴「收口后剩下的 63 页按同样范式往下做」为连续推进指令；T130 已收口，按同范式编号顺延 T131、不再逐项请示。核实锚点态（104/161 demo · 779/1092 节 · 基线页 51 · 零发布 1.19.0）后从剩余 51 页择加载与异步进度反馈类 6 页 22 节，史料逐字不回改。
- **六页交付**：`loading_demo`(INDEX=72, 5 节)、`loading_bar_demo`(71, 5)、`overlay_host_demo`(87, 4)、`loading_handle_demo`(73, 4)、`inner_loading_demo`(59, 2)、`ajax_bar_demo`(1, 2) 由 T97 生成基线重写为逐节真交互（singleton 直读直写 / 真实实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径）；`demo.json` 升 `interactive-handcrafted`。交互完现 **104→110/161 demo（68.3%）· 779→801/1092 节（73.4%）**；基线页 51→45、手写深度页 6→6。
- **法源链（不悬空）**：native-usage 4 份逐字 6329 字节 + Quasar upstream 2 份逐字 1772 字节，`cmp` 全一致；`QInnerLoading` 2 份 + `QAjaxBar` 1 份共 3 份 / 4092 字节 raw 原文双校验 3/3（size/sha/CR=0）；`QLoading`/`QLoadingBar`/`QLoadingHandle`/`QOverlayHost` 四项 404 + 0 份空目录（三重依据：Contents 404、Git Trees 根清单无该项、同通道实存目录返回数组）。两类事实源并列不混；curl/urllib TLS 失败、以 WebFetch raw 为准。
- **受控语义（坑位 22）**：`NovaAjaxBar.started` 信号 `onStarted → st.hits++` 实证；`NovaLoading.count/activeCount`、`NovaLoadingBar.stop`、`NovaOverlayHost.popupCount/topPopup`、`NovaAjaxBar.increment/stop` 命令式驱动；句柄 `update(props)` 用 dead 桩只验方法可达；三个 singleton 直读直写。属性覆盖 `contentSanitization`/`_defaults.mode`/`_defaults.phase`/`_entries.length`/`settingUpDefaults`/`ajax`/`_bar.p`/`_bar.d`/`_popups.length`/`_popups[0].tag`/`entry`/`valid`/`group`/`count`/`showing`/`label`/`progress`/`ajaxFilter`，**不宣称全链路 v-model 复刻**。
- **页面层与账实校准**：三 singleton + 一 QtObject 用 visual 占位 + Item wrap（坑位 128），两可视 Item 直接实例化；首轮 `_bar` null / `_popups` 空数组快照报错 → 防御性三元；`stop()` 对哑 `_bar` 报错 → 补 stop 桩；e2e 子进程截图提示混入 stdout → 改走 stderr。qmllint 双根 0/0/0；两张代表截图目检通过。
- **判据**：`--static` PASS / 六页 `--page 72/71/87/73/59/1` exercised 5/5/4/4/2/2（22/22 节）/ 真实宿主 e2e **22/22 节状态行前≠后** + 六页三象 3/3（`output/_t131_e2e.log`）/ qmllint 双根 0/0 / `gen_usage_demos.py --check` 90 生成 · 116 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（140 条图标噪声如实，`output/_full_gate_t131.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **边界与残影**：Quasar 加载用法与 Qt 无 1:1、以属性位与 signal 等效；句柄哑对象只验方法可达；a11y `interactive 44` 为分类口径、与交互完现 110 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；临时探针 `output/_t131_gen.py`/`_t131_qsrc.py`/`_t131_evidence.py`/`_t131_ledger.py`/`__pycache__` 交付前清理；保留 3 份 `.vue` 法源 + 4 个 0 份空目录 + 4 份 native-usage + 2 份 upstream + 18 张截图 + 全量/e2e 日志。**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
- **下一批方向**：剩余 **45 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.24 T132（12-12 11:1x）· 第⑧批同主题续批第八次 平台/主题/无障碍服务类 6 页（+25 节 · 零发布）

- **口径**：伙伴「小诺，小诺，转场」按 SOP 判为转场准备（落 T132 转场锚点 `44160c2e826f` → `1e86dabec960`），「请继续完成未完成的任务。」沿用 T124/T126 先例于锚点落定后同范式连续推进、编号顺延 T132、不再逐项请示。核实锚点态（110/161 demo · 801/1092 节 · 基线页 45 · 零发布 1.19.0）后从剩余 45 页择平台/主题/无障碍服务类 6 页 25 节，史料逐字不回改。
- **六页交付**：`a11y_demo`(INDEX=0, 4 节)、`i18n_demo`(53, 4)、`platform_demo`(96, 4)、`screen_demo`(109, 5)、`theme_demo`(138, 4)、`live_region_demo`(70, 4) 由 T97 生成基线重写为逐节真交互（五 singleton 直读直写 + 零尺寸逻辑 Item 真实实例 + visual 占位 + 可操作控件 + 状态行可见反馈 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径）；`demo.json` 升 `interactive-handcrafted`。交互完现 **110→116/161 demo（72.0%）· 801→826/1092 节（75.6%）**；基线页 45→39、手写深度页 6→6。
- **法源链（不悬空）**：native-usage 6 份逐字 8776 字节、`cmp` 全一致；`QA11y`/`QI18n`/`QPlatform`/`QScreen`/`QTheme`/`QLiveRegion` 六项 Contents API 404 + 0 份空目录（三重依据：目标 404、Git Trees 根清单 `dev:docs/src/examples` 无该项且通道正常、同通道 `QVideo` present）。两类事实源并列不混、不硬凑 1:1；curl/urllib TLS 失败、目录判定以 WebFetch 为准。
- **受控语义（坑位 22）**：六组件冻结面 `signals` 全空，不虚造 `on<Signal>`，改属性位三档切换读回 + 状态位计数 `st.cN` 等效驱动 + 契约实有方法内省驱动（`contrast`/`isLargeText`/`pluralCategory`/`formatNumber`/`describe`/`snapshot`/`setThresholds`/`textStyle`/`shadowColor`/`speak("")` 等，均为无副作用或早退调用）。属性覆盖 `visibleFocus`/`lastAnnouncement`/`announcementCount`/`locale`/`bundles`/`pluralBundles`/`reducedMotion`/`novaRuntimeReady`/`isDesktop`/`enableBodyClasses`/`source`/`width`/`thresholds.lg`/`name`/`primary`/`secondary`/`accent`/`dark`/`politeness`/`lastSpoken`，**不宣称全链路 v-model 复刻**。
- **页面层与账实校准**：`NovaA11y` 属 `Nova.Design`、其余四个 singleton 属 `Nova.Services`，直读直写配 visual 占位 + Item wrap（坑位 128）；`NovaLiveRegion` 为 `width:0/height:0/visible:false` 零尺寸纯逻辑 Item（`Nova.Behaviors`），真实实例 + visual 占位同容器、属性靠绑定随 `st.cN` 更新；`prop_key` 公共初值按名去重。**首轮勘误留痕**：四页部分节「无状态变化」，根因共享属性名（`platform_demo` 四节同用 `reducedMotion`）被前序节改写，补 `":c=" + st.cN` 状态位读回后六页 25/25 全绿。qmllint 双根 0/0；两张代表截图目检通过。
- **判据**：`--static` PASS / 六页 `--page 0/53/70/96/109/138` exercised 4/4/4/5/4/4（25/25 节 · 0 消息 0 噪声）/ 真实宿主 e2e **25/25 节状态行前≠后** + 六页三象 3/3（`output/_t132_e2e.log`）/ qmllint 双根 0/0 / `gen_usage_demos.py --check` 78 生成 · 122 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（45 条图标噪声如实，`output/_full_gate_t132.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **边界与残影**：Quasar 平台/主题/无障碍为插件与全局能力、非 `Q*` 组件示例，Qt 无 1:1、以属性位与状态位等效；六组件无信号不虚造接线；a11y `interactive 44` 为分类口径、与交互完现 116 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；临时探针 `output/_t132_anchor.py`/`_t132_gen.py`/`_t132_evidence.py`/`_t132_ledger.py`/`__pycache__` 交付前清理；保留 6 份 native-usage + 6 个 0 份空目录 + 18 张截图 + 全量/e2e 日志。**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
- **下一批方向**：剩余 **39 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.25 T133（12-12 11:2x）· 第⑧批同主题续批第九次 网格与布局容器类 6 页（+20 节 · 零发布）

- **口径**：伙伴「请继续完成未完成的任务。」为连续推进指令；T132 转场锚点 `1e86dabec960`、T132 收口 `29473057b3cf` 已一气闭环，按同范式编号顺延 T133、不再逐项请示。核实锚点态（116/161 demo · 826/1092 节 · 基线页 39 · 零发布 1.19.0）后从剩余 39 页择网格与布局容器类 6 页 20 节，史料逐字不回改。
- **六页交付**：`blank_page_demo`(INDEX=8, 3 节)、`card_grid_demo`(19, 3)、`col_demo`(29, 3)、`grid_demo`(51, 4)、`row_demo`(108, 3)、`section_demo`(114, 4) 由 T97 生成基线重写为逐节真交互（可视 Item 真实实例 + visual 占位 + 可操作控件 + 状态行可见反馈 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径）；`demo.json` 升 `interactive-handcrafted`。交互完现 **116→122/161 demo（75.8%）· 826→846/1092 节（77.5%）**；基线页 39→33、手写深度页 6→6。
- **法源链（不悬空）**：native-usage 6 份逐字 7381 字节、`cmp` 全一致；`QCol`/`QRow`/`QGrid`/`QCardGrid`/`QSection`/`QBlankPage` 六项 Contents API 404 + 0 份空目录（三重依据：目标 404、Git Trees 根清单无该项且通道正常、同通道 `QVideo` present）。两类事实源并列不混、不硬凑 1:1；curl/urllib TLS 失败、目录判定以 WebFetch 为准。
- **受控语义（坑位 22）**：六组件冻结面 `signals` 全空，不虚造 `on<Signal>`；改可视 Item 属性位三档切换读回 + 状态位计数 `st.cN` 等效驱动 + 契约实有方法驱动（`NovaRow.relayout()` 为唯一方法）。属性覆盖 `showHeader`/`showFooter`/`headerHeight`/`showFilter`/`filterHeight`/`cols`/`offset`/`gutter`/`columns`/`_cols`/`autoFlow`/`spacing`/`justify`/`align`/`title`/`padding`/`dividerColor`，**不宣称全链路 v-model 复刻**。
- **页面层与账实校准**：`NovaCol`/`NovaRow`/`NovaGrid`/`NovaSection` 属 `Nova.Controls`、`NovaCardGrid`/`NovaBlankPage` 属 `Nova.Composite.LayoutShell`，按实际归属补 import；六组件均为可实例化 Item，显式 width/height + `anchors.centerIn` 实例化、外套 Item 容器与 visual 矩形占位同层，不注入默认槽子项。沿用 T132 状态位读回口径，**本批无首轮勘误**、六页首轮全绿。qmllint 双根 0/0；两张代表截图目检通过（NovaSection `title` 属性真实渲染标题文字）。
- **判据**：`--static` PASS / 六页 `--page 8/19/29/51/108/114` exercised 3/3/3/4/3/4（20/20 节 · 0 消息 0 噪声）/ 真实宿主 e2e **20/20 节状态行前≠后** + 六页三象 3/3（`output/_t133_e2e.log`）/ qmllint 双根 0/0 / `gen_usage_demos.py --check` 66 生成 · 128 手写 PASS / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**（166 条图标噪声如实，`output/_full_gate_t133.log`）/ 18 张截图（1360×920）目检通过、中文可读。
- **边界与残影**：Quasar flex CSS 类 / QTable 栅格 / 布局壳与 Qt 无 1:1、以属性位与状态位等效；六组件无信号不虚造接线；`NovaCardGrid`/`NovaBlankPage` 槽注入型 `alias` 属性未赋值、只驱动普通 RW 属性；a11y `interactive 44` 为分类口径、与交互完现 122 页不同口径；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债；临时探针 `output/_t133_gen.py`/`_t133_evidence.py`/`_t133_ledger.py`/`__pycache__` 交付前清理；保留 6 份 native-usage + 6 个 0 份空目录 + 18 张截图 + 全量/e2e 日志。**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。
- **下一批方向**：剩余 **33 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。

### 7.26 图片/图标显示修复（12-12 12:0x）· avatar/card/icon 三页真实加载（零发布）

- **口径**：伙伴点名「NovaAvatar、NovaCard、NovaIcon 演示程序中的图片没有显示……这是我关心的，而你重点忽略了」并给出 Quasar 对标代码 `<q-avatar><img src="cdn.quasar.dev/img/avatar.png"></q-avatar>` + `q-icon name+color+size` 六连（font_download/warning/format_size/print/today/style），明示「我要实现的就是这种方式加载图片」。判为图片/图标真实显示 defect 修复（非新批次、不改 tier、不升版），以该代码为验收标准。
- **实测根因（Windows 真机 + offscreen 双平台、枚举 Image.source/status、捕获 QML 日志）**：① avatar 第 5 头像空白 + card 报 `Cannot open: .../src/pyside_nova/qml/docs/assets/gallery/page-01.png`——`source` 为 `url`，demo 内相对路径 `../../docs/...` 经组件内部 `Image` 以**组件目录**为基准解析而漂移；② icon 十节 `mdi:home` 全空——`NovaTheme.iconLocalRoot=""` 且根 `/icons/` 被 gitignore（fetch_icons 产出不入库）→ 走 provider CDN，离线 jsdelivr TLS 握手失败 → Image.Error；③ card 媒体区本为纯色占位块（CDN 图离线不加载的设计取舍）。**坑位刷新**：`Image.source` 接收相对路径时基准是**声明 Image 的 QML 文件所在目录**，跨组件传递 url 必须用 `Qt.resolvedUrl` 在调用方固化为绝对 URL；offscreen 下 MultiEffect 无 GPU 后端不产像素，视觉验收须用 Windows 真机。
- **修复（`src/` 零改动）**：官方头像 avatar.png（80×80）/ 卡片配图 mountains.jpg（900×601）逐字下载落 `examples/{avatar,card}_demo/assets/`，`Qt.resolvedUrl(...)` 固化绝对 URL 走真实 `Image`（等效 `<img src>`）；material 6 图标 + mdi chevron 逐字下载（unpkg 通道，jsdelivr TLS 失败）落 `docs/assets/icons/{material,mdi}/`（已入库区、不受 `/icons/` gitignore 影响），三页 `Component.onCompleted` 置 `NovaTheme.iconLocalRoot=Qt.resolvedUrl("../../docs/assets/icons")` 走 NovaIcon 官方本地图标包通道、缺失自动回落 CDN。avatar Basic 例真实 NovaIcon 白房子头像 + 六连 `name+color+size`；icon 第 1 节六连、余节 `material:home` 真实显示；card 媒体 img 档真实山脉配图 + `Title·bottom` 覆盖、parallax/video 保留色块如实标注。
- **判据**：`--static` PASS / 三页 `--page 4/18/54` 全 `ok:true` exercised 1/6/10 noise=0 / qmllint 三页 0/0 / 全量 **161/161 PASS 真机失败 0**、图标噪声 **166→75 条**（本地图标包生效、只改善不退化，`output/_full_gate_iconfix.log`）/ 三张 Windows 真机截图目检通过（人物头像、白房子、六连 material、山脉配图均真实可见，`output/_probe_*_fix.png`）。avatar 运行时 5 条 `Flow anchors` 属存量 warning、非本次引入、qmllint 静态 0。临时探针清理、截图与门禁日志保留。**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。

### 7.27 avatar 在线图片方向纠正（12-12 12:1x）· NovaAvatar 内嵌 NovaImg src=在线 URL

- **口径**：伙伴二次纠偏「一个一个说，NovaAvatar 我要实现在线图片 `<q-avatar><img alt="User avatar" src="https://cdn.quasar.dev/img/avatar.png" /></q-avatar>`，也即头像里边包含 NovaImg、src=在线URL」。12:0x 段曾把头像做成**本地下载副本**（`assets/avatar.png`）属方向偏离；本次仅纠正 avatar_demo，card/icon 保持不动。`src/` 零改动。
- **实测**：`QNetworkAccessManager.get(cdn.quasar.dev/img/avatar.png)` → NoError / 200 / 16777B / QImage 80×80；QML `NovaAvatar{NovaImg{src:在线URL}}` onStatusChanged → `status=loaded`、内部 `Image.status=1`(Ready)；avatar2~5.jpg 全 200。旧账 jsdelivr TLS 失败属别的 CDN，与 cdn.quasar.dev 可达不冲突。
- **修复**：`imgOf` 改 5 个在线 URL；Basic 第 5 例改为 `NovaAvatar { NovaImg { src: st.imgOf[st.s1Img]; alt; fit:"cover"; noSpinner:true } }`（`<q-avatar><img src></q-avatar>` 等效，真实网络加载）；状态文字显 `img.src`+`status`；注释同步在线口径。本地 avatar.png 保留（账本史料引用）、demo 不再用。
- **坑位**：`NovaAvatar.source` 走组件内部 `Image`（相对路径以组件目录为基准漂移，故 12:0x 用 file URL 规避）；而伙伴要的 `<img>` 默认槽语义应由 **`NovaAvatar` 默认子项 `NovaImg{src}`** 承载——NovaImg 的 `src` 是 `url`，**在线 https 绝对 URL 直接可用**（Qt 网络栈实测），无需 `Qt.resolvedUrl`。QML Image 异步网络加载需真实时间（`processEvents` 快速泵只会停在 `loading`，须 `time.sleep` + processEvents 交替或真实事件循环才到 `loaded`）——离屏门禁据此用真实等待取证。
- **判据**：qmllint 0/0 / `--static` PASS / `--page 4` ok:true noise=0 / 两态 Windows 截图在线人物头像真实显示且换图生效 / 全量门禁 `output/_full_gate_onlineavatar.log`。零发布（1.19.0、HEAD `751ed38`）。

### 7.28 avatar 在线图片「方角→圆形头像」纠正（12-12 12:2x）

- **口径**：伙伴看截图纠偏「你就方方正正给放一张图片啊？图片包裹在 NovaAvatar 中，是一个头像啊！」——12:1x 的在线头像虽真实加载但是**方角矩形**，诉求是**圆形头像**（对标 q-avatar `border-radius:50%`）。仅改 avatar_demo 第 5 例，`src/` 零改动。
- **实测穷举（关键坑位）**：Qt 6.12 下四方案全方角——A `NovaAvatar.source`、B `source+内嵌 NovaImg`、C `NovaImg only`、D 裸 `Rectangle{radius:48;clip:true}` 包 NovaImg/Image；`layer.enabled:true`/MultiEffect mask 把内容层吞成纯色圆（坑位 49）。**环境铁律：Qt Quick `clip` 只裁矩形，不按 `radius` 裁子项**；唯一稳定圆形裁切 = `Canvas{arc clip + drawImage}`（裸 Canvas 实测圆形、离屏/真机一致）。
- **修复**：Basic 第 5 例改为 `NovaAvatar{color:"transparent"; Canvas{anchors.fill; src:在线URL; onSrcChanged→loadImage; onImageLoaded→requestPaint; onPaint arc clip+drawImage}}`；在线图片经 Canvas.loadImage 走 Qt 网络栈真实加载（非本地副本）、arc clip 裁圆；加载期紫色占位圆、loaded 绘真图；换图切 URL 触发重载重绘。注释/note 同步「圆形 Canvas 照片槽 + arc clip」口径，如实标注 NovaImg 在此环境无法圆角的取舍。
- **判据**：qmllint 0/0 / static PASS / `--page 4` ok:true noise=0 / 两态 Windows 截图在线头像为圆形且换图生效（`_probe_avatar_round_{initial,switched}.png`）/ 全量门禁 `output/_full_gate_roundavatar.log`。零发布（1.19.0、HEAD `751ed38`）。

### 7.29 card 媒体配图转在线 URL（12-12 12:3x）

- **口径**：伙伴「按节奏继续」——沿用 Avatar 在线图片真实加载的节奏，顺延 NovaCard。仅改 card_demo 第③节 img 档，`Image.source` 由本地 `Qt.resolvedUrl("assets/mountains.jpg")` 改为在线 URL `https://cdn.quasar.dev/img/mountains.jpg`（Media.vue 官方配图，curl 200/158237B），走 Qt 网络栈真实加载、等效 `<q-card-section><img src>`，非本地副本。parallax/video 档离线无素材仍色块+契约等效、如实标注。截图取证须真等网络加载（同 §7.27 坑位）。
- **NovaIcon 不动（如实）**：伙伴给的 `q-icon name+color+size` 是图标名非图片 URL；icon_demo 已用本地 material SVG（7 份齐全）真实矢量渲染 6 连图标 + home，视觉达标，不改成在线。
- **判据**：qmllint 0/0 / static PASS / `--page 18` ok:true sections=6 exercised=6 0 消息 noise=0 / Windows 截图在线山脉配图真实显示（`_probe_card_online.png`）/ 全量门禁 161/161 PASS 真机失败 0（`_full_gate_cardonline.log`）。零发布（1.19.0、HEAD `751ed38`）。

### 7.30 icon 转动态图标资源（12-12 12:4x）· 裸 name + 在线 Iconify + color 映射

- **口径**：伙伴确认图片已 CDN 实现，但纠偏「NovaIcon 依然是静态图标资源，我创建 pyside-nova 组件库的很大一个原因就是看中了 Quasar 的动态图标资源，所以必须像这样 `<q-icon name="font_download" color="primary" size="32px" />` 等 6 连」。诉求 = 给 name 就动态渲染、带 color/size，非预下载静态 SVG。仅改 icon_demo，`src/` 零改动。
- **组件本就动态**：NovaIcon 有完整动态链 `icon`→`NovaIconSet.resolve`（八通道归一化）→ provider（`_remote=providerUrl`）→ Image → MultiEffect 单色化；裸名 `font_download` 走 defaultProvider=material。12:0x 把 demo 做成 7 份本地静态 SVG + iconLocalRoot 才"静态化"，本次回归原生动态架构。
- **CDN 坑位**：内置 material provider 指向 jsdelivr——本机 curl schannel 握手失败、Qt 网络栈 `RemoteHostClosedError`；unpkg 可用（标准 24px 无 fill SVG）；Iconify REST `api.iconify.design/material-symbols/<name>.svg` 可用（fill=currentColor、1em）。**关键坑**：在线 SVG 经 `MultiEffect` 着色在本宿主一律失效（Iconify 1em / unpkg 24px 都全黑）——本地同步 SVG（avatar 页）却着色正常。解法：Iconify `?color=<hex>` 让 SVG 自带色 + `monochrome:false` 跳过 MultiEffect（`_probe_iconify_color.png` 实测蓝/橙/青绿成功）。
- **修复**：页级 `iconColor` 映射（name→hex）供 provider url 函数按 name 拼 `?color=`；`registerProvider("material",{url:...Iconify...})` 覆盖 TLS 失败的 jsdelivr；`iconLocalRoot=""` 强制走在线；全部图标裸名（font_download/warning/format_size/print/today/style/home/star/check）；六连与各节 `monochrome:false` 保留 SVG 自带色（第 5 节 monochrome 演练保留原绑定不去重）。
- **判据**：qmllint 0/0 / static PASS / `--page 54` ok:true sections=10 exercised=10 noise=0 0 消息 / 31 个 Image source 全为 Iconify 在线 URL、0 错误日志 / Windows 真机截图六连蓝橙灰青绿橙紫 + home 红全彩显示（`_probe_icon_dynamic.png`）/ 全量 161/161 PASS 真机失败 0（`_full_gate_icon_dynamic.log`）。**零发布**（1.19.0、HEAD `751ed38`）。

### 7.31 全页面图标照动态标准过一遍（12-12 14:4x）· 组件层统一 Iconify + color 自动注入

- **口径**：伙伴「其他页面也照这个标准过一遍图标」+ 明确选「全部演示页 / 允许改组件层」。范围 = 161 usage demo + gallery 总览 legacy 页；emoji/符号（◆☆🔔☰）走 text 通道保持原样，只处理走 CDN 的 `mdi:`/`material:`/`material-outlined:`/裸名图标。
- **实测根因**：内置 `_providers` 全指向 jsdelivr，本机 curl/Qt 网络栈全握手失败（000）——故 §7.30 之前除 icon_demo 页级覆盖外，其余页图标全空。Iconify REST 实测：`mdi` / `material-symbols`（含 `-outline`/`-sharp`/`-rounded` 后缀）/ `ion` / `eva` / `fa6-solid`/`fa6-regular`/`fa6-brands` / `bi` / `la` 全部 200；`material-round` 正确后缀是 `-rounded`（`-round` 404）；`font_download` 下划线名走 `font-download` 连字符 200。demo 用到的 material 名（mail/alarm/movie/list/info/print/today/style/warning/favorite/star/check/settings）全部 200。
- **改动（组件层，`_` 私有成员不进 API 冻结面）**：① `NovaIconSet._providers` 全部 URL 由 jsdelivr 切 `api.iconify.design/<集合>/<name>.svg`（函数式 url 内做 v4→v7、下划线→连字符、variant 后缀、FA6/la 命名归一）；② `NovaIcon._remote` 在 URL 为 http 且不含 `color=` 时按当前 `root.color` 追加 `?color=`（color 在绑定块内显式读取以保证变更重算），provider 已自带 color（icon_demo 页级覆盖）不重复注入；③ 新增私有 `_coloredOnline`：`kind==="svg"` 且 URL 含 http + `color=` 时 MultiEffect `colorization=0` 保留 SVG 自带色（本机对在线 SVG 着色失效），本地图标包（file://）无 color 仍走原 monochrome 着色。公开属性/方法签名零改动，`examples/` 各页零改动。
- **判据**：qmllint 两文件 0 error（warning 均为存量行）/ `--static` PASS / `--page 4/12/54/55/56/129/43` 全 ok:true noise=0（icon_demo 10/10、tab_demo 16/16、fab_action 12/12 全 exercised）/ Windows 真机截图：`_probe_icon_global_icondemo.png` 六连蓝橙灰青绿橙紫 + 红 home 不回归、`_probe_icon_global_tab.png` 蓝信封/灰闹钟/深灰电影板、`_probe_icon_global_btn.png` 白底加号、`_probe_icon_global_avatar.png` 圆形在线头像 + 内联 SVG 不受影响、`_probe_icon_global_gallery.png` 总览左侧 24 导航图标全可见 / Iconify URL 在 icon_demo 16+、tab_demo 42、expansion 7、fab 2 枚举命中 / 全量 **161/161 PASS 真机失败 0 噪声 0**（`_full_gate_icon_global.log`）。**零发布**（1.19.0、HEAD `751ed38`）。
- **如实边界**：探针 `Image.status` 读回为 `?`（属性名/类型读取口径问题，非加载失败），以真机截图为最终判据；`check_qmllint.py` 全库超预算系 PySide6 6.12.1 升级后现网膨胀（T72），与本轮无关、未改预算。

## 7.32 12-12 16:0x · 双宿主决策收口 + 品牌伞方案 A 落地 + 升版 1.20.0（发布动作归 CSA）

- **口径**：伙伴「就这样定下来了」五连指令——① 两份 md 是否还需修改并归档 docs/ 合适目录；② 清理演示程序留下的图片；③ 后续任务按节奏一并完成；④ 升级版本号到 1.20.0（伙伴自己发布）；⑤ 列出双宿主流程。
- **两份 md 需修改（判断结论）**：均需，但按「史料逐字不回改」用**追加决策层**而非改写正文。`Nova双宿主发行版落地实施方案.md` V2.0.0「状态：待决策」→ **V2.1.0 Decided**：新增 §0.2 决策记录（6 项定案 + 命名约定 + 1.20.0 状态变更）、§10 决策结果、§0.1 修订记录新行、附录 B 存档路径补注；`Nova品牌伞A方案-三处文案.md` 草案 v1 待确认 → **定案 v1.1 已落地**：头部加落地记录、§3 状态更新、§4 四项全勾。归档 `docs/prescript/PLAN_DUAL_HOST.md`（370 行）与 `docs/prescript/ARCHIVE_BRAND_UMBRELLA_A.md`（169 行），归口理由：该目录已有 `ARCHIVE_NovaIncubator_Naming.md` / `GUIDE_BRAND_MARK.md` / `WHITEPAPER.md`，是宪章·品牌·战略文书区；E: 原件与归档版逐字一致，V1.0.0 原文存档仍在 `E:/360Download/`。
- **图片清理（精确边界）**：`examples/avatar_demo/assets/avatar.png`(16777B) 与 `examples/card_demo/assets/mountains.jpg`(158237B) 为 12:0x 下载的本地副本，12:1x/12:3x 改在线 URL 后全仓 grep 零代码引用（命中均为在线 URL 或史料注释）、`git ls-files` 未跟踪 → 删除并 `rmdir` 两个空目录。**保留**：`docs/assets/icons/{material,mdi}/` 9 个 SVG（avatar/card demo 的 `NovaTheme.iconLocalRoot = Qt.resolvedUrl("../../docs/assets/icons")` 仍在使用）、`output/` 下 372 张取证截图与 33 份 `_full_gate_*.log`（账本判据引用）、`examples/controls/` 与 `docs/assets/gallery/` 的历史演示截图。
- **方案 A 三处文案落地**：`README.md`/`README_zh.md` 在两句 Quasar 引用块之后插入品牌伞中英两行（中文版中文在前）；`pyproject.toml` `description` 尾句扩为 `...for PySide6, sharing one QML core with the Qt6 C++ host distribution.`（`name` 不动）；`mkdocs.yml` `site_description` 改「Nova 双宿主发行版矩阵中的 PySide6 宿主版 — 企业级 QML 组件库（对标 Quasar Framework）」；新增 `docs/BRAND.md`（三层结构、共享边界表、命名约定、MIT 许可边界），不改 `nav`/`site_name`/首页。
- **升版 1.20.0 全量重投影**：`__about__.py` 唯一版本源 1.19.0→1.20.0，两处 logo `alt` 版本印记同步；`gen_api_freeze.py` 生成 `api/nova-api-1.20.0.json` + 重写 `docs/API_FREEZE.md`（161 类型、指纹 `e3806f07d68ef65d` 与 1.19.0 相同，API 面零漂移）；`scripts/gen_usage_demos.py` 4 处法源/印记硬编码与 `scripts/verify_usage_gallery.py` `frozen_types()` 事实源同步，`--catalog` 重投影 `examples/_catalog/catalog.json`（`frozenApi`/`baseline`）+ 61 份 `native-usage/*.json`（`pinned_version`），`--check` 幂等 PASS；`gen_apidocs.py` 重投影 `docs/ai/`（`index.json` version 1.20.0、fingerprint `e93b0c0ea23021f5`、generated 12-12；8 份 API 页仅 `line` 行号因组件层 URL 改写偏移，无签名变化）。
- **判据**：`--static` PASS / `--page 4/18/54` 全 ok:true noise=0 / API 冻结 161 类型零漂移 / a11y 161/161 / `gen_usage_demos --check` 幂等 / `gen_prompt --check` 同步 / 全量 **161/161 PASS**（`output/_full_gate_1200.log`）。`check_all.py --tier static` 的 qmllint 预算 FAIL 为 PySide6 6.12.1 升级后现网膨胀（T72），与本轮无关、未改预算。
- **发布边界**：版本已升 1.20.0，但 HEAD 仍 `751ed38`、无新 tag、无 commit / push / PyPI —— 按伙伴「我发布」，发布动作由 CSA 执行，本轮不做提交或推送。
- **双宿主流程**：S0 工具链与基线对齐（1 天）→ S1 证伪型 PoC（2–4 天，1 组件 + 1 单例 ≤120 行）→ Gate 1 决策门（0.5 天，含 **D1 断网 + 本地图标根实测**）→ S2 发行工程（仅行权后 4–8 周）→ S3 条件性发布；每阶段带出口准则与止损条件，详见 `docs/prescript/PLAN_DUAL_HOST.md` §6。

## 7.33 12-12 17:1x · A 路「脚手架上收」单页试点（btn_demo · 不铺开 · 发布后工作区改动）

- **诉求**：伙伴「咱们的 qml 文件相比于 Quasar 模版、脚本文件，虽然功能实现了，但写法不优雅，而且代码量也多很多！你开动超脑想想有无好的、可行办法」→ 小诺给事实基线与 A/B/C/D 四路 → 伙伴定「先做 A 的单页试点，选 btn_demo 一页」。
- **事实基线（严格逐行口径，纠两处统计偏差）**：Core 165 QML / 28,672 行（均 173、中位 138、max `NovaTable` 1829）；examples 176 页 / 47,751 行（均 271、中位 195、max `gallery/main.qml` 3973）；整页 `AUTO-GENERATED` 33 页 / 6,278 行（13%），手写 143 页 / 41,473 行；`examples/_kit/` 仅 `DemoCard.qml`(89) + `DemoPalette.qml`(54) = 143 行。Core 生成器注入块 1,219 行(4%)、注释 3,166(11%)、空行 2,889(10%)；examples 严格脚手架行 4,352(9.1%)，其中**可数据驱动替换的固定形态行 2,973(6.2%)**（`cN` 状态位 628、`sN()` 656、snapshot switch/case 2,046、exercise 630、`cards` 308、hits 84 → 口径校正：早期「生成物块 81%」「脚手架 77%」均为标记后一路置真到文件末尾的算法偏差，已废弃）。
- **客观判断**：「代码量多」是**对比层次错配**——Quasar 一行 `<q-btn/>` 是消费侧，背后是 Vue SFC 编译器 + props/slots/computed 糖 + CSS + 构建链；我们展示的是实现侧 + 161 页逐节演示（等价于整个文档站示例）+ 门禁取证脚手架。QML 无编译期糖，`Accessible.*` 368 处、`required property` 171、`Behavior on` 88、`Canvas` 14 属 Qt 平台税；`inline component` 仅 12 处说明 Qt 6 组合能力未用足。**不可走**：引入模板编译链（C++ 宿主须直接 import 同一份 QML，毁双宿主根基）、改 161 类型公开签名（API 冻结）。**四路**：A 脚手架上收（首推）/ B 消费侧配方层（片段库+`inline component`，零 API 风险）/ C 注入块外置（留 2.0）/ D 认平台税不硬压。
- **改动（仅单页，不铺开、不改生成器模板、`src/` 与 API 面零改动）**：新增 `examples/_kit/DemoHarness.qml`（66 行，QtObject 派生）——`count`/`steps`/`probes` 页级注入、`levels` var 数组状态、`hits` 计数；`reset()` 建全 0 数组、`at(idx)` 取档、`step(idx)` 按 `steps` 取模切档（整体 `levels = a` 换值触发依赖绑定重算）、`hit()`、`snap(idx)` 用 `p.obj[p.prop]` 动态取 QObject 属性拼 `<idx>:<tag>=<值>`，与旧逐节 `case` 语义等价。`examples/btn_demo/main.qml` **417→367 行（-50 / -12%）**，git diff 80 insertions / 129 deletions：删 `QtObject` 状态模型(20 行)、16 个 `sN()`(16 行)、`snapshot` switch(21 行) 与 `exercise` switch(20 行)；改为 `DemoHarness { id: st; count: 16; steps: [3,3,3,2,...] }` + `Component.onCompleted` 注入 16 项 `probes`：{tag,obj,prop} + 页级 `function snapshot(idx){return st.snap(idx)}` / `function exercise(idx){st.step(idx)}` 两行转发；`st.cN`→`st.at(N)` 32 处、`demoRoot.sN()`→`demoRoot.exercise(N)` 16 处（演练按钮与门禁完全同路径，贴合 `demo.json` 的 `buttons` 契约）、`st.hits++`→`st.hit()`；顶部注释追加 A 路试点说明。
- **门禁契约零改动（设计硬约束）**：`verify_usage_gallery.py` 静态检查 `function snapshot(`/`function exercise(` 字符串 + 每节 `on[A-Z]` 锚点 ≥16（实测 19）；真机 `qeval` 走 `snapshot(i)→exercise(i)→processEvents→snapshot(i)` 判前≠后；`sections.length`/`cards.length`/`componentName`/`pal` 四项契约；`demo.json` 的 `exerciseContract` 与 `interactiveSections: 16` 均未改。
- **判据**：qmllint 两文件 **0 issue**（初稿 `for (var i...)` 触发 `block-scope-var-declaration` warning，改 `let` 消除）/ `--static` PASS / **`--page 12` `{"ok": true, "sections": 16, "exercised": 16, "noise": 0}`**（16 节状态变化全被捕获，证实 QV4 中 `obj[prop]` 动态读属性有效）/ Windows 真机截图 `output/_probe_harness_pilot.png`（演练 1..16 条、01 Standard / 02 Custom colors / 03 With icon / 04 Round 卡片、状态行 `c1=tx=按钮` 等、白色加号图标全部正常）/ 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_harness_pilot.log`，846/1092 节真机取证通过）/ API 冻结 161 类型零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`gen_prompt --check` 同步。
- **坑位**：① `probes` 必须 `Component.onCompleted` 注入——声明期求值时 `bn1..bn16` 子项 id 尚未创建会得 undefined；② `levels` 是 `var` 数组，必须整体换值才发变更通知，原地 `levels[k]=` 不触发绑定重算；③ harness 的 `Component.onCompleted: reset()` 早于页级 onCompleted，但 `snap()` 仅在门禁调用时使用，无竞态；④ `p.obj[p.prop]` 对 QColor 返回 `#ff1976d2` 式带 alpha 字符串，与旧 `(bn2.tint)` 逐字一致，非回归。
- **状态与铺开评估**：v1.20.0 已由 CSA 发布（HEAD `48578f1`、tag `v1.20.0`），本轮为**发布后工作区新改动**，未另做提交/推送。试点证明 A 路可行、门禁零风险；铺开需同时改 `gen_usage_demos.py` 模板（33 个生成页）与 122 个 interactive 手写页，一次性新增 harness 66 行、预计净省约 2,900 行，是否铺开待 CSA 按节奏决定。B 路（消费侧配方层）可独立并行、零 API 风险。

## 7.34 12-12 19:4x · B 路「消费侧配方层」单页试点（drawer_demo · 完现 QDrawer Usage + Dogfooding + 反向打磨）

- **诉求**：伙伴「B 路先做零风险的配方层，小诺，拿NovaDrawer演示程序实验？完现 https://quasar.dev/layout/drawer 之 Usage」→「小诺，要求Dogfooding」→「小诺，实现演示程序的另一个目的是反向打磨对应的组件🤝」。三条合流：① 只做消费侧配方层、零 API 风险；② 配方与演示必须自产自用，即用 `pyside-nova` 自己的 Nova 组件去搭 Quasar-style 消费侧场景，不靠裸 `Rectangle/Text` 拼业务 UI；③ 演示不只是展示 Usage，还要在真实组装中暴露并修对应组件缺陷（沿用 F-16「写演示中发现 `NovaSelect.clearable` 真缺陷并修组件」范式）。
- **法源与零风险边界**：`upstream/cache/usage-2.35.5/QDrawer.json` `example_total: 9` / `section_count: 6`，节-例映射逐字核实：`Basic` 4（Basic / HeaderPicture / Menu / MenuSeamless）、`Desktop and mobile behavior` 0（说明性）、`Mini-mode` 4（MiniClickEvent / MiniMouseEvents / MiniSlot / MiniToOverlay）、`Overlay mode` 1（OverlayMode）、`Keyboard dismissal` 0、`Your responsibilities` 0（后两节属 Accessibility v2.25+ 说明性节）。`output/_qdrawer_src/*.vue` 9 份逐字留档。WebFetch `quasar.dev/layout/drawer` 超时（`AI summary timed out after 60s`，仅返回前 15000/46661 字符），改以本地留档 + 缓存 JSON 为精确法源。**不改**：`src/**/qmldir`、161 类型公开成员、`gen_usage_demos.py` 模板、`api/nova-api-1.20.0.json`；只在 `examples/_kit/` 与 `examples/drawer_demo/` 落地。
- **消费侧配方（B 路核心）**：新增 `examples/_kit/DrawerRecipe.qml`——一行 `DrawerRecipe { variant: "basic"; pal: ... }` 即得到完整 containerized QLayout（对标 Quasar 一行 `<q-drawer>`）。片段库用 QML `inline component` 定义 `MenuRow`/`FiftyRows`/`Lorem`/`HeaderPicture`/`MiniIcons`/`ScrollMenu`；Qt 6 inline component 定义体作用域隔离，一律以自身 property 传参、实例化处接线（不引用文件根 `root`，`ScrollMenu` 用自身 `signal rowTapped()` 转发）；9 个官方 example 由 `variant` 数据驱动切换。`Loader` 按需装配：只有 `basic` 实例化 50 行 `FiftyRows`（左右各一），只有 `header-picture` 实例化在线底图与在线头像，只有 `mini-slot` 实例化四色图标——12 个配方实例共用片段而不各自堆 QML。`stateLine` 从内部 `leftDrawer/rightDrawer` 真读回 `variant/L/R/mini/ov/exp/bp/bd` 7 项状态，非空壳声明。
- **Dogfooding 边界**：配方内业务 UI 100% 由 Nova 自有组件搭成——`NovaLayout`/`NovaHeader`/`NovaToolbar`/`NovaToolbarTitle`/`NovaBtn`/`NovaIcon`/`NovaDrawer`/`NovaScrollArea`/`NovaList`/`NovaItem`/`NovaSeparator`/`NovaPage`/`NovaText`/`NovaImg`/`NovaAvatar`；唯一裸 `Rectangle` 是 containerized QLayout 边框（对标 Quasar `shadow-2 rounded-borders`），不裸写 `Rectangle`/`Text` 拼业务控件。真机对象树核查：12 个 `NovaLayout`、12 个 `NovaHeader`、24 个 `NovaDrawer`、11 个 `NovaList`、42 个 `NovaIcon`、1 个 `NovaAvatar`、1 个 `HeaderPicture`，共 3213 个对象，结构符合预期。
- **演示完现**：`examples/drawer_demo/main.qml` 重写为 6 个 DemoCard（逐节完现 9 例 + 3 个说明性节各配 1 个配方联动，共 12 个配方实例；Page 索引 38）。① Basic 4 例逐例并列（左右双抽屉 + 50 行 + 15 段 Lorem / 在线底图 + 圆形在线头像 + 署名 / 7 项菜单 Outbox active + separator / padding 无缝菜单）；② Desktop and mobile behavior 用 `desktopMobileBehavior` 切 `_effBreakpoint`（+400）真实联动 `effectiveOverlay` push↔overlay + `autoCollapse`；③ Mini-mode 4 例；④ Overlay mode `OverlayMode.vue` 悬浮复用 Menu 片段；⑤ Keyboard dismissal 的 `keyboardDismissal` CAPABILITY 位；⑥ Your responsibilities 的 `responsibilities` DOC_NOTE 位 + `bordered`。`snapshot(idx)` 读回该节主配方 `stateLine`、`exercise(idx)` 直接写配方公开参数（`leftOpen`/`rightOpen`/`desktopMobileBehavior`/`keyboardDismissal`/`bordered`/`responsibilities`），演练按钮与门禁同路径。`sections` 逐字不改、`cards.length=6`、`componentName="NovaDrawer"`、`pal` 注入、`on[A-Z]` 锚点 ≥6 全保留。**如实标注**：`view="hHh Lpr lff"` / `q-page-container` / scoped CSS `menu-list` 圆角 / Escape 焦点管理属浏览器或 CSS 语境，本库分别以 `NovaLayout` 四象限归位、`pageHost`、几何等效、CAPABILITY 配置位承接，不虚报 1:1。
- **反向打磨（写演示撞到的 5 处组件真缺陷，仅动私有实现/函数体/`_` 成员，公开签名逐字不变）**：① `NovaLayout` 旧实现只有单 `_drawerItem`，Quasar Basic 左右双抽屉的 `pushLeft/pushRight` 与断点收起只算一个 → 新增私有 `_drawers` 数组，`_scan()` 从 `root.children` 统一收集全部 `NovaDrawer` 并整体换值触发绑定，`pushLeft/pushRight` 遍历取 max（同侧并排不累加），`_collapseIfBelow()` 遍历，新增 `_scanning` 防重入（`_scan()` 改 parent 会连锁触发 `onChildrenChanged`）；`_drawerItem` 仍指第一个抽屉以保 `drawerItem`/`drawerOpen`/`openDrawer`/`closeDrawer`/`toggleDrawer` 公开语义。② `_collapseIfBelow()` 补 `if (root.width <= 0) return`——`Component.onCompleted` 阶段创建期瞬态宽度为 0，旧实现会把全部抽屉误收起。③ `NovaAvatar.source` 在线图片在 Qt 6.12 下方角（`Rectangle.radius+clip` 只裁矩形、`layer.enabled`/MultiEffect 吞内容层）→ 组件层改用 `Canvas` `arc + clip + drawImage`（与 `avatar_demo` 同法，`loadImage` + `onImageLoaded` + `requestPaint`），`square` 走圆角矩形路径；`text` 头像、默认槽、公开签名不受影响。④ `NovaScrollArea.inner.width` 由 `Math.max(flick.width, childrenRect.width)` 改 `flick.width`——旧写法与子项 `width: parent.width`（parent 即 inner）构成绑定环，真机报 `Binding loop detected for property "width"`；水平溢出仍由 `flick.contentWidth = childrenRect.width` 独立承担，语义不变。⑤ `NovaIconSet.providerUrl()` 把资源名 `_`→`-`：Quasar/Material 用 snake_case（`chevron_left`），Iconify REST 全集合用 kebab-case，实测 `chevron_left.svg` 404 / `chevron-left.svg` 200；`resolve()` 返回的 `iconName` 不动（本地图标包 `docs/assets/icons/` 文件名仍是 snake_case，`_local` 需原样）。`qmllint` 新引入的 `block-scope-var-declaration` warning 一律改 `let` 消除。
- **判据**：`qmllint -I` 配方/演示/4 组件全 0 issue（存量 `missing-property` 警告为 `_drawerItem: Item` 静态类型检查，rc=0，与本轮无关）/ `verify_usage_gallery.py --static` PASS / **`--page 38` `{"ok":true,"name":"drawer_demo","sections":6,"messages":0,"noise":0,"exercised":6,"interactive":true}`** / 8 张真机截图 `output/_probe_drawer_recipe_0{1..8}_*.png`（滚动 `contentY` 0/420/860/1320/1800/2500/3200/3900，`flick.contentHeight=5030`）目检 6 节 9 例全呈现：Basic 左右双抽屉 + 50 行 + 15 段 Lorem、HeaderPicture 在线 `material.png` 底图 + **圆形在线男孩头像**（组件层圆裁生效）+ `Razvan Stoenescu`/`@rstoenescu` 署名、Menu 7 项 Outbox 高亮 + 图标、MiniSlot 四色图标、Overlay 悬浮、Keyboard/Responsibilities 说明节与状态行 `ov=overlay|L1|R0|mini0|ov1|exp1|bp300|bd1` 真读回 / 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_b_recipe.log`，交互完现 122/161、846 节真机取证通过、耗时 4m44s）/ API 冻结 161 类型零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等（66 生成 / 128 手写）、`gen_prompt --check` 同步。
- **坑位**：① 配方必须给 `implicitHeight: 300`——`DemoCard.bodyCol` 是 `Column`，按子项 `implicitHeight` 累加卡片高度；只给 `height` 会让 `col.height` 算成 446、`Flickable.contentHeight` 仅 478，滚不到后续 10 个例（修复后 5030）。② `Flickable.contentHeight` 在布局完成前是瞬态值（探针早期读到 478），`setProperty("contentY", y)` 会被钳制；改用 `QQmlExpression` 赋值并等几何稳定。③ `cdn.quasar.dev` 在线图在 42 个 Iconify 图标请求并发下加载较慢（独立 Qt 网络栈测试约 3s ready，宿主内需轮询 `NovaImg.status` 到 `loaded` 再截图），属环境时序非组件缺陷；Qt 消息流 0 条错误。④ `inline component` 内引用文件根 `root` 有作用域隔离风险，一律自身 property 传参 + 实例化处接线。
- **状态与边界**：v1.20.0 已由 CSA 发布（HEAD `48578f1`、tag `v1.20.0`），本轮为**发布后工作区新改动**，未做 commit / push / tag / PyPI 与 C++ 工具链安装；`src/` 4 文件均为私有实现/内部渲染改动，冻结指纹不变。B 路证明「零 API 风险 + Dogfooding + 反向打磨」可并行成立，且比 A 路更适合独立推进；A 路是否铺开、B 路是否推广到其它页，待 CSA 按节奏决定。

## 7.35 12-12 20:1x · B 路截图复核与二次打磨（「是组件问题还是演示程序的问题？」）

- **诉求**：伙伴发 3 张真机截图，红框标出 ① Basic 例 Header 右侧切换按钮贴在标题旁、② MiniClickEvent 的蓝色小 `chevron_left` 叠在完整菜单文字上、③ MiniSlot 四色图标压在菜单文字上，问「是组件问题还是演示程序的问题？请再优化完善🤝」。要求给出精确归因并修好，延续「实现演示程序的另一个目的是反向打磨对应的组件」范式。
- **归因（本轮核心结论）**：**主要是组件层 2 处真缺陷，演示/配方层 3 处接线错误跟着错**，不是单一归因。三条现象共指向一条几何/语义链：`NovaToolbarTitle` 没兑现「默认占满剩余宽度」；`NovaDrawer` 的 mini 态被 `open` 恒推成全宽；配方因此把 `#mini` 槽与默认菜单同时装配、并用 `open` 而非 `miniState` 切状态。逐条证据：① `NovaToolbar.qml` 用普通 `Row`（子项宽 = `implicitWidth`）、`NovaToolbarTitle.implicitWidth: 200`，注释却写「默认占满剩余宽度」→ Quasar `q-toolbar-title` 的 `flex:1` 从未生效（影响全 161 页的工具栏，非演示专属）；② `NovaDrawer.expanded: mini ? (hovered || open) : open`，`mini=true && open=true` 时恒 `expanded=true` → `width=size(200)`，mini 例永不收窄到 `miniWidth=56`，这正是截图 2/3 抽屉显示完整 label 的根因；③ 配方 `mini-slot` 的 `MiniIcons` Loader 与 `ScrollMenu` Loader 同时 `active`，且 `mini-mouse`/`mini-click` 用 `open` 切状态 —— 属于照组件错误语义接线的演示层缺陷。
- **组件层反向打磨（第 6–8 处，仅私有实现/函数体/内部渲染，公开签名逐字不变）**：① `NovaToolbar` 的 `Row` → `RowLayout` + `NovaToolbarTitle.Layout.fillWidth: !shrink`（`import QtQuick.Layouts`；附加属性不进 API 冻结面，`shrink` 语义保留）；实测仅 3 个页面使用 `NovaToolbar`（`gallery/main.qml`、`toolbar_title_demo`、`DrawerRecipe`），无子项用 `anchors` 定位，故改 `RowLayout` 零冲突。② `NovaDrawer` 按 Quasar `:mini="!drawer || miniState"` 与 `v-model` 双状态正解：`expanded: open && !mini`、`width: expanded ? size : (open ? miniWidth : 0)`；`hovered` 降级为「悬停状态上报」，展开由宿主切 `mini`（对标 `MiniMouseEvents.vue`/`MiniToOverlay.vue` 的 `@mouseenter/@mouseleave` 宿主职责），不再擅自展开；`HoverHandler` 的 `onHoveredChanged: root.hovered = hovered` 顺带清掉 qmllint `unqualified` warning。③ `NovaAvatar` 的 `onSourceChanged` 与 `Component.onCompleted` 原会对同一在线 URL 各调一次 `Canvas.loadImage`，12 配方 / 42 在线图标并发下把 CDN 请求排队到十几秒后、头像长时间停在 `outline` 占位圆 → 私有 `_requested` 守卫只发一次。
- **配方/演示层修正**：`DrawerRecipe.qml` 新增消费侧 `miniState` 参数（对标 Quasar `miniState` 与 `v-model` 双状态），`mini: root._mini && root.miniState`；`_miniCollapsed` 直接读内部 `leftDrawer.mini/open/expanded` 派生；`MiniSlot` 的 `#mini` 四色图标（`MiniIcons`）与默认菜单（`ScrollMenu`）严格互斥（收起态只图标、展开态只菜单）；`ScrollMenu` 加 `compact`/`rows`，mini 态菜单 56 宽 + label 置空（对标 `q-drawer--mini` 隐藏 `.q-item__section` 的 CSS 语义）、菜单数据拆 7 项（Menu.vue）/ 4 项（Mini* 的 Inbox/Star/Send/Drafts，Star active）两组由实例化处传参；`mini-mouse`/`mini-to-overlay` 用 `onHoveredChanged: root.miniState = !leftDrawer.hovered`，`mini-click` 补 `@click.capture` 等效 MouseArea（仅收起态启用）与 `filled` 实心圆钮 `chevron_left`（`q-mini-drawer-hide` 的 `top:15px; right:-17px` 几何等效）；`exercise(3)` 改切 `rMiniClick.miniState`（`stateLine` 实测 `mini1|exp0` → `mini0|exp1`）；12 个 `onToggled: demoRoot.exercise(N)` 改 `onToggled: st.cN++`——修掉「例内按钮改状态后再经 toggled 回调 exercise 二次翻转抵消」的原有缺陷，`on[A-Z]` 锚点数量仍远超门禁要求的 6。
- **判据**：`qmllint -I` 6 个改动文件 0 issue / `verify_usage_gallery.py --static` PASS / **`--page 38` `{"ok":true,"name":"drawer_demo","sections":6,"mode":"page","messages":0,"noise":0,"exercised":6,"interactive":true}`** / 真机截图：`_probe_drawer_recipe_01_basic.png`（右侧 ☰ 贴工具栏最右缘）、`_probe_drawer_recipe_05_desktop_mini.png`（MiniClick 收起态 56 宽仅 4 灰图标 + 蓝星）、`_probe_drawer_recipe_06_mini.png`（MiniSlot 四色图标居中不压文字）、`_probe_mini_click_expanded.png`（展开态 200 宽 Inbox/Star/Send/Drafts + 右缘蓝紫实心圆钮白 `<`）、`_probe_header_avatar_loaded.png`（在线底图 + 圆形男孩头像 + 署名）/ 真机对象树 3220 对象、`NovaList` 由 11 降为 10（mini-slot 收起态不加载菜单，印证互斥）/ 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_b_recipe_v2.log`，4m41s，846 节取证通过，交互完现 122/161）/ API 冻结 161 类型零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等（66 生成 / 128 手写）、`gen_prompt --check` 同步。
- **坑位（可复用）**：① 判断「组件问题还是演示问题」应先查公开属性注释/设计意图与实现是否一致——`NovaToolbarTitle` 注释写 `flex:1` 语义却用 `Row` 固定 200，属实现欠账；② Quasar `mini` 是「当前是否收窄」，与 `v-model`（是否显示）**独立**，把两者耦合会让 `#mini` 槽与默认槽叠在一起；③ 页级 `onToggled` 不要回调 `exercise`，否则例内按钮的状态写入被二次翻转抵消；④ `Canvas.loadImage(https)` 单测约 9s 完成（`Image` 元素约 11s），Usage 页 12 配方并发下需轮询 Canvas 私有 `_status` 到 `loaded` 再截图，属环境时序非组件缺陷，Qt 消息流 0 条错误。
- **状态与边界**：仍是 v1.20.0 发布后工作区改动，未做 commit / push / tag / PyPI 与 C++ 工具链安装；`src/` 4 文件（`NovaToolbar`/`NovaToolbarTitle`/`NovaDrawer`/`NovaAvatar`）均为私有实现/内部渲染改动，冻结指纹不变。合计本轮 B 路共反向打磨 **8 处组件真缺陷**。

## 7.36 12-12 20:3x · A 路「脚手架上收」全量铺开（「A 路先铺开，B 路等 A 路稳了再说」）

- **诉求**：CSA 在 §7.33 单页试点、§7.34/§7.35 B 路试点后定调「A 路先铺开，B 路等 A 路稳了再说」+「请继续完成未完成的任务」，即把 §7.33 评估的两块铺开面（`gen_usage_demos.py` 模板的 33 个生成页 + 122 个 interactive 手写页）真正落地。B 路 `DrawerRecipe.qml` / `drawer_demo` 本轮不动。
- **边界（与 §7.33 试点一致）**：只在 `examples/` + `scripts/` 动工；`src/**/qmldir`、161 类型公开成员、`api/nova-api-1.20.0.json` 冻结清单零改动；门禁静态字符串契约（`function snapshot(` / `function exercise(` / `\bon[A-Z]\w*\s*:`）与页级两行转发形态零改动；不引入模板编译链、不升版、不发布。
- **形态普查（落地前实测）**：122 个 interactive 手写页中，`QtObject st` 状态模型 121 页、`snapshot`/`exercise` 双 switch 118 页、634 个 `sN()`（模数 `%3` 350 / `%2` 250 / 其它 34）、`st.cN` 引用 2886 处、`<root>.sN()` 660 处。按「额外状态属性 / `dN()` / 非规范 exercise / `sN()` 非标准切档式」分级，**97 页规范可安全接管、24 页异构**，另有 1 页（`btn_demo`）试点已接入。异构页主要是 T12x 深度页（`input_demo`/`select_demo`/`table_demo`/`toggle_demo`/`card_demo`/`img_demo`/`avatar_demo` 等），带自定义状态属性（`s1Step`/`i1Idx`/`vals`/`sortBy`…）与 `dNN()` 自定义交互函数，不属于「三件套脚手架」。
- **① 共享脚手架升级**：`examples/_kit/DemoHarness.qml` 由 66 行试点版扩为全量版——保留 `count`/`steps`/`probes`/`levels`/`hits` 与 `reset/at/step/hit/snap`；新增 `effects`（逐节副作用回调，`step()` 切档后执行，承接旧 `sN()` 中除自增外的单例写/信号调用）、`snap()` 的 `get` 回调形态（回调直接返回完整字符串，原样承接任意 snapshot 表达式）、无 `probes` 时默认 `"<idx>:lv=<档位>"`（生成页零注入取证）、`setLevel(idx, value)`/`bump(idx, delta)`（页内信号处理器直接写档位；`levels` 是 var 数组，必须整体换值才触发绑定重算）。全部为 kit 内部新增能力，`btn_demo` 试点行为不变（`--page 12` 仍 `exercised=16`）。
- **② 可复跑转换器**：新增 `scripts/refactor_usage_harness.py`（`--apply` / `--check`，默认预览）。逐页硬校验：`QtObject { id: st }` 只含 `cN`/`hits` 且 `cN` 初值为 0、页内 `st.*` 只出现 `cN`/`hits`、每节一个 `sN()` 且以 `(st.cN+1)%m` 开头、`snapshot` 每节 `case N: return <表达式>`、`exercise` 每节 `case N: sN(); break`、case 数等于节数。任一不满足即跳过并列明原因，绝不猜测。转换按位置从后往前替换避免下标漂移，再全局重写引用，最后把 `st.probes`（`get` 包装原 `return` 表达式）/ `st.effects`（仅当有副作用）注入 `Component.onCompleted`（单行式自动改块式），并清理失效的三件套注释、压缩多余空行、顶部加一行铺开说明。
- **③ 97 页结果**：`19923 → 18189 行（-1734，均 -17.9/页）`。形态是 `DemoHarness { id: st; count: N; steps: [3,3,2,...] }` + `st.probes = [{ get: function() { return <原表达式> } }, ...]` + 可选 `st.effects` + 页级 `function snapshot(idx) { return st.snap(idx) }` / `function exercise(idx) { st.step(idx) }`；`st.cN`→`st.at(N)`、`st.hits++`→`st.hit()`、`<root>.sN()`→`<root>.exercise(N)`（演练按钮与门禁完全同路径，贴合 `demo.json` 的 `buttons` 契约）。**QV4 实测**：`probes` 里的 JS 函数回调、`effects` 里的 JS 函数回调都能在 `QQmlExpression` 调用链下正常执行；`st.at(N)` 读 `levels` 的依赖跟踪跨函数调用有效（97 页逐页门禁复核全绿）。
- **④ 24 页异构跳过（如实保留原状态机，留作 wave-2）**：`avatar_demo`/`badge_demo`/`card_demo`/`checkbox_demo`/`chip_demo`/`color_picker_demo`/`date_demo`/`dialog_shell_demo`/`drawer_demo`/`expansion_item_demo`/`img_demo`/`input_demo`/`linear_progress_demo`/`menu_demo`/`rating_demo`/`select_demo`/`skeleton_demo`/`slider_demo`/`splitter_demo`/`stepper_demo`/`tab_demo`/`table_demo`/`toggle_demo`/`tree_demo`。理由由转换器逐页打印：自定义状态属性、`dNN()`/自定义 exercise、`sN` 非标准切档式。这些页面的状态机本身不是可上收的重复脚手架，强行统一会破坏逐节取证语义。
- **⑤ 生成器模板铺开 33 页**：`gen_usage_demos.py` 的 `render_page` 无条件 `import Nova.Controls` 并注入 `DemoHarness { id: st; count: N }` + 两行转发；`render_card` 每卡加 1 行 `NovaBtn { text: "演练本节"; size: "sm"; onClicked: page.exercise(idx) }`（逐节 `on[A-Z]` 锚点，静态门检查 `anchors >= sectionCount` 成立）并把 `status` 由静态串改为 `"…" + " · cN=" + st.at(N)` 动态状态镜像；`demo_manifest` 增 `interactive: true` / `interactiveSections` / `exerciseContract`。`verify_usage_gallery.py` 覆盖率报告 `other` 由 `len(items)-len(inter)-len(baseline)` 改为 `len(items)-len(inter)`（否则升级后出现负数），基线页描述改为「A 路 harness 接管逐节取证 N 个（状态镜像，非视觉复刻）」。**如实标注**：33 页 tier 仍 `generated-baseline`，取得的是可配置可观测的状态镜像取证，**不等于** Quasar 视觉复刻；`demo.json` 的 `sections`/`component`/`entry`/`usageSource` 逐字不变。`--generate` 重投影 66 文件 / 33 页，`--check` 幂等（66 生成 / 128 手写）。
- **⑥ 判据**：`qmllint -I` 全量改动文件 0 issue / `verify_usage_gallery.py --static` PASS / **98 个 harness 页逐页 `--page` 复核**（首轮 `editor_demo` [41] / `uploader_demo` [155] 失败，见坑位，修复后全绿）/ 抽检 9 手写页与 5 生成页全 `ok:true` / 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_a_road.log`，4m48s）/ **交互完现 122→155/161 demo（96.3%）· 846→1084/1092 节（99.3%）** / API 冻结 161 类型零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`gen_prompt --check` 同步 / 真机截图探针 `output/_probe_a_road.py`：`card_actions_demo` 6/6、`loading_bar_demo` 5/5（含 `effects` 单例副作用）、`app_demo` 4/4（零注入默认读回）节状态前≠后，Qt 消息 0 条；`_probe_a_road_{card_actions_demo,loading_bar_demo,app_demo}.png` 目检演练条、状态行 `cN=1`、生成页「演练本节」按钮均正常。
- **坑位（可复用）**：① 信号处理器里直接写状态位（`onKeyPressed: function(){ st.c5++ }` / `onUploadRequested: function(){ st.c5=1 }`）机械替换会生成非法左值 `st.at(5)++`，真机报 `Invalid left-hand side expression in postfix operation` / `left-hand side of assignment operator is not an lvalue` 且 `Loader.item` 为空 → 需 `bump`/`setLevel` 这类 setter，且 var 数组必须整体换值；② `effects` 必须「先切档、后执行副作用」，否则副作用里读 `st.at(N)` 拿到旧档位；③ 覆盖率报告里 `baseline` 与 `inter` 变成重叠集合后，原 `other` 公式会出负数；④ 异构页的 `st.cN` 出现在注释（如「属性位绑定 st.cN」）会污染形态普查，分析前须去注释行。
- **行数与状态**：97 页 `-1734`；33 生成页 `6278 → 6727（+449）`换来 238 节取证；`examples/**/main.qml` git diff 132 文件 / 4662 insertions / 5940 deletions = **净 -1278 行**；合计 **131/161 页（98 手写 + 33 生成）由 harness 驱动**。v1.20.0 已由 CSA 发布（HEAD `48578f1`、tag `v1.20.0`），本轮为**发布后工作区新改动**，未做 commit / push / tag / PyPI 与 C++ 工具链安装。B 路是否推广到其它页，待 A 路稳后由 CSA 按节奏决定。

## 7.37 12-12 20:5x · Quasar Usage 语义色板完现 + 组件层 elevated / z-order 反打磨（伙伴 Basic.vue 源码与两张截图）

- **诉求**：伙伴贴出 Quasar `Basic.vue` 全文与两张真机截图，指出「红框高出、背景色不一样」，质疑「咱们的 NovaLayout、NovaHeader、NovaToolBar 等都不使用啊？？是用不上吗？？感觉咱们的演示程序就是在拼凑！不是那种做好的组件拿来就能实现完美的效果！咱们差在哪儿呢？」，并点明完现 Usage 的目的就是「看看咱们创建的组件效果如何」。
- **正面回答（组件不是没用上）**：`examples/_kit/DrawerRecipe.qml` 主体逐层声明 `NovaLayout` / `NovaHeader` / `NovaToolbar` / `NovaToolbarTitle` / `NovaBtn` / 双 `NovaDrawer` / `NovaPage` / `NovaScrollArea` / `NovaText`，真机对象树实测 12 `NovaLayout` / 24 `NovaDrawer` / 42 `NovaIcon`，唯一裸 `Rectangle` 是 container 边框。**「拼凑感」来源**：Quasar 把 `view` / `container` / `elevated` / `show-if-above` / `bg-*` / `fit` / `padding` 做进组件语义，一行 class 即生效；1.20.0 冻结的 161 类型公开面只有 `tint` / `size` / `mini` / `overlay` / `bordered` / `open` 等几何与状态量，配方必须额外接线 —— 额外接线部分看起来就像拼凑，而不是组件不存在。
- **逐项归因（像素采样 + 对象树量测）**：`output/_probe_geom.py` 与 `output/_cmp_*.png` 实测：官方 dark Header `#4EA59A`(`bg-secondary`) y=31..92、左抽屉 `#3D78D0`(`bg-primary text-white`)、右抽屉灰、页面 `$dark #1D1D1D`、Header 下约 20px 亮渐变阴影带；本地 Header `#5B6EF5`(pal.primary) y=10..79、左抽屉 `#25252C`(pal.surfaceAlt)、右抽屉宽 0、Header 左下角有一块抽屉色矩形（红框）。四条根因：① 配方拿 pal 结构色顶替 Quasar 语义 class；② `rightOpen:false` 缺 `show-if-above` 等效；③ 组件层缺 `elevated` 投影与 `view="hHh"` 的 header 覆盖 drawer（旧 `_scan()` 只给 drawer `z=10`）；④ `_lorem` 仅官方段落前半句，单行吞掉、折不出 15 段多行效果。另：Gallery 的演练条/状态行/`DemoCard` 是门禁契约开销，与组件效果无关，需分开看。
- **组件层反向打磨（第 9–10 处，仅内部渲染 / 私有实现）**：`NovaHeader.qml` 补 20px `elevated` 投影渐变（内部 `Rectangle` + `Gradient`，dark 白色 0.22 叠加 / light 黑色 0.20 叠加）；`NovaLayout._scan()` 给 header/footer `z=12` 兑现 Quasar 大写 `H` 覆盖 drawer 语义、并把 `property Item _drawerItem` 改为 `property var`（清掉 5 条 qmllint `missing-property` 历史 warning，公开 `readonly property Item drawerItem` 类型不变）。公开签名与冻结指纹逐字不变。
- **配方层完现（零 API 风险）**：新增 Quasar 语义色板 `_qsDark` / `_qsPage` / `_qsText` / `_qsHeader` / `_qsLeft` / `_qsRight` / `_qsLeftText` / `_qsBorder`，按官方 9 份 `.vue` 逐项选色（8 例 `bg-secondary`/`bg-black` + `bg-grey-9`/`bg-grey-3`，Basic 左抽屉 `bg-primary text-white`，`HeaderPicture` 的 `bg-cyan-8`，`MenuSeamless` 的 `bg-primary`）；`FiftyRows` / `Lorem` 增 `textColor` 传参，`Lorem` 补完整官方段落 + `spacing:12` 段距；`rightOpen` 默认 `true` 对标 `show-if-above`；`_qsBorder` 对齐 `shadow-2 rounded-borders`。
- **判据**：`qmllint -I` 4 文件 0 issue / `--static` PASS / `--page 38` `ok:true exercised=6 messages=0 noise=0` / `output/_probe_basic_compare.py` dark 真机（`NovaTheme.setDark(true)` 与 `pal.mode='dark'` 同宿主路径）：`_qsHeader=#26A69A`、`_qsLeft=#3D78D0`、`_qsRight=#212121`、`_qsPage=#1D1D1D`、`stateLine=basic|L1|R1|mini0|ov0|exp1|bp300|bd1`，`snapshot(1)` 前 `1:0/basic|L1|R1|…` 后 `1:1/basic|L0|R0|…`、Qt 消息 0 / `output/_probe_basic_dark.png` 与官方截图逐项比对：青绿 Header + 白色 ☰ 左右对称 + 渐变阴影带、蓝色左抽屉白字 50 行、灰色右抽屉显示、`$dark` 页面白字 Lorem 折行成段、圆角容器、无重叠空白 / 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_qs_palette.log`，4m34s，1084/1092 节取证）/ API 冻结 161 类型零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`refactor_usage_harness --check` 131 页、`gen_prompt --check` 同步。
- **坑位（可复用）**：① 判断「是不是没用组件」要先看对象树 / 配方主体，再看缺的是**语义**还是**组件本身**；② Quasar 的 `bg-*` / `text-white` 是语义色板 class，拿主题结构色 `surface`/`surfaceAlt` 顶替必然出现「背景色不一样」；③ `show-if-above` 让 `v-model` 初值 `false` 的抽屉在桌面宽度仍显示，配方初始 `open` 必须显式等效；④ `q-header elevated` 在 dark 下是**亮**渐变叠加（截图像素采样确认），只做黑色阴影会与官方不一致；⑤ 官方 `<p>` 段落文案要逐字完整，短句会被 `NovaText` 单行吞掉、折行效果全失。
- **状态与边界**：仍是 v1.20.0 发布后工作区改动，未做 commit / push / tag / PyPI 与 C++ 工具链安装；`src/` 2 文件（`NovaHeader`/`NovaLayout`）均为私有实现/内部渲染改动，冻结指纹不变。累计 B 路反向打磨 **10 处组件真缺陷**。**2.0 待办（如实）**：`view` prop、`elevated` / `show-if-above` / `fit` / `padding` 与 `bg-*` 语义 class 体系未进公开 API（1.20.0 冻结面禁止新增公开成员），需 2.0 解封后补齐；本轮只做消费侧等效与组件层内部渲染，不虚报 1:1 复刻。

## 7.38 12-12 21:0x · 2.0 语义 API 解封补齐立项（「这项工作得做啊」+「为什么没有 Dogfooding」）

- **诉求**：CSA 认可 Quasar Basic 对齐后指出「view prop、elevated/show-if-above/fit/padding 和 bg-* 语义 class 体系没进公开 API，1.20.0 冻结面禁止新增公开成员，得等 2.0 解封才能补齐，这项工作得做啊！」，并追问「你还没有回答 NovaLayout 等组件为什么没有 Dogfooding 呢？」。要求把 2.0 补齐从一句「如实标注」升级为可执行立项，并正面回答 Dogfooding 问题。
- **正面回答（三层 Dogfooding）**：① **使用层已完成** —— `examples/_kit/DrawerRecipe.qml` 场景主体逐层声明 15 类 Nova 组件，真机对象树 12 `NovaLayout` / 12 `NovaHeader` / 24 `NovaDrawer` / 42 `NovaIcon`，唯一裸 `Rectangle` 是 container 边框；`drawer_demo/main.qml` 看不到它们，是因为 B 路把场景封装进 `examples/_kit`（零风险配方层），主页面只做 12 个 `DrawerRecipe` 实例的 variant 数据驱动。② **实现层已完成** —— 写演示反向打磨 **10 处组件真缺陷**，全部只动私有实现 / 函数体 / 内部渲染，公开签名逐字不变。③ **语义层被冻结面挡住** —— 这正是「拼凑感」来源：Quasar 把语义做进组件契约，1.20.0 冻结公开面只有几何与状态量，配方得自建 `_qs*` 色板、`rightOpen`、`tint` 传参、手工宽高绑定来等效；**不是组件没用上，是组件还没有可声明的语义**。结论：不是没 Dogfooding，是 Dogfooding 只走到组件层内部渲染，语义 API 层被冻结面切开。Gallery 演练条 / 状态行 / `DemoCard` 属门禁契约开销，与组件效果无关。
- **口径澄清（如实，不把政策说死）**：`docs/API_FREEZE.md` §3 中「新增公共属性或方法（不改既有签名）」属**增量**，政策上允许 minor（1.x）+ 重签清单，并非条款强制必须等 major；本次按 CSA 明确决定走 2.0，且 `view` 会改变既有布局默认覆盖行为、接近破坏性，归入 major 更稳妥。
- **P0 立项产物（零 API 风险，仅 `proposals/` + 三本账本）**：新增 `proposals/SPEC_V2_SEMANTIC_API.md`（结论先行 / 冻结面逐项签名盘点 / 三层 Dogfooding 归因 / 六类语义 2.0 目标规格 / 解封流程 / 迁移兼容 / 分期 / 验收清单 / 风险不做清单）与 `proposals/v2_semantic_api_todo.json`（schema `nova-v2-semantic-api-todo/1`，6 条 `specified` 台账 + 4 条迁移项 + 10 条验收清单 + 4 条不做清单）。
- **六类语义与 2.0 目标签名**：S1 `NovaLayout.view: string`（替代 `understandingViewProp` / `containerizedQlayout` 两个 T38 状态位 + 私有 `z=12`）；S2 `NovaHeader.elevated` / `NovaDrawer.elevated: bool`（渐变由 `NovaTheme` 内部算，不新增 color prop）；S3 `NovaDrawer.showIfAbove: bool`（与 `open` 双状态并存，替代配方 `rightOpen:true`）；S4 `NovaScrollArea.fit: bool`（替代 3 处手工宽高绑定，不重引入绑定环）；S5 `NovaDrawer.padding: int` + spacing token 统一（如实：`NovaPage` / `NovaPageContainer` / `NovaList` 已有 padding，不是全库缺失）；S6 建议新增单例 `NovaSemanticColor`（`bg(name)` / `textOn(name)`）+ 组件 `bg` / `textColor` string prop，取代配方 8 个 `_qs*` 私有色板；QML 附加属性列为备选方案 b、需先验可行性。合计约 7 个 prop + 0~1 个单例，**全为增量、不改既有签名**；`gen_api_freeze.py::_is_public()` 排除 `_` 前缀、`check_api_freeze.py` 命名红线（`on*` / `color` / `palette`·`show`·`hide`）必须避开。
- **解封流程（SPEC §4）**：CSA 拍板 2.0 → 升 `2.0.0` → 实现 S1–S6 → `gen_api_freeze.py` 重签 `api/nova-api-2.0.0.json` 与新指纹 → `check_api_freeze.py` 红转绿 → a11y / qmllint → 配方回收 + 全量门禁 → 迁移指南 + 废弃标注（`// DEPRECATED 1.20`，两版本周期）→ `gen_prompt.py` 重投影 → **发布归 CSA**。重签前门禁红是预期状态，绕过重签直接改 `api/nova-api-1.20.0.json` 属违规。
- **判据（本轮 P0）**：`v2_semantic_api_todo.json` JSON 合法、6 条 `S1`~`S6` 全 `specified` / 10 条验收清单 / 4 条迁移项；`check_api_freeze.py` 指纹仍 `e3806f07d68ef65d` 零漂移、`verify_usage_gallery.py --static` PASS、`gen_prompt --check` 幂等（重投影后）；`src/`、`qmldir`、161 类型公开成员、`api/nova-api-1.20.0.json`、`examples/` 零改动。
- **状态与边界**：仍是 v1.20.0 发布后工作区改动，未做 commit / push / tag / PyPI 与 C++ 工具链安装；本轮**只立项不动公开面**，P1 解封及之后各期待 CSA 按节奏决定；全量 161/161 真机门禁是 2.0 解封时的验收项，本轮只跑轻量门禁。明细 `proposals/SPEC_V2_SEMANTIC_API.md` + `proposals/v2_semantic_api_todo.json`。

## 7.39 12-12 21:2x · 2.0 解封：S1–S6 语义进组件公开面 + A/B 两路收口（「就按节奏实现吧」）

- **诉求**：CSA「就按节奏实现吧！对于A、B两路说实话不明白，若只是在演示程序实现时应用，就此作罢……咱们的目标已经很明确的，在不牺牲性能的前提下，完全对标Quasar框架生态，反观基础没打好的就要修正🤝」。即批准按 `proposals/SPEC_V2_SEMANTIC_API.md` 的 P0–P4 实现 2.0 补齐，并要求纯演示层的 A/B 路作罢、聚焦组件层基础修正。
- **A/B 两路收口（正面回答）**：A 路 `DemoHarness` 脚手架 + `refactor_usage_harness.py` + `gen_usage_demos.py` 模板全部在 `examples/`+`scripts/` 消费侧；B 路 `DrawerRecipe.qml` 配方层（inline component / Loader / variant 数据驱动）同理，**两者对 `src/` 组件公开面零影响**，确属「程序设计时用到」的演示层技巧 → 按 CSA 定调，A 路 wave-2（24 异构页）与 B 路配方推广**就此作罢**。但 B 路「反向打磨」通道已实改 8 个 `src/` 组件文件、修 10 处真缺陷，是对组件有实质影响的唯一通道 —— 本轮升级为**直接做组件层基础修正**，不再靠写演示撞缺陷。
- **P1 解封**：`__about__.py` `1.20.0 → 2.0.0`；`sync_brand_version.py` 同步 6 枚徽标；README / README_zh 首屏 alt 版本字样；`gen_apidocs.py` 等生成器重投影站点活口径（`nova-data.js` 等）。
- **P2 组件层（S1–S6，9 个公开 prop + 2 个公开方法，零删除零改签名）**：`NovaLayout.view:string` / `bg:string`（`onViewChanged` 只解析一次存私有 `_headerCoversDrawers`，`_scan()` 据此给 header `z=12/0`）；`NovaHeader.elevated:bool` / `bg:string`（20px 渐变加 `visible: elevated`）；`NovaDrawer.elevated:bool` / `showIfAbove:bool` / `padding:int` / `bg:string`（`body.anchors.margins: padding`，阴影纳入 elevated）；`NovaScrollArea.fit:bool`（私有 `_applyFit()` 挂一次 `anchors.fill`）；`NovaTheme.semanticBg(name)` / `semanticText(name)`（纯 switch 静态返回，无对象构造、无绑定重算）。`showIfAbove` 由宿主 `NovaLayout._collapseIfBelow()` 在宽度跨越时统一兑现，对标 QLayout 管理 drawer。**不牺牲性能**：新语义全部落在一次性解析 / 静态 switch / 既有数组遍历，不新增绑定层或重绘。
- **P3 配方回收**：`examples/_kit/DrawerRecipe.qml` 删 `_qs*` 8 色板 / `containerizedQlayout` / `pageColor` / `tint` / 3 处 inline component 手工宽高绑定，改为 `view: "hHh Lpr lff"` / `bg` / `elevated: true` / `showIfAbove: true` / `fit: true` 声明式接线；颜色值统一由 `NovaTheme.semanticBg` / `semanticText` 解析，9 例像素与 `stateLine` 契约不变。`rightOpen` 保留为普通 v-model 参数（对标 `v-model="drawerRight"`），不再承担 show-if-above 等效职责，如实不虚报「删除接线」。
- **P4 重签与级联**：`gen_api_freeze.py` 重签 `api/nova-api-2.0.0.json`（161 类型，指纹 `e3806f07d68ef65d → 2f9f10d8e1a993cb`）；`resign_chain` 15 生成器按序重跑（11 成功，2 需 `--apply`/`--dry-run` 参数，2 命中治理闸门）；`parity/governance_rules.json` 登记 `T70-v2-semantic-api-unfreeze-2.0.0` calibration 注记 + `frozen_anchors` 现行锚（旧 T69 注记入 history，史料不回改）；章程 §7 追加 2.0 授权注记。
- **判据**：`check_api_freeze.py` 绿（161 类型零漂移 / 命名红线 0 违规 / 指纹 `2f9f10d8e1a993cb`）；qmllint 5 组件 + 配方 0 issue（NovaTheme 2 条 `var` 提升 + 单例 import 属存量）；`--static` PASS；`--page 38` `ok:true exercised=6 messages=0 noise=0`；`_probe_basic_compare.py` dark 真机 `stateLine=basic|L1|R1|mini0|ov0|exp1|bp300|bd1`、`snapshot(1)` 前≠后、Qt 消息 0、`_probe_basic_dark.png` 与官方逐项比对（青绿 Header + 渐变带、白 ☰ 对称、蓝左抽屉白字、灰右抽屉、`$dark` 页面 Lorem 折行、圆角容器）仍对齐；`gen_usage_demos --check` / `refactor_usage_harness --check` / `gen_prompt --check` 幂等；`check_parity.py` / `check_d1_adjudication.py` / `check_behavior_binding.py` 产品门禁 PASS。全量 161/161 真机门禁见 `output/_full_gate_v2_semantic.log`。
- **坑位（可复用）**：① `NovaLayout` 加第二个 `Component.onCompleted` 会覆盖原 `_scan()` → `Loader.item 为空（Usage 页未实例化）`，必须合并进同一处理器；② `showIfAbove` 挂 `NovaDrawer.onBelowBreakpointChanged` 命令式写 `open` 会与 `layoutWidth`/`pushRight` 形成 `Binding loop detected for property "belowBreakpoint"`，且违背 QLayout 宿主职责 —— 上收 `NovaLayout._collapseIfBelow()` 后消失；③ `fit` 的 `anchors.fill` 与 inline component 显式 `width/height` 冲突，须同步删除（几何微变 `flick.contentHeight 5030 → 5048`）；④ 命令式写有绑定的 `open` 会解绑 v-model，故 `showIfAbove` 不做恒真派生、只在宽度跨越时联动；⑤ 探针 `_probe_basic_compare.py` 读旧 `_qs*` 字段会输出 None，已同步改为语义名 + `NovaTheme.semanticBg` 解析。
- **状态与边界（如实，不虚报全绿）**：`parity/archive/governance-baseline-t69.json` 等史料基线**不回改**；archive 前移 / 6 份生成物签名 exact 锚 / `gen_parity_matrix.py`、`gen_parity_breadth.py` 的 `--force-resign` 属 `ratchet_policy.calibration_rule` 的 **D5 独立议题**，须 CSA 另行明示后按 `resign_chain` 执行，本轮只登记 calibration、不覆写史料快照；`check_coverage_ratchet.py` / `check_t45_members.py` / `check_t46_belonging.py` / `check_parity_ops.py` 的残留红项均属此类治理锚。迁移指南 + `// DEPRECATED 1.20` 标注与发布动作归后续 / CSA。仍是工作区改动，未做 commit / push / tag / PyPI 与 C++ 工具链安装。明细 `proposals/SPEC_V2_SEMANTIC_API.md` §10 + `proposals/v2_semantic_api_todo.json`。

## 7.40 · 全库语义缺口盘点（三档清单）与商业方案事实核查（12-12 21:5x）

- **诉求**：CSA「做一次全库语义缺口盘点，列出三档清单」+「对 pyside-nova商业闭环落地实施方案.md 怎么看？客观、真实地评价、评估」；中途补充「NovaStore 在 pyside-orbit 库」。
- **方法**：按**语义维度**盘点，不按组件逐个开文件。`parity/semantic_gap_rules.json` 为唯一手写法源（13 维度 / A·B·C 口径 / 诚实边界），`scripts/gen_semantic_gap_inventory.py` 从 `api/nova-api-2.0.0.json`、`api/nova-api-1.20.0.json`、`upstream/cache/api-2.35.5/*.json`、`parity/usage_gaps.json`、`parity/ecosystem_baseline.json` 机读计数，禁手写逐项结论；`--check` 幂等 PASS。
- **产物**：`reports/SEMANTIC_GAP_INVENTORY.md`（三档清单正文，含事实口径、判定要点、打磨池、六层归因、诚实边界、结论）、`parity/semantic_gap_inventory.json`（可勾销台账，签名 `32cefdbec5927f25`）。
- **A 已对标 4 项**：`S-A1` 布局契约（view/showIfAbove/breakpoint/side/reveal/elevated，container 以 `containerizedQlayout` 命名存在属 NAME_GAP）；`S-A2` 通用形状状态（dense 19 / disable 45 / modelValue 32 / bordered 11）；`S-A3` 颜色最小闭环（bg 3 类型 + semanticBg/semanticText）；`S-A4` fit·padding（fit 6 类型 / padding 10 类型）。
- **B 待补齐 5 项**：`S-B1` `NovaTheme.semanticBg` 仅 9 case / `semanticText` 仅 2 case，需数据化色板矩阵（纯静态查表、无绑定开销）；`S-B2` 间距/Flex 令牌（`q-pa-*`/`q-ma-*`/`q-gutter-*` 语义契约，现仅 spacingS/M/L）；`S-B3` `transition-show`/`transition-hide` 成对语义（现只有 transitionDuration 3 类型 / animated 4 类型）；`S-B4` view 三段式全组合（`_applyView` 当前只解析 hHh 覆盖位）；`S-B5` 14 单元 / 5 类型候选核验池。均为**一次性服务层/解析器扩充**，不是 161 个类型逐个加配方。
- **C 不建议对标 4 项**：Vue 框架特有（v-model/scoped slot/vue-router/DOM tabindex，FRAMEWORK_SPECIFIC 31）、CSS/DOM class 形态（面外层，语义上收归 B1/B2）、指令插件 `$q` 形态（NO_COUNTERPART 129 主体）、文档复用与命名噪声（DOC_SHARED 183 / NAME_GAP 125；冻结面不记录 Item 继承 width/height，相关推导属口径伪影）。
- **事实口径**：Quasar 156 条 dist/api / 615 不同 prop 名；Nova 161 冻结类型 / 1648 不同公开成员名；2.0 新增 8 去重名 / 11 类型×成员实例（与台账「9 prop + 2 method」为实例口径）；941 用法单元六层归因（COVERED 459 / NO_COUNTERPART 129 / DOC_SHARED 183 / FRAMEWORK_SPECIFIC 31 / NAME_GAP 125 / TRUE_GAP_CANDIDATE 14）；生态面外 4 层。
- **方案事实核查（客观评估依据）**：`LICENSE` = MIT（Copyright 2024-2026 单保录），方案 §4.2「若含 GPL 等传染性条款，商业授权的价值才成立」前提不成立；`NovaStore` 在 `pyside-orbit`（T70 落地 orbit，本库 `pyproject.toml` 的 `[orbit]` extra），本库冻结面存储服务为 `Nova.Services.NovaStorage` —— 方案 §3.2「复用 NovaStore 持久化插件」方向成立但需写明跨库依赖边界；`examples/` 167 目录有 `table_demo`/`form_demo`/`menu_demo`/`markup_table_demo`，无 admin/login/dashboard/settings/权限菜单半成品；早鸟 $69 × 10 单 = $690 < Gate 1 的 $900；方案 V1.0.0 Final 生效 2026-12-05 的「基础组件冻结 90 天」与 12-12 的 2.0 解封（9 组件文件 / 11 实例）时间线冲突。
- **状态与边界**：仅盘点，零 `src/` 改动、零冻结面重签、指纹 `2f9f10d8e1a993cb` 不变、零指纹重投影以外的门禁影响；本清单不构成下一轮解封授权；迁移指南与发布归 CSA。

## 7.41 · 2.0 解封第二批：B 档 5 项语义补齐与 resign_chain 全链重锚（12-12 22:0x）

- **诉求**：CSA「你的建议是：先补完 B 档 5 项语义再做模板，我也同意🤝总之，把该做的工作、该完成的任务都做了，不留空白、遗憾」。按此明示执行 B 档 5 项 + 收口此前挂账的 D5 独立议题。
- **S-B1 色板矩阵**：`NovaTheme` 新增私有 `_semanticPalette`（28 个已核定语义名，事实源为 756 份官方 `output/_q*_src/*.vue` 中实际出现的 `bg-*`/`text-*` 颜色名）、`_shade(base, level)` 色阶派生、`_resolveSemanticColor` 统一解析；`semanticBg/semanticText` 支持 `bg-purple-3` 这类色阶名。如实标注派生色阶非 Quasar sass 色阶 1:1 复刻；纯静态查表无绑定开销。
- **S-B2 间距令牌**：`NovaTheme.spacingTokens`（none/xs/sm/md/lg/xl = 0/4/8/16/24/32）+ `spacingOf(name)` 接受 `q-pa-md`/`q-gutter-sm`/`md`，未知名回落 md；既有 `spacingS/M/L` 逐字保留。
- **S-B3 成对过渡**：`NovaTransition.transitionShow`/`transitionHide` 进公开面，值取 `NovaMotion.presetNames` 16 种预设；进场只取 `_presetIn`、离场只取 `_presetOut`，`preset` 公开只读保留（零删除）。
- **S-B4 view 深化**：`_applyView()` 解析 3 段 × 3 字符网格，缓存 `_viewGrid` 与 6 个覆盖位；`_scan()` 用 `_footerCoversDrawers` 决定 drawer bottom 锚点，`lff` 组合走原分支、像素零差异。新增代码全改 `let`，qmllint 新增警告 0。
- **S-B5 候选核验**：force-resign 重算使候选池 14 单元/5 类型 → **25 单元/7 类型**（新增 QUploader 9 / QFile 2）；逐项源码+冻结面核验后 **0 个确认功能缺失**，归 5 NAME_GAP / 9 DOC_SHARED / 11 FRAMEWORK_SPECIFIC（后端语言示例与 Vue 机制）。台账 `parity/semantic_candidate_review.json`，证据全命中。
- **重签与级联**：4 个公开成员 → `gen_api_freeze.py` 重签 `api/nova-api-2.0.0.json`（指纹 `2f9f10d8e1a993cb → 4e1ffe57aa1352d7`，累计相对 1.20.0 为 15 个类型×成员实例）；`matrix`/`breadth --force-resign`（matrix 展开项 2041→2186、GAP 820→893、P0 gaps 216）；15 生成器按 resign_chain 重跑；6 份签名 exact 锚重校准。
- **治理收口（不留空白）**：`governance_rules.json` 登记 `T71-v2-semantic-b档-unfreeze-resign-2.0.0` calibration（T70 入 history）、`frozen_anchors` 现行锚、`baseline_body` 前移；新增 `parity/archive/governance-baseline-t71.json` 与 `d1-adjudication-baseline-t71.json`（T69/t43 史料不回改）；`d1_adjudication_rules.json` conservation 265 → 216 + `t71_calibration`；`gen_d1_adjudication.py`/`check_d1_adjudication.py` 的 147/265 史料硬编码改为现盘交叉校验（指标方向不变）；章程 §7 追加 T71 授权注记；`docs/MIGRATION_2_0_SEMANTIC.md` + `// DEPRECATED 1.20` 标注。
- **判据**：`check_api_freeze` 绿；`--static` PASS；`--page 38` ok:true exercised=6 noise=0；`output/_probe_b_semantic.py` 32 项契约 ALL PASS；`_probe_basic_dark.png` 与官方逐项对齐；ratchet 80/80 / D1 21/21 / behavior 15/15 / check_parity_ops PASS；`gen_semantic_gap_inventory --check` / `gen_usage_demos --check` / `refactor_usage_harness --check` / `gen_d1_adjudication --check` / `gen_governance_baseline --check` 幂等；`check_all --tier static` 与改动前逐项一致；全量 161/161 真机 PASS（`output/_full_gate_v2_b.log`）。
- **如实边界**：`gen_behavior_matrix.py --apply` 因 T42 时点史料锚（`api/nova-api-1.13.0.json` 指纹 `b50ae6613f707cbb` ≠ 法源 `72ee62d02ac96fde`）拒写，属存量史料口径，本轮不回改史料、不扩权；其 `--check` 与 `check_behavior_binding` 15/15 均 PASS。用法归因随重算前移（COVERED 470 / NO_COUNTERPART 101 / DOC_SHARED 185 / FRAMEWORK 32 / NAME_GAP 128 / TRUE_GAP 25），盘点台账已同步现盘。发布归 CSA。

## 7.42 · 商业方案 4 处修订定稿与 Nova-Admin 模板启动（12-13 06:2x）

- **诉求**：CSA「先把那 4 处修订定稿，再启动 Nova-Admin 模板」；此前 12-12 方案核查结论为「建议修订 4 处（MIT 前提、跨库依赖、Gate 1 数字、冻结令口径）、补 3 项（流量推导、法律主体、商标可行性）后再启动」。
- **R1 MIT 前提**：实测 `LICENSE` = MIT（Copyright 2024-2026 单保录），V1.0.0 §4.2「若含 GPL 等传染性条款，商业授权的价值才成立」前提不成立。定稿：MIT 允许商用/修改/sublicense/sell/再分发，仅须保留版权声明；Pro 与商业化的法理基础是服务、支持、持续维护、新增功能与专有模板，模板单独授权靠购买合同。落点 §1、§3.3、§4.2、§7.1、§7.2（「商业授权费」→「商业支持 / Pro 订阅年费」）、§9。
- **R2 跨库依赖**：`NovaStore` 在 `pyside-orbit`（本库 `[orbit]` extra → `pyside-orbit>=0.2`），本库自带 `Nova.Services.NovaStorage`。定稿：新增 §3.4 交付级依赖边界表，`requirements.txt` 固定 `pyside-nova[orbit]>=2.0.0`，5 分钟启动须在干净环境验证该 extra；落点 §3.2、§5 W7、§6 步骤 3/5/6、§12。
- **R3 Gate 1 数字**：早鸟 $69 × 10 = $690 < V1.0.0 的 $900（§0.2/§10），§8.1 目标又写 $990。定稿：硬门槛统一 **≥$690**（覆盖最坏情形），$990 定性为混单目标态；UV→转化假设不写进硬性通过条件。
- **R4 冻结令口径**：V1.0.0「基础组件冻结 90 天」与 12-12 2.0 解封（9 组件文件 / 11 实例 / 重签 / 15 生成器级联）按字面冲突。定稿：改**订单驱动刹车**，只冻结无订单驱动、无 CSA 明示的新基础组件；2.0 解封与治理锚维护性重跑属明确例外；90 天自 2026-12-13 重新起算。落点 §2.2、§5 W2、§9、§12。
- **路线关系**：工作区 `commercial/ONE_PAGER.md` 为「顺带轻量」框架（不注册商标/不签合同/不做双许可/不设定价表）。本次启动 SKU 即路线切换；ONE_PAGER 与 17 份封存草稿不回改、不删除，作为不同时点史料并存。3 项补充登记为待办不改口径，商标项与 ONE_PAGER §四冲突、本期不执行。
- **SKU 落地**：`PySide6/commercial/Nova-Admin/`，MSU 九组口径（六段页面功能 + 品牌一处配置 + NovaStore 本地存储 + 文档工程件/承诺），见该目录 `docs/MSU.md`。2.0 语义 API 声明式 Dogfooding：`NovaLayout.view="hHh Lpr lff"`/`bg`、`NovaHeader.elevated`/`bg`、`NovaDrawer.elevated`/`showIfAbove`/`padding`/`bg`、`NovaScrollArea.fit`、`NovaTheme.spacingOf`/`semanticBg`；受控语义照坑位 22 由宿主写回（`NovaTable.sortChanged`/`pageRequested`/`rowsPerPageRequested`，`NovaCheckbox.valueChanged`）；外部监听用 `Connections` 而非覆盖组件内部 `onModelValueChanged` handler。图标全部内联 SVG path / 纯几何，零 CDN。
- **资产核查（W2）**：167 个 demo 目录中 `table_demo`/`form_demo`/`menu_demo`/`select_demo`/`pagination_demo` 与 11 个 `layout_shell` 均存在，但**无** admin/login/dashboard/settings/权限菜单页面级半成品；模板页面从零编写，复用的是组件与语义面。见 `docs/ASSETS.md`。
- **判据**：`scripts/check_delivery.py` 34/34 PASS；`main.py --self-check` PASS（pyside-nova 2.0.0 / pyside-orbit 0.3.0 / QML 根对象 / Brand 单例 / store 注入）；`scripts/probe_pages.py` 登录页、主框架、概览/用户表格/表单/设置四页、角色降级回落、QML 运行时错误 0 —— 8 项全 PASS；qmllint 逐文件零 Error（unqualified 为 context property 静态不可见的常态警告）；`build.py` 产出交付 zip。
- **边界**：主仓 `src/`/`api/`/`parity/`/`scripts/` 零改动、冻结指纹不变；未做 commit/push/tag/PyPI，发布归 CSA；W1 落地页与支付通道、W8–W12 营销素材/软文/首批用户支持/Gate 1 复盘，以及 3 项待补均未启动，如实挂账不虚报。

## 7.43 · 定稿方案归档、商业资产索引/状态台账与 W1/W8 素材收口（12-13 07:0x）

- **诉求**：CSA「这份文档修正后的咱们组件不保留一份吗？」+「其他的任务就交给你了，请一气呵成」+「请继续完成未完成的任务」。前一句指出定稿方案只在 `E:/360Download/`、项目内无副本；后两句授权把剩余收尾一次做完。
- **归档与密级判定**：V1.1.0 Final + V1.0.0 原文存档逐字复制到 `PySide6/commercial/`（工作区根仓），sha256 与原件一致（`8d8e55711321e048aa6ff81899d8131b7f62e941eb096399af5c3d267fb69445`、`7bd10a5ace7f495d686455aab0ed31eec963a61a69969f1249f7fdfc5ce3057c`）。**不进 `pyside-nova` 开源组件仓 / `site/` / PyPI**：方案密级为「定价、授权条款与收入测算不对外公开」。新增 `commercial/README.md` 四层索引（现行/史料/封存/SKU）、原件复验命令；ONE_PAGER 与 17 份封存草稿零回改。
- **状态台账**：`commercial/STATUS.md` 把 W1–W12、§6 12 步、Gate 1/2/3、§0.1.1 三项待补、§12 checklist 逐项标 ✅/🟡/⬜/🔒 并写明责任归属与前置条件。如实登记：W2/W3–4/W5–6 与九项 MSU 已达成；W1/W7/W8 为部分达成（W7 干净 venv 从零验证未做、W1 测试下单未达、W8 录屏与样站缺）；其余未启动；支付账户、法律主体、流量推导、商标、发布动作均归 CSA 或待决策。
- **W1 草稿**：`commercial/marketing/` 的 `index.html` / `pricing.html` / `style.css` / `README.md`，主标题、副标题、3 卖点、四档价格（早鸟 $69 / 个人 $99 / 团队 $249 / 企业 $499）、风险逆转逐条取自方案附录 B 与 §8.1；CTA 全 `disabled` 占位、零真实支付链接、60 秒录屏占位框；刻意不进 `site/` 以免未审阅定价文案流入文档站构建。
- **W8 素材**：`Nova-Admin/docs/screenshots/` 5 张 1280×800 真机截图（登录 + 概览/用户表格/表单/设置），`scripts/shot_pages.py` 可复跑；`docs/FAQ.md` v1 逐条按磁盘现状、明示无后端/数据库/真实鉴权。**两个坑位已修**：offscreen 下 `grabWindow` 只 `processEvents()` 会抓到旧帧，须 `pump()` 给渲染线程真实时间；`api.login("admin","nova")` 第二参是 `role` 不是密码，误传会触发 `onPageChanged` 权限回落，四页截图全变重复概览页 —— 脚本已加逐页 `page` 校验并计入失败项。
- **门禁扩项**：`scripts/check_delivery.py` 34 → **39 项**（`docs/FAQ.md` 必需件 + 截图 ≥3 张 + 五张 sha256 互不相同 + 生成器可复跑 + FAQ 如实标注）；模板 README 目录表、MSU 未完成表、CHANGELOG `v1.0.0+assets` 段同步。
- **判据**：交付门禁 39/39 PASS；`main.py --self-check` PASS；`probe_pages.py` 8/8 且 QML 运行时错误 0；`shot_pages.py` 5/5 且 5 张 sha256 互不相同；HTML 引用/闭合/占位静态校验 PASS（零支付链接）；qmllint 零 Error；`build.py` 出 zip；`gen_prompt.py` 重投影后 `--check` 同步。
- **边界**：主仓 `src/`/`api/`/`parity/`/`scripts/` 零改动；`PySide6/commercial/` 在根仓仍 `??` 未跟踪，发布归 CSA；60 秒录屏与样站、支付通道与页面上线、软文分发、首批买家支持、Gate 1 复盘与 3 项待补均未启动，不虚报。

## 7.44 · 继续后续任务前的两项 CSA 确认口径（12-13 07:2x）

- **诉求**：CSA「在继续后续任务前，需要确认 1. Nova-Admin 的 GitHub 使用 nova-admin 还是 Nova-Admin？2. 收款账户是微信零钱还是其他的？」。两项均为 🔒 CSA 决策，AI 先给磁盘证据与推荐，再由 CSA 拍板；本轮只固化口径，不注册平台、不建仓库、不放假链接。
- **确认 1 · 仓库名 = `nova-admin`**：五个子仓 remote 全为 `eagleye-china/<小写连字符>`（pyside-nova / pyside-orbit / nova-book / nova-forge / pyside-quasar），根仓 `Nova` 为唯一 PascalCase 例外；既有 `nova-admin-v1.0.0.zip`、`pyside-nova[orbit]`、PyPI 项目名 `nova` 同为小写。定稿：**仓库 / URL / zip / 包名用 `nova-admin`；`Nova-Admin` 只作产品名与本地目录名**。方案 §6 步骤 6 为**私有交付仓**、步骤 9「不放源码仓库链接」，故不是公开引流仓。
- **确认 2 · 收款 = Lemon Squeezy 主站 + 爱发电国内入口**：方案 §4.1 原口径，两按钮同一张定价页；USD 定价（$69/$99/$249/$499）与 Gate 1 ≥$690 对应 Lemon（MoR 代扣全球 VAT/销售税），爱发电 `ifdian.net/a/eagleye168600` 已生效、四仓挂链已 push，**微信/支付宝只是其支付方式**。**微信零钱不是收款账户**：无订单/许可交付/退款/发票、收不了 USD、无 MoR，撑不起 W1「测试下单」与「7 天退款」。
- **如实登记落地前置（确认口径 ≠ 已可上线）**：① Lemon 仍需真实身份认证、结算账户、创建商品并填 $99/$69 —— 这正是 `ONE_PAGER.md` §一当初为躲「Stripe / W-8BEN / 2FA」而选爱发电所回避的手续，属路线切换代价；② 爱发电当前仅 ¥5 打赏档、明确「不承诺任何档位或回报」，要作**定价页购买入口**须 CSA 明示改变「不做定价表」底线或新建人民币方案档位，**草稿未把打赏链接当 $99 购买按钮**；③ §0.1.1 第 2 项「法律主体」只由 ⬜ 升 🟡（口径已确认、主体待提供），不写成已解决。
- **落地资产**：`commercial/STATUS.md` 新增 §八 + W1 行 / §6 步骤 1 / 第 2 项 / §六 同步；`commercial/README.md` 新增 §四；`marketing/README.md` 与 `index.html` / `pricing.html` 占位说明改为双通道口径（CTA 仍 `disabled`、零真实支付链接）；`Nova-Admin/CHANGELOG.md` 追加确认段；主仓 CHANGELOG / SESSION_HANDOFF 置顶段与本日志同步。
- **边界**：未建 `eagleye-china/nova-admin`、未注册 Lemon Squeezy、未改爱发电档位、未替换 CTA、零 commit/push/tag/PyPI；主仓冻结面零改动。

## 7.45 · 私有仓设置核对与「一气呵成」收尾（12-13 07:36）

- **诉求**：CSA「nova-admin 私有仓已建好，你看是否修改修改设置？2.其他任务你一气呵成」。仓已建为 CSA 陈述；本机无 `gh` CLI、无远端授权，**AI 未验证远端设置、零 git 操作**。
- **设置核对**：`commercial/REPO_SETUP.md` 给出 5 项建议改（Visibility=Private、默认分支 `main` 与六仓一致、仅向已付款买家邀请、`Issues` 开作支持入口、独立 `.gitignore` 排除 `data/`/`dist/`/`*.mp4`）、4 项不要动（不开 Pages、不复制根仓 `publish.yml`/`FUNDING.yml`、不改仓名与定价口径）、**密级隔离禁入清单**（定稿方案/STATUS/marketing 定价草稿/ONE_PAGER/17 份封存草稿/日志/`dist/*.zip` 不得入仓 —— 邀请买家 = 授予读全部文件权限）、28 文件仓主体清单与推送预演命令（执行归 CSA）。
- **W7 干净 venv 真实验证（关键发现，不掩盖）**：`commercial/verify_clean_env.py` + `CLEAN_ENV_REPORT.md`。从交付 zip 解压到不在 `PySide6/` 下的副本（防 `--dev-src` 回退），新建 venv：**Step A 严格按 README `pip install -r requirements.txt` 失败** —— `pip index versions pyside-nova` 显示最新仅 **1.20.0**，2.0.0 未发布，报 `No matching distribution found for pyside-nova>=2.0.0`；**Step B** 本地源码构建 `pyside_nova-2.0.0` / `pyside_orbit-0.3.0` wheel + 干净 venv 装 PySide6 6.12.1 后 `--no-deps` 安装 PASS；**Step C** 解压副本 `main.py --self-check` 与 `probe_pages.py` 全 PASS。判定：模板本身干净环境可跑，但 **W7 出口准则仍未达成**，前置是 CSA 发布 2.0.0 到 PyPI。
- **W8 录屏（真实逐帧，非拼图）**：`Nova-Admin/scripts/record_demo.py` 按 登录 → 主框架 → 复杂表格 → 表单页 → 设置页 → 概览 的真实操作序列逐帧 `QQuickWindow.grabWindow`，QPainter 实时叠加章节字幕，ffmpeg stdin rawvideo → H.264；沿用 `shot_pages.py` 的 pump 机制与 `api.login("admin","admin")` 第二参为 role 的坑位规避。产出 `marketing/media/demo-60s.mp4`：60.00s / 1280×800 / 10fps，抽 6 帧 sha256 互不相同、QML 运行时错误 0；`marketing/samples.html` 样站（5 张截图 + 录屏），落地页占位框换 `<video>`，按 §6 步骤 9 不放源码仓库链接。
- **W9/W11 与流量推导**：`ARTICLE_LAUNCH.md`（附录 A 六段大纲成文、3 标题备选、四平台微调，落地页链接占位、Reddit 英文正文未产出）、`ARTICLE_TECH.md`（§7.3 Pure QPainter 与 61 个治理脚本，含 qmllint 6 类存量等如实局限）、`TRAFFIC_ASSUMPTIONS.md`（漏斗量化框架 + 三个可选口径，明确 §0.1.1 第 1 项仍 ⬜ 未解决）。
- **门禁与账本**：`check_delivery.py` 39 → **53 项**全 PASS（新增录屏生成器/产物、样站、两篇文案、流量框架、`REPO_SETUP.md`/`CLEAN_ENV_REPORT.md` 及「报告如实登记 Step A 失败」校验）；`STATUS.md` 的 W7/W8/W9/W11、§6 步骤 2/5/7/9、§四第 1 项、§五 checklist、§七、§八同步；模板 CHANGELOG `v1.0.0+media`、README/MSU、`commercial/README.md`、主仓 CHANGELOG/SESSION_HANDOFF 与本日志同步。
- **边界**：未连远端、未改仓设置、未推送；未注册平台 / 未改爱发电档位 / 未替换 CTA / 未上线页面 / 未发布软文；零 commit/push/tag/PyPI；主仓 `src`/`api`/`parity`/`scripts` 零改动。

## 7.46 · 支付通道重大变动：Lemon Squeezy 关停核实与影响评估（12-13 07:44）

- **诉求 / 事实**：CSA 告知 Lemon Squeezy 不再接受新注册、2027-03-31 停服，2026 年起停止接受中国大陆主体新申请，问「看来要放弃了，有何建议？」。**联网核实**：2026-11-16 官方公告《Saying goodbye to Lemon Squeezy》关闭新店注册；2027-03-31 停止处理付款（含订阅续费），官方明确不延期；「2026 年起停止大陆主体新申请」未从独立信源直接核实，但 Lemon 银行提现国家无中国大陆、官方推荐替代 Stripe Managed Payments 的**卖家地区不含中国大陆、买家限制名单含中国**，且**无 storefront / 文件 / 许可密钥交付** —— 对大陆主体与「源码 zip 交付」场景本就双重不适用。§八 已登记「未注册平台」→ **零沉没成本、无需迁移**。
- **影响面（只登记、不回改史料）**：仅定稿方案 §4.1 主站平台名/通道表需 R5 定稿修订；**USD 四档定价、早鸟 $69、Gate 1 ≥$690、R4 订单驱动冻结令、密级、90 天周期与 Nova-Admin 交付件全部不必改**；爱发电国内入口与「两按钮同一张定价页」结构保留。§八第 2 项、W1 行、§6 步骤 1、§8.1 落地前置标为「⚠ 主站待重定」；§0.1.1 第 2 项「法律主体」仍 🟡（换平台不消除真实身份认证）。
- **候选 MoR 准入/费率**（资料核验 2026-09~11，注册前须以官网为准）：**Creem 3.9%+$0.40**（大陆个人可注册、支付宝提现、买断软件/模板素材许可、审核 24–48h）为首选；Dodo Payments 3.8–3.9%+40¢（中国在可接受名单）、Waffo Pancake 3.9%+50¢ 备选；**Paddle 5%+$0.50**（接受 Individual、需企业域名邮箱+护照+网站含 ToS/隐私/退款政策，审核 3–7 天，$100 提现门槛）最成熟但最重；**Polar.sh 排除**（仅 Stripe Connect Express 出款、不支持中国大陆）、**Stripe Managed Payments 排除**。共同前置「网站上线 + 价格可见 + 隐私政策/服务条款」与 W1 绑定，已有草稿未白做。
- **建议（供 CSA 拍板）**：把 §4.1 主站换 Creem、其余口径一条不动；不因关停退回「仅爱发电/微信零钱」（那会把 USD 改 CNY、重定 Gate 1，无谓扩大改动面）。如实提醒 Creem 产品较年轻、支付宝提现有年额度、被拒不能复审 → 保留爱发电国内入口与「先上线页面再提交审核」顺序，不作唯一通道。
- **落地**：`commercial/PAYMENT_CHANNEL_CHANGE.md`（核实来源、影响面表、对比表、推荐、5 项待 CSA 决策）；`STATUS.md` §八第 2 项 / 新增 §8.3 / W1 行 / §6 步骤 1 / §8.1 同步；`marketing/README.md` 与 `index.html`/`pricing.html` 占位说明改「主站待重定」（CTA 仍 `disabled`、零真实支付链接）；模板 CHANGELOG 07:44 注记、`commercial/README.md` 索引、主仓 CHANGELOG/SESSION_HANDOFF 与本日志同步。
- **边界**：🟡 口径待重定，未擅自替换平台、未改 V1.1.0 正文、未代注册、未放假链接；零 commit/push/tag/PyPI；主仓 `src`/`api`/`parity`/`scripts` 零改动。

## 7.47 · R5 定稿：CSA 选 Creem，方案升 V1.2.0（12-13 07:4x）

- **决策**：CSA 在 Creem（推荐）/ Dodo Payments / Paddle / 暂不选定 中选 **Creem**。AI 按 R5 完成定稿修订，**未改商业目标与决策门口径**。
- **文档**：V1.1.0 原文逐字存档为 `pyside-nova商业闭环落地实施方案.V1.1.0-原文存档.md`（两处）；`E:/360Download/` 与 `commercial/` 主文件升 **V1.2.0 Final**，sha256 `46b2db61e64901b9634dafa7b6814a0f0f60dd044d08690b9e9b5cd465d71d16` 两处一致；新增 **§0.1.2 R5 记录**（问题 / 定稿口径 / 落点 / 如实前置 / 决策链），修订 §4.1 通道表与建议句、§5 W1、§6 步骤 1、附录 B 行动项；表格列数一致性 PASS、458 行。
- **§4.1 新口径**：Creem 首选（3.9%+$0.40、大陆个人可注册、支付宝提现、买断软件/模板素材许可）；Dodo / Paddle 备选；Lemon 标「已关停」；Polar.sh 排除；爱发电国内入口保留；追加「共同前置：网站上线 + 价格可见 + 隐私政策/服务条款 → W1 页面上线是注册前置而非并行项」。
- **不动的口径**：R1–R4、USD 四档 $69/$99/$249/$499、早鸟 $69、Gate 1 ≥$690、R4 订单驱动冻结令、密级、90 天周期、SKU 设计、Nova-Admin 交付件。
- **同步**：`STATUS.md` §八第 2 项 / §8.3 / W1 行 / §6 步骤 1 / §8.1 前置；`README.md` 现行版本 + V1.1.0 史料行 + sha256 表与复验命令 + §四；`PAYMENT_CHANNEL_CHANGE.md` 由「待决策」转**决策档案**；`marketing/` 四页与 README 占位说明改 Creem（CTA 仍 disabled、零真实链接）；模板 CHANGELOG 07:44 注记；主仓 CHANGELOG/SESSION_HANDOFF、本日志同步。
- **如实边界**：Creem 审核被拒不能复审、产品较年轻、支付宝提现有年额度、退款/拒付机制尚不成熟 → 保留爱发电第二通道；§0.1.1 第 2 项法律主体仍 🟡。🔒 注册 / 身份认证 / 结算方式 / 页面上线 / 测试下单归 CSA；零 commit/push/tag/PyPI；主仓冻结面零改动。

## 7.48 · 转场准备：Creem 准入核查、只留爱发电、两个新 SKU 指令登记（12-13 08:00）

- **诉求**：CSA 给出 Creem 注册攻略（四样材料 / 四环节 / 被拒 3 个月 / 域名邮箱硬性）并问「我好像不符合注册条件？没有产品网站」，随后明示「Nova-AI-Client 与 Nova-DataPanel 也一并完成，就只留爱发电吧」，最后要求「先做转场准备，积分恐怕不够了」。
- **「没有产品网站」核查**：✅ 属实且经实测 —— `pyside-nova/mkdocs.yml` 声明 `site_url: https://eagleye-china.github.io/pyside-nova/`，联网抓取返回 GitHub Pages 404「There isn't a GitHub Pages site here.」，无任何线上站点；但 `commercial/marketing/` 已有 6 页静态草稿、5 张真机截图、60s 录屏、两篇软文，缺的是域名/托管/上线与域名邮箱。Creem 现在提交必被拒（草稿横幅、CTA 全 disabled、零真实链接、无客服邮箱、此前无合规页），且**被拒可能需等 3 个月**；自有域名与方案 §4.2「商标与域名本期不执行」、`ONE_PAGER.md` §四「不签合同」冲突。→ CSA 选「只留爱发电」正好绕开整组前置。
- **合规三页（Creem 路线遗留素材）**：新建 `marketing/privacy.html` / `terms.html` / `refund.html`，六页页脚统一挂三链接 + 域名邮箱占位 `support@<待定域名>`，`style.css` 增 `.legal` / `.legal-links` / `.email-placeholder`。三页均带「未上线草稿」横幅、未确认条款写〔待 CSA 确认〕、Qt 授权声明遵守 ONE_PAGER §四、零真实支付链接、CTA 仍 disabled；6 页相对链接与页脚链接自检 **0 断链**。爱发电单通道下非平台硬性要求，留作可复用素材、不对外发布。
- **两项新指令登记（STATUS §8.4）**：① **只留爱发电**（🔒 CSA 已明示，待按 R6 定稿：§4.1 / §5 W1 / §6 步骤 1 / 附录 B 与各账本均未改，V1.2.0 原文不回改；连带待明示 USD 四档是否改 CNY 牵动 Gate 1 ≥$690/早鸟 $69/R3、`ONE_PAGER.md` §一「不做定价表」底线、§0.1.1 第 2 项法律主体；爱发电当前仅 ¥5 打赏档，微信/支付宝是其支付方式非收款账户）；② **一并完成 `Nova-AI-Client` 与 `Nova-DataPanel`**（⚠ 与 §3.1「在 Nova-Admin 卖出 10 份之前不做」、§10 Gate 1、R4 订单驱动刹车冲突；两名称全工作区仅方案两处提及，无任何规格/目录/QML 资产/MSU 定义 → ⬜ 未启动，须先问清完整模板 vs 规格骨架、是否解除 Gate 1/R4）。
- **转场交接**：`commercial/SESSION_TRANSITION.md` 自包含记录三条指令、事实核查、冲突表、本轮落地文件、续接四步与复验命令；`STATUS.md` §8.4、`marketing/README.md`、本日志同步。
- **边界**：未修订定稿方案、未注册/上线/部署、未建域名或域名邮箱、未替换任何 CTA、未启动两个新 SKU；零 commit/push/tag/PyPI；主仓 `src/api/parity/scripts` 零改动。

## 7.49 · R6 定稿：只留爱发电、4 项明示入文档、两个 SKU 规格骨架（12-13 09:0x）

- **诉求**：CSA 续接转场文档明示三件事——① 先按 R6 定稿并把 4 项明示写进文档；② 域名邮箱那条先别删、留个占位；③ `Nova-AI-Client` 与 `Nova-DataPanel` 先出规格骨架。AI 先就 4 项（原标「须 CSA 明示」）逐项给出推荐并请 CSA 一次性确认：**R6-1 保留内部目标 / R6-2 维持不做定价表 / R6-3 改爱发电个人实名 / R6-4 ¥5 仅支持入口**，CSA 四项均按推荐确认。
- **主方案升版**：V1.2.0 原文**逐字存档**为 `.V1.2.0-原文存档.md`（`E:/360Download/` 与 `commercial/` 两处 sha256 `46b2db61…` 一致）；主文件升 **V1.3.0 Final**（两处 sha256 `165f7e0e…` 一致），新增 **§0.1.3 R6 定稿记录**（总口径 + 4 项决策表 + 决策链 + 两 SKU 注记），修订 §0.2 / §3.1 / §3.3 / §4.1 / §5 W1 / §6 步骤 1 / §8.1 / §10 / 附录 B，逐处**保留 R5 原文为史料、不回改**。
- **4 项明示落点**：R6-1 四档 $69/$99/$249/$499 + 早鸟 $69 + Gate 1 ≥$690 **不换算、不重定**（内部目标口径）；R6-2 `ONE_PAGER.md` §一「不做定价表」**维持**，对外不展示 USD 价、不承诺档位；R6-3 §0.1.1 第 2 项改**「爱发电个人实名：待 CSA 完成」**（仍 🔒，不写成已解决）；R6-4 ¥5 打赏**仅支持入口**、非 $99 购买按钮。四处均写入方案 §0.1.3 并在各节交叉注记。
- **域名邮箱占位**：`marketing/` 六页页脚 `support@<待定域名>` 与三合规页占位**全部保留、不删**；方案 §4.1 R6 注记明确「本版不删占位、不建域名邮箱」，六页 banner 加 R6 现行口径覆盖注记（Creem 史料文案不回改、不对外发布）。
- **两个 SKU 规格骨架**：新建 `commercial/SKU_SPECS/`（`README.md` + `Nova-AI-Client.SPEC.md` + `Nova-DataPanel.SPEC.md`），各含定位/复用面（26 个磁盘实存组件 + 5 个 demo 已逐项核实）/建议页面结构/MSU 九组/门禁/收款 R6 口径/待 CSA 明示项；**⬜ 规格骨架、无目录无 QML 无 Python 无资产、未启动开发**，不解除 §3.1 / Gate 1 / R4。
- **同步账本**：`STATUS.md` §一 W1 / §二步骤 1 / §三 Gate 1 / §四第 2 项 / §八第 2 项 / §8.1 / §8.3–8.5、`README.md` §一/§三 sha256 表/§四、`marketing/README.md`、模板 CHANGELOG 09:0x 注记、工作区日志。
- **边界（如实）**：未注册/上线/部署、未建域名或域名邮箱、未替换任何 CTA、未建爱发电人民币档位、未启动两个 SKU 开发；零 commit/push/tag/PyPI；主仓 `src/api/parity/scripts` 零改动；`Nova-Admin` 交付门禁仍 53/53。

## 7.50 · 两个 SKU 规格落地为完整模板（12-13 09:1x，CSA「按节奏实现」明示）

- **诉求**：CSA 追加「按节奏实现吧，目标最优、最佳，一气呵成」——接 §7.49 第 3 项「先出规格骨架」之后，构成对**开发启动**的明示授权（SESSION_TRANSITION §2.3：CSA 明示可改变门槛）。目标：把 `Nova-AI-Client` / `Nova-DataPanel` 从规格骨架一比一复刻 `Nova-Admin` 范式，落地为完整可售模板骨架。
- **范式复刻**：两套均含 Python 层（`main.py` 启动+`--self-check`+`--dev-src`、`session.py` 的 `NovaStore`+`SessionApi`+`PersistPlugin`、`build.py`）+ QML（main + Brand 单例 + qmldir + 页面）+ docs（BRANDING/ASSETS/MSU/FAQ）+ scripts（check_delivery/probe_pages/shot_pages/record_demo）+ 工程件（requirements/LICENSE/README/CHANGELOG）。2.0 语义接线（`view`/`elevated`/`showIfAbove`/`padding`/`bg`/`fit`）、内联 SVG 零 CDN、`main.py --self-check`、Key 不明文。
- **Nova-AI-Client**：三栏（会话列表 | 消息流 | 设置面板），6 QML；复用 `NovaChatMessage`/`NovaMarkdown`/`NovaSkeleton`/`NovaLinearProgress`/`NovaInfiniteScroll`/`NovaPageScroller`/`NovaDrawer`/`NovaPanel`；v1 用户自填端点+Key、不接真实 LLM、演示流式。py_compile ✅ / 静态门禁 **114/114** / build 冒烟 ✅。
- **Nova-DataPanel**：主框架 + KPI + 筛选 + 虚拟滚动表格 + 多行表头 + 分页 + 详情抽屉，7 QML；1024 行自造样例数据；复用 `NovaTable`（受控 sort/page/rowsPerPage/filterMethod/rowClicked）/`NovaVirtualScroll`/`NovaMarkupTable`/`NovaPagination`/`NovaDrawer`。py_compile ✅ / 静态门禁 **117/117** / build 冒烟 ✅。
- **组件 API 真实性**：抽取 pyside-nova 源码公开面逐项核对（表格信号 `sortChanged`/`pageRequested`/`rowsPerPageRequested`、消息组件 `sent`/`text`/`markdown`、抽屉 `side`/`showIfAbove` 等）；修正一处 `NovaLayout.belowBreakpoint`（不存在）→ 改用 `NovaDrawer.belowBreakpoint`（真实存在）；`NovaTable` 分页改用真实只读属性 `virtualRowCount`（无 `filteredCount`）。引用的 token 均在 `Nova-Admin` 范本中真实使用过。
- **静态自检替代真机**：本机无 PySide6（与 `CLEAN_ENV_REPORT.md` 一致，PyPI `pyside-nova` 仅 1.20.0 / 2.0.0 未发布）→ 以 py_compile + 静态门禁 + 组件 API 核对三重验证；**真机自检/逐页探针/5 张截图/60 秒录屏如实标注未做、不虚构**（probe/shot/record 已备、归 CSA 复跑）。
- **规格待明示收敛**：两份 SPEC §6 开口项由 AI 按最优判断暂定并标 🔒 待 CSA 复核（不擅自当成已确认），记入各自 CHANGELOG v1.0.0；规格文件状态改为「✅ 模板已实现」，保留为事实源。
- **门槛口径**：§3.1 开发刹车经 CSA 09:1x 明示解除；**上架/售卖仍受 §10 Gate 1 + R4 约束**，不提前解锁；R6 收款口径与四档内部目标不变。
- **同步账本**：`STATUS.md` §8.6、`README.md` SKU 索引、`SKU_SPECS/{README,两份 SPEC}`、两份模板 CHANGELOG、工作区日志。
- **边界（如实）**：零注册/上线/建人民币档位/替换 CTA；零 commit/push/tag/PyPI；主仓 `src/api/parity/scripts` 零改动；定稿方案 V1.3.0 未改动；`Nova-Admin` 交付门禁仍 53/53。

## 7.51 · SKU 开口项定稿 + 2.0.0 发布 + 真机验证全套完成（12-13 09:2x–09:3x）

- **复核权下放**：CSA 明示「后续任务按节奏逐步完成，不再请示」（09:2x）——把两份 SKU SPEC §6 开口项的复核权下放给 AI。四/五项暂定值正式**定稿为 v1 约束**（AI-Client：自填 Key+自定义端点/仅本地 JSON/建议仓名 `nova-ai-client`/不上架；DataPanel：只读 1024 行样例/自造脱敏数据/KPI 不触犯图表切割/建议仓名 `nova-datapanel`/不上架）。「不再请示」下放的是**复核权、不是发布权**——建仓/上架/收款仍归 CSA；「是否上架」为 ⛔ 宪法锁定（§10 Gate 1 + R4），不因授权解除。
- **2.0.0 发布核实**：CSA 告知 `pyside-nova 2.0.0` 已发布。官方 PyPI 核实存在（wheel/sdist 上传 2026-12-13 UTC，git tag `v2.0.0`，`__about__.py`=2.0.0）；本机默认 pip 镜像源仍未同步（只到 1.20.0），`--index-url https://pypi.org/simple` 可用。
- **重大纠偏**：前几轮「本机无 PySide6、真机不可行」系用错解释器。本机实有 `pyside6_nova` conda 环境（Python 3.14.7 + PySide6 6.12.1 + pyside-nova 2.0.0 + orbit 0.3.0）。据此把两套新 SKU 的真机验证全部补跑。
- **真机验证（offscreen，全 PASS）**：两套 `main.py --self-check` + `scripts/probe_pages.py`（AI-Client 4 对象 / DataPanel 5 对象 + Api 契约 + QML 运行时 0 错误）；每套 5 张真机截图（像素哈希互不相同，杜绝同图不同名）+ 60s H.264 录屏（元数据已核）；干净 venv `verify_clean_env.py` Step A/B/C 全 PASS，W7 出口达成。
- **真机才暴露并修复的 bug（静态门禁/API 核对均抓不到）**：① DataPanel `DetailDrawer.qml:54` 分组属性 `font {}` 后多余 `;` → `Unexpected token` → 整树加载失败（去分号修复）；② 两套 probe 旧版 API 误用（`objectCreation`/`childItems()`）→ 按 Nova-Admin 范本重写为 `qInstallMessageHandler`+`findChild`；③ 两套 shot 用 `win.grabWindow()`（PySide6 无此方法）→ `QQuickWindow.grabWindow(win)`，并加**像素哈希去重断言**，`os._exit` 规避 offscreen 退出 SIGSEGV；④ 两套 record 同修 grab API + `bytes(img.bits())` + 动态尺寸，DataPanel 避开 1024 行密度重排帧耗时陷阱（实测 1.4s/帧）。
- **上游缺口（如实登记、不在本轮修复范围）**：PyPI `pyside-orbit 0.3.0` wheel **不含 `pyside_orbit.store` 子模块**，而三模板 `session.py` 均依赖它（工作区源码有）。纯 PyPI 的 `pip install -r requirements.txt` 当前仍会因缺 store 失败；干净 env 的 Step C 靠本地源码 wheel `--force-reinstall` 覆盖才 PASS。归 CSA 重新发布 orbit；AI 不改模板 import、不碰主仓。
- **门禁与边界**：`Nova-Admin` 门禁断言从写死「Step A 失败」改为「如实登记 Step A 结论」，三套门禁 53/53、114/114、117/117 全绿。零注册/上架/收款；零 commit/push/tag/PyPI；主仓 `src/api/parity/scripts` 冻结面与定稿方案 V1.3.0 零改动。offscreen 截图见中文行高偏紧，真机 GUI 人工走查/字体复核归 CSA（不擅自改布局）。
