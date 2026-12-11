"""Check the hand-reviewed covered article lists against the Lean sources (offline).

For every act in tools/coverage/articles/*.json, every "covered" and "partly" article must
  - be in the act's article list (tools/coverage/data/articles/<CELEX>.json, or the "articles" of
    the entry when the act is not cached), and
  - be cited in at least one Lean file of the act's modules, as "Art. 5", "Article 5",
    "Art. 5(1)(a)", "Arts. 3, 5 and 7", "Arts. 2 to 5" or "Articles 2 and 3" (ids with letter
    suffixes such as "3a" are written as such; ranges expand over plain integers only).

The modules of an act are those of its MODELLED entry in coverage.py ("Sanctions/Terrorism" is
EuLawLean/Sanctions/Terrorism.lean; a bare name such as "GIR" in "Customs/Nomenclature, GIR" is in
the directory of the previous one; "Health/" is the whole directory; "Merger*" is a glob), plus
the matching ...Tests.lean and the directory's Tests.lean when present.

Prints every problem and exits 1 if there is any, 0 otherwise.
Usage: python3 -I tools/coverage/check_articles.py
"""

import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import articles  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(articles.HERE))
LEAN = os.path.join(ROOT, "EuLawLean")

ID = r"\d+[a-z]{0,3}\b"
# paragraph and point groups, also listed: "5(1)(a)", "4(7), (10)", "2(1) and (3)"
PARENS = r"(?:(?:\s?|\s*,\s*|\s+and\s+|\s+to\s+)\([0-9a-z]+\))*"
SINGLE_RE = re.compile(rf"\b(?:Art\.|Article)\s+({ID})")
LIST_RE = re.compile(rf"\b(?:Arts\.|Articles)\s+({ID}{PARENS}"
                     rf"(?:(?:\s*,\s*|\s+and\s+|\s+or\s+|\s*,\s+and\s+|\s+to\s+){ID}{PARENS})*)")
ITEM_RE = re.compile(rf"(\s+to\s+)?({ID})")


def module_files(spec):
    """(Lean files, unresolved names) of a MODELLED modules string."""
    files, missing, d = set(), [], ""
    for tok in (t.strip() for t in spec.split(",")):
        if not tok:
            continue
        if "/" in tok:
            d, name = tok.rsplit("/", 1)
        else:
            name = tok
        base = os.path.join(LEAN, d, name) if name else os.path.join(LEAN, d)
        if os.path.isdir(base):
            found = glob.glob(os.path.join(base, "**", "*.lean"), recursive=True)
        else:
            found = glob.glob(base + ".lean")
        if not found:
            missing.append(tok)
        for f in found:
            files.add(f)
            for t in (f[:-5] + "Tests.lean", os.path.join(os.path.dirname(f), "Tests.lean")):
                if os.path.exists(t):
                    files.add(t)
    return sorted(files), missing


def cited(text):
    """Set of article ids cited in a text."""
    text = " ".join(text.split())
    out = {m.group(1) for m in SINGLE_RE.finditer(text)}
    for m in LIST_RE.finditer(text):
        prev = None
        for to, aid in ITEM_RE.findall(re.sub(r"\([0-9a-z]+\)", "", m.group(1))):
            if to and prev and prev.isdigit() and aid.isdigit():
                out.update(str(n) for n in range(int(prev), int(aid) + 1))
            out.add(aid)
            prev = aid
    return out


def main():
    covered = articles.load_covered()
    modelled = articles.modelled()
    problems = []
    for celex in sorted(covered):
        entry = covered[celex]
        if os.path.exists(articles.cache_path(celex)):
            arts = articles.read_cache(celex)["articles"]
        else:
            arts = entry.get("articles") or []
            if not arts:
                problems.append(f"{celex}: no article list (run articles.py fetch {celex})")
        if celex not in modelled:
            problems.append(f"{celex}: not in MODELLED of coverage.py")
            continue
        files, missing = module_files(modelled[celex])
        if missing:
            problems.append(f"{celex}: no Lean file for {', '.join(missing)} in MODELLED")
        if not files:
            continue
        ids = set()
        for f in files:
            with open(f, encoding="utf-8") as fh:
                ids |= cited(fh.read())
        for kind in ("covered", "partly"):
            for a in entry.get(kind, []):
                if arts and a not in arts:
                    problems.append(f"{celex}: {kind} Art. {a} is not in the article list")
                if a not in ids:
                    problems.append(f"{celex}: {kind} Art. {a} is not cited in "
                                    f"{modelled[celex]}")
    for p in problems:
        print(p)
    n = len(covered)
    print(f"{n} acts checked, {len(problems)} problem(s)", file=sys.stderr)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
