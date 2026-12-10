import EuLawLean.Finance.SustainableFinance

/-!
# Tests for the sustainable finance module (SFDR, Taxonomy Regulation, ESG Ratings Regulation)

Realistic cases: an asset manager's PAI regime, the classification and disclosures of an equity
fund, a green bond fund and a climate benchmark fund, taxonomy alignment of a wind farm and of a
gas plant, KPIs of an industrial group, the Omnibus I scope, and an ESG rating provider's
authorisation, transitional regime, fines and fees.
-/

namespace EuLaw.Finance.SustainableFinance.Tests

open EuLaw.Time EuLaw.Finance.SustainableFinance

/-! ## SFDR -/

section
open SFDR
#guard applies ⟨2026, 12, 10⟩
#guard !applies ⟨2021, 3, 9⟩
#guard applies ⟨2021, 3, 10⟩

-- Art. 17: a two-person advisory investment firm is exempt; a UCITS management company is not.
#guard !subject .investmentFirmAdviser 2 false
#guard subject .marketParticipant 1 false

-- Art. 2(17): a social housing bond with good governance and no significant harm.
#guard ({ environmental := false, social := true, significantHarm := false,
          goodGovernance := true } : Investment).sustainable
-- A renewable energy company with poor tax compliance (governance) is not sustainable.
#guard !({ environmental := true, social := false, significantHarm := false,
           goodGovernance := false } : Investment).sustainable

-- Art. 4: an asset manager with 650 employees in 2026 must publish the statement.
def bigManager : Participant :=
  { employees := 650, parentOfLargeGroup := false, groupEmployees := 0, considersPai := false }
#guard paiRegime bigManager ⟨2026, 12, 10⟩ == .mandatoryStatement
-- Before 30 June 2021 it could still explain.
#guard paiRegime bigManager ⟨2021, 4, 1⟩ == .explain
-- A boutique with 40 employees chooses to explain.
def boutique : Participant :=
  { employees := 40, parentOfLargeGroup := false, groupEmployees := 0, considersPai := false }
#guard paiRegime boutique ⟨2026, 12, 10⟩ == .explain
#guard paiRegime { boutique with considersPai := true } ⟨2026, 12, 10⟩ == .voluntaryStatement

-- Products.
def plainEquity : Product :=
  { sustainableObjective := false, carbonReductionObjective := false,
    promotesCharacteristics := false, environmentalCharacteristics := false,
    goodGovernance := true, benchmark := true, environmentalObjective := false }
def esgFund : Product :=
  { plainEquity with promotesCharacteristics := true, environmentalCharacteristics := true }
def greenBondFund : Product :=
  { sustainableObjective := true, carbonReductionObjective := false,
    promotesCharacteristics := false, environmentalCharacteristics := false,
    goodGovernance := true, benchmark := false, environmentalObjective := true }
def climateBenchmarkFund : Product :=
  { plainEquity with carbonReductionObjective := true, environmentalObjective := true }

#guard classify plainEquity == .art6
#guard classify esgFund == .art8
#guard classify { esgFund with goodGovernance := false } == .art6
#guard classify greenBondFund == .art9
#guard classify climateBenchmarkFund == .art9
-- An Art. 9 objective takes precedence over the promotion of characteristics.
#guard classify { greenBondFund with promotesCharacteristics := true } == .art9

#guard requiredDisclosures plainEquity false ⟨2026, 12, 10⟩ ==
  [.sustainabilityRisks, .noPaiStatement, .taxonomyArt7]
#guard requiredDisclosures plainEquity false ⟨2021, 6, 1⟩ ==
  [.sustainabilityRisks, .noPaiStatement]
#guard requiredDisclosures esgFund true ⟨2026, 12, 10⟩ ==
  [.sustainabilityRisks, .productPai, .characteristicsMet, .indexInformation, .taxonomyArt6,
   .website, .periodic]
#guard requiredDisclosures greenBondFund true ⟨2026, 12, 10⟩ ==
  [.sustainabilityRisks, .productPai, .objectiveAttainment, .taxonomyArt5, .website, .periodic]
#guard requiredDisclosures climateBenchmarkFund true ⟨2022, 6, 1⟩ ==
  [.sustainabilityRisks, .indexInformation, .carbonObjective, .taxonomyArt5, .website,
   .periodic]
end

/-! ## Taxonomy -/

section
open Taxonomy
#guard objectiveApplies .climateMitigation ⟨2022, 1, 1⟩
#guard !objectiveApplies .biodiversity ⟨2022, 12, 31⟩
#guard objectiveApplies .biodiversity ⟨2023, 1, 1⟩

-- An onshore wind farm: contributes to mitigation, no significant harm, safeguards, criteria.
def windFarm : Activity :=
  { contributes := fun o => o == .climateMitigation, harms := fun _ => false,
    minimumSafeguards := true, screeningCriteria := true }
#guard windFarm.aligned
-- The same wind farm built in a way that harms a Natura 2000 site fails DNSH.
#guard !({ windFarm with harms := fun o => o == .biodiversity } : Activity).aligned
-- An operator in breach of the OECD Guidelines fails the minimum safeguards.
#guard !({ windFarm with minimumSafeguards := false } : Activity).aligned

-- A gas plant as a transitional activity meeting all Art. 10(2) conditions.
#guard ({ noLowCarbonAlternative := true, bestPerformance := true, noHampering := true,
          noLockIn := true } : Transitional).qualifies
#guard !({ noLowCarbonAlternative := true, bestPerformance := true, noHampering := true,
           noLockIn := false } : Transitional).qualifies
#guard ({ noLockIn := true, positiveImpact := true } : Enabling).qualifies

-- Art. 8 KPIs of an industrial group: EUR 1.2 bn turnover of which EUR 312 m aligned.
def group : Accounts :=
  { alignedTurnover := 312000000, turnover := 1200000000, alignedCapex := 90000000,
    capex := 150000000, alignedOpex := 1000000, opex := 30000000 }
#guard group.turnoverKpi == 2600
#guard group.capexKpi == 6000
#guard group.opexKpi == 333

-- Art. 8 scope: a 1 500-employee, EUR 600 m company stays in after Omnibus I;
-- a 900-employee, EUR 2 bn company drops out.
#guard (⟨1500, 600000000, 400000000⟩ : Undertaking).omnibusScope
#guard !(⟨900, 2000000000, 3000000000⟩ : Undertaking).omnibusScope
#guard (⟨900, 2000000000, 3000000000⟩ : Undertaking).large
-- Exactly EUR 450 m turnover is not "above" the threshold.
#guard !(⟨5000, 450000000, 0⟩ : Undertaking).omnibusScope

-- Art. 5 proportions of an Art. 9 fund: 30 % aligned, of which 10 % enabling, 5 % transitional.
#guard proportions [.enabling 200, .transitional 100, .otherAligned 300, .notAligned 1400] ==
  (3000, 1000, 500)
#guard proportions [] == (0, 0, 0)
end

/-! ## ESG Ratings Regulation -/

section
open ESGRatings
#guard applies ⟨2026, 12, 10⟩
#guard !applies ⟨2026, 7, 1⟩
#guard entryIntoForce == ⟨2025, 1, 1⟩

-- Scope: a Paris provider publishing scores on its website.
#guard ({ establishedInUnion := true, publishes := true, distributesToEuClients := false,
          exclusion := none, nonProfitCharges := false } : RatingActivity).inScope
-- A US provider selling to EU asset managers.
#guard ({ establishedInUnion := false, publishes := false, distributesToEuClients := true,
          exclusion := none, nonProfitCharges := false } : RatingActivity).inScope
-- A bank's internal ESG scores are excluded (Art. 2(2)(b)).
#guard !({ establishedInUnion := true, publishes := false, distributesToEuClients := true,
           exclusion := some .internalUse, nonProfitCharges := false } : RatingActivity).inScope
-- A free non-profit ranking is excluded; a charging one is not.
#guard !({ establishedInUnion := true, publishes := true, distributesToEuClients := false,
           exclusion := some .nonProfit, nonProfitCharges := false } : RatingActivity).inScope

-- Small provider (Directive 2013/34/EU thresholds): 30 staff, EUR 3 m turnover.
#guard small 2000000 3000000 30
#guard !small 6000000 12000000 30
#guard small 6000000 3000000 60 == false
#guard routeAvailable true true .smallRegistration
#guard !routeAvailable true true .recognition
#guard routeAvailable false false .recognition

-- Art. 5(2) and (3): registration notified 1 October 2026, decision within 90 working days.
#guard Date.ofDays (smallRegistrationDecisionBy [] ⟨2026, 10, 1⟩) == ⟨2027, 2, 4⟩
-- Registered 20 November 2026 and still small: regime ends after three years,
-- application for authorisation by 20 May 2030.
#guard authorisationApplicationBy ⟨2026, 11, 20⟩ none == ⟨2030, 5, 20⟩
-- Growing out of the small category on 1 March 2028: apply by 1 September 2028.
#guard authorisationApplicationBy ⟨2026, 11, 20⟩ (some ⟨2028, 3, 1⟩) == ⟨2028, 9, 1⟩

-- Arts. 7 and 8: application received Monday 6 July 2026, ESMA holidays ignored.
#guard Date.ofDays (completenessBy [] ⟨2026, 7, 6⟩) == ⟨2026, 8, 10⟩
-- Complete on 10 August 2026: decision by 14 December 2026, or 25 January 2027 if extended
-- because the applicant wants to endorse third-country ratings.
#guard Date.ofDays (decisionBy [] ⟨2026, 8, 10⟩ ⟨true, false, false⟩ false) == ⟨2026, 12, 14⟩
#guard Date.ofDays (decisionBy [] ⟨2026, 8, 10⟩ ⟨true, false, false⟩ true) == ⟨2027, 1, 25⟩
-- A public holiday on Wednesday 11 November 2026 pushes the deadline by one working day.
#guard Date.ofDays (decisionBy [⟨2026, 11, 11⟩] ⟨2026, 8, 10⟩ ⟨false, false, false⟩ true) ==
  ⟨2026, 12, 15⟩
-- Decision adopted Thursday 17 December 2026 takes effect on Thursday 24 December.
#guard Date.ofDays (takesEffect [] ⟨2026, 12, 17⟩) == ⟨2026, 12, 24⟩
#guard outcome [] (some ⟨2026, 8, 10⟩) false ⟨false, false, false⟩ false
  (some (⟨2026, 12, 1⟩, true)) ⟨2026, 12, 10⟩ == .granted
#guard outcome [] (some ⟨2026, 8, 10⟩) false ⟨false, false, false⟩ false none ⟨2026, 12, 15⟩ ==
  .deemedRejected
#guard outcome [] none true ⟨false, false, false⟩ false none ⟨2026, 12, 15⟩ == .rejectedIncomplete

-- Art. 12: a Swiss provider with turnover of EUR 8, 11 and 13 m is eligible for recognition.
#guard recognitionEligible false [8000000, 11000000, 13000000]
#guard !recognitionEligible false [8000000, 11000000]

-- Art. 16: separation of activities.
#guard !mayProvide .consulting ⟨true, true⟩
#guard mayProvide .investmentServices ⟨true, false⟩
#guard !mayProvide .benchmarks ⟨true, false⟩
#guard mayProvide .benchmarks ⟨true, true⟩

#guard governanceExemptionPossible true true true true
#guard !governanceExemptionPossible true true false true

-- Art. 36: turnover EUR 80 m, so the fine is capped at EUR 8 m; a EUR 2 m benefit sets the floor.
#guard maxFine 80000000 == 8000000
#guard fineAdmissible 80000000 2000000 5000000
#guard !fineAdmissible 80000000 2000000 1000000
#guard !fineAdmissible 80000000 2000000 9000000
#guard concurrentFine [3000000, 5000000, 1000000] == 5000000
-- Art. 37: average daily turnover EUR 220 000: EUR 6 600 a day; natural person income
-- EUR 500 a day: EUR 10.
#guard dailyPenalty false 220000 == 6600
#guard dailyPenalty true 500 == 10
#guard penaltyEnd ⟨2026, 9, 30⟩ == ⟨2027, 3, 30⟩
-- 300 days of non-compliance from notification are cut at six months (181 days).
#guard totalPenalty false 220000 ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ 300 == 6600 * 181

-- Fees (Delegated Regulation (EU) 2026/910).
#guard authorisationFee false 2 == 50000
#guard authorisationFee true 0 == 20000
#guard smallAnnualFee true 3000000 50000 == 0
#guard smallAnnualFee false 1000000 50000 == 20000
#guard annualFee 4000000 30000000 120000000 == 1000000
#guard firstYearFee 40000 ⟨2026, 9, 15⟩ == 11726
#guard firstYearFee 40000 ⟨2026, 12, 1⟩ == 0

-- Art. 51: transitional regime.
#guard applyBy == ⟨2026, 11, 2⟩
#guard existingMayOperate (some ⟨2026, 7, 20⟩) (some ⟨2026, 10, 1⟩) none ⟨2026, 12, 10⟩
#guard !existingMayOperate (some ⟨2026, 8, 3⟩) (some ⟨2026, 10, 1⟩) none ⟨2026, 12, 10⟩
#guard !existingMayOperate (some ⟨2026, 7, 20⟩) (some ⟨2026, 10, 1⟩)
  (some (⟨2026, 11, 30⟩, false)) ⟨2026, 12, 10⟩
#guard existingMayOperate none none none ⟨2026, 6, 30⟩
end

end EuLaw.Finance.SustainableFinance.Tests
