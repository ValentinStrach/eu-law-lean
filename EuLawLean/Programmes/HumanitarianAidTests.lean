import EuLawLean.Programmes.HumanitarianAid

/-!
# Humanitarian aid: tests

Worked cases for `HumanitarianAid.lean` (Council Regulation (EC) No 1257/96, consolidated
version 01996R1257-20190726). Amounts are in euro cents; the operations, organisations and
dates are illustrative.
-/

namespace EuLaw.Programmes.HumanitarianAid.Tests

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.Comitology
open EuLaw.Programmes.HumanitarianAid

/-! ## Dates (Arts. 20 and 21) -/

#guard entryIntoForce == ⟨1996, 7, 5⟩
#guard overallAssessmentDue == ⟨1999, 7, 5⟩

/-! ## Scope (Art. 1) -/

-- Relief after an earthquake in a third country.
def earthquakeRelief : Operation :=
  { inThirdCountry := true, nonDiscriminatory := true, kind := .relief,
    situation := some .naturalDisaster }

-- Disaster preparedness with no current disaster (Art. 1 second paragraph).
def preparednessScheme : Operation :=
  { inThirdCountry := true, nonDiscriminatory := true, kind := .preparedness, situation := none }

-- Assistance with no disaster, crisis or comparable situation.
def ordinaryDevelopment : Operation :=
  { inThirdCountry := true, nonDiscriminatory := true, kind := .assistance, situation := none }

#guard withinScope earthquakeRelief
#guard withinScope preparednessScheme
#guard !withinScope ordinaryDevelopment
#guard !withinScope { earthquakeRelief with inThirdCountry := false }
#guard !withinScope { earthquakeRelief with nonDiscriminatory := false }

/-! ## Objectives and costs (Arts. 2 to 5) -/

#guard objectives.length == 7
#guard Objective.point .civilProtection == "g"
#guard objectiveAdmissible .transportAndAccess false
#guard !objectiveAdmissible .transportAndAccess true
#guard objectiveAdmissible .saveLife true
#guard eligibleCost .mineClearance && Cost.article .mineClearance == 4
#guard eligibleCost .logistics && Cost.article .logistics == 3
#guard !eligibleCost .unrelated
#guard formAllowed .grant
#guard !formAllowed .loan
#guard chargeableTaxes 1500000 == 0

/-! ## Initiative and partners (Arts. 6 to 9) -/

#guard initiativeAdmissible .commission
#guard initiativeAdmissible .internationalRequest
#guard initiativeAdmissible (.ngoRequest .recipientThirdCountry)
#guard !initiativeAdmissible (.ngoRequest .elsewhere)

-- An NGO registered in a Member State with headquarters there.
#guard ngoEligible sampleNGO
-- The same NGO with headquarters in a third donor country: only in an exceptional case.
def donorHqNGO : NGO := { sampleNGO with headquarters := .thirdDonorCountry }
#guard !ngoEligible donorHqNGO
#guard ngoEligible { donorHqNGO with exceptional := true }
-- Headquarters in a recipient third country.
#guard ngoEligible { sampleNGO with headquarters := .recipientThirdCountry }
-- A commercial logistics firm.
#guard !ngoEligible { sampleNGO with nonProfit := false }
-- Headquarters that is not the effective decision-making centre.
#guard !ngoEligible { sampleNGO with effectiveCentre := false }

def sevenFactors : List SuitabilityFactor :=
  [.management, .technicalCapacity, .experience, .previousResults, .coordination,
    .localCooperation, .impartiality]
#guard assessmentComplete false sevenFactors
#guard !assessmentComplete true sevenFactors
#guard assessmentComplete true (sevenFactors ++ [.countryExperience])

#guard implementerEligible false .international
#guard !implementerEligible false .specialisedAgency
#guard implementerEligible true .specialisedAgency
#guard implementerEligible false (.ngo sampleNGO)

/-! ## Arts. 10 to 12 -/

#guard coordinationMet { informationExchange := true, consistentWithUN := true }
#guard !coordinationMet { informationExchange := true, consistentWithUN := false }
#guard !mayImplement false
def fullContract : FinancingContract :=
  { commissionOnTheSpot := true, auditorsOnTheSpot := true, headquartersChecks := true }
#guard contractCompliant fullContract
#guard !contractCompliant { fullContract with auditorsOnTheSpot := false }

/-! ## Decision procedures (Arts. 13 and 15) -/

-- Earthquake emergency, EUR 3,5 million for six months through an NGO.
def quake : Decision :=
  { amount := 350000000, suddenDisaster := true, months := 6, implementer := .ngo sampleNGO }
#guard procedure quake == .emergencyWithInformation
-- EUR 1,5 million: the Commission decides alone.
#guard procedure { quake with amount := 150000000 } == .commissionAlone
-- Exactly EUR 2 million: not "in excess of" ECU 2 million.
#guard procedure { quake with amount := 200000000 } == .commissionAlone
#guard procedure { quake with amount := 200000001 } == .emergencyWithInformation
-- Exactly EUR 10 million is within the ceiling; one cent more is not (management procedure).
#guard procedure { quake with amount := 1000000000 } == .emergencyWithInformation
#guard procedure { quake with amount := 1000000001 } == .management
-- Seven months of funding: no emergency action.
#guard procedure { quake with months := 7 } == .management
-- Through a Member State's specialised agency: regulatory procedure (Art. 15(2)).
#guard procedure { quake with implementer := .specialisedAgency } == .regulatory
-- Under the alternative reading, Art. 13 prevails for the agency case.
def quakeAgency : Decision := { quake with implementer := .specialisedAgency }
#guard procedureUnder { emergencyFirst := true } quakeAgency == .emergencyWithInformation

-- Protection of humanitarian convoys (Art. 2(c)), EUR 500 000, not an emergency.
def convoys : Decision :=
  { amount := 50000000, suddenDisaster := false, months := 12, protectionOp := true }
#guard procedure convoys == .regulatory

-- Global plan for a protracted crisis, EUR 80 million.
def globalPlan2026 : Decision :=
  { amount := 8000000000, suddenDisaster := false, months := 12, globalPlan := true }
#guard procedure globalPlan2026 == .management

-- Ordinary project of EUR 2,5 million: management procedure (Art. 15(3) second indent).
#guard procedure { amount := 250000000, suddenDisaster := false, months := 12 } == .management
#guard procedure { amount := 180000000, suddenDisaster := false, months := 12 } == .commissionAlone

-- Continuation of the earthquake operation, EUR 1 million.
def quakeFollowUp : Decision := { quake with amount := 100000000, continuation := true }
#guard procedure quakeFollowUp == .management
#guard procedureUnder { continuationThreshold := true } quakeFollowUp == .commissionAlone
def quakeFollowUpLarge : Decision := { quakeFollowUp with amount := 300000000 }
#guard procedureUnder { continuationThreshold := true } quakeFollowUpLarge == .management

/-! ## Committee votes (Art. 17 with Regulation 182/2011) -/

def allAbstain : Ballot := ballot2026 (fun _ => .abstain)
def allInFavour : Ballot := ballot2026 (fun _ => .inFavour)
def allAgainst : Ballot := ballot2026 (fun _ => .against)

#guard committeeOutcome .management allAbstain == some .mayAdopt
#guard committeeOutcome .regulatory allAbstain == some .cannotAdopt
#guard committeeOutcome .management allInFavour == some .mustAdopt
#guard committeeOutcome .regulatory allInFavour == some .mustAdopt
#guard committeeOutcome .management allAgainst == some .cannotAdopt
#guard committeeOutcome .emergencyWithInformation allAgainst == none
#guard committeeOutcome (procedure quake) allAgainst == none

/-! ## Information deadlines (Arts. 13 and 19) -/

-- Decision at 14:30 on day 0: the 48 hours run from 15:00 and end at 15:00 on day 2.
#guard informDeadline (14 * 60 + 30) == (2 * 24 + 15) * 60

-- Decision on Monday 6 February 2023: notify by Monday 6 March 2023.
#guard notificationDeadline [] ⟨2023, 2, 6⟩ == (⟨2023, 3, 6⟩ : Date).toDays
-- Decision on Saturday 4 February 2023: the month ends on Saturday 4 March, extended to
-- Monday 6 March (Art. 3(4) of Regulation 1182/71).
#guard notificationDeadline [] ⟨2023, 2, 4⟩ == (⟨2023, 3, 6⟩ : Date).toDays

def fullNotice : Notification :=
  { amount := true, nature := true, recipients := true, partners := true }
#guard notificationComplete fullNotice
#guard !notificationComplete { fullNotice with recipients := false }

/-! ## Committee information, assessment and reporting (Arts. 16, 18 and 19) -/

#guard annualItems.contains .annualGuidelines
#guard !jointAssessmentPossible false true
#guard jointAssessmentPossible true true
#guard reportsAvailable true
def fullReport : AnnualReport :=
  { operationsSummary := true, agencies := true, outsideAssessments := true }
#guard annualReportComplete fullReport
#guard !annualReportComplete { fullReport with outsideAssessments := false }

end EuLaw.Programmes.HumanitarianAid.Tests
