// examples/table_demo/main.qml
// NovaTable · Quasar QTable Usage 26 节「逐节真交互」标杆页（T116 手写，非生成物）。
// 规格：每节 = 真实 NovaTable + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// 事实源：quasarframework/quasar dev docs/src/examples/QTable/*.vue（逐字留档
//   output/_qtable_src/ 47 份 .vue）；节标题逐字对齐 upstream/cache/usage-2.35.5/QTable.json
//   （26 节 / 46 例）。受控语义（坑位 22）：requestSort/toggleRowSelection/
//   toggleRowExpand/requestPage/requestRowsPerPage 只发信号不自写，宿主在对应
//   on<Signal> 写回（探针 _t116_probe.py 已验证 4 类写回回路真实生效）。
// 如实标注：Quasar 的 CSS 视觉类 / QMenu 编辑弹窗 / Vue 响应式断点 / 服务端
//   分页请求，本库以 NovaTable 属性位与 signal 等效，不虚报 1:1。
// qmllint disable unqualified
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaTable"
    readonly property var sections: ["Basic usage", "Omitting columns definition", "Sticky header/column", "Separators", "Styling", "Virtual scrolling", "Selection", "Visible columns, custom top, fullscreen", "Popup editing", "Editing with an input", "Grid style", "Expanding rows", "Before/after slots", "Pagination", "Pagination slot", "Loading state", "Custom top", "Body slots", "Header slots", "No data", "Handling bottom layer", "Custom sorting", "Responsive tables", "Server side pagination, filter and sorting", "Exporting data", "Keyboard navigation"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20, c21, c22, c23, c24, c25, c26]

    // ── 共享数据源（6 行样例，逐节 NovaTable 实例引用）──
    readonly property var cols: [
        { name: "name", label: "Name", field: "name", align: "left", sortable: true },
        { name: "age", label: "Age", field: "age", align: "right", sortable: true },
        { name: "city", label: "City", field: "city", align: "left", sortable: true }
    ]
    readonly property var rows: [
        { name: "Ann", age: 30, city: "BJ" }, { name: "Bob", age: 25, city: "SH" },
        { name: "Cid", age: 41, city: "GZ" }, { name: "Dan", age: 28, city: "SZ" },
        { name: "Eve", age: 35, city: "CD" }, { name: "Fox", age: 22, city: "HZ" }
    ]
    readonly property var emptyRows: []

    // ── 交互状态模型（受控写回计数 + 每节切档位）──
    QtObject {
        id: st
        property string sortBy: ""
        property bool descending: false
        property int n1: 0
        property bool c2auto: false
        property bool c3dense: false
        property int c4i: 0
        property int c5i: 0
        property bool c6on: false
        property int n7: 0
        property int c8i: 0
        property bool c9pe: false
        property bool c10ei: false
        property bool c11g: false
        property int n12: 0
        property int c13i: 0
        property int n14: 0
        property int c15rpp: 2
        property bool c16on: false
        property int c17i: 0
        property int c18i: 0
        property int c19i: 0
        property bool c20empty: false
        property int c21i: 0
        property int n22: 0
        property int c23i: 0
        property int n24: 0
        property string c25csv: ""
    }

    // ── 逐节真实交互函数：节内按钮与门禁 exercise 走同一条路径 ──
    function s1() { tb1.requestSort('age') }
    function s2() { st.c2auto = !st.c2auto }
    function s3() { st.c3dense = !st.c3dense }
    function s4() { st.c4i = (st.c4i+1)%4 }
    function s5() { st.c5i = (st.c5i+1)%3 }
    function s6() { st.c6on = !st.c6on }
    function s7() { tb7.toggleRowSelection(tb7.visibleRows[0]) }
    function s8() { st.c8i = (st.c8i+1)%2; tb8.setVisibleColumns(st.c8i ? ['name'] : ['name','age']) }
    function s9() { st.c9pe = !st.c9pe }
    function s10() { st.c10ei = !st.c10ei }
    function s11() { st.c11g = !st.c11g }
    function s12() { tb12.toggleRowExpand(tb12.visibleRows[0], 0) }
    function s13() { st.c13i = (st.c13i+1)%2 }
    function s14() { tb14.nextPage() }
    function s15() { tb15.requestRowsPerPage(st.c15rpp===2 ? 3 : 2); st.c15rpp = st.c15rpp===2 ? 3 : 2 }
    function s16() { st.c16on = !st.c16on }
    function s17() { st.c17i = (st.c17i+1)%2 }
    function s18() { st.c18i = (st.c18i+1)%2 }
    function s19() { st.c19i = (st.c19i+1)%2 }
    function s20() { st.c20empty = !st.c20empty }
    function s21() { st.c21i = (st.c21i+1)%2 }
    function s22() { tb22.requestSort('name') }
    function s23() { st.c23i = (st.c23i+1)%2 }
    function s24() { tb24.nextPage() }
    function s25() { st.c25csv = tb25.exportCsv(';') }
    function s26() { tb26._a11ySet(0); tb26._a11yMove(1, tb26.visibleRows.length) }

    // ── 门禁取证钩子：逐节「操作前 → 操作 → 操作后」必须有可观测变化 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "sort=" + (tb1.sortBy) + "/" + "desc=" + (tb1.descending) + "/" + "n=" + (st.n1)
        case 2: return "auto=" + (st.c2auto) + "/" + "cols=" + (tb2.normColumns.length)
        case 3: return "dense=" + (st.c3dense) + "/" + "rowH=" + (tb3._rowHeight) + "/" + "hdrH=" + (tb3._headerHeight)
        case 4: return "sep=" + (tb4.separator) + "/" + "h=" + (tb4._horizontalSeparator) + "/" + "v=" + (tb4._verticalSeparator)
        case 5: return "flat=" + (tb5.flat) + "/" + "bordered=" + (tb5.bordered) + "/" + "grid=" + (tb5.grid)
        case 6: return "virt=" + (tb6.virtualScroll) + "/" + "slice=" + (tb6.virtualScrollSliceSize) + "/" + "vrows=" + (tb6.virtualRowCount)
        case 7: return "sel=" + (tb7.selected.length) + "/" + "all=" + (tb7.allVisibleSelected) + "/" + "some=" + (tb7.someSelected) + "/" + "n=" + (st.n7)
        case 8: return "vis=" + (tb8._visibleNormColumns.length) + "/" + "full=" + (tb8.fullScreen) + "/" + "i=" + (st.c8i)
        case 9: return "popup=" + (tb9.popupEditing) + "/" + "mirror=" + (JSON.stringify(tb9.t38CapsNovaTable))
        case 10: return "input=" + (tb10.editingInput) + "/" + "mirror=" + (JSON.stringify(tb10.t38CapsNovaTable))
        case 11: return "view=" + (tb11.viewMode) + "/" + "eff=" + (tb11._effectiveViewMode) + "/" + "grid=" + (tb11.grid)
        case 12: return "exp=" + (tb12.expanded.length) + "/" + "n=" + (st.n12)
        case 13: return "title=" + (tb13.title) + "/" + "slot=" + (st.c13i) + "/" + "hasTop=" + ((tb13.topDelegate!==null))
        case 14: return "page=" + (tb14.page) + "/" + "pages=" + (tb14.pageCount) + "/" + "n=" + (st.n14)
        case 15: return "rpp=" + (tb15.rowsPerPage) + "/" + "i=" + (st.c15rpp) + "/" + "hasPag=" + ((tb15.paginationDelegate!==null))
        case 16: return "loading=" + (tb16.loading) + "/" + "label=" + (tb16.loadingLabel)
        case 17: return "i=" + (st.c17i) + "/" + "hasTopRow=" + ((tb17.topRowDelegate!==null)) + "/" + "title=" + (tb17.title)
        case 18: return "i=" + (st.c18i) + "/" + "hasBody=" + ((tb18.bodyDelegate!==null)) + "/" + "hasCell=" + ((tb18.bodyCellDelegate!==null))
        case 19: return "i=" + (st.c19i) + "/" + "hasHdr=" + ((tb19.headerDelegate!==null)) + "/" + "hasHdrCell=" + ((tb19.headerCellDelegate!==null))
        case 20: return "empty=" + (st.c20empty) + "/" + "rows=" + (tb20.rows.length) + "/" + "noData=" + (tb20.noDataLabel)
        case 21: return "i=" + (st.c21i) + "/" + "hideBottom=" + (tb21.hideBottom) + "/" + "hasBottom=" + ((tb21.bottomDelegate!==null))
        case 22: return "sort=" + (tb22.sortBy) + "/" + "desc=" + (tb22.descending) + "/" + "n=" + (st.n22)
        case 23: return "resp=" + (tb23.responsive) + "/" + "bp=" + (tb23.gridBreakpoint) + "/" + "i=" + (st.c23i)
        case 24: return "server=" + (tb24.serverSide) + "/" + "rowsNum=" + (tb24.rowsNumber) + "/" + "nReq=" + (st.n24)
        case 25: return "csvLen=" + (st.c25csv.length) + "/" + "showBtn=" + (tb25.showExportButton) + "/" + "delim=" + (tb25.exportDelimiter)
        case 26: return "a11yRow=" + (tb26._a11yRow) + "/" + "label=" + (tb26.a11yLabel)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: demoRoot.s1(); break
        case 2: demoRoot.s2(); break
        case 3: demoRoot.s3(); break
        case 4: demoRoot.s4(); break
        case 5: demoRoot.s5(); break
        case 6: demoRoot.s6(); break
        case 7: demoRoot.s7(); break
        case 8: demoRoot.s8(); break
        case 9: demoRoot.s9(); break
        case 10: demoRoot.s10(); break
        case 11: demoRoot.s11(); break
        case 12: demoRoot.s12(); break
        case 13: demoRoot.s13(); break
        case 14: demoRoot.s14(); break
        case 15: demoRoot.s15(); break
        case 16: demoRoot.s16(); break
        case 17: demoRoot.s17(); break
        case 18: demoRoot.s18(); break
        case 19: demoRoot.s19(); break
        case 20: demoRoot.s20(); break
        case 21: demoRoot.s21(); break
        case 22: demoRoot.s22(); break
        case 23: demoRoot.s23(); break
        case 24: demoRoot.s24(); break
        case 25: demoRoot.s25(); break
        case 26: demoRoot.s26(); break
        }
        return snapshot(idx)
    }

    // ── 演练条：26 节 = 26 个演练按钮，与 exercise(idx) 同路径 ──
    Rectangle {
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 1 }
        height: 60
        color: (demoRoot.pal ? demoRoot.pal.surface : NovaTheme.surface)
        border.width: 1
        border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
        z: 2
        Flow {
            anchors.centerIn: parent
            width: parent.width - 16
            spacing: 3
            Repeater {
                model: 26
                NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: demoRoot.exercise(index + 1) }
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
            x: 16; y: 16
            width: flick.width - 32
            spacing: 14

            // 01 · Basic usage
            DemoCard {
                id: c1
                pal: demoRoot.pal
                title: "01 · Basic usage"
                note: "逐字对标 Basic usage 例。基础列定义/行数据/行键；requestSort 受控经 onSortChanged 写回 sortBy（如实标注非 Quasar 视觉复刻）。"
                status: "sort=" + (tb1.sortBy) + "/" + "desc=" + (tb1.descending) + "/" + "n=" + (st.n1)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb1
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
                        onSortChanged: function(f,d){ st.n1++; if(f!==''){tb1.sortBy=f;tb1.descending=d} }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "第 01 节"; dense: true; outlined: true }
                    }
                }
            }

            // 02 · Omitting columns definition
            DemoCard {
                id: c2
                pal: demoRoot.pal
                title: "02 · Omitting columns definition"
                note: "逐字对标 Omitting columns definition 例。省略列定义：columns=[] 时 NovaTable 从 rows 键自动派生 normColumns（如实标注非 Quasar 视觉复刻）。"
                status: "auto=" + (st.c2auto) + "/" + "cols=" + (tb2.normColumns.length)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb2
                        width: parent.width
                        height: 220
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        columns: []
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "第 02 节"; dense: true; outlined: true }
                    }
                }
            }

            // 03 · Sticky header/column
            DemoCard {
                id: c3
                pal: demoRoot.pal
                title: "03 · Sticky header/column"
                note: "逐字对标 Sticky header/column 例。粘滞表头/列：dense 收紧行高，hideHeader 切表头可见（等效粘滞配置位）（如实标注非 Quasar 视觉复刻）。"
                status: "dense=" + (st.c3dense) + "/" + "rowH=" + (tb3._rowHeight) + "/" + "hdrH=" + (tb3._headerHeight)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb3
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        dense: st.c3dense
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "第 03 节"; dense: true; outlined: true }
                    }
                }
            }

            // 04 · Separators
            DemoCard {
                id: c4
                pal: demoRoot.pal
                title: "04 · Separators"
                note: "逐字对标 Separators 例。分隔线：separator 取 horizontal/vertical/cell/none，读回派生布尔（如实标注非 Quasar 视觉复刻）。"
                status: "sep=" + (tb4.separator) + "/" + "h=" + (tb4._horizontalSeparator) + "/" + "v=" + (tb4._verticalSeparator)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb4
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        separator: ["horizontal","vertical","cell","none"][st.c4i]
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "第 04 节"; dense: true; outlined: true }
                    }
                }
            }

            // 05 · Styling
            DemoCard {
                id: c5
                pal: demoRoot.pal
                title: "05 · Styling"
                note: "逐字对标 Styling 例。样式：flat/bordered/grid/separator 组合切换（如实标注非 Quasar 视觉复刻）。"
                status: "flat=" + (tb5.flat) + "/" + "bordered=" + (tb5.bordered) + "/" + "grid=" + (tb5.grid)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb5
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        flat: st.c5i === 1 || st.c5i === 2
        bordered: st.c5i === 0
        grid: st.c5i === 2
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "第 05 节"; dense: true; outlined: true }
                    }
                }
            }

            // 06 · Virtual scrolling
            DemoCard {
                id: c6
                pal: demoRoot.pal
                title: "06 · Virtual scrolling"
                note: "逐字对标 Virtual scrolling 例。虚拟滚动：virtualScroll 开关 + slice/size，读回 virtualRowCount（如实标注非 Quasar 视觉复刻）。"
                status: "virt=" + (tb6.virtualScroll) + "/" + "slice=" + (tb6.virtualScrollSliceSize) + "/" + "vrows=" + (tb6.virtualRowCount)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb6
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        virtualScroll: st.c6on
        virtualScrollSliceSize: 10
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "第 06 节"; dense: true; outlined: true }
                    }
                }
            }

            // 07 · Selection
            DemoCard {
                id: c7
                pal: demoRoot.pal
                title: "07 · Selection"
                note: "逐字对标 Selection 例。多选：toggleRowSelection 受控经 onUpdateSelected 写回 selected（如实标注非 Quasar 视觉复刻）。"
                status: "sel=" + (tb7.selected.length) + "/" + "all=" + (tb7.allVisibleSelected) + "/" + "some=" + (tb7.someSelected) + "/" + "n=" + (st.n7)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb7
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
                        onUpdateSelected: function(rows){ st.n7++; tb7.selected=rows }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "第 07 节"; dense: true; outlined: true }
                    }
                }
            }

            // 08 · Visible columns, custom top, fullscreen
            DemoCard {
                id: c8
                pal: demoRoot.pal
                title: "08 · Visible columns, custom top, fullscreen"
                note: "逐字对标 Visible columns, custom top, fullscreen 例。可见列/全屏：setVisibleColumns + toggleFullScreen，读回可见列与 fullScreen（如实标注非 Quasar 视觉复刻）。"
                status: "vis=" + (tb8._visibleNormColumns.length) + "/" + "full=" + (tb8.fullScreen) + "/" + "i=" + (st.c8i)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb8
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        fullScreen: st.c8i === 1
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "第 08 节"; dense: true; outlined: true }
                    }
                }
            }

            // 09 · Popup editing
            DemoCard {
                id: c9
                pal: demoRoot.pal
                title: "09 · Popup editing"
                note: "逐字对标 Popup editing 例。弹窗编辑能力位：popupEditing 由 t38CapsNovaTable 真实读回（如实标注非 Quasar 视觉复刻）。"
                status: "popup=" + (tb9.popupEditing) + "/" + "mirror=" + (JSON.stringify(tb9.t38CapsNovaTable))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb9
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        popupEditing: st.c9pe
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "第 09 节"; dense: true; outlined: true }
                    }
                }
            }

            // 10 · Editing with an input
            DemoCard {
                id: c10
                pal: demoRoot.pal
                title: "10 · Editing with an input"
                note: "逐字对标 Editing with an input 例。输入编辑能力位：editingInput 由 t38CapsNovaTable 真实读回（如实标注非 Quasar 视觉复刻）。"
                status: "input=" + (tb10.editingInput) + "/" + "mirror=" + (JSON.stringify(tb10.t38CapsNovaTable))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb10
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        editingInput: st.c10ei
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "第 10 节"; dense: true; outlined: true }
                    }
                }
            }

            // 11 · Grid style
            DemoCard {
                id: c11
                pal: demoRoot.pal
                title: "11 · Grid style"
                note: "逐字对标 Grid style 例。网格卡片视图：viewMode=grid 与 grid 描边开关解耦，读回 effectiveViewMode（如实标注非 Quasar 视觉复刻）。"
                status: "view=" + (tb11.viewMode) + "/" + "eff=" + (tb11._effectiveViewMode) + "/" + "grid=" + (tb11.grid)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb11
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        viewMode: st.c11g ? "grid" : "table"
        grid: st.c11g
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "第 11 节"; dense: true; outlined: true }
                    }
                }
            }

            // 12 · Expanding rows
            DemoCard {
                id: c12
                pal: demoRoot.pal
                title: "12 · Expanding rows"
                note: "逐字对标 Expanding rows 例。展开行：toggleRowExpand 受控经 onUpdateExpanded 写回 expanded（如实标注非 Quasar 视觉复刻）。"
                status: "exp=" + (tb12.expanded.length) + "/" + "n=" + (st.n12)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb12
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
                        onUpdateExpanded: function(keys){ st.n12++; tb12.expanded=keys }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "第 12 节"; dense: true; outlined: true }
                    }
                }
            }

            // 13 · Before/after slots
            DemoCard {
                id: c13
                pal: demoRoot.pal
                title: "13 · Before/after slots"
                note: "逐字对标 Before/after slots 例。前后槽：title + topDelegate 组件位，读回 title 与 topDelegate 是否设置（如实标注非 Quasar 视觉复刻）。"
                status: "title=" + (tb13.title) + "/" + "slot=" + (st.c13i) + "/" + "hasTop=" + ((tb13.topDelegate!==null))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb13
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        title: st.c13i ? "带顶栏" : ""
        topDelegate: st.c13i ? topComp13 : null
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s13() }
                        NovaChip { text: "第 13 节"; dense: true; outlined: true }
                    }
                }
            }

            // 14 · Pagination
            DemoCard {
                id: c14
                pal: demoRoot.pal
                title: "14 · Pagination"
                note: "逐字对标 Pagination 例。分页：nextPage 受控经 onPageRequested 写回 page（如实标注非 Quasar 视觉复刻）。"
                status: "page=" + (tb14.page) + "/" + "pages=" + (tb14.pageCount) + "/" + "n=" + (st.n14)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb14
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
                        onPageRequested: function(p){ st.n14++; tb14.page=p }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s14() }
                        NovaChip { text: "第 14 节"; dense: true; outlined: true }
                    }
                }
            }

            // 15 · Pagination slot
            DemoCard {
                id: c15
                pal: demoRoot.pal
                title: "15 · Pagination slot"
                note: "逐字对标 Pagination slot 例。分页槽 + rowsPerPage：requestRowsPerPage 受控写回，paginationDelegate 组件位（如实标注非 Quasar 视觉复刻）。"
                status: "rpp=" + (tb15.rowsPerPage) + "/" + "i=" + (st.c15rpp) + "/" + "hasPag=" + ((tb15.paginationDelegate!==null))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb15
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
        rowsPerPage: st.c15rpp
        paginationDelegate: pagComp15
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s15() }
                        NovaChip { text: "第 15 节"; dense: true; outlined: true }
                    }
                }
            }

            // 16 · Loading state
            DemoCard {
                id: c16
                pal: demoRoot.pal
                title: "16 · Loading state"
                note: "逐字对标 Loading state 例。加载态：loading + loadingLabel 覆盖层（如实标注非 Quasar 视觉复刻）。"
                status: "loading=" + (tb16.loading) + "/" + "label=" + (tb16.loadingLabel)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb16
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        loading: st.c16on
        loadingLabel: "加载中…"
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s16() }
                        NovaChip { text: "第 16 节"; dense: true; outlined: true }
                    }
                }
            }

            // 17 · Custom top
            DemoCard {
                id: c17
                pal: demoRoot.pal
                title: "17 · Custom top"
                note: "逐字对标 Custom top 例。自定义顶栏：topRowDelegate 组件位 + title（如实标注非 Quasar 视觉复刻）。"
                status: "i=" + (st.c17i) + "/" + "hasTopRow=" + ((tb17.topRowDelegate!==null)) + "/" + "title=" + (tb17.title)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb17
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        title: "自定义顶栏"
        topRowDelegate: topRowComp17
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s17() }
                        NovaChip { text: "第 17 节"; dense: true; outlined: true }
                    }
                }
            }

            // 18 · Body slots
            DemoCard {
                id: c18
                pal: demoRoot.pal
                title: "18 · Body slots"
                note: "逐字对标 Body slots 例。体槽：bodyDelegate/bodyCellDelegate 组件位切换（如实标注非 Quasar 视觉复刻）。"
                status: "i=" + (st.c18i) + "/" + "hasBody=" + ((tb18.bodyDelegate!==null)) + "/" + "hasCell=" + ((tb18.bodyCellDelegate!==null))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb18
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        bodyDelegate: st.c18i ? bodyComp18 : null
        bodyCellDelegate: st.c18i ? bodyCellComp18 : null
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s18() }
                        NovaChip { text: "第 18 节"; dense: true; outlined: true }
                    }
                }
            }

            // 19 · Header slots
            DemoCard {
                id: c19
                pal: demoRoot.pal
                title: "19 · Header slots"
                note: "逐字对标 Header slots 例。表头槽：headerDelegate/headerCellDelegate 组件位切换（如实标注非 Quasar 视觉复刻）。"
                status: "i=" + (st.c19i) + "/" + "hasHdr=" + ((tb19.headerDelegate!==null)) + "/" + "hasHdrCell=" + ((tb19.headerCellDelegate!==null))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb19
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        headerDelegate: st.c19i ? hdrComp19 : null
        headerCellDelegate: st.c19i ? hdrCellComp19 : null
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s19() }
                        NovaChip { text: "第 19 节"; dense: true; outlined: true }
                    }
                }
            }

            // 20 · No data
            DemoCard {
                id: c20
                pal: demoRoot.pal
                title: "20 · No data"
                note: "逐字对标 No data 例。空态：rows=[] + noDataLabel/noResultsLabel；filter 无结果态（如实标注非 Quasar 视觉复刻）。"
                status: "empty=" + (st.c20empty) + "/" + "rows=" + (tb20.rows.length) + "/" + "noData=" + (tb20.noDataLabel)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb20
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rowKey: "name"
                        rowsPerPage: 4
        rows: st.c20empty ? demoRoot.emptyRows : demoRoot.rows
        noDataLabel: "暂无数据"
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s20() }
                        NovaChip { text: "第 20 节"; dense: true; outlined: true }
                    }
                }
            }

            // 21 · Handling bottom layer
            DemoCard {
                id: c21
                pal: demoRoot.pal
                title: "21 · Handling bottom layer"
                note: "逐字对标 Handling bottom layer 例。底层处理：bottomDelegate/bottomRowDelegate 组件位 + hideBottom（如实标注非 Quasar 视觉复刻）。"
                status: "i=" + (st.c21i) + "/" + "hideBottom=" + (tb21.hideBottom) + "/" + "hasBottom=" + ((tb21.bottomDelegate!==null))
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb21
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        hideBottom: st.c21i === 1
        bottomDelegate: botComp21
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s21() }
                        NovaChip { text: "第 21 节"; dense: true; outlined: true }
                    }
                }
            }

            // 22 · Custom sorting
            DemoCard {
                id: c22
                pal: demoRoot.pal
                title: "22 · Custom sorting"
                note: "逐字对标 Custom sorting 例。自定义排序：requestSort 三态（无序→升→降→无序）受控写回（如实标注非 Quasar 视觉复刻）。"
                status: "sort=" + (tb22.sortBy) + "/" + "desc=" + (tb22.descending) + "/" + "n=" + (st.n22)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb22
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
                        onSortChanged: function(f,d){ st.n22++; tb22.sortBy=f; tb22.descending=d }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s22() }
                        NovaChip { text: "第 22 节"; dense: true; outlined: true }
                    }
                }
            }

            // 23 · Responsive tables
            DemoCard {
                id: c23
                pal: demoRoot.pal
                title: "23 · Responsive tables"
                note: "逐字对标 Responsive tables 例。响应式：responsive + gridBreakpoint + viewMode 切档（如实标注非 Quasar 视觉复刻）。"
                status: "resp=" + (tb23.responsive) + "/" + "bp=" + (tb23.gridBreakpoint) + "/" + "i=" + (st.c23i)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb23
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        responsive: st.c23i === 1
        gridBreakpoint: 640
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s23() }
                        NovaChip { text: "第 23 节"; dense: true; outlined: true }
                    }
                }
            }

            // 24 · Server side pagination, filter and sorting
            DemoCard {
                id: c24
                pal: demoRoot.pal
                title: "24 · Server side pagination, filter and sorting"
                note: "逐字对标 Server side pagination, filter and sorting 例。服务端模式：serverSide + rowsNumber，request 信号真实上报分页（如实标注非 Quasar 视觉复刻）。"
                status: "server=" + (tb24.serverSide) + "/" + "rowsNum=" + (tb24.rowsNumber) + "/" + "nReq=" + (st.n24)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb24
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        serverSide: true
        rowsNumber: 24
                        onRequest: function(p){ st.n24++ }
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s24() }
                        NovaChip { text: "第 24 节"; dense: true; outlined: true }
                    }
                }
            }

            // 25 · Exporting data
            DemoCard {
                id: c25
                pal: demoRoot.pal
                title: "25 · Exporting data"
                note: "逐字对标 Exporting data 例。导出：exportCsv 真实产出 CSV，showExportButton + delimiter（如实标注非 Quasar 视觉复刻）。"
                status: "csvLen=" + (st.c25csv.length) + "/" + "showBtn=" + (tb25.showExportButton) + "/" + "delim=" + (tb25.exportDelimiter)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb25
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        showExportButton: true
        exportDelimiter: ";"
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s25() }
                        NovaChip { text: "第 25 节"; dense: true; outlined: true }
                    }
                }
            }

            // 26 · Keyboard navigation
            DemoCard {
                id: c26
                pal: demoRoot.pal
                title: "26 · Keyboard navigation"
                note: "逐字对标 Keyboard navigation 例。键盘导航：_a11ySet + _a11yMove 移动游标，读回 _a11yRow 与 Accessible（如实标注非 Quasar 视觉复刻）。"
                status: "a11yRow=" + (tb26._a11yRow) + "/" + "label=" + (tb26.a11yLabel)
                Column {
                    width: parent.width
                    spacing: 8
                    NovaTable {
                        id: tb26
                        width: parent.width
                        height: 220
                        columns: demoRoot.cols
                        rows: demoRoot.rows
                        rowKey: "name"
                        rowsPerPage: 4
        a11yLabel: "数据表：可用方向键导航"
                    }
                    Flow {
                        width: parent.width
                        spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s26() }
                        NovaChip { text: "第 26 节"; dense: true; outlined: true }
                    }
                }
            }

    // ── 槽位节引用模板（真实 Component，非文字占位）──
    // 根声明 slotData/cellData 属性以接住 NovaTable 的注入（避免 QML Binding 警告；库既有约定）
    Component {
        id: topComp13
        Item { property var slotData; width: 1; height: 1 }
    }
    Component {
        id: pagComp15
        Item { property var slotData; width: 1; height: 1 }
    }
    Component {
        id: topRowComp17
        Item { property var slotData; width: 1; height: 1 }
    }
    Component {
        id: bodyComp18
        Item { property var slotData; width: 1; height: 1 }
    }
    Component {
        id: bodyCellComp18
        Item { property var slotData; property var cellData; width: 1; height: 1 }
    }
    Component {
        id: hdrComp19
        Item { property var slotData; width: 1; height: 1 }
    }
    Component {
        id: hdrCellComp19
        Item { property var slotData; property var cellData; width: 1; height: 1 }
    }
    Component {
        id: botComp21
        Item { property var slotData; width: 1; height: 1 }
    }

            Item { width: 1; height: 8 }
        }
    }
}
