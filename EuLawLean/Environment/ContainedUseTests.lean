import EuLawLean.Environment.ContainedUse

/-!
# Tests for Directive 2009/41/EC (contained use of GMMs)

Realistic cases for Arts. 2, 3, 4, 5, 6 to 10, 13, 14, 17, 18, 21 and 22, with Annexes I to IV.
-/

namespace EuLaw.Environment.ContainedUse.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Environment.ContainedUse

/-! ## Arts. 2 and 3: GMMs and scope -/

-- Annex I Part A point 1: E. coli K-12 carrying a recombinant plasmid, cultured in a laboratory.
def plasmidStrain : Modification := { techniques := [.recombinantNucleicAcid] }
def labCulture : Activity := { modification := plasmidStrain, operation := .culture }
#guard plasmidStrain.isGMM
#guard labCulture.directiveApplies
#guard labCulture.notificationRegimeApplies

-- Annex I Part B point 2: conjugation alone does not give a GMM (Art. 2(b)(ii)).
def conjugant : Modification := { techniques := [.naturalProcess] }
#guard !conjugant.isGMM
#guard !({ modification := conjugant, operation := .culture } : Activity).directiveApplies

-- Annex II Part A point 1: a UV-mutagenised production strain is excluded (Art. 3(1)(a)),
-- but the general duty of Art. 4(1) still applies.
def uvMutant : Activity := { modification := { techniques := [.mutagenesis] }, operation := .culture }
#guard uvMutant.modification.isGMM
#guard !uvMutant.directiveApplies
#guard uvMutant.art4_1Applies

-- Annex II Part A: mutagenesis followed by a recombinant step is not excluded.
def mutantPlusPlasmid : Modification :=
  { techniques := [.mutagenesis, .recombinantNucleicAcid] }
#guard !mutantPlusPlasmid.annexIIAExcluded

-- Annex II Part A point 4: self-cloning is excluded only if the result is unlikely to cause
-- disease.
#guard ({ techniques := [.selfCloning] } : Modification).annexIIAExcluded
#guard !({ techniques := [.selfCloning], selfCloneUnlikelyToCauseDisease := false } :
  Modification).annexIIAExcluded

-- Art. 3(1)(b): Annex II Part C is empty, so naming a strain excludes nothing.
def namedStrain : Activity := { labCulture with gmmTypes := ["E. coli K-12 derivative"] }
#guard namedStrain.directiveApplies
-- With a hypothetical Part C listing the strain the exclusion would bite.
#guard partCExcluded ["E. coli K-12 derivative"] ["E. coli K-12 derivative"]

-- Art. 3(2): road transport of the strain to another laboratory: no notification regime.
def roadTransport : Activity := { labCulture with operation := .transport }
#guard roadTransport.directiveApplies
#guard !roadTransport.notificationRegimeApplies

-- Art. 3(3): a GMM authorised under Directive 2001/18/EC, stored within the consent conditions.
def authorisedStored : Activity :=
  { labCulture with operation := .storage, placedOnMarket := true }
#guard !authorisedStored.directiveApplies
-- Outside the consent conditions, or for a new modification, the Directive applies.
#guard ({ authorisedStored with withinConsentConditions := false } : Activity).directiveApplies
#guard ({ authorisedStored with operation := .modification } : Activity).directiveApplies

-- Art. 2(c): without specific containment measures the activity is no contained use.
#guard !({ labCulture with specificContainment := false } : Activity).isContainedUse

/-! ## Art. 4 and Annex III: classification -/

-- Art. 4(4): doubt between class 2 and class 3: class 3, unless the authority agrees to class 2.
#guard resolveDoubt .c2 .c3 false == .c3
#guard resolveDoubt .c3 .c2 false == .c3
#guard resolveDoubt .c2 .c3 true == .c2

-- Annex III point 4: a vector conferring antibiotic resistance on a pathogen-related host fails
-- criterion (ii); a class 1 proposal is handled in class 2.
def failsVector : Class1Criteria :=
  { recipientUnlikelyDisease := true, vectorInsertHarmless := false, gmmUnlikelyHarm := true }
def allMet : Class1Criteria :=
  { recipientUnlikelyDisease := true, vectorInsertHarmless := true, gmmUnlikelyHarm := true }
#guard classApplied .c1 failsVector false == .c2
#guard classApplied .c1 failsVector true == .c1
#guard classApplied .c1 allMet false == .c1
#guard classApplied .c3 failsVector false == .c3

-- Art. 4(3): containment levels.
#guard RiskClass.c3.containmentLevel == 3

-- Art. 4(5) and (6): an assessment without a kept record is not compliant.
#guard !({ finalClass := .c2, wasteConsidered := true, recordKept := false } : Assessment).compliant

/-! ## Art. 5 and Annex IV Table I A -/

-- Level 2: restricted access and biohazard sign required, safety cabinet optional.
#guard labRequirement true .restrictedAccess .c2 == .required
#guard labRequirement true .biohazardSign .c2 == .required
#guard labRequirement true .safetyCabinet .c2 == .optional
-- Level 3: airlock and shower optional; negative pressure required unless not airborne.
#guard labRequirement true .airlock .c3 == .optional
#guard labRequirement true .negativePressure .c3 == .required
#guard labRequirement false .negativePressure .c3 == .notRequired
-- Level 4: shower and airlock required; double-ended autoclave in the laboratory.
#guard labRequirement false .shower .c4 == .required
#guard autoclave .c4 == .inLabDoubleEnded
#guard autoclave .c2 == .inBuilding
-- Annex IV point 2: an optional measure applies if the assessment calls for it; a required one
-- may be left out only with the authority's agreement.
#guard mustApply .optional true false
#guard !mustApply .optional false false
#guard mustApply .required false false
#guard !mustApply .required false true

-- Art. 5(2): a new paper showing a higher pathogenicity of the host triggers a review forthwith.
#guard ({ newKnowledge := true } : ReviewTriggers).forthwith
#guard !({} : ReviewTriggers).forthwith

/-! ## Arts. 6 to 10: notification and consent -/

-- Art. 6 and Annex V Part A: a class 1 premises notification needs the summary of the assessment.
def partAItems : List PremisesItem :=
  [.usersAndResponsibles, .trainingAndQualifications, .biologicalCommittees,
    .addressAndDescription, .natureOfWork, .classOfUses]
#guard premisesNotificationComplete false partAItems
#guard !premisesNotificationComplete true partAItems
#guard premisesNotificationComplete true (partAItems ++ [.class1SummaryAndWaste])

-- A new university laboratory (no previous notification for class 2 or higher).
def newLab : Premises := { art6Notified := true }
-- A laboratory already notified and consented for class 2, and one for class 4.
def class2Lab : Premises := { art6Notified := true, priorClass := some .c2 }
def class4Lab : Premises := { art6Notified := true, priorClass := some .c4 }

-- Art. 7: class 1 proceeds without further notification.
def class1Use : Notification := { cls := .c1, premises := newLab, submitted := ⟨2026, 3, 2⟩ }
#guard mayProceed [] class1Use {} ⟨2026, 3, 2⟩
#guard procedure newLab .c1 == .noFurtherNotification

-- Art. 8(3): class 2 in the new laboratory, notified on Monday 2 March 2026: 45 days end on
-- Thursday 16 April 2026; the use may start on 17 April, or earlier with agreement.
def class2New : Notification := { cls := .c2, premises := newLab, submitted := ⟨2026, 3, 2⟩ }
#guard Date.ofDays (class2New.deadline []) == ⟨2026, 4, 16⟩
#guard !mayProceed [] class2New {} ⟨2026, 4, 16⟩
#guard mayProceed [] class2New {} ⟨2026, 4, 17⟩
#guard mayProceed [] class2New { earlyAgreement := true } ⟨2026, 3, 20⟩
#guard !mayProceed [] class2New { objection := true } ⟨2026, 5, 4⟩
-- Notified on Wednesday 1 April 2026: 45 days end on Saturday 16 May, moved to Monday 18 May.
#guard Date.ofDays ({ class2New with submitted := ⟨2026, 4, 1⟩ }.deadline []) == ⟨2026, 5, 18⟩

-- Art. 8(2): class 2 in a laboratory already notified for class 2 proceeds immediately; a
-- formal authorisation, if requested, is decided by 16 April 2026.
def class2Known : Notification := { class2New with premises := class2Lab }
#guard mayProceed [] class2Known {} ⟨2026, 3, 2⟩
#guard !mayProceed [] class2Known {} ⟨2026, 3, 1⟩
#guard Date.ofDays (class2Known.formalAuthorisationDeadline []) == ⟨2026, 4, 16⟩

-- Art. 9(2)(b): class 3 in the new laboratory: decision by 90 days, Sunday 31 May 2026, moved to
-- Monday 1 June; never without consent.
def class3New : Notification := { cls := .c3, premises := newLab, submitted := ⟨2026, 3, 2⟩ }
#guard Date.ofDays (class3New.deadline []) == ⟨2026, 6, 1⟩
#guard !mayProceed [] class3New {} ⟨2026, 12, 1⟩
#guard mayProceed [] class3New { consent := true } ⟨2026, 5, 4⟩

-- Art. 9(2)(a): class 3 in a class 4 laboratory: 45 days, 16 April 2026.
def class3InClass4Lab : Notification := { class3New with premises := class4Lab }
#guard Date.ofDays (class3InClass4Lab.deadline []) == ⟨2026, 4, 16⟩
-- A class 2 laboratory gives no shortcut for class 3.
#guard consentDays class2Lab .c3 == 90

-- Art. 10(4): 20 days awaiting further information: the class 3 decision moves to Wednesday
-- 6 May 2026 (65 days).
#guard Date.ofDays ({ class3InClass4Lab with awaitingInfoDays := 20 }.deadline []) == ⟨2026, 5, 6⟩

-- Art. 10(3)(a): a suspended use may not proceed, even with consent.
#guard !mayProceed [] class3New { consent := true, suspended := true } ⟨2026, 7, 1⟩

-- Art. 6: premises never notified: nothing proceeds.
#guard !mayProceed [] { class1Use with premises := { art6Notified := false } } {} ⟨2026, 6, 1⟩

-- Art. 11(1): a scale-up from 10 to 1 000 litres with significant consequences: renotify.
#guard mustModifyNotification false true

/-! ## Art. 13: emergency plans -/

-- A class 3 virus facility in a city: plan required; a Seveso plan under other law suffices.
def cityFacility : EmergencyFacts := { seriousDangerIfFailure := true }
#guard cityFacility.planRequired
#guard !({ cityFacility with planUnderOtherLaw := true } : EmergencyFacts).planRequired
#guard !emergencyCompliant cityFacility true
  { suppliedToBodies := true, publiclyAvailable := false, toOtherMemberStates := true }
#guard emergencyCompliant { seriousDangerIfFailure := false } false
  { suppliedToBodies := false, publiclyAvailable := false, toOtherMemberStates := false }

/-! ## Arts. 2(d), 14 and 15: accidents -/

-- A fermenter seal failure releasing a class 2 GMM aerosol outside the building.
def sealFailure : Incident :=
  { releaseDuringContainedUse := true, significant := true, unintended := true,
    couldPresentHazard := true }
#guard sealFailure.isAccident
#guard !({ sealFailure with significant := false } : Incident).isAccident
#guard accidentReportComplete [.measuresTaken, .circumstances, .identityAndQuantities,
  .effectsInformation]
#guard !accidentReportComplete [.circumstances]
-- Art. 14(2)(a): near a border the neighbouring State must be alerted.
#guard !({ measuresTaken := true, affectedStatesAlerted := false, commissionInformed := true } :
  StateResponse).complete true
#guard ({ measuresTaken := true, affectedStatesAlerted := false, commissionInformed := true } :
  StateResponse).complete false

/-! ## Art. 17: reports -/

#guard inAnnualReport .c3 && inAnnualReport .c4 && !inAnnualReport .c2
#guard decide (stateReportYear 2027)
#guard !decide (stateReportYear 2026)
#guard decide (commissionSummaryYear 2028)
#guard reportDate 2027 == ⟨2027, 6, 5⟩

/-! ## Art. 18: confidentiality -/

def tradeSecret : ConfidentialityRequest :=
  { affectsProtectedInterest := true, indicatedWithJustification := true,
    decidedAfterConsultation := true }
#guard keptConfidential .other tradeSecret false
#guard keptConfidential .other tradeSecret true
#guard !keptConfidential .locationOfUse tradeSecret false
#guard !keptConfidential .evaluationOfEffects tradeSecret false
-- C-281/11: no automatic non-disclosure without the authority's decision after consultation.
#guard !keptConfidential .other { tradeSecret with decidedAfterConsultation := false } false

/-! ## Arts. 21 and 22 -/

#guard entryIntoForce == ⟨2009, 6, 10⟩
#guard regimeOn ⟨2009, 6, 9⟩ == .dir90_219
#guard regimeOn ⟨2009, 6, 10⟩ == .dir2009_41
#guard transpositionDeadlines.length == 3

end EuLaw.Environment.ContainedUse.Tests
