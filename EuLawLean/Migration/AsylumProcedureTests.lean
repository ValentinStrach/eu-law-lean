import EuLawLean.Migration.AsylumProcedure

/-!
# Regulation (EU) 2024/1348 (Asylum Procedure Regulation): tests

Invented but realistic applicants in December 2026 and 2027, checked with `#guard`: the
transitional rules of Art. 79, registration and lodging deadlines, the duration of the
examination, inadmissibility after a return decision, the accelerated procedure and its 20 %
rule, the border procedure and its capacity, the safe country concepts, appeal time limits and
the right to remain. Recognition rates, capacity figures, candidate statuses and suspensions
below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.AsylumProcedure.Tests

open EuLaw.Time EuLaw.Migration.AsylumProcedure

-- Hypothetical national public holidays around Christmas 2026.
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-! ## Art. 79: dates and transition -/

#guard entryIntoForce == ⟨2024, 6, 11⟩
#guard governingGrant ⟨2026, 6, 11⟩ == .directive2013_32 && governingGrant ⟨2026, 6, 12⟩ == .regulation
#guard governingWithdrawal ⟨2026, 5, 1⟩ == .directive2013_32
-- Art. 61(2): exceptions for parts of territory or categories allowed from 27 February 2026.
#guard !exceptionsAllowed ⟨2026, 2, 26⟩ && exceptionsAllowed ⟨2026, 2, 27⟩
-- Art. 79(3), second subparagraph: early 20 % ground only if implemented before 27 February 2026.
#guard lowRecognitionGroundUsable (some ⟨2026, 1, 15⟩) ⟨2026, 3, 2⟩
#guard !lowRecognitionGroundUsable (some ⟨2026, 3, 1⟩) ⟨2026, 4, 1⟩
#guard lowRecognitionGroundUsable none ⟨2026, 6, 12⟩

/-! ## Arts. 26 to 28: registration and lodging -/

-- Application made on Friday 11 December 2026: register by Wednesday 16 December.
#guard Date.ofDays (registrationDeadline hol ⟨2026, 12, 11⟩ false) == ⟨2026, 12, 16⟩
-- Disproportionate numbers: 15 days end on Saturday 26 December, a holiday: Monday 28 December.
#guard Date.ofDays (registrationDeadline hol ⟨2026, 12, 11⟩ true) == ⟨2026, 12, 28⟩
-- Art. 27(3): a police station informs by the third working day, Wednesday 16 December;
-- registration then follows within five days, by Monday 21 December.
#guard Date.ofDays (informDeadline hol ⟨2026, 12, 11⟩) == ⟨2026, 12, 16⟩
#guard Date.ofDays (registrationDeadlineVia hol ⟨2026, 12, 11⟩ ⟨2026, 12, 16⟩ false) == ⟨2026, 12, 21⟩
-- Registered on 16 December: lodge within 21 days (6 January 2027), five days at the border
-- (21 December), an appointment within two months in a mass situation (16 February 2027).
#guard Date.ofDays (lodgingDeadline hol ⟨2026, 12, 16⟩ false false) == ⟨2027, 1, 6⟩
#guard Date.ofDays (lodgingDeadline hol ⟨2026, 12, 16⟩ true false) == ⟨2026, 12, 21⟩
#guard Date.ofDays (lodgingDeadline hol ⟨2026, 12, 16⟩ false true) == ⟨2027, 2, 16⟩

/-! ## Art. 35: duration of the examination -/

-- Lodged on Wednesday 6 January 2027.
def lodged : Date := ⟨2027, 1, 6⟩

#guard Date.ofDays (decisionDeadline hol lodged .merits [] false) == ⟨2027, 7, 6⟩
#guard Date.ofDays (decisionDeadline hol lodged .merits [.complexIssues] false) == ⟨2028, 1, 6⟩
#guard Date.ofDays (decisionDeadline hol lodged .accelerated [] false) == ⟨2027, 4, 6⟩
-- The accelerated procedure cannot be extended.
#guard decisionDeadline hol lodged .accelerated [.disproportionateNumber] false == decisionDeadline hol lodged .accelerated [] false
#guard Date.ofDays (decisionDeadline hol lodged .merits [] true) == ⟨2028, 10, 6⟩
-- Inadmissibility: two months end on Saturday 6 March 2027, so Monday 8 March.
#guard Date.ofDays (decisionDeadline hol lodged .inadmissibility [] false) == ⟨2027, 3, 8⟩
#guard Date.ofDays (decisionDeadline hol lodged .inadmissibility [.applicantFault] false) == ⟨2027, 5, 6⟩
-- Art. 38(1)(e) cases: ten working days, Wednesday 20 January 2027.
#guard Date.ofDays (decisionDeadline hol lodged .lateAfterReturn [] false) == ⟨2027, 1, 20⟩
#guard reviewIntervalMonths == 4 && postponementCapMonths == 21

/-! ## Art. 38: inadmissibility -/

-- Return decision received on Monday 7 December 2026: the seventh working day is 16 December.
#guard !lateAfterReturn [] ⟨2026, 12, 7⟩ ⟨2026, 12, 16⟩ true false
#guard lateAfterReturn [] ⟨2026, 12, 7⟩ ⟨2026, 12, 17⟩ true false
-- Not informed of the consequences, or new elements: the ground does not apply.
#guard !lateAfterReturn [] ⟨2026, 12, 7⟩ ⟨2026, 12, 17⟩ false false
#guard !lateAfterReturn [] ⟨2026, 12, 7⟩ ⟨2026, 12, 17⟩ true true
#guard mayRejectInadmissible false .subsequentNoNewElements && !mayRejectInadmissible false .safeThirdCountry
#guard Inadmissibility.examination .lateAfterReturn == .lateAfterReturn

/-! ## Art. 42: accelerated procedure -/

-- A national of a country with a 12 % Union-wide recognition rate.
def lowRate : Applicant := { recognitionRateBp := some 1200 }
#guard lowRate.accelerated && lowRate.grounds == [.lowRecognition]
-- A rate of 35 %: no ground.
#guard !({ recognitionRateBp := some 3500 } : Applicant).accelerated
-- A persecuted minority for which the rate is not representative.
#guard !({ recognitionRateBp := some 1200, nonRepresentative := true } : Applicant).accelerated
-- A significant change since the Eurostat data (or an Agency guidance note showing one).
#guard !({ recognitionRateBp := some 1200, significantChange := true } : Applicant).accelerated
-- An unaccompanied minor: point (h) does not count, point (c) does.
#guard !({ unaccompaniedMinor := true, unlawfulEntryLate := true } : Applicant).accelerated
#guard ({ unaccompaniedMinor := true, misled := true } : Applicant).accelerated
-- Art. 42(2): a too complex case continues as a regular merits examination.
#guard lowRate.procedure true == .merits && lowRate.procedure false == .accelerated
-- Art. 39(4): manifestly unfounded possible for the minor with point (h) circumstances.
#guard ({ unaccompaniedMinor := true, unlawfulEntryLate := true } : Applicant).mayBeManifestlyUnfounded

/-! ## Arts. 43 to 54: border procedure -/

-- Apprehended after an irregular crossing, screened, not authorised to enter.
def apprehended : BorderFacts := { situation := some .apprehension }
def normal : CapacityState := { current := 800, examinedThisYear := 2000, capacity := 1500, annualMax := 3000 }
def full : CapacityState := { current := 1500, examinedThisYear := 2000, capacity := 1500, annualMax := 3000 }
def maxed : CapacityState := { current := 900, examinedThisYear := 3000, capacity := 1500, annualMax := 3000, authorised50 := true }

#guard apprehended.eligible && !({ authorisedToEnter := true } : BorderFacts).eligible
#guard !({ situation := none } : BorderFacts).eligible
-- Art. 45(1): mandatory under point (j); relieved once capacity is reached (Art. 47(2)).
#guard borderMandatory lowRate apprehended normal
#guard !borderMandatory lowRate apprehended full && borderPermitted lowRate apprehended false
-- Point (c): relieved only by the annual maximum (Art. 47(3), Art. 50).
def misledAdult : Applicant := { misled := true }
#guard borderMandatory misledAdult apprehended full && !borderMandatory misledAdult apprehended maxed
-- Point (f): never relieved.
def dangerous : Applicant := { danger := true }
#guard borderMandatory dangerous apprehended maxed
-- Point (h) alone: not permitted unless inadmissible (Art. 44(1)).
def lateEntry : Applicant := { unlawfulEntryLate := true }
#guard !borderPermitted lateEntry apprehended false && borderPermitted lateEntry apprehended true
-- Art. 53: a minor with a low-rate nationality stays out; medical reasons stop the procedure.
#guard !borderPermitted { lowRate with unaccompaniedMinor := true } apprehended true
#guard !borderMandatory dangerous { apprehended with exceptions := [.medical] } normal
-- Art. 47(4): 60 000 of 600 000 arrivals give a capacity of 3 000.
def msArrivals : Arrivals := ⟨40000, 15000, 5000⟩
def euArrivals : Arrivals := ⟨400000, 150000, 50000⟩
#guard nationalCapacity msArrivals euArrivals == 3000
#guard annualMaximum ⟨2026, 6, 11⟩ 3000 == 0 && annualMaximum ⟨2026, 12, 11⟩ 3000 == 6000
#guard annualMaximum ⟨2027, 6, 13⟩ 3000 == 9000 && annualMaximum ⟨2028, 6, 13⟩ 3000 == 12000
#guard unionCapacity == 30000
-- Art. 47(5): implementing acts and capacity in place.
#guard implementingActDate 0 == ⟨2024, 8, 12⟩ && implementingActDate 1 == ⟨2027, 10, 15⟩
#guard capacityInPlaceBy 0 == ⟨2026, 6, 11⟩ && capacityInPlaceBy 1 == ⟨2028, 4, 15⟩
-- Art. 48(4): notified on 2 November 2026, from 3 November to 31 December 2026.
#guard !art48Window ⟨2026, 11, 2⟩ ⟨2026, 11, 2⟩ && art48Window ⟨2026, 11, 2⟩ ⟨2026, 12, 31⟩
#guard !art48Window ⟨2026, 11, 2⟩ ⟨2027, 1, 1⟩
-- Art. 51(2): registered on Wednesday 16 December 2026, 12 weeks end on 10 March 2027,
-- 16 weeks after a relocation transfer on 7 April 2027.
#guard Date.ofDays (borderEnd hol ⟨2026, 12, 16⟩ false) == ⟨2027, 3, 10⟩
#guard Date.ofDays (borderEnd hol ⟨2026, 12, 16⟩ true) == ⟨2027, 4, 7⟩
#guard locationsNotificationDate == ⟨2026, 4, 11⟩

/-! ## Arts. 57 to 64: safe country concepts -/

#guard ({ geneva := true } : ProtectionFacts).effective
#guard !({ geneva := true, geographicalLimitation := true } : ProtectionFacts).effective
#guard ({ allowedToRemain := true, subsistence := true, healthcare := true, education := true, untilDurableSolution := true } : ProtectionFacts).effective
#guard !({ allowedToRemain := true, subsistence := true, healthcare := true, education := true } : ProtectionFacts).effective
-- Art. 58: first country of asylum, and the assurance needed for an unaccompanied minor.
def fca : FirstAsylumFacts := ⟨true, true, true, true, false, false, false, false⟩
#guard fca.applies && !{ fca with rebutted := true }.applies
#guard !{ fca with unaccompaniedMinor := true, bestInterests := true }.applies
#guard { fca with unaccompaniedMinor := true, bestInterests := true, assurance := true }.applies
-- Art. 59: a designated safe third country, transit, an agreement.
def stc : SafeThirdFacts := { noPersecutionThreat := false, noSeriousHarm := false, nonRefoulement := false, protectionPossible := false, designated := true }
#guard !stc.applies && { stc with transit := true }.applies && { stc with agreement := true }.applies
#guard !{ stc with agreement := true, unaccompaniedMinor := true, bestInterests := true, assurance := true }.applies
-- Art. 62(1a): Annex II.
#guard annexII.length == 7
#guard unionSafeOrigin .morocco {} false && unionSafeOrigin .kosovo {} false
#guard !unionSafeOrigin .morocco {} true && !unionSafeOrigin (.other "Ruritania") {} false
-- Art. 62(1b): a hypothetical candidate State at 15 %, 20 % and 25 %.
#guard unionSafeOrigin (.other "Candidate A") { candidate := true, recognitionRateBp := 1500 } false
#guard unionSafeOrigin (.other "Candidate A") { candidate := true, recognitionRateBp := 2000 } false
#guard !unionSafeOrigin (.other "Candidate A") { candidate := true, recognitionRateBp := 2500 } false
#guard !unionSafeOrigin (.other "Candidate A") { candidate := true, armedConflict := true } false
-- Art. 61(5): nationality, excepted category, rebuttal.
#guard scoApplies true true false false && !scoApplies true true true false && !scoApplies true false false false
-- Art. 63: delegated act of 15 January 2027.
#guard Date.ofDays (suspensionEnd ⟨2027, 1, 15⟩ none 0) == ⟨2027, 4, 15⟩
#guard Date.ofDays (suspensionEnd ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) 0) == ⟨2027, 7, 15⟩
#guard Date.ofDays (suspensionEnd ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) 2) == ⟨2028, 6, 1⟩
#guard Date.ofDays (suspensionEnd ⟨2027, 1, 15⟩ (some ⟨2027, 3, 1⟩) 5) == ⟨2028, 6, 1⟩
#guard Date.ofDays (suspensionEnd ⟨2027, 1, 15⟩ (some ⟨2027, 5, 1⟩) 1) == ⟨2027, 4, 15⟩
-- Art. 64.
#guard !nationalDesignationAllowed true false false && !nationalDesignationAllowed false true true
#guard nationalDesignationAllowed false true false
#guard objectionTimely ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 8, 20⟩
#guard !objectionTimely ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 9, 2⟩
#guard !objectionTimely ⟨2027, 1, 10⟩ ⟨2028, 12, 1⟩ ⟨2029, 2, 1⟩

/-! ## Arts. 10, 67 and 68: remedies and right to remain -/

#guard rightToRemainAdministrative false false && !rightToRemainAdministrative true false
-- Decision notified on Friday 11 December 2026.
def notified : Date := ⟨2026, 12, 11⟩
#guard appealRange .inadmissible { art42Circumstance := true } == .short
#guard appealRange .unfounded {} == .standard && appealRange .withdrawal { art42Circumstance := true } == .standard
#guard validAppealLimit .short notified (.days 5) && validAppealLimit .short notified (.weeks 1)
#guard !validAppealLimit .short notified (.days 4) && !validAppealLimit .short notified (.days 14)
#guard validAppealLimit .standard notified (.weeks 2) && validAppealLimit .standard notified (.months 1)
#guard validAppealLimit .standard notified (.days 31) && !validAppealLimit .standard notified (.days 32)
#guard !validAppealLimit .standard notified (.weeks 1)
-- A ten-day limit from 11 December ends on Monday 21 December 2026.
#guard Date.ofDays (appealDeadline hol notified (.days 10)) == ⟨2026, 12, 21⟩
-- Art. 68(3).
#guard noAutomaticRemain .unfounded { accelerated := true }
#guard noAutomaticRemain .unfounded { border := true } && !noAutomaticRemain .unfounded { border := true, unaccompaniedMinor := true }
#guard noAutomaticRemain .inadmissible {} && !noAutomaticRemain .inadmissible { border := true, unaccompaniedMinor := true }
#guard noAutomaticRemain .implicitlyWithdrawn {} && noAutomaticRemain .unfounded { subsequent := true }
#guard !noAutomaticRemain .withdrawal {} && noAutomaticRemain .withdrawal { listedWithdrawalGround := true }
#guard mayRemainPendingAppeal .inadmissible {} true && !mayRemainPendingAppeal .inadmissible {} false
-- Art. 68(5)(a): at least five days to request to remain.
#guard validRequestLimit notified (.days 5) && !validRequestLimit notified (.days 3)
#guard !mayRemainFurtherAppeal false

end EuLaw.Migration.AsylumProcedure.Tests
