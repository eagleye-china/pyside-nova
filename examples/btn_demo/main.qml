// examples/btn_demo/main.qml
// NovaBtn · Usage 页：1:1 对标 Quasar QBtn Usage 的 16 节（Standard → Controlling the button for form submission）。
// 页根是 Item（由 examples/gallery/usage_host.qml 的 Loader 装载），不是独立窗口；
// 三象色板由宿主经 pal 注入；卡片数 / sections 由 verify_usage_gallery.py 与 Usage 缓存硬比对。
// 如实口径：T38 / T47 的 CAPABILITY 与 INTEGRATION 位是「可配置可观测」状态镜像，不是视觉复刻，
// Qt Quick 侧无原生 Vue Router / form，均由宿主接线并标注，不虚报 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaBtn"
    readonly property var sections: [
        "Standard", "Custom colors", "With icon", "Round", "Square",
        "Custom content", "Design", "Alignment", "Size", "Padding",
        "Progress related", "Custom ripple", "Connecting to Vue Router",
        "Other options", "Disable", "Controlling the button for form submission"
    ]
    // 离屏门禁取证：卡片引用数组与节清单一一对应
    property var cards: []
    property int clicks: 0
    property string route: "home"
    property string form: "(未提交)"
    property real progress: 0.35
    Component.onCompleted:
        page.cards = [c1, c2, c3, c4, c5, c6, c7, c8,
                      c9, c10, c11, c12, c13, c14, c15, c16]

    function hit() { page.clicks++ }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors.fill: parent
        contentWidth: col.width
        contentHeight: col.height + 32
        clip: true
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: col
            x: 16
            y: 16
            width: flick.width - 32
            spacing: 14

            // 01 Standard ────────────────────────────────────
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Standard · 标准形态"
                note: "Quasar `QBtn` 默认态 → `NovaBtn` 的 `variant`：filled / outlined / flat 三型，另附 `glossy` 能力位（T47 additive，状态镜像可观测、非视觉复刻）。"
                status: "交互计数：" + page.clicks + " · 三型均由 `variant` 真实驱动底色与描边"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { text: "Filled"; onClicked: page.hit() }
                    NovaBtn { text: "Outlined"; variant: "outlined"; onClicked: page.hit() }
                    NovaBtn { text: "Flat"; variant: "flat"; onClicked: page.hit() }
                    NovaBtn { text: "Glossy 能力位"; glossy: true; onClicked: page.hit() }
                }
            }

            // 02 Custom colors ────────────────────────────────
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Custom colors · 自定义颜色"
                note: "Quasar `color` / `text-color` → 本库 `tint`（QML 中 color 与基类属性冲突故命名 tint）；六色全部取自宿主三象应用色板，随主题档真实变化。"
                status: "tint 经 `NovaA11y.aaText` / `NovaTheme.fillTint` 压到 4.5:1，换档后自动重算"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    Repeater {
                        model: [
                            { label: "primary", c: page.pal ? page.pal.primary : NovaTheme.primary },
                            { label: "secondary", c: page.pal ? page.pal.secondary : NovaTheme.secondary },
                            { label: "positive", c: page.pal ? page.pal.positive : "#22C55E" },
                            { label: "negative", c: page.pal ? page.pal.negative : "#EF4444" },
                            { label: "warning", c: page.pal ? page.pal.warning : "#F59E0B" },
                            { label: "accent", c: page.pal ? page.pal.accent : "#FF7043" }
                        ]
                        delegate: NovaBtn {
                            id: colorBtn
                            required property var modelData
                            text: colorBtn.modelData.label
                            tint: colorBtn.modelData.c
                            onClicked: page.hit()
                        }
                    }
                }
            }

            // 03 With icon ────────────────────────────────────
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · With icon · 图标"
                note: "Quasar `icon` / `icon-right` → 本库同名 `icon` / `iconRight`。`icon` 含 `:` 或 `/` 或 `.svg` 时走 `NovaIcon` 引用通道（须宿主注入 `novaIconLocalRoot` 指向 icons/mdi，否则回落 CDN），否则按字形/emoji 直出；本页为离线自足只用字形通道，如实标注、零外部资源。"
                status: "左图标 / 右图标 / 双侧 / 字形四种通道均可点击"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { icon: "⌂"; text: "字形图标"; onClicked: page.hit() }
                    NovaBtn { text: "右图标"; iconRight: "→"; onClicked: page.hit() }
                    NovaBtn { icon: "★"; text: "双侧"; iconRight: "›"; onClicked: page.hit() }
                    NovaBtn { icon: "☰"; a11yLabel: "菜单"; onClicked: page.hit() }
                }
            }

            // 04 Round ────────────────────────────────────────
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Round · 圆形"
                note: "Quasar `round` → 本库 `round`：`radius = _h / 2`、横向内边距归零，配合 `fab` / `fabMini` 能力位（T47 状态镜像）。"
                status: "round 真驱动半径；fab / fabMini 为可配置可观测能力位，非视觉复刻"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { icon: "+"; round: true; a11yLabel: "新增"; onClicked: page.hit() }
                    NovaBtn { text: "Round"; round: true; variant: "outlined"; onClicked: page.hit() }
                    NovaBtn { icon: "✦"; round: true; fab: true; tint: page.pal ? page.pal.secondary : NovaTheme.secondary; a11yLabel: "悬浮动作"; onClicked: page.hit() }
                    NovaBtn { icon: "✦"; round: true; fabMini: true; a11yLabel: "小悬浮动作"; onClicked: page.hit() }
                }
            }

            // 05 Square ───────────────────────────────────────
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Square · 方形"
                note: "Quasar `square` → 本库 T38 `square` CAPABILITY 位（由 `t38CapsNovaBtn` 状态镜像真实读取、可配置可观测）；Qt Quick 侧方形由 `round: false` + `radius: NovaTheme.radiusM` 决定，如实标注、不虚报独立方形 prop。"
                status: "square 镜像：" + c5.squareMirror
                readonly property string squareMirror: JSON.stringify(squareBtn.t38CapsNovaBtn)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { text: "圆角（默认）"; onClicked: page.hit() }
                    NovaBtn {
                        id: squareBtn
                        icon: "▣"; square: true; variant: "outlined"
                        a11yLabel: "方形能力位"
                        onClicked: page.hit()
                    }
                }
            }

            // 06 Custom content ───────────────────────────────
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Custom content · 自定义内容"
                note: "Quasar 默认槽 → 本库 `default property alias content`：任意子项挂到按钮覆盖层，`NovaBadge` 角标不受 `clip` 裁切（仅波纹进行中裁剪）。"
                status: "默认槽 2 例：角标 + 双行文本，均真实挂载到按钮内"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingL
                    NovaBtn {
                        text: "收件箱"
                        onClicked: page.hit()
                        NovaBadge { text: "4"; floating: true; tint: "#EF4444" }
                    }
                    NovaBtn {
                        onClicked: page.hit()
                        Column {
                            anchors.centerIn: parent
                            Text {
                                text: "自定义内容"
                                color: NovaTheme.textOnPrimary
                                font.family: NovaTheme.fontFamily
                                font.pixelSize: NovaTheme.fontS
                            }
                            Text {
                                text: "default slot"
                                color: NovaTheme.textOnPrimary
                                font.family: NovaTheme.fontFamily
                                font.pixelSize: NovaTheme.fontXS
                            }
                        }
                    }
                }
            }

            // 07 Design ───────────────────────────────────────
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Design · 设计形态"
                note: "Quasar `glossy` / `stack` / `no-wrap` 等 → 本库 T47 additive 能力位：`glossy` / `stack` / `noWrap` 均由 `t47CapsNovaBtn` 状态镜像真实读取（可配置可观测）；真实视觉形态仍由 `variant` + `tint` + `round` 驱动，如实标注。"
                status: "t47 镜像：" + JSON.stringify(designBtn.t47CapsNovaBtn)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn {
                        id: designBtn
                        text: "Design · 能力位齐全"
                        glossy: true
                        stack: true
                        noWrap: true
                        onClicked: page.hit()
                    }
                    NovaBtn { text: "Push 风格"; variant: "outlined"; tint: page.pal ? page.pal.accent : "#FF7043"; onClicked: page.hit() }
                    NovaBtn { text: "扁平强调"; variant: "flat"; tint: page.pal ? page.pal.positive : "#22C55E"; onClicked: page.hit() }
                }
            }

            // 08 Alignment ────────────────────────────────────
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Alignment · 对齐"
                note: "Quasar `align` → 本库 T38 `halign` CAPABILITY 位（状态镜像可观测）；Qt Quick 无内容对齐 prop，实际对齐由宿主容器 anchors 决定，此处用三个等宽容器演示左 / 中 / 右（如实标注，不虚报复刻）。"
                status: "halign 镜像：" + JSON.stringify(alignCapBtn.t38CapsNovaBtn)
                Column {
                    width: parent.width
                    spacing: 6
                    // 页级能力位承载者：Repeater delegate 内 id 属私有 context（坑位 117），
                    // 外部状态行不可引用，故在此显式放一个可观测的 halign 位。
                    NovaBtn {
                        id: alignCapBtn
                        text: "halign 能力位"
                        halign: true
                        variant: "flat"
                        size: "sm"
                        visible: false
                        onClicked: page.hit()
                    }
                    Repeater {
                        model: [
                            { a: "left", t: "左对齐" },
                            { a: "center", t: "居中" },
                            { a: "right", t: "右对齐" }
                        ]
                        delegate: Rectangle {
                            id: alignBox
                            required property var modelData
                            width: parent.width
                            height: 44
                            radius: NovaTheme.radiusS
                            color: page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt
                            border.width: 1
                            border.color: page.pal ? page.pal.outline : NovaTheme.outline
                            NovaBtn {
                                id: alignBtn
                                text: alignBox.modelData.t
                                halign: true
                                variant: "flat"
                                size: "sm"
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.left: alignBox.modelData.a === "left" ? parent.left : undefined
                                anchors.horizontalCenter: alignBox.modelData.a === "center" ? parent.horizontalCenter : undefined
                                anchors.right: alignBox.modelData.a === "right" ? parent.right : undefined
                                anchors.margins: 6
                                onClicked: page.hit()
                            }
                        }
                    }
                }
            }

            // 09 Size ─────────────────────────────────────────
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Size · 尺寸"
                note: "Quasar `size` / `dense` → 本库 `size`（sm / md / lg，真驱动 `_h` 与 `_fs`）与 `dense`（高度 30）；另附 `fabMini` 能力位。"
                status: "高度：sm 28 / dense 30 / md 38 / lg 46，均来自 `_h` 真实计算"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { text: "sm"; size: "sm"; onClicked: page.hit() }
                    NovaBtn { text: "dense"; dense: true; onClicked: page.hit() }
                    NovaBtn { text: "md"; onClicked: page.hit() }
                    NovaBtn { text: "lg"; size: "lg"; onClicked: page.hit() }
                    NovaBtn { icon: "★"; round: true; fabMini: true; a11yLabel: "小尺寸悬浮"; onClicked: page.hit() }
                }
            }

            // 10 Padding ──────────────────────────────────────
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Padding · 内边距"
                note: "Quasar `padding` → 本库 T38 `margin` CAPABILITY 位（int，状态镜像可观测）；真实横向内边距由 `_padX` 按 `size` / `round` 计算，Qt Quick 侧亦可用宿主 `margin` 接线，如实标注。"
                status: "margin 镜像：" + JSON.stringify(padBtn.t38CapsNovaBtn)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { id: padBtn; text: "margin: 8"; margin: 8; onClicked: page.hit() }
                    NovaBtn { text: "margin: 0"; margin: 0; variant: "outlined"; onClicked: page.hit() }
                    NovaBtn { text: "size lg 的 _padX=20"; size: "lg"; variant: "flat"; onClicked: page.hit() }
                }
            }

            // 11 Progress related ─────────────────────────────
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Progress related · 进度相关"
                note: "Quasar `loading` / `percentage` / `dark-percentage` → 本库 `loading`（真驱动旋转指示器并禁用点击）、`percentage` / `darkPercentage`（T47 状态镜像，可观测）；`progress` 由宿主状态驱动示意。"
                status: "loading 两态 + percentage/darkPercentage 镜像：" + JSON.stringify(progBtn.t47CapsNovaBtn)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { text: "加载中"; loading: true }
                    NovaBtn {
                        id: progBtn
                        text: "进度 " + Math.round(page.progress * 100) + "%"
                        percentage: page.progress
                        darkPercentage: page.progress
                        onClicked: { page.progress = page.progress >= 0.9 ? 0.1 : page.progress + 0.2; page.hit() }
                    }
                    NovaBtn { text: "loading + 扁平"; loading: true; variant: "flat" }
                }
            }

            // 12 Custom ripple ────────────────────────────────
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · Custom ripple · 自定义水波纹"
                note: "Quasar `ripple` → 本库 `ripple` T47 additive 能力位（状态镜像可观测）；真实按压水波纹是内建的 `waves` 圆（480ms OutQuad），填充态白波 / 非填充态 tint 波，非独立配置 prop（如实标注）。"
                status: "ripple 镜像：" + JSON.stringify(rippleBtn.t47CapsNovaBtn) + " · 点按任意按钮可看内建水波"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { id: rippleBtn; text: "ripple: true"; ripple: true; onClicked: page.hit() }
                    NovaBtn { text: "ripple: false"; ripple: false; variant: "outlined"; onClicked: page.hit() }
                    NovaBtn { text: "填充态白波"; onClicked: page.hit() }
                }
            }

            // 13 Connecting to Vue Router ─────────────────────
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · Connecting to Vue Router · 路由接线"
                note: "Quasar 用 `<router-link>` / `to`；Qt Quick 无 Vue Router，属 INTEGRATION：由宿主受控状态 `route` 接线，点击 `NovaBtn` 只发 `clicked()`、宿主写回状态（如实标注，不虚报复刻）。"
                status: "当前 route：" + page.route
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    Repeater {
                        model: ["home", "docs", "about"]
                        delegate: NovaBtn {
                            id: routeBtn
                            required property string modelData
                            text: "/" + routeBtn.modelData
                            variant: page.route === routeBtn.modelData ? "filled" : "flat"
                            size: "sm"
                            onClicked: { page.route = routeBtn.modelData; page.hit() }
                        }
                    }
                }
            }

            // 14 Other options ────────────────────────────────
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · Other options · 其它选项"
                note: "Quasar `fab` / `fab-mini` / `no-wrap` / `stack` / `glossy` → 本库 T47 additive 五个能力位，均由 `t47CapsNovaBtn` 状态镜像真实读取（可配置可观测，非视觉复刻）。"
                status: "五镜像：" + JSON.stringify(otherBtn.t47CapsNovaBtn)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn {
                        id: otherBtn
                        text: "全能力位"
                        fab: true; fabMini: true; noWrap: true; stack: true; glossy: true
                        onClicked: page.hit()
                    }
                    NovaBtn { text: "仅 keyboard"; a11yLabel: "键盘可触发"; onClicked: page.hit() }
                }
            }

            // 15 Disable ──────────────────────────────────────
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · Disable · 禁用"
                note: "Quasar `disable` → 本库 `disable`：真实映射 `Item.enabled`、`opacity: 0.45`、关闭键盘触发与 `_emitClick()`；`loading` 同时禁用点击。"
                status: "禁用两态 + loading 禁用；禁用按钮点击不增加交互计数（当前 " + page.clicks + "）"
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn { text: "禁用填充"; disable: true }
                    NovaBtn { text: "禁用描边"; disable: true; variant: "outlined" }
                    NovaBtn { text: "只读（loading）"; loading: true }
                    NovaBtn { text: "可用对照"; onClicked: page.hit() }
                }
            }

            // 16 Controlling the button for form submission ───
            DemoCard {
                id: c16
                pal: page.pal
                title: "16 · Controlling the button for form submission · 表单提交"
                note: "Quasar `type=submit` / `form` 组合示例属 INTEGRATION：本库 T38 `controllingButtonForm` 位登记该能力（状态镜像可观测），Qt Quick 无原生 form，由宿主序列化出提交串示意（如实标注）。"
                status: "formData：" + page.form + " · 镜像：" + JSON.stringify(formBtn.t38CapsNovaBtn)
                Flow {
                    width: parent.width
                    spacing: NovaTheme.spacingM
                    NovaBtn {
                        id: formBtn
                        text: "Submit"
                        controllingButtonForm: true
                        onClicked: { page.form = "submit=1 & route=" + page.route; page.hit() }
                    }
                    NovaBtn { text: "Reset"; variant: "flat"; onClicked: { page.form = "(未提交)"; page.hit() } }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
