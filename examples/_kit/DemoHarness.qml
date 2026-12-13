// examples/_kit/DemoHarness.qml
// Usage 画廊共享逐节取证脚手架（A 路「脚手架上收」· 12-12 全量铺开版）。
// 把旧式「QtObject 状态位 + sN() 切档函数 + snapshot/exercise 双 switch」三件套
// 上收为数据驱动：steps 档位表 / levels 状态数组 / probes 读回表 / effects 副作用表。
// 门禁契约不变：页级仍保留 function snapshot(idx) / function exercise(idx) 两行转发，
//   verify_usage_gallery.py 的静态字符串检查与 qeval 真机取证路径均不改动。
// 用法（规范页）：
//   DemoHarness { id: st; count: 16; steps: [3,3,2,...] }
//   Component.onCompleted: st.probes = [{ get: function(){ return "1:" + ... } }, ...]
//                          st.effects = [function(){ ... }, ...]
//   function snapshot(idx) { return st.snap(idx) }
//   function exercise(idx) { st.step(idx) }
//   绑定处取档位用 st.at(idx)；演练按钮走 exercise(idx) 与门禁同路径。
// 用法（生成页/最简页）：只给 count；snap() 无 probes 时默认读回本节档位
//   "<idx>:lv=<档位>"，step(idx) 切档即可被门禁取证，无需注入任何表。
import QtQuick

QtObject {
    id: harness

    // ── 页级注入（声明期给 count/steps；probes/effects 待子项 id 就绪后注入）──
    property int count: 0
    property var steps: []      // 每节档位数，长度 = count；缺项或 <2 时按 2 处理
    property var probes: []     // [{ tag, obj, prop }] 或 [{ get: function(){...} }]，长度 = count
    property var effects: []    // [function(){...}]，step 切档后执行，长度 = count

    // ── 状态（levels 为 var 数组，整体换值触发绑定重算）──
    property var levels: []
    property int hits: 0        // 信号接线计数（原 st.hits++ 的等效位）

    Component.onCompleted: harness.reset()

    function reset() {
        var a = []
        for (let i = 0; i < harness.count; ++i)
            a.push(0)
        harness.levels = a
    }

    // 取第 idx 节当前档位（1-based，与旧 st.cN 语义一致）
    function at(idx) {
        var k = idx - 1
        return (k >= 0 && k < harness.levels.length) ? harness.levels[k] : 0
    }

    // 切档：与旧 sN() 同语义，按该节档位数取模；整体换值以通知所有依赖绑定。
    // effects[k] 承接旧 sN() 中除「档位自增」以外的真实副作用（单例写、信号调用等）。
    function step(idx) {
        var k = idx - 1
        if (k < 0 || k >= harness.levels.length)
            return
        var a = harness.levels.slice()
        var n = (k < harness.steps.length && harness.steps[k] > 1) ? harness.steps[k] : 2
        a[k] = (a[k] + 1) % n
        harness.levels = a
        var e = harness.effects[k]
        if (typeof e === "function")
            e()
    }

    // 页内信号处理器直接写档位时用（levels 是 var 数组，整体换值才触发绑定重算）
    function setLevel(idx, value) {
        let k = idx - 1
        if (k < 0 || k >= harness.levels.length)
            return
        let a = harness.levels.slice()
        a[k] = value
        harness.levels = a
    }

    function bump(idx, delta) {
        let k = idx - 1
        if (k < 0 || k >= harness.levels.length)
            return
        let a = harness.levels.slice()
        a[k] = a[k] + (delta === undefined ? 1 : delta)
        harness.levels = a
    }

    function hit() { harness.hits++ }

    // 通用读回：与旧 snapshot 的 switch 逐节 case 等价。
    //   - 有 get 回调 → 由回调返回完整字符串（异构 snapshot 表达式原样承接）
    //   - 有 obj/prop → 拼 "<idx>:<tag>=<值>"（btn_demo 试点形态）
    //   - 无 probes   → 默认 "<idx>:lv=<档位>"，供生成页零注入取证
    function snap(idx) {
        var k = idx - 1
        if (k < 0 || k >= harness.levels.length)
            return ""
        var p = k < harness.probes.length ? harness.probes[k] : null
        if (p && typeof p.get === "function")
            return p.get()
        if (p && p.obj) {
            let v = p.obj[p.prop]
            return String(idx) + ":" + (p.tag || "") + "=" + (v === undefined ? "" : v)
        }
        return String(idx) + ":lv=" + harness.levels[k]
    }
}
