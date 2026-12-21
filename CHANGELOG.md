# Changelog



All notable changes to this project will be documented in this file.

Format based on [Keep a Changelog](https://keepachangelog.com/).

> **🆕 12-15 15:5x · 移动端行为修复（工作区级，零 API 漂移、零版本变更）**：由 `nova-shizi`
> 真机适配实证驱动，三处只改行为／私有成员，不动 qmldir 导出行、冻结清单与 `__version__`：
> ① `runtime.py::_detect_os` 修正 p4a Android CPython `sys.platform == "linux"` 的误判
> （优先 `ANDROID_ROOT/ANDROID_DATA/ANDROID_BOOTLOGO`），使 `NovaPlatform.isMobile/isAndroid`
> 在真机为 true；② `Nova/Services/NovaPlatform.qml` 的 `os` 在移动端以 `Qt.platform.os` 为准；
> ③ `Nova/Controls/NovaIcon.qml` 新增私有 `_pngFallback`，Qt for Android 无
> `imageformats/libqsvg.so` 时自动回退同名 `.png`。规范与后续 additive minor 重签流程见
> `docs/MOBILE_VIEWPORT.md`。验证：`test_api_freeze` no-drift 断言通过（25/27，2 条 qmllint
> 预算差异系本机 Windows qmllint 全树口径，涉及本次改动文件告警 0 条）。
> 零 commit / push / tag / PyPI 发布，冻结面与 2.0.0 版本号不变。



> **📌 现行版本：2.0.0**（API 2.0.0 · 161 公共类型 · 冻结指纹 `2f9f10d8e1a993cb`）—— 2.0.0 按 CSA「就按节奏实现吧」解封补齐 S1–S6（9 prop + 2 method，零删除）；（1.20.0 史料：按 CSA「升级版本号到 1.20.0 我发布」升 minor：品牌伞方案 A 落地 + 双宿主决策文档归档 + 演示图片清理 + 全量版本印记重投影；**API 面零漂移**（仍 161 类型 / 同指纹））；commit / push / tag / PyPI 发布动作由 CSA 执行，本轮不做提交或推送。（1.19.0 史料：CSA 明示的破坏性退场清理，14 个 orbit 转发展开件删除。）

> **🆕 12-13 09:3x · SKU 开口项定稿 + 2.0.0 发布 + 真机验证全套（工作区级，主仓零改动、零发布）**：CSA「不再请示」授权复核权下放 → 两份 SKU SPEC §6 开口项定稿（**上架仍 ⛔ 宪法锁定**）。核实 `pyside-nova 2.0.0` 已在官方 PyPI 发布（默认镜像源未同步），并纠偏「本机无 PySide6」系用错解释器——实有 `pyside6_nova` conda（PySide6 6.12.1 + nova 2.0.0 + orbit 0.3.0）。两套模板真机验证全 PASS：`--self-check` + 逐页探针、各 5 张截图（像素哈希互不相同）+ 60s H.264 录屏、干净 venv Step A/B/C 全绿（W7 达成）。**真机抓出并修复静态门禁抓不到的 bug**：DataPanel `DetailDrawer.qml` 分组属性多余 `;` 致整树加载失败；两套 probe/shot/record 旧版 PySide6 API 误用重写；加像素哈希去重断言杜绝同图不同名。**上游缺口如实登记**：PyPI `pyside-orbit 0.3.0` wheel 缺 `store` 子模块（三模板依赖），归 CSA 重发，AI 不改 import/主仓。同步两份 SKU README/MSU/ASSETS/FAQ/CHANGELOG(v1.0.2)、SKU_SPECS、CLEAN_ENV_REPORT(重生)、Nova-Admin 门禁(断言更新)、`STATUS.md` §8.8、Findings **§7.51**、工作区日志。**边界**：零注册/上架/收款、零 commit/push/tag/PyPI、主仓冻结面零改动、V1.3.0 未改；offscreen 中文行高偏紧，真机 GUI 复核归 CSA。
>
> **12-13 09:1x · 两个 SKU 规格落地为完整模板（工作区级，主仓零改动、零发布）**：CSA 追加明示「按节奏实现吧，目标最优、最佳，一气呵成」——构成 §3.1 开发刹车的明示解除（上架/售卖仍受 Gate 1 + R4 约束）。AI 把 `Nova-AI-Client` / `Nova-DataPanel` 从 `commercial/SKU_SPECS/` 两份规格一比一复刻 `Nova-Admin` 范式，落地为两套完整可售模板骨架：`commercial/Nova-AI-Client/`（三栏 AI 对话：会话列表/消息流/Markdown/设置面板，6 QML，静态门禁 **114/114**）与 `commercial/Nova-DataPanel/`（数据看板：KPI/筛选/1024 行虚拟滚动表格/多行表头/分页/详情抽屉，7 QML，静态门禁 **117/117**）；各含 `main.py`/`session.py`/`build.py`/docs×4/scripts×4/工程件，九组 MSU 全实现，组件 API 全部源码级核对。本机无 PySide6 → py_compile + 静态门禁 + 组件核对三重验证，**真机自检/逐页探针/截图/录屏如实标注未做、不虚构**（脚本已备归 CSA）。SPEC §6 待明示项按最优判断暂定并标 🔒 待复核。同步 `STATUS.md` §8.6 / README / SKU_SPECS / 两份模板 CHANGELOG / Findings **§7.50** / 工作区日志。**如实边界**：零注册/上线/建人民币档位；零 commit/push/tag/PyPI；主仓 `src/api/parity/scripts` 零改动；定稿方案 V1.3.0 未改动。

> **12-13 09:0x · R6 定稿：只留爱发电 + 4 项明示入文档 + 两个 SKU 规格骨架（工作区级，主仓零改动、零发布）**：CSA 续接转场文档明示「按 R6 定稿、把 4 项明示写进文档；域名邮箱留占位别删；两个新 SKU 先出规格骨架」。AI 就 4 项（原须 CSA 明示）逐项给推荐并请 CSA 一次性确认：**保留内部目标 / 维持不做定价表 / 改爱发电个人实名 / ¥5 仅支持入口**，四项均按推荐确认。V1.2.0 原文逐字存档（两处 sha256 `46b2db61…` 一致），主文件升 **V1.3.0 Final**（两处 `165f7e0e…` 一致），新增 §0.1.3 R6 定稿记录并修订 §0.2/§3.1/§3.3/§4.1/§5 W1/§6 步骤 1/§8.1/§10/附录 B（R5 原文逐字保留为史料）。**四档 $69/$99/$249/$499 + 早鸟 $69 + Gate 1 ≥$690 不换算、不重定（内部目标口径），对外不做定价表；法律主体改「爱发电个人实名：待 CSA 完成」；¥5 打赏仅自愿支持、非 SKU 按钮**。收款收敛为爱发电单通道，Creem/R5 段不回改；`marketing/` 六页加 R6 覆盖注记、域名邮箱 `support@<待定域名>` 占位**保留不删**。新建 `commercial/SKU_SPECS/`（`Nova-AI-Client` / `Nova-DataPanel` 各一份规格骨架，26 组件 + 5 demo 磁盘核实存在，⬜ 无代码无资产未启动开发，不解除 §3.1/Gate 1/R4）。同步 `STATUS.md` §8.5 等账本、Findings **§7.49**、工作区日志。**如实边界**：未注册/上线/建域名邮箱/替换 CTA/建人民币档位/启动 SKU 开发；零 commit/push/tag/PyPI；主仓 `src/api/parity/scripts` 零改动，`Nova-Admin` 门禁仍 53/53。
>
> **🆕 12-13 07:4x · R5 定稿：Lemon 关停 → Creem 主站（CSA 选定推荐项；工作区级，主仓零改动、零发布）**：CSA 在「Creem（推荐）/ Dodo Payments / Paddle / 暂不选定」中选 **Creem**。AI 完成 **R5 定稿修订**：V1.1.0 原文逐字存档（两处），`E:/360Download/` 与 `commercial/` 主文件升 **V1.2.0 Final**（sha256 `46b2db61…` 一致），新增 **§0.1.2 R5 记录**，修订 §4.1 通道表与建议句（Creem 首选 / Dodo、Paddle 备选 / Lemon 标已关停 / Polar.sh 排除 + 共同前置「先页面上线再提交审核」）、§5 W1、§6 步骤 1、附录 B 行动项；**R1–R4、USD 四档定价、早鸟 $69、Gate 1 ≥$690、订单驱动冻结令、密级、90 天周期、SKU 设计一律不动**，爱发电国内入口与「两按钮同页」结构保留。同步：`STATUS.md` §八第 2 项 / §8.3 / W1 行 / §6 步骤 1 / §8.1 前置、`README.md` 现行版本与 sha256 表、`PAYMENT_CHANNEL_CHANGE.md` 转为决策档案、`marketing/` 四页与 README、模板 CHANGELOG 07:44 注记、Findings **§7.47**、工作区日志。**如实边界**：Creem 需 W1 页面上线（隐私政策/服务条款）为审核前置且被拒不能复审、产品较年轻、支付宝提现有年额度 → 保留爱发电作第二通道；🔒 注册、身份认证、结算方式、页面上线、测试下单仍归 CSA；CTA 仍 `disabled`、零真实支付链接；零 commit/push/tag/PyPI，主仓 `src`/`api`/`parity`/`scripts` 零改动。
>
> **🆕 12-13 07:44 · 支付通道重大变动（Lemon Squeezy 关停）登记 · 口径待重定、零发布**：CSA 告知 Lemon 已不接受新注册、2027-03-31 停服并问建议。联网核实**属实**：2026-11-16 联合创始人 JR Farr 宣布关闭新店注册，2027-03-31 停止处理付款（含订阅续费）且官方称不延期；**补充发现** Lemon 银行提现国家无中国大陆，官方推荐的 Stripe Managed Payments 卖家地区不含中国大陆、买家限制名单含中国，且无 storefront / 文件 / 许可密钥交付 —— **对大陆主体本就走不通**。本仓 §八 明确「未注册平台」，故**零沉没成本、无迁移需求**。**影响面（如实登记，不回改史料）**：仅定稿方案 §4.1 主站平台名与通道表需 R5 定稿修订；**USD 四档定价、早鸟 $69、Gate 1 ≥$690、订单驱动冻结令、密级与 90 天周期均不必改**，爱发电国内入口与「两按钮同页」结构保留。**候选评估**：Creem（3.9%+$0.40，大陆个人可注册、支付宝提现、支持买断软件/模板素材）为首选；Dodo Payments / Waffo Pancake 备选；Paddle 最成熟但费率最高、需企业域名邮箱与护照；**Polar.sh（仅 Stripe Connect Express 出款）与 Stripe Managed Payments 明确不支持中国大陆，排除**。共同前置为「网站上线 + 价格可见 + 隐私政策/服务条款」，与 W1 绑定，已有草稿未白做。**落地**：新建 `commercial/PAYMENT_CHANNEL_CHANGE.md`（核实来源、影响面、准入费率对比、推荐与待决策项）；`STATUS.md` §八第 2 项标失效 / §8.3 新增 / W1 行 / §6 步骤 1 / §8.1 落地前置同步；`marketing/README.md` 与 index/pricing 占位说明改「主站待重定」（CTA 仍 disabled、零真实支付链接）；模板 CHANGELOG 07:44 注记、Findings **§7.46**、本账本与 SESSION_HANDOFF、工作区日志同步。**边界**：🟡 口径待重定，**未擅自替换平台、未改 V1.1.0 正文、未代注册、未放假链接**，零 commit/push/tag/PyPI；主仓冻结面零改动。
>
> **🆕 12-13 07:36 · 私有仓已建后的设置核对与「一气呵成」收尾（伙伴「nova-admin 私有仓已建好，你看是否修改修改设置？2.其他任务你一气呵成」· 工作区级，主仓零改动、零发布）**：**① 直接回答设置**：本机无 gh CLI / 无远端授权，以 CSA 陈述为事实源，**未验证远端、零 git 操作**；新建 `commercial/REPO_SETUP.md` 给出 **5 项建议改**（Visibility=Private、默认分支 main 对齐六仓惯例、仅向已付款买家逐个邀请、`Issues` 开作支持入口、仓内 `.gitignore` 排除 `data/`/`dist/`/`*.mp4` 等）、**4 项不要动**（不开 Pages、不复制根仓 `publish.yml` 的 PyPI workflow、不复制 `FUNDING.yml` 的爱发电打赏口径、不改仓名与定价口径），以及**密级隔离禁入清单**：买家被邀请进私有仓即可读全部文件，故定稿方案 / STATUS / marketing 定价草稿 / ONE_PAGER / 17 份封存草稿 / 工作区日志 / `dist/*.zip` 一律不得入仓；另附 28 文件仓主体清单与推送预演命令（执行归 CSA）。**② W7 干净 venv 真实验证（关键发现）**：`commercial/verify_clean_env.py` + `CLEAN_ENV_REPORT.md`，从交付 zip 解压到**不在 `PySide6/` 下**的副本（避免 `--dev-src` 回退掩盖依赖问题），新建干净 venv；**Step A 严格按 README `pip install -r requirements.txt` 失败** —— PyPI `pyside-nova` 最新仅 **1.20.0**，2.0.0 未发布（`No matching distribution found`）；**Step B** 本地源码构建 wheel（`pyside_nova-2.0.0` / `pyside_orbit-0.3.0`）+ 干净 venv 装 PySide6 6.12.1 后 `--no-deps` 安装、**Step C** 解压副本 `--self-check` 与逐页探针均 PASS。结论：模板本身干净环境可跑，但 **W7 出口准则仍未达成**，前置是 🔒 CSA 发布 2.0.0 到 PyPI，如实登记不虚报。**③ W8 录屏与样站**：`Nova-Admin/scripts/record_demo.py` 按真实操作序列逐帧 `QQuickWindow.grabWindow` → ffmpeg stdin rawvideo → H.264，QPainter 实时叠加章节字幕，不落中间 PNG、不拼静态图；产出 60.00s / 1280×800 / 10fps，抽 6 帧 sha256 互不相同、QML 运行时错误 0；`marketing/samples.html` 样站画廊（5 张真机截图 + 录屏），落地页占位框换成 `<video>`。**④ W9/W11 与流量推导**：`ARTICLE_LAUNCH.md`（附录 A 六段大纲成文 + 3 标题 + 四平台微调，链接占位 / 英文正文未产出）、`ARTICLE_TECH.md`（§7.3 Pure QPainter 与 UI 自动化测试，含如实局限）、`TRAFFIC_ASSUMPTIONS.md`（§0.1.1 第 1 项漏斗量化框架与三个可选口径，明确**待 CSA 决策、不算解决**）。**⑤ 判据**：交付门禁 39 → **53 项**全 PASS；`--self-check` / 逐页探针 / 截图生成器 / 录屏生成器 / `build.py` 复跑通过；STATUS.md W1–W12、§6 12 步、§12 checklist、§四第 1 项、§七、§八同步；模板 CHANGELOG `v1.0.0+media`、README/MSU、`commercial/README.md` 索引、Findings **§7.45**、工作区日志同步。**⑥ 边界**：未连远端、未改仓设置、未推送；未注册平台 / 未改爱发电档位 / 未替换 CTA / 未上线页面 / 未发布软文；零 commit/push/tag/PyPI；主仓 `src`/`api`/`parity`/`scripts` 零改动。明细 `commercial/STATUS.md`、`REPO_SETUP.md`、`CLEAN_ENV_REPORT.md`。
>
> **🆕 12-13 07:2x · 两项 CSA 确认口径固化（伙伴「在继续后续任务前，需要确认 1.Nova-Admin 的 GitHub 使用 nova-admin 还是 Nova-Admin？2.收款账户是微信零钱还是其他的？」· 工作区级，零发布）**：**① 仓库名 = `nova-admin`**：五个子仓 remote 全为 `eagleye-china/<小写连字符>`，根仓 `Nova` 为唯一 PascalCase 例外；既有 `nova-admin-v1.0.0.zip`、`pyside-nova[orbit]`、PyPI 项目名 `nova` 同惯例。定稿 **仓库 / URL / zip / 包名用 `nova-admin`，`Nova-Admin` 只作产品名与本地目录名**；按方案 §6 步骤 6 是**私有源码交付仓**、步骤 9 不对外放源码仓库链接。**② 收款 = Lemon Squeezy 主站（USD、MoR 代扣全球税）+ 爱发电国内入口（CNY，微信/支付宝为其支付方式）**，两按钮同一张定价页（§4.1 原口径）；**微信零钱不是收款账户** —— 无订单/许可交付/退款/发票、收不了 USD、无 MoR，撑不起 W1「测试下单」与「7 天退款」。**③ 如实前置**：Lemon 仍需真实身份认证与结算账户（恰是 `ONE_PAGER.md` §一当初为躲 Stripe/W-8BEN/2FA 所回避的手续，属路线切换代价）；爱发电当前仅 ¥5 打赏档且「不承诺任何档位或回报」，要作定价页购买入口须 CSA 明示改变「不做定价表」底线或新建人民币档位，**草稿未把打赏链接当 $99 购买按钮**；§0.1.1 第 2 项「法律主体」只由 ⬜ 升 🟡，不写成已解决。**④ 落地**：`commercial/STATUS.md` 新增 §八（含 W1 行、§6 步骤 1、第 2 项、§六同步）、`commercial/README.md` 新增 §四、`marketing/README.md` 与 `index.html`/`pricing.html` 占位说明改双通道口径（CTA 仍 `disabled`、零真实支付链接）、模板 CHANGELOG 与 Findings **§7.44**、本账本与 SESSION_HANDOFF、工作区日志同步。**⑤ 边界**：未建仓库、未注册平台、未改爱发电档位、未替换 CTA、零 commit/push/tag/PyPI；主仓 `src/`/`api/`/`parity/`/`scripts/` 零改动。详见 `commercial/STATUS.md` §八。
>
> **🆕 12-13 07:0x · 定稿方案归档 + 商业资产索引/状态台账 + W1/W8 素材补齐（伙伴「这份文档修正后的咱们组件不保留一份吗？」「其他的任务就交给你了，请一气呵成」· 工作区级，主仓零改动、零发布）**：**① 归档（正面回答）**：V1.1.0 Final 与 V1.0.0 原文存档逐字复制到 **`PySide6/commercial/`**（工作区根仓 `D:/Porjects/Nova`），与 `E:/360Download/` 原件 sha256 一致（`8d8e5571…` / `7bd10a5a…`）；**刻意不进 `pyside-nova` 开源组件仓、`site/`、PyPI** —— 定稿方案密级为「定价、授权条款与收入测算不对外公开」，进开源仓会泄密。新增 `commercial/README.md` 四层资产索引（现行 / 史料 / 封存 / SKU）、密级与路线关系、原件校验命令；`ONE_PAGER.md` 与 17 份封存草稿不回改不删除。**② 未完成项状态化**：`commercial/STATUS.md` 把 W1–W12、§6「第一笔 $99」12 步、3 道决策门、§0.1.1 三项待补、§12 checklist 逐项登记为 ✅/🟡/⬜/🔒，标明责任归属与前置条件；如实指出 W7 出口准则「干净虚拟环境从零验证」尚未做、W1 支付通道与上线需真实收款账户与法律主体。**③ W1/W8 可独立交付资产**：`commercial/marketing/` 落地页 + 定价页**未上线草稿**（`index.html`/`pricing.html`/`style.css`/`README.md`，文案逐条取方案附录 B 与 §8.1，CTA 全占位、零真实支付链接、不进 `site/`）；`Nova-Admin/docs/screenshots/` **5 张 1280×800 真机截图**（`scripts/shot_pages.py` 可复跑，内置 `pump()` 真实时间推进与逐页 `page` 校验，修掉 offscreen 旧帧与 `api.login` 第二参是 role 导致权限回落两类假素材）、`docs/FAQ.md` v1（如实标注无后端/数据库/真实鉴权）；`scripts/check_delivery.py` 扩到 **39 项**（FAQ 必需件 + 截图张数/互不相同/生成器可复跑/FAQ 如实标注）。**④ 判据**：交付门禁 39/39 PASS、`--self-check` PASS、逐页探针 8 项全 PASS 且 QML 运行时错误 0、截图生成器 5/5 且 5 张 sha256 互不相同、HTML 引用与占位校验 PASS、`build.py` 出 zip、`qmllint` 零 Error。**⑤ 边界**：主仓 `src/`/`api/`/`parity/`/`scripts/` 零改动；`PySide6/commercial/` 在根仓仍为未跟踪（`??`），commit/push/tag/PyPI 归 CSA；60 秒录屏、样站、支付通道与页面上线、软文分发、首批买家支持、Gate 1 复盘与 3 项待补均未启动，不虚报。明细 `commercial/STATUS.md` + `commercial/marketing/README.md` + Findings §7.43。
>
> **🆕 12-13 06:2x · 商业闭环方案 4 处修订定稿 + Nova-Admin 模板启动（伙伴「先把那 4 处修订定稿，再启动 Nova-Admin 模板」· 工作区级商业议题，主仓零改动、零发布）**：**① 文档定稿**：`E:/360Download/pyside-nova商业闭环落地实施方案.md` 升 **V1.1.0 Final**（V1.0.0 原文逐字存档 `...V1.0.0-原文存档.md`），新增 §0.1.1 定稿记录、§3.4 跨库依赖边界、路线关系注记；4 处修订 —— **R1** MIT 前提（实测 `LICENSE`=MIT，§1/§3.3/§4.2/§7.1/§7.2/§9 重写论证，Pro 与商业授权靠服务/新增/合同而非规避传染，「商业授权费」改「商业支持/Pro 订阅年费」）、**R2** `NovaStore` 在 `pyside-orbit`（`[orbit]` extra），交付包 `requirements.txt` 必须固定 `pyside-nova[orbit]`（§3.2/§3.4/§5 W7/§6/§12）、**R3** Gate 1 数字统一为 **≥$690**（§0.2/§8.1/§10；$990 为混单目标态，UV→转化假设不作硬门槛）、**R4** 冻结令由「时间刹车」改**订单驱动刹车**（§2.2/§5 W2/§9/§12；2.0 解封与治理锚级联重跑属明确例外，90 天自 12-13 重新起算）；3 项补充（流量推导/法律主体/商标可行性）登记为待办不改口径，商标与 `commercial/ONE_PAGER.md` §四底线冲突本期不执行。**② SKU 启动**：独立目录 `PySide6/commercial/Nova-Admin/`（不动主仓冻结面），MSU 九组全部落地 —— 登录/主框架/权限菜单/复杂表格（筛选·排序·分页）/表单页/设置页 + 品牌一处配置（`qml/NovaAdmin/Brand.qml`）+ `NovaStore` 本地存储（`session.py`）+ 文档工程件；2.0 语义 API 声明式接线（`view`/`elevated`/`showIfAbove`/`padding`/`bg`/`fit`/`spacingOf`/`semanticBg`），图标全内联 SVG path 零 CDN；受控语义照坑位 22 由宿主写回。**③ 判据**：`scripts/check_delivery.py` 34/34 PASS、`main.py --self-check` PASS、`scripts/probe_pages.py` 逐页 7 项全 PASS 且 QML 运行时错误 0、qmllint 零 Error（unqualified 为 context property 静态不可见的常态警告）、`build.py` 产出交付 zip。**④ 边界**：主仓 `src/`/`api/`/`parity/`/`scripts/` 零改动、冻结指纹不变；未做 commit/push/tag/PyPI，发布归 CSA；落地页/支付通道/营销素材/软文/商标与合同主体属 90 天后续周次与 §0.1.1 待补项，如实标注未完成。明细 `commercial/Nova-Admin/docs/MSU.md`、`docs/ASSETS.md`、`CHANGELOG.md`。
>
> **🆕 12-12 22:0x · 2.0 解封第二批：B 档 5 项语义补齐 + resign_chain 全链重锚（伙伴「先补完 B 档 5 项语义再做模板，我也同意」+「把该做的工作、该完成的任务都做了，不留空白、遗憾」· 工作区改动，零发布）**：**S-B1** `NovaTheme._semanticPalette` 数据化色板（28 个已核定语义名，来自 756 份官方 .vue 用例如实统计）+ `_shade` 色阶派生，`semanticBg/semanticText` 支持 `bg-<color>-<shade>`；**S-B2** `NovaTheme.spacingTokens`（none/xs/sm/md/lg/xl = 0/4/8/16/24/32）+ `spacingOf(name)` 兼容 `q-pa-*`/`q-ma-*`/`q-gutter-*`；**S-B3** `NovaTransition.transitionShow/transitionHide` 成对语义（复用 NovaMotion 16 预设，`preset` 公开只读保留）；**S-B4** `NovaLayout._applyView` 深化 3 段 × 3 字符网格 + 6 覆盖位，footer 覆盖位驱动 drawer bottom 锚点（既有 `lff` 组合像素零差异）；**S-B5** force-resign 重算后候选池 14/5 → 25 单元/7 类型，逐项核验 0 确认功能缺失（5 NAME_GAP / 9 DOC_SHARED / 11 FRAMEWORK_SPECIFIC）。新增 4 个公开成员，重签 `api/nova-api-2.0.0.json`（161 类型，指纹 `2f9f10d8e1a993cb → 4e1ffe57aa1352d7`，累计 15 个类型×成员实例、零删除零改签名）。按 `resign_chain` 跑 15 生成器、`matrix`/`breadth --force-resign`、T71 calibration 登记、6 份生成物签名 exact 锚重校准、`governance-baseline-t71.json` 与 `d1-adjudication-baseline-t71.json` 前移（T69/t43 史料不回改）、D1 守恒 265 → 216 现盘校准、`docs/MIGRATION_2_0_SEMANTIC.md` 与 `// DEPRECATED 1.20` 标注、章程 §7 T71 授权注记。门禁：check_api_freeze 绿 / `--static` PASS / `output/_probe_b_semantic.py` 32 项契约 ALL PASS / `--page 38` ok:true exercised=6 noise=0 / ratchet 80/80 / D1 21/21 / behavior 15/15 / check_parity_ops PASS / 全量 161/161 真机 PASS（`output/_full_gate_v2_b.log`）。如实边界：`gen_behavior_matrix.py --apply` 因 T42 时点史料锚（api/nova-api-1.13.0.json 指纹漂移）拒写，属存量史料口径，不回改史料、不扩权；其 --check 与门禁均 PASS。发布归 CSA。
>
> **🆕 12-12 21:5x · 全库语义缺口盘点（三档清单）+ 商业方案事实核查（伙伴「做一次全库语义缺口盘点，列出三档清单」+「客观、真实地评价、评估」· 仅盘点，零 API 变更）**：新增 `parity/semantic_gap_rules.json`（手写法源：13 个语义维度 / 三档口径）、`scripts/gen_semantic_gap_inventory.py`（可复跑、`--check` 幂等），产出 `parity/semantic_gap_inventory.json` + `reports/SEMANTIC_GAP_INVENTORY.md`（签名 `32cefdbec5927f25`）。**A 已对标 4 项**（布局契约 S1–S5 / 通用形状状态 / 颜色最小闭环 S6 / fit·padding S4·S5）；**B 待补齐 5 项**（bg-*·text-* 完整色板矩阵、间距 Flex 令牌、transition-show/hide 成对语义、view 三段式深化、14 单元 / 5 类型真缺口候选核验池）；**C 不建议对标 4 项**（Vue 框架特有、CSS/DOM class 形态、指令插件 $q 形态、文档复用与命名噪声）。事实口径：Quasar 156 条 dist/api / 615 prop 名，Nova 161 类型 / 1648 公开成员名，2.0 新增 8 去重名 / 11 类型×成员实例，941 用法单元六层归因。**方案事实核查**：`LICENSE` 为 MIT（非 GPL），「商业授权价值才成立」的 GPL 前提不成立；`NovaStore` 在 `pyside-orbit`（本库 `[orbit]` extra），本库自带 `Nova.Services.NovaStorage` —— 方案 §3.2「复用 NovaStore」方向没错但需写明跨库依赖边界。零 `src/` 改动、零冻结面重签、指纹 `2f9f10d8e1a993cb` 不变；发布归 CSA。
>
> **🆕 12-12 21:2x · 2.0 解封实施：S1–S6 语义进组件公开面 + A/B 两路收口（伙伴「就按节奏实现吧」+「不牺牲性能、完全对标 Quasar 生态、基础没打好的就要修正」· 工作区改动）**：**A/B 收口**：A 路脚手架与 B 路配方层纯消费侧、对组件公开面零影响，按 CSA 定调作罢（A 路 wave-2 / B 路配方推广不再推进）；B 路「反向打磨」升级为直接做组件层基础修正。**P1**：`__about__.py` `1.20.0 → 2.0.0` + 徽标 6 枚 + README alt + 生成器活口径同步。**P2（9 个公开 prop + 2 个公开方法，零删除零改签名）**：`NovaLayout.view/bg`、`NovaHeader.elevated/bg`、`NovaDrawer.elevated/showIfAbove/padding/bg`、`NovaScrollArea.fit`、`NovaTheme.semanticBg/semanticText`；`showIfAbove` 由宿主 `NovaLayout._collapseIfBelow()` 宽度跨越时兑现，解析全走一次性 / 静态 switch / 既有数组遍历，**不牺牲性能**。**P3**：`DrawerRecipe.qml` 删 `_qs*` 8 色板 / `containerizedQlayout` / `pageColor` / `tint` / 3 处手工宽高绑定，改 `view`/`bg`/`elevated`/`showIfAbove`/`fit` 声明式接线，像素与 `stateLine` 契约不变。**P4**：`gen_api_freeze.py` 重签 `api/nova-api-2.0.0.json`（161 类型，指纹 `e3806f07d68ef65d → 2f9f10d8e1a993cb`）、`check_api_freeze.py` 绿、15 生成器按 `resign_chain` 重跑、`governance_rules.json` 登记 `T70-…` calibration + 现行 `frozen_anchors`、章程 §7 追加授权注记。**判据**：qmllint 5 组件 + 配方 0 issue / `--static` PASS / `--page 38` `ok:true exercised=6 messages=0 noise=0` / dark 真机 `stateLine=basic|L1|R1|mini0|ov0|exp1|bp300|bd1`、前≠后、Qt 消息 0、`_probe_basic_dark.png` 与官方逐项比对仍对齐 / 产品门禁 `check_parity`/`check_d1_adjudication`/`check_behavior_binding` PASS / 全量 161/161 见 `output/_full_gate_v2_semantic.log`。**坑位**：重复 `Component.onCompleted` 覆盖 `_scan()`；`showIfAbove` 挂抽屉信号处理器产生 Binding loop（上收宿主修好）；`fit` 与显式宽高冲突；命令式写有绑定的 `open` 会解绑 v-model。**如实边界**：archive 基线史料不回改，archive 前移 / 6 份生成物签名 exact 锚 / matrix·breadth `--force-resign` 属 D5 独立议题须 CSA 另行明示，本轮只登记 calibration、不覆写史料快照；治理锚类门禁残留红项如实挂账。迁移指南 + `// DEPRECATED 1.20` 与发布归后续 / CSA，未做 commit / push / tag / PyPI 与 C++ 工具链安装。明细 `proposals/SPEC_V2_SEMANTIC_API.md` §10 + `proposals/v2_semantic_api_todo.json` + Findings §7.39 + 章程 §7。
>
> **🆕 12-12 21:0x · 2.0 语义 API 解封补齐立项（伙伴「这项工作得做啊」+「为什么没有 Dogfooding」· 发布后工作区改动）**：**正面回答**：组件一直在 Dogfooding，被冻结面切开的是**语义层** —— ① 使用层：`examples/_kit/DrawerRecipe.qml` 逐层声明 15 类 Nova 组件，真机对象树 12 `NovaLayout`/12 `NovaHeader`/24 `NovaDrawer`/42 `NovaIcon`，唯一裸 `Rectangle` 是 container 边框；`drawer_demo/main.qml` 看不到它们因 B 路把场景封装进零风险配方层，主页面只做 12 个 `DrawerRecipe` 的 variant 数据驱动。② 实现层：写演示反向打磨 **10 处组件真缺陷**（仅私有实现 / 内部渲染，公开签名逐字不变）。③ 语义层：Quasar 把 `view`/`elevated`/`show-if-above`/`fit`/`padding`/`bg-*` 做进组件契约，1.20.0 冻结公开面只有几何状态量，配方需自建 `_qs*` 8 色板 + `rightOpen:true` + `tint`/`textColor` 传参 + 3 处手工宽高绑定等效 —— **额外接线像拼凑，不是组件不存在**。**口径澄清（如实）**：`docs/API_FREEZE.md` §3 中纯增量政策上允许 minor + 重签，并非条款强制等 major；本次按 CSA 决定走 2.0，`view` 近破坏性归 major 更稳。**P0 立项（零 API 风险）**：新增 `proposals/SPEC_V2_SEMANTIC_API.md` + `proposals/v2_semantic_api_todo.json`（6 条 `specified` 台账 / 4 迁移项 / 10 验收清单 / 4 不做清单），六类目标：S1 `NovaLayout.view:string`、S2 `NovaHeader`/`NovaDrawer.elevated:bool`、S3 `NovaDrawer.showIfAbove:bool`、S4 `NovaScrollArea.fit:bool`、S5 `NovaDrawer.padding:int` + spacing 统一（`NovaPage`/`NovaPageContainer`/`NovaList` 已有 padding）、S6 单例 `NovaSemanticColor` + `bg`/`textColor` 语义名取代 `_qs*`（附加属性列备选待验证）；约 7 个 prop + 0~1 单例，全为增量，须避开 `_` 前缀与命名红线。**解封流程待 CSA**：拍板 2.0 → 升 2.0.0 → 实现 → `gen_api_freeze.py` 重签新指纹 → `check_api_freeze.py` 红转绿 → 配方回收 + 全量门禁 → 迁移指南 + `// DEPRECATED 1.20` → 发布归 CSA；重签前门禁红是预期，绕过重签改冻结清单属违规。**判据**：台账 JSON 合法 6 条 specified / 冻结指纹仍 `e3806f07d68ef65d` 零漂移 / `--static` PASS / `gen_prompt --check` 幂等；`src/`、`qmldir`、161 类型公开面、`api/nova-api-1.20.0.json`、`examples/` 零改动。仍是 v1.20.0 发布后工作区改动，未做 commit / push / tag / PyPI 与 C++ 工具链安装，本轮只立项不动公开面。明细 `proposals/SPEC_V2_SEMANTIC_API.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.38 + `docs/SESSION_HANDOFF.md` 置顶段。
>
> **🆕 12-12 20:5x · Quasar Usage 语义色板完现 + 组件层 elevated/z-order 反打磨（伙伴发 Basic.vue 源码与两张截图「红框高出、背景色不一样，NovaLayout/NovaHeader/NovaToolbar 都不使用吗？感觉在拼凑，差在哪儿」· 发布后工作区改动）**：**归因（正面回答）**：组件**一直在用**——`examples/_kit/DrawerRecipe.qml` 场景主体逐层声明 `NovaLayout`/`NovaHeader`/`NovaToolbar`/`NovaToolbarTitle`/`NovaBtn`/双 `NovaDrawer`/`NovaPage`/`NovaScrollArea`/`NovaText`，真机对象树实测 12 `NovaLayout` / 24 `NovaDrawer` / 42 `NovaIcon`，唯一裸 `Rectangle` 是 container 边框；「拼凑感」来自 Quasar 把 `view`/`container`/`elevated`/`show-if-above`/`bg-*`/`fit`/`padding` 做进组件语义，而 1.20.0 冻结的 161 类型公开面只有 `tint`/`size`/`mini`/`overlay`/`bordered`/`open` 等几何与状态量，配方得额外接线。**本轮差异归因**：① 配方拿 pal 结构色（`primary`/`surfaceAlt`/`surface`/`page`）顶替 Quasar 语义 class → Header 蓝紫而非 `bg-secondary`、左抽屉灰而非 `bg-primary text-white`、右抽屉 `surface`；② 右抽屉 `rightOpen:false`，缺 `show-if-above` 等效，官方桌面态两侧都在；③ `q-header elevated` 的投影渐变带与 `view="hHh"` 的 header 覆盖 drawer 语义在组件层缺位，抽屉顶部能盖住 Header 左下角（截图红框）；④ `_lorem` 只取官方段落前半句，单行吞掉、折不出 15 段多行效果。**修法（零 API 风险）**：组件层 `NovaHeader.qml` 内部渲染补 20px `elevated` 投影渐变（dark 亮叠加 / light 暗叠加，公开签名不变）；`NovaLayout._scan()` 给 header/footer `z=12` 兑现 `hHh` 覆盖 drawer、`_drawerItem` 改 `var` 清掉 5 条 qmllint `missing-property` 历史 warning。配方层新增 Quasar 语义色板 `_qsDark`/`_qsPage`/`_qsText`/`_qsHeader`/`_qsLeft`/`_qsRight`/`_qsLeftText`/`_qsBorder`，按官方 9 个 `.vue` 的 class 逐项选色（8 例 `bg-secondary`/`bg-black` + `bg-grey-9`/`bg-grey-3`，Basic 左抽屉 `bg-primary text-white`，HeaderPicture `bg-cyan-8`，MenuSeamless `bg-primary`）；`FiftyRows`/`Lorem` 增 `textColor` 传参，`Lorem` 补完整官方段落 + 段距 12；`rightOpen` 默认 `true` 对标 `show-if-above`。**判据**：qmllint 4 文件 0 issue / `--static` PASS / `--page 38` `ok:true exercised=6 messages=0 noise=0` / dark 真机截图 `output/_probe_basic_dark.png` 与官方截图逐项比对（青绿 Header + 白色 ☰ 左右对称 + 渐变阴影带、蓝色左抽屉白字、灰色右抽屉显示、`$dark` 页面白字 Lorem 折行、圆角容器，无重叠空白）/ `snapshot(1)` 前 `1:0/basic|L1|R1|…` 后 `1:1/basic|L0|R0|…` / 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_qs_palette.log`，4m34s，1084/1092 节取证）/ API 冻结零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`refactor_usage_harness --check` 131 页、`gen_prompt --check` 同步。**如实边界**：Gallery 的演练条/状态行/`DemoCard` 是门禁契约开销，不是组件效果；`view` prop、`elevated`/`show-if-above`/`fit`/`padding` 与 `bg-*` 语义 class 体系未进公开 API，需 2.0 解封后补齐，本轮只做消费侧等效与组件层内部渲染，不虚报 1:1 复刻。仍是 v1.20.0 发布后工作区改动，未做 commit/push/tag/PyPI 与 C++ 工具链安装。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.37。

> **🆕 12-12 20:3x · A 路「脚手架上收」全量铺开（伙伴「A 路先铺开，B 路等 A 路稳了再说」· 发布后工作区改动）**：**边界**：只动消费侧 `examples/` + `scripts/`，`src/` 与 161 类型公开成员、`api/nova-api-1.20.0.json` 冻结面零改动；门禁静态字符串契约与页级两行转发零改动；B 路 `DrawerRecipe`/`drawer_demo` 本轮不动。**共享脚手架**：`examples/_kit/DemoHarness.qml` 新增 `effects`（`step()` 切档后执行逐节副作用）、`snap()` 的 `get` 回调形态、无 `probes` 时默认 `"<idx>:lv=<档位>"` 读回（生成页零注入取证）、`setLevel`/`bump`（信号处理器直接写档位，var 数组整体换值触发绑定）；试点版 `count/steps/probes/levels/hits` + `reset/at/step/hit/snap` 不变，`btn_demo` 行为不变。**规范手写页**：新增可复跑工具 `scripts/refactor_usage_harness.py`（`--apply`/`--check`），逐页硬校验三件套形态后把 **97 页** 状态模型 + `sN()` + 双 switch 上收为 `DemoHarness { id: st; count; steps }` + `st.probes`（`get` 包装原 snapshot 表达式）+ `st.effects`（原副作用）+ 两行转发；`st.cN`→`st.at(N)`、`st.hits++`→`st.hit()`、`<root>.sN()`→`<root>.exercise(N)`。**24 页异构状态机如实跳过**（自定义属性 / `dN()` / 非规范 exercise，含 `avatar_demo`~`tree_demo` 与 B 路 `drawer_demo`），强行统一会破坏逐节取证，留作 wave-2；`editor_demo`/`uploader_demo` 的 `st.cN++`/`st.cN=1` 机械替换成非左值的坑位由 `bump`/`setLevel` 修好。**生成器模板**：`gen_usage_demos.py` 给 33 个 `generated-baseline` 页注入 `DemoHarness` + 两行转发 + 每卡 1 行 `NovaBtn` 演练锚点 + `status` 动态 `" · cN=" + st.at(N)`，`demo_manifest` 增 `interactive`/`interactiveSections`/`exerciseContract`；`verify_usage_gallery.py` 覆盖率报告 `other` 口径改 `len(items)-len(inter)`、基线页改述「A 路 harness 接管逐节取证（状态镜像，非视觉复刻）」——**如实：tier 仍 generated-baseline，不等于 Quasar 视觉复刻**。**判据**：`qmllint -I` 改动文件 0 issue / `--static` PASS / 98 个 harness 页逐页复核 + 抽检 14 页全 `ok:true` / 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_a_road.log`，4m48s）/ **交互完现 122→155/161（96.3%）· 846→1084/1092 节（99.3%）** / API 冻结零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`gen_prompt --check` 同步 / 真机截图探针 `output/_probe_a_road.py` 三页 6/6、5/5、4/4 节状态前≠后、Qt 消息 0。**行数**：97 页 19923→18189（-1734）；33 生成页 6278→6727（+449，换 238 节取证）；`examples/**/main.qml` git diff 132 文件 4662+/5940- = **净 -1278 行**；合计 **131/161 页 harness 驱动**。仍是 v1.20.0 发布后工作区改动，未做 commit/push/tag/PyPI 与 C++ 工具链安装。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.36。

> **🆕 12-12 20:1x · B 路截图复核与二次打磨（伙伴三张截图「是组件问题还是演示程序的问题？请再优化完善🤝」· 发布后工作区改动）**：**归因结论：主要是组件层 2 处真缺陷，演示层 3 处接线错误跟着错**，非单一归因。① `NovaToolbarTitle` 注释/设计意图是「默认占满剩余宽度」，但 `NovaToolbar` 用普通 `Row` + title `implicitWidth:200` 永不撑满 → Quasar `q-toolbar-title` 的 `flex:1` 失效，Basic 例右侧切换按钮紧贴标题（截图 1 红框）；改 `RowLayout` + `Layout.fillWidth: !shrink`（附加属性不进冻结面）。② `NovaDrawer.expanded: mini ? (hovered || open) : open` 把 `open` 当 mini 展开条件 → `mini=true && open=true` 时恒全宽，mini 例永远收不到 56px、`#mini` 槽与默认菜单叠在一起（截图 2/3）；改 `expanded: open && !mini`、`width: expanded ? size : (open ? miniWidth : 0)`，`hovered` 只上报、展开交宿主切 mini（对标 Quasar `:mini="!drawer || miniState"` 与 `@mouseenter/@mouseleave`）；顺手把 HoverHandler 的 `isHovered`→`hovered` 清掉 qmllint warning。③ `NovaAvatar` 去掉 `onSourceChanged` 与 `Component.onCompleted` 对同一 URL 的重复 `loadImage`（私有 `_requested` 守卫），12 配方并发下在线男孩头像不再长时间停在占位圆。**配方/演示层**：新增消费侧 `miniState` 参数与 `_miniCollapsed`（真读内部 `NovaDrawer`），`MiniSlot` 的 `#mini` 四色图标与默认菜单严格互斥、mini 态菜单 `compact`（56 宽 + label 置空，对标 `q-drawer--mini`）、菜单数据拆 7 项 / 4 项两组贴近官方；`mini-mouse`/`mini-to-overlay` 用 `onHoveredChanged` 切 `miniState` 而非 `open`，`mini-click` 补 `@click.capture` 等效 MouseArea 与 `filled` 实心圆钮 `chevron_left`（原蓝色小箭头消失）；`exercise(3)` 改切 `miniState`，12 个 `onToggled: demoRoot.exercise(N)` 改 `onToggled: st.cN++`（修例内按钮与 exercise 二次翻转抵消，保留 `on[A-Z]` 锚点）。**判据**：qmllint 6 文件 0 issue / `--static` PASS / `--page 38` `ok:true exercised=6 messages=0 noise=0` / 真机截图复核（Basic 右按钮贴最右缘、mini 收起态 56 宽仅图标、MiniSlot 四色图标不压文字、展开态 4 项菜单 + 蓝紫实心圆钮白箭头、在线男孩头像圆形显示）/ 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_b_recipe_v2.log`，4m41s，846 节取证通过）/ API 冻结 161 类型零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`gen_prompt` 重投影同步。**状态**：仍是 v1.20.0 发布后工作区改动，未做 commit/push/tag/PyPI 与 C++ 工具链安装；`src/` 4 文件均为私有实现/内部渲染改动。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.35。

> **🆕 12-12 19:4x · B 路「消费侧配方层」单页试点（drawer_demo · 伙伴「B 路先做零风险的配方层，拿 NovaDrawer 演示程序实验？完现 quasar.dev/layout/drawer 之 Usage」+「要求 Dogfooding」+「实现演示程序的另一个目的是反向打磨对应的组件🤝」· 发布后工作区改动）**：**法源**：`upstream/cache/usage-2.35.5/QDrawer.json` 6 节 / 9 例（Basic 4 + Desktop and mobile behavior 0 + Mini-mode 4 + Overlay mode 1 + Keyboard dismissal 0 + Your responsibilities 0），`output/_qdrawer_src/*.vue` 9 份逐字留档；零风险边界 = 不进 `src/**/qmldir`、不改 161 类型公开成员、不改 `gen_usage_demos.py` 模板、不动冻结清单。**消费侧落地**：新增 `examples/_kit/DrawerRecipe.qml`（片段库 `MenuRow`/`FiftyRows`/`Lorem`/`HeaderPicture`/`MiniIcons`/`ScrollMenu` 用 `inline component` 定义 + `variant` 数据驱动 + `Loader` 按需装配），一行 `DrawerRecipe { variant: "basic" }` 即完整 containerized QLayout，`variant` 覆盖 9 个官方 example，`stateLine` 从内部 `NovaDrawer` 真读回 7 项状态；容器内业务 UI 100% 由 Nova 自有组件搭成（**Dogfooding**），唯一裸 `Rectangle` 是 container 边框。`examples/drawer_demo/main.qml` 重写为 6 DemoCard 逐节完现 9 例（12 个配方实例，Page 38），`snapshot(idx)` 读回主配方 `stateLine`、`exercise(idx)` 直接写配方公开参数、演练按钮与门禁同路径，`sections`/`cards`/`componentName`/`pal`/`on[A-Z]` 锚点契约全保留。**反向打磨（写演示撞到的 5 处组件真缺陷，仅动私有实现/函数体）**：`NovaLayout` 单 `_drawerItem`→私有 `_drawers` 数组（多抽屉让位/收起/防重入）、`_collapseIfBelow` 补 `width<=0` 守卫（创建期瞬态误收起）、`NovaAvatar.source` 在线图方角→组件层 `Canvas` arc clip 圆裁、`NovaScrollArea.inner.width` 改 `flick.width` 消除 Binding loop、`NovaIconSet.providerUrl()` 资源名 `_`→`-` 修 Quasar snake_case 图标 404（`iconName` 不动以保本地图标包）。**判据**：`qmllint -I` 全 0 issue / `--static` PASS / `--page 38` `ok:true exercised=6 messages=0 noise=0` / 8 张真机截图 6 节 9 例全呈现（在线底图 + 圆形在线头像 + 署名、7 项导航菜单、四色 mini 图标、overlay 悬浮）/ 全量 **161/161 PASS 真机失败 0 噪声 0**（`output/_full_gate_b_recipe.log`，846 节取证通过）/ API 冻结 161 零漂移 `e3806f07d68ef65d`、a11y 161/161、`gen_usage_demos --check` 幂等、`gen_prompt --check` 同步。**状态**：v1.20.0 已由 CSA 发布（HEAD `48578f1`、tag `v1.20.0`），本轮为发布后工作区新改动，未做 commit/push/tag/PyPI 与 C++ 工具链安装；`src/` 4 文件均为私有实现改动、冻结指纹不变。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.34。

> **🆕 12-12 17:1x · A 路「脚手架上收」单页试点（btn_demo · 伙伴「QML 相比 Quasar 模板写法不优雅、代码量多很多」→ 选 A 单页试点 · 发布后工作区改动）**：**事实基线（实测）**：Core 165 个 QML / 28,672 行（均 173）；examples 176 页 / 47,751 行（均 271）；`examples/_kit/` 共享层仅 143 行（2 文件）；严格可数据驱动上收的脚手架 2,973 行（6.2%，含 656 个 `sN()`、119 个 `switch`、105 套 `cN` 状态位）；结论是「代码量多」主要来自实现侧 + 161 页逐节演示 + 重复未上收，而非 QML 语法本身，且不能引入模板编译链（毁双宿主「同一份 QML 语言无关」根基）或改 161 类型公开签名（API 冻结）。**本轮落地（仅 A 路单页试点，不铺开、不改生成器模板）**：新增 `examples/_kit/DemoHarness.qml`（66 行）——`count`/`steps`/`probes` 注入 + `levels` 状态数组 + `reset`/`at`/`step`/`hit`/`snap`，用 `p.obj[p.prop]` 通用读回取代逐节 `case`；`examples/btn_demo/main.qml` 417→367 行（**-50 行 / -12%**，git diff 80 insertions / 129 deletions）：删 16 个 `cN` 状态位、16 个 `sN()`、双 `switch`（41 行），改为 `steps` 档位表 + `onCompleted` 注入 16 项 `probes` 读回表 + 页级 `function snapshot(idx){return st.snap(idx)}` / `function exercise(idx){st.step(idx)}` **两行转发**（门禁静态字符串检查与 qeval 真机取证路径零改动）；绑定处 `st.cN`→`st.at(N)`（32 处）、演练按钮 `demoRoot.sN()`→`demoRoot.exercise(N)`（16 处，与门禁完全同路径）、`st.hits++`→`st.hit()`。**判据**：qmllint 两文件 0 issue（初稿一个 `var` 块级提升 warning 已改 `let` 消除）/ `--static` PASS / `--page 12` `ok:true exercised=16 noise=0`（16 节状态变化全被门禁捕获，证实动态属性读回在 QV4 有效）/ Windows 真机截图 `_probe_harness_pilot.png`（演练 1..16 条与 01–04 卡片、状态行、加号图标全部正常）/ 全量 **161/161 PASS 真机失败 0 噪声 0**（`_full_gate_harness_pilot.log`）/ API 冻结 161 类型零漂移、a11y 161/161、`gen_usage_demos --check` 幂等、`gen_prompt --check` 同步。**状态**：v1.20.0 已由 CSA 发布（HEAD `48578f1`、tag `v1.20.0`），本轮为发布后的工作区新改动，未另做提交/推送；`src/` 与 API 面零改动。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.33。

> **🆕 12-12 16:4x · 双宿主可读性补齐三文档（伙伴「流程 html 打开看不清 / 应写使用说明 md / 工具链安装也写 md 但往后放」· 零发布边界不变）**：① **清晰流程页** `docs/DUAL_HOST_FLOW.html`（225 行自包含、大字号、明暗自适应、可打印）：五阶段卡片 + 决策与基线已完成态 + 出口/止损 + 三个真实障碍，解决内联 widget 打开看不清。② **使用说明** `docs/DUAL_HOST_USAGE.md`（207 行）：客观分层——PySide6 侧**已实现可直接用**（`pip install` / `init_nova` 三件事 / 最小 main.py+main.qml / 5 个 URI 116·16·13·4·12 导出 / 高频坑 / 验证命令）；Qt6 C++ 侧**待建未验证**（无工具链 0 个 cpp、`qt_add_qml_module` 官方机制示意骨架、不复制源码纪律、D1 离线门）。③ **工具链指南** `docs/prescript/GUIDE_CPP_TOOLCHAIN.md`（91 行）：S0 前置，明确**本轮只写文档不安装**（伙伴「往后放一放」），含本机现状、与 Qt 6.12.1 对齐的选型口径、Windows 安装顺序、5 条 S0 出口准则与止损/不做清单。**客观补注**：方案 §1.2 追加「12-12 补充核查」——`Nova.Runtime` 4 处 import 是组件层唯一宿主实现依赖（PySide 侧 `qmlRegisterSingletonType` 注册 Python QObject；涉及 `NovaDialogShell`/`NovaA11y`/`NovaPlatform`/`NovaStorage`），C++ 侧须提供等价单例或 PoC 避开；E: 原件与 `docs/prescript/PLAN_DUAL_HOST.md` 归档版同步一致。**判据**：`mkdocs build --strict` rc=0（仅 INFO 级「未挂 nav」，与既有 BRAND.md 等同口径）。版本仍 1.20.0、HEAD `751ed38`、无新 tag、无 commit/push/PyPI。

> **🆕 12-12 16:0x · 双宿主决策收口 + 升版 1.20.0（伙伴「就这样定下来了」五连指令 · 发布边界仍归 CSA）**：① **两份 md 修订并归档**——`E:/360Download/Nova双宿主发行版落地实施方案.md` 升 V2.1.0 Decided（新增 §0.2 决策记录 + §10 决策结果，`qt6-nova`/`nova-qml`/品牌伞 A/路线定性/1.20.0 全部定案；V2.0.0 正文与 v1.19.0 史料逐字不回改），`Nova品牌伞A方案-三处文案.md` 由「草案 v1 待确认」升「定案 v1.1 已落地」（§4 四项全部勾选、§3 状态更新）；归档为 `docs/prescript/PLAN_DUAL_HOST.md` 与 `docs/prescript/ARCHIVE_BRAND_UMBRELLA_A.md`，与 E: 原件逐字一致。② **清理演示图片**——删除改在线 URL 后已无任何 QML 引用、未被 git 跟踪的本地副本 `examples/avatar_demo/assets/avatar.png`(16777B) 与 `examples/card_demo/assets/mountains.jpg`(158237B) 及两个空目录；**保留**仍被 `NovaTheme.iconLocalRoot` 引用的 `docs/assets/icons/` 9 个 SVG、账本引用的 `output/` 取证截图与全量门禁日志。③ **方案 A 三处文案落地**——`README.md`/`README_zh.md` 增品牌伞两行（中英对照）；`pyproject.toml` 的 `description` 扩句「sharing one QML core with the Qt6 C++ host distribution」（`name` 不动）；`mkdocs.yml` 的 `site_description` 改「Nova 双宿主发行版矩阵中的 PySide6 宿主版」；新增独立 `docs/BRAND.md`（三层结构 / 共享边界 / 命名约定 / MIT 许可边界），不动 `nav` 与首页。④ **升版 1.20.0 并全量重投影**——`src/pyside_nova/__about__.py` 版本唯一源改 1.20.0；两处 README logo `alt` 版本印记同步；跑 `gen_api_freeze.py` 生成 `api/nova-api-1.20.0.json` + 重写 `docs/API_FREEZE.md`（161 类型 / 指纹 `e3806f07d68ef65d` 零漂移）；`scripts/gen_usage_demos.py`（4 处法源/印记）与 `scripts/verify_usage_gallery.py`（`frozen_types` 事实源）版本硬编码同步，重跑 `--catalog` 重投影 `examples/_catalog/catalog.json` + 61 份 `native-usage/*.json`，`--check` 幂等 PASS；`gen_apidocs.py` 重投影 `docs/ai/`（`index.json` version→1.20.0、指纹 `e93b0c0ea23021f5`，8 份 API 页仅 `line` 行号随组件层改写偏移）。⑤ **列出双宿主流程**（S0→S1→Gate 1→S2→S3，含 D1 断网/本地图标根决策门与止损条件，见 `docs/prescript/PLAN_DUAL_HOST.md` §6）。**判据**：`--static` PASS / `--page 4/18/54` 全 ok:true noise=0 / API 冻结 161 类型零漂移 / a11y 161/161 / `gen_usage_demos --check` 幂等 / `gen_prompt --check` 同步 / 全量 161/161 PASS（`_full_gate_1200.log`）。**发布边界**：版本已升 1.20.0，HEAD 仍 `751ed38`、无新 tag、无 commit / push / PyPI，发布由 CSA 执行。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.32。

> **🆕 12-12 14:4x · 全页面图标照动态标准过一遍（全部 161 demo + gallery 总览 · 伙伴「其他页面也照这个标准过一遍图标」+ 选「全部演示页 / 允许改组件层」· 零发布）**：推广 §7.30 icon_demo 标准到所有页。根因：内置 `NovaIconSet._providers` 全指 jsdelivr，本机 curl/Qt 网络栈全握手失败（000），除 icon_demo 页级覆盖外其余页图标全空；Iconify REST 各集合实测 200。**组件层改动（公开签名零改动）**：`_providers` 全 URL 切 `api.iconify.design/<集合>/<name>.svg`（mdi / material-symbols 含 outline/sharp/rounded / ion / eva / fa6-* / bi / la，函数式 url 归一命名差异）；`NovaIcon._remote` 对 http 无 `color=` 的 URL 按当前 `root.color` 追加 `?color=`（provider 自带色不重复注入）；私有 `_coloredOnline` 令自带色在线 SVG 跳过失效的 MultiEffect 着色、本地图标包仍走原 monochrome。`examples/` 各页零改动、emoji/符号（text 通道）原样、icon_demo 页级覆盖不冲突。**判据**：qmllint 两文件 0 error / static PASS / `--page 4/12/54/55/56/129/43` 全 ok:true noise=0 / 5 张 Windows 真机截图六连彩色不回归 + tab 三色图标 + btn 加号 + avatar 圆形头像不受影响 + 总览 24 导航图标可见 / 全量 161/161 PASS 真机失败 0 噪声 0（`_full_gate_icon_global.log`）。**零发布**（仍 1.19.0、HEAD `751ed38`）。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.31。
>
> **🆕 12-12 12:4x · icon 转动态图标资源（仅 icon_demo · 伙伴明确「NovaIcon 依然是静态图标资源、看中 Quasar 动态图标、必须像 `q-icon name+color+size`」· 零发布）**：伙伴确认图片已 CDN 实现，但指出 icon 仍是预下载静态 SVG、偏离「创建组件库看中的动态图标资源」。NovaIcon 组件本就支持裸 name→provider→在线 SVG 动态链，静态化只在 demo 层。`src/` 零改动：页级 `registerProvider("material")` 覆盖 TLS 失败的 jsdelivr 为 Iconify REST（`<name>.svg?color=<hex>`，色由页级 `iconColor` 映射查表）+ `iconLocalRoot=""` 强制在线；全部图标裸名（font_download/warning/format_size/print/today/style/home…），因本机在线 SVG 经 MultiEffect 着色失效（Iconify/unpkg 全黑），改 `?color=` SVG 自带色 + `monochrome:false` 保留。改 name 即换图标、改映射即换色 = 真动态。**判据**：qmllint 0/0 / static PASS / `--page 54` ok:true 10/10 noise=0 0 消息 / 31 Image source 全 Iconify 在线 / Windows 截图六连蓝橙灰青绿橙紫 + 红 home 全彩显示（`_probe_icon_dynamic.png`）/ 全量 161/161 PASS 真机失败 0（`_full_gate_icon_dynamic.log`）。零发布（1.19.0、HEAD `751ed38`）。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.30。
>
> **🆕 12-12 12:3x · card 媒体配图转在线 URL（仅 card_demo · 伙伴「按节奏继续」· 零发布）**：沿用 Avatar 在线图片真实加载节奏顺延 NovaCard。仅改第③节 img 档 `Image.source` 由本地 `Qt.resolvedUrl("assets/mountains.jpg")` 改为在线 URL `https://cdn.quasar.dev/img/mountains.jpg`（Media.vue 官方配图，curl 200/158237B），走 Qt 网络栈真实加载、非本地副本；parallax/video 档离线无素材仍色块+契约等效、如实标注。本地 mountains.jpg 保留（账本史料引用）、demo 不再用。NovaIcon 不动（伙伴 q-icon 例子是图标名非图片 URL，icon_demo 本地 material SVG 已真实渲染 6 连图标+home）。**判据**：qmllint 0/0 / static PASS / `--page 18` ok:true 6/6 0 消息 / Windows 截图在线山脉配图真实显示 / 全量 161/161 PASS 真机失败 0（`_full_gate_cardonline.log`）。零发布（仍 1.19.0、HEAD `751ed38`）。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.29。
>
> **🆕 12-12 12:2x · avatar 在线图片「方角→圆形头像」纠正（仅 avatar_demo · 伙伴三次明确「图片包裹在 NovaAvatar 中应是头像、非方角图」· 零发布）**：伙伴看截图指出 12:1x 在线头像是方角矩形、应为一个头像。实测穷举本机 Qt 6.12：`NovaAvatar.source`/内嵌 NovaImg/裸 `Rectangle{radius,clip}` 四方案全方角（`clip` 只裁矩形不按 radius），`layer.enabled`/MultiEffect 吞内容层（坑位 49），唯一稳定圆形裁切 = `Canvas{arc clip+drawImage}`。`src/` 零改动：Basic 第 5 例改 `NovaAvatar{color:"transparent"; Canvas{src:在线URL; loadImage→arc clip 裁圆}}`，在线图真实网络加载、换图触发重载重绘，注释同步取舍。**判据**：qmllint 0/0 / static PASS / `--page 4` ok:true noise=0 / 两态 Windows 截图圆形在线头像+换图生效 / 全量门禁 `output/_full_gate_roundavatar.log`。零发布（1.19.0、HEAD `751ed38`）。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.28。
>
> **🆕 12-12 12:1x · avatar 在线图片方向纠正（仅 avatar_demo · 伙伴二次明确「头像里包含 NovaImg、src=在线 URL」· 零发布）**：伙伴二次纠偏「一个一个说，NovaAvatar 我要实现在线图片 `<q-avatar><img src="https://cdn.quasar.dev/img/avatar.png" /></q-avatar>`，也即头像里边包含 NovaImg、src=在线URL」——12:0x 段把头像做成**本地下载副本**属方向偏离，本次纠正为**真实在线加载**（card/icon 保持不动）。实测 Qt 网络栈 `cdn.quasar.dev/img/avatar.png` HTTP 200/16777B/QImage 80×80，avatar2~5.jpg 全 200，QML `NovaAvatar{NovaImg{src:在线URL}}` status=loaded。`src/` 零改动：`imgOf` 改 5 个在线 URL；Basic 第 5 例由 `NovaAvatar.source=file` 改为 `NovaAvatar{NovaImg{src:在线URL; alt; fit:"cover"}}`（`<q-avatar><img src></q-avatar>` 等效，非本地副本）；状态文字显 `img.src`+`status`；注释同步。**判据**：qmllint 0/0 / static PASS / `--page 4` ok:true noise=0 / 两态 Windows 真机截图在线人物头像真实显示且换图生效 / 全量门禁 `output/_full_gate_onlineavatar.log`。零发布（仍 1.19.0、HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.27。
>
> **🆕 12-12 12:0x · 图片/图标显示修复（avatar_demo / card_demo / icon_demo 三页 · 伙伴点名「图片没有显示」· 零发布）**：伙伴指出三页图片/图标空白、并给出 Quasar 对标代码 `<q-avatar><img src="cdn.quasar.dev/img/avatar.png"></q-avatar>` + `q-icon name+color+size` 六连（font_download/warning/format_size/print/today/style），要求按此真实加载。实测（Windows 真机 + offscreen 双平台）确认三页现象：avatar 第 5 头像空白、icon 十节图标全空、card 媒体区纯色块；根因三类——① `NovaAvatar.source`/媒体 `Image.source` 相对路径以**组件目录**为基准解析而漂移（`Cannot open: .../src/pyside_nova/qml/docs/...`），② `NovaTheme.iconLocalRoot=""` 且 `/icons/` 被 gitignore 不入库 → `mdi:*` 走 CDN 离线失败，③ card 媒体区本为占位色块。修复（`src/` 零改动，仅 examples + docs/assets）：头像 PNG（官方 avatar.png 80×80）与卡片配图（官方 mountains.jpg 900×601）逐字下载落 `examples/{avatar,card}_demo/assets/`，`Qt.resolvedUrl` 固化绝对 URL 走真实 `Image` 加载（等效 `<img src>`）；material 6 图标 + mdi chevron 逐字下载落 `docs/assets/icons/{material,mdi}/`（unpkg @material-design-icons/svg@0.14.15 / @mdi/svg@7.4.47 双通道），三页 `Component.onCompleted` 置 `NovaTheme.iconLocalRoot=Qt.resolvedUrl("../../docs/assets/icons")` 走本地 SVG 真实渲染、缺失自动回落 CDN；avatar/icon 图标用 `name+color+size` 六连真实呈现。**判据全绿**：static PASS / 三页 `--page 4/18/54` 全 `ok:true`、exercised 1/6/10、noise=0 / qmllint 三页 0/0 / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**、图标噪声 166→**75 条**（本地图标包生效，只改善不退化，`output/_full_gate_iconfix.log`）/ 三张 Windows 真机截图目检通过（人物头像、白色房子图标、六连 material 图标、山脉卡片配图均真实可见，`output/_probe_{avatar,card,icon}_demo_fix.png`）。avatar 运行时 5 条 `Flow anchors` 为存量 warning、非本次引入、qmllint 0。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` 图片加载修复节。

> **🆕 12-12 11:2x · T133 收口（第⑧批同主题续批第九次 · 网格与布局容器类 6 页 · +20 节 · 零发布）**：伙伴「请继续完成未完成的任务。」为连续推进指令，T132 收口后顺延 T133、同范式一气闭环，史料逐字不回改。六页 `blank_page_demo`(8,3)/`card_grid_demo`(19,3)/`col_demo`(29,3)/`grid_demo`(51,4)/`row_demo`(108,3)/`section_demo`(114,4) 重写为逐节真交互（可视 Item 真实实例 + visual 占位），`demo.json` 升 `interactive-handcrafted`；**交互完现 116→122/161 demo（75.8%）· 826→846/1092 节（77.5%）**、生成说明基线页 39→33。法源 native-usage 6 份逐字 7381 字节，Quasar 六项 404 空目录（Contents 404 + Git Trees 根清单佐证）并列留档不混 1:1。判据全绿：static PASS / 六页 --page 20/20 节 0 消息 / e2e 20/20 状态行 + 三象 / qmllint 0/0 / gen check 66 生成·128 手写 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 161/161 PASS 真机失败 0（166 条图标噪声如实）/ 18 张截图目检通过。六组件无信号不虚造 on<Signal>，沿用 T132 状态位读回口径本批无首轮勘误。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.25。
> **🆕 12-12 11:1x · T132 收口（第⑧批同主题续批第八次 · 平台/主题/无障碍服务类 6 页 · +25 节 · 零发布）**：伙伴「小诺，小诺，转场」按 SOP 判为转场准备（落 T132 转场锚点 `44160c2e826f` → `1e86dabec960`），「请继续完成未完成的任务。」沿用 T124/T126 先例于锚点落定后同范式连续推进。六页 `a11y_demo`(0,4)/`i18n_demo`(53,4)/`platform_demo`(96,4)/`screen_demo`(109,5)/`theme_demo`(138,4)/`live_region_demo`(70,4) 重写为逐节真交互（五 singleton 直读直写 + 零尺寸逻辑 Item 实例 + visual 占位），`demo.json` 升 `interactive-handcrafted`；**交互完现 110→116/161 demo（72.0%）· 801→826/1092 节（75.6%）**、基线页 45→39。法源 native-usage 6 份逐字 8776 字节，Quasar 六项 404 空目录（Contents 404 + Git Trees 根清单佐证）并列留档不混 1:1。判据全绿：static PASS / 六页 --page 25/25 节 0 消息 / e2e 25/25 状态行 + 三象 / qmllint 0/0 / gen check 78 生成·122 手写 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 161/161 PASS 真机失败 0（45 条图标噪声如实）/ 18 张截图目检通过。共享属性名致首轮四页部分节无变化、补状态位读回后全绿，如实留痕；六组件无信号不虚造 on<Signal>。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.24。
> **🆕 12-12 10:1x · T131 收口（第⑧批同主题续批第七次 · 加载与异步进度反馈类 6 页 · +22 节 · 零发布）**：伙伴「收口后剩下的 63 页按同样范式往下做」→ T130 收口后顺延 T131、同范式一气闭环。六页 `loading_demo`(72,5)/`loading_bar_demo`(71,5)/`overlay_host_demo`(87,4)/`loading_handle_demo`(73,4)/`inner_loading_demo`(59,2)/`ajax_bar_demo`(1,2) 重写为逐节真交互（singleton 直读直写 + QtObject visual 占位），`demo.json` 升 `interactive-handcrafted`；**交互完现 104→110/161 demo（68.3%）· 779→801/1092 节（73.4%）**、基线页 51→45。法源 native-usage 4 份 6329 字节 + Quasar upstream 2 份 1772 字节逐字，QInnerLoading 2 份 / QAjaxBar 1 份双校验 3/3、其余四项 404 空目录并列留档。判据全绿：static PASS / 六页 --page 22/22 节 / e2e 22/22 状态行 + 三象 / qmllint 0/0 / gen check 90 生成·116 手写 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 161/161 PASS 真机失败 0（140 条图标噪声如实）/ 18 张截图目检通过。空态快照、哑对象 stop 桩与 e2e 输出分流逐项勘误留痕。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.23。
> **🆕 12-12 10:0x · T130 收口（第⑧批同主题续批第六次 · 通知与浮层反馈类 6 页 · +28 节 · 零发布）**：伙伴「收口后剩下的 63 页按同样范式往下做」→ T129 收口后顺延 T130、同范式一气闭环。六页 `notify_demo`(84,5)/`notify_action_demo`(83,3)/`notify_handle_demo`(85,4)/`dialog_demo`(35,5)/`dialog_handle_demo`(36,5)/`popover_demo`(97,6) 重写为逐节真交互（singleton 直读直写 + QtObject visual 占位），`demo.json` 升 `interactive-handcrafted`；**交互完现 98→104/161 demo（64.6%）· 751→779/1092 节（71.3%）**、基线页 57→51。法源 native-usage 6 份逐字 9730 字节，Quasar `QDialog` 12 份 `.vue` / 24892 字节双校验 12/12、其余五项 404 空目录并列留档不混 1:1。判据全绿：static PASS / 六页 --page 28/28 节 / e2e 28/28 状态行 + 三象 / qmllint 0/0 / gen check 102 生成·110 手写 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 161/161 PASS 真机失败 0（146 条图标噪声如实）/ 18 张截图目检通过。singleton 不可实例化、缺导入、快照覆盖码与三档顺序逐项勘误留痕。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.22。
> **🆕 12-12 09:5x · T129 收口（第⑧批同主题续批第五次 · 媒体与富内容展示类 6 页 · +34 节 · 零发布）**：伙伴「收口后剩下的 63 页按同样范式往下做」→ T128 收口后顺延 T129、同范式一气闭环。六页 `audio_demo`(3,6)/`media_player_demo`(76,6)/`pdf_viewer_demo`(95,6)/`flashcard_demo`(47,6)/`compare_demo`(31,5)/`transition_demo`(153,5) 重写为逐节真交互，`demo.json` 升 `interactive-handcrafted`；**交互完现 92→98/161 demo（60.9%）· 717→751/1092 节（68.8%）**、基线页 63→57。法源 native-usage 6 份逐字 11441 字节，Quasar `QVideo` 3 份 `.vue` 双校验 3/3、其余五项 404 空目录并列留档不混 1:1。判据全绿：static PASS / 六页 --page 34/34 节 / e2e 34/34 状态行 + 六页三象 / qmllint 0/0 / gen check 幂等 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 161/161 PASS 真机失败 0（184 条图标噪声如实）/ 18 张截图目检通过。信号名驼峰与三处方法/信号名按冻结面契约勘误如实留痕。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.21。
> **🆕 12-12 09:4x · T128 收口（第⑧批同主题续批第四次 · 交互指令/手势反馈类 6 页 · +34 节 · 零发布）**：伙伴「小诺，小诺，接续」+「继续做 T128，收口后剩下的 63 页按同样范式往下做」→ 从 09:1x 中断锚点恢复接续、同范式一气闭环。六页 `close_popup_demo`(28,6)/`ripple_demo`(106,5)/`touch_hold_demo`(148,5)/`touch_pan_demo`(149,6)/`touch_repeat_demo`(150,6)/`touch_swipe_demo`(151,6) 重写为逐节真交互，`demo.json` 升 `interactive-handcrafted`；**交互完现 86→92/161 demo（57.1%）· 683→717/1092 节（65.7%）**、基线页 69→63。法源 25 份 `.vue`（六指令目录无 Q 前缀）双校验 25/25 吻合、native-usage 6 份逐字，TouchRepeat 两份转录错位经 raw 修正如实留痕。判据全绿：static PASS / 六页 --page 34/34 节 0 消息 / e2e 34/34 状态行 + 六页三象 / qmllint 0/0 / gen check 126 生成·98 手写 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 161/161 PASS 真机失败 0（77 条图标噪声如实）/ 18 张截图目检通过。零发布（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`）。明细 `docs/SESSION_HANDOFF.md` + `docs/USAGE_DEMO_FINDINGS.md` §7.20。
> **🆕 12-12 08:5x · T127 收口（第⑧批同主题续批第三次 · 复合容器子项/条目/骨架附属类 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 08:5x**；下方各批锚点/收口段及更早为史料、逐字不回改）**
>
> **① 交付（第 81–86 个交互完现标杆，+43 节 · 第⑧批同主题续批第三次 T127）**：伙伴「继续第 ⑧ 批，从转场锚点恢复接续」→ 第 ⑧ 批 T123（Item/List 列表项类）与 T125（同主题续批 · 复合容器子项/分区类）均已完整收口，按 T118/T119/T125 先例判为**第 ⑧ 批同主题续批第三次**（列表项类 → 复合容器子项/分区 → 子项/条目/骨架附属类），编号顺延 **T127**、不再逐项请示；「从转场锚点恢复接续」即从现行 T126 转场锚点/收口段核实状态、确认口径、登记方向，**史料逐字不回改**。核实 T126 收口（80/161 demo · 640/1092 节 · 指纹 `61f3abe6c58f`），落 T127 转场锚点（`61f3abe6c58f` → `839f5e0ed019`）；从剩余 75 生成说明基线页 + 6 手写深度页中择**复合容器子项/条目/骨架附属类 6 页 43 节**：`breadcrumbs_el_demo`(INDEX=11, 3 节)、`carousel_control_demo`(21, 13 节)、`carousel_slide_demo`(23, 13 节)、`footer_demo`(49, 4 节)、`header_demo`(52, 4 节)、`timeline_entry_demo`(142, 6 节)。六页由 T97 生成基线重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 80→86/161 demo（53.4%）· 640→683/1092 节（62.5%）**；生成说明基线页 75→69、手写深度页（未取证）6→6（本批 6 页均为 `generated-baseline`）。
> **② 事实源（法源链不悬空）**：三组法源子代理并行 + 一次 WebFetch 根清单直核；`docs/src/examples?ref=dev` 返回 JSON 数组（通道正常），逐项核实 **`QBreadcrumbsEl`/`QCarouselControl`/`QCarouselSlide`/`QFooter`/`QTimelineEntry` 五项无独立目录**、目标 Contents API 404（`Not Found`），各建 0 份空目录（`output/_qbreadcrumbsel_src/`/`_qcarouselcontrol_src/`/`_qcarouselslide_src/`/`_qfooter_src/`/`_qtimelineentry_src/`），三重依据 = 目标 404 + 根清单无该项 + 根清单通道正常。**`QHeader` 目录确实存在**：子清单 8 份 `.vue` / API `size` 合计 **13516 字节**（AppLike/Basic/Breadcrumbs/Extended/Glossy/LookingIOS/Reveal/Tabs），Git Blobs API 对 8 个 sha 全部返回 base64 且 `sha`/`size` 逐项一致、raw `Basic.vue` 原文完整（含 `<q-header elevated>`）；但本机 curl 代理 502（`CONNECT tunnel failed`）/ 直连 `Recv failure: Connection was reset` / `schannel` TLS 握手失败，**本批未逐字下载、不写入近似内容**，`output/_qheader_src/` 保持 0 份空目录并如实标注，留待通道恢复后按 8 份清单补做逐字下载与双校验。**主组件目录佐证**（仅报告、不复制充数）：`_qbreadcrumbs_src/` 7 份（含 `Toolbar.vue`）、`_qcarousel_src/` 17 份（含 `Controls.vue` / `ControlType.vue`，远端 `size`/`sha` 一致）、`_qtimeline_src/` 6 份**全部含 `<q-timeline-entry>`**、`_qlayout_src/` 2 份。**如实标注**：各子代理对根清单项数报告不一（117 / 122 / 103 / 122，源于 WebFetch 内容处理截断），故账本不采信具体计数，仅以「返回数组且无目标项 + 目标 404」为定性依据；目录数 vs JSON 例数因两类事实源口径不同不宣称精确 1:1。
> **③ 受控语义（坑位 22）**：`NovaBreadcrumbsEl.clicked()` 信号 + `requestClick()` 方法在第 3 节以 `onClicked` 计数读回实证接线；其余五组件契约无信号/方法，以「属性位三档切换读回」为主，**不宣称全链路 v-model 复刻**。属性位读回覆盖 `label`/`disable`/`icon`/`offset`/`position`/`a11yLabel`/`name`/`desktopAppLook`/`iosLookFeel`/`revealProperty`/`tint`/`title`/`subtitle`/`body`/`heading`/`side`；每节 `snapshot→exercise→snapshot` 前≠后。**如实标注**：`NovaCarouselControl` 契约仅 3 属性 / 13 节、`NovaCarouselSlide` 仅 2 可用属性 / 13 节、`NovaHeader` 可写属性仅 `tint` / 4 节，均以三档切换轮换读回，**不虚报契约扩展**；避开 `imgSrc:url` / `avatar:url` 等 url 属性防离线图标噪声放大。
> **④ 页面层与取证环境（如实、非组件缺陷、SOP 不改库）**：六组件均在 `Nova.Controls` 且**都有默认槽**（`content: *.data`），沿用 `children` 注入可见中文内容（面包屑条目 / 轮播控制条 / 轮播幻灯片内容 / 页脚内容 / 页头内容 / 时间线条目内容），`prop_key` 公共初值按名去重，未复现 T120 纯色块/零尺寸缺陷；生成器以 `pool` 属性位轮换 + 三档值自动派生 43 节，产出仍为手写标杆（脚本用完清理）。qmllint 双根六页 **0 error / 0 warning / 0 Info**；六页 `--page` 全程 0 QML 错误 0 噪声；独立进程 e2e 出现 **2 条 `QML Image:` 离线图标噪声**（`breadcrumbs_el_demo` / `timeline_entry_demo` 的 `icon` 属性轮换命中离线图标集缺失，属 `RESOURCE_NOISE`、非 QML 错误，如实标注冷/热态差异）；仅全量 161 页累计 69 条同型噪声。沿用 T119–T126 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow(win)` 静态形式、applyTheme 双设、不装 Python 消息回调），`QT_QPA_FONTDIR=C:/Windows/Fonts` 后中文可读；`t127_carousel_control_demo_light_0.png`/`t127_timeline_entry_demo_deepspace.png`/`t127_footer_demo_light_1.png` 三张代表截图目检通过（组件实例、中文状态行与演练按钮可见，深空深底浅字对比正常，无空白卡片；`footer` 蓝色块为 `tint` 背景生效而非 T120 型纯色块缺陷）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 11/21/23/49/52/142` 全 `ok:true`、exercised 3/13/13/4/4/6（**43/43 节 · 0 QML 错误 0 噪声**）/ 真实宿主端到端 **43/43 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0/0** / `gen_usage_demos.py --check` 138 生成文件 · 92 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态指纹 `839f5e0ed019` 同步 ✓ / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（69 条图标噪声如实，`output/_full_gate_t127.log`）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过。
> **⑥ 如实标注与边界**：**口径判定留痕**——「继续第 ⑧ 批，从转场锚点恢复接续」按同主题续批第三次处理（非编号续批、非回退史料），编号顺延 T127；**转场核查留痕**——本地 `examples/*_demo/demo.json` 扫描得 79 个 `interactive-handcrafted` 与全量 80/161 差 1，逐项核实为 `examples/controls/toggle_demo/demo.json` 兼容路径未被该 glob 覆盖，`discover()` 与门禁口径一致，账本无损坏、不回改、不虚报校准；**QHeader 未逐字下载**如实标注、留待补做；五个 0 份空目录不硬凑，根清单项数口径差异不采信具体计数；Quasar 说明性/版本化/组合用法（QLayout view prop、Carousel Transitions / Control type、Timeline Using props/slots only、CSS class、服务端语义）Qt 无 1:1 对等，以属性位与 signal 等效、不虚报；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 86 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **69 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.19 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-12 08:2x · T126 收口（第⑩批 布局壳/分区容器类续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 08:2x**；下方各批锚点/收口段及更早为史料、逐字不回改）**
>
> **① 交付（第 75–80 个交互完现标杆，+24 节 · 续批编号 ⑩）**：伙伴「小诺，后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 按**同范式续批编号 ⑩** 连续推进、不再逐项请示；核实 T125 收口（74/161 demo · 616/1092 节 · 指纹 `7d5d3752e688`），先清理 T125 临时探针并跑清理后全链复核（`--static` PASS / 六页 `--page` 全绿 / `gen_prompt.py --check` `7d5d3752e688` 同步 ✓），落 T126 转场锚点（`7d5d3752e688` → `3012c6e7ca2b`）；从剩余 81 生成说明基线页 + 6 手写深度页中择**布局壳/分区容器类 6 页 24 节**：`drawer_panel_demo`(INDEX=39, 5 节)、`dual_side_demo`(40, 5 节)、`panel_demo`(93, 6 节)、`sidebar_demo`(117, 2 节)、`three_column_demo`(139, 4 节)、`top_navigation_demo`(147, 2 节)。六页由 T97 生成基线重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 74→80/161 demo（49.7%）· 616→640/1092 节（58.6%）**；生成说明基线页 81→75、手写深度页（未取证）6→6（本批 6 页均为 `generated-baseline`）。
> **② 事实源（法源链不悬空）**：三组法源子代理并行核实 Quasar dev `docs/src/examples/`：`QLayout` 有独立目录（`sidebar_demo`/`top_navigation_demo` 共用 `upstream/cache/usage-2.35.5/QLayout.json` 2 节），`output/_qlayout_src/` **2 份 `.vue` / 7771 字节**（`Container.vue` 3934 / `ContainerDialog.vue` 3837），本地字节数 + API `size`、git blob SHA-1 + API `sha` 双校验 **2/2 全吻合**、CR 计数 0、Git Trees API `truncated: false` 交叉核对恰好 2 blob。**如实标注**：本机 curl 通道对 `api.github.com` 报 502 / 直连超时，本批经 **WebFetch 通道**完成根清单与子清单核实，`_qlayout_src/` 为前序留档的精确字节、本批以硬校验（size + blob SHA-1）确认与上游逐字一致，**非本批 curl 逐字下载**，不虚报。`QDualSide`/`QThreeColumn`/`QDrawerPanel`/`QPanel` **四项 404、各建 0 份空目录**（`output/_qdualside_src/`/`_qthreecolumn_src/`/`_qdrawerpanel_src/`/`_qpanel_src/`），三重依据 = 目标目录 Contents API 404（`Not Found`）+ 根清单 JSON 数组逐字回收**无该目录项** + 根清单通道本身正常。**四份 native-usage 自研契约事实源并列留档** `output/_t126_native_usage/` 共 6894 字节（`NovaDualSide.json` 1723 / `NovaThreeColumn.json` 1458 / `NovaDrawerPanel.json` 1744 / `NovaPanel.json` 1969），`cmp` 与 `examples/_catalog/native-usage/` 源字节完全一致；与 Quasar dev 目录**不混为一谈、不硬凑 1:1**（T124/T125 先例）。**如实标注**：三组子代理对根清单项数报告不一（96 / 122 / 122，源于 WebFetch 通道与响应口径），故账本不采信具体计数，仅以「返回数组且无目标项 + 目标 404」为定性依据；`docs/ai/api/Nova.Controls.NovaPanel.json` 描述含「对标 Quasar QPanel」属本库概念性描述，上游无独立目录，仍按「无 Quasar Usage 对标」口径挂账。
> **③ 受控语义（坑位 22）**：`NovaDualSide.toggleLeft()/toggleRight()`、`NovaSidebar.toggleSidebar()`、`NovaTopNavigation.toggleMenu()`、`NovaDrawerPanel.requestClose()` **只发信号不自写** `leftCollapsed`/`rightCollapsed`/`sidebarCollapsed`/`menuOpen`/`open`，本批采用「属性位绑定切换读回 + `on<Signal>` 状态位计数驱动」等效接线（`onLeftToggled`/`onRightToggled`/`onSidebarToggled`/`onMenuToggled`/`onCloseRequested`/`onCollapseRequested`/`onColumnResized` 实证），**不宣称全链路 v-model 复刻**；`NovaPanel.toggleCollapse()` **自写** `collapsed` 并发 `collapseRequested(bool)`，第 6 节命令式调用后读回；`NovaThreeColumn.columnResized(string, real)` 组件内部不触发，第 4 节在 demo 层以信号调用等效驱动并如实标注。属性位与只读派生读回覆盖 `open`/`side`/`bySide`/`showTitle`/`showActions`/`leftCollapsed`/`leftSize`/`showFooter`/`rightCollapsed`/`bordered`/`title`/`padding`/`_expanded`/`_hasHeader`/`collapsed`/`sidebarCollapsed`/`sidebarSize`/`showHeader`/`treeSize`/`_headerH`/`menuOpen`/`menuHeight`；每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层与取证环境（如实、非组件缺陷、SOP 不改库）**：五个布局壳组件**无默认槽**、仅有 `contentSlot`/`listSlot`/`treeSlot` 等 alias 槽，改用**槽赋值注入**可见中文内容（`contentSlot: Text {...}` / `listSlot: Text {...}`，顶层 `anchors.fill: parent` 按组件用法注释）；`NovaPanel` 有 `default property alias content: body.data`，沿用 `children` 默认槽注入；`prop_key` 公共初值按名去重，未复现 T120 纯色块/零尺寸缺陷。**账实必校准勘误**：`three_column_demo` 第 3 节原拟读只读派生 `_dw`，实测 `Math.max(160, Math.min(detailSize, width/3))` 在 340 宽下恒为 160，首轮 `--page 139` 报「交互取证 3/4 节无状态变化」；改读 `_headerH`（随 `headerHeight` 三档 40/56/80 真实变化）后 `--page 139` 4/4 全绿，如实留痕不虚报。qmllint 双根六页 **0 error / 0 warning / 0 Info**；六页 `--page` 与 e2e 全程 0 QML 错误 0 噪声；仅全量 161 页累计 98 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。沿用 T119–T125 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow(win)` 静态形式、applyTheme 双设、不装 Python 消息回调），`QT_QPA_FONTDIR=C:/Windows/Fonts` 后中文可读；`t126_dual_side_demo_light_0.png`/`t126_panel_demo_deepspace.png`/`t126_top_navigation_demo_light_1.png` 三张代表截图目检通过（组件实例、中文状态行与演练按钮可见，深空深底浅字对比正常，无空白卡片/纯色块）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 39/40/93/117/139/147` 全 `ok:true`、exercised 5/5/6/2/4/2（**24/24 节 · 0 QML 错误 0 噪声**）/ 真实宿主端到端 **24/24 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0/0** / `gen_usage_demos.py --check` 150 生成文件 · 86 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态指纹 `3012c6e7ca2b` 同步 ✓ / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（98 条图标噪声如实，`output/_full_gate_t126.log`）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过。
> **⑥ 如实标注与边界**：**口径判定留痕**——T125（第⑧批同主题续批）收口后按**编号续批 ⑩**（非点名批次同主题续批）连续推进；**法源通道留痕**——curl 502 / 直连超时，QLayout 双校验以本地前序留档精确字节 + WebFetch 核实完成，不宣称本批 curl 逐字下载；四个 0 份空目录不硬凑，根清单项数口径差异不采信具体计数，native-usage 与 Quasar dev 目录并列不混；Quasar 说明性/版本化/组合用法（QLayout view prop / Containerized QLayout、CSS class、服务端语义）Qt 无 1:1 对等，以属性位与 signal 等效、不虚报；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 80 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **75 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.18 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-12 07:4x · T125 收口（第⑧批同主题续批 · 复合容器子项/分区类 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 07:4x**；下方各批锚点/收口段及更早为史料、逐字不回改）**
>
> **① 交付（第 69–74 个交互完现标杆，+44 节 · 第⑧批同主题续批 T125）**：伙伴「继续第 ⑧ 批，按同范式续批」→ 第 ⑧ 批 T123（Item/List 列表项类 6 页 29 节）已完整收口，按 T118（第③批容器布局续批）/ T119（第④批续批）先例判为**同主题续批而非编号续批**，编号顺延 **T125**；核实 T124 收口（68/161 demo · 572/1092 节 · 指纹 `635e663a581d`），落 T125 转场锚点（`635e663a581d` → `8b6f10c1bab7`）；从剩余 87 生成说明基线页 + 6 手写深度页中择**复合容器子项/分区类 6 页 44 节**：`card_actions_demo`(INDEX=17, 6 节)、`card_section_demo`(20, 6 节)、`step_demo`(125, 8 节)、`stepper_navigation_demo`(127, 8 节)、`tab_panel_demo`(130, 8 节)、`tab_panels_demo`(131, 8 节)。六页由 T97 生成基线重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 68→74/161 demo（46.0%）· 572→616/1092 节（56.4%）**；生成说明基线页 87→81、手写深度页（未取证）6→6（本批 6 页均为 `generated-baseline`）。
> **② 事实源（法源链不悬空）**：六组法源子代理并行核实 Quasar dev `docs/src/examples/`：仅 `QTabPanels` 有独立目录，逐字留档 `output/_qtabpanels_src/` **8 份 `.vue` / 18281 字节**，字节数 + API `size`、git blob SHA-1 + API `sha` 双校验 **8/8 全吻合**、CR 计数 0；`QCardActions`/`QCardSection`/`QStep`/`QStepperNavigation`/`QTabPanel` **五项 404、各建 0 份空目录**，三重依据 = 目标目录 Contents API 404（`Not Found`）+ 根清单 JSON 数组逐字回收**无该目录项** + 根清单通道本身正常（非代理/分支故障）。**主组件目录佐证**（仅报告、不复制充数）：`QCard/Actions.vue` + `ActionsAlignment.vue`、`QCard/Basic.vue` 内含 `<q-card-section>` 标签、`QStepper` 13 份含 `StepError.vue`、`QStepper/LinearNavigation.vue` + `NonLinearNavigation.vue` + `HeaderClass.vue`、`QTabPanels` 8 份；本地既有 `_qcard_src`/`_qstepper_src`/`_qtabs_src` 同为主组件佐证。**如实标注**：各子代理对根清单项数报告不一（93 / 122 / 130 / 132，源于 WebFetch 摘要或响应截断），故账本不采信具体计数，仅以「返回数组且无目标项 + 目标 404」为定性依据；目录数 vs JSON 例数因两类事实源口径不同不宣称精确 1:1。
> **③ 受控语义（坑位 22）**：`NovaTabPanels.updateModelValue(var name)` 只发信号不自写 `modelValue`，本批采用「属性位绑定读回 + `on<Signal>` 状态位驱动」等效接线（`tps3` 实证），`onBeforeTransition` 计数读回；其余组件以属性位切换读回为主，**不宣称全链路 v-model 复刻**。属性位读回覆盖 `align`/`padding`/`horizontalMode`/`vertical`/`responsiveMode`/`headerNav`/`a11yLabel`/`prefix`/`icon`/`color`/`doneColor`/`caption`/`done`/`spacing`/`name`/`accessibility`/`qtabs`/`disable`/`verticalQtabsQsplitter`/`swipeableInfinite`/`verticalSwipeableInfinite`/`animated`/`transitionDuration`/`infinite`/`swipeable`/`modelValue`/`count`/`currentIndex`；每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层与取证环境（如实、非组件缺陷、SOP 不改库）**：六个组件均有默认槽（`NovaCardActions` `content: row.data`、`NovaCardSection` `content: column.data`、`NovaStep` `content: body.data`、`NovaStepperNavigation` 为 Row 自带 data、`NovaTabPanel` `content: body.data`、`NovaTabPanels` `content: panelHost.data`），沿用 `children` 注入可见中文内容（操作按钮 / 说明文本 / 两个 `NovaTabPanel` 子项），`prop_key` 公共初值按名去重，未复现 T120 纯色块/零尺寸缺陷。`NovaStepperNavigation` 契约属性仅 `a11yLabel`，8 节以三档切换 + `spacing`（Row 公开属性）等效驱动，如实标注非组件契约扩展；`NovaStep.messageSlot` 是状态镜像 var、不触发 `createObject`，第 8 节以 `caption`/`done` 等效切换。qmllint 双根六页 **0 error / 0 warning / 0 Info**；六页 `--page` 与 e2e 全程 0 QML 错误 0 噪声；仅全量 161 页累计 107 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。沿用 T119–T124 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow(win)` 静态形式、applyTheme 双设、不装 Python 消息回调），`QT_QPA_FONTDIR=C:/Windows/Fonts` 后中文可读；`t125_card_actions_light_0.png`/`t125_tab_panels_deepspace.png`/`t125_stepper_navigation_light_0.png` 三张代表截图目检通过（align 右/左/中三档位移可见、深空面板内容可读、导航按钮清晰，无空白卡片/纯色块）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 17/20/125/127/130/131` 全 `ok:true`、exercised 6/6/8/8/8/8（**44/44 节 · 0 QML 错误 0 噪声**）/ 真实宿主端到端 **44/44 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0/0** / `gen_usage_demos.py --check` 162 生成文件 · 80 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态指纹 `8b6f10c1bab7` 同步 ✓ / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（107 条图标噪声如实，`output/_full_gate_t125.log`）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过。
> **⑥ 如实标注与边界**：**口径判定留痕**——「继续第 ⑧ 批」按同主题续批处理（非编号续批），批次编号顺延 T125；**转场核查留痕**——根 `PROMPT.md` 前部史料长行含 `f78476459c5e` / `8947c20ba533` 两枚旧指纹，逐行定位确认 §1 表格现行值在 L395 为 `635e663a581d` 且与 `gen_prompt.py --check` 自洽，账本无损坏、不回改、不虚报校准；五个 0 份空目录不硬凑，根清单项数口径差异不采信具体计数；Quasar 说明性/版本化/组合用法（Accessibility v2.25+、With QTabs / QSplitter、Custom transitions、Swipeable and infinite、Card 组合示例、CSS class、服务端语义）Qt 无 1:1 对等，以属性位与 signal 等效、不虚报；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 74 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **81 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.17 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-12 07:1x · T124 收口（第⑨批 滚动/视口观察/反馈类续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 07:1x**；下方各批锚点/收口段及更早为史料、逐字不回改）**
>
> **① 交付（第 63–68 个交互完现标杆，+24 节 · 续批编号 ⑨）**：伙伴「小诺，后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T123 收口（62/161 demo · 548/1092 节 · 指纹 `3053713944c9`），落 T124 转场锚点（`3053713944c9` → `992b7854f4b6`），随后按账实必校准修正 INDEX 口径得 `e1a3f284b819`；从剩余 99 页中择主题统一、法源独立的**滚动/视口观察/反馈类 6 页 24 节**：`infinite_scroll_demo`(INDEX=58, 2 节)、`intersection_demo`(61, 6 节)、`parallax_demo`(94, 5 节)、`pull_to_refresh_demo`(100, 5 节)、`resize_observer_demo`(104, 1 节)、`scroll_observer_demo`(112, 5 节)。六页由 T97 生成基线重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 62→68/161 demo · 548→572/1092 节**；生成说明基线页 93→87、手写深度页（未取证）6→6（本批 6 页均为 `generated-baseline`）。
> **② 事实源（法源链不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `output/_qinfinitescroll_src/`(5) / `_qscrollobserver_src/`(1) / `_qresizeobserver_src/`(1) / `_qintersection_src/`(6) / `_qparallax_src/`(4) / `_qpulltorefresh_src/`(4)，合计 **21 份 · 23081 字节**；六组法源子代理并行；字节数 + GitHub API `size`、git blob SHA-1 + API `sha` 双校验 **21/21 全吻合**、CR 计数 0、**无 404 空目录**（`docs/src/examples?ref=dev` 根清单逐字核实六目录全部存在）。其中 `scroll_observer_demo`/`intersection_demo`/`pull_to_refresh_demo` 三页 `usageSource` 为 `examples/_catalog/native-usage/NovaScrollObserver.json`/`NovaIntersection.json`/`NovaPullToRefresh.json`（自研契约事实源，逐字），与 Quasar dev 目录**并列留档、如实标注不混为一谈、不硬凑 1:1**；目录数 vs JSON 例数因两类事实源口径不同不宣称精确对应。
> **③ 受控语义（坑位 22）**：本批以「属性位切换 + `on<Signal>` 状态位驱动」等效接线为主，信号实证 `NovaInfiniteScroll.load(int,var)` / `NovaScrollObserver.scroll(var)` / `NovaResizeObserver.resize(real,real)` / `NovaIntersection.intersect(var)` / `NovaPullToRefresh.refresh()`（`st.hits++` 计数读回）；`NovaParallax` 展示型容器以属性位与 readonly `progress` 读回，**不宣称全链路 v-model 复刻**。属性位读回覆盖 `offset`/`tips`/`disable`/`trackHorizontal`/`verticalPosition`/`horizontalPosition`/`scrollRoot`/`debounce`/`once`/`threshold`/`interactive`/`advanced`/`rootMarginTop`/`intersectionRatio`/`transition`/`object`/`speed`/`videoBackground`/`refreshing`/`progress`/`side`/`pullDist`/`pullProgress`/`icon`/`a11yLabel`；每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层与取证环境（如实、非组件缺陷、SOP 不改库）**：三页为**无视觉行为观察器**（`NovaResizeObserver` 根 `width:0; height:0; visible:false`；`NovaScrollObserver` 内 `anchors.fill: parent`；`NovaIntersection` 为 L3 行为层 Item），生成器新增 **`visual` 可视化占位 + `wrap` 包装**（避免 Column 内 `anchors.fill` 布局冲突），组件实例与信号接线真实存在、占位为 demo 层可视化、如实标注；其余三页靠 `children` 默认槽注入可见中文内容（`NovaInfiniteScroll` 3 条 Text、`NovaParallax` 前景 Text、`NovaPullToRefresh` 列表占位），沿用 `prop_key` 公共初值按名去重，未复现 T120 纯色块/零尺寸缺陷；`import Nova.Behaviors` 仅两页保留，qmllint 双根 **0 error / 0 warning / 0 Info**。沿用 T119–T123 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow(win)` 静态形式、applyTheme 双设、不装 Python 消息回调），指定 `QT_QPA_FONTDIR=C:/Windows/Fonts` 后中文可读；`t124_resize_observer_light_0.png`/`t124_infinite_scroll_light_0.png`/`t124_pull_to_refresh_deepspace.png` 三张代表截图目检通过（隐形观察器占位可见、默认槽中文条目可见、深空深底浅字可读，无空白卡片/纯色块）。六页 `--page` 与 e2e 全程 0 QML 错误 0 噪声；仅全量 161 页累计 105 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 58/61/94/100/104/112` 全 `ok:true`、exercised 2/6/5/5/1/5（**24/24 节 · 0 QML 错误 0 噪声**）/ 真实宿主端到端 **24/24 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0/0** / `gen_usage_demos.py --check` 174 生成文件 · 74 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 校准态指纹 `e1a3f284b819` 同步 ✓ / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（105 条图标噪声如实，`output/_full_gate_t124.log`）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过。
> **⑥ 如实标注与边界**：**INDEX 口径勘误**——首轮误用全量日志 1-based 编号（59/62/95/101/105/113）登记，经 `--page` 实测定位为 0-based，按「账实必校准」修正为 58/61/94/100/104/112 并在现行锚点留痕，正确 INDEX 六页实测全绿；Quasar 说明性/版本化用法（QInfiniteScroll Tips、QParallax Video background / Refreshing v2.32+、Intersection Object form / Once、QScrollObserver 组合、CSS class、服务端与响应式语义）Qt 无 1:1 对等，以属性位与 signal 等效、不虚报；三页 native-usage 与 Quasar dev 目录并列不混；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 68 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **87 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.16 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-12 06:5x · T123 收口（第⑧批 Item/List 列表项类续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 06:5x**；下方各批锚点/收口段及更早为史料、逐字不回改）**
>
> **① 交付（第 57–62 个交互完现标杆，+29 节 · 续批编号 ⑧）**：伙伴「小诺，后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T122 收口（56/161 demo · 519/1092 节 · 指纹 `87abadf5d635`），先落 T123 转场锚点（`87abadf5d635` → `555e6238604a`）；从剩余 99 生成说明基线页 + 6 手写深度页中择主题统一、组件契约充足的 **Item/List 列表项类 6 页 29 节**：`item_demo`(INDEX=63, 6 节/14 例)、`item_label_demo`(64, 6/14)、`item_section_demo`(65, 6/14)、`list_demo`(69, 6/14)、`slide_item_demo`(119, 1/5)、`chat_message_demo`(24, 4/10)。六页由 T97 生成基线重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 56→62/161 demo · 519→548/1092 节**；生成说明基线页 99→93、手写深度页（未取证）6→6（本批 6 页均为 `generated-baseline`）。
> **② 事实源（法源链不悬空）**：Quasar dev `.vue` 逐字留档 `output/_qitem_src/`(14) / `_qitemlabel_src/`(0) / `_qitemsection_src/`(0) / `_qlist_src/`(0) / `_qslideitem_src/`(5) / `_qchatmessage_src/`(10)，合计 **29 份**；三组非空目录本地字节数与 git blob SHA-1 复核 29/29，字节数 + GitHub API `size`、blob SHA-1 + API `sha` 双校验全吻合、CR 计数 0。**上游根清单三重依据**：GitHub Contents API `docs/src/examples?ref=dev` 逐字回收根清单，仅 `QItem`/`QSlideItem`/`QChatMessage` 存在，`QItemLabel`/`QItemSection`/`QList` 三项均不存在；QList 子代理另报目录 API 404、根清单无 `QList`；`_qitem_src/` 14 份中直接含 `ItemLabel.vue` 与 `SideSection.vue`，证明两子组件示例并入 QItem 目录。故三个 0 份空目录如实留档、不复制充数、不硬凑 1:1（对照 T118 QPageContainer、T120 QFabAction）。目录数 vs JSON 例数：QItem 14/14、QSlideItem 5/5、QChatMessage 10/10 精确 1:1；`item_label_demo`/`item_section_demo`/`list_demo` 三页各 14 例共用 `_qitem_src/` 法源，其 `demo.json` note 指向的空目录系上游无独立目录，账本如实标注。
> **③ 受控语义（坑位 22）**：本批以「属性位切换 + `on<Signal>` 状态位驱动」等效接线为主，信号实证 `NovaItem.clicked` / `NovaItem.expandRequested` / `NovaSlideItem.slideClosed`（`st.hits++` 计数读回）；`NovaList`/`NovaItemLabel`/`NovaItemSection`/`NovaChatMessage` 为展示型组件，属性位由 `snapshot` 与状态行真实读回，**不宣称全链路 v-model 复刻**。属性位读回覆盖 `label`/`caption`/`icon`/`active`/`expandable`/`clickable`/`text`/`overline`/`header`/`lines`/`avatar`/`thumbnail`/`trailing`/`topAligned`/`separator`/`dense`/`padding`/`accordion`/`a11yLabel`/`name`/`stamp`/`tint`/`size`/`sanitization`；每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层与取证环境（如实、非组件缺陷、SOP 不改库）**：沿用 T122 `children` 默认槽注入——`NovaList` 注入 2 个 `NovaItem`、`NovaItemSection` 注入 1 个 `Text`、`NovaSlideItem` 注入 1 个 `NovaItem`，均补 `width: parent.width` 避免 Column 默认槽零尺寸；公共初值与 per-section 属性继续按名去重（`prop_key`），未复现 T120 纯色块/零尺寸缺陷。沿用 T119–T122 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow` 静态形式、applyTheme 双设、不装 Python 消息回调），本批指定 `QT_QPA_FONTDIR=C:/Windows/Fonts` 后中文可读；代表性截图目检 `t123_item_light_0.png`/`t123_list_light_0.png`/`t123_chat_message_deepspace.png` 全通过（组件实例、状态行、演练按钮可见，深空深底浅字对比正常，无空白卡片/纯色块）。六页 `--page` 与 e2e 全程 0 QML 错误；仅全量 161 页累计 133 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 63/64/65/69/119/24` 全 `ok:true`、exercised 6/6/6/6/1/4（**29/29 节 · 0 QML 错误**）/ 真实宿主端到端 **29/29 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0 error 0 warning** / `gen_usage_demos.py --check` 186 生成文件 · 68 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ `gen_prompt.py --check` 锚点态指纹 `555e6238604a` 同步 ✓ / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（133 条图标噪声如实，`output/_full_gate_t123.log`）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过。
> **⑥ 如实标注与边界**：Quasar 说明性/版本化用法（QItem 的 Vue Router / QList 组合、QSlideItem 手势触摸语义、QChatMessage 的 slot/sanitize 文本语义、CSS class、服务端语义）Qt 无 1:1 对等，以属性位与 signal 等效、不虚报；三个 0 份空目录不硬凑；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 62 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，HEAD `751ed38`、tag `v1.19.0`，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **93 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.15 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-12 06:3x · T122 收口（第⑦批信息与导航展示类续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 06:3x**；下方 06:2x T122 转场锚点、06:1x T121 收口及更早为史料、逐字不回改）**
>
> **① 交付（第 51–56 个交互完现标杆，+37 节 · 续批编号 ⑦）**：伙伴「后续任务一气呵成，不再请示🤝」+「请继续完成未完成的任务。」→ 核实 T121 收口（50/161 demo · 482/1092 节 · 指纹 `570da3a11f57`），先落 T122 转场锚点（`570da3a11f57` → `ba6b2b9df26d`）；用 GitHub Contents API `docs/src/examples?ref=dev` 根清单核实候选六目录均存在后，从剩余 111 页择主题统一、法源独立的**信息与导航展示类 6 页 37 节**：`icon_demo`(INDEX=54, 10 节/3 例)、`time_demo`(140, 10/16)、`timeline_demo`(141, 6/6)、`pagination_demo`(92, 7/12)、`breadcrumbs_demo`(10, 3/7)、`markup_table_demo`(75, 1/4)。六页由 T97 生成基线/手写深度页重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 50→56/161 demo · 482→519/1092 节**；生成说明基线页 103→99、手写深度页（未取证）8→6（`breadcrumbs_demo`/`pagination_demo` 由 tier=None 转完现，账实校准）。
> **② 事实源（法源链不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `output/_qicon_src/`(3) / `_qtime_src/`(16) / `_qtimeline_src/`(6) / `_qpagination_src/`(12) / `_qbreadcrumbs_src/`(7) / `_qmarkuptable_src/`(4)，合计 **48 份**；六组法源子代理并行；字节数 + GitHub API `size` 逐一吻合、git blob SHA-1 与 API `sha` 逐一吻合（六组全通过）、CR 计数 0。**本批六组目录数与 JSON 例数精确 1:1**（3/3、16/16、6/6、12/12、7/7、4/4），无空目录、无超出份数（对照 T120 QFabAction / T118 QPageContainer 的 404 空目录、T121 QRadio 12>11 / QFile 15>14 超出，如实标注不硬凑）。
> **③ 受控语义（坑位 22）**：`NovaTime.valueChanged(var)` 与 `NovaPagination.pageRequested(int)` 只发信号不自写 `modelValue`/`page`，本批采用「属性位绑定读回 + `on<Signal>` 状态位驱动」等效接线（`tm1`/`pg5` 实证），**不宣称全链路 v-model 复刻**；`size`/`icon`/`color`/`monochrome`/`cloudFallback`/`materialSymbolsVariations`/`namingConvention`/`importGuide`/`a11yLabel`/`modelValue`/`format24h`/`withSeconds`/`tint`/`hourOptions`/`additional`/`hint`/`layout`/`side`/`propsOnly`/`responsiveVariant`/`activeColor`/`inputStyle`/`maxPages`/`boundaryLinks`/`ellipses`/`arrows`/`separator`/`gutter`/`align`/`dense`/`title`/`columns`/`rows` 等可观测属性位由 `snapshot` 与状态行读回，每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层勘误与取证环境（如实、非组件缺陷、SOP 不改库）**：生成器新增 **`children` 注入支持**（默认槽子项）——`timeline_demo` 截图目检发现 `NovaTimelineEntry` 在 `NovaTimeline` 的 `Column` 默认槽中不自动获得宽度（宽 0 → 条目文字不可见），注入时补 `width: parent.width` 后重拍目检通过；`breadcrumbs_demo` 注入 3 个 `NovaBreadcrumbsEl` 子项（宿主 `_layout()` 会设 `el.width`/`el.crumbsRef`），目检「首页 / 组件 / 面包屑」与分隔符可见。`pagination_demo` 第 2 节误用 `label`（`NovaPagination` 内部按钮属性、非根属性），真机报 `Cannot assign to non-existent property "label"` → 改根上 `a11yLabel` 属性位，复跑六页全绿。沿用 T119–T121 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow` 静态形式、applyTheme 双设、不装 Python 消息回调）。六页 `--page` 与 e2e 全程 **0 消息 0 噪声**，无冷/热态差异；仅全量 161 页累计 69 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 54/140/141/92/10/75` 全 `ok:true`、exercised 10/10/6/7/3/1（**37/37 节 · 0 QML 错误 0 噪声**）/ 真实宿主端到端 **37/37 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0 error 0 warning** / `gen_usage_demos.py --check` 198 生成文件 · 62 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（69 条图标资源噪声如实，`output/_full_gate_t122.log`，timeline 修正后重跑最终态）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过、中文可读（本批指定 `QT_QPA_FONTDIR`）。
> **⑥ 如实标注与边界**：Quasar 版本化/说明性用法（Accessibility v2.25+、Custom ellipsis v2.30+、Localized digits v2.31+、Material Symbols variations、Webfont/SVG 导入与图片格式、Custom ad-hoc locale、QInput/Vue Router 组合、原生表单提交、CSS class、服务端与响应式语义）Qt 无 1:1 对等，本库以属性位与 signal 等效、不虚报；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 56 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **99 个生成说明基线页 + 6 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.14 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-12 06:1x · T121 收口（第⑥批表单/输入控件类续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-12 06:1x**；下方 06:0x T121 转场锚点、21:0x T120 收口及更早为史料、逐字不回改）**
>
> **① 交付（第 45–50 个交互完现标杆，+77 节 · 四批计划收官后第 ⑥ 批续批）**：伙伴「继续第⑥批，按同范式推进」+「请继续完成未完成的任务。」→ 核实 T120 收口（44/161 demo · 405/1092 节 · 指纹 `7ebd7a224b5c`），先落 T121 转场锚点（`7ebd7a224b5c` → `6d35364f002b`）；用 GitHub Contents API `docs/src/examples?ref=dev` 根清单核实候选六目录均存在后，从剩余 117 页择主题统一、法源独立的**表单/输入控件类 6 页 77 节**：`field_demo`(INDEX=45, 18 节/22 例)、`radio_demo`(101, 11/11)、`option_group_demo`(86, 12/12)、`range_demo`(102, 17/30)、`knob_demo`(66, 8/8)、`file_demo`(46, 11/14)。六页由 T97 生成基线重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 44→50/161 demo · 405→482/1092 节**；生成说明基线页 109→103、手写深度页（未取证）8→8（本批 6 页均为 `generated-baseline`，无 tier=None 转换）。
> **② 事实源（法源链不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `output/_qfield_src/`(22) / `_qradio_src/`(12) / `_qoptiongroup_src/`(12) / `_qrange_src/`(30) / `_qknob_src/`(8) / `_qfile_src/`(15)，合计 **99 份**；六组法源子代理并行；字节数 + GitHub API `size` 逐一吻合、git blob SHA-1 与 API `sha` 逐一吻合（六组全通过）、CR 计数 0。目录数 vs JSON 例数：QField 22/22、QOptionGroup 12/12、QRange 30/30、QKnob 8/8、**QRadio 12 > 11 例**、**QFile 15 > 14 例**，超出份数如实标注不硬凑 1:1；本批六目录均存在、无空目录（对照 T120 QFabAction / T118 QPageContainer 的 404 空目录先例）。
> **③ 受控语义（坑位 22）**：`NovaRadio`/`NovaOptionGroup`/`NovaRange`/`NovaKnob`/`NovaFile` 的 `valueChanged(var)`（及 `NovaKnob.dragging` / `NovaRange.changed` / `NovaFile.selectRequested` / `NovaField.cleared`/`validated`）只发信号不自写 `modelValue`，本批采用「属性位绑定读回 + `on<Signal>` 状态位驱动」等效接线（每页 2–3 处实证），**不宣称全链路 v-model 复刻**；`NovaFile.selectRequested(filters)` 按组件设计只发意图不写盘，宿主侧文件对话框不在 demo 范围。`label`/`tint`/`filled`/`outlined`/`standout`/`borderless`/`rounded`/`square`/`forceDark`/`clearable`/`customControlH`/`prefix`/`labelSlot`/`bottomSlots`/`loading`/`error`/`errorMessage`/`checked`/`checkedIcon`/`dense`/`leftLabel`/`sizes`/`type`/`options`/`optionLabel`/`optionValue`/`optionDisable`/`inline`/`keyboardNavigation`/`step`/`vertical`/`min`/`maxRange`/`snap`/`markers`/`markerLabels`/`trackSize`/`dragRange`/`lazyInput`/`nullValues`/`reverse`/`dark`/`leftLabelValue`/`modelValue`/`showValue`/`max`/`innerMin`/`angle`/`name`/`hint`/`tintColor`/`multiple`/`fileCount`/`maxFiles`/`accept`/`maxFileSize` 等可观测属性位由 `snapshot` 与状态行读回，每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层与取证环境（如实、非组件缺陷、SOP 不改库）**：生成器内置**公共初值按名去重**（`label`/`val`/`modelValue`/`options`/`size`/`width;height` 与 per-section 属性冲突时由后者覆盖），避免 T120 目检发现的「纯色块 / 零尺寸」缺陷重现；沿用 T119/T120 **每页独立进程** e2e/截图范式（坑位 130：`QQuickWindow.grabWindow` 静态形式、applyTheme 双设、不装 Python 消息回调），避免 Popup 系 `Loader` 切换残留。本批六页 `--page` 与 e2e 全程 **0 消息 0 噪声**，无冷/热态差异需标注；仅全量 161 页累计 153 条 `QML Image:` 离线图标资源噪声（如实、非 QML 错误）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 45/101/86/102/66/46` 全 `ok:true`、exercised 18/11/12/17/8/11（**77/77 节 · 0 QML 错误 0 噪声**）/ 真实宿主端到端 **77/77 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0 error 0 warning** / `gen_usage_demos.py --check` 206 生成文件 · 58 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（153 条图标资源噪声如实，`output/_full_gate_t121.log`）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过、中文可读（本批指定 `QT_QPA_FONTDIR`）。
> **⑥ 如实标注与边界**：Quasar 版本化/说明性用法（Range width limits v2.26+、Custom Label/Value/Disable props v2.17+、Vue 组合/原生表单提交、CSS class、服务端与响应式语义、QField/QOptionGroup/QRange 的 QItem/QToggle 组合示例）Qt 无 1:1 对等，本库以属性位与 signal 等效、不虚报；QRadio 12>11、QFile 15>14 不硬凑；a11y 报告 `interactive 44` 为 a11y 分类口径、与交互完现 50 页不同口径，如实挂账不动门禁脚本；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **103 个生成说明基线页 + 8 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.13 + 当日日志（12-12）+ CHANGELOG。
> **🆕 12-11 21:0x · T120 收口（第⑤批按钮/动作类续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-11 21:0x**；下方 20:5x T120 转场锚点、20:4x T119 收口及更早为史料、逐字不回改）**
>
> **① 交付（第 39–44 个交互完现标杆，+50 节 · 四批计划收官后第 ⑤ 批续批）**：伙伴「继续第⑤批，按同范式推进」→ 核实 ①②③④ 全部收官（④ 由 T117 六页 + T119 六页两波推进），从剩余 123 页择主题统一、法源独立的一组：`btn_demo`(INDEX=12, 16 节/20 例)、`btn_dropdown_demo`(13, 5/11)、`btn_group_demo`(14, 1/4)、`btn_toggle_demo`(15, 4/6)、`fab_demo`(44, 12/16)、`fab_action_demo`(43, 12/16)。六页由 T97 生成基线/手写深度页重写为逐节真交互（真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted` 完整契约。**交互完现 38→44/161 demo · 355→405/1092 节**；生成说明基线页 114→109、手写深度页（未取证）9→8（`btn_demo` 由 tier=None 转完现，账实校准）。
> **② 事实源（法源链不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `output/_qbtn_src/`(20) / `_qbtndropdown_src/`(11) / `_qbtngroup_src/`(4) / `_qbtntoggle_src/`(7) / `_qfab_src/`(16) / `_qfabaction_src/`(**0**)，合计 **58 份**；六组法源子代理并行；字节数 + GitHub API `size` 逐一吻合、git blob SHA-1 与 API `sha` 逐一吻合（五组非空目录全通过）、CR 计数 0。目录数 vs JSON 例数：QBtn 20/20、QBtnDropdown 11/11、QBtnGroup 4/4、QBtnToggle **7 > 6 例**、QFab 16/16、QFabAction **0/16**——`docs/src/examples/QFabAction` 上游 Contents API 404、仓库 tree 明示不存在，`q-fab-action` 16 例并入 QFab 目录，**空目录留档、如实标注不硬凑 1:1**。
> **③ 受控语义（坑位 22）**：`NovaFab`/`NovaBtnDropdown` 的 `show`/`hide`/`toggle`/`requestToggle` 只发 `updateModelValue(bool)` 不自写 `modelValue`，宿主 `onUpdateModelValue` 写回（本批 `fb2`/`bd1` 接线实证）；`NovaBtnToggle` 的 `valueChanged(var)` 由 `select()`/`clear()` 发出、`NovaFabAction` 的 `clicked()` 由 `click()` 发出，均宿主状态位驱动；`text`/`tint`/`icon`/`round`/`square`/`stack`/`variant`/`halign`/`size`/`margin`/`percentage`/`ripple`/`glossy`/`label`/`split`/`hover`/`persistent`/`outline`/`options`/`dense`/`nonExpandable`/`expandableMode`/`externalLabel`/`hideIcon`/`inset`/`stagger`/`slots`/`qpagesticky`/`draggable`/`revealed`/`delay`/`anchor` 等可观测属性位由 `snapshot` 与状态行读回，每节 `snapshot→exercise→snapshot` 前≠后。
> **④ 页面层勘误与取证环境（如实、非组件缺陷、SOP 不改库）**：截图目检发现 `btn_demo` 2–16 节与 `btn_dropdown_demo` 2–5 节组件缺文字初值显示为纯色块、`btn_group_demo` 无默认槽子项导致组件零尺寸不可见 → 生成器补公共初值（`text`/`label`，与 per-section 属性去重）并为 `NovaBtnGroup` 注入 3 个 `NovaBtn` 子项，重生成后全部可见、qmllint 与六页 `--page` 全绿；沿用 T119 **每页独立进程** e2e/截图范式（避免 Popup 系 `Loader` 切换残留）；`fab_demo` 冷启动首轮 12 条非噪声提示消息、`btn_dropdown_demo` 5 条 `QML Image:` 图标噪声均为冷/热态偶发，热态复跑六页 **0 消息 0 噪声**，如实标注。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 12/13/14/15/44/43` 全 `ok:true`、exercised 16/5/1/4/12/12（**50/50 节 · 0 QML 错误**）/ 真实宿主端到端 **50/50 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0 error 0 warning** / `gen_usage_demos.py --check` 218 生成文件 · 52 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161（interactive 44 · semantic 35 · decorative 82）/ 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0**（107 条 `QML Image:` 图标资源噪声如实）/ 18 张截图（6 页 × 亮初始/亮全演练/深空，1360×920）目检通过、中文可读。
> **⑥ 如实标注与边界**：Quasar 版本化/说明性用法（Hover v2.26+/v2.27+、Animating the actions v2.30+、Vue Router 组合示例、原生表单提交、CSS class、服务端与响应式语义）Qt 无 1:1 对等，本库以属性位与 signal 等效、不虚报；QFabAction 空目录不硬凑；`check_qmllint.py` 全库 warning 属 `src/` 存量欠债（本批只改 `examples/` + `output/`）；**零发布**（仍 1.19.0，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：剩余 **109 个生成说明基线页 + 8 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.12 + 当日日志 + CHANGELOG。
> **🆕 12-11 20:4x · T119 收口（第④批续批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-11 20:4x**；下方 20:1x 转场锚点、20:0x T118 收口及更早为史料、逐字不回改）**
>
> **① 交付（第 33–38 个交互完现标杆，+43 节 · 四批计划第 ④ 批推进）**：伙伴「继续第④批，按同范式推进」→ 核实 ①②③ 收官、④ 服务/复合类由 T117 推进 6 页，按同主题续批 6 页：`scroll_area_demo`(INDEX=110, 7 节/10 例)、`virtual_scroll_demo`(158, 8/15)、`popup_edit_demo`(98, 7/8)、`tooltip_demo`(146, 4/6)、`popup_proxy_demo`(99, 4/4)、`carousel_demo`(22, 13/17)。六页由 T97 生成基线/手写深度页重写为逐节真交互（真实组件 + 可操作控件 + 状态行可见反馈 + `on<Signal>`/`onClicked` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted`/`interactive`/`interactiveSections`/`exerciseContract`/`handcrafted`。交互完现 **32→38/161 demo · 312→355/1092 节**；生成说明基线页 119→114、手写深度页（未取证）10→9（`tooltip_demo` 由 tier=None 手写页转完现，账实校准）。
> **② 事实源（法源链不悬空）**：Quasar dev 六组 `.vue` 逐字留档 `output/_qscrollarea_src/`(10) / `_qvirtualscroll_src/`(15) / `_qpopupedit_src/`(8) / `_qtooltip_src/`(8) / `_qpopupproxy_src/`(4) / `_qcarousel_src/`(17)，合计 **62 份**；六组法源子代理并行；字节数 + GitHub API `size` 逐一吻合、git blob SHA-1 与 API `sha` 逐一吻合（六组全通过）；目录数 vs JSON 例数如实标注：QScrollArea 10/10、QVirtualScroll 15/15、QPopupEdit 8/8、QPopupProxy 4/4、QCarousel 17/17、**QTooltip 8 份 > 6 例、不硬凑 1:1**。
> **③ 受控语义（坑位 22）**：`NovaVirtualScroll.scrollToIndex()` 真调用 + 状态位读回；`NovaPopupEdit`/`NovaTooltip`/`NovaPopupProxy`/`NovaCarousel` 的 `modelValue`/`updateModelValue` 为受控契约（组件只发信号不自写，宿主状态位驱动）；本批 `itemSize`/`horizontalVariant`/`templates`/`tableType`/`anchor`/`breakpoint`/`title`/`buttons`/`modelValue`/`navigationPosition`/`controls`/`fullscreen` 等为可观测属性位，`snapshot` 与状态行真实读回，非空壳声明。
> **④ 页面层勘误与取证环境（如实、非组件缺陷、SOP 不改库）**：e2e 单进程切页在 `popup_proxy_demo` 卡住（Popup 系组件于 `Loader` 切换时的销毁残留），改为**每页独立进程**取证（与 `--page` 门禁同机制、坑位留痕），截图同步改独立进程；`carousel_demo` 冷启动 26 条 `QML Image:` 图标资源噪声、`popup_proxy_demo` 1 条 `Member implicitHeight ... overrides a member of the base object` 库既有属性覆盖提示、`QFontDatabase` 字体目录提示，均非 QML 错误（门禁 `BAD_SIGNALS` 零命中）；深空顶栏 thumb 停亮色为宿主既有 quirk（非本批对象）；**全程未改 `src/`**。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 22/98/99/110/146/158` 全 `ok:true`、exercised 13/7/4/7/4/8（**0 QML 错误**）/ 真实宿主端到端 **43/43 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0 error 0 warning** / `gen_usage_demos.py --check` 228 生成文件 · 47 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS · 真机失败 0**（`output/_full_gate_t119.log`，1 条 Qt 资源噪声如实）/ 18 张三象截图（6 页 × 亮初始/亮滚动/深空，1360×920）目检通过，`QT_QPA_FONTDIR` 指定后中文可读。
> **⑥ 如实标注与边界**：Quasar 版本化/说明性用法（Accessibility v2.25+、Sync and async、Utility classes、CSS class、Vue 默认槽、With QTable/With QScrollArea 组合示例、服务端与响应式语义）Qt 无 1:1 对等，本库以属性位与 signal 等效、不虚报；`check_qmllint.py` 全库 1111 warning vs 基线 593 属 `src/` 存量欠债（本批只改 `examples/` + `output/`），如实挂账不动基线。**零发布**（仍 1.19.0，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：四批计划 ④ 服务/复合类推进中；剩余 **114 个生成说明基线页 + 9 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.11 + 当日日志 + CHANGELOG。
> **🆕 12-11 20:1x · T119 转场锚点（第④批服务/复合类续批起点 · 活动项目 pyside-nova · **最后更新：2026-12-11 20:1x**；下方 20:0x T118 收口及更早为史料、逐字不回改）**
>
> **① 转场核实**：T118 已完整收口（容器布局续批 7 页 · +27 节 · 交互完现 **32/161 demo · 312/1092 节** · 投影指纹 `d0b97b850e0d`）；八处账本 CRLF / `loneLF=0`、零发布仍 1.19.0（HEAD `751ed38`、tag `v1.19.0`）。
> **② 伙伴新指示**：「继续第④批，按同范式推进」→ 核实四批计划 ①②③ 已收官、④ 服务/复合类由 T117 推进 6 页（menu/dialog_shell/modal/editor/uploader/tree），按**同主题续批**继续。
> **③ 本批范围（6 页 · 43 节）**：`scroll_area_demo`(INDEX=110, 7 节/10 例)、`virtual_scroll_demo`(158, 8/15)、`popup_edit_demo`(98, 7/8)、`tooltip_demo`(146, 4/6)、`popup_proxy_demo`(99, 4/4)、`carousel_demo`(22, 13/17)。六页 `usageSource` 均为 `upstream/cache/usage-2.35.5/Q*.json`，Quasar dev `docs/src/examples/QScrollArea`/`QVirtualScroll`/`QPopupEdit`/`QTooltip`/`QPopupProxy`/`QCarousel` 六组法源子代理并行逐字留档 + 字节数 / git blob SHA-1 双校验；生成说明基线页 119→113。
> **④ 同范式（不变）**：真实组件实例 + 可操作控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径；`demo.json` 升 `interactive-handcrafted`/`interactive`/`interactiveSections`/`exerciseContract`/`handcrafted`；判据 `--static` / 逐页 `--page` / qmllint 双根 / 冻结面 161 / a11y 161/161 / e2e 状态行前≠后 + 三象同步 / 三象截图 / 全量 161/161 / 八处落账 / `gen_prompt.py` 重投影 / 零发布。
> **⑤ 再下一批**：剩余 113 个生成说明基线页 + 10 个手写深度页按同范式继续分批补齐。
> **🆕 12-11 20:0x · T118 收口（容器布局续批 7 页 · 活动项目 pyside-nova · **最后更新：2026-12-11 20:0x**；下方 19:2x 及更早为史料、逐字不回改）**
>
> **① 交付（第 26–32 个交互完现标杆，+27 节 · 第 ③ 批同主题续批）**：伙伴「继续第③批，容器布局那批」→ 核实容器布局批核心五页（Card/ExpansionItem/Stepper/Tab/Table）已 5/5 全部 `interactive-handcrafted`、无剩余；按同主题续批推进布局/容器类剩余 7 页：`drawer_demo`(38, 6 节)、`splitter_demo`(124, 10)、`layout_demo`(67, 2)、`page_demo`(89, 2)、`page_container_demo`(88, 2)、`page_scroller_demo`(90, 3)、`page_sticky_demo`(91, 2)。七页由 T97 生成基线重写为逐节真交互（真实组件 + 控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot(idx)/exercise(idx)` + 演练条同路径），`demo.json` 升 `interactive-handcrafted`/`interactive`/`interactiveSections`/`exerciseContract`/`handcrafted`。交互完现 **25→32/161 demo · 285→312/1092 节**；生成说明基线页 126→119。
> **② 事实源（法源链不悬空）**：Quasar dev 七组 `.vue` 逐字留档 `output/_qdrawer_src/`(9) / `_qsplitter_src/`(10) / `_qlayout_src/`(2) / `_qpage_src/`(1) / `_qpagecontainer_src/`(0) / `_qpagescroller_src/`(3) / `_qpagesticky_src/`(2)，合计 27 份；QPageScroller 3 + QPageSticky 2 已做字节数 + git blob SHA-1 双校验 5/5 吻合、无空目录；**QPageContainer 上游无独立 examples 目录、留档 0 份，如实标注不硬凑 1:1**；其余五组如实标注为本批法源回收、未逐一做远端 hash 交叉校验（环境代理限制，与 T117 QUploader 同口径）。
> **③ 受控语义（坑位 22）**：`NovaSplitter.stepBy()` 只发 `updateModelValue(size)` 不自写 modelValue，宿主 `onUpdateModelValue` 写回状态位；`NovaLayout.toggleDrawer()` / `NovaPageScroller.refresh()` 只发意图/无属性自写；`onResized` 仅拖拽结束一次性上报；本批 `limits`/`unit`/`reverse`/`separatorAriaLabel`/`dark`/`disable`/`a11yLabel`/`padding`/`clipContent`/`position`/`expand`/`offset`/`scrollOffset`/`responsibilities`/`bordered` 等均为可观测属性位，状态行与 `snapshot` 真实读回。
> **④ 页面层勘误（如实、非组件缺陷、SOP 不改库）**：首轮 3 页 exercised 不达标——layout 第 2 节 `toggleDrawer()` 无 `drawerItem` 时 `drawerOpen` 恒 false、page_scroller 第 3 节 `refresh()` 不改属性、splitter 第 9 节 `stepBy(-15)` 不发 `resized`，均改状态位 + 真调用的双驱动；**`splitter_demo` 库既有绑定循环规避**：完整栈定位 `NovaSplitter.qml:198:13 → 204:9`（`handle.implicitHeight: splitter.horizontal ? splitter.height : splitter._thickness`），经四支隔离探针逐层二分（脱离宿主加载仍环 → 单卡仍环 → 增量结构全不环 → 属性归零 `all plain` loop=0、单实例二分唯 `sp2` 触发），确认 `horizontal: st.c2===1` 这一**绑定**是唯一触发条件；改 `horizontal: false` 常量初值 + `s2()` 内命令式赋值 `sp2.horizontal = (st.c2===1)`，生成器 `output/_t118_gen.py` 同步，复跑 `--page 124` `ok:true` 10/10、0 消息 0 噪声；**全程未改 `src/`**。另有一次正则「plain 化」误破坏 QML，已从备份恢复（史料不回改）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 七页 `--page 38/67/88/89/90/91/124` 全 `ok:true`、exercised 6/2/2/2/3/2/10（**0 QML 错误、0 噪声**）/ 真实宿主端到端 **27/27 节状态行前≠后** + 七页各三象 `pal.mode` 3/3 同步 / qmllint 双根七页 **0 error 0 warning** / `gen_usage_demos.py --check` 238 生成文件 · 42 手写页 · PASS 幂等 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS · 真机失败 0**（86 条 Qt 图标资源噪声如实标注，非 QML 错误）/ 21 张三象截图（7 页 × 亮初始/亮滚动/深空，1360×920）目检通过，本批指定 `QT_QPA_FONTDIR` 后中文可读（无方块，如实标注与 T117 取证环境差异）。
> **⑥ 如实标注与边界**：Quasar `view` prop / containerized QLayout / `style-fn` / CSS class / 服务端与路由语义 Qt 无 1:1 对等，本库以属性位与 signal 等效、不虚报；`check_qmllint.py` 全库 1111 warning vs 基线 593 属 `src/` 存量欠债（本批只改 `examples/` + `output/`），如实挂账不动基线。**零发布**（仍 1.19.0，无 commit / push / 升版 / tag / PyPI / 站点）。**⑦ 下一批方向**：四批计划 ①②③ 已收官、④ 服务/复合类推进中；剩余 **119 个生成说明基线页 + 10 个手写深度页**按同范式继续分批补齐。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.10 + 当日日志 + CHANGELOG。
> **🆕 12-11 19:2x · T117 收口（服务/复合类批 6 页 · 活动项目 pyside-nova · **最后更新：2026-12-11 19:2x**；下方 18:2x 及更早为史料、逐字不回改）**
>
> **① 交付（第 20–25 个交互完现标杆，+69 节 · 四批计划第 ④ 批推进）**：核实容器布局批（③ Card/ExpansionItem/Stepper/Tab/Table）已 5/5 全部完现、无剩余；按四批计划推进 ④ 服务/复合类，`menu_demo`(12 节)、`dialog_shell_demo`(8)、`modal_demo`(8)、`editor_demo`(12)、`uploader_demo`(14)、`tree_demo`(15) 六页由 T97 生成基线重写为逐节真交互（真实组件 + 控件 + 状态行可见反馈 + `on<Signal>` 接线 + 页级 `snapshot/exercise` + 演练条同路径），`demo.json` 升 `interactive-handcrafted`/`interactive`/`interactiveSections`/`exerciseContract`。交互完现 **19→25/161 demo · 216→285/1092 节**。
> **② 事实源**：Quasar dev 五目录 `.vue` 逐字留档 `output/_qmenu_src/`(12) / `_qdialog_src/`(12) / `_qeditor_src/`(9) / `_quploader_src/`(12) / `_qtree_src/`(16)，五组法源子代理并行；字节数 + GitHub API `size`/`sha` 双校验（QMenu 12/12 含 SHA-1、QDialog 12/12 含 SHA-1、QTree 16/16、QEditor 9/9、QUploader 12/12 字节数，远端 hash 交叉校验受环境代理限制未完成，如实标注）；QMenu 12 节/12 例、QDialog 8/12、QEditor 12/9、QUploader 14/12、QTree 15/16，目录数 > 例数如实不硬凑 1:1；`dialog_shell`/`modal` 共用 QDialog 法源。
> **③ 受控语义（坑位 22）**：`NovaMenu`/`NovaDialogShell` 的 `show`/`hide`/`toggle`/`requestDismiss` 只发 `updateModelValue(bool)` 不自写 modelValue，宿主 `onUpdateModelValue` 写回；`NovaTree` 的 `expandAll`/`selectNode`/`toggleTicked` 只发 `updateExpanded`/`updateSelected`/`updateTicked`，宿主写回；`NovaUploader` 的 `open`/`upload` 发意图信号；`NovaModal.open`/`NovaEditor` 属性位直接可观测切换。
> **④ 页面层勘误（如实，非组件缺陷、SOP 不改库）**：`NovaDialogShell`/`NovaModal` 无 `title` 属性（用 `titleSlot` alias）→ 删误用赋值；`NovaTree` 无 `virtualScrollPosition`/`accordion`/`toggleExpand`/`toggleTick` → 改用 `virtualScroll`/`dense`/`expandAll`/`toggleTicked('0')`；`treeNodes` 页级共享数据补声明（首轮 undefined 触发 NovaTree.qml:185 TypeError）；editor 第 1/5 节改为状态位驱动（受控 `modelValue` 与 focusEditor 不产生可观测变化）。
> **⑤ 判据全绿（全部实测）**：`--static` 事实源零漂移 PASS / 六页 `--page 77/37/78/41/155/154` `exercised` 12/8/8/12/14/15 全达标（0 QML 错误、0 噪声；menu 1 条 / dialog_shell 2 条为非噪声提示性消息） / 真实宿主端到端 **69/69 节状态行前≠后** + 六页各三象 `pal.mode` 3/3 同步 / qmllint 双根六页 **0 error 0 warning** / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS 真机失败 0** / 18 张三象截图（6 页 × 亮初始/亮全演练/深空）目检通过。
> **⑥ 如实标注与边界**：Quasar 版本化/说明性用法（hover v2.26+/v2.30+、v2.25+ 虚拟滚动/部分勾选、semantics、anchor semantics、后端 Node/ASP.NET/Spring/PHP/Python/Julia/Perl 服务端示例）Qt 无 1:1 对等，本库以属性位与 signal 等效、不虚报；截图中文方块为取证环境缺字体、非 demo 缺陷；`check_qmllint.py` 全库 1111 warning vs 基线 593 属 `src/` 存量欠债（本批只改 `examples/`+`output/`），如实挂账不动基线。**零发布**（仍 1.19.0，无 commit / push / 升版 / tag / PyPI / 站点）。明细见 `docs/SESSION_HANDOFF.md` 置顶段 + `docs/USAGE_DEMO_FINDINGS.md` §7.9 + 当日日志 + CHANGELOG。
>
## [Unreleased] — 12-11 18:2x · T115/T116 收口 · 容器布局批 Tab + Table（+42 节 · 零发布）

- **交付**：`tab_demo`(16 节/13 例)、`table_demo`(26 节/46 例) 由 T97 生成基线页重写为逐节真交互（真实组件 + 控件 + 状态行 + `on<Signal>` + `snapshot/exercise` + 演练按钮同路径）；交互完现 17→19/161 demo · 174→216/1092 节；容器布局批五页全部完现。
- **事实源**：Quasar dev `_qtabs_src`(13)/`_qtable_src`(47) 逐字留档双校验吻合；QTab 3 节 examples=0、QTable 47>46 例不硬凑。
- **受控语义**：NovaTabs `updateModelValue(name)` 宿主写回 + currentIndex/_tabs 派生；NovaTable 五类方法只发 signal 宿主写回（探针验证 4 类回路）；T115 修 4 处库组件绑定循环触发条件为等效写法、T116 槽组件声明 slotData/cellData 接住注入，均不改库。
- **判据**：static PASS / `--page 129/133` exercised 16/26（Tab 42 图标噪声如实、Table 0 噪声）/ 端到端 16/16 + 26/26 状态行前≠后 + 三象同步 / qmllint 双根 0/0 / 冻结面 161 零漂移 / a11y 161/161 / 全量 161/161 PASS 真机失败 0 / 6 张截图目检通过。
- **边界**：截图中文方块为取证缺字体非 demo 缺陷；check_qmllint warning 为 src 存量欠债；**零发布**（仍 1.19.0）。
## [Unreleased] — 12-11 18:0x · T113/T114 收口 · 容器布局批 ExpansionItem + Stepper（+13 节 · 零发布）

- **交付**：`expansion_item_demo`(5 节/11 例)、`stepper_demo`(8 节/13 例) 由 T97 生成基线页重写为逐节真交互（真实组件 + 控件 + 状态行 + `on<Signal>` + `snapshot/exercise` + 演练按钮同路径）；交互完现 15→17/161 demo · 161→174/1092 节。
- **事实源**：Quasar dev 四目录 `.vue` 逐字留档 `_qexpansionitem_src`(11)/`_qstepper_src`(13)/`_qtabs_src`(13)/`_qtable_src`(47)，双校验吻合、四子代理并行；如实标注 QTabs/QStepper 各 1 节 examples=0、QTable 47>46 例不硬凑。
- **受控语义**：ExpansionItem `updateModelValue(bool)` 宿主写回 + group 互斥；Stepper `updateModelValue(name)` 宿主写回 + `beforeTransition` 即时发 + `_steps` 平铺；T113 修 Flow 内 Text `anchors.verticalCenter`（QML 明禁）。
- **判据**：static PASS / `--page 42/126` exercised 5/8（0 噪声）/ 端到端 8/8 状态行前≠后 + 三象同步 / qmllint 双根 0/0 / 冻结面 161 零漂移 / a11y 161/161 / 全量 161/161 PASS 真机失败 0 / 3 张截图目检通过。
- **边界**：check_qmllint 1111 warning 为 src 存量欠债；零发布（仍 1.19.0）。

## [Unreleased] — 12-11 16:3x · T108–T112 收口 · 状态展示批 5 个全部做完（+14 节 · 零发布）

- **交付**：`avatar_demo`(1 节/6 例)、`badge_demo`(1/7)、`chip_demo`(1/9) 三个单节 T96 手写深度页重写为「唯一节内逐例真交互」；`linear_progress_demo`(6/10)、`skeleton_demo`(5/13) 两个生成基线页重写为逐节真交互，合计 **+14 节**。五页统一 `interactive-handcrafted` + `snapshot/exercise` + 演练按钮同路径 + 状态行可见反馈；`demo.json` sections 逐字不变（单节页恒 `["Usage"]`）。非生成物。
- **单节页约束**：静态门禁要求 sections 逐字一致且 DemoCard 数 = 1，故在唯一卡片内按官方 6/7/9 例逐例分区，`exercise(1)` 汇总调用 ex1..exN 使 `snapshot(1)` 必变。
- **事实源**：Quasar dev 五目录 **47 份 `.vue`** 逐字留档 `output/_q{avatar,badge,chip,linearprogress,skeleton}_src/`（7/7/9/10/14），47/47 字节 + git blob SHA-1 双校验吻合，5 子代理并行 WebFetch。如实标注 QAvatar 7>6 例（多 Squarish.vue）、QSkeleton 14>13 例（多 Card.vue）。
- **受控语义**：五组件无对外信号；NovaChip clicked()/removed() 只发信号、selected/visible 宿主写回（坑位 22）；NovaLinearProgress 内部已有 onIndeterminateChanged/onQueryChanged/onStripeChanged 不得覆盖；t49CapsNovaLinearProgress 13 位与 t38CapsNovaSkeleton 3 位只读镜像真实读回。
- **页面层勘误（非组件缺陷）**：T111 `s4Next()` 误写 `st.s4Write`（应为 `page.s4Write`）致第 4 节 TypeError 被门禁吞掉；T112 紧凑行用 `;` 分隔对象声明致 7 处语法错误、Loader.item 为空。均修复后复验通过，组件 `src/` 零改动。
- **判据**：`--static` PASS / `--page 4/5/26/68/118` exercised 1/1/1/6/5 / 端到端 **14/14 节状态行前≠后** + 三象 `pal.mode` 全同步 / qmllint 双根五页 0/0 / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / `gen_usage_demos.py --check` PASS / 全量 **161/161 PASS 真机失败 0**（`output/_full_gate_t108_112.log`）/ 交互完现 **15/161 demo · 161/1092 节** / 7 张截图逐张目检通过。
- **如实标注**：各组件无 icon/font-size/rounded/align/outline/transparent/size 档/icon-right/glossy/具名色 class/QMarkupTable 独立 prop，以几何字形、Rectangle.radius/color 覆盖、显式 height/size 像素、width+clip 截断、宿主叠加、多实例拼装等效，不虚报 1:1；T38 三位为文档层状态镜像。`check_qmllint.py` 1111 warning vs 基线 593 为 src 存量欠债（本批未动 src），不动基线。
- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。

## [Unreleased] — 12-11 15:5x · T104–T107 收口 · 高交互控件批一口气收尾 4 个（+79 节 · 真打磨 F-16 · 零发布）

- **交付**：`select_demo`(25 节/43 例)、`color_picker_demo`(11/11)、`date_demo`(17/27)、`input_demo`(26/32) 四页由 T97 生成基线重写为逐节真交互标杆（真实组件 + 可操作控件 + 状态行可见反馈 + on 接线 + snapshot/exercise 契约 + 演练按钮同路径），`demo.json` 升 `interactive-handcrafted`。非生成物。
- **事实源**：Quasar dev QSelect/QColor/QDate/QInput 四目录 **118 份 `.vue`** 逐字留档 `output/_q*_src/`（43/11/27/37），118/118 字节与 GitHub API size 吻合；4 个独立子代理并行抓取。如实标注 QInput 目录 37 文件 > QInput.json 32 例。
- **受控语义校准**：四组件内部直接写 modelValue 会断绑定 → 不给声明式绑定；NovaInput/NovaColorPicker/NovaDate 内部已有 onModelValueChanged 不得覆盖 → 用 `Connections`/显式 `valueChanged(var)` 观测回写。
- **真打磨 `NovaSelect.qml` F-16（私有层、公共面零改动）**：`clearable` 清除按钮只发 `cleared()` 不清 `modelValue`（探针坐实 clear() 后仍为 "b"）；补 `onCleared` 置 null/[] 并收起弹层，复核 clear()→null。冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161。
- **判据**：`--static` PASS / `--page 115/30/33/60` exercised 25/11/17/26（均 exercised 达标、图标资源噪声 7/10 条如实、0 QML 错误）/ 端到端 **79/79 节状态行前≠后** + 三象 `pal.mode` 全同步 / qmllint 双根四页 0/0 / 全量 **161/161 PASS、真机失败 0**（`output/_full_gate_t104_107.log`）/ 交互完现 **10/161 demo · 147/1092 节** / 137 条资源噪声如实 / 12 张截图目检通过。
- **如实标注**：Qt Quick 无 dialog 行为 / 命名槽 / 原生 FormData / HTML sanitization / 100k 渲染 / .lazy / dark prop / 波斯历 / ad-hoc locale / QSplitter+QTabPanels / 第三方 mask / 异步校验，相关节以状态镜像 + 等效容器 + T38/T47 位 + 同步规则等效，不虚报 1:1；深空顶栏 thumb quirk 为宿主既有（非本批对象）。
- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。
## [Unreleased] — 12-11 15:1x · T103 收口 · slider_demo 第 6 个逐节真交互标杆（真打磨 F-15 · 零冻结面漂移 · 零发布）

- **交付**：`examples/slider_demo/main.qml` 由 T97 生成基线页（15 节全静态卡片）重写为 15 节逐节真交互——逐字对齐 QSlider.json（15 节/25 例），每节真实 `NovaSlider` + 可操作控件 + 状态行可见反馈 + `onValueChanged`/`onChanged` 写回共享状态（受控语义坑位 22），新增 `snapshot(idx)/exercise(idx)` + 15「演练 N」按钮同路径；`demo.json` 升 `interactive-handcrafted`/`interactive:true`/`interactiveSections:15`/`exerciseContract`。非生成物。
- **事实源**：Quasar dev `docs/src/examples/QSlider/` 25 份 `.vue` 逐字留档 `output/_qslider_src/`，25/25 字节与 GitHub API size 吻合（本机直连 raw 仍 SSL EOF，走 WebFetch 通道）。
- **真打磨组件（写演示中发现）F-15**：`NovaSlider.qml` 气泡可见条件原 `label && (labelAlways || _focused)` 把 labelAlways 从属于 label，致 Quasar `label-always` 单独（无 `label`，LabelAlways/LabelValue/LabelLong/NativeForm.vue 写法）气泡恒隐；改气泡子项渲染为 `labelAlways || (label && _focused)`，真机取证 `label=false,labelAlways=true` visible False→True、`label=true,labelAlways=false` 仍按聚焦；仅改气泡内部、不动根层成员，冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161。
- **判据**：`--static` PASS / `--page 121` `exercised:15`（0 噪声）/ 端到端 15/15 节状态行变化 + 三象 `pal.mode` 全同步 / qmllint 双根 0/0 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**、交互完现 **6/161 demo · 68/1092 节**（img8+rating10+card6+toggle14+checkbox15+slider15）/ 116 条资源噪声如实 / 三张 `t103_slider_*.png` 目检通过。
- **如实标注**：Quasar 具名色以 tint 值等效；img 类为 T47 additive 可配置可观测位（非图片资源渲染）；marker-label slot / 函数·对象映射 / 原生 FormData 在 Qt Quick 无对应组件，以数组标签+状态镜像等效不虚报 1:1；Force dark mode 用深色容器模拟；深空顶栏 thumb 停亮色为宿主 NovaSegmented 既有 quirk（T100/T101 同款，非本批对象）。零发布（仍 1.19.0）。

## [Unreleased] — 12-11 14:5x · T102 收口 · checkbox_demo 第 5 个逐节真交互标杆（零冻结面漂移 · 零发布）



- **口径校准**：高交互控件批（Toggle/Checkbox/Slider/Select/ColorPicker/Date/Input）7 个仅完成 Toggle 1 个（T101 起手），按伙伴原始「先做高交互控件，状态展示接着来」继续 Checkbox，状态展示仍排队在后；T101 日志末尾「下一批状态展示」判断过早，本段校准。

- **交付**：`examples/checkbox_demo/main.qml` 由 T97 生成基线页（353 行、15 节静态卡片）重写为 15 节逐节真交互——逐字对齐 QCheckbox.json，每节真实 `NovaCheckbox` + 可操作控件 + 状态行可见反馈 + `onValueChanged`/`onToggled` 写回共享状态（受控语义坑位 22、数组模型坑位 70），新增 `snapshot(idx)/exercise(idx)` + 15 演练按钮同路径；`demo.json` 升 `interactive-handcrafted`/`interactive:true`/`interactiveSections:15`/`exerciseContract`。非生成物。

- **事实源**：Quasar dev `docs/src/examples/QCheckbox/` 15 份 `.vue` 逐字留档 `output/_qcheckbox_src/`（字节数 + git blob SHA-1 15/15 与 GitHub API 吻合）。

- **勘误（写演示中发现，页面层非组件缺陷）**：首轮真机 `cb7a is not defined` 是 `property alias` 子作用域引用错误，删 alias 改用组件 id 后 qmllint 0/0、真机 PASS；`NovaCheckbox.qml` 零改动。

- **判据**：`--static` PASS / `--page 25` `exercised:15`（0 噪声）/ 端到端 15/15 节状态行变化 + 三象页面色板全同步（顶栏指示器本批亦同步深空）/ qmllint 0/0 / 冻结面 161 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS 真机失败 0**、交互完现 **5/161 demo · 53/1092 节**（img8+rating10+card6+toggle14+checkbox15）/ 三张 `t102_checkbox_*.png` 目检通过。

- **如实标注**：QOptionGroup / 原生 FormData 本库无组件，以共享 modelValue 组 + 状态镜像等效、不虚报 1:1；Force dark mode 用深色容器模拟、图标几何字形避 F-13；orbit `.pth` 本会话完好未复发。零发布（仍 1.19.0）。



## [Unreleased] — 12-11 14:3x · T101 收口 · toggle_demo 第 4 个逐节真交互标杆（零冻结面漂移 · 零发布）



- **交付**：`examples/controls/toggle_demo/main.qml`（1003 行）由 window 深度页转 page 标杆结构，14 节交互原文逐字保留（真实 NovaToggle + 可操作控件 + 状态行可见反馈 + `onValueChanged`/`onClicked` 接线），剥离自带顶栏/导航/底栏、主题由宿主 usage_host 主导（本地 appPal.mode 经 Binding 同步宿主注入 page.pal.mode）；新增页级 `snapshot(idx)/exercise(idx)` + 14 个「演练 N」按钮（与 exercise 走同一页函数，不虚报）；`demo.json` `mode:window→page` + 升 `interactive-handcrafted`/`interactive:true`/`interactiveSections:14`。节标题逐字对齐 QToggle.json（14 节/14 例）。非生成物。

- **可见反馈校准（写演示中发现）**：端到端探针首轮 7 节 status 为 T96 静态说明、不随 exercise 变（门禁 snapshot 取证已过仍不满足「每节可见反馈」），逐节补入动态值，复跑端到端 14/14 节状态行 `status` 前≠后；disable 节演练走模型回写（toggle 本身不可点）如实标注。

- **判据全实测**：`--static` PASS / `--page 143` `{"ok":true,"sections":14,"exercised":14,"interactive":true}`（0 消息 0 噪声）/ 端到端宿主内 14/14 节状态行变化 + 三象 `appPal.mode` 随宿主 light/deepspace/dark 全同步 / qmllint 双根 0 error 0 warning / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 `verify_usage_gallery.py` **161/161 PASS、真机失败 0**、交互完现 **4/161 demo · 38/1092 节**（img 8 + rating 10 + card 6 + toggle 14）、151 条资源噪声如实 / 三张 `t101_toggle_*.png` 目检通过。

- **顶栏指示器 quirk（如实，非本批对象）**：深空内容区三象配色正确、readback `themeMode`/`appPal.mode` 均 deepspace，但宿主分段器 thumb 停「亮色」——`NovaSegmented` 对程序化 `modelValue` 变更 thumb 动画不跟随的既有 quirk（T100 同款），本批未改宿主。

- **环境复发（账实校准）**：上批改写的 `__editable__.pyside_orbit-0.3.0.pth` 跨会话后消失（首轮全量 27 页 `No module named pyside_orbit` FAIL），Python 重建 `.pth` → `D:\Porjects\Nova\PySide6\pyside-orbit\src`、验证子进程覆盖 PYTHONPATH 后仍可见、重跑全量 PASS；跨会话持久性待 CSA 关注（建议正规 `pip install -e`），非代码缺陷。

- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。



## [Unreleased] — 12-11 13:4x · T100 收口 · card_demo 第 3 个逐节真交互标杆（零冻结面漂移 · 零发布）



- **交付**：`examples/card_demo/main.qml` 重写为 6 节逐节真交互（逐字对标 QCard 12 例），每节真实 `NovaCard` + 可操作控件 + 状态行可见反馈 + `on[A-Z]` 接线；页级 `snapshot(idx)/exercise(idx)` 契约、按钮与 exercise 同路径；`demo.json` 升 `interactive-handcrafted` / `interactive:true` / `interactiveSections:6`。非生成物。

- **F-14 规避（demo 层，非组件改动）**：中段坐实「展开内容不撑高卡片」根因（`NovaCard.implicitHeight: body.implicitHeight` 只累加子项 implicitHeight，薄壳 `NovaSlideTransition` 无 implicitHeight）；06 节展开区外包显式 `implicitHeight:0↔72` 容器传导，真机端到端 `s6Card.height` **70→142**（+72），卡片随展开真长高。组件 `NovaSlideTransition.qml` 零 diff，库内根因未修、公共面修复须 CSA 拍板，如实标注不虚报组件已修。

- **判据全实测**：`--static` PASS / `--page 18` `{"ok":true,"sections":6,"exercised":6,"interactive":true}`（0 消息 0 噪声）/ 端到端 6/6 节状态行可见反馈变化 / qmllint 双根 0 error 0 warning / 冻结面 161 零漂移 `e3806f07d68ef65d` / a11y 161/161 / 全量 **161/161 PASS、真机失败 0**、交互完现 **3/161 demo · 24/1092 节**（img 8 + rating 10 + card 6）、164 资源噪声如实 / 三张 `t100_card_*.png` 目检通过。

- **环境修复（工作空间迁移善后）**：conda `pyside6_nova` 的 `__editable__.pyside_orbit-0.3.0.pth` 原指旧路径 `D:\Porjects\PyCharm\...` 致全量门禁子进程 `No module named pyside_orbit`（首轮 161 页全 FAIL），已改写 → `D:\Porjects\Nova\PySide6\pyside-orbit\src`（坑位 90：bash 写 `.pth` 反斜杠被吞，须走 Python），重跑全量 PASS；非代码缺陷。

- **残影清理**：临时探针 `_t100_card_e2e.py`/`_t100_card_shot.py`/`_append_recheck.py` 清理；保留法源 `output/_qcard_src/` 12 份 + `_t100_write_qcard_src.py`、三张 `t100_card_*.png`、`_full_gate_t100.log`。投影指纹 `9721f046d145` → **`eaed818f435c`**。**零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。



## [Unreleased] — 12-11 13:1x · T100 中段转场（进行中，非收口 · 零冻结面漂移 · 零发布）



- **状态**：伙伴「转场，马上🤝」→ 中段进度转场；**`card_demo` 至今仍为 T97 生成基线页、未完现，如实不虚报**。投影指纹 `96e481acac2e` → **`9721f046d145`**。

- **已完成 #48 事实源**：Quasar `dev` `docs/src/examples/QCard/` 12 份 `.vue` 经 Contents API 列全 + `WebFetch` 逐字取回 + 落盘 `output/_qcard_src/`，**12/12 字节数与 API size 逐一吻合**（`Table.vue` 首轮漏抄 `4.3`→`4` 差 2 字节，已勘误复跑吻合）；`QCard.json` = 6 节 / 12 例；门禁索引 `card_demo = 18`（img 57 / rating 103 对照）。

- **已完成 #49 真机组件探针**（`output/_t100_card_probe2/3.py`，offscreen + `init_orbit` 双根 + `QQmlExpression` 逐态读回）：**B 组真生效** `flat=true` → `border.width 1→0`、`elevation 2→5` → `border.color #ced0d6→#b6b7bc`；**C 组真生效** `NovaCardActions.align` right→left→right → 内部 `Row.x 278→8→278`；**F-14 真实缺陷坐实** —— 展开时 `plain.height`/`NovaSlideTransition.height` 0→72，但 `NovaCard.height` 恒 100、`body.childrenRect.height` 恒 100、`cardS.height` 恒 56（`implicitHeight: body.implicitHeight` 只累加子项 implicitHeight，薄壳无 implicitHeight、只给 height 的子项不计入 Column 隐式高度），**点展开卡片不长高、内容溢出卡片**；对照显式 `implicitHeight:64` 后高度 80 正常。

- **实验性 PATCH 勘误（半成品不入库）**：曾对 `NovaSlideTransition.qml` 试加私有 `_contentHeight`/`implicitHeight`/`visible: show||_leaving`，同一探针复跑证明**完全未生效**（`cardS.height` 仍 56、`slide.visible` 恒 True）→ 整段回退，`git diff` 该文件为空、组件零改动；冻结面 161 零漂移 `e3806f07d68ef65d`、a11y 161/161。**F-14 仍为待修真缺陷**，不把未奏效试验记成已修。

- **未完成（新会话继续）**：#50 重写 `card_demo/main.qml` 为 6 节逐节真交互（真实实例 + 控件 + 状态行可见反馈 + `snapshot/exercise` 契约，按钮与 exercise 同路径）；`demo.json` 升级 `interactive-handcrafted` / `interactive:true` / `interactiveSections:6` / `exerciseContract`；#51 自验（`--static` / `--page 18` / qmllint 双根 / 冻结面 / a11y / 全量 161/161 / 三象截图 / 六处账本收口）+ `docs/USAGE_DEMO_FINDINGS.md` 第七节 + 进度 3/161 demo。

- **零发布**：无 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。



## [Unreleased] — 12-11 12:4x · T100 转场锚点（新批次起点 · 进行中，非成果）



- **转场基线**：T99 已收口，投影指纹 `b663ca1a23da` → **`96e481acac2e`**；交互完现 **2/161 demo · 18/1092 节**（img 8 + rating 10），冻结面 161 / `e3806f07d68ef65d`、a11y 161/161、全量 161/161 PASS 真机失败 0；零发布（仍 1.19.0）。

- **伙伴纠偏（认账）**：「我看了一下 NovaCard 演示程序，没有按要求完现啊！」——核实 `examples/card_demo/` 仍为 T97 生成基线页：`demo.json` 无 `tier`/`interactive`/`exerciseContract`，`main.qml` 6 节中 5 节为静态卡片 + T38 状态镜像 JSON 文案，仅 06 节一个按钮，无 `snapshot/exercise` 契约、无逐节真交互、无信号接线。未按「逐节真交互（NovaImg 同款）」标准完现，本批点名优先重做，不虚报覆盖。

- **本批目标（进行中，半成品不入库）**：事实源 Quasar `dev` `docs/src/examples/QCard/*.vue` + `usage-2.35.5/QCard.json`（6 节 / 12 例）→ 重写 `card_demo/main.qml` 为 6 节逐节真交互；写演示中发现即 `_` 私有 PATCH 打磨 `NovaCard`（公共面零改动）；`demo.json` 升级 `interactive-handcrafted`；判据 = `--static` / `--page` 逐节真机 / qmllint 双根 0/0 / 冻结面 161 零漂移 / a11y 161/161 / 全量 161/161 / 三象截图 / 六处账本收口。成果以收口段为准。

- **任务锚点**：#47 转场准备 / #48 QCard 事实源 / #49 组件探针与打磨 + findings 第七节 / #50 重写 card_demo / #51 自验与账本收口。零发布边界不变。



## [Unreleased] — 12-11 12:3x · T99 系统标题栏暗色 + `rating_demo` 逐节真交互 + 组件打磨（零冻结面漂移 · 零发布）



> **账实校准补记（T98b / T99 前段代码此前已落盘未记账，史料段逐字不回改）**：

> - **T98b 真联网改造**：按 CSA「删 `_kit/assets/` 图片、`picsum.photos/500/300?t=' + Math.random()` 动态显示」认账撤除离线等效/两跳脚手架；实测 QML `Image` 联网加载 picsum 全通（初次 Ready 500×300、换 `?t=` 三次 loads 1→2→3→4、0 错误/0 噪声、SSL/302 自动跟随）；删除 6 张本地 PNG 与 `scripts/gen_demo_assets.py`；`examples/img_demo/main.qml` 8 节全改真实 picsum URL，Basic 回归 Vue 原始两行直接绑 `NovaImg.src`；独立进程截图取证点 CHANGE IMAGE 真换图。`docs/USAGE_DEMO_FINDINGS.md` append **F-09（撤回 F-07「离线 CDN 不可用」错误结论）/ F-08 两跳脚手架勘误**。

> - **T99 前段 系统原生标题栏暗色**：内部顶栏已跟随三象，亮的是 Windows DWM 绘制的系统标题栏（不读 QML 色板）。`examples/gallery_launch.py` 增 `TitleBarBridge(QObject)`，经 `DwmSetWindowAttribute` 设 `DWMWA_USE_IMMERSIVE_DARK_MODE`(20/19 兼容) + `DWMWA_CAPTION_COLOR`(35，对齐 `DemoPalette.surface`)，`SetWindowPos(FRAMECHANGED)` 重绘；`usage_host.qml` 在 `applyTheme()` / `Component.onCompleted` 用 `typeof` 守卫调 `syncTheme(code)`。真窗口 `light→deepspace→dark→light` 读回 `0→1→1→0`；`captionColor` 本机 `hr=0x80070057`（该版本不支持精确色，静默降级）如实标注。**F-10** + 坑位 130~132 挂账。

>

> **新增 / 改动**：`examples/rating_demo/main.qml` 重写为 10 节逐节真交互标杆（667 行，事实源 Quasar `dev` 分支 `docs/src/examples/QRating/` 12 份 `.vue`，逐字留档 `output/_qrating_src/`）；`examples/rating_demo/demo.json` 改 `tier=interactive-handcrafted` + `interactive: true` + `interactiveSections: 10` + `exerciseContract`；`src/pyside_nova/qml/Nova/Controls/NovaRating.qml` 私有 PATCH 修 F-11/F-12；`docs/USAGE_DEMO_FINDINGS.md` 追加第六节（F-11/F-12/F-13 + 探针自身勘误 + 分批计划）。

> **写演示中发现 → 真打磨组件（私有 PATCH，零公共面改动）**：**F-11** 点击星星后 `activeFocus=False` 致键盘 ←/→/Home/End 失效（违反 Quasar WAI-ARIA radiogroup roving tabindex）→ 非 readonly 时 `forceActiveFocus()`，真实鼠标取证 `A4=True` / `A5 键盘 ← 3.5→3.0`；**F-12** `MouseArea.enabled: !disable && !readonly` 连带关掉 `onEntered`，readonly 态 tips 气泡死链（T97 基线页恰好把 Tooltips 节写成 readonly）→ 改 `enabled: !disable`，取值拦截仍由 `tapAt()` 内部守卫承担，取证 `hoverIndex=3` / 点击值不变 / 宿主内 `tipOf(2)="Very good!"` 气泡可见。**F-13 如实挂账**：部分 Unicode 字形被 emoji 字体接管致 `tint` 失效（坑位 126 延伸），demo 层改几何字形，不擅自改组件公共面。

> **判据**：`--static` PASS；`--page 103` `{"ok":true,"exercised":10,"interactive":true}`（10/10 节全变化、0 消息/0 噪声/0 错误）；真实宿主端到端 10/10 节状态行可见反馈都变化；qmllint 双根 `rating_demo/main.qml` / `img_demo/main.qml` / `NovaRating.qml` 全 0/0；`check_api_freeze` 161 零漂移 `e3806f07d68ef65d`；`check_a11y` 161/161；全量 `verify_usage_gallery.py` **161/161 PASS、真机失败 0**；三张 `t99_rating_*.png` 目检通过（深空指示器同步、几何字形 tint 生效、零遮挡）。

> **进度与边界**：交互完现 **2/161 demo · 18/1092 节**（`img_demo` 8 + `rating_demo` 10），其余 159 组件 / 1074 节如实挂账，按「高交互控件→状态展示→容器布局→服务复合」四批推进。零 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布；封版 / 发布须 CSA 拍板。

>

## [Unreleased] — 12-11 10:2x · T98 演示程序方向纠偏 + URL 机制校准（真交互标杆 + 组件打磨 · 零冻结面漂移 · 零发布）



> **勘误（史料不圆场）**：上一版（T97）所报 161/161 / 100.0% 仅为**实例化覆盖**；142 个 `generated-baseline` 页只列 Usage 节标题与 API 清单，未复现示例交互。伙伴点名 QImg Basic「点 CHANGE IMAGE 切图」为判据，并要求写演示过程中发现组件问题即打磨。该口径如实降级，基线页记为「说明基线，未完现」；18 个 T96 手写深度页未按 T98 契约取证、不计入完现。

> **新增**：`examples/img_demo/main.qml`（按 Quasar `dev` 分支 10 份 `QImg/*.vue` 官方源码手写全 8 节真交互，`tier=interactive-handcrafted`、`interactive: true`、`snapshot(idx)/exercise(idx)` 契约）；`scripts/gen_demo_assets.py` + `examples/_kit/assets/` 6 张离线 PNG（纯标准库、零 CDN、`--check` 幂等）；`docs/USAGE_DEMO_FINDINGS.md` 打磨发现清单（F-01~F-08）。

> **改动**：`scripts/verify_usage_gallery.py` 升为四层门禁（交互锚点静态判据 + 逐节真机 exercise 取证 + 覆盖率双口径）；`examples/img_demo/demo.json` 与 `_catalog/catalog.json` 改登记（`--catalog/--generate/--check` 重跑幂等，生成器不再覆盖该页）；`NovaImg.qml` 私有 PATCH 修切 `src` 旧图闪暗（F-01）与 spinner qmllint 债（F-02）。

> **F-08 URL 机制校准（伙伴追问 `?t=109` 实际跳到 `fastly…/id/563/…?hmac=…`）**：`curl -I` 实测 `picsum.photos/500/300` 为 302 网关，每次请求随机抽 id 并算确定性 hmac（`/id/237` 两次全同；去 hmac → 400 / 带上 → 200 jpeg 18646 B）；同一 `?t=109` 两次抽到 id/869 与 996；`?t=109&grayscale` 的 Location 含 grayscale 不含 t ⇒ `?t=` 为第一跳 cache-buster。据此把 Basic 改为**两跳等效**：`st.imageUrl` = 恒定 base + `?t=Math.random()`（逐字对标 Vue），`st.resolvedUrl` = 随机抽本地图（等效 302 到不同 id）真正绑 `NovaImg.src`；新增「仅刷新（同 URL）」对照。修掉上一版「只重载不换图」的语义缺口。

> **判据**：8 节逐节 exercise 状态全变化；Change image 真机① 请求 url 的 base 恒定、仅 `?t=` 变化，② 等效 302 Location 指向另一张本地图，画面真换图；「仅刷新」后画面不变而 `loaded` 计数 +1；单页 `--page 57` 返回 `{"ok": true, "exercised": 8, "interactive": true}`；`NovaImg.qml` 与 `img_demo/main.qml` qmllint 双根 0/0；ruff 净；`check_api_freeze` 161 零漂移 `e3806f07d68ef65d`；`check_a11y` 161/161；生成器 `--check` 幂等；四张离屏截图逐张目检通过。

> **进度与边界**：交互完现 **1/161 demo、8/1092 节**；其余 160 组件 / 1084 节按同一范式分批（伙伴本轮明确「其他组件之后再说」）。零 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布。

>

## [Unreleased] — 12-11 08:5x · T97 全量演示程序补齐（161/161 · 零冻结面漂移 · 零发布）



> 伙伴「组件的演示程序都全了吗？」→「全部演示程序都像 Toggle 演示程序那样实现🤝」；两问拍板统一宿主做深 + 161 全量，宿主 `usage_host.qml` 与门禁 `verify_usage_gallery.py` 不变。



### ✨ Added

- **`examples/_catalog/catalog.json`**：161 组件全量账本（A 类 100 / 803 节、B 类 61 / 289 节；逐条 component / module / quasar / kind / class / dir / usageSource / sections / tier / apiDoc 等）。

- **`examples/_catalog/native-usage/*.json`（61 份）**：B 类等效 Usage 事实源，由 `docs/ai/api/*.json` 的属性·信号·方法派生六类节，`upstream_type=nova-native`、`baseline` 明确「无 Quasar Usage 对标，非上游史料」。

- **`examples/_catalog/instantiability.json`**：离屏逐组件实例化探测事实源（ok=137 / sized=2 / nonvisual=4 / error=1 / singleton=17）。

- **`scripts/gen_usage_demos.py`**：`--catalog` / `--probe` / `--generate` / `--check` 四子命令；生成物禁手改、`--check` 幂等、必删孤儿、18 个手写精调页不覆盖。

- **143 个 `*_demo` / 286 文件**：`demo.json` + `main.qml`，每节一张 DemoCard；真实组件实例（139）或如实 API 契约卡片（22）+ 公开属性/信号/方法清单 + 状态行 CAPABILITY / DOC_NOTE / INTEGRATION「可配置可观测状态镜像、非视觉复刻」。



### 📐 口径与修复

- 分级如实标注：`tier=handcrafted` 18 个逐节针对性设计；`tier=generated-baseline` 143 个节全展开但模板化，**不宣称逐节手工精调、不虚报 1:1**。后续逐页升级只需替换 `main.qml` 改 tier，自动发现与门禁不变。

- 实例统一注入 `width:220; height:44`，消除 `implicitHeight` binding loop（坑位 127 同款；NovaSlider / NovaRange 记 `sized`）；`SECTION_HINTS` 把节标题语义映射到公开标量属性作变体、`BLOCK_PROPS` 屏蔽风险属性。

- 首轮真机门禁 4 页 FAIL（`Cannot assign to non-existent property "height"`）：NovaDialogHandle / NovaLoadingHandle / NovaNotifyAction / NovaNotifyHandle 是 QtObject 派生句柄对象，改 `nonvisual` 契约卡片；17 个服务单例 `singleton` 由 import 引用；NovaContextMenu 需宿主上下文记 `error`。

- 账实校准更正：8 个「1 节」页是上游事实源本身单节（156 中 49 个单节），`DRIFT_COUNT 0` 非偷工；`examples/gallery/main.qml` 是旧 23 页分组总览、非 161 逐组件页。



### ✅ 判据

- `verify_usage_gallery.py` **161/161 PASS**（静态零漂移 + 逐 demo 独立子进程真机 + 覆盖率 161/161 = 100.0% / 1092 节 / 真机失败 0）；117 条 Qt 资源噪声如实（离线图标集缺失，非 QML 错误）。

- `gen_usage_demos.py --check` PASS 幂等（286 生成文件 / 18 手写页）· ruff `All checks passed!`（FURB188 → `removeprefix`）· **143 生成页 qmllint 双根 0 error / 0 warning** · `check_api_freeze` 161 零漂移 `e3806f07d68ef65d` · `check_a11y` 161/161 · `gen_prompt.py --check` 同步 ✓（新指纹 `271b08bfcccf`）· 三张离屏截图逐张目检通过。

- **存量挂账**：`examples/controls/` 下 3 个旧 demo 的 7 条 qmllint warning（中文注释误判 / 旧 id 遮蔽）不在本轮新增、且 `check_qmllint.py` 只扫 `src/`；`check_all` qmllint 预算 FAIL 为 6.12 全库旧债（1112 warning / 0 error、6 类超预算），存量不修、如实标注。



### 边界

零 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 封版 / 站点发布；临时取证交付前清理，三张 `t97_*.png` 交付截图保留。



## [Unreleased] — 12-11 07:1x · T96 Usage Gallery 生产线（零冻结面漂移 · 零发布）



> 伙伴「继续打磨库组件、每组件 *_demo、完现各 Quasar Usage、统一在 gallery_launch.py 调用」+「若有更好的打磨方式就依照你的」→ 自主定稿可持续生产线，替代「165 个独立 ApplicationWindow + 5 件套脚手架 + 165 进程」的原方案。



### ✨ Added

- **`examples/_kit/`**：`DemoCard.qml`（Quasar doc-card 四段结构：标题 / 说明 / 示例 / 状态行，`pal` 注入、未注入回落 NovaTheme）、`DemoPalette.qml`（三象应用色板，从 toggle_demo 的 `appPal` 提升、逐值不变）。

- **`examples/gallery/usage_host.qml`**：统一宿主单窗口多页 —— 左导航（Repeater over 自动发现清单）+ 右 `Loader` + 顶栏三象 `NovaSegmented` + 底栏当前组件状态；`demoCatalogJson` 以 JSON 字符串注入、QML 侧 `JSON.parse` 得真数组（避坑位 70）；`demoNav` / `demoLoader` 供离屏门禁取证；`standaloneWindows` 持有 window 模式动态窗口引用（防 GC + 取证）。

- **`examples/gallery_launch.py`** 重写为发现器 + 统一入口：`--demo` / `--list` / `--verify` / `--legacy`；`resource_root()` 保持 PyInstaller（`scripts/build_app.py` 打包目标）兼容；`init_orbit(engine)` 一处注册双根。

- **`scripts/verify_usage_gallery.py`**：三层门禁 —— 静态事实源零漂移（`demo.json.sections` 与 `upstream/cache/usage-2.35.5/*.json` 逐字比对、DemoCard 数、冻结面、entry）+ 逐 demo 独立子进程真机实例化（坑位 49 隔离）+ 覆盖率报告（不把清单当页面）。

- **18 个 `*_demo`**：`btn_demo` 16、`toggle_demo` 14（window 模式，既有）、`rating_demo` 10、`pagination_demo` 7、`card_demo` 6、`linear_progress_demo` 6、`skeleton_demo` 5、`tooltip_demo` 4、`bar_demo` 3、`breadcrumbs_demo` 3、以及 chip / badge / avatar / banner / separator / spinner / circular_progress / space 各 1 节 —— **合计 82 节 Quasar Usage 完现**。每个 `demo.json` 自描述 name / component / quasar / usageSource / entry / mode / sections。



### 📐 口径与修复

- CAPABILITY / DOC_NOTE / INTEGRATION 位（T38 / T47 `t*Caps*` 状态镜像）逐条如实标注，不虚报视觉复刻；Vue Router / 原生 form / 本地化数字 / 独立组件级 dark 等由宿主接线并注明。

- 修复 6 处真机门禁抓出的真实缺陷：根属性遮蔽 context property、`autoColor`/`step`/`spacing` 只读属性误用、`inputStyle` 是 string、`NovaBreadcrumbs` 的 stash 只认直接子项（Repeater 误注入刷 183 条错误）、`NovaBar` 槽依赖父 height 的 binding loop、`NovaRating` ligature 图标缺字体（改字形直出，噪声 110→1 条）。

- 动态创建的 ApplicationWindow 不进 `QQmlApplicationEngine.rootObjects()`，改用宿主 `standaloneWindows` 取证；`qmllint disable unqualified missing-property` 如实标注 QObject 静态类型限制；`pagination_demo` 页根 id 改 `root` 消 `id-shadows-member`。



### ✅ 判据

- `verify_usage_gallery.py` **18/18 PASS**（静态 PASS / 真机零失败 / 82 节 / 覆盖率 11.2%）；`gallery_launch.py --list` 18 行清单正确。

- 新增 2 个 Python 文件 ruff `All checks passed!`；新增 **20 个 QML qmllint 双根 0 error / 0 warning**；`check_api_freeze` 161 类型零漂移 `e3806f07d68ef65d`；`check_a11y` 161/161；`gen_prompt.py --check` 同步 ✓（新指纹 `b407b9977974`）；亮 / 深空 / 切页三张离屏截图逐张目检通过。

- **存量挂账**：`check_all` 的 qmllint 预算 FAIL 为 PySide6 6.12 升级后全库旧债（1112 warning / 0 error、6 类超预算），本轮未改库组件且 `examples/` 不在扫描范围，存量不修、如实标注。



### 🚧 边界

零 commit / push / 升版（仍 1.19.0）/ tag / PyPI / 站点发布；覆盖率 18/161 为首批，剩余组件按同一 `demo.json` 约定增量补齐即可自动进画廊与门禁。

>

## [Unreleased] — 12-10 20:5x · hover 断链清零 + 文字遮挡回归修复（零冻结面漂移）



> 伙伴截图「文字被遮住了；hover 断链的都补上」触发本轮。审计粒度从**文件级**细化到**每个 MouseArea / HoverHandler 的 id 级**，逐件确认「输入 → 消费 → 可见反馈」链；本仓补最后一条真断链 `NovaChip`，跨仓文字遮挡修复见 `pyside-orbit/CHANGELOG.md` 同日段。



### 🐛 Fixed（NovaChip hover 断链清零）

- **根因**：`NovaChip.qml` 的 `chipMa` / `removeMa` 两处 MouseArea **均未开 `hoverEnabled`**，可交互 chip（clickable / removable）悬停零反馈，是全库 hover id 级审计后**唯一剩余真断链**。

- **修法**：加私有 `readonly bool _hovered: (chipMa.containsMouse || removeMa.containsMouse) && (clickable || removable) && !disable`（`_` 不进冻结面），两处 MouseArea 补 `hoverEnabled`；`color` 按 outlined / filled / tinted 三态做**背景色变**并加 `Behavior on color { ColorAnimation { duration: 150 } }`。反馈语言对标 QChip、与 `NovaBtn` 同族 —— chip 是标签/片而非离散选择状态指示块，**不套 Neon**。

- **零漂移**：零新增公开属性，冻结面 161 类型 / `e3806f07d68ef65d` 零漂移。



### 🔁 Reverted（NovaMenu 误判 · 史料不圆场）

- 曾把 `menuHov`（`target: null` 的悬空 `HoverHandler`）当断链接上 `onHoveredChanged: root.updateHover(hovered)`。复核判定它是**刻意的「宿主外部驱动」行为契约**（公开 `updateHover(bool)` 由 target ∪ 菜单命中区的宿主调用，`hover=false` 默认零影响），自驱动会引入双源驱动风险且超诉求范围 → **已回退到 HEAD 原状、零 diff**。



### ✅ 验证

- 全库 hover id 级审计结论：**5 件 Neon**（toggle / checkbox / radio / slider / segmented）+ btn / bottomsheet / editor / field / datagrid（背景色）、range（scale）、rating（`onEntered` 气泡）、drawer / fab / tooltip（HoverHandler 行为反馈）链全完整，断链归零。

- 离屏 QTest 真 `mouseMove` 硬取证：`NovaChip._hovered False→True→False`、背景 alpha `0.119997→0.200000→0.119997`；亮 / 深空 / 暗三档 `NovaSegmented` 选中段文字完整清晰（截图放大目检）。

- `check_api_freeze` **161 类型零漂移** `e3806f07d68ef65d` · `check_a11y` **161/161** · `verify_offscreen.py` **PASS**（Qt 消息 0/0/0）· 改动文件 qmllint **0 error 且 warning 与 HEAD 基线逐文件相等（零新增）**。零 commit/push/tag/PyPI。



## [Unreleased] — 12-10 19:5x · hover Neon 覆盖补全：NovaSlider 断链根治（零冻结面漂移）



> 伙伴两问「NovaSegment 没应用这个效果吗？其他该应用的都确保了吗？」触发全库 hover 审计。NovaSegmented（orbit）漏 Neon、NovaSlider（本仓）断链，两件均补齐。



### ✨ Improved（NovaSlider hover 断链根治）

- **根因**：`NovaSlider` 的 `dragArea` 早开 `hoverEnabled:true` 却无 `containsMouse` 消费方（与 17:4x `NovaCheckbox`/`NovaRadio` 同款断链），hover 从输入层到视觉层完全断开。

- **修法**：加私有 `readonly bool _hovered: dragArea.containsMouse`（`_` 不进冻结面），thumb 加 **Neon 三层同心柔光**——内→外 alpha `.24/.13/.07`、`_thumbSize×3.0`、三层 `100%/74%/50%`、400ms `Easing.OutQuart` + scale `.7→1`、静态全隐；thumb `z:1` 压在辉光之上。与 `NovaToggle`/`NovaCheckbox`/`NovaRadio` 语言统一。

- **零漂移**：零新增公开属性，冻结面 161 类型 / `e3806f07d68ef65d` 零漂移；qmllint warning 与基线一致零新增。



### ✅ 验证

- 离屏 QTest 真 `mouseMove`：`_hovered=False→True→False`、辉光 alpha `[]→[0.07,0.13,0.24]→[]`（硬取证）+ 特写目检通过；`check_api_freeze` 零漂移 · `check_a11y` 161/161 · `verify_offscreen.py` PASS。



## [Unreleased] — 12-10 19:4x · hover 观感定稿为 Neon 霓虹辉光（用户 6 选 1，零冻结面漂移）



> 伙伴要看不同 hover 风格备选：临时做 6 种风格实验室（`output/hover_lab/`，不入库）并排渲染

> 「常态 vs 悬停」对比图，用户选定 **Neon 霓虹辉光**，自主落地 + 自验闭环。



### ✨ Improved（Neon 三层同心辉光）

- **三控件 halo 定稿**：`NovaToggle` thumb / `NovaCheckbox` box / `NovaRadio` ring 的 hover 效果

  由双层柔光改为 **Neon 三层同心柔光**——内→外 alpha `.24/.13/.07`、直径按各控件真实基准 `×3.0`、

  三层占比 `100%/74%/50%`，400ms `Easing.OutQuart` 缓出 + scale `0.7→1` 展开，静态态全隐。

- **层级**：滑块/方框/圆环 `z:1`、图标/勾选标记 `z:2` 压在辉光之上，保证主体清晰不被柔光糊住。

- **零漂移**：继续消费基类私有 `_hovered`、经 `v.host` 显式限定（坑位 116）；零新增公开属性，

  冻结面 161 类型 / `e3806f07d68ef65d` 零漂移；qmllint 五文件 warning 数与基线一致、零新增。



### ✅ 验证

- `verify_offscreen.py` **PASS** · `check_api_freeze` 零漂移 · `check_a11y` 161/161 ·

  全库 qmllint **1112 warning / 0 error**（与基线一致，零新增）；亮色/深空真鼠标 hover 特写逐张目检通过。



## [Unreleased] — 12-10 19:0x · hover 对齐 Quasar 灵动感 + 深空真三档（返工两项，零冻结面漂移）



> 伙伴反馈两点：① 深空与暗色视觉无差别；② hover 圆环太小、不如 Quasar 灵动。自主复刻 + 自验闭环。



### ✨ Improved（hover 双层柔光 · 对齐 Quasar）

- **根因（观感）**：上一轮 halo 是 `_thumbD + 12`（26px）细描边 + 180ms 线性 `ColorAnimation`，

  对照 Quasar `q-focus-helper` 三项全输——Quasar 铺满控件（`width/height:100%`）、

  hover `opacity .15`、过渡 `opacity .4s cubic-bezier(.25,.8,.5,1)`、另有黑白双层 `.1/.4` 叠出层次。

- **修法**：三处 halo（`NovaToggle` thumb / `NovaCheckbox` box / `NovaRadio` ring）统一改为**双层柔光**：

  外层淡实心（tint alpha .13）+ 内层细环（alpha .34），尺寸放大到 `thumb×2+10` / `box+18`（约 2.6×），

  `opacity`/`scale` 走 **400ms `Easing.OutQuart`** 缓出、`scale 0.62→1` 展开；静态态全隐。

  经离屏注入真实鼠标事件截图自验（`_hovered=True`），悬停开关柔光点亮、其余干净，观感灵动。



### ✨ Added（深空真三档色板 · 不再是暗色别名）

- **根因**：`applyTheme` 中深空与暗色都走 `NovaTheme.setDark(true)`，而 `NovaTheme` 只有明/暗二态、

  表面组是 1.18.0 冻结只读令牌——深空从来只是暗色别名，视觉零差别。

- **修法**：画廊新增 demo 层应用色板 `appPal`（按 `nova-forge` prescript 既定架构：库表面组是冻结令牌，

  应用色板下沉宿主，`setBrand`/`setDark` 同步库组件色相与明暗）。深空色板逐值取

  `nova-ndd` MDD-Studio 立项书 `:root`：`page #070B18` / `brand #38E8FF`（青光）/ 紫罗兰补光；

  暗色保持 NovaTheme 灰黑 `#121216` + 品牌蓝。三档**真·互异**，亮/暗共用品牌蓝符合事实源。

  `DemoCard.qml` 加 `pal` 属性接入（带 NovaTheme 兜底，`card.pal` 显式限定零 unqualified）。

- `verify_offscreen.py` 加三档色值**硬断言**（三底色互异 + 深空青光独特 + 深空≠暗色），

  防止未来把 deepspace 偷懒映射回 dark；四张截图（亮/深空/暗/滚动）。



### 🔒 零漂移 / 判据

- **冻结面 161 类型 / `e3806f07d68ef65d` 零漂移**（hover 与色板均为 `_` 私有 / demo 层，无公开成员）。

- `verify_offscreen.py` **PASS**（三档色板互异 + 14/14 + 交互链 + 四截图 + Qt 消息 0/0/0）；

  五改动文件双根 qmllint **0 error**，main/DemoCard **0 warning**，三组件告警与上一轮末态一致；

  全库 **1112 warning / 0 error** 与 17:4x 基线完全相同（零新增、零净增）。



## [Unreleased] — 12-10 17:3x · hover 断链根治 + 布局 Dogfooding + 跨仓三象分段（零冻结面漂移）



> 伙伴「按节奏完成三项任务」——#113 hover 根治（重点）/ #111 布局 Dogfooding / #112 接入 NovaSegment，自主闭环。



### 🐛 Fixed（hover 断链根治 · 重点）

- **根因**：`NovaCheckbox.qml`（基类）与 `NovaRadio.qml` 的 `MouseArea` 早已 `hoverEnabled: true`，

  但**无任何 `containsMouse` / `onEntered` 消费方**——hover 状态从输入层到视觉层完全断链，

  鼠标移上毫无反馈。`NovaRipple` 是 TapHandler 点击水波纹、`NovaFocusRing` 仅键盘焦点，均非 hover，

  不能复用；库内正确范式在 `NovaBtn`（`readonly isHovered: ma.containsMouse` + `_bg` 消费）。

- **修法**：两基类各加私有 `readonly property bool _hovered: ma.containsMouse`（MouseArea 补 `id: ma`），

  视觉层 `NovaToggle` thumb / `NovaCheckbox` box / `NovaRadio` ring 各加以自身为心的 hover 圆环光环

  （对标 Quasar QToggle hover halo），仅 hover 且非 disable/readonly 时显形，带 `ColorAnimation`。

  `_` 前缀不进冻结面（`gen_api_freeze._is_public` / `check_api_freeze._root_tokens` 同口径），

  落实「`_` 私有 PATCH 优先」——**零新增公开属性、161 类型零漂移**。



### ♻️ Changed（布局 Dogfooding · 零 QtQuick.Layouts）

- `toggle_demo/main.qml`：删 `import QtQuick.Layouts`；顶层 `ColumnLayout` → `Column` + 显式高度，

  顶栏 `RowLayout` → `NovaRow`×`NovaCol`（cols 5/2/2/3）、主体左右分栏 → `NovaRow` 骨架 + anchors

  （左 248px 固定 + 右 fill）、底栏 `Layout.*` → width/height。14 组卡片与交互链零改动。



### ✨ Added（跨仓 NovaSegment 接入）

- 顶栏接入 `NovaSegmented`「三象」分段选择器（亮色/深空/暗色，真身在 `pyside-orbit`），

  `main.py` / `verify_offscreen.py` 走 `init_orbit()`（自动 `init_nova()` 并挂双根，坑位 42）；

  受控 `modelValue` + `valueChanged` → `st.applyTheme()` → `NovaTheme.setDark()`。

  **边界**：NovaTheme 只有明/暗二面，深空档无独立令牌（色板归 forge `AppTheme`），只演示受控切换、不虚报配色。

- `verify_offscreen.py` 增三象判据（options=3、受控切换驱动暗色、分段值回读）；截图/交互 14/14 + Qt 0/0/0 PASS。



### 判据与边界

- `check_api_freeze` 161 类型零漂移 `e3806f07d68ef65d` · `check_a11y` 161/161 ·

  五改动文件 qmllint 0 error/0 warning/0 info（双根 `-I`）· demo 三张截图目检通过 ·

  `main.py` 源文件直跑无 ImportError（进主循环）· verify_offscreen PASS。

- qmllint 预算仍为存量 FAIL（1112 warning/0 error、6 类超预算，PySide6 6.12 全库旧债）；

  本轮改动五文件告警净降 31（vs git HEAD），无新增——只降不升，未扩大范围。

- **零** commit / push / tag / PyPI；改动全在工作树。



## [Unreleased] — 12-10 17:0x · NovaToggle 专门画廊 + 组件内部打磨（不改冻结面）



> 伙伴「打磨 pyside-nova 组件，这次 NovaToggle，在 examples\controls\toggle_demo 创建演示程序，

> 完全仿照 Quasar QToggle 的 Usage，相当于创建一个 NovaToggle 专门画廊」。



### ✨ Added

- `examples/controls/toggle_demo/`：`main.qml` + `DemoCard.qml` + `main.py` + `verify_offscreen.py`

  + `README.md` + 三张截图（`toggle_demo.png` / `_scroll.png` / `_dark.png`）。

- **14 组 Quasar Usage 1:1 对照**：Basic / With labels / Keeping color / With icons /

  Custom model values / Indeterminate state / Toggle order / Array model / Dark design /

  Disable / Sizes / With QOptionGroup / With QItem / Native form submit；左栏 14 节导航、

  顶栏全局明暗切换、底栏事实源说明；颜色全取 `NovaTheme` 令牌、图标走 `NovaIconSet` SVG path 直出。

- `verify_offscreen.py`：真实 `QQmlApplicationEngine` 加载 → 14/14 卡片取证 →

  数组模型增删 / 三态循环 / 表单提交事件链 → 亮/滚动/暗三张截图 → Qt 消息分类统计。



### 🔧 Changed（组件内部打磨，零新增公开属性）

- `NovaToggle.qml`：`visual` 换装现在真实读取基类 `keepColor`（关态轨道/滑块仍以 tint 着色）与

  三态图标 `checkedIcon` / `uncheckedIcon` / `indeterminateIcon`；`icon` 仅作三态全空时的回落。

- `NovaCheckbox.qml`：`checked` 支持数组模型「包含 `val`」判定；`toggle()` 在数组模型下增删 `val`

  并返回**新数组**（不就地改共享模型，仍只发 `valueChanged` / `toggled`，与 `use-checkbox` 语义一致）。

- 移除原生 `ScrollBar.vertical`，改为 `NovaTheme.outlineStrong` 细滚动指示器：消除 offscreen 下

  `OpenThemeData() failed ... (SCROLLBAR)` 平台噪声与粗黑/白竖条；左栏改用短英文标题避免裁切。



### 🧹 新增必净（lint 债务只降不升）

- 新增代码 7 处 `var` → `let` / `const`，清零 `block-scope-var-declaration`；

- 新增只读属性统一走 `v.host` 显式限定，避免嵌套 `Component` 内 `root.xxx` 与隐式自身属性访问

  被判 `unqualified`；注释不以 lint 指令前缀开头，清零 `invalid-lint-directive`（**新坑位 116**）。

- 全库 qmllint **1120 → 1111 warning / 0 error**（净降 9；本轮峰值 1127 时降 16）；

  demo 两文件 **0 error / 0 warning**；4 文件复核仅剩存量同类 `unqualified` 等。



### ✅ 判据

- `verify_offscreen.py` **PASS**（14/14 卡片、交互链 6 次、Qt 消息 0/0/0、三张截图目检通过）。

- `check_api_freeze` **PASS**（161 类型零漂移 · 指纹 `e3806f07d68ef65d`）· `check_a11y` **161/161**。

- `check_all`：a11y + API 冻结 **2 PASS** / qmllint 预算 **1 FAIL**（1111 warning / 0 error，

  7 类超预算，PySide6 6.12 升级后的全库存量债务，按口径不擅自扩大范围修复）。



### ⚠️ 如实标注（不虚报复刻）

- 组件级 `dark`、`size` 档位、原生 form `name` 未假实现：以局部深色容器 / dense+scale 近似、

  `objectName` + 宿主序列化对标，均在卡片说明与 README 对照表标注。



### 边界

- 零 commit / push / tag / PyPI；本轮只改工作树。



## [Unreleased] — 12-09 19:4x · 开发环境升级 PySide6 6.12.1（地板不变）



> 伙伴「修正PySide6最新版是6.12.1开发升级到最新版？」→ 选定「升环境·地板不动」。

> 6.12.1 为 Qt 6.12 LTS 首个 patch（2026-12-01，500+ 修复 + 安全补丁，**无新特性**）。



### 🔧 Changed

- **本机 `pyside6_nova` 环境**：PySide6 / Addons / Essentials / shiboken6 **6.12.0 → 6.12.1**，

  Pdf / WebEngine `6.12.0.140 → 6.12.1.140`，Qt `6.12.1`；`pip check` 无破损、9 个 Qt 模块全部可导入。

- **地板 `PySide6>=6.12.0` 不动**：最低兼容线，6.12.1 天然满足；`QtQmlFeatures` 自 6.12.0 起提供，

  抬到 `>=6.12.1` 会无理由排除 6.12.0 用户。详见新增 `docs/QT_COMPATIBILITY.md`。

- 门面：README 中英各加一行「验证版本 6.12.1 / 地板仍 6.12.0」；`mkdocs.yml` nav 挂新页；

  `docs/ai/pages/*` 由 `gen_apidocs` 重跑；`PROMPT.md` 由 `gen_prompt` 重生成

  （顺带修掉 T71 段进快照后未重生成造成的投影过期）。

- **史料性 `6.12.0` 逐字不回改**：`SPEC_V2_COMPAT.md` 实测标题、CHANGELOG 的 T70 段与

  「Verified（Qt 6.12.0 关键坑位沉淀）」、`resources_rc.py` 的 RCC 注释、快照深处「环境约定」行。



### ✅ 6.12.1 实测复核

- `check_api_freeze` **PASS**（161 类型 / `e3806f07d68ef65d` 零漂移）· 定向 pytest **38 passed** ·

  `audit_v2_compat` **五检 PASS**（AI 包 `5f80fbe4c951ae83` 零污染）· `mkdocs build --strict` **rc=0**。

- 本仓零 QML / 零冻结面 / 零版本改动（`__about__` 仍 `1.19.0`）。



### ⚠️ 坑位 96（升级实录）

`pip install -U PySide6==6.12.1` 在带 `~yside6_essentials-*.dist-info` 残留的环境里，

卸载元包 6.12.0 会删掉 `PySide6/__init__.py`，而 pip 判定 Essentials 已满足便不重装 →

`import PySide6.QtCore` 报 `DLL load failed`。修法：`pip install --force-reinstall --no-deps PySide6_Essentials==6.12.1`，

并把 `~` 残留目录改名归档（不删除）。



## [Unreleased] — 12-09 17:1x · 文档残影排查 + 依赖地板校准（1.19.0 发布后工作树，不改冻结面）



> 1.19.0 发布后，对「已退场的 14 件」做了一次全库残影排查：凡现行文档仍把已删类型描述成「仍在本库导出 / 可 import / 只余 13 个转发壳」的，一律修净；史料（CHANGELOG 旧条目、SESSION_HANDOFF 旧段、`api/nova-api-1.18.0.json` 及更早、迁移指引页）逐字保留。



### 🐛 Fixed

- **英文 `README.md` 停在 1.16.0**：157 类型 / LayoutShell 23 / 「The 23 Prescient Layout Shells」/ 91 controls / 20 组合根 / 478 tests 全部校准为 **1.19.0 / 161 / 12 / 116 / 12 / 679**；13 个已迁壳的表格行从「本库壳表」移除，改为 2 行 App-Extension 面板 + 一段「13 壳已迁 `pyside-orbit`」说明；徽标矩阵 13 行保留（资产仍在本库生成与分发）并加同款说明。

- **中文 `README_zh.md`**：版本行 1.16.0 → 1.19.0、157/23 → 161/12、指纹 → `e3806f07d68ef65d`、门禁 23/23+69/69 → **10/10+30/30**、壳表删 13 行补 2 行、`（23 项）`→`（12 项）`、目录树与模块契约链接同步。

- **`docs/index.md`（站点首页）停在 1.3.0**：版本段 / 指纹 `9966483dda5a53c4` → `e3806f07d68ef65d` /「147 个导出类型 · LayoutShell 21」→「161 · 12」/ `pip install pyside-nova==1.3.0` → `==1.19.0` / 指南概述 146→161、91→116。

- **`mkdocs.yml` nav 悬空**：仍列 11 个已删的 `components/Nova*.md`（会 `--strict` 报警）→ 删净，补 `NovaWindow` /`NovaMediaPlayer` / `MIGRATED_TO_ORBIT` 三条；分区标题「组合根容器（20 项）」→「布局壳（12 项：10 原语 + 2 应用扩展）」。

- **`docs/COMPONENT_LIST.md`**：T69 时只跑了 `gen_apidocs` 未跑 `gen_component_list`，两条 App-Extension 描述仍写「LayoutShell/ 只余 13 个 @orbit-forward 转发壳」→ 重生成（161 类型，`docs/ai/pages/` 副本同步）。

- **`docs/controls/NovaTable.current.md`**：NovaTable ↔ NovaDataGrid 对比表的数据层仍写 `pyside_nova.datagrid`（已删）→ `pyside_orbit.datagrid`（1.19.0 起）。

- **`docs/prescript/LAW_NovaOrbit.md` / `LAW_NovaIncubator.md`**：立法时点写的 `Nova.Composite.LayoutShell.<T>` 已失效 →顶部加 T69 校准注（原文逐字保留，注中给出 `Nova.Orbit.<T>` 与迁移页指向）。

- **`project_structure.txt`**：1380 行目录树快照停在 `api/…1.11.0` 时点 → 顶部加快照说明（不谎称现行，权威指向 `COMPONENT_LIST.md` 与 `nova-api-1.19.0.json`）。

- **`pyside-orbit/scripts/check_a11y.py`**：docstring 仍称「nova 侧同名薄转发壳不挂 Accessible」→ 改为「转发壳与 shim 已于 1.19.0 退场，本库是唯一实现与语义事实源」。



### 🔧 Changed

- **依赖地板 `PySide6>=6.8` → `PySide6>=6.12.0`**（CSA 明示「6.12.0 定下来了」）：`pyproject.toml` 与

  **23 处**活文档/示例声明同步（README 中英、CONTRIBUTING 与站点投影、`docs/controls/NovaMarkdown.md` /

  `NovaTable.current.md`、`docs/prescript/WHITEPAPER.md`、3 个示例的运行说明、2 条 `pyproject` 断言）。

  原因：`pyside-orbit` 0.4.0 新增的 `pyside_orbit.store` 依赖 `PySide6.QtQmlFeatures`（6.12 新增，

  PYSIDE-3302），本库与其同栈发布，地板必须一致。API 冻结面 **零变化**（161 类型 / `e3806f07d68ef65d`），

  本轮不改任何 QML 或 Python 公共成员。

- `docs/ai/pages/README_zh.md` 等生成物由 `gen_apidocs` 重跑同步（AI 包指纹 `5f80fbe4c951ae83` 不变：

  该指纹只算 API 类型面，不含文档正文）。

- 保留未改的两处 `6.8`：`docs/ROADMAP.md` 的「Qt Quick Controls（Qt 6.8/6.12）官方类型清单」是对标范围描述，

  `pyside_orbit/datagrid/proxy.py` 的「`invalidate()` 在 6.8~6.12 实测」是技术注记，均非地板声明。



### ✅ 复核

- nova static **3/3 PASS** · `audit_v2_compat` 五检 PASS（AI 包 `5f80fbe4c951ae83` 零污染）· 治理五重 PASS（metrics=19 / anchors=9）· `mkdocs build --strict` **rc=0** · 定向 pytest **81 + 38 passed** · pyside-orbit `check_all` **58/58 ALL GREEN**（pytest **229 passed**）。

- **零** commit / push / tag / PyPI（1.19.0 已发布，本段为发布后工作树增量，归入下次发版）。

**🆕 12-09 T69 · pyside-nova 1.19.0：删除 14 个 `@orbit-forward` 转发展开件 + 冻结面改「按 minor 签、按 patch 发」**（CSA 明示「删除迁移的 14 个组件，nova 按 1.19.0 发版，放宽 gate 的 apiVersion」）



**一、退场面（破坏性，已知并登记）**：13 个提升组合壳（`NovaSetupWizard` / `NovaDesktop` / `NovaMobile` / `NovaFlexLayout` / `NovaChat` / `NovaAgent` / `NovaDE` / `NovaCopilot` / `NovaAIReport` / `NovaOrbit` / `NovaIncubator` / `NovaKiosk` / `NovaSmart`，位于 `Nova.Composite.LayoutShell`）与 `Nova.Controls.NovaDataGrid` 自本版起**不再由 pyside-nova 导出**——它们在 T55/T56/T58 已把实现迁入 `pyside-orbit`（模块 `Nova.Orbit`），nova 侧只剩同名薄壳。**能力零损失**：14 个类型在 `pyside-orbit` 冻结面（0.3.0 · `Nova.Orbit.*`，`NovaDataGrid` 61/17/15）里逐成员保留，迁移只需改 import：`import Nova.Composite.LayoutShell` / `import Nova.Controls` → `import Nova.Orbit 1.0`；`init_nova` → `init_orbit`；`pyside_nova.datagrid` → `pyside_orbit.datagrid`。指引见 `docs/controls/NovaDataGrid.md` / `NovaAIReport.md` 与 `tests/test_t69_orbit_retired.py`。



**二、机制退场（不留残影）**：`gen_api_freeze._forward_src/_orbit_qml_map`、`gen_apidocs` 同名转发解析、`check_api_freeze` 的转发回读、`check_a11y` 的 `FORWARD_MARK` 分支与 14 条契约表登记、`check_qmllint` 的 orbit `-I` 路径、`audit_ceiling` 的 `_orbit_map`、`init_nova._register_orbit_import_path`（反向软接入）、`src/pyside_nova/datagrid/` Python 转发 shim —— 全部删除；`audit_ceiling` 机检面 23 → 12 项（13 壳由 orbit 门禁守）。`gen_apidocs` 增加**孤儿清理**：不再导出的类型，其 `docs/ai/api/*.json` 与 `docs/components/*.md` 随生成器删除。



**三、冻结面与版本口径**：175 → **161** 类型（Controls 117→116 · LayoutShell 25→12），a11y 45/35/95 → **44/35/82**，指纹 `d52b85b61bfc505f` → **`e3806f07d68ef65d`**（1.19.0 清单）。**门禁放宽**：`check_t45_members` / `check_t46_belonging` / `test_api_freeze` / `test_t45_members` 的「包版本 == apiVersion」改为「**major.minor 相等**」，`gen_api_freeze.api_version_of()` 成为唯一派生点 —— patch 发布（1.19.1…）不再重签清单。治理重锚：新建 `parity/archive/governance-baseline-t69.json`，19 指标 / 1 集合现读与 T68 **逐项零倒退**（指标源自时点快照，不受退场影响），`frozen_anchors` / `baseline_body` / `calibration_note` 三处前移，T68/T60/T59/T84 保留史料。



**四、门禁**：static **3/3**（a11y 161/161 · 冻结零漂移 · qmllint 0 error / 571 warning 在预算内）· 治理五重 PASS（29/29）· t45 **60/60** · t46 **64/64** · 棘轮 **80/80** · d1 **21/21** · `audit_ceiling` **10/10 + 30/30 + RTL 10/10** + 断链 **0**（472 条；`NAMES` 由 12 收缩为 10 个 Quasar Layout 原语 ——`NovaWindow` / `NovaMediaPlayer` 属 App Extensions 面板，无 CC-1 / 动效 / RTL 契约，由 `test_appext9.py` 守，不再混算进组合根天花板） · `verify_gallery` 10/10 · `gen_usage_matrix` / `gen_usage_gaps` `--check` PASS · 定向 pytest 全绿。**存量红（与本次无关）**：`test_visual` 缺 `numpy`、`gen_behavior_matrix --check` 冻结锚停在 T42 时点（1.13.0/`72ee62d0…` vs 现盘 `b50ae661…`，早于本轮）。**零** commit / push / tag / 升版发布 / PyPI。



**五、迁移指引与下游校准**：① **迁移页**：新增 `docs/components/MIGRATED_TO_ORBIT.md`（14 行旧→新全名对照 + 老/新 import 写法 + `pyside_orbit.datagrid` 指引 + 三组内部耦合提示），手工维护、由 `gen_apidocs` 的孤儿清理显式豁免（`keep` 集合）并挂进 `components/index.md`「相关」；正文里写明「能力零损失」（14 类型在 `orbit-api-0.3.0.json` 逐成员仍在）。② **下游断链（连带修净）**：`nova-forge` 的双层法源会**自动跟随最新冻结面**，1.19.0 一落盘即暴露三处账实不符 —— `migrate/rules.py` 的 `QTableView` 目标 `Nova.Controls.NovaDataGrid` 悬空（改 `Nova.Orbit.NovaDataGrid`）、三条 `QAbstractTableModel` / `QStandardItemModel` / `QSortFilterProxyModel` 的 runtime 注记仍写已删的 `pyside_nova.datagrid`（改 `pyside_orbit.datagrid`）、`prescript/gui_model.component_doc()` 只读 nova 逐组件页（改为回退迁移索引页并**按本壳裁行**，保「换配方即换文档」）；`pyside-orbit` 三个 demo 仍 `from pyside_nova.datagrid import …`（改 `pyside_orbit.datagrid`），`test_nova_shim_points_here` 改判「shim 已删」，`datagrid/__init__` 文档串与 `docs/MIGRATION_FROM_NOVA.md` 的 shim 口径一并改写。③ **复核**：nova-forge **262 passed / 117 subtests**、pyside-orbit **166 passed** + `check_all` **55/55 ALL GREEN**。



> **🆕 12-09 T68 · 冻结面扫描口径改「缩进定层」（与 pyside-orbit T67 同一实现；本地重签，非版本发布）**：**缺陷**：T58 放宽 `PROP_RE` 后，行级正则把 QML 里 **委托 / 内联组件作用域**的声明一并当成组件公开成员收进冻结面 —— `NovaBtnToggle` 的 `ro on:bool`、`NovaDataGrid` 的 19 项委托属性与 8 个 `onXxxChanged()` 回调名、`NovaTree` 的 18 项节点属性……共 **42 类型 / 150 条签名**。更糟的是 `check_api_freeze.diff_surface` 用 set 比对，冻结面与现网同时含污染项时**门禁永远绿**，污染只在「口径变化」时才暴露。**修法**：`gen_apidocs.parse_qml` 改为 **缩进定层**——只有缩进等于本文件成员最小缩进的行才算组件级成员（委托永远比根深一层）；注释先**逐行状态机**剥掉（`re.sub(r"/\*.*?\*/", …, re.S)` 会把跨行块注释两侧拼成一行，拼出 0 缩进行即把最小缩进拉到 0、整文件成员被静默滤空）。同一实现已落在 `pyside-orbit/scripts/gen_api_freeze.py`（T67）与 `nova-idd/src/nova_idd/astscan.py`（本轮同步），三处一口径。**结果**：类型数 **175 不变**、模块 / a11y 分布不变；指纹 `69e5852d6dbe358e` → **`d52b85b61bfc505f`**；**真公共面无一条被删**——13 个 `@orbit-forward` 转发壳与 pyside-orbit 0.3.0 冻结面（已按同一口径重签）**逐成员零差异**，`NovaDataGrid` 61 props / 17 signals / 15 methods 与 orbit 真身完全一致。**新增护栏**：`check_api_freeze.check_surface_tiers`（**缩进定层来源核验**：冻结面 vs 独立重扫的根层集合逐组全等，多一项=污染、少一项=漏收；并锁「无公开属性」基线白名单 = NovaMorphPool / NovaSpace 两项）；`tests/test_t68_surface_tiers.py` **12 项**（委托/内联组件排除 · 注释伪码不入面不入层 · 剥注释保留行数 · 默认值与行内注释仍从原文取 · 门禁四类反例必须变红）。**顺带修绿一处假测试**：`test_t58_migration::test_member_sets_match_orbit_impl` 原用 `sorted(glob)[-1]` 字符串排序取「最新清单」，实际取到 `nova-api-1.9.0.json`（旧口径下成员数恰好也对得上），改按版本号数字排序，现真正比对 1.18.0。**治理重锚**：新建 `parity/archive/governance-baseline-t68.json`（冻结锚 1.18.0/175/`d52b85b61bfc505f`；19 指标 + 1 集合现读与 T60 基线**逐项一致零倒退**，不因重锚放宽水位；`usage_matrix` / `usage_gaps` 两份生成物签名随重冻前移），`governance_rules.json` 的 `frozen_anchors.fingerprint` / `baseline_body` / `calibration_note` 三处前移，T84 / T60 / T59 基线保留史料不回改。**文档口径**：`gen_api_freeze.render_doc` 的冻结口径表补「**组件根层**」判据说明（进面三行均加「组件根层」限定；「不进面」列增「委托 / 内联组件作用域内的声明」），并写明最小缩进判定 + 剥注释 + 常驻护栏出处 —— 否则人读清单无从知道某些声明为何不在里面。**门禁**：static **3/3**（a11y **175/175** 不变 · 冻结零漂移 · qmllint 0 error）· 棘轮 **80/80** · 治理五重 PASS（29/29）· t45 **60/60** · t46 **64/64** · d1 **21/21** · `audit_ceiling` **23/23 + 69/69 + RTL 23/23 + 断链 0（660 条）** · `verify_gallery` **10/10** · `gen_governance_baseline --check` PASS · `gen_usage_matrix` / `gen_usage_gaps --check` PASS · 定向 pytest **49 passed**（test_api_freeze / test_t58_migration / test_t68_surface_tiers）· `gen_apidocs` 重生成（25 页 + AI 包）。**零** commit / push / tag / 升版 / PyPI。明细 `NOVA_WORKSPACE.md §0` + 当日日志。

>

> **🆕 12-09 T60 · 目录整理：LayoutShell 只余转发壳、orbit 分 LayoutShell/Controls（本地实现，非版本发布）**：承接 T58「壳保留到 2.0 再删」的裁定，本轮做两处**物理整理**，公共面零变化。① **nova 侧**：`NovaWindow` / `NovaMediaPlayer` 自 `Composite/LayoutShell/` 上移 `Composite/` 父目录（与 10 个布局原语同层，`git mv` 保历史），qmldir 改 `../NovaWindow.qml` 转发；`LayoutShell/` 现**只余 13 个 9 行 `@orbit-forward` 转发壳** + README，目录语义即「兼容层」。README 与 qmldir 均标注**计划 2.0 移除**（届时 breaking，升 major + 迁移指南）。② **orbit 侧**：14 类型物理分 `LayoutShell/`（13 组合壳）与 `Controls/`（NovaDataGrid），模块 URI 恒为 `Nova.Orbit`、`import` 写法不变；qmldir 头补「概念域 ≠ 物理目录 ≠ 模块 URI」注记。③ **指纹口径修正**：`types[].file` 原样记录 qmldir 的 `../X.qml`，导致清单出现 `Composite/LayoutShell/../NovaWindow.qml` 脏路径；`gen_api_freeze` 增 `_nova_rel()` 用 `posixpath.normpath` 规范化，`audit_v2_compat` 同口径。nova 指纹 **`86e9e6c9ec4a09c0` → `69e5852d6dbe358e`**、orbit **`da2ca8ecf8f5fb23` → `16785bc2fe8316d0`**，均由生成器实算，公共成员签名逐字不变（175/14 类型数不变）。④ **五处必修**（拆目录后按名猜路径必然落空的静默坑）：nova `audit_ceiling._orbit_map` / `check_a11y._orbit_map` / `gen_apidocs._orbit_qml_map` / `gen_api_freeze._orbit_map` 四处改为**从 orbit qmldir 解析真身路径**；orbit `check_all` 改 `rglob` + `qml_map()`，并新增「物理分组 LayoutShell=13 / Controls=1」断言。⑤ **门禁**：nova static **3/3** · `audit_ceiling` **23/23 + 69/69 + RTL 23/23 + 断链 0** · 棘轮 **80/80**（重锚 `governance-baseline-t60.json`）· `audit_v2_compat` 五检全 PASS · `verify_gallery` **10/10** · `mkdocs --strict` rc=0；orbit `check_all` **46/46** · pytest **34 passed** · `verify_gallery` **13/13** · `verify_demos` **12/12**。**零** commit / push / tag / 升版 / PyPI。

>

> **🆕 12-09 · LayoutShell 13 提升组件跨库迁出至 pyside-orbit（本地实现，非版本发布）**：伙伴定位「nova=纯粹对标 Quasar / orbit=提升库」，13 个自研提升组合壳（SetupWizard/Desktop/Mobile/FlexLayout/Chat/Agent/DE/Copilot/AIReport/Orbit/Incubator/Kiosk/Smart）物理实现迁入 pyside-orbit（Nova.Orbit 模块，0.2.0）；**nova 侧保留同名薄转发壳**（`import Nova.Orbit 1.0 as Orbit` + `Orbit.<T>` 继承），类型名/qmldir/a11y/老 import 全不变；冻结脚本 `gen_api_freeze.py` 识别 `@orbit-forward` 从 orbit 源解析成员 → **175 类型指纹 `86e9e6c9ec4a09c0` 零漂移、无需升 major**；qmllint 脚本加入 orbit import path 消除 13 条假阳性；pyproject 加 `[orbit]` extra。**未迁**：10 个通用布局原语（Quasar Layout 对标本体）+ NovaWindow/NovaMediaPlayer（App Extensions 对标 QWindow/QMediaPlayer，伙伴裁定留 nova）。门禁：nova static 3/3、orbit check_all 25/25、真机 13+13 实例化全绿；坑位 49 在 pytest 单进程复现（RC=139，非产品缺陷）。零 commit/tag/PyPI/升版。

>

> **🆕 12-09 T57 · 画廊拆分：nova 留 10 个布局原语页、orbit 起 13 个提升壳页（本地实现，非版本发布）**：承 T55/T56「13 提升组合壳实现 + demo 迁 orbit」，把 `examples/gallery/layout_shells.qml` 这个混装画廊按归属拆开。① **nova 侧**：`shellNames` / `shellPages` 由 21 项收为 **10 项**（Sidebar / TopNavigation / DualSide / TabShell / ThreeColumn / Compare / CardGrid / Modal / DrawerPanel / BlankPage），删去 11 个提升壳页组件与从未被引用的 `slotBlock` 死组件，标题改「布局原语（10 项 · Quasar Layout 对标）」，调参面板文案同步；`layout_shells.py` 应用名改 `pyside-nova-layout-primitives`。② **orbit 侧新建** `examples/gallery/layout_shells.{qml,py}`：**13 页**（T56 迁入的 11 页逐字沿用 + `NovaKiosk` / `NovaSmart` **首次**获得独立预览页），`import Nova.Orbit`、`init_orbit`、调参面板接 `alarmSize` / `navWidth` 等真实属性。③ **新增门禁**：两侧各立 `scripts/verify_gallery.py`——**逐页独立子进程**离屏实例化（坑位 49 隔离），三道判据（子进程 rc=0 / 预览 Loader 的 `item` 非空 / Qt 消息流无 QML 级错误），nova **10/10**、orbit **13/13**；`tests/test_gallery_split.py` 4 项契约锁（页名集合 = 该侧归属集、页组件数、shellPages 挂载数、orbit 侧不引 `Nova.Composite.LayoutShell`）；orbit `check_all.py` 36 → **41 项**（+画廊文件齐备 / 页名=导出集 / 页组件 13 / import 走 Nova.Orbit / 入口接 init_orbit）。④ **文档校准**：双 README 画廊指引改「26 页主画廊 + 10 页原语画廊 + 13 页 orbit 画廊」；`docs/controls/NovaAIReport.md` 的 Gallery 页与 `app-aireport.svg` 资产路径改指 orbit（T55/T57 后现址）；`docs/PARITY.md`、`docs/prescript/SPEC_FREEZE.md` 的「15 页 Gallery」旧口径同步。**门禁**：nova static 3/3（a11y / 冻结 / qmllint）· `test_layout_shells + test_api_freeze + test_t29_migration` **66 passed** · `test_gallery_split` 4 passed · `verify_gallery` 10/10 · `mkdocs --strict` 通过 · `gen_apidocs` 重生成（25 页 + AI 包 16 页）。**零** commit / push / tag / 升版 / PyPI。明细 `docs/SESSION_HANDOFF.md` T57 段 + `NOVA_WORKSPACE.md §0` + 当日日志。

> **🆕 12-09 T58 · NovaDataGrid 提升控件跨库迁 pyside-orbit（本地实现，非版本发布）**：承「nova=纯粹对标 Quasar / orbit=提升库」定位，`NovaDataGrid`（TableView 真虚拟化 + Python 数据管道 + 列级委托 + 内联编辑）属提升控件，整体迁 orbit，**不迁一半**。① **QML**：`Controls/NovaDataGrid.qml`（1974 行）逐字迁 `pyside_orbit/qml/Nova/Orbit/NovaDataGrid.qml`（原描述头保留在 `parse_qml` 读取位置，迁移注记追加其后），nova 侧降 25 行 `@orbit-forward` 薄壳（`Orbit.NovaDataGrid {}`）。② **Python 数据层**：`pyside_nova/datagrid/{model,proxy}.py`（460/921 行）迁 `pyside_orbit/datagrid/`，nova 同名包只余 `__init__.py` 转发 shim（缺 orbit 抛带指引的 ImportError），实测 `pyside_nova.datagrid.X is pyside_orbit.datagrid.X`。③ **demo**：`examples/controls/datagrid_demo/` 整体迁 `pyside-orbit/examples/controls/datagrid_demo/`（`main.py`→`run.py`，`init_orbit` + `from pyside_orbit.datagrid import`，QML 用 `import Nova.Orbit as Orbit` + `Orbit.NovaDataGrid` 消歧义）；`run.py` 增 `app._nova_keep_alive` 保活（坑位 77 同源，探针把 `exec()` 打成立即返回时局部管道对象被 GC）。④ **零破坏**：nova qmldir 仍导出、冻结面 **175 类型 / `86e9e6c9ec4a09c0` 零漂移**（80 props / 17 signals / 23 methods 全在）、三条 import 路径离屏实例化 rc=0。⑤ **门禁校准**：`check_a11y.py` 增 `@orbit-forward` 回读、`A11Y_MATRIX.md` 加「实现」列（175/175）；`gen_apidocs.build()` 同步认转发（否则 AI 包 14 个组件成员表被洗空，T56 遗留盲区本轮首次暴露，重生成 AI 包指纹 `2738f4ac7738a6b0`）；主画廊删 `pageDataGrid` 页与数据管道注入 **26 → 25 页**。⑥ **orbit 侧**：`check_a11y` 增 interactive 分支（14/14）· `gen_api_freeze.PROP_RE` 修「只认三段致全库 props 空表」存量缺陷后重签 **14 类型 / `da2ca8ecf8f5fb23`** · `check_all` 13→14 类型并放行 DataGrid 依赖边界、新增 datagrid demo 契约 **43/43** · `verify_demos` 增 `DEMO_ROOTS` 映射 **12/12** · 新增 `tests/test_datagrid_data_layer.py`（10 项）→ pytest **34 passed**。**nova 门禁**：static **3/3** · `audit_ceiling` 23/23+69/69+RTL23/23 · 棘轮 **80/80** · `verify_gallery` **10/10** · `test_nova_datagrid` **15 passed** · `test_t58_migration` **10 passed**；orbit `check_all` **43/43** · `verify_gallery` **13/13**。**零** commit / push / tag / 升版 / PyPI（orbit 仍 0.2.0 未发版，对外发版建议 0.3.0，待明示）。明细 `docs/SESSION_HANDOFF.md` T58 段 + `NOVA_WORKSPACE.md §0` + 当日日志。

>

> **🆕 12-09 T56 · 11 个提升组件 demo 与 3 项测试随实现在 pyside-orbit 落地（本地实现，非版本发布）**：承接同日 T55「13 提升组合壳实现迁 orbit」，本轮把**演示程序与专属测试**一并迁走，并把 nova 侧工具链的指向校准到「实现住 orbit、本库只留转发壳」的新事实。① **demo 迁移**：`examples/layout_shell/{setup_wizard,desktop,mobile,flex_layout,chat,agent,de,copilot,ai_report,orbit,incubator}` 11 个目录整体迁入 `pyside-orbit/examples/layout_shell/`，改写 `init_nova`→`init_orbit`、`import Nova.Composite.LayoutShell`→`import Nova.Orbit`、`nova-demo-*`→`orbit-demo-*`、ai_report 的 `REPO_ROOT` 向上探测哨兵改 `pyside_orbit`；nova 保留 10 个布局原语 demo（含 `__pycache__` 清零、逐字节保换行）。② **测试迁移**：`test_demo_window_icons.py` / `test_shell_app_icons.py` / `test_ai_report_signature.py` 三个整文件随迁 orbit（路径改 `pyside_orbit`、`init_orbit`、`ORBIT_ICONS`），`test_app_icons.py` 收缩为「3 枚品牌徽标 + **13 枚 app 图标零残影** + qrc 仅 3 别名」；`test_t29_migration.py §6` 判别锚按 T56 现行校准（本库零 `hsvHue` 派生）并**新增转发壳三件套契约测试**（`@orbit-forward` / 别名 import / `Orbit.<T> {}`）。③ **工具链校准**：`audit_showcase.py` / `audit_ceiling.py` 的 demo 清单收缩为「10 原语 demo + Gallery」，`audit_ceiling` 静态扫描按 `@orbit-forward` **改扫 orbit 真身**（否则 13 项零信号误判 FAIL）；顺带修掉 `_strip_comments` **只剥行首注释、不剥行尾注释**的存量缺陷（NovaSmart「能力域占位，默认空」被误判）；`gen_apidocs.py` 同步支持转发解析并在组件页加「实现」行，避免重跑生成器把 13 页描述洗空。④ **运行时软接入**：`init_nova()` 增 `_register_orbit_import_path()`——orbit 在则注册 `Nova.Orbit` 导入路径，不在则跳过（反向硬依赖会与 orbit→nova 成环），`pyproject` 增 pytest `pythonpath = ["../pyside-orbit/src"]` 供仓内开发。**门禁**：nova static **3/3**（a11y 175/175 · 冻结 **175/86e9e6c9ec4a09c0 零漂移** · qmllint 0 error）、`audit_ceiling` **PASS 23/23**（字面量 23/23 · showcase 11/11 · 非法入参 69/69 · RTL 23/23 · 断链 0）、棘轮 **80/80**、分片 pytest **22 文件 PASS / 0 FAIL / 2 CRASH**（`test_a11y`/`test_smoke` 为坑位 49 Qt 上游边界，非本轮引入）、`gen_apidocs` 重生成（25 页 + AI 包 + 站点层）；orbit 侧 `check_all` **36/36**、pytest **25 passed**、`verify_demos` **11/11**、三态出图 **33/33**。**零** commit / push / tag / 升版 / PyPI；orbit 仅本机 `pip install -e . --no-deps`，pyproject 版本与 `>=2.0` 依赖字面按伙伴指示不动（挂账）。明细 `docs/SESSION_HANDOFF.md` T56 段 + `NOVA_WORKSPACE.md §0` + 当日日志。

>

> **🆕 1.18.0 - 2026-12-02 · Quasar 官方应用扩展 9 项完现（现行；下方 1.17.0 / T84 及更早为史料，逐字不回改）**：按 `lacks/pyside-nova-对标Quasar官方应用扩展9项-企业级旗舰版封版方案-v1.1.0.md` 精读后账实校准（方案为 T84 前时点稿，复用现盘 NovaAudio / NovaDateTime / NovaGrid / NovaVideo，不重造轮子）。新增 **7 个公共类型**：`Nova.Controls` 的 NovaFlashcard / NovaScroller / NovaIconPicker / NovaCalendar / NovaPdfViewer（P0，`QtQuick.Pdf` 自研封装），`Nova.Composite.LayoutShell` 的 NovaWindow（EGLFS 单窗口约束下的内嵌伪窗口面板）/ NovaMediaPlayer（统一播放控制层、只发意图不实例化解码实体）；**qoverlay / qactivity 两项不新造类型**，以 `docs/prescript/GUIDE_OVERLAY.md` 固化 `NovaOverlayHost + NovaModal` / `NovaTimeline + NovaList` 组合覆盖范式。配套 `docs/APP_EXTENSIONS_9.md`（聚合使用文档 + DoD）、`QUASAR_ACKNOWLEDGEMENT.md §9`（Inspired by 关系声明）、`examples/controls/appext9_demo/`（7 组件意图化接线示例）、`tests/test_appext9.py`（9 项静态契约测试、避坑位 49）、mkdocs nav 2 条 + `gen_apidocs.PAGES` 1 条。**冻结面** `1.17.0`/168/`4c72a4ba13283ed3` → **`1.18.0`/175/`86e9e6c9ec4a09c0`**（additive 7 类型，qmldir / a11y 契约表 / `__about__.py` / 6 枚 logo-sealed.svg 全链同步）。**治理重锚**：新建 `parity/archive/governance-baseline-appext9.json`（19 指标 / 1 集合 / 6 签名与 t84 archive 逐项零漂移），`frozen_anchors` / `baseline_body` / `calibration_note` 三处同步，旧 T84 calibration 降 history 首位、t84 archive 零回改；`parity/ecosystem_baseline.json::freeze_anchor` 同步 1.18.0 + `docs/ECOSYSTEM_BASELINE.md` 重渲。**账实校准**：`tests/test_t29_migration.py` 两处现盘断言（LayoutShell 导出行 23→25、hsvHue 未命中集补 2 项），T29 史料零漂移断言不动；`GUIDE_OVERLAY.md` 组合宪法链接改 `../` 消除 mkdocs strict warning。**门禁**：棘轮 **80/80** · parity_ops PASS · eco-gate **5/5** · static **3/3**（a11y **175/175**）· gen_governance_baseline **29/29** + 五重 PASS · gen_ecosystem_baseline **19/19** + 五重全过 · gen_api_freeze 175 零漂移 · mkdocs --strict rc=0 · 静态子集 pytest **197 passed** · ruff 新增/改动 py 全净（存量 28+2 零新增）。**如实边界**：全库 pytest 单进程在 `test_a11y.py` 触发坑位 49 `0xC0000374`，按既定「静态 + 子集」口径验收、不称全绿；G 档 14 个生成器 `--check` 中 4 项为存量挂账（HEAD 干净快照对照同样 FAIL），禁 `--apply` 覆写史料。**入库**：commit **`3f92ed3`**（`chore(release): v1.18.0`，tag `v1.18.0`、`origin/main` 同步）+ 收口补 commit；PyPI 是否上传未核实、不以 tag 推断，对外发布 / 封版声明与升 pin 2.35.5→2.36.0 按「升版先挂账」挂账须 CSA 确认。明细 `docs/SESSION_HANDOFF.md` / 根 `PROMPT.md` / `NOVA_WORKSPACE.md §0` / `MEMORY.md` / 当日日志。

>

> **🆕 1.17.0 - 2026-12-02 · T84 Quasar 2.36.0 全生态对标 + 治理基线重锚（现行；下方 T58 / 1.16.0 及更早为史料，逐字不回改）**：**组件补齐**——按 `lacks/缺失组件清单-vs-Quasar2.36.0.md` 补齐全 11 项缺失组件（CircularProgress / DateTime / Audio / ContextMenu / Popover / PageContainer / Section / Panel / File / Uploader / Grid，Controls 域 qmldir + a11y 契约表登记），组件对标 83.1%→100%。冻结面 `1.16.0`/157/`d7a35b44aabff803` → **`1.17.0`/168/`4c72a4ba13283ed3`**（生成器实算；frozen_anchors + baseline.json 同步）。**治理基线重锚 80/80**：新建 `parity/archive/governance-baseline-t84.json`（锚 1.17.0/168/`4c72a4ba13283ed3`，19 指标/1 集合/6 签名与 T59 零漂移），`baseline_body` 指向新 archive + T84 calibration（CSA 10:3x 明示），T59 calibration 降 history 逐字不回改 → 棘轮 78/80→**80/80**、五重 PASS、t59 archive 零回改。**全生态面外层可机检**：新建 `parity/ecosystem_baseline.json`（唯一手写法源）+ `gen_ecosystem_baseline.py` + `docs/ECOSYSTEM_BASELINE.md`（挂 nav）+ `check_ecosystem_baseline.py`（独立门、不挂 check_all、static 3/3 不动），把 L0/L5/L6 + Flexbox patterns 变为磁盘现读 **19/19 断言可机检**；面外不算覆盖率分子、Flexbox 模式化封装缺口如实挂账；cadence T2 纳入面外层登记。**门禁**：棘轮 80/80 · check_parity_ops PASS · eco-gate 5/5 · static 3/3（a11y 168/168）· mkdocs --strict EXIT=0 · ruff 新增脚本全净 · pytest 18 passed。**D4**：pinned 2.35.5 / observed 2.36.0 登记完现，升 pin 挂账须 CSA 明示。**发布**：v1.17.0 已由 `55dd53e` 发布（PyPI simple index 含 1.17.0）；本轮治理资产由 `nova-forge git` 入库，不升版不重发 PyPI（改动不进运行时 wheel、冻结面零漂移）。明细 `.workbuddy/memory/2026-12-02.md` T84 续段 + `pyside-nova/PROMPT.md`。



> **🆕 12-01 13:15 T58 · 1.16.0 additive 第 23 组合根 `NovaSmart` + 壳组件四件套（现行；下方 T50-C 及更早为史料，逐字不回改）**：新增 `Composite/LayoutShell/NovaSmart.qml`（面向智慧工厂的工业 HMI 通用壳，七槽+6 意图信号+色相 40°），qmldir 22→23，__about__ 1.15.0→1.16.0，冻结面 `1.16.0`/157/`c08fac3babdcf539`（LayoutShell 23）重签。双 README 计数校准 + 13 枚壳组件徽标矩阵；`sync_brand_version.py` 徽标 v1.14.0→v1.16.0；`test_app_icons.py` 11→13。门禁静态 3/3、qmllint 0 error、audit_ceiling 23/23+69/69+RTL23/23、针对性 pytest 43 passed。零 commit/push/tag/PyPI。明细 `docs/SESSION_HANDOFF.md` T58 段 + `knowledge-base/壳组件创建与孵化接入SOP-v1.0.0.md` + `.workbuddy/memory/2026-12-01.md`。

>

> **🆕 11-30 19:xx T50-C · 坑位 49 系统收口（门禁工程 · 非版本变更 · 零 QML / 零 `api/` / 零重签 / 零发布；现行；下方 `[1.14.0]` 及更早为史料，逐字不回改）**：

> CSA「彻底解决坑位 49」。系统复现 + 反证 + 最小探针后**如实定量**：坑位 49 = **Qt 6.12 / PySide6 在 Windows offscreen 下的上游概率性堆损坏 `0xC0000374` / SIGSEGV，代码层无法彻底消除**；本轮交付**工程闭环**而非上游补丁，不宣称「根治」。

> **工程闭环**：`scripts/check_perf.py` 改为无 Qt 分进程调度（每用例 / 每分片独立子进程 + `_run_with_retry()` 崩溃自动重试，与 `rc=1` 断言失败严格区分）；`tests/test_perf.py` 收窄为 2 个各 1 次 `create()` 用例 + `_dispose()` 即时释放；`tests/conftest.py` 报告输出后 `os._exit()` 跳过 Qt 析构链（覆盖全库 QML 会话），并修掉 `pytest_sessionfinish` 主动 `processEvents()` 触发析构链、自我绕过闭环的最后一处矛盾；`tests/perf_shard.py` 分片载体；新增 `scripts/check_pytest_sharded.py` **两级分片**（26 文件各独立进程，重文件按 `NOVA_SHARD="i/k"` 切 8 片，切片由 `conftest::pytest_collection_modifyitems` 实现、默认零影响）。

> **实测**：静态 `check_all --tier static` 3/3 全绿、冻结面 `1.14.0`/155/`35c0bf7d49e5929a` 零漂移；`check_perf` 多数采样确定性 `EXIT=1`（维度 1+3 PASS、维度 2 `NovaDataGrid`/`NovaTable`/`NovaEditor` 首建超 5ms 真实 FAIL），存在概率性集中爆发（系统状态差时 5/5 全崩 `EXIT=139`）；全库分片 26 文件 **19 PASS / 5 存量 FAIL / 2 上游硬边界 CRASH**（`test_a11y`/`test_smoke` 含单用例加载全画廊，连按用例分片仍崩）。本轮 5 个改动文件 ruff 全净、`test_visual.py` 8 条存量按 CSA 挂账不修、零新增；临时探针与诊断 print 全删。

> **独立议题（须 CSA 明示）**：perf 维度 2 超 5ms 预算（未改预算 / 未加白名单 / 未圆场）· 5 个存量旧测试历史锚是否校准 · 两硬边界文件是否重构 / 升级 Qt · 分片调度器是否纳入 `check_all.py` 动态档。**口径**：不把 `EXIT=1` 说成全绿、不把 `nova-book` `PermissionError` 根治冒充坑位 49。**发布归 CSA**。明细 `docs/SESSION_HANDOFF.md` T50-C 段 + `.workbuddy/memory/2026-11-30.md` T50-C 段。

>

> **投影指纹 `f76b49c6163c`**（源 T50-C 段；旧 `f78476459c5e` 为史料）。



## [1.14.0] - 2026-11-30 — T49 · 8 个 `NEW_COMPONENT` 批落地（147 → 155 类型 · +129 props · 本地完成，待 CSA 发布）⭐ 当前状态



> **版本说明**：**1.13.0 及更早为已发布基线**，史料正文逐字保留、不回改；本段接替「⭐ 当前状态」。

> **CSA 指令（11-30 16:29）**：「8 项都按小诺建议来，进 A 阶段」——即 C 阶段 8 个拍板点全部按建议执行；

> 后续（11-30 17:0x）对棘轮基线口径追加明示：「重锚并逐项公示」。

>

> **本轮交付（T49-A）**：

> - **新增 8 个 `Nova.Controls` 类型**（93 → 101，全库 147 → 155）：`NovaKnob`（21 props，Canvas 弧 + atan2 角度映射，复用 NovaSlider 数值管道）、`NovaLinearProgress`（13 props，双轨 / 斜纹 Canvas / 循环与往返动画）、`NovaPageScroller`（6 props + `scrollRoot` 接线，复用 NovaScrollObserver + NovaIntersectionPool 唯一驱动源）、`NovaPageSticky`（3 props，六向象限定位）、`NovaRating`（15 props，NovaIcon 星形 + 半星量化 step 0.5）、`NovaRouteTab`（17 props，`route`/`exact` 真实参与 `isActive` 匹配）、`NovaSlideTransition`（薄壳，固定 `slide-right` 预设，转发 `entered`/`exited`）、`NovaSplitter`（13 props，SplitView 承载两面板 + 自定义分离条 + 受控 `modelValue`）。

> - **零空壳**：90 个上游成员逐一落到真实引用点（渲染 / 几何 / 行为分支 / a11y 派生 / 状态镜像）；8 项 CSS class / Vue Router / HTML target 成员如实落 `PLATFORM`（收 + 标注 + 类型专属 `t49Caps<Type>` 状态镜像真实读取）。

> - **a11y**：8 条契约登记，`interactive` 33 → **38**、`semantic` 29 → **30**、`decorative` 85 → **87**（38+30+87 = 155 ✓）。`NovaRating` 用 `Slider` 角色（Qt 无 `Rating`），`NovaKnob` 用 `Dial`，`NovaSplitter` 用 `Splitter`。

> - **重签**：`1.13.0 → 1.14.0` minor，`api/nova-api-1.14.0.json`；147 类型零删除零改名，props 2063 → **2192**（+129）/ signals 224 → **233**（+9）/ methods 412 → **432**（+20），指纹 `b50ae6613f707cbb` → **`35c0bf7d49e5929a`**；旧 `1.13.0` 归档为史料不回改。

> - **测试**：新增 `tests/test_t49_new_components.py`（12 用例：实例化 / 槽位真实挂载 / 单位换算 / 角度管道 / 激活匹配 / 几何定位，全部为纯函数与静态口径）。**不模拟鼠标拖拽**。

>

> **验收期发现并修复的两个生成器级缺陷（本轮引入防线，非新增功能）**：

> - **T49-F1 · 属性变更信号撞名致整个类型不可加载**：`NovaTable` 的 T47 注入属性 `selection` 与既有 `signal selectionChanged(var info)` 撞名，QML 规则下 `property T x` 自动生成 `xChanged`，重复声明使 `QQmlComponent.create()` 报 `Duplicate signal name / invalid override`——**该类型自 T47-A 起整体无法实例化**，而 qmllint 不报此错（静态门禁盲区，memory 记的「存量 pytest FAIL」即此）。处置：按「退场不留残影」删除该冗余属性位（上游 `selection` 能力由 `selectionMode` 属性 + `selectionChanged` 信号双面覆盖，`parity/scope.json` 映射未变），并在 `parity/t47_inject_rules.json` 增设 `change_signal_collision_skip` 法源、`gen_t47_inject.py` 增设动态检测（撞名未登记即直接失败，禁静默跳过）。真机复验：`NovaTable` 0 error 创建成功。

> - **T49-F2 · 注入器非幂等（每次 `--apply` 累积空行）**：`ID_LINE_RE` 的 `\s*$` 把尾随换行吞进 match，`strip_block` 残留空行逐轮叠加（实测每轮 +2 行）。处置：注入点空白归一为规范形 `<id 行>\n\n<块>\n\n<其余>`，二次 `--apply` 逐字节一致（已实测）。

>

> **口径校准（CSA「重锚并逐项公示」，全部退后项逐条登记，未删指标、未翻方向）**：

> - `name_coverage` **56.88% → 56.53%**：8 个新类型纳入 Usage 域后适用单元 756 → 812（+56）、命中 430 → 459（+29），新增单元命中率 51.8% 低于旧均值故比值下降（分子绝对值上升）。

> - `matrix_mapped` **940 → 939** / `matrix_gap` **819 → 820**：T49-F1 退场一个「从未可加载」的同名属性位。

> - `usage_true_gap_candidate` **1 → 14 单元 / 5 类型**：新类型纳域带入 4 个「待核验候选」（NovaRouteTab 8 / NovaLinearProgress 2 / NovaSplitter 2 / NovaRating 1），主因是 `to → route`、`beforeClass` 等 PLATFORM 改名；按 `gap_review_rules::true_gap_note`，本项设计上即「待 CSA 确认的打磨候选」，非确认缺失。

> - `test_frozen` **0.026239 → 0.024945**：分母 = matrix 展开项 1932 → 2041，属分母前移；`p0_test_frozen` 0.080357 不动。

> - 同时记录两项正向收益：**组件级缺口 53 → 45**（8 个上游组件由 `NO_NOVA_COUNTERPART` 转为有对应）、`usage_covered` **430 → 459**。

> - 重锚落 `parity/archive/governance-baseline-t49-f1.json`（旧 `t49` 保留为史料），calibration 逐项注记在 `parity/governance_rules.json::ratchet_policy.calibration_note`。

>

> **史料校准**：`check_d1_adjudication` / `check_behavior_binding` / `check_t45_members` / `check_t46_belonging` 的「现读一致 / 对齐 T47 calibration」硬编码改为「快照锚自身归档基线 + 签名锚随 `ratchet_policy.baseline_body` 指针前移」；`check_parity` / `check_parity_ops` 的 147 / 1932 硬编码改为「现盘三方自洽 + governance 唯一锚」。方向判据（只升不降 / 只降不升 / exact / 集合单调）一字未改，全部集中在 `check_coverage_ratchet` 单一出口判定。

>

> **诚实边界**：`NovaSplitter.modelValue` 是像素语义（`unit:"percent"` 换算在组件内完成，与 Quasar 的 CSS 计算语义不等价）；`NovaRouteTab` **不是路由器**，`route/exact` 只是标签激活匹配；`NovaRating` 用 `Slider` 角色（Qt 无 `Rating`）；`NovaKnob`/`NovaRating`/`NovaSplitter`/`NovaPageScroller` 的拖拽与滚动交互**离屏不可机检**（坑位 49）；`NovaSlideTransition` 是 NovaTransition 薄壳，不新增动画能力。`perf` / `visual` 两道门禁在 Qt 6.12 offscreen 下批量常驻创建 QQuickItem 触发堆损坏（实测崩溃点 80 / 90 / 93 随机，8 个新类型逐类型隔离实例化 8/8 通过，非组件缺陷），验收口径仍为「静态 3/3 + 子集」。**发布归 CSA，重签不等于发布**。



## [1.13.0] - 2026-11-30 — T47 · T45-B/T46-B additive 级联重签（65 additive · 147 类型 / +58 props · 本地完成，待 CSA 发布）⭐ 当前状态



> **版本说明**：**1.12.0 及更早为已发布基线**，史料正文逐字保留、不回改；本段接替「⭐ 当前状态」。

> **CSA 指令（11-30）**：「T47、T45-B/T46-B 重签放行，CARF→C」+「8 项决策点按最稳妥拍，直接进 A 阶段」。

>

> **本轮交付（T47-A）**：

> - 唯一手写法源 `parity/t47_inject_rules.json`（8 项决策点 / 类型映射 / DEFERRED 清单 / 继承撞名跳过 / 级联清册）+ 生成器 `scripts/gen_t47_inject.py`（幂等注入 + 五重 `--check`）→ `parity/t47_inject_plan.json` + `reports/T47_INJECT.md`；静态门禁 `check_t47_inject.py` 198/198 + `test_t47_inject.py` 10 tests + ruff 全净。

> - **T45 51 项 `NEEDS_DESIGN` → 注入 50 项**：以 T38 已验证范式注入公共属性 + 类型专属 `t47Caps<Type>` 状态镜像逐项真实读取（8 个类型 / 50 能力位 + 8 状态镜像 = 58 props）。`NovaInput::itemAligned` 按法源 `inherit_collision_skip` 由基类 `NovaField` 继承（qmllint `property-override` 零新增，功能不丢失），可配置可观测、非空壳声明。

> - **T46 15 个 `ADD_VARIANT`**：`NovaSpinner._variants` 扩至 23 形态，`onPaint` switch 加 15 个 phase 驱动的真实 Canvas 绘制分支（旋转弧 / 脉冲点 / 轨道卫星）。

> - **19 个 `NEW_*` 如实 DEFERRED**：`QFormChildMixin`（Vue mixin）/ `QUploaderAddTrigger`（空 API 触发器）/ `QPageContainer`（容器壳）等在 Qt Quick 无对等形态，硬创建即公共 API 空壳，按决策点 D7 不注入、`status=proposed_not_applied`。

> - **重签**：`1.12.0 → 1.13.0` additive minor，147 类型零删除、指纹 `bcfe4b9e5ea3e2c8` → `b50ae6613f707cbb`；props 2005 → 2063（+58 = 50 能力位 + 8 状态镜像），signals/methods 零变化。qmllint 回到历史基线 571 warning / 0 error。

> - **章程 §7** 追加 T47 现行映射注记（史料原文不回改）；exact 锚 / 归档基线按 `calibration_rule` 校准（见 SESSION_HANDOFF T47 段）。

>

> **诚实边界**：本轮是「公共能力面可配置可观测」+ 变体绘制扩展，非像素级渲染复刻；名称机检 / 行为固化等五指标口径不混算；坑位 49 全库 pytest SIGSEGV 限制验收口径为「静态 + 子集」。**发布归 CSA，重签不等于发布**。



## [1.12.0] - 2026-11-30 — T38 · Quasar Usage 逐项打磨（58 类型全部打磨 · additive minor 重签 · 本地完成，待 CSA 发布）



> **版本说明**：**1.11.0 已由 CSA 发布**（tag `v1.11.0` → `596f304`；HEAD `2fe5e3c` docs-only 校准），

> 属史料事实，正文不回改；下方 1.11.0 段标题的「⭐ 当前状态」由本段接替校准。

> **CSA 指令（11-30 01:25）**：「58 个类型全部打磨」——按 T37 真缺口清单（58 类型 / 180 单元）

> 全量补齐公共能力面；此前已授权「改源码 + 重签指纹」，本轮正式行使。

>

> **本轮交付（T38）**：

> - 唯一手写法源 `parity/usage_polish_rules.json`（落地类别 / 类型推断 / 命名红线 / 生效模板）

>   + 生成器 `scripts/gen_usage_polish.py` → `parity/usage_polish_plan.json`、`docs/USAGE_POLISH.md`；

>   逐条映射全部由脚本从 `usage_gaps.json` 推导，禁手写逐项结论，`--check` 幂等。

> - **58 个 QML 类型全部注入 179 个公共能力属性**（180 个真缺口单元中 1 条 `Other` 无能力词，

>   如实登记、不编造）；每个组件配类型专属 `t38Caps<Type>` 状态镜像，真实读取能力位、非空壳声明。

> - 分类机检：CAPABILITY 102 / INTEGRATION 20 / PLATFORM 13 / DOC_NOTE 44；集成 / 平台 / 文档层

>   如实标注语义，不虚报像素级或平台级复刻。

> - **零重声明基类成员**：全局唯一命名 + JS 关键字红线 + `default property alias` 捕获；

>   qmllint **0 error / 571 warning 全在预算内**（各类别精确回到 T37 基线，零新增欠债）。

> - **重签**：`api/nova-api-1.12.0.json` · **147 类型不变** · 新指纹 **`bcfe4b9e5ea3e2c8`**

>   （旧 `9966483dda5a53c4` 保留为史料）。`gen_component_list` → `gen_apidocs` → `gen_api_freeze`

>   全链重跑；`gen_apidocs` 改为自动探测最新冻结面（消除硬编码 1.11.0）。

> - 版本烙印同步：`__about__.py` / README · README_zh / 徽标 SVG（src + docs 双份）/

>   `nova-data.js` / CHANGELOG；`docs/API_FREEZE.md` 由生成器重签。

>

> **发布**：**1.12.0 本地完成，待 CSA 发布**；`commit / push / tag / PyPI / 站点上线` 一律归 CSA。



---



## [1.11.0] - 2026-11-28 — T29 · LayoutShell 分层迁移（物理重构重签 · 本地完成，待 CSA 发布）⭐ 当前状态



> **版本说明**：**1.10.0 已由 CSA 发布**（HEAD `1fb87d9 chore(release): v1.10.0` · tag `v1.10.0` · 工作树干净），

> 属史料事实，正文不回改；下方 1.10.0 段标题的「⭐ 当前状态」由本段接替校准。

> **CSA 拍板（2026-11-28 03:20）**：T29「先 A 后 B」，B 阶段版本起点 = **1.11.0 minor（仅重签指纹）**、

> **不落 `@nova-compat-view` 兼容视图**；不升 2.0.0 major（按实际破坏程度，URI 与公共面全不变）。

>

> **本轮交付（T29-B · 受控物理迁移）**：

> - 按二维分层判别锚 `NovaTheme.primary.hsvHue`（命中 11 = 保留 / 未命中 10 = 移出，**零例外**），

>   把 **10 个通用布局原语** QML 从 `Composite/LayoutShell/` 上移父目录 `Composite/`：

>   `NovaSidebar` `NovaTopNavigation` `NovaDualSide` `NovaTabShell` `NovaThreeColumn` `NovaCompare`

>   `NovaCardGrid` `NovaModal` `NovaDrawerPanel` `NovaBlankPage`；**11 个产品级组合根保持原位**。

> - `LayoutShell/qmldir` 对应 10 条改 `../NovaXxx.qml` 转发，**不建第 6 个 `qmldir`**；

>   模块 URI 恒为 `Nova.Composite.LayoutShell`，21 个类型名、`import` 用法、147 类型公共面**逐字不变**。

> - **逐成员零漂移证明**：唯一变化是 10 个 `types[].file` 溯源字段；把新值改回旧值后

>   内容指纹**精确还原 `5328cd0e3c71e7ac`**（`tests/test_t29_migration.py` 9 项机检固化）。

>   新指纹 **`9966483dda5a53c4`**（`api/nova-api-1.11.0.json` · 147 类型不变）。

> - **真机实证**：`spike_v2_compat.py` **7/7 PASS**（形态 C `../` / H `../../`）+ B 精确形态 A/B 对照探针 PASS；

>   真实产品树下 `audit_foundations.py` **15/15 · 130 类型实例化零缺陷**、a11y **147/147**、

>   qmllint **0 error / 571 warning 未增** → `../` 转发可行、URI 与类型身份不变。

> - **文档层（T29-A）**：`docs/prescript/GUIDE_LAYOUTSHELL_TAXONOMY.md`（二维台账）+

>   `docs/prescript/SPEC_T29_LAYOUTSHELL_SPLIT.md`（法源页）+ `mkdocs.yml` nav 2 条。

> - **法源校准**：`SPEC_V2_COMPAT.md` 版本锚点 `1.2.0 / 144 / 4f882374ad52262b` 追加现行校准段

>   对齐 **1.11.0 / 147 / `9966483dda5a53c4`**；M1 就绪态 C1~C5 保持 0 视图、全绿。

>

> **发布**：**1.11.0 本地完成，待 CSA 发布**；`commit / push / tag / PyPI / 站点上线` 一律归 CSA。



---



## [1.10.0] - 2026-11-28 — NovaTable 完全对标 Quasar QTable（additive minor · 已由 CSA 发布）



> **版本说明**：**1.9.0 已由 CSA 发布**（HEAD `f209387 chore(release): v1.9.0` · tag `v1.9.0` · 工作树干净），

> 属史料事实，正文不回改；下方 1.9.0 段标题的「本地完成，待 CSA 发布 ⭐ 当前状态」为撰写时口径，

> 其发布态与现行状态均由本段接替校准。

> **发布态（2026-11-28 02:51 校准）**：CSA 已发 1.10.0 —— HEAD `1fb87d9 chore(release): v1.10.0` · tag `v1.10.0` 与 HEAD 同提交 · 工作树干净（0 改动）；本段标题由「本地完成，待 CSA 发布」校准为「已由 CSA 发布」，1.9.0 及更早段逐字保留为史料。

> 本段以 Quasar 官方 `ui/src/components/table/QTable.json` 全表为口径做「完全对标」收口，

> **不新增 QML 导出类型**（仍 **147 类型 / Controls 93 / LayoutShell 21**），

> 冻结指纹 `b15a4be38c000c59` → `5328cd0e3c71e7ac`（公共面入面后重签，旧指纹为已发布史料）。

> `api/nova-api-1.10.0.json` / `api/component-domains-1.10.0.json` / `docs/API_FREEZE.md` 为生成物禁手改。



### 完整度评估（Quasar QTable 官方 API 全表 = 123 项）



| 口径 | 1.9.0（已发布） | 1.10.0（本版） |

|---|---|---|

| 分母 | 63 props + 21 slots + 9 events + 15 methods + 15 列元字段 = **123** | 同左 |

| 完全对齐 | **65 项 · 52.8%** | **114 项 · 92.7%** |

| 部分对齐 | 9 项 | 0 项 |

| 未覆盖 | 48 项 | 8 项（全部为框架边界 / 库组件承接，逐项登记） |

| 框架不适用 | 1 项（`dark`，走全局 `NovaTheme`） | 1 项 |

| **能力面可解释覆盖** | 65 + 9 + 48 中已承接者 | **123 / 123 · 100%** |



### 新增（Added）



- **公共面 77/14/21 → 110/18/26**：新增 **33 props / 4 signals / 5 methods**，

  旧 77/14/21 逐成员零丢失（`tests/test_nova_table.py` 机检固化）；`NovaTr` additive

  +1 prop（`rowColor`）+1 signal（`rowContextMenu`），147 类型不变。

- **插槽 13 → 21，QTable 21 slots 全覆盖**：新增 `bodyCellDelegate` / `headerCellDelegate` /

  `bodySelectionDelegate` / `headerSelectionDelegate` / `paginationDelegate` /

  `topLeftDelegate` / `topRightDelegate` / `topSelectionDelegate`。

- **方法 21 → 26，QTable 15 methods 全覆盖**：新增 `lastPage()` / `clearSelection()` /

  `setExpanded(keys)` / `sort(name)` / `getCellValue(col, row)`。

- **事件补齐**：`rowContextMenu` / `selectionChanged` / `paginationChanged` /

  `virtualScrollInfo`，与 QTable 9 events 一一对齐；`pagination` / `selectionInfo` 只读聚合量。

- **官方语义校准（不劫持已发布语义）**：官方 `sort-method` 是

  `(rows, sortBy, descending) => Array` 整体排序、`filter-method` 是

  `(rows, terms, cols, getCellValue) => Array` 整体过滤；1.9.0 的 `filterMethod` 是早期

  单行谓词（已发布，原样保留），本版**另立** `sortMethod` / `filterRowsMethod` 等价成员 ——

  与 `grid`（描边）/ `viewMode`（卡片）同一纪律。

- **列元字段 15/15**：`field` / `style` / `classes` 升为可接 `Function`（`rowKeyFn` 补

  `row-key: Function`）；`selectionMode` 补 `none` / `single` / `multiple`。

- **行为开关与文案**：`square` / `wrapCells` / `hideSelectedBanner` / `hideNoData` /

  `hidePagination` / `selectedRowsLabel` / `rowsPerPageLabel` / `paginationLabel` /

  `colorToken` / `titleClass`。

- **虚拟滚动细项**：`virtualScrollSliceSize`（驱动 `ListView.cacheBuffer`）、

  `virtualScrollStickySizeStart` / `End`（驱动视口几何）、`virtualScrollInfo` 事件。

- **样式语义令牌**（对标 12 个 CSS 专属 `table-*-style/class` / `card-*` / `*-fn`）：

  `tableStyleToken` / `tableHeaderStyleToken` / `rowStyleFn` / `cardContainerStyleToken` /

  `cardStyleToken` / `cardStyleFn`。**只映射 `NovaTheme` 令牌，不解析 CSS、不引入第三方依赖。**

- **现行文档**：`docs/controls/NovaTable.current.md` 头部追加 1.10.0 现行校准段 +

  §14 完整度评估 / §15 框架边界登记；下方 1.9.0 正文按「史料不圆场」逐字保留。



### 框架边界（如实登记，不伪造实现）



| Quasar 项 | 处置 |

|---|---|

| `virtual-scroll-target` / `table-colspan` | DOM / `table-layout:fixed` 专属，QML 无对应语义 |

| `virtual-scroll-slice-ratio-before` / `after` | Qt `ListView.cacheBuffer` 前后对称，无独立比例；由 `virtualScrollSliceSize` 统一驱动 |

| `icon-first-page` / `icon-prev-page` / `icon-next-page` / `icon-last-page` | 由库组件 `NovaPagination` 的字形体系承接，不引入 Quasar 图标字体名（库组件优先零手搓） |

| `dark` | 走全局 `NovaTheme` 主题，不由表格单独翻转 |

| QTable 的 `aria-sort` / 原生 `<table>` 语义 | Qt 走 `Accessible.Table` + 键盘路径，见现行文档 §10 |



- **不做**：不接 Python 模型、不写磁盘、不发网络请求、不自动改窗口状态、

  不引入 QtWebEngine 或任何第三方依赖、不改写 `docs/controls/NovaTable.md` 史料、

  不回改 1.9.0 冻结面与已发布文档稿。

- **发布**：**1.10.0 已由 CSA 发布**（HEAD `1fb87d9 chore(release): v1.10.0` · tag `v1.10.0` · 工作树干净）；发布动作 `commit / push / tag / PyPI / 站点上线` 一律归 CSA。



## [1.9.0] - 2026-11-27 — NovaTable 对标 Quasar QTable 打磨（additive minor · 已由 CSA 发布）



> **版本说明**：1.8.0 之上的 **additive minor**；1.8.0 已由 CSA `git tag v1.8.0` / `git push origin v1.8.0` / PyPI 上架发布（HEAD `6c80d42 chore(release): v1.8.0`），属史料事实，正文不回改；上方 1.8.0 段标题的「待 CSA 发布 ⭐ 当前状态」为撰写时口径，其发布态与现行状态均由本段接替校准。

> 本段只做 `NovaTable` 公共面增量，**不新增 QML 导出类型**（仍 **147 类型 / Controls 93 / LayoutShell 21**），

> 冻结指纹 `89d5d3cdd7f94cf0` → `b15a4be38c000c59`（公共面入面后重签，旧指纹为已发布史料）。

> `api/nova-api-1.9.0.json` / `api/component-domains-1.9.0.json` / `docs/API_FREEZE.md` 为生成物禁手改。



### 新增（Added）



- **公共面 45/7/13 → 77/14/21**（旧面逐成员零丢失，`test_nova_table.py` 机检固化）：新增 32 props /

  7 signals / 8 methods，全部为 additive，不改任何既有签名、默认值与视觉语义。

- **Quasar QTable 插槽体系**：`topDelegate` / `bottomDelegate` / `topRowDelegate` / `bottomRowDelegate` /

  `footerDelegate` / `bodyDelegate` / `noDataDelegate` / `loadingDelegate` 八个外围与空态插槽；

  `headerDelegate` / `headerCellDelegates` / `cellDelegates` / `gridDelegate` 表头与单元格级注册表；

  旧 `expandSlot` 逐字保留。委托上下文 `rowData` / `rowKey` / `rowIdx` / `rowSelected` / `rowExpanded` /

  `slotData` 由组件注入，宿主零 Python 接入。

- **列定义元字段与列选择器**：`columns` 支持 `sort` / `rawSort` / `format` / `align` / `classes` / `style` /

  `headerStyle` / `autoWidth`；`columnSortOrder` 多列排序优先级、`showColumnSelector` +

  `visibleColumns` / `setVisibleColumns(keys)` / `toggleColumnVisibility(name)` /

  `columnVisibilityChanged(keys)` 列显隐受控。

- **真 Grid / 全屏 / 导出 / 触底**：`viewMode`（`table` / `grid`，`gridHeader` 卡片头）与

  `gridCellWidth` / `gridCellHeight` / `setViewMode(mode)`；**旧 `grid` 属性保留「单元格描边」原语义不被劫持**；

  `fullScreen` / `showFullScreenButton` / `toggleFullScreen()` / `fullScreenToggled(active)` 只发意图；

  `exportCsv(delimiter)` / `exportDelimiter` / `showExportButton` / `exportRequested(csvText)` 纯 QML CSV 拼装、

  不写磁盘；`loadMoreEnabled` / `loadMoreThreshold` / `loadMoreRequested(lastRow)` 触底加载。

- **筛选 / 分页 / 虚拟滚动外围**：`clearFilterText` / `clearFilter()` / `clearFilterRequested()`；

  `rowsPerPageOptions` / `requestRowsPerPage(size)` / `rowsPerPageRequested(size)` 页大小 UI 与意图；

  `resetVirtualScroll()` / `virtualScrollReset()` 虚拟滚动复位；

  `noResultsLabel` 区分 no-data 与 no-results，`noDataLabel` / `loadingLabel` 文案可配。

- **密度与响应式**：`dense` / `separator` / `bordered` / `flat` 视觉密度、`responsive` / `gridBreakpoint`

  窄屏自动切 Grid；`viewMode` 与旧 `grid` 双轨并存，老用法零迁移成本。



### 改进（Changed）



- **纯 QML 受控模式不变**：`selected` / `expanded` / `sortBy` / `descending` / `page` / `rowsPerPage`

  组件内不自写，只发 `updateSelected` / `updateExpanded` / `sortChanged` / `pageRequested` /

  `rowsPerPageRequested` 由宿主写回；服务端模式下 `request(params)` 语义逐字保留。

- **文档与验收**：新建现行文档 `docs/controls/NovaTable.current.md` 并加入 mkdocs nav；

  `docs/controls/NovaTable.md` 为 1.5.0 前「企业级旗舰封版方案」构想稿史料，按「史料不圆场」原样保留、

  仍由 `exclude_docs` 排除、不在文档站发布；新增 `tests/test_nova_table.py` 固化公共面、零漂移、

  插槽与意图信号、文档事实；离屏真机全插槽激活 `TOTAL_MSGS=0`。

- **品牌资产**：`sync_brand_version.py` 将封版徽标刻字 `v1.8.0` → `v1.9.0`。



## [1.8.0] - 2026-11-27 — NovaDataGrid P1/P2 打磨（additive minor · 已由 CSA 发布）



> **版本说明**：1.7.0 之上的 **additive minor**；1.7.0 已由 CSA `git tag v1.7.0` / `git push origin v1.7.0` 发布，属史料事实，正文不回改。

> 本段只做 `NovaDataGrid` 公共面增量，不新增 QML 导出类型（仍 **147 类型 / Controls 93 / LayoutShell 21**）；

> 冻结指纹 `157ab2b1d77ea9f9` → `89d5d3cdd7f94cf0`（P1/P2 契约入面后重签，旧指纹为已发布史料）。

> `api/nova-api-1.8.0.json` / `api/component-domains-1.8.0.json` / `docs/API_FREEZE.md` 为生成物禁手改。



### 新增（Added）

- **P1 体验与扩展**：`resizableColumns` / `columnWidths` / `columnWidthResized` / `resetColumnWidths()` 的列宽拖拽与持久化；

  `stickyColumns` 首/末列与 `footerData` 合计行；`bodyDelegate` / `bodyCellDelegate` / `headerDelegate` /

  `headerCellDelegate` 完整插槽；`loadMoreEnabled` / `loadMoreThreshold` / `loadMoreRequested(lastRow)`；

  `pageSizeOptions` / `paginationDelegate` 可替换分页条。

- **P2 形态与外围**：`viewMode` 的 table / grid / masonry 三态 + `gridDelegate` / `gridCellWidth` / `gridCellHeight`；

  `fullScreen` 意图与 `fullScreenToggled`；`exportCsv(delimiter)` / `exportRequested` 纯标准库 CSV；

  `NovaDataGridGroupProxy` 分组 / 树虚拟行 + `groupToggled`；列级 `style/classes/headerStyle/autoWidth`；

  `responsive` / `gridBreakpoint` / `dense` 响应式密度。

- **Python 数据层**：`NovaDataGridColumn` 增 4 个列级元字段；`NovaDataGridModel` 增三个 CSV Slot；

  `NovaDataGridGroupProxy` 导出，零第三方依赖不变。



### 改进（Changed）

- **文档与验收**：`docs/controls/NovaDataGrid.md` 增补 §4.6 / §4.7；专项测试 97 → **99 passed**；

  qmllint 单文件 0 error / 0 warning（本文件显式关闭 unqualified 类别，全库预算只降不升）。



## [1.7.0] - 2026-11-27 — NovaDataGrid P0 打磨（additive minor · 已由 CSA 发布）



> **版本说明**：1.6.0 之上的 **additive minor**；1.6.0 已由 CSA `git tag v1.6.0` / `git push origin v1.6.0` 发布至 PyPI LATEST，属史料事实，正文不回改。

> 本段只做 `NovaDataGrid` 公共面增量，不新增 QML 导出类型（仍 **147 类型 / Controls 93 / LayoutShell 21**）；

> 冻结指纹 `7c542c416709cd96` → `157ab2b1d77ea9f9`（P0 契约入面后重签，旧指纹为已发布史料）。

> `api/nova-api-1.7.0.json` / `api/component-domains-1.7.0.json` / `docs/API_FREEZE.md` 为生成物禁手改。



### 新增（Added）

- **展开行**：`NovaDataGridExpandProxy` 在管道末端按 `rowKey` 插入虚拟展开行，不改写业务数据；QML 新增

  `expandProxy` / `expandedRows` / `expansionDelegate` / `expansionHeight`，`toggleExpansion(row)` /

  `isExpanded(row)` 与 `rowExpansionToggled(rowKey, expanded)`；首列箭头或展开行自身均可折叠。

- **选择体系**：`selectedRows` 只读派生、`selectionDelegate` 自定义首列选择单元格；多选模式支持

  `Ctrl+单击` 切行、`Shift+单击` 范围选择；`selectionChanged(rows)` /

  `requestSelectionAction(action)` / `selectionActionRequested(rows, action)` 供宿主挂自定义动作。

- **编辑器 `select`**：`NovaDataGridColumn(editor="select", options=[...])` 走库组件 `NovaSelect`

  （选项按坑位 70 在 QML 内重建为 JS 数组），提交仍发 `cellEdited`，ESC 取消与失败红框一致。

- **空态区分**：`noResultsText` / `clearFilterText` / `emptyDelegate`，`filterProxy.filterActive` 驱动

  no-data / no-results 分流；`clearFilters()` 与 `clearFilterRequested()` 同时覆盖本地与服务端模式。



### 改进（Changed）

- **a11y 深化**：表头 `Accessible.ColumnHeader` + 可聚焦 Enter/Space 排序，`Accessible.description`

  暴露「可排序 / 升序 / 降序」等价 `aria-sort`；单元格 `Accessible.Cell` + 名称/选中态；

  行游标新增 PageUp/PageDown 十行跳转。

- **文档与验收**：`docs/controls/NovaDataGrid.md` 增补 P0 契约；专项测试 95 → **97 passed**；

  qmllint 仍 0 error / 594 warning 预算内。



## [1.6.0] - 2026-11-27 — NovaDataGrid + 第 21 组合根 NovaAIReport（additive minor · 已由 CSA 发布）



> **版本说明**：现行状态已由上方 1.7.0 段接替，本段按「史料不圆场」逐字保留发布时口径。1.4.0 之上的 **additive minor**（1.5.0 为未发布中间批次，按「史料不圆场」保留为过程口径，不另立发布段）；

> 下方 1.4.0 段的状态锚点由本段接替（1.4.0 已由 CSA commit `a80799f` / tag `v1.4.0` 发布至 PyPI LATEST，属史料事实，正文不回改）。

> 三次增量整批并入 1.6.0：T21 `NovaDataGrid` + Python 数据层、T22 `NovaMarkdown` 私有反哺（公共面零漂移）、

> T24 `NovaAIReport` 第 21 组合根 + 成品级 demo。冻结面 **145 → 147 类型 / Controls 92 → 93 /

> LayoutShell 20 → 21 / decorative 83 → 85 / 指纹 `37fbbe9ab5806a2a` → `9742de8638251876` → `7c542c416709cd96`**

> （指纹不含版本号，升版后仍为 `7c542c416709cd96`；T22 零漂移，旧指纹均为史料）；

> `api/nova-api-1.6.0.json` / `api/component-domains-1.6.0.json` / `docs/API_FREEZE.md` 为生成物禁手改，旧版本清单保留为史料。



### 新增（Added）

- **`NovaDataGrid`**（`Nova.Controls` 第 93 个导出类型 / 全库第 146 个）：多级表头 / 列选择 / 搜索 /

  分页 / `TableView` 真虚拟化；Python 侧 `pyside_nova.datagrid` 提供 `NovaDataGridModel` → `FilterProxy`

  → `PagedProxy` + `Pagination` 管道，支持 `batchUpdate` 高频增量与列级 `cellDelegates`。

- **`NovaAIReport`**（`Nova.Composite.LayoutShell` 第 21 个组合根 / 全库第 147 个）：智能报表**无业务语义骨架**。

  七槽（对标带 / 诊断轨 / 主报表区 / 预测区间带 / 问数轨 / 审批闸门 / 浮层）+ 三信号

  （`diagnosisToggled` / `queryToggled` / `approvalRequested`）+ 三函数；主报表区推荐注入 `NovaDataGrid`。

  行业方案的参数语义层 / 归因引擎 / 预测模型 / NL2SQL / Agent 编排明确不入库，由业务层槽位注入。

  a11y `decorative`，22 props / 3 signals / 3 methods。

- **`docs/controls/NovaAIReport.md`**：按本库实际转写的手写使用文档（裁决表 / 快速开始 /

  NovaDataGrid 装配 / 公共 API / 主题与 CC-1~CC-8）。

- **`examples/layout_shell/ai_report/`** 成品级 demo：`main.qml` 七槽真实注入（`reportSlot` 真装配 NovaDataGrid，

  240 行确定性铝电解数据）· `data.py`（纯 Python 事实表）· `pipeline.py`（`inject()` 唯一注入口 +

  `ReportBridge`）· `run.py` · `README.md`。`run.py` / 三态出图 / 天花板机检共用注入口，账实同源。



### 修正（Fixed）

- `NovaMarkdown` 私有反哺 4 项增益（GFM 表格逐格自绘 / TOC 锚点去重 / 侧栏可滚动 / hr·tasklist·图分块），

  公共面 10 props / 3 signals / 3 methods 与指纹逐字不变（T22）。

- `audit_ceiling.py` 补登第 21 组合根与真实 showcase 注入；链接机检跳过史料 glob 示意（坑位 76）。

- `audit_foundations.py` 几何判定跳过 `visible=false` 的未布局容器（`NovaDataGrid` 无 pagination 时

  内部 `RowLayout` 的 -24x0 未布局值不参与渲染，非缺陷）。

- **坑位 77**：`setContextProperty` 注入的 Python 对象必须保留强引用至渲染结束；否则 QML 绑定读到

  悬空对象，`visible: reportBridge.gateOpen` 退化为默认 true，人工确认闸门浮层常显。



### 验收（Verified）

静态 3/3（a11y 147/147 · API 147 零漂移 · qmllint 0 error / 594 warning 预算内）·

`audit_ceiling.py` 21/21 PASS（63/63 组非法入参 · RTL 21/21 · 22/22 showcase+Gallery）·

`audit_foundations.py` 15/15 PASS · `audit_domains.py` PASS · 专项 95 passed ·

mkdocs build 0 内容 INFO / ERROR · 三 `--check` ✓ · 生成器幂等 · 新 demo ruff 全净 ·

三态图 1440×900 目视通过。全库一次性 pytest 与 `test_a11y.py` 单跑仍 SIGSEGV（坑位 49 同类既有环境缺陷）。



## [1.4.0] - 2026-11-27 — NovaMarkdown 零依赖 Markdown 渲染器（additive minor）⭐ 当前状态（本地完成，待 CSA 发布）



> **版本说明**：1.3.0 之上的 **additive minor**——CSA「人有人言，兽有兽语，你的语言是 md」指令：

> 仔细阅读并修正优化完善 `docs/controls/NovaMarkdown.md` 为本库使用文档，并打造 `NovaMarkdown`。

> 按宪法第 8 章整批单次重签：包 / API `1.3.0 → 1.4.0`，**144 → 145 类型**，

> 指纹 `5d865b2d976af016` → **`37fbbe9ab5806a2a`**；15 项 GA 公共签名逐字不变。

> 清单 `api/nova-api-1.4.0.json` + `docs/API_FREEZE.md` 均为生成物禁手改；`1.3.0` 清单保留为史料。



### 新增（Added）

- **`NovaMarkdown`**（`Nova.Controls` 第 92 个导出类型 / 全库第 145 个）：零第三方依赖的只读 Markdown 文档渲染器。

  Qt 原生 `Text.MarkdownText` 渲染内核 + `NovaScrollArea` 主题化滚动区 + `NovaBtn` 大纲条目 + `NovaTheme` 令牌；

  分块解析（heading / fence / table / quote / list / paragraph）、内置 TOC（`tocStart/tocEnd` 过滤）、

  锚点跳转、危险协议白名单拦截（`javascript:` / `vbscript:` / `data:` / `file:`）、空态「暂无内容」绝不白屏。

  公共面 10 props / 3 signals / 3 methods；实现细节一律 `_` 私有前缀，不进冻结面。

- **反哺基础控件**：`NovaScrollArea` 增 `_flick` 私有只读别名，供大纲跳转读写 `Flickable.contentY`

  （`_` 前缀按 `gen_api_freeze._is_public()` 过滤，指纹零影响）。

- **画廊第 24 页** `pageMarkdown`：大纲 / 边框 / 明暗可切，链接信号实时反馈；0 新增 qmllint 告警。

- **`tests/test_nova_markdown.py`** 12 项：静态契约 8（qmldir / a11y / 冻结签名 / 零依赖 / 库组件 / 文档事实）

  + 离屏真机 4（解析渲染 / 主题联动 / 链接安全与公共方法 / 空态），含**坑位 69** 正确取证口径与反证。



### 修正（Fixed）

- **`docs/controls/NovaMarkdown.md` 整篇重写**：原稿是独立新工程构想稿（虚构 `nova/` Python 包、

  `markdown-it-py` / `mdit-py-plugins` / `Pygments` / QtWebEngine 依赖、`pyside-nova 0.1.0` 发布声明、

  `WebEngineView` + `QWebChannel` 渲染、`NovaMarkdownConfig` 等 Python 契约），与本库唯一依赖

  `PySide6>=6.8` / 5 个 qmldir 模块 / 144 类型冻结面全面冲突。按「史料不圆场」保留差异裁决表，

  不改写历史；新文档如实标注能力边界（Qt MarkdownText 支持范围 / 不支持项 / 适用边界）。

- **坑位 69**：`QQuickRepeater` 的 delegate 是「视觉子项」，QObject parent 不挂在 Repeater 下；

  用 `QObject.children()` 取证会误判正文未渲染。正确口径：从组件根走 `QQuickItem.childItems()`，

  并提前 `import PySide6.QtQuick`（否则 `rootObjects()` 被包装成无 `contentItem()` 的 `QWindow`）。



### 升版链（Changed）

- `__about__.py` `1.3.0 → 1.4.0` → `gen_api_freeze.py` 重签 `api/nova-api-1.4.0.json` + `docs/API_FREEZE.md`。

- `tests/test_api_freeze.py`：`145` / `Nova.Controls 92` / `semantic 29` / `apiVersion 1.4.0`。

- 现行事实源（6 个生成器 / 审计脚本、双语 README、`docs/index.md`、`mkdocs.yml`、`docs/tools/playground.md`、

  测试）由 `nova-api-1.3.0.json` / `144` 同步到 `1.4.0` / `145`；历史 CHANGELOG 行与 `docs/prescript/*`

  法源里的历史时点数字按既有惯例保留，不批量扫荡。

- `audit_domains.py`：`NovaMarkdown` 归入 `Data` 域；Controls `91 → 92`、基础类型 `104 → 105`；

  重签 `api/component-domains-1.4.0.json`（145 类型零遗漏 / 零重复 / 零幽灵 PASS）。

- `sync_brand_version.py`：3 枚源徽标 + 3 份站点副本同步 `v1.4.0`（版本铁律）。

- 生成器链 `gen_component_list.py` → `gen_apidocs.py` → `audit_domains.py --emit` → `gen_prompt.py` 全量重跑。



### 验收

- `check_all.py --tier static` **3/3**：a11y **145/145**（interactive 32 · semantic 29 · decorative 84）、

  qmllint **0 error / 594 warning 预算内**、API 冻结 **145 零漂移** · 指纹 `37fbbe9ab5806a2a`。

- 离屏真机：10 个正文块全部渲染（表格块 `contentHeight=80`）、Markdown 源语法保留、

  主题 `#1F2128 → #E9EAEF` 联动、危险链接拦截 1 / 安全链接 1、0 条坏 Qt 消息。

- `tests/test_nova_markdown.py` **12/12**；`test_api_freeze.py` / `test_v2_compat.py` /

  `test_gallery_loads` 等本次相关子集 PASS。

- ⚠️ **既有环境问题（非本次引入，如实登记）**：Qt 6.12 offscreen 下 `pytest` 全量串跑会在

  `test_a11y.py` 的 `app.processEvents()` 处 SIGSEGV（exit 139，坑位 49 同类；排除新测试文件 /

  排除 a11y 模块 / 切换 `QT_QUICK_BACKEND=software` 均复现，单跑该用例 PASS）；

  `test_i18n.py::test_rtl_breadcrumbs_mirrors` 单跑即 FAIL（`rtl_x=-25.0`，既有 RTL 反排缺陷）。

  两者与 1.4.0 改动无因果关系，未在本批次擅自扫荡。



### 发布边界

- commit / push / tag / PyPI **归 CSA**；本批次仅本地完成与只读核查。



## [1.3.0] - 2026-11-26 — NovaIncubator 徽记可点（additive minor）（历史条目，状态锚点已由 1.4.0 接替）



> **版本说明**：1.2.4 之上的 **additive minor**——CSA 2026-11-26 22:22 拍板

> 「可以，给 pyside-nova 提改造，先升 minor 重签」。API 契约 1.2.0 → **1.3.0** 重签：

> **144 类型不变、15 项 GA 公共签名逐字不变**，仅 `NovaIncubator` 增三元组：

> 属性 `emblemClickable:bool`（默认 false，保持 decorative 语义）+

> 信号 `emblemClicked()` + 属性 `emblemToolTip:string`（2026-11-27 CSA 追加：

> 徽记悬停提示，同批并入本次重签）。指纹 `4f882374ad52262b` → **`5d865b2d976af016`**；

> 清单 `api/nova-api-1.3.0.json` + `docs/API_FREEZE.md` 均为生成物禁手改。



### 新增（Added）

- **`NovaIncubator.emblemClickable: bool`**（默认 `false`）：舞台右上角身份徽记

  （七区分格环 + 中心孵化点）的可点开关——开启后 hover 手型光标 + 七芒提亮，

  点击 emit `emblemClicked()`；壳只 emit 意图，业务语义由宿主承担

  （nova-forge `prescript` GUI 用作「界面预览」入口）。

- **`NovaInput` 写回滞后一拍 · 根因修复（2026-11-27 坑位 53，nova-forge prescript 真实事故反哺）**：

  `_emitChange()` 在 `onTextChanged` 变更级联里读 `typedValue` **绑定**，此时绑定尚未

  重算，读到的是上一次文本——`modelValue` 永远比显示文本滞后一拍。宿主做外部回显

  （如 nova-forge 浏览选目录后回写 `pathInput.modelValue = bridge.path`）时，级联把

  **旧文本**提交回宿主，宿主守卫 `v !== bridge.path` 误判后调 `setPath(旧值)` 把配置

  **静默改回**——孵化落盘到错误目录而输入框显示新路径。修复：新增 `_typedOf(t)`

  纯函数（trim/capitalize/number 修饰符逻辑不变），`_emitChange` 直接从文本源头

  `input.text / area.text`（readonly 值属性，非绑定）计算提交值，写入与显示永远一致。

  新代码用 `let/const`（qmllint other 类预算 10 不超）。API 面零漂移，指纹

  `5d865b2d976af016` 不变，无需重签。

- **`NovaIncubator.emblemToolTip: string`**（默认空串）：徽记悬停提示，仅

  `emblemClickable=true` 且文案非空时由 `NovaTooltip` 接管 target 显示；

  壳不 import QtQuick.Controls，tooltip 走 Nova.Controls 自有组件。



### 变更（Changed）

- `sync_brand_version.py` 徽标版本字样同步 `v1.3.0`（3 枚源 SVG + 3 份站点副本）；

  域台账重签 `api/component-domains-1.3.0.json`（PASS）；

  `gen_api_freeze → gen_component_list → gen_apidocs → gen_prompt` 生成器链重跑。



## [1.2.4] - 2026-11-26 — Quasar 品牌 tagline 换回霸气版 · QML 进主标语（已由 CSA 发布 PyPI）



> **版本说明**：1.2.3 之上的 **patch**——仅对外文案与品牌呈现修正，**公共 API 零漂移**

> （144 类型 · 指纹 `4f882374ad52262b` 不变）。按 1.0.1 / 1.2.1 / 1.2.2 / 1.2.3 先例，

> `apiVersion=1.2.0`、清单 `api/nova-api-1.2.0.json` 文件名与 `test_api_freeze` 硬断言均不改。

> CSA 2026-11-26 16:37 拍板「Inspired by 首屏不够霸气 → 换回『pyside-nova 是 Qt Quick 世界的 Quasar』，

> 并把 QML 加上」；小诺三案建议、CSA 选定 **A 案：QML 进主标语本体，Qt Quick 退到技术定位行，

> `Inspired by` 降为致谢行**。**17:17 CSA 拍板升 1.2.4 并发布；**17:36 已完成

> commit `0212136` / push / tag `v1.2.4` / PyPI 上架**（`release.yml` tag `v*` 自动 build +

> PyPI 可信发布；wheel **436,903 B** @ `09:35:40Z` / sdist **11,482,366 B** @ `09:36:21Z`，

> 与本地构建逐字一致；`origin/main` 与 tag 均指向 `02121363c669`，工作树干净）。



### 变更（Changed）

- `pyproject.toml` 的 `description` → `pyside-nova is the Quasar of the QML world — an enterprise-grade Qt Quick component library for PySide6.`

  （**PyPI 已发布的 1.2.3 元数据不可原地改，本次随 1.2.4 重新发行生效**）。

- 双语 README 首屏 tagline 换为 `pyside-nova is the Quasar of the QML world.` /

  `pyside-nova，QML 世界的 Quasar。`，新增技术定位行与致谢行；`docs/index.md` 徽标下加同款副标题。

- `docs/QUASAR_ACKNOWLEDGEMENT.md` 追加 **§8**（CSA 新拍板 · 现行口径）：三层分工 / QML 位置论证 /

  定稿文案 / 边界 / CARF；§1 与 §4 加效力指针，**§1 / §4 / §5 / §6 / §7 原文按史料不圆场逐字保留**。

- `docs/assets/js/playground.js` 参数面板提示 `api/nova-api-1.0.0.json` → `1.2.0.json`（旧冻结面口径校准）。

- **徽标升版 SOP 全套**：`__about__.py` 1.2.3 → 1.2.4 → `sync_brand_version.py` 同步 3 枚源 SVG +

  3 份站点副本共 5 处版本字样至 `v1.2.4` → `--check` 机检通过 → Chrome 复拍 3 张 `*_v1.2.4.png`

  （`*_v1.2.3.png` 按史料不圆场保留）→ `GUIDE_BRAND_MARK.md §2` 现行版本字样校准 + §7 升版记录。



### 同轮确认（Verified · 零产品代码改动）

- **Layout Builder**（T9 / P2-⑤）与**在线可调参 Playground**（T9 / P1-③）**已完现**：

  `mkdocs build` exit 0 / 0 WARNING · 6 个 JS `node --check` 全过 · `nova-data.js` 含 20 组合根 /

  60 张三态图引用 · `mkdocs.yml` nav 与 `extra_javascript` 均已注册。按 CSA 拍板**沿用 §12.7 已登记边界**

  判定完现：单根容器静态生成器 / 浏览器内不重渲染 Qt 场景 / 独立 Flex 演练场 / WASM 在线运行时 /

  站点部署如实遗留，**不圆场成全量交付**。

- 生成器链 `gen_api_freeze → gen_component_list → gen_apidocs → gen_prompt` 按 SOP 重跑：

  `packageVersion` 1.2.4、`apiVersion` 仍 1.2.0、指纹 `4f882374ad52262b` **零漂移**、AI 包指纹

  `6cec710491d8f2db` 不变；冻结面 144 类型零改动。



### 验收（Verified）

- `check_all.py --tier static` **3/3** · 专项 **68 passed** · `audit_ceiling.py` 20/20 ·

  `audit_foundations.py` 15/15 · `audit_v2_compat.py` PASS · `audit_domains.py` PASS ·

  `mkdocs build` 0 WARNING / 0 内容 INFO · `gen_prompt.py --check` 同步 ·

  `sync_brand_version.py --check` ✓ · 6 个 SVG XML 解析通过 · 6 个 JS `node --check` 全过 ·

  wheel / sdist 构建通过（体积复验）· **冻结面零漂移**。



> **发布边界**：`commit / push / tag / PyPI / 站点上线` **全归 CSA**（本版已由 CSA 于 17:36 执行完毕）；

> PyPI 上架由 `release.yml`（tag `v*`）自动完成。



---



## [1.2.3] - 2026-11-26 — 品牌徽标双轨制落地 · PyPI README 链接修正 ⭐ 当前状态（已由 CSA 发布 PyPI）



> **版本说明**：1.2.2 之上的 **patch**——仅品牌呈现与文档链接修正，**公共 API 零漂移**

> （144 类型 · 指纹 `4f882374ad52262b` 不变）。CSA 14:37 改判徽标版本口径：徽标是 SVG 文本，

> 缎带 / 下弧刻**当前包版本 `v1.2.3`**，**每次升版（含 patch）同步修正**；`apiVersion=1.2.0`、

> 清单文件名与 `test_api_freeze` 硬断言均不改。**已由 CSA 于 2026-11-26 15:00 完成

> push / tag `v1.2.3` / PyPI 上架**（`origin/main` 与 tag `v1.2.3` → `84a7854`；

> wheel 436,934 B / sdist 11,480,150 B）。



### 新增（Added）

- **企业级旗舰封版徽标（双轨制）**：`pyside-nova-logo-sealed.svg` / `-mono.svg` 为正式库标

  （克制矢量派，CARF 四词 / 20 刻度 / 6 青点 / 2×2 矩阵 / 青蓝极光白芯 / 三星冠 /

  `SEALED · v1.2.3` 缎带）；`pyside-nova-logo-sealed-gold.svg` 为鎏金纪念版，仅作海报 /

  封面 / 演讲大图，不上小尺寸与 favicon。规范唯一事实源 `GUIDE_BRAND_MARK.md`。

- **升版 SOP 固化**：新增 `scripts/sync_brand_version.py`（从 `__about__.py` 读唯一版本源，

  一键同步 3 枚 SVG + 3 份站点副本的版本字样；`--check` 供发布门禁机检，杜绝

  「包已升版、SVG 仍刻旧版本」）与 `scripts/render_brand_previews.py`（Chrome 内核复拍，

  `textPath` 环形铭文 QtSvg 不渲染）。规范见 `GUIDE_BRAND_MARK.md §7`。

- 徽标资产首次入库：修正 `.gitignore` 中无锚点的 `icons/` 误伤，改为 `/icons/` 并放行

  `src/pyside_nova/resources/icons/`；17 个历史设计 SVG + 2 张 PNG 同时归位。



### 修复（Fixed）

- 双语 README 共 **44 处相对链接改 GitHub 绝对地址**，修复 PyPI 包页面点击 404。

- 双语 README 顶部嵌入正式库徽标（200px，raw 绝对地址），文档站首页嵌入 260px 版本，

  `mkdocs.yml` favicon 按规范使用 32px 基础标；品牌规范纳入文档站导航。

- **wheel 体积回归修复**：`.gitignore` 放行徽标资源后，2 张历史 PNG（共 4.16 MB）会被

  hatchling 误打进 wheel（419 KB → 4.5 MB）。`pyproject.toml` 的 wheel / sdist target

  新增 `exclude`，历代徽标史料只留仓库；正式库标 7 个 SVG 仍随包分发。

  复验 wheel **437 KB**、sdist **11.48 MB**，与 1.2.2 同量级。



### 验收（Verified）

- 6 个 SVG XML 解析通过 · `sync_brand_version.py --check` 幂等通过（5 处版本字样 = `v1.2.3`）·

  Chrome 复拍 3 张 `*_v1.2.3.png`，环形铭文 / 下弧 / 缎带文字完整无裁切 ·

  `check_all.py --tier static` **3/3** · 专项 **68 passed** · `audit_ceiling.py` 20/20（561 链接断链 0）·

  `audit_foundations.py` 15/15 · `audit_v2_compat.py` PASS · `mkdocs build` 0 内容告警 ·

  `gen_prompt.py --check` 同步（投影 `c3701ce4b7cb`）· wheel / sdist 构建通过（437 KB / 11.48 MB）·

  **冻结面零漂移**（144 类型 · `4f882374ad52262b`）。



---



## [1.2.2] - 2026-11-26 — 发布元数据与双语 README 呈现修正（已由 CSA 发布至 PyPI）



> **版本说明**：1.2.1 之上的 **patch**——仅修正已发布 1.2.1 的 PyPI 元数据占位与 README

> 首屏呈现口径，**公共 API 零漂移**（144 类型 · 指纹 `4f882374ad52262b` 不变）。按 [1.0.1] /

> [1.2.1] 先例，`apiVersion=1.2.0`、清单 `api/nova-api-1.2.0.json` 文件名与

> `test_api_freeze` 硬断言均不改。1.2.1 已由 CSA 发布至 PyPI（`main` / tag `v1.2.1` → `330fe9f`）；

> 已上传发行元数据不能原地改，故本批以 1.2.2 重新发行。**CSA 已完成 tag `v1.2.2` → `a431a0f` 与 PyPI 上传**。



### 修复（Fixed）

- `pyproject.toml` 的 `description` 由 `the Quasar of the Qt Quick world` 改为

  **Inspired by Quasar, an enterprise-grade QML component library for PySide6.**，

  与 README / `docs/QUASAR_ACKNOWLEDGEMENT.md` 的受启发口径一致。

- `[project.urls]` 全部由 `github.com/your-name/pyside-nova` 占位改为真实远端

  `github.com/eagleye-china/pyside-nova`，并补 `Documentation` / `Bug Tracker`。

- 双语 README 的 CI / Status / Stars 徽章改真实仓库；Status `v1.0` → `v1.2.1 shipped`。



### 文档（Docs）

- 双语 README 校准过时计数：15 → **20 项布局壳**、Gallery 20 页、20 个独立 demo、

  20 项契约；`53/53` → **68 项专项测试**；安装注释由「发布后」改为「从 PyPI 安装」。

- 双语 20 项布局壳表补齐 `NovaAgent` / `NovaDE` / `NovaCopilot` / `NovaOrbit` /

  `NovaIncubator` 五行；新增 `init_nova(engine)` 漏调用预警与独立 SemVer 版本策略。



### 验收（Verified）

- `check_all.py --tier static` 3/3 · 专项 68 passed · `gen_prompt.py --check` 同步 ·

  TOML 解析通过 · 双语表格各 20 行 · 过时口径 grep 0 命中 · **冻结面零漂移**。



---



## [1.2.1] - 2026-11-26 — 专属/亮色二态切换 · DEMO 打磨（已由 CSA 发布至 PyPI）



> **版本说明**：1.2.0 之上的 **patch 升级**——本批为 demo 层专属/亮色二态切换 +

> 过时文案校准 + 双态实跑截图，**公共 API 零漂移**（144 类型 · 指纹 `4f882374ad52262b`

> 不变）。按 [1.0.1] 先例，**冻结契约 `apiVersion=1.2.0` 与

> `api/nova-api-1.2.0.json` 文件名不改**（`test_api_freeze` 硬断言保持 1.2.0）。

> **git commit / push / tag / PyPI 全归 CSA 本人**。



### 新增（Added）

- **专属 / 亮色二态切换**（10 个独立 demo）：顶部明暗按钮升级为二态切换——

  **专属**（默认，深底 + 组件专属色相）/ **亮色**（浅底 + 全局品牌蓝 `#5B6EF5`）。

  组件侧新增私有 `_signatureOn` 开关（`_` 令牌，生成器过滤、不进冻结面），

  `_themeHue` 在专属偏移与全局品牌蓝间切换，`_accent` / `_ink` / `_glow` 自动跟随。



### 修复（Fixed）

- 校准 9 处 demo 内过时硬编码：「14 / 15 / 19 项」→ **20 项**、旧指纹

  `bfd3d938a2fab7be` → `4f882374ad52262b`、「139 公共类型」→ **144**。

- 切换器初始化合并进 demo 原有 `Component.onCompleted`，避免第二个 onCompleted

  触发 QML `Property value set multiple times`（qmllint 不报、实跑才暴露）。

- 明暗改用 `onThemeModeChanged` 信号处理器驱动，避免 `setProperty` 改模式时

  状态栏与背景不同步。



### 文档与资产（Docs & Assets）

- `docs/prescript/GUIDE_COMPONENT_THEMES.md` 新增 §1.6 二态切换章节并校准 §0 结论。

- 归档 20 张独立 DEMO 深浅截图（`docs/screenshots/demo/`）+ 20 张双态对比截图

  （`docs/screenshots/theme_modes/`）。



### 验收（Verified）

- `check_all.py --tier static` 3/3 · 专项 68 passed · `audit_ceiling.py` 20/20 ·

  `audit_v2_compat.py` PASS · qmllint 0 error / 594 warning 零新增 ·

  **冻结面 144 类型 / `4f882374ad52262b` 零漂移**。



---



## [1.2.0] - 2026-11-26 — 第 20 组合根 NovaIncubator 收官（未发布中间批次 · 已并入 1.2.1）



> **本段为 1.2.0 批次的最终功能状态**（该批次功能已随 **1.2.1** 于 2026-11-26 发布至 PyPI，后续 1.2.2 / 1.2.3 为 patch）；下方 1.1.0 两段为**未发布中间批次史料**，

> 完整保留供追溯。按宪法第 8 章 additive minor **整批登记、单次重签**：

> 1.1.0 的四增量（NovaAgent / NovaDE / NovaCopilot / NovaOrbit）与 1.2.0 的

> 第 20 组合根 **NovaIncubator** 一并抬升为 1.2.0，**禁止产生中间指纹**。

>

> **最终口径**：包 / API `1.2.0` · `api/nova-api-1.2.0.json` · **144 导出类型** ·

> 组合模块 **20**（15 GA 签名逐字不变）· a11y `decorative` **84** ·

> 指纹 `862312749d335aad → **68b34a408489b6a8**` ·

> **20/20 天花板销号** · **60 张三态装配图** · **本库组合组件至此收官**。



### 新增（Added）

- **第 20 个、本库最后一个组合根 `NovaIncubator` 应用孵化器工作台**（`Nova.Composite.LayoutShell`，

  `a11y: decorative`）：7 槽（`global` / `recipe` / `stage` / `pipeline` / `validate` /

  `certificate` / `overlay`）+ 3 受控信号 + 3 函数 + `_` 私有纯几何身份

  （递进楔形条 / 五列配方栅 + 七刻点 / 七区分格环 / 四节点收敛链 / 三道校验刻线 / 方章折角）；

  **无业务语义骨架**，`freezeRequested()` 只 emit 意图，壳绝不自动封版、绝不自动执行。

- **企业级旗舰版封版法源 `docs/layout_shell/NovaIncubator.md`**（508 → 905 行）：

  前置组件层封版法源 396 行（元信息 / 零章三要素与无业务语义骨架 / **法源张力消解** /

  I1~I8 工程落点 / 组件级契约 / CC-1~CC-8 映射 / CARF 四阶段 / 命名稿整合 / 封版声明），

  原 508 行 World-Class Edition 史料逐字保留；裁定「方法论层孵化系统史料 + 组件层工作台壳」双层并存，

  与 `NovaOrbit` 处理同构。`NovaIncubator_name.md`（288 行命名定稿）作为独立史料并列纳入 nav。

- **成品级 Demo `examples/layout_shell/incubator/`**：七槽真实业务注入，完现 R1~R5 五套配方 /

  七区配方契约 / 七件组件编排 / 治理清单 / CARF 四阶段 / 三重校验 / 封版证书五件套 /

  **人工确认闸门**（`seal()` 只上报意图，`confirm()` 才签发证书）。

- **Gallery 第 20 页** + 3 张三态装配图（57 → **60 张**）+ 逐组件 API 页 + nav / 权威清单 /

  AI 离线副本 / a11y 矩阵全链路同步为 20 项口径。



### 版本升级

- `src/pyside_nova/__about__.py` `1.1.0 → 1.2.0`；`qmldir` 导出 19 → **20** 项；

  `gen_api_freeze.py` 派生 `apiVersion=1.2.0`，生成 `api/nova-api-1.2.0.json`；

  **旧 143 类型公共成员 0 漂移，仅新增 `NovaIncubator`**；

  冻结面 / 生成器 / 测试 / 机检尺 / 模块 README / CEILING_AUDIT / 双语 README / 账本全闭环。



### 文档（Documentation）

- **`docs/layout_shell/PRESCRIPT_CLASSIFY.md` → `COMPONENT_CLASSIFICATION.md` 更名重写**：由对话式外部建议稿落地为本库**现行实用文档**《组件分类与架构分层实用指南》。校正三条错误前提 —— ①「五层概念体系」是概念分工、不是 QML 目录物理层；② 20 个组合根**一律无业务语义骨架**，按组合宪法 CC-1「唯一组合上下文」刻意同处 `Nova.Composite.LayoutShell` 单一模块（含 `NovaIncubator` 组件层工作台壳，见其零之一张力消解）；③ 物理拆目录会改变 144 类型模块 URI、摧毁指纹 `68b34a408489b6a8`、破坏已发布 1.0.0 / 1.0.1 的 `import` 兼容性。另校正三处事实误差：`NovaDesk` 实为 `NovaDesktop`、`NovaSetupWizard` 属 15 项 GA 组合根而非孵化层、七标签 `@incubator` / `@components` 属孵化工程产物而非组件库 QML 源码。原稿目录树与工程建议**存档为附录 A**，标注「未采纳」，不圆场成已落地。

- **分类落地（文档 / 台账 / 导航三层，零 QML 改动、零冻结面漂移）**：沿用模块 README 既有**九类**口径给出 20 组合根全量分类台账（槽位 / 信号 / 函数取 QML 字面量实测 + 批次 + 法源 + 三态图）、按场景选型速查、R1~R5 配方映射；五模块 **144 类型**分类总表；`docs/layout_shell/` 13 份 md 与全站文档分类表；维护纪律与「不物理搬家」的宪法依据。

- **文档站按类重组**：`mkdocs.yml` 把 5 份**现行**企业级旗舰版封版法源从「历史档案与附录」提出为独立组「企业级旗舰版封版法源（5 项 · 现行）」（修正现行法源被归为史料的分类错误），新增「组件分类与架构分层」组，原组改名「方案与历史档案」；`docs/index.md` 文档导航加入口。

- **🆕 基础组件域分类实用文档（2026-11-26 追加）**：`docs/layout_shell/NOVA_CLASSIFY.md`（外部建议稿）**更名重写**为 `COMPONENT_DOMAINS.md`《基础组件域分类与依赖纪律实用指南》（180 行现行实用文档）。评估认定原稿「按五层体系重构整个 `qml/Nova/`、每子目录独立 `qmldir`、批量改 `import`」存在**五重冲突**（改模块 URI 摧毁冻结面 `68b34a408489b6a8` 与已发布 import 兼容 / 违背组合宪法 CC-1 唯一组合上下文 / 推倒刚落地的九类物理分类 / Qt `qmldir` 相对子路径实测证伪「必须独立 qmldir」且全库 0 处相对导入 / 门禁引用已归档坑位 49 的 `test_smoke.py`）→ **终极物理重构未采纳，待 CSA 按 additive major + RFC 单独拍板**。校正六处事实误差（20 非 21 个组合根 / `NovaSetupWizard` 属 15 GA 而非孵化层 / `NovaTouchCore` 存在但未导出 / Controls 实际 91 个原稿漏 5 个 / 类型名一律 `Nova` 前缀 / Behaviors 13/13 含渲染体不可剔除）与本库既有「**6 → 5** 个 `qmldir` 模块」笔误。**可落地部分落为文档层增量**：104 基础类型零遗漏归十域（Controls 七域 91 + Behaviors 三域 13）、机器台账 `api/component-domains-1.2.0.json`（生成物禁手改）、机检尺 `scripts/audit_domains.py`（144 零遗漏 / 零重复 / 零幽灵 / 模块归属一致 / 单向依赖 0 破口 / 相对导入 0 处）、原稿建议存档附录 A 标注未采纳；`COMPONENT_CLASSIFICATION.md` 加交叉引用并校正模块数与 §5.1 份数，`mkdocs.yml` nav 增条目，`CEILING_AUDIT.md §9.1` 加守护行。**零 QML 物理改动 · 零 `qmldir` 改动 · 零模块 URI 改动 · 冻结指纹不变**。

- **🆕🆕 「不将就」入宪 + 文档目录重组（2026-11-26 · CSA：「我不将就、你不将就、咱们的 pyside-nova 库不将就！打造世界一流品牌是咱们共同愿景」）**：① **入宪** —— 核实母法卷首字面无「不将就」三字、但第 1 条天花板铁律即其实体，遂在 `docs/CONSTITUTION.md` 卷首 CARF 宣言后新增**第 4 条「不将就 / No Compromise」**最高信条（与第 1 条互为表里：第 1 条定标准、本条定态度；任何「差不多就行」不构成 F 封版），文末迭代记录同步。② **合并** —— `docs/layout_shell/`（14 份）+ `docs/white_paper/`（8 份）→ **单一 `docs/prescript/`**，13 份现行文档按 `类别_主题.md` 前缀分区更名（`LAW_Nova{Agent,DE,Copilot,Orbit,Incubator}.md` 5 · `GUIDE_{CLASSIFICATION,COMPONENT_DOMAINS}.md` 2 · `AUDIT_CEILING.md` · `SPEC_{FREEZE,PRESCRIPT,PRESCRIPT_ZH}.md` 3 · `WHITEPAPER.md` · `ARCHIVE_NovaIncubator_Naming.md`）；两旧目录清空消失。③ **删除 9 份退出历史舞台的 md**（CSA 授权「就按照你的意见执行」）：四稿 4 / 联合总纲 1 / 对话式草稿 3 / 过时 1.0.0 GA 营销 README 1；**全部 git 已跟踪、可从 HEAD `0053f6e` 精确恢复**，执行前已物理备份 22 份到系统临时目录。`NovaIncubator_name.md` 与封版规范作为被现行法源引用的史料**保留更名**，绝不误删。④ **法源链不留悬空引用** —— 组合宪法 / 封版规范中原指向已删 `PrescientLayoutShell.md`（0.9.1 旧清单）的「权威清单」引用，改指向 `docs/COMPONENT_LIST.md` + `api/nova-api-1.2.0.json` + 模块 README；`gen_apidocs.py` 分段硬编码读取路径、nav 9 条失效项、`project_structure.txt` 目录树、双语 README / 首页 / 模块 README 全部同步。⑤ **零改动边界**：零 QML 物理改动 · 零 `qmldir` 改动 · 零模块 URI 改动 · 冻结面 **144 类型 / 指纹 `68b34a408489b6a8` 不变**；AI 离线副本 / 逐组件页 / 项目 PROMPT 投影由生成器重跑同步。**发布边界**：全部改动留工作树，GIT / PYPI 归 CSA。

- **🆕🆕🆕 Quasar 工程化理念对齐与架构演进实用指南（2026-11-26 · CSA：「先优化、借鉴为我所用，准确命名、保存为 md，放在合适位置，并自检」）**：第三份同族外部建议稿《企业级旗舰版 QML 架构封版方案（FINAL）》（自称 `v2.0+`）**更名重写**为 `docs/prescript/GUIDE_QUASAR_ALIGNMENT.md`（`GUIDE_` 前缀分区第三份现行实用文档，沿用 `GUIDE_COMPONENT_DOMAINS.md` 的评估骨架）。**评估结论**：原稿把 Quasar 四大工程化理念写成待实现目标，但**三项在 1.2.0 早已落地** —— ① 命令式服务：`Nova.Services` **16 导出 / 12 个 `singleton`**（`NovaDialog.show(opts)` / `NovaNotify.show(config)` / `NovaLoading.show(opts)` / `NovaApp` 等，源码注释直写「对标 `$q.dialog`」）；② 设计令牌：`Nova.Services.NovaTheme` 的 `primary/secondary/accent/dark`（注释「Quasar `$dark` 品牌色 1:1」）+ 全套语义色与 a11y 派生；③ 模块化按需：5 个独立 `qmldir` 模块 + 全库 **0 处相对导入**（QML 无 JS 打包 tree-shaking 概念）；④ 预判布局亦以 **20 组合根 / 100 处 `property alias` 槽位** 落地。**五重冲突未采纳**（废除 `Composite` 摧毁冻结面 `68b34a408489b6a8` 与已发布 import 兼容 / 「每子目录必须独立 qmldir」被 Qt 相对子路径 20/20 实测证伪 / 全库 0 相对导入无需修正 / 「Behaviors 禁视觉体」14/14 含 `Item` 会误杀全部 / 概念分层违背 CC-1）。**校正八处事实误差**：`NovaTheme` 属 Services 非 Design · `create()`→`show()` 且 QML 无箭头函数 · 无 `Nova.Controls.Action` 子模块 URI · `NovaDesktop` 无 `view/header/drawer/page` 属性（实为 5 个 alias 槽位）· 顶层实为 5 目录 / Services 实 16 导出 · `NovaSetupWizard` 属 15 GA 归 `Page/` · Behaviors 渲染体 · `v2.0` 非当前版本。**原稿正确的一条如实采纳**：验收清单第 6 项「`check_all.py` 全量绿灯 + `docs/ai/api/` 重生成」与现行门禁一致，本轮自检即按此执行。**可为我所用的增量**：四大理念集中对齐总表 + 命令式服务 / 令牌 / 槽位**正确用法速查**（全部取自 QML 源码字面量）+ v2.0 演进四条前置条件（additive major + RFC / 兼容层 / 重签零漂移 / 全量验收）；原稿逐字存档附录 A、标注未采纳。**零 QML 物理改动 · 零 `qmldir` 改动 · 零模块 URI 改动 · 零生成器改动 · 冻结指纹 `68b34a408489b6a8` 不变**；nav / 首页 / 本 CHANGELOG / `project_structure.txt` / 工作区账本闭环。**发布边界**：改动留工作树，GIT / PYPI 归 CSA；本轮只做文档，后续任务待 CSA 发话。

- **🆕 v2.0 物理重构立项 + 双轨兼容层（2026-11-26 10:09 · CSA：「先做 v2.0 物理重构，立项和兼容层一起」）**：即 `GUIDE_QUASAR_ALIGNMENT.md §5` 四条前置条件的那次单独拍板。① **立项法源** `docs/prescript/SPEC_V2_COMPAT.md`（RFC + 双轨兼容契约 + 宪法第 9/13 章合规论证 + M1~M4 分批路线图 + 风险登记 + CSA 待拍板项）。② **Qt 6.12 七形态实测**（`scripts/spike_v2_compat.py` **7/7 PASS**）证明 `qmldir` 的 `../` / `../../` 跨目录转发可行且拿到**同一物理实现**、薄转发包装会改类型身份应弃用；据此把 `GUIDE_QUASAR_ALIGNMENT.md §0.3` 的「改 URI 必破坏兼容」精确化为「旧 5 URI 保留薄转发 `qmldir` 即可物理重构而兼容零破坏」，§5 状态由「待 CSA 拍板」校准为「已立项」。③ **M1 实物**：新增 1 个 v2.0 兼容转发视图 `Nova/Controls/Foundation/qmldir`（Foundation 域 12 类型、`../` 指向冻结清单同一物理文件，零新增类型、不进 5 个冻结面模块）；`scripts/audit_v2_compat.py`（**C1~C5 PASS**）· `scripts/spike_v2_compat.py` · `tests/test_v2_compat.py`（**25 passed**）；`gen_apidocs.py` 见 `# @nova-compat-view` 跳过视图、二次重跑幂等。④ **宪法合规**：`fingerprint()` 含 `types[].file` → 搬动 QML 必然重签，故「移模块」物理迁移属破坏性、只能随 major；M1 零搬运 → 冻结面 `68b34a408489b6a8` / AI 包 `0b02273de9aee652` **零漂移**；M2 首批迁移才重签 `2.0.0` 并做逐成员零漂移证明。⑤ **修一处真实缺陷**：`gen_apidocs.py` 插入视图跳过逻辑时缩进错位，把 `mod_entry` 块挤进 `if compat_views:` 分支致 AI 包一度降至 16 类型 / 指纹 `893bad950f92ecb5`；定位后修正循环体缩进，重跑恢复 144 类型 / `0b02273de9aee652` 并二次幂等验证。⑥ **验收**：静态 3/3 · 专项 53/53 · 新测试 25/25 · 20/20 · 15/15 · 域分类 PASS · mkdocs 0 内容 INFO · 断链 0 · `gen_prompt.py --check` ✓。**零 QML 搬运 · 零旧 `qmldir` 改动 · 零模块 URI 改动**；项目投影因 `SESSION_HANDOFF.md` 新增 v2.0 状态行由 `c8456b80bc20` 重签为 **`af9fd2d7036d`**（真实状态变更、非漂移）。**发布边界**：M2 待 CSA 定 1.2.0 发布衔接后启动，全量废除 `Composite` / 改 URI 须 CSA 再单独豁免改宪；改动留工作树，GIT / PYPI 归 CSA。

- **🆕 M1 回退为就绪态 + `LayoutShell`/`Prescript` 命名评估（2026-11-26 10:44 · CSA 两问）**：① **命名评估（只评估、未擅自改）**：伙伴「`LayoutShell` 是否改为 `Prescript`？我在纠结，Prescript 是咱们创新收获」—— 直觉对，但按伙伴亲自拍板冻结的 `SPEC_PRESCRIPT.md` / `SPEC_PRESCRIPT_ZH.md`「**术语冻结 v1.0**」三层体系，**Prescript = 范式层（预构范式 / 怎么编写 / CLI `prescript`）、Prescient Layout Shell = 载体层（预判布局壳 / 20 组合根 / 骨架）**，法源明令「不得混淆」「任一越界即判封版失格」；直接改名会① 术语越界 ② 破坏已发布 1.0.0/1.0.1 的 `import Nova.Composite.LayoutShell 1.0`（宪法第 13 章「移模块」）③ 逼着重签冻结面 `68b34a408489b6a8`。**建议「分层正名、不换 URI」**：概念/品牌层把 20 组合根对外统称「**用 Prescript 范式编写的 Prescient 预判布局壳（预构式组件）**」，让原创术语成为一等公民；工程标识 `Nova.Composite.LayoutShell` 冻结不动（零破坏、零重签）；若未来真改 URI 应走 v2.0 major + 兼容层，且按术语应叫 `Prescient` 而非 `Prescript`。**待 CSA 拍板**。② **依指令干净撤回 Foundation**（伙伴「去掉吧！……再没有创建类似 `Foundation` 的目录了吧？」）：**核查** `Controls/` 下仅此 1 个新建子目录，`Behaviors/` `Design/` `Services/` 全为 0 子目录；`Composite/LayoutShell/` 下 9 个属 1.2.0 九类物理分类（CSA 06:55 已授权、URI 恒 `Nova.Composite.LayoutShell`、非 v2.0 新增），**无第二个同类 v2.0 转发视图目录**。**动作**：删除 `Nova/Controls/Foundation/qmldir`（产品树 qmldir 回到精确 **5 个**冻结面模块）· 清除 `gen_apidocs.py` 的 `@nova-compat-view` 跳过死代码 · `scripts/audit_v2_compat.py` 重写为**就绪态守护**（C1 旧 5 URI 零改动 / C2 0 物理视图 / C3 qmldir 恰 5 个 / C4 相对导入 0 / C5 生成器干净 + AI 包零污染）· `tests/test_v2_compat.py` 改为 **12 旧 URI 真实实例化 + 3 就绪态机检 = 15 passed** · `scripts/spike_v2_compat.py` 临时示意目录 `Foundation/` → 中性 `Sub/`（七形态 **7/7** 不变）· `SPEC_V2_COMPAT.md` 重写为 **M1 就绪态**（§0.4 如实登记 10:09 落地 → 10:44 撤回，史料不圆场）。**概念域分类保留**在 `api/component-domains-1.2.0.json` / `audit_domains.py`（文档层台账，非物理目录）。**为何撤回是对的**：本库原创收获是 **Prescript 预构范式**（术语冻结 v1.0），照 Quasar 拆子目录的物理试探抢在原创范式前面制造「第 6 个 qmldir」观感，撤回后 M1 更干净 —— 地基焊死、零物理残影、冻结面零漂移。**验收**：静态 3/3 · 专项 53 + 15 = **68 passed** · `audit_ceiling.py` 20/20 · `audit_foundations.py` 15/15 · `audit_domains.py` PASS · `audit_v2_compat.py` PASS · spike 7/7 · mkdocs 0 内容 INFO · 断链 0 · 生成器幂等。**零 QML 搬运 / 零旧 `qmldir` / 零模块 URI / 零生成物手改 · 冻结面 `68b34a408489b6a8` / AI 包 `0b02273de9aee652` 零漂移**。**发布边界**：全部改动留工作树，GIT / PYPI 归 CSA。

- **🆕 命名议题结案 + `PROMPT.md` 转场更新（2026-11-26 11:22 · CSA：「`LayoutShell` 不改名了；请更新 PROMPT.md 我该转场了」）**：对 10:44 第 ① 问「`LayoutShell` 是否改为 `Prescript`」评估的**拍板结案** —— `LayoutShell` **不改名**：`Nova.Composite.LayoutShell` 名称 / 20 组合根类型名 / `import` 用法与 `SPEC_PRESCRIPT*.md` 术语冻结 v1.0 三层体系（Prescript 范式层 / Prescient Layout Shell 载体层 / CARF 品质层）**一律维持现状、零改动**，10:44 建议的概念层「预构式组件」双名制亦不擅自加、不单独立 RFC。**按「账实相符」销号**：`SPEC_V2_COMPAT.md §9` 第 4 项 →「✅ 11:22 结案」、头部状态 / §0.4 里程碑补登，`MEMORY.md §8` 术语冻结行校准，工作区根 `PROMPT.md` 顶部「最后更新」滚动到 11:22 + §A.4 追加里程碑，`NOVA_WORKSPACE.md §4`、当日日志 11:22 段闭环；10:44 / 10:22 历史行按「史料不圆场」保留不回改。**严格按字面只结案命名议题**：`SPEC_V2_COMPAT.md §9` 第 1/2/3 项仍待 CSA 单独拍板。**刻意不动 `SESSION_HANDOFF.md` 与项目投影 `d96d0cc16752`**：不改名 = 维持现状 = 零工程事实变化，SESSION_HANDOFF 从未写入命名待拍板，重签反制造无谓连锁漂移。**零 QML / 零 `qmldir` / 零模块 URI / 零冻结清单 / 零生成器源码改动 · 冻结面 `68b34a408489b6a8` / AI 包 `0b02273de9aee652` 零漂移**；**发布边界**：全部改动留工作树，GIT / PYPI 归 CSA。

- **边界（随后由 CSA 推进，见下节）**：本轮先落文档 / 台账 / 导航三层；伙伴随即指令「物理重构 QML 目录也一起做了」，已按九类物理归档并重签冻结面。



### 物理目录重构（QML Layout · CSA 拍板「也一起做了」）



- **九类物理子目录**：`Nova.Composite.LayoutShell/` 下 20 个 QML 按既有九类归入 `Navigation/` (4) · `Workbench/` (3) · `Overlay/` (2) · `Page/` (2) · `Carrier/` (3) · `Chat/` (1) · `Intelligence/` (3) · `Orbit/` (1) · `Incubator/` (1)；`qmldir` 改为 `子目录/名字.qml` 相对路径导出，**模块 URI 恒为 `Nova.Composite.LayoutShell` 单一模块**，20 个类型名与 `import Nova.Composite.LayoutShell 1.0` 用法一字不变。

- **Qt 可行性实测**：最小模块 `Foo 1.0 Sub/Foo.qml` 经 `QQmlComponent` 加载 → `Status.Ready`、实例化成功、属性可读，确认 qmldir 支持子路径；QML 源码全库扫描无相对导入，hatch wheel `packages = ["src/pyside_nova"]` 递归打包子目录。

- **零公共面漂移（机器验证）**：`gen_api_freeze.py` 重签 → **144 类型 / 新指纹 `68b34a408489b6a8`**；把新清单 20 条 `file` 归一化回旧路径后指纹**精确还原 `4f882374ad52262b`**，证明除物理路径元数据外，模块归属 / a11y / props / signals / methods / counts **逐成员零变化**。`diff_surface` 不比较 `file`，已发布 1.0.0 / 1.0.1 的 `import` 兼容不受影响。

- **工具链适配**：`scripts/audit_ceiling.py` / `scripts/gen_apidocs.py` 两处硬编码 `qml_dir/名字.qml` 改为**从 qmldir 解析真实路径**；20 个 QML 头注释路径同步更新。`gen_api_freeze.py` / `check_api_freeze.py` / `check_a11y.py` / `check_qmllint.py` / `gen_component_list.py` 天然支持子路径，无需改动。

- **仍未做（待 CSA 单独拍板）**：把子目录升格为**独立 `qmldir` 模块**（如 `module Nova.Prescient.Navigation`）会改变 144 类型模块归属，属 additive major + RFC + 全库回扫 + 新法源 + 兼容层的独立议题，**本次未做**。

- **发布边界**：全部改动留工作树未提交，GIT / PYPI 归 CSA。



### 验收（整批全绿）

- `check_all.py --tier static` **3/3**（a11y **144/144** · qmllint **0 error** / 594 warning 预算内 · API 冻结）。

- 专项 `pytest tests/test_api_freeze.py tests/test_layout_shells.py -q` **53/53**。

- `audit_ceiling.py` **20/20 PASS**（20 组件字面量 + 21/21 showcase / Gallery + **60/60 组**极端非法入参零负几何 + RTL 20/20 + reducedMotion 300→0 + **481 条文档链接断链 0**）。

- `audit_foundations.py` **15/15 PASS**；`mkdocs build` **exit 0 / 0 WARNING / 0 内容 INFO**；

  `audit_showcase.py --name incubator` 3 张 1440×900 出图 PASS；生成器重跑幂等。

- **R 打磨（实测驱动、按需打磨）**：首轮三态图视觉复核暴露 2 处业务注入侧争位

  （配方库 / 校验栏标题与身份装饰重叠、证书栏五件套裁切），仅在 Demo 侧

  `topMargin: 40` / `certificateHeight: 190` 避让修复，**零公共 API 改动、零指纹漂移**。

- **发布边界**：全部改动留工作树未提交，`commit / push / tag / PyPI / 站点上线` 全归 CSA。



---



## [1.1.0] - 2026-11-26 — 四增量整批单次重签（未发布中间批次史料 · 已并入 1.2.0）



> **本段为 1.1.0 未发布中间批次的史料**（该批次从未发布，四增量已并入 1.2.0 整批单次重签）；下方同版本「三个 AI 智能组合根完现」段落为

> 批次一史料，完整保留供追溯。1.1.0 共 **4 项增量组合根**（`NovaAgent` / `NovaDE` /

> `NovaCopilot` / `NovaOrbit`），按宪法第 8 章 additive minor **整批登记、单次重签**，

> 禁止产生中间指纹。

>

> **最终口径**：包 / API `1.1.0` · `api/nova-api-1.1.0.json` · **143 导出类型** ·

> 组合模块 **19**（15 GA 签名逐字不变）· a11y `decorative` **83** ·

> 指纹 `bfd3d938a2fab7be → cc32b5852ed04995 → **862312749d335aad**` ·

> **19/19 天花板销号** · **57 张三态装配图**。



### 本轮增量（第 19 组合根 NovaOrbit + 四份企业级旗舰版封版法源）

- `docs/layout_shell/NovaAgent-NovaDE-NovaCopilot.md` **优化完善并拆分为三份独立封版法源**：

  `NovaAgent.md` / `NovaDE.md` / `NovaCopilot.md`（原文联合总纲保留为史料）。

- `docs/layout_shell/NovaOrbit.md` **原地企业级优化完善**（元信息 / 零章无业务语义骨架 /

  O1~O8 工程落点列 / 组件级契约 / CC-1~CC-8 映射 / CARF 四阶段 / 封版声明），

  原文 ASCII 图与表格、O1~O8 编号逐字保留。

- **创建第 19 个组合根 `NovaOrbit` 意图轨道工作台**（七槽无业务语义骨架 +

  受控信号 + `_` 私有纯几何身份），落地为库内企业级旗舰版封版法源；

  七槽真实业务注入成品级 Demo `examples/layout_shell/orbit/` + Gallery 第 19 页 +

  3 张三态装配图（54 → **57 张**）。

- **三个既有 AI 组合组件按 CSA 拍板「实测驱动、按需打磨」**：19/19 机检（静态 CC 契约 /

  字面量实例化 / 57/57 组极端非法入参 / RTL / reducedMotion）+ 三态装配图视觉复核

  **零缺陷暴露 → 零 PATCH、无需打磨**，如实登记，不硬造修改。

- 冻结面 / 生成器 / 测试 / 机检尺 / 模块 README / CEILING_AUDIT / nav / 双语 README /

  docs / AI 离线副本 / 账本全链路同步为 19 项口径。



### 验收（整批全绿）

- `check_all.py --tier static` **3/3**（a11y **143/143** · API 冻结 · qmllint **0 error** / 594 warning 预算内）。

- 专项 `pytest tests/test_api_freeze.py tests/test_layout_shells.py -q` **52/52**。

- `audit_ceiling.py` **19/19 PASS**（19 组件字面量 + 20 showcase / Gallery + **57/57 组**极端非法入参零负几何 + RTL 19/19 + reducedMotion 300→0 + **465 条文档链接断链 0**）。

- `audit_foundations.py` **15/15 PASS**；`mkdocs build` **exit 0 / 0 WARNING / 0 内容 INFO**；

  `gen_apidocs.py` 重跑幂等、19 页逐组件文档 / 57 张三态图索引齐全。

- **发布边界**：全部改动留工作树未提交，`commit / push / tag / PyPI / 站点上线` 全归 CSA。



---



## [1.1.0] - 2026-11-26 — 三个 AI 智能组合根完现（CARF 全循环 · additive minor · 待 CSA 发布）



> **版本说明**：1.0.1 之上的 **additive minor** 升级——新增 3 个组合根容器公共类型

> `NovaAgent` / `NovaDE` / `NovaCopilot`（设计定义见

> `docs/layout_shell/NovaAgent-NovaDE-NovaCopilot.md`，Enterprise Flagship v1.0-FINAL）。

> 按宪法第 8 章与 `gen_api_freeze.py` 第 3 节变更政策：新增公共类型属增量，须**升 minor + 重签冻结面**：

> 包版本 `1.0.1 → 1.1.0`、`apiVersion` 派生为 `1.1.0`、清单 `api/nova-api-1.1.0.json` 重签、

> 指纹 `bfd3d938a2fab7be → cc32b5852ed04995`、导出类型 **139 → 142**、组合模块 **15 → 18**。

> **15 项 GA 公共签名逐字不变**；发布边界（commit / push / tag / PyPI / 站点上线）仍**全归 CSA 本人**。



### 新增（Added）

- **三个组合根容器 QML**（`Nova.Composite.LayoutShell`，全部 `a11y: decorative`）：

  - `NovaAgent` 智能体任务执行工作台：6 槽（task / plan / content / verify / approval / overlay）+ 3 信号 + 3 函数；身份 = DAG 节点链 + 风险分级色阶 + 审批闸门色带 + 验证轨递减条。

  - `NovaDE` 数字员工岗位工作台：6 槽（role / queue / content / sla / handoff / overlay）+ 3 信号 + 3 函数；身份 = 岗位菱形徽记 + 队列堆叠卡沿 + SLA 递减条 + 交接双向箭头。

  - `NovaCopilot` 增强型协作面板：5 槽（suggest / inline / content / gate / overlay）+ 3 信号 + 3 函数；身份 = 内联胶囊条 + 三段确认级条 + 闸门分隔点 + 撤销弧环。

  - 三者均遵循宪法三要素（≥2 已导出类型组合 / `property alias` 固定槽位 / **无业务语义骨架**）与 CC-1~CC-8（唯一密度源、单一分隔源、抽象几何身份、恒定锚链、槽位宿主铺满、动效令牌、RTL、`Esc` 键盘可达、极端入参几何钳制）。

  - **治理语义边界**：八项准入控制 / 四要件 / 建议—确认—执行闸门等均为业务层职责，全由槽位注入；Shell 只托管布局与 emit 意图。

- **三个成品级 Demo**：`examples/layout_shell/{agent,de,copilot}/main.qml` + `run.py`（六槽真实业务注入 / 调参浮层默认收起 / `variantMode` 三态开关 / 明暗双主题 / 令牌驱动自绘按钮）。

- **9 张三态装配图**：`docs/screenshots/{agent,de,copilot}_showcase_{light,dark,variant}.png`（45 → 54 张）。

- **Gallery 调参页**、逐组件 API 页、模块 README 契约、CEILING_AUDIT §8 销号表、mkdocs nav、`nova-data.js` 站点数据同步为 18 项。



### 变更（Changed）

- 版本号 `1.0.1 → 1.1.0`；冻结清单、API_FREEZE、COMPONENT_LIST、A11Y_MATRIX、AI 离线副本、项目 PROMPT 投影全部按生成物纪律重跑。

- 各机检尺口径 15 → 18（`audit_ceiling.py` / `audit_showcase.py` / `test_layout_shells.py` / `test_api_freeze.py` 的 139→142、15→18、decorative 79→82）。

- `gen_apidocs.py`：补 `NovaDE → de` 展示目录别名表；逐组件页 / 总览 / 装配图索引 / 站点产品化层的 15/45/139 硬编码改为动态计算。



### 验收（本轮全绿）

- `check_all.py --tier static` **3/3**（a11y **142/142** · API 冻结 **142 类型零漂移** · qmllint **0 error** / 593 warning 预算内）。

- 专项 `pytest test_api_freeze.py test_layout_shells.py -q` **51/51**。

- `audit_ceiling.py` **18/18 PASS**：18 组件字面量实例化 + 19 showcase + **54/54 组**极端非法入参零负几何 + RTL 18/18 + reducedMotion 300→0 + **443 条文档链接断链 0**。

- `audit_showcase.py` 三个新组件三态出图全 PASS；`mkdocs build` exit 0 / 0 WARNING / 0 内容 INFO（输出系统临时目录，未触碰 `site/`）。

- 三组件 showcase 均无头加载 ROOTS 1 / 零警告；浅 / 深 / 变体三态真实引擎渲染复核通过。



---



## [1.0.1] - 2026-11-25 — 基础组件天花板打磨（CARF-R 续篇 · patch · 待 CSA 发布）



> **版本说明**：1.0.0 GA 之上的 patch 升级——本批为 Robustness 修复 + 文档站打磨，

> **公共 API 零漂移**（139 类型 · 指纹 `bfd3d938a2fab7be` 不变）；冻结契约 `apiVersion=1.0.0`

> 与 `api/nova-api-1.0.0.json` 文件名不改（`test_api_freeze` 硬断言保持 1.0.0）。

> 21:54 伙伴指令「T5 销号后升级版本号，我 pypi、git」→ **git commit / push / tag / PyPI 全归 CSA 本人**。



> 伙伴："按 CARF 宣言与 CEILING_AUDIT.md 方式，认真打磨除 15 项组合组件之外的其他全部组件。"

> 组合组件 15/15 已封版；本轮是其适配版续篇，遵循组合宪法第 0 章第 3/4 条——**基础控件不套 CC 契约、

> 四性逐项判定、仅实测暴露缺陷才打磨**，不为凑流程硬造修改。

> 第二批指令："49 个 SIGSEGV 先不管，继续打磨剩下的项"——对剩余项补测非数值入参 / 深主题 /

> RTL-ar / reducedMotion 三维度，坚持数据驱动、不硬造修改。



### Fixed（第一批 14 项真实 Robustness 缺陷 · `_` 私有 PATCH · 公共 API 零漂移）



- 逐属性极端非法入参（`-999` / `999999`）+ 0.45s 充分收敛体检 128 项基础组件，锁定 **14 项稳态几何负宽高**

  （初筛 19 组含收敛不足假阳性，精确复测后 14 项为真实缺陷；合法 API 语义如 `NovaStepper._qcolor()`

  命名色映射、margin 条件值、占位属性**不改**）。

- 修复清单：`NovaPage` / `NovaCardSection`（padding）、`NovaCol`（gutter）、`NovaSeparator` / `NovaInnerLoading`

  / `NovaAjaxBar`（size）、`NovaCheckbox`（visualWidth）、`NovaDialogShell`（maxWidth）、`NovaEditor`（minHeight，

  含 Qt ScrollView 内部装饰负几何）、`NovaExpansionItem`（层级缩进）、`NovaImg`（spinnerSize）、

  `NovaSlideItem`（revealWidth + 除零保护）、`NovaRange` / `NovaSlider`（thumbSize / trackSize）。

  全部以 `readonly property _xxx` 钳制属性 + 几何出口改用钳制值实现，公共签名逐字不变。



### Fixed（第二批 1 项 · 剩余项多维体检 · 内部几何守护）



- 对剩余可实例化基础组件（89 项：77 Controls + 12 Behaviors，剔除 15 组合壳 / 14 已销号 / 4 数据句柄）

  补测三维度：**非数值边界入参**（string 超长 2000 字 / 特殊字符 / 空串、color `transparent`、bool、`null`）、

  **深主题 `NovaTheme.setDark(true)`**、**RTL-ar `NovaI18n.setLocale("ar")`**、**reducedMotion**。

- 锁定 **1 项真实 Robustness 缺陷**：`NovaField` 的 `label` / `prefix` / `suffix` 超长时，

  Row 内 Text 隐式宽度（≈27228px）反噬 `controlHost.width = parent.width - x - suffixText.width...`

  → `QQuickItem -27228x40`；以内部几何出口 `Math.max(0, ...)` 守护修复，超长 / 短 / 空三组复验负几何 **0**，公共 API 不变。

- **甄别不改**：约 40 处 `CREATE_FAIL` 是探针给 Delegate 内部属性（`opt`/`tag`/`rowData`/`key` 等）赋值被 QML 拒绝的假阳性；

  37 处硬编码颜色为色板数据 / 头像随机色 / 品牌底白字 / 自带 `isDark` 双分支 / 半透明遮罩等合法语义；

  深主题 / RTL / reducedMotion 三态全类型实例化 **0 负几何**。坑位 49 SIGSEGV 属测试基建问题，本轮搁置。



### Added（工具与台账）



- `scripts/audit_foundations.py`：基础组件 Robustness 机检尺（15 项逐属性稳态几何守护 +

  122 非单例类型实例化冒烟 + 超长字符串守护 + 三态零负几何守护），为组合尺 `audit_ceiling.py` 的**适配版**（不套 CC 契约）。

- `docs/CEILING_AUDIT_FOUNDATIONS.md`：CARF-R 基础组件逐项销号活台账（**15/15** 销号）。



### 验收（CARF-F）



- `audit_foundations.py` **PASS**（15/15 · 122 类型实例化零缺陷 · 三态零负几何）；

  第一批 14 项负几何 **19 组 → 0**，第二批 NovaField 超长文本负几何 **→ 0**；

- 静态门禁 **3/3 PASS**（a11y 139/139 · API 冻结 · qmllint 0 error / 594 warning 分类预算内）；专项 **48/48**；

- **139 类型零漂移 · 指纹 `bfd3d938a2fab7be` 不变**（全 `_` 私有 / 内部几何 PATCH）；**21:25 经 CSA 授权已 commit + push**（`5c94186`，195 文件）；tag / PyPI 仍归 CSA、未执行。



### 归档（测试基建 · 坑位 49 · 议题结案、非交付完成）



> 伙伴 21:47 指令：「按这个状态结案归档」。按 **CSA 结案特例**归档——**议题结案、非交付完成**，不圆场成已修复。



- **精确诊断**：崩溃在 pytest `_pytest/runner.py:150 item.funcargs = None` 之后，用例 funcargs 引用清空 → shiboken 立即析构 QML 对象 → 同进程引擎残留对象 refcount 冲突 → `0xc0000374` 堆损坏 / access violation。最小复现：`-k "test_demo_loads or test_gallery_loads"` 3/3 崩；form_env 13 用例 3/3 崩；全量 `test_smoke` 崩在第 7 用例 `test_gallery_loads`。

- **排除项**：产品 QML 代码（体检脚本 122 类型 × 三态零崩）、测试逻辑错误、Python 版本（3.12.7 / 3.14.7 均崩）、pytest 插件（`no:cacheprovider` 仍崩）、断言重写（`--assert=plain` 仍崩）、单用例（独立进程 8/8 稳定）、纯脚本模拟 funcargs 清空（30 轮不崩 → 确证 pytest 生命周期交互特有）。

- **14 类工程修复尝试全部无效**：强引用 `_ALIVE`、component 保活、删 `_smoke_teardown` 收尾 pump、unconfigure / sessionfinish 硬退出（崩在报告前，来不及）、`PYTHONMALLOC=malloc`、funcargs teardown hook、受控 pump 排空删除队列、deleteLater / close 混用、原始 1.0.0 worktree 对照等；与 `SESSION_HANDOFF.md` 坑位 49 原始结论一致（deleteLater / close / gc.collect 均无效）。

- **定性与后续（需 CSA 拍板）**：Qt 6.12 + shiboken 6.12 与 pytest 9.2 生命周期交互的深层 refcount 缺陷。真正修复需**环境 / 架构变更**：隔离验证 PySide6 降级（6.11.3 / 6.10.3；项目声明 `PySide6>=6.8`、当前锁 6.12.0），或改测试架构为分批独立进程。**本归档不代表已修复、不代表已交付代码变更**。

- **影响边界**：产品代码 / 已发布 1.0.0 包 / 已推送提交 `5c94186` 均不受影响；所有试验改动已 `git checkout HEAD --` 回退，工作树干净；功能契约由 48 专项 + 静态 3/3 + 300+ 冒烟覆盖。



### 治理（T5 销号 · CSA 结案特例）



- 21:54 伙伴指令「T5 销号」→ **议题结案、非交付完成**：5 项中 4 项已闭环（① 项目级 PROMPT 重生成 / ③ 宪法单一源收敛 / ⑤ 门面文档刷新 / ④ DoD 计数裁定 24→21），**仅剩 ② static 门禁接 CI 客观未完成**，不圆场成已交付、编号不复用。待办池 3 → 2 项（T3 / T4）。



## [1.0.0] - 2026-11-25 — GA 正式版（PyPI 发布）



### Added（CARF 宣言入宪 · 15 项组合根容器全量天花板封版 · 伙伴："15 项组合组件全部打磨一遍，你自己定节奏"）



**宣言与落点（小诺定）**

- **CARF — Conceive, Achieve, Refine, Freeze — Culminate to the peak. 构想 · 实现 · 打磨 · 封版，终抵巅峰（天花板）。**

  列为 pyside-nova **最高方法论与最终目的**：母法 `docs/CONSTITUTION.md` **卷首**（第 0 章之前）、

  组合宪法 `docs/COMPOSITION_CONSTITUTION.md` **卷首执行版**（版本升 **1.0.0**、第 0 章新颁第 5 条 CARF 循环与销号纪律）、

  `docs/layout_shell/CEILING_AUDIT.md` 作为 **CARF-R 活台账**。C 由 CSA 立标准与法源、A 由完现者落成工程现实、

  R 按六维天花板逐项销号、F 封版零漂移且发布边界归 CSA；CARF 是循环，不推倒重来。

- 不升包版本号：本轮全部为 1.0.0 GA 基座上的 `_` 私有 PATCH / 文档 / 生成器 / 工具改动，公共 API 签名逐字不变。



**全量打磨（15/15 · 按语义分类自定节奏 · 一次一项或同族一组 · 逐项验收销号）**

- 批次 3 主导航壳：`NovaSidebar` → `NovaTopNavigation` → `NovaDualSide`；批次 4 多栏工作台壳：

  `NovaTabShell` → `NovaThreeColumn` → `NovaCompare` → `NovaCardGrid`；批次 5 浮层容器壳：

  `NovaModal` → `NovaDrawerPanel`；批次 6 极简独立页壳：`NovaSetupWizard` → `NovaBlankPage`。

- 十一项源码整文件按 **CC-1~CC-8** 重写（组合上下文唯一密度源 / 单一分隔源 / 主色系抽象几何、

  禁止仿交互控件 / 层级色阶 / 栏高归零 + 恒定锚链 + 共用 `_dur`·`_ease` / 槽位宿主铺满 / 装配态验收 / showcase 纪律）；

  十一项 showcase 重做为成品级真实业务场景（调参面板默认收起、纯几何图标、统一 `variantMode`）。

- **CARF 复评**：批次 1~2 四项统一补 `variantMode` 恢复三态差异；`NovaChat` 残留三元锚链改栏高归零、

  `NovaMobile` 新增 `_chromeCap` chrome 高度预算。

- 新建 `scripts/audit_showcase.py`（CC-7 三态出图）与 `scripts/audit_ceiling.py`（CARF-R 销号机检）；

  **15 项 × 浅 / 深 / 变体 = 45 张装配态图**全部出图 PASS。



**机检 FAIL 33 项 → 0（不降标准、只修真实缺陷）**

- **5 处真实稳态几何缺陷**：`NovaMobile` 安全区 / Header / 底导航叠加超窗高（`NovaPage -80`）；

  `NovaSidebar` / `NovaTopNavigation` / `NovaDrawerPanel` 槽位宿主固定 `margins` 在父轨归零时算出 `-24` / `-12`

  → chrome 高度预算 + `margins` 随父轨尺寸钳制，最终 **45/45 组极端非法入参非负几何**。

- `NovaDrawerPanel` 装配态对侧变体拉伸占满整宽（`left/right: undefined` 三元锚链）→ 恒定 `x/y` + `Behavior on x`；

  另修 `id-shadows-member` 真实红灯（重命名 `_panelCard`），**未调 qmllint 预算掩盖**。

- 静态 3 项是注释史料被误判为占位文案 → 机检新增 `_strip_comments()` 只扫非注释文本（真实占位仍判 FAIL），

  并规范化三份注释措辞做双保险；功能性遮罩 `_mask` / `_scrim` 按 CC-3 例外识别。

- 21 条断链全部来自 `docs/ai/pages/**` 生成物副本（`shutil.copyfile` 原样拷贝致链接基准失效）

  → **修 `scripts/gen_apidocs.py`**：新增 `rewrite_links()` 按源文档目录解析、按目标目录重表达，

  重跑后断链 **21 → 0**；生成物一律由生成器产出，未手工编辑。



**验收（CARF-F）**

- `scripts/audit_ceiling.py` **PASS**（静态 15/15 全 ✓ · 45/45 组极端入参 · RTL 15/15 · reducedMotion `300→0` · 断链 0）；

- 静态门禁 **3/3 PASS**（a11y 139/139 · API 冻结 · qmllint **0 error / 593 warning** 预算内）、专项 **48/48**、

  无头实例化 **31/31**、45 张三态图抽查视觉无退化；

- **139 类型零漂移 · 指纹 `bfd3d938a2fab7be` 不变**（全 `_` 私有 PATCH，无需重签）；

- `gen_apidocs.py` 重跑：**139 类型 API + 13 页文档**，AI 离线副本自洽。

- 发布边界归伙伴（CSA）；本轮未执行 commit / push / tag / PyPI。



### Added（CC 迁移批次 2 · 组合宪法 0.9.1 · 伙伴："优先组合组件…NovaChat → NovaDesktop → NovaMobile → NovaFlexLayout" · patch 实现变更指纹不变）



**复盘与节奏**

- 伙伴问「你总结了吗？问题出在何处」→ 复盘已固化：**缺 L1 组合上下文层**（机制）、

  `alias` 到 `.data` 的槽位注入顶层 **0×0**（架构）、只有单组件验收没有装配态验收（规范）。

- 伙伴立节奏：**优先组合组件 → 组合打磨中若暴露单个组件问题 → 反向打磨该单个组件**；

  按「稳步推进、逐个打磨」串行处理 4 项，不批量扫荡其余 11 项。

- 新建 `docs/layout_shell/CEILING_AUDIT.md` 天花板档案（评估标尺 / 复盘 / 批次记录 /

  反向打磨记录 / 15 项销号进度表 / 验收总表）。



**NovaChat 复评（0.9.0 首例）**

- 销号 7 处 showcase 层残余：状态栏调试字样 → 真实连接态、消息流「不足一屏贴底 /

  超出一屏顶对齐且可滚动」、三点伪菜单 → 真实「成员 3」胶囊、3 个伪工具方块 → 真实

  可交互工具位、导航位 hover 反馈、signal 回显移入调参浮层。



**NovaDesktop / NovaMobile / NovaFlexLayout（三大多端根壳，全 `_` 私有 PATCH）**

- **CC-1**：各建 10~13 个 `_` 私有组合上下文常量，消除散用 `NovaTheme.spacing*`。

- **CC-5**：三元锚链全面改为「**栏高归零 + 恒定锚链 + `Behavior on height` 共用

  `_dur`/`_ease`**」，隐藏栏平滑收起、页面自动铺满，消除布局跳变；FlexLayout 面板加

  `Behavior on width`，分栏变化平滑过渡。

- **CC-3**：Desktop 红黄绿三色控制点 / 26×26 伪按钮方块、FlexLayout 三色渐变底线与

  面板顶条，一律收敛主色系抽象几何；Mobile 灵动岛深色改提亮表面色 + 描边。

- **CC-2 / CC-6**：每边界唯一分隔源；槽位宿主独立铺满、注入顶层 `anchors.fill: parent`、

  内容限宽；`NovaPage padding` 与网格 margins 同值，消除三层 padding 叠加。

- **CC-8**：三个独立演示重写为成品级 showcase（真实 IDE / 移动会话页 / 实时运行看板），

  调参面板默认收起浮层、emoji 图标改纯几何日月、组件状态栏与窗口状态条文案去重。



**反向打磨（条件触发，仅 1 次）**

- 装配态深色出图审计暴露 `NovaMobile` 灵动岛与背景糊成一片 → 直接修该组合组件；

  **未触发任何 Controls 基础组件反向修改**，不为凑流程硬造。



**验收**

- 4 个 showcase × 浅 / 深 / 变体 = **12 张图**全部出图，QML 零错误；

- 静态门禁 **3/3**、专项 **48/48**、**31/31** 无头实例化；

- 4 组件极端非法入参 **0 错误 / 0 负几何**、RTL **4/4**、reducedMotion `300→0ms`；

- qmllint **0 error / 593 warning**（新增 2 处 unqualified 已用 `parent._tone` 限定修复）；

- **139 类型零漂移 · 冻结指纹 `bfd3d938a2fab7be` 不变**（PATCH 无需重签）。

- 其余 11 项按节奏逐项推进；发布边界归伙伴。



### Added（组合态一致性契约 CC · 组合宪法 0.9.0 · 封版规范 v2.1.0 · 伙伴："单个组件组合到一起就掉链子" · patch 实现变更指纹不变）



**诊断（机制 / 架构 / 规范三层）**

- 15 项单组件四性回扫全 PASS，但 `NovaChat` 六轨装配后仍「中央空板 / 同边界 3~4 层线 /

  青橙撞色装饰 / 伪按钮冒充交互控件 / 调参台混入展示区」——根因是 **`NovaTheme`（L0 令牌）

  与业务注入（L2）之间缺 L1 装配层**。Quasar 靠 CSS 变量 + `QItem/QList/QCard` 组合惯例

  隐式提供，QML 必须显式建模。

- **最硬实测**：`property alias xxxSlot: _host.data` 注入的顶层 `Item` 默认 **0×0**，内部

  anchors 算出 `-24` / `-48` 负宽高被裁 → 「中央永远空板」；`NovaPage` padding + Shell

  padding + 装饰 margins 形成三层间距叠加。



**规范**

- 宪法新增**第 9 章 组合态一致性契约 CC-1~CC-8**（组合上下文唯一密度源 / 单一分隔源 /

  装饰预算与禁止仿交互控件 / 层级色阶 / 动效同步与恒定锚链 / 槽位内容基线 / 装配态验收 /

  参考实现纪律）；原第 9 章坑位表顺延第 10 章，新坑位 20/21；第 8 章准入清单补装配态验收。

- 封版规范升 **v2.1.0**（§2.3 组合态 8 条红线 / §8.3 装配实测 / §12 AI 主窗口 CC 附加 /

  §13 层级与变更记录）；白皮书 v2.1.0、营销 README、权威清单、模块 README 同步。



**代码（NovaChat 首例，全 `_` 私有 PATCH）**

- 13 个 `_` 私有 `readonly` 组合上下文常量（`_unit` / `_gap` / `_radius` / `_divider` /

  `_rail` / `_panel` / `_ink` / `_inkSoft` / `_dur` / `_ease` 等）供六轨共享，消除散用 spacing；

- 边界由「3 separator + 3 渐变缘轨 + header 渐变线 + 顶层三段撞色带」收敛为**每边界唯一

  分隔源 + 2px 主色系顶层线**；删除 3 条 `secondary`/`accent` 撞色缘轨；

- 20+ 仿交互控件装饰（圆钮 / 搜索胶囊 / 图标方块 / 三点菜单 / 分段 tab / 完整输入轮廓）

  改为抽象几何（渐变轨 / 色带 / 角标 / 圆点 / 递减条），消除「看着能点却不能点」；

- 三段折叠 `Behavior` 共用 `_dur` / `_ease`，锚定链恒定指向轨 wrap，不再用

  `sep.visible ? sep.right : wrap.right` 三元切换（折叠瞬间布局跳变的真因）；

- `examples/layout_shell/chat/main.qml` 重做为**成品级 showcase**：六槽注入真实业务

  （导航位 / 搜索框 + 4 条会话 / 头像标题栏 / 6 条 `NovaChatMessage` / 可发送输入框 /

  详情信息卡），调参面板改默认收起浮层，消息流与输入区限宽居中，标题与副标题分离。



**验收**

- 浅色 / 深色 / 折叠三态真实引擎渲染审计（`docs/screenshots/chat_showcase_*.png`）

  全部通过，QML **零错误**，对象树无 0×0 / 负宽高；

- 静态门禁 3/3、专项 48/48、31/31 无头实例化、qmllint 0 error；

- **公共 API 签名逐字不变、139 类型零漂移、指纹 `bfd3d938a2fab7be` 不变**（PATCH 无需重签）。

- 其余 14 项按「现有再优、稳步推进、逐个打磨」分阶段迁移，本版不批量改动。



### Changed（四性标准全库回扫 · 组合宪法 0.8.1 · 封版规范 v2.0.1 · 伙伴："其余 6 个组件也按四性标准过一遍" · patch 实现变更指纹不变）



**边界厘定**

- 伙伴口径"其余 6 个"经 `git diff` + 文件时间戳 + 全量机检锁定为：0.7.1 / 0.8.0 立规后只修

  单点，15 项从未按新四性规则整体回扫——故按**全库 15 项四性回扫**处理（宪法坑位 18：

  新条款入宪即全库回扫，无"其余免检"）。



**代码（四类合规债全清，全为 PATCH `_` 私有实现变更）**

- **艺术性 · 装饰实心度**：20 余处身份装饰 `opacity: 0.18~0.7` 全库统一提到 **≥0.85**；

  仅保留功能性遮罩（`NovaModal` `_mask` 0.55 / `NovaDrawerPanel` `_scrim` 0.32）与交互禁用态

  等三类显式注释例外；

- **鲁棒性 · RTL**：14 项根 Item 补 `LayoutMirroring.enabled: NovaTheme.isRtl`（全库 15/15，

  `NovaChat` 0.7.1 已有）；逻辑侧 `bySide` 等 API 语义恒定；

- **鲁棒性 · 几何入参钳制**：15 项新增 **39 个** `_` 私有 `readonly property` 钳制属性

  （`_headerH` / `_footerH` / `_pad` / `_gap` / `_nSteps` / `_chromeH` 等），**54 处**几何

  引用改走钳制值；栏高钳制下界统一 **24**（下界 0 会被 `NovaHeader` / `NovaPage` 内部固定

  padding 反噬出负几何）；`NovaModal` 补 `_maxW` / `_maxH` / `_chromeH` 并修卡片高度下界

  （`maxHeight` 小于标题栏 + 操作栏时内容区塌陷为负）；同时净化 33 行

  `root.* || <默认值>` 弱类型兜底（合法 `0` 不得被抬升为默认值）；

- **艺术性 · 身份装饰层叠**：17 处与槽位注入层同父的身份装饰补 `z: NovaTheme.zMarginals`；

  撤销 1 处误提级的 `NovaDualSide` 中央画布网格底纹（中央内容区完全留给业务注入）。



**验收**

- **15/15 极端非法入参稳态几何非负**（每项注入 34 组负尺寸 / 超大尺寸 / 非法枚举，等待

  Behavior 动画收敛后测稳态；过渡中间态负 margin 不判缺陷）；

- 31/31 无头实例化（15 组件 + Gallery + 15 演示）；明暗令牌实时切换 PASS；

  `reducedMotion` 300→0ms PASS；

- 浅色 + 深色双主题、实心业务注入身份审计图 15/15 重渲染

  （`docs/screenshots/composition_identity_audit*.png`）；

- 静态门禁 `check_all.py --tier static` **3/3 PASS**；专项 48/48；qmllint 0 error 且

  warning 与基线一致（593）；**公共 API 签名逐字不变、139 类型零漂移、指纹

  `bfd3d938a2fab7be` 不变**（PATCH 无需重签）。



**文档**

- 组合宪法升 **0.8.1**（第 6 章第 5 条 / 第 7 章第 1、3 条强化；坑位表补 18「新条款入宪即

  全库回扫」/ 19「栏高下界与 maxHeight 矛盾」；迭代记录登记）；

- 封版规范升 **v2.0.1**（§2.1 钳制细则、§2.3 实心度例外与中央底纹不提级、§2.4 RTL 15/15、

  §8.3 回扫实测基线、§13 层级表与变更记录）；

- 白皮书升 v2.0.1（§4.4 补四性回扫成果、§8 工程基线补实测、§12 文档治理同步）；

  营销版 README 素材补四性回扫实测行；

- 权威清单 `docs/layout_shell/PrescientLayoutShell.md` 头部与末尾补 0.8.1 回扫记录；

  模块级 `Composite/LayoutShell/README.md` 法源版本同步；

- AI 离线副本重跑 `gen_apidocs.py` 同步（宪法 / CHANGELOG 副本不再停留在 0.8.0）。



### Changed（旗舰封版规约落地 · 组合宪法 0.8.0 · 伙伴："汲取营养融入 README / 优化完善两篇白皮书为企业级旗舰封版 / 为咱们所用再次打磨重构 15 项" · patch 实现变更指纹不变）



**文档（企业级旗舰封版）**

- `docs/white_paper/` 三篇全部升级 **v2.0.0**：

  - 《Prescient Layout Shell 封版规范》——补「法源与封版资格」声明（FROZEN 为记录性，

    资格由 API 冻结门禁授予）；适用范围 11 → **15 项**、第五模块 URI 与五模块物理映射；

    **第 4 章槽位契约重写**（作废「固定五槽 / `contentSlot` 必需」错误口径，给出 15 项真实

    槽位权威表 + 浮层槽透明契约 + 宿主隔离）；第 5 章目录结构重写为单一模块平铺；

    第 6 章补 `NovaMotion` 动效令牌与 `outlineStrong` / `textOnPrimary` 真实令牌；

    第 7 章明确身份元素不违反 D-013 的合规边界；第 8/9 章对齐真实门禁与交付物；

    第 12 章 Root Shell / AI 主窗口改为已 GA 封版；成熟度表全部改为 ✅ 1.0.0 GA。

  - 《旗舰组件库白皮书》——保留品牌宣言 / 痛点 / Slogan / 对比表 / 文案库营养，

    「11 + 3 规划中」全部校准为六类 15 项 ✅ 1.0.0 GA；新增 §4.4 封版成果与

    §8「基线 + 实测」双列工程规范；演进路线拆为「已达成 / 后续工程项」并加不夸成熟度声明。

  - `pyside-nova-README.md` —— 校准为对外营销版素材 v2.0.0（真名 / 真状态 / 可执行示例），

    消除旧 `Nova*Shell` 命名、`title` 伪属性与草案痕迹。

- `README.md` / `README_zh.md` 汲取营销稿营养重写：品牌宣言、架构分层图、旗舰四性、

  全端覆盖、跨端对比、适用场景、Slogan 与文案库；状态由 0.3.0 / 12 组件 / M1–M3 规划中

  校准为 **1.0.0 GA / 139 类型 / 五模块 / 15 组合根容器 / Quasar 2.35.5 / 478 项 pytest**。

  事实核实纠正：Quasar 基线 2.26.0 → **2.35.5**；`NovaField/Form/Select/Date/Table/Layout`

  等原标 🚧 M1 实为**已注册实现**；`NovaSidebar` **无 `title` 属性**（营销稿伪属性已删）。

  **README 快速上手示例经真实 QML 引擎实例化验证可执行**。

- 新增 `src/pyside_nova/qml/Nova/Composite/LayoutShell/README.md` —— 补齐白皮书第 9 章 /

  宪法第 8 章要求的交付物：15 项完整属性 / 信号 / 函数 / 槽位契约、**依赖组件清单与

  15 项依赖矩阵**（D-013 前置门禁产物）、最小示例、验收状态与维护纪律。

- `docs/COMPOSITION_CONSTITUTION.md` 升 **0.8.0**：第 4 章槽位口径校准、第 6 章令牌白名单

  补全 + 动效令牌强制落地、第 7 章键盘可达清单、第 8 章模块级 README 交付物、

  坑位表补 16（散落动画参数）/ 17（援引早期草案口径）、迭代记录登记。

- `docs/layout_shell/PrescientLayoutShell.md` 权威清单：删旧对话残留与规划态「落地顺序建议」，

  改为 15/15 封版状态表 + 0.8.0 规约落地记录；`qmldir` 头注释补封版声明。



**代码（15 项组合根容器再次打磨，全为 PATCH 内部实现变更）**

- **动效全库令牌化**：`NovaSidebar` / `NovaTopNavigation` / `NovaDualSide` /

  `NovaSetupWizard` / `NovaChat` 共 **8 处** `duration: 200/220/240; Easing.OutCubic`

  硬编码全部改为 `NovaMotion.duration(NovaMotion.transitionDuration)` +

  `NovaMotion.easingStandard`（新增 `import Nova.Design`）。由此全库节奏统一、

  `NovaMotion.reducedMotion` 无障碍短路与 `speedFactor` 全库调速自动生效

  （落实宪法第 6 章第 3 条与白皮书「动画全库统一」）。

- **键盘可达补齐**：`NovaSidebar` / `NovaDualSide` / `NovaTopNavigation` / `NovaChat`

  新增 `focus: true` + `Keys.onEscapePressed`，**只 emit 已有信号**（收起 / 关闭意图），

  不新增公共 API、不自写宿主状态；与既有 Modal / Drawer / Desktop / Mobile 的 Esc / Back 一致。

- **槽位宿主隔离**：`NovaDesktop.toolbarSlot` 由 `_toolbar.data` 改指独立 `_toolbarHost`，

  装饰 Row 提级 `NovaTheme.zMarginals`，避免业务注入遮挡身份元素。

- **清理**：`NovaFlexLayout` 删未使用的 `_bandColor`；`NovaTabShell` 校准虚构

  `activeIndex` 注释为「纯装饰身份元素，不绑定业务状态」。



**验收（发布边界归伙伴）**

- **公共 API 签名逐字不变、冻结指纹 `bfd3d938a2fab7be` 不变**（139 类型零漂移，

  PATCH 无需重签，恰证 Solidity 与 Aesthetics 可兼得）。

- 静态门禁 `check_all.py --tier static` **3/3 PASS**（a11y 139/139 · API 冻结 · qmllint 0 error）、

  专项 `test_api_freeze.py` + `test_layout_shells.py` **48/48**、

  **31/31 无头实例化**（15 组件 + Gallery + 15 演示）、README 示例实例化 OK、

  qmllint 零新增告警。



### Changed（NovaChat 多轨按轨分治 · 宪法 0.7.1 · 伙伴点名纠正 · patch 实现变更指纹不变）

- **`NovaChat` 6 轨重构**：伙伴点名"NovaChat 那套多轨结构也按这个思路重构一下"——

  0.7.0 把 `NovaChat` 当"多轨标杆"漏改，实则 6 轨各自仍是同一

  "`surfaceAlt` 平铺方块 + `NovaSeparator` + 220ms 宽度动画"模板，只是轨数多、无身份。

  本次给每条轨注入**独占且互不重复**的前景签名：顶层三段品牌发丝线 /

  导航轨（圆形渐变徽记 + 三级激活图标位 + 账户锚 + 缘轨）/

  会话栈（圆角搜索胶囊 + 左缘激活竖条 + 十字新建圆钮）/

  对话区（在线状态点 + 三点位 + 四角取景框）/ 输入区（浮起胶囊 + 附加十字 + 纯几何发送箭头）/

  详情栏（分段 tab + 缘轨）。签名只占边缘/角标，中央内容区完全留给业务注入。

- 全为 `_` 私有纯几何装饰、零业务语义、**零字体依赖**（发送箭头由 Rectangle + rotation 组合，

  规避 offscreen 字体符号豆腐块）；装饰实心度 ≥0.85，浅色 + 深色主题实心业务注入下均清晰对比。

- **公共 API 签名逐字不变、指纹 `bfd3d938a2fab7be` 不变**（patch 实现变更，无需重签）；

  宪法第 6 章新增第 6 条（多轨按轨分治）/ 第 7 条（浮层槽透明契约）、坑位表补 14/15。

- 验证：浅色 + 深色主题真实注入渲染验收（6 轨全展开、身份可辨）、15 格对比拼图与

  `docs/screenshots/chat_identity_audit*.png` 同步更新、静态门禁 3/3、专项 48/48、

  Gallery+15 演示 16/16 无头加载、15 项 qmllint 0 告警、chat 演示 qmllint 0 告警。



### Changed（身份差异化重构 · 宪法 0.7.0 · 伙伴点名纠正 · patch 实现变更指纹不变）

- **15 项组合根容器逐项重塑独有结构性身份元素**：伙伴点名"除 NovaChat 外基本都一个面孔"——

  0.4.0~0.6.0 的 14 项共用同一"平铺背景 + Header/Page/Footer + 220ms 宽度动画"模板仅换槽位名。

  本次逐项给出身份语言：Sidebar 品牌渐变轨+浮起侧栏卡、TopNavigation 胶囊导航台+悬浮下拉、

  DualSide 中央画布点阵+双侧浮起栏、TabShell 材质标签栏+下划线指示、ThreeColumn 三级深度色阶+

  拖拽 grip、Compare 中缝圆形调节柄+A/B 色条、CardGrid 工具条胶囊+Flow 网格、Modal 顶部三色条+

  catcher+浮起阴影、DrawerPanel 侧缘渐变轨+grabber、SetupWizard 三态步骤时间轴、BlankPage 居中

  阅读栏、Desktop 窗口控制点+分层栏、Mobile 灵动岛+home indicator、FlexLayout 三色面板网格、

  Chat 多轨标杆。

- 身份元素全为 `_` 私有纯装饰、零业务语义、**公共 API 签名逐字不变、指纹 `bfd3d938a2fab7be` 不变**

  （patch 实现变更，无需重签——恰证 Solidity 契约稳定与 Aesthetics 美学可兼得）；

  宪法第 6 章第 5 条立强制条款、坑位表补 13 防回退。

- 验证：渲染审计 15/15 出图（身份可辨）、静态门禁 3/3、专项 48/48、Gallery+演示 16/16 无头加载、

  qmllint 零新增告警。



### Changed（缩写全称化 · 宪法 0.6.0 · 伙伴拍板 · 单次重签）

- **`NovaTopNav` → `NovaTopNavigation`**：0.5.0 的"缩写可维持"结论被伙伴拍板推翻——

  旗舰公共 API 以自解释优先于字数精简；演示目录 `top_nav/`→`top_navigation/`，

  Gallery / a11y / 测试 / 权威清单 / PARITY / 宪法全量同步。

- 15 项总数不变，冻结面单次重签（宪法第 8 章批量纪律）。



### Changed（语义正名 · 宪法 0.5.0 · 伙伴拍板 · 同批重签）

- `NovaTabWorkspace` **改回 `NovaTabShell`**：撞 Controls 已有 `NovaTab` 时保留 `Shell`

  后缀，而非生造别名（0.4.0 的"一律去后缀"过严）；演示目录 `tab_workspace/`→`tab_shell/`。

- `NovaTopNav` 评估后**维持不扩写**（`Nav` 为 UI 领域通用缩写，与 `NovaSidebar` /

  `NovaDualSide` 粒度一致，不改为 `NovaTopNavigation`）。

- `NovaWizard` **正名为 `NovaSetupWizard`**（明确安装 / 新建工程 / 初始化配置用途）；

  演示目录 `wizard/`→`setup_wizard/`，Gallery / 契约表 / 权威清单 / 宪法 / PARITY 全量同步。

- 15 项总数不变，冻结面整批单次重签（宪法第 8 章批量纪律）。



### Changed（破坏性 · 1.0 GA 命名定稿 · 宪法 0.4.0 · 伙伴拍板）

- **版本号 1.0.0rc1 → 1.0.0 正式版**（发 PyPI stable）；`src/pyside_nova/__about__.py`

  唯一版本源更新，冻结清单 `packageVersion` 与 AI 索引版本随生成器同步。

- **14 项组合根容器去 `Shell` 后缀**（模块 URI 已表达组合身份，类型名冗余）：

  `NovaSidebarShell`→`NovaSidebar`、`NovaTopNavShell`→`NovaTopNav`、

  `NovaDualSideShell`→`NovaDualSide`、`NovaThreeColumnShell`→`NovaThreeColumn`、

  `NovaCompareShell`→`NovaCompare`、`NovaCardGridShell`→`NovaCardGrid`、

  `NovaModalShell`→`NovaModal`、`NovaDrawerPanelShell`→`NovaDrawerPanel`、

  `NovaWizardShell`→`NovaWizard`、`NovaBlankPageShell`→`NovaBlankPage`。

  **`NovaTabShell`→`NovaTabWorkspace`**：机械去后缀会撞 Controls 已有 `NovaTab`，

  触发冻结门禁跨模块重名红线；`NovaDesktop`/`NovaMobile`/`NovaFlexLayout` 本就无后缀，不变。

  这是破坏性 API 变更，故在 GA 前一次性完成，不升 2.0。

- 演示目录同步去 `_shell` 后缀（`examples/layout_shell/sidebar/` 等 11 个），

  Gallery、测试、生成器契约表、权威清单、宪法与 PARITY 审计全量同步。



### Added（第 15 项组合组件 · NovaChat · 对标 WorkBuddy 桌面端主窗口）

- **新增 `NovaChat`**：AI 对话主窗口根容器，六槽（导航轨/会话列/对话区/输入区/详情栏/浮层），

  `NovaHeader`+`NovaPage`+`NovaFooter`+`NovaSeparator` 真实公共类型组合；

  对话气泡由业务向 `contentSlot` 注入 Controls 已有的 `NovaChatMessage`（主窗口+气泡各司其职）；

  零业务会话数据、零写死文案、折叠只 emit、令牌驱动、`// a11y: decorative`。

- 新增 `examples/layout_shell/chat/` 独立演示（真实气泡渲染 + 六槽注入 + 调参 + signal 回显），

  Gallery 增第 15 页；15 演示 + Gallery 无头加载 16/16 通过，NovaChat 演示 qmllint 零告警。

- 冻结面一次重签（宪法第 8 章批量纪律）：138→139 类型，指纹

  `a8859ec8fc5720bf`→`2d7f173b8f13b123`；decorative 78→79；静态三门禁 3/3 PASS，

  API 冻结+布局专项 48/48 PASS。



## [Unreleased] - 2026-11-25



### Changed（治理 · 组合组件专属模块升格 · 宪法 0.3.0 · 伙伴拍板）

- 应伙伴要求，14 项组合组件从 `Nova.Controls` 物理迁至新模块

  `src/pyside_nova/qml/Nova/Composite/LayoutShell/`（URI `Nova.Composite.LayoutShell`），

  独立 `qmldir` 导出 14 项——**合法模块、非黑户**，冻结面与门禁纪律不变。

- 组合宪法升 **0.3.0**：第 2 章目录纪律将该目录升格为合法专属模块、坑位 7 与准入清单同步；

  母法 `docs/CONSTITUTION.md` 第 1 章补第五模块 URI。14 项类型名不变，整批单次重签冻结面。

- `examples/layout_shell/` 14 个子目录演示 + Gallery 的 import 同步改为新 URI；

  生成器（冻结/清单/AI 文档）、门禁、测试模块注册全量同步。



### Added（14 项 Prescient Layout Shell · 一次交付 · 组合宪法 0.2.0 合规重签）

- **14 个组合根容器 QML 一次落地**，全部进 `Nova.Controls` qmldir（合法导出、非黑户）：

  - 主导航 4：`NovaSidebarShell` / `NovaTopNavShell` / `NovaDualSideShell` / `NovaTabShell`

  - 多栏工作台 3：`NovaThreeColumnShell` / `NovaCompareShell` / `NovaCardGridShell`

  - 弹窗浮层 2：`NovaModalShell` / `NovaDrawerPanelShell`

  - 极简独立页 2：`NovaWizardShell` / `NovaBlankPageShell`

  - 多端根壳 3：`NovaDesktop` / `NovaMobile` / `NovaFlexLayout`（保留权威清单原名）

- 全部遵循组合宪法：≥2 个已导出公共类型组合、标准槽 alias、单向数据流（只 emit）、

  `NovaTheme` 令牌驱动、`// a11y: decorative` 标记、非法入参钳制、`pragma ComponentBehavior: Bound`

  零新增 warning、两行头注释无日期流水。

- **整批单次重签 API 冻结**：124→138 类型（Controls 91→105），指纹

  `f2fd1b0eacf665f2`→`3bc0fb035fa927ab`；同步 `API_FREEZE.md` / COMPONENT_LIST /

  A11Y_MATRIX（decorative 64→78）/ AI 文档；`test_api_freeze` 常量同步。

- 独立 Gallery `examples/gallery/layout_shells.qml` + `layout_shells.py`：14 页逐项真实预览、

  调参面板（折叠/显示栏/尺寸）、明暗切换，零运行时警告；不侵入主画廊。

- 新增 `tests/test_layout_shells.py` 20 项（14 实例化 / 槽位 / 主题 / 边界 / 列数钳制）。

- 静态三门禁 3/3 PASS；qmllint `import` 预算校准（RC1 漏记 `Nova.Runtime` 一条，1→2，非新增欠债）。



### Changed（治理 · 组合组件宪法 0.2.0 · 14 项一次交付适配）

- `docs/COMPOSITION_CONSTITUTION.md` 升 0.2.0：抬头新增**母法权威版本声明**（唯一法源 =

  `docs/CONSTITUTION.md` 0~13 章；根目录 0~10 章副本不得援引），法源补第 11/12 章；

  第 0 章明确 `NovaDesktop`/`NovaMobile`/`NovaFlexLayout` 三个无 `Shell` 后缀的多端根壳同样受约束；

  第 1 章语义分类由 3 类扩为**与 14 项权威清单对齐的 5 类**（逐类型核实为真实导出，无虚构 API）；

  第 8 章新颁**批量交付纪律**（整批登记 → 单次重签 → 整批验收，禁止逐个重签产生中间指纹）

  与生成物保护条款；坑位表补第 9/10 条。



## [Unreleased] - 2026-11-24



### Added（治理 · 组合组件宪法首颁）

- **新增 `docs/COMPOSITION_CONSTITUTION.md`**：《组合组件宪法 — pyside-nova Layout Shell

  Constitution》，母法《架构宪法》的子法，第 0~9 章——三要素定义 / 四模块目录与黑户禁令 /

  三层边界与单向数据流 / 五标准槽位 alias 契约 / D-013 组合完整性 / 真实令牌白名单 /

  鲁棒性与 a11y / 准入门禁清单 / 8 条反模式坑位。只定义在母法 L1 之上的组合纪律，

  令牌·目录·命名·冻结一律援引母法，不另立门面。

- 明确 `docs/layout_shell/` 历史四稿中的 "v1.0.0 FROZEN / 已封版" 表述与

  `Theme.*` / `NovaButton` / `NovaLabel` / `NovaAnimation` 等虚构 API **一律作废**；

  吸收其三层边界·槽位语义·组合优于继承·D-013 精华并校正为真实 API 面。

- 接入 mkdocs「工程纪律」导航、首页文档导航；`scripts/gen_apidocs.py` 的 PAGES 清单加入新页，

  重跑 AI 索引（13 页，指纹 0ffe8bd37c9827dd）。



### Added（库管员 + 成品验收员工具 · 一键总验收入口）

- **新增 `scripts/check_all.py`**：分层串跑全部门禁的统一入口。四层——`static`（默认，

  a11y/api/qmllint 三道秒级门禁，与 local_deploy 交付链一致）/ `dynamic`（perf + visual

  smoke + soak 冒烟 + hidpi）/ `supply`（cve）/ `all`（8 道全覆盖；封版加 `--soak-24

  --visual-full --cve-online` 为完全体）。`--brief` 摘要模式、`--report PATH` 落验收 JSON、

  `--list` 列举门禁。

- **统一退出码语义**：0=全绿（含 WARN 有条件通过）/ 1=至少一道产品红或工具 ERROR /

  2=未执行门禁（参数错误或环境缺失）。红灯先定性：cve 缺 SBOM/缓存(码2)判 WARN 前置缺失，

  不计产品红；环境预检发现无 PySide6 的解释器直接判 ERROR(码2)终止，杜绝假绿灯/假红灯混淆；

  子门禁统一用 `sys.executable` 启动保证解释器一致性。



### Added（RC2 封版验收 · 24h 内存长跑压测门禁）

- **24h 压测工具链**：`scripts/check_soak.py`（CLI 门禁，`--hours/--interval/--report`，退出码入 CI）

  + `tests/test_soak.py`（pytest 承载，复用单引擎/单斜杠/硬退出纪律）

  + `tests/soak_mem.py`（零第三方依赖 RSS 采样：Windows psapi / Linux statm + 三段稳健趋势判定）。

  冒烟 72s / 8896 轮 / 25 样本，RSS 84.6→84.9MB 全程平坦、斜率 -2.78MB/h，门禁通过。

- `tests/conftest.py` 新增 `--soak-hours/--soak-interval/--soak-report` 与 soak 硬退出标志

  （坑位 49），`.gitignore` 忽略 `reports/`。

- `docs/ECOSYSTEM_PARITY.md` §6「24h 压测」勾选（工具就绪 + 冒烟通过；真实 24h 全量长跑留 CI）。



### Fixed（验收工具链 · 中文 Windows 兼容性）

- `scripts/check_qmllint.py` 两处 Windows 假红灯修复（坑位 52）：① `find_qmllint()` 包内

  只找无后缀 `qmllint`，而 Windows 实际是 `qmllint.exe` 且 Scripts/ 无入口脚本 → 显式列

  两种后缀候选；② `subprocess.run(text=True)` 走 locale 默认编码（中文 Windows=GBK），

  诊断含 UTF-8 路径时 `UnicodeDecodeError` 崩溃 → 改 `encoding="utf-8", errors="replace"`。

  修复前门禁在交付机假红灯，修复后真实退出码 0（0 error / 593 warning 全在预算内）。



### 设计决策（踩坑沉淀，勿回退为「反复建销组件」负载）

- 负载采用**稳态对象池**：一次创建弹层/表格长期持有，只做 register/unregister、派生属性读取、

  主题/i18n 切换。采样前驱动 JS（`engine.collectGarbage()`）+ Python 双 GC，读 GC 后驻留 RSS。

- **不测「反复创建/销毁复杂 QML 组件」**：实测 Qt 6.12+PySide6 每建销一个复杂组件有

  0.3-0.5MB 不可回收固有开销——纯 Qt Quick 组件（无 Nova 代码）同样复现，属引擎层行为，

  纳入会让门禁永远红灯、掩盖产品真泄漏。



## [1.0.0rc1] - 2026-11-23



### Added（六期 RC1 收口 · **API 冻结审查**：测试 427 → 454、类型 124 不变）



- **冻结清单双件制**：`api/nova-api-1.0.0.json`（schema `nova-api-freeze/1`，124 类型逐成员

  签名——`props`/`signals`/`methods` 以 `名字:类型` / `名字(参数)` 串快照，`_` 前缀私有成员

  **不进面**；内容指纹 `f2fd1b0eacf665f2`）+ `docs/API_FREEZE.md`（口径表 / 统计 / 语义化

  变更政策 / 签署六勾 / 例外登记 / 124 行全量明细）。两者均由 `scripts/gen_api_freeze.py`

  生成，**禁止手改**

- **API 冻结门禁** `scripts/check_api_freeze.py`：现网面 vs 清单**逐成员**比对，结果分三桶

  ——破坏性（删类型 / 改签名 / 移模块 / 改 a11y）/ 增量（新类型 / 新公共成员）/ 纪律

  （`on*` 前缀、基类成员撞名、qmldir `//`、版本非 1.0、文件名不符、缺 `pragma Singleton`、

  `Component.onDestroyed`）；另校验**清单指纹自洽**（手改清单绕过门禁也会红）

- **qmllint 门禁** `scripts/check_qmllint.py`：error **零容忍** + warning **分类预算制**

  （`tests/lint-baseline.json`：unqualified 552 / missing-property 24 / 其他 10 /

  id-shadows-member 4 / property-override 2 / import 1，共 593），`--update` 只允许下调

- **交付前串跑三道门禁**：`local_deploy.py` 新增第 0 步——`check_a11y` → `check_api_freeze`

  → `check_qmllint`，任一红即拒绝出包（`--no-gates` 仅限应急）

- **废弃机制落地**（第 13 章政策 4 的运行时载体）：`NovaUtils.logOnce(key, msg)` +

  `NovaUtils.deprecate(type, api, replacement, removedIn)`——同一 key 只播一次，不刷屏、

  不污染绑定



### Fixed（冻结审查抓出的真实缺陷，静态门禁与逐文件审阅交叉命中）



- **NovaColorPicker**：HEX 输入框底色写 `NovaTheme.background`——该令牌**不存在**（主题令牌

  为 `page`/`surface`/`surfaceAlt`），赋值 undefined 导致输入框底色丢失 → 改 `NovaTheme.surface`；

  焦点边框写 `root.tint`——该组件无 `tint` 属性（非 NovaField 派生）→ 改

  `hasError ? negative : primary`（并保留未聚焦时的 `outline`）

- **NovaText**：`readonly property var style` **覆盖了 `Text.style` 枚举**（基类成员撞名，

  outline/stroke 渲染语义被吃掉）→ 更名私有 `_style`，`Text.style` 原生语义归还

- **examples/gallery**：同款幽灵令牌 `NovaTheme.background` 2 处 → `surface`



### 变更政策（1.0 起生效，宪法第 13 章）



| 变更 | 版本动作 | 门禁 |

|---|---|---|

| 删类型 / 改签名 / 移模块 / 改 a11y 分类 | 仅 major | 红，须重签清单 |

| 新增类型 / 新增公共成员 | minor + 重签 | 红，重签后绿 |

| 私有成员 / 默认值 / 内部结构 | patch | 绿，不重签 |



### 坑位沉淀（50~51）



- **50**：`qmllint` 的诊断**全部写到 stderr**（stdout 只有源码片段），用 `capture_output`

  只读 stdout 会得到「0 warning」的假绿灯——预算门禁必须合并两股流（`stderr=STDOUT`）

- **51**：解析模块限定类型名（`Nova.Behaviors.NovaMorph`）用 `split(".", 1)` 会切出

  `Behaviors.NovaMorph`——模块名自身带点，**必须 `rsplit(".", 1)`**；同批：qmldir

  `singleton <名> <版本> <文件>` 的版本位比普通行右移一格，正则要按 `singleton` 前缀偏移



### 诚实边界（RC2 待办，与 API 面解耦）



24h 内存长跑 / NVDA 真机回归 / 安装器与代码签名（需平台证书）/ 迁移指南 + LTS 承诺书；

`[unqualified]` 552 条按预算挂账（根治需全库 `pragma ComponentBehavior: Bound`）；

应用包 185.7MB 未达 ≤60MB（Qt 运行时物理下限）。



## [0.16.2] - 2026-11-23



### Added（五期 Sprint B3 收口 · **工程化外环**：测试 394 → 427、类型 124 不变）



- **视觉回归门禁**（`tests/test_visual.py` + `scripts/check_visual.py`）：**明/暗 × 5 断点

  （xs=480/sm=800/md=1200/lg=1600/xl=1920）× 全画廊 24 页 = 240 张基线**（256 色量化 PNG，

  12MB）；diff 口径单通道差 >12 / 占比 >1%（容忍反走样 + 量化噪声）；默认全量只跑 smoke

  抽检（秒级），全矩阵由 CLI `--visual-full` 承载（~150s）

- **画廊在线预览页**（docs/GALLERY.md + 24 张真实离屏渲染截图）：QML 无法浏览器运行的

  "在线示例"等价呈现（视觉回归基线集抽帧）

- **外部输入消毒**（供应链门禁，对标 Quasar 2.32~2.35 安全硬化）：

  - `NovaUtils.sanitize` 组（escapeHtml / stripControlChars / sanitizeUrl / clampLength /

    safeText 组合拳）——注入面裁定：Text 默认 AutoText 会把含 HTML 字符串按富文本解析

    （RichText 走 QTextDocument 可外联资源）

  - `NovaRuntime.sanitizeText/escapeHtml/stripControlChars/sanitizeUrl` Python 侧 Slot

    （语义 1:1，供 MCP/CLI/存储回读路径）

  - **组件加固 9 处**：NovaNotificationItem ×4 / NovaDialogCard ×3 / NovaLoadingOverlay /

    NovaTooltip 文案 Text 显式 `textFormat: Text.PlainText`

  - `tests/test_sanitize.py` 32 项（XSS 样本 / ANSI 转义 / 零宽字符 / scheme 白名单

    javascript:data:vbscript: / 长度钳制 / Python 镜像 / 组件静态门禁）

- **CycloneDX SBOM + CVE 周巡**：`scripts/gen_sbom.py`（零第三方依赖离线生成，许可证逐包

  读取）+ `scripts/check_cve.py`（OSV.dev querybatch 联网查询 / --offline 缓存 /

  --fail-on 阈值入 CI / `.cve-ignore` 忽略清单带理由）；首轮巡检 3 组件 0 未忽略漏洞

  （pytest 2 项 dev-only 漏洞经评估登记不随运行时分发）

- **一键应用打包**：`scripts/build_app.py`（PyInstaller onefile，gallery_launch.py 入口）+

  `examples/gallery_launch.py`（打包后从 sys._MEIPASS 解析 QML 资源）；Linux 产物

  `dist/nova-gallery`（185.7MB，PySide6 全运行时物理下限）**启动自检通过**；

  uv venv（shared python）构建路径与 Windows exe / 代码签名边界已记录

- **MkDocs 文档站**（可搜索 + 在线示例，material 主题明暗切换）：15 页 / 搜索索引 /

  全画廊预览页；`mkdocs.yml` + `docs/index.md` 首页；构建 1.3s / 产物 4.9MB



### 坑位沉淀（49）



- **49**：全矩阵视觉长跑（240 截图 × 150s）后解释器收尾期 GC 触发 shiboken refcount 崩溃

  （`none_dealloc`，deleteLater / 显式 close / gc.collect 均无效）→

  `pytest_unconfigure` 中硬退出（报告已输出完成，保 CI 退出码语义）



## [0.16.1] - 2026-11-23



### Added（五期 Sprint B 第二交付单元 · **i18n + RTL + 性能 + HiDPI 非功能攻坚**：类型 123 → 124、测试 343 → 394）



- **NovaI18n 服务单例**（Nova.Services，第 124 个公共类型；对标 Quasar Lang 插件 `$q.lang` +

  vue-i18n 语义）：`locale/setLocale()` 全局切换、`t()` 词典翻译（`{name}` 插值；三级回落链

  locale 精确 → 主语言码前缀 → en-US → key 本身）、`tp()` CLDR 复数（JS 精简实现七语系：

  zh/ja/ko/th/vi 恒 other、en/de one-other、ru one-few-many、ar 六类别、cs/sk、pl）、

  `addBundle()/addPluralBundle()` 运行时热注入（幂等覆盖）、`formatNumber/formatCurrency`

  （分隔符/货币符号表随 locale）、`formatDate`（命名样式 + 自定义 pattern，

  `Qt.locale(name).toString` 渲染）、`formatRelative`（复数联动）

- **RTL 镜像双轨适配**：`NovaTheme.isRtl/direction` 方向令牌（随 NovaI18n 联动）；

  `NovaPagination`（LayoutMirroring + 箭头字符取反）、`NovaDrawer`/`NovaLayout`

  （`effectiveSide` 逻辑侧换边）、`NovaSlideItem`（loader 镜像 + Left/Right 物理键互换）、

  `NovaBreadcrumbs`（反排重布局）、`NovaStepperNavigation`（LayoutMirroring）；

  **逻辑侧 API 语义恒定**——RTL 只换物理方向，不换语义

- **性能门禁三指标**（`tests/test_perf.py` 3 项 + `scripts/check_perf.py` CLI 包装）：

  冷启动 ≤800ms、全导出类型实例化 ≤5ms/个（预热后两遍测量 + KNOWN_HEAVY 白名单）、

  1000 行 NovaTable 挂载 ≤1700ms

- **HiDPI 门禁**（`tests/test_hidpi.py` 4 项）：QT_SCALE_FACTOR 1.0/1.5/2.0 矩阵下

  devicePixelRatio 联动、逻辑几何恒定；Nova.Runtime 上报 `devicePixelRatio/scaleFactor`

- **a11y 补差**（M2 清单）：`NovaTree` 方向键游标（roving cursor：Up/Down 移动、

  Right 展开 / Left 收起、收起态跳父、环绕式移动；RTL 时 Left/Right 语义互换）；

  `NovaDialogShell` WAI-ARIA 焦点陷阱（打开记录来源焦点并聚焦首项、Tab/Shift+Tab 循环困于

  陷阱内、关闭还焦来源；runtime 应用级事件过滤器承载 Tab 拦截——QML Keys 层收不到 Tab）

- **画廊第 24 页「国际化 i18n」**：locale 切换按钮组、t/tp/复数类别实时联动、

  数字/货币/日期/相对时间格式化、RTL 镜像演示（含 de/ja/ru/ar 四语热注入词典示范）

- **`docs/I18N.md`** 国际化指南（API 一览/词典回落链/复数规则表/RTL 双轨/坑位 43）



### Fixed



- `qrc://` 双斜杠 URL 经 shiboken 解析为带 authority 的路径，`QQmlComponent.setData` 间歇性

  SIGSEGV——**全局替换为 `qrc:/` 单斜杠**（独立脚本/pytest 交错崩溃的总根因，坑位 48 前因）



### 坑位沉淀（43~48，详见 docs/SESSION_HANDOFF.md）



- **43**：Qt 6.12 `Qt.formatDate` 三参重载不存在（pattern 被丢弃）→ `Qt.locale(name).toString(date, pattern)`

- **44**：QQmlExpression + creationContext 对非 Item 对象间歇 SIGSEGV → QML 内定义 helper + Python 直调

- **45**：Tab 在 QQuickItem::keyPressEvent C++ 默认实现被消费不冒泡（Keys.BeforeItem 也拦不到）

  → 应用级事件过滤器；PySide slot 的 QObject 参数 wrapper 是临时的（须强引用）；

  `Item.window` 普通属性 JS 层 undefined → attached `Item.Window.window`

- **46**：QML 函数从 wrapper 调用返回未求值 MetaFunction → 改 `readonly property int` 承载

- **47**：性能测量须两遍法（首建含 QML 编译冷缓存）；NovaDate/NovaEditor 首建 11~15ms 属固有成本

- **48**：干净引擎早期 setData 组件 SIGSEGV（实为坑位 qrc:// 双斜杠）→ 全局 `qrc:/` 单斜杠 + 探针纪律



## [0.16.0] - 2026-11-23



### Added（五期 Sprint B 第一交付单元 · **可访问性攻坚 WCAG 2.1 AA**：类型 120 → 123、测试 322 → 343）



- **NovaA11y 单例**（Nova.Design，第 123 个公共类型）：WCAG 2.1 对比度数学（相对亮度/对比度/

  大小文本判定/AA·AAA·UI 三档门禁）、**AA 兜底派生**（`aaText` 双向取最小位移、`aaFill` 单向压暗

  保品牌色相，二分 22 次收敛）、focus-visible 裁决 `ringVisible()`、状态播报状态机

  `notice()/announcementCount`、语义词汇表。Quasar 2.35.5 无对应模块——Nova 差异化能力

- **NovaFocusRing 行为**（Nova.Behaviors）：键盘模态下为宿主画焦点环（外扩 offset、间隙露表面色、

  填充态按钮上不撞色）；只画不拦事，无指针通道

- **NovaLiveRegion**（Nova.Behaviors）：`NovaA11y.notice()` 的真正播报出口

  （WCAG 4.1.3 Status Messages），宿主根节点放一个即可

- **Nova.Runtime 输入模态**：应用级事件过滤器（`install_input_modality_filter`，随 `init_nova` 幂等安装）

  维护 `keyboardMode`，KeyPress→true / 鼠标·触摸·滚轮→false；QML 侧经 `NovaA11y.keyboardMode` 读取

- **NovaTheme a11y 令牌**：`a11yBase`（最不利表面，派生基准）、`focusRing` + `focusRingWidth/Offset`、

  `outlineStrong`（1.4.11 控件边界 3:1）、`primaryText…infoText` 七个文字安全版、`fillTint()`、

  `textMuted` AA 化

- **123 个导出类型 100% 登记 a11y 契约**：interactive **32**（role + 可读名 + 键盘入口 + 按键路径 +

  焦点环全齐）/ semantic **28** / decorative **63**（故意不挂 Accessible + `// a11y: decorative` 标记）；

  32 个 interactive 全量补齐键盘路径（Enter/Space 激活、方向键组内导航与值步进、Home/End、

  PageUp/Down 月步进、Esc 关闭归位、Delete 移除）；统一新增 `a11yLabel` 可读名覆盖属性

- **`scripts/check_a11y.py`** 静态门禁：解析四个 qmldir × 契约表，逐类型核对 role/name/键盘/焦点环/

  装饰标记，未登记类型直接报错；`--matrix` 生成 `docs/A11Y_MATRIX.md`；退出码可直接入 CI

- **`tests/test_a11y.py` 21 项**：WCAG 数学（黑白 21:1/对称/亮度边界）、AA 派生最小性与色相保持、

  9 文本令牌 × 3 表面 × 明暗双主题全过 4.5:1、边界与焦点环 3:1、QAccessible 运行时角色矩阵

  （19 类型 role/name/disabled 逐项）、键盘激活/切换/翻页/行游标/标签切换/时间步进、焦点环

  键盘可见·指针隐藏、播报计数、静态门禁自检、画廊 a11y 页实例化无运行时错误

- **画廊第 23 页「无障碍 a11y」**：AA 派生色板（本色 vs AA 版实时对比度）、焦点环 Tab 走查、

  键盘全路径演示、播报演示、契约矩阵与门禁命令



### Changed



- `NovaTheme.textMuted` 改为 AA 兜底派生：浅色在 page 上由 **4.31 → 4.50**（`#6E7380 → #6B707C`，

  肉眼无差；暗色不变）

- 填充态按钮底色经 `fillTint()` 压到白字 **4.50:1**（`#5B6EF5 → #576AEB`，色相不变）

- 新增 `outlineStrong` 作为**可交互控件**边界（3:1）；`outline` 保留给装饰性分隔线（1.4.11 只约束

  控件边界，不是所有线条）

- `NovaChip/NovaItem/NovaTab/NovaFabAction/NovaBtnDropdown` 等按 `!disable` 映射 `enabled`，

  使 Qt 无障碍接口能上报 disabled 状态（视觉不变）



### Fixed



- `NovaUtils.colors.luminosity/brightness` 传 QML `color` 值（r/g/b 为 0~1 浮点）时被按 0~255 处理，

  对比度恒为 **1.0**——新增 `_channels255` 归一化（字符串路径不变）；a11y 派生必须能直接吃 color 值

- `Accessible.announce()` 在单例/`Connections` 作用域调用报 *"must be attached to an object deriving

  from Item or Action"* → 播报下沉到 `NovaLiveRegion.speak()`



### Refactor（测试基建）



- 新增 `tests/conftest.py`：**全测试进程共用「一个 QGuiApplication + 一个 QQmlEngine」**，

  模块收尾只关闭窗口不析构引擎；`test_smoke` / `test_a11y` 的 `qml_engine` / `engine` 夹具改为复用。

  原因见坑位 42——多引擎「一个销毁、另一个继续建组件」在 Qt 6.12 下会间歇 SIGSEGV

  （343 项实测 20~60% 概率崩在 `component.create()`，与用例内容无关）；单引擎后连跑 10 次全绿



### Pitfalls（坑位 38~42）



38. `Accessible` 是附加属性，只能在 Item 作用域内调用——单例（QtObject）与 `Connections` 里都不行

39. `Accessible` **没有** `disabled`/`defaultAction`/`ignoresAutomaticName`；禁用态唯一有效途径是

    `Item.enabled: false`（实测 `QAccessible` 接口随之 `state().disabled = true`）

40. `Keys.onEndPressed` 不存在（Qt 6.12）——`End` 走 `Keys.onPressed` + `ev.key === Qt.Key_End`

41. `QTest` 键位测试必须同时强引用 `QQmlComponent`：组件 GC 后其创建出的 Window 立即析构

    （*Internal C++ object already deleted*）

42. **多个 `QQmlEngine` 各自析构会在 Qt 6.12 引发间歇 SIGSEGV**：A 引擎销毁后 B 引擎再

    `component.create()` 有 20~60% 概率崩（与用例内容无关，纯引擎数量相关）→ QML 测试全进程

    共用单引擎（`tests/conftest.py`），模块收尾只 close 窗口、不删引擎；另：Window 活到解释器

    退出而 `QGuiApplication` 已析构是第二类退出期崩溃，靠 session 收尾统一释放规避



## [0.15.0] - 2026-11-23



### Added（五期 Sprint A · **长尾组件一次收口**：Controls 89 → 91、Behaviors 10 → 11 + 新 singleton）



- **NovaEditor**（对标 QEditor）：toolbar 分组配置（数组的数组，组间 separator）、execCmd 命令族

  （bold/italic/underline/strike 行内包裹、h1~h6/quote/code/ul/ol 行前缀、link、removeFormat、

  undo/redo）、modelValue 受控 + updateModelValue 上报（NovaInput 同款 guard 防回环）、

  selectRange/caretPosition 辅助、toHtml() HTML 导出（结构前缀在原始行上判断切片、内容单独转义）、

  placeholder/flat/minHeight/readonly/disable、buttonCount 派生。

  **实现口径留痕**：QEditor 基于 DOM contenteditable，QML TextEdit 无富文本选区格式化 API——

  Nova 以「轻量标记编辑器 + HTML 导出」实现同语义（toolbar 配置/execCmd/modelValue 契约 1:1）

- **NovaSlideItem**（对标 QSlideItem）：正面 default 槽左右拖拽跟手（死区防抖 + clamp）、

  leftSlot/rightSlot Component 动作面板（QSlideItem 的 left/right 撞 Item FINAL 成员改名，

  坑位 12）、释放越 openThreshold 吸附（Behavior OutCubic）、slideLeft/slideRight/reset 命令式

  API、slideOpened(side)/slideClosed/leftAction/rightAction 事件、dense/revealWidth/duration

- **NovaMorph**（对标 v-morph 指令 · Behaviors 族）：group 组内元素形变切换——morph() 时旧活动

  元素退出、ghost 影子从旧几何动画至新几何（跨父级 mapFromItem 映射）、新元素延至动画完成显示；

  morphStarted/morphFinished 信号、isActive() 命令式判定、duration=0 快路径。

  **NovaMorphPool 单例注册表**：group → 当前活动目标 Item；曾用 .pragma library JS 共享注册表

  实测呈现 per-importing-file 实例化（同组两实例互相看不见对方注册）→ 改 QML singleton

  （Services 模块同款惯例）保证引擎级唯一（0.15.0 新沉淀）

- **NovaIconGenie**（对标 @quasar/icongenie，`scripts/gen_icons.py`）：单图生成全套应用图标——

  favicon ×4 + apple-touch ×6 + android ×7 + iOS AppIcon 全档 + 可选 splash ×6（37 产物），

  --background/--padding/--splash、居中缩放合成、icongenie-report.json 产物清单（源图指纹）

- **AI-ready 文档包**（对标 Quasar 2.33 "AI-ready out of the box"，`scripts/gen_apidocs.py`）：

  扫描 qmldir + QML 源生成 `docs/ai/api/*.json`（每公共类型 props/signals/methods/描述 + 行内注释）

  + `docs/ai/pages/`（10 页核心文档离线拷贝）+ `docs/ai/index.json`（版本 + 基线 + 模块计数 +

  内容指纹）——AI agent 从此查询 Nova **版本化 API** 而非依赖训练记忆

- **Nova MCP server**（对标 @quasar/mcp v1.0.0，`scripts/nova_mcp.py`）：stdio JSON-RPC 2.0

  （MCP 换行分隔传输），六工具口径 1:1——search_docs / list_pages / get_page（宽松按节截取）/

  list_api / get_api（带前缀自动宽松匹配）/ check_updates（离线版本+指纹报告）；仅标准库、

  零网络零依赖；"built for small context windows" 口径——search 返回命中摘要、get_page 支持单节

- 画廊第 22 页"长尾组件"（Editor 实时 HTML 导出 / SlideItem 左右滑动 / Morph 卡片⇄详情形变 /

  IconGenie 与 MCP CLI 演示）



### Fixed



- NovaEditor toHtml 结构前缀判断误用转义后文本（"> " 已变 "&gt; " 永不命中）→ 原始行上判结构、

  内容单独转义（切片错位同源修复）



### Changed



- 类型总面：**120 个公共类型**（Controls 91 + Services 15 + Design 3 + Behaviors 11）

- 测试 308 → **322 项全绿**（7 冒烟 + 7 行为：Editor 命令链与 HTML 导出/工具栏按钮计数、

  SlideItem 开合事件链与跟手位移、Morph 零时长切换与 ghost 动画路径、IconGenie CLI 产物尺寸

  与 splash 拒绝守卫、MCP server 六工具 subprocess 全链路）



## [0.14.0] - 2026-11-23



### Added（四期 Sprint B · **弹层与反馈一次收口**：L2 54% → 68%，Controls 73 → 89、Services 10 → 11）



- **NovaMenu**（对标 QMenu）：target 触发（左键/右键 contextMenu）、auto-close（动态挂接子项 clicked）、

  persistent 锁 ESC+外部点击、fit/cover、anchor/self/offset 定位（clamp 宿主范围）、hover 契约、

  show/hide/toggle/updatePosition/focus、进 NovaOverlayHost 弹层栈（ESC 逐层关闭口径）

- **NovaDialogShell**（对标 QDialog 组件壳；Services 单例同名 → Nova 命名红线改名留痕）：声明式遮罩+卡片、

  persistent/no-esc-dismiss/no-backdrop-dismiss、seamless/maximized/fullWidth/fullHeight、五向 position、

  **关闭原因上报 dismissed(reason)**（ok/cancel/backdrop/escape/api，基线 2.28 真 parity）、

  persistent 拒关 shake 动效（shake 事件）

- **NovaPopupProxy**（对标 QPopupProxy）：断点路由（窗口宽/高较小者 < breakpoint → Dialog 形态，否则 Menu 形态）、

  内容槽共享（reparent 迁移/归还）

- **NovaTooltip**（对标 QTooltip）：悬停 target + delay/hideDelay、anchor/self/offset（默认 [14,14]）、

  text 便捷属性或 default 槽、就地渲染 z 提升

- **NovaBottomSheet**（对标 BottomSheet 插件组件壳）：actions 数组（列表/grid 网格）+ default 槽、

  遮罩/ESC 关闭、actionPicked + **dismissed(reason) 关闭原因上报**

- **NovaSpinner**（对标 QSpinner 系列）：variant 八变体 ring/ball/dots/hourglass/gears/grid/radio/comment，

  Canvas 统一相位驱动（坑位 28 显式失效口径）

- **NovaSkeleton**（对标 QSkeleton）：type（rect/text/circle/square/badge/tag）× animation（wave/bounce/fade/none）

  × animationSpeed、size/width/height/square/bordered

- **NovaInnerLoading**（对标 QInnerLoading）：showing、半透明蒙层 + Spinner、default 槽替换、label

- **NovaAjaxBar**（对标 QAjaxBar）：start/increment/stop + **多进程计数**（N start 需 N stop）、

  渐进模拟（越接近 progressCap 越慢）、stop 冲刺收尾、四向 position/reverse、started/stopped 事件

- **NovaLoadingBar 服务单例**（对标 LoadingBar 插件）：命令式 start/increment/stop，懒创建 AjaxBar 挂

  NovaOverlayHost（zTop 层），无窗口降级 no-op

- **NovaBanner / NovaBar**（对标 QBanner/QBar）：三槽横幅（avatar/content/action、inline-actions/dense/rounded）、

  顶栏（dense、primary 底色文字反转）

- **NovaNoSsr**（对标 QNoSsr）：placeholder 文案/槽 → delay（默认下一帧）后切换内容

- **NovaPullToRefresh**（对标 QPullToRefresh · side 四边对标 2.30）：top/bottom/left/right 四向拉动、

  threshold 阈值、refresh 事件、refreshing 受控、trigger() 方法

- **NovaResizeObserver**（对标 QResizeObserver）：target（默认声明父项）尺寸变化 debounce → resize(w,h)

  （NovaScrollObserver 已于 Behaviors 0.7.0 交付——本轮发现规划核对口径：不重复交付）

- 画廊第 21 页"弹层与反馈"（全类型实机演示 + 关闭原因实时展示）



### Fixed



- NovaMenu auto-close 初版 TapHandler 被子项 MouseArea 独占饿死 → 动态挂接子项 clicked 信号（坑位 35）



### Changed



- 类型总面：**117 个公共类型**（Controls 89 + Services 单例 11 + Design 3 + Behaviors 10 + 句柄动作 4）

- 测试 271 → **308 项全绿**（29 冒烟 + 9 行为：菜单 auto-close/弹层栈逐层 ESC/关闭原因上报/persistent

  shake/BottomSheet 动作回报/AjaxBar 多进程计数/PTR trigger 复位/观察器/BtnGroup 样式下发/服务降级 no-op）



## [0.13.0] - 2026-11-23



### Added（四期 Sprint A · **导航体系 14 类型一次收口**：L2 43% → 54%，Controls 59 → 73）



- **NovaTabs / NovaTab**（对标 QTabs/QTab）：受控 modelValue（Tab 点击只 emit，宿主写回——

  坑位 22 契约）；横向溢出滚动 + 溢出箭头（outside-arrows 占位 / mobile-arrows 强制）、

  align（left/center/right/justify）、breakpoint 自动 justify（默认 600）、垂直模式、

  指示条（narrow-indicator 内容宽 / switch-indicator 换侧）、dense、active-color→activeTint /

  active-bg-color / indicator-color、left/right-icon；NovaTab：name/label/icon/alert

  （true→红点 | 字符串→徽标）/alert-icon/no-caps（font.capitalization 实现）+ default 槽

- **NovaTabPanels / NovaTabPanel**（对标 QTabPanels/QTabPanel）：受控 modelValue、

  animated/infinite/swipeable（DragHandler 被动抓取）/vertical/transitionDuration；

  next/previous/goTo（name 或 index，禁用面板自动跳过）；beforeTransition/transition 事件；

  与 NovaTabs 共享宿主变量即可联动（受控契约）

- **NovaBreadcrumbs / NovaBreadcrumbsEl**（对标 QBreadcrumbs/QBreadcrumbsEl）：

  条目间自动插分隔符（separator 文本 / separatorDelegate 自定义模板）、separator-color、

  gutter 五档（none/xs/sm/md/lg/xl→0/4/8/16/24/48）、align 三档；**activeColor 语义

  1:1 对标 2.35.6 源码（QBreadcrumbs.js）**——作用于「中间的、未禁用」条目，

  最后一个（当前页）不着色；El：label/icon/disable/click + default 槽

- **NovaStepper / NovaStep / NovaStepperNavigation**（对标 QStepper/QStep/QStepperNavigation）：

  受控 modelValue、头部导航（总开关 headerNav × 逐步骤 headerNav × disable）、

  **状态图标解析 1:1 对标 2.35.6 StepHeader.js**——active > error > done 优先级、

  step 级 icon/color 覆盖 stepper 级、'none' 退让 prefix→icon/inactiveIcon、

  命名色映射（primary/secondary/…→NovaTheme 令牌）；垂直模式（contracted 只画圆点）、

  flat/bordered、alternative-labels、infinite、next/previous/goTo（禁用步骤跳过）；

  navigation 命名槽（NovaStepperNavigation 容器）+ message 槽（Component 模板）

- **NovaExpansionItem**（对标 QExpansionItem）：header（icon/label/caption 或 header 命名槽）+

  高度动画展开内容；**group 手风琴**（ExpansionGroups.js 注册表互斥收起——被收起方

  走自身 updateModelValue(false) 受控上报）；show/beforeShow/shown/beforeHide/hidden/

  afterShow/afterHide 全事件（show/hide 与 QML 内建语义撞名规避，坑位 25 口径）、

  show()/hide()/toggle() 方法；switch-toggle-side / expand-icon-toggle / dense-toggle /

  hide-expand-icon / expand-separator / popup / label·caption-lines / inset-level 系

- **NovaToolbar / NovaToolbarTitle**（对标 QToolbar/QToolbarTitle）：inset 缩进、

  min-height 50（$toolbar-min-height 1:1）；Title 默认撑满、shrink 收缩为内容宽

- **NovaFab / NovaFabAction**（对标 QFab/QFabAction）：direction 四向展开、

  **stagger 级联动画**（逐动作 Timer delay=idx×stagger，坑位 19 显式 start）、

  **hover 打开契约**（hoverDelay 进入延迟 / hoverHideDelay 离场宽限，命中区覆盖动作外溢范围）、

  external-label / label-position / vertical-actions-align / square、icon↔active-icon 旋转切换；

  受控 modelValue(bool) + updateModelValue + beforeShow/shown/beforeHide/hidden + show/hide/toggle；

  NovaFabAction：icon/label/tint/textColor/square/anchor/disable + clicked 信号 + click() 方法

- 画廊新增第 20 页「导航体系」（20 页）：Tabs+Panels 受控联动（禁用页跳过/alert 徽标）/

  Breadcrumbs 双形态 / Stepper 水平（navigation 槽上下步按钮）+垂直 contracted /

  ExpansionItem 手风琴 / Toolbar / Fab 向上级联

- 测试 250 → **271**：14 类型实例化冒烟 + 行为用例 7 个

  （Tabs 受控与禁用页 / Panels 联动+名称寻址+禁用跳过+过渡事件 / Stepper 序号寻址+

  禁用跳过+事件 / ExpansionItem 同组互斥异组不扰 / Fab 级联延迟与 Timer 显式启动 /

  Breadcrumbs 分隔符计数+点击+激活色语义 / 环境复检）



### Changed



- 基线复核：Quasar 2.35.5 → **2.35.6**（dist/api/*.json 逐文件 diff 零漂移，纯补丁版；

  基线维持 2.35.5 口径，审计仍逐项标注）

- 版本贴/概览页同步 0.13.0（Gallery 0.13.0；概览口径改"100 个公共类型"）

- 坑位 24/28 再验证：NovaStepper 状态色/图标经函数计算——绑定侧直读依赖

  （st.* + currentIndex）强制重评后调函数；派生步骤集合 _steps 平铺属性 + _rev 显式失效



### 固定（坑位沉淀）



- **33**：QML `Item` 无 `Component.onDestroyed`——析构钩子是 **`Component.onDestruction`**

  （NovaExpansionItem 组注销曾因此整文件加载失败）

- **34**：Text/Item 级基元元素**没有 `background` 属性**（那是 Control 系 API）——

  徽标底色须手写包裹 Rectangle

- 布尔型 JS `join(',')` 产出小写 `true/false`——测试断言须小写口径



## [0.12.0] - 2026-11-23



### Added（三期 Sprint B · **媒体体系十类型 + Table 增强一次收口**：L2 34% → 43%，Controls 49 → 59）



- **NovaImg**（对标 QImg）：占位图/错误图/延时转圈三态（loadingShowDelay 防缓存闪 spinner）、

  ratio/initial-ratio 宽高比派生、fit 五模式 + position 方位、alt→Accessible.name、

  slots：default 覆盖内容 / loadingSlot / errorSlot；**占位与错误图分层叠加**，

  规避 source↔status 互相依赖的绑定环

- **NovaResponsive**（对标 QResponsive）：ratio 等比容器（useRatio 语义 1:1，非法值视为无比例）

- **NovaVideo**（对标 QVideo）：QtMultimedia Video 皮肤化包装，ratio 默认 16/9，

  title→无障碍语义；**播放器惰性创建**——src 为空不实例化（坑位 31：

  无音频服务环境 FFmpeg 音频初始化挂死，空源本就只显示提示）

- **NovaParallax**（对标 QParallax）：媒体层随宿主滚动按 speed 因子慢速位移（progress 0→1），

  scroll-target 缺省向上遍历找最近 Flickable（坑位 14 语义）、refresh() 重测、

  scrolled({progress, contentY}) 事件、mediaSlot 作用域槽

- **NovaCarousel**（对标 QCarousel，受控 modelValue）：arrows / navigation（四向停靠）/

  navigation-icon / thumbnails 缩略图 / autoplay（数字 ms、true→5000、负数反向、到末页停）/

  infinite 回绕 / swipeable（**DragHandler 被动抓取**，不吞子内容点击）/ vertical / padding /

  transitionDuration；next/previous/goTo（name 或 index，禁用页自动跳过）；

  **NovaCarouselSlide**（name/disable/img-src 快速图片页）+ **NovaCarouselControl**

  （position/offset 覆盖控件，声明于轮播内部自动挂载覆盖层——坑位 14 向上遍历）

- **NovaTimeline / NovaTimelineEntry**（对标 QTimeline 族）：tint 轴色 / side 左右停靠 /

  dense·comfortable·loose 三布局；条目 heading 标题态 / icon·avatar 轴点 / title·subtitle·body

  + titleSlot/subtitleSlot 命名槽；轴连线条目自绘（延伸进 spacing 覆盖间隙，loose 左右交替成立）

- **NovaChatMessage**（对标 QChatMessage）：sent 收发镜像 / label 分组标签 / tint 气泡色 /

  name / avatar / text（字符串或数组→多条气泡）/ stamp（仅尾条）/ size 1~12 栅格宽；

  slots：default 正文 / avatarSlot / nameSlot / stampSlot / labelSlot

- **NovaTable 增强**（v0.12.0 承诺项）：**虚拟滚动**（virtualScroll + virtualScrollItemSize，

  表体切 ListView 真虚拟化、行结构 inline component 复用、表头独立常驻=天然粘性、scrollTo）；

  **服务端模式**（serverSide + rowsNumber + request 信号 {pagination, filter} +

  requestServerInteraction()/setPagination()/firstPage()，排序/过滤触发请求页码重置为 1）；

  **loading 覆盖层 + loadingLabel + noDataLabel**

- 画廊新增第 19 页「媒体体系」（19 页）：Img 三态 / Responsive / Video / Parallax 视差实机 /

  Carousel 全家桶实机（自动轮播+覆盖控件计数）/ Timeline / ChatMessage 收发对话 /

  虚拟表 1000 行 / 服务端表 137 条模拟取数（内联 SVG data URL 作离线图源）



### Changed



- 版本贴/概览页同步 0.12.0（Gallery 0.12.0；概览口径改"86 个公共类型"）

- NovaCarousel/NovaTable 暴露诊断只读位（controlLayerItem / autoRunning /

  virtualRowCount / virtualContentY / virtualContentHeight）



### 固定（坑位沉淀）



- **29**：inline component 裸名赋给 `delegate:`（如 `delegate: TableRow`）在 Qt 6.12 下

  **恒 count 0** 且零报错——必须带花括号实例化 `delegate: TableRow { }`

- **30**：创建期可见性求值时序会让 Column 定位器错过自动布局（委托 implicitHeight 恒 0），

  显式绑定 `height: childrenRect.height` 兜底（子项高度不依赖父高，无环）

- **31**：QtMultimedia `Video` 元素创建即初始化 FFmpeg 音频上下文，无音频服务环境（CI/沙箱）

  **进程挂死**——播放器必须按 src 惰性创建

- NovaImg 占位/错误图若走"source 随 status 切换"会成 source↔status 绑定环——改分层叠加

  （主图常驻 + 占位/错误图层按态覆盖）

- **32**：`ListView` 的 `reuseItems: true` 与含 NovaTr 的自定义 delegate 组合，在 Qt 6.12

  触发**进程退出段错误**（tests media_table_virtual 定位；包装 Component 亦不能规避）——

  NovaTable 虚拟滚动暂缓 reuseItems，cacheBuffer 预取兜底；0.11 的 NovaVirtualScroll

  （普通 Rectangle delegate）不受影响

- 坑位 28 再验证：函数调用绑定依赖不可靠在 `columns.map()`/`_flick` 探测场景重现——

  派生数据变更点一律走显式信号/句柄（onChildrenChanged/onScrollTargetChanged/onFilterChanged）



## [0.11.0] - 2026-11-23



### Added（三期 Sprint A · **数据体系九件 14 类型一次收口**：L2 24% → 34%，Controls 35 → 49）



- **NovaTable + NovaTh/NovaTd/NovaTr**（对标 QTable 基础面）：列定义（对象/字符串归一化）、

  三态排序（无序→升→降→无序，binaryStateSort 两态）、全字段过滤 + filterMethod 自定义、

  客户端分页（rowsPerPage/page/越界钳制）、多选/单选（表头半选态、全选/反选）、

  展开行（rowKey 键控 + expandSlot 上下文 rowData/rowIndex）、grid/flat 模式、

  底部计数与 NovaPagination 集成；**选中一律按键值比较**（坑位 27：Qt6 信号参数深拷贝）

- **NovaTree**（对标 QTree）：递归渲染、nodeKey/路径键双键制、strict 勾选级联

  （子全勾→父自动勾、反勾父→子全清、半选态）/lazy（仅向下联动）/none 三策略、

  懒加载（lazyLoad(node, done) → _resolveLazy 回填重建索引）、过滤保祖先链、

  defaultExpandAll、expandAll/collapseAll、dense

- **NovaPagination**（对标 QPagination）：maxPages 滑窗、ellipses 省略号、

  boundaryLinks 首末快捷（«»）、arrows 前后翻页、requestPage 越界钳制、

  受控 page（pageRequested 上报宿主写回）

- **NovaList / NovaItem / NovaItemSection / NovaItemLabel**（对标 QList/QItem 族）：

  separator 分隔线（NovaList 注入 listRef，最后一条不画）、dense、padding、

  **accordion 手风琴**（展开自动收起兄弟，expandRequested(false) 受控上报）、

  NovaItem 四槽（default/leading/trailing/expandContent——left/top 撞 Item FINAL

  属性改名，坑位 25 同款）、双行/三行布局、NovaItemSection avatar/thumbnail/trailing/topAligned、

  NovaItemLabel overline/caption/header/lines

- **NovaMarkupTable**（对标 QMarkupTable）：columns/rows 数组直渲 + title + dense/flat

- **NovaInfiniteScroll**（对标 QInfiniteScroll）：触底 offset 提前量、load(index, done)

  受控批次、done(true) 停止 / resume() 重新武装、内容不足视口自动补载

- **NovaVirtualScroll**（对标 QVirtualScroll）：items + delegate 组件、内部 ListView

  真虚拟化（reuseItems + cacheBuffer）、scrollToIndex 跳转、统一行高 itemSize

- **NovaScrollArea**（对标 QScrollArea）：内容超界双向滚动 + NovaTheme 明暗跟随滚动条



### Changed



- 画廊新增第 18 页「数据体系」（18 页）；BUILD_INFO/版本贴同步 0.11.0



### 固定（坑位沉淀）



- 27：**Qt6 信号参数会把 JS 对象/数组深拷贝**——组件与宿主之间传递选中行等对象数组时

  引用一致性丢失；选择语义一律按键值（rowKey 或 JSON 全等）比较，勿用 `===`/`indexOf` 引用比较

- 28：**绑定内经函数间接读取的依赖跟踪不可靠 + 递归索引漏层**——NovaTree 的

  `_index` 由 `_buildIndexInto` 生成时只递归 `children` 静态层，懒加载回填层（`_lazyStore`）

  永不入索引；且函数内读 `_lazyStore` 的重赋不触发重评。改为显式失效模式：

  `onNodesChanged/on_LazyStoreChanged/onFilterChanged → _refreshDerived()` + `_rev` 版本号

  供节点渲染绑定引用保刷新



## [0.10.0] - 2026-11-22



### Added（二期 Sprint B · **输入进阶八件一次收口**：L2 16% → 24%，Controls 27 → 35）



- **NovaRange**（对标 QRange 20 props 收口 17）：双值 {min,max}、左右滑块独立步进、

  step 双端量化、minRange/maxRange 间距约束、左/右气泡（left/rightLabelValue）、

  markers/markerLabels、vertical+reverse、点轨道跳最近滑块、changed() 提交信号

- **NovaDate 自研日历**（对标 QDate 23 props 收口 19）：Qt 6 无内置日历——全自研；

  单选/多选(multiple)/区间(range 三态点击 pending→闭合、逆序自动交换)、

  mask 任意格式（mask→正则解析 + formatDate 输出）、firstDayOfWeek、minimal 最小可选、

  options 函数过滤、navigationMin/MaxYearMonth 导航夹取、events 事件点（数组或函数）、

  todayBtn、noUnset、required

- **NovaTime 时钟面盘**（对标 QTime 14 props 收口 12）：Canvas 时/分/秒三面自动递进、

  24h/12h（AM/PM 切换偏移 +12h）、hourOptions/minuteOptions/secondOptions 过滤、

  nowBtn、内部恒 24h 制存储（对标基线）

- **NovaColorPicker**（对标 QColor 16 props 收口 13）：Canvas SV 色域盘（hue 底色 + 双向

  渐变）+ 色相条 + 调色板（palette 18 色）+ HEX 编辑框 + footer 值显示；formatModel hex/rgb；

  无默认值不产出（modelValue null 对标基线语义）；palette 属性因 Item 内建撞名改名 paletteColors

- **NovaOptionGroup**（对标 QOptionGroup 24 props 收口 21）：checkbox/radio/toggle 三型

  Loader 换装（复用七件值语义）、options 归一化（标量/对象 + optionValue/Label/Disable）、

  inline 横排、leftLabel、keepColor、disabled 选项拒选

- **NovaForm**（对标 QForm 5 props 1:1）：递归发现 validate() 能力子件、greedy 全量校验

  （默认短路）、noErrorFocus/noResetFocus、submit()/validate()/resetValidation()、

  validationSuccess/validationFailed 信号

- **NovaBtnToggle**（对标 QBtnToggle 31 props 收口 22）：options 单/多值、clearable 再点

  清空、选中 toggleColor 着色、未选中 outline/flat/push 变体、spread 均分、vertical、

  dense/rounded/size

- **NovaPopupEdit**（对标 QPopupEdit 13 props 收口 11）：点击目标就地弹层、editorData

  编辑槽、autoSave（无按钮，编辑即值）、buttons + labelSet/labelCancel、title、validate；

  set() 写值并关闭、cancel() 发 canceled；shown/hidden 信号（show/hide 因内建撞名改名）

- **画廊第 17 页**：输入进阶页（Range 约束演示/日历+时钟/取色器/选项组+按钮组/

  Form 聚合校验提交/PopupEdit 就地编辑），共 17 页

- **测试 174 → 199 项全绿**（14 条实例化冒烟 + 11 个行为用例：Range 量化约束/日期

  单选·区间·多选·导航夹取·minimal/时钟管道·AM/PM·options/取色 hex·rgb/选项组三型/

  Form 聚合·greedy/按钮组 clearable·多选/PopupEdit 值管道）



### 留痕（PARITY 同步）



- QDate validator/yearsInMonthView/QTime validator+defaultDate/QRange dragOnlyRange 与

  aria 类/QColor rgb·hsl 编辑器与 alpha 通道/QBtnToggle glossy·stack·stretch/QPopupEdit

  cover 覆盖定位、QSlider 家族 NovaKnob/NovaFile/NovaUploader——延后五期或留痕，逐项见

  docs/PARITY.md §Sprint B

- 坑位沉淀 24~26：`_norm` 缓存绑定在信号处理器重评期可返回 undefined（改直接函数调用）；

  `palette`/`show`/`hide` 与 Item 内建成员撞名（改 paletteColors/shown/hidden）；

  site-packages 残留 wheel 旧拷贝会让 pytest 走旧 QML（交付后须 `pip install -e .` 复位）



## [0.9.0] - 2026-11-22



### Added（二期 Sprint A · **表单核心七件一次收口**：L2 10% → 16%，统一契约落地）



- **统一表单契约**：`label / hint / error / readonly / disable / clearable / rules` 贯穿七件，

  对标 Quasar "表单手感"（QField use-field 29 props + use-validate 7 props 逐项对账）

- **NovaField 容器壳**（对标 QField）：浮动 label / 前后缀 / 样式四型（filled/outlined/standout/borderless）

  / dense+rounded+square / counter / loading / clearable / 底行 hint·error·counter 三位；

  **校验引擎**（对标 use-validate）：rules 数组（函数 + 内置字符串规则 required/minlen/maxlen/len/email）、

  lazyRules 失焦激活、reactiveRules、validate()/resetValidation()/validated()

- **NovaInput**（对标 QInput 8 props）：type text/password/number/int/textarea/email/tel/url/search、

  modelModifiers（number/trim/capitalize）、debounce 防抖提交、autogrow 多行自增高、shadowText、

  clearable、maxLength（Nova 增强）、autofocus；值通知走 modelValue 变更信号（对标 update:model-value）

- **NovaSelect**（对标 QSelect 核心子集 24/47）：options 归一化（标量/对象/optionValue·Label·Disable）、

  single/multiple + maxValues 上限、emitValue、displayValue、useInput 键入过滤、noOptionLabel、

  optionsDense/optionsCover、dropdownIcon；disabled 选项拒选；Popup 弹层（Controls）

- **NovaCheckbox**（对标 use-checkbox 18 props）：trueValue/falseValue/indeterminateValue 三态、

  toggleIndeterminate 半选入链（order 0: t→f→i→t / order 1: f→t→i→f）、val 模式、leftLabel、keepColor、

  **visual 插槽**（property Component，NovaToggle 换装复用同一套值语义）

- **NovaRadio**（对标 QRadio 12 props）：val 匹配、组联动受控模式

- **NovaToggle**（对标 QToggle）：轨道+滑块换装、icon/iconColor、复用 checkbox 全部值语义

- **NovaSlider**（对标 use-slider 33 props 收口 26 项）：min/max/step 量化、innerMin/innerMax、

  snap+markers+markerLabels、label 气泡（labelAlways/labelValue）、reverse/vertical、trackSize/thumbSize、

  键盘方向键/Home/End、changed() 提交信号

- **画廊第 16 页**：表单核心页（校验实时报错/样式四型/选择三态/受控模式组联动/滑杆刻度），共 16 页

- **测试 149 → 174 项全绿**（13 条实例化冒烟 + 12 个行为用例：契约校验/清空/防抖/lazyRules/

  选项归一化/多选上限/半选循环/val 模式/radio 组/开关/滑杆量化夹取/垂直步进）

- **local_deploy.py 新增 `--allinone`**：全量交付包一键生成（修复 0.8.0 包内 git 历史滞后 2 提交的

  交付缺陷；--allinone 须在最终提交后运行）



### Changed（语义对齐说明）



- **受控模式（Quasar 1:1）**：NovaCheckbox.toggle()/NovaRadio.select() 只发信号**不写自身 modelValue**，

  写回由宿主完成（对标 v-model 语义，规避 QML 绑定自环）；toggle()/select() 返回下一值便于宿主写回

- NovaSlider 按快照指令从二期 B（v0.10.0）提前至 Sprint A 交付；NovaForm/NovaBtnToggle/NovaPopupEdit/

  NovaOptionGroup 留待 v0.10.0（快照「下一步」清单为准）



### 留痕（PARITY 同步）



- QField standout 颜色参数/labelSlot/bottom-slots 插槽、QInput inputClass/inputStyle、QSelect 23 项

  （chips/虚拟滚动/menu 定制五 props/behavior 等）、QSlider img 类四 props 与 markerLabels-class——

  QML 不适用或二期后续补齐，逐项见 docs/PARITY.md §Sprint A

- 坑位沉淀 21~22：属性通知信号撞名（有 value 属性再声明 signal valueChanged 即报 Duplicate signal

  ——改走属性变更信号）；受控组件禁写自身 modelValue（绑定环）



## [0.8.0] - 2026-11-22



### Added（一期 Sprint 4 · **L0 设计语言 + L5 工具层一次收口**：L0 60% → 100%、L5 0% → 95%）



- **新增 `Nova.Design` 模块**（L0/L5 落位）：`NovaIconSet` / `NovaMotion` / `NovaUtils` 三个单例

- **NovaIconSet 图标集单例**（对标 `$q.iconSet` + IconSet 插件，npm 2.35.5 icon-set/*.js 逐键提取）：

  - **14 套内置图标集全键 1:1**（material-icons/-outlined/-round/-sharp、material-symbols ×3、

    mdi-v7、ionicons-v4、eva-icons、fontawesome-v6、themify、bootstrap-icons、line-awesome；

    mdi-v7 为基准 19 组 100 个语义键；material 系缺 editor.heading1~6/size1~7 共 13 键与基线一致，

    官方标注"可省略，回落 heading/size"）

  - 19 组语义属性直读（type/arrow/chevron/colorPicker/pullToRefresh/carousel/chip/datetime/editor/

    expansionItem/fab/field/pagination/rating/stepper/tabs/table/tree/uploader）+ `get(path, fallback)`

  - `set(obj)` 顶层浅合并 1:1（整组替换语义，与基线 Object.assign 一致）；`use(name)` 切换；

    `register(name, def)` 自定义集以 mdi-v7 全键补底；`available` / `keyPaths` 自检面

  - **provider 注册表**：`registerProvider/unregisterProvider/provider/providerUrl`，svg / ligature

    双通道；内置 15 个 provider 的 CDN 模板全部实测（2026-11-22，HTTP 200）；ionicons v4 类名 →

    v7 SVG 名称映射（md-X→X、ios-X→X-outline）；Eva 补 `-outline` 后缀；Line Awesome 实际分发

    `<name>-solid.svg`；FA6 改名内置 44 条别名表（home→house 等）；**themify 无逐图标 SVG 分发

    （实测 404），留痕需自备本地图标包**

  - **八通道归一化解析器 `resolve()`**（对标 QIcon.parseIcon 全语义）：`img:` / `svguse:`（unsupported

    留痕）/ `ion-*` 平台前缀 / `sym_[ors]_` / libMap 九前缀（mdi-/icon-/fa-/bt-/eva-/iconfont /ti-/bi-/i-）

    / FA 旧式类名（fas fa-home / las la-check）/ SVG path 直出（`&&` 多路径 + `|viewBox` + `@@style@@transform`）

    / `o_ r_ s_` 连字变体 / `set:name` 显式写法 / 非 ASCII 文本走文本通道（emoji 不再撞 CDN 404）

- **NovaIcon 升级**：改走 NovaIconSet.resolve + provider 注册表；渲染三通道 Image(SVG) / Text(连字

  与 emoji) / Shape+PathSvg（path 直出，viewBox 缩放）；本地图标包（NovaTheme.iconLocalRoot）优先

  → provider CDN 回落链路保留

- **NovaMotion 动效令牌单例**（对标 --q-transition-duration/.3s + transitions.sass + animations.sass）：

  时长七令牌（300/150/200/400…）、缓动八令牌（easingStandard=OutCubic 对标

  cubic-bezier(0.215,0.61,0.355,1)）、**15 种预设过渡表**（fade/scale/rotate/slide×4/jump×4/flip×4，

  enter-from 与 leave-to 非对称 1:1）、`speedFactor` 全局调速、`reducedMotion` 无障碍短路（Nova 增强，

  基线只覆盖 .animated）

- **NovaTransition 过渡组件**（Controls）：声明式包住任意内容，show 切换按预设播进场/离场动画；

  entered()/exited() 信号；flip 用 Rotation 轴旋转近似 perspective；reducedMotion 时长归零

- **NovaTheme 排版/高程令牌**：`typeScale` 12 级 1:1（rem×16→px、em 字距→px、Font 枚举字重；

  h1 96/96/-1.5/300 … caption 12/20/0.4/400）、`typeNames`/`textStyle()`、六档字重令牌（$text-weights）；

  `elevation` 0~24 级三层 umbra/penumbra/ambient 几何（QML 无多层 box-shadow，供 MultiEffect 组合）

- **NovaText 排版组件**（对标 text-h1…caption + text-weight-* + text-italic/strike 等）：typography

  12 级、muted/strike/italic/upper；大写小写走 QML 原生 font.capitalization（1:1 text-uppercase/lowercase/capitalize）

- **NovaUtils 工具层单例**（对标 `import { colors, date, format, is, extend, debounce, throttle } from 'quasar'`）：

  - **colors 12 函数 1:1**（rgbToHex/rgbToText/hexToRgb/hsvToRgb/rgbToHsv/textToRgb/lighten/luminosity/

    brightness/blend/changeAlpha + getPaletteColor 因 DOM 不适用留痕）；alpha 一律 0..100 百分制契约；

    changeAlpha 无 alpha 基准 0 等边界 1:1；Nova 增强 `contrastRatio`/`contrastColor`（WCAG 自动选字色）

  - **date 21 函数**：formatDate **44 token 全覆盖**（YYYY…x，序数/ISO 周/时区符号约定 1:1）；

    en-US/zh-CN 语言包内置；addToDate/subtractFromDate（月末日夹取，1/31+1月→2/28）、adjustDate/

    buildDate/startOfDate/endOfDate/getDateDiff/getDayOfYear/getWeekOfYear（纯 ISO）/getISOWeekYear/

    getDayOfWeek/isBetweenDates（opts 对象 1:1 + `'[]' '[)' '(]' '()'` 字符串写法为 Nova 增强）/

    isSameDate/daysInMonth/getMaxDate/getMinDate/getDateBetween/inferDateFormat/isValid/clone/extractDate

  - **format 6 函数**（humanStorageSize/capitalize/between/normalizeToInterval/pad/getDecimalsCount）

  - **is 5 函数**（isObject/isDate/isRegexp/isNumber/deepEqual）+ `extend`（deep 标志 1:1）+ `clone`

  - **debounce**（leading/trailing/maxWait/isPending/cancel/flush 1:1）、**throttle**（尾跑补齐、返回

    上次结果 1:1）、**frameDebounce**（16ms Timer 等价 rAF）、**uid**（v4 形态；QML 无 crypto.randomUUID，

    碰撞抗性弱于基线，PARITY 留痕）

  - **不适用留痕**：dom 9 项、event 14 项、scroll 12 项（QML Item 几何/MouseArea 信号/Flickable 原生）

- **画廊第 14/15 页**（L0 图标/排版/动效 + L5 utils）：图标集 14 套一键切换、语义键实时预览、

  八种写法对照、12 级字阶、动效预设演示、亮度梯度、对比度选字色、实时日期格式化、防抖节流真实交互

- **测试 114 → 149 项全绿**（新增 35 项：图标集 8 / 归一化 2 / provider 2 / 动效 4 / 过渡 1 /

  排版 2 / 高程 1 / colors 5 / format 1 / date 8 / is-extend 1 / debounce-throttle-frame-uid 3）



### Fixed

- NovaIcon 对 emoji/符号输入不再请求 CDN（404 噪音），改文本通道渲染

- gen_prompt.py 基线常量 2.26.0 → 2.35.5（与 0.4.2 纠正同步）



### 沉淀坑位（17~20，详见 CONSTITUTION/SESSION_HANDOFF）

17. V4 引擎下 `1<<24` 参与 `|` 位运算拼 hex 会串色 → 逐字节 toHex2

18. Animation 无 `enabled` 属性（NumberAnimation 用 from==to 兜底不参与）

19. `Component.createObject` 创建的 Timer 不自动启动，必须显式 start/restart

20. QML 无 requestAnimationFrame/crypto.randomUUID → frameDebounce 用 16ms Timer、uid 降级实现留痕



## [0.7.0] - 2026-11-22



### Added（一期 Sprint 3 · **L3 行为层九件一次收口**：L3 11% → 100%）



- **NovaIntersectionPool 共享观察池**（L3 基础设施，对标 2.30 共享 IntersectionObserver 池架构）：

  - 一个 Timer（pollInterval 34ms ≈ 30fps）驱动全部订阅者批量求值，N 个行为共享唯一驱动源；

    无订阅时零开销；`add/remove/clear/kick/tick` + `viewport()/nearestScrollable()/scrollPosition()/intersect()`

    公共几何工具

  - 实现路径差异（如实记录）：基线走浏览器原生 IntersectionObserver（异步、阈值边界通知），

    Nova 走"帧轮询 + 自算矩形交集（含祖先 clip 链）"——比例是精确值

- **NovaIntersection**（对标 v-intersection，Intersection.json 核实）：handler → `onIntersect/entered/exited`

  三信号；threshold 数字/数组；rootMargin 四向 real；once + `rearm()`（对标 setOnce 再武装）；

  `stop()`（对标 handler 返回 false）；entry 七字段 1:1（target/isIntersecting/intersectionRatio/

  boundingClientRect/intersectionRect/rootBounds/time）；祖先 clip 链计入可见区域

- **NovaScrollObserver**（对标 v-scroll）：`onScroll(details)` 给出 vertical/horizontal/deltaX/Y/

  direction/atTop/atBottom/atLeft/atRight；root 自动解析最近可滚动祖先（Flickable/ListView/GridView）

- **NovaScrollFire**（对标 v-scroll-fire）：进入视口触发一次（复用 NovaIntersection，同池同算法）；

  threshold 0~1（arg 语义）；触发后自动解除武装，`rearm()` 可再触发

- **NovaClosePopup**（对标 v-close-popup，ClosePopup.json 核实）：depth 语义 1:1（<0 全关 / 0 禁用 /

  N 关顶 N 层）；触发源自动桥接宿主 clicked 信号（向上找带 clicked 的祖先，NovaBtn 子项转交

  contentHost 也能命中）；`usePointer` 兜底指针通道；Enter 键触发（对标 keyup 13）

- **NovaOverlayHost 弹层栈**（Nova 增强，对标 portal 链 + closePortals）：

  `registerPopup/unregisterPopup/popupCount/popups/closePopups(depth, reason)/topPopup`；

  **NovaDialog 已接入**（show 进栈、_forget 出栈），ClosePopup 的"层"因此有真实语义

- **NovaTouchPan**（对标 v-touch-pan，TouchPan.json 核实）：details 十一字段 1:1（evt/touch/mouse/

  position/direction/isFirst/isFinal/duration/distance/offset/delta）；修饰 horizontal/vertical/

  up/right/down/left → `horizontal/vertical/directions`；mouseAllDir → `allDirections`；

  preserveCursor → `preserveCursor`；stop/prevent → `stopPropagation/preventStealing`

- **NovaTouchSwipe**（对标 v-touch-swipe）：arg "6e-2:6:50" → `minVelocity/touchMinDistance/

  mouseMinDistance` 三属性；移动中即触发 + 松手兜底；direction/duration/distance/velocity

- **NovaTouchHold**（对标 v-touch-hold）：arg "600:5:7" → `duration/touchSensitivity/

  mouseSensitivity`；位移超灵敏度取消 + `onCancel` 通知（增强）；`progress` 进度源 `holding`

- **NovaTouchRepeat**（对标 v-touch-repeat）：delays 序列 "0:600:300"（末值复用、0 延迟防自旋）；

  details 九字段含 keyboard/keyCode/repeatCount/startTime；`keys` 数组接键盘（默认 Space/Enter）

- 内核 **NovaTouchCore**（internal）：四个 touch 行为共享同一套指针生命周期/坐标/时间/阈值/

  触摸来源判定（MultiPointTouchArea 探测真实触摸 + MouseArea 合成事件），避免四份实现各自漂移

- 画廊第 13 页"L3 行为指令"：懒加载（ScrollFire 触发变色 + Intersection 比例实时显示）、

  滚动位置/方向/到底、拖动方块（松手回弹）、四向划动、长按 600ms、按住连发、

  弹层栈按层关闭 + 对话框内容内真实 ClosePopup 关闭按钮

- 冒烟测试 91 → **114 项全绿**（新增 23：九件实例化 10 + Intersection 4 + Scroll 2 +

  Touch 4 + ClosePopup/弹层栈 3）



### Fixed（Qt 6.12 / PySide6 实战坑位沉淀）



- **Item 的 FINAL 属性不可覆盖**：QML 派生 Item 里声明 `property real x/y`、`property bool active`

  报 "Cannot override FINAL property"（x/y/active 是 Qt 6.12 的 FINAL 成员）——

  行为层改用 posX/posY/gesturing；`enabled` 同理不重声明，直接用 Item.enabled（继承语义天然正确）

- **visible:false 的 Item 不参与事件分发**：行为根节点若设 visible:false，内部 MouseArea 彻底失灵——

  纯逻辑行为可关，带指针通道的行为绝不能关（Item 无 visual 本就不渲染，无需隐藏）

- **组件默认属性转交内部容器**：NovaBtn 把子项塞进 contentHost，子项的 `parent` 不是按钮本体，

  `target: parent` 拿不到 clicked 信号 → ClosePopup 向上遍历找第一个带 clicked 的祖先

- **QML Window 的 Python wrapper 调不到 QML 函数**：PySide 把 QQuickWindow 包装成 QWindow

  （metaobject 里没有 QML 定义的方法）——测试用 QML 侧 QtObject 代理（call0/1/2 + val）统一调用，

  代理同时强引用窗口防 JS GC 回收

- **观察器重订阅必须重交付**：IntersectionObserver 只报"变化"，重新 observe 才会补一帧

  当前状态——`_start()` 时重置上次判定，否则 rearm 后永远等不到回调（基线 reobserve 同款注释）

- **QML 函数无可选参数**：Qt 6 的 QML 函数按固定形参暴露给 PySide（缺参即 TypeError）——

  代理拆成 call0/call1/call2 按实参个数分派



## [0.6.2] - 2026-11-22



### Added（一期 Sprint 2 收口 · **一次交付四件**：NovaLoading / NovaStorage / NovaApp / NovaPlatform —— L4 12% → 44%）



- **NovaRuntime Python 后端**（独立模块 `Nova.Runtime`，C++ 侧注册）：

  - ini 存储后端：QSettings 文件级落盘（`AppDataLocation/nova-storage.ini`），

    **不依赖 organizationName**（纯 QML 的 Settings 类型在无 org 标识时直接失效，故下沉 Python）

  - 平台探测：os / osVersion（prettyProductName）/ cpuArch / kernelType / isMobile /

    hasTouchscreen（QInputDevice 枚举 TouchScreen，Qt 6 无 QML 级 API）

- **NovaLoading**（对标 Loading 插件，npm 2.35.5 `dist/api/Loading.json` 逐项核实 **11 项**）：

  - 配置：delay / message / group / spinnerSize / spinnerColor→spinnerTint / messageColor→messageTint /

    backgroundColor→backgroundTint / spinner→spinnerModel（ring/dots/pulse）✅；html / boxClass / customClass ⛔（留痕，boxed 布尔映射）

  - **引用计数（Nova 增强）**：同组并发 show 不互踩，句柄 `hide()` 只释放自己那一份，归零才收口；

    `hide(group)` 对标基线语义 = 无视计数整组强杀

  - delay 防闪烁（默认 500，对标基线）；delay 窗口内 hide 从未显示即销毁

  - `target` 局部加载（挂任意 Item 内铺满）/ `timeout` 卡死兜底（默认关）/

    `increment / decrement / count / activeGroups / activeCount / isActive / hideAll / setDefaults` 内省面

  - 视觉层 `NovaLoadingOverlay`（internal）：Canvas 圆环（底环 16% + 270° 弧）、三点缩放、呼吸圆；

    明暗双主题遮罩自适应；句柄 `NovaLoadingHandle`（hide/update/valid/count/item）

- **NovaStorage**（对标 LocalStorage 插件）：

  - 全 API 面：`set/get/has/remove/clear/getAll/getAllKeys/getLength/isEmpty/setAll`

    + Web Storage 别名 `setItem/getItem/removeItem`

  - **命名空间隔离（Nova 增强）**：`useNamespace(name)` 切换即落盘旧空间、加载新空间

  - 真持久化：写入后由全新 QSettings 实例读回验证（测试 `test_storage_persistence_to_disk`）

  - JSON 损坏安全降级（按空空间载入不崩）；getAll 深拷贝防外部改库

- **NovaApp**（对标 AppFullscreen + AppVisibility + Meta）：

  - `request/exit/toggle/isFullscreen/isCapable`（全屏三件套 1:1）；

    `setVisibility` 统一入口：fullscreen/maximized/minimized/windowed；

    退出全屏自动回落进入前状态；`setTitle`（document.title → 窗口 title）；`show/hide/isVisible/isActive`

- **NovaPlatform**（对标 Platform 插件）：

  - `isWindows/isMac/isLinux/isAndroid/isIOS/isWasm/isMobile/isDesktop`；

    `hasTouch` 走后端输入设备枚举（桌面触摸本真实可得）；浏览器专属项

    （webAuthn/within.iframe/pwa/electron/内核判定）⛔ 不适用留痕

  - Nova 增强：`osVersion / cpuArch / describe() / snapshot()`

- 画廊第 12 页 "**Loading / Storage**"：全屏加载自动收口、引用计数 ±1 演示、局部加载、

  三种 spinner、Storage 读写/清空快照、窗口控制、平台信息（全程真实组件可交互）

- 冒烟测试 71 → **91 项全绿**（新增 20 项：Loading 10 + Storage 7 + Platform 1 + App 2）



### Fixed（Qt 6.12 / PySide6 实战坑位沉淀）



- **qmlRegisterSingletonInstance 所有权坑**：QML 树按 JS 所有权管理实例，组件销毁即 delete

  Python 侧对象，二次访问报 "Internal C++ object already deleted"；且全局单实例无法被多个

  QQmlEngine 安全共享 → 改用**工厂式 `qmlRegisterSingletonType`**（每引擎惰性创建，PySide 不留悬空引用）

- **单例引用裸 JS 对象无属性通知**：Loading 的活动组条目最初用裸 JS 对象，句柄 valid/count 绑定

  不随状态刷新 → 升级为 QML QtObject 条目（property Component 内联，Qt 6.12 坑位惯例）

- **overlay 可见性与宿主冲突**：NovaOverlayHost.attach 强制 visible=true，与 Loading 的

  delay 门控打架 → 可见性改由内部 `_started` 门控（delay 期间子项不渲染、遮罩不拦点击）



## [0.6.1] - 2026-11-22



### Added（一期 Sprint 2 · L4 服务层第二件：NovaDialog）



- **NovaDialog 命令式对话框**（对标 Dialog 插件，npm 2.35.5 `dist/api/Dialog.json` 逐项核实 **27 项**）：

  - `show(opts)` → 链式句柄 `NovaDialogHandle`：`hide()` / `update()` / `ok()` / `cancel()` / `valid`

  - 三个信号：`accepted` / `rejected` / `dismissed(reason)`（reason 五值 ok/cancel/backdrop/escape/api）

  - 五向定位 standard/top/right/bottom/left；非法值直接拒绝

  - 关闭策略三档：`persistent` / `noEscDismiss` / `noBackdropDismiss`

  - 形态：`seamless` / `maximized` / `fullWidth` / `fullHeight` / 进度态

  - 按钮三态归一（true/false/string/对象）+ `stackButtons`

  - `contentDelegate` 替代基线 `html`；`setDefaults()` 深合并；`count()`/`hideAll()` 内省

- 画廊新增"NovaDialog 对话框"页：基础/危险/仅确定、persistent/seamless/全宽/最大化、

  五向定位、进度态 + 句柄 update 收尾、自定义内容（TextField）

- 冒烟测试 63 → **71 项全绿**（新增 8 项：ok/cancel 原因、persistent 双锁、noBackdrop/noEsc 分离、

  setDefaults+update、五向定位、seamless/progress/dark、链式回调、hideAll）



### Notes



- **归属纪律再确认**：`dismissed(reason)` 在 Dialog/BottomSheet 是基线 2.28 真 parity；

  在 Notify 是 Nova 增强——两处已分栏标注，防止再混

- 基线 DOM 专属项（class/style/html/noRouteDismiss）⛔ 留痕不移植；prompt/options/component 标 🚧 待二期



## [0.6.0] - 2026-11-22



### Added（一期 Sprint 2 · L4 服务层第一件：NovaNotify + NovaOverlayHost —— 七层 L4 从 0% 到 6%）



- **NovaOverlayHost**（全局弹层宿主单例）：动态 Item 挂载窗口顶层 + 层叠分配；

  自动跟随 `NovaScreen.source` 定位窗口（Window.contentItem / Item.window 双路解析），

  Dialog/Loading 直接复用，不再各自造宿主

- **NovaTheme 层叠令牌族入册**：`zFab 990 / zSide 1000 / zMarginals 2000 / zFixedDrawer 3000 /

  zFullscreen 6000 / zMenu 6000 / zTop 7000 / zTooltip 9000 / zNotify 9500 / zMax 9998`

  （对标 Quasar `$z-*` 数值 1:1，宪法第 5 章补充条款：弹层 z 值禁止魔法数值）

- **NovaNotify**（L4，对标 Notify 插件）：29 项配置逐项对账（npm quasar@2.35.5 包内源码 +

  dist/api/Notify.json 核实）；9 位定位（top 系头插 / bottom 系尾插 / 侧向中线插入）；

  分组徽标（组键 message|caption|multiLine|label*icon…|position 逐条复刻）；动作按钮

  （NovaNotifyAction：triggered 信号 + handler 回调双通道）；超时进度条（时长 = timeout+1000

  与消失时刻对齐）；句柄 `NovaNotifyHandle`（dismiss / update / valid）

- **Nova 增强（PARITY 增强栏）**：`dismissed(reason)` 6 值 timeout/user/action/api/replaced/overflow；

  `maxVisible`（默认 5，同屏上限）；`countAt()/dismissAll()` 队列内省；`triggerAction(i)` 程序化触发

- **NovaNotifyAction / NovaNotifyHandle** 公开导出；`NovaNotificationItem` 内部导出（internal）

- 画廊新增"**NovaNotify 通知**"页（类型预设 / 9 位定位 / 动作与关闭原因 / 分组徽标 / 句柄

  ongoing 进度更新，全程真实组件可交互）；Demo 页新增通知卡片区

- 冒烟测试 46 → **63 项**（解析用例 + 行为级断言：分组徽标/组键含 actions/自定义组替换/

  更新语义拒绝与放行/动作点击顺序/closeBtn user/overflow 淘汰/timeout 到期/非法输入回落/Dark 实例化）



### Changed



- **方法论入册执行首例**：API 对账以 npm 包源码与 dist API JSON 为准（0.5.1 新颁纪律）——

  本轮实机核对发现 npm 当日最新 2.35.6 的 Notify 与 2.35.5 逐字节相同，基线无需返工

- 库存契约文档（资料库）同步落定：D1/D2/D6 采纳、D3 红线确认、D4 内置最小转圈、D5 不暴露 ignoreDefaults



### Fixed



- 0.4.2 审计归属二次澄清落地：PARITY 增补 NovaNotify 审计节，"关闭原因上报"在 Notify 上

  明确标为 Nova 增强（基线 `onDismiss()` 无参数），杜绝后续误打勾



## [0.5.1] - 2026-11-22



### Changed（NovaNotify 契约裁定落盘 —— 新会话 npm 源码级核对成果固化）



- **D1 采纳**：NovaNotify 做 Nova 增强 `dismissed(reason)`（5 值

  timeout/user/action/api/replaced），PARITY 标"增强"栏，**不入已对齐栏**

- **D2 采纳**：`html` 不移植（QML 无 DOM 且基线该选项自带 XSS 面），改 `contentDelegate`

- **D3 确认**：基线 `onDismiss` 撞 on\* 红线，改为信号 `dismissed`，无商量余地

- **D6 采纳**：`NovaOverlayHost` 宿主抽件**提前至 Sprint 2**（overlay 层叠令牌 + 位置栈

  9 位插入先跑通，避免 Sprint 3 Dialog 位置栈返工）

- 归属修正：`关闭原因上报` 仅属 Dialog/BottomSheet（2.28）；**Notify 无关闭原因**

  （npm 2.35.5 源码核实 `onDismiss()` 无参数），0.4.2 审计表补澄清注

- 基线快照：npm 当日最新 2.35.6，其 Notify 与 2.35.5 逐字节相同，无需返工

- 修正 MASTER_PLAN 笔误："NovaDialog 服务式 v0.6.0 已交付" → "服务式 API 于 Sprint 2 交付"

- 方法论入册：**API 对账以 npm 包源码/dist API JSON 为准，不按文档页凭记忆写**

  （文档页漏 `ignoreDefaults` 即为例证）



## [0.5.0] - 2026-11-22



### Added（一期 Sprint 1 · L1 布局系统 —— 生态七层 L1 从 0% 到 100%）



- **布局五件套**（L1，对标 QLayout 系列）：

  `NovaLayout`（四象限骨架，子项按类型自动归位，push/overlay 双模式 + 断点自动收起）、

  `NovaHeader`（顶栏，tint + 默认槽）、`NovaFooter`（底栏）、

  `NovaDrawer`（left/right、mini 悬停展开、overlay、breakpoint、bordered、宽度动画）、

  `NovaPage`（页面容器 + padding）

- **栅格三件套**（L5/L1，对标 Quasar Flex 栅格）：

  `NovaRow`（12 栅格水平排布、wrap 换行、justify/align 对齐）、

  `NovaCol`（cols 1~12、offset 推挤、gutter）、

  `NovaVisible`（above/below/only 断点显隐，对标 gt-*/lt-*/*-only 工具类）

- 画廊新增"**NovaLayout 布局**"页：6 种经典布局迷你示例（后台/看板/表单/详情/登录/空态），全部真实组件可交互

- 冒烟测试 32 → **46 项**（新增四象限归位/push 让位/断点自动收起/栅格数学/NovaVisible 语义等行为级断言）



### Changed



- `NovaLayout.pageArea` 只读暴露页面区引用；`drawerOpen` / `openDrawer()` / `closeDrawer()` / `toggleDrawer()` 抽屉控制 API

- PARITY 新增布局五件套 + 栅格三件套审计节（基线 2.35.5）；reveal/elevated/断点响应式 cols 等 🚧 项如实标注 M2



### Notes



- 断点收起策略由宿主 NovaLayout 执行（NovaDrawer 创建期 parent 宽度是瞬态值，不可自判）——已沉淀为坑位经验

- 距宪法 24 条封版验收：L1 布局层达成 100%，L5 可见性/栅格从 0% 起步覆盖



## [0.4.2] - 2026-11-22



### Fixed（基线漂移纠正 —— 用户截屏立功）



- **对标基线 2.26.0 → 2.35.5**：经官方 GitHub releases 复核（v2.35.5 发布于 2026-11-17），

  原 0.4.0"核实"的 2.26.0 为过期结果；宪法第 0 章新增**基线复核条款**：

  每期开工第一天必须先核对官方最新 release

- `ECOSYSTEM_PARITY.md` 新增 §0.5 基线漂移审计（2.26→2.35 增量对照表）：

  Quasar 无新增组件（对账 76 项不变），生态层 6 类增量全部落入 MASTER_PLAN



### Changed（增量审计落入各期 DoD）



- 一期 Sprint 1：NovaScreen 补 `orientation`（对标 2.35 Screen API）

- 一期 Sprint 3：NovaIntersection 采用**单例 observer 池**（对标 2.30 useIntersection 复用架构）

- 二期：NovaSelect 补 hover 契约 / no-option-label / dialog 关闭按钮（对标 2.26~2.28）

- 四期：NovaFab 补 stagger 级联 + hover 打开；NovaPullToRefresh 补 side 四边拉动；

  NovaDialog/NovaBottomSheet 补**关闭原因上报**（cancel/backdrop/escape/programmatic，对标 2.28）

- 五期：**新增 L6 项"Nova MCP server + AI-ready 离线文档"**（对标 2.33 @quasar/mcp 全新品类，

  AI agent 精确查询版本化 API，杜绝幻觉）；供应链门禁补外部输入消毒（对标 2.32~2.35 安全硬化）



## [0.4.1] - 2026-11-21



### Added（全生态开发总规划 —— 六期战略图）



- **`docs/MASTER_PLAN.md`**：全生态开发总规划，覆盖 Quasar 2.26.0 全生态（组件 76 项 /

  指令 11 项 / 插件 15 项 / 图标 8 套 / 工具 / 工程化），分 **六期** 稳步推进：

  一期生态骨架（0.5.0~0.8.0）→ 二期表单与选择（0.9.0~0.10.0）→ 三期数据与媒体

  （0.11.0~0.12.0）→ 四期导航弹层反馈（0.13.0~0.14.0）→ 五期长尾+非功能（0.15.0~0.16.0）

  → 六期封版 `1.0.0-flagship`；总周期约 28 周（单人节奏含缓冲）

- 每期含：生态层归属、逐组件关键能力表、**冒烟测试验收标准**、测试数量轨迹

  （32 → 240+，封版覆盖率 ≥85%）

- **冒烟测试纪律制度化**（规划第 7 节）：七条统一模板，每个 Sprint 交付时逐条执行

- **全量对账表**（规划第 8 节）：Quasar 全生态 → Nova 命名 → 归属期，覆盖率对账

  组件 76/76、指令 11/11、插件 15/15（含 ⛔ 不适用留痕：AddressbarColor/Cookies/v-mutation）

- 风险对策表：NovaDate 自研日历、NovaTable 复杂度拆两次交付、单人节奏波动等



### Changed



- ROADMAP 增加指向 MASTER_PLAN 的入口说明（总规划为准，路线图保留 P0/P1/P2 分级视角）



## [0.4.0] - 2026-11-21



### Added（生态完整性 —— 封版前最后一块拼图）



- **`docs/ECOSYSTEM_PARITY.md` 生态对标白皮书**：以七层模型（L0 设计语言 / L1 布局 /

  L2 组件 / L3 指令 / L4 插件·服务 / L5 工具层 / L6 工程化）审计 Quasar 2.26.0 全生态，

  给出各层成熟度评分（当前 60%/0%/10%/11%/0%/0%/70%）、逐层差距表、

  **12 项 P0 空白清单**（含验收标准）、非功能门禁、重排后的里程碑、**24 条封版验收清单**

- 宪法新颁**第 10 章 生态完整性（七层模型）**：交付物必须标注所属层；

  优先级纪律"骨架 > 服务 > 行为 > 组件"；禁止"组件堆满、生态空心"

- ROADMAP 按生态层重排交付顺序（L1 → L4 → L3 → L0/L5 → L2 → L6）



### Changed



- M1 范围重定义：从"组件攻坚"改为"生态骨架"四个 Sprint

  （布局五件套 → 服务六件套 → 行为四件套 → 图标/工具/动效）



### Notes



- 核心判断：Quasar 的"生态味"主要来自 **L1 布局、L3 指令、L4 插件、L5 工具类**（当前合计 0%），

  而非组件数量；补齐这四层才叫"用起来像 Quasar"，否则只是"长得像"



## [0.3.4] - 2026-11-21



### Changed（接续方式精简为单文件）



- `PROMPT.md` 改为**自包含**：交接快照全文内联，新会话只需粘贴这一个文件，

  不再要求预先翻 `SESSION_HANDOFF / CONSTITUTION / PARITY / CHANGELOG`

- 宪法/PARITY/CHANGELOG/ROADMAP 改为"**按需深读**"表格（涉及对应主题时再打开）

- `gen_prompt.py` 升级：快照正文自动内联（H2→H3 嵌套、剥离引用块），

  输出**内容指纹**（SHA256 前 12 位）；`--check` 由"版本号比对"升级为"指纹比对"

- 宪法第 9 章新增第 4 条：SESSION_HANDOFF 为唯一事实源，PROMPT.md 为其单文件投影

- SESSION_HANDOFF 陈旧状态修正（0.3.1 → 0.3.4）并清理重复条目



## [0.3.3] - 2026-11-21



### Fixed（交付包完整性加固）



- 发布 ZIP 补齐 `PROMPT.md`（此前漏打，接续提示词不在包内）

- 发布 ZIP 默认纳入完整 `.git` 历史（此前遗漏，异地灾备承诺未兑现）

- 新增 `BUILD_INFO.txt` 构建清单（版本/构建时间/git HEAD/文件总数/校验方式）

- 新增旁路 `*.sha256` 校验文件：下载后可核对指纹，杜绝传输截断导致的“包变小”误判

- 新增 `--bundle`：ZIP 内附加 `icons/` 离线图标全量包（约 30MB，完全离线部署）

- 新增 `--no-git`：按需剔除 git 历史以减小体积



## [0.3.2] - 2026-11-21



### Added（跨会话永续开发闭环）



- `docs/templates/SESSION_HANDOFF_TEMPLATE.md`：交接快照通用模板（{{占位符}} + 使用说明）

- `docs/templates/PROMPT_TEMPLATE.md`：会话接续提示词模板（上下文恢复 → 汇报 → 硬约束）

- `scripts/gen_prompt.py`：**根据交接快照实时更新提示词** —— 提取快照版本/日期/git HEAD，

  从模板生成项目根目录 `PROMPT.md`；`--check` 模式校验同步性（可入 CI 门禁）

- 宪法第 9 章交付纪律升级：每次交付 = 升版 → CHANGELOG → 宪法记录 → SESSION_HANDOFF →

  **gen_prompt 刷新 PROMPT** → 一键 ZIP



## [0.3.1] - 2026-11-21



### Added（基础夯实轮 —— 磨刀不误砍柴工）



- 测试护栏补齐：Dark 插件 API 测试（`isDark` / `setDark` / `toggleDark` 翻转 / `dark` 品牌色令牌）、

  demo 完整加载测试（此前仅画廊有护栏）；合计 32 项，全绿

- GitHub 基建：Issue 模板（Bug/Feat，要求附 Quasar 对标 API 与明暗主题复现说明）、

  PR 模板（宪法第 8/9 章交付检查清单）、dependabot 依赖巡检（actions + pip 周检）

- 文档测试计数全量同步（25 → 32）

- **防失忆保险**：`docs/SESSION_HANDOFF.md` 项目交接快照（新会话 1 分钟恢复全部上下文）；

  git 仓库初始化 + 全量首提交（工程记忆落盘，不依赖任何会话）



## [0.3.0] - 2026-11-21



### Changed ⚠ Breaking（0.x 期重构，趁早降本）



- **命名冲突重构**（宪法迭代 0.3.0）：明暗模式 `NovaTheme.dark` → **`NovaTheme.isDark`**

  （1:1 对标 `$q.dark.isActive`），品牌色 **`darkColor` → `dark`**（1:1 对标 Quasar `$dark`），

  并新增 `setDark(value)`（对标 `$q.dark.set()`）；`toggleDark()` 不变（对标 `$q.dark.toggle()`）

- 迁移：`NovaTheme.dark = true` → `NovaTheme.setDark(true)`；读取用 `NovaTheme.isDark`



### Added



- **全量对标审计机制（宪法 3.5 条）**：`docs/PARITY.md` —— 已交付组件逐属性/事件/槽/model

  对照 Quasar 2.26.0 列明 ✅/🚧/⛔/❌ 状态与目标里程碑；v-model → QML 可写属性+变更信号映射约定；

  封版前 ✅ 占比门禁（P0 ≥90%、全库 ≥85%）

- 新增测试：`isDark` / `setDark` / `dark` 品牌色（合计 30 项，全绿）



## [0.2.1] - 2026-11-21



### Added



- **《架构宪法》`docs/CONSTITUTION.md`**：九章最高工程准则（工程结构 / 头注释 / Quasar 化 /

  槽机制 / 设计令牌 / 断点 / 图标 / 质量门禁 / 版本纪律）+ 迭代记录表，每次交付随版本更新

- **槽机制入宪（宪法第 4 章）**：Quasar 默认槽 → QML `default property alias`、

  命名槽 → 具名 alias / 组合子组件、作用域槽 → `property Component delegate`

- `NovaTheme.darkColor`（`#1D1D1D`）：补齐 Quasar 8 大品牌变量最后一项（本库 `dark` 已被明暗模式布尔占用，故映射命名 `darkColor`）



### Changed



- ⚠ 对标基线核实并锁定 **Quasar 2.26.0**（此前记录的 2.2x 版本号已过时，随宪法迭代复核）

- **5 个组件重构补齐默认槽**（Quasar 对应组件均有默认槽）：`NovaBtn` / `NovaChip` /

  `NovaAvatar` / `NovaIcon` / `NovaBadge` 新增 `default property alias`，

  默认子项挂载到覆盖层宿主，NovaBadge 角标吸附行为不受影响

- 新增 5 项槽机制冒烟测试（合计 30 项，全绿）



## [0.2.0] - 2026-11-21



### Changed ⚠ Breaking



- **包结构规范化（src 布局终版）**：Python 包 `nova` → `pyside_nova`，

  QML 模块 URI `nova.services/controls/behaviors` → `Nova.Services/Controls/Behaviors`

  - `from nova import init_nova` → `from pyside_nova import init_nova`

  - `import nova.controls` → `import Nova.Controls`

- 工程约定落盘：所有 `.py` / `.qml` 文件以两行头注释开头——

  第 1 行从 `src/` 开始的完整文件子路径（`src/pyside_nova/…`），第 2 行组件/文件说明（直接沉淀为 API 文档素材）

- ⚠ 已知坑（沉淀为规范）：`qmldir` 文件仅支持 `#` 注释，`//` 会破坏模块解析



### Added



- **一键打包部署升级**：`scripts/local_deploy.py --zip` 生成发布 ZIP 包

  （`dist/pyside-nova-<版本>-release.zip`：完整源码树 + 构建 wheel，zip 内根目录 `pyside-nova/`）



- **组件画廊（Gallery）**：`examples/gallery/` —— 侧边导航 + 8 个页面，

  全部 12 个组件实机展示（按钮形态/尺寸/状态、卡片三件套、标签、头像、徽标波纹、

  图标双通道、主题令牌色板、断点实时监控），顶部一键明暗切换

- **完整旗舰版文档集**：README.md（英文）/ README_zh.md（中文）/

  CHANGELOG / CONTRIBUTING / SECURITY / CODE_OF_CONDUCT /

  docs/ARCHITECTURE.md / docs/DESIGN_TOKENS.md / docs/COMPONENTS.md / docs/ROADMAP.md

- 新增测试：组件画廊完整加载测试（合计 25 项，全绿）



## [0.1.0] - 2026-11-21



### Added — M0 基建 · 第一批组件（12 个）



- `NovaTheme`：设计令牌单例（品牌色/语义色/表面色/几何/字阶/阴影），明暗双主题，运行时品牌换肤

- `NovaBtn`：按钮（filled/outlined/flat、水波纹、loading、disable、键盘触发）

- `NovaCard` / `NovaCardSection` / `NovaCardActions`：卡片系列（MultiEffect 阴影）

- `NovaChip`：标签（filled/outlined/tinted、可选中、可移除）

- `NovaAvatar`：头像（自动配色/emoji/图片）

- `NovaBadge`：徽标（子项挂载，红点/数值/浮动）

- `NovaSpace` / `NovaSeparator`：布局原语

- `NovaIcon`：图标组件（对标 QIcon）——`icon="mdi:home"` 式 API，云端 CDN + 本地图标包双通道自动回落，封装 QML Image + MultiEffect 单色化着色；`NovaBtn.icon` 自动识别图标引用

- `NovaScreen`：屏幕断点单例（对标 Quasar Screen 插件）——xs/sm/md/lg/xl（600/1024/1440/1920），is/lt/gt 语义 1:1 对标，阈值可定制

- `NovaRipple`：水波纹行为（子项挂载）

- Python 接入层 `init_nova(engine)`；wheel 内完整打包 QML 模块

- 设计约定：组件基调色属性命名 `tint`（QML 中 `color` 与基类属性冲突）；`NovaBadge.attach`/`NovaRipple.attach` 语法规划于 M1 通过 PySide6 `QML_ATTACHED` 实现

- 可运行演示 `examples/demo`；QML 冒烟测试；CI（Windows+Linux 矩阵）与 PyPI 可信发布流水线

- 一键本地部署：`scripts/fetch_icons.py`（下载 MDI/Material 图标包离线可用）+ `scripts/local_deploy.py`（build→install→test）



### Verified（Qt 6.12.0 关键坑位沉淀）



1. `on*` 前缀属性命名与 QML 信号处理器命名规则冲突（如 `onPrimary`），会令整个模块加载失败

   → 主题文本属性命名 `textOnPrimary` / `textColor` / `textMuted`

2. 组件声明 `property color color` 与 Rectangle 基类 `color` 冲突导致重复赋值

   → 基调色统一命名 `tint`

3. 纯 QML（6.12）不支持自定义 attached property（`Xxx.attach` 语法）

   → M1 经 PySide6 `QML_ATTACHED` 注册 Python 类型补齐，当前以子项挂载保持属性名一致

4. 单例属性不能在对象体内声明式绑定（会被解析为 attached property）

   → `NovaScreen.source = window` 须在 `Component.onCompleted` 中赋值



## 15:xx · T59 封版 + 治理基线重锚 + 全链 6→7 + 画廊 A 档 + 书稿第 7~12 章（CSA「接受你的建议，后面一气呵成」· 本轮一气呵成完现）



- **授权与顺序**：CSA 明示接受建议、一气呵成。按依赖微调为**先 T59 封版重签、再重锚治理基线**——反序会把基线锚在旧指纹上、封版后须二次重锚（白做一遍）。

- **T59 封版（NovaSmart 卓越智慧工厂 · 认知底座舞台壳）**：

  - 全库口径扫描 → 双 README（EN/ZH）「industrial HMI」描述改为认知底座（含 T59 同版封版重签注记）、`knowledge-base/壳组件创建与孵化接入SOP-v1.0.0.md` 旧定位句校准、`catalog.py` P12 行业枚举移除（**P11 Kiosk 的三角色/联锁/断连是它自己的契约，零改动**）、`stages.py:2419` 属 P10 `aireport` 样板不动。

  - **J 组机检**：`nova-forge/tests/test_shell_incubation.py` 新增 6 项「零具体 HMI 语义」判红；用**精确判据**（只扫剥掉 `//` 注释后的本体代码，因文件头本就是否定式声明）+ 正向锁。15 → **21 passed / 52 subtests**。

  - **生成器链重跑**：`gen_api_freeze.py` → `gen_component_list.py` → `gen_apidocs.py`；**新指纹 `d7a35b44aabff803`**（`1.16.0`/157 同版未发布封版重签、不跳版本；旧 `c08fac3babdcf539` 转史料零回改）。`docs/components/NovaSmart.md` 与 `docs/ai/api/NovaSmart.json` 自动翻转为「愿景区 + 全局视界带 + 能力域导航 + 主舞台 + 证据带 + 基座带 + 人在回路闸门」；双 README 指纹同步。

- **治理基线重锚（CSA 明示授权）**：`parity/governance_rules.json` 的 `frozen_anchors` 由 `1.14.0/155/35c0bf7d49e5929a` 重锚到 `1.16.0/157/d7a35b44aabff803`；`ratchet_policy.baseline_body` 切到**新建** `parity/archive/governance-baseline-t59.json`（旧归档一律零回改）；写 `calibration_note = T59-sealed-recalibration`（`authorized_by` / `supersedes` / `reason` / `items` / `not_relaxed`），旧 T49-F1 注记移入 `calibration_note_history` 保留为史料。`gen_governance_baseline.py --apply` → `--check` 五重 PASS；棘轮 **77/80 → 80/80**；`test_t45_members` / `test_t46_belonging` / `test_governance_baseline` **28 passed**。**边界：未改 monotone 方向、未删指标、未放宽容差**——是重锚让账实一致，不是擦红线凑绿。

- **全链书数 6→7（T52 同规格）**：`scripts/wordcount.py`（TARGETS / `--target` choices / 七书文案 + 保守下界 30,000）→ `reports/wordcount.json --write`（**七书合计 1,188,548**）· `bridge.py`（BOOK_META / COVER_SOURCES / COVER_PROGRAMMATIC / 两处硬编码元组 / 文案）· `resources_rc.qrc` 登记 + `pyside6-rcc` 重编译（7/7 可读）· `CommandPage.qml` **补第 7 个 `NovaCarouselSlide`** + 选书说明 · `verify_studio.py` 全链断言 6→7（qrc / carousel count / covers / src / origin / asset / 卷首目录 / 全尺寸封皮映射）· `README_zh.md` 门禁注释。

  - **单一权威源收口**：书内 `tools/make_cover.py` 改为只产 1536×2048 全尺寸母版；480×640 qrc 缩略统一由 `src/nova_book/studio/make_covers.py` 派生（七本同规格）。消除双源产出同一文件导致的字节不一致（187,218 B vs 188,489 B）；ch01 / 全书纲领 / README 表述同步。

  - 补漏：`nova-forge/src/nova_forge/cli.py:174` 的 `-k` 帮助原仅列 10 类 → 补齐 12 类（含 `kiosk` / `smart`），`-k kiosk --dry-run` 实证通过。

- **画廊 A 档（真机落地）**：新建 `books/book20261201_01/tools/gen_gallery.py`，`QQuickView` + offscreen + `QQuickWindow.grabWindow()` 出 **5 组件 × 明暗 2 态 = 10 张 640×360 PNG**（`nova-book/images/gallery/`）。**两次真实失败全记录**：① 模板多一个 `}` → QML Syntax error；② 4 处臆造属性名（`outline` / `label` / `caption` / `checked` 只读）→ 真机报错，改从 `api/nova-api-1.16.0.json` 读真实 props 并换 `NovaToggle` → `NovaLinearProgress`。`build.py` 新增 `_for_anthology()` 路径改写（单篇 `../../../images/` ↔ 合订本 `../images/`），修掉合订本裂图。

- **书稿第 7~12 章（六卷十二章全完）**：ch07 21→23 组合根 / ch08 prescript 孵化器 / ch09 组件 Usage 画廊 / ch10 从截图到可跑 / ch11 门禁坑位与诚实边界 / ch12 三十分钟上手。**章节合计 29,146 汉字 · 合订本 35,020 汉字**；`--target all` 七书达标 **PASS / EXIT=0**。

- **门禁实跑（如实）**：`check_all.py --tier static` **3/3 PASS · EXIT=0** · 棘轮 **80/80** · `build.py --check` 幂等 **14/14** · `wordcount.py --check` 零漂移 / `--target all` EXIT=0 · **PASS 工作室自检全绿 · Qt 坏消息 0** · `nova-forge` prescript + shell **36 passed / 81 subtests** · ruff **本轮新增/改动文件全净**（`wordcount.py` 的 `UP009` 为存量，`coding` 行零改动，挂账不修）。

- **分片复验（如实，禁虚报）**：26 文件 **18 PASS / 6 FAIL / 2 CRASH**，工具自报**退出码 1**。重锚消掉 3 个新增 FAIL（t45/t46/governance）；6 个 FAIL 全为**存量硬编码历史锚**（`test_api_freeze` 锚 `1.11.0`，把 `NovaSplitter`/`NovaSmart` 都报成新增，CSA 已拍板不改凑绿）；2 CRASH 为坑位 49 硬边界。`test_t49_new_components` 本轮由 PASS → FAIL 属**二次分片 300s 超时**、非代码回归。外层 `echo "REAL_EXIT=$?"` 的 0 是 `tail` 的退出码、不是全绿。

- **边界**：零 commit / push / tag / PyPI / 站点；发布归 CSA。冻结面现行 `1.16.0` / 157 / **`d7a35b44aabff803`**。



## 16:xx · T61 存量硬锚清理专项 + 画廊 B 档（CSA「你完成 1、2；我发布 3」· 完现）



- **授权边界**：①② 由小诺完成、③ 发布归 CSA；小诺零 commit/push/tag/PyPI，改动全在工作树（CSA 发布时须纳入）。

- **① 5 个存量 FAIL 清零**（分片 18 PASS/6 FAIL/2 CRASH → **23 PASS/1 FAIL/2 CRASH**，工具自报退出码仍 1）：新增 `tests/nova_anchor.py` 为测试锚点唯一派生源（版本号/清单名/类型数/指纹/qmldir 导出数从事实源派生、判据强度不降）；`test_api_freeze`/`test_nova_table`/`test_parity_breadth`/`test_parity_matrix` 不再写死 `1.11.0`/`147`/`9966483…`/`1932`/`862`/`53`，改为清单⇄qmldir⇄治理锚三方一致 + 批次⇄汇总守恒 + 视图由生成物重渲染。

- **`test_i18n` 不是锚点陈旧，是真 bug**：`NovaBreadcrumbs.qml` RTL 游标误从块左缘起算（400 宽容器里三条落在 -25/-173/-306），改从块右缘起算后 328/180/47，41 passed，登记 **坑位 87**；私有 `_layout` 实现改动 → 指纹 `d7a35b44aabff803` 零漂移。

- `parity/scope.json` 12 条 P0 证据按磁盘事实重算派生字段（人工审计字段零改动、未重新人工审计，新增 `disk_evidence_recalibrated_at` 注记）；`docs/PARITY_MATRIX.md` 由 `render_view(matrix, scope)` 重渲染修 `view_body=DRIFT`；`parity/matrix.json` **零回改**——其冻结面仍停在 `1.14.0`，前移须 CSA 明示 + calibration + `--force-resign`（生成器守卫拒绝擅自覆写）。

- 余 1 FAIL = `test_t49_new_components.py` 二次分片 300s 超时/存量断言；2 CRASH = `test_a11y`/`test_smoke` 坑位 49 硬边界；**不称全绿**。

- **② 画廊 B 档**：新建 `nova-book/books/book20261201_01/tools/gen_gallery_full.py`，四条机检规则（只取 kind=component、17 单例跳过；PREFERRED 白名单+字母序≤3 props；按声明类型给值、真机报错精确剔除肇事属性后重试；标题带以下墨量<0.2% 判空不入廊）。产物 `nova-book/images/gallery/b/` **130 类型 × 明暗 2 态 = 260 张 640×360 真机图** + `index.json` + `gallery_b_plan.json`；未入廊 10（6 空白子项 + 4 Handle 不可独立实例化）、剔属性 3 个，**130 不冒充 157**；拆 18 独立子进程避坑位 49、零崩溃片，`--check` PASS（齐备 + 无残留）。ch09 9.7 改写「B 档：把规则写进生成器」，书稿重建 14/14 幂等。

- **门禁**：静态 3/3 PASS·EXIT=0 · 棘轮 80/80 · `check_parity_ops` PASS · `gen_parity_matrix --check` PASS · `build.py --check` 14/14 · `wordcount --check` 零漂移 / `--target all` PASS · 工作室自检 PASS（Qt 坏消息 0）· 新增/改动 py ruff 全净。

- **字数新锚**：第七部 source_total **35,267** / 合订本 **35,532**；七书合计 **1,201,838**（旧 `1,188,548` 转史料不回改）。

- **待明示**：矩阵冻结面前移到 1.16.0 · P0 证据计数已机器重算但未重新人工审计（建议复核 8 条）· 画廊 C 档 · 发布归 CSA。

