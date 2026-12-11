import EuLawLean.Migration.IntraCorporateTransfer

/-!
# Directive 2014/66/EU (intra-corporate transferees): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 24 to 28), national
transpositions (Arts. 5(1)(b), 12(2), 15(5)), the group test (Art. 3(l)), the admission of a
manager, a specialist and a trainee employee and the grounds for rejection (Arts. 5 to 7),
withdrawal and renewal (Arts. 8, 15), the competent Member State (Art. 11(3)), the permit
validity (Art. 13(2)), short-term mobility of 90 days in any 180-day period (Art. 21) and
long-term mobility (Art. 22).
-/

namespace EuLaw.Migration.IntraCorporateTransfer.Tests

open EuLaw.Time EuLaw.Migration.IntraCorporateTransfer
open EuLaw.Migration.SchengenBorders (Stay)

/-! ## Dates (Arts. 24, 25, 27 and 28) -/

#guard entryIntoForce == ⟨2014, 5, 28⟩
#guard reportDue 0 == ⟨2019, 11, 29⟩ && reportDue 2 == ⟨2025, 11, 29⟩
#guard statisticsDue firstReferenceYear == ⟨2018, 6, 30⟩
#guard entryIntoForce < transpositionDeadline

/-! ## National laws -/

-- The minimum transposition: three months of prior employment, no option used.
def minimal : NationalLaw := {}

-- A strict transposition: the longest prior employment allowed, a six-month cooling-off period,
-- renewal at the latest 90 days before expiry, early mobility applications.
def strict : NationalLaw :=
  { priorMonthsManager := 12, priorMonthsTrainee := 6, requireResources := true,
    requireTrainingAgreement := true, coolingOffMonths := 6, renewalDaysBefore := some 90,
    requireEarlyMobilityApplication := true }

#guard minimal.compliant && strict.compliant
-- Art. 5(1)(b): 18 months of prior employment for managers, or 9 for trainees, is too much.
#guard !({ priorMonthsManager := 18 } : NationalLaw).compliant
#guard !({ priorMonthsTrainee := 9 } : NationalLaw).compliant
-- Art. 5(1)(b): two months is below the floor of three.
#guard !({ priorMonthsManager := 2 } : NationalLaw).compliant
-- Art. 12(2): a cooling-off period of one year breaches the six-month cap.
#guard !({ coolingOffMonths := 12 } : NationalLaw).compliant
-- Art. 15(5): a renewal deadline of 120 days before expiry breaches the 90-day cap.
#guard !({ renewalDaysBefore := some 120 } : NationalLaw).compliant

/-! ## Art. 3(l): group of undertakings -/

-- A subsidiary held at 51 %, a joint venture at 50/50, a minority stake with board control.
#guard ({ capitalBp := 5100 } : Link).group
#guard !({ capitalBp := 5000, votesBp := 5000 } : Link).group
#guard ({ capitalBp := 3000, boardAppointable := 4, boardSize := 7 } : Link).group
#guard !({ capitalBp := 3000, boardAppointable := 3, boardSize := 6 } : Link).group
#guard ({ unifiedManagement := true } : Link).group

/-! ## Arts. 2, 5 and 7: admission -/

-- A software architect of an Indian parent, seconded to its German subsidiary (held at 100 %)
-- for 24 months, paid EUR 6 500 a month against EUR 6 200 for comparable nationals.
def architect : Applicant :=
  { category := .specialist, link := some { capitalBp := 10000 }, priorMonths := 14,
    payCents := 650000, comparablePayCents := 620000, plannedMonths := 24 }

#guard inScope architect && sameGroup architect
#guard criteriaMet minimal architect && criteriaMet strict architect
#guard admissible minimal architect {} && admissible strict architect {}
#guard !mustReject strict architect {}

-- The same architect paid EUR 5 000: fails Art. 5(4)(b), rejection mandatory (Art. 7(1)(a)).
def underpaid : Applicant := { architect with payCents := 500000 }
#guard !criteriaMet minimal underpaid && mustReject minimal underpaid {}

-- A manager with eight months in the group: enough under the minimal law, not under the strict
-- one (Art. 5(1)(b)).
def manager : Applicant :=
  { category := .manager, priorMonths := 8, payCents := 900000, comparablePayCents := 850000,
    plannedMonths := 36 }
#guard criteriaMet minimal manager && !criteriaMet strict manager
-- A 36-month transfer is the maximum for a manager (Art. 12(1)) ...
#guard durationOk manager
-- ... but not for a trainee employee.
def trainee : Applicant :=
  { category := .trainee, priorMonths := 6, payCents := 280000, comparablePayCents := 280000,
    plannedMonths := 12 }
#guard durationOk trainee && !durationOk { trainee with plannedMonths := 18 }
-- The strict law requires a training agreement of trainee employees (Art. 5(6)).
#guard criteriaMet strict trainee && !criteriaMet strict { trainee with trainingAgreement := false }
#guard criteriaMet minimal { trainee with trainingAgreement := false }

-- Exclusions (Art. 2(2)) and residence in the Union at the time of application (Art. 2(1)).
#guard !inScope { architect with exclusions := [.posted] }
#guard !inScope { architect with residesOutside := false }

-- A transferee who already spent 36 months: maximum reached, rejection mandatory (Art. 7(1)(d)).
def secondTransfer : Applicant := { manager with monthsUsed := 36, plannedMonths := 12 }
#guard maxReached secondTransfer && mustReject minimal secondTransfer {}

-- A shell host entity (Art. 7(1)(c)) and an employer sanctioned for illegal work (Art. 7(2)).
#guard mustReject minimal architect { shellHost := true }
#guard mustReject minimal architect { sanctionedAppropriate := true }
-- Insolvency is only an optional ground (Art. 7(3)(b)).
#guard !mustReject minimal architect { insolvent := true }
#guard mayReject minimal architect { insolvent := true } none ⟨2026, 3, 2⟩

-- Art. 12(2) and 7(4): after a transfer that ended on 31 March 2026, a new application on
-- 15 July 2026 may be rejected under the strict law (cooling-off to 30 September 2026) but not
-- under the minimal law; on 1 October 2026 it is no longer caught.
#guard reapplicationFrom strict ⟨2026, 3, 31⟩ == ⟨2026, 9, 30⟩
#guard mayReject strict architect {} (some ⟨2026, 3, 31⟩) ⟨2026, 7, 15⟩
#guard !mayReject minimal architect {} (some ⟨2026, 3, 31⟩) ⟨2026, 7, 15⟩
#guard !mayReject strict architect {} (some ⟨2026, 3, 31⟩) ⟨2026, 10, 1⟩

/-! ## Art. 8: withdrawal and renewal -/

#guard mustWithdraw { otherPurpose := true }
#guard !mustWithdraw { mobilityBreached := true } && mayWithdraw minimal architect { mobilityBreached := true }
#guard mustRefuseRenewal secondTransfer {} && !mustWithdraw {}

/-! ## Art. 11(3): competent Member State -/

-- First stay in France (60 days), then Germany (300 days): the application goes to Germany.
#guard competentState [⟨"FR", 60⟩, ⟨"DE", 300⟩] == some "DE"
-- First stay in Italy (200 days), then Spain (100 days), back to Italy (40 days): Italy.
#guard competentState [⟨"IT", 200⟩, ⟨"ES", 100⟩, ⟨"IT", 40⟩] == some "IT"
-- Belgium 100 days, Netherlands 80, Belgium 50, Netherlands 90: the Netherlands (170 against 150).
#guard competentState [⟨"BE", 100⟩, ⟨"NL", 80⟩, ⟨"BE", 50⟩, ⟨"NL", 90⟩] == some "NL"
-- Submitting to France in the first case may be sanctioned (Art. 23(7)(c)).
#guard wrongStateSanctionable [⟨"FR", 60⟩, ⟨"DE", 300⟩] "FR"
#guard !wrongStateSanctionable [⟨"FR", 60⟩, ⟨"DE", 300⟩] "DE"

/-! ## Art. 13(2): permit validity -/

-- A 24-month transfer: a permit of one year at least, extendable to three years.
#guard minValidity 24 == 12 && validityOk .specialist 24 12 && validityOk .specialist 24 36
#guard !validityOk .specialist 24 6 && !validityOk .specialist 24 40
-- A 7-month transfer: a permit of 7 months is enough.
#guard minValidity 7 == 7 && validityOk .manager 7 7
-- A trainee employee: never more than 12 months.
#guard validityOk .trainee 12 12 && !validityOk .trainee 12 13

/-! ## Art. 15: procedure -/

-- Complete application on Monday 2 March 2026: 90 days end on Sunday 31 May 2026, so the
-- deadline moves to Monday 1 June 2026 (Regulation 1182/71, Art. 3(4)).
#guard decisionDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 6, 1⟩ : Date).toDays
-- A suspension of 14 days while documents are awaited (Art. 15(2)): Monday 15 June 2026.
#guard decisionDeadline [] ⟨2026, 3, 2⟩ 14 == (⟨2026, 6, 15⟩ : Date).toDays
-- Renewal: permit expiring on 30 June 2027. Under the strict law the application must be in
-- by 1 April 2027 (90 days before); under the minimal law any date before expiry is timely.
#guard renewalTimely strict ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩
#guard !renewalTimely strict ⟨2027, 4, 2⟩ ⟨2027, 6, 30⟩
#guard renewalTimely minimal ⟨2027, 6, 29⟩ ⟨2027, 6, 30⟩
#guard !renewalTimely minimal ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩
-- Art. 15(6): the transferee stays while the timely renewal is pending.
#guard mayStayDuringRenewal true false && !mayStayDuringRenewal false false

/-! ## Art. 19: family members -/

-- Family application lodged with the transferee's application: same 90-day deadline.
#guard familyDecisionDeadline [] ⟨2026, 3, 2⟩ == decisionDeadline [] ⟨2026, 3, 2⟩
#guard familyPermitEnd ⟨2028, 2, 29⟩ == ⟨2028, 2, 29⟩ && familyMayWork true

/-! ## Art. 21: short-term mobility -/

-- Three months in Austria, 1 January to 31 March 2026: 90 days, allowed.
def austria90 : List Stay := [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 31⟩ }]
#guard shortTermOk austria90
-- One more day (to 1 April 2026) breaches the rule.
#guard !shortTermOk [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 4, 1⟩ }]
-- 60 days in January and February, then 40 days from 1 May 2026: 100 days in the window, breach.
#guard !shortTermOk [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 1⟩ },
                    { entryDate := ⟨2026, 5, 1⟩, exitDate := ⟨2026, 6, 9⟩ }]
-- The same 40 days from 1 August 2026 fall outside the first window: allowed.
#guard shortTermOk [{ entryDate := ⟨2026, 1, 1⟩, exitDate := ⟨2026, 3, 1⟩ },
                   { entryDate := ⟨2026, 8, 1⟩, exitDate := ⟨2026, 9, 9⟩ }]
#guard daysUsed austria90 ⟨2026, 3, 31⟩ == 90 && daysUsed austria90 ⟨2026, 9, 27⟩ == 0
-- Notification received on Friday 6 March 2026: 20 days end on Thursday 26 March 2026.
#guard objectionDeadline [] ⟨2026, 3, 6⟩ == (⟨2026, 3, 26⟩ : Date).toDays
-- Mobility notified after admission may start right after the notification (Art. 21(5)).
#guard mobilityMayStart false false ⟨2026, 3, 6⟩ ⟨2026, 3, 6⟩
#guard !mobilityMayStart false false ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩
#guard !mobilityMayStart true true ⟨2026, 3, 6⟩ ⟨2026, 4, 1⟩

/-! ## Art. 22: long-term mobility -/

#guard !longTerm 90 && longTerm 91
#guard route minimal 180 == .longTermPermit && route minimal 60 == .firstPermit
#guard route { longTermAsShortTerm := true } 180 == .firstPermit
-- An application lodged on 1 March 2026 for a start on 21 March 2026 is early enough under the
-- strict law; one lodged on 2 March 2026 is not.
#guard earlyApplicationOk strict ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩
#guard !earlyApplicationOk strict ⟨2026, 3, 2⟩ ⟨2026, 3, 21⟩
#guard earlyApplicationOk minimal ⟨2026, 3, 20⟩ ⟨2026, 3, 21⟩
#guard mayWorkPending strict true true ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩
#guard !mayWorkPending strict false true ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩
-- Art. 22(3)(c): the first permit expires during the procedure.
#guard mayRejectLongTerm minimal architect {} true true && !mayRejectLongTerm minimal architect {} true false

/-! ## Art. 23: safeguards -/

#guard mustReadmit true false

end EuLaw.Migration.IntraCorporateTransfer.Tests
