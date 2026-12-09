# NovaAIReport · 已迁往 pyside-orbit（1.19.0 起）

> **本页是迁移指引，不是现行 API 文档。**
> `NovaAIReport`（智能报表工作台壳，1.5.0 第 21 个组合根）自 **pyside-nova 1.19.0**
> 起不再由本库导出；唯一实现在 `pyside-orbit` 的 `Nova.Orbit` 模块
> （`src/pyside_orbit/qml/Nova/Orbit/LayoutShell/NovaAIReport.qml`）。
>
> 沿革（史料）：1.5.0 additive 落地 → T55/T56（2026-12-09）实现迁 `pyside-orbit`，
> nova 侧留 `@orbit-forward` 薄壳 → T69（2026-12-09）删除薄壳，本页手写文档同步退场。

## 迁移对照

| 用途 | 1.18.x 及更早 | 1.19.0 起 |
|---|---|---|
| QML | `import Nova.Composite.LayoutShell 1.0` + `NovaAIReport { }` | `import Nova.Orbit 1.0` + `NovaAIReport { }` |
| 接入 | `init_nova(engine)` | `init_orbit(engine)`（内部自动 `init_nova`） |
| 数据管道 | `pyside_nova.datagrid`（转发 shim） | `pyside_orbit.datagrid` |

公共成员零变化（22 props / 3 signals / 3 methods），在 `pyside-orbit` 冻结面
`orbit-api-0.3.0.json` 的 `Nova.Orbit.NovaAIReport` 里逐成员保留。

## 相关

- 实现：`pyside-orbit` → `src/pyside_orbit/qml/Nova/Orbit/LayoutShell/NovaAIReport.qml`
- 演示：`pyside-orbit/examples/layout_shell/ai_report/`（`pipeline.py` 注入真实装配态）
- 迁移测试：本库 `tests/test_t69_orbit_retired.py`
