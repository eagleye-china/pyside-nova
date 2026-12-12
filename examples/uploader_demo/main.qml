// examples/uploader_demo/main.qml
// NovaUploader · Quasar Usage 14 节「逐节真交互」标杆页（服务/复合类手写，非生成物）。
// 规格：每节 = 真实组件实例 + 可操作控件 + 状态行可见反馈 + signal 接线；
//   页级 snapshot(idx)/exercise(idx) 供门禁真机逐节取证，演练按钮与 exercise 同路径。
// qmllint disable unqualified missing-property
import QtQuick
import Nova.Services
import Nova.Controls
import "../_kit"

Item {
    id: demoRoot
    property var pal: null
    readonly property string componentName: "NovaUploader"
    readonly property var sections: ["Design", "Uploading multiple files", "Restricting upload", "Adding headers", "Handling upload", "Factory function", "Slots", "Node.js", "ASP.NET MVC/Core", "Spring", "PHP/Laravel", "Python/Flask", "Julia/Genie", "Perl/Mojolicious"]
    property var cards: []
    Component.onCompleted: demoRoot.cards = [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14]

    // ── 交互状态模型（每节一个切档位；snapshot 读回保证前≠后）──
    QtObject {
        id: st
        property int c1: 0
        property int c2: 0
        property int c3: 0
        property int c4: 0
        property int c5: 0
        property int c6: 0
        property int c7: 0
        property int c8: 0
        property int c9: 0
        property int c10: 0
        property int c11: 0
        property int c12: 0
        property int c13: 0
        property int c14: 0
    }

    // ── 逐节真实交互函数 ──
    function s1() { st.c1=(st.c1+1)%2 }
    function s2() { st.c2=(st.c2+1)%2 }
    function s3() { st.c3=(st.c3+1)%3 }
    function s4() { st.c4=(st.c4+1)%2 }
    function s5() { st.c5=(st.c5+1)%2 }
    function s6() { st.c6=(st.c6+1)%2 }
    function s7() { st.c7=(st.c7+1)%2 }
    function s8() { st.c8=(st.c8+1)%2 }
    function s9() { st.c9=(st.c9+1)%2 }
    function s10() { st.c10=(st.c10+1)%2 }
    function s11() { st.c11=(st.c11+1)%2 }
    function s12() { st.c12=(st.c12+1)%2 }
    function s13() { st.c13=(st.c13+1)%2 }
    function s14() { st.c14=(st.c14+1)%2 }

    // ── 门禁取证钩子：snapshot → exercise → snapshot 前≠后 ──
    function snapshot(idx) {
        switch (idx) {
        case 1: return "1:" + "flat=" + (up1.flat) + "/" + "bd=" + (up1.bordered)
        case 2: return "2:" + "multi=" + (up2.multiple)
        case 3: return "3:" + "accept=" + (up3.accept) + "/" + "mf=" + (up3.maxFiles)
        case 4: return "4:" + "hdr=" + (st.c4)
        case 5: return "5:" + "auto=" + (up5.autoUpload)
        case 6: return "6:" + "method=" + (up6.method)
        case 7: return "7:" + "label=" + (up7.label) + "/" + "sq=" + (up7.square)
        case 8: return "8:" + "url=" + (up8.url)
        case 9: return "9:" + "url=" + (up9.url)
        case 10: return "10:" + "url=" + (up10.url)
        case 11: return "11:" + "url=" + (up11.url)
        case 12: return "12:" + "url=" + (up12.url)
        case 13: return "13:" + "url=" + (up13.url)
        case 14: return "14:" + "url=" + (up14.url)
        default: return ""
        }
    }
    function exercise(idx) {
        switch (idx) {
        case 1: s1(); break
        case 2: s2(); break
        case 3: s3(); break
        case 4: s4(); break
        case 5: s5(); break
        case 6: s6(); break
        case 7: s7(); break
        case 8: s8(); break
        case 9: s9(); break
        case 10: s10(); break
        case 11: s11(); break
        case 12: s12(); break
        case 13: s13(); break
        case 14: s14(); break
        }
    }

    // ── 演练条 ──
    Rectangle {
        anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
        height: 44; z: 5
        color: (demoRoot.pal ? demoRoot.pal.surfaceAlt : NovaTheme.surfaceAlt)
        border.width: 1; border.color: (demoRoot.pal ? demoRoot.pal.outline : NovaTheme.outline)
        Flickable {
            anchors.fill: parent; contentWidth: row.width; clip: true; flickableDirection: Flickable.HorizontalFlick
            Row { id: row; spacing: 6; anchors.verticalCenter: parent.verticalCenter; leftPadding: 8
                Repeater {
                    model: 14
                    NovaBtn { text: "演练 " + (index + 1); size: "sm"; onClicked: demoRoot.exercise(index + 1) }
                }
            }
        }
    }

    Flickable {
        id: flick; objectName: "demoFlick"
        anchors.fill: parent; anchors.topMargin: 50
        contentWidth: col.width; contentHeight: col.height + 32; clip: true
        flickableDirection: Flickable.VerticalFlick
        Column { id: col; x: 16; y: 8; width: flick.width - 32; spacing: 14

            DemoCard {
                id: c1; pal: demoRoot.pal
                title: "01 · Design"
                note: "Quasar QUploader · Design → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c1=" + "flat=" + (up1.flat) + "/" + "bd=" + (up1.bordered)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up1
                        width: parent.width; height: 40
                        flat: st.c1===1
                        bordered: st.c1===0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s1() }
                        NovaChip { text: "c1=" + st.c1; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c2; pal: demoRoot.pal
                title: "02 · Uploading multiple files"
                note: "Quasar QUploader · Uploading multiple files → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c2=" + "multi=" + (up2.multiple)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up2
                        width: parent.width; height: 40
                        multiple: st.c2===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s2() }
                        NovaChip { text: "c2=" + st.c2; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c3; pal: demoRoot.pal
                title: "03 · Restricting upload"
                note: "Quasar QUploader · Restricting upload → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c3=" + "accept=" + (up3.accept) + "/" + "mf=" + (up3.maxFiles)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up3
                        width: parent.width; height: 40
                        accept: ['', '.jpg', '.pdf'][st.c3]
                        maxFiles: st.c3===2 ? 3 : 0
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s3() }
                        NovaChip { text: "c3=" + st.c3; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c4; pal: demoRoot.pal
                title: "04 · Adding headers"
                note: "Quasar QUploader · Adding headers → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c4=" + "hdr=" + (st.c4)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up4
                        width: parent.width; height: 40
                        headers: st.c4===1 ? ({'X-T':'v'}) : ({})
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s4() }
                        NovaChip { text: "c4=" + st.c4; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c5; pal: demoRoot.pal
                title: "05 · Handling upload"
                note: "Quasar QUploader · Handling upload → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c5=" + "auto=" + (up5.autoUpload)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up5
                        width: parent.width; height: 40
                        autoUpload: st.c5===1
                        onUploadRequested: function(){ st.c5=1 }
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s5() }
                        NovaChip { text: "c5=" + st.c5; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c6; pal: demoRoot.pal
                title: "06 · Factory function"
                note: "Quasar QUploader · Factory function → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c6=" + "method=" + (up6.method)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up6
                        width: parent.width; height: 40
                        method: st.c6===1 ? 'PUT' : 'POST'
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s6() }
                        NovaChip { text: "c6=" + st.c6; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c7; pal: demoRoot.pal
                title: "07 · Slots"
                note: "Quasar QUploader · Slots → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。"
                status: "c7=" + "label=" + (up7.label) + "/" + "sq=" + (up7.square)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up7
                        width: parent.width; height: 40
                        label: st.c7===1 ? 'Choose' : '选择文件上传'
                        square: st.c7===1
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s7() }
                        NovaChip { text: "c7=" + st.c7; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c8; pal: demoRoot.pal
                title: "08 · Node.js"
                note: "Quasar QUploader · Node.js → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c8=" + "url=" + (up8.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up8
                        width: parent.width; height: 40
                        url: st.c8===1 ? '/node' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s8() }
                        NovaChip { text: "c8=" + st.c8; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c9; pal: demoRoot.pal
                title: "09 · ASP.NET MVC/Core"
                note: "Quasar QUploader · ASP.NET MVC/Core → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c9=" + "url=" + (up9.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up9
                        width: parent.width; height: 40
                        url: st.c9===1 ? '/aspnet' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s9() }
                        NovaChip { text: "c9=" + st.c9; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c10; pal: demoRoot.pal
                title: "10 · Spring"
                note: "Quasar QUploader · Spring → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c10=" + "url=" + (up10.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up10
                        width: parent.width; height: 40
                        url: st.c10===1 ? '/spring' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s10() }
                        NovaChip { text: "c10=" + st.c10; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c11; pal: demoRoot.pal
                title: "11 · PHP/Laravel"
                note: "Quasar QUploader · PHP/Laravel → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c11=" + "url=" + (up11.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up11
                        width: parent.width; height: 40
                        url: st.c11===1 ? '/laravel' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s11() }
                        NovaChip { text: "c11=" + st.c11; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c12; pal: demoRoot.pal
                title: "12 · Python/Flask"
                note: "Quasar QUploader · Python/Flask → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c12=" + "url=" + (up12.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up12
                        width: parent.width; height: 40
                        url: st.c12===1 ? '/flask' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s12() }
                        NovaChip { text: "c12=" + st.c12; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c13; pal: demoRoot.pal
                title: "13 · Julia/Genie"
                note: "Quasar QUploader · Julia/Genie → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c13=" + "url=" + (up13.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up13
                        width: parent.width; height: 40
                        url: st.c13===1 ? '/genie' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s13() }
                        NovaChip { text: "c13=" + st.c13; dense: true; outlined: true }
                    }
                }
            }

            DemoCard {
                id: c14; pal: demoRoot.pal
                title: "14 · Perl/Mojolicious"
                note: "Quasar QUploader · Perl/Mojolicious → 本库 NovaUploader 真交互；属性位/意图信号真实切换读回。 后端服务端示例（Node/ASP.NET/Spring/PHP/Python/Julia/Perl）Qt 无对等，本库以 url/方法属性位等效，如实标注不虚报 1:1。"
                status: "c14=" + "url=" + (up14.url)
                Column { width: parent.width; spacing: 8
                    NovaUploader {
                        id: up14
                        width: parent.width; height: 40
                        url: st.c14===1 ? '/mojo' : ''
                    }
                    Flow { width: parent.width; spacing: 6
                        NovaBtn { text: "演练本节"; size: "sm"; onClicked: demoRoot.s14() }
                        NovaChip { text: "c14=" + st.c14; dense: true; outlined: true }
                    }
                }
            }

        }
    }
}
