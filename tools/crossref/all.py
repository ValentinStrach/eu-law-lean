"""Cross-reference check of all EU legislation in force (preliminary, bulk version).

Scope: every work of CELEX sector 3 of type R (regulations), L (directives) or D (decisions)
that CELLAR flags in force (`cdm:resource_legal_in-force`), whoever adopted it (Parliament and
Council, Council, Commission). About 35 000 acts: too many for the per-act crawl of fetch.py,
and too many to hand to the Lean kernel. So this script

  1. fetches the metadata it needs with a handful of bulk SPARQL queries (paginated, cached
     under tools/crossref/data/all/sparql, sequential with a pause between requests):
       * the in-force acts of the scope, with their end-of-validity dates;
       * every `cites` or `amends` edge from such an act to a sector 3 act flagged NOT in force
         (only those edges can be dangling, so the other edges are never downloaded);
       * every repeal or implicit repeal of a sector 3 act flagged not in force, with the
         in-force flag of the repealer (enough to follow repeal chains);
       * the repealers of the in-force source acts (to spot acts only partly in force);
  2. computes the dangling references and classifies them in Python with exactly the
     semantics of `EuLaw.CrossRef.statusOf` (EuLawLean/CrossRef/Basic.lean), including the
     reviewed overrides of tools/crossref/overrides.json and the correspondence clause
     extractor of fetch.py (`find_clauses`, same pattern);
  3. triages the references left uncovered (see TRIAGE below), fetching the English text of
     the repealing acts on the candidate chains (capped) and then of the citing acts (capped)
     to tell recitals from operative text;
  4. writes tools/crossref/data/all/summary.json (stage counts and every candidate),
     tools/crossref/data/all/candidates.tsv (the operative candidates), and
     EuLawLean/CrossRef/Data/All.lean: a Lean `Domain` with the operative candidates plus a
     random sample of the other dangling references, together with the status that Python
     computed for each, so that the Lean build checks that both implementations agree on it.

Run from the repository root:  python3 -I tools/crossref/all.py [--refresh]
Python 3 standard library only.
"""

import csv
import gzip
import hashlib
import json
import os
import random
import re
import sys
import time
import urllib.parse

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import fetch  # noqa: E402  (shared helpers: HTTP, text extraction, clause pattern, overrides)

ROOT = fetch.ROOT
DATA = os.path.join(HERE, "data", "all")
LEAN_OUT = os.path.join(ROOT, "EuLawLean", "CrossRef", "Data", "All.lean")
REFRESH = "--refresh" in sys.argv
PAUSE = 1.0  # seconds between uncached requests


def arg(name, default):
    for a in sys.argv[1:]:
        if a.startswith(f"--{name}="):
            return int(a.split("=", 1)[1])
    return default


MAX_REPEALER_TEXTS = arg("repealers", 1500)  # repealing acts scanned for correspondence clauses
MAX_CITING_TEXTS = arg("citing", 400)  # citing acts scanned to locate the citation
LEAN_SAMPLE = 150  # other dangling references copied into All.lean for the cross-check
CDM = fetch.CDM
TRUE = '"1"^^<http://www.w3.org/2001/XMLSchema#boolean>'
FALSE = '"0"^^<http://www.w3.org/2001/XMLSchema#boolean>'
SCOPE = r'"^3[0-9]{4}[RLD][0-9]{4}(\\([0-9]+\\))?$"'
REPEAL_P = {"resource_legal_repeals_resource_legal": True,
            "resource_legal_implicitly_repeals_resource_legal": False}

# Horizontal correspondence rules that are not worded as "references to ... shall be construed
# as references to ...", and so are not found by the clause pattern. Each maps a repealed act
# to the rule that redirects (or preserves) references to it.
HORIZONTAL = {
    "31999D0468": "Arts. 12 and 13 of Regulation (EU) No 182/2011 (comitology): references in "
                  "basic acts to the procedures of Decision 1999/468/EC are read as references to "
                  "the procedures of 182/2011; Art. 5a (regulatory procedure with scrutiny) keeps "
                  "its effects",
}

stats = {"requests": 0}


def log(*a):
    print(*a, file=sys.stderr, flush=True)


def get(url, headers):
    if stats["requests"]:
        time.sleep(PAUSE)
    stats["requests"] += 1
    return fetch.http_get(url, headers)


def cached(path, fn):
    if os.path.exists(path) and not REFRESH:
        with gzip.open(path, "rb") as f:
            return f.read()
    body = fn()
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with gzip.open(path, "wb") as f:
        f.write(body)
    return body


def sparql(name, query):
    key = hashlib.sha1(query.encode()).hexdigest()[:12]
    path = os.path.join(DATA, "sparql", f"{name}-{key}.json.gz")

    def fn():
        log(f"  query {name}")
        url = fetch.ENDPOINT + "?" + urllib.parse.urlencode({"query": fetch.PREFIX + query})
        return get(url, {"Accept": "application/sparql-results+json"})

    rows = json.loads(cached(path, fn))["results"]["bindings"]
    return [{k: v["value"] for k, v in r.items()} for r in rows]


def paged(name, select, body, key):
    """All rows of a query. The endpoint refuses to sort more than 10 000 rows, so instead
    of LIMIT/OFFSET pages the query is split by decade of the CELEX number in `key`; the
    total is checked against a COUNT query of the whole."""
    rows = []
    for dec in ["3195", "3196", "3197", "3198", "3199", "3200", "3201", "3202"]:
        q = f"SELECT DISTINCT {select} WHERE {{ {body}\n  FILTER(STRSTARTS(STR({key}), \"{dec}\")) }}"
        rows += sparql(f"{name}-{dec}", q)
    total = int(sparql(f"{name}-count", f"SELECT (COUNT(*) AS ?n) WHERE {{ SELECT DISTINCT {select} "
                                         f"WHERE {{ {body} }} }}")[0]["n"])
    if total != len(rows):
        raise RuntimeError(f"{name}: {len(rows)} rows by decade, {total} in all")
    return rows


def short(p):
    return p.split("#")[1]


# ---------------------------------------------------------------- 1. bulk metadata

def load():
    src_rows = paged("sources", "?sc ?eov", f"""
  ?s cdm:resource_legal_in-force {TRUE} ; cdm:resource_legal_id_celex ?sc .
  FILTER(REGEX(STR(?sc), {SCOPE}))
  OPTIONAL {{ ?s cdm:resource_legal_date_end-of-validity ?eov }}""", "?sc")
    sources = {}
    for r in src_rows:
        sources.setdefault(r["sc"], set())
        if "eov" in r:
            sources[r["sc"]].add(r["eov"][:10])

    src_rep = paged("source-repealers", "?sc ?p ?rc", f"""
  ?s cdm:resource_legal_in-force {TRUE} ; cdm:resource_legal_id_celex ?sc .
  FILTER(REGEX(STR(?sc), {SCOPE}))
  VALUES ?p {{ cdm:resource_legal_repeals_resource_legal cdm:resource_legal_implicitly_repeals_resource_legal }}
  ?r ?p ?s . ?r cdm:resource_legal_id_celex ?rc""", "?sc")

    edges = paged("edges", "?sc ?p ?tc", f"""
  ?s cdm:resource_legal_in-force {TRUE} ; cdm:resource_legal_id_celex ?sc .
  FILTER(REGEX(STR(?sc), {SCOPE}))
  VALUES ?p {{ cdm:work_cites_work cdm:resource_legal_amends_resource_legal }}
  ?s ?p ?t . ?t cdm:resource_legal_in-force {FALSE} ; cdm:resource_legal_id_celex ?tc .
  FILTER(STRSTARTS(STR(?tc), "3"))""", "?sc")

    # acts flagged in force that the reviewed overrides take out of force: their incoming
    # edges are not in the bulk query above
    off = sorted(c for c, o in fetch.OVERRIDES.items() if not o["inForce"])
    vals = " ".join(fetch.lit(c) for c in off)
    edges += sparql("edges-overridden", f"""SELECT DISTINCT ?sc ?p ?tc WHERE {{
  VALUES ?tc {{ {vals} }} ?t cdm:resource_legal_id_celex ?tc .
  ?s cdm:resource_legal_in-force {TRUE} ; cdm:resource_legal_id_celex ?sc .
  FILTER(REGEX(STR(?sc), {SCOPE}))
  VALUES ?p {{ cdm:work_cites_work cdm:resource_legal_amends_resource_legal }}
  ?s ?p ?t }}""")

    repeals = paged("repeals", "?wc ?p ?rc ?rif", f"""
  ?w cdm:resource_legal_in-force {FALSE} ; cdm:resource_legal_id_celex ?wc .
  FILTER(STRSTARTS(STR(?wc), "3"))
  VALUES ?p {{ cdm:resource_legal_repeals_resource_legal cdm:resource_legal_implicitly_repeals_resource_legal }}
  ?r ?p ?w . ?r cdm:resource_legal_id_celex ?rc .
  OPTIONAL {{ ?r cdm:resource_legal_in-force ?rif }}""", "?wc")
    return sources, src_rep, edges, repeals


def flags(celexes):
    """In-force flags of a few acts (those outside the bulk queries)."""
    out = {}
    for batch in fetch.chunks(sorted(celexes), 100):
        vals = " ".join(fetch.lit(c) for c in batch)
        key = hashlib.sha1(vals.encode()).hexdigest()[:8]
        for r in sparql(f"flags-{key}", f"""SELECT ?c ?if WHERE {{ VALUES ?c {{ {vals} }}
  ?w cdm:resource_legal_id_celex ?c . OPTIONAL {{ ?w cdm:resource_legal_in-force ?if }} }}"""):
            out[r["c"]] = r.get("if") in ("1", "true")
    return out


def titles(celexes):
    out = {}
    for batch in fetch.chunks(sorted(celexes), 80):
        vals = " ".join(fetch.lit(c) for c in batch)
        key = hashlib.sha1(vals.encode()).hexdigest()[:8]
        for r in sparql(f"titles-{key}", f"""SELECT ?c ?title WHERE {{ VALUES ?c {{ {vals} }}
  ?w cdm:resource_legal_id_celex ?c .
  ?e cdm:expression_belongs_to_work ?w ;
     cdm:expression_uses_language <http://publications.europa.eu/resource/authority/language/ENG> ;
     cdm:expression_title ?title }}"""):
            out.setdefault(r["c"], r["title"])
    return out


# ---------------------------------------------------------------- texts

def act_text(celex):
    """English text of an act, one block per line: reuses the per-domain cache of fetch.py
    (tools/crossref/data/text) and stores new texts under tools/crossref/data/all/text."""
    old = os.path.join(HERE, "data", "text", f"{celex}.txt.gz")
    if os.path.exists(old) and not REFRESH:
        with gzip.open(old, "rb") as f:
            return f.read().decode().split("\n")
    path = os.path.join(DATA, "text", f"{celex}.txt.gz")
    miss = os.path.join(DATA, "text", f"{celex}.missing")
    if os.path.exists(miss) and not REFRESH:
        raise LookupError(f"no English text for {celex} (cached failure)")
    url = f"http://publications.europa.eu/resource/celex/{urllib.parse.quote(celex)}"

    def fn():
        log(f"  text {celex}")
        try:
            raw = get(url, {"Accept": "application/xhtml+xml, text/html;q=0.9",
                            "Accept-Language": "eng"}).decode("utf-8", "replace")
        except Exception:
            os.makedirs(os.path.dirname(miss), exist_ok=True)
            open(miss, "w").close()
            raise
        return "\n".join(fetch.xhtml_lines(raw)).encode()

    return cached(path, fn).decode().split("\n")


def has_text(celex):
    return (os.path.exists(os.path.join(HERE, "data", "text", f"{celex}.txt.gz")) or
            os.path.exists(os.path.join(DATA, "text", f"{celex}.txt.gz")))


fetch.act_text = act_text  # find_clauses reads texts through this name


def number_patterns(celex):
    """Regexes for the ways the number of `celex` is written in a text, by act type:
    before 2015, regulations are numbered 1234/2007 or 1612/68 and directives and decisions
    2007/64 or 95/46; from 2015 every act is numbered 2016/679."""
    m = re.match(r"3(\d{4})([A-Z])(\d{4})$", celex)
    if not m:
        return []
    year, typ, num = m.group(1), m.group(2), str(int(m.group(3)))
    yy = year[2:]
    if int(year) >= 2015:
        ids = [f"{year}/{num}"]
    elif typ == "R":
        ids = [f"{num}/{year}", f"{num}/{yy}"]
    else:
        ids = [f"{year}/{num}", f"{yy}/{num}"]
    return [re.compile(r"(?<![\d/])" + re.escape(s) + r"(?![\d]|/\d)") for s in ids]


# Sentence openings of correspondence clauses. fetch.py accepts only sentences starting with
# "References" or "Any references"; the bulk run also accepts "The reference(s) made to",
# "All references", "Citations and references" and a leading "With regard to ...," (opt-outs),
# which are common in older acts and in acts with territorial opt-outs (e.g. Art. 73 of
# Regulation (EU) 2021/2303: "With regard to the Member States bound by this Regulation,
# references to the repealed Regulation shall be construed as references to this Regulation").
OPENING = re.compile(r"(With regard to [^,]{1,120}, )?(The |All |Any )?(citations and )?references?\b", re.I)


def find_clauses_ext(celex, repealed):
    """fetch.find_clauses with the wider sentence openings of OPENING (same clause pattern,
    same attribution of the clause to the acts repealed by `celex`)."""
    clauses = []
    art, para = None, None
    for line in act_text(celex):
        m = re.fullmatch(r"Article (\d+[a-z]?)", line)
        if m:
            art, para = m.group(1), None
            continue
        m = re.match(r"^\(?(\d+)[.)]( |$)", line)
        if m and art:
            para = m.group(1)
        if art is None or not fetch.CLAUSE.search(line):
            continue
        for sent in re.split(r"(?<=\.) (?=[A-Z])", line):
            sent = re.sub(r"^\(?\d+[.)] ", "", sent)
            if not fetch.CLAUSE.search(sent) or not OPENING.match(sent):
                continue
            # "References made in this Regulation to ... shall be understood as being made to
            # those Regulations as they were in force": internal references only, no redirection
            if re.search(r"\breferences? (made )?in this (Regulation|Directive|Decision)\b", sent, re.I):
                continue
            generic = re.search(r"\brepealed (Directives?|Regulations?|Decisions?|Framework Decisions?|acts)\b|\bacts repealed\b", sent, re.I)
            covered = [r for r in repealed
                       if generic or any(re.search(r"(?<![\d/])" + re.escape(x) + r"(?!\d|/\d)", sent)
                                         for x in fetch.short_ids(r))]
            if covered:
                ref = f"Art. {art}" + (f"({para})" if para else "")
                clauses.append({"act": celex, "article": ref, "covers": covered, "text": sent})
    return clauses


ADOPTED = re.compile(r"(HAVE|HAS) (ADOPTED|DECIDED)|HAS ADOPTED|HAVE DECIDED|HAS DECIDED", re.I)
FOOTNOTE = re.compile(r"^\(\s*\d+\s*\)\s*(OJ|See|Not yet|Commission|Council|Regulation|Directive|Decision|Recitals?|Implementing|Delegated)\b")


def locate(source, target):
    """Where the number of `target` occurs in the English text of `source`: 'operative' if in
    the enacting terms or annexes, 'preamble' if only in citations, recitals or footnotes,
    'absent' if nowhere, 'unknown' if the text or the number format is unavailable."""
    pats = number_patterns(target)
    if not pats:
        return "unknown", []
    try:
        lines = act_text(source)
    except Exception:
        return "unknown", []
    start = next((i for i, l in enumerate(lines) if ADOPTED.search(l) and len(l) < 120 and
                  l.upper() == l), None)
    hits = [(i, l) for i, l in enumerate(lines) if any(p.search(l) for p in pats)]
    if not hits:
        return "absent", []
    if start is None:
        return "unknown", [l[:300] for _, l in hits[:3]]
    oper = [l for i, l in hits if i > start and not FOOTNOTE.match(l)]
    if oper:
        return "operative", [l[:300] for l in oper[:3]]
    return "preamble", [l[:300] for _, l in hits[:3]]


# ---------------------------------------------------------------- 2. classification

def main():
    t0 = time.time()
    sources, src_rep, edge_rows, repeal_rows = load()
    log(f"{len(sources)} in-force acts, {len(edge_rows)} edge rows, {len(repeal_rows)} repeal rows")

    # acts: inForce flag and repealers, as in fetch.py
    acts = {}

    def act(c):
        return acts.setdefault(c, {"inForce": None, "repealers": {}})

    for c in sources:
        act(c)["inForce"] = True
    for r in edge_rows:
        a = act(r["tc"])
        if a["inForce"] is None:
            a["inForce"] = False
    for r in repeal_rows:
        a = act(r["wc"])
        a["inForce"] = False
        ex = REPEAL_P[short(r["p"])]
        a["repealers"][r["rc"]] = a["repealers"].get(r["rc"], False) or ex
        if r["rc"] not in acts or acts[r["rc"]]["inForce"] is None:
            act(r["rc"])["inForce"] = r.get("rif") in ("1", "true")
    # overrides: correct flags and successors; successors must be known too
    for c, o in fetch.OVERRIDES.items():
        a = act(c)
        a["inForce"] = o["inForce"]
        a["successor"] = o.get("repealedBy")
        a["invalidatedBy"] = o.get("invalidatedBy")
    extra = {o.get("repealedBy") for o in fetch.OVERRIDES.values()} - {None}
    for c, f in flags({c for c in extra if acts.get(c, {}).get("inForce") is None}).items():
        act(c)["inForce"] = f
    for c in extra:
        if act(c)["inForce"] is None:
            acts[c]["inForce"] = False

    def repealed_by(c):
        a = acts.get(c)
        if a is None:
            return None
        if a.get("successor"):
            return a["successor"]
        if a["inForce"] or not a["repealers"]:
            return None
        explicit = sorted(r for r, ex in a["repealers"].items() if ex)
        return (explicit or sorted(a["repealers"]))[-1]

    def chain(c):
        out, seen = [], {c}
        r = repealed_by(c)
        while r and r in acts and r not in seen:
            out.append(r)
            seen.add(r)
            r = repealed_by(r)
        return out

    kinds = {"work_cites_work": "cites", "resource_legal_amends_resource_legal": "amends"}
    edges = sorted({(r["sc"], kinds[short(r["p"])], r["tc"]) for r in edge_rows
                    if r["sc"] != r["tc"]})
    dangling = [e for e in edges if acts.get(e[0], {}).get("inForce") and
                acts.get(e[2], {}).get("inForce") is False]
    log(f"{len(dangling)} dangling references")

    clauses = {}  # repealer -> list of clauses (fetched lazily)
    clause_status = {}  # repealer -> "scanned" | "no text" | "not fetched"

    def step_clause(repealed, repealer):
        for cl in clauses.get(repealer, []):
            if repealed in cl["covers"]:
                return cl
        return None

    def status(e):
        """Mirror of EuLaw.CrossRef.statusOf."""
        s, k, t = e
        if k == "amends":
            return ("spentAmendment",)
        inv = acts[t].get("invalidatedBy")
        if inv:
            return ("invalidated", inv)
        ch = chain(t)
        if not ch:
            return ("noSuccessor",)
        last = ch[-1]
        if last == s:
            return ("supersededBySource",)
        links = list(zip([t] + ch, ch))
        steps = [step_clause(a, r) for a, r in links]
        if all(steps) and acts[last]["inForce"]:
            return ("covered", steps)
        return ("replacedWithoutClause", last)

    def covered(st):
        return st[0] in ("covered", "spentAmendment", "supersededBySource")

    # repealed acts per repealer (the clause pattern only attributes a clause to acts the
    # act containing it repealed, as in fetch.py)
    repealed_of = {}
    for c in acts:
        r = repealed_by(c)
        if r:
            repealed_of.setdefault(r, []).append(c)

    def scan(r):
        if r in clause_status:
            return
        try:
            clauses[r] = find_clauses_ext(r, sorted(repealed_of.get(r, [])))
            clause_status[r] = "scanned"
        except Exception as ex:
            log(f"  no text for {r}: {ex}")
            clauses[r] = []
            clause_status[r] = "no text"

    # stage 1: dangling references; stage 2: statuses decidable without any text
    stages = {"in-force acts in scope": len(sources),
              "edge rows to acts flagged not in force": len(edge_rows),
              "dangling references": len(dangling)}
    pre = {e: status(e) for e in dangling}  # with no clauses known yet
    by = lambda st: sum(1 for e in dangling if pre[e][0] == st)  # noqa: E731
    stages["spent amending provisions (kind amends)"] = by("spentAmendment")
    stages["repeal chain ends at the citing act"] = by("supersededBySource")
    stages["target annulled or declared invalid (override)"] = by("invalidated")
    stages["target without recorded successor"] = by("noSuccessor")
    stages["target with successor (clause needed)"] = by("replacedWithoutClause")

    # stage 3: correspondence clauses, scanning repealers on the chains of references that
    # need one, most-used first link first, up to MAX_REPEALER_TEXTS acts
    need = [e for e in dangling if pre[e][0] == "replacedWithoutClause"]
    weight = {}
    for e in need:
        for a, r in zip([e[2]] + chain(e[2]), chain(e[2])):
            weight[r] = weight.get(r, 0) + 1
    order = sorted(weight, key=lambda r: (-weight[r], r))
    budget = MAX_REPEALER_TEXTS
    for r in order:
        cached_already = has_text(r)
        if not cached_already and budget <= 0:
            clause_status.setdefault(r, "not fetched")
            continue
        if not cached_already:
            budget -= 1
        scan(r)
    final = {e: status(e) for e in dangling}
    found = [e for e in need if covered(final[e])]
    stages["repealers on candidate chains"] = len(order)
    stages["repealer texts scanned"] = sum(1 for r in order if clause_status.get(r) == "scanned")
    stages["repealer texts unavailable"] = sum(1 for r in order if clause_status.get(r) == "no text")
    stages["repealer texts not fetched (cap)"] = sum(1 for r in order if clause_status.get(r) == "not fetched")
    stages["covered by correspondence clauses"] = len(found)
    uncovered = [e for e in dangling if not covered(final[e])]
    stages["not covered (checker output)"] = len(uncovered)

    # stage 4: automatic triage of the uncovered references
    today = "2026-12-10"
    partial = {}
    for r in src_rep:
        if short(r["p"]) == "resource_legal_repeals_resource_legal":
            partial.setdefault(r["sc"], set()).add(r["rc"])
    expired = {c for c, eovs in sources.items()
               if any(d < today for d in eovs) and not any(d >= today for d in eovs)}
    tl = titles({e[0] for e in uncovered} | {e[2] for e in uncovered})
    amending = re.compile(r"\b(of|dated)\s+\d{1,2}\s+\w+\s+\d{4},?\s+(amending|correcting|repealing|"
                          r"derogating from|extending|prolonging|suspending)\b", re.I)
    override_targets = {c for c, o in fetch.OVERRIDES.items()}
    triage = {}
    for e in uncovered:
        s, k, t = e
        st = final[e]
        if s in partial:
            triage[e] = "source partly repealed (CELLAR records an explicit repeal of it)"
        elif s in expired:
            triage[e] = "source past its end of validity (stale in-force flag)"
        elif amending.search(tl.get(s, "")):
            triage[e] = "source is an amending, repealing, derogating or extending act"
        elif not re.match(r"3\d{4}[RLDF]", t):
            triage[e] = "cited act is not a regulation, directive or decision (recommendation, agreement, guideline, budget, EEA act, etc.)"
        elif t in HORIZONTAL:
            triage[e] = "covered by a horizontal rule"
        elif t in override_targets or s in override_targets:
            triage[e] = "act with a reviewed metadata override (already reported)"
        elif st[0] == "invalidated":
            triage[e] = "target annulled or declared invalid"
        elif st[0] == "replacedWithoutClause" and any(
                clause_status.get(r) in ("no text", "not fetched") for r in chain(t)):
            triage[e] = "clause check incomplete (repealer text unavailable or not fetched)"
        else:
            triage[e] = None  # candidate
    cands = [e for e in uncovered if triage[e] is None]
    for reason in sorted({v for v in triage.values() if v}):
        stages[f"triage: {reason}"] = sum(1 for v in triage.values() if v == reason)
    stages["candidates after triage"] = len(cands)

    # stage 5: locate the citation in the citing act (operative text or preamble), for the
    # candidates of the sources with fewest candidates first (cheap, diverse), up to the cap
    per_source = {}
    for e in cands:
        per_source.setdefault(e[0], []).append(e)
    rng = random.Random(20261210)
    srcs = sorted(per_source)
    rng.shuffle(srcs)
    budget = MAX_CITING_TEXTS
    where = {}
    for s in srcs:
        if not has_text(s):
            if budget <= 0:
                for e in per_source[s]:
                    where[e] = ("not fetched", [])
                continue
            budget -= 1
        for e in per_source[s]:
            where[e] = locate(s, e[2])
    for w in ("operative", "preamble", "absent", "unknown", "not fetched"):
        stages[f"location: {w}"] = sum(1 for e in cands if where[e][0] == w)
    oper = [e for e in cands if where[e][0] == "operative"]

    tl.update(titles({x for e in oper for x in chain(e[2])} - set(tl)))

    def row(e):
        st = final[e]
        return {"source": e[0], "kind": e[1], "target": e[2],
                "sourceTitle": tl.get(e[0], ""), "targetTitle": tl.get(e[2], ""),
                "status": st[0], "replacement": chain(e[2])[-1] if chain(e[2]) else None,
                "chain": chain(e[2]), "triage": triage.get(e), "location": where.get(e, (None,))[0],
                "lines": where.get(e, (None, []))[1]}

    os.makedirs(DATA, exist_ok=True)
    elapsed = round(time.time() - t0)
    with open(os.path.join(DATA, "summary.json"), "w") as f:
        json.dump({"date": today, "stages": list(stages.items()),
                   "caps": {"newRepealerTexts": MAX_REPEALER_TEXTS, "newCitingTexts": MAX_CITING_TEXTS}, "requests": stats["requests"],
                   "seconds": elapsed,
                   "horizontal": HORIZONTAL,
                   "uncovered": [row(e) for e in uncovered]}, f, indent=1, sort_keys=True)
    with open(os.path.join(DATA, "candidates.tsv"), "w", newline="") as f:
        w = csv.writer(f, delimiter="\t")
        w.writerow(["source", "kind", "target", "status", "replacement", "source title",
                    "target title", "first operative line"])
        for e in oper:
            r = row(e)
            w.writerow([r["source"], r["kind"], r["target"], r["status"], r["replacement"] or "",
                        r["sourceTitle"][:150], r["targetTitle"][:150],
                        (r["lines"] or [""])[0][:300]])

    write_lean(oper, dangling, final, acts, chain, repealed_by, clauses, tl, rng)
    for k, v in stages.items():
        log(f"{v:>8}  {k}")
    log(f"{stats['requests']} HTTP requests, {elapsed} s")


# ---------------------------------------------------------------- 4. Lean data

def lean_status(st):
    k = st[0]
    if k == "covered":
        return ".covered [" + ", ".join(
            f"⟨⟨{fetch.lean_str(cl['act'])}⟩, {fetch.lean_str(cl['article'])}, "
            f"[{', '.join(f'⟨{fetch.lean_str(x)}⟩' for x in cl['covers'])}], "
            f"{fetch.lean_str(cl['text'])}⟩" for cl in st[1]) + "]"
    if k == "replacedWithoutClause":
        return f".replacedWithoutClause ⟨{fetch.lean_str(st[1])}⟩"
    if k == "invalidated":
        return f".invalidated {fetch.lean_str(st[1])}"
    return "." + k


def write_lean(oper, dangling, final, acts, chain, repealed_by, clauses, tl, rng):
    oper_set = set(oper)
    others = [e for e in dangling if e not in oper_set]
    sample = sorted(rng.sample(others, min(LEAN_SAMPLE, len(others))))
    edges = sorted(oper_set) + sample
    celexes = set()
    for s, _, t in edges:
        celexes |= {s, t} | set(chain(t))
    missing = set(tl)
    tl.update(titles(celexes - missing))
    # every clause of each repealer used, in text order, so that the first match of
    # `stepClause` in Lean is the first match of `step_clause` in Python
    reps = []
    for e in edges:
        st = final[e]
        if st[0] == "covered":
            reps += [cl["act"] for cl in st[1] if cl["act"] not in reps]
    used = [cl for r in reps for cl in clauses[r]]
    # a clause only covers acts of the dataset repealed by the act containing it
    def clause_lean(cl):
        cov = [x for x in cl["covers"] if x in celexes and repealed_by(x) == cl["act"]]
        return {**cl, "covers": cov}
    used = [clause_lean(cl) for cl in used]
    out = ["import EuLawLean.CrossRef.Basic", "", "/-!",
           "# Cross-reference data for all EU legislation in force (generated, preliminary)", "",
           "Generated by `tools/crossref/all.py`. The bulk computation over the ~35 000 regulations,",
           "directives and decisions in force is done in Python with the semantics of",
           "`EuLaw.CrossRef.statusOf`; this file holds only (1) the operative candidates left after",
           "the automatic triage and (2) a random sample of the other dangling references, with",
           "the acts of their repeal chains and the correspondence clauses used. `expected` is the",
           "status computed by Python for each citation; `Report/All.lean` checks at build time",
           "that the Lean checker computes the same. Do not edit by hand.", "-/", "",
           "namespace EuLaw.CrossRef.Data.All", ""]
    out.append("/-- Citing acts of the dataset (the sources of the citations). -/")
    out.append("def seeds : List Celex := [" + ", ".join(
        f"⟨{fetch.lean_str(c)}⟩" for c in sorted({e[0] for e in edges})) + "]")
    out += ["", "/-- Acts: citing acts, cited acts and the acts of their repeal chains. -/",
            "def acts : List Act := ["]
    rows = []
    for c in sorted(celexes):
        a = acts[c]
        rb = repealed_by(c)
        inv = (f", invalidatedBy := some {fetch.lean_str(a['invalidatedBy'])}"
               if a.get("invalidatedBy") else "")
        rows.append(f"  {{ celex := ⟨{fetch.lean_str(c)}⟩, title := "
                    f"{fetch.lean_str(fetch.short_title(tl.get(c, '')))},\n"
                    f"    inForce := {'true' if a['inForce'] else 'false'}, repealedBy := "
                    f"{f'some ⟨{fetch.lean_str(rb)}⟩' if rb else 'none'}{inv} }}")
    out.append(",\n".join(rows))
    out += ["]", "", "/-- Operative candidates, then the random sample of other references. -/",
            "def citations : List Citation := ["]
    out.append(",\n".join(f"  ⟨⟨{fetch.lean_str(s)}⟩, ⟨{fetch.lean_str(t)}⟩, .{k}⟩"
                          for s, k, t in edges))
    out += ["]", "", f"/-- Number of operative candidates at the head of `citations`. -/",
            f"def candidateCount : Nat := {len(set(oper))}", "",
            "/-- Correspondence clauses used by the sampled references. -/",
            "def clauses : List CorrespondenceClause := ["]
    out.append(",\n".join(
        f"  {{ act := ⟨{fetch.lean_str(cl['act'])}⟩, article := {fetch.lean_str(cl['article'])},\n"
        f"    covers := [{', '.join(f'⟨{fetch.lean_str(x)}⟩' for x in cl['covers'])}],\n"
        f"    text := {fetch.lean_str(cl['text'])} }}" for cl in used))
    out += ["]", "", "/-- The status computed by `tools/crossref/all.py` for each citation. -/",
            "def expected : List Status := ["]
    exp = []
    for e in edges:
        st = final[e]
        if st[0] == "covered":
            st = ("covered", [clause_lean(cl) for cl in st[1]])
        exp.append("  " + lean_status(st))
    out.append(",\n".join(exp))
    out += ["]", "",
            "def domain : Domain := ⟨\"All EU legislation in force (operative candidates and "
            "sample)\", seeds, acts, citations, clauses⟩", "",
            "end EuLaw.CrossRef.Data.All", ""]
    with open(LEAN_OUT, "w") as f:
        f.write("\n".join(out))
    log(f"Lean: {len(celexes)} acts, {len(edges)} citations, {len(used)} clauses -> {LEAN_OUT}")


if __name__ == "__main__":
    main()
