import EuLawLean.Migration.VisaCode

/-!
# Regulation (EC) No 810/2009 (Visa Code): tests

Invented but realistic visa applicants, checked with `#guard`: competence for a tour of
several Member States, lodging windows, fees, admissibility, decision deadlines, the
multiple-entry cascade, refusals (C-84/12 Koushkaki) and the digital switch of Regulation (EU)
2023/2667.
-/

namespace EuLaw.Migration.VisaCode.Tests

open EuLaw.Time EuLaw.Migration.VisaCode

/-! ## Dates (Art. 58; Reg 2023/2667, Art. 8) -/

#guard entryIntoForce == ⟨2009, 10, 5⟩
#guard !appealRightApplies ⟨2011, 4, 4⟩ && appealRightApplies ⟨2011, 4, 5⟩
-- No EU VAP start date set: the consolidated text applies on 11 December 2026.
#guard !digital none ⟨2026, 12, 11⟩
#guard channel none false ⟨2026, 12, 11⟩ == .consulate
-- A hypothetical start date of 1 June 2027: digital rules from that day, except for opt-outs.
#guard !digital (some ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩ && digital (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩
#guard channel (some ⟨2027, 6, 1⟩) false ⟨2027, 7, 1⟩ == .euVAP
#guard channel (some ⟨2027, 6, 1⟩) true ⟨2027, 7, 1⟩ == .consulate

/-! ## Art. 5: competent Member State -/

-- A tourist: 4 days in Italy, 7 in France, 3 in Austria, entering via Italy: France (length).
def tour : List Visit := [⟨"IT", 4, false⟩, ⟨"FR", 7, false⟩, ⟨"AT", 3, false⟩]
#guard competentUniform tour "IT" == "FR"
-- Purpose: a conference in Austria makes Austria the main destination despite fewer days.
def conference : List Visit := [⟨"IT", 4, false⟩, ⟨"FR", 7, false⟩, ⟨"AT", 3, true⟩]
#guard competentUniform conference "IT" == "AT"
-- No main destination (5 days each): the State of first entry (Art. 5(1)(c)).
def balanced : List Visit := [⟨"ES", 5, false⟩, ⟨"PT", 5, false⟩]
#guard competentUniform balanced "PT" == "PT"
-- Two separate visits to Germany: still the sole destination.
#guard competentUniform [⟨"DE", 3, false⟩, ⟨"DE", 4, false⟩] "NL" == "DE"
-- Two visits to Belgium (3 + 3 days) outweigh 5 days in the Netherlands.
#guard competentUniform [⟨"BE", 3, false⟩, ⟨"NL", 5, false⟩, ⟨"BE", 3, false⟩] "NL" == "BE"
#guard competentTransit ["DE"] "DE" == "DE" && competentTransit ["PL", "DE"] "PL" == "PL"
#guard competentAirportTransit ["NL", "FR"] == some "NL"

/-! ## Art. 9(1): lodging window -/

-- A trip starting on 1 July 2026: lodging on 1 January 2026 is fine, 31 December 2025 too early.
#guard withinPeriod { lodged := ⟨2026, 1, 1⟩, tripStart := ⟨2026, 7, 1⟩ }
#guard !withinPeriod { lodged := ⟨2025, 12, 31⟩, tripStart := ⟨2026, 7, 1⟩ }
-- A seafarer may lodge nine months ahead.
#guard withinPeriod { lodged := ⟨2025, 10, 1⟩, tripStart := ⟨2026, 7, 1⟩, seafarer := true }
#guard !withinPeriod { lodged := ⟨2025, 9, 30⟩, tripStart := ⟨2026, 7, 1⟩, seafarer := true }
-- 15 calendar days before: 16 June 2026 is the last day; 17 June only with urgency.
#guard withinPeriod { lodged := ⟨2026, 6, 16⟩, tripStart := ⟨2026, 7, 1⟩ }
#guard !withinPeriod { lodged := ⟨2026, 6, 17⟩, tripStart := ⟨2026, 7, 1⟩ }
#guard withinPeriod { lodged := ⟨2026, 6, 17⟩, tripStart := ⟨2026, 7, 1⟩, urgencyAllowed := true }

/-! ## Art. 16: visa fee (cents) -/

#guard visaFee { age := 40 } .standard == 9000
#guard visaFee { age := 8 } .standard == 4500
#guard visaFee { age := 5 } .raised180 == 0
#guard visaFee { age := 21, student := true } .standard == 0
#guard visaFee { age := 45, researcher := true } .raised135 == 0
#guard visaFee { age := 25, nonProfitRep := true } .standard == 0
#guard visaFee { age := 26, nonProfitRep := true } .standard == 9000
-- Art. 16(2a): the raised fees do not apply to children below 12.
#guard visaFee { age := 10 } .raised180 == 4500
#guard visaFee { age := 12 } .raised135 == 13500
#guard visaFee { age := 30 } .reduced60 == 6000
-- Art. 16(5)(b): a diplomatic passport holder whose fee is waived.
#guard visaFee { age := 50, optionalWaiver := true } .standard == 0

/-! ## Art. 19: admissibility -/

def goodLodging : Lodging := { lodged := ⟨2026, 3, 2⟩, tripStart := ⟨2026, 5, 1⟩ }
def complete : Application := ⟨goodLodging, true, true, true⟩
def noFee : Application := ⟨goodLodging, true, true, false⟩
#guard admissibility complete false == .admissible
#guard admissibility noFee false == .inadmissible
#guard feeReimbursed (admissibility noFee false) && !examined (admissibility noFee false)
-- Art. 19(4): humanitarian derogation.
#guard admissibility noFee true == .admissibleByDerogation
#guard examined (admissibility noFee true)

/-! ## Art. 23: decision deadlines -/

#guard decisionDeadline ⟨2026, 3, 2⟩ {} none == ⟨2026, 3, 17⟩
#guard decisionDeadline ⟨2026, 3, 2⟩ {} (some 30) == ⟨2026, 4, 1⟩
-- Extension capped at 45 days.
#guard decisionDeadline ⟨2026, 3, 2⟩ {} (some 60) == ⟨2026, 4, 16⟩
-- Art. 25a(8)(b): 10 days for a cooperating country; Art. 25a(5)(a): 23(1) suspended.
#guard decisionDeadline ⟨2026, 3, 2⟩ { shortened23 := true } none == ⟨2026, 3, 12⟩
#guard decisionPeriod { suspend23_1 := true } none == 45

/-! ## Art. 24: validity, grace and cascade -/

#guard singleEntryValidityEnd ⟨2026, 5, 10⟩ false == ⟨2026, 5, 25⟩
#guard singleEntryValidityEnd ⟨2026, 5, 10⟩ true == ⟨2026, 5, 10⟩

def threeVisas : List PastVisa :=
  [{ issued := ⟨2025, 1, 10⟩ }, { issued := ⟨2025, 6, 10⟩ }, { issued := ⟨2025, 11, 10⟩ }]
#guard cascadeYears threeVisas ⟨2026, 12, 11⟩ == 1
-- The first visa falls outside the two years on 11 February 2027.
#guard cascadeYears threeVisas ⟨2027, 2, 11⟩ == 0
-- A visa not lawfully used does not count.
def misused : List PastVisa := threeVisas.set 0 { issued := ⟨2025, 1, 10⟩, lawfullyUsed := false }
#guard cascadeYears misused ⟨2026, 12, 11⟩ == 0
def afterOneYear : List PastVisa :=
  threeVisas ++ [{ issued := ⟨2026, 1, 5⟩, multiple := true, validityMonths := 12 }]
#guard cascadeYears afterOneYear ⟨2026, 12, 11⟩ == 2
def afterTwoYears : List PastVisa :=
  afterOneYear ++ [{ issued := ⟨2027, 1, 5⟩, multiple := true, validityMonths := 24 }]
#guard cascadeYears afterTwoYears ⟨2029, 1, 10⟩ == 5
-- More than three years after the two-year visa: back to the lower tiers (here none).
#guard cascadeYears afterTwoYears ⟨2030, 2, 1⟩ == 0
-- A visa with limited territorial validity under Art. 25(1) does not count.
def ltvOnly : List PastVisa :=
  [{ issued := ⟨2026, 1, 5⟩, kind := .limitedTerritorial, multiple := true, validityMonths := 12 }]
#guard cascadeYears ltvOnly ⟨2026, 12, 11⟩ == 0
-- Art. 25a(5)(a) suspension, or entry conditions not met: no entitlement.
#guard mevYears afterOneYear ⟨2026, 12, 11⟩ true { suspend24_2 := true } == 0
#guard mevYears afterOneYear ⟨2026, 12, 11⟩ false {} == 0
#guard mevYears afterOneYear ⟨2026, 12, 11⟩ true {} == 2
-- Travel document expiring 30 June 2028: a two-year visa from 15 January 2027 is capped,
-- but not once the digital rules of Art. 24(2aa) apply.
#guard mevValidityEnd ⟨2027, 1, 15⟩ 2 ⟨2028, 6, 30⟩ false == ⟨2028, 6, 30⟩
#guard mevValidityEnd ⟨2027, 1, 15⟩ 2 ⟨2028, 6, 30⟩ true == ⟨2029, 1, 15⟩
#guard mevValidityEnd ⟨2027, 1, 15⟩ 1 ⟨2028, 6, 30⟩ false == ⟨2028, 1, 15⟩

/-! ## Art. 32: refusals and appeal -/

def clean : Examination := { decisionDate := ⟨2026, 12, 11⟩ }
#guard decision clean false == .issueUniform
def doubts : Examination := { decisionDate := ⟨2026, 12, 11⟩, reasonableDoubts := true }
#guard decision doubts false == .refuse [.reasonableDoubts]
-- Art. 25(1): limited territorial validity despite the ground.
#guard decision doubts true == .issueLTV
def poorAndNoInsurance : Examination :=
  { decisionDate := ⟨2026, 12, 11⟩, meansProven := false, insuranceProven := false }
#guard refusalGrounds poorAndNoInsurance == [.noMeans, .noInsurance]
-- Insurance not required (Art. 15 exemptions): not a ground.
#guard refusalGrounds { poorAndNoInsurance with insuranceRequired := false } == [.noMeans]
-- Airport transit: (iia) instead of (ii).
def transitApplicant : Examination :=
  { decisionDate := ⟨2026, 12, 11⟩, airportTransit := true, purposeJustified := false, transitJustified := false }
#guard refusalGrounds transitApplicant == [.noTransitJustification]
-- Art. 32(1)(a)(iv): 90 days used (1 September to 29 November 2026) at the decision date.
def stayed : List SchengenBorders.Stay := [{ entryDate := ⟨2026, 9, 1⟩, exitDate := ⟨2026, 11, 29⟩ }]
def overstayer : Examination := { decisionDate := ⟨2026, 12, 11⟩, history := stayed }
#guard refusalGrounds overstayer == [.ninetyDaysUsed]
#guard maxAuthorisedStay stayed ⟨2026, 12, 11⟩ == 0
#guard maxAuthorisedStay stayed ⟨2027, 2, 27⟩ == 0 && maxAuthorisedStay stayed ⟨2027, 2, 28⟩ == 1
#guard appealable (decision doubts false) && !appealable (decision clean false)
#guard AppealProcedure.elHassaniCompliant ⟨true, true⟩
-- Administrative review only, without any judicial stage: not compliant (C-403/16).
#guard !AppealProcedure.elHassaniCompliant ⟨true, false⟩
-- Digital Art. 32(2): message sent 1 March 2027, never opened: deemed accessed 9 March.
#guard deemedAccess ⟨2027, 3, 1⟩ none == ⟨2027, 3, 9⟩
#guard deemedAccess ⟨2027, 3, 1⟩ (some ⟨2027, 3, 3⟩) == ⟨2027, 3, 3⟩
#guard deemedAccess ⟨2027, 3, 1⟩ (some ⟨2027, 3, 20⟩) == ⟨2027, 3, 9⟩

end EuLaw.Migration.VisaCode.Tests
