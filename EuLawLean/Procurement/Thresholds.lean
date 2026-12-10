import EuLawLean.Time.Calendar

/-!
# Directive 2014/24/EU on public procurement: thresholds (Arts. 4, 6 and 74)

Source: Directive 2014/24/EU of the European Parliament and of the Council of 26 February 2014
(OJ L 94, 28.3.2014, p. 65), consolidated version 02014L0024-20260101 retrieved from CELLAR on
10 December 2026. The only amendments are the biennial threshold revisions by Commission
Delegated Regulations under Art. 6 (M1 2015/2170, M2 2017/2365, M3 2019/1828, M4 2021/1952,
M5 2023/2495, M6 2025/2152), plus the corrigendum of 3.11.2023.

## Current values (Delegated Regulation (EU) 2025/2152)

Commission Delegated Regulation (EU) 2025/2152 of 22 October 2025 (OJ L, 23.10.2025), applicable
from 1 January 2026, replaced in Art. 4:
* (a) works: EUR 5 538 000 by EUR 5 404 000;
* (b) supplies and services of central government authorities: EUR 143 000 by EUR 140 000;
* (c) supplies and services of sub-central authorities: EUR 221 000 by EUR 216 000;
* (d) social and other specific services (Annex XIV): EUR 750 000, unchanged (not indexed: Art. 6
  only revises points (a) to (c)).
The same Regulation amends Art. 13 (subsidised contracts: EUR 5 404 000 and EUR 216 000).
Correction of the brief: EUR 5 404 000 is indeed the 2014/24 works threshold (and also the
concessions threshold, set by the sister Delegated Regulation 2025/2151 for Directive 2014/23).

Art. 4 applies to procurements "with a value net of VAT estimated to be equal to or greater than"
the threshold: the test is `≥`. The value is estimated under Art. 5 (`EuLaw.Procurement.Value`)
at the moment the call for competition is sent (Art. 5(4)).

Defence (Art. 4(b), (c)): supply contracts of central authorities operating in the field of
defence use the central threshold only for products in Annex III, otherwise the sub-central one.

## Pending reform (not modelled)

On 9 September 2026 the Commission proposed a "Public Procurement Act", a Regulation on public
contracts and concessions, COM(2026) 590, which would repeal Directives 2014/23, 2014/24 and
2014/25 and replace them with a directly applicable Regulation (main procedure an open procedure
that may include negotiation; best price-quality ratio as the default with minimum quality
weightings; a framework for EU preference). As of 10 December 2026 it is in first reading in the
ordinary legislative procedure; the institutions announced the end of 2027 as the target for
agreement. Nothing in this folder models the proposal.

## Assumptions

* Amounts are natural numbers of euros, net of VAT (plain `Nat`, so that `omega` sees them).

* Thresholds are known for 2024-2025 (2023/2495) and 2026-2027 (2025/2152). `thresholdsAt`
  returns `none` for other dates: earlier values are not reproduced, and the 2028-2029 values
  will only be set by a delegated regulation in late 2027.
* The relevant date is the one at which the value is estimated (Art. 5(4)).
-/

namespace EuLaw.Procurement

open EuLaw.Time

/-- The kind of contract, as far as thresholds are concerned. -/
inductive ContractType where
  | works
  | supplies
  | services
  /-- Social and other specific services listed in Annex XIV (light regime, Arts. 74 to 77). -/
  | socialServices
  deriving DecidableEq, Repr

/-- The kind of contracting authority (Art. 2(1)(2) and (3), Annex I). -/
inductive AuthorityKind where
  /-- Central government authority listed in Annex I. -/
  | central
  /-- Sub-central contracting authority (regional or local authorities, bodies governed by
      public law, and associations of them). -/
  | subCentral
  deriving DecidableEq, Repr

/-- The four threshold amounts of Art. 4. -/
structure Thresholds where
  works : Nat
  central : Nat
  subCentral : Nat
  social : Nat
  deriving DecidableEq, Repr

/-- Art. 4 as amended by Delegated Regulation (EU) 2023/2495, applicable in 2024 and 2025. -/
def thresholds2024 : Thresholds :=
  { works := 5538000, central := 143000, subCentral := 221000, social := 750000 }

/-- Art. 4 as amended by Delegated Regulation (EU) 2025/2152, applicable in 2026 and 2027. -/
def thresholds2026 : Thresholds :=
  { works := 5404000, central := 140000, subCentral := 216000, social := 750000 }

/-- The thresholds applicable on a date (Art. 6(1): revised every two years with effect from
    1 January). `none` outside 2024 to 2027. -/
def thresholdsAt (d : Date) : Option Thresholds :=
  if d.year = 2024 ∨ d.year = 2025 then some thresholds2024
  else if d.year = 2026 ∨ d.year = 2027 then some thresholds2026
  else none

/-- A procurement, for the purpose of choosing the threshold. -/
structure Procurement where
  type : ContractType
  authority : AuthorityKind
  /-- A supply contract of a central authority operating in the field of defence. -/
  defence : Bool := false
  /-- For a defence supply contract: the products are covered by Annex III. -/
  annexIII : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(a) to (d): the threshold applicable to a procurement. -/
def Thresholds.threshold (t : Thresholds) (p : Procurement) : Nat :=
  match p.type with
  | .works => t.works
  | .socialServices => t.social
  | .supplies =>
    match p.authority with
    | .central => if p.defence && !p.annexIII then t.subCentral else t.central
    | .subCentral => t.subCentral
  | .services =>
    match p.authority with
    | .central => t.central
    | .subCentral => t.subCentral

/-- Art. 4: the Directive applies when the estimated value is equal to or greater than the
    threshold (Art. 74 for the social services of Annex XIV). -/
def Thresholds.covered (t : Thresholds) (p : Procurement) (value : Nat) : Bool :=
  decide (t.threshold p ≤ value)

/-! ## Theorems -/

/-- Coverage is monotone in the estimated value: a dearer procurement is never outside the
    Directive if a cheaper one of the same kind is inside it. -/
theorem covered_mono (t : Thresholds) (p : Procurement) {v w : Nat} (h : v ≤ w)
    (hv : t.covered p v = true) : t.covered p w = true := by
  unfold Thresholds.covered at *
  simp only [decide_eq_true_eq] at *
  omega

/-- A value exactly at the threshold is covered ("equal to or greater than"). -/
theorem covered_at_threshold (t : Thresholds) (p : Procurement) :
    t.covered p (t.threshold p) = true := by
  simp [Thresholds.covered]

/-- The 2025/2152 revision lowered every indexed threshold (the euro rose against the SDR)
    and left the social services threshold unchanged: every applicable threshold is never
    higher in 2026-2027 than in 2024-2025. -/
theorem threshold_2026_le_2024 (p : Procurement) :
    thresholds2026.threshold p ≤ thresholds2024.threshold p := by
  cases p with
  | mk type authority defence annexIII =>
    cases type <;> cases authority <;> cases defence <;> cases annexIII <;> decide

/-- Consequence: a procurement covered in 2024-2025 is still covered at the same value in
    2026-2027. -/
theorem covered_2024_imp_2026 (p : Procurement) (v : Nat)
    (h : thresholds2024.covered p v = true) : thresholds2026.covered p v = true := by
  unfold Thresholds.covered at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (threshold_2026_le_2024 p) h

/-- The converse fails: EUR 141 000 of central government supplies were below the threshold in
    2025 and are above it in 2026. -/
theorem covered_2026_not_2024 :
    thresholds2024.covered ⟨.supplies, .central, false, true⟩ 141000 = false ∧
    thresholds2026.covered ⟨.supplies, .central, false, true⟩ 141000 = true := by decide

/-- In both bienniums, central authorities have the lowest threshold for supplies and services,
    then sub-central authorities, then social services, then works. -/
theorem threshold_order :
    thresholds2026.central < thresholds2026.subCentral ∧
    thresholds2026.subCentral < thresholds2026.social ∧
    thresholds2026.social < thresholds2026.works ∧
    thresholds2024.central < thresholds2024.subCentral ∧
    thresholds2024.subCentral < thresholds2024.social ∧
    thresholds2024.social < thresholds2024.works := by decide

/-- A central authority never faces a higher supplies or services threshold than a sub-central
    one (for the same thresholds table, whenever the table is ordered). -/
theorem central_le_subCentral (t : Thresholds) (ht : t.central ≤ t.subCentral)
    (type : ContractType) (d a : Bool) :
    t.threshold ⟨type, .central, d, a⟩ ≤ t.threshold ⟨type, .subCentral, d, a⟩ := by
  cases type <;> cases d <;> cases a <;> simp [Thresholds.threshold, ht]

/-! ## Tests -/

#guard thresholdsAt ⟨2026, 12, 10⟩ == some thresholds2026
#guard thresholdsAt ⟨2025, 12, 31⟩ == some thresholds2024
#guard thresholdsAt ⟨2028, 1, 1⟩ == none
-- Works: a EUR 5.4 million school is covered in 2026, not in 2025.
#guard thresholds2026.covered ⟨.works, .subCentral, false, true⟩ 5404000
#guard !thresholds2024.covered ⟨.works, .subCentral, false, true⟩ 5404000
-- Defence: a ministry of defence buying non-Annex III products uses the sub-central threshold.
#guard thresholds2026.threshold ⟨.supplies, .central, true, false⟩ = 216000
#guard thresholds2026.threshold ⟨.supplies, .central, true, true⟩ = 140000
-- Social services: EUR 700 000 of home care is below the light-regime threshold.
#guard !thresholds2026.covered ⟨.socialServices, .subCentral, false, true⟩ 700000

end EuLaw.Procurement
