# eu-law-lean

Lean 4 formalisation of EU law. Everything in English. No Mathlib. Build: `lake build`.

- `EuLawLean/AirPassenger/`: Reg 261/2004 (`Reg261.lean`, `Reg261/Theorems.lean`, `Reg261/Tests.lean`), Reg 2026/2202 (`Reg2026_2202.lean`), regime selection and comparisons (`Regime.lean`).
- `EuLawLean/Time/`: Gregorian calendar (`Calendar.lean`), EU time-limit rules (`Reg1182_71.lean`); reuse these for any deadline.
- `EuLawLean/Consumer/`: right of withdrawal, Directive 2011/83 (`Dir2011_83.lean`).
- `EuLawLean/GDPR/`: breach notification (`Breach.lean`), lawful bases and national child-consent ages (`LawfulBasis.lean`).
- `EuLawLean/AIAct/`: AI Act as amended by Reg 2026/1744 (`Classification.lean`, `Timeline.lean`, `Tests.lean`).
- `EuLawLean/CrossRef/`: cross-reference checker (`Basic.lean`), generated data (`Data.lean`, do not edit by hand), report (`Report.lean`).
- `tools/crossref/`: `fetch.py` (CELLAR SPARQL extraction, cache in `data/`), `report.sh`.
- `reports/`: public reports (index in `reports/README.md`), e.g. `2026-12-digital-law-dangling-references.md`.

Gotcha: `omega` does not unfold the unit abbreviations `Km`, `Minutes`, `Euros`; unfold them or state lemmas over `Nat`.
