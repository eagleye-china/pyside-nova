# NovaDataGrid · 已迁往 pyside-orbit（1.19.0 起）

> **本页是迁移指引，不是现行 API 文档。**
> `NovaDataGrid` 自 **pyside-nova 1.19.0** 起不再由本库导出；唯一实现与文档在
> `pyside-orbit`（QML 模块 `Nova.Orbit`）。
>
> 沿革（史料）：1.5.0 作为 `Nova.Controls` 第 146 个公共类型落地 → T58（2026-12-09）
> QML 真身 + Python 数据层 + demo 整体迁 `pyside-orbit`，nova 侧留 25 行 `@orbit-forward`
> 薄壳与 `pyside_nova.datagrid` 转发 shim → T69（2026-12-09）按 CSA 明示删除薄壳与 shim，
> nova 冻结面 175 → 161。

## 一、改什么（三处 import）

| 用途 | 1.18.x 及更早 | 1.19.0 起 |
|---|---|---|
| QML | `import Nova.Controls 1.0` + `NovaDataGrid { }` | `import Nova.Orbit 1.0` + `NovaDataGrid { }`（或 `as Orbit` + `Orbit.NovaDataGrid`） |
| Python 数据层 | `from pyside_nova.datagrid import NovaDataGridModel` | `from pyside_orbit.datagrid import NovaDataGridModel` |
| 接入 | `init_nova(engine)` | `init_orbit(engine)`（内部自动 `init_nova`） |
| demo | `examples/controls/datagrid_demo/`（nova） | `pyside-orbit/examples/controls/datagrid_demo/` |

公共成员**零变化**：`61 props · 17 signals · 15 methods`（T68 缩进定层口径），
在 `pyside-orbit` 冻结面 `orbit-api-0.3.0.json`（`Nova.Orbit.NovaDataGrid`）里逐成员保留。

## 二、为什么不是「再留一个版本」

薄壳的唯一价值是保住 `import Nova.Controls` 下的旧类型名。1.19.0 已按 CSA 明示一次性退场，
再留壳会形成「nova 里跑 orbit 组件」的双重身份，与「退场不留残影」铁律冲突。
需要旧路径的长尾项目可继续锁定 `pyside-nova==1.18.x`（该线冻结面为 175 类型）。

## 三、相关

- 实现：`pyside-orbit` → `src/pyside_orbit/qml/Nova/Orbit/Controls/NovaDataGrid.qml`
- Python 数据层：`pyside_orbit.datagrid`（`NovaDataGridModel` / 过滤 / 分组 / 分页代理链）
- 迁移测试：本库 `tests/test_t69_orbit_retired.py` · `pyside-orbit/tests/test_datagrid_data_layer.py`
