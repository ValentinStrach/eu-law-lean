import EuLawLean.Economy.EuroSurveillance

/-!
# Tests for Regulations 472/2013, 473/2013, 3603/93 and 3604/93

Versions, enhanced surveillance of precautionary facilities, adjustment programmes, post-programme
surveillance (stylised loan amounts), euro area voting (approximate populations in thousands,
illustrative), the budgetary timeline and the Italian draft budgetary plan of 2018, excessive
deficit reporting, and the monetary financing and privileged access definitions.
-/

namespace EuLaw.Economy.EuroSurveillance.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Economy.EuroSurveillance

/-! ## Versions -/

#guard versionAt ⟨2026, 12, 10⟩ == .original
#guard versionAt ⟨2026, 12, 27⟩ == .original
#guard versionAt ⟨2026, 12, 28⟩ == .amended2026
#guard versionAt ⟨2030, 1, 1⟩ == .amended2026

/-! ## Regulation 472/2013: enhanced surveillance -/

/-- An ESM precautionary conditioned credit line (no new policy measures), undrawn. -/
def pccl : PrecautionaryFacility := ⟨.esm, true, false, false⟩

/-- An ESM enhanced conditions credit line requiring corrective measures, undrawn. -/
def eccl : PrecautionaryFacility := ⟨.esm, true, true, false⟩

#guard !mandatoryEnhancedSurveillance .original pccl
#guard !mandatoryEnhancedSurveillance .amended2026 pccl
#guard mandatoryEnhancedSurveillance .original { pccl with drawn := true }
#guard !mandatoryEnhancedSurveillance .amended2026 { pccl with drawn := true }
#guard mandatoryEnhancedSurveillance .original eccl
#guard mandatoryEnhancedSurveillance .amended2026 eccl
-- An IMF precautionary arrangement with new policy measures.
#guard mandatoryEnhancedSurveillance .amended2026 ⟨.imf, false, true, false⟩
-- The EFSF drops out in 2026.
#guard mandatoryEnhancedSurveillance .original ⟨.efsf, false, true, false⟩
#guard !mandatoryEnhancedSurveillance .amended2026 ⟨.efsf, false, true, false⟩

-- Prolongation decisions every six months; quarterly assessments.
#guard prolongationDecision ⟨2018, 8, 20⟩ 1 == ⟨2019, 2, 20⟩
#guard prolongationDecision ⟨2018, 8, 20⟩ 7 == ⟨2022, 2, 20⟩
#guard quarterlyAssessment ⟨2018, 8, 20⟩ 2 == ⟨2019, 2, 20⟩

/-! ## Regulation 472/2013: adjustment programmes and consistency -/

#guard adjustmentProgrammeRequired .original .esm .programme
#guard adjustmentProgrammeRequired .amended2026 .imf .programme
#guard !adjustmentProgrammeRequired .amended2026 .otherIFI .programme
#guard !adjustmentProgrammeRequired .original .esm .bankRecapitalisation
#guard councilDecisionOnConditionality .amended2026 .esm .bankRecapitalisation
#guard !councilDecisionOnConditionality .amended2026 .efsf .precautionary
#guard councilDecisionOnConditionality .original .efsf .precautionary

-- Articles of Regulation 473/2013 applying during a programme.
#guard ((List.range 19).filter (reg473Applies .original true)) == [1, 2, 3, 4, 5, 13, 14, 15, 16, 17, 18]
#guard ((List.range 19).filter (reg473Applies .amended2026 true)) == [1, 2, 3, 4, 5, 13, 15, 16, 18]
#guard ((List.range 19).filter (reg473Applies .amended2026 false)) ==
  [1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18]
#guard !mipApplies true
#guard semesterExempt .original true
#guard !semesterExempt .amended2026 true

/-! ## Regulation 472/2013: post-programme surveillance (stylised amounts, EUR million) -/

/-- A stylised programme: bilateral, EFSM and EFSF loans plus an IMF loan. -/
def programme (repaidEfsm repaidImf : Nat) : List Loan :=
  [⟨.memberState, 4800, 4800⟩, ⟨.efsm, 22500, repaidEfsm⟩, ⟨.efsf, 18400, 0⟩,
   ⟨.imf, 22500, repaidImf⟩]

#guard ppsReceived (programme 0 0) == 45700
#guard underPPS (programme 0 22500)
-- Repaying the IMF in full does not end post-programme surveillance.
#guard underPPS (programme 5000 22500)
-- 75 % of 45 700 is 34 275: bilateral 4 800 + EFSM 22 500 + 6 975 of EFSF repaid.
#guard underPPSAmounts 45700 34274
#guard !underPPSAmounts 45700 34275
#guard !underPPS [⟨.memberState, 4800, 4800⟩, ⟨.efsm, 22500, 22500⟩, ⟨.efsf, 18400, 6975⟩]
-- Overpayment of one loan is capped at its disbursed amount.
#guard ppsRepaid [⟨.esm, 6300, 9000⟩] == 6300

-- Reverse qualified majority: 10 days from Tuesday 15 December 2026 end on Friday 25 December,
-- a holiday, then the weekend: the period ends on Monday 28 December.
def xmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩]
#guard periodEndDate xmas2026 ⟨2026, 12, 15⟩ (.days 10) == ⟨2026, 12, 28⟩
#guard !deemedAdopted xmas2026 ⟨2026, 12, 15⟩ (some ⟨2026, 12, 28⟩)
#guard deemedAdopted xmas2026 ⟨2026, 12, 15⟩ (some ⟨2026, 12, 29⟩)
#guard deemedAdopted xmas2026 ⟨2026, 12, 15⟩ none

-- Specific assessment five years after the start; five-year suspension.
#guard specificAssessmentFrom ⟨2018, 8, 21⟩ == ⟨2023, 8, 21⟩
#guard suspensionEnd ⟨2027, 3, 1⟩ == ⟨2032, 3, 1⟩
#guard newAssessmentRequired ⟨false, false⟩ ⟨false, true⟩ false false
#guard newAssessmentRequired ⟨false, false⟩ ⟨false, false⟩ true false
#guard !newAssessmentRequired ⟨true, false⟩ ⟨true, false⟩ false false
#guard ppsAssessmentDue .original true
#guard !ppsAssessmentDue .amended2026 true

/-! ## Regulation 472/2013: voting (approximate populations in thousands, illustrative) -/

/-- The 21 euro area members in 2026 (Bulgaria joined on 1 January 2026); `no` votes against. -/
def euroArea (no : List String) : List Voter :=
  [("DE", 83500), ("FR", 68600), ("IT", 58900), ("ES", 49100), ("NL", 18000), ("BE", 11900),
   ("PT", 10700), ("GR", 10400), ("AT", 9200), ("BG", 6400), ("FI", 5600), ("SK", 5400),
   ("IE", 5400), ("HR", 3900), ("LT", 2900), ("SI", 2100), ("LV", 1900), ("EE", 1400),
   ("CY", 1000), ("LU", 680), ("MT", 570)].map fun (s, p) => ⟨s, p, !no.contains s⟩

-- A measure concerning Greece: 20 voters.
#guard (eligibleVoters (euroArea []) "GR").length == 20
#guard qualifiedMajority (eligibleVoters (euroArea []) "GR")
-- Two members exceed 35 % of the population of the 20 voters.
#guard minMembersOver35 (eligibleVoters (euroArea []) "GR") == 2
-- Germany and France alone cannot block: the qualified majority is deemed attained.
#guard qualifiedMajority (eligibleVoters (euroArea ["DE", "FR"]) "GR")
-- Germany, France and Italy block.
#guard !qualifiedMajority (eligibleVoters (euroArea ["DE", "FR", "IT"]) "GR")
-- Ten small members against: under 55 % of members in favour.
#guard !qualifiedMajority (eligibleVoters
  (euroArea ["LU", "MT", "CY", "EE", "LV", "SI", "LT", "HR", "IE", "SK"]) "GR")

/-! ## Regulation 473/2013: timeline and draft budgetary plans -/

#guard mediumTermPlanDeadline .original 2026 == some ⟨2026, 4, 30⟩
#guard mediumTermPlanDeadline .amended2026 2027 == none
#guard draftBudgetDeadline 2026 == ⟨2026, 10, 15⟩

/-- A timely cycle. -/
def onTime : BudgetCycle := ⟨2026, ⟨2026, 10, 1⟩, ⟨2026, 10, 15⟩, some ⟨2026, 12, 30⟩, true⟩

#guard timelineBreaches onTime == []
#guard timelineBreaches { onTime with dbpSubmitted := ⟨2026, 10, 16⟩ } == [.lateDraftBudgetaryPlan]
#guard timelineBreaches { onTime with adopted := none, reversionaryProcedure := false } ==
  [.budgetNotAdoptedInTime, .noReversionaryProcedure]
#guard timelineBreaches { onTime with adopted := some ⟨2027, 1, 2⟩ } == [.budgetNotAdoptedInTime]

#guard (dbpItems .original).length == 8
#guard (dbpItems .amended2026).length == 10
#guard missingItems .amended2026 (dbpItems .original) ==
  [.netExpenditureGrowth, .unionProgrammes, .revenueExpenditureProjections]
#guard missingItems .original (dbpItems .amended2026) == [.targetedExpenditureRevenue]
-- GDP EUR 2 000 000 million: measures under EUR 2 000 million may be described in less detail.
#guard lessDetailAllowed 1999 2000000
#guard !lessDetailAllowed 2000 2000000
#guard dbpYearsCovered .amended2026 == 2

-- Opinion deadlines for a plan submitted on Thursday 15 October 2026.
#guard opinionDeadline 2026 == ⟨2026, 11, 30⟩
#guard Date.ofDays (consultationEnd [] ⟨2026, 10, 15⟩) == ⟨2026, 10, 22⟩
#guard Date.ofDays (seriousOpinionEnd [] ⟨2026, 10, 15⟩) == ⟨2026, 10, 29⟩

-- Italy 2018: plan submitted on 16 October 2018, Commission opinion requesting a revised plan on
-- 23 October, revised plan on 13 November, new opinion on 21 November. All within the deadlines.
#guard (⟨2018, 10, 23⟩ : Date).toDays ≤ seriousOpinionEnd [] ⟨2018, 10, 16⟩
#guard Date.ofDays (revisedPlanEnd [] ⟨2018, 10, 23⟩) == ⟨2018, 11, 13⟩
#guard (⟨2018, 11, 21⟩ : Date).toDays ≤ newOpinionEnd [] ⟨2018, 11, 13⟩
#guard Date.ofDays (newOpinionEnd [] ⟨2018, 11, 13⟩) == ⟨2018, 12, 4⟩

#guard SeriousNonCompliance.valid .original .sgpObligations
#guard SeriousNonCompliance.valid .amended2026 .correctiveNetExpenditurePath
#guard !SeriousNonCompliance.valid .amended2026 .sgpObligations
#guard debtIssuanceRecipients .amended2026 == ["Commission"]

/-! ## Regulation 473/2013: excessive deficit procedure (stylised dates) -/

-- First report on effective action on 30 April 2025, abrogation on 15 January 2027.
#guard reportsBefore ⟨2025, 4, 30⟩ ⟨2027, 1, 15⟩ .recommendation 10 ==
  [⟨2025, 10, 30⟩, ⟨2026, 4, 30⟩, ⟨2026, 10, 30⟩]
#guard (reportsBefore ⟨2025, 4, 30⟩ ⟨2027, 1, 15⟩ .notice 20).length == 6
#guard followUpReport ⟨2025, 8, 31⟩ .notice 2 == ⟨2026, 2, 28⟩
#guard edpReportingApplies .amended2026 false
#guard !edpReportingApplies .original false
#guard economicPartnershipProgrammeRequired .original true
#guard riskRecommendation .original true

/-! ## Regulation 473/2013: independent bodies, delegation and reports -/

#guard IndependentBody.qualifies ⟨true, true, true, true, true, true⟩
#guard !IndependentBody.qualifies ⟨true, true, true, false, true, true⟩
-- Fifth three-year delegation period: 30 May 2025 to 30 May 2028.
#guard delegationPeriodEnd 4 == ⟨2025, 5, 30⟩
#guard delegationPeriodEnd 5 == ⟨2028, 5, 30⟩
#guard reg473Report .original 2 == ⟨2024, 12, 14⟩
#guard reg473Report .amended2026 0 == ⟨2030, 12, 31⟩
#guard reg472Report 3 == ⟨2029, 1, 1⟩

/-! ## Regulation 3603/93: monetary financing -/

/-- A State holding 51 % of the capital of an undertaking. -/
def stateOwned : StateHolding := ⟨51, 100, 51, 100, 3, 9, false⟩

#guard stateOwned.publicUndertaking
#guard !StateHolding.publicUndertaking ⟨49, 100, 49, 100, 4, 9, false⟩
#guard StateHolding.publicUndertaking ⟨10, 100, 10, 100, 5, 9, false⟩
#guard StateHolding.publicUndertaking ⟨0, 100, 0, 100, 0, 9, true⟩

#guard monetaryFinancing .centralGovernment .overdraft
#guard monetaryFinancing (.undertaking stateOwned) .otherCredit
#guard !monetaryFinancing .privateEntity .otherCredit
#guard !monetaryFinancing .centralGovernment (.thirdPartyObligation true)
#guard monetaryFinancing .centralGovernment (.thirdPartyObligation false)
#guard !monetaryFinancing .centralGovernment (.intraday true false)
#guard !monetaryFinancing .centralGovernment (.chequeCollection true true)
#guard monetaryFinancing .centralGovernment (.chequeCollection true false)
-- Coins: 9 % allowed, 10 % not (EUR million).
#guard !monetaryFinancing .centralGovernment (.coinHolding 9 100)
#guard monetaryFinancing .centralGovernment (.coinHolding 10 100)
-- A non-euro central bank buying another Member State's bonds at issue for its reserves.
#guard !monetaryFinancing .centralGovernment (.primaryPurchase true false true false)
-- The ECB buying a non-euro Member State's bonds at issue for its reserves.
#guard !monetaryFinancing .centralGovernment (.primaryPurchase true true false false)
-- A non-euro central bank buying its own government's bonds at issue.
#guard monetaryFinancing .centralGovernment (.primaryPurchase true false false true)
-- Secondary market: with all safeguards (PSPP as in Weiss), allowed; without blackout, not.
#guard !monetaryFinancing .centralGovernment (.secondaryPurchase ⟨true, true, true, true⟩)
#guard monetaryFinancing .centralGovernment (.secondaryPurchase ⟨true, false, true, true⟩)
#guard !monetaryFinancing (.undertaking stateOwned) (.reserveSupplyToPublicCreditInstitution true)

/-! ## Regulation 3604/93: privileged access -/

/-- A law obliging banks to hold 10 % of their assets in government bonds. -/
def bondQuota : Measure :=
  ⟨true, true, false, .centralGovernment, .creditInstitution, none, true, false⟩

#guard bondQuota.prohibited
-- The same as a prudential liquidity requirement consistent with Union law.
#guard !({ bondQuota with promotesSoundness := true } : Measure).prohibited
-- A bond purchase freely agreed by contract.
#guard !({ bondQuota with bindingPublicAct := false } : Measure).prohibited
-- A tax advantage reserved to insurers holding regional bonds.
def insurerTaxBreak : Measure :=
  { bondQuota with
    obligesToHold := false
    advantageToHold := true
    issuer := .regionalOrLocalAuthority
    target := .insurance }

#guard insurerTaxBreak.prohibited
-- Social housing funding on identical terms; centralisation not part of a 1994 network.
#guard !({ bondQuota with exception := some (.socialHousing true) } : Measure).prohibited
#guard ({ bondQuota with exception := some (.centralisation false true) } : Measure).prohibited
-- Post office financial services acting as government agent are not financial institutions.
#guard !({ bondQuota with target := .postOffice false true } : Measure).prohibited
#guard ({ bondQuota with target := .postOffice false false } : Measure).prohibited
-- Minimum reserves held with the central bank.
#guard !({ bondQuota with issuer := .centralBank } : Measure).prohibited

end EuLaw.Economy.EuroSurveillance.Tests
