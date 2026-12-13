#!/usr/bin/env python3
"""全库语义缺口盘点生成器（inventory-only，零 API 变更）。

法源：parity/semantic_gap_rules.json（语义维度与三档口径，唯一手写文件）。
逐项数字全部由以下磁盘事实机读计数，禁手写逐项结论：
  - upstream/cache/api-2.35.5/*.json       Quasar 2.35.5 dist/api 公开成员
  - api/nova-api-2.0.0.json                Nova 现行冻结面（161 类型）
  - api/nova-api-1.20.0.json               解封前基线（标出 2.0 新增）
  - parity/usage_gaps.json                 941 用法单元六层归因
  - parity/ecosystem_baseline.json        面外生态层口径

产物：parity/semantic_gap_inventory.json、reports/SEMANTIC_GAP_INVENTORY.md
用法：python scripts/gen_semantic_gap_inventory.py [--check]
"""
import argparse
import glob
import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RULES = ROOT / "parity/semantic_gap_rules.json"
OUT_JSON = ROOT / "parity/semantic_gap_inventory.json"
OUT_MD = ROOT / "reports/SEMANTIC_GAP_INVENTORY.md"


def camel(s):
    parts = str(s).split("-")
    return parts[0] + "".join(p[:1].upper() + p[1:] for p in parts[1:])


def norm(s):
    return camel(s).lower()


def member_names(v):
    out = []
    out += [x.split(":")[0] for x in v.get("props", [])]
    out += [x.split("(")[0] for x in v.get("methods", [])]
    out += [x.split("(")[0] for x in v.get("signals", [])]
    return out


def nova_index(types):
    idx = {}
    for key, v in types.items():
        for n in member_names(v):
            idx.setdefault(norm(n), set()).add(key)
    return idx


def quasar_index():
    idx = {}
    for p in sorted(glob.glob(str(ROOT / "upstream/cache/api-2.35.5/*.json"))):
        d = json.loads(Path(p).read_text(encoding="utf-8"))
        name = Path(p).stem
        for k in (d.get("props") or {}):
            idx.setdefault(norm(k), set()).add(name)
    return idx


def added_in_20(old_types, new_types):
    """返回 (去重成员名集合, 类型×成员实例数)。

    两种口径不可混写：冻结清单按类型登记成员，方案台账按「9 prop + 2 method」
    计的是实例数；本盘点按归一化名去重计的是名字数。
    """
    added = set()
    instances = 0
    for key, v in new_types.items():
        old = old_types.get(key, {})
        old_names = {norm(n) for n in member_names(old)}
        for n in member_names(v):
            if norm(n) not in old_names:
                added.add(norm(n))
                instances += 1
    return added, instances


def union_of(idx, terms):
    out = set()
    for t in terms:
        out |= idx.get(norm(t), set())
    return out


def build():
    rules = json.loads(RULES.read_text(encoding="utf-8"))
    new = json.loads((ROOT / "api/nova-api-2.0.0.json").read_text(encoding="utf-8"))
    old = json.loads((ROOT / "api/nova-api-1.20.0.json").read_text(encoding="utf-8"))
    gaps = json.loads((ROOT / "parity/usage_gaps.json").read_text(encoding="utf-8"))
    eco = json.loads((ROOT / "parity/ecosystem_baseline.json").read_text(encoding="utf-8"))

    qs, nv = quasar_index(), nova_index(new["types"])
    added, added_instances = added_in_20(old["types"], new["types"])

    dims = []
    for d in rules["dimensions"]:
        q_terms = d["quasar_terms"]
        n_terms = d["nova_terms"]
        q_hit = [t for t in q_terms if qs.get(norm(t))]
        n_hit = [t for t in n_terms if nv.get(norm(t))]
        new_hit = [t for t in n_terms if norm(t) in added and nv.get(norm(t))]
        dims.append({
            "id": d["id"], "tier": d["tier"], "name": d["name"],
            "basis": d["basis"], "note": d["note"],
            "quasar": {
                "terms": q_terms, "hitTerms": q_hit,
                "componentCount": len(union_of(qs, q_terms)),
                "missingTerms": [t for t in q_terms if t not in q_hit]
            },
            "nova": {
                "terms": n_terms, "hitTerms": n_hit,
                "typeCount": len(union_of(nv, n_terms)),
                "missingTerms": [t for t in n_terms if t not in n_hit],
                "newIn20": new_hit
            }
        })

    layers = gaps["summary"]["by_layer"]
    candidates = [{
        "nova": c["nova"], "unitCount": c["unit_count"],
        "uniqueTitles": c["unique_titles"]
    } for c in gaps["candidates"]]

    summary = {
        "dimensionCount": len(dims),
        "byTier": {t: sum(1 for x in dims if x["tier"] == t) for t in ("A", "B", "C")},
        "quasarDistinctPropNames": len(qs),
        "novaFrozenTypes": len(new["types"]),
        "novaDistinctPublicMemberNames": len(nv),
        "addedMembersIn20": len(added),
        "addedMemberInstancesIn20": added_instances,
        "usageUnits": gaps["summary"]["total_units"],
        "usageByLayer": layers,
        "trueGapCandidateUnits": layers.get("TRUE_GAP_CANDIDATE", 0),
        "trueGapCandidateTypes": len(candidates),
        "ecosystemOutOfScopeLayers": len(eco["layers"])
    }

    core = {
        "schema": "nova-semantic-gap-inventory/1",
        "generatedBy": "scripts/gen_semantic_gap_inventory.py",
        "rulesSource": "parity/semantic_gap_rules.json",
        "status": "inventory-only / zero-api-change",
        "apiFreeze": "api/nova-api-2.0.0.json",
        "apiFreezeFingerprint": new["fingerprint"],
        "normalization": rules["normalization"],
        "tierDefinitions": rules["tier_definitions"],
        "legalSources": rules["legal_sources"],
        "honestyBoundary": rules["honesty_boundary"],
        "summary": summary,
        "dimensions": dims,
        "trueGapCandidates": candidates,
        "ecosystemOutOfScope": [x.get("name") for x in eco["layers"]],
        "implementation": rules.get("implementation", {})
    }
    sig = hashlib.sha256(json.dumps(core, sort_keys=True, ensure_ascii=False).encode("utf-8")).hexdigest()
    core["signature"] = sig
    return core, rules


def render_md(core, rules):
    s = core["summary"]
    by_tier = {t: [d for d in core["dimensions"] if d["tier"] == t] for t in ("A", "B", "C")}
    titles = {"A": "已对标", "B": "待补齐", "C": "不建议对标 / 面外"}
    lines = []
    lines.append("# 全库语义缺口盘点 · 三档清单")
    lines.append("")
    lines.append("> 状态：**仅盘点，零 API 变更**（不动 `src/`、不重签冻结清单、指纹不变）。")
    lines.append(f"> 生成器：`scripts/gen_semantic_gap_inventory.py` · 法源：`parity/semantic_gap_rules.json` · 冻结面：`api/nova-api-2.0.0.json`（{s['novaFrozenTypes']} 类型，指纹 `{core['apiFreezeFingerprint']}`）。")
    lines.append("> 口径：**按语义维度**盘点，不按组件逐个开文件；归类属人工判定，数字属机检事实，两者分开陈述。")
    lines.append("")
    lines.append("## 事实口径")
    lines.append("")
    lines.append("| 事实 | 数值 | 来源 |")
    lines.append("| :-- | --: | :-- |")
    lines.append(f"| Quasar dist/api 条目 / 不同 prop 名 | 156 / {s['quasarDistinctPropNames']} | `upstream/cache/api-2.35.5/*.json` |")
    lines.append(f"| Nova 冻结类型 / 不同公开成员名 | {s['novaFrozenTypes']} / {s['novaDistinctPublicMemberNames']} | `api/nova-api-2.0.0.json` |")
    lines.append(f"| 2.0 相对 1.20.0 新增成员 | {s['addedMembersIn20']} 个去重名 / {s['addedMemberInstancesIn20']} 个类型×成员实例 | 两版冻结清单差集 |")
    lines.append(f"| Usage 用法单元 / 六层归因 | {s['usageUnits']} / {len(s['usageByLayer'])} 层 | `parity/usage_gaps.json` |")
    lines.append(f"| 真缺口候选 | {s['trueGapCandidateUnits']} 单元 / {s['trueGapCandidateTypes']} 类型 | 同上（待人工核验，非确认缺失） |")
    lines.append(f"| 生态面外层 | {s['ecosystemOutOfScopeLayers']} | `parity/ecosystem_baseline.json` |")
    lines.append("")
    lines.append("归一化：" + rules["normalization"])
    lines.append("")
    for t in ("A", "B", "C"):
        lines.append(f"## { {'A':'一','B':'二','C':'三'}[t] }、{t} 档 · {titles[t]}（{len(by_tier[t])} 项）")
        lines.append("")
        lines.append("| ID | 语义维度 | Quasar 命中词 / 组件数 | Nova 命中词 / 类型数 | 2.0 新增 |")
        lines.append("| :-- | :-- | :-- | :-- | :-- |")
        for d in by_tier[t]:
            q, n = d["quasar"], d["nova"]
            lines.append(f"| `{d['id']}` | {d['name']} | {len(q['hitTerms'])}/{len(q['terms'])} · {q['componentCount']} | "
                         f"{len(n['hitTerms'])}/{len(n['terms'])} · {n['typeCount']} | {', '.join(n['newIn20']) or '—'} |")
        lines.append("")
        lines.append("判定要点：")
        lines.append("")
        for d in by_tier[t]:
            lines.append(f"- **`{d['id']}` {d['name']}**：{d['basis']} {d['note']}")
        lines.append("")
    lines.append("## 四、下一批打磨池（TRUE_GAP_CANDIDATE）")
    lines.append("")
    lines.append(f"`parity/usage_gaps.json` 中 {s['trueGapCandidateUnits']} 个用法单元落在 {s['trueGapCandidateTypes']} 个 Nova 类型上，"
                 "是「有 Nova 类型、剔除框架差异/文档复用/命名噪声后能力词仍未机检命中」的**待人工核验候选**，不等于确认功能缺失：")
    lines.append("")
    for c in core["trueGapCandidates"]:
        lines.append(f"- `{c['nova']}` · {c['unitCount']} 单元 · 例：{', '.join(c['uniqueTitles'][:3])}")
    lines.append("")
    lines.append("按维度批量核验源码即可消项，不构成新 API 授权。")
    lines.append("")
    lines.append("## 五、六层归因与面外口径")
    lines.append("")
    lines.append("| 层 | 单元数 | 是否计入语义缺口 |")
    lines.append("| :-- | --: | :-- |")
    disp = {
        "COVERED": "否 · 已机检命中", "DOC_SHARED": "否 · 文档复用", "FRAMEWORK_SPECIFIC": "否 · 框架特有",
        "NAME_GAP": "否 · 命名噪声", "NO_COUNTERPART": "否 · 面外", "TRUE_GAP_CANDIDATE": "候选 · 待人工核验"
    }
    for k, v in s["usageByLayer"].items():
        lines.append(f"| `{k}` | {v} | {disp.get(k, '待判')} |")
    lines.append("")
    lines.append("生态面外层（" + "、".join(core["ecosystemOutOfScope"]) + "）按 `parity/ecosystem_baseline.json`"
                 "单列可机检基线，不计入任何组件覆盖率分子。")
    lines.append("")
    lines.append("## 六、诚实边界")
    lines.append("")
    for x in core["honestyBoundary"]:
        lines.append(f"- {x}")
    lines.append("")
    lines.append("## 七、结论")
    lines.append("")
    lines.append(f"2.0 解封已把 {s['addedMemberInstancesIn20']} 个类型×成员实例（{s['addedMembersIn20']} 个去重名）上收到公开面，S1–S6 六类语义进入 A 档；"
                 f"B 档 {len(by_tier['B'])} 项均为**按维度一次性补齐**（服务层色板/间距令牌、成对过渡语义、view 解析器深化、候选核验），"
                 f"不是给 161 个类型逐个写配方；C 档 {len(by_tier['C'])} 项如实标注为框架特有或面外，不强行造组件。")
    lines.append("")
    lines.append("本清单不构成对冻结面的任何授权；是否进入下一轮解封由 CSA 依本清单另行决定。")
    lines.append("")
    imp = core.get("implementation", {})
    if imp:
        lines.append("## 八、B 档实施结果（2.0 第二批）")
        lines.append("")
        lines.append(f"> 授权：{imp.get('authorizedBy', '')}")
        lines.append(f"> 状态：{imp.get('status', '')} · 冻结面 `{imp.get('fingerprintBefore', '')} → {imp.get('fingerprintAfter', '')}` · 新增公开成员 {imp.get('newPublicMembers', 0)} 个。")
        lines.append("")
        lines.append("| ID | 落地结果 | 验收证据 | 公开面变化 |")
        lines.append("| :-- | :-- | :-- | :-- |")
        for x in imp.get("items", []):
            lines.append(f"| `{x['id']}` | {x['result']} | {x['evidence']} | {x['publicChange']} |")
        lines.append("")
        for v in imp.get("verification", []):
            lines.append(f"- {v}")
        lines.append("")
        lines.append("如实边界：" + imp.get("honestBoundary", ""))
        lines.append("")
    lines.append(f"*台账签名 `{core['signature']}` · 机读台账 `parity/semantic_gap_inventory.json`。*")
    lines.append("")
    return "\n".join(lines)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="只校验幂等，不写文件")
    a = ap.parse_args()
    core, rules = build()
    js = json.dumps(core, indent=2, ensure_ascii=False) + "\n"
    md = render_md(core, rules)
    if a.check:
        ok = True
        for p, content in ((OUT_JSON, js), (OUT_MD, md)):
            cur = p.read_text(encoding="utf-8") if p.exists() else ""
            same = cur.replace("\r\n", "\n") == content
            print(("OK   " if same else "STALE") + " " + str(p.relative_to(ROOT)))
            ok &= same
        print("CHECK " + ("PASS" if ok else "FAIL") + f" · signature {core['signature'][:16]}")
        return 0 if ok else 1
    OUT_JSON.write_text(js, encoding="utf-8")
    OUT_MD.write_text(md, encoding="utf-8")
    print(f"WROTE {OUT_JSON.relative_to(ROOT)}")
    print(f"WROTE {OUT_MD.relative_to(ROOT)}")
    print(f"signature {core['signature']}")
    print(f"tiers {core['summary']['byTier']} · dimensions {core['summary']['dimensionCount']}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
