// examples/rating_demo/main.qml
// NovaRating · Quasar QRating Usage 10 节「逐节真交互」标杆页（T99 手写，非生成物）。
// 规格（对齐 img_demo）：每节 = 真实 NovaRating 实例 + 可操作控件 + 可见状态反馈
//   + signal 接线；页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证。
// 事实源：quasarframework/quasar dev 分支 docs/src/examples/QRating/*.vue（12 份，
//   Basic/Max/ArrayIcon/Images/SelectedIcon/Colors/HalfSelected/NoDimming/SlotTip/
//   StandardSizes/ReadonlyDisable/NativeForm，逐字留档 output/_qrating_src/）。
//   section 标题逐字对齐 upstream/cache/usage-2.35.5/QRating.json。
// 如实标注：Qt Accessible.Role 无 Rating（库取 Slider）；QML 无原生 form / q-tooltip
//   命名槽 / :icon 数组 / :color-selected 数组 / "img:" 图片图标通道 —— 相关节用
//   等效交互复现并在 note 标注，不虚报 1:1 视觉复刻。
// 组件打磨（本页编写中发现，见 docs/USAGE_DEMO_FINDINGS.md F-11/F-12）：
//   点击星星后不聚焦（键盘链断）、readonly 态 tips 气泡死链，均已私有 PATCH 修复。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import Nova.Orbit 1.0
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaRating"
    readonly property var sections: [
        "Basic", "Accessibility v2.25+", "Icons", "Colors", "Floating number",
        "No dimming", "Tooltips", "Sizes", "Readonly and disable", "Native form submit"
    ]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10]

    // ── 交互状态模型（受控：组件只发 valueChanged，宿主写回共享状态，坑位 22）──
    QtObject {
        id: st
        // 01 Basic（Basic.vue 5 例共享 modelValue=3 + Max.vue :max=10）
        property real basicVal: 3
        property real basicVal2: 3
        property int basicMax: 5
        property int basicSig: 0
        // 02 Accessibility v2.25+（WAI-ARIA radiogroup 语义 / roving tabindex）
        property real a11yVal: 3
        property int ariaMode: 0
        property string lastKey: "—"
        // 03 Icons（ArrayIcon / Images / SelectedIcon）
        property real iconVal: 3
        property int iconScheme: 0
        // F-13：仅用几何/星形 Unicode 字形；♡/✎/☺ 等会被系统 emoji 字体接管，
        // 彩色呈现使 NovaRating.tint 失效（详见 docs/USAGE_DEMO_FINDINGS.md）。
        readonly property var schemes: [
            { empty: "☆", full: "★", half: "◐", label: "星" },
            { empty: "◇", full: "◆", half: "◈", label: "菱" },
            { empty: "□", full: "■", half: "◧", label: "方" },
            { empty: "△", full: "▲", half: "◩", label: "角" }
        ]
        // 04 Colors（color=grey + :color-selected 数组 5 色）
        property real colorVal: 4
        property int palette: 0
        readonly property var palettes: [
            { empty: "#9E9E9E", full: "#2E7D32", half: "#66BB6A", label: "绿阶" },
            { empty: "#BDBDBD", full: "#C62828", half: "#EF5350", label: "红阶" },
            { empty: "#90A4AE", full: "#1565C0", half: "#42A5F5", label: "蓝阶" }
        ]
        // 05 Floating number（HalfSelected.vue 三例 max=7 半星 + Reset）
        property real f1: 3.5
        property real f2: 2.5
        property real f3: 4.5
        property int resetCount: 0
        // 06 No dimming（NoDimming.vue model=2.3 no-dimming）
        property real dimVal: 2.5
        property bool noDim: true
        property bool noReset: false
        property int dimTaps: 0
        // 07 Tooltips（SlotTip.vue max=3 + #tip-1/2/3 q-tooltip）
        property real tipVal: 2
        property int tipLang: 0
        property int tipHover: -1
        property bool tipReadonly: true
        readonly property var tipLangs: [
            ["Not bad", "Good", "Very good!"],
            ["还行", "不错", "非常棒"],
            ["1 分", "2 分", "3 分"]
        ]
        // 08 Sizes（StandardSizes.vue xs/sm/md/lg/xl 五档）
        property real sizesVal: 3
        property real sizeVal: 32
        // 09 Readonly and disable（ReadonlyDisable.vue）
        property real roVal: 3
        property bool ro: true
        property bool dis: false
        property int blockedCount: 0
        // 10 Native form submit（NativeForm.vue name=quality + formData）
        property real formVal: 3
        property string form: "(未提交)"
        property int submitCount: 0
    }

    // ── 真实交互函数：按钮 onClicked 与门禁 exercise 走同一条路径（不虚报）──
    function basicBump() {
        st.basicSig++
        st.basicVal = st.basicVal >= st.basicMax ? 1 : st.basicVal + 0.5
    }
    function toggleMax() {
        st.basicMax = st.basicMax === 5 ? 10 : 5
        st.basicVal = Math.min(st.basicVal, st.basicMax)
        st.basicVal2 = Math.min(st.basicVal2, 10)
    }
    function a11yStep(n) {
        st.a11yVal = Math.max(0, Math.min(5, st.a11yVal + n * 0.5))
        st.lastKey = n < 0 ? "←" : "→"
    }
    function a11yEdge(toEnd) {
        st.a11yVal = toEnd ? 5 : 0
        st.lastKey = toEnd ? "End" : "Home"
    }
    function cycleScheme() {
        st.iconScheme = (st.iconScheme + 1) % 4
        st.iconVal = st.iconVal >= 5 ? 1 : st.iconVal + 0.5
    }
    function cyclePalette() {
        st.palette = (st.palette + 1) % 3
        st.colorVal = st.colorVal >= 5 ? 1 : st.colorVal + 1
    }
    function bumpFloat() {
        st.f1 = st.f1 >= 7 ? 0.5 : st.f1 + 0.5
        st.f2 = st.f2 >= 7 ? 0.5 : st.f2 + 0.5
        st.f3 = st.f3 >= 7 ? 0.5 : st.f3 + 0.5
    }
    function resetModels() {
        st.f1 = 3.5
        st.f2 = 2.5
        st.f3 = 4.5
        st.resetCount++
    }
    function toggleDim() {
        st.noDim = !st.noDim
        st.dimTaps++
        st.dimVal = st.dimVal >= 5 ? 0.5 : st.dimVal + 0.5
    }
    function cycleTipLang() {
        st.tipLang = (st.tipLang + 1) % 3
    }
    function simulateHover(i) {
        st.tipHover = i
        rateTips._hoverIndex = i
    }
    function cycleSize() {
        st.sizeVal = st.sizeVal >= 48 ? 20 : st.sizeVal + 4
        st.sizesVal = st.sizesVal >= 5 ? 1 : st.sizesVal + 0.5
    }
    function tryTapRo() {
        // 真调组件方法：readonly/disable 时 tapAt 内部守卫会拦截（F-11/F-12 取证）
        rateRo.tapAt(2, 0.8)
        st.blockedCount++
    }
    function submitForm() {
        st.form = "quality=" + st.formVal
        st.submitCount++
    }
    function resetForm() {
        st.form = "(未提交)"
    }

    // ── 门禁取证钩子：每节「操作前 → 操作 → 操作后」必须有可观测变化 ──────
    function snapshot(idx) {
        switch (idx) {
        case 1: return "v=" + st.basicVal + "/v2=" + st.basicVal2 + "/max=" + st.basicMax + "/sig=" + st.basicSig
        case 2: return "v=" + st.a11yVal + "/aria=" + st.ariaMode + "/key=" + st.lastKey
        case 3: return "scheme=" + st.iconScheme + "/v=" + st.iconVal
        case 4: return "palette=" + st.palette + "/v=" + st.colorVal
        case 5: return "a=" + st.f1 + "/b=" + st.f2 + "/c=" + st.f3 + "/reset=" + st.resetCount
        case 6: return "dim=" + st.noDim + "/noReset=" + st.noReset + "/v=" + st.dimVal + "/taps=" + st.dimTaps
        case 7: return "lang=" + st.tipLang + "/hover=" + st.tipHover + "/v=" + st.tipVal + "/ro=" + st.tipReadonly
        case 8: return "size=" + st.sizeVal + "/v=" + st.sizesVal
        case 9: return "ro=" + st.ro + "/dis=" + st.dis + "/v=" + st.roVal + "/blocked=" + st.blockedCount
        case 10: return "form=" + st.form + "/v=" + st.formVal + "/submit=" + st.submitCount
        default: return ""
        }
    }

    function exercise(idx) {
        switch (idx) {
        case 1:
            page.basicBump()
            page.toggleMax()
            break
        case 2:
            page.a11yStep(1)
            st.ariaMode = (st.ariaMode + 1) % 3
            break
        case 3:
            page.cycleScheme()
            break
        case 4:
            page.cyclePalette()
            break
        case 5:
            page.bumpFloat()
            page.resetModels()
            break
        case 6:
            page.toggleDim()
            st.noReset = !st.noReset
            break
        case 7:
            page.cycleTipLang()
            page.simulateHover((st.tipHover + 2) % 4)
            st.tipVal = st.tipVal >= 3 ? 1 : st.tipVal + 0.5
            break
        case 8:
            page.cycleSize()
            break
        case 9:
            page.tryTapRo()
            st.ro = !st.ro
            break
        case 10:
            page.submitForm()
            break
        }
    }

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

            // 01 · Basic —— Basic.vue 5 例共享 ratingModel=3（不同 size/color/icon）+ Max.vue :max=10
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Basic"
                note: "逐字对标 Basic.vue：5 个 q-rating 共享 v-model=ratingModel(3)，分别 size 1.5/2/2.5/3/3.5em、color red-7/purple-4/brown-5/green-5、icon thumb_up/favorite_border/create/pets/star_border；另对标 Max.vue 的 :max=10 自定义星数。本库用 Unicode 字形直出（离线零资源），点任一星 → valueChanged → 宿主写回 → 全部联动；如实标注 Qt 无 em 档与 MDI 图标，size 为像素。"
                status: "共享值 = " + st.basicVal + " · max = " + st.basicMax + " · Max 例 = " + st.basicVal2 + " · valueChanged 次数 = " + st.basicSig
                Column {
                    width: parent.width
                    spacing: 10
                    Flow {
                        width: parent.width
                        spacing: 14
                        // 5 组不同 icon 对标 Basic.vue 的 thumb_up/favorite_border/create/
                        // pets/star_border；本库用几何字形直出（F-13：避开 emoji 字体接管 tint）
                        NovaRating { size: 22; modelValue: st.basicVal; tint: "#C62828"; icon: "△"; iconSelected: "▲"; iconHalf: "◩"; max: st.basicMax; onValueChanged: function (v) { st.basicVal = v; st.basicSig++ } }
                        NovaRating { size: 28; modelValue: st.basicVal; tint: "#7E57C2"; icon: "◇"; iconSelected: "◆"; iconHalf: "◈"; max: st.basicMax; onValueChanged: function (v) { st.basicVal = v; st.basicSig++ } }
                        NovaRating { size: 34; modelValue: st.basicVal; tint: "#6D4C41"; icon: "□"; iconSelected: "■"; iconHalf: "◧"; max: st.basicMax; onValueChanged: function (v) { st.basicVal = v; st.basicSig++ } }
                        NovaRating { size: 40; modelValue: st.basicVal; tint: "#2E7D32"; icon: "○"; iconSelected: "●"; iconHalf: "◐"; max: st.basicMax; onValueChanged: function (v) { st.basicVal = v; st.basicSig++ } }
                        NovaRating { size: 46; modelValue: st.basicVal; tint: "#1E88E5"; icon: "☆"; iconSelected: "★"; iconHalf: "◐"; max: st.basicMax; onValueChanged: function (v) { st.basicVal = v; st.basicSig++ } }
                    }
                    Row {
                        spacing: 10
                        Text { text: "Custom number of choices (max=10)："; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted); anchors.verticalCenter: parent.verticalCenter }
                        NovaRating { size: 24; modelValue: st.basicVal2; max: 10; icon: "☆"; iconSelected: "★"; iconHalf: "◐"; onValueChanged: function (v) { st.basicVal2 = v } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "+0.5（联动 5 例）"; size: "sm"; onClicked: page.basicBump() }
                        NovaBtn { text: "切换 max 5 / 10"; size: "sm"; variant: "flat"; onClicked: page.toggleMax() }
                        NovaBtn { text: "清零"; size: "sm"; variant: "flat"; onClicked: { st.basicVal = 0; st.basicVal2 = 0; st.basicSig++ } }
                        NovaChip { text: "modelValue=" + st.basicVal; dense: true; outlined: true; tint: "#38E8FF" }
                    }
                }
            }

            // 02 · Accessibility v2.25+ —— WAI-ARIA radiogroup / role=radio / roving tabindex
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Accessibility v2.25+"
                note: "对标官方 Accessibility v2.25+ 说明（该节无 example）：QRating 暴露 WAI-ARIA radio group 模式，星是 role=radio、aria-checked、roving tabindex，支持 ←/→/Home/End。如实标注 Qt Accessible.Role 无 Rating，本库取 Slider（评分=单值连续可调）+ iconAriaLabels 派生逐星可读名；F-11 修复后点击星星会聚焦，键盘链打通。"
                status: "当前值 = " + st.a11yVal + " · 可读名 = " + a11yRate.ariaOf(Math.max(0, Math.min(4, Math.ceil(st.a11yVal) - 1))) + " · 最近按键 = " + st.lastKey + " · 焦点 = " + a11yRate.activeFocus + " · role = Slider（Qt 无 Rating，如实标注）"
                Column {
                    width: parent.width
                    spacing: 10
                    NovaRating {
                        id: a11yRate
                        size: 36
                        modelValue: st.a11yVal
                        a11yLabel: "服务评分"
                        iconAriaLabels: st.ariaMode === 0 ? ["很差", "较差", "一般", "满意", "极好"]
                                      : (st.ariaMode === 1 ? ["Very bad", "Bad", "OK", "Good", "Excellent"] : null)
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.a11yVal = v }
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "← −0.5"; size: "sm"; onClicked: page.a11yStep(-1) }
                        NovaBtn { text: "→ +0.5"; size: "sm"; onClicked: page.a11yStep(1) }
                        NovaBtn { text: "Home (0)"; size: "sm"; variant: "flat"; onClicked: page.a11yEdge(false) }
                        NovaBtn { text: "End (5)"; size: "sm"; variant: "flat"; onClicked: page.a11yEdge(true) }
                        NovaBtn { text: "聚焦验证 (F-11)"; size: "sm"; variant: "flat"; onClicked: a11yRate.forceActiveFocus() }
                    }
                    NovaSegmented {
                        width: 400
                        size: "sm"
                        modelValue: st.ariaMode
                        options: [
                            { label: "中文 labels", value: 0 },
                            { label: "English", value: 1 },
                            { label: "缺省派生", value: 2 }
                        ]
                        a11yLabel: "逐星可读名方案"
                        onValueChanged: function (v) { st.ariaMode = Number(v) }
                    }
                    Text {
                        width: parent.width
                        wrapMode: Text.WordWrap
                        text: "ariaOf(0..4) = [" + a11yRate.ariaOf(0) + ", " + a11yRate.ariaOf(1) + ", " + a11yRate.ariaOf(2) + ", " + a11yRate.ariaOf(3) + ", " + a11yRate.ariaOf(4) + "] · Accessible.role = Slider · readonly = " + a11yRate.readonly
                        font.pixelSize: NovaTheme.fontXS
                        font.family: NovaTheme.fontFamily
                        color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                    }
                }
            }

            // 03 · Icons —— ArrayIcon.vue / Images.vue / SelectedIcon.vue
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Icons"
                note: "逐字对标 3 份示例：SelectedIcon.vue（icon=star_border + icon-selected=star）、ArrayIcon.vue（:icon 数组 4 档各不同图标，max=4）、Images.vue（icon=\"img:https://...\" 图片图标）。如实标注本库 icon/iconSelected/iconHalf 为单一字形字符串，无 :icon 数组与 \"img:\" 图片通道；数组档用 Repeater 4 个单星实例等效呈现，不虚报 1:1。"
                status: "图标方案 = " + st.schemes[st.iconScheme].label + " · 当前值 = " + st.iconVal + " · 三态 = " + st.schemes[st.iconScheme].empty + " / " + st.schemes[st.iconScheme].half + " / " + st.schemes[st.iconScheme].full
                Column {
                    width: parent.width
                    spacing: 10
                    Text { text: "① SelectedIcon.vue · 未选 / 选中 不同图标"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    NovaRating {
                        id: iconMain
                        size: 40
                        modelValue: st.iconVal
                        tint: "#2E7D32"
                        icon: st.schemes[st.iconScheme].empty
                        iconSelected: st.schemes[st.iconScheme].full
                        iconHalf: st.schemes[st.iconScheme].half
                        onValueChanged: function (v) { st.iconVal = v }
                    }
                    Text { text: "② ArrayIcon.vue 等效 · 4 档各不同图标（max=4，本库无数组通道）"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    Row {
                        spacing: 4
                        Repeater {
                            // ArrayIcon.vue 的 4 档各不同图标 → 用 5 个不同几何字形等效
                            // （F-13：不用 emoji，避免系统彩色字体接管 tint）
                            model: ["△", "◇", "□", "○", "☆"]
                            NovaRating {
                                required property string modelData
                                required property int index
                                size: 28
                                max: 1
                                modelValue: st.iconVal >= index + 1 ? 1 : 0
                                readonly: true
                                tint: "#9E9E9E"
                                icon: "·"
                                iconSelected: modelData
                                iconHalf: "◐"
                            }
                        }
                    }
                    Text { text: "③ Images.vue 等效 · 图片图标用字形代（无 img: 通道）"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    NovaRating { size: 34; modelValue: st.iconVal; readonly: true; tint: "#7E57C2"; icon: "◇"; iconSelected: "◆"; iconHalf: "◐" }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "切换图标方案"; size: "sm"; onClicked: page.cycleScheme() }
                        NovaChip { text: st.schemes[st.iconScheme].label; dense: true; outlined: true; tint: "#38E8FF" }
                    }
                }
            }

            // 04 · Colors —— Colors.vue（color=grey + :color-selected 数组 5 色）
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Colors"
                note: "逐字对标 Colors.vue：color=\"grey\" + :color-selected=\"['light-green-3','light-green-6','green','green-9','green-10']\"，未选中仍可用 color。如实标注本库 tint/selectedColor/halfColor 是单一 color，无 :color-selected 数组通道；数组 5 色用 Repeater 5 个单星等效呈现，不虚报 1:1。点星可改值，控件切 3 套配色。"
                status: "配色 = " + st.palettes[st.palette].label + " · 当前值 = " + st.colorVal + " · 未选/半/选中 = " + st.palettes[st.palette].empty + " / " + st.palettes[st.palette].half + " / " + st.palettes[st.palette].full
                Column {
                    width: parent.width
                    spacing: 10
                    NovaRating {
                        size: 40
                        modelValue: st.colorVal
                        tint: st.palettes[st.palette].empty
                        selectedColor: st.palettes[st.palette].full
                        halfColor: st.palettes[st.palette].half
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.colorVal = v }
                    }
                    Text { text: "① Colors.vue 等效 · 每档不同选中色（数组通道不适用）"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    Row {
                        spacing: 4
                        Repeater {
                            model: ["#A5D6A7", "#66BB6A", "#4CAF50", "#2E7D32", "#1B5E20"]
                            NovaRating {
                                required property string modelData
                                required property int index
                                size: 28
                                max: 1
                                modelValue: st.colorVal >= index + 1 ? 1 : 0
                                readonly: true
                                tint: "#BDBDBD"
                                selectedColor: modelData
                                icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                            }
                        }
                    }
                    Text { text: "② 同一评分换配色（tint / halfColor / selectedColor 真实生效）"; font.pixelSize: NovaTheme.fontS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textColor : NovaTheme.textColor) }
                    NovaRating { size: 28; modelValue: st.colorVal; readonly: true; tint: st.palettes[st.palette].empty; selectedColor: st.palettes[st.palette].full; halfColor: st.palettes[st.palette].half; icon: "☆"; iconSelected: "★"; iconHalf: "◐" }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "切换配色"; size: "sm"; onClicked: page.cyclePalette() }
                        NovaChip { text: st.palettes[st.palette].label; dense: true; outlined: true; tint: st.palettes[st.palette].full }
                    }
                }
            }

            // 05 · Floating number —— HalfSelected.vue 三例 max=7 半星 + Reset
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Floating number"
                note: "逐字对标 HalfSelected.vue：3 个 q-rating max=7，v-model 3.5 / 2.3 / 4.5，带 icon-half=star_half，后两例 no-dimming，附 Reset 按钮 resetModels()。如实标注本库数值管道 quantize 到 step 0.5（官方 2.3 → 本库 2.5）；三例 icon-half 用 ◐ 字形。点星改值 / +0.5 / Reset 真实联动。"
                status: "model1 = " + st.f1 + " · model2 = " + st.f2 + " · model3 = " + st.f3 + " · Reset 次数 = " + st.resetCount
                Column {
                    width: parent.width
                    spacing: 10
                    NovaRating { size: 32; max: 7; modelValue: st.f1; tint: "#2E7D32"; icon: "☆"; iconSelected: "★"; iconHalf: "◐"; onValueChanged: function (v) { st.f1 = v } }
                    NovaRating { size: 32; max: 7; modelValue: st.f2; noDimming: true; tint: "#F9A825"; icon: "☆"; iconSelected: "★"; iconHalf: "◐"; onValueChanged: function (v) { st.f2 = v } }
                    NovaRating { size: 32; max: 7; modelValue: st.f3; noDimming: true; tint: "#9E9E9E"; selectedColor: "#C62828"; halfColor: "#EF5350"; icon: "◇"; iconSelected: "◆"; iconHalf: "◈"; onValueChanged: function (v) { st.f3 = v } }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "+0.5（三例）"; size: "sm"; onClicked: page.bumpFloat() }
                        NovaBtn { text: "Reset"; size: "sm"; variant: "flat"; onClicked: page.resetModels() }
                        NovaChip { text: "3.5 / 2.5 / 4.5"; dense: true; outlined: true; tint: "#38E8FF" }
                    }
                }
            }

            // 06 · No dimming —— NoDimming.vue model=2.3 no-dimming
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · No dimming"
                note: "逐字对标 NoDimming.vue：v-model=2.3 + no-dimming，未选中星不降透明度。本库 noDimming 控制未选星 opacity（默认 0.45 / 关闭 1.0），并额外演示 noReset（再点当前值是否清零，Quasar 默认可清零）。左右两例同值对照，控件真实切换。"
                status: "noDimming = " + st.noDim + " · noReset = " + st.noReset + " · 当前值 = " + st.dimVal + " · 操作次数 = " + st.dimTaps
                Column {
                    width: parent.width
                    spacing: 10
                    Row {
                        spacing: 24
                        Column {
                            spacing: 4
                            Text { text: "noDimming: true"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaRating { size: 34; modelValue: st.dimVal; noDimming: true; tint: "#F9A825"; icon: "☆"; iconSelected: "★"; iconHalf: "◐"; onValueChanged: function (v) { st.dimVal = v } }
                        }
                        Column {
                            spacing: 4
                            Text { text: "noDimming: false（默认变暗）"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaRating { size: 34; modelValue: st.dimVal; noDimming: false; tint: "#F9A825"; icon: "☆"; iconSelected: "★"; iconHalf: "◐"; onValueChanged: function (v) { st.dimVal = v } }
                        }
                    }
                    NovaRating {
                        id: dimRate
                        size: 28
                        modelValue: st.dimVal
                        noReset: st.noReset
                        tint: "#1565C0"
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.dimVal = v }
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "切换 noDimming"; size: "sm"; onClicked: page.toggleDim() }
                        NovaBtn { text: "切换 noReset"; size: "sm"; variant: "flat"; onClicked: st.noReset = !st.noReset }
                        NovaChip { text: "noReset=" + st.noReset; dense: true; outlined: true; tint: "#38E8FF" }
                    }
                }
            }

            // 07 · Tooltips —— SlotTip.vue max=3 + #tip-1/2/3 各带 q-tooltip
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Tooltips"
                note: "逐字对标 SlotTip.vue：q-rating max=3，#tip-1/2/3 命名槽各嵌 q-tooltip（Not bad / Good / Very good!）。如实标注 QML 无 Vue 命名槽 / q-tooltip；本库 tips 数组 + tipOf() + 内置气泡（hover 触发），F-12 修复后 readonly 展示态仍能 hover 出气泡。控件「模拟 hover」让离屏门禁也能真实取证。"
                status: "语言 = " + ["English", "中文", "分数"][st.tipLang] + " · hover 星 = " + (st.tipHover + 1) + " · 气泡 = " + (rateTips._hoverIndex >= 0 ? rateTips.tipOf(rateTips._hoverIndex) : "（未悬停）") + " · 值 = " + st.tipVal + " · readonly = " + st.tipReadonly
                Column {
                    width: parent.width
                    spacing: 10
                    NovaRating {
                        id: rateTips
                        size: 40
                        max: 3
                        modelValue: st.tipVal
                        readonly: st.tipReadonly
                        tips: st.tipLangs[st.tipLang]
                        tint: "#1565C0"
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.tipVal = v }
                    }
                    Text {
                        width: parent.width
                        wrapMode: Text.WordWrap
                        text: "tipOf(0..2) = [" + rateTips.tipOf(0) + ", " + rateTips.tipOf(1) + ", " + rateTips.tipOf(2) + "] · 悬停任意星即可见内置气泡（F-12 已修 readonly 死链）"
                        font.pixelSize: NovaTheme.fontXS
                        font.family: NovaTheme.fontFamily
                        color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted)
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "模拟 hover 第 1 星"; size: "sm"; onClicked: page.simulateHover(0) }
                        NovaBtn { text: "第 2 星"; size: "sm"; variant: "flat"; onClicked: page.simulateHover(1) }
                        NovaBtn { text: "第 3 星"; size: "sm"; variant: "flat"; onClicked: page.simulateHover(2) }
                        NovaBtn { text: "切换提示语言"; size: "sm"; variant: "flat"; onClicked: page.cycleTipLang() }
                        NovaBtn { text: "切换 readonly"; size: "sm"; variant: "flat"; onClicked: st.tipReadonly = !st.tipReadonly }
                    }
                }
            }

            // 08 · Sizes —— StandardSizes.vue v-for xs/sm/md/lg/xl
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Sizes"
                note: "逐字对标 StandardSizes.vue：v-for ['xs','sm','md','lg','xl'] 五档 q-rating 共享 v-model=3，icon=stars。如实标注本库 size 是 real 像素（无 xs..xl 字符串档位），五档映射 20/24/32/40/48px；下方附滑块实时改 size。点星改值 / 切档真实联动。"
                status: "size = " + st.sizeVal + "px · 共享值 = " + st.sizesVal + " · 五档 20/24/32/40/48"
                Column {
                    width: parent.width
                    spacing: 10
                    Flow {
                        width: parent.width
                        spacing: 16
                        Repeater {
                            model: [20, 24, 32, 40, 48]
                            NovaRating {
                                required property real modelData
                                size: modelData
                                modelValue: st.sizesVal
                                tint: "#6A1B9A"
                                icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                                onValueChanged: function (v) { st.sizesVal = v }
                            }
                        }
                    }
                    NovaRating {
                        id: sizeMain
                        size: st.sizeVal
                        modelValue: st.sizesVal
                        tint: "#38E8FF"
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.sizesVal = v }
                    }
                    NovaSlider {
                        width: 360; height: 44
                        min: 20; max: 48; step: 4
                        modelValue: st.sizeVal
                        a11yLabel: "星标尺寸"
                        onValueChanged: (v) => st.sizeVal = Number(v)
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "循环切档"; size: "sm"; onClicked: page.cycleSize() }
                        NovaChip { text: st.sizeVal + "px"; dense: true; outlined: true; tint: "#38E8FF" }
                    }
                }
            }

            // 09 · Readonly and disable —— ReadonlyDisable.vue
            DemoCard {
                id: c9
                pal: page.pal
                title: "09 · Readonly and disable"
                note: "逐字对标 ReadonlyDisable.vue：一个 q-rating readonly、一个 disable，共享 v-model=3。如实标注本库 readonly 关取值但保留 hover tips（F-12），disable 同时关交互与 a11y 焦点。控件「尝试点击第 3 星」真调 tapAt()，被守卫时值不变并计数；可切换两态观察。"
                status: "readonly = " + st.ro + " · disable = " + st.dis + " · 当前值 = " + st.roVal + " · 尝试点击次数 = " + st.blockedCount
                Column {
                    width: parent.width
                    spacing: 10
                    Row {
                        spacing: 24
                        Column {
                            spacing: 4
                            Text { text: "readonly"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaRating { size: 30; modelValue: st.roVal; readonly: true; tips: ["只读 1", "只读 2", "只读 3", "只读 4", "只读 5"]; tint: "#FB8C00"; icon: "☆"; iconSelected: "★"; iconHalf: "◐" }
                        }
                        Column {
                            spacing: 4
                            Text { text: "disable"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaRating { size: 30; modelValue: st.roVal; disable: true; tint: "#8E24AA"; icon: "☆"; iconSelected: "★"; iconHalf: "◐" }
                        }
                    }
                    NovaRating {
                        id: rateRo
                        size: 30
                        modelValue: st.roVal
                        readonly: st.ro
                        disable: st.dis
                        tint: "#1565C0"
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.roVal = v }
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "尝试点击第 3 星 (tapAt)"; size: "sm"; onClicked: page.tryTapRo() }
                        NovaBtn { text: "切换 readonly"; size: "sm"; variant: "flat"; onClicked: st.ro = !st.ro }
                        NovaBtn { text: "切换 disable"; size: "sm"; variant: "flat"; onClicked: st.dis = !st.dis }
                        NovaChip { text: "值=" + st.roVal; dense: true; outlined: true; tint: "#38E8FF" }
                    }
                }
            }

            // 10 · Native form submit —— NativeForm.vue q-form + name=quality + formData
            DemoCard {
                id: c10
                pal: page.pal
                title: "10 · Native form submit"
                note: "逐字对标 NativeForm.vue：q-form @submit=onSubmit，q-rating name=\"quality\"，Submit 后把 FormData 的 key=value 列表渲染进 q-card。如实标注 Qt Quick 无原生 <form> / FormData；本库用 name 派生 objectName（nova-rating-quality），宿主序列化出等效提交串。点星改值 / Submit / Reset 真实联动。"
                status: "name = " + rateForm.name + " · objectName = " + rateForm.objectName + " · formData = " + st.form + " · 提交次数 = " + st.submitCount
                Column {
                    width: parent.width
                    spacing: 10
                    NovaRating {
                        id: rateForm
                        name: "quality"
                        size: 36
                        modelValue: st.formVal
                        noDimming: true
                        tint: "#F9A825"
                        icon: "☆"; iconSelected: "★"; iconHalf: "◐"
                        onValueChanged: function (v) { st.formVal = v }
                    }
                    Flow {
                        width: parent.width
                        spacing: 8
                        NovaBtn { text: "Submit"; size: "sm"; onClicked: page.submitForm() }
                        NovaBtn { text: "Reset"; size: "sm"; variant: "flat"; onClicked: page.resetForm() }
                    }
                    Rectangle {
                        visible: st.form !== "(未提交)"
                        width: Math.min(parent.width, 420)
                        height: 54
                        radius: NovaTheme.radiusS
                        color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
                        border.width: 1
                        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
                        Column {
                            anchors.centerIn: parent
                            spacing: 4
                            Text { text: "Submitted form contains the following formData:"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) }
                            NovaChip { text: st.form; dense: true; tint: "#2E7D32" }
                        }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
