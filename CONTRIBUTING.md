# Contributing

Contributions are welcome: the goal is to formalise every EU regulation and directive in force,
and [COVERAGE.md](COVERAGE.md) lists what is left. The work splits naturally into one act at a
time, so many people can help in parallel.

## 1. Claim a chapter or an act

1. Pick a chapter or an act marked "to do" in [COVERAGE.md](COVERAGE.md) that nobody has
   claimed. Claims are listed in [`tools/coverage/claims.json`](tools/coverage/claims.json) and
   shown in COVERAGE.md as "claimed by".
2. Open an issue with the [Claim a chapter or act](../../issues/new?template=claim.yml)
   template. A maintainer records the claim in `claims.json`, usually within a day. Wait for it
   before starting on a whole chapter.
3. A claim lapses after 30 days without an open pull request. Close the issue if you stop.

Small chapters (a handful of acts) are good first claims. For a big chapter, claim one
subchapter or a few acts at a time.

## 2. One pull request per act

Each pull request formalises one act (or a few acts that only make sense together, such as a
directive and its implementing regulation). It contains:

- `EuLawLean/<Area>/<Module>.lean`: the model, with theorems;
- `EuLawLean/<Area>/<Module>Tests.lean`: concrete cases checked with `#guard` or `by decide`;
- the two import lines appended to `EuLawLean.lean`;
- one line for the act in the `MODELLED` table of `tools/coverage/coverage.py`: its status, its
  modules and a description of what is modelled, which is what [MODULES.md](MODULES.md) shows;
- the act's file `tools/coverage/articles/<CELEX>.json`, one file per act (added, or updated when the pull
  request extends an act already modelled): the articles in force, and those covered or partly
  covered, following [`tools/coverage/articles/README.md`](tools/coverage/articles/README.md).
  Every covered or partly covered article must be cited ("Art. N") in the act's modules, and
  `python3 -I tools/coverage/check_articles.py` must pass (CI runs it), and so must
  `lake env lean verify/Axioms.lean` (no `sorry`, no `native_decide`, no new axioms);

Do **not** commit the files that `tools/coverage/coverage.py` generates: `COVERAGE.md`,
`coverage/*.md`, `MODULES.md`, `docs/progress*.svg`, the progress block at the top of `README.md`,
`tools/coverage/data/acts.tsv` and `tools/coverage/data/extras.*`. Every merged pull request
changes them, so committing them makes parallel pull requests conflict. A maintainer regenerates
them on `main` after each merge. You can still run the script locally to see your act appear,
then restore them with `git checkout -- <files>`.

For a newly modelled act, do commit its cached article list, created with
`python3 -I tools/coverage/articles.py fetch <CELEX>` (this needs the network): the file
`tools/coverage/data/articles/<CELEX>.json` is read by `check_articles.py` in CI.

## 3. Get the law right first

- Work from the law **in force today**: the latest consolidated text in
  [EUR-Lex](https://eur-lex.europa.eu), plus amendments not yet consolidated. Mention pending
  proposals in a docstring, but do not model them.
- **Cite the source of every rule.** The module docstring gives the act's ELI
  (`https://eur-lex.europa.eu/eli/reg/2016/679/oj`) and the consolidated version used. Each
  definition and theorem docstring cites its article, paragraph and point, for example
  "Art. 83(5)(a)". Where case law of the Court of Justice shapes a rule, cite the case number.
- Check every number (thresholds, amounts, time limits) against the text. When the text is
  ambiguous, pick a reading, state it in the docstring as an assumption, and, where it helps,
  prove what the other reading would give.
- If CELLAR says an act is in force but it is in fact repealed or spent, add an entry to
  `tools/crossref/overrides.json` with the repealing article and a source, and still model what
  remains (transitional rules, dates).

## 4. Lean conventions

- Lean 4 (see `lean-toolchain`), **no Mathlib**. `lake build` must pass with **no `sorry`** and
  no warnings. CI checks every pull request.
- Reuse what exists: dates and calendars in `EuLawLean/Time/`, EU time limits (Regulation
  1182/71) in `EuLawLean/Time/Reg1182_71.lean`, Member States in `EuLawLean/Institutions/`.
- Exact arithmetic on natural numbers: amounts in cents, rates in basis points, rounding
  documented. Proofs by `decide`, `omega` and `simp` are usually enough. `omega` does not unfold
  abbreviations: unfold them first or state lemmas over `Nat`.
- Theorems should say something legal: bounds, monotonicity, exclusivity of cases, deadlines in
  order, and counterexamples when a natural property fails. Tests should use realistic cases.
- Everything in English. No em dash character in code, comments or docs.

## 5. Coverage status

In `MODELLED`, mark an act `formalised` only if the modules cover the mechanism the act exists
for, across its main operative chapters. Otherwise mark it `partial` and say in the scope what
is left out. The rule is stated at the top of the table in `tools/coverage/coverage.py`.

## 6. Legal review

Every act should be reviewed at least once by someone other than its author. Reviews never
block a merge; they are recorded per act in [`tools/coverage/reviews.json`](tools/coverage/reviews.json)
and shown in COVERAGE.md and on the progress card. The levels are:

- `ai-checked`: compared with the CELLAR text by an AI assistant only (not counted as reviewed);
- `third-party`: reviewed against EUR-Lex by a person other than the author;
- `expert`: reviewed by a lawyer working in the field of the act.

To review an act, pick one under "Legal review" in [COVERAGE.md](COVERAGE.md#legal-review)
(the most cited acts not yet reviewed), compare its modules with the consolidated text, in
particular figures, dates, time limits, thresholds and exceptions, and open an issue with the
[Legal review](../../issues/new?template=review.yml) template. Discrepancies are fixed in a
pull request; a maintainer then records the review.

## 7. Commits and review

- Commit messages follow [Conventional Commits](https://www.conventionalcommits.org), for
  example `feat(energy): add the Gas Storage Regulation`.
- A maintainer reviews the legal reading as well as the code. Expect questions on assumptions.
- By contributing you agree that your work is released under the Apache License 2.0.
