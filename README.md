# eu-law-lean

Formalising European Union law in Lean 4: executable rules, machine-checked theorems about them,
and tooling that checks the EU statute book itself.

## Contents

### Air passenger rights (`EuLawLean/AirPassenger/`)

| File | What it models |
|---|---|
| `Basic.lean` | Shared vocabulary: flights, locations, disruptions, units (km, minutes, euros) |
| `Reg261.lean` | Regulation (EC) No 261/2004: scope (Art. 3), cancellation exemptions (Art. 5(1)(c)), extraordinary circumstances (Art. 5(3)), amounts (Art. 7(1)), and the *Sturgeon* case law (C-402/07, C-432/07) that grants compensation for delays of 3 hours or more |
| `Reg261/Theorems.lean` | Proofs: more delay never gives less compensation, longer flights never get less, compensation is always 0/250/400/600, out-of-scope flights get nothing, extraordinary circumstances never remove denied-boarding compensation, earlier notice never gives more |
| `Reg261/Tests.lean` | Concrete cases checked at build time |
| `Reg2026_2202.lean` | Regulation (EU) 2026/2202 amending 261/2004 (OJ 2 October 2026, applies from 23 October 2027): delay must *exceed* 3 hours, new cancellation rules, non-exhaustive list of extraordinary circumstances (Annex I), optional 50 % reduction of the 600 euro band (Art. 7(2)) |
| `Regime.lean` | Which regulation applies by scheduled departure date, and theorems comparing the two regimes (e.g. a delay of exactly 3 hours: 250 euros before, 0 after) |

Modelling assumptions are written in each file's docstring. The 2026/2202 text has no transitional
provision; choosing the regime by scheduled departure date is an assumption.

### Cross-reference checker (`EuLawLean/CrossRef/`, `tools/crossref/`)

Finds references in acts in force that point to acts no longer in force, and classifies them:
covered by a correspondence clause (e.g. GDPR Art. 94(2), NIS2 Art. 44), harmless, or not covered.
Pilot domain: EU digital law (20 acts, 240 acts reached, 458 citation edges).

- `tools/crossref/fetch.py` pulls metadata from the Publications Office CELLAR SPARQL endpoint and
  act texts via CELLAR content negotiation, caches them in `tools/crossref/data/`, and generates
  `EuLawLean/CrossRef/Data.lean`.
- `EuLawLean/CrossRef/Basic.lean` defines the checker and proves its soundness.
- `EuLawLean/CrossRef/Report.lean` prints the findings.

```bash
python3 -I tools/crossref/fetch.py          # re-extract (add --refresh to bypass the cache)
tools/crossref/report.sh                    # print the report
```

Known limitations: CELLAR citation edges reflect acts as adopted, not consolidated texts; in-force
flags can be wrong (Commission Recommendation 2003/361 on SMEs is flagged not in force with no
successor); correspondence clauses are detected by text pattern.

## Build

Requires [elan](https://github.com/leanprover/elan). No Mathlib dependency.

```bash
lake build
```
