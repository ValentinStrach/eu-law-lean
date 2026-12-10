import EuLawLean.Programmes.Investment

/-!
# Investment, reform-support and Pericles programmes: tests

Worked cases for `Investment.lean`. Amounts checked against the OJ and consolidated texts
retrieved from CELLAR on 10 December 2026; dates against the calendar.
-/

namespace EuLaw.Programmes.InvestmentTests

open EuLaw.Time EuLaw.Programmes.Investment

/-! ## InvestEU -/

section
open InvestEU

-- Version in force: original until 29 February 2024, STEP until 23 December 2025, then Omnibus.
#guard versionAt ⟨2023, 6, 1⟩ == .original
#guard versionAt ⟨2024, 3, 1⟩ == .step2024
#guard versionAt ⟨2025, 12, 23⟩ == .step2024
#guard versionAt ⟨2026, 12, 10⟩ == .omnibus2025
#guard guarantee (versionAt ⟨2026, 12, 10⟩) == 29052310073

-- Annex I departure of up to 15 %: shifting EUR 1 billion from infrastructure to SMEs is within
-- the margin (SME +13 %, infrastructure -9,1 %); shifting EUR 1,5 billion to social investment
-- (+48,5 %) is not.
#guard distributionOk .omnibus2025 (fun
  | .infrastructure => 9984116831 | .research => 7304820214
  | .sme => 8672612166 | .social => 3090760862)
#guard !distributionOk .omnibus2025 (fun
  | .infrastructure => 9484116831 | .research => 7304820214
  | .sme => 7672612166 | .social => 4590760862)
-- Staying within 15 % per objective but exceeding the total is unlawful.
#guard !distributionOk .omnibus2025 (fun o => annex .omnibus2025 o + 1)

-- Art. 29(6): a 45 % rate is within both readings; 50 % only under the percentage-point reading.
#guard adjustedRateOk .relative 4500
#guard !adjustedRateOk .relative 5000
#guard adjustedRateOk .points 5000

-- Art. 8(8): EUR 10 billion under the infrastructure window, EUR 6,1 billion climate: met.
#guard climateTargetMet 10000000000 6100000000
#guard !climateTargetMet 10000000000 5900000000

-- Art. 10(5): initial provisioning EUR 100 million; at EUR 15 million the Member State is informed,
-- at EUR 10 million it may be asked for up to EUR 5 million.
#guard mustInform 100000000 15000000
#guard !topUpTriggered 100000000 15000000
#guard topUpTriggered 100000000 10000000
#guard maxTopUp 100000000 == 5000000

-- Art. 10(4): contribution agreement of 15 March 2025, no guarantee agreement by 16 March 2026.
#guard terminationOrProlongationDue ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ false
#guard !terminationOrProlongationDue ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ false
#guard !terminationOrProlongationDue ⟨2025, 3, 15⟩ ⟨2026, 6, 1⟩ true

-- Art. 13(7): contracts.
#guard contractInTime true ⟨2026, 8, 31⟩
#guard !contractInTime true ⟨2026, 9, 1⟩
#guard contractInTime false ⟨2028, 12, 31⟩

-- Art. 35(4): an operation signed in 2020 cannot be covered retroactively.
#guard retroactiveCoverOk ⟨2021, 6, 1⟩ true true true
#guard !retroactiveCoverOk ⟨2020, 12, 31⟩ true true true
#guard !retroactiveCoverOk ⟨2021, 6, 1⟩ true true false

-- Art. 2(21), (22).
#guard isSME ⟨249, 50000000⟩
#guard !isSME ⟨250, 1000000⟩
#guard isSmallMidCap ⟨499, 200000000⟩
#guard !isSmallMidCap ⟨500, 200000000⟩

-- Arts. 24(6), 28(1).
#guard !mayApproveSubprojectSeparately 2999999
#guard mayApproveSubprojectSeparately 3000000
#guard reducedReporting 300000
#guard !reducedReporting 300001

-- Arts. 8(5), 14.
#guard (Operation.eligible ⟨true, true, true, true, true⟩)
#guard !(Operation.eligible ⟨true, true, true, true, false⟩)
#guard recipientOk .associated false
#guard !recipientOk .other false
#guard recipientOk .other true

end

/-! ## EFSI -/

section
open EFSI

-- Art. 11(1): EUR 17 billion of net payments was not allowed before 6 July 2018.
#guard !paymentsOk ⟨2018, 7, 5⟩ 17000000000
#guard paymentsOk ⟨2018, 7, 6⟩ 17000000000
#guard !paymentsOk ⟨2026, 1, 1⟩ 26000000001

-- Art. 11(3): the Steering Board may raise the EIF limit to EUR 9 billion, not beyond.
#guard eifLimitOk 9000000000
#guard !eifLimitOk 9500000000

-- Art. 12(7): EUR 26 billion outstanding, target EUR 9,1 billion; fund at EUR 4 billion triggers the
-- report (below 4,55 billion), not in 2017.
#guard exceptionalReport ⟨2020, 1, 1⟩ 4000000000 26000000000
#guard !exceptionalReport ⟨2017, 1, 1⟩ 4000000000 26000000000
#guard !exceptionalReport ⟨2020, 1, 1⟩ 5000000000 26000000000

-- Art. 12(6)(b): a replenishment decided in 2019 is paid in 2020, 2021 and 2022.
#guard replenishmentYears 2019 == [2020, 2021, 2022]

-- Art. 9(3): approval in December 2020, contract in December 2022: covered; contract in 2023: not.
#guard coveredInTime ⟨2020, 12, 15⟩ ⟨2022, 12, 31⟩
#guard !coveredInTime ⟨2020, 12, 15⟩ ⟨2023, 1, 2⟩
#guard !coveredInTime ⟨2021, 1, 4⟩ ⟨2021, 6, 1⟩

#guard expensesOk 1000 100000
#guard !expensesOk 1001 100000
#guard climateTargetMet 100 40

end

/-! ## TSI and SRSP -/

section
open TSI

#guard requestTimely ⟨2026, 10, 31⟩ none
#guard !requestTimely ⟨2026, 11, 1⟩ none
-- A dedicated call (Art. 9(4)) with its own deadline.
#guard requestTimely ⟨2026, 11, 20⟩ (some ⟨2026, 11, 30⟩)

#guard grantOk .eeaEfta 100 100
#guard !grantOk .other 50 100
#guard !grantOk .memberState 101 100

-- Art. 12(7): yearly allocation EUR 120 million; EUR 36 million of special measures is the limit.
#guard specialMeasuresOk 120000000 36000000
#guard !specialMeasuresOk 120000000 36000001
#guard specialMeasureEnd ⟨2026, 8, 31⟩ == ⟨2027, 2, 28⟩
#guard transmissionDeadline ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩

#guard separatelyIdentified .recoveryPlan
#guard !separatelyIdentified .ownInitiative
#guard governedBySRSP ⟨2020, 12, 31⟩
#guard !governedBySRSP ⟨2021, 1, 1⟩

end

section
open SRSP

#guard programmeOpen ⟨2017, 5, 20⟩
#guard !programmeOpen ⟨2017, 5, 19⟩
#guard programmeOpen ⟨2020, 12, 31⟩
#guard !programmeOpen ⟨2021, 1, 1⟩
#guard expostEvaluation == ⟨2021, 12, 31⟩
#guard grantOk 100 100

end

/-! ## Public sector loan facility -/

section
open PSLF

-- Art. 11(2): loan of EUR 40 million: grant up to EUR 6 million, or EUR 10 million in a less
-- developed region.
#guard grantOk 6000000 40000000 false
#guard !grantOk 6000001 40000000 false
#guard grantOk 10000000 40000000 true
#guard !grantOk 10000001 40000000 true

#guard taOk 1525000000 30500000
#guard !taOk 1525000000 30500001
#guard advisoryOk 35000000 10000000
#guard !advisoryOk 35000000 9999999
#guard !advisoryOk 36000000 12000000

#guard allocationFor ⟨2025, 12, 31⟩ == .nationalShares
#guard allocationFor ⟨2026, 1, 1⟩ == .competitive

#guard (Project.eligible ⟨true, false, true, false, false⟩)
-- Support from another programme (beyond advisory, Art. 9(2)) excludes the project.
#guard !(Project.eligible ⟨true, true, true, false, false⟩)
-- No loan from a finance partner: not eligible.
#guard !(Project.eligible ⟨true, false, false, false, false⟩)

#guard applicantOk .privateWithPublicServiceMission true
#guard !applicantOk .privateOther true
#guard !applicantOk .publicLawBody false

-- Art. 12(1): grant agreement of 1 March 2023, main works contract still unsigned in March 2025.
#guard reductionPossible ⟨2023, 3, 1⟩ ⟨2025, 3, 2⟩ true false
#guard !reductionPossible ⟨2023, 3, 1⟩ ⟨2025, 3, 1⟩ true false
#guard !reductionPossible ⟨2023, 3, 1⟩ ⟨2025, 6, 1⟩ false false

#guard annualReportDue 2021 == none
#guard annualReportDue 2026 == some ⟨2026, 10, 31⟩

end

/-! ## Western Balkans Facility -/

section
open WBFacility

#guard beneficiaries.length == 6
#guard wbifOk 1610000000 1390000000
#guard !wbifOk 1610000000 1389999999
-- Keeping part of the net grant outside the WBIF is not allowed, whatever the loans.
#guard !wbifOk 1500000000 2000000000

#guard climateOk 1000 370
#guard !climateOk 1000 369

-- Art. 20(1): indicative amount EUR 1 billion: pre-financing up to EUR 70 million.
#guard prefinancingOk 1000000000 70000000
#guard !prefinancingOk 1000000000 70000001

#guard loanMaturityOk ⟨2025, 1, 15⟩ ⟨2065, 1, 15⟩
#guard !loanMaturityOk ⟨2025, 1, 15⟩ ⟨2065, 1, 16⟩

#guard preconditionsMet .albania true false
#guard !preconditionsMet .serbia true false
#guard !preconditionsMet .kosovo true false
#guard !preconditionsMet .montenegro false true

#guard releasable true true true true
#guard !releasable true true true false

#guard stillDue ⟨2028, 12, 31⟩
#guard !stillDue ⟨2029, 1, 1⟩
#guard observationsDeadline ⟨2026, 12, 10⟩ == ⟨2027, 2, 10⟩

#guard disbursementRequestsOk 12
#guard !disbursementRequestsOk 13
#guard mustPublishRecipient 50001
#guard !mustPublishRecipient 50000
#guard reciprocalAccessOk ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩
#guard !reciprocalAccessOk ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩
#guard carryOverUntil 2026 == ⟨2027, 12, 31⟩
#guard expostWindowOk ⟨2030, 6, 1⟩
#guard !expostWindowOk ⟨2027, 12, 31⟩
#guard objectionEnd ⟨2026, 1, 31⟩ false == ⟨2026, 2, 28⟩
#guard objectionEnd ⟨2026, 1, 31⟩ true == ⟨2026, 3, 31⟩

-- Annex allocation key, illustrative data (not the Commission's reference-year figures):
-- identical beneficiaries each get one sixth (166 666 ppm, rounded down twice).
def equalData : Data := ⟨fun _ => 1000, fun _ => 8000⟩
#guard key equalData .serbia == 166666

-- Illustrative data in the order of magnitude of the region: population (thousands) and GDP per
-- capita (EUR). Serbia, the most populous, gets the largest key; the keys sum to just under
-- one million because of rounding down.
def sample : Data :=
  ⟨fun
    | .albania => 2400 | .bosniaHerzegovina => 3200 | .kosovo => 1600
    | .montenegro => 620 | .northMacedonia => 1830 | .serbia => 6600,
   fun
    | .albania => 7200 | .bosniaHerzegovina => 7400 | .kosovo => 5300
    | .montenegro => 10500 | .northMacedonia => 7200 | .serbia => 10000⟩
#guard beneficiaries.all (fun b => key sample b ≤ key sample .serbia)
#guard key sample .montenegro < key sample .kosovo
#guard 999990 ≤ total (key sample) && total (key sample) ≤ 1000000
-- North Macedonia and Albania have the same GDP per capita here; more population, more key.
#guard key sample .northMacedonia < key sample .albania

end

/-! ## Pericles IV extension -/

section
open Pericles
open EuLaw.Institutions.MemberState

#guard applies ⟨2021, 1, 1⟩ sweden
#guard !applies ⟨2020, 12, 31⟩ sweden
#guard !appliesUnder840 ⟨2026, 12, 10⟩ sweden
#guard appliesUnder840 ⟨2026, 12, 10⟩ croatia
#guard !appliesUnder840 ⟨2022, 6, 1⟩ croatia
#guard eligibleEntity ⟨2026, 12, 10⟩ poland true
#guard !eligibleEntity ⟨2026, 12, 10⟩ poland false
#guard (extendedTo ⟨2025, 6, 1⟩).length == 7
#guard (extendedTo ⟨2022, 6, 1⟩).length == 8

end

end EuLaw.Programmes.InvestmentTests
