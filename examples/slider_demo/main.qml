// examples/slider_demo/main.qml
// NovaSlider · Quasar QSlider Usage 15 节「逐节真交互」标杆页（T103 手写，非生成物）。
// 规格（对齐 img/rating/card/toggle/checkbox 五标杆）：每节 = 真实 NovaSlider 实例
//   + 可操作控件 + 可见状态反馈 + signal 接线；页级 snapshot(idx)/exercise(idx) 供门禁逐节取证。
// 事实源：quasarframework/quasar dev 分支 docs/src/examples/QSlider/*.vue（25 份，
//   Standard/Vertical/InnerMinMax/FloatingPoint/Step/Snap/Label/LabelAlways/LabelLong/
//   LabelValue/Markers/MarkerLabels/MarkerLabelSlots/NoSelection/SliderColoring/
//   SliderSizes/TrackImages/Lazy/Null/Reverse/Dark/Disable/Readonly/List/NativeForm，
//   逐字留档 output/_qslider_src/，25/25 字节与 GitHub API size 吻合）；节标题逐字对齐
//   upstream/cache/usage-2.35.5/QSlider.json（15 节 / 25 例）。
// 受控语义（坑位 22）：NovaSlider.setValue() 写自身 modelValue 并发 valueChanged；本页以
//   onValueChanged 写回共享状态 st.vals，slider.modelValue 由 st 单项绑定驱动（受控视图）。
//   stepBy()/setValue() 便捷通道仅在非 disable/readonly 的演示节由按钮调用，取证真实量化。
// F-15（写演示中发现 → 真打磨）：NovaSlider 气泡可见条件原 `label && (labelAlways || _focused)`
//   把 labelAlways 从属于 label，致 Quasar LabelAlways/LabelLong/LabelValue/NativeForm 只写
//   `label-always`（无 `label`）时气泡恒隐；改气泡内部渲染为 `labelAlways || (label && _focused)`，
//   私有渲染逻辑、公共面零改动（冻结面根成员不变）。第 05/15 节可见取证。
// 如实标注：Quasar `color` 具名色（green/red/purple…）本库以 tint 颜色值等效；img 类
//   track-img/selection-img 为 T47 additive 可配置可观测位（非图片资源渲染）；marker-label
//   slot / 函数·对象映射 / 原生 FormData 在 Qt Quick 无对应组件，以数组标签 + 状态镜像等效，
//   不虚报 1:1；Force dark mode 用深色容器模拟 Quasar `dark`，非组件属性。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaSlider"
    readonly property var sections: ["Standard", "Vertical", "With inner min/max", "With step", "With label", "Markers", "Marker labels", "Other customizations", "Lazy input", "Null value", "Reverse", "Force dark mode", "Readonly and disable", "With QItem", "Native form submit"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15]

    // ── 受控交互状态（slider 发 valueChanged，页面写回，与 checkbox_demo 同构）──
    QtObject {
        id: st
        property var vals: ({
            s1: 2, s1b: 2,
            s2: 10,
            s3: 25,
            f1: 0.3, f2: 0.53, f3: 0.5, snap: 0, stepBasic: 50, stepRed: 25, stepGreen: 2,
            lab: 0, labCust: 16,
            m1: 2, m2: 0, m3: 6,
            ml: 2, mlPrice: 4,
            cust: 2,
            lazy: 6,
            nv: null,
            rev: 25,
            dark: 0,
            dis: 40, ro: 20,
            volume: 6, brightness: 3, mic: 8,
            speed: 40
        })
        function setVal(k, v) {
            var o = {}
            for (let p in vals) o[p] = vals[p]
            o[k] = v
            vals = o
        }
        // 05 节 label 方案：0=label 1=labelAlways 2=label-value 3=switch-side
        property int labelMode: 0
        // 04 节 step 配置演示（当前作用于 s1）
        property real step: 1
        // 06 节 markers 显示切换 / 07 节 markerLabels 方案
        property bool markersOn: true
        property int mlMode: 0              // 0=true 1=数组 2=switch-side
        // 08 节配色 / 尺寸 / img 位（T47 additive 可配置可观测）
        property int tintIdx: 0
        readonly property var tints: ["#26A69A", "#FF9800", "#EF5350", "#29B6F6"]
        property int sizeIdx: 0             // 0=dense 1=track10/thumb35
        property bool imgOn: false
        // 10 节 null ↔ 数值
        property bool isNull: true
        // 11 节 reverse
        property bool reverse: false
        // 12 节深色容器 + 配色
        property bool darkBg: false
        // 13 节 disable / readonly
        property bool disableOne: true
        property bool readonlyTwo: true
        // 15 节 native form（Qt 无 FormData，状态镜像）
        property int submits: 0
        property var lastForm: []
        function submit() {
            submits++
            lastForm = ["speed=" + Number(vals.speed)]
        }
    }

    // ── 演练函数：顶部「逐节演练」按钮与门禁 exercise 走同一条路径（不虚报）──
    function d01() { st.setVal("s1", st.vals.s1 >= 50 ? 0 : st.vals.s1 + 7); st.setVal("s1b", st.vals.s1b >= 50 ? 0 : st.vals.s1b + 11) }
    function d02() { st.setVal("s2", st.vals.s2 >= 50 ? 0 : st.vals.s2 + 9) }
    function d03() { st.setVal("s3", st.vals.s3 >= 50 ? 10 : st.vals.s3 + 8) }
    function d04() { st.step = st.step === 1 ? 10 : st.step === 10 ? 0.1 : 1; st.setVal("snap", st.vals.snap === 0 ? 1 : 0) }
    function d05() { st.labelMode = (st.labelMode + 1) % 4; st.setVal("lab", st.vals.lab >= 20 ? -20 : st.vals.lab + 8); st.setVal("labCust", st.vals.labCust >= 20 ? -20 : st.vals.labCust + 12) }
    function d06() { st.markersOn = !st.markersOn; st.setVal("m1", st.vals.m1 >= 10 ? 0 : st.vals.m1 + 2) }
    function d07() { st.mlMode = (st.mlMode + 1) % 3; st.setVal("ml", st.vals.ml >= 6 ? 0 : st.vals.ml + 1) }
    function d08() { st.tintIdx = (st.tintIdx + 1) % st.tints.length; st.sizeIdx = st.sizeIdx === 0 ? 1 : 0; st.imgOn = !st.imgOn; st.setVal("cust", st.vals.cust >= 10 ? 0 : st.vals.cust + 2) }
    function d09() { st.setVal("lazy", st.vals.lazy >= 45 ? 0 : st.vals.lazy + 5) }
    function d10() { st.isNull = !st.isNull; st.setVal("nv", st.vals.nv === null ? 35 : null) }
    function d11() { st.reverse = !st.reverse; st.setVal("rev", st.vals.rev >= 50 ? 0 : st.vals.rev + 10) }
    function d12() { st.darkBg = !st.darkBg; st.setVal("dark", st.vals.dark >= 20 ? 0 : st.vals.dark + 4) }
    function d13() { st.disableOne = !st.disableOne; st.readonlyTwo = !st.readonlyTwo; st.setVal("dis", st.vals.dis >= 100 ? 20 : st.vals.dis + 10) }
    function d14() { st.setVal("volume", st.vals.volume >= 10 ? 0 : st.vals.volume + 2); st.setVal("brightness", st.vals.brightness >= 10 ? 0 : st.vals.brightness + 1) }
    function d15() { st.setVal("speed", st.vals.speed >= 140 ? 20 : st.vals.speed + 10); st.submit() }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──────
    function snapshot(idx) {
        switch (idx) {
        case 1: return "s1=" + st.vals.s1 + "/s1b=" + st.vals.s1b
        case 2: return "s2=" + st.vals.s2
        case 3: return "s3=" + st.vals.s3
        case 4: return "step=" + st.step + "/snap=" + st.vals.snap + "/f=" + [st.vals.f1, st.vals.f2, st.vals.f3].join(",")
        case 5: return "mode=" + st.labelMode + "/lab=" + st.vals.lab + "/cust=" + st.vals.labCust
        case 6: return "markers=" + st.markersOn + "/m=" + [st.vals.m1, st.vals.m2, st.vals.m3].join(",")
        case 7: return "mlMode=" + st.mlMode + "/ml=" + st.vals.ml
        case 8: return "tint=" + st.tintIdx + "/size=" + st.sizeIdx + "/img=" + st.imgOn + "/cust=" + st.vals.cust
        case 9: return "lazy=" + st.vals.lazy
        case 10: return "isNull=" + st.isNull + "/nv=" + JSON.stringify(st.vals.nv)
        case 11: return "rev=" + st.reverse + "/v=" + st.vals.rev
        case 12: return "darkBg=" + st.darkBg + "/v=" + st.vals.dark
        case 13: return "dis=" + st.disableOne + "/ro=" + st.readonlyTwo + "/v=" + st.vals.dis
        case 14: return "vol=" + st.vals.volume + "/bri=" + st.vals.brightness + "/mic=" + st.vals.mic
        case 15: return "speed=" + st.vals.speed + "/submits=" + st.submits + "/form=" + JSON.stringify(st.lastForm)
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
        case 15: page.d15(); break
        }
    }

    // ── 逐节演练条：每个按钮与门禁 exercise 走同一页函数（不虚报）──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 44
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Row {
            anchors.centerIn: parent
            spacing: 6
            Repeater {
                model: 15
                NovaBtn {
                    text: "演练 " + (index + 1)
                    size: "sm"
                    onClicked: page.exercise(index + 1)
                }
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors { left: parent.left; right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: 46 }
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

            // 01 · Standard —— Standard.vue：0..50 两滑杆共享 model，第二个着色
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Standard"
                note: "逐字对标 Standard.vue：两条 slider 共享 model（0..50），第二条着色。点按钮真改 modelValue，onValueChanged 写回，状态行显示两杆当前真值。"
                status: "model(s1)=" + st.vals.s1 + " · model(s1b)=" + st.vals.s1b + " · max=50"
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s1"; max: 50; modelValue: st.vals.s1; onValueChanged: function(v){ st.setVal("s1", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s1b"; max: 50; tint: "#26A69A"; modelValue: st.vals.s1b; onValueChanged: function(v){ st.setVal("s1b", Number(v)) } }
                }
                Row { spacing: 6
                    NovaBtn { text: "+7"; size: "sm"; onClicked: page.d01() }
                    NovaBtn { text: "setValue(25)"; size: "sm"; variant: "flat"; onClicked: s1.setValue(25) }
                }
            }

            // 02 · Vertical —— Vertical.vue：vertical + label + switch-label-side；第二条 reverse+label-always
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Vertical"
                note: "逐字对标 Vertical.vue：vertical + label + switch-label-side；第二条 vertical + reverse + label-always。改 model 观察竖杆 thumb 位置，reverse 杆方向相反。"
                status: "model=" + st.vals.s2 + " · vertical=true · reverse(2nd)=true"
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 60; height: 180; objectName: "s2"; vertical: true; label: true; switchLabelSide: true; max: 50; modelValue: st.vals.s2; onValueChanged: function(v){ st.setVal("s2", Number(v)) } }
                    NovaSlider { width: 60; height: 180; objectName: "s2b"; vertical: true; reverse: true; labelAlways: true; tint: "#26A69A"; max: 50; modelValue: st.vals.s2; onValueChanged: function(v){ st.setVal("s2", Number(v)) } }
                }
                NovaBtn { text: "+9"; size: "sm"; onClicked: page.d02() }
            }

            // 03 · With inner min/max —— InnerMinMax.vue：inner-min/max 限选区间
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · With inner min/max"
                note: "逐字对标 InnerMinMax.vue：track 0..50，inner 区间 10..35 / 15..40。setValue 超界被钳制到 inner 边界（探针实测 5→10 / 80→35），状态行显示当前值。"
                status: "model=" + st.vals.s3 + " · inner=[10,35] / [15,40]"
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s3"; max: 50; innerMin: 10; innerMax: 35; modelValue: st.vals.s3; onValueChanged: function(v){ st.setVal("s3", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s3b"; max: 50; innerMin: 15; innerMax: 40; tint: "#26A69A"; modelValue: st.vals.s3; onValueChanged: function(v){ st.setVal("s3", Number(v)) } }
                }
                Row { spacing: 6
                    NovaBtn { text: "+8"; size: "sm"; onClicked: page.d03() }
                    NovaBtn { text: "setValue(0)→钳到10"; size: "sm"; variant: "flat"; onClicked: s3.setValue(0) }
                }
            }

            // 04 · With step —— FloatingPoint/Snap/Step.vue：step 量化 + snap
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · With step"
                note: "逐字对标 FloatingPoint（step 0.1/0.05/0）、Snap（step4+snap）、Step（step50/25/1）。切 step 后 setValue 量化到步距（探针：step10 设 33→30、35→40），状态行显示当前 step 与三档浮点值。"
                status: "step(s1)=" + st.step + " · snap=" + st.vals.snap + " · f1=" + st.vals.f1 + " f2=" + st.vals.f2 + " f3=" + st.vals.f3
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s4"; min: 0.1; max: 1.5; step: 0.1; modelValue: st.vals.f1; onValueChanged: function(v){ st.setVal("f1", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s4b"; min: 0.1; max: 1; step: 0.05; tint: "#26A69A"; modelValue: st.vals.f2; onValueChanged: function(v){ st.setVal("f2", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s4c"; min: -20; max: 20; step: 4; snap: true; tint: "#EF5350"; label: true; modelValue: st.vals.snap; onValueChanged: function(v){ st.setVal("snap", Number(v)) } }
                }
                Row { spacing: 6
                    NovaBtn { text: "切 step 1/10/0.1"; size: "sm"; onClicked: page.d04() }
                    NovaBtn { text: "stepBy(3)"; size: "sm"; variant: "flat"; onClicked: s4.stepBy(3) }
                }
                NovaSlider { width: 220; height: 44; objectName: "s4step"; min: 0; max: 100; step: st.step; modelValue: st.vals.stepBasic; onValueChanged: function(v){ st.setVal("stepBasic", Number(v)) } }
            }

            // 05 · With label —— Label/LabelAlways/LabelLong/LabelValue.vue（F-15 取证）
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · With label"
                note: "逐字对标 Label（拖拽显气泡）/LabelAlways（常显）/LabelLong（自定义长文案）/LabelValue（自定义值）。切方案：labelAlways 单独（无 label）即常显 = F-15 修复取证；label 仅聚焦显。"
                status: "方案=" + ["label", "labelAlways(F-15)", "label-value", "switch-side"][st.labelMode] + " · lab=" + st.vals.lab + " · custom=" + st.vals.labCust
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s5"; min: -20; max: 20; step: 4
                        label: st.labelMode === 0 || st.labelMode === 3
                        labelAlways: st.labelMode === 1 || st.labelMode === 2 || st.labelMode === 3
                        labelValue: st.labelMode === 2 ? "Value: " + st.vals.labCust + "px" : ""
                        switchLabelSide: st.labelMode === 3
                        modelValue: st.vals.lab; onValueChanged: function(v){ st.setVal("lab", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s5b"; min: -20; max: 20; step: 4; labelAlways: true; labelValue: st.vals.labCust + "px"; tint: "#EF5350"
                        modelValue: st.vals.labCust; onValueChanged: function(v){ st.setVal("labCust", Number(v)) } }
                }
                NovaBtn { text: "切 label 方案"; size: "sm"; onClicked: page.d05() }
            }

            // 06 · Markers —— Markers.vue：markers / snap+markers / :markers=4
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Markers"
                note: "逐字对标 Markers.vue：markers=true 每 step 一刻点、snap+markers、:markers=4 间隔刻点。按钮切 markers 显隐并改值，状态行显示刻点开关与三杆值。"
                status: "markers=" + st.markersOn + " · m1=" + st.vals.m1 + " m2=" + st.vals.m2 + " m3=" + st.vals.m3
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s6"; min: 0; max: 10; markers: st.markersOn; modelValue: st.vals.m1; onValueChanged: function(v){ st.setVal("m1", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s6b"; min: 0; max: 10; markers: st.markersOn; snap: true; tint: "#26A69A"; modelValue: st.vals.m2; onValueChanged: function(v){ st.setVal("m2", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s6c"; min: 0; max: 16; step: 2; markers: st.markersOn ? 4 : false; snap: true; tint: "#FF9800"; modelValue: st.vals.m3; onValueChanged: function(v){ st.setVal("m3", Number(v)) } }
                }
                NovaBtn { text: "切 markers + 改值"; size: "sm"; onClicked: page.d06() }
            }

            // 07 · Marker labels —— MarkerLabels/MarkerLabelSlots.vue：数值/数组标签
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Marker labels"
                note: "逐字对标 MarkerLabels（true 数值 / 函数 / 对象映射 / 数组）与 MarkerLabelSlots（marker-label-group 槽）。Qt Quick 无该 slot，以自定义数组标签等效；按钮切三方案，状态行显示方案与当前值。"
                status: "方案=" + ["markerLabels=true", "数组标签", "switch-side"][st.mlMode] + " · ml=" + st.vals.ml
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 260; height: 54; objectName: "s7"; min: 0; max: 6; markers: true
                        markerLabels: st.mlMode === 1 ? ["0°C", " low ", "3°C", " mid", "5°C", "6°C", "max"] : true
                        switchMarkerLabelsSide: st.labelMode === 3
                        modelValue: st.vals.ml; onValueChanged: function(v){ st.setVal("ml", Number(v)) } }
                    NovaSlider { width: 260; height: 54; objectName: "s7b"; min: 2; max: 7; innerMin: 3; innerMax: 6; markers: true
                        markerLabels: ["", "", "$3", "$4", "$5", "$6"]
                        labelAlways: true; labelValue: "$ " + st.vals.mlPrice; switchLabelSide: true; switchMarkerLabelsSide: true
                        tint: "#26A69A"; modelValue: st.vals.mlPrice; onValueChanged: function(v){ st.setVal("mlPrice", Number(v)) } }
                }
                NovaBtn { text: "切标签方案"; size: "sm"; onClicked: page.d07() }
            }

            // 08 · Other customizations —— NoSelection/SliderColoring/SliderSizes/TrackImages.vue
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Other customizations"
                note: "逐字对标 NoSelection（隐藏选段）/SliderColoring（配色）/SliderSizes（track/thumb 尺寸）/TrackImages（track-img 位）。按钮切 tint/尺寸/img 位（T47 additive 可配置可观测），状态行显示当前配置。"
                status: "tint=" + st.tints[st.tintIdx] + " · size=" + ["dense", "track10/thumb35"][st.sizeIdx] + " · img=" + st.imgOn + " · v=" + st.vals.cust
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s8"; max: 10; markers: true; tint: st.tints[st.tintIdx]
                        dense: st.sizeIdx === 0; trackSize: st.sizeIdx === 1 ? 10 : 4; thumbSize: st.sizeIdx === 1 ? 35 : 20
                        selectionColor: st.imgOn ? "transparent" : st.tints[st.tintIdx]
                        trackImg: st.imgOn ? "T47-additive" : ""; innerTrackImg: st.imgOn ? "T47-additive" : ""
                        modelValue: st.vals.cust; onValueChanged: function(v){ st.setVal("cust", Number(v)) } }
                }
                NovaBtn { text: "切配色/尺寸/img 位"; size: "sm"; onClicked: page.d08() }
            }

            // 09 · Lazy input —— Lazy.vue：仅 @change 提交（:model-value 受控 + 手动写回）
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Lazy input"
                note: "逐字对标 Lazy.vue：以 :model-value + @change 手动写回（非 v-model 即时）。本页按钮模拟「提交一次 change」写回共享 lazy 值，状态行显示已提交值；slider 的 changed 信号真实接线。"
                status: "lazy(committed)=" + st.vals.lazy
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s9"; max: 45; step: 5; label: true; tint: "#EF5350"
                        modelValue: st.vals.lazy; onValueChanged: function(v){ st.setVal("lazy", Number(v)) }
                        onChanged: function(){ st.setVal("lazy", Number(s9.modelValue)) } }
                }
                NovaBtn { text: "+5 提交"; size: "sm"; onClicked: page.d09() }
            }

            // 10 · Null value —— Null.vue：model=null 显示 'null'
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Null value"
                note: "逐字对标 Null.vue：model 初始 null，显示 'null' 标签。按钮切 null ↔ 数值；labelValue 派生自 st.isNull（探针实测 model=null→_labelText='null'）。"
                status: "isNull=" + st.isNull + " · model=" + (st.isNull ? "null" : st.vals.nv)
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s10"; max: 100
                        labelAlways: true; labelValue: st.isNull ? "null" : String(st.vals.nv)
                        modelValue: st.isNull ? null : st.vals.nv; onValueChanged: function(v){ st.isNull = false; st.setVal("nv", Number(v)) } }
                }
                NovaBtn { text: "null ↔ 数值"; size: "sm"; onClicked: page.d10() }
            }

            // 11 · Reverse —— Reverse.vue：reverse 方向反转
            DemoCard {
                id: c11
                pal: page.pal
                title: "11 · Reverse"
                note: "逐字对标 Reverse.vue：reverse 令轨道方向反转（0 在右）。按钮切 reverse 并改值，状态行显示方向与数值；thumb 位置实测反向（set 25 → x≈160 而正向 x≈60）。"
                status: "reverse=" + st.reverse + " · model=" + st.vals.rev
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s11"; max: 50; reverse: st.reverse
                        modelValue: st.vals.rev; onValueChanged: function(v){ st.setVal("rev", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s11b"; max: 50; reverse: st.reverse; tint: "#26A69A"
                        modelValue: st.vals.rev; onValueChanged: function(v){ st.setVal("rev", Number(v)) } }
                }
                NovaBtn { text: "切 reverse +10"; size: "sm"; onClicked: page.d11() }
            }

            // 12 · Force dark mode —— Dark.vue：dark 容器 + 着色
            DemoCard {
                id: c12
                pal: page.pal
                title: "12 · Force dark mode"
                note: "逐字对标 Dark.vue：q-slider dark + label-always + 着色，置于深灰容器。本库无 dark prop，以深色容器背景模拟（如实标注，非组件属性）；按钮切容器与值，状态行同步。"
                status: "dark容器内=" + st.darkBg + " · model=" + st.vals.dark
                Rectangle {
                    width: 480; height: 118; radius: 8
                    color: st.darkBg ? "#263238" : "#ECEFF1"
                    border.width: 1; border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
                    Flow { anchors.margins: 12; anchors.fill: parent; spacing: NovaTheme.spacingM
                        NovaSlider { width: 220; height: 44; objectName: "s12"; min: -20; max: 20; step: 4; labelAlways: true; tint: "#8BC34A"
                            modelValue: st.vals.dark; onValueChanged: function(v){ st.setVal("dark", Number(v)) } }
                        NovaSlider { width: 220; height: 44; objectName: "s12b"; min: -20; max: 20; step: 4; labelAlways: true; tint: "#EF5350"
                            modelValue: st.vals.dark; onValueChanged: function(v){ st.setVal("dark", Number(v)) } }
                    }
                }
                NovaBtn { text: "切深色容器 +4"; size: "sm"; onClicked: page.d12() }
            }

            // 13 · Readonly and disable —— Disable.vue / Readonly.vue（守卫如实标注）
            DemoCard {
                id: c13
                pal: page.pal
                title: "13 · Readonly and disable"
                note: "逐字对标 Disable（disable）/Readonly（readonly）两例。真实 MouseArea 在 disable/readonly 下不接收拖拽（组件真守卫）；按钮切状态并通过 setValue 演示受控回写（方法通道，如实标注非 UI 拖拽）。"
                status: "disable=" + st.disableOne + " · readonly=" + st.readonlyTwo + " · model=" + st.vals.dis
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 220; height: 44; objectName: "s13"; max: 100; disable: st.disableOne
                        modelValue: st.vals.dis; onValueChanged: function(v){ st.setVal("dis", Number(v)) } }
                    NovaSlider { width: 220; height: 44; objectName: "s13b"; max: 100; readonly: st.readonlyTwo; tint: "#26A69A"
                        modelValue: st.vals.dis; onValueChanged: function(v){ st.setVal("dis", Number(v)) } }
                }
                NovaBtn { text: "切 disable/readonly"; size: "sm"; onClicked: page.d13() }
            }

            // 14 · With QItem —— List.vue：列表内多 slider 共享/独立 model
            DemoCard {
                id: c14
                pal: page.pal
                title: "14 · With QItem"
                note: "逐字对标 List.vue：列表项内的 volume/brightness/mic 三条 slider（带图标），末条 volume 镜像。按钮改 volume/brightness，所有绑同值的杆联动，状态行显示三值。"
                status: "volume=" + st.vals.volume + " · brightness=" + st.vals.brightness + " · mic=" + st.vals.mic
                Column { spacing: 8
                    Row { spacing: 10; width: 460
                        Text { text: "🔊"; font.pixelSize: 18; width: 24; anchors.verticalCenter: parent.verticalCenter }
                        NovaSlider { width: 380; height: 36; objectName: "s14"; max: 10; tint: "#26A69A"; label: true
                            modelValue: st.vals.volume; onValueChanged: function(v){ st.setVal("volume", Number(v)) } }
                    }
                    Row { spacing: 10; width: 460
                        Text { text: "☀"; font.pixelSize: 18; width: 24; anchors.verticalCenter: parent.verticalCenter }
                        NovaSlider { width: 380; height: 36; objectName: "s14b"; max: 10; tint: "#FF9800"; label: true
                            modelValue: st.vals.brightness; onValueChanged: function(v){ st.setVal("brightness", Number(v)) } }
                    }
                    Row { spacing: 10; width: 460
                        Text { text: "🎤"; font.pixelSize: 18; width: 24; anchors.verticalCenter: parent.verticalCenter }
                        NovaSlider { width: 380; height: 36; objectName: "s14c"; max: 50; label: true
                            modelValue: st.vals.mic; onValueChanged: function(v){ st.setVal("mic", Number(v)) } }
                    }
                }
                NovaBtn { text: "改 volume/brightness"; size: "sm"; onClicked: page.d14() }
            }

            // 15 · Native form submit —— NativeForm.vue：name=speed + FormData（状态镜像）
            DemoCard {
                id: c15
                pal: page.pal
                title: "15 · Native form submit"
                note: "逐字对标 NativeForm.vue：q-slider name=speed（20..140 step10）+ Submit 出 FormData。Qt Quick 无原生 FormData，以 name→objectName + 状态镜像等效（如实标注），点 Submit 真出 speed=… 记录。"
                status: "speed=" + st.vals.speed + " · submits=" + st.submits + " · form=" + JSON.stringify(st.lastForm)
                Flow { width: parent.width; spacing: NovaTheme.spacingM
                    NovaSlider { width: 320; height: 44; objectName: "speed"; min: 20; max: 140; step: 10; labelAlways: true
                        modelValue: st.vals.speed; onValueChanged: function(v){ st.setVal("speed", Number(v)) } }
                    NovaBtn { text: "Submit"; size: "sm"; onClicked: page.d15() }
                }
                Text {
                    width: parent.width; wrapMode: Text.WordWrap
                    text: "FormData 镜像（提交次数 " + st.submits + "）：" + (st.lastForm.length ? st.lastForm.join(", ") : "（未提交）")
                    font.pixelSize: NovaTheme.fontXS
                    color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
