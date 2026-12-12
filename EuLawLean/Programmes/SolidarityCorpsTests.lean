import EuLawLean.Programmes.SolidarityCorps

/-!
# European Solidarity Corps, Regulation (EU) 2021/888: boundary cases

The records and locations are hypothetical. Third-country codes stand for distinct
jurisdictions with the stated status at the relevant time.
-/

namespace EuLaw.Programmes.SolidarityCorps.Tests

open EuLaw.Time

/-! ## Art. 2(2)-(3), Arts. 13-15. An applicant turns 18 after registering. -/

private def home : Residence := ⟨.member .france, true, .outside⟩
private def moved : Residence := ⟨.third "A", true, .associated⟩
private def outside : Residence := ⟨.third "B", true, .outside⟩
private def record : Registration := ⟨⟨2008, 6, 8⟩, ⟨2025, 6, 8⟩, home, true⟩
private def birthday : Date := ⟨2026, 6, 8⟩

#guard !canRegister .volunteering { record with registeredOn := ⟨2025, 6, 7⟩ }
#guard canRegister .volunteering record
#guard isCandidate .volunteering record record.registeredOn home false
#guard !canStart .volunteering record ⟨2026, 6, 7⟩ home
#guard canStart .volunteering record birthday moved
#guard !isParticipantAtStart .volunteering record birthday moved false
#guard isParticipantAtStart .volunteering record birthday moved true
#guard !isCandidate .volunteering record birthday moved true

-- Registration is a separate event. A later valid age cannot cure a bad record.
#guard !canStart .project { record with portalInterestRecorded := false } birthday home
#guard !canStart .project { record with registeredOn := ⟨2025, 6, 7⟩ } birthday home
#guard !canStart .project { record with registeredOn := ⟨2026, 6, 9⟩ } birthday home
#guard canStart .project { record with registeredOn := birthday } birthday home
#guard !canStart .project record ⟨2026, 6, 31⟩ home
#guard ageOn ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ == 17
#guard ageOn ⟨2008, 2, 29⟩ ⟨2026, 3, 1⟩ == 18

-- Art. 2(2)-(3). Changes of lawful residence in both directions.
#guard !canStart .project { record with residence := outside } birthday home
#guard !canStart .project record birthday outside
#guard !canStart .project record birthday { moved with lawful := false }
#guard !canRegister .project { record with residence := { home with lawful := false } }
#guard canStart .project record birthday { outside with thirdStatus := .otherParticipating }
#guard canStart .project record birthday { home with country := .overseas "O" }
#guard associationConditions (.eeaEfta true) true true
#guard !associationConditions (.neighbourhood true false) true true
#guard !associationConditions (.accessionOrCandidate true true) true false
#guard !associationConditions (.otherAgreement true true false true) true true
#guard !associationConditions (.otherAgreement true true true true) false true

-- Art. 14(2). An opening for entities does not settle residence or access to grants.
#guard mayOpenToNonAssociatedEntities (.activity .volunteering) true true
#guard mayOpenToNonAssociatedEntities (.activity (.networking .humanitarian)) true true
#guard mayOpenToNonAssociatedEntities (.qualityAndSupport .solidarity) true true
#guard !mayOpenToNonAssociatedEntities (.activity .volunteering) true false
#guard !mayOpenToNonAssociatedEntities (.activity .project) true true
#guard !mayOpenToNonAssociatedEntities (.activity .humanitarianVolunteering) true true
#guard !mayApply (.activity .volunteering) (.entity outside.country .outside)

-- Art. 15. Register at 30 or 35, then cross the relevant ceiling before departure.
private def thirty : Registration := { record with birth := ⟨1995, 6, 8⟩ }
private def thirtyFive : Registration := { record with birth := ⟨1990, 6, 8⟩ }

#guard canRegister .project thirty
#guard canStart .project thirty ⟨2026, 6, 7⟩ home
#guard !canStart .project thirty birthday home
#guard !canStart .volunteering thirty birthday home
#guard canStart .humanitarianVolunteering thirty birthday home
#guard !canStart (.networking .humanitarian) thirty birthday home
#guard !canRegister .volunteering thirtyFive
#guard canRegister .humanitarianVolunteering thirtyFive
#guard canStart .humanitarianVolunteering thirtyFive ⟨2026, 6, 7⟩ moved
#guard !canStart .humanitarianVolunteering thirtyFive birthday moved
#guard !canRegister .humanitarianVolunteering { thirtyFive with registeredOn := birthday }
#guard !canStart .humanitarianVolunteering record ⟨2026, 6, 7⟩ home
#guard Activity.strand (.networking .humanitarian) == .humanitarian

/-! ## Art. 2(6)-(7) and Arts. 7-10. One year of service or a community project. -/

private def terms : ActivityTerms := {
  start := birthday
  endExclusive := ⟨2027, 6, 8⟩
  unpaid := true
  replacesJobOrTraineeship := false
  clearEuropeanAddedValue := true
  generalStandardsMet := true
}

private def agreement : Agreement := {
  written := true
  rightsAndObligations := true
  durationAndLocation := true
  tasksDescribed := true
  insuranceTerms := true
  clearanceRelevant := false
  clearanceReferenced := false
}

private def placement : Volunteering := ⟨terms, true, true, true, false, agreement⟩

#guard ordinaryStart record home placement
#guard inCountry home (.member .france)
#guard !inCountry home (.member .belgium)
#guard !inCountry moved (.third "B")
#guard !withinTwelveMonths birthday birthday
#guard withinTwelveMonths ⟨2023, 3, 1⟩ ⟨2024, 3, 1⟩
#guard !withinTwelveMonths birthday ⟨2027, 6, 9⟩
#guard !ordinaryStart record home { placement with terms := { terms with unpaid := false } }
#guard !ordinaryStart record home { placement with equatedWithEmployment := true }
#guard !ordinaryStart record home { placement with learningAndTraining := false }
#guard !Agreement.complete { agreement with written := false }
#guard !Agreement.complete { agreement with insuranceTerms := false }
#guard !Agreement.complete { agreement with clearanceRelevant := true }
#guard Agreement.complete { agreement with clearanceRelevant := true, clearanceReferenced := true }

-- Art. 8. Five different participants, all eligible at the same start date.
private def member (id : Nat) : ProjectMember :=
  ⟨id, { record with birth := ⟨2008 - id, 6, 8⟩ }, home⟩
private def four := [member 1, member 2, member 3, member 4]
private def five := member 5 :: four

#guard !projectStart terms true four
#guard projectStart terms true five
#guard projectStart terms true (member 6 :: five)
#guard !projectStart terms true (member 4 :: four)
#guard !projectStart terms true ({ member 5 with registration := thirty } :: four)
#guard !projectStart terms true ({ member 5 with residenceAtStart := outside } :: four)
#guard !projectStart terms false five
#guard !projectStart { terms with replacesJobOrTraineeship := true } true five
#guard !projectStart { terms with endExclusive := ⟨2027, 6, 9⟩ } true five

-- Art. 9(2) and Art. 10. A 31-year-old volunteer at a third-country aid operation.
private def region : Region := ⟨.third "B", true, false, false⟩
private def mission : HumanitarianMission := {
  region := region
  principlesRespected := true
  localNeedsIdentifiedWithPartners := true
  riskAssessed := true
  highSafetyAndSecurity := true
  transitionWhereRelevant := true
  localStaffAndVolunteersInvolved := true
  womenConsideredAndEngagementSoughtWhereRelevant := true
  preparednessOrResponse := true
  specificTrainingWithExperiencedExperts := true
  capacityBuildingWhereAppropriate := true
}

#guard humanitarianStart thirty home placement mission
#guard !humanitarianStart thirty outside placement mission
#guard !humanitarianStart thirty home placement { mission with riskAssessed := false }
#guard !humanitarianStart thirty home placement
  { mission with specificTrainingWithExperiencedExperts := false }
#guard !humanitarianStart thirty home placement
  { mission with region := { region with internationalConflict := true } }
#guard !humanitarianStart thirty home placement
  { mission with region := { region with nonInternationalConflict := true } }
#guard !Region.permitted { region with country := .member .france }
#guard !Region.permitted { region with aidOperations := false }

/-! ## Arts. 17-18. Applying, participating and receiving a grant are distinct. -/

#guard mayApply (.activity .project) (.individual true)
#guard !mayApply (.activity .project) (.individual false)
#guard !mayApply (.activity .volunteering) (.individual true)
#guard mayApply (.activity .humanitarianVolunteering) .internationalOrganisation
#guard mayApply (.activity .volunteering) (.entity moved.country .associated)
#guard !mayApply (.activity .project) (.entity moved.country .otherParticipating)
#guard !volunteeringLabelCondition (.activity .volunteering) .absent
#guard volunteeringLabelCondition (.activity .humanitarianVolunteering) .support
#guard volunteeringLabelCondition (.activity .project) .absent
#guard reassess .host .failure == (.host, true)
#guard reassess .both .continuedFailure == (.absent, false)
#guard !certificateDue true false
#guard certificateDue true true
#guard defaultAgency home.country false == some home.country
#guard defaultAgency home.country true == none

/-! ## Art. 11(2) and Art. 29(4)-(5). Test limits to the cent. -/

#guard withinInCountryLimit envelope 20180000000
#guard !withinInCountryLimit envelope 20180000001
#guard !withinInCountryLimit (indicative .solidarity) 20180000000
#guard cumulativeFunding 1200000 750000 450000 true true
#guard !cumulativeFunding 1200000 750000 450001 true true
#guard !cumulativeFunding 1200000 750000 400000 false true
#guard sealRoute true true true true
#guard !sealRoute true true false true

/-! ## Arts. 21, 30 and 32-34. Dates of effect and expiry. -/

#guard !inProgrammePeriod ⟨2020, 12, 31⟩
#guard inProgrammePeriod applicationStart
#guard inProgrammePeriod programmeEnd
#guard !inProgrammePeriod ⟨2028, 1, 1⟩
#guard repealedOn .aidVolunteers375_2014 applicationStart
#guard continuingBasis .solidarityCorps2018_1475 true == none
#guard retroactiveItem ⟨2021, 1, 1⟩ true true
#guard !retroactiveItem ⟨2021, 1, 1⟩ true false
#guard !retroactiveItem ⟨2022, 1, 1⟩ true true
#guard !finalEvaluationWindow programmeEnd
#guard finalEvaluationWindow ⟨2028, 1, 1⟩
#guard finalEvaluationWindow ⟨2031, 12, 31⟩
#guard !finalEvaluationWindow ⟨2032, 1, 1⟩

-- Notification on 31 December. 28 February 2026 is a Saturday.
private def notice : Date := ⟨2025, 12, 31⟩
private def deadline := objectionDeadline [] notice false false
#guard deadline == ⟨2026, 3, 2⟩
#guard objectionDeadline [⟨2026, 3, 2⟩] notice false false == ⟨2026, 3, 3⟩
#guard objectionDeadline [] notice true true == ⟨2026, 4, 30⟩
#guard !scrutinyCleared deadline deadline false false true false
#guard scrutinyCleared deadline deadline false false true true
#guard scrutinyCleared deadline ⟨2026, 3, 3⟩ false false false false
#guard !scrutinyCleared deadline ⟨2026, 3, 3⟩ true false false false

end EuLaw.Programmes.SolidarityCorps.Tests
