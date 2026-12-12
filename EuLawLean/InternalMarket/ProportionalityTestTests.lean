import EuLawLean.InternalMarket.ProportionalityTest

/-!
# Directive (EU) 2018/958 (proportionality test): tests

Realistic cases run through `EuLaw.InternalMarket.ProportionalityTest`: the facts of
Commission v Greece (C-518/24), draft rules on estate agents, pharmacies, tour guides and
architects, the temporary-services requirements of Art. 7(4) and the dates of Arts. 12 to 14.
-/

namespace EuLaw.InternalMarket.ProportionalityTestTests

open EuLaw.Time EuLaw.InternalMarket.ProportionalityTest

/-! ## Scope (Arts. 2 and 4(1), C-518/24) -/

-- C-518/24, point 1: a parliamentary amendment restricting access is covered.
def greekAmendment : Provision := { author := .parliamentaryAmendment }
#guard greekAmendment.assessmentRequired
-- C-518/24, point 1: a rule adopted by a professional body is covered.
def chamberRule : Provision := { author := .professionalBody, form := .administrative }
#guard chamberRule.assessmentRequired
-- Art. 2(1): a rule restricting nothing is outside.
#guard !({ restricts := [] } : Provision).assessmentRequired
-- Art. 2(1): a profession outside Directive 2005/36/EC is outside.
#guard !({ under2005_36 := false } : Provision).assessmentRequired
-- Art. 2(2): minimum training of doctors fixed by Union law leaving no choice.
#guard !({ fixedByUnionAct := true } : Provision).assessmentRequired
-- Art. 4(1): an existing rule left unchanged needs no ex ante assessment.
#guard !({ change := .unchanged } : Provision).assessmentRequired
-- Art. 4(1): an amendment of an existing rule is covered.
#guard ({ change := .amendment, restricts := [.useOfTitle] } : Provision).assessmentRequired

/-! ## Definitions (Art. 3) -/

-- Art. 3(a): "architect" reserved to holders of the diploma, misuse punished.
#guard (TitleRule.mk true true).isProtectedTitle
-- Art. 3(a): no sanction for misuse, so not a protected title.
#guard !(TitleRule.mk true false).isProtectedTitle
-- Art. 3(b): an activity shared between lawyers and notaries is still reserved.
def sharedActivity : ActivityRule :=
  { reservedToQualifiedMembers := true, sharedWithOtherProfessions := true }
#guard sharedActivity.isReserved

/-! ## Assessment and monitoring (Art. 4) -/

#guard ({} : Assessment).compliant
-- Art. 4(1): an assessment made after adoption.
#guard !({ beforeAdoption := false } : Assessment).compliant
-- Art. 4(4): figures were available but not used.
#guard !({ quantitativePossible := true } : Assessment).compliant
#guard ({ quantitativePossible := true, quantitative := true } : Assessment).compliant
-- Art. 4(5): an assessment by the chamber that benefits from the restriction, not independent.
#guard !({ independent := false } : Assessment).compliant
-- Art. 4(6), C-518/24, point 2: the Greek single evaluation after three years.
#guard !monitoringCompliant (.oneOff 3) true
#guard !monitoringCompliant .none true
#guard monitoringCompliant .overTime true
#guard !monitoringCompliant .overTime false

/-! ## Non-discrimination and justification (Arts. 5 and 6) -/

#guard ({} : Discrimination).none
-- Art. 5: a residence requirement for registered tax advisers.
#guard !({ directResidence := true } : Discrimination).none
-- Art. 6(2): public health justifies.
#guard justified [.publicHealth]
-- Art. 6(2): the proper administration of justice justifies (no constructor of its own in
-- `ServicesDirective.Reason`).
#guard justified [.administrationOfJustice]
-- Art. 6(3): protecting the income of established operators does not.
#guard !justified [.purelyEconomic]
#guard !justified [.purelyAdministrative, .purelyEconomic]
#guard !justified []
-- Art. 6(2) and Directive 2006/123/EC: the bridge from the Services Directive.
#guard (Objective.ofServices .economic).justifies == false
#guard (Objective.ofServices .publicSafety).justifies

/-! ## Proportionality (Art. 7) -/

-- Art. 7(2)(e): estate agents, a reserved activity justified only by consumer protection, with
-- risks limited to the client relationship.
def estateAgents : Provision := { introduces := [.reservedActivities] }
#guard reservationAlternativesRequired [.consumerProtection] false estateAgents.introduces
#guard !reservationAlternativesRequired [.consumerProtection] true estateAgents.introduces
def mixedObjectives : List Objective := [.consumerProtection, .publicHealth]
#guard !reservationAlternativesRequired mixedObjectives false estateAgents.introduces
#guard !reservationAlternativesRequired [.consumerProtection] false [.protectedTitle]

def estateAgentsMeasure : Measure :=
  { provision := estateAgents, objectives := [.consumerProtection],
    proportionality := { thirdPartyRisk := false } }
#guard verdict estateAgentsMeasure == .incompleteAssessment

def estateAgentsAssessed : Measure :=
  { estateAgentsMeasure with
    proportionality := { thirdPartyRisk := false, reservationAlternativesAssessed := true } }
#guard verdict estateAgentsAssessed == .compliant

-- Art. 7(1) and 7(2)(e): a registration scheme with an information duty (score 2) attains the
-- objective with fewer restrictions than the reservation (score 5).
def estateAgentsDefeated : Measure :=
  { estateAgentsAssessed with substance := { alternatives := [⟨2, true⟩] } }
#guard verdict estateAgentsDefeated == .disproportionate
-- An alternative that does not attain the objective does not defeat the provision.
#guard ({ alternatives := [⟨2, false⟩] } : Substance).necessary

-- Art. 7(2)(b): tour guides, a protected title where general consumer law already suffices.
def tourGuides : Measure :=
  { provision := { introduces := [.protectedTitle] }, objectives := [.culturalPolicy],
    substance := { existingRulesSufficient := true } }
#guard verdict tourGuides == .disproportionate

-- Art. 7(2)(c): an inconsistent rule (only some comparable activities are regulated).
#guard !({ consistent := false } : Substance).proportionate

-- Art. 7(3) and 7(5): pharmacies, a territorial restriction combined with existing registration
-- and ownership rules, assessed in combination; healthcare with patient safety implications.
def pharmacyProportionality : ProportionalityAssessment :=
  { existing := [.membershipRegistrationAuthorisation, .legalFormShareholding],
    combinedAssessed := [.membershipRegistrationAuthorisation, .legalFormShareholding],
    healthcarePatientSafety := true, healthProtectionWeighed := true }
def pharmacies : Measure :=
  { provision := { introduces := [.territorialRestriction] }, objectives := [.publicHealth],
    proportionality := pharmacyProportionality }
#guard verdict pharmacies == .compliant
-- Art. 7(3): the ownership rule was not assessed in combination.
def pharmaciesPartial : Measure :=
  { pharmacies with
    proportionality := { pharmacyProportionality with
      combinedAssessed := [.membershipRegistrationAuthorisation] } }
#guard verdict pharmaciesPartial == .incompleteAssessment
-- Art. 7(5): health protection not taken into account.
def pharmaciesNoHealth : Measure :=
  { pharmacies with
    proportionality := { pharmacyProportionality with healthProtectionWeighed := false } }
#guard verdict pharmaciesNoHealth == .incompleteAssessment
-- Art. 7(2): the impact on free movement was not considered.
def pharmaciesNoFreeMovement : Measure :=
  { pharmacies with
    proportionality := { pharmacyProportionality with
      considered := [.risks, .existingRulesInsufficient, .suitability, .lessRestrictiveMeans,
        .combinedEffect] } }
#guard verdict pharmaciesNoFreeMovement == .incompleteAssessment
-- Art. 7(2), second subparagraph: the alternative routes element was relevant but ignored.
def pharmaciesNoRoutes : Measure :=
  { pharmacies with
    proportionality := { pharmacyProportionality with relevantElements := [.alternativeRoutes] } }
#guard verdict pharmaciesNoRoutes == .incompleteAssessment

-- Art. 7(4): an advance declaration and a fee for architects providing services temporarily.
def architectsTemp : ProportionalityAssessment :=
  { tempRequirements := [.advanceDeclaration, .fee], tempChecked := [.advanceDeclaration] }
#guard !architectsTemp.complete [.consumerProtection] [.otherRegulation]
def architectsTempChecked : ProportionalityAssessment :=
  { architectsTemp with tempChecked := [.advanceDeclaration, .fee] }
#guard architectsTempChecked.complete [.consumerProtection] [.otherRegulation]
-- Art. 7(4), last subparagraph: a measure on employment terms and conditions is outside.
def postedWorkersRule : ProportionalityAssessment :=
  { architectsTemp with employmentTermsMeasure := true }
#guard postedWorkersRule.tempToCheck.isEmpty

/-! ## Verdict (Arts. 4 to 8) -/

#guard verdict {} == .compliant
#guard verdict { provision := { author := .parliamentaryInitiative } } == .compliant
#guard verdict { provision := { under2005_36 := false } } == .notCovered
#guard verdict { assessment := { objective := false } } == .defectiveAssessment
#guard verdict { discrimination := { indirectNationality := true } } == .discriminatory
#guard verdict { objectives := [.purelyEconomic] } == .notJustified
-- Art. 8(1): no information to non-members of the profession.
#guard verdict { consultation := { reachesNonMembers := false } } == .stakeholdersNotInvolved
-- Art. 8(2): a public consultation was appropriate but not held.
def noPublicConsultation : Measure := { consultation := { publicConsultationAppropriate := true } }
#guard verdict noPublicConsultation == .stakeholdersNotInvolved

/-! ## Transparency (Art. 11) -/

#guard (Transparency.mk true true).compliant
#guard !(Transparency.mk true false).compliant
#guard (Transparency.mk false true).publiclyAvailable

/-! ## Dates (Arts. 12 to 14) -/

#guard entryIntoForce == ⟨2018, 7, 29⟩
#guard transposedInTime ⟨2020, 7, 30⟩
#guard !transposedInTime ⟨2020, 7, 31⟩
#guard reviewReport 0 == ⟨2024, 1, 18⟩
#guard reviewReport 1 == ⟨2029, 1, 18⟩
#guard reviewReport 2 == ⟨2034, 1, 18⟩

end EuLaw.InternalMarket.ProportionalityTestTests
