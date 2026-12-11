import EuLawLean.Digital.CybersecurityCentre

/-!
# Tests for Regulation (EU) 2021/887 (European Cybersecurity Competence Centre)

Dates of the Regulation are checked against the Official Journal (OJ L 202, 8.6.2021). Entities,
ballots and amounts are illustrative. Holiday lists are empty (weekends only). 1 January 2022 is a
Saturday; 15 May 2022 is a Sunday.
-/

namespace EuLaw.Digital.CybersecurityCentreTests

open EuLaw.Time EuLaw.Digital.CybersecurityCentre

/-! ## Timeline (Arts. 6, 38, 47, 48) -/

#guard published = ⟨2021, 6, 8⟩
#guard inForce = ⟨2021, 6, 28⟩
#guard establishedFrom = inForce
#guard !establishedOn none ⟨2021, 6, 27⟩
#guard establishedOn none ⟨2021, 6, 28⟩
#guard establishedOn none ⟨2029, 12, 31⟩
#guard !establishedOn none ⟨2030, 1, 1⟩
#guard !windingUpTriggered none ⟨2029, 12, 31⟩
#guard windingUpTriggered none ⟨2030, 1, 1⟩
-- Art. 38(4), 47(2): an extension to 31 December 2034 keeps the Centre in place in 2032.
#guard establishedOn (some ⟨2034, 12, 31⟩) ⟨2032, 5, 1⟩
#guard !windingUpTriggered (some ⟨2034, 12, 31⟩) ⟨2030, 1, 1⟩
-- An "extension" to an earlier date does not shorten the mandate.
#guard mandateEnd (some ⟨2028, 1, 1⟩) = ⟨2029, 12, 31⟩
-- Art. 38(8): six months after completion, or two years after the trigger, whichever is earlier.
#guard finalEvaluationDue ⟨2029, 12, 31⟩ ⟨2030, 9, 30⟩ = ⟨2031, 3, 30⟩
#guard finalEvaluationDue ⟨2029, 12, 31⟩ ⟨2031, 9, 30⟩ = ⟨2031, 12, 31⟩
#guard implementationReportSubmissionDue = ⟨2024, 6, 30⟩
#guard implementationReportPreparationDue ⟨2022, 6, 1⟩ = ⟨2024, 12, 1⟩
#guard nominationDeadline = ⟨2021, 12, 29⟩
#guard guidelinesDeadline = ⟨2021, 8, 29⟩
-- Art. 6(2): request on 1 October 2021; three months end on Saturday 1 January 2022, moved to
-- Monday 3 January 2022 (Regulation 1182/71, Art. 3(4)).
#guard opinionDue [] ⟨2021, 10, 1⟩ = ⟨2022, 1, 3⟩
-- Art. 6(1): the deadline is extended by those 94 days, to 2 April 2022.
#guard extendedNominationDeadline [] (some ⟨2021, 10, 1⟩) = ⟨2022, 4, 2⟩
#guard extendedNominationDeadline [] none = ⟨2021, 12, 29⟩
-- A request made after the deadline does not extend it.
#guard extendedNominationDeadline [] (some ⟨2022, 1, 10⟩) = ⟨2021, 12, 29⟩
-- Art. 6(3): notification on 15 February 2022; listing by Monday 16 May 2022.
#guard listingDue [] ⟨2022, 2, 15⟩ = ⟨2022, 5, 16⟩
#guard recognitionDecisionDue [] ⟨2022, 3, 10⟩ = ⟨2022, 6, 10⟩

/-! ## Mission and tasks (Arts. 3 to 5, 7) -/

#guard MissionElement.all.length = 3
#guard StrategicTask.all.length = 8
#guard ImplementationTask.all.length = 7
#guard Task.all.length = 15
#guard NCCTask.all.length = 10
#guard mayBeEntrustedWithHorizonParts false true
#guard !mayBeEntrustedWithHorizonParts true true
#guard !mayBeEntrustedWithHorizonParts false false

/-! ## Joint actions and in-kind contributions (Arts. 2(5), 2(6), 21(7)) -/

def jointAction : Action :=
  { inAnnualWorkProgramme := true, unionProgrammeSupport := true,
    supportingStates := [.DE, .FR], beneficiaryStates := [.FR, .IT] }

#guard isJointAction jointAction
#guard !isJointAction { jointAction with supportingStates := [] }
#guard !isJointAction { jointAction with beneficiaryStates := [.IT] }
#guard !isJointAction { jointAction with inAnnualWorkProgramme := false }
-- Recital 18: an activity of EUR 1 000 000 funded by the Union at 50 %: EUR 500 000 in kind.
#guard inKindContribution 100000000 50000000 0 = 50000000
#guard inKindContribution 100000000 120000000 0 = 0

/-! ## National coordination centres (Arts. 6, 7) -/

def agency : NCCCandidate :=
  { publicSectorEntity := true, majorityStateOwned := false, publicAdministrativeFunctions := true,
    capacityToSupport := true, researchExpertise := true, capacityToEngage := true }

#guard nccEligible agency
#guard nccEligible { agency with publicSectorEntity := false, majorityStateOwned := true }
#guard !nccEligible { agency with publicSectorEntity := false }
#guard !nccEligible { agency with researchExpertise := false }

def notifications : List (MemberState × String) :=
  [(.RO, "Entity A"), (.DE, "Entity B"), (.RO, "Entity C")]

#guard ncc notifications .RO = some "Entity C"
#guard ncc notifications .DE = some "Entity B"
#guard ncc notifications .FR = none
#guard (network notifications).length = 2

#guard recognised [.opinion true]
#guard !recognised [.opinion false]
#guard !recognised [.opinion true, .review false]
#guard recognised [.decision false, .decision true]
#guard grantEligible [.opinion true, .opinion false]
#guard !grantEligible []

/-! ## Cybersecurity Competence Community (Art. 8) -/

def university : Applicant :=
  { kind := .entity, establishedIn := some .PL, ableToContribute := true,
    domains := [.academiaResearchInnovation, .trainingEducation] }

def unionAgency : Applicant :=
  { kind := .unionBody, establishedIn := some .GR, ableToContribute := true,
    domains := [.infoSecIncidentResponse] }

#guard ExpertiseDomain.all.length = 6
#guard meetsCriteria university
#guard registered university true true
#guard !registered university false true
#guard !registered university true false
#guard !registered { university with establishedIn := none } true true
#guard !registered { university with domains := [] } true true
#guard assessor university = some (.ncc .PL)
#guard registered unionAgency false true
#guard assessor unionAgency = some .competenceCentre
#guard registrationExpiry = none

def securityRevocation : Revocation :=
  { ground := .securityGrounds, groundEstablished := true, reasoned := true, proportional := true }

#guard revocationLawful .entity securityRevocation
#guard !revocationLawful .entity { securityRevocation with proportional := false }
#guard !revocationLawful .unionBody securityRevocation
#guard revocationLawful .unionBody { securityRevocation with ground := .criteriaNoLongerMet }
#guard !revocationLawful .entity
  { securityRevocation with ground := .financialRegulationExclusion, groundEstablished := false }

/-! ## Governing Board composition and meetings (Arts. 12, 14) -/

#guard boardSeats 27 = 29
#guard boardTermEnd ⟨2021, 9, 1⟩ = ⟨2025, 9, 1⟩
#guard chairTermEnd ⟨2022, 3, 1⟩ false none = ⟨2025, 3, 1⟩
#guard chairTermEnd ⟨2022, 3, 1⟩ true none = ⟨2028, 3, 1⟩
#guard chairTermEnd ⟨2022, 3, 1⟩ false (some ⟨2023, 6, 30⟩) = ⟨2023, 6, 30⟩
#guard ordinaryMeetingsSufficient 3
#guard !ordinaryMeetingsSufficient 2
#guard extraordinaryRequestValid 27 (.members 10)
#guard !extraordinaryRequestValid 27 (.members 9)
#guard extraordinaryRequestValid 27 .executiveDirector

/-! ## Voting (Art. 15) -/

#guard Point.all.length = 26
#guard (Point.all.filter Point.commission26).length = 14
#guard (Matter.point .c).rule = .commission26
#guard (Matter.point .a).rule = .oneVoteEach
#guard (Matter.point .f).rule = .commission26
#guard (Matter.point .g).rule = .contributionWeighted
#guard (Matter.point .h).rule = .oneVoteEach
#guard Matter.other.rule = .oneVoteEach

-- The first k of the 27 Member States vote in favour.
def statesWith (k : Nat) : List StateVote :=
  ((List.range 27).zip EuLaw.GDPR.LawfulBasis.MemberState.all).map
    (fun p => { state := p.2, inFavour := decide (p.1 < k) })

def ballot (k : Nat) (union : Bool) : Ballot := { states := statesWith k, unionInFavour := union }

-- Art. 15(4): annual work programme (point (c)): the Commission and 18 Member States.
#guard totalVotes (.point .c) (ballot 0 false) = 2700
#guard unionWeight (.point .c) (ballot 0 false) = 702
#guard decide (Adopted (.point .c) (ballot 18 true))
#guard !decide (Adopted (.point .c) (ballot 17 true))
#guard !decide (Adopted (.point .c) (ballot 27 false))
-- Art. 15(5): Agenda (point (a)): one vote each, 21 of 28 votes.
#guard totalVotes (.point .a) (ballot 0 false) = 28
#guard decide (Adopted (.point .a) (ballot 21 false))
#guard decide (Adopted (.point .a) (ballot 20 true))
#guard !decide (Adopted (.point .a) (ballot 19 true))
#guard !decide (Adopted (.point .a) (ballot 20 false))
-- Art. 15(1): consensus makes a vote unnecessary.
#guard decided true (.point .c) (ballot 0 false)
#guard !decided false (.point .c) (ballot 0 false)

-- Art. 21(10): two Member States in default on joint actions lose their vote on point (f).
def suspendedBallot : Ballot :=
  { states := ((List.range 27).zip EuLaw.GDPR.LawfulBasis.MemberState.all).map
      (fun p => { state := p.2, inFavour := decide (p.1 < 17), suspended := decide (25 ≤ p.1) }),
    unionInFavour := true }

#guard nStates (.point .f) suspendedBallot = 25
#guard nStates (.point .c) suspendedBallot = 27
#guard decide (Adopted (.point .f) suspendedBallot)
#guard !decide (Adopted (.point .c) suspendedBallot)

-- Art. 15(3)(b): description of a Horizon Europe joint action (point (g)); contributions of
-- EUR 10, 6 and 4 million, matched by the Union (Art. 21(3)(b)).
def jaBallot (union de fr nl : Bool) : Ballot :=
  { states := [{ state := .DE, inFavour := de, contribution := 1000000000 },
               { state := .FR, inFavour := fr, contribution := 600000000 },
               { state := .NL, inFavour := nl, contribution := 400000000 },
               { state := .AT, inFavour := false }],
    unionInFavour := union, unionContribution := 2000000000 }

#guard totalVotes (.point .g) (jaBallot false false false false) = 4000000000
#guard decide (Adopted (.point .g) (jaBallot true true false false))
#guard decide (Adopted (.point .g) (jaBallot true false true true))
#guard !decide (Adopted (.point .g) (jaBallot true false true false))
#guard !decide (Adopted (.point .g) (jaBallot false true true true))

-- Art. 15(2): delegations.
#guard delegationsValid [{ absent := .state .AT, alternateAvailable := true, holder := .alternate }]
#guard delegationsValid
  [{ absent := .state .AT, alternateAvailable := false, holder := .member (.state .BE) }]
#guard !delegationsValid
  [{ absent := .state .AT, alternateAvailable := true, holder := .member (.state .BE) }]
#guard !delegationsValid
  [{ absent := .state .AT, alternateAvailable := false, holder := .member (.state .BE) },
   { absent := .state .CY, alternateAvailable := false, holder := .member (.state .BE) }]
#guard delegationsValid
  [{ absent := .commission, alternateAvailable := false, holder := .member (.state .BE) },
   { absent := .state .CY, alternateAvailable := false, holder := .member (.state .DK) }]

/-! ## Executive Director and Strategic Advisory Group (Arts. 16, 18, 19) -/

#guard edExtensionAllowed false 48
#guard !edExtensionAllowed false 60
#guard !edExtensionAllowed true 12
#guard edMaxTenureMonths = 96
#guard !edMayReapply true
#guard removalProposalValid true 0 27
#guard removalProposalValid false 14 27
#guard !removalProposalValid false 13 27

def sagCandidate : SAGCandidate :=
  { representsCommunityMember := true, unionBody := false, thirdCountryControlled := false,
    hasExpertise := true }

#guard sagEligible sagCandidate
#guard !sagEligible { sagCandidate with thirdCountryControlled := true }
#guard !sagEligible { sagCandidate with unionBody := true }
#guard sagSizeValid 20
#guard !sagSizeValid 21
#guard sagAppointmentAllowed 1
#guard !sagAppointmentAllowed 2
#guard sagMeetingsSufficient 3
#guard sagSimpleMajority 11 20
#guard !sagSimpleMajority 10 20

/-! ## Finance (Arts. 21 to 25, 47) -/

def fullDEP : UnionContribution :=
  { depOperational := 161756600000, depAdministrative := 3200000000, horizon := 0, other := 0 }

#guard depMaxCents = 164956600000
#guard depWithinCeiling fullDEP
#guard !depWithinCeiling { fullDEP with depOperational := 161756600001 }
#guard !depWithinCeiling { fullDEP with depAdministrative := 3200000001, depOperational := 0 }
#guard horizonContribution 5000000000 8000000000 = 5000000000
#guard horizonContribution 9000000000 8000000000 = 8000000000
#guard !mayCover .inKind .administrative
#guard mayCover .inKind .operational
#guard mayCover .financial .administrative
#guard adminShare 100000000 1000000000 2000000000 = 50000000
#guard proportionateUnionContribution 2000000000 2000000000 1000000000 = 1000000000
#guard proportionateUnionContribution 2000000000 2000000000 3000000000 = 2000000000

def lateGermany : ContributionDefault := { defaultOn := ⟨2025, 3, 1⟩, remediedOn := some ⟨2025, 9, 1⟩ }

#guard !votingSuspendedOn lateGermany ⟨2025, 2, 28⟩
#guard votingSuspendedOn lateGermany ⟨2025, 6, 1⟩
#guard !votingSuspendedOn lateGermany ⟨2025, 9, 1⟩
#guard votingSuspendedOn { lateGermany with remediedOn := none } ⟨2027, 1, 1⟩
#guard contributionReportDue 2026 = ⟨2026, 1, 31⟩
#guard statementOfEstimatesDue 2027 = ⟨2027, 1, 31⟩
#guard financialYear ⟨2026, 12, 11⟩ = 2026

def resources : Resources :=
  { union := 30000000000, statesAdministrative := 100000000, statesOperational := 2000000000,
    revenue := 5000000, other := 0 }

#guard resources.total = 32105000000
#guard commitmentPermitted 30000000000 2105000000 resources
#guard !commitmentPermitted 30000000000 2105000001 resources
#guard windingUpSurplus 5000000 3000000 500000 = 1500000
#guard surplusShare 1500000 700 1000 = 1050000

end EuLaw.Digital.CybersecurityCentreTests
