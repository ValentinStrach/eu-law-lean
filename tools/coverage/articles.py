"""Article lists of modelled acts, and article-level coverage.

The denominator of article-level coverage is the list of articles in force of each act, read from
the latest consolidated version of the act on CELLAR, or from the original text when the act was
never consolidated. The numerator is the hand-reviewed lists under tools/coverage/articles/*.json
(format in tools/coverage/articles/README.md).

Consolidated versions: CELLAR works of type act_consolidated linked to the basic act by the CDM
property cdm:act_consolidated_based_on_resource_legal, with their date cdm:act_consolidated_date
(SPARQL endpoint https://publications.europa.eu/webapi/rdf/sparql). The latest version dated on
or before today is used (later ones only anticipate future amendments). The English text is
fetched from http://publications.europa.eu/resource/celex/<CELEX> (content negotiation, XHTML
for recent texts, HTML for old ones). Article headings are lines of their own reading "Article N"
(N an integer with an optional lower-case suffix); the article part ends at the first annex
heading. An article whose body is empty, a line of underscores or "deleted" is dropped.

Each result is cached as tools/coverage/data/articles/<CELEX>.json (plain JSON, committed), so
reruns are offline; --refresh refetches.

Usage:
  python3 -I tools/coverage/articles.py fetch <CELEX>... [--refresh]
  python3 -I tools/coverage/articles.py fetch --modelled [--refresh]
  python3 -I tools/coverage/articles.py summary [<CELEX>...]
"""

import ast
import glob
import html.parser
import json
import os
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
CACHE = os.path.join(HERE, "data", "articles")
COVERED = os.path.join(HERE, "articles")
ENDPOINT = "https://publications.europa.eu/webapi/rdf/sparql"
RESOURCE = "http://publications.europa.eu/resource/celex/"
HEADERS = {"Accept": "application/xhtml+xml, text/html;q=0.9", "Accept-Language": "eng"}
PAUSE = 1.0
TODAY = time.strftime("%Y-%m-%d")

stats = {"requests": 0}


def log(*a):
    print(*a, file=sys.stderr, flush=True)


def http_get(url, headers, tries=3):
    for i in range(tries):
        if stats["requests"]:
            time.sleep(PAUSE)
        stats["requests"] += 1
        try:
            req = urllib.request.Request(url, headers=headers)
            with urllib.request.urlopen(req, timeout=300) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if e.code == 404 or i == tries - 1:
                raise
            log(f"  retry after error: {e}")
        except Exception as e:
            if i == tries - 1:
                raise
            log(f"  retry after error: {e}")
        time.sleep(5 * (i + 1))


# ---------------------------------------------------------------- consolidated versions

def consolidated_versions(celexes):
    """{celex: [(date, consolidated celex), ...] sorted by date} for basic acts."""
    out = {c: [] for c in celexes}
    xs = sorted(celexes)
    for i in range(0, len(xs), 40):
        values = " ".join(f'"{c}"^^<http://www.w3.org/2001/XMLSchema#string>' for c in xs[i:i + 40])
        query = ("PREFIX cdm: <http://publications.europa.eu/ontology/cdm#>\n"
                 f"SELECT DISTINCT ?c ?cc ?d WHERE {{ VALUES ?c {{ {values} }}\n"
                 "?w cdm:resource_legal_id_celex ?c .\n"
                 "?v cdm:act_consolidated_based_on_resource_legal ?w ;\n"
                 "   cdm:resource_legal_id_celex ?cc ; cdm:act_consolidated_date ?d . }")
        url = ENDPOINT + "?" + urllib.parse.urlencode({"query": query})
        body = http_get(url, {"Accept": "application/sparql-results+json"})
        for r in json.loads(body)["results"]["bindings"]:
            out[r["c"]["value"]].append((r["d"]["value"][:10], r["cc"]["value"]))
    for c in out:
        out[c].sort()
    return out


# ---------------------------------------------------------------- HTML to lines

BLOCK = {"p", "div", "td", "th", "tr", "br", "li", "h1", "h2", "h3", "h4", "h5", "h6", "table",
         "dt", "dd", "hr", "body", "title"}


class Lines(html.parser.HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.lines, self.cur, self.skip = [], [], 0

    def flush(self):
        s = " ".join("".join(self.cur).split())
        if s:
            self.lines.append(s)
        self.cur = []

    def handle_starttag(self, tag, attrs):
        if tag in ("script", "style", "head"):
            self.skip += 1
        elif tag in BLOCK:
            self.flush()

    def handle_endtag(self, tag):
        if tag in ("script", "style", "head"):
            self.skip = max(0, self.skip - 1)
        elif tag in BLOCK:
            self.flush()

    def handle_data(self, d):
        if not self.skip:
            self.cur.append(d.replace("\xa0", " "))


def text_lines(body):
    p = Lines()
    p.feed(body.decode("utf-8", "replace"))
    p.close()
    p.flush()
    return p.lines


# Amendment markers of consolidated texts: ▼B, ▼M12, ►C1, ◄, ▼A1 ...
MARK_RE = re.compile(r"[▼►◄]\s*(?:[A-Z]{1,2}\d*)?")
HEAD_RE = re.compile(r"^Article\s+(\d+)\s*([a-z]{0,3})$", re.I)
# A heading-like line right after a list marker ("(a)", "1.", a dash) is a list item.
ITEM_RE = re.compile(r"^(\(?[0-9a-z]{1,4}[.)]|[\u2014\u2013-])$")
ANNEX_RE = re.compile(r"^(ANNEX|Annex|APPENDIX|CORRELATION TABLE)\b"
                      r"(\s+[IVXLC]+[a-z]?|\s+[A-Z0-9]+|\s*\d*)?\s*$")
DELETED_RE = re.compile(r"^[\s_\-\u2013\u2014.\u2026]*$"
                        r"|^[(\[]?(deleted|repealed|omitted)[)\]]?\.?$", re.I)


def clean(line):
    return " ".join(MARK_RE.sub(" ", line).split())


# Old HTML texts sometimes glue a heading to the end of the previous paragraph.
GLUED_RE = re.compile(r"^(.*[.;:])\s+(Article\s+\d+\s*[a-z]{0,3})$")


def parse_articles(lines):
    """(articles in force, deleted articles) from the text lines of an act."""
    out = []
    for x in map(clean, lines):
        m = GLUED_RE.match(x)
        out.extend(m.groups() if m else [x])
    lines = [x for x in out if x]
    heads = []  # (index, id)
    for i, x in enumerate(lines):
        m = HEAD_RE.match(x)
        if m and not (i and ITEM_RE.match(lines[i - 1])):
            heads.append((i, m.group(1) + m.group(2).lower()))
        elif heads and ANNEX_RE.match(x) and heads[-1][0] != i - 1:  # not a subtitle
            heads.append((i, None))
            break
    arts, deleted, seen = [], [], set()
    for k, (i, aid) in enumerate(heads):
        if aid is None:
            break
        if aid in seen:  # repeated heading: quoted or annexed text
            continue
        seen.add(aid)
        end = heads[k + 1][0] if k + 1 < len(heads) else len(lines)
        body = [x for x in lines[i + 1:end] if x]
        if not body or all(DELETED_RE.match(x) for x in body):
            deleted.append(aid)
        else:
            arts.append(aid)
    return arts, deleted


# ---------------------------------------------------------------- article lists (cached)

def cache_path(celex):
    return os.path.join(CACHE, f"{celex}.json")


def write_json(path, obj):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(obj, f, indent=2, ensure_ascii=False)
        f.write("\n")


def fetch(celexes, refresh=False, versions=None):
    """Fetch and cache the article lists of the given basic acts; returns {celex: result}."""
    todo = [c for c in celexes if refresh or not os.path.exists(cache_path(c))]
    out = {c: read_cache(c) for c in celexes if c not in todo}
    if not todo:
        return out
    if versions is None:
        log(f"  consolidated versions of {len(todo)} acts")
        versions = consolidated_versions(todo)
    for n, c in enumerate(todo, 1):
        cands = [cc for d, cc in reversed(versions.get(c, [])) if d <= TODAY][:2] + [c]
        res = None
        for v in cands:
            try:
                body = http_get(RESOURCE + v, HEADERS)
            except Exception as e:
                log(f"  {c}: {v} not fetched ({e})")
                continue
            arts, deleted = parse_articles(text_lines(body))
            if arts:
                res = {"version": v, "articles": arts, "deleted": deleted}
                break
            log(f"  {c}: no article headings in {v}")
        if res is None:
            log(f"  [{n}/{len(todo)}] {c}: FAILED")
            continue
        write_json(cache_path(c), res)
        out[c] = res
        log(f"  [{n}/{len(todo)}] {c}: {len(res['articles'])} articles from {res['version']}"
            + (f", {len(res['deleted'])} deleted" if res["deleted"] else ""))
    return out


def read_cache(celex):
    with open(cache_path(celex), encoding="utf-8") as f:
        return json.load(f)


def article_ids(celex, refresh=False):
    """{"version": CELEX of the text used, "articles": [ids in force], "deleted": [...]}."""
    return fetch([celex], refresh).get(celex)


# ---------------------------------------------------------------- covered lists

def load_covered():
    """Merge tools/coverage/articles/*.json; the same CELEX in two files is an error."""
    out, where = {}, {}
    for path in sorted(glob.glob(os.path.join(COVERED, "*.json"))):
        with open(path, encoding="utf-8") as f:
            data = json.load(f)
        for celex, entry in data.items():
            if celex in out and out[celex] != entry:
                raise SystemExit(f"error: conflicting entries for {celex} in "
                                 f"{where[celex]} and {os.path.basename(path)}")
            out[celex], where[celex] = entry, os.path.basename(path)
    return out


_covered = None


def summary(celex):
    """{"total", "covered", "partly", "complete", "version"} for an act with a covered list, or
    None. The cached article list is the denominator (offline: None if it is not cached)."""
    global _covered
    if _covered is None:
        _covered = load_covered()
    entry = _covered.get(celex)
    if entry is None or not os.path.exists(cache_path(celex)):
        return None
    ref = read_cache(celex)
    arts = ref["articles"]
    if entry.get("articles") is not None and entry["articles"] != arts:
        extra = [a for a in entry["articles"] if a not in arts]
        missing = [a for a in arts if a not in entry["articles"]]
        log(f"warning: {celex}: hand article list differs from {ref['version']}"
            + (f"; not in text: {', '.join(extra)}" if extra else "")
            + (f"; not in hand list: {', '.join(missing)}" if missing else ""))
    covered = [a for a in entry.get("covered", []) if a in arts]
    partly = [a for a in entry.get("partly", []) if a in arts and a not in covered]
    return {"total": len(arts), "covered": len(covered), "partly": len(partly),
            "complete": len(covered) == len(arts), "version": ref["version"]}


# ---------------------------------------------------------------- MODELLED keys (no import)

def modelled():
    """{celex: modules string} of the MODELLED dict in coverage.py, read with ast."""
    with open(os.path.join(HERE, "coverage.py"), encoding="utf-8") as f:
        tree = ast.parse(f.read())
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(getattr(t, "id", None) == "MODELLED"
                                                for t in node.targets):
            d = ast.literal_eval(node.value)
            return {k: v[1] for k, v in d.items()}
    raise SystemExit("error: MODELLED not found in coverage.py")


def main(argv):
    refresh = "--refresh" in argv
    args = [a for a in argv if not a.startswith("--")]
    if not args or args[0] not in ("fetch", "summary"):
        raise SystemExit(__doc__)
    if args[0] == "fetch":
        celexes = sorted(modelled()) if "--modelled" in argv else args[1:]
        if not celexes:
            raise SystemExit("error: no CELEX given")
        res = fetch(celexes, refresh)
        failed = [c for c in celexes if c not in res]
        log(f"{len(res)} acts cached, {stats['requests']} requests"
            + (f"; failed: {', '.join(failed)}" if failed else ""))
        return 1 if failed else 0
    celexes = args[1:] or sorted(load_covered())
    for c in celexes:
        print(c, json.dumps(summary(c)))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
