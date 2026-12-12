# Cross-reference findings as VLRS rows

`results/faults.jsonl` gives 691 of the cross-reference checker's findings one row each, with the columns of [VLRS 0.1.0-beta.1](https://github.com/checkablelaw/vlrs), core section 10.2. Each row adds what the checker's lists don't state: the day the source act took effect (S, `source_in_force_from`), the day the target act ended (`target_ended_on`) and how the two compare (`resolution_case`).

| List | Rows | Ended after S | Ended before S | Ended on S | Undetermined |
|---|---:|---:|---:|---:|---:|
| Domain lists (`Data/{Digital,Consumer,Transport,Agriculture}.lean`) | 223 | 180 | 24 | 1 | 18 |
| Bulk list (`Data/All.lean`) | 448 | 379 | 47 | 17 | 5 |
| Class A, from `reports/2026-12-all-eu-law-dangling-references-preliminary.md` | 20 | 17 | 3 | 0 | 0 |
| All | 691 | 576 | 74 | 18 | 23 |

## Where the rows come from

They come from a recheck run of these lists at `1a04dd4`, published at [checkablelaw/vlrs, `runs/eu`](https://github.com/checkablelaw/vlrs/tree/main/runs/eu) with the program that made it. A row is kept here only where the same pair of acts is in the same list at `6b4056d`, and each row names its file and line there (`eu_law_lean_file`, `eu_law_lean_line`) and the checker's status (`eu_law_lean_status`). All 223 domain rows and all 20 class A rows are kept. Of the bulk list, 448 are kept, 188 rows of the run are no longer in `All.lean`, and 1 039 pairs in `All.lean` at `6b4056d` have no row here yet, because the rerun in `c468d7b` placed 1 337 operative candidates where it had placed 486.

## What the rows rest on

- Dates come from Cellar's metadata: entry into force, end of validity, in-force flag and the acts that repealed the target, read on 11 December 2026. No text was read to date a row, so no row names a rendition or its sha256, and every row carries the caveat `windows_as_stated_now`.
- The level is the act, not the unit: S is the source act's first entry into force, and the end is the target act's.
- Every result is mechanical, except 11 rows where a person read the repealing article (`basis` `reading`). The class A rows have `asserted` `reader`, because the report states them in prose.
- The 23 undetermined rows have no `resolution`. `eu_undetermined` says why: Cellar states several ends that give different cases (14), the act as adopted doesn't name the target (7), or Cellar flags the target not in force with no end (2). VLRS has no reason code for these yet.
- `carried_over` says whether a clause on the repeal chain carries the reference to an act in force (`yes`, `no` or `unread`), with the clause's act and article where one was found.
- `controls/seeded.jsonl` and `results/references.jsonl` are empty: `check law` reads both and fails when one is missing, and this run has no seeded controls.

Nobody has reviewed these rows, so they make no precision claim. `formalisation.json` claims no conformance level: VLRS has no annex for Cellar yet.

## Check it

```
check law vlrs
```

[Checkable CLI](https://github.com/checkablelaw/checkable-cli) 0.1.0 checks every row against the standard's schemas and exits 0 when all pass. The standard's own checker, `checker/run vlrs` in the VLRS repository, prints the same lines.
