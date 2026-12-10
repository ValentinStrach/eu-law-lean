"""Fetch cross-reference metadata for EU law domains from the Publications Office.

Data sources (both from the Publications Office of the EU):
  * CELLAR SPARQL endpoint, https://publications.europa.eu/webapi/rdf/sparql
    CDM properties used:
      cdm:resource_legal_id_celex                      CELEX number
      cdm:resource_legal_in-force                      in-force flag ("1"/"0")
      cdm:resource_legal_date_end-of-validity          end of validity
      cdm:expression_title (language ENG)              English title
      cdm:work_cites_work                              citation
      cdm:resource_legal_amends_resource_legal         amendment
      cdm:resource_legal_repeals_resource_legal        explicit repeal
      cdm:resource_legal_implicitly_repeals_resource_legal  implicit repeal
  * CELLAR content negotiation, http://publications.europa.eu/resource/celex/<CELEX>
    (English XHTML of the act, cached as extracted plain text), used to locate
    correspondence clauses
    ("references to the repealed ... shall be construed as references to ...").

Known metadata errors are corrected by the reviewed overrides in
tools/crossref/overrides.json (each with a reason and a source URL).

Every raw response is cached under tools/crossref/data/ so reruns are offline.
Run from the repository root:   python3 -I tools/crossref/fetch.py [domain ...]
(default: every domain in DOMAINS). Use --refresh to ignore the cache.
Output: EuLawLean/CrossRef/Data/<Domain>.lean and tools/crossref/data/summary-<domain>.json
Python 3 standard library only.
"""

import gzip
import hashlib
import html
import json
import os
import re
import sys
import time
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
DATA = os.path.join(HERE, "data")
OUT_DIR = os.path.join(ROOT, "EuLawLean", "CrossRef", "Data")
ENDPOINT = "https://publications.europa.eu/webapi/rdf/sparql"
REFRESH = "--refresh" in sys.argv

# EU digital law. CELEX numbers of the source acts.
DIGITAL = [
    "32016R0679",  # GDPR
    "31995L0046",  # Data Protection Directive (repealed by the GDPR)
    "32002L0058",  # ePrivacy Directive
    "32022R2065",  # Digital Services Act
    "32022R1925",  # Digital Markets Act
    "32024R1689",  # AI Act
    "32023R2854",  # Data Act
    "32022L2555",  # NIS2 Directive
    "32016L1148",  # NIS Directive (repealed by NIS2)
    "32014R0910",  # eIDAS Regulation
    "32024R1183",  # European Digital Identity Framework (amends eIDAS)
    "32000L0031",  # E-Commerce Directive
    "32022R0868",  # Data Governance Act
    "32019R0881",  # Cybersecurity Act
    "32016L0680",  # Law Enforcement Directive
    "32018R1725",  # Data protection by Union institutions
    "32018L1972",  # European Electronic Communications Code
    "32019L1024",  # Open Data Directive
    "32019R1150",  # Platform-to-business Regulation
    "32024R2847",  # Cyber Resilience Act
]

# EU consumer law.
CONSUMER = [
    "32011L0083",  # Consumer Rights Directive
    "32019L0770",  # Digital Content Directive
    "32019L0771",  # Sale of Goods Directive
    "32005L0029",  # Unfair Commercial Practices Directive
    "31993L0013",  # Unfair Contract Terms Directive
    "31998L0006",  # Price Indication Directive
    "32023L2225",  # Consumer Credit Directive (repeals 2008/48 from 20 Nov 2026)
    "32024L2853",  # Product Liability Directive (repeals 85/374 from 9 Dec 2026)
    "32019L2161",  # Omnibus Directive (better enforcement and modernisation)
    "32017R2394",  # Consumer Protection Cooperation Regulation
    "32020L1828",  # Representative Actions Directive
    "32015L2302",  # Package Travel Directive
    "32002L0065",  # Distance marketing of financial services (repealed by 2023/2673)
    "32023L2673",  # Financial services contracts concluded at a distance (amends 2011/83)
]

# EU passenger rights and carrier liability.
TRANSPORT = [
    "32004R0261",  # Air passenger rights
    "32026R2202",  # Amendment of 261/2004
    "32007R1371",  # Rail passenger rights (repealed by 2021/782)
    "32021R0782",  # Rail passenger rights (recast)
    "32010R1177",  # Sea and inland waterway passenger rights
    "32011R0181",  # Bus and coach passenger rights
    "32006R1107",  # Air passengers with reduced mobility
    "31997R2027",  # Air carrier liability in the event of accidents
    "32004R0785",  # Insurance requirements for air carriers
]

# EU agriculture and fisheries law.
AGRICULTURE = [
    "32021R2115",  # CAP Strategic Plans Regulation
    "32021R2116",  # Horizontal CAP Regulation (financing, management, monitoring)
    "32013R1308",  # Common market organisation (CMO) Regulation
    "32021R2117",  # CAP reform amending the CMO and quality schemes regulations
    "32024R1468",  # CAP simplification of 2024 (amends 2021/2115 and 2021/2116)
    "32025R2649",  # CAP simplification of 2025 (amends 2021/2115 and others)
    "32018R0848",  # Organic production
    "32024R1143",  # Geographical indications and quality schemes (repeals 1151/2012)
    "32016R2031",  # Plant health
    "32017R0625",  # Official controls
    "32016R0429",  # Animal health law
    "32023R1115",  # Deforestation-free products
    "32019L0633",  # Unfair trading practices in the agricultural and food supply chain
    "32013R1380",  # Common fisheries policy
    "32009R1224",  # Fisheries control system
    "32023R2842",  # Fisheries control reform (amends 1224/2009)
    "32019R1241",  # Technical measures for fisheries
    "32021R1139",  # European Maritime, Fisheries and Aquaculture Fund
    "32008R1005",  # Illegal, unreported and unregulated (IUU) fishing
    "32017R2403",  # Fishing authorisations (external fishing fleets)
]

# name -> (module name, title, seeds)
DOMAINS = {
    "digital": ("Digital", "EU digital law", DIGITAL),
    "consumer": ("Consumer", "EU consumer law", CONSUMER),
    "transport": ("Transport", "EU passenger rights", TRANSPORT),
    "agriculture": ("Agriculture", "EU agriculture and fisheries law", AGRICULTURE),
}

with open(os.path.join(HERE, "overrides.json")) as f:
    OVERRIDES = {o["celex"]: o for o in json.load(f)["acts"]}

CDM = "http://publications.europa.eu/ontology/cdm#"
XSD_STRING = "<http://www.w3.org/2001/XMLSchema#string>"
PREFIX = f"PREFIX cdm: <{CDM}>\n"
KINDS = {
    "work_cites_work": "cites",
    "resource_legal_amends_resource_legal": "amends",
    "resource_legal_repeals_resource_legal": "repeals",
    "resource_legal_implicitly_repeals_resource_legal": "implicitlyRepeals",
}


def cached(path, fetch):
    """Return bytes from the gzip cache at `path`, fetching them if needed."""
    if os.path.exists(path) and not REFRESH:
        with gzip.open(path, "rb") as f:
            return f.read()
    body = fetch()
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with gzip.open(path, "wb") as f:
        f.write(body)
    return body


def http_get(url, headers, tries=3):
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=120) as r:
                return r.read()
        except Exception as e:  # network hiccup: retry a few times
            if i == tries - 1:
                raise
            print(f"  retry after error: {e}", file=sys.stderr)
            time.sleep(3 * (i + 1))


def sparql(name, query):
    key = hashlib.sha1(query.encode()).hexdigest()[:12]
    path = os.path.join(DATA, "sparql", f"{name}-{key}.json.gz")

    def fetch():
        url = ENDPOINT + "?" + urllib.parse.urlencode({"query": PREFIX + query})
        return http_get(url, {"Accept": "application/sparql-results+json"})

    rows = json.loads(cached(path, fetch))["results"]["bindings"]
    return [{k: v["value"] for k, v in r.items()} for r in rows]


def lit(celex):
    return f'"{celex}"^^{XSD_STRING}'


def chunks(xs, n):
    for i in range(0, len(xs), n):
        yield xs[i : i + n]


def outgoing(celex):
    """Citation, amendment and repeal edges of one act."""
    values = " ".join("cdm:" + p for p in KINDS)
    q = f"""SELECT DISTINCT ?p ?tc WHERE {{
  ?w cdm:resource_legal_id_celex {lit(celex)} .
  VALUES ?p {{ {values} }}
  ?w ?p ?t . ?t cdm:resource_legal_id_celex ?tc }}"""
    return [(KINDS[r["p"].split("#")[1]], r["tc"]) for r in sparql(f"out-{celex}", q)]


def metadata(celexes):
    """Title, in-force flag, end of validity and repealers of a batch of acts."""
    vals = " ".join(lit(c) for c in celexes)
    q = f"""SELECT ?c ?if ?eov ?title ?rc ?rp WHERE {{
  VALUES ?c {{ {vals} }}
  ?w cdm:resource_legal_id_celex ?c .
  OPTIONAL {{ ?w cdm:resource_legal_in-force ?if }}
  OPTIONAL {{ ?w cdm:resource_legal_date_end-of-validity ?eov }}
  OPTIONAL {{ ?e cdm:expression_belongs_to_work ?w ;
               cdm:expression_uses_language <http://publications.europa.eu/resource/authority/language/ENG> ;
               cdm:expression_title ?title }}
  OPTIONAL {{ VALUES ?rp {{ cdm:resource_legal_repeals_resource_legal cdm:resource_legal_implicitly_repeals_resource_legal }}
             ?r ?rp ?w . ?r cdm:resource_legal_id_celex ?rc }} }}"""
    key = hashlib.sha1(vals.encode()).hexdigest()[:8]
    return sparql(f"meta-{key}", q)


def act_text(celex):
    """Plain-text lines of the English XHTML of an act.

    The XHTML itself is not cached (some acts weigh tens of megabytes because of
    embedded maps); the cache keeps the extracted text, one block per line.
    """
    path = os.path.join(DATA, "text", f"{celex}.txt.gz")
    url = f"http://publications.europa.eu/resource/celex/{urllib.parse.quote(celex)}"

    def fetch():
        raw = http_get(url, {
            "Accept": "application/xhtml+xml, text/html;q=0.9",
            "Accept-Language": "eng",
        }).decode("utf-8", "replace")
        return "\n".join(xhtml_lines(raw)).encode()

    return cached(path, fetch).decode().split("\n")


def xhtml_lines(raw):
    raw = re.sub(r"(?is)<(script|style)[^>]*>.*?</\1>", " ", raw)
    raw = re.sub(r"(?is)<img[^>]*>", " ", raw)
    raw = re.sub(r"(?i)</?(p|div|td|tr|table|br|h\d|li)[^>]*>", "\n", raw)
    text = html.unescape(re.sub(r"<[^>]+>", " ", raw))
    lines = (re.sub(r"\s+", " ", l).strip() for l in text.split("\n"))
    return [l for l in lines if l]


def short_ids(celex):
    """Ways an act number is written in the text, e.g. 95/46, 2016/1148, 45/2001."""
    m = re.match(r"3(\d{4})[A-Z](\d{4})", celex)
    if not m:
        return []
    year, num = m.group(1), str(int(m.group(2)))
    yy = year[2:]
    return [f"{year}/{num}", f"{yy}/{num}", f"{num}/{year}", f"{num}/{yy}"]


CLAUSE = re.compile(r"(construed|understood|read) as (being )?(made to|(a )?references?)", re.I)

# Sentence openings of correspondence clauses: "References", "Any references", "The
# reference(s) made to", "All references", "Citations and references", optionally after a
# leading "With regard to ...," (territorial opt-outs, e.g. Art. 73 of Regulation (EU)
# 2021/2303: "With regard to the Member States bound by this Regulation, references to the
# repealed Regulation shall be construed as references to this Regulation").
OPENING = re.compile(r"(With regard to [^,]{1,120}, )?(The |All |Any )?(citations and )?references?\b", re.I)

# "References made in this Regulation to ... shall be understood as being made to those
# Regulations as they were in force" (e.g. Art. 154(3) of Regulation (EU) 2021/2115): internal
# references only, no redirection.
INTERNAL = re.compile(r"\breferences? (made )?in this (Regulation|Directive|Decision)\b", re.I)


def find_clauses(celex, repealed):
    """Correspondence clauses in act `celex` covering the acts it repealed."""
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
        if art is None or not CLAUSE.search(line):
            continue
        for sent in re.split(r"(?<=\.) (?=[A-Z])", line):
            sent = re.sub(r"^\(?\d+[.)] ", "", sent)
            if not CLAUSE.search(sent) or not OPENING.match(sent) or INTERNAL.search(sent):
                continue
            generic = re.search(r"\brepealed (Directives?|Regulations?|Decisions?|Framework Decisions?|acts)\b|\bacts repealed\b", sent, re.I)
            covered = [r for r in repealed
                       if generic or any(re.search(r"(?<![\d/])" + re.escape(s) + r"(?!\d|/\d)", sent)
                                         for s in short_ids(r))]
            if covered:
                ref = f"Art. {art}" + (f"({para})" if para else "")
                clauses.append({"act": celex, "article": ref, "covers": covered, "text": sent})
    return clauses


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def short_title(t):
    t = re.sub(r"\s+", " ", t or "").strip()
    return t if len(t) <= 160 else t[:157].rstrip() + "..."


def apply_override(a):
    """Correct the metadata of `a` with its reviewed override, if any."""
    o = OVERRIDES.get(a["celex"])
    if o:
        a["inForce"] = o["inForce"]
        a["successor"] = o.get("repealedBy")
        a["invalidatedBy"] = o.get("invalidatedBy")
        a["override"] = {k: o[k] for k in ("reason", "source", "effective") if k in o}


def run(domain):
    module, title, seeds = DOMAINS[domain]
    edges = []
    for c in seeds:
        print(f"edges of {c}", file=sys.stderr)
        edges += [(c, k, t) for k, t in outgoing(c)]
    # keep secondary legislation (sector 3), drop treaties and preparatory acts
    edges = sorted({e for e in edges if e[2].startswith("3") and e[2] != e[0]})

    universe = sorted(set(seeds) | {t for _, _, t in edges})
    acts = {}

    def load(celexes):
        for batch in chunks(sorted(celexes), 25):
            print(f"metadata batch of {len(batch)}", file=sys.stderr)
            for r in metadata(batch):
                a = acts.setdefault(r["c"], {"celex": r["c"], "title": "", "inForce": None,
                                             "eov": "", "repealers": {}})
                if r.get("title") and not a["title"]:
                    a["title"] = r["title"]
                if "if" in r:
                    a["inForce"] = r["if"] == "1"
                a["eov"] = r.get("eov", a["eov"])
                if "rc" in r:
                    explicit = r["rp"] == CDM + "resource_legal_repeals_resource_legal"
                    a["repealers"][r["rc"]] = a["repealers"].get(r["rc"], False) or explicit
            for c in batch:
                if c in acts:
                    apply_override(acts[c])

    load(universe)
    # acts unknown to CELLAR, or without an in-force flag (some recommendations and
    # communications), are dropped together with their edges
    unknown = sorted(c for c in universe if c not in acts or acts[c]["inForce"] is None)
    for c in unknown:
        acts.pop(c, None)
    if unknown:
        print(f"dropped (no in-force status): {' '.join(unknown)}", file=sys.stderr)
    edges = [e for e in edges if e[0] in acts and e[2] in acts]

    def repealed_by(a):
        if a.get("successor"):
            return a["successor"]
        if a["inForce"] or not a["repealers"]:
            return None
        explicit = sorted(r for r, ex in a["repealers"].items() if ex)
        # several repealers usually mean partial repeals; the latest act completed it
        return (explicit or sorted(a["repealers"]))[-1]

    # repealers must be in the dataset too (they may be outside the cited set), and so
    # must their own repealers, so that chains of repeals can be followed
    while True:
        missing = {repealed_by(a) for a in list(acts.values()) if repealed_by(a)} - set(acts)
        if not missing:
            break
        load(missing)

    # acts flagged in force although CELLAR records an explicit repeal of them: the flag
    # may be stale (e.g. a repeal that took effect after publication); review and add an
    # override if so
    suspect = sorted(c for c, a in acts.items() if a["inForce"] and "override" not in a
                     and any(a["repealers"].values()))
    for c in suspect:
        print(f"check: {c} flagged in force but repealed by "
              f"{' '.join(r for r, ex in acts[c]['repealers'].items() if ex)}", file=sys.stderr)

    # correspondence clauses: look into every act along the repeal chain of each
    # no-longer-in-force act that an in-force seed cites
    todo = [t for s, _, t in edges if acts[s]["inForce"] and not acts[t]["inForce"]]
    repealers = set()
    while todo:
        r = repealed_by(acts[todo.pop()])
        if r and r not in repealers:
            repealers.add(r)
            todo.append(r)
    clauses = []
    for r in sorted(repealers):
        repealed = sorted(c for c, a in acts.items() if repealed_by(a) == r)
        print(f"clauses of {r}", file=sys.stderr)
        try:
            clauses += find_clauses(r, repealed)
        except Exception as e:
            print(f"  no text for {r}: {e}", file=sys.stderr)

    with open(os.path.join(DATA, f"summary-{domain}.json"), "w") as f:
        json.dump({"acts": acts, "edges": edges, "clauses": clauses, "dropped": unknown,
                   "suspect": suspect}, f, indent=1, sort_keys=True)

    out = ["import EuLawLean.CrossRef.Basic",
           "",
           "/-!",
           f"# Cross-reference data for {title} (generated)",
           "",
           "Generated by `tools/crossref/fetch.py` from the CELLAR SPARQL endpoint of the",
           "Publications Office (metadata and citation edges) and from the English XHTML of",
           "the repealing acts (correspondence clauses), with the reviewed corrections of",
           "`tools/crossref/overrides.json`. Do not edit by hand.",
           "-/",
           "",
           f"namespace EuLaw.CrossRef.Data.{module}",
           "",
           f"/-- Source acts of the domain ({title}). -/",
           "def seeds : List Celex := [" + ", ".join(f"⟨{lean_str(c)}⟩" for c in seeds) + "]",
           "",
           "/-- Acts: the source acts, every act they cite, and the repealers of those acts. -/",
           "def acts : List Act := ["]
    rows = []
    for c in sorted(acts):
        a = acts[c]
        rb = repealed_by(a)
        row = ""
        if "override" in a:
            o = a["override"]
            row += f"  -- override: {o['reason']} ({o['source']})\n"
        inv = f", invalidatedBy := some {lean_str(a['invalidatedBy'])}" if a.get("invalidatedBy") else ""
        row += (f"  {{ celex := ⟨{lean_str(c)}⟩, title := {lean_str(short_title(a['title']))},\n"
                f"    inForce := {'true' if a['inForce'] else 'false'}, "
                f"repealedBy := {f'some ⟨{lean_str(rb)}⟩' if rb else 'none'}{inv} }}")
        rows.append(row)
    out.append(",\n".join(rows))
    out += ["]", "", "/-- Citation edges whose source is a source act. -/",
            "def citations : List Citation := ["]
    out.append(",\n".join(f"  ⟨⟨{lean_str(s)}⟩, ⟨{lean_str(t)}⟩, .{k}⟩" for s, k, t in edges))
    out += ["]", "",
            "/-- Correspondence clauses found in the text of the repealing acts. -/",
            "def clauses : List CorrespondenceClause := ["]
    out.append(",\n".join(
        f"  {{ act := ⟨{lean_str(cl['act'])}⟩, article := {lean_str(cl['article'])},\n"
        f"    covers := [{', '.join(f'⟨{lean_str(x)}⟩' for x in cl['covers'])}],\n"
        f"    text := {lean_str(cl['text'])} }}" for cl in clauses))
    out += ["]", "",
            f"def domain : Domain := ⟨{lean_str(title)}, seeds, acts, citations, clauses⟩",
            "", f"end EuLaw.CrossRef.Data.{module}", ""]
    os.makedirs(OUT_DIR, exist_ok=True)
    path = os.path.join(OUT_DIR, f"{module}.lean")
    with open(path, "w") as f:
        f.write("\n".join(out))
    print(f"{domain}: {len(acts)} acts, {len(edges)} edges, {len(clauses)} clauses -> {path}",
          file=sys.stderr)


def main():
    names = [a for a in sys.argv[1:] if not a.startswith("--")] or list(DOMAINS)
    for d in names:
        run(d)


if __name__ == "__main__":
    main()
