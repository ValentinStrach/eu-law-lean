import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Trade preferences for the Western Balkans: Regulation (EU) 2024/823

Source: Regulation (EU) 2024/823 of the European Parliament and of the Council on trade
preferences for the Western Balkans and repealing Regulation (EC) No 1215/2009, OJ L 823,
6.3.2024, p. 1, CELEX 32024R0823, ELI <https://eur-lex.europa.eu/eli/reg/2024/823/oj>,
consolidated version 02024R0823-20251223, retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: products of CN Chapters 7 and 8 originating in Albania, Bosnia and Herzegovina,
  Kosovo, Montenegro, North Macedonia and Serbia are admitted without quantitative
  restrictions or equivalent measures and exempted from customs duties and equivalent
  charges; the beneficiary parties keep their bilateral concessions where more favourable.
* Art. 2: the four conditions: (a) origin rules of Delegated Regulation 2015/2446 and
  Implementing Regulation 2015/2447; (b) no new duties or restrictions by the beneficiary
  parties; (c) effective administrative cooperation; (d) no serious and systematic
  violations of human rights, core labour rights, democracy and the rule of law. A
  suspension for (a) to (c) or for the readiness to economic reforms and regional
  cooperation follows the examination procedure; for (d) it follows Art. 6 (delegated acts).
* Art. 3: the wine tariff quotas of Annex I and the measures in case of serious disturbance.
* Art. 4: quota management under Implementing Regulation 2015/2447.
* Art. 5: equal and uninterrupted access of importers to the quotas.
* Art. 6: delegated acts for Annex I amendments, adjustment after other preferences and the
  suspension for condition (d).
* Art. 7: delegation for five years from 3 December 2013, report nine months before its
  end, tacit extension unless opposed three months before, two months of objection
  (extended by two).
* Art. 8: the Western Balkans Implementation Committee and the committee of Regulation
  2015/478, with the examination procedure.
* Art. 9: close cooperation of the Member States and the Commission.
* Art. 10: suspension for three months in case of fraud or massive increase of imports,
  after (a) information of the committee, (b) call on the Member States for precautionary
  measures and (c) publication of a notice in the Official Journal; then termination or
  extension.
* Art. 11: repeal of Regulation 1215/2009.
* Art. 12: entry into force on the twentieth day after publication (OJ of 6 March 2024, so
  26 March 2024) and application until 31 December 2030.

Assumptions:
* The beneficiary parties are an enumeration including "other".
* The CN chapters are natural numbers.
* The conditions are Booleans.
* Dates are calendar days.

Not modelled: the Annex I wine quotas, Annex II products and Annex III correlation table.
-/

namespace EuLaw.Trade.WesternBalkans

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: beneficiary parties and products -/

/-- The beneficiaries of Art. 1(1), and any other country. -/
inductive Beneficiary where
  | albania
  | bosnia
  | kosovo
  | montenegro
  | northMacedonia
  | serbia
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1): the six beneficiary parties. -/
def beneficiaries : List Beneficiary :=
  [.albania, .bosnia, .kosovo, .montenegro, .northMacedonia, .serbia]

/-- Art. 1(1): six beneficiary parties. -/
theorem beneficiary_count : beneficiaries.length = 6 := rfl

/-- Art. 1(1): Serbia is a beneficiary. -/
theorem serbia_listed : Beneficiary.serbia ∈ beneficiaries := by decide

/-- Art. 1(1): another country is not. -/
theorem other_not_listed : Beneficiary.other ∉ beneficiaries := by decide

/-- Art. 1(1): the CN Chapters 7 and 8. -/
def coveredChapter (chapter : Nat) : Bool := chapter == 7 || chapter == 8

/-- Art. 1(1): Chapter 7 is covered. -/
theorem chapter_7 : coveredChapter 7 = true := rfl

/-- Art. 1(1): Chapter 8 is covered. -/
theorem chapter_8 : coveredChapter 8 = true := rfl

/-- Art. 1(1): Chapter 9 is not. -/
theorem chapter_9 : coveredChapter 9 = false := rfl

/-- Art. 1(1): a product is admitted if it comes from a beneficiary party in a covered
    chapter. -/
def admitted (origin : Beneficiary) (chapter : Nat) : Bool :=
  decide (origin ∈ beneficiaries) && coveredChapter chapter

/-- Art. 1(1): a Serbian Chapter 7 product is admitted. -/
theorem serbia_product_admitted : admitted .serbia 7 = true := rfl

/-- Art. 1(1): a product from another country is not. -/
theorem other_country_not_admitted : admitted .other 8 = false := rfl

/-- Art. 1(1): a product outside the chapters is not. -/
theorem outside_chapters_not_admitted : admitted .serbia 9 = false := rfl

/-! ## Art. 2: conditions and suspension -/

/-- Art. 2(1): the four conditions, (a) to (d). -/
def entitlementConditions : List String :=
  ["origin rules", "no new duties by the beneficiaries", "administrative cooperation",
    "human rights, democracy and rule of law"]

/-- Art. 2(1): four conditions. -/
theorem condition_count : entitlementConditions.length = 4 := rfl

/-- Art. 2: entitlement needs all the conditions. -/
def entitled (origin noNewDuties cooperation rightsAndDemocracy : Bool) : Bool :=
  origin && noNewDuties && cooperation && rightsAndDemocracy

/-- Art. 2: without origin compliance, no entitlement. -/
theorem no_entitlement_without_origin : entitled false true true true = false := rfl

/-- Art. 2: without respect for fundamental rights, no entitlement. -/
theorem no_entitlement_without_rights : entitled true true true false = false := rfl

/-- Art. 2(3) and (4): the procedure depends on the condition: (d) by delegated act (Art. 6),
    (a) to (c) by examination. 0 is the delegated procedure, 1 the examination one. -/
def suspensionProcedure (condition : Nat) : Nat :=
  if condition = 4 then 0 else 1

/-- Art. 2(3): the examination procedure for condition (a). -/
theorem examination_for_origin : suspensionProcedure 1 = 1 := rfl

/-- Art. 2(4): the delegated procedure for condition (d). -/
theorem delegated_for_rights : suspensionProcedure 4 = 0 := rfl

/-- Art. 2(2): the readiness to economic reforms and regional cooperation. -/
def ready (economicReforms regionalCooperation : Bool) : Bool :=
  economicReforms && regionalCooperation

/-- Art. 2(2): both are needed. -/
theorem ready_needs_both : ready true false = false := rfl

/-! ## Arts. 3 to 5: quotas and access -/

/-- Art. 3(1): the wine quotas are suspended within the Annex I limits. -/
def quotaSuspended (withinAnnexI : Bool) : Bool := withinAnnexI

/-- Art. 3(2): measures on serious disturbance. -/
def disturbanceMeasure (seriousDisturbance : Bool) : Bool := seriousDisturbance

/-- Art. 5: importers have equal access while the quota balance allows it. -/
def equalAccess (quotaBalancePositive : Bool) : Bool := quotaBalancePositive

/-- Art. 5: no access once the quota is exhausted. -/
theorem no_access_when_exhausted : equalAccess false = false := rfl

/-! ## Arts. 6 and 7: delegation -/

/-- Art. 7(2): delegation for five years from 3 December 2013. -/
def delegationYears : Nat := 5

/-- Art. 7(2): the report is due nine months before the end. -/
def reportMonthsBefore : Nat := 9

/-- Art. 7(2): opposition three months before the end. -/
def oppositionMonths : Nat := 3

/-- Art. 7(6): the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 7(6): extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 7(6): the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 7(2): the report precedes the opposition window. -/
theorem report_after_opposition : oppositionMonths < reportMonthsBefore := by decide

/-! ## Art. 8: committees -/

/-- The committees of Art. 8. -/
inductive Committee where
  | westernBalkans
  | imports
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): the committee of each matter. 0 is the Western Balkans Committee,
    1 the Regulation 2015/478 one. -/
def committeeFor (matter : Nat) : Nat :=
  if matter = 3 then 1 else 0

/-- Art. 8(1): the suspension and other measures go to the Western Balkans Committee. -/
theorem committee_for_suspension : committeeFor 2 = 0 := rfl

/-- Art. 8(2): the agricultural disturbance measures go to the imports committee. -/
theorem committee_for_agriculture : committeeFor 3 = 1 := rfl

/-! ## Art. 10: temporary suspension -/

/-- Art. 10(1): a suspension lasts three months. -/
def suspensionMonths : Nat := 3

/-- Art. 10(1): the three prior steps, (a) to (c). -/
def priorSteps : List String :=
  ["inform the committee", "call on Member States for precautionary measures",
    "publish a notice in the Official Journal"]

/-- Art. 10(1): three steps. -/
theorem prior_step_count : priorSteps.length = 3 := rfl

/-- Art. 10(1): a suspension needs evidence of fraud or a massive increase of imports. -/
def suspensionGround (fraud massiveIncrease : Bool) : Bool := fraud || massiveIncrease

/-- Art. 10(1): either ground is enough. -/
theorem fraud_suffices : suspensionGround true false = true := rfl

/-- Art. 10(2): after the suspension, the Commission terminates it or extends it. -/
def afterSuspension (extend : Bool) : Bool := !extend

/-- Art. 10(2): an extension is possible. -/
theorem may_extend : afterSuspension true = false := rfl

/-! ## Arts. 11 and 12: repeal, entry into force -/

/-- Art. 11: Regulation 1215/2009 is repealed. -/
def inForceAfterRepeal (oldAct : Bool) : Bool := !oldAct

/-- Art. 11: the old Regulation is no longer in force. -/
theorem repealed : inForceAfterRepeal true = false := rfl

/-- Publication in the Official Journal (OJ L 823, 6.3.2024, p. 1). -/
def published : Date := ⟨2024, 3, 6⟩

/-- Art. 12: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 12: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 12: entry into force on 26 March 2024. -/
theorem inForce_day : inForce.toDays = (⟨2024, 3, 26⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 12: application until 31 December 2030. -/
def appliesUntil : Date := ⟨2030, 12, 31⟩

/-- Art. 12: the end of application follows entry into force. -/
theorem application_ordered : inForce.toDays < appliesUntil.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Trade.WesternBalkans
