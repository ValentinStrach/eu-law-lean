import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# ENI cooperation programmes after the aggression against Ukraine: Regulation (EU) 2022/2192

Source: Regulation (EU) 2022/2192 of the European Parliament and of the Council of 9 November
2022 laying down specific provisions for the 2014-2020 cooperation programmes supported by the
European Neighbourhood Instrument and under the European territorial cooperation goal,
following programme implementation disruption, OJ L 292, 11.11.2022, p. 1, CELEX 32022R2192,
ELI <https://eur-lex.europa.eu/eli/reg/2022/2192/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32022R2192).

Checked figures and rules:
* Art. 1: the provisions for thirteen cross-border cooperation programmes (Regulation
  232/2014) and two transnational ones (Regulation 1299/2013) listed in the Annex.
* Art. 2: disruption means (a) suspension or termination of a financing agreement after
  restrictive measures under Art. 215 TFEU, or (b) military aggression against a partner
  country or substantial flows of displaced persons, or a combination.
* Art. 3: no Union co-financing required for the accounting years starting 1 July 2021,
  2022 and 2023 in the situation of point (2)(b).
* Art. 4: cumulative changes of at most 30 % of the originally allocated Union contribution
  are non-substantial and may be made by the managing authority.
* Art. 5: expenditure for migratory projects eligible from 24 February 2022.
* Art. 6: contracts may be signed after 31 December 2022 if all activities end by
  31 December 2023; the share for large infrastructure may exceed 30 % at closure only
  because of unexpected price increases.
* Art. 7: verifications limited to administrative ones where on-the-spot checks are
  impossible; no declaration without any verification, except for a destroyed infrastructure
  with a declaration of honour.
* Art. 8: the cross-border impact assessed in three phases; the five-year no-substantial-
  change rule not enforced where the obligation cannot be satisfied.
* Art. 9: projects may continue without partner country beneficiaries.
* Art. 10: the lead beneficiary is not responsible for the affected part, may amend the
  partnership agreement unilaterally, and may request not to receive the contribution.
* Art. 11: direct award in exceptional and substantiated cases.
* Art. 12: payments directly to beneficiaries other than the lead beneficiary.
* Art. 13: the conversion method changed retroactively from the disruption start.
* Art. 14: the recovery steps, the direct recovery from Member State beneficiaries, the
  absence of an obligation to pursue recovery in partner countries with documented due
  diligence, the offset, and the Commission takeover (mandatory in case of asset freeze).
* Art. 15: eight derogations from Regulation 1299/2013 for transnational programmes, applying
  as long as the disruption persists.
* Art. 16: entry into force on the day following publication (OJ of 11 November 2022, so
  12 November 2022).

Assumptions:
- The situation and conditions are Booleans, the shares in basis points.
- Dates are calendar days.

Not modelled: the Annex programme lists and the detailed rules of the amended Regulations.
-/

namespace EuLaw.Regional.ENIProgrammes

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the programmes -/

/-- Art. 1(1): the thirteen cross-border programmes. -/
def crossBorderProgrammes : Nat := 13

/-- Art. 1(1): the two transnational programmes. -/
def transnationalProgrammes : Nat := 2

/-- Art. 1(1): fifteen programmes in total. -/
theorem programme_total : crossBorderProgrammes + transnationalProgrammes = 15 := rfl

/-! ## Art. 2: programme implementation disruption -/

/-- Art. 2(1)(2): disruption from restrictive-measure-related suspension or from aggression or
    displaced persons. -/
def disrupted (restrictiveSuspension aggressionOrDisplaced : Bool) : Bool :=
  restrictiveSuspension || aggressionOrDisplaced

/-- Either situation suffices. -/
theorem either_situation : disrupted true false = true ∧ disrupted false true = true := by
  decide

/-- Neither, no disruption. -/
theorem no_disruption : disrupted false false = false := rfl

/-! ## Art. 3: co-financing -/

/-- Art. 3: the accounting years starting 1 July 2021, 2022 and 2023. -/
def waivingYears : List Nat := [2021, 2022, 2023]

/-- Three years. -/
theorem waiving_count : waivingYears.length = 3 := rfl

/-- Art. 3: no co-financing is required for those years. -/
def coFinancingRequired (year : Nat) : Bool := !waivingYears.contains year

/-- Not for 2022. -/
theorem no_cofinancing_2022 : coFinancingRequired 2022 = false := by decide

/-- Still for 2024. -/
theorem cofinancing_2024 : coFinancingRequired 2024 = true := by decide

/-! ## Art. 4: non-substantial changes -/

/-- Art. 4(2): the 30 % threshold, in basis points. -/
def substantialThresholdBp : Nat := 3000

/-- Art. 4(2): a change is non-substantial up to 30 %. -/
def nonSubstantial (changeBp : Nat) : Bool := decide (changeBp ≤ substantialThresholdBp)

/-- At 30 %, non-substantial. -/
theorem at_30 : nonSubstantial 3000 = true := rfl

/-- At 30,01 %, no. -/
theorem above_30 : nonSubstantial 3001 = false := rfl

/-! ## Arts. 5 and 6: dates and shares -/

/-- Art. 5: the eligibility date of the migratory projects. -/
def migratoryEligible : Date := ⟨2022, 2, 24⟩

/-- Art. 6(2): contracts may be signed after this date. -/
def signingLimit : Date := ⟨2022, 12, 31⟩

/-- Art. 6(2): provided the activities end by this date. -/
def activityEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 6(2): the end is after the signing limit. -/
theorem dates_ordered : signingLimit.toDays < activityEnd.toDays := by decide

/-- Art. 6(3): the 30 % share of the Union contribution for large infrastructure. -/
def infrastructureShareOk (shareBp : Nat) : Bool := decide (shareBp ≤ 3000)

/-- At 30 %, allowed at closure. -/
theorem share_at_30 : infrastructureShareOk 3000 = true := rfl

/-- Above, only in the case of unexpected price increases (a Boolean, not the share). -/
theorem share_above_30 : infrastructureShareOk 3001 = false := rfl

/-! ## Art. 7: verifications -/

/-- Art. 7(1): a declaration is possible only with some verification. -/
def mayDeclare (verified : Bool) : Bool := verified

/-- Art. 7(1): without verification, no declaration (unless the destroyed-infrastructure case). -/
theorem no_declaration_without_verification : mayDeclare false = false := rfl

/-- Art. 7(2): the destroyed infrastructure case, with a declaration of honour. -/
def destroyedCase (declarationOfHonour : Bool) : Bool := declarationOfHonour

/-! ## Art. 8: cross-border impact and repayment -/

/-- Art. 8(1): the three assessment phases. -/
def phases : List String := ["up to the disruption", "during the disruption", "after it"]

/-- Three phases. -/
theorem phase_count : phases.length = 3 := rfl

/-- Art. 8(3): repayment is not required where the no-substantial-change obligation cannot be satisfied. -/
def repaymentRequired (substantialChange possibleToSatisfy : Bool) : Bool :=
  substantialChange && possibleToSatisfy

/-- Without the possibility to satisfy the obligation, no repayment. -/
theorem no_repayment_when_impossible : repaymentRequired true false = false := rfl

/-! ## Art. 10: lead beneficiary -/

/-- Art. 10(1): the obligations relieved for the affected part, (a) to (c). -/
def relievedObligations : List String :=
  ["responsibility for non-implementation", "ensure the expenditure is for the project",
    "verify the audit of the expenditure"]

/-- Three relieved obligations. -/
theorem relieved_count : relievedObligations.length = 3 := rfl

/-- Art. 10(2): the lead beneficiary may amend the partnership agreement unilaterally. -/
def mayAmendUnilaterally (disruption : Bool) : Bool := disruption

/-! ## Art. 14: recoveries -/

/-- Art. 14(2): direct recovery from a Member State beneficiary. -/
def directRecoveryAllowed (memberStateBeneficiary : Bool) : Bool := memberStateBeneficiary

/-- Art. 14(3): a documented decision suffices as due diligence after a first attempt. -/
def dueDiligence (documented : Bool) : Bool := documented

/-- Art. 14(4): offset where funds were transferred. -/
def mayOffset (fundsTransferred : Bool) : Bool := fundsTransferred

/-- Art. 14(5): the Commission takeover is mandatory in case of asset freeze. -/
def commissionTakeoverMandatory (assetFreeze : Bool) : Bool := assetFreeze

/-- Art. 14(5): mandatory with an asset freeze. -/
theorem takeover_with_freeze : commissionTakeoverMandatory true = true := rfl

/-! ## Art. 15: derogations for transnational programmes -/

/-- Art. 15: the eight derogations from Regulation 1299/2013 (paragraphs 1 to 8). -/
def derogationCount : Nat := 8

/-- Eight derogations. -/
theorem derogations_eight : derogationCount = 8 := rfl

/-- Art. 15(9): they apply as long as the disruption persists. -/
def derogationApplies (disruption : Bool) : Bool := disruption

/-! ## Art. 16: entry into force -/

/-- Publication in the Official Journal (OJ L 292, 11.11.2022, p. 1). -/
def published : Date := ⟨2022, 11, 11⟩

/-- Art. 16: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 16: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 16: entry into force on 12 November 2022. -/
theorem inForce_day : inForce.toDays = (⟨2022, 11, 12⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Regional.ENIProgrammes
