import EuLawLean.Environment.StrategicAssessment

/-!
# Tests for Directive 2001/42/EC (SEA)

Realistic cases for scope (Art. 3), screening (Art. 3(5) to (7)), the procedure (Arts. 4 to 10)
and the dates (Arts. 12 to 14).
-/

namespace EuLaw.Environment.StrategicAssessment.Tests

open EuLaw.Time
open EuLaw.Environment
open EuLaw.Environment.StrategicAssessment

-- Art. 3(2)(a): a regional transport plan framing a motorway (Annex I) is assessed.
def regionalTransportPlan : Plan :=
  { sector := .transport, framedProjects := [.annexI, .noModelledHeading] }

#guard scopeRoute regionalTransportPlan == .mandatory
#guard outcome regionalTransportPlan none == .assess

-- Art. 3(3): a local zoning plan for a small area framing an urban project (Annex II).
def localZoningPlan : Plan :=
  { sector := .townAndCountryPlanning, framedProjects := [.annexII], smallAreaLocal := true }

#guard scopeRoute localZoningPlan == .screening
#guard outcome localZoningPlan none == .determinationPending

-- Art. 3(3): a minor modification of a waste management plan.
def wasteModification : Plan :=
  { sector := .wasteManagement, framedProjects := [.annexII], minorModification := true }

#guard scopeRoute wasteModification == .screening

-- Art. 3(4): a plan outside the listed sectors framing Annex I projects goes to screening.
def defenceIndustryStrategy : Plan := { sector := .other, framedProjects := [.annexI] }

#guard scopeRoute defenceIndustryStrategy == .screening

-- Art. 3(4): a listed-sector plan framing only projects outside the EIA Annexes.
def tourismSignage : Plan := { sector := .tourism, framesOtherProjects := true }

#guard scopeRoute tourismSignage == .screening

-- Outside Art. 3(2) to (4): an energy plan framing no consent at all.
def energySavingCampaign : Plan := { sector := .energy }

#guard scopeRoute energySavingCampaign == .outOfScope
#guard outcome energySavingCampaign none == .notCovered

-- Art. 2(a): a voluntary plan not required by any provision is not a plan within the Directive.
def voluntaryPlan : Plan := { sector := .transport, framedProjects := [.annexI], required := false }

#guard scopeRoute voluntaryPlan == .notAPlan

-- Art. 3(8): defence-only and budget plans are excluded.
def militaryTrainingAreas : Plan :=
  { sector := .landUse, framedProjects := [.annexI], soleDefenceOrEmergency := true }
def investmentBudget : Plan :=
  { sector := .transport, framedProjects := [.annexI], financialOrBudget := true }

#guard outcome militaryTrainingAreas none == .excluded
#guard outcome investmentBudget none == .excluded

-- Art. 3(9): rural development programme 2000-2007 under Reg 1257/1999 is excluded; a later one is not.
def ruralProgramme2000 : Plan :=
  { sector := .agriculture, framedProjects := [.annexII], cofinancing := .ruralDevelopment2000to2007 }
def ruralProgramme2021 : Plan :=
  { sector := .agriculture, framedProjects := [.annexII], cofinancing := .laterPeriod }

#guard scopeRoute ruralProgramme2000 == .excluded
#guard scopeRoute ruralProgramme2021 == .mandatory

-- Art. 3(2)(b): a recreation plan (other sector) likely to affect an SAC significantly.
def sac : Natura2000.Site :=
  { name := "Estuary SAC", status := .sac, hostsPriority := false, objectivesAdopted := true }
def recreationFacts : Natura2000.Project :=
  { name := "Recreation plan", managementOfSite := false, significantEffectExcluded := false,
    exclusionReliesOnMitigation := false, scientificDoubtRemains := true,
    integrityReliesOnCompensation := false }
def recreationPlan : Plan := { sector := .other, sites := [(sac, recreationFacts)] }

#guard recreationPlan.habitatsAssessment
#guard scopeRoute recreationPlan == .mandatory

-- Art. 3(2)(b): only a proposed site (not yet on the Union list): no Habitats trigger.
def pSCI : Natura2000.Site :=
  { name := "Proposed SCI", status := .proposedSCI, hostsPriority := false, objectivesAdopted := false }
def recreationPlanPSCI : Plan := { sector := .other, sites := [(pSCI, recreationFacts)] }

#guard scopeRoute recreationPlanPSCI == .outOfScope

-- Art. 3(5) to (7): a lawful negative case-by-case determination for the zoning plan.
def negativeDetermination : Determination :=
  { method := .caseByCase, relevantCriteria := [.framework, .magnitude, .protectedAreas],
    criteriaConsidered := allCriteria, authoritiesConsulted := true, likelySignificant := false,
    madeAvailable := true, reasonsGiven := true }

#guard negativeDetermination.lawful false
#guard outcome localZoningPlan (some negativeDetermination) == .screenedOut
#guard planLawful localZoningPlan (some negativeDetermination) false none

-- Art. 3(7): the same determination without published reasons is unlawful.
def unreasonedDetermination : Determination := { negativeDetermination with reasonsGiven := false }

#guard !unreasonedDetermination.lawful false
#guard !planLawful localZoningPlan (some unreasonedDetermination) false none

-- Art. 3(6): no consultation of the environmental authorities.
def unconsultedDetermination : Determination :=
  { negativeDetermination with authoritiesConsulted := false }

#guard !unconsultedDetermination.lawful false

-- Art. 3(5): a relevant Annex II criterion (cumulative effects) was ignored.
def partialDetermination : Determination :=
  { negativeDetermination with relevantCriteria := [.cumulative], criteriaConsidered := [.framework] }

#guard !partialDetermination.lawful false

-- Art. 3(5): a type-based exclusion of a plan whose effects are in fact likely significant.
def typeExclusion : Determination := { negativeDetermination with method := .byType }

#guard typeExclusion.lawful false
#guard !typeExclusion.lawful true

-- Art. 3(5): a positive determination leads to an assessment.
def positiveDetermination : Determination :=
  { negativeDetermination with likelySignificant := true, reasonsGiven := false }

#guard outcome localZoningPlan (some positiveDetermination) == .assess

-- Arts. 4 to 10: a compliant procedure for the regional transport plan.
def neighbour : Transboundary :=
  { originConsidersLikely := true, affectedStateRequested := false, copyForwarded := true,
    wishesToConsult := true, consultationsHeld := true, localAuthoritiesAndPublicInformed := true,
    timeframeAgreed := true, informedOfDecision := true }
def fullInfo : DecisionInfo :=
  { authoritiesInformed := true, publicInformed := true, planAvailable := true,
    statementAvailable := true, monitoringAvailable := true }
def goodProcedure : Procedure :=
  { scopingConsulted := true,
    reasonablyRequired := [.outline, .baseline, .mitigation, .monitoring, .nonTechnicalSummary],
    supplied := [.outline, .baseline, .areaCharacteristics, .significantEffects, .mitigation,
      .alternatives, .monitoring, .nonTechnicalSummary],
    alternativesEvaluated := true, availableToAuthorities := true, availableToPublic := true,
    earlyAndEffective := true, opinionPeriodEnd := ⟨2026, 3, 31⟩, adoption := ⟨2026, 9, 15⟩,
    transboundary := [neighbour], takenIntoAccount := true, info := fullInfo,
    monitoringArranged := true }

#guard goodProcedure.compliant
#guard planLawful regionalTransportPlan none false (some goodProcedure)
#guard !planLawful regionalTransportPlan none false none

-- Art. 6(2): opinion period ending on the adoption day is too late.
def lateConsultation : Procedure := { goodProcedure with opinionPeriodEnd := ⟨2026, 9, 15⟩ }

#guard !lateConsultation.compliant

-- Art. 5(1): a report without alternatives (Annex I(h)).
def noAlternatives : Procedure :=
  { goodProcedure with supplied := [.outline, .baseline, .significantEffects, .mitigation,
    .monitoring, .nonTechnicalSummary] }

#guard !noAlternatives.compliant

-- Art. 7(1): an affected State requested consultation but no copy was forwarded.
def ignoredRequest : Transboundary :=
  { neighbour with originConsidersLikely := false, affectedStateRequested := true, copyForwarded := false }
def ignoredRequestProcedure : Procedure := { goodProcedure with transboundary := [ignoredRequest] }

#guard !ignoredRequest.compliant
#guard !ignoredRequestProcedure.compliant

-- Art. 7(2): a receiving State that does not wish to consult only needs the copy and Art. 9 info.
def noConsultWish : Transboundary :=
  { originConsidersLikely := true, affectedStateRequested := false, copyForwarded := true,
    wishesToConsult := false, consultationsHeld := false, localAuthoritiesAndPublicInformed := false,
    timeframeAgreed := false, informedOfDecision := true }

#guard noConsultWish.compliant

-- Art. 7(3): consultations without a timeframe agreed at the start.
def noTimeframe : Transboundary := { neighbour with timeframeAgreed := false }

#guard !noTimeframe.compliant

-- Art. 9(1)(b): the summary statement was not made available.
def noStatement : Procedure := { goodProcedure with info := { fullInfo with statementAvailable := false } }

#guard !noStatement.compliant

-- Art. 10(1): no monitoring arranged.
def noMonitoring : Procedure := { goodProcedure with monitoringArranged := false }

#guard !noMonitoring.compliant

-- Art. 11(2): joint procedure only if both obligations arise.
#guard jointProcedureAvailable true true
#guard !jointProcedureAvailable true false

-- Arts. 12 to 14: dates.
#guard entryIntoForce == ⟨2001, 7, 21⟩
#guard lateAdoptionThreshold == ⟨2006, 7, 21⟩
#guard evaluationReportDate 0 == firstReportDeadline
#guard evaluationReportDate 1 == ⟨2013, 7, 21⟩
#guard evaluationReportDate 2 == ⟨2020, 7, 21⟩

-- Art. 13(3), first sentence: first formal preparatory act in 2005.
#guard transition ⟨2005, 2, 1⟩ ⟨2005, 12, 1⟩ == .applies
-- Assumption: an act on 21 July 2004 itself is treated as subsequent.
#guard transition ⟨2004, 7, 21⟩ ⟨2004, 12, 1⟩ == .applies
-- Second sentence: started 2003, adopted September 2006 (more than 24 months after).
#guard transition ⟨2003, 5, 1⟩ ⟨2006, 9, 1⟩ == .appliesUnlessInfeasible
#guard obligationApplies ⟨2003, 5, 1⟩ ⟨2006, 9, 1⟩ none
#guard !obligationApplies ⟨2003, 5, 1⟩ ⟨2006, 9, 1⟩ (some ⟨true, true⟩)
#guard obligationApplies ⟨2003, 5, 1⟩ ⟨2006, 9, 1⟩ (some ⟨true, false⟩)
-- Adopted on 21 July 2006 exactly: not more than 24 months, no obligation.
#guard transition ⟨2003, 5, 1⟩ ⟨2006, 7, 21⟩ == .notApplicable
#guard transition ⟨2003, 5, 1⟩ ⟨2006, 7, 22⟩ == .appliesUnlessInfeasible
#guard !obligationApplies ⟨2003, 5, 1⟩ ⟨2005, 12, 1⟩ none

-- Non-vacuity: the mandatory-route theorem has a witness.
example : scopeRoute regionalTransportPlan = .mandatory :=
  listedSector_mandatory regionalTransportPlan rfl rfl rfl rfl rfl rfl

-- Counterexample: listed sector plus Annex framing does not alone guarantee an assessment (Art. 3(3)).
example : outcome localZoningPlan (some negativeDetermination) ≠ .assess := by decide

end EuLaw.Environment.StrategicAssessment.Tests
