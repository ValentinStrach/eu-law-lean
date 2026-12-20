import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Electromagnetic fields at work: Directive 2013/35/EU

Source: Directive 2013/35/EU of the European Parliament and of the Council of 26 June 2013
on the minimum health and safety requirements regarding the exposure of workers to the
risks arising from physical agents (electromagnetic fields), OJ L 179, p. 1, ELI
<http://data.europa.eu/eli/dir/2013/35/oj>, version `32013L0035` as listed by CELLAR,
retrieved from CELLAR. Entry into force is on publication (Art. 18), the date from which the
delegation and the repeal run being 29 June 2013 (Arts. 12(2) and 17(1)).

Checked figures and rules:
* Art. 1: the twentieth individual Directive under Art. 16(1) of Directive 89/391/EEC; it
  covers known direct biophysical and indirect effects, not suggested long-term effects,
  nor contact with live conductors.
* Art. 2: fields up to 300 GHz; thermal, non-thermal and limb-current effects; health and
  sensory ELVs; low and high ALs.
* Art. 3: AL compliance deemed ELV compliance; on exceeding the ALs an action is needed
  unless the assessment proves the ELVs met and safety risks excluded; exceedance of the
  low ALs and of the sensory ELVs only under enumerated conditions.
* Art. 4: assessment by measurement or calculation when compliance cannot be reliably
  determined; the eleven points of particular attention; public workplaces exempt when
  restrictions are respected and risks excluded.
* Art. 5: an action plan once the ALs are exceeded unless the ELVs are proved met and
  safety risks excluded; nine plan items; signs above the ALs; immediate action above the
  ELVs.
* Art. 6: nine information and training topics.
* Art. 8: medical examinations when an unexpected effect is reported or the ELVs are
  exceeded, at no cost to the worker.
* Art. 9: penalties effective, proportionate and dissuasive.
* Art. 10: the MRI derogation with its five conditions, the military system and the other
  sectors, reported to the Commission.
* Art. 11: technical amendments, AL adjustments only while employers stay bound by the
  ELVs.
* Art. 12: delegation for five years from 29 June 2013, objection within two months,
  extended by two.
* Art. 13: the urgency procedure, the delegated act applying until objection.
* Art. 14: the practical guides at the latest six months before 1 July 2016.
* Art. 16: transposition by 1 July 2016.
* Art. 17: Directive 2004/40/EC repealed from 29 June 2013.
* Art. 18: entry into force on publication.
* Art. 19: addressed to the Member States.

Assumptions: none. Not modelled: Annexes I to IV (physical quantities, ELVs and ALs), which
keep the act partial.
-/

namespace EuLaw.Social.ElectromagneticFields

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 2(a): fields up to 300 GHz. -/
def inFrequencyRange (ghz : Nat) : Bool :=
  ghz ≤ 300

/-- Up to 300 GHz included. -/
theorem freq_300 : inFrequencyRange 300 = true := by decide

/-- Above, not covered. -/
theorem freq_301 : inFrequencyRange 301 = false := by decide

/-- Art. 1(4) and (5): the Directive does not cover suggested long-term effects or live conductors. -/
def covers (longTerm liveConductors : Bool) : Bool :=
  !longTerm && !liveConductors

/-- Long-term effects are not covered. -/
theorem long_term_not (b : Bool) : covers true b = false := rfl

/-- Live conductors are not covered. -/
theorem live_not (a : Bool) : covers a true = false := by
  cases a <;> rfl

/-- Otherwise the field is covered. -/
theorem covered : covers false false = true := rfl

/-- Art. 2(b): the direct biophysical effects. -/
inductive Effect where
  | thermal
  | nonThermal
  | limbCurrent
  deriving DecidableEq, Repr

/-- Three effects. -/
theorem effects_count : ([Effect.thermal, .nonThermal, .limbCurrent]).length = 3 := rfl

/-- Art. 2(e) and (f): the two kinds of ELVs. -/
inductive Elv where
  | health
  | sensory
  deriving DecidableEq, Repr

/-- They are distinct. -/
theorem elv_distinct : Elv.health ≠ Elv.sensory := by decide

/-! ## Exposure and action levels (Art. 3) -/

/-- Art. 3(3): AL compliance deems ELV compliance. -/
def deemedCompliant (alsExceeded : Bool) : Bool :=
  !alsExceeded

/-- Below the ALs, deemed compliant. -/
theorem deemed_below : deemedCompliant false = true := rfl

/-- Above, not deemed. -/
theorem not_deemed_above : deemedCompliant true = false := rfl

/-- Art. 3(3): on exceeding the ALs the employer acts unless the assessment proves the ELVs
    met and the safety risks excluded. -/
def mustAct (elvsProvedMet safetyRiskExcluded : Bool) : Bool :=
  !(elvsProvedMet && safetyRiskExcluded)

/-- A proved assessment dispenses with the action. -/
theorem no_action_when_proved : mustAct true true = false := rfl

/-- Otherwise the action is needed. -/
theorem action_otherwise : mustAct true false = true := rfl

/-- Art. 3(3)(a): the low electric-field ALs may be exceeded when the ELV condition holds,
    spark discharges are prevented and information is given. -/
def mayExceedLowElectricAls (elvCondition sparksPrevented infoGiven : Bool) : Bool :=
  elvCondition && sparksPrevented && infoGiven

/-- All three conditions. -/
theorem low_als_all : mayExceedLowElectricAls true true true = true := rfl

/-- Without the prevention of sparks, no. -/
theorem low_als_no_sparks (a b : Bool) : mayExceedLowElectricAls a false b = false := by
  cases a <;> cases b <;> rfl

/-- Art. 3(4)(a): sensory ELVs may be exceeded temporarily, below the health ELVs, with
    protection measures, action on transient symptoms and information. -/
def mayExceedSensoryElv (temporary healthElvsMet measuresTaken actionOnSymptoms
    infoGiven : Bool) : Bool :=
  temporary && healthElvsMet && measuresTaken && actionOnSymptoms && infoGiven

/-- Five conditions, all met. -/
theorem sensory_all :
    mayExceedSensoryElv true true true true true = true := rfl

/-- If the health ELVs are exceeded, no. -/
theorem sensory_health_exceeded (a c d e : Bool) :
    mayExceedSensoryElv a false c d e = false := by
  cases a <;> cases c <;> cases d <;> cases e <;> rfl

/-! ## Assessment (Art. 4) -/

/-- Art. 4(3): measurement or calculation when compliance cannot be reliably determined. -/
def assessmentMethod (readilyDetermined : Bool) : String :=
  if readilyDetermined then "readily accessible information" else "measurement or calculation"

/-- The measured case. -/
theorem measured : assessmentMethod false = "measurement or calculation" := rfl

/-- The documented one. -/
theorem documented : assessmentMethod true = "readily accessible information" := rfl

/-- Art. 4(5): the points of particular attention, (a) to (k). -/
def attentionPoints : List String :=
  ["ELVs and ALs", "frequency, level, duration", "direct biophysical effects",
   "workers at particular risk", "indirect effects", "replacement equipment",
   "health surveillance", "manufacturer information", "other health and safety information",
   "multiple sources", "multiple frequency fields"]

/-- Eleven points. -/
theorem attentionPoints_count : attentionPoints.length = 11 := rfl

/-- Art. 4(6): in public workplaces the exposure assessment is not needed when an evaluation
    exists, the restrictions are respected and the risks excluded. -/
def assessmentNeeded (alreadyEvaluated restrictionsRespected risksExcluded : Bool) : Bool :=
  !(alreadyEvaluated && restrictionsRespected && risksExcluded)

/-- The three conditions exempt it. -/
theorem public_exempt : assessmentNeeded true true true = false := rfl

/-- Without the evaluation, needed. -/
theorem no_evaluation_needed (b c : Bool) : assessmentNeeded false b c = true := by
  cases b <;> cases c <;> rfl

/-! ## Prevention (Art. 5) -/

/-- Art. 5(2): an action plan once the ALs are exceeded, unless the ELVs are proved met and
    the safety risks excluded. -/
def actionPlanNeeded (alsExceeded elvsProvedMet safetyRiskExcluded : Bool) : Bool :=
  alsExceeded && !(elvsProvedMet && safetyRiskExcluded)

/-- Above the ALs without proof, needed. -/
theorem plan_needed : actionPlanNeeded true false false = true := rfl

/-- With the proof, not. -/
theorem plan_not_needed : actionPlanNeeded true true true = false := rfl

/-- Art. 5(2): the nine items of the action plan, (a) to (i). -/
def actionPlanItems : List String :=
  ["working methods", "equipment choice", "technical measures", "delimitation and access",
   "spark discharges and contact currents", "maintenance", "workplace layout",
   "duration and intensity limits", "personal protection equipment"]

/-- Nine items. -/
theorem actionPlanItems_count : actionPlanItems.length = 9 := rfl

/-- Art. 5(4): workers at particular risk named by the Directive. -/
def particularRisk : List String :=
  ["implanted medical devices", "medical devices worn on the body", "pregnant workers"]

/-- Three groups. -/
theorem particularRisk_count : particularRisk.length = 3 := rfl

/-- Art. 5(5): signs are required above the ALs unless access is already restricted and
    workers are informed. -/
def signRequired (alsExceeded accessRestrictedElsewhere workersInformed : Bool) : Bool :=
  alsExceeded && !(accessRestrictedElsewhere && workersInformed)

/-- Otherwise signs are needed. -/
theorem signs_needed : signRequired true false false = true := rfl

/-- With restrictions and information, not. -/
theorem signs_not_needed : signRequired true true true = false := rfl

/-! ## Information, health surveillance, penalties (Arts. 6 to 9) -/

/-- Art. 6: the nine information and training topics, (a) to (i). -/
def informationTopics : List String :=
  ["measures taken", "ELV and AL values", "indirect effects", "assessment results",
   "detecting adverse effects", "transient symptoms", "health surveillance entitlement",
   "safe working practices", "workers at particular risk"]

/-- Nine topics. -/
theorem informationTopics_count : informationTopics.length = 9 := rfl

/-- Art. 8(2): medical examinations when an unexpected effect is reported or the ELVs are
    exceeded. -/
def examinationProvided (effectReported elvsExceeded : Bool) : Bool :=
  effectReported || elvsExceeded

/-- A reported effect suffices. -/
theorem exam_effect : examinationProvided true false = true := rfl

/-- An ELV exceedance suffices. -/
theorem exam_exceedance : examinationProvided false true = true := rfl

/-- Neither, no examination. -/
theorem exam_none : examinationProvided false false = false := rfl

/-- Art. 8(2): the costs are not borne by the worker. -/
def costsBorneByWorker : Bool := false

/-- None. -/
theorem no_cost_for_worker : costsBorneByWorker = false := rfl

/-- Art. 9: the three required qualities of the penalties. -/
def penaltyQualities : List String := ["effective", "proportionate", "dissuasive"]

/-- Three. -/
theorem penaltyQualities_count : penaltyQualities.length = 3 := rfl

/-! ## Derogations (Art. 10) -/

/-- Art. 10(1)(a): the MRI derogation needs the five conditions of the article. -/
def mriAllowed (elvsExceeded measuresApplied justified workplaceConsidered
    workersProtected : Bool) : Bool :=
  elvsExceeded && measuresApplied && justified && workplaceConsidered && workersProtected

/-- All five meet. -/
theorem mri_all : mriAllowed true true true true true = true := rfl

/-- Without the protection of workers, no derogation. -/
theorem mri_no_protection (a b c d : Bool) : mriAllowed a b c d false = false := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- Art. 10(1)(b): a military system is allowed when adverse health effects and safety risks
    are prevented. -/
def militaryAllowed (risksPrevented : Bool) : Bool :=
  risksPrevented

/-- Only when prevented. -/
theorem military_only_prevented : militaryAllowed false = false := rfl

/-! ## Delegation (Arts. 11 and 12) -/

/-- Art. 11(1)(c): the ALs may be adjusted only where employers remain bound by the ELVs. -/
def alAdjustable (newScientificEvidence employersBoundByElv : Bool) : Bool :=
  newScientificEvidence && employersBoundByElv

/-- With both. -/
theorem al_adjustable : alAdjustable true true = true := rfl

/-- Without the binding ELVs, no. -/
theorem al_not_adjustable (a : Bool) : alAdjustable a false = false := by
  cases a <;> rfl

/-- Art. 12(2): the delegation runs five years from 29 June 2013. -/
def delegationStart : Date := ⟨2013, 6, 29⟩

/-- Its first end, five years later. -/
def delegationEnd : Date := ⟨2018, 6, 29⟩

/-- The end is later than the start.
    -/
theorem delegation_ordered : delegationStart.toDays < delegationEnd.toDays := by decide

/-- Art. 12(5): the objection period is two months, extended by two at the initiative of the
    Parliament or the Council. -/
def objectionMonths (extended : Bool) : Nat :=
  if extended then 4 else 2

/-- Two months by default. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Four when extended. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-! ## Urgency procedure (Art. 13) -/

/-- Art. 13: a delegated act adopted under the urgency procedure applies until an objection
    is expressed. -/
def urgencyApplies (objection : Bool) : Bool :=
  !objection

/-- It applies without objection. -/
theorem urgency_without_objection : urgencyApplies false = true := rfl

/-- And is repealed after one. -/
theorem urgency_repealed : urgencyApplies true = false := rfl

/-! ## Final provisions (Arts. 14 to 18) -/

/-- Art. 16: transposition by 1 July 2016. -/
def transpositionDeadline : Date := ⟨2016, 7, 1⟩

/-- Art. 14: the practical guides at the latest six months before, so by 1 January 2016. -/
def guidesDeadline : Date := ⟨2016, 1, 1⟩

/-- The guides are due exactly six months before transposition. -/
theorem guides_six_months : guidesDeadline.addMonths 6 = transpositionDeadline := by decide

/-- Art. 17: Directive 2004/40/EC is repealed from 29 June 2013. -/
def repealDate : Date := ⟨2013, 6, 29⟩

/-- The repeal precedes the transposition deadline. -/
theorem repeal_before_transposition : repealDate.toDays < transpositionDeadline.toDays := by
  decide

/-- Art. 18: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry is the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 19: the Member States are the addressees. -/
def addressees : List String := ["Member States"]

/-- One class. -/
theorem addressees_count : addressees.length = 1 := rfl

end EuLaw.Social.ElectromagneticFields
