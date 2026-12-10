import EuLawLean.Regional.CPR2014

/-!
# Common Provisions Regulation 2014-2020 (Regulation (EU) No 1303/2013): tests

Worked cases for `CPR2014.lean`. Figures checked against the consolidated text
02013R1303-20240301; dates against the calendar.
-/

namespace EuLaw.Regional.CPR2014Tests

open EuLaw.Time EuLaw.Regional.CPR2014

/-! ## Eligibility (Art. 65) -/

-- A programme submitted on 22 April 2014: eligibility still starts on 1 January 2014.
#guard eligibleFrom .ordinary ⟨2014, 4, 22⟩ none == ⟨2014, 1, 1⟩
-- A programme submitted before 1 January 2014 (e.g. 20 December 2013) starts then.
#guard eligibleFrom .ordinary ⟨2013, 12, 20⟩ none == ⟨2013, 12, 20⟩
-- YEI: from 1 September 2013.
#guard eligiblePaid .yei ⟨2014, 4, 22⟩ none ⟨2013, 10, 1⟩
#guard !eligiblePaid .ordinary ⟨2014, 4, 22⟩ none ⟨2013, 10, 1⟩
-- Paid on 31 December 2023: eligible; on 2 January 2024: not.
#guard eligiblePaid .ordinary ⟨2014, 4, 22⟩ none ⟨2023, 12, 31⟩
#guard !eligiblePaid .ordinary ⟨2014, 4, 22⟩ none ⟨2024, 1, 2⟩
-- Amendment requested 15 June 2020 for an ordinary operation: from that date (Art. 65(9)).
#guard !eligiblePaid .ordinary ⟨2014, 4, 22⟩ (some ⟨2020, 6, 15⟩) ⟨2020, 3, 1⟩
-- The same for a COVID-19 crisis operation: back to 1 February 2020 (Art. 65(10)).
#guard eligiblePaid .covidCrisis ⟨2014, 4, 22⟩ (some ⟨2020, 6, 15⟩) ⟨2020, 3, 1⟩
#guard !eligiblePaid .covidCrisis ⟨2014, 4, 22⟩ (some ⟨2020, 6, 15⟩) ⟨2020, 1, 31⟩
-- Migrants from Ukraine: from 24 February 2022; energy crisis: from 1 February 2022.
#guard eligibleFrom .ukraineMigration ⟨2014, 4, 22⟩ (some ⟨2022, 5, 1⟩) == ⟨2022, 2, 24⟩
#guard eligibleFrom .energyCrisis ⟨2014, 4, 22⟩ (some ⟨2023, 4, 1⟩) == ⟨2022, 2, 1⟩
-- Natural disaster axis (Art. 120(8)): from the disaster date.
#guard eligibleFrom (.naturalDisaster ⟨2021, 7, 14⟩) ⟨2014, 4, 22⟩ (some ⟨2021, 10, 1⟩) ==
  ⟨2021, 7, 14⟩

-- Art. 65(6): a completed ordinary operation cannot be selected; a completed energy crisis
-- operation can; a REACT-EU operation started in January 2020 cannot, one started in March can.
#guard !maySelect .ordinary ⟨2019, 1, 1⟩ true
#guard maySelect .energyCrisis ⟨2022, 3, 1⟩ true
#guard !maySelect .reactEU ⟨2020, 1, 15⟩ true
#guard maySelect .reactEU ⟨2020, 3, 1⟩ true
#guard maySelect .ordinary ⟨2019, 1, 1⟩ false

/-! ## Accounting years and closure calendar -/

#guard ayOf ⟨2014, 3, 1⟩ == 2015
#guard ayOf ⟨2015, 6, 30⟩ == 2015
#guard ayOf ⟨2015, 7, 1⟩ == 2016
#guard ayOf ⟨2023, 12, 31⟩ == finalAY
#guard ayEnd finalAY == ⟨2024, 6, 30⟩

-- Final application for interim payment: 31 July 2022 for 2021-2022, 31 July 2025 for the final
-- accounting year (STEP).
#guard finalInterimDeadline 2022 == ⟨2022, 7, 31⟩
#guard finalInterimDeadline finalAY == ⟨2025, 7, 31⟩

-- Closure documents: 15 February 2026 (1 March 2026 if extended); for 2022-2023: 15 February 2024.
#guard docsDeadline finalAY false == ⟨2026, 2, 15⟩
#guard docsDeadline finalAY true == ⟨2026, 3, 1⟩
#guard docsDeadline 2023 false == ⟨2024, 2, 15⟩
#guard acceptanceDeadline 2023 == ⟨2024, 5, 31⟩

-- Commission payment 60 days after registration; beneficiary paid within 90 days.
#guard interimPaymentDue ⟨2025, 7, 31⟩ == ⟨2025, 9, 29⟩
#guard beneficiaryPaymentDue ⟨2023, 11, 15⟩ == ⟨2024, 2, 13⟩
-- Interruption from 10 March 2025: until 10 September 2025, or 10 December 2025 with agreement.
#guard interruptionMaxEnd ⟨2025, 3, 10⟩ false == ⟨2025, 9, 10⟩
#guard interruptionMaxEnd ⟨2025, 3, 10⟩ true == ⟨2025, 12, 10⟩

-- Accounts accepted 20 November 2026, final report accepted 10 February 2027: the final balance
-- is due by 10 March 2027 (the later of 20 February and 10 March 2027).
#guard finalBalanceDue ⟨2026, 11, 20⟩ ⟨2027, 2, 10⟩ == ⟨2027, 3, 10⟩
-- Report accepted first: the three months after the accounts govern.
#guard finalBalanceDue ⟨2026, 11, 20⟩ ⟨2026, 9, 1⟩ == ⟨2027, 2, 20⟩
#guard clearanceDue ⟨2026, 11, 20⟩ == ⟨2026, 12, 20⟩

/-! ## Decommitment -/

#guard decommitDeadline 2014 == some ⟨2017, 12, 31⟩
#guard decommitDeadline 2018 == some ⟨2021, 12, 31⟩
-- Commitments 1 000, covered 900, force majeure 50: 50 decommitted.
#guard decommitted 1000 900 50 == 50
#guard decommitted 1000 980 50 == 0
#guard exceptionRequests 0 == 1 && exceptionRequests 3 == 3
#guard closureDecommitment 12000000 false == 12000000
#guard closureDecommitment 12000000 true == 0

/-! ## Regions and co-financing -/

-- GDP per head at 74,9 %, 75 %, 90 %, 90,1 % of EU-27.
#guard categoryOf 749 == .lessDeveloped
#guard categoryOf 750 == .transition
#guard categoryOf 900 == .transition
#guard categoryOf 901 == .moreDeveloped
#guard cohesionFundEligible 899 && !cohesionFundEligible 900

-- A less developed region in a Member State below 85 % (e.g. a Polish region): 85 %.
#guard maxRate .erdf { category := .lessDeveloped, msLowGdp := true } == 85
-- A less developed region elsewhere (e.g. in Italy): 80 %.
#guard maxRate .erdf { category := .lessDeveloped } == 80
-- Transition region: 60 %; former convergence region now transition: 80 %.
#guard maxRate .esf { category := .transition } == 60
#guard maxRate .esf { category := .transition, formerConvergence := true } == 80
-- More developed region: 50 %; outermost: 85 %; Cyprus: 85 %; Cohesion Fund: 85 %.
#guard maxRate .erdf { category := .moreDeveloped } == 50
#guard maxRate .erdf { category := .moreDeveloped, outermost := true } == 85
#guard maxRate .erdf { category := .transition, cyprus := true } == 85
#guard maxRate .cf { category := .moreDeveloped } == 85
-- Whole axis through financial instruments: plus 10 points.
#guard maxRateAxis .erdf { category := .moreDeveloped } true == 60
#guard maxRateAxis .cf { category := .lessDeveloped } true == 95
#guard specialMaxRate .naturalDisaster == 95 && specialMaxRate .tcnIntegration == 100
-- 100 % in 2020-2021, 2021-2022 and 2023-2024 if used; not in 2022-2023.
#guard applicableRate 2024 true 50 == 100
#guard applicableRate 2023 true 50 == 50
#guard applicableRate 2024 false 50 == 50
-- Floor: 20 % of public expenditure.
#guard meetsFloor 200 1000 && !meetsFloor 199 1000

/-! ## Payments -/

-- EUR 1 000 000 declared at 80 %: co-financed 800 000, interim payment 720 000.
#guard atRate 1000000 80 == 800000
#guard interimPayment 1000000 80 == 720000
-- Closure flexibility: priority A decided 100 M, spent 120 M: 115 M; priority B decided 100 M,
-- spent 80 M: 80 M; programme 200 M: total 195 M.
#guard closurePriorityCap 120000000 100000000 == 115000000
#guard closureTotal [(120000000, 100000000), (80000000, 100000000)] 200000000 == 195000000
-- Both priorities overspend: the programme ceiling bites.
#guard closureTotal [(130000000, 100000000), (130000000, 100000000)] 200000000 == 200000000
#guard ordinaryCap 120000000 100000000 == 100000000
-- 2025 cap: programme of 2 000 M: 20 M a year; 15 M already paid, 12 M due: 5 M paid, 7 M kept.
#guard paid2025 12000000 15000000 2000000000 == 5000000
#guard keptForClearing 12000000 15000000 2000000000 == 7000000

-- Pro rata (Art. 25a(1a)): claims of 4, 3 and 3 bn against the 5 bn ceiling of 2022.
#guard prorata [4000000000, 3000000000, 3000000000] ceiling100_2022 ==
  [2000000000, 1500000000, 1500000000]
#guard prorata [1000000000] ceiling100_2023 == [1000000000]

/-! ## Pre-financing -/

-- Programme of EUR 1 000 M with a reserve of 60 M: 2017 annual pre-financing 2,625 % of 940 M.
#guard atMilli (annualBase 2017 1000000000 60000000 0) (annualPct 2017) == 24675000
-- 2022: 2 % of the support plus the reserve and 200 M of REACT-EU: 2 % of 1 200 M.
#guard atMilli (annualBase 2022 1000000000 60000000 200000000) (annualPct 2022) == 24000000
-- Greek programme 2015: 1,5 % + 3,5 % = 5 %.
#guard initialPct 2015 true true == 5000
-- REACT-EU: Poland-type arrivals above 1 % of population: 11 % + 34 %; otherwise 11 % + 4 %.
#guard reactInitialPct 1500000 37000000 == 45
#guard reactInitialPct 100000 37000000 == 15

/-! ## Performance reserve -/

#guard priorityReserveOk 1000 60 && priorityReserveOk 1000 50 && priorityReserveOk 1000 70
#guard !priorityReserveOk 1000 49 && !priorityReserveOk 1000 71
#guard totalReserveOk (reserveBase 1100000000 100000000) 60000000
#guard reserveFate true ⟨2019, 8, 20⟩ == .allocated
#guard reserveFate false ⟨2019, 8, 20⟩ == .reallocateBy ⟨2019, 11, 20⟩
#guard earliestSuspension ⟨2021, 3, 31⟩ == ⟨2021, 8, 31⟩

/-! ## Limits and simplified costs -/

-- Technical assistance: Member State with 800 M: max(32 M, min(48 M, 50 M)) = 48 M;
-- with 2 000 M: 4 % = 80 M; with 1 000 M: min(60 M, 50 M) = 50 M.
#guard taAllowance 800000000 == 48000000
#guard taAllowance 2000000000 == 80000000
#guard taAllowance 1000000000 == 50000000
#guard outsideAreaOk 15 100 && !outsideAreaOk 16 100
#guard categoryTransferOk 3 100 && !categoryTransferOk 4 100
-- ETC 35, IGJ 65: up to 10 can move; 11 cannot.
#guard goalTransferOk 35 65 10 && !goalTransferOk 35 65 11
#guard !goalTransferOk 30 70 1
#guard priorityTransferOk 4 50 100 && !priorityTransferOk 5 50 100 && !priorityTransferOk 5 200 100
#guard landOk 15 100 true && !landOk 15 100 false
#guard scoMandatory 100000 false false && !scoMandatory 100001 false false
#guard !scoMandatory 50000 true false
#guard indirectMax 100000 40000 false == 6000 && indirectMax 100000 40000 true == 25000
-- Hourly rate: EUR 51 600 a year full time: EUR 30; half time on EUR 25 800: also EUR 30.
#guard hourlyRate 51600 100 == 30 && hourlyRate 25800 50 == 30
#guard hoursOk 860 50 && !hoursOk 861 50
-- Unit cost: arrival 10 days ago: 2 weeks, EUR 200; after a year: capped at 26 weeks.
#guard unitCostAmount 10 == 200 && unitCostAmount 7 == 100 && unitCostAmount 365 == 2600
-- Migration axis of 1 000 with 250 local: reduced to 833.
#guard migrationAxisBase 1000 250 == 833 && migrationAxisBase 1000 300 == 1000

/-! ## Thresholds, durability, documents, corrections -/

#guard !netRevenueRuleApplies 100000 && netRevenueRuleApplies 100001
#guard notifyIrregularity 10001 false && !notifyIrregularity 10000 false
#guard !notifyIrregularity 50000 true
#guard mayWaiveRecovery 250 && !mayWaiveRecovery 251
#guard largeProgramme 300000000 false && !largeProgramme 200000000 false
#guard largeProgramme 150000000 true
#guard singleAudit .erdf false 400000 && !singleAudit .esf false 400000
#guard singleAudit .esf false 300000 && !singleAudit .erdf true 300000
#guard advanceOk 40 100 && !advanceOk 41 100
#guard advanceCoverDeadline 2019 == ⟨2022, 12, 31⟩
#guard advanceCoverDeadline 2022 == ⟨2023, 12, 31⟩

-- Final payment 15 March 2024: durability until 15 March 2029; SME with national option:
-- 15 March 2027; relocation outside the Union: 15 March 2034, none for an SME.
#guard durabilityEnd ⟨2024, 3, 15⟩ false false none == ⟨2029, 3, 15⟩
#guard durabilityEnd ⟨2024, 3, 15⟩ true true none == ⟨2027, 3, 15⟩
#guard relocationEnd ⟨2024, 3, 15⟩ false none == some ⟨2034, 3, 15⟩
#guard relocationEnd ⟨2024, 3, 15⟩ true none == none
-- Breach for the last 12 of 60 months: a fifth of EUR 1 000 000.
#guard durabilityRecovery 1000000 12 60 == 200000
#guard !durabilityApplies false true

-- Final accounts submitted 13 February 2026: small operation documents until 31 December 2029,
-- others until 31 December 2028.
#guard availabilityEnd ⟨2026, 2, 13⟩ 500000 false == ⟨2029, 12, 31⟩
#guard availabilityEnd ⟨2026, 2, 13⟩ 5000000 false == ⟨2028, 12, 31⟩
#guard availabilityEnd ⟨2026, 2, 13⟩ 500000 true == ⟨2028, 12, 31⟩

-- Corrections: notified 1 March 2026, flat rate: comments by 1 July 2026; hearing 10 September
-- 2026: decision by 10 March 2027; no hearing, invitation 1 June 2026: by 1 February 2027.
#guard commentsDue ⟨2026, 3, 1⟩ true == ⟨2026, 7, 1⟩
#guard correctionDecisionDue (some ⟨2026, 9, 10⟩) ⟨2026, 8, 1⟩ == ⟨2027, 3, 10⟩
#guard correctionDecisionDue none ⟨2026, 6, 1⟩ == ⟨2027, 2, 1⟩
-- Recovery order of 10 December 2026: due 28 February 2027; interest at MRO 2,15 % + 1,5.
#guard repaymentDue ⟨2026, 12, 10⟩ == ⟨2027, 2, 28⟩
#guard lateInterestBp 215 == 365

/-! ## Framework amounts -/

#guard igjSplit.length == 5
#guard reactSelectable ⟨2023, 12, 31⟩ && !reactSelectable ⟨2024, 1, 1⟩
#guard reactTaOk 4 100 false && !reactTaOk 5 100 false && reactTaOk 6 100 true

end EuLaw.Regional.CPR2014Tests
