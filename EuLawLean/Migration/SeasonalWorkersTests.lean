import EuLawLean.Migration.SeasonalWorkers

/-!
# Directive 2014/36/EU (seasonal workers): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 26 to 29), national
transpositions (Arts. 6(7), 12, 14, 15), the authorisation for short and long stays (Art. 12),
admission and rejection (Arts. 5 to 8), withdrawal and compensation (Arts. 9, 17), extensions
(Art. 15), re-entry (Art. 16), the decision deadline and the stay pending renewal (Art. 18),
and equal treatment (Art. 23(2)).
-/

namespace EuLaw.Migration.SeasonalWorkers.Tests

open EuLaw.Time EuLaw.Migration.SeasonalWorkers

/-! ## Dates (Arts. 26 to 29) -/

#guard entryIntoForce == ⟨2014, 3, 29⟩
#guard entryIntoForce < transpositionDeadline
#guard statisticsDue firstReferenceYear == ⟨2018, 6, 30⟩
#guard reportDue 0 == ⟨2019, 9, 30⟩ && reportDue 2 == ⟨2025, 9, 30⟩

/-! ## National laws -/

-- Six months of stay, seasonal worker permit, labour market test, no repeated extensions.
def stateA : NationalLaw := { maxStayMonths := 6, labourMarketTest := true }

-- Nine months, short-stay visa and work permit, long-stay visa, repeated extensions with the
-- same employer, employer hiring period of nine months, all travel document options.
def stateB : NationalLaw :=
  { maxStayMonths := 9, employerHiringMonths := some 9, shortScheme := .visaAndWorkPermit,
    longScheme := .longStayVisa, repeatSameEmployer := true, travelDocMarginMonths := 3,
    travelDocIssuedWithin10Years := true, twoBlankPages := true }

#guard stateA.compliant && stateB.compliant
-- Four months is below the floor and ten months above the ceiling of Art. 14(1).
#guard !({ maxStayMonths := 4 } : NationalLaw).compliant
#guard !({ maxStayMonths := 10 } : NationalLaw).compliant
-- An employer hiring period shorter than the maximum stay breaches Art. 14(2).
#guard !({ stateB with employerHiringMonths := some 6 } : NationalLaw).compliant
-- A travel document margin of four months breaches Art. 6(7)(a).
#guard !({ stateA with travelDocMarginMonths := 4 } : NationalLaw).compliant

/-! ## Authorisations (Art. 12) -/

#guard authorisation stateA 60 false == .shortStayVisa
#guard authorisation stateB 60 false == .shortStayVisaAndWorkPermit
#guard authorisation stateA 90 true == .workPermit
#guard authorisation stateA 91 false == .seasonalWorkerPermit
#guard authorisation stateB 150 true == .longStayVisa
#guard authorisation { stateA with longScheme := .permitAndVisa } 120 false ==
  .permitAndLongStayVisa

/-! ## Admission and rejection (Arts. 5 to 8) -/

-- A strawberry picker for 75 days and an apple picker for 150 days.
def picker : Application := { stayDays := 75 }
def appleHarvest : Application := { stayDays := 150 }

#guard inScope true false [] && !inScope false false [] && inScope false true []
#guard !inScope true false [.serviceProvider]

#guard criteriaMet picker && criteriaMet appleHarvest
#guard !criteriaMet { picker with accommodation := false }
-- Art. 6(4): a threat bars the long stay; for the short stay, the Visa Code applies.
#guard !criteriaMet { appleHarvest with threat := true }
#guard criteriaMet { picker with threat := true }
#guard !criteriaMet appleHarvest (docOk := false) && criteriaMet picker (docOk := false)

-- Art. 6(7): passport issued 1 March 2016, expiring 31 October 2026, 3 blank pages; seasonal
-- permit until 30 September 2026, application on 2 February 2026.
def passport : TravelDocument :=
  { issued := ⟨2016, 3, 1⟩, expires := ⟨2026, 10, 31⟩, blankPages := 3 }
#guard travelDocumentOk stateA passport ⟨2026, 2, 2⟩ ⟨2026, 9, 30⟩
-- stateB also asks for three months beyond the stay and an issue within 10 years.
#guard !travelDocumentOk stateB passport ⟨2026, 2, 2⟩ ⟨2026, 9, 30⟩
#guard travelDocumentOk stateB { passport with issued := ⟨2017, 1, 1⟩, expires := ⟨2027, 1, 1⟩ }
  ⟨2026, 2, 2⟩ ⟨2026, 9, 30⟩

def applied : Date := ⟨2026, 2, 2⟩

#guard entitled stateA picker {} applied
#guard mustReject picker { fraud := true }
#guard !mustReject picker { insolvent := true }
#guard mayReject stateA picker { insolvent := true } applied
#guard mayReject stateA picker { vacancyFillable := true } applied
#guard !mayReject stateB picker { vacancyFillable := true } applied
#guard mayReject stateB picker { volumeExhausted := true } applied
-- Art. 8(4)(b): a position abolished on 1 March 2025 counts; one abolished on 1 January 2025
-- does not.
#guard abolishedRecently { positionAbolished := some ⟨2025, 3, 1⟩ } applied
#guard !abolishedRecently { positionAbolished := some ⟨2025, 1, 1⟩ } applied

/-! ## Withdrawal and compensation (Arts. 9 and 17) -/

#guard mustWithdraw {} true && !mustWithdraw {} false
#guard mayWithdraw { employerDefault := true } applied false false false false
#guard mayWithdraw {} applied false false false true
#guard compensationDue { insolvent := true } applied false
#guard compensationDue {} applied true && !compensationDue { fraud := true } applied false

/-! ## Duration and extensions (Arts. 14 and 15) -/

#guard stayAllowed stateA 6 && !stayAllowed stateA 7 && stayAllowed stateB 9
#guard latestDeparture stateA ⟨2026, 4, 1⟩ == ⟨2026, 10, 1⟩
#guard latestDeparture stateB ⟨2025, 8, 31⟩ == ⟨2026, 5, 31⟩
#guard hiringAllowed stateB 9 && !hiringAllowed stateB 10 && hiringAllowed stateA 12

-- Three months used, first extension with the same employer to six months.
def firstExt : ExtensionRequest :=
  { sameEmployer := true, previous := 0, usedMonths := 3, totalMonths := 6 }
#guard extensionEntitled stateA firstExt true true
#guard !extensionEntitled stateA firstExt true false
-- A second extension with the same employer: only where national law allows it.
#guard !extensionEntitled stateA { firstExt with previous := 1 } true true
#guard extensionEntitled stateB { firstExt with previous := 1 } true true
-- A second extension with another employer is not allowed in stateB either.
#guard !extensionEntitled stateB { firstExt with sameEmployer := false, previous := 1 } true true
-- Beyond the maximum, or once it is reached, the extension is refused.
#guard !extensionEntitled stateA { firstExt with totalMonths := 7 } true true
#guard !extensionEntitled stateB { firstExt with usedMonths := 9, totalMonths := 9 } true true
#guard mayRefuseExtension stateA firstExt { vacancyFillable := true } false
#guard !mayRefuseExtension stateB firstExt { vacancyFillable := true } false

/-! ## Re-entry (Art. 16) -/

#guard reentryFacilitated ⟨2022, 4, 1⟩ ⟨2027, 3, 1⟩ true
#guard !reentryFacilitated ⟨2021, 4, 1⟩ ⟨2027, 3, 1⟩ true
#guard !reentryFacilitated ⟨2024, 4, 1⟩ ⟨2027, 3, 1⟩ false

/-! ## Procedure (Art. 18) -/

-- Complete application on Monday 3 February 2025: 90 days end on Sunday 4 May 2025, so the
-- deadline moves to Monday 5 May 2025 (Art. 3(4) of Regulation 1182/71).
#guard decisionDeadline [] ⟨2025, 2, 3⟩ == (⟨2025, 5, 5⟩ : Date).toDays
#guard decisionDeadline [] ⟨2025, 2, 3⟩ 10 == (⟨2025, 5, 14⟩ : Date).toDays
#guard mayStayPending ⟨2026, 6, 20⟩ ⟨2026, 6, 30⟩ 4 stateA
#guard !mayStayPending ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ 4 stateA
#guard !mayStayPending ⟨2026, 6, 20⟩ ⟨2026, 6, 30⟩ 6 stateA

/-! ## Costs and equal treatment (Arts. 19, 20 and 23) -/

#guard !employerCostRecoverable && !automaticRentDeduction
#guard mayRestrict .socialSecurity && mayRestrict .education && mayRestrict .taxBenefits
#guard !mayRestrict .backPay && !mayRestrict .association

end EuLaw.Migration.SeasonalWorkers.Tests
