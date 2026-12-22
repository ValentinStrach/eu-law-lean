import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Directive 2002/44/EC: vibration at work

Source: Directive 2002/44/EC of the European Parliament and of the Council of 25 June 2002 on the
minimum health and safety requirements regarding the exposure of workers to the risks arising
from physical agents (vibration), OJ L 177, 6.7.2002, p. 13, ELI
<http://data.europa.eu/eli/dir/2002/44/oj>, consolidated version of 26 July 2019
(`02002L0044-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02002L0044-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended in 2008 and 2019 (the consolidated text used here).
* Art. 15: entry into force on the publication day, 6 July 2002; Art. 14 gave the Member States
  until 6 July 2005 to transpose it.

## Provisions modelled

* Art. 3(1): hand-arm vibration, the daily exposure limit value of 5 m/s² and the action value
  of 2.5 m/s² (hundredths), proved ordered, the limit proved exactly twice the action value.
* Art. 3(2): whole-body vibration, the limit of 1.15 m/s² and the action value of 0.5 m/s²,
  proved ordered and proved NOT twice the action value, the limit proved above the hand-arm
  action value but below the hand-arm limit; the alternative vibration dose values of 21 and
  9.1 m/s^1.75 proved ordered.
* Exceedance of a value proved strict at each boundary.
* Art. 14: transposition no later than 6 July 2005, proved to be exactly 36 months after
  publication.
* Art. 15: entry into force on the publication day itself, by the `.dayOfPublication` rule,
  proved before the transposition deadline.

* Second part of the module: scope and definitions (Arts. 1, 2), risk assessment (Art. 4), the
  programme and the immediate action (Art. 5), training, consultation and health surveillance
  (Arts. 6 to 8), transitional periods and derogations (Arts. 9, 10), delegation and urgency
  (Arts. 11 to 11b), addressees (Art. 16).

## Assumptions and readings

* Acceleration values are in hundredths of m/s² (1.15 is 115), the dose values in hundredths of
  m/s^1.75, so the comparisons are exact integer ones.
* The choice between acceleration and dose value belongs to the Member State (Art. 3(2)), both
  alternatives being modelled for the whole-body case.
* Outside the model: the measurement methods of the Annex.
-/

namespace EuLaw.Social.VibrationAtWork

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the values, in hundredths of m/s² -/

/-- Art. 3(1)(a): the hand-arm daily exposure limit value, 5 m/s². -/
def handArmLimit : Nat := 500

/-- Art. 3(1)(b): the hand-arm daily exposure action value, 2.5 m/s². -/
def handArmAction : Nat := 250

/-- Art. 3(2)(a): the whole-body daily exposure limit value, 1.15 m/s². -/
def wholeBodyLimit : Nat := 115

/-- Art. 3(2)(b): the whole-body daily exposure action value, 0.5 m/s². -/
def wholeBodyAction : Nat := 50

/-- The hand-arm action value is below its limit. -/
theorem hand_arm_ordered : handArmAction < handArmLimit := by decide

/-- The whole-body action value is below its limit. -/
theorem whole_body_ordered : wholeBodyAction < wholeBodyLimit := by decide

/-- The hand-arm limit is exactly twice its action value (5 against 2.5). -/
theorem hand_arm_exactly_double : handArmLimit = 2 * handArmAction := rfl

/-- The whole-body limit is not twice its action value (1.15 against 1.0). -/
theorem whole_body_not_double : wholeBodyLimit ≠ 2 * wholeBodyAction := by decide

/-- The hand-arm limit is above the whole-body one. -/
theorem whole_body_limit_below_hand_arm : wholeBodyLimit < handArmLimit := by decide

/-- Art. 3(2): the alternative vibration dose values, 21 and 9.1 m/s^1.75, in hundredths. -/
def wholeBodyLimitVdv : Nat := 2100

/-- The dose action value, 9.1. -/
def wholeBodyActionVdv : Nat := 910

/-- They are ordered like their acceleration counterparts. -/
theorem vdv_ordered : wholeBodyActionVdv < wholeBodyLimitVdv := by decide

/-! ## Exceedance -/

/-- A value is exceeded when the measurement is strictly above it. -/
def exceeds (value measured : Nat) : Bool :=
  decide (value < measured)

/-- At the hand-arm action value, nothing is exceeded. -/
theorem at_action : exceeds handArmAction 250 = false := by decide

/-- One hundredth above, it is. -/
theorem above_action : exceeds handArmAction 251 = true := by decide

/-- At the whole-body limit, nothing is exceeded. -/
theorem at_limit : exceeds wholeBodyLimit 115 = false := by decide

/-- Above it, it is. -/
theorem above_limit : exceeds wholeBodyLimit 116 = true := by decide

/-- A measurement of 1.20 exceeds the whole-body limit but not the hand-arm action value. -/
theorem between_the_two : exceeds wholeBodyLimit 120 = true ∧ exceeds handArmAction 120 = false :=
  ⟨by decide, by decide⟩

/-! ## Arts. 14 and 15: dates -/

/-- OJ L 177 of 6 July 2002. -/
def publication : Date := ⟨2002, 7, 6⟩

/-- Art. 14(1): transposition no later than 6 July 2005. -/
def transpositionDeadline : Date := ⟨2005, 7, 6⟩

/-- Exactly three years after publication (36 months). -/
theorem transposition_three_years : transpositionDeadline = publication.addMonths 36 := by
  decide

/-- Art. 15: entry into force on the publication day itself. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The publication-day rule returns the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Directive entered into force on 6 July 2002. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2002, 7, 6⟩ := rfl

/-- Transposition was due three years later. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by decide

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2): the Directive applies where workers are, or are likely to be, exposed to risks
    from mechanical vibration during their work. -/
def inScope (exposed likelyExposed duringWork : Bool) : Bool :=
  (exposed || likelyExposed) && duringWork

/-- Art. 2: the two kinds of vibration. -/
inductive Kind where
  | handArm
  | wholeBody
  deriving DecidableEq, Repr

/-- Art. 3: the action and limit values of each kind (daily, in cm/s²). -/
def Kind.action : Kind → Nat
  | .handArm => handArmAction
  | .wholeBody => wholeBodyAction

def Kind.limit : Kind → Nat
  | .handArm => handArmLimit
  | .wholeBody => wholeBodyLimit

/-- Arts. 2 and 3: for both kinds, an exposure above the limit is above the action value. -/
theorem above_limit_above_action (k : Kind) (m : Nat) (h : exceeds k.limit m = true) :
    exceeds k.action m = true := by
  have h1 : k.limit < m := by simpa [exceeds] using h
  have h2 : k.action < k.limit := by cases k <;> decide
  simpa [exceeds] using Nat.lt_trans h2 h1

/-! ## Risk assessment (Art. 4) -/

/-- Art. 4(1) and (2): the level is assessed from observation and manufacturers' information;
    measurement needs specific apparatus and is made only if necessary. -/
inductive AssessmentMethod where
  | observationAndInformation
  | measurement
  deriving DecidableEq, Repr

/-- Art. 4(1) and (2): the method that must be used. -/
def requiredMethod (measurementNecessary : Bool) : AssessmentMethod :=
  if measurementNecessary then .measurement else .observationAndInformation

/-- Art. 4(4): the points (a) to (i) that receive particular attention. -/
inductive RiskFactor where
  | levelTypeDuration
  | limitAndActionValues
  | sensitiveWorkers
  | indirectEffects
  | manufacturerInformation
  | replacementEquipment
  | exposureBeyondHours
  | specificConditions
  | healthSurveillanceInformation
  deriving DecidableEq, Repr

/-- Art. 4(4): the nine points in the order of the text. -/
def riskFactors : List RiskFactor :=
  [.levelTypeDuration, .limitAndActionValues, .sensitiveWorkers, .indirectEffects,
    .manufacturerInformation, .replacementEquipment, .exposureBeyondHours, .specificConditions,
    .healthSurveillanceInformation]

theorem risk_factors_nine : riskFactors.length = 9 ∧ riskFactors.Nodup := by decide

/-- Art. 4(5): a recorded assessment is needed; it may justify that no further detailed
    assessment is necessary. -/
def assessmentHeld (recorded detailed justifiedUnnecessary : Bool) : Bool :=
  recorded && (detailed || justifiedUnnecessary)

/-- Art. 4(5): the justification has to be recorded too. -/
theorem unrecorded_justification (d j : Bool) : assessmentHeld false d j = false := rfl

/-! ## Reduction of exposure and information (Arts. 5 to 7) -/

/-- Art. 5(2) and (3): the state of an exposure. -/
inductive ExposureState where
  /-- General duty to reduce at source (Art. 5(1)). -/
  | belowAction
  /-- Programme of measures (Art. 5(2)). -/
  | programmeRequired
  /-- Immediate action (Art. 5(3)). -/
  | immediateAction
  deriving DecidableEq, Repr

/-- Art. 5(2) and (3): the state for a daily exposure `m`. -/
def exposureState (k : Kind) (m : Nat) : ExposureState :=
  if exceeds k.limit m then .immediateAction
  else if exceeds k.action m then .programmeRequired
  else .belowAction

/-- Art. 5(2) and (3): the four boundaries. -/
theorem exposure_state_boundaries :
    exposureState .handArm 250 = .belowAction ∧ exposureState .handArm 251 = .programmeRequired ∧
      exposureState .handArm 500 = .programmeRequired ∧
      exposureState .handArm 501 = .immediateAction ∧
      exposureState .wholeBody 50 = .belowAction ∧
      exposureState .wholeBody 116 = .immediateAction := by decide

/-- Art. 5(3): after immediate action, the reasons are identified and the measures amended. -/
def overexposureSteps (immediateReduction reasonsIdentified measuresAmended : Bool) : Bool :=
  immediateReduction && reasonsIdentified && measuresAmended

/-- Art. 6: the subjects (a) to (f) of information and training. -/
def trainingSubjects : List String :=
  ["measures taken", "limit and action values", "results of the assessment and injuries",
    "signs of injury", "entitlement to health surveillance", "safe working practices"]

theorem training_subjects_count : trainingSubjects.length = 6 := rfl

/-- Art. 7: workers are consulted and participate under Article 11 of Directive 89/391/EEC. -/
def consultationMet (consulted participated : Bool) : Bool := consulted && participated

/-! ## Health surveillance (Art. 8) -/

/-- Art. 8(1), second subparagraph: surveillance is appropriate under three cumulative
    conditions. -/
def surveillanceAppropriate (linkEstablished probableInConditions testedTechniques : Bool) : Bool :=
  linkEstablished && probableInConditions && testedTechniques

/-- Art. 8(1), last subparagraph: above the action value a worker is entitled to it in any
    event. -/
def entitledToSurveillance (k : Kind) (m : Nat) (link probable tested : Bool) : Bool :=
  surveillanceAppropriate link probable tested || exceeds k.action m

/-- Art. 8(1): above the action value, the three conditions are irrelevant. -/
theorem entitled_above_action (k : Kind) (m : Nat) (h : exceeds k.action m = true)
    (l p t : Bool) : entitledToSurveillance k m l p t = true := by
  simp [entitledToSurveillance, h]

/-- Art. 8(2): the individual record is open to the worker and, on request, to the
    authority. -/
def recordAccess (isWorkerConcerned isCompetentAuthority : Bool) : Bool :=
  isWorkerConcerned || isCompetentAuthority

/-- Art. 8(3)(b): the employer is informed of significant findings, subject to medical
    confidentiality. -/
def employerInformed (significant confidential : Bool) : Bool := significant && !confidential

/-! ## Transitional periods and derogations (Arts. 9 and 10) -/

/-- Art. 9: the longest transitional end, five years from 6 July 2005, plus up to four in
    agriculture and forestry. -/
def transitionalEnd (agricultureOrForestry : Bool) : Date :=
  (⟨2005, 7, 6⟩ : Date).addMonths (12 * (5 + if agricultureOrForestry then 4 else 0))

/-- Art. 9: 6 July 2010, and 6 July 2014 in agriculture and forestry. -/
theorem transitional_ends :
    transitionalEnd false = ⟨2010, 7, 6⟩ ∧ transitionalEnd true = ⟨2014, 7, 6⟩ := by decide

/-- Art. 9: only equipment given to workers before 6 July 2007 that does not allow the limit
    values to be respected benefits. -/
def transitionalBenefit (equipmentGiven today : Date) (limitsUnattainable agriculture : Bool) :
    Bool :=
  decide (equipmentGiven < ⟨2007, 7, 6⟩) && limitsUnattainable &&
    decide (today ≤ transitionalEnd agriculture)

/-- Art. 9: equipment given on 6 July 2007 is outside the transitional rule. -/
theorem equipment_cutoff :
    transitionalBenefit ⟨2007, 7, 5⟩ ⟨2009, 1, 1⟩ true false = true ∧
      transitionalBenefit ⟨2007, 7, 6⟩ ⟨2009, 1, 1⟩ true false = false := by decide

/-- Art. 9: the transitional rule is spent, whatever the sector. -/
theorem transitional_spent (g : Date) (l : Bool) :
    transitionalBenefit g ⟨2026, 12, 22⟩ l true = false := by
  have h : ¬ ((⟨2026, 12, 22⟩ : Date) ≤ transitionalEnd true) := by decide
  simp [transitionalBenefit, h]

/-- Art. 10(1): derogation for whole-body vibration in sea and air transport. -/
def transportDerogation (k : Kind) (seaOrAir dulyJustified limitUnattainable : Bool) : Bool :=
  (k == .wholeBody) && seaOrAir && dulyJustified && limitUnattainable

/-- Art. 10(1): never for hand-arm vibration. -/
theorem no_hand_arm_derogation (a b c : Bool) : transportDerogation .handArm a b c = false := rfl

/-- Art. 10(2): derogation for an exposure usually below the action value with occasional peaks:
    the average over 40 hours stays below the limit value and the pattern is less risky. -/
def intermittentDerogation (k : Kind) (usual average40h : Nat) (lowerRiskShown : Bool) : Bool :=
  decide (usual < k.action) && decide (average40h < k.limit) && lowerRiskShown

/-- Art. 10(2): an average equal to the limit value is refused. -/
theorem intermittent_boundary :
    intermittentDerogation .wholeBody 40 114 true = true ∧
      intermittentDerogation .wholeBody 40 115 true = false := by decide

/-- Art. 10(3) and (4): derogations are reviewed, and reported, every four years. -/
def derogationReviewDue (granted : Date) : Date := granted.addMonths (12 * 4)

/-! ## Delegation and addressees (Arts. 11 to 11b and 16) -/

/-- Art. 11 (Regulation (EU) 2019/1243): only strictly technical amendments of the Annex. -/
def delegatedAmendmentAllowed (strictlyTechnical toAnnex : Bool) : Bool :=
  strictlyTechnical && toAnnex

/-- Art. 11: the values of Art. 3 are outside the Annex and stay with the legislature. -/
theorem values_not_delegated (s : Bool) : delegatedAmendmentAllowed s false = false := by
  cases s <;> rfl

/-- Art. 11a(2): five years from 26 July 2019. -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2019, 7, 26⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 11a(2): the first period ends on 26 July 2024, opposition being due by 26 April. -/
theorem delegation_dates :
    delegation.firstEnd = some ⟨2024, 7, 26⟩ ∧ delegation.oppositionBy = some ⟨2024, 4, 26⟩ := by
  decide

/-- Arts. 11 and 11b: an urgent act, on imminent, direct and serious risks, applies at once and
    until an objection leads to its repeal. -/
def urgentActApplies (imminentSeriousRisk reasonsStated objection : Bool) : Bool :=
  imminentSeriousRisk && reasonsStated && !objection

/-- Art. 11b(2): an objection always ends the urgent act. -/
theorem objection_ends_urgent_act (i r : Bool) : urgentActApplies i r true = false := by
  cases i <;> cases r <;> rfl

/-- Art. 16: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

/-- Art. 14(2): Member States communicate the national provisions, already adopted or being
    adopted, to the Commission. -/
def mustCommunicate (adopted beingAdopted : Bool) : Bool := adopted || beingAdopted

end EuLaw.Social.VibrationAtWork
