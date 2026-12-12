import EuLawLean.Social.EqualTreatment

/-!
# Tests: Directive 2000/78/EC and Directive (EU) 2023/970

Leading CJEU cases encoded as facts, and an invented workforce (a logistics company with
warehouse, office and engineering staff) for the pay transparency computations. Pay in euro
cents per hour.
-/

namespace EuLaw.Social.EqualTreatmentTests

open EuLaw.Time EuLaw.Social.EqualTreatment

/-! ## Directive 2000/78/EC: case law -/

/-- Mangold (C-144/04): unrestricted fixed-term contracts for workers aged 52 and over. The
    aim (vocational integration of older unemployed workers) is legitimate, but the measure goes
    beyond what is necessary. -/
def mangold : Case :=
  { ground := .age, conduct := .direct true true,
    defences := { age := some ⟨.labourMarket, true, false⟩ } }
#guard mangold.discrimination

/-- Palacios de la Villa (C-411/05): compulsory retirement at 65 under a collective agreement,
    with a full pension, to promote employment: justified under Art. 6(1). -/
def palacios : Case :=
  { ground := .age, field := .conditions, conduct := .direct true true,
    defences := { age := some ⟨.labourMarket, true, true⟩ } }
#guard !palacios.discrimination

/-- Age Concern England (C-388/07): an age rule justified only by the employer's own interest
    in reducing costs is not justified, however well targeted. -/
def costCutting : Case :=
  { ground := .age, conduct := .direct true true,
    defences := { age := some ⟨.employerSpecific, true, true⟩ } }
#guard costCutting.discrimination

/-- Prigge (C-447/09): pilots retired at 60 under a collective agreement. Air safety can make
    physical capabilities a genuine and determining requirement with a legitimate objective, but
    the limit is disproportionate where national and international rules allow flying until 65;
    Art. 2(5) does not cover a collective agreement measure not necessary for public security. -/
def prigge : Case :=
  { ground := .age, conduct := .direct true true,
    defences := { occupational := some ⟨true, true, false⟩,
                  age := some ⟨.otherSocialPolicy, true, false⟩ } }
#guard prigge.discrimination

/-- Egenberger (C-414/16): a church agency required church membership for a fixed-term post
    drafting a report on the UN Convention on racial discrimination. Without an objectively
    verifiable direct link between religion and that activity, Art. 4(2) does not apply. -/
def egenberger : Case :=
  { ground := .religionOrBelief, field := .access, conduct := .direct true true,
    defences := { ethos := some { ethosBasedOrganisation := true, grandfathered := true,
                                   genuine := true, legitimate := true,
                                   directLinkToActivity := false, proportionate := true } } }
#guard egenberger.discrimination

/-- A teacher of religion in a denominational school: all Art. 4(2) conditions met. -/
def religionTeacher : Case :=
  { ground := .religionOrBelief, field := .access, conduct := .direct true true,
    defences := { ethos := some { ethosBasedOrganisation := true, grandfathered := true,
                                   genuine := true, legitimate := true,
                                   directLinkToActivity := true, proportionate := true } } }
#guard !religionTeacher.discrimination

/-- IR v JQ (C-68/17): a Catholic head of department dismissed for remarrying, a loyalty
    requirement not imposed on non-Catholic heads of department: not genuine. -/
def irJq : Case :=
  { ground := .religionOrBelief, conduct := .direct true true,
    defences := { ethos := some { ethosBasedOrganisation := true, grandfathered := true,
                                   genuine := false, legitimate := true,
                                   directLinkToActivity := false, proportionate := false } } }
#guard irJq.discrimination

/-- The same ethos defence invoked against a difference based on sexual orientation does not
    apply (Art. 4(2), "should not justify discrimination on another ground"). -/
def ethosOtherGround : Case := { religionTeacher with ground := .sexualOrientation }
#guard ethosOtherGround.discrimination

/-- Indirect age discrimination: ten years of experience required for a post; justified as
    appropriate and necessary for a senior safety role, not for a junior clerk post. -/
def experienceSenior : Case :=
  { ground := .age, field := .access, conduct := .indirect true,
    defences := { objective := ⟨true, true, true⟩ } }
def experienceJunior : Case :=
  { ground := .age, field := .access, conduct := .indirect true,
    defences := { objective := ⟨true, true, false⟩ } }
#guard !experienceSenior.discrimination
#guard experienceJunior.discrimination

/-- Art. 2(2)(b)(ii): challenge to a general criterion where national law requires the employer
    to take appropriate measures eliminating the disadvantage from that criterion. -/
def disabilityIndirect : Case :=
  { ground := .disability, conduct := .indirect true, defences := { accommodationDuty := true } }
#guard !disabilityIndirect.discrimination

/-- Harassment related to sexual orientation: no defence. -/
def harassmentCase : Case :=
  { ground := .sexualOrientation, conduct := .harassment true true true,
    defences := { objective := ⟨true, true, true⟩, publicSecurityMeasure := true } }
#guard harassmentCase.discrimination

-- Outside the Directive: nationality (Art. 3(2)), state social security (Art. 3(3)), armed
-- forces age limits where excluded (Art. 3(4)).
#guard !({ ground := .nationality, conduct := .direct true true } : Case).discrimination
#guard !({ ground := .religionOrBelief, field := .stateSocialSecurity,
           conduct := .direct true true } : Case).discrimination
#guard !({ ground := .age, armedForces := true, armedForcesExcluded := true,
           conduct := .direct true true } : Case).discrimination
#guard ({ ground := .age, armedForces := true, conduct := .direct true true } : Case).discrimination

-- An instruction to discriminate is discrimination (Art. 2(4)).
#guard ({ ground := .religionOrBelief, conduct := .instruction } : Case).discrimination

/-! ## Reasonable accommodation (Art. 5), HK Danmark -/

/-- HK Danmark (C-335/11): a worker with long-term back pain (Ring) could have worked part-time;
    reduced hours were needed and not a disproportionate burden, and were refused. -/
def ring : Impairment := ⟨true, true⟩
def reducedHoursRefused : Accommodation := ⟨true, false, false, false⟩
#guard accommodationBreach ring reducedHoursRefused

-- A short illness is not a disability, so Art. 5 does not apply (Chacón Navas, C-13/05).
#guard !accommodationBreach ⟨false, true⟩ reducedHoursRefused

-- A costly adaptation is due when public subsidies cover the burden.
#guard accommodationBreach ring ⟨true, true, true, false⟩
#guard !accommodationBreach ring ⟨true, true, false, false⟩

/-! ## Individual application of disability-related criteria and accommodation -/

/-- Nobel Plastiques, C-397/18, paras. 59 to 75: an employer uses productivity, multi-skilling
    and absenteeism to select staff for dismissal. The court finds that these criteria put
    this worker with a disability at a particular disadvantage. Here adaptations are feasible
    and national law requires them. The sufficiency of steps actually taken is contested. -/
private def selectedForDismissal (measures : DismissalAccommodation) : Case :=
  { ground := .disability, field := .conditions,
    conduct := .indirect true, indirectContext := .disabledWorkerSelectionDismissal measures,
    defences := { accommodationDuty := true } }

#guard (selectedForDismissal .noneProvided).discrimination
#guard (selectedForDismissal .providedOnlyAfterDismissal).discrimination
-- Assignment to lighter pipes before dismissal: the court must decide whether this was
-- sufficient in the individual case. The judgment leaves that fact to the national court.
#guard (selectedForDismissal (.providedBeforeDismissal false)).discrimination
#guard !(selectedForDismissal (.providedBeforeDismissal true)).discrimination
-- An effective adjustment actually made does not create a national statutory obligation.
#guard !({ selectedForDismissal (.providedBeforeDismissal true) with defences := {} } :
    Case).indirectExcused
-- Point (i) remains a separate defence when its conditions are established.
#guard !({ selectedForDismissal .noneProvided with
    defences := { objective := ⟨true, true, true⟩ } } : Case).discrimination

/-- Bervidi, C-38/24, paras. 66 and 75 to 80: a station worker assists her child in receiving
    disability-related afternoon care. The worker herself has no disability. In these examples
    the court assesses the actual need, the effectiveness of the arrangements and the burden;
    the Court of Justice did not award her the particular fixed shift she requested. -/
private def stationWorker : Impairment := ⟨false, false⟩
private def afternoonCare : ChildCare := ⟨true, true⟩
private def fixedShift : Accommodation := ⟨true, false, false, false⟩

#guard accommodationBreach stationWorker fixedShift (some afternoonCare)
#guard !accommodationBreach stationWorker fixedShift
#guard !accommodationBreach stationWorker fixedShift (some ⟨true, false⟩)
#guard !accommodationBreach stationWorker fixedShift (some ⟨false, true⟩)
-- The relief is for the care-related need. An appropriate alternative can fulfil it. An
-- unremedied disproportionate burden defeats the obligation; sufficient public support counts.
#guard !accommodationBreach stationWorker { fixedShift with needed := false } (some afternoonCare)
#guard !accommodationBreach stationWorker { fixedShift with provided := true } (some afternoonCare)
#guard !accommodationBreach stationWorker { fixedShift with disproportionateBurden := true }
    (some afternoonCare)
#guard accommodationBreach stationWorker ⟨true, true, true, false⟩ (some afternoonCare)

/-- Bervidi, operative point 1: the apparently neutral rotating-shift rule particularly
    disadvantages this employee because of the assistance she gives her child. -/
private def rotatingShifts (care : ChildCare) (disadvantagedByCare : Bool) : Case :=
  { ground := .disability, conduct := .indirect disadvantagedByCare,
    indirectContext := .parentAssistingChild care,
    defences := { accommodationDuty := true } }

#guard (rotatingShifts afternoonCare true).discrimination
#guard !(rotatingShifts afternoonCare false).discrimination
#guard !(rotatingShifts ⟨true, false⟩ true).discrimination
#guard !(rotatingShifts ⟨false, true⟩ true).discrimination
-- A finding that the particular rule is objectively justified under point (i) concerns
-- the discrimination claim; entitlement to a reasonable accommodation is assessed separately.
#guard !({ rotatingShifts afternoonCare true with
    defences := { objective := ⟨true, true, true⟩ } } : Case).discrimination

/-! ## Burden of proof and victimisation -/

-- Prima facie facts in a civil case: the employer who cannot rebut loses.
#guard respondentLiable .civil false true false false
-- Criminal proceedings: the claimant (prosecution) must prove.
#guard !respondentLiable .criminal true true false false
-- Inquisitorial proceedings: depends on the Member State's choice (Art. 10(5)).
#guard respondentLiable .inquisitorial true true false false
#guard !respondentLiable .inquisitorial false true false false
-- Dismissal in reaction to a complaint, even an unsuccessful one.
#guard victimisation true true

/-! ## Directive (EU) 2023/970: reporting schedule -/

-- 320 workers: yearly from 2027 (first report, by 7 June 2027, on 2026).
#guard [2026, 2027, 2028, 2029, 2030].map (reportDue 320) == [false, true, true, true, true]
-- 200 workers: 2027, 2030, 2033.
#guard [2027, 2028, 2029, 2030, 2031, 2033].map (reportDue 200) ==
  [true, false, false, true, false, true]
-- 120 workers: 2031, 2034.
#guard [2027, 2030, 2031, 2032, 2034].map (reportDue 120) == [false, false, true, false, true]
-- 80 workers: never under Art. 9.
#guard (List.range 30).all (fun i => !reportDue 80 (2025 + i))
-- Band boundaries.
#guard [99, 100, 149, 150, 249, 250].map band ==
  [.voluntary, .triennialFrom2031, .triennialFrom2031, .triennialFrom2027, .triennialFrom2027,
   .yearly]

-- The closed form `reportsBy` agrees with enumeration.
#guard [80, 99, 100, 120, 149, 150, 200, 249, 250, 320, 5000].all fun n =>
  (List.range 30).all fun i => reportsBy n (2020 + i) == reportsByEnum n (2020 + i)
-- By 2035: 9 yearly reports, 3 triennial from 2027, 2 triennial from 2031.
#guard [320, 200, 120, 80].map (reportsBy · 2035) == [9, 3, 2, 0]

-- First deadline: Monday 7 June 2027.
#guard (reportDeadline 2027).Valid
#guard (reportDeadline 2027).weekday == .monday

/-! ## Pay gap computation: an invented logistics company -/

/-- Shorthand: a woman / man in a category with basic and variable hourly pay. -/
def W (c b v : Nat) : Worker := ⟨true, c, b, v⟩
def M (c b v : Nat) : Worker := ⟨false, c, b, v⟩

/-- Category 1, warehouse operatives; 2, office administration; 3, engineers (with bonuses). -/
def staff : List Worker :=
  [ M 1 1850 0, M 1 1900 50, M 1 1950 0, M 1 2000 50, W 1 1850 0, W 1 1900 0, W 1 1950 50,
    W 2 2200 0, W 2 2250 0, W 2 2300 0, W 2 2400 100, M 2 2300 0, M 2 2350 100,
    M 3 3400 300, M 3 3500 300, M 3 3600 400, M 3 3800 500, M 3 4200 600, W 3 3300 200,
    W 3 3350 300 ]

-- Hourly pay from annual pay: EUR 41 600 over 1 664 paid hours is EUR 25.00.
#guard hourlyFromAnnual 4160000 1664 == 2500

-- Overall mean gap: men 11 workers, women 9.
#guard (paysOf false Worker.hourly staff).length == 11
#guard (paysOf true Worker.hourly staff).length == 9
#guard meanGapBp Worker.hourly staff == some 1833
#guard meanFivePercent Worker.hourly staff
-- Gap in variable components (Art. 9(1)(b)): women earn 650 against 2300 cents in total.
#guard meanGapBp Worker.variableHourly staff == some 6545
-- Median gaps (Art. 9(1)(c)): men 2450, women 2250.
#guard median2 (paysOf false Worker.hourly staff) == 4900
#guard median2 (paysOf true Worker.hourly staff) == 4500
#guard medianGapBp Worker.hourly staff == some 816

-- By category (Art. 9(1)(g)).
#guard [1, 2, 3].map (categoryGapBp Worker.hourly · staff) == [some 170, some 263, some 1322]
#guard [1, 2, 3].map (fun c => meanFivePercent Worker.hourly (inCategory c staff)) ==
  [false, false, true]

-- Quartile bands (Art. 9(1)(f)): (women, size), lowest to highest.
#guard quartileBands Worker.hourly staff == [(2, 5), (3, 5), (4, 5), (0, 5)]
-- Variable components (Art. 9(1)(e)): (receiving, total) for women, then men.
#guard variableRecipients staff == ((4, 9), (8, 11))

/-! ## Counterexamples -/

/-- Composition effect: inside each category women and men are paid exactly the same, but women
    are concentrated in the lower-paid category, so the overall gap is 28.57 %. Art. 9(1)(a)
    reports it, but no category reaches 5 %, so Art. 10 requires no joint pay assessment. -/
def segregated : List Worker :=
  [W 1 2000 0, W 1 2000 0, W 1 2000 0, M 1 2000 0, W 2 4000 0, M 2 4000 0, M 2 4000 0,
   M 2 4000 0]
#guard meanGapBp Worker.hourly segregated == some 2857
#guard [1, 2].map (categoryGapBp Worker.hourly · segregated) == [some 0, some 0]

theorem overall_gap_without_category_gap :
    meanFivePercent Worker.hourly segregated = true ∧
    ∀ c ∈ [1, 2], meanFivePercent Worker.hourly (inCategory c segregated) = false := by
  decide

/-- Mean and median diverge: one highly paid man drives a mean gap above 5 % while the median
    gap is zero. -/
def topHeavy : List Worker :=
  [M 1 2500 0, M 1 2500 0, M 1 9000 0, W 1 2500 0, W 1 2500 0, W 1 2500 0]

theorem mean_gap_without_median_gap :
    meanFivePercent Worker.hourly topHeavy = true ∧ medianGapBp Worker.hourly topHeavy = some 0 := by
  decide

-- Gap in favour of women counts as a difference too (Art. 10(1)(a), "difference").
#guard meanFivePercent Worker.hourly [M 1 2000 0, W 1 2200 0]
#guard meanGapBp Worker.hourly [M 1 2000 0, W 1 2200 0] == some (-1000)
-- Exactly 5 % meets the threshold; 4.99 % does not.
#guard fivePercent 10000 9500
#guard !fivePercent 10000 9501

/-! ## Joint pay assessment (Art. 10) -/

/-- The company (220 workers) submits its report on 7 June 2027. -/
def submitted : Date := ⟨2027, 6, 7⟩

-- Six months under Regulation 1182/71: Tuesday 7 December 2027.
#guard Date.ofDays (remedyDeadline [] submitted) == ⟨2027, 12, 7⟩

/-- Follow-ups: category 3 not justified and not remedied. -/
def noAction : Nat → CategoryFollowUp := fun _ => {}
/-- Category 3 gap remedied by a pay adjustment on 1 December 2027. -/
def remedied : Nat → CategoryFollowUp := fun _ => { remediedOn := some ⟨2027, 12, 1⟩ }
/-- Category 3 remedied too late, on 3 January 2028. -/
def late : Nat → CategoryFollowUp := fun _ => { remediedOn := some ⟨2028, 1, 3⟩ }
/-- Category 3 gap justified by objective, gender-neutral criteria (for example on-call duty). -/
def justified : Nat → CategoryFollowUp := fun _ => { justified := true }

#guard !jointPayAssessmentRequired 220 staff [1, 2, 3] [] submitted ⟨2027, 12, 7⟩ noAction
#guard jointPayAssessmentRequired 220 staff [1, 2, 3] [] submitted ⟨2027, 12, 8⟩ noAction
#guard !jointPayAssessmentRequired 220 staff [1, 2, 3] [] submitted ⟨2028, 3, 1⟩ remedied
#guard jointPayAssessmentRequired 220 staff [1, 2, 3] [] submitted ⟨2028, 3, 1⟩ late
#guard !jointPayAssessmentRequired 220 staff [1, 2, 3] [] submitted ⟨2028, 3, 1⟩ justified
-- Same workforce data voluntarily reported by an employer of 90 workers: no Art. 10 duty.
#guard !jointPayAssessmentRequired 90 staff [1, 2, 3] [] submitted ⟨2028, 3, 1⟩ noAction
-- The segregated workforce never triggers it.
#guard !jointPayAssessmentRequired 300 segregated [1, 2] [] submitted ⟨2028, 3, 1⟩ noAction

/-! ## Other rules of Directive (EU) 2023/970 -/

-- Information request on Friday 15 January 2027: answer by Monday 15 March 2027.
#guard Date.ofDays (informationDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 3, 15⟩
-- Request on 31 December 2027: two months end 29 February 2028 (a Tuesday, leap year).
#guard Date.ofDays (informationDeadline [] ⟨2027, 12, 31⟩) == ⟨2028, 2, 29⟩
#guard mayBeExemptFromProgressionCriteria 49 && !mayBeExemptFromProgressionCriteria 50
#guard !payHistoryQuestionAllowed
#guard limitationCompliant 3 && !limitationCompliant 2

end EuLaw.Social.EqualTreatmentTests
