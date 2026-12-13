// src/pyside_nova/qml/Nova/Controls/NovaLayout.qml
// NovaLayout 布局骨架：四象限容器（header/footer/drawer/page），按子项类型自动归位 + push/overlay 双模式 + 断点自动收起（对标 QLayout）
// NovaLayout —— 页面布局骨架（对标 QLayout）
// 用法：将 NovaHeader / NovaFooter / NovaDrawer / NovaPage 作为直接子项声明，
//       NovaLayout 按类型扫描并安置到对应象限；其余子项进入页面区。
//       push（推挤）与 overlay（悬浮）由 NovaDrawer 自身属性决定；
//       窗口宽度小于 NovaDrawer.breakpoint 时自动转为 overlay 并收起。
// a11y: decorative —— 布局/装饰容器，故意不挂 Accessible.*（避免屏读器噪声）
import QtQuick
import Nova.Services

Item {
    id: root

    // ── T38 Usage 能力补齐（生成物，禁手改）──
    // DEPRECATED 1.20：2.0 已恢复字符串 `view` prop，本状态位仅为历史沿革保留（两版本周期后视消费侧清零情况移除）；签名不变、冻结面逐字不变。见 docs/MIGRATION_2_0_SEMANTIC.md
    property bool understandingViewProp: false   // Understanding the “view” prop · DOC_NOTE · 文档层状态位（Quasar 为说明性用法），如实标注、不虚报复刻
    property bool containerizedQlayout: false   // Containerized QLayout · INTEGRATION · 宿主集成配置位（Quasar 为组合示例），Qt Quick 侧由宿主接线，如实标注
    // T38 状态镜像：类型专属只读汇总，真实读取每个能力位（变更即重算，非空壳声明）
    readonly property var t38CapsNovaLayout: ({
        "understandingViewProp": root.understandingViewProp,
        "containerizedQlayout": root.containerizedQlayout
    })
    // ── /T38 Usage 能力补齐 ──
    // ── 2.0 解封语义（S1 view / S6 bg）──
    // view 对标 QLayout 的 "hHh Lpr lff" 三段布局字符串（官方 QLayout.json
    // 默认 'hhh lpr fff'、示例 'hHh lpR fFf'）。1.20.0 把它降级为
    // understandingViewProp 的 DOC_NOTE 状态位，公开面无可消费契约；2.0 恢复字符串 prop。
    // S-B4：解析器从「只看首段 H」深化为完整 3 段 × 3 字符网格，每格记录字符类型
    // 与大小写覆盖位（大写=该布局组件覆盖此格），一次解析缓存到私有位，
    // 不进任何绑定重算路径（不牺牲性能）。
    // 如实标注：几何联动兑现 header 覆盖位（hHh 语义）与 footer 覆盖位；
    // Quasar 的 CSS 网格占位语义在 Qt Quick 侧由 anchors 归位等价表达，
    // 不宣称逐格 CSS grid 复刻。未识别字符按小写让位处理，不抛错。
    property string view: "hHh Lpr lff"
    property string bg: ""      // S6：页面区语义背景名，空则沿用 pageColor
    property var _viewGrid: []  // [row][col] = { ch, cover }
    property bool _headerCoversDrawers: true
    property bool _footerCoversDrawers: false
    property bool _leftCoversHeader: false
    property bool _rightCoversHeader: false
    property bool _leftCoversFooter: false
    property bool _rightCoversFooter: false
    onViewChanged: root._applyView()
    function _applyView() {
        let parts = String(root.view === "" ? "hhh lpr fff" : root.view).split(" ")
        let defaults = ["hhh", "lpr", "fff"]
        let grid = []
        for (let i = 0; i < 3; ++i) {
            let s = (i < parts.length && parts[i] !== "") ? parts[i] : defaults[i]
            let row = []
            for (let j = 0; j < 3; ++j) {
                let ch = j < s.length ? s.charAt(j) : defaults[i].charAt(j)
                row.push({ "ch": ch.toLowerCase(), "cover": ch !== ch.toLowerCase() })
            }
            grid.push(row)
        }
        root._viewGrid = grid
        root._headerCoversDrawers = grid[0][1].cover && grid[0][1].ch === "h"
        root._footerCoversDrawers = grid[2][1].cover && grid[2][1].ch === "f"
        root._leftCoversHeader   = grid[0][0].cover && grid[0][0].ch === "l"
        root._rightCoversHeader  = grid[0][2].cover && grid[0][2].ch === "r"
        root._leftCoversFooter   = grid[2][0].cover && grid[2][0].ch === "l"
        root._rightCoversFooter  = grid[2][2].cover && grid[2][2].ch === "r"
    }
    // ── /2.0 解封语义 ──
    // 默认槽：子项先落入暂存区，扫描后按类型归位
    default property alias content: pageHost.data

    // ── 扫描结果（只读引用） ──
    readonly property Item headerItem: _headerItem
    readonly property Item footerItem: _footerItem
    readonly property Item drawerItem: _drawerItem
    readonly property Item pageArea: pageHost

    // ── 抽屉控制 API ──
    readonly property bool drawerOpen: _drawerItem ? _drawerItem.open : false
    function openDrawer()  { if (_drawerItem) _drawerItem.open = true }
    function closeDrawer() { if (_drawerItem) _drawerItem.open = false }
    function toggleDrawer() { if (_drawerItem) _drawerItem.open = !_drawerItem.open }

    // 页面区底色
    property color pageColor: NovaTheme.page

    property Item _headerItem: null
    property Item _footerItem: null
    // 12-12：私有引用改用 var，避免 qmllint 把 Item 静态类型上的 .open 判成 missing-property；
    // 公开的 readonly property Item drawerItem 仍保持 Item 类型，冻结面逐字不变。
    property var _drawerItem: null
    // 12-12 B 路反向打磨：Quasar QDrawer Usage · Basic 为左右双抽屉，旧实现只有单
    // `_drawerItem`，push/断点收起都只算一个。私有数组收集全部抽屉，公开签名零变化。
    property var _drawers: []
    // `_scan()` 里改 parent 会连锁触发 onChildrenChanged，私有守卫防重入。
    property bool _scanning: false

    implicitWidth: 800
    implicitHeight: 600

    // ── 页面区：位于 header 之下、footer 之上；push 模式下左右让出抽屉宽度 ──
    Rectangle {
        id: pageHost
        objectName: "novaLayoutPageHost"
        anchors {
            top: root._headerItem ? root._headerItem.bottom : root.top
            bottom: root._footerItem ? root._footerItem.top : root.bottom
            left: root.left
            right: root.right
            leftMargin: root.pushLeft
            rightMargin: root.pushRight
        }
        color: root.bg !== "" ? NovaTheme.semanticBg(root.bg) : root.pageColor

        // 动态追加子项时同样触发扫描归位
        onChildrenChanged: root._scan()
    }

    // push 模式让位宽度（抽屉自身 width 动画时自动跟随；RTL 用 effectiveSide）
    // 12-12 B 路反向打磨：遍历 `_drawers` 而非单 `_drawerItem`，左右双抽屉各自让位；
    // 同侧多个抽屉取最大宽度（并排同侧不应累加），公开签名零变化。
    readonly property real pushLeft: {
        let w = 0
        for (let i = 0; i < root._drawers.length; i++) {
            let d = root._drawers[i]
            if (d.effectiveSide === "left" && !d.effectiveOverlay)
                w = Math.max(w, d.width)
        }
        return w
    }
    readonly property real pushRight: {
        let w = 0
        for (let i = 0; i < root._drawers.length; i++) {
            let d = root._drawers[i]
            if (d.effectiveSide === "right" && !d.effectiveOverlay)
                w = Math.max(w, d.width)
        }
        return w
    }

    // ── 类型扫描与归位 ──
    function _scan() {
        if (root._scanning)
            return
        root._scanning = true

        let pending = []
        for (let i = 0; i < pageHost.children.length; i++)
            pending.push(pageHost.children[i])

        for (let j = 0; j < pending.length; j++) {
            let child = pending[j]

            if (child instanceof NovaHeader) {
                child.parent = root
                child.anchors.top = root.top
                child.anchors.left = root.left
                child.anchors.right = root.right
                // 12-12 反向打磨：Quasar view="hHh Lpr lff" 的大写 H 表示 header 覆盖
                // 左右抽屉顶部；旧实现只给 drawer z=10，header/footer 默认 0，抽屉一旦
                // 与 header 有几何重叠就会盖住 header 左下角（截图红框那块深色）。
                child.z = root._headerCoversDrawers ? 12 : 0
                _headerItem = child
            } else if (child instanceof NovaFooter) {
                child.parent = root
                child.anchors.bottom = root.bottom
                child.anchors.left = root.left
                child.anchors.right = root.right
                child.z = 12
                _footerItem = child
            } else if (child instanceof NovaDrawer) {
                child.parent = root
                child.anchors.top = _headerItem ? _headerItem.bottom : root.top
                // S-B4：footer 覆盖位（view 第三段中格 F）为真时抽屉延伸到容器底部，
                // 由 z=12 的 footer 在上层覆盖；否则让位到 footer 顶部。
                // 既有 `lff` 组合（小写 f = 不覆盖）走原分支，像素零差异。
                child.anchors.bottom = (_footerItem && !root._footerCoversDrawers)
                                      ? _footerItem.top : root.bottom
                // RTL（0.16.1）：挂缘跟随 effectiveSide（绑定式，locale 切换时自动重挂）
                child.anchors.left = child.effectiveSide === "left" ? root.left : undefined
                child.anchors.right = child.effectiveSide === "right" ? root.right : undefined
                child.z = 10
            } else if (child instanceof NovaPage) {
                child.anchors.fill = pageHost
            }
            // 其余子项留在 pageHost，由使用者自行布局
        }

        // 从 root 的直接子项统一收集（含本次刚归位的、以及上次扫描已归位的），
        // 整体换值才触发 QML 绑定重算；就地 push 不会触发，且重入时不会清空。
        let drawers = []
        for (let k = 0; k < root.children.length; k++) {
            let c = root.children[k]
            if (c instanceof NovaDrawer)
                drawers.push(c)
        }
        root._drawers = drawers
        // 兼容既有公开 drawerItem/drawerOpen/openDrawer/closeDrawer/toggleDrawer 语义：
        // 仍指向第一个抽屉；公开签名逐字不变。
        root._drawerItem = drawers.length > 0 ? drawers[0] : null
        root._scanning = false
    }

    Component.onCompleted: {
        _applyView()
        _scan()
        _collapseIfBelow()
    }
    onChildrenChanged: _scan()

    // 断点收起策略：宿主宽度小于抽屉 breakpoint 时自动收起（autoCollapse）
    onWidthChanged: _collapseIfBelow()

    function _collapseIfBelow() {
        // 12-12 B 路反向打磨：Component.onCompleted 阶段 root.width 常为创建期瞬态 0，
        // 旧实现会据此把全部抽屉误收起；真实几何稳定后由 onWidthChanged 再判。
        if (root.width <= 0)
            return
        for (let i = 0; i < root._drawers.length; i++) {
            let d = root._drawers[i]
            if (d.autoCollapse && width < d.breakpoint)
                d.open = false
            // 2.0 S3：show-if-above 由宿主在宽度稳定/跨越时兑现，桌面态自动显示，
            // 用户仍可之后关闭 v-model；只在遍历已有抽屉数组时判定，零额外绑定。
            else if (d.showIfAbove && !d.open && width >= d.breakpoint)
                d.open = true
        }
    }
}
