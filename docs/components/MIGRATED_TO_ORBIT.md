# 已迁往 pyside-orbit 的 14 个类型（nova 1.19.0 起不再提供）

> **状态：已退场（T69 / pyside-nova 1.19.0）。** 本页是**迁移索引**，不是 API 文档——
> 实现在 `pyside-orbit`，模块 URI `Nova.Orbit`。逐成员契约见
> `pyside-orbit/api/orbit-api-0.3.0.json`。
> 本页由人工维护（不在 `gen_apidocs.py` 的生成集合内，故不会被孤儿清理删除）。

## 为什么退场

2026-12-09 起 13 个提升组合壳 + 提升控件 `NovaDataGrid` 的**唯一物理实现**在 pyside-orbit。
nova 侧曾以 `@orbit-forward` 薄转发壳维持同名导出（`import Nova.Orbit 1.0 as Orbit` +
`Orbit.<T> { }`，每个 9~25 行），让 1.18.0 及更早的老 `import` 继续可用。

1.19.0 把这批转发壳**整体删除**：nova 里再没有同名类型，`Nova.Composite.LayoutShell`
现为 **10 布局原语 + 2 应用扩展 = 12 项**，`Nova.Controls` 为 116 项，全库 161 类型。

**能力零损失**：14 个类型的每个成员仍在 orbit 冻结面（`NovaDataGrid` 61 props / 17 signals /
15 methods），逐成员可比对，不是「删了再重写」。

## 老代码怎么改

```qml
// 1.18.0 及更早（1.19.0 起失效：Name is not a type）
import Nova.Composite.LayoutShell 1.0
NovaDesktop { }

// 1.19.0 起
import Nova.Orbit 1.0
NovaDesktop { }        // 类型名不变，只换模块 URI
```

导入路径由 `pyside_orbit.init_orbit(engine)` 注册（内部会自动 `init_nova()`，底层控件与
`qrc:/icons/app-*` 照旧）。Python 侧：

```python
# NovaDataGrid 的 Python 数据层同样随迁
from pyside_orbit.datagrid import (          # 原 pyside_nova.datagrid（转发包已删）
    NovaDataGridColumn, NovaDataGridModel,
    NovaDataGridFilterProxy, NovaDataGridPagination, NovaDataGridPagedProxy,
)
```

## 14 个类型对照

| # | 1.18.0 旧全名（已失效） | 1.19.0 起新全名 | 备注 |
|---|---|---|---|
| 1 | `Nova.Composite.LayoutShell.NovaSetupWizard` | `Nova.Orbit.NovaSetupWizard` | 安装向导壳 |
| 2 | `Nova.Composite.LayoutShell.NovaDesktop` | `Nova.Orbit.NovaDesktop` | 桌面组合根（五槽） |
| 3 | `Nova.Composite.LayoutShell.NovaMobile` | `Nova.Orbit.NovaMobile` | 移动端壳 |
| 4 | `Nova.Composite.LayoutShell.NovaFlexLayout` | `Nova.Orbit.NovaFlexLayout` | 弹性布局 |
| 5 | `Nova.Composite.LayoutShell.NovaChat` | `Nova.Orbit.NovaChat` | 会话壳 |
| 6 | `Nova.Composite.LayoutShell.NovaAgent` | `Nova.Orbit.NovaAgent` | 智能体壳 |
| 7 | `Nova.Composite.LayoutShell.NovaDE` | `Nova.Orbit.NovaDE` | 数据探索壳 |
| 8 | `Nova.Composite.LayoutShell.NovaCopilot` | `Nova.Orbit.NovaCopilot` | 副驾壳 |
| 9 | `Nova.Composite.LayoutShell.NovaAIReport` | `Nova.Orbit.NovaAIReport` | AI 报告壳 |
| 10 | `Nova.Composite.LayoutShell.NovaOrbit` | `Nova.Orbit.NovaOrbit` | 轨道呈现层 |
| 11 | `Nova.Composite.LayoutShell.NovaIncubator` | `Nova.Orbit.NovaIncubator` | 应用孵化器工作台 |
| 12 | `Nova.Composite.LayoutShell.NovaKiosk` | `Nova.Orbit.NovaKiosk` | 自助终端壳 |
| 13 | `Nova.Composite.LayoutShell.NovaSmart` | `Nova.Orbit.NovaSmart` | 智慧屏壳 |
| 14 | `Nova.Controls.NovaDataGrid` | `Nova.Orbit.NovaDataGrid` | 真虚拟化表格（61 props / 17 signals / 15 methods）；Python 模型层 `pyside_orbit.datagrid` |

内部耦合提示：`NovaDE` → `NovaAgent`、`NovaCopilot` → `NovaAgent` + `NovaDE`、
`NovaOrbit` → `NovaChat`，三组不可拆，迁移时整组走。

## 相关

- [迁移手册（orbit 侧）](https://github.com/eagleye-china/pyside-orbit/blob/main/docs/MIGRATION_FROM_NOVA.md)
- [组合根容器总览（nova 现行 12 项）](index.md)
- [组件清单（161 项）](../COMPONENT_LIST.md)
- [API 冻结清单 1.19.0](../API_FREEZE.md)
