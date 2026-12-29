// examples/controls/toggle_demo/main.qml
// NovaToggle · Quasar QToggle Usage 14 节「逐节真交互」标杆页（T101 手写，非生成物）。
// 规格（对齐 img_demo / rating_demo / card_demo）：每节 = 真实 NovaToggle 实例 + 可操作控件
//   + 可见状态反馈 + signal 接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证。
// 事实源：upstream/cache/usage-2.35.5/QToggle.json（14 节 / 14 例），section 标题逐字对齐。
// 本页由 T96 window 深度页转 page 标杆结构：14 节交互原文逐字保留，剥离自带顶栏/导航/底栏，
//   主题改由 usage_host 宿主导（本地 appPal.mode 绑定宿主注入 page.pal.mode，逐值同源）。
// 如实标注：Qt Quick 无原生 form / FormData（objectName 对标 name、宿主序列化 formData 示意）、
//   NovaToggle 未开放组件级 dark / size 档位（局部深色容器 + keepColor / scale 近似），不虚报 1:1。
// qmllint disable unqualified missing-property
pragma ComponentBehavior: Bound
import QtQuick
import Nova.Services
import Nova.Controls

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaToggle"
    readonly property var sections: [
        "Basic", "With labels", "Keeping color", "With icons",
        "Custom model values", "Indeterminate state", "Toggle order", "Array model",
        "Dark design", "Disable", "Sizes", "With QOptionGroup", "With QItem",
        "Native form submit"
    ]
    property var cards: []
    Component.onCompleted: page.cards = [card1, card2, card3, card4, card5, card6, card7,
                                         card8, card9, card10, card11, card12, card13, card14]

    QtObject {
        id: ico
        readonly property string check:
            "M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z|0 0 24 24"
        readonly property string close:
            "M19 6.41L17.59 5 12 10.59 6.41 5 5 6.41 10.59 12 5 17.59 6.41 19 12 13.41 17.59 19 19 17.59 13.41 12z|0 0 24 24"
        readonly property string help:
            "M11 18h2v-2h-2v2zm1-16C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm0-14c-2.21 0-4 1.79-4 4h2c0-1.1.9-2 2-2s2 .9 2 2c0 2-3 1.75-3 5h2c0-2.25 3-2.5 3-5 0-2.21-1.79-4-4-4z|0 0 24 24"
        readonly property string star:
            "M12 17.27L18.18 21l-1.64-7.03L22 9.24l-7.19-.61L12 2 9.19 8.63 2 9.24l5.46 4.73L5.82 21z|0 0 24 24"
    }

    QtObject {
        id: st
        property var vals: ({
            b1: true, b2: true, b3: false, b4: true, b5: false, b6: true,
            l1: true, l2: false, l3: true, l4: false,
            l5: true, l6: false, l7: true, l8: false,
            k1: true, k2: false, k3: true, k4: false,
            i1: true, i2: false, i3: true, i4: false,
            c1: true, c2: "Disagree", c3: 0, c4: false,
            d1: "maybe", d2: "maybe",
            o1: "indet", o2: "indet", o3: "indet", o4: "indet",
            dk1: true, dk2: false, dk3: true,
            ds1: false, ds2: true, ds3: true,
            it1: true, it2: false, it3: true, it4: false, it5: true,
            fmMusic: true, fmLights: false
        })
        property var arr: ["yellow", "red"]
        property var sz: ["lg"]
        property var og: ["battery", "picture"]
        property var genre: ["rock"]
        property string formData: "(未提交)"
        property int clicks: 0
        // 三象主题档（NovaSegmented 受控值）：左亮 / 中深空 / 右暗，顺序即语义。
        property string themeMode: "light"
        readonly property var themeOptions: [
            { label: "亮色", value: "light" },
            { label: "深空", value: "deepspace" },
            { label: "暗色", value: "dark" }
        ]
        // NovaTheme 只有明/暗二态：亮→false，深空/暗→true。
        // 深空档在 NovaTheme 无独立令牌（其色板归 nova-forge AppTheme），
        // 此处仅演示三象分段选择器的受控切换，不虚报独立深空配色。
        function applyTheme(code) {
            themeMode = code
            appPal.mode = code
            // 库组件（NovaToggle 默认 tint / NovaSegmented 选中色）走 NovaTheme：
            // 品牌色经 setBrand 同步，暗态经 setDark 同步——两侧同色相。
            NovaTheme.setDark(code !== "light")
            NovaTheme.setBrand(appPal.primary)
        }

        function setVal(key, v) {
            const o = {}
            for (let k in vals)
                o[k] = vals[k]
            o[key] = v
            vals = o
            clicks++
        }

        function fmt(v) {
            if (v === null) return "null"
            if (v === undefined) return "undefined"
            if (Array.isArray(v)) {
                let s = "[ "
                for (let i = 0; i < v.length; i++) {
                    if (i) s += ", "
                    s += (typeof v[i] === "string") ? ("\"" + v[i] + "\"") : String(v[i])
                }
                return s + " ]"
            }
            if (typeof v === "string") return "\"" + v + "\""
            return String(v)
        }

        function resetIndet() { setVal("d1", "maybe"); setVal("d2", "maybe") }
        function resetOrder() {
            const o = {}
            for (let k in vals)
                o[k] = vals[k]
            o.o1 = "indet"; o.o2 = "indet"; o.o3 = "indet"; o.o4 = "indet"
            vals = o
        }
        function submit() {
            formData = "music=" + vals.fmMusic + " & lights=" + vals.fmLights
                     + " & genre=" + fmt(genre)
            clicks++
        }
    }

    // 宿主注入 pal 经 Binding 同步进本地色板（避开 boards.page 键名 id-shadow）：
    // 宿主 DemoPalette 与本页 appPal 逐值同源，三象主题由宿主导、此色板随动。
    Binding { target: appPal; property: "mode"; value: (pal !== null && pal !== undefined) ? pal.mode : "light" }

    QtObject {
        id: appPal
        property string mode: "light"

        readonly property var boards: ({
            light: {
                page: "#F2F4F7", surface: "#FFFFFF", surfaceAlt: "#F7F8FA",
                outline: "#E3E5EB", textColor: "#1F2128", textMuted: "#6E7380",
                primary: "#5B6EF5", secondary: "#26A69A", accent: "#FF7043",
                positive: "#22C55E", negative: "#EF4444", warning: "#F59E0B", info: "#38BDF8",
                outlineStrong: "#C7CBD6", primaryText: "#5B6EF5", accentText: "#FF7043"
            },
            deepspace: {
                page: "#070B18", surface: "#111932", surfaceAlt: "#16204A",
                outline: "#23305E", textColor: "#E6ECFF", textMuted: "#93A4D4",
                primary: "#38E8FF", secondary: "#00B4D8", accent: "#FFC145",
                positive: "#3EE6A8", negative: "#FF5F7A", warning: "#FFC145", info: "#38E8FF",
                outlineStrong: "#3C5090", primaryText: "#38E8FF", accentText: "#FFC145"
            },
            dark: {
                page: "#121216", surface: "#1C1C21", surfaceAlt: "#25252C",
                outline: "#38383F", textColor: "#E9EAEF", textMuted: "#9DA0AB",
                primary: "#5B6EF5", secondary: "#26A69A", accent: "#FF7043",
                positive: "#22C55E", negative: "#EF4444", warning: "#F59E0B", info: "#38BDF8",
                outlineStrong: "#56565E", primaryText: "#8FA0FF", accentText: "#FF9B7A"
            }
        })
        readonly property var cur: boards[mode] !== undefined ? boards[mode] : boards.light

        readonly property color page: cur.page
        readonly property color surface: cur.surface
        readonly property color surfaceAlt: cur.surfaceAlt
        readonly property color outline: cur.outline
        readonly property color textColor: cur.textColor
        readonly property color textMuted: cur.textMuted
        readonly property color primary: cur.primary
        readonly property color secondary: cur.secondary
        readonly property color accent: cur.accent
        readonly property color positive: cur.positive
        readonly property color negative: cur.negative
        readonly property color warning: cur.warning
        readonly property color info: cur.info
        readonly property color outlineStrong: cur.outlineStrong
        readonly property color primaryText: cur.primaryText
        readonly property color accentText: cur.accentText
    }


    // ── 真实交互函数：顶部「逐节演练」按钮与门禁 exercise 走同一条路径（不虚报）──
    function d01() { st.setVal("b1", !st.vals.b1) }
    function d02() { st.setVal("l1", !st.vals.l1) }
    function d03() { st.setVal("k1", !st.vals.k1) }
    function d04() { st.setVal("i1", !st.vals.i1) }
    function d05() { st.setVal("c2", st.vals.c2 === "Agreed" ? "Disagree" : "Agreed") }
    function d06() { st.setVal("d1", st.vals.d1 === "maybe" ? true : "maybe") }
    function d07() { st.setVal("o1", st.vals.o1 === "indet" ? true : "indet") }
    function d08() { st.arr = (st.arr.indexOf("blue") >= 0) ? ["yellow", "red"] : ["blue", "yellow", "red"] }
    function d09() { st.setVal("dk1", !st.vals.dk1) }
    function d10() { st.setVal("ds3", !st.vals.ds3) }  // disable 节：演练走模型回写（toggle 本身不可点，如实标注）
    function d11() { st.sz = (st.sz.indexOf("lg") >= 0) ? ["sm"] : ["lg"] }
    function d12() { st.og = (st.og.indexOf("battery") >= 0) ? ["friend"] : ["battery", "picture"] }
    function d13() { st.setVal("it1", !st.vals.it1) }
    function d14() { st.setVal("fmMusic", !st.vals.fmMusic); st.submit() }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──────
    function snapshot(idx) {
        switch (idx) {
        case 1: return "b=" + [st.vals.b1,st.vals.b2,st.vals.b3,st.vals.b4,st.vals.b5,st.vals.b6].join(",")
        case 2: return "l=" + [st.vals.l1,st.vals.l2,st.vals.l3,st.vals.l4,st.vals.l5,st.vals.l6,st.vals.l7,st.vals.l8].join(",")
        case 3: return "k=" + [st.vals.k1,st.vals.k2,st.vals.k3,st.vals.k4].join(",")
        case 4: return "i=" + [st.vals.i1,st.vals.i2,st.vals.i3,st.vals.i4].join(",")
        case 5: return "c=" + st.fmt(st.vals.c1) + "," + st.fmt(st.vals.c2) + "," + st.fmt(st.vals.c3) + "," + st.fmt(st.vals.c4)
        case 6: return "d=" + st.fmt(st.vals.d1) + "," + st.fmt(st.vals.d2)
        case 7: return "o=" + [st.vals.o1,st.vals.o2,st.vals.o3,st.vals.o4].join(",")
        case 8: return "arr=" + st.fmt(st.arr)
        case 9: return "dk=" + [st.vals.dk1,st.vals.dk2,st.vals.dk3].join(",")
        case 10: return "ds=" + [st.vals.ds1,st.vals.ds2,st.vals.ds3].join(",")
        case 11: return "sz=" + st.fmt(st.sz)
        case 12: return "og=" + st.fmt(st.og)
        case 13: return "it=" + [st.vals.it1,st.vals.it2,st.vals.it3,st.vals.it4,st.vals.it5].join(",")
        case 14: return "fm=" + st.vals.fmMusic + "," + st.vals.fmLights + ";" + st.formData
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.d01(); break
        case 2: page.d02(); break
        case 3: page.d03(); break
        case 4: page.d04(); break
        case 5: page.d05(); break
        case 6: page.d06(); break
        case 7: page.d07(); break
        case 8: page.d08(); break
        case 9: page.d09(); break
        case 10: page.d10(); break
        case 11: page.d11(); break
        case 12: page.d12(); break
        case 13: page.d13(); break
        case 14: page.d14(); break
        }
    }

    // ── 逐节演练条：每个按钮与门禁 exercise 走同一页函数（不虚报）──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        Flickable {
            id: barFlick
            anchors.fill: parent
            anchors.margins: 6
            contentWidth: Math.max(barFlick.width, barRow.implicitWidth)
            contentHeight: barRow.implicitHeight
            clip: true
            NovaRow {
                id: barRow
                width: barFlick.width
                spacing: NovaTheme.spacingS
                Repeater {
                    model: 14
                    delegate: NovaBtn {
                        required property int index
                        text: "演练 " + (index + 1)
                        variant: "flat"
                        size: "sm"
                        dense: true
                        tint: (page.pal ? page.pal.primary : NovaTheme.primary)
                        onClicked: page.exercise(index + 1)
                    }
                }
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors {
            left: parent.left; right: parent.right
            top: parent.top; topMargin: 52
            bottom: parent.bottom
        }
        contentWidth: cardsCol.width
        contentHeight: cardsCol.height + 32
        clip: true
        flickableDirection: Flickable.VerticalFlick

        Column {
            id: cardsCol
            x: 16
            y: 8
            width: flick.width - 32
            spacing: 14

                        // ① Basic ─────────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card1
                            title: "01 · Basic · 基础"
                            note: "Use the `color` prop to control the toggle's color. —— NovaToggle 用 `tint` 对标 `color`，下列 6 色全部取自 NovaTheme 令牌。"
                            status: "示例值：b1=" + st.fmt(st.vals.b1) + " · b2=" + st.fmt(st.vals.b2) + " · b3=" + st.fmt(st.vals.b3)
                            NovaRow {
                                id: basicGrid
                                width: parent.width
                                height: basicGrid.implicitHeight
                                spacing: 0
                                Repeater {
                                    model: [
                                        { k: "b1", label: "primary", c: appPal.primary },
                                        { k: "b2", label: "secondary", c: appPal.secondary },
                                        { k: "b3", label: "positive", c: appPal.positive },
                                        { k: "b4", label: "negative", c: appPal.negative },
                                        { k: "b5", label: "warning", c: appPal.warning },
                                        { k: "b6", label: "accent", c: appPal.accent }
                                    ]
                                    delegate: NovaCol {
                                        id: basicCol
                                        required property var modelData
                                        cols: 2
                                        gutter: NovaTheme.spacingS
                                        NovaToggle {
                                            width: parent.width
                                            label: basicCol.modelData.label
                                            tint: basicCol.modelData.c
                                            modelValue: st.vals[basicCol.modelData.k]
                                            onValueChanged: function(v) { st.setVal(basicCol.modelData.k, v) }
                                        }
                                    }
                                }
                            }
                        }

                        // ② With labels ────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card2
                            title: "02 · With labels · 带标签"
                            note: "Quasar `label` / `left-label` → 本库 `label` / `leftLabel`。上排 4 个 On Right、下排 4 个 On Left，颜色各异。"
                            status: "右标签 l1=" + st.fmt(st.vals.l1) + " · 左标签 l5=" + st.fmt(st.vals.l5) + "（leftLabel=false 在右 / true 在左）"
                            Column {
                                width: parent.width
                                spacing: 8
                                Text {
                                    text: "On Right × 4"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                NovaRow {
                                    id: rightGrid
                                    width: parent.width
                                    height: rightGrid.implicitHeight
                                    spacing: 0
                                    Repeater {
                                        model: [
                                            { k: "l1", c: appPal.primary },
                                            { k: "l2", c: appPal.secondary },
                                            { k: "l3", c: appPal.positive },
                                            { k: "l4", c: appPal.accent }
                                        ]
                                        delegate: NovaCol {
                                            id: rightCol
                                            required property var modelData
                                            cols: 3
                                            gutter: NovaTheme.spacingS
                                            NovaToggle {
                                                width: parent.width
                                                label: "On Right"
                                                tint: rightCol.modelData.c
                                                modelValue: st.vals[rightCol.modelData.k]
                                                onValueChanged: function(v) { st.setVal(rightCol.modelData.k, v) }
                                            }
                                        }
                                    }
                                }
                                Text {
                                    text: "On Left × 4（leftLabel: true）"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                NovaRow {
                                    id: leftGrid
                                    width: parent.width
                                    height: leftGrid.implicitHeight
                                    spacing: 0
                                    Repeater {
                                        model: [
                                            { k: "l5", c: appPal.primary },
                                            { k: "l6", c: appPal.secondary },
                                            { k: "l7", c: appPal.positive },
                                            { k: "l8", c: appPal.accent }
                                        ]
                                        delegate: NovaCol {
                                            id: leftCol
                                            required property var modelData
                                            cols: 3
                                            gutter: NovaTheme.spacingS
                                            NovaToggle {
                                                width: parent.width
                                                label: "On Left"
                                                leftLabel: true
                                                tint: leftCol.modelData.c
                                                modelValue: st.vals[leftCol.modelData.k]
                                                onValueChanged: function(v) { st.setVal(leftCol.modelData.k, v) }
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        // ③ Keeping color ──────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card3
                            title: "03 · Keeping color · 保持颜色"
                            note: "Quasar `keep-color` → 本库 `keepColor`：关态轨道与滑块仍以 tint 着色。本轮打磨前 NovaToggle 的换装外观未接该属性，现已接线。"
                            status: "普通 k1=" + st.fmt(st.vals.k1) + " · keepColor k3=" + st.fmt(st.vals.k3) + "（关态仍着色）"
                            Column {
                                width: parent.width
                                spacing: 8
                                Text {
                                    text: "普通 · keepColor: false"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                Row {
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        label: "开"
                                        tint: appPal.secondary
                                        modelValue: st.vals.k1
                                        onValueChanged: function(v) { st.setVal("k1", v) }
                                    }
                                    NovaToggle {
                                        label: "关"
                                        tint: appPal.secondary
                                        modelValue: st.vals.k2
                                        onValueChanged: function(v) { st.setVal("k2", v) }
                                    }
                                }
                                Text {
                                    text: "keepColor: true"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                Row {
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        id: keepOn
                                        label: "开"
                                        keepColor: true
                                        tint: appPal.secondary
                                        modelValue: st.vals.k3
                                        onValueChanged: function(v) { st.setVal("k3", v) }
                                    }
                                    NovaToggle {
                                        id: keepOff
                                        label: "关"
                                        keepColor: true
                                        tint: appPal.secondary
                                        modelValue: st.vals.k4
                                        onValueChanged: function(v) { st.setVal("k4", v) }
                                    }
                                }
                            }
                        }

                        // ④ With icons ─────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card4
                            title: "04 · With icons · 图标"
                            note: "Quasar `checked-icon` / `unchecked-icon` / `indeterminate-icon` 与单一 `icon`；图标用 NovaIconSet 的 SVG path 直出通道，零外部资源。本轮打磨前 NovaToggle 换装外观未接三态图标，现已接线。"
                            status: "SameIcon i1=" + st.fmt(st.vals.i1) + " · DiffIcon i3=" + st.fmt(st.vals.i3) + "（含 indeterminate-icon）"
                            Column {
                                width: parent.width
                                spacing: 8
                                Text {
                                    text: "Same Icon for each state"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                Row {
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        id: iconSame
                                        label: "check / check"
                                        checkedIcon: ico.check
                                        uncheckedIcon: ico.check
                                        iconColor: appPal.primary
                                        modelValue: st.vals.i1
                                        onValueChanged: function(v) { st.setVal("i1", v) }
                                    }
                                    NovaToggle {
                                        label: "check / check (off)"
                                        checkedIcon: ico.check
                                        uncheckedIcon: ico.check
                                        iconColor: appPal.primary
                                        modelValue: st.vals.i2
                                        onValueChanged: function(v) { st.setVal("i2", v) }
                                    }
                                }
                                Text {
                                    text: "Different icon for each state（含 indeterminate-icon）"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                Row {
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        id: iconDifferent
                                        label: "check / close"
                                        checkedIcon: ico.check
                                        uncheckedIcon: ico.close
                                        indeterminateIcon: ico.help
                                        iconColor: appPal.primary
                                        modelValue: st.vals.i3
                                        onValueChanged: function(v) { st.setVal("i3", v) }
                                    }
                                    NovaToggle {
                                        label: "check / close (off)"
                                        checkedIcon: ico.check
                                        uncheckedIcon: ico.close
                                        iconColor: appPal.primary
                                        modelValue: st.vals.i4
                                        onValueChanged: function(v) { st.setVal("i4", v) }
                                    }
                                }
                                Text {
                                    text: "单一 icon（Quasar `icon`）+ iconColor"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                                Row {
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        label: "star · 开态显示"
                                        icon: ico.star
                                        iconColor: appPal.accentText
                                        modelValue: true
                                        onValueChanged: function(v) { /* 只读展示 */ }
                                    }
                                }
                            }
                        }

                        // ⑤ Custom model values ────────────────────
                        DemoCard {
                            pal: appPal

                            id: card5
                            title: "05 · Custom model values · 自定义模型值"
                            note: "Instead of the default `true` / `false` values, you can use custom ones. —— `trueValue` / `falseValue` 对标 `true-value` / `false-value`。"
                            status: "c1=" + st.fmt(st.vals.c1) + " · c2=" + st.fmt(st.vals.c2) + " · c3=" + st.fmt(st.vals.c3) + "（字符串加引号、数字直出）"
                            Repeater {
                                model: [
                                    { k: "c1", text: "Model is true (default behaviour)", tv: true, fv: false },
                                    { k: "c2", text: "Agreed", tv: "Agreed", fv: "Disagree" },
                                    { k: "c3", text: "Model is number 42", tv: 42, fv: 0 },
                                    { k: "c4", text: "Model is true (flipped boolean)", tv: false, fv: true }
                                ]
                                delegate: Row {
                                    id: customRow
                                    required property var modelData
                                    spacing: NovaTheme.spacingM
                                    NovaToggle {
                                        label: customRow.modelData.text
                                        trueValue: customRow.modelData.tv
                                        falseValue: customRow.modelData.fv
                                        modelValue: st.vals[customRow.modelData.k]
                                        onValueChanged: function(v) { st.setVal(customRow.modelData.k, v) }
                                    }
                                    Text {
                                        text: "→ " + st.fmt(st.vals[customRow.modelData.k])
                                        font.family: NovaTheme.fontFamily
                                        font.pixelSize: NovaTheme.fontS
                                        color: appPal.textMuted
                                        anchors.verticalCenter: parent.verticalCenter
                                    }
                                }
                            }
                        }

                        // ⑥ Indeterminate state ────────────────────
                        DemoCard {
                            pal: appPal

                            id: card6
                            title: "06 · Indeterminate state · 半选态"
                            note: "第一个点击后只在 true/false 间切换；第二个用 `toggleIndeterminate` 在 indeterminate/true/false 三态循环。Quasar 的 indeterminate-value 默认 null，本库以非 null 的 \"maybe\" 表达半选态（如实标注，不虚报复刻）。"
                            status: "A: " + st.fmt(st.vals.d1) + "   ·   B: " + st.fmt(st.vals.d2)
                            Column {
                                width: parent.width
                                spacing: 8
                                Text {
                                    text: "Did you eat lunch today?（toggleIndeterminate: false）"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textColor
                                }
                                Row {
                                    spacing: NovaTheme.spacingM
                                    NovaToggle {
                                        id: indetA
                                        label: "点我离开半选"
                                        indeterminateValue: "maybe"
                                        modelValue: st.vals.d1
                                        onValueChanged: function(v) { st.setVal("d1", v) }
                                    }
                                    Text {
                                        text: "The model data: " + st.fmt(st.vals.d1)
                                        font.family: NovaTheme.fontFamily
                                        font.pixelSize: NovaTheme.fontS
                                        color: appPal.textMuted
                                        anchors.verticalCenter: parent.verticalCenter
                                    }
                                }
                                Text {
                                    text: "Did you eat lunch today?（toggleIndeterminate: true · 三态循环）"
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textColor
                                }
                                Row {
                                    spacing: NovaTheme.spacingM
                                    NovaToggle {
                                        id: indetB
                                        label: "点我循环三态"
                                        indeterminateValue: "maybe"
                                        toggleIndeterminate: true
                                        tint: appPal.secondary
                                        modelValue: st.vals.d2
                                        onValueChanged: function(v) { st.setVal("d2", v) }
                                    }
                                    Text {
                                        text: "The model data: " + st.fmt(st.vals.d2)
                                        font.family: NovaTheme.fontFamily
                                        font.pixelSize: NovaTheme.fontS
                                        color: appPal.textMuted
                                        anchors.verticalCenter: parent.verticalCenter
                                    }
                                }
                                NovaBtn {
                                    text: "Reset"
                                    variant: "flat"
                                    size: "sm"
                                    onClicked: st.resetIndet()
                                }
                            }
                        }

                        // ⑦ Toggle order ───────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card7
                            title: "07 · Toggle order · 切换顺序"
                            note: "Quasar `toggle-order` 取 `tf`(默认) / `ft`；本库 `toggleOrder` 取 0 / 1。开启 `toggle-indeterminate` 时半选入循环：indet → 第一态 → 第二态 → indet。"
                            status: "tf=" + st.fmt(st.vals.o1) + " · ft=" + st.fmt(st.vals.o2)
                                  + " · tf+ind=" + st.fmt(st.vals.o3) + " · ft+ind=" + st.fmt(st.vals.o4)
                            Column {
                                width: parent.width
                                spacing: 6
                                Repeater {
                                    model: [
                                        { k: "o1", t: "'tf' order", ord: 0, ind: false },
                                        { k: "o2", t: "'ft' order", ord: 1, ind: false },
                                        { k: "o3", t: "'tf' order + toggle-indeterminate", ord: 0, ind: true },
                                        { k: "o4", t: "'ft' order + toggle-indeterminate", ord: 1, ind: true }
                                    ]
                                    delegate: Row {
                                        id: orderRow
                                        required property var modelData
                                        spacing: NovaTheme.spacingM
                                        NovaToggle {
                                            label: orderRow.modelData.t
                                            indeterminateValue: "indet"
                                            toggleOrder: orderRow.modelData.ord
                                            toggleIndeterminate: orderRow.modelData.ind
                                            modelValue: st.vals[orderRow.modelData.k]
                                            onValueChanged: function(v) { st.setVal(orderRow.modelData.k, v) }
                                        }
                                        Text {
                                            text: "→ " + st.fmt(st.vals[orderRow.modelData.k])
                                            font.family: NovaTheme.fontFamily
                                            font.pixelSize: NovaTheme.fontS
                                            color: appPal.textMuted
                                            anchors.verticalCenter: parent.verticalCenter
                                        }
                                    }
                                }
                                NovaBtn {
                                    text: "Reset models"
                                    variant: "flat"
                                    size: "sm"
                                    onClicked: st.resetOrder()
                                }
                            }
                        }

                        // ⑧ Array model ────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card8
                            title: "08 · Array model · 数组模型"
                            note: "If you have a number of toggles for a selection, use an Array as the model and specify `val` on each toggle. —— 本轮打磨：`NovaCheckbox` 的 checked 改为「数组包含 val」判定，toggle() 增删 val 后回写新数组。注意坑位 70：须用 QML 字面量真数组，Python 注入的 QVariantList 在 QML 侧 Array.isArray() 恒 false。"
                            status: "Model: " + st.fmt(st.arr)
                            Column {
                                width: parent.width
                                spacing: 8
                                NovaRow {
                                    id: arrGrid
                                    width: parent.width
                                    height: arrGrid.implicitHeight
                                    spacing: 0
                                    NovaCol {
                                        cols: 3
                                        gutter: NovaTheme.spacingM
                                        NovaToggle {
                                            id: arrBlue
                                            width: parent.width
                                            label: "Blue"
                                            val: "blue"
                                            tint: appPal.info
                                            modelValue: st.arr
                                            onValueChanged: function(v) { st.arr = v }
                                        }
                                    }
                                    NovaCol {
                                        cols: 3
                                        gutter: NovaTheme.spacingM
                                        NovaToggle {
                                            id: arrYellow
                                            width: parent.width
                                            label: "Yellow"
                                            val: "yellow"
                                            tint: appPal.warning
                                            modelValue: st.arr
                                            onValueChanged: function(v) { st.arr = v }
                                        }
                                    }
                                    NovaCol {
                                        cols: 3
                                        gutter: NovaTheme.spacingM
                                        NovaToggle {
                                            width: parent.width
                                            label: "Green"
                                            val: "green"
                                            tint: appPal.positive
                                            modelValue: st.arr
                                            onValueChanged: function(v) { st.arr = v }
                                        }
                                    }
                                    NovaCol {
                                        cols: 3
                                        gutter: NovaTheme.spacingM
                                        NovaToggle {
                                            width: parent.width
                                            label: "Red"
                                            val: "red"
                                            tint: appPal.negative
                                            modelValue: st.arr
                                            onValueChanged: function(v) { st.arr = v }
                                        }
                                    }
                                }
                                Text {
                                    text: "Model: " + st.fmt(st.arr)
                                    font.family: NovaTheme.fontFamily
                                    font.pixelSize: NovaTheme.fontS
                                    color: appPal.textMuted
                                }
                            }
                        }

                        // ⑨ Dark design ────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card9
                            title: "09 · Dark design · 暗色设计"
                            note: "Quasar 的 `dark` 是组件级配色开关；NovaToggle 未开放该公开属性，此处用局部深色容器 + tint / keepColor 近似，全局明暗请用顶栏切换（如实标注，不虚报复刻）。"
                            status: "深容器 dk1=" + st.fmt(st.vals.dk1) + " · dk2=" + st.fmt(st.vals.dk2) + " · dk3=" + st.fmt(st.vals.dk3) + "（keepColor 着色）"
                            Column {
                                width: parent.width
                                spacing: 8
                                Rectangle {
                                    width: parent.width
                                    height: 96
                                    radius: NovaTheme.radiusS
                                    color: "#1D1D1D"
                                    Row {
                                        anchors.centerIn: parent
                                        spacing: NovaTheme.spacingL
                                        Text {
                                            text: "Force dark mode"
                                            color: "#FFFFFF"
                                            font.family: NovaTheme.fontFamily
                                            font.pixelSize: NovaTheme.fontS
                                            anchors.verticalCenter: parent.verticalCenter
                                        }
                                        NovaToggle {
                                            keepColor: true
                                            tint: appPal.info
                                            modelValue: st.vals.dk1
                                            onValueChanged: function(v) { st.setVal("dk1", v) }
                                        }
                                        NovaToggle {
                                            keepColor: true
                                            tint: appPal.positive
                                            modelValue: st.vals.dk2
                                            onValueChanged: function(v) { st.setVal("dk2", v) }
                                        }
                                        NovaToggle {
                                            keepColor: true
                                            tint: appPal.accent
                                            modelValue: st.vals.dk3
                                            onValueChanged: function(v) { st.setVal("dk3", v) }
                                        }
                                    }
                                }
                            }
                        }

                        // ⑩ Disable ────────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card10
                            title: "10 · Disable · 禁用"
                            note: "Quasar `disable` → 本库 `disable`；另附 `readonly` 对照（只读仍着色但不可交互）。"
                            status: "disabled ds1=" + st.fmt(st.vals.ds1) + " · readonly ds3=" + st.fmt(st.vals.ds3) + "（点击无效，演练走模型回写）"
                            Flow {
                                width: parent.width
                                spacing: NovaTheme.spacingL
                                NovaToggle { label: "Disabled（关）"; disable: true; modelValue: st.vals.ds1 }
                                NovaToggle { label: "Disabled（开）"; disable: true; modelValue: st.vals.ds2 }
                                NovaToggle { label: "Readonly（开）"; readonly: true; modelValue: st.vals.ds3 }
                            }
                        }

                        // ⑪ Sizes ──────────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card11
                            title: "11 · Sizes · 尺寸"
                            note: "Apart from the standard sizes below, you can define your own through the `size` property (last one is a custom size). —— NovaToggle 未开放 `size` 公开属性，此处以 dense 两档 + scale 近似 6 档；数组模型仍真实联动（如实标注，不虚报复刻）。"
                            status: "Your selection is: " + st.fmt(st.sz)
                            Flow {
                                width: parent.width
                                spacing: NovaTheme.spacingS
                                Repeater {
                                    model: [
                                        { k: "xs", s: 0.70, d: true, label: "Size 'xs'" },
                                        { k: "sm", s: 0.85, d: true, label: "Size 'sm'" },
                                        { k: "md", s: 1.00, d: false, label: "Size 'md'" },
                                        { k: "lg", s: 1.25, d: false, label: "Size 'lg'" },
                                        { k: "xl", s: 1.55, d: false, label: "Size 'xl'" },
                                        { k: "150px", s: 1.90, d: false, label: "Size '150px'" }
                                    ]
                                    delegate: Column {
                                        id: sizeCol
                                        required property var modelData
                                        width: 112
                                        spacing: 4
                                        Item {
                                            width: 112
                                            height: 46
                                            NovaToggle {
                                                anchors.centerIn: parent
                                                scale: sizeCol.modelData.s
                                                dense: sizeCol.modelData.d
                                                val: sizeCol.modelData.k
                                                modelValue: st.sz
                                                onValueChanged: function(v) { st.sz = v }
                                            }
                                        }
                                        Text {
                                            width: 112
                                            text: sizeCol.modelData.label
                                            horizontalAlignment: Text.AlignHCenter
                                            font.family: NovaTheme.fontFamily
                                            font.pixelSize: NovaTheme.fontXS
                                            color: appPal.textMuted
                                        }
                                    }
                                }
                            }
                        }

                        // ⑫ With QOptionGroup ──────────────────────
                        DemoCard {
                            pal: appPal

                            id: card12
                            title: "12 · With QOptionGroup · 选项组"
                            note: "TIP: You can also use QOptionGroup, which simplifies the usage when you have groups of toggles. —— 直接用库组件 `NovaOptionGroup { type: \"toggle\" }`。"
                            status: "Model: " + st.fmt(st.og)
                            NovaOptionGroup {
                                id: optionGroup
                                width: parent.width
                                type: "toggle"
                                options: [
                                    { label: "Battery too low", value: "battery" },
                                    { label: "Friend request", value: "friend" },
                                    { label: "Picture uploaded", value: "picture" }
                                ]
                                modelValue: st.og
                                tint: appPal.primary
                                onValueChanged: function(v) { st.og = v }
                            }
                        }

                        // ⑬ With QItem ─────────────────────────────
                        DemoCard {
                            pal: appPal

                            id: card13
                            title: "13 · With QItem · 列表项"
                            note: "Quasar QItem + QItemSection side → 本库 `NovaItem` 的 `trailing` 插槽直接放 NovaToggle。"
                            status: "it1=" + st.fmt(st.vals.it1) + " · it2=" + st.fmt(st.vals.it2) + " · it3=" + st.fmt(st.vals.it3) + "（5 行独立受控）"
                            Column {
                                width: parent.width
                                spacing: 2
                                NovaItem {
                                    width: parent.width
                                    label: "Battery too low"
                                    caption: "Notify when battery < 20%"
                                    trailing: NovaToggle {
                                        modelValue: st.vals.it1
                                        onValueChanged: function(v) { st.setVal("it1", v) }
                                    }
                                }
                                NovaItem {
                                    width: parent.width
                                    label: "Friend request"
                                    caption: "New friend invitation"
                                    trailing: NovaToggle {
                                        modelValue: st.vals.it2
                                        onValueChanged: function(v) { st.setVal("it2", v) }
                                    }
                                }
                                NovaItem {
                                    width: parent.width
                                    label: "Allow notification"
                                    caption: "System notification master switch"
                                    trailing: NovaToggle {
                                        tint: appPal.secondary
                                        modelValue: st.vals.it3
                                        onValueChanged: function(v) { st.setVal("it3", v) }
                                    }
                                }
                                NovaItem {
                                    width: parent.width
                                    label: "Picture uploaded"
                                    caption: "When a photo finishes uploading"
                                    trailing: NovaToggle {
                                        modelValue: st.vals.it4
                                        onValueChanged: function(v) { st.setVal("it4", v) }
                                    }
                                }
                                NovaItem {
                                    width: parent.width
                                    label: "Allow notification when uploading images"
                                    caption: "Long caption wraps inside the item"
                                    trailing: NovaToggle {
                                        tint: appPal.positive
                                        modelValue: st.vals.it5
                                        onValueChanged: function(v) { st.setVal("it5", v) }
                                    }
                                }
                            }
                        }

                        // ⑭ Native form submit ─────────────────────
                        DemoCard {
                            pal: appPal

                            id: card14
                            title: "14 · Native form submit · 原生表单"
                            note: "Quasar 需 `name` 属性才能进 formData。Qt Quick 无原生 form，此处用 `objectName` 对标 name、由宿主序列化出 formData 字符串示意（INTEGRATION，如实标注，不虚报复刻）。"
                            status: "formData: " + st.formData
                            Column {
                                width: parent.width
                                spacing: 8
                                Flow {
                                    width: parent.width
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        objectName: "music"
                                        label: "Activate music"
                                        modelValue: st.vals.fmMusic
                                        onValueChanged: function(v) { st.setVal("fmMusic", v) }
                                    }
                                    NovaToggle {
                                        objectName: "lights"
                                        label: "Activate lights"
                                        modelValue: st.vals.fmLights
                                        onValueChanged: function(v) { st.setVal("fmLights", v) }
                                    }
                                }
                                Flow {
                                    width: parent.width
                                    spacing: NovaTheme.spacingL
                                    NovaToggle {
                                        objectName: "rock"
                                        label: "Rock"
                                        val: "rock"
                                        modelValue: st.genre
                                        onValueChanged: function(v) { st.genre = v }
                                    }
                                    NovaToggle {
                                        objectName: "funk"
                                        label: "Funk"
                                        val: "funk"
                                        modelValue: st.genre
                                        onValueChanged: function(v) { st.genre = v }
                                    }
                                    NovaToggle {
                                        objectName: "pop"
                                        label: "Pop"
                                        val: "pop"
                                        modelValue: st.genre
                                        onValueChanged: function(v) { st.genre = v }
                                    }
                                }
                                Row {
                                    spacing: NovaTheme.spacingM
                                    NovaBtn {
                                        text: "Submit"
                                        variant: "filled"
                                        size: "sm"
                                        onClicked: st.submit()
                                    }
                                    Text {
                                        text: "formData: " + st.formData
                                        font.family: NovaTheme.fontFamily
                                        font.pixelSize: NovaTheme.fontS
                                        color: appPal.textMuted
                                        anchors.verticalCenter: parent.verticalCenter
                                    }
                                }
                            }
                        }

            Item { width: 1; height: 8 }
        }
    }
}
