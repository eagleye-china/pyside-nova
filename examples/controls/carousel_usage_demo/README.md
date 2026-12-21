# NovaCarousel · Quasar v2.36.0 Carousel Usage 完现度对照（pyside-nova 侧）

> 触发：CSA 17:4x「请完现 pyside-nova 库 NovaCarousel 组件演示程序，
> https://quasar.dev/vue-components/carousel 之 Usage，包括背景色等都要一模一样」。
> 实现：`main.py` + `main.qml` + `assets/`；核心载体为 **pyside-nova 真实组件**
> `NovaCarousel` / `NovaCarouselSlide` / `NovaIcon`，不改库源码。
> 口径：**实测什么写什么**，精确一致项、像素证据、等价替代项分开列。

## 1. 法源（官方 tag `quasar-v2.36.0`，本轮逐值重核）

| 文件 | 用途 |
| :--- | :--- |
| `docs/src/pages/vue-components/carousel.md` | Usage 章节（Basic / Transitions / Vertical / Control type / Navigation position / Custom navigation / Accessibility / Auto padding / Media content / Infinite and autoplay / Controls / With QScrollArea / Fullscreen） |
| `docs/src/examples/QCarousel/Basic.vue` | 4 图标页（style / live_tv / layers / terrain）+ 长 lorem + `q-btn-toggle glossy` |
| `docs/src/examples/QCarousel/CustomNavigation.vue` | `bg-primary text-white`、`height="300px"`、`control-color="white"`、黄色 home 导航槽 |
| `docs/src/examples/QCarousel/ImageSlides.vue` | 官方 4 图 + `arrows navigation infinite` |
| `ui/src/components/carousel/QCarousel.sass` | `.q-carousel { background-color:#fff; height:400px }`、箭头 16px、导航 `.q-btn margin:6px 4px`、inactive opacity .7 |
| `ui/src/components/carousel/QCarousel.json` / `.js` | `control-type` 默认 `flat`、导航 `lens` 图标、`btnProps`、箭头 chevron 来自 `$q.iconSet.carousel` |
| `ui/src/components/btn-toggle/QBtnToggle.js` | `toggleColor` 默认 `primary`、glossy 传给 `QBtnGroup` |
| `ui/src/css/core/helpers.sass` | `.glossy` 渐变精确值、`.rounded-borders` |
| `ui/src/css/variables.sass` | `$primary #1976D2`、`$yellow #ffeb3b`、`$generic-border-radius 4px`、`$button-font-size 14px`、`$carousel-arrow-icon-font-size 28px` |
| `ui/src/components/btn/QBtn.sass` | 按钮 padding / round / flat 形态 |

覆盖 Usage 中 **3 个代表性示例**：Basic、Custom navigation（明确「包括背景色」）、Media content / ImageSlides。
其余小节（Transitions / Vertical / Control type / Navigation position / Auto padding / Infinite and autoplay /
Controls / With QScrollArea / Fullscreen / Accessibility 键盘导航）**未复刻**，如实登记。

## 2. 精确一致项（逐值对齐 + 像素采样实证）

| 项 | Quasar 值 | 演示值 | 截图采样（`output/carousel_usage_demo.png`, 490×1500） |
| :--- | :--- | :--- | :--- |
| 主色 `$primary` / `bg-primary` | `#1976D2` | `#1976D2` | 蓝卡 (30,650) = **#1976D2**、(400,700) = **#1976D2** |
| 黄色 `color="yellow"` | `#ffeb3b` | `#ffeb3b` | 预着色 `assets/yellow/home.svg` |
| `.q-carousel` 默认高度 | `400px` | Basic / Media 均 400 | 白卡与图片卡各 400px |
| Custom navigation 高度 | `height="300px"` | 300 | 蓝卡 y 638–938 |
| 页面/卡片底色 | `#fff`（carousel）/ 文档站浅灰 | `#FFFFFF` / `#F5F5F5` | 白卡 (30,200) = **#FFFFFF**；页底 (5,900) = **#F5F5F5** |
| `text-white` | `#fff` | `#FFFFFF` | 白图标/白字/白箭头 |
| `.glossy` 渐变 | `linear-gradient(to bottom, rgba(#fff,.3), rgba(#fff,0) 50%, rgba(#000,.12) 51%, rgba(#000,.04))` | 4 段 `GradientStop` 0 / .5 / .51 / 1 | 选中按钮 x=160 纵向：y555 **#5599DE** → y570 **#1B77D2** → y573 **#1669BA** → y585 **#1870C6**，四段全命中 |
| 图标尺寸 / 颜色 | `size="56px"` `color="primary"` | 56px + 蓝/白预着色 SVG | `assets/blue|white/*.svg` |
| 箭头图标 / 尺寸 / 颜色 | `chevron_left/right`、28px、`control-color=white` `flat` | 28px 白色官方 SVG + 透明圆按钮，左右 16px | `assets/white/chevron_{left,right}.svg` |
| 导航点 | `lens`、inactive opacity .7、`.q-btn margin 6px 4px` | 10px 白圆点 opacity .7 / active 黄色 home 24px | 蓝卡底部 y≈900 |
| `.q-pa-md` / `.q-mt-md` / `.rounded-borders` / 正文 | 16 / 16 / 4 / 14px | 16 / 16 / 4 / 14px | — |
| lorem 文案 | Basic 长版、CustomNav 短版 | 逐字复制 | — |
| 4 张示例图 | `cdn.quasar.dev/img/{mountains,parallax1,parallax2,quasar}.jpg` | 官方图片**本地化** | `assets/*.jpg` |
| `q-btn-toggle glossy` | 连体 4 按钮、`toggleColor=primary` | 4 个方形连体 + glossy 叠层，选中主色白字、未选中浅灰深字 | y 553–588 |

**修复实录**：标题首字母 `Q` 在 offscreen + 微软雅黑下落 `.notdef` 方框，标题改 `Arial`（中文由 Qt 字体回退）后正常。

## 3. 平台等价替代项（不虚报一模一样）

| Quasar | 本演示 | 差异 |
| :--- | :--- | :--- |
| `transition-prev/next="scale"` / 默认 `fade` | `NovaCarousel` 单一滑动过渡 `transitionDuration: 300` | 无 CSS 转场名与 scale 缩放 |
| `control-type="flat"` 白色 chevron / `lens` 导航 | 演示页按官方 CSS 复刻 flat 白色箭头与圆点；Media 例的导航点仍用组件库 `navigation: true` | 组件库内置箭头是 `NovaBtn filled` 圆钮，与 Quasar flat 不同，故演示层复刻；核心滑动、`modelValue`/`goTo`/`infinite` 仍由 `NovaCarousel` 承载 |
| `.q-carousel__slide` padding（CustomNav `padding` prop） | Column `width: parent.width - 120`（左右各 60） | 近似官方 60px 内边距 |
| 文档站示例容器描边 / 页底灰 | 1px `#E0E0E0` / `#F5F5F5` | 文档站容器样式近似 |
| 图标字形版本 | Google Material Symbols Outlined 官方 24px SVG | 与 Quasar 文档 Material Icons 字体同源，字形版本可能略差 |
| 键盘 `tablist` / `tab` 无障碍导航 | 未复刻 | 属 Usage 其他小节 |

## 4. 交互验证排查（如实登记，不虚报通过）

曾尝试两种交互取证，**均未作为完现度证据**：

- **合成鼠标事件**（`app.sendEvent` + `QMouseEvent`）：offscreen 下坐标映射不稳定，
  扫描 x=164/191/218/245/272/299/326 得到的 `basicIndex` 与按钮序号不对应；
- **组件 API 切换链自检**（`basic.goTo(2)` / `primary.next()` / `media.next()`）：最小探针显示
  `goTo(2)` 会连续 emit `updateModelValue` 的 `n=2` 与 `n=3`，最终 `currentIndex=3`
  （疑似 offscreen 下 Qt 焦点/键盘或 DragHandler 事件触发 `Keys.onEndPressed` → 跳末页），
  属取证环境行为，**未改库源码、未重复验证、未把它写成「交互通过」**。

因此完现度以 **像素级色值采样 + QML 运行时错误 0 条 + 逐例视觉复核** 为准；
初始态截图（`--height 1500`）三例全部正确渲染。两种不可靠的自检入口已从 `main.py`/`main.qml` 移除。

## 5. 运行与证据

```bash
# conda pyside6_nova
python examples/controls/carousel_usage_demo/main.py                     # 交互窗口
python examples/controls/carousel_usage_demo/main.py --height 1500       # 一屏看全三例
python examples/controls/carousel_usage_demo/main.py --shot output/carousel_usage_demo.png --height 1500
```

- `output/carousel_usage_demo.png`：490×1500，Basic / Custom navigation / Media content 三例同屏；
- 复验 `RC=0`、`QML 运行时错误 0 条`；像素采样见 §2。

## 6. 边界

- 本演示**不改 `pyside-nova` 库源码**；与 HarmonyOS/Nova-ArkUI 的 `CarouselDemo.ets` 为跨端对照（同法源、同资源、同色值）。
- 零发布 / 零注册 / 零 commit·push / 零收款；主仓冻结面与 V1.3.0 方案零改动；Gate 1 + R4「不上架」不变。
