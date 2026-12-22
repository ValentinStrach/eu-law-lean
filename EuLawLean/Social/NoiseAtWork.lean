import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Directive 2003/10/EC: noise at work

Source: Directive 2003/10/EC of the European Parliament and of the Council of 6 February 2003 on
the minimum health and safety requirements regarding the exposure of workers to the risks
arising from physical agents (noise), OJ L 42, 15.2.2003, p. 38, ELI
<http://data.europa.eu/eli/dir/2003/10/oj>, consolidated version of 26 July 2019
(`02003L0010-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02003L0010-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended in 2007, 2014 and 2019 (the consolidated text used here).
* Art. 18: entry into force on the day of publication, 15 February 2003; Art. 17 gave the
  Member States until 15 February 2006 to transpose it.

## Provisions modelled

* Art. 3(1): the three daily noise exposure levels, 80, 85 and 87 dB(A), and the three peak
  sound pressures, 112, 140 and 200 Pa, proved strictly ordered, with the dB(C) figures of the
  footnotes (135, 137, 140) proved ordered too.
* Exceedance of a value proved strict: at the value itself it is not exceeded, one unit above
  it is.
* Art. 3(2): the attenuation of hearing protectors counts for the exposure limit values and
  not for the action values, proved to bring a worker under the limit while the upper action
  value stays exceeded.
* Art. 3(3): the weekly average allowed only where it does not exceed the limit value.
* Art. 17: transposition before 15 February 2006, proved to be exactly 36 months after
  publication.
* Art. 18: entry into force on the publication day itself, by the `.dayOfPublication` rule.

* Second part of the module: scope and definitions (Arts. 1, 2), risk assessment (Art. 4), the
  employer's obligations by level (Arts. 5 to 9), health surveillance and derogations (Arts. 10,
  11), delegation, code of conduct, repeal and addressees (Arts. 12 to 12b, 14, 15, 19).

## Assumptions and readings

* Levels are whole dB(A), dB(C) and pascals; the footnotes' dB(C) equivalents are kept as
  data.
* The attenuation is a whole number of decibels subtracted from the measured level.
* Art. 5 to 10 use both "exceeds" and "at or above": each obligation keeps its own wording.
-/

namespace EuLaw.Social.NoiseAtWork

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3(1): the values -/

/-- Art. 3(1)(c): the lower exposure action value, 80 dB(A). -/
def lowerActionDb : Nat := 80

/-- Art. 3(1)(b): the upper exposure action value, 85 dB(A). -/
def upperActionDb : Nat := 85

/-- Art. 3(1)(a): the exposure limit value, 87 dB(A). -/
def exposureLimitDb : Nat := 87

/-- The three daily levels are strictly ordered. -/
theorem daily_levels_ordered : lowerActionDb < upperActionDb ∧ upperActionDb < exposureLimitDb :=
  ⟨by decide, by decide⟩

/-- Art. 3(1)(c): the lower peak sound pressure, 112 Pa. -/
def lowerActionPa : Nat := 112

/-- Art. 3(1)(b): the upper peak sound pressure, 140 Pa. -/
def upperActionPa : Nat := 140

/-- Art. 3(1)(a): the peak sound pressure of the limit value, 200 Pa. -/
def exposureLimitPa : Nat := 200

/-- The three peak pressures are strictly ordered. -/
theorem peak_levels_ordered : lowerActionPa < upperActionPa ∧ upperActionPa < exposureLimitPa :=
  ⟨by decide, by decide⟩

/-- The dB(C) figures of the footnotes, as data: 135, 137 and 140. -/
def peakDbC : List Nat := [135, 137, 140]

theorem peakDbC_ordered : peakDbC = [135, 137, 140] := rfl

theorem peakDbC_strictly_increasing : 135 < 137 ∧ 137 < 140 := ⟨by decide, by decide⟩

/-! ## Exceedance -/

/-- A value is exceeded when the measurement is strictly above it. -/
def exceeds (value measured : Nat) : Bool :=
  decide (value < measured)

/-- At the upper action value nothing is exceeded. -/
theorem at_upper_action : exceeds upperActionDb 85 = false := by decide

/-- One dB above it, it is. -/
theorem above_upper_action : exceeds upperActionDb 86 = true := by decide

/-- At the exposure limit nothing is exceeded. -/
theorem at_limit : exceeds exposureLimitDb 87 = false := by decide

/-- Above it, it is. -/
theorem above_limit : exceeds exposureLimitDb 88 = true := by decide

/-! ## Art. 3(2): hearing protectors -/

/-- Art. 3(2): the assessed exposure takes the protectors' attenuation into account for the
    limit values only. -/
def assessed (measured attenuationDb : Nat) (isExposureLimitValue : Bool) : Nat :=
  if isExposureLimitValue then measured - attenuationDb else measured

/-- For the limit value, 90 dB measured and 10 dB of protection assess to 80 dB. -/
theorem protectors_count_for_limit : assessed 90 10 true = 80 := by decide

/-- For the action values, the same worker is assessed at 90 dB. -/
theorem protectors_ignored_for_action : assessed 90 10 false = 90 := by decide

/-- With the protectors the worker is under the exposure limit value. -/
theorem protection_brings_under_limit : exceeds exposureLimitDb (assessed 90 10 true) = false := by
  decide

/-- But the upper action value is still exceeded, protectors not counting for it. -/
theorem upper_action_still_exceeded : exceeds upperActionDb (assessed 90 10 false) = true := by
  decide

/-! ## Art. 3(3): the weekly average -/

/-- Art. 3(3): the weekly average may replace the daily level only if it does not exceed
    the 87 dB(A) limit value. -/
def weeklyAverageAllowed (weeklyLevelDb : Nat) : Bool :=
  !exceeds exposureLimitDb weeklyLevelDb

/-- A weekly level of 87 dB(A) is allowed. -/
theorem weekly_at_limit : weeklyAverageAllowed 87 = true := by decide

/-- 88 dB(A) is not. -/
theorem weekly_above_limit : weeklyAverageAllowed 88 = false := by decide

/-! ## Arts. 17 and 18: dates -/

/-- OJ L 42 of 15 February 2003. -/
def publication : Date := ⟨2003, 2, 15⟩

/-- Art. 17: transposition before 15 February 2006. -/
def transpositionDeadline : Date := ⟨2006, 2, 15⟩

/-- Exactly three years after publication (36 months). -/
theorem transposition_three_years :
    transpositionDeadline = publication.addMonths 36 := by decide

/-- Art. 18: entry into force on the publication day itself. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The publication-day rule returns the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Directive entered into force on 15 February 2003. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2003, 2, 15⟩ := rfl

/-- And transposition was due three years later. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by
  decide

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2): the Directive applies where workers are, or are likely to be, exposed to risks
    from noise as a result of their work. -/
def inScope (exposed likelyExposed fromWork : Bool) : Bool := (exposed || likelyExposed) && fromWork

/-- Art. 2: the three physical parameters. -/
inductive Parameter where
  | peakSoundPressure
  | dailyExposure
  | weeklyExposure
  deriving DecidableEq, Repr

/-- Art. 2(b) and (c): the nominal reference duration in hours; a peak has none. -/
def Parameter.referenceHours : Parameter → Option Nat
  | .peakSoundPressure => none
  | .dailyExposure => some 8
  | .weeklyExposure => some (5 * 8)

/-- Art. 2(c): a nominal week is forty hours. -/
theorem weekly_reference : Parameter.weeklyExposure.referenceHours = some 40 := rfl

/-! ## Risk assessment (Art. 4) -/

/-- Art. 4(6): the points (a) to (j) that receive particular attention. -/
inductive RiskFactor where
  | levelTypeDuration
  | limitAndActionValues
  | sensitiveGroups
  | ototoxicAndVibration
  | warningSignals
  | manufacturerInformation
  | quieterEquipment
  | exposureBeyondHours
  | healthSurveillanceInformation
  | hearingProtectorsAvailable
  deriving DecidableEq, Repr

/-- Art. 4(6): the ten points in the order of the text. -/
def riskFactors : List RiskFactor :=
  [.levelTypeDuration, .limitAndActionValues, .sensitiveGroups, .ototoxicAndVibration,
    .warningSignals, .manufacturerInformation, .quieterEquipment, .exposureBeyondHours,
    .healthSurveillanceInformation, .hearingProtectorsAvailable]

/-- Art. 4(6): an assessment considers every point. -/
def assessmentCovers (considered : List RiskFactor) : Bool :=
  riskFactors.all (fun f => considered.contains f)

/-- Art. 4(6): the full list is enough, the empty one is not. -/
theorem assessment_examples : assessmentCovers riskFactors = true ∧ assessmentCovers [] = false := by
  decide

/-- Art. 4(5): the assessment takes the measurement inaccuracy into account; a level is safely
    below a value only if the upper end of the interval is. -/
def certainlyNotExceeded (value measured inaccuracy : Nat) : Bool :=
  decide (measured + inaccuracy ≤ value)

/-- Art. 4(5): a measured 86 dB(A) with an inaccuracy of 2 does not clear the limit of 87. -/
theorem inaccuracy_matters :
    certainlyNotExceeded exposureLimitDb 86 0 = true ∧
      certainlyNotExceeded exposureLimitDb 86 2 = false := by decide

/-- Art. 4(7): the recorded assessment is updated after significant changes or when health
    surveillance shows the need. -/
def assessmentUpdateNeeded (significantChanges surveillanceShowsNeed : Bool) : Bool :=
  significantChanges || surveillanceShowsNeed

/-! ## Employer obligations by level (Arts. 5 to 8) -/

/-- Arts. 5(2) and (3), 6(1), 7(1), 8 and 10(2): obligations triggered by the exposure. -/
inductive Obligation where
  /-- Art. 8: information and training, at or above the lower action value. -/
  | informAndTrain
  /-- Art. 6(1)(a): hearing protectors made available, above the lower action value. -/
  | offerProtectors
  /-- Art. 6(1)(b): hearing protectors used, at or above the upper action value. -/
  | useProtectors
  /-- Art. 5(2): programme of measures, above the upper action value. -/
  | reductionProgramme
  /-- Art. 5(3): marking and delimitation, above the upper action value. -/
  | markAreas
  /-- Art. 10(2): right to a hearing check, above the upper action value. -/
  | hearingCheck
  deriving DecidableEq, Repr

/-- Arts. 5, 6, 8 and 10: whether a daily level (protectors ignored, Art. 3(2)) triggers an
    obligation. The text says "exceeds" for some and "at or above" for others. -/
def Obligation.triggered (level : Nat) : Obligation → Bool
  | .informAndTrain => decide (lowerActionDb ≤ level)
  | .offerProtectors => decide (lowerActionDb < level)
  | .useProtectors => decide (upperActionDb ≤ level)
  | .reductionProgramme => decide (upperActionDb < level)
  | .markAreas => decide (upperActionDb < level)
  | .hearingCheck => decide (upperActionDb < level)

/-- Arts. 6(1)(a) and 8: exactly at 80 dB(A), workers are informed but protectors need not be
    offered. -/
theorem at_lower_value :
    Obligation.informAndTrain.triggered 80 = true ∧
      Obligation.offerProtectors.triggered 80 = false := by decide

/-- Arts. 5(2) and 6(1)(b): exactly at 85 dB(A), protectors are worn but no programme is due. -/
theorem at_upper_value :
    Obligation.useProtectors.triggered 85 = true ∧
      Obligation.reductionProgramme.triggered 85 = false := by decide

/-- Arts. 5 to 8 and 10: obligations never disappear when the level rises. -/
theorem triggered_mono (o : Obligation) {a b : Nat} (h : a ≤ b) (ha : o.triggered a = true) :
    o.triggered b = true := by
  cases o <;> simp only [Obligation.triggered, decide_eq_true_eq] at ha ⊢ <;> omega

/-- Art. 7(2): the three steps after an exposure above the limit value. -/
def overexposureSteps (immediateReduction reasonsIdentified measuresAmended : Bool) : Bool :=
  immediateReduction && reasonsIdentified && measuresAmended

/-- Art. 5(4): noise in rest facilities is reduced to a level compatible with their purpose (an
    input). -/
def restFacilityAcceptable (compatibleLevel level : Nat) : Bool := decide (level ≤ compatibleLevel)

/-- Art. 9: the three matters on which workers are consulted in particular. -/
inductive ConsultationMatter where
  | riskAssessment
  | reductionActions
  | choiceOfProtectors
  deriving DecidableEq, Repr

/-! ## Health surveillance and derogations (Arts. 10 and 11) -/

/-- Art. 10(2): the check of hearing is a right above the upper action value; audiometric
    testing is available above the lower one if a risk to health is indicated. -/
def hearingTestAvailable (level : Nat) (riskIndicated : Bool) : Bool :=
  decide (upperActionDb < level) || (decide (lowerActionDb < level) && riskIndicated)

/-- Art. 10(2): between the two values, everything depends on the assessment. -/
theorem between_values :
    hearingTestAvailable 83 true = true ∧ hearingTestAvailable 83 false = false ∧
      hearingTestAvailable 86 false = true := by decide

/-- Art. 10(4): with damage found to result from noise at work, the employer reviews the
    assessment and the measures, follows the advice and extends surveillance to workers
    similarly exposed. -/
def employerFollowUp (damageFromWork reviewedAssessment reviewedMeasures advice others : Bool) :
    Bool :=
  !damageFromWork || (reviewedAssessment && reviewedMeasures && advice && others)

/-- Art. 11(1): the provisions from which a derogation is possible. -/
def derogable : List String := ["6(1)(a)", "6(1)(b)", "7"]

/-- Art. 11(1) and (2): a derogation needs an exceptional situation where protectors would cause
    a greater risk, the consultation of both sides of industry, conditions minimising the risks
    and increased surveillance. -/
def derogationAllowed (greaterRiskWithProtectors consultation risksMinimised surveillance : Bool) :
    Bool :=
  greaterRiskWithProtectors && consultation && risksMinimised && surveillance

/-- Art. 11(2) and (3): derogations are reviewed, and reported, every four years. -/
def derogationReviewDue (granted : Date) : Date := granted.addMonths (12 * 4)

/-! ## Delegation and final provisions (Arts. 12 to 12b, 14, 15 and 19) -/

/-- Art. 12 (Regulation (EU) 2019/1243): the Commission makes only strictly technical
    amendments by delegated act. -/
def delegatedAmendmentAllowed (strictlyTechnical : Bool) : Bool := strictlyTechnical

/-- Art. 12a(2): five years from 26 July 2019. -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2019, 7, 26⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 12a(2): the first period ends on 26 July 2024, with a report by 26 October 2023. -/
theorem delegation_dates :
    delegation.firstEnd = some ⟨2024, 7, 26⟩ ∧ delegation.reportBy = some ⟨2023, 10, 26⟩ := by
  decide

/-- Arts. 12 and 12b: an urgent act, on imminent, direct and serious risks, applies at once and
    until an objection leads to its repeal. -/
def urgentActApplies (imminentSeriousRisk reasonsStated objection : Bool) : Bool :=
  imminentSeriousRisk && reasonsStated && !objection

/-- Art. 12b(2): an objection always ends the urgent act. -/
theorem objection_ends_urgent_act (i r : Bool) : urgentActApplies i r true = false := by
  cases i <;> cases r <;> rfl

/-- Art. 14: the code of conduct covers the music and entertainment sectors. -/
def codeOfConductSectors : List String := ["music", "entertainment"]

/-- Art. 15: Directive 86/188/EEC is repealed on the transposition date of Art. 17(1). -/
def oldDirectiveRepealed (d : Date) : Bool := decide (transpositionDeadline ≤ d)

theorem repeal_boundary :
    oldDirectiveRepealed ⟨2006, 2, 14⟩ = false ∧ oldDirectiveRepealed ⟨2006, 2, 15⟩ = true := by
  decide

/-- Art. 19: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

end EuLaw.Social.NoiseAtWork
