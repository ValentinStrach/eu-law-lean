# eu-law-lean

Lean 4 formalisation of EU law. Everything in English. No Mathlib. Build: `lake build`.

- `EuLawLean/AirPassenger/`: Reg 261/2004 (`Reg261.lean`, `Reg261/Theorems.lean`, `Reg261/Tests.lean`), Reg 2026/2202 (`Reg2026_2202.lean`), regime selection and comparisons (`Regime.lean`); Reg261/ also has Rerouting, Care, Downgrading, Extraordinary (case law), AssistanceTests; Reg2026_2202/ has the amended versions plus Comparison.lean.
- `EuLawLean/Time/`: Gregorian calendar (`Calendar.lean`), EU time-limit rules (`Reg1182_71.lean`); reuse these for any deadline.
- `EuLawLean/Consumer/`: right of withdrawal, Directive 2011/83 (`Dir2011_83.lean`).
- `EuLawLean/GDPR/`: breach notification (`Breach.lean`), lawful bases and national child-consent ages (`LawfulBasis.lean`), data subject rights with 1182/71 deadlines (`Rights.lean`), fines Art. 83 and EDPB 04/2022 (`Fines.lean`), transfers and adequacy list (`Transfers.lean`), DPIA (`DPIA.lean`), one-stop-shop and Reg 2025/2518 (`OneStopShop.lean`), tests (`RightsFinesTests.lean`, `TransfersTests.lean`).
- `EuLawLean/AIAct/`: AI Act as amended by Reg 2026/1744 (`Classification.lean`, `Timeline.lean`, `Tests.lean`); `GPAI/` has general-purpose AI models: `Compute.lean` (training compute, guidelines formulas), `SystemicRisk.lean` (Arts. 51-52, threshold as a parameter, notification deadline, modifiers), `Obligations.lean` (Arts. 53-56, 101, 111(3)), `Tests.lean`.
- `EuLawLean/MDR/`: Medical Device Regulation 2017/745 (`Classification.lean`, `Conformity.lean`, `Transition.lean`, `PostMarket.lean`, `Vigilance.lean`, `UDI.lean`, `PRRC.lean`, `ClinicalInvestigation.lean`, `PostMarketTests.lean`); vigilance deadlines use Reg1182_71.
- `EuLawLean/Fisheries/`: CFP 1380/2013 and Control Regulation 1224/2009 as amended by 2023/2842 (`LandingObligation.lean`, `Quotas.lean`, `Control.lean`, `Tests.lean`).
- `EuLawLean/Tax/DAC/`: Directive 2011/16/EU, `DAC6.lean` (Art. 8ab, Annex IV, privilege after C-694/20, C-623/22, DAC8), `DAC7.lean` (platforms), `DAC8.lean` (crypto-assets).
- `EuLawLean/Tax/VAT/`: VAT Directive 2006/112/EC with 2022/542, 2020/285 and ViDA 2025/516 (`Basic.lean`, `Rates.lean`, `PlaceOfSupply.lean`, `SME.lean`, `Tests.lean`).
- `EuLawLean/Tax/Pillar2/`: Pillar Two, Directive 2022/2523 (`TopUpTax.lean`, `Scope.lean`, `Tests.lean`).
- `EuLawLean/Agriculture/CMO/`: CMO Regulation 1308/2013 as amended by 2026/471 and 2026/1739 (`Intervention.lean`, `MarketingStandards.lean`, `Contracts.lean`, `ExceptionalMeasures.lean`, `Tests.lean`).
- `EuLawLean/Agriculture/CAP/`: CAP Regulation 2021/2115 as amended by 2024/1468 and 2025/2649 (`DirectPayments.lean`, `Conditionality.lean`, `Tests.lean`).
- `EuLawLean/Consumer/` (guarantees): Directive 2019/771 as amended by 2024/1799 (`Dir2019_771.lean`), Directive 2019/770 (`Dir2019_770.lean`), national table and tests (`GuaranteeTests.lean`).
- `EuLawLean/Social/`: social security coordination, Regs 883/2004 and 987/2009 as amended by 2026/2359 (`SocialSecurity.lean`, `SocialSecurityTests.lean`); driving time Reg 561/2006 (`DrivingTime.lean`), Working Time Directive 2003/88 (`WorkingTime.lean`), tests (`WorkTimeTests.lean`).
- `EuLawLean/Institutions/`: Council voting, Art. 16(4) TEU and Art. 238 TFEU (`Voting.lean`), population figures 2026 and 2027 (`Population2026.lean`), `Theorems.lean`, power indices computed with `#eval`/`#guard` (`PowerIndices.lean`), `Tests.lean`.
- `EuLawLean/Digital/`: NIS2 (`NIS2.lean`), DORA (`DORA.lean`), tests (`NIS2DORATests.lean`), Cyber Resilience Act (`CRA.lean`), Data Act (`DataAct.lean`), tests (`CRADataTests.lean`), Digital Markets Act (`DMA.lean`), Digital Services Act (`DSA.lean`), tests (`DMADSATests.lean`); deadlines reuse `GDPR.Breach.hourPeriodEnd` and Reg1182_71.
- `EuLawLean/Competition/`: EU Merger Regulation 139/2004 (`MergerThresholds.lean`, `Turnover.lean`, `MergerProcedure.lean`), De minimis Notice (`DeMinimisNotice.lean`), State aid de minimis Regulations 2023/2831 and 2023/2832 (`StateAidDeMinimis.lean`), `Tests.lean`.
- `tools/coverage/coverage.py`: CELLAR extraction of the basic acts in force (cache and `acts.tsv` in `tools/coverage/data/`), writes `COVERAGE.md` and `coverage/<chapter>.md` (do not edit by hand). When you model a new act, add it to `MODELLED` in the script and rerun.
- `EuLawLean/Environment/`: Habitats Directive 92/43 as amended by 2025/1237 (`Natura2000.lean`, `Species.lean`), Birds Directive 2009/147 (`Birds.lean`), `Tests.lean`.
- `EuLawLean/CrossRef/`: cross-reference checker and `Domain` (`Basic.lean`), generated per-domain data (`Data/Digital.lean`, `Data/Consumer.lean`, `Data/Transport.lean`, `Data/Agriculture.lean`, do not edit by hand), report formatting (`Report.lean`), per-domain checks and reports (`Report/<Domain>.lean`).
- `tools/crossref/`: `fetch.py` (CELLAR SPARQL extraction, domains in `DOMAINS`, cache in `data/`), `overrides.json` (reviewed metadata corrections, each with reason and source), `report.sh <domain>`. New domain: add it to `DOMAINS`, run `fetch.py <domain>`, add `Report/<Domain>.lean` and its import in `EuLawLean.lean`.
- `reports/`: public reports (index in `reports/README.md`), e.g. `2026-12-digital-law-dangling-references.md`, `2026-12-consumer-law-dangling-references.md`, `2026-12-transport-dangling-references.md`, `2026-12-agriculture-dangling-references.md`.

Gotcha: `omega` does not unfold the unit abbreviations `Km`, `Minutes`, `Euros`; unfold them or state lemmas over `Nat`.
