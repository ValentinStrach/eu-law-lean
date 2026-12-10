import EuLawLean.Company.Restructuring

/-!
# Directive (EU) 2019/1023: tests

Scenarios run through `EuLaw.Company.Restructuring`: stays and their extensions, class votes
under different national thresholds, a cross-class cram-down under the relative and absolute
priority rules, the best-interest test, discharge periods and the transposition and reporting
dates. The national rules used here (thresholds, options) are assumptions of the tests, not the
law of a particular Member State.
-/

namespace EuLaw.Company.RestructuringTests

open EuLaw.Time EuLaw.Company.Restructuring

/-! ## Dates -/

#guard entryIntoForce == ⟨2019, 7, 16⟩
#guard transpositionDeadline false .general == ⟨2021, 7, 17⟩
#guard transpositionDeadline true .general == ⟨2022, 7, 17⟩
#guard transpositionDeadline false .art28abc == ⟨2024, 7, 17⟩
#guard transpositionDeadline true .art28d == ⟨2026, 7, 17⟩
#guard reviewDate 0 == ⟨2026, 7, 17⟩
#guard reviewDate 1 == ⟨2031, 7, 17⟩
-- The extension request deadline precedes the general deadline by six months.
#guard extensionRequestDeadline.addMonths 6 == transpositionDeadline false .general
-- Every deadline had passed on 10 December 2026.
#guard [Provision.general, .art28abc, .art28d].all fun p =>
  [false, true].all fun e => decide (transpositionDeadline e p ≤ ⟨2026, 12, 10⟩)

/-! ## Scope -/

#guard restructuringInScope {} .company
#guard restructuringInScope {} .entrepreneur
#guard !restructuringInScope { restructuringLegalPersonsOnly := true } .entrepreneur
#guard !restructuringInScope {} .creditInstitution
#guard !restructuringInScope { excludeOtherFinancial := true } .otherFinancialEntity
#guard dischargeInScope {} .entrepreneur
#guard !dischargeInScope {} .consumer
#guard dischargeInScope { dischargeForConsumers := true } .consumer
#guard !dischargeInScope {} .company

/-! ## Practitioner -/

#guard practitionerMandatory { crossClassCramDown := true }
#guard !practitionerMandatory { generalStayGranted := true }
#guard practitionerMandatory { generalStayGranted := true, authorityDeemsNecessary := true }
#guard !practitionerMandatory { requestedByCreditorMajority := true }
#guard practitionerMandatory { requestedByCreditorMajority := true, creditorsBearCost := true }

/-! ## Stay -/

def ext (m : Nat) : Extension := { months := m, justified := true }

/-- Initial 4 months, then two justified extensions of 4 months: 12 months in total. -/
def fullStay : Stay := { start := ⟨2026, 1, 31⟩, initialMonths := 4, extensions := [ext 4, ext 4] }

#guard fullStay.totalMonths == 12
#guard fullStay.lawful
#guard fullStay.endDate == ⟨2027, 1, 31⟩

-- An initial stay of 5 months breaches Art. 6(6).
#guard !Stay.lawful { start := ⟨2026, 3, 1⟩, initialMonths := 5 }
-- 4 + 4 + 5 = 13 months breaches Art. 6(8).
#guard !Stay.lawful { fullStay with extensions := [ext 4, ext 5] }
-- An extension without justification breaches Art. 6(7).
#guard !Stay.lawful { fullStay with extensions := [{ months := 1, justified := false }] }
-- Recent COMI shift into a non-Annex-A procedure: four months in total.
def shiftStay : Stay :=
  { start := ⟨2026, 5, 15⟩, initialMonths := 2, extensions := [ext 2], nonAnnexA := true,
    comiMovedWithin3Months := true }
#guard shiftStay.lawful
#guard !Stay.lawful { shiftStay with extensions := [ext 3] }
-- The same COMI shift in an Annex A procedure: the 12-month cap applies.
#guard Stay.lawful { shiftStay with nonAnnexA := false, extensions := [ext 4, ext 4] }
-- A one-month stay from 31 January ends on the last day of February.
#guard Stay.endDate { start := ⟨2026, 1, 31⟩, initialMonths := 1 } == ⟨2026, 2, 28⟩

#guard minNoLiftPeriodValid 4
#guard !minNoLiftPeriodValid 5

-- Art. 7: an insolvent debtor whose stay benefit is not kept in place.
#guard !insolvencyOpeningSuspended { unableToPay := true, memberStateDerogates := true }
#guard insolvencyOpeningSuspended
  { unableToPay := true, memberStateDerogates := true, keptInPlace := true }
#guard insolvencyOpeningSuspended { unableToPay := true }

/-! ## Voting -/

def bank : Party := { kind := .securedCreditor, amount := 6000000, inFavour := true }
def lessor : Party := { kind := .securedCreditor, amount := 2500000 }
def supplierA : Party := { kind := .unsecuredCreditor, amount := 700000, inFavour := true }
def supplierB : Party := { kind := .unsecuredCreditor, amount := 200000, inFavour := true }
def supplierC : Party := { kind := .unsecuredCreditor, amount := 300000 }
def founder : Party := { kind := .equityHolder, amount := 1000000, relatedConflicted := true }

def securedClass : List Party := [bank, lessor]
def unsecuredClass : List Party := [supplierA, supplierB, supplierC]

def rules75 : VotingRules := {}
def rules50 : VotingRules := { amountThreshold := 50, requireHeadcount := true }

#guard rules75.valid && rules50.valid
#guard !VotingRules.valid { amountThreshold := 80 }
-- Secured class: 6.0m of 8.5m in favour (70.6 %): fails at 75 %, passes at 50 %.
#guard !classApproves rules75 securedClass
#guard classApproves { rules50 with requireHeadcount := false } securedClass
-- With the headcount requirement, one of two secured creditors is not a majority in number.
#guard !classApproves rules50 securedClass
-- Unsecured class: 0.9m of 1.2m (75 %) and two of three creditors.
#guard classApproves rules75 unsecuredClass
#guard classApproves rules50 unsecuredClass
#guard !planAdopted rules75 [securedClass, unsecuredClass]
-- Excluding a conflicted related party from voting (Art. 9(3)(c)).
#guard !hasVote { excludeRelated := true } founder
#guard hasVote {} founder
-- An unaffected party never votes (Art. 9(2)).
#guard !hasVote {} { supplierC with affected := false }
-- Class formation (Art. 9(4)).
#guard classesSeparateSecured {} false [securedClass, unsecuredClass]
#guard !classesSeparateSecured {} false [securedClass ++ unsecuredClass]
#guard classesSeparateSecured { smeMayOptOut := true } true [securedClass ++ unsecuredClass]

/-! ## Best interest and confirmation -/

def dissenter : CreditorOutcome := { underPlan := 1000000, alternative := 1200000, dissenting := true }
def assenter : CreditorOutcome := { underPlan := 100, alternative := 500, dissenting := false }

#guard !bestInterestTest [dissenter, assenter]
#guard bestInterestTest [{ dissenter with underPlan := 1200000 }, assenter]

def plan : PlanFacts :=
  { affectsDissenting := true, workforce := 120, jobsLost := 30, adopted := true,
    creditors := [dissenter] }

-- 30 of 120 jobs is exactly 25 %, not more: Art. 10(1)(c) is not triggered by itself.
#guard !plan.largeJobLoss
#guard PlanFacts.largeJobLoss { plan with jobsLost := 31 }
#guard confirmationRequired plan
#guard !confirmationRequired {}
-- Unchallenged: confirmable even though the dissenting creditor is worse off.
#guard confirmable plan
#guard !confirmable { plan with bestInterestChallenged := true }
#guard !confirmable { plan with viable := false }

/-! ## Cross-class cram-down -/

def secured : PlanClass :=
  { name := "secured lenders", rank := 0, secured := true, claim := 10000000,
    planValue := 8000000, approved := true }
def trade : PlanClass :=
  { name := "trade creditors", rank := 1, claim := 5000000, planValue := 1000000,
    approved := false }
def shareholders : PlanClass :=
  { name := "shareholders", rank := 2, equity := true, claim := 2000000, planValue := 200000,
    approved := true }

def classes3 : List PlanClass := [secured, trade, shareholders]
def rpr : CramDownRules := { ordinaryUnsecuredRank := 1 }
def apr : CramDownRules := { rpr with priority := .absolute }

-- Limb (i): two of three classes, including the secured class.
#guard approvalLimbI rpr classes3
-- Relative priority: trade 20 % against shareholders 10 %.
#guard relativePriority classes3
#guard cramDown rpr classes3 12000000 true true
-- Absolute priority: shareholders keep value while trade is not paid in full.
#guard !absolutePriority classes3
#guard !cramDown apr classes3 12000000 true true
-- With a justified national derogation from the absolute priority rule.
#guard cramDown { apr with priority := .absoluteWithDerogation true } classes3 12000000 true true
-- Shareholders wiped out: absolute priority satisfied.
#guard cramDown apr [secured, trade, { shareholders with planValue := 0 }] 12000000 true true
-- The debtor's agreement is required (Art. 11(1) first subparagraph).
#guard !cramDown rpr classes3 12000000 true false
-- Shareholders receiving 30 % while trade receives 20 % breaches relative priority.
#guard !relativePriority [secured, trade, { shareholders with planValue := 600000 }]
-- No class may receive more than in full (Art. 11(1)(d)).
#guard !noOverpayment [{ secured with planValue := 10000001 }]

-- Limb (ii): only the trade creditors approve; the secured lenders dissent.
def tradeOnly : List PlanClass :=
  [{ secured with approved := false, planValue := 10000000 }, { trade with approved := true },
    { shareholders with planValue := 0, approved := false }]
#guard !approvalLimbI rpr tradeOnly
-- Going-concern value 12m exceeds the 10m senior claims: trade is in the money.
#guard approvalLimbII rpr tradeOnly 12000000
#guard cramDown rpr tradeOnly 12000000 true true
-- Going-concern value 9m: trade is out of the money, so its approval does not count.
#guard !approvalLimbII rpr tradeOnly 9000000
-- A Member State requiring two in-the-money classes.
#guard !approvalLimbII { rpr with minInTheMoneyClasses := 2 } tradeOnly 12000000
-- Equity approval alone never suffices under limb (ii).
#guard !approvalLimbII rpr [{ secured with approved := false }, trade,
  { shareholders with approved := true }] 100000000

/-! ## Discharge -/

def proc : DischargeProcedure :=
  { repaymentPlan := true, event := StartEvent.planConfirmation, start := ⟨2026, 3, 15⟩ }

#guard proc.eventValid
#guard !DischargeProcedure.eventValid { proc with event := .opening }
#guard dischargeDate {} proc [] == some ⟨2029, 3, 15⟩
#guard dischargeDate { periodMonths := 12 } proc [] == some ⟨2027, 3, 15⟩
#guard !DischargeRules.valid { periodMonths := 48 }
-- Bad faith: no ceiling (Art. 23(1)).
#guard dischargeDate {} proc [.badFaith] == none
-- Main residence not realised: only if national law provides for it (Art. 23(3)(b)).
#guard dischargeDate {} proc [.residenceNotRealised] == some ⟨2029, 3, 15⟩
#guard dischargeDate { optionalDerogations := [.residenceNotRealised] } proc
  [.residenceNotRealised] == none
-- Disqualification ends with the discharge, except for a regulated profession (Art. 23(5)).
#guard disqualificationEnd {} proc [] false == some ⟨2029, 3, 15⟩
#guard disqualificationEnd { longerDisqualificationForRegulatedProfession := true } proc [] true
  == none
#guard dischargeable [.tort, .maintenance] .ordinary
#guard !dischargeable [.tort, .maintenance] .tort
#guard dischargeable [.tort] .secured
#guard singleProcedureRequired false

/-! ## Protected transactions and data -/

#guard protectedTransaction .adviceFees false true
#guard !protectedTransaction .adviceFees true true
#guard protectedTransaction .wagesForWorkDone true false
#guard !protectedTransaction .other false false

#guard communicationDeadline firstReferenceYear == ⟨2028, 12, 31⟩
#guard sampleSufficient 5 100
#guard !sampleSufficient 4 100
#guard !mustCommunicate ⟨2022, 7, 16⟩
#guard mustCommunicate ⟨2022, 7, 17⟩
#guard companyLawDerogations.length == 8

/-! ## Theorems applied -/

example : fullStay.totalMonths ≤ 12 := Stay.total_le_twelve (by decide)
example : shiftStay.totalMonths ≤ 4 := Stay.comiShift_le_four (by decide) rfl rfl
example : reaches 75 900000 1200000 = true := reaches_of_75 (by decide) (by decide) (by decide)
example : reaches 66 900000 1200000 = true := reaches_antitone (t := 75) (by decide) (by decide)

end EuLaw.Company.RestructuringTests
