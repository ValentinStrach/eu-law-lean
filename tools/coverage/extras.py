"""Coverage dimensions beyond the basic acts of the Parliament and Council or of the Council.

COVERAGE.md tracks the basic regulations and directives adopted by the Parliament and the
Council or by the Council. This script computes, offline from repository files only, the other
dimensions worth monitoring:

  1. Commission acts (delegated, implementing, other): acts in scope per chapter, from
     tools/coverage/data/acts.tsv, and the modelled ones (keys of MODELLED in
     tools/coverage/coverage.py, parsed, not imported, whose author in acts.tsv is the
     Commission).
  2. Treaty articles cited in the Lean code (TEU, TFEU, Charter of Fundamental Rights, Euratom
     Treaty, Protocols to the TEU and TFEU): every EuLawLean/**/*.lean file except the
     generated EuLawLean/CrossRef/Data/ (act titles), comments, docstrings and string literals
     alike. Cited is not formalised: the counts say only that the article is named. Modelled
     counts only the articles named in a declaration docstring (/-- ... -/).
  3. Case law of the Court of Justice, the General Court and the Civil Service Tribunal cited in
     the same files (C-123/45, T-150/26, F-1/10, C-4/07 P, joined cases and ranges, old style
     "Case 120/73", ECLI identifiers).
  4. Cross-reference checking: per domain, from EuLawLean/CrossRef/Data/<Domain>.lean (the
     generated dataset, with the overrides applied) and tools/crossref/data/summary-<domain>.json,
     with the classification of EuLawLean/CrossRef/Basic.lean (statusOf) ported to Python; and
     the bulk all-EU-law run, from tools/crossref/data/all/summary.json,
     EuLawLean/CrossRef/Data/All.lean and the manual-check tables of
     reports/2026-12-all-eu-law-dangling-references-preliminary.md.

Outputs: tools/coverage/data/extras.md (a Markdown fragment headed "## Beyond basic acts", to
append to COVERAGE.md) and tools/coverage/data/extras.json.

Run from the repository root:  python3 -I tools/coverage/extras.py
Importable: build() returns the data, render(data) the Markdown, run() writes both files and
returns the Markdown. Python 3 standard library only; no network access.
"""

import ast
import csv
import glob
import gzip
import json
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
DATA = os.path.join(HERE, "data")
LEAN = os.path.join(ROOT, "EuLawLean")
ALL_REPORT = os.path.join(ROOT, "reports", "2026-12-all-eu-law-dangling-references-preliminary.md")

# Numbered articles of each treaty, the denominators of the shares.
TREATIES = {
    "TEU": (55, "Treaty on European Union, consolidated version (OJ C 202, 7.6.2016): "
                "Arts. 1 to 55"),
    "TFEU": (358, "Treaty on the Functioning of the European Union, consolidated version "
                  "(OJ C 202, 7.6.2016): Arts. 1 to 358"),
    "Charter": (54, "Charter of Fundamental Rights of the European Union (OJ C 202, 7.6.2016): "
                    "Arts. 1 to 54"),
    "Euratom": (136, "Euratom Treaty, consolidated version (OJ C 203, 7.6.2016): 231 numbered "
                     "articles (1 to 225, 106a, 160a to 160c, 173a, 183a), of which 95 are marked "
                     "repealed, leaving 136"),
    "Protocols": (37, "Protocols annexed to the TEU and the TFEU, consolidated version "
                      "(OJ C 202, 7.6.2016): Protocols No 1 to No 37; counted per protocol"),
}
TREATY_ORDER = ["TEU", "TFEU", "Charter", "Euratom", "Protocols"]

COM_KINDS = [("COM del", "delegated"), ("COM impl", "implementing"),
             ("COM", "other (mostly pre-Lisbon)")]


def rel(path):
    return os.path.relpath(path, ROOT).replace(os.sep, "/")


def clean(s):
    return s.replace("\u2014", "-").replace("\u2013", "-").replace("|", "/")


def pct(n, d):
    return f"{100 * n / d:.1f} %" if d else "-"


def lean_files():
    out = []
    # Forward slashes on every platform, so that the generated files do not depend on the OS.
    found = (f.replace(os.sep, "/")
             for f in glob.glob(os.path.join(LEAN, "**", "*.lean"), recursive=True))
    for f in sorted(found):
        if "/CrossRef/Data/" in f:
            continue
        out.append(f)
    return out


def lean_text(path):
    """File text with line breaks (and line-comment markers) folded into spaces, so that
    citations wrapped over two lines are found."""
    with open(path, encoding="utf-8") as f:
        return re.sub(r"[ \t]*\n[ \t]*(?:--[ \t]*)?", " ", f.read())


# ---------------------------------------------------------------- 1. Commission acts

def modelled_table():
    """MODELLED of coverage.py, parsed (coverage.py is not imported)."""
    tree = ast.parse(open(os.path.join(HERE, "coverage.py"), encoding="utf-8").read())
    for node in tree.body:
        if (isinstance(node, ast.Assign) and len(node.targets) == 1
                and isinstance(node.targets[0], ast.Name) and node.targets[0].id == "MODELLED"):
            return ast.literal_eval(node.value)
    raise RuntimeError("MODELLED not found in coverage.py")


def chapter_labels():
    labels = {}
    for path in glob.glob(os.path.join(DATA, "sparql", "labels-*.json.gz")):
        with gzip.open(path, "rb") as f:
            for r in json.loads(f.read())["results"]["bindings"]:
                labels[r["k"]["value"].rsplit("/", 1)[1]] = r["l"]["value"]
    return labels


def commission_acts(modelled=None):
    modelled = modelled_table() if modelled is None else modelled
    labels = chapter_labels()
    with open(os.path.join(DATA, "acts.tsv"), encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t"))
    com = [r for r in rows if r["by"].startswith("COM")]
    chapters = {}
    for r in com:
        c = chapters.setdefault(r["chapter"], {"chapter": r["chapter"],
                                               "name": labels.get(r["chapter"], ""),
                                               "total": 0, "modelled": 0,
                                               **{k: 0 for _, k in COM_KINDS}})
        c["total"] += 1
        c[dict(COM_KINDS)[r["by"]]] += 1
        if r["celex"] in modelled:
            c["modelled"] += 1
    acts = []
    for r in com:
        if r["celex"] in modelled:
            status, modules, scope = modelled[r["celex"]]
            acts.append({"celex": r["celex"], "act": r["act"], "by": r["by"],
                         "kind": dict(COM_KINDS)[r["by"]], "chapter": r["chapter"],
                         "status": status, "modules": modules, "title": r["title"]})
    by_kind = {k: sum(1 for r in com if r["by"] == b) for b, k in COM_KINDS}
    by_kind_modelled = {k: sum(1 for a in acts if a["by"] == b) for b, k in COM_KINDS}
    return {"total": len(com), "by_kind": by_kind, "modelled_by_kind": by_kind_modelled,
            "modelled": len(acts),
            "modelled_by_status": {s: sum(1 for a in acts if a["status"] == s)
                                   for s in ("formalised", "partial")},
            "chapters": [chapters[k] for k in sorted(chapters)], "acts": acts}


# ---------------------------------------------------------------- 2. Treaty articles

_QUAL = (r"(?:,?\s+(?:first|second|third|fourth|fifth|last)\s+(?:sub)?(?:paragraph|sentence|indent)"
         r"(?=[\s,]))?,?")
_ITEM = rf"\d+[a-z]?(?:\(\d+[a-z]?\)|\([a-z]{{1,4}}\))*{_QUAL}"
_PAREN = rf"\(\d+[a-z]?\)(?:\([a-z]{{1,4}}\))*{_QUAL}"
_ART = r"Art(?:icle)?s?\.?"
_ORD = r"(?:the\s+(?:first|second|third|fourth|fifth|last)\s+(?:sub)?paragraph\s+of\s+)?"
_SEP = r"(?:\s*,\s*(?:and\s+|or\s+)?|\s+and\s+|\s+or\s+|\s+to\s+)"
_LIST = rf"{_ITEM}(?:{_SEP}{_ORD}(?:{_ART}\s+)?(?:{_ITEM}|{_PAREN}))*"
_TREATY = (r"(?P<tfeu>Treaty\s+on\s+the\s+Functioning\s+of\s+the\s+European\s+Union|TFEU\b)"
           r"|(?P<teu>Treaty\s+on\s+European\s+Union|TEU\b)"
           r"|(?P<charter>Charter\b(?:\s+of\s+Fundamental\s+Rights(?:\s+of\s+the\s+European\s+Union)?)?)"
           r"(?!\s+of\s+the\s+United)"
           r"|(?P<euratom>(?:Euratom|EAEC)\s+Treaty|Euratom\b(?![\s-]+(?:classified|Research|Supply)))"
           r"|(?P<protocol>Protocol\s+(?:\(No\.?\s*(?P<pn1>\d+)\)|No\.?\s*(?P<pn2>\d+)))"
           r"|(?P<escb>Statute\s+of\s+the\s+(?:ESCB|European\s+System\s+of\s+Central\s+Banks)|ESCB\s+Statute)")
ART_RE = re.compile(rf"\b{_ART}\s+(?P<list>{_LIST})(?:\s+et\s+seq\.?)?\s+(?:of\s+(?:the\s+)?)?(?:{_TREATY})")
CHARTER_PAREN_RE = re.compile(rf"\bCharter\s*\(\s*{_ART}\s+(?P<list>{_LIST})\s*\)")
PROTOCOL_RE = re.compile(r"\bProtocol\s+(?:\(No\.?\s*(\d+)\)|No\.?\s*(\d+))")
NAMED_PROTOCOLS = [
    (re.compile(r"\bProtocol\s+on\s+the\s+excessive\s+deficit\s+procedure"), 12),
    (re.compile(r"\bProtocol\s+on\s+the\s+convergence\s+criteria"), 13),
    (re.compile(r"\bStatute\s+of\s+the\s+(?:ESCB|European\s+System\s+of\s+Central\s+Banks)|\bESCB\s+Statute"), 4),
    (re.compile(r"\bStatute\s+of\s+the\s+Court\s+of\s+Justice"), 3),
    (re.compile(r"\bStatute\s+of\s+the\s+European\s+Investment\s+Bank"), 5),
]


def article_numbers(lst):
    """Article numbers of a matched list: numbers not inside parentheses; "to" expands a range."""
    nums, prev_to = [], False
    for m in re.finditer(r"\bto\b|(?<![(\w])(\d+[a-z]?)", lst):
        if m.group(0) == "to":
            prev_to = True
            continue
        n = m.group(1)
        if prev_to and nums and nums[-1].isdigit() and n.isdigit() and 0 < int(n) - int(nums[-1]) < 60:
            nums += [str(k) for k in range(int(nums[-1]) + 1, int(n) + 1)]
        else:
            nums.append(n)
        prev_to = False
    return nums


def _foreign_protocol(text, end):
    """Protocols to Acts of Accession or to the EEA Agreement are not Treaty protocols."""
    return re.match(r"[^.;]{0,40}?(?:Act\s+of\s+Accession|Accession|EEA)", text[end:end + 60]) is not None


def treaty_articles(files=None):
    files = lean_files() if files is None else files
    cites = {t: {} for t in TREATY_ORDER}   # treaty -> article -> set of files

    def add(t, art, f):
        cites[t].setdefault(art, set()).add(f)

    modelled = {t: set() for t in TREATY_ORDER}   # treaty -> articles cited in a declaration docstring

    def scan(text, f, add):
        for m in ART_RE.finditer(text):
            nums = article_numbers(m.group("list"))
            if m.group("tfeu"):
                t = "TFEU"
            elif m.group("teu"):
                t = "TEU"
            elif m.group("charter"):
                t = "Charter"
            elif m.group("euratom"):
                t = "Euratom"
            else:
                pn = m.group("pn1") or m.group("pn2") or "4"
                if m.group("protocol") and _foreign_protocol(text, m.end()):
                    continue
                for n in nums:
                    add("Protocols", f"No {pn}, Art. {n}", f)
                add("Protocols", f"No {pn}", f)
                continue
            for n in nums:
                add(t, n, f)
        for m in CHARTER_PAREN_RE.finditer(text):
            for n in article_numbers(m.group("list")):
                add("Charter", n, f)
        for m in PROTOCOL_RE.finditer(text):
            if not _foreign_protocol(text, m.end()):
                add("Protocols", f"No {m.group(1) or m.group(2)}", f)
        for rx, pn in NAMED_PROTOCOLS:
            if rx.search(text):
                add("Protocols", f"No {pn}", f)

    for path in files:
        text, f = lean_text(path), rel(path)
        scan(text, f, add)
        # Modelled: named in a declaration docstring (/-- ... -/), which Lean attaches to the
        # def, theorem, structure or inductive that follows it; module docs (/-! ... -/) and
        # plain comments do not count.
        docs = " ".join(re.findall(r"/--(.*?)-/", text, re.S))
        scan(docs, f, lambda t, a, _f: modelled[t].add(a))

    def key(a):
        m = re.match(r"(?:No (\d+)(?:, Art\. )?)?(\d*)([a-z]*)", a)
        return tuple(int(x) if x and x.isdigit() else -1 for x in m.groups()[:2]) + (m.group(3),)

    out = {}
    for t in TREATY_ORDER:
        total, source = TREATIES[t]
        if t == "Protocols":
            units = sorted((a for a in cites[t] if "Art." not in a), key=key)
            valid = [a for a in units if 1 <= int(a[3:]) <= total]
        else:
            units = sorted(cites[t], key=key)
            valid = [a for a in units if 1 <= int(re.match(r"\d+", a).group()) <= (225 if t == "Euratom" else total)]
        out[t] = {
            "total": total, "source": source, "cited": len(valid), "share": pct(len(valid), total),
            "modelled": len([a for a in valid if a in modelled[t]]),
            "modelled_share": pct(len([a for a in valid if a in modelled[t]]), total),
            "out_of_range": [a for a in units if a not in valid],
            "articles": {a: sorted(cites[t][a]) for a in sorted(cites[t], key=key)},
            "files": sorted(set().union(*cites[t].values())) if cites[t] else [],
        }
    return out


# ---------------------------------------------------------------- 3. Case law

NEW_CASE = re.compile(r"(?<![\w/-])([CTF])\s?-\s?(\d{1,4})/(\d{2})(?!\d)(\s?P\b)?")
OLD_CASE = re.compile(r"\b[Cc]ases?\s+(\d{1,3})/(\d{2})(?!\d)")
OLD_MORE = re.compile(r"(\s*,\s*|\s+and\s+|\s+to\s+)(\d{1,3})/(\d{2})(?!\d)")
ECLI = re.compile(r"(?:ECLI:)?EU:([CTF]):(\d{4}):(\d+)")


def case_key(court, num, yy):
    """Cases of the Court of Justice lodged before the General Court existed (1953 to 1988) have no
    "C-" prefix: "C-21/76" and "Case 21/76" are the same case, keyed "21/76"."""
    if court == "C" and 53 <= int(yy) <= 88:
        return f"{num}/{yy}"
    return f"{court}-{num}/{yy}"


def case_law(files=None):
    files = lean_files() if files is None else files
    cases, eclis, per_file = {}, {}, {}
    for path in files:
        text, f = lean_text(path), rel(path)
        found = set()
        prev = None
        for m in NEW_CASE.finditer(text):
            court, num, yy = m.group(1), int(m.group(2)), m.group(3)
            # range "C-578/10 to C-580/10"
            if (prev and prev[0] == court and prev[2] == yy
                    and re.fullmatch(r"\s+to\s+", text[prev[3]:m.start()])
                    and 0 < num - prev[1] < 50):
                for k in range(prev[1] + 1, num):
                    found.add(case_key(court, k, yy))
            found.add(case_key(court, num, yy))
            prev = (court, num, yy, m.end())
        for m in OLD_CASE.finditer(text):
            found.add(f"{int(m.group(1))}/{m.group(2)}")
            pos, last = m.end(), int(m.group(1))
            while True:
                n = OLD_MORE.match(text, pos)
                if not n:
                    break
                k = int(n.group(2))
                if "to" in n.group(1) and 0 < k - last < 50:
                    found.update(f"{j}/{n.group(3)}" for j in range(last + 1, k))
                found.add(f"{k}/{n.group(3)}")
                pos, last = n.end(), k
        for c in found:
            cases.setdefault(c, set()).add(f)
        for m in ECLI.finditer(text):
            eclis.setdefault(f"ECLI:EU:{m.group(1)}:{m.group(2)}:{m.group(3)}", set()).add(f)
        if found:
            per_file[f] = sorted(found)

    def key(c):
        m = re.match(r"(?:([CTF])-)?(\d+)/(\d+)", c)
        yy = int(m.group(3))
        return (m.group(1) or "C", yy + (1900 if yy >= 50 else 2000), int(m.group(2)))

    by_court = {}
    for c in cases:
        k = {"C": "Court of Justice", "T": "General Court",
             "F": "Civil Service Tribunal"}[c[0] if c[0] in "CTF" else "C"]
        by_court[k] = by_court.get(k, 0) + 1
    return {
        "distinct": len(cases), "by_court": by_court, "files": len(per_file),
        "cases": {c: sorted(cases[c]) for c in sorted(cases, key=key)},
        "per_file": dict(sorted(per_file.items(), key=lambda kv: (-len(kv[1]), kv[0]))),
        "multi_file": {c: sorted(cases[c]) for c in sorted(cases, key=key) if len(cases[c]) > 1},
        "ecli_distinct": len(eclis),
        "ecli": {e: sorted(v) for e, v in sorted(eclis.items())},
    }


# ---------------------------------------------------------------- 4. Cross-references

S = r'"((?:[^"\\]|\\.)*)"'
ACT_LEAN = re.compile(r'\{ celex := ⟨' + S + r'⟩, title := ' + S + r',\s*inForce := (true|false), '
                      r'repealedBy := (?:none|some ⟨' + S + r'⟩)(?:, invalidatedBy := (?:none|some ' + S + r'))? \}')
CIT_LEAN = re.compile(r'⟨⟨' + S + r'⟩, ⟨' + S + r'⟩, \.(\w+)⟩')
CLAUSE_LEAN = re.compile(r'\{ act := ⟨' + S + r'⟩, article := ' + S + r',\s*covers := \[([^\]]*)\]')


def parse_dataset(path):
    text = open(path, encoding="utf-8").read()

    def section(name):
        i = text.index(f"def {name} :")
        j = text.find("\ndef ", i + 1)
        return text[i:j if j >= 0 else len(text)]

    acts = {}
    for m in ACT_LEAN.finditer(section("acts")):
        acts[m.group(1)] = {"inForce": m.group(3) == "true", "repealedBy": m.group(4),
                            "invalidatedBy": m.group(5)}
    cits = [(m.group(1), m.group(2), m.group(3)) for m in CIT_LEAN.finditer(section("citations"))]
    clauses = [(m.group(1), set(re.findall(r'⟨"([^"]*)"⟩', m.group(3))))
               for m in CLAUSE_LEAN.finditer(section("clauses"))]
    seeds = re.findall(r'⟨"([^"]*)"⟩', section("seeds"))
    cc = re.search(r"def candidateCount : Nat := (\d+)", text)
    return {"acts": acts, "citations": cits, "clauses": clauses, "seeds": seeds,
            "candidateCount": int(cc.group(1)) if cc else None}


def status_of(acts, clauses, src, tgt, kind):
    """Python port of EuLaw.CrossRef.statusOf (EuLawLean/CrossRef/Basic.lean)."""
    if kind == "amends":
        return "spentAmendment"
    if acts[tgt]["invalidatedBy"]:
        return "invalidated"
    chain, c = [], tgt
    for _ in range(len(acts)):
        r = acts.get(c, {}).get("repealedBy")
        if not r:
            break
        chain.append(r)
        c = r
    if not chain:
        return "noSuccessor"
    last = chain[-1]
    if last == src:
        return "supersededBySource"
    links = zip([tgt] + chain, chain)
    if all(any(a == rep and old in cov for a, cov in clauses) for old, rep in links):
        return "covered" if acts.get(last, {}).get("inForce") else "replacedWithoutClause"
    return "replacedWithoutClause"


COVERED = {"covered", "spentAmendment", "supersededBySource"}


def findings(ds):
    acts = ds["acts"]
    out = []
    for s, t, k in ds["citations"]:
        if k in ("repeals", "implicitlyRepeals") or s not in acts or t not in acts:
            continue
        if acts[s]["inForce"] and not acts[t]["inForce"]:
            out.append((s, t, k, status_of(acts, ds["clauses"], s, t, k)))
    return out


def crossref_domains():
    out = []
    for path in sorted(glob.glob(os.path.join(ROOT, "tools", "crossref", "data", "summary-*.json"))):
        name = re.search(r"summary-(.+)\.json$", path).group(1)
        with open(path, encoding="utf-8") as f:
            summ = json.load(f)
        ds = parse_dataset(os.path.join(LEAN, "CrossRef", "Data", name.capitalize() + ".lean"))
        fs = findings(ds)
        if len(ds["acts"]) != len(summ["acts"]) or len(ds["citations"]) != len(summ["edges"]):
            raise RuntimeError(f"{name}: Lean dataset and summary JSON disagree")
        statuses = {}
        for f_ in fs:
            statuses[f_[3]] = statuses.get(f_[3], 0) + 1
        out.append({"domain": name, "source_acts": len(ds["seeds"]), "acts_reached": len(summ["acts"]),
                    "edges": len(summ["edges"]), "clauses": len(summ["clauses"]),
                    "findings": len(fs), "not_covered": sum(1 for f_ in fs if f_[3] not in COVERED),
                    "statuses": statuses})
    return out


def all_run():
    with open(os.path.join(ROOT, "tools", "crossref", "data", "all", "summary.json"), encoding="utf-8") as f:
        summ = json.load(f)
    st = dict((k, v) for k, v in summ["stages"])
    ds = parse_dataset(os.path.join(LEAN, "CrossRef", "Data", "All.lean"))
    cc = ds["candidateCount"]
    fs = findings(ds)
    operative = fs[:cc]
    op_status = {}
    for f_ in operative:
        op_status[f_[3]] = op_status.get(f_[3], 0) + 1
    located = [u for u in summ["uncovered"] if u.get("location") not in (None, "not fetched")]
    with open(os.path.join(ROOT, "tools", "crossref", "data", "all", "candidates.tsv"), encoding="utf-8") as f:
        tsv_candidates = sum(1 for _ in f) - 1
    # manual checks: the sample table and the hand-verified list of the report
    rep = open(ALL_REPORT, encoding="utf-8").read()
    sample = re.findall(r"^\| (\d+) \| .* \| ([ABC]) \|\s*$", rep, re.M)
    classes = {c: sum(1 for _, x in sample if x == c) for c in "ABC"}
    hv = rep.split("### Hand-verified class A cases", 1)[1].split("\n## ", 1)[0]
    verified = re.findall(r"^(\d+)\. \*\*", hv, re.M)
    return {
        "date": summ["date"],
        "acts_scanned": st["in-force acts in scope"],
        "dangling": st["dangling references"],
        "covered_by_clauses": st["covered by correspondence clauses"],
        "not_covered": st["not covered (checker output)"],
        "candidates_after_triage": st["candidates after triage"],
        "candidate_citing_acts": len({u["source"] for u in summ["uncovered"] if u.get("triage") is None}),
        "located": len(located),
        "located_citing_acts": len({u["source"] for u in located}),
        "operative_candidates": st["location: operative"],
        "operative_in_lean": cc, "operative_in_tsv": tsv_candidates,
        "operative_status": op_status,
        "lean_citations": len(ds["citations"]), "lean_acts": len(ds["acts"]),
        "lean_clauses": len(ds["clauses"]),
        "reviewed": len(sample), "review_classes": classes,
        "hand_verified": len(verified),
        "repealer_texts_scanned": st["repealer texts scanned"],
        "repealer_texts_not_fetched": st["repealer texts not fetched (cap)"],
    }


# ---------------------------------------------------------------- build and render

def build(modelled=None, date=None):
    return {"generated": date or time.strftime("%Y-%m-%d"),
            "commission": commission_acts(modelled),
            "treaties": treaty_articles(),
            "case_law": case_law(),
            "crossref": {"domains": crossref_domains(), "all": all_run()}}


def _fmt(n):
    return f"{n:,}".replace(",", " ")


def _details(summary, lines):
    return ["<details><summary>" + summary + "</summary>", ""] + lines + ["", "</details>", ""]


def render(d):
    L = ["## Beyond basic acts", "",
         f"Generated by `python3 -I tools/coverage/extras.py` on {d['generated']}, offline from "
         "repository files. These dimensions are tracked separately and are not counted as "
         "coverage above.", ""]

    # 1. Commission acts
    c = d["commission"]
    k = c["by_kind"]
    km = c["modelled_by_kind"]
    L += ["### Commission acts", "",
          f"**{_fmt(c['total'])} basic Commission acts are in force** ({_fmt(k['delegated'])} delegated, "
          f"{_fmt(k['implementing'])} implementing, {_fmt(k['other (mostly pre-Lisbon)'])} other, mostly "
          f"pre-Lisbon; source `tools/coverage/data/acts.tsv`). **{c['modelled']} are modelled** "
          f"({c['modelled_by_status']['formalised']} formalised, {c['modelled_by_status']['partial']} partial: "
          f"{km['delegated']} delegated, {km['implementing']} implementing, {km['other (mostly pre-Lisbon)']} other), "
          f"{pct(c['modelled'], c['total'])} of the total.", "",
          "| Chapter | Delegated | Implementing | Other | Total | Modelled |",
          "|---|---:|---:|---:|---:|---:|"]
    for ch in c["chapters"]:
        L.append(f"| {ch['chapter']} {clean(ch['name'])} | {ch['delegated']} | {ch['implementing']} | "
                 f"{ch['other (mostly pre-Lisbon)']} | {ch['total']} | {ch['modelled'] or ''} |")
    L += [f"| **All chapters** | {k['delegated']} | {k['implementing']} | {k['other (mostly pre-Lisbon)']} | "
          f"{c['total']} | {c['modelled']} |", "",
          "Modelled Commission acts:", "",
          "| CELEX | Act | Kind | Chapter | Status | Modules |", "|---|---|---|---|---|---|"]
    for a in c["acts"]:
        L.append(f"| [{a['celex']}](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:{a['celex']}) | "
                 f"{a['act']} | {a['kind'].split(' ')[0]} | {a['chapter']} | {a['status']} | {clean(a['modules'])} |")
    L.append("")

    # 2. Treaties
    t = d["treaties"]
    L += ["### Treaty articles modelled and cited in the Lean code", "",
          "Articles named in `EuLawLean/**/*.lean` (comments, docstrings and strings; the generated "
          "`EuLawLean/CrossRef/Data/` is skipped), in forms such as \"Art. 107(1) TFEU\", "
          "\"Article 16(4) TEU\", \"Art. 47 of the Charter\", \"Arts. 63 to 66 TFEU\", "
          "\"Art. 1 of Protocol No 12\". Cited in the Lean code is not the same as formalised. "
          "An article counts as modelled when it is named in a declaration docstring (`/-- ... -/`), "
          "which Lean attaches to the definition, theorem, structure or inductive type that models it; "
          "module headers and plain comments do not count.", "",
          "| Treaty | Articles modelled | Articles cited | Numbered articles | Modelled share | Files |",
          "|---|---:|---:|---:|---:|---:|"]
    for name in TREATY_ORDER:
        x = t[name]
        unit = " (counted per protocol)" if name == "Protocols" else ""
        L.append(f"| {name}{unit} | {x['modelled']} | {x['cited']} | {x['total']} | {x['modelled_share']} | "
                 f"{len(x['files'])} |")
    L += ["", "Denominators: " + "; ".join(f"{n}: {TREATIES[n][1]}" for n in TREATY_ORDER) + ".", ""]
    for name in TREATY_ORDER:
        x = t[name]
        if not x["articles"]:
            continue
        items = [f"{a} ({len(fs)})" for a, fs in x["articles"].items()]
        L.append(f"- **{name}** (article: number of files): " + ", ".join(items) + ".")
    oor = {n: t[n]["out_of_range"] for n in TREATY_ORDER if t[n]["out_of_range"]}
    if oor:
        L += ["", "Numbers outside the treaty's range (old numbering or misattribution, not counted): "
              + "; ".join(f"{n}: {', '.join(v)}" for n, v in oor.items()) + "."]
    lines = []
    for name in TREATY_ORDER:
        for a, fs in t[name]["articles"].items():
            lines.append(f"- {name} {a}: " + ", ".join(f"`{f[len('EuLawLean/'):]}`" for f in fs))
    L += [""] + _details("Files citing each article", lines)

    # 3. Case law
    cl = d["case_law"]
    courts = ", ".join(f"{n} {k}" for k, n in sorted(cl["by_court"].items(), key=lambda kv: -kv[1]))
    L += ["### Case law cited in the Lean code", "",
          f"**{cl['distinct']} distinct cases** ({courts}) are cited in {cl['files']} files, by case number "
          "(C-123/45, T-150/26, appeals \"P\" counted with their number, joined cases and ranges counted "
          f"one by one, old style \"Case 120/73\"). {cl['ecli_distinct']} distinct ECLI identifiers also "
          "appear. Cited is not the same as modelled.", "",
          f"Cases cited in more than one file ({len(cl['multi_file'])}):", "",
          "| Case | Files |", "|---|---|"]
    for c_, fs in cl["multi_file"].items():
        L.append(f"| {c_} | " + ", ".join(f"`{f[len('EuLawLean/'):]}`" for f in fs) + " |")
    lines = ["| File | Cases |", "|---|---:|"] + [
        f"| `{f[len('EuLawLean/'):]}` | {len(cs)} |" for f, cs in cl["per_file"].items()]
    L += [""] + _details(f"Cases per file ({cl['files']} files)", lines)

    # 4. Cross-references
    doms = d["crossref"]["domains"]
    L += ["### Cross-reference checking", "",
          "Per domain (`tools/crossref/data/summary-<domain>.json` and the generated "
          "`EuLawLean/CrossRef/Data/<Domain>.lean`, classified as in `EuLawLean/CrossRef/Basic.lean`). "
          "Findings are references from an act in force to an act no longer in force; \"not covered\" "
          "are those with no correspondence clause on the whole repeal chain (replaced without clause, "
          "no successor, or annulled).", "",
          "| Domain | Source acts | Acts reached | Citation edges | Findings | Not covered |",
          "|---|---:|---:|---:|---:|---:|"]
    for x in doms:
        L.append(f"| `{x['domain']}` | {x['source_acts']} | {x['acts_reached']} | {x['edges']} | "
                 f"{x['findings']} | {x['not_covered']} |")
    L += ["", "Domains overlap (an act can be reached from several), so the rows are not summed.", ""]
    a = d["crossref"]["all"]
    rc = a["review_classes"]
    L += [f"Bulk run over all EU legislation in force (`tools/crossref/all.py`, {a['date']}; preliminary; "
          "`tools/crossref/data/all/summary.json`, `EuLawLean/CrossRef/Data/All.lean`, manual checks from "
          "[the preliminary report](reports/2026-12-all-eu-law-dangling-references-preliminary.md)):", "",
          "| Stage | Count |", "|---|---:|",
          f"| Acts scanned (sector 3, types R, L, D, flagged in force) | {_fmt(a['acts_scanned'])} |",
          f"| Dangling references | {_fmt(a['dangling'])} |",
          f"| Covered by correspondence clauses | {_fmt(a['covered_by_clauses'])} |",
          f"| Not covered (checker output) | {_fmt(a['not_covered'])} |",
          f"| Candidates after automatic triage | {_fmt(a['candidates_after_triage'])} |",
          f"| Candidates located in the citing act's text | {_fmt(a['located'])} (from {a['located_citing_acts']} citing acts) |",
          f"| Operative candidates (in `Data/All.lean`, statuses checked by Lean) | {a['operative_candidates']} |",
          f"| Operative candidates reviewed by hand | {a['reviewed']} of {a['operative_candidates']} "
          f"({pct(a['reviewed'], a['operative_candidates'])}) |",
          f"| Review outcome: class A / B / C | {rc['A']} / {rc['B']} / {rc['C']} |",
          f"| **Hand-verified findings** (class A) | **{a['hand_verified']}** |", "",
          f"Review status: {a['reviewed']} of {a['operative_candidates']} operative candidates reviewed; "
          f"{_fmt(a['candidates_after_triage'] - a['located'])} of the {_fmt(a['candidates_after_triage'])} "
          "candidates after triage were not located in their citing act (text not read). Only the "
          "hand-verified findings may be stated as errors.", ""]
    md = "\n".join(L) + "\n"
    return clean_md(md)


def clean_md(md):
    return md.replace("\u2014", "-").replace("\u2013", "-")


def check(d):
    """Internal consistency checks; returns a list of warnings."""
    w = []
    a = d["crossref"]["all"]
    if a["operative_candidates"] != a["operative_in_lean"] or a["operative_in_lean"] != a["operative_in_tsv"]:
        w.append(f"operative candidates: summary {a['operative_candidates']}, Lean {a['operative_in_lean']}, "
                 f"candidates.tsv {a['operative_in_tsv']}")
    if any(s in COVERED for s in a["operative_status"]):
        w.append(f"covered operative candidate: {a['operative_status']}")
    if a["review_classes"]["A"] != a["hand_verified"]:
        w.append(f"sample class A {a['review_classes']['A']} != hand-verified list {a['hand_verified']}")
    if "\u2014" in json.dumps(d, ensure_ascii=False):
        w.append("em dash in data")
    return w


def run(modelled=None, outdir=DATA, date=None):
    """date: the generation date shown in the fragment (default: today)."""
    d = build(modelled, date)
    md = render(d)
    d["warnings"] = check(d)
    for x in d["warnings"]:
        print("WARNING:", x, file=sys.stderr)
    with open(os.path.join(outdir, "extras.md"), "w", encoding="utf-8") as f:
        f.write(md)
    with open(os.path.join(outdir, "extras.json"), "w", encoding="utf-8") as f:
        json.dump(d, f, indent=1, ensure_ascii=False)
        f.write("\n")
    return md


def main():
    run()
    print(f"wrote {rel(os.path.join(DATA, 'extras.md'))} and {rel(os.path.join(DATA, 'extras.json'))}",
          file=sys.stderr)


if __name__ == "__main__":
    main()
