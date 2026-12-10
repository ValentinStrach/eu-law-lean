import EuLawLean.Regional.SolidarityFund

/-!
# Tests: EU Solidarity Fund, Regulation (EC) No 2012/2002

Real cases from the 2024 EUSF Annual Report, COM(2026) 318 of 30 June 2026 (Annex I: thresholds
applicable in 2024, based on 2022 GNI; Annex II: applications received in 2024). Accepted damage
is published in EUR million with three decimals, i.e. to the thousand euros, so recomputed
contributions are checked within the rounding error (at most 6 % of EUR 1 000).
-/

namespace EuLaw.Regional.SolidarityFund.Tests

open EuLaw.Time EuLaw.Regional.SolidarityFund

/-- `|a - b| ≤ tol`. -/
def near (a b tol : Nat) : Bool := a - b ≤ tol && b - a ≤ tol

/-! ## Thresholds (Annex I, 2024) -/

/-- EUR 3 billion in 2011 prices, 2024: EUR 3 880 819 891, published as EUR 3 880,820 million. -/
def cap2024 : Nat := roundThousand (in2011Prices majorNaturalBase 2024)

#guard in2011Prices majorNaturalBase 2024 = 3880819891
#guard cap2024 = 3880820000
#guard in2011Prices majorNaturalBase 2011 = 3000000000
-- 2026 applications: about EUR 4 037,6 million.
#guard roundThousand (in2011Prices majorNaturalBase 2026) = 4037605000
-- The health threshold of Art. 2(2a) for 2020 (first COVID-19 applications).
#guard roundThousand (in2011Prices majorHealthBase 2020) = 1792639000

-- GNI 2022 (EUR): Austria 446 928 million, Czechia 263 280 million, Germany 4 027 600 million,
-- Poland 628 809 million, Bosnia and Herzegovina 23 054 million.
#guard majorThreshold cap2024 446928000000 = 2681568000
#guard majorThreshold cap2024 263280000000 = 1579680000
#guard majorThreshold cap2024 4027600000000 = 3880820000
#guard majorThreshold cap2024 628809000000 = 3772854000
#guard majorThreshold cap2024 23054000000 = 138324000
-- Published: 138,325 (Annex I rounds 0,6 % of a GNI known to more digits); our input is rounded.

-- Germany 2024 floods: 4 131,673 million accepted, above 3 880,820: major.
#guard isMajorNatural cap2024 4027600000000 4131673000
-- Poland 2024 floods: 3 039,958 million, below 3 772,854: not major (it was regional).
#guard !isMajorNatural cap2024 628809000000 3039958000
-- Austria 2024 floods: 1 711,563 million, below 2 681,568: not major (neighbouring of Czechia).
#guard !isMajorNatural cap2024 446928000000 1711563000
-- Czechia 2024 floods: 2 821,143 million: major via 0,6 % of GNI, not via EUR 3 billion.
#guard isMajorNatural cap2024 263280000000 2821143000
#guard decide (2821143000 < cap2024)

/-! ## Amount of aid (Annex II) -/

-- Germany: EUR 112 071 681 (effective rate 2,71 %).
#guard twoStepAid 3880820000 4131673000 = 112071680
#guard near (twoStepAid 3880820000 4131673000) 112071681 60
-- Czechia: EUR 113 979 781.
#guard near (twoStepAid 1579680000 2821143000) 113979781 60
-- Italy, Tuscany (regional): EUR 67 811 826.
#guard near (aidAmount .regionalNatural 3880820000 2712473000) 67811826 25
-- France, Nord-Pas-de-Calais (regional): EUR 46 763 069.
#guard near (aidAmount .regionalNatural 3880820000 1870522000) 46763069 25
-- Italy, Valle d'Aosta (regional): EUR 3 959 872.
#guard near (flatAid 158395000) 3959872 25
-- Austria (neighbouring country): EUR 42 789 075.
#guard near (aidAmount .neighbouring 2681568000 1711563000) 42789075 25

-- The flat rate of a regional disaster is far below its eligible operations (Tuscany:
-- EUR 175,655 million), so the cap of Art. 3(2) does not bite.
#guard contribution .regionalNatural 0 2712473000 175655000 = 67811825
-- But it does for a small disaster with few eligible operations.
#guard contribution .majorNatural 1000000 50000000 1000000 = 1000000

-- Continuity at the threshold and the 6 % slope above it.
#guard twoStepAid 1000000000 1000000000 = 25000000
#guard twoStepAid 1000000000 1000000001 = 25000000
#guard twoStepAid 1000000000 1100000000 = 31000000

-- Major public health emergency (COVID-19 method): 2,5 % up to the threshold, 6 % above.
#guard aidAmount .majorHealth 1792639000 5000000000 = 44815975 + 192441660

/-! ## Regional disasters (Art. 2(3)) -/

-- Tuscany: the regional threshold was EUR 1,7 billion (1,5 % of a GDP of about 113,3 billion).
#guard isRegional [⟨113300000000, 2712473000, false⟩]
#guard !isRegional [⟨113300000000, 1690000000, false⟩]
-- An outermost region qualifies at 1 % (here 1,2 % of GDP).
#guard isRegional [⟨10000000000, 120000000, true⟩]
#guard !isRegional [⟨10000000000, 120000000, false⟩]
-- No region, no regional disaster.
#guard !isRegional []

-- Two regions: GDP 100 and 10 billion. Damage 1 billion in the small one, 0,1 billion in the
-- large one: weighted GDP = (100 * 0,1 + 10 * 1) / 1,1 = 18,18 billion; 1,5 % of it is
-- EUR 273 million < 1,1 billion: regional disaster.
#guard isRegional [⟨100000000000, 100000000, false⟩, ⟨10000000000, 1000000000, false⟩]
-- Same total damage, weighted the other way: weighted GDP = (100 * 1 + 10 * 0,1) / 1,1 = 91,8
-- billion; 1,5 % = 1,377 billion > 1,1 billion: not regional. The weighting is decisive.
#guard !isRegional [⟨100000000000, 1000000000, false⟩, ⟨10000000000, 100000000, false⟩]
-- Mixed outermost and non-outermost regions: the 1,5 % rate (reading in `regionalRate`).
#guard regionalRate [⟨1, 1, true⟩, ⟨1, 1, false⟩] = 15

/-! ## Classification -/

#guard classifyNatural 3880820000 [⟨500000000000, 4131673000, false⟩] false = some .majorNatural
-- Austria 2024: neither major nor regional at home, major in Czechia: neighbouring.
#guard classifyNatural 2681568000 [⟨200000000000, 1711563000, false⟩] true = some .neighbouring
#guard classifyNatural 2681568000 [⟨200000000000, 1711563000, false⟩] false = none

/-! ## Eligible States and operations -/

#guard StateKind.eligible .accessionNegotiations
#guard !StateKind.eligible .other
#guard management .memberState = .shared
#guard management .accessionNegotiations = .indirect
#guard needsDelegationAgreement .accessionNegotiations
#guard !needsDelegationAgreement .memberState

#guard Operation.eligibleFor .cleanUp .regionalNatural
#guard !Operation.eligibleFor .healthAssistance .majorNatural
#guard Operation.eligibleFor .healthAssistance .majorHealth
#guard !Operation.eligibleFor .restoreInfrastructure .majorHealth
#guard !Operation.eligibleFor .technicalAssistance .majorNatural

/-- A bridge rebuilt wider than before: EUR 12 million, status quo ante cost EUR 8 million,
    EUR 1 million insured, VAT EUR 2,4 million recoverable. Eligible: 8 - 1 = 7 million. -/
def bridge : Expenditure :=
  { op := .restoreInfrastructure, netCost := 12000000, vat := 2400000,
    vatNonRecoverable := false, statusQuoAnteCost := 8000000, insured := 1000000 }

#guard bridge.eligible .majorNatural = 7000000
-- With non-recoverable VAT (e.g. a municipality outside the VAT system).
#guard ({ bridge with vatNonRecoverable := true } : Expenditure).eligible .majorNatural = 9400000
-- Not eligible after a public health emergency.
#guard bridge.eligible .majorHealth = 0
-- Revenue cap of Art. 3(6).
#guard netCostCap 5000000 6000000 2000000 = 4000000

/-! ## Procedure (Arts. 4 and 4a) -/

-- Application deadlines as published in Annex II (12 weeks, no weekend extension).
#guard applicationDeadlineCommission ⟨2023, 10, 29⟩ = ⟨2024, 1, 21⟩
#guard applicationDeadlineCommission ⟨2023, 11, 2⟩ = ⟨2024, 1, 25⟩
#guard applicationDeadlineCommission ⟨2024, 5, 30⟩ = ⟨2024, 8, 22⟩
#guard applicationDeadlineCommission ⟨2024, 9, 13⟩ = ⟨2024, 12, 6⟩
#guard applicationDeadlineCommission ⟨2024, 10, 4⟩ = ⟨2024, 12, 27⟩
-- Tuscany: 21 January 2024 is a Sunday; under Reg. 1182/71 Art. 3(4) the deadline would be
-- Monday 22 January. Italy applied on 19 January, so the difference did not matter.
#guard (Date.weekday ⟨2024, 1, 21⟩) = .sunday
#guard applicationDeadline1182 [] ⟨2023, 10, 29⟩ = ⟨2024, 1, 22⟩
#guard decide ((⟨2024, 1, 19⟩ : Date) ≤ applicationDeadlineCommission ⟨2023, 10, 29⟩)
-- Progressive disaster: first official action on 3 June, state of emergency on 5 June.
#guard deadlineStart ⟨2024, 5, 30⟩ (some (⟨2024, 6, 3⟩, ⟨2024, 6, 5⟩)) = ⟨2024, 6, 3⟩
#guard eligibilityStart ⟨2024, 5, 30⟩ none = ⟨2024, 5, 30⟩

-- Germany: complete application 8 October 2024; assessment due 19 November 2024; the
-- Commission communicated on 23 October.
#guard assessmentDeadline ⟨2024, 10, 8⟩ 0 = ⟨2024, 11, 19⟩
#guard decide ((⟨2024, 10, 23⟩ : Date) ≤ assessmentDeadline ⟨2024, 10, 8⟩ 0)
-- Ten days of translation postpone it to 29 November.
#guard assessmentDeadline ⟨2024, 10, 8⟩ 10 = ⟨2024, 11, 29⟩

#guard mayRejectOrReduce ⟨2024, 1, 19⟩ true
#guard !mayRejectOrReduce ⟨2014, 6, 28⟩ true
#guard !mayRejectOrReduce ⟨2024, 1, 19⟩ false

-- Advances. France 2024: anticipated EUR 46 763 069, advance EUR 11 690 767 (25 %).
#guard advanceRuleAt ⟨2024, 1, 24⟩ = some advance2020
#guard advance2020.cap 46763069 = 11690767
#guard balance 46763069 11690767 = 35072302
-- Austria 2024: advance EUR 10 663 587, final contribution EUR 42 789 075.
#guard decide (10663587 ≤ advance2020.cap 42789075)
#guard balance 42789075 10663587 = 32125488
-- Large disaster: the EUR 100 million cap bites (2020 regime), EUR 30 million before.
#guard advance2020.cap 1200000000 = 100000000
#guard advanceRuleAt ⟨2019, 11, 1⟩ = some advance2014
#guard advance2014.cap 1200000000 = 30000000
#guard advanceRuleAt ⟨2013, 6, 1⟩ = none
-- Advance higher than the final contribution: the excess is recovered.
#guard advanceRecovery 8000000 10000000 = 2000000
#guard balance 8000000 10000000 = 0

-- Art. 4a(3): order issued 15 December 2026, due 28 February 2027; issued 31 March: 31 May.
#guard repaymentDueDate ⟨2026, 12, 15⟩ = ⟨2027, 2, 28⟩
#guard repaymentDueDate ⟨2027, 3, 31⟩ = ⟨2027, 5, 31⟩
#guard repaymentDueDate ⟨2027, 11, 2⟩ = ⟨2028, 1, 31⟩

/-! ## Implementation and closure (Arts. 5, 8, 10) -/

-- Germany: contribution paid in October 2025 (take 20 October): to be used by 20 April 2027,
-- report by 20 October 2027.
#guard implementationEnd ⟨2025, 10, 20⟩ = ⟨2027, 4, 20⟩
#guard reportDeadline ⟨2025, 10, 20⟩ = ⟨2027, 10, 20⟩
-- Month ends: paid 31 August 2025, used by 28 February 2027, report by 28 August 2027, which is
-- earlier than "24 months after payment" (31 August 2027): the report period runs from the end
-- of the 18 months.
#guard implementationEnd ⟨2025, 8, 31⟩ = ⟨2027, 2, 28⟩
#guard reportDeadline ⟨2025, 8, 31⟩ = ⟨2027, 8, 28⟩
#guard (Date.addMonths ⟨2025, 8, 31⟩ 24) = ⟨2027, 8, 31⟩
#guard retentionEnd ⟨2028, 3, 15⟩ = ⟨2031, 3, 15⟩

#guard unusedRecovery 112071681 110000000 = 2071681
#guard thirdPartyReimbursement 46763069 5000000 = 5000000
#guard revaluationReimbursement 67811826 50000000 = 17811826

/-! ## Budget -/

#guard reserveCeiling2018 2026 = 1016
#guard reserveCeiling2018 2022 = 1200
-- 2024 pro-rata example: requests of EUR 600, 500 and 300 million against EUR 1 000 million.
#guard proRata 1000000000 [600000000, 500000000, 300000000]
  = [428571428, 357142857, 214285714]
#guard (proRata 1000000000 [600000000, 500000000, 300000000]).sum ≤ 1000000000
#guard proRata 1000000000 [600000000, 300000000] = [600000000, 300000000]
-- Quarter rule: annual EUR 1 200 million; before 1 October at least 300 million must remain.
#guard quarterRuleOk ⟨2026, 6, 1⟩ 1200000000 1000000000 700000000
#guard !quarterRuleOk ⟨2026, 6, 1⟩ 1200000000 1000000000 700000001
#guard quarterRuleOk ⟨2026, 10, 1⟩ 1200000000 1000000000 1000000000
#guard !quarterRuleOk ⟨2026, 10, 1⟩ 1200000000 1000000000 1000000001
#guard lapsed 300 200 = 100
#guard lapsed 300 500 = 0
#guard anticipated 650 anticipationMax2018 = 400

/-! ## Theorems used on the examples -/

example : flatAid 2821143000 ≤ twoStepAid 1579680000 2821143000 := flat_le_twoStep _ _
example : twoStepAid 3880820000 4131673000 ≤ 4131673000 * 60 / 1000 :=
  twoStep_le_six_percent _ _
example (h : List Date) : applicationDeadlineCommission ⟨2023, 10, 29⟩
    ≤ applicationDeadline1182 h ⟨2023, 10, 29⟩ := deadline_commission_le_1182 _ _
example : (⟨2026, 12, 15⟩ : Date) < repaymentDueDate ⟨2026, 12, 15⟩ :=
  repaymentDueDate_after _ (by decide)

end EuLaw.Regional.SolidarityFund.Tests
