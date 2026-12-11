import EuLawLean.Transport.RoadOperators

/-!
# Regulation (EC) No 1071/2009: concrete cases

Undertakings, fleets and dates are invented illustrations. Amounts in euro cents, masses in
kilograms, driving times in minutes.
-/

namespace EuLaw.Transport.RoadOperatorsTests

open EuLaw.Time EuLaw.Transport.RoadOperators

/-! ## Art. 30 and Art. 23: dates -/

#guard entryIntoForce == ⟨2009, 12, 4⟩
#guard applicationDate == ⟨2011, 12, 4⟩

/-! ## Art. 1 and Art. 23: scope -/

/-- Art. 1(4)(a), Art. 23: A van courier with 3.5 t vans running Poland to Germany. -/
def vanCourier : Undertaking := { occupation := .haulage, maxMassKg := 3500, international := true }
/-- Art. 1(4)(aa): The same courier with vans of 2.5 t. -/
def smallVanCourier : Undertaking := { vanCourier with maxMassKg := 2500 }
/-- Art. 1(4)(a): A domestic van operator in France. -/
def domesticVans : Undertaking := { vanCourier with international := false }
/-- Art. 2(2): A coach operator. -/
def coachOperator : Undertaking := { occupation := .passenger, maxMassKg := 18000, international := true }
/-- Art. 1(4)(b): A sports club driving its members free of charge. -/
def sportsClub : Undertaking := { coachOperator with nonCommercial := true }
/-- Art. 1(4)(c): Agricultural tractors limited to 40 km/h. -/
def tractors : Undertaking := { occupation := .haulage, maxMassKg := 18000, international := false, slowVehiclesOnly := true }

-- Art. 23: before 21 May 2022 the light international courier is exempt, from then it is covered.
#guard !inScope vanCourier ⟨2022, 5, 20⟩
#guard inScope vanCourier ⟨2022, 5, 21⟩
#guard inScope vanCourier ⟨2026, 12, 11⟩
-- Art. 23: national law may bring it in earlier.
#guard inScope { vanCourier with nationalLawIncludes := true } ⟨2021, 1, 1⟩
-- Art. 1(4)(aa): vans of 2.5 t or less stay out.
#guard !inScope smallVanCourier ⟨2026, 12, 11⟩
-- Art. 1(4)(a): domestic light vans stay out unless national law provides otherwise.
#guard !inScope domesticVans ⟨2026, 12, 11⟩
#guard inScope { domesticVans with nationalLawIncludes := true } ⟨2026, 12, 11⟩
-- Art. 1(4)(b) and (c).
#guard inScope coachOperator ⟨2026, 12, 11⟩
#guard !inScope sportsClub ⟨2026, 12, 11⟩
#guard !inScope tractors ⟨2026, 12, 11⟩
-- Art. 1(2): an undertaking established outside the Union.
#guard !inScope { coachOperator with establishedInUnion := false } ⟨2026, 12, 11⟩

/-! ## Art. 7: financial standing -/

-- One truck: EUR 9 000.
#guard requiredCapital .haulage ⟨1, 0⟩ == 900000
-- Ten trucks: EUR 9 000 + 9 x 5 000 = EUR 54 000.
#guard requiredCapital .haulage ⟨10, 0⟩ == 5400000
-- Ten trucks and three vans: plus 3 x EUR 900.
#guard requiredCapital .haulage ⟨10, 3⟩ == 5670000
-- A van-only haulier with one van: EUR 1 800; with four vans: EUR 4 500.
#guard requiredCapital .haulage ⟨0, 1⟩ == 180000
#guard requiredCapital .haulage ⟨0, 4⟩ == 450000
-- Art. 7(1), third subparagraph: a Member State requiring heavy amounts: EUR 24 000.
#guard requiredCapital .haulage ⟨0, 4⟩ (heavyAmountsForLight := true) == 2400000
-- A minibus operator with two vehicles of 3.2 t: EUR 9 000 + EUR 900.
#guard requiredCapital .passenger ⟨0, 2⟩ == 990000
-- No vehicle, no amount.
#guard requiredCapital .haulage ⟨0, 0⟩ == 0
-- A haulier with 3 trucks and EUR 18 000 of capital and reserves: short by EUR 1 000.
#guard !financialStandingMet .haulage ⟨3, 0⟩ 1800000
#guard financialStandingMet .haulage ⟨3, 0⟩ 1900000
-- Art. 7(2a): a bank guarantee of EUR 2 000 covers a new van-only haulier with one van.
#guard certificateSuffices .haulage ⟨0, 1⟩ 200000

/-! ## Art. 4: transport manager -/

/-- Art. 4(2): An external manager for three undertakings with 42 vehicles. -/
def consultant : ExternalManager :=
  { qualified := true, contractSpecifiesTasks := true, undertakings := 3, vehicles := 42, independent := true }
#guard consultant.ok unionLimits
/-- Art. 4(2)(c): A Member State lowering the limits to two undertakings and 30 vehicles. -/
def strictLimits : NationalLimits := { maxUndertakings := 2, maxVehicles := 30 }
#guard !consultant.ok strictLimits
-- A national limit above the Union ceiling has no effect.
#guard !externalWithinLimits { maxUndertakings := 6, maxVehicles := 80 } 5 60
-- Art. 4(3): a Member State forbidding the combination with an internal post.
#guard !({ consultant with alsoInternal := true } : ExternalManager).ok unionLimits (combinationAllowed := false)
-- Art. 4(1): an internal manager resident outside the Union.
#guard !({ goodRepute := true, competent := true, effectiveManagement := true, genuineLink := true, residentInUnion := false } : InternalManager).ok

/-! ## Art. 6 and Annex IV: good repute -/

-- Annex IV, point 1(a): 70 hours in a week is a most serious infringement, 69 h 59 is not.
#guard weeklyOverrun 4200
#guard !weeklyOverrun 4199
-- Fortnight: 112 h 30 (6750 minutes).
#guard fortnightlyOverrun 6750
#guard !fortnightlyOverrun 6749
-- Annex IV, point 1(b): 13 h 30 on a normal day, 15 h on an extended day.
#guard dailyOverrun EuLaw.Social.DrivingTime.dailyDrivingLimit 810
#guard !dailyOverrun EuLaw.Social.DrivingTime.extendedDailyDrivingLimit 810
#guard dailyOverrun EuLaw.Social.DrivingTime.extendedDailyDrivingLimit 900
-- Annex IV, point 7: a 40 t truck at 48 t (20 %) and a 7.5 t truck at 9.3 t (24 %).
#guard overloadMostSerious 40000 48000
#guard !overloadMostSerious 7500 9300
#guard overloadMostSerious 7500 9375
-- Counterexample: 24 % over on a 12 t truck is not most serious; 20 % over on 13 t is.
#guard !overloadMostSerious 12000 14880 && overloadMostSerious 13000 15600
-- Art. 6(2): disproportionality finding keeps the repute.
#guard reputeAfterProcedure true true
#guard !reputeAfterProcedure true false

/-! ## Art. 5: establishment after C-541/20 -/

/-- Art. 5(1): a fixture. -/
def depot : Establishment :=
  { premises := true, vehiclesReturn := false, registered := true, taxed := true, vehicles := true, conductsActivity := true, proportionateResources := true }
#guard establishmentMet depot
#guard !establishmentMet { depot with premises := false }
-- The annulled eight-week rule: left 1 March 2026, back 26 April 2026 (56 days) or 27 April.
#guard annulledReturnRule ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩
#guard !annulledReturnRule ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩

/-! ## Arts. 8 and 9: professional competence -/

#guard annexISubjects.length == 8
#guard normalResidence 185 true
#guard !normalResidence 184 true
#guard mayExamineIn "PL" "PL" "DE"
#guard !mayExamineIn "FR" "PL" "DE"
-- Art. 9: managed from 1 January 1999 to 2009, exempt; from 1 January 2000, not.
#guard art9Exempt false ⟨1999, 1, 1⟩ ⟨2010, 1, 1⟩
#guard !art9Exempt false ⟨2000, 1, 1⟩ ⟨2010, 1, 1⟩
-- Art. 9, second paragraph: a van operator managed from 1 June 2010 to 2021.
#guard art9Exempt true ⟨2010, 6, 1⟩ ⟨2021, 1, 1⟩
#guard !art9Exempt false ⟨2010, 6, 1⟩ ⟨2021, 1, 1⟩

/-! ## Arts. 11, 13 and 14: procedure -/

-- Art. 11(3): file complete on 15 January 2026; three months end on 15 April 2026 (Wednesday).
#guard examinationDeadline [] ⟨2026, 1, 15⟩ == ⟨2026, 4, 15⟩
#guard examinationDeadline [] ⟨2026, 1, 15⟩ (extended := true) == ⟨2026, 5, 15⟩
-- Art. 11(5): Member State period of 14 days, and a national period above 28 days is capped.
#guard changeNotificationDeadline [] ⟨2026, 3, 2⟩ 14 == ⟨2026, 3, 16⟩
#guard changeNotificationDeadline [] ⟨2026, 3, 2⟩ 60 == ⟨2026, 3, 30⟩
-- Art. 13(1).
#guard maxRectificationMonths .transportManager true == 9
#guard maxRectificationMonths .financialStanding true == 6
-- Art. 14(1): loss on 10 March 2025; not before 10 March 2026 and only after training or exam.
#guard earliestRehabilitation ⟨2025, 3, 10⟩ == ⟨2026, 3, 10⟩
#guard !mayRehabilitate ⟨2025, 3, 10⟩ ⟨2026, 3, 9⟩ 6 true
#guard mayRehabilitate ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ 3 false
#guard !mayRehabilitate ⟨2025, 3, 10⟩ ⟨2027, 1, 1⟩ 2 false
-- Art. 14(2).
#guard !certificateValid true false
#guard certificateValid true true

/-! ## Arts. 16, 18 and 19: registers and cooperation -/

#guard RegisterItem.authorisation.isPublic
#guard !RegisterItem.riskRating.isPublic
-- Art. 16(3): withdrawal expired on 30 June 2026; data removed on 30 June 2028.
#guard registerRemoval ⟨2026, 6, 30⟩ == ⟨2028, 6, 30⟩
-- Art. 16(2): request on Friday 4 December 2026, five working days end Friday 11 December.
#guard registerRequestDeadline [] ⟨2026, 12, 4⟩ == ⟨2026, 12, 11⟩
-- Art. 18(6): request on Monday 14 December 2026, ten working days, Christmas Day skipped.
#guard cooperationObjectionDeadline [⟨2026, 12, 25⟩] ⟨2026, 12, 14⟩ == ⟨2026, 12, 29⟩
#guard cooperationReplyDeadline [] ⟨2026, 12, 7⟩ == ⟨2027, 1, 18⟩
-- Art. 16(2)(e): a conviction of 1 January 2025 is still recorded on 11 December 2026.
#guard withinTwoYears ⟨2025, 1, 1⟩ ⟨2026, 12, 11⟩
#guard !withinTwoYears ⟨2024, 1, 1⟩ ⟨2026, 12, 11⟩
-- Art. 19(4): extract issued 1 September 2026, produced 11 December 2026: too old.
#guard !reputeDocumentAccepted ⟨2026, 9, 1⟩ ⟨2026, 12, 11⟩
#guard reputeDocumentAccepted ⟨2026, 9, 11⟩ ⟨2026, 12, 11⟩

end EuLaw.Transport.RoadOperatorsTests
