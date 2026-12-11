import EuLawLean.Nuclear.Safety

/-!
# Nuclear safety: tests

Worked cases for `Safety.lean` (Directive 2009/71/Euratom as amended by 2014/87/Euratom,
Regulation (Euratom) 2021/948 and Directive 62/302/Euratom). Figures checked against the OJ
texts retrieved from CELLAR on 11 December 2026; dates against the calendar. Facilities and
schedules marked "hypothetical" are illustrations, not statements about real installations.
-/

namespace EuLaw.Nuclear.SafetyTests

open EuLaw.Time EuLaw.Nuclear.Safety

/-! ## Dates -/

-- Art. 11: published 2 July 2009, in force 22 July 2009; transposition two years later.
#guard entryIntoForce2009 == ⟨2009, 7, 22⟩
-- Directive 2014/87, Art. 3: published 25 July 2014, in force 14 August 2014.
#guard entryIntoForce2014 == ⟨2014, 8, 14⟩
#guard decide (entryIntoForce2009 < transposition2009)
#guard decide (entryIntoForce2014 < transposition2014)
-- Art. 9(1): no national report left after 22 July 2020.
#guard reportsDueAfter ⟨2026, 12, 11⟩ == []
#guard reportsDueAfter ⟨2019, 1, 1⟩ == [⟨2020, 7, 22⟩]

/-! ## Scope -/

/-- A civilian power plant under licence. -/
def plant : Facility := ⟨.powerPlant, false, true, true⟩
/-- An interim waste store on the site of a power plant. -/
def onSiteStore : Facility := ⟨.wasteStorage, true, true, true⟩
/-- A centralised waste store away from any installation. -/
def centralStore : Facility := ⟨.wasteStorage, false, true, true⟩
/-- A research reactor, and a hospital cyclotron. -/
def reactor : Facility := ⟨.researchReactor, false, true, true⟩
def cyclotron : Facility := ⟨.other, false, true, true⟩

#guard plant.inScope && onSiteStore.inScope && reactor.inScope
#guard !centralStore.inScope && !cyclotron.inScope
#guard !({ plant with licensed := false }).inScope

/-! ## Accidents, incidents and information -/

#guard isAccident .significant && isIncident .significant
#guard isIncident .notNegligible && !isAccident .notNegligible
#guard !isIncident .negligible
#guard mustInform .negligible == [.workers, .generalPublic]
#guard (mustInform .notNegligible).contains .neighbouringRegulators
-- Art. 8e(4): an accident with off-site protective measures calls for a peer review.
#guard mustInvitePeerReview .significant true
#guard !mustInvitePeerReview .significant false

/-! ## Regulator -/

/-- A regulator meeting every condition of Art. 5(2). -/
def goodRegulator : Independence := ⟨true, true, true, true, true, true⟩

#guard goodRegulator.effective
-- A department of the energy ministry that also promotes nuclear power.
#guard !({ goodRegulator with functionallySeparate := false }).effective
-- Publications cleared by the ministry: point (f) fails.
#guard !({ goodRegulator with publishesWithoutClearance := false }).effective

#guard frameworkComplete frameworkElements
#guard !frameworkComplete [.safetyRequirements, .regulatoryControl, .enforcement]

-- Art. 6(e): no multi-unit scenarios.
#guard !(EmergencyArrangements.adequate ⟨true, true, false, true, true⟩)

/-! ## Safety objective (Art. 8a) -/

-- Olkiluoto 3, construction licence granted in February 2005: reference only.
#guard objectiveStatus ⟨2005, 2, 17⟩ == .reference
-- Paks II, construction licence granted in August 2024: the objective applies.
#guard objectiveStatus ⟨2024, 8, 26⟩ == .applies
-- Licence granted on 14 August 2014 itself (strict reading), and the day after.
#guard objectiveStatus ⟨2014, 8, 14⟩ == .reference
#guard objectiveStatus ⟨2014, 8, 15⟩ == .applies

#guard defenceInDepthComplete defenceLevels
#guard !defenceInDepthComplete (defenceLevels.filter (· != .severeConditionsControlled))

/-! ## Periodic reviews (Arts. 8c and 8e) -/

-- Hypothetical: last periodic safety review completed 15 March 2017, next due 15 March 2027.
#guard nextPsrDue ⟨2017, 3, 15⟩ == ⟨2027, 3, 15⟩
#guard !psrOverdue ⟨2017, 3, 15⟩ ⟨2026, 12, 11⟩
#guard psrOverdue ⟨2016, 3, 15⟩ ⟨2026, 12, 11⟩
-- A review finished on 29 February 2016 is due on 28 February 2026.
#guard nextPsrDue ⟨2016, 2, 29⟩ == ⟨2026, 2, 28⟩

-- Topical peer reviews: 2017 (ageing management) and 2023 (fire protection).
#guard topicalCompliant [2017, 2023] 2026
#guard topicalCompliant [2017, 2023] 2029
-- Without a third review starting by 2029, the Member State is in breach in 2030.
#guard !topicalCompliant [2017, 2023] 2030
#guard topicalCompliant [2017, 2023, 2029] 2030
-- A seven-year gap, or a first review in 2018, breaks the rule.
#guard !topicalCompliant [2017, 2024] 2026
#guard !topicalCompliant [2018, 2023] 2026
#guard topicalCompliant [] 2016 && !topicalCompliant [] 2017

-- Hypothetical IRRS missions in 2014 and 2024: compliant until 2034.
#guard selfAssessmentCompliant [2014, 2024] 2026
#guard !selfAssessmentCompliant [2006, 2017] 2026
#guard selfAssessmentCompliant [2006, 2014] 2024 && !selfAssessmentCompliant [2006, 2014] 2025
#guard !selfAssessmentCompliant [] 2026

/-! ## Transposition (Art. 10(1a)) -/

-- A Member State without installations (for example Portugal) and with no plans.
#guard !mustTranspose false false .a8c && mustTranspose false false .a5
-- The same State decides to build a research reactor: the waiver ends.
#guard mustTranspose false true .a8c

/-! ## Regulation 2021/948 -/

section INSCTests
open INSC

#guard entryIntoForce == ⟨2021, 6, 15⟩
#guard decide (periodStart < entryIntoForce) -- applies retroactively from 1 January 2021
#guard envelope == 300000000
#guard provisioningReviews == [⟨2024, 1, 1⟩, ⟨2027, 1, 1⟩]
#guard provisioningRateBp == 900

-- Art. 7(3)(a): a EUR 4.5 million support measure, a EUR 6 million special measure.
#guard measureExempt 4500000 && !measureExempt 6000000
#guard measureExempt 5000000
-- Art. 7(3)(b)(iii): plan of EUR 10 million: 2 million is 20 %, 2.5 million is too much.
#guard budgetChangeTechnical 10000000 2000000
#guard !budgetChangeTechnical 10000000 2500000
-- Plan of EUR 40 million: the EUR 5 million cap binds (8 million would be 20 %).
#guard budgetChangeTechnical 40000000 5000000 && !budgetChangeTechnical 40000000 6000000
-- Art. 13(2): EUR 1 million of equipment for an operator still needs the committee.
#guard needsExamination true 1000000 && !needsExamination false 1000000

-- Art. 6(7): a programme adopted on 16 December 2021 is revised by 16 December 2025.
#guard mipRevisionDeadline ⟨2021, 12, 16⟩ == ⟨2025, 12, 16⟩
#guard !mipRevisionAllowedLiteral ⟨2021, 12, 16⟩ ⟨2024, 6, 1⟩

-- Art. 11: a G20 ODA recipient's firm is eligible only if its country takes part.
#guard !eligible .odaG20OrOther ⟨false, false, false, false⟩
#guard eligible .odaG20OrOther ⟨true, false, false, false⟩
-- An OECD firm on a contract in a least developed country.
#guard eligible .oecd ⟨false, true, false, false⟩
-- Any firm from the country where the activities take place (point (g)).
#guard eligible .oecd ⟨false, false, true, false⟩

/-- A third country party to the NPT with a comprehensive safeguards agreement, subscribing to
    the safety principles and party to the Convention on Nuclear Safety. -/
def partner : ThirdCountry := ⟨true, true, true, true, true⟩

#guard mayCooperate partner false
-- Not yet party to the Joint Convention and no undertaking: no cooperation, except emergency.
#guard !mayCooperate { partner with conventionsOrUndertaking := false } false
#guard mayCooperate { partner with conventionsOrUndertaking := false } true
-- Outside the NPT: never.
#guard !mayCooperate { partner with nptParty := false } true

#guard beneficiaryAllowed .regulatorOrTso false
#guard !beneficiaryAllowed .plantOperator false && beneficiaryAllowed .plantOperator true
#guard !promotesNuclearEnergy
#guard decide (midTermEvaluation < periodEnd)

end INSCTests

/-! ## Directive 62/302 -/

section SkilledTests
open SkilledEmployment

#guard annexJobs.length == 14

/-- A reactor operations supervisor (Annex). -/
def supervisor : Job := ⟨.operation, true, 0, some .reactorOperationsSupervisor⟩
/-- A maintenance technician at a power plant whose nuclear knowledge takes six months of
    practical work. -/
def technician : Job := ⟨.operation, false, 6, none⟩
/-- The same with four months: not skilled employment. -/
def technician4 : Job := ⟨.operation, false, 4, none⟩
/-- An accountant at a nuclear operator. -/
def accountant : Job := ⟨.other, false, 12, none⟩

#guard supervisor.skilled && technician.skilled
#guard !technician4.skilled && !accountant.skilled
#guard ({ technician4 with practicalMonths := 5 }).skilled
-- Art. 3: an Annex job counts even if the job itself is classified "other".
#guard ({ accountant with annex := some .radiationProtectionOfficer }).skilled
#guard authorisationAutomatic technician 1 == authorisationAutomatic technician 27

end SkilledTests

end EuLaw.Nuclear.SafetyTests
