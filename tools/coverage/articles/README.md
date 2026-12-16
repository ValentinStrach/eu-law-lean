# Article-level coverage: shared conventions

Repo: /Users/valentin/Documents/Code/eu-law-lean. Goal: monitor, for every modelled act, which articles of the act in force are covered by the Lean formalisation.

## Article list of an act (the denominator)
- Source: the latest consolidated version of the act on CELLAR (CELEX 0YYYYTNNNN-YYYYMMDD), or the original text (3YYYYTNNNN) when the act was never consolidated. CELLAR serves HTML at http://publications.europa.eu/resource/celex/<CELEX> with headers "Accept: text/html" and "Accept-Language: eng" (follow redirects). EUR-Lex itself refuses scripts.
- Article ids are written as in the text: "1", "2", "2a", "15b" (no "Art." prefix, lower-case letter suffixes). Annexes are not articles.
- Articles shown as deleted in the consolidated text are excluded. Every other article counts, final provisions included.

## Covered articles (the numerator)
- An article is "covered" when its operative content is modelled in Lean: rules, conditions, thresholds, time limits, exceptions, and for procedural or final articles (entry into force, application dates, repeal, review, committee) their dates and effects. An article that is cited only for context is not covered.
- "partly": the article is modelled for some paragraphs or points but not its main content. Partly articles do not count as covered.
- Every covered or partly article must be cited in a docstring (or comment) of one of the act's Lean modules, as "Art. N", "Article N", "Arts. N and M", "Arts. N to M" or "Art. N(2)(a)".

## Data files
- tools/coverage/articles/<CELEX>.json, one file per act, so that pull requests on different acts never touch the same file (the tooling merges them):
  {"<CELEX>": {"version": "<CELEX of the text used>", "articles": [all article ids in force], "covered": [...], "partly": [...], "note": "optional, short"}}
- Optional `"annexes": "partial"`: the annexes of the act, or an outside text its articles rely on (a table published as an image, a referenced standard), are only partly modelled. The act can still be complete (annexes are not articles); COVERAGE.md flags it and counts it on a separate line. Say what is missing in the note.
- Keys sorted, lists in text order, JSON with indent 2, UTF-8, final newline.

## Tools
- `python3 -I tools/coverage/articles.py fetch <CELEX>...` (or `fetch --modelled`) caches the article list of each act as tools/coverage/data/articles/<CELEX>.json; `--refresh` refetches.
- `python3 -I tools/coverage/check_articles.py` (offline, run in CI) checks that every covered and partly article is in the act's article list and is cited in one of the act's Lean modules.
