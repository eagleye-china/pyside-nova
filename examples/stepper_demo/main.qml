// examples/stepper_demo/main.qml
// NovaStepper · Quasar QStepper Usage 8 节「逐节真交互」标杆页（T114 手写，非生成物）。
// 规格：每节 = 真实 NovaStepper + NovaStep 集合 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QStepper/*.vue（逐字留档
//   output/_qstepper_src/）；节标题逐字对齐 upstream/cache/usage-2.35.5/QStepper.json
//   （8 节 / 13 例；Accessibility v2.25+ 节 examples=0 为说明性用法，如实标注不硬凑）。
// 受控语义（坑位 22）：goTo()/next()/previous() 只发 updateModelValue(var name) 不自写
//   modelValue，宿主在 onUpdateModelValue 写回；currentIndex 由 _indexOfValue(modelValue)
//   派生，_steps 由 _refreshSteps 从 NovaStep 子项筛 isNovaStep 平铺（坑位 28 显式失效）。
//   beforeTransition({newIndex,oldIndex,direction}) 即时发，transition 经 _afterTimer 延迟。
// 如实标注：Quasar md 断点响应式 / dark prop / header-class / keep-alive / Vue 命名槽，
//   本库分别以按钮切 vertical、flat+bordered、宿主色板、NovaStep.prefix / Component
//   message 命名槽等效，不虚报独立 prop 或 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: page
    property var pal: null
    readonly property string componentName: "NovaStepper"
    readonly property var sections: ["Horizontal", "Vertical", "Responsive", "Header navigation",
                                     "Accessibility v2.25+", "Header options", "Style", "Message slot"]
    property var cards: []
    Component.onCompleted: page.cards = [c1, c2, c3, c4, c5, c6, c7, c8]

    // message 命名槽模板（对标 Message slot 例）
    Component {
        id: msgComp
        Rectangle {
            width: parent ? parent.width : 400
            height: parent ? parent.height : 64
            color: (page.pal ? page.pal.surfaceAlt : NovaTheme.surfaceAlt)
            Text {
                anchors.centerIn: parent
                text: "message 命名槽 · 整幅替代头部（当前步 " + st.s8Value + "）"
                font.pixelSize: NovaTheme.fontS
                font.family: NovaTheme.fontFamily
                color: (page.pal ? page.pal.textColor : NovaTheme.textColor)
            }
        }
    }

    // ── 交互状态模型（受控：组件只发信号，宿主写回，坑位 22）──
    QtObject {
        id: st
        property var s1Value: "1"             // 01 Horizontal
        property int s1Writes: 0
        property int s1Trans: 0
        property string s1Dir: "-"
        property var s2Value: "v1"            // 02 Vertical
        property int s2Writes: 0
        property bool s3Vertical: false       // 03 Responsive（按钮等效断点）
        property var s3Value: "r1"
        property int s3Writes: 0
        property bool s4HeaderNav: true       // 04 Header navigation
        property bool s4Step2Nav: true
        property var s4Value: "n1"
        property int s4Writes: 0
        property int s5A11y: 0                // 05 Accessibility v2.25+
        property int s6Step: 0                // 06 Header options（3 例档）
        property var s6Value: "h1"
        property int s6Writes: 0
        readonly property var s6Name: ["alternativeLabels", "contracted", "stepError"]
        property int s7Step: 0                // 07 Style（4 例档）
        property var s7Value: "y1"
        property int s7Writes: 0
        readonly property var s7Name: ["coloring", "forceDark(等效)", "headerClass(等效)", "prefix"]
        property bool s8UseMsg: false         // 08 Message slot
        property var s8Value: "m1"
        property int s8Writes: 0
    }

    // ── 逐节真实交互函数：节内按钮与门禁 exercise 走同一条路径（不虚报）──
    function s1Next() { sp1.next() }
    function s1Prev() { sp1.previous() }
    function s1GoTo(n) { sp1.goTo(n) }
    function s2Next() { sp2.next() }
    function s2GoTo(n) { sp2.goTo(n) }
    function s3Switch() { st.s3Vertical = !st.s3Vertical; sp3.next() }
    function s4SwitchNav() { st.s4HeaderNav = !st.s4HeaderNav }
    function s4SwitchStep2() { st.s4Step2Nav = !st.s4Step2Nav }
    function s4GoTo(n) { sp4.goTo(n) }
    function s5CycleA11y() { st.s5A11y = (st.s5A11y + 1) % 3 }
    function s6Next() { st.s6Step = (st.s6Step + 1) % st.s6Name.length; sp6.next() }
    function s7Next() { st.s7Step = (st.s7Step + 1) % st.s7Name.length; sp7.next() }
    function s8SwitchMsg() { st.s8UseMsg = !st.s8UseMsg; sp8.next() }

    // ── 门禁取证钩子：逐节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "value=" + st.s1Value + "/writes=" + st.s1Writes + "/trans=" + st.s1Trans
                      + "/dir=" + st.s1Dir + "/index=" + sp1.currentIndex + "/count=" + sp1.count
        case 2: return "value=" + st.s2Value + "/writes=" + st.s2Writes
                      + "/index=" + sp2.currentIndex + "/vertical=" + sp2.vertical + "/headerH=" + sp2.headerH
        case 3: return "vertical=" + st.s3Vertical + "/value=" + st.s3Value
                      + "/writes=" + st.s3Writes + "/index=" + sp3.currentIndex
        case 4: return "headerNav=" + st.s4HeaderNav + "/step2Nav=" + st.s4Step2Nav
                      + "/value=" + st.s4Value + "/writes=" + st.s4Writes + "/index=" + sp4.currentIndex
        case 5: return "a11y=" + st.s5A11y + "/label=" + sp5.a11yLabel
        case 6: return "opt=" + st.s6Name[st.s6Step] + "/step=" + st.s6Step
                      + "/value=" + st.s6Value + "/writes=" + st.s6Writes
                      + "/altLabels=" + sp6.alternativeLabels + "/contracted=" + sp6.contracted
        case 7: return "style=" + st.s7Name[st.s7Step] + "/step=" + st.s7Step
                      + "/value=" + st.s7Value + "/writes=" + st.s7Writes
                      + "/flat=" + sp7.flat + "/bordered=" + sp7.bordered
                      + "/caps=" + JSON.stringify(ystep.t38CapsNovaStep)
        case 8: return "message=" + st.s8UseMsg + "/value=" + st.s8Value
                      + "/writes=" + st.s8Writes + "/index=" + sp8.currentIndex
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: page.s1Next(); break
        case 2: page.s2Next(); break
        case 3: page.s3Switch(); break
        case 4: page.s4SwitchNav(); page.s4GoTo(1); break
        case 5: page.s5CycleA11y(); break
        case 6: page.s6Next(); break
        case 7: page.s7Next(); break
        case 8: page.s8SwitchMsg(); break
        }
        return snapshot(idx)
    }

    // ── 演练条：8 节 = 8 个演练按钮，与 exercise(idx) 同路径 ──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 60
        color: (page.pal ? page.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (page.pal ? page.pal.outline : NovaTheme.outline)
        z: 2
        Flow {
            anchors.centerIn: parent
            width: parent.width - 16
            spacing: 5
            Repeater {
                model: 8
                NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: page.exercise(index + 1) }
            }
        }
    }

    Flickable {
        id: flick
        objectName: "demoFlick"
        anchors { left: parent.left; right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: 62 }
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

            // 01 · Horizontal —— 水平步骤 + next/previous/goTo + beforeTransition
            DemoCard {
                id: c1
                pal: page.pal
                title: "01 · Horizontal"
                note: "逐字对标 Horizontal 例：水平头部 + 步骤内容 + 上一步/下一步导航。本库 goTo()/next()/previous() 只发 updateModelValue(var name)，宿主写回后 currentIndex 由 _indexOfValue(modelValue) 派生；beforeTransition 的 direction(next/prev) 真实读回。"
                status: "modelValue=" + st.s1Value + " · index=" + sp1.currentIndex + "/" + sp1.count
                      + " · 写回=" + st.s1Writes + " · beforeTransition=" + st.s1Trans + "/" + st.s1Dir
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp1
                        width: parent.width
                        height: 210
                        modelValue: st.s1Value
                        onUpdateModelValue: function (name) { st.s1Value = name; st.s1Writes++ }
                        onBeforeTransition: function (info) { st.s1Trans++; st.s1Dir = info.direction }
                        NovaStep { name: "1"; title: "Step 1"; caption: "Account"; Text { text: "① Horizontal · 步骤 1 内容"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "2"; title: "Step 2"; caption: "Profile"; done: true; Text { text: "② 已完成步显示 done 图标"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "3"; title: "Step 3"; caption: "Review"; Text { text: "③ 最后一步"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        navigation: NovaStepperNavigation {
                            NovaBtn { text: "previous()"; size: "sm"; variant: "flat"; onClicked: page.s1Prev() }
                            NovaBtn { text: "next()"; size: "sm"; onClicked: page.s1Next() }
                        }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "goTo(0)"; size: "sm"; variant: "flat"; onClicked: page.s1GoTo(0) }
                        NovaBtn { text: "goTo(2)"; size: "sm"; variant: "flat"; onClicked: page.s1GoTo(2) }
                        NovaChip { text: "index=" + sp1.currentIndex; dense: true; outlined: true }
                    }
                }
            }

            // 02 · Vertical —— vertical 属性 + headerH 派生
            DemoCard {
                id: c2
                pal: page.pal
                title: "02 · Vertical"
                note: "逐字对标 Vertical 例：垂直头部栈 + 内容区。本库 vertical=true 时 headerH 派生为 count×56（contracted 时 44），内容区 strip.y 随 currentIndex 平移；_steps 平铺后 _layout 给每步赋同尺寸。"
                status: "modelValue=" + st.s2Value + " · index=" + sp2.currentIndex
                      + " · vertical=" + sp2.vertical + " · headerH=" + sp2.headerH + " · 写回=" + st.s2Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp2
                        width: parent.width
                        height: 240
                        vertical: true
                        modelValue: st.s2Value
                        onUpdateModelValue: function (name) { st.s2Value = name; st.s2Writes++ }
                        NovaStep { name: "v1"; title: "Vertical 1"; caption: "First"; Text { text: "垂直步骤 1"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "v2"; title: "Vertical 2"; caption: "Second"; Text { text: "垂直步骤 2"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "v3"; title: "Vertical 3"; caption: "Third"; Text { text: "垂直步骤 3"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "next()"; size: "sm"; onClicked: page.s2Next() }
                        NovaBtn { text: "goTo(0)"; size: "sm"; variant: "flat"; onClicked: page.s2GoTo(0) }
                        NovaBtn { text: "goTo(2)"; size: "sm"; variant: "flat"; onClicked: page.s2GoTo(2) }
                    }
                }
            }

            // 03 · Responsive —— 断点以按钮切 vertical 等效
            DemoCard {
                id: c3
                pal: page.pal
                title: "03 · Responsive"
                note: "逐字对标 Responsive 例（md 断点以下转垂直）。本库无 CSS 断点体系，以按钮在 horizontal / vertical 间切换等效（如实标注，不虚报响应式 prop）；切换同时 next() 触发受控写回，状态行可读回 vertical 与 index。"
                status: "vertical=" + st.s3Vertical + " · modelValue=" + st.s3Value
                      + " · index=" + sp3.currentIndex + " · 写回=" + st.s3Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp3
                        width: parent.width
                        height: 210
                        vertical: st.s3Vertical
                        modelValue: st.s3Value
                        onUpdateModelValue: function (name) { st.s3Value = name; st.s3Writes++ }
                        NovaStep { name: "r1"; title: "Responsive 1"; Text { text: "窗口窄时垂直"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "r2"; title: "Responsive 2"; Text { text: "窗口宽时水平"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "r3"; title: "Responsive 3"; Text { text: "内容随步骤切换"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 horizontal/vertical + next()"; size: "sm"; onClicked: page.s3Switch() }
                        NovaChip { text: sp3.vertical ? "vertical" : "horizontal"; dense: true; outlined: true }
                    }
                }
            }

            // 04 · Header navigation —— headerNav 总开关 × 步骤级 headerNav × disable
            DemoCard {
                id: c4
                pal: page.pal
                title: "04 · Header navigation"
                note: "逐字对标 Linear navigation / Non-linear header navigation 两例。本库 _goToStep 受 headerNav 总开关 × NovaStep.headerNav × disable 三重约束（navOk），非当前步才可点；goTo() 为程序化导航，不受头部开关限制。"
                status: "headerNav=" + st.s4HeaderNav + " · step2.headerNav=" + st.s4Step2Nav
                      + " · modelValue=" + st.s4Value + " · index=" + sp4.currentIndex + " · 写回=" + st.s4Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp4
                        width: parent.width
                        height: 210
                        headerNav: st.s4HeaderNav
                        modelValue: st.s4Value
                        onUpdateModelValue: function (name) { st.s4Value = name; st.s4Writes++ }
                        NovaStep { name: "n1"; title: "Nav 1"; Text { text: "点击头部可跳转"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "n2"; title: "Nav 2"; headerNav: st.s4Step2Nav; Text { text: "步骤级 headerNav 可单独关闭"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "n3"; title: "Nav 3"; Text { text: "第三步"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切总开关"; size: "sm"; onClicked: page.s4SwitchNav() }
                        NovaBtn { text: "切第 2 步开关"; size: "sm"; variant: "flat"; onClicked: page.s4SwitchStep2() }
                        NovaBtn { text: "goTo(1)"; size: "sm"; variant: "flat"; onClicked: page.s4GoTo(1) }
                    }
                }
            }

            // 05 · Accessibility v2.25+ —— a11yLabel / Accessible.role（examples=0 说明性）
            DemoCard {
                id: c5
                pal: page.pal
                title: "05 · Accessibility v2.25+"
                note: "逐字对标 Accessibility v2.25+ 节（上游 examples=0，为说明性用法，如实标注不硬凑）。本库 NovaStepper 为 Accessible.Grouping + a11yLabel 可读名覆盖，NovaStepperNavigation 同款；按钮循环 a11yLabel 三档并读回 Accessible.name。"
                status: "a11y 档=" + st.s5A11y + " · a11yLabel=" + sp5.a11yLabel
                      + " · Accessible.name=" + sp5.Accessible.name
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp5
                        width: parent.width
                        height: 200
                        a11yLabel: ["", "Stepper: 账户开通向导", "向导：三步完成配置"][st.s5A11y]
                        modelValue: "a1"
                        NovaStep { name: "a1"; title: "A11y 1"; a11yLabel: "第一步：账户"; Text { text: "Accessible.Grouping + 可读名覆盖"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "a2"; title: "A11y 2"; Text { text: "第二步"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 a11yLabel"; size: "sm"; onClicked: page.s5CycleA11y() }
                        NovaChip { text: "examples=0（说明性用法）"; dense: true; outlined: true }
                    }
                }
            }

            // 06 · Header options —— alternativeLabels / contracted / error 信号
            DemoCard {
                id: c6
                pal: page.pal
                title: "06 · Header options"
                note: "逐字对标 Alternative labels / Contracted / Signaling step error 三例。本库 alternativeLabels 使图标上文案下（仅水平）、contracted 令头部只画圆点、NovaStep.error + errorIcon/errorColor 触发错误态（_stateIcon 优先级 active > error > done）；逐档切换并 next() 写回。"
                status: "档=" + st.s6Name[st.s6Step] + " · altLabels=" + sp6.alternativeLabels
                      + " · contracted=" + sp6.contracted + " · error=" + hstep.error
                      + " · index=" + sp6.currentIndex + " · 写回=" + st.s6Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp6
                        width: parent.width
                        height: 210
                        alternativeLabels: st.s6Step === 0
                        contracted: st.s6Step === 1
                        modelValue: st.s6Value
                        onUpdateModelValue: function (name) { st.s6Value = name; st.s6Writes++ }
                        NovaStep { name: "h1"; title: "Option 1"; prefix: "1"; Text { text: "头部选项档 " + st.s6Name[st.s6Step]; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { id: hstep; name: "h2"; title: "Option 2"; prefix: "2"; error: st.s6Step === 2; Text { text: "error=true 时 errorIcon/errorColor 生效"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "h3"; title: "Option 3"; prefix: "3"; Text { text: "第三步"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切档 + next()"; size: "sm"; onClicked: page.s6Next() }
                        NovaChip { text: st.s6Name[st.s6Step]; dense: true; outlined: true }
                    }
                }
            }

            // 07 · Style —— coloring / dark 等效 / header-class 等效 / prefix
            DemoCard {
                id: c7
                pal: page.pal
                title: "07 · Style"
                note: "逐字对标 Coloring / Force dark mode / Header class / Step prefix 四例。本库无 dark prop 与 CSS header-class，以 flat+bordered 与宿主色板的深色容器等效；coloring 用 activeColor/doneColor/inactiveColor 颜色值，prefix 用 NovaStep.prefix 圆点编号。t38CapsNovaStep 只读镜像真实读回 4 个能力位。"
                status: "档=" + st.s7Name[st.s7Step] + " · flat=" + sp7.flat
                      + " · bordered=" + sp7.bordered + " · prefix=" + ystep.prefix
                      + " · index=" + sp7.currentIndex + " · 镜像=" + JSON.stringify(ystep.t38CapsNovaStep)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp7
                        width: parent.width
                        height: 210
                        flat: st.s7Step === 1 || st.s7Step === 2
                        bordered: st.s7Step === 2
                        activeColor: st.s7Step === 0 ? "#EF6C00" : NovaTheme.primary
                        doneColor: st.s7Step === 0 ? "#26A69A" : NovaTheme.primary
                        inactiveColor: st.s7Step === 0 ? "#8E24AA" : NovaTheme.textMuted
                        modelValue: st.s7Value
                        onUpdateModelValue: function (name) { st.s7Value = name; st.s7Writes++ }
                        NovaStep { id: ystep; name: "y1"; title: "Style 1"; prefix: st.s7Step === 3 ? "A" : "1"; Text { text: "样式档 " + st.s7Name[st.s7Step]; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "y2"; title: "Style 2"; prefix: st.s7Step === 3 ? "B" : "2"; done: true; Text { text: "第二步"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "y3"; title: "Style 3"; prefix: st.s7Step === 3 ? "C" : "3"; Text { text: "第三步"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切样式档 + next()"; size: "sm"; onClicked: page.s7Next() }
                        NovaChip { text: st.s7Name[st.s7Step]; dense: true; outlined: true }
                    }
                }
            }

            // 08 · Message slot —— message Component 命名槽
            DemoCard {
                id: c8
                pal: page.pal
                title: "08 · Message slot"
                note: "逐字对标 Message slot with fixed height steps 例。本库 message 为 property Component 命名槽，设置时由 Loader 整幅替代头部（headStack.visible=false），未设置时走默认头部条目；按钮在两者间切换并 next() 写回。"
                status: "message=" + st.s8UseMsg + " · modelValue=" + st.s8Value
                      + " · index=" + sp8.currentIndex + " · 写回=" + st.s8Writes
                Column {
                    width: parent.width
                    spacing: 8
                    NovaStepper {
                        id: sp8
                        width: parent.width
                        height: 210
                        message: st.s8UseMsg ? msgComp : null
                        modelValue: st.s8Value
                        onUpdateModelValue: function (name) { st.s8Value = name; st.s8Writes++ }
                        NovaStep { name: "m1"; title: "Message 1"; Text { text: "固定高度步骤 1"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "m2"; title: "Message 2"; Text { text: "固定高度步骤 2"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                        NovaStep { name: "m3"; title: "Message 3"; Text { text: "固定高度步骤 3"; font.pixelSize: NovaTheme.fontXS; font.family: NovaTheme.fontFamily; color: (page.pal ? page.pal.textMuted : NovaTheme.textMuted) } }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "切 message 槽 + next()"; size: "sm"; onClicked: page.s8SwitchMsg() }
                        NovaChip { text: st.s8UseMsg ? "message=Component" : "message=null"; dense: true; outlined: true }
                    }
                }
            }

            Item { width: 1; height: 8 }
        }
    }
}
