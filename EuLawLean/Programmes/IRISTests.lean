import EuLawLean.Programmes.IRIS

/-!
# Union Secure Connectivity Programme (IRIS²): tests

Worked cases for `IRIS.lean` (Regulation (EU) 2023/588, OJ version, no amending act recorded by
CELLAR). Amounts are in euro cents; participants, contracts and ballots are illustrative.
-/

namespace EuLaw.Programmes.IRIS.Tests

open EuLaw.Time EuLaw.Programmes.IRIS
open EuLaw.Programmes.CERV (Agreement)
open EuLaw.Institutions (MemberState Vote ballot2026)
open EuLaw.Institutions.MemberState

/-! ## Dates (Arts. 1, 13(1), 21(4) and 50) -/

#guard published == ⟨2023, 3, 17⟩
#guard entryIntoForce == ⟨2023, 3, 20⟩
#guard inPeriod ⟨2023, 1, 1⟩
#guard inPeriod ⟨2026, 12, 11⟩
#guard !inPeriod ⟨2022, 12, 31⟩
#guard !inPeriod ⟨2028, 1, 1⟩
-- Art. 21(4): a contract signed on 20 March 2023 is not reported; one signed the next day is.
#guard !reportedUnderArt21_4 ⟨2023, 3, 20⟩
#guard reportedUnderArt21_4 ⟨2023, 3, 21⟩
#guard reportedUnderArt21_4 ⟨2024, 12, 16⟩

/-! ## Phases (Art. 4) -/

#guard Activity.initialDeployment.targetYear == some 2024
#guard Activity.fullDeployment.targetYear == some 2027
#guard Activity.exploitation.targetYear == none
#guard esaSupervises .initialDeployment
#guard esaSupervises .futureGenerations
#guard !esaSupervises .exploitation

/-! ## Budget (Art. 13) -/

#guard envelope == 165000000000
#guard headingAmount .singleMarket == 100000000000
#guard headingAmount .securityDefence == 50000000000
#guard headingAmount .neighbourhoodWorld == 15000000000
#guard complement == 75000000000
#guard complementCap .horizonEurope == 38000000000
#guard complementCap .govsatcom == 22000000000
#guard complementCap .ndici == 15000000000
#guard totalResources == 240000000000

-- Art. 13(2): Horizon Europe at its cap and NDICI below it is within the caps; Horizon Europe
-- at EUR 400 million is not, even if the total stays at EUR 750 million.
def splitOk : Complement → Nat
  | .horizonEurope => eurMillion 380 | .govsatcom => eurMillion 220 | .ndici => eurMillion 100
def splitHorizonOver : Complement → Nat
  | .horizonEurope => eurMillion 400 | .govsatcom => eurMillion 200 | .ndici => eurMillion 150
#guard withinCaps splitOk
#guard complementTotal splitOk == eurMillion 700
#guard !withinCaps splitHorizonOver
#guard complementTotal splitHorizonOver == complement

-- Art. 13(3): studies and the purchase of Art. 10(2) services are covered; the commercial
-- infrastructure is not.
#guard coveredByEnvelope .studies
#guard coveredByEnvelope .purchaseOfServices
#guard !coveredByEnvelope .commercialInfrastructure

-- Art. 14: EUR 3 million from Horizon Europe and EUR 2 million from the Programme for an action
-- costing EUR 5 million; not for an action costing EUR 4 million.
#guard cumulativeOk false [eurMillion 3, eurMillion 2] (eurMillion 5)
#guard !cumulativeOk false [eurMillion 3, eurMillion 2] (eurMillion 4)
#guard !cumulativeOk true [eurMillion 1] (eurMillion 5)

#guard !ContributionSource.unionBody.needsAgreement
#guard ContributionSource.thirdCountry.needsAgreement

/-! ## Infrastructure and ownership (Arts. 5, 6, 17 and 19(10)) -/

#guard owner .satellite == .union
#guard owner .euroQciSpaceGround == .union
#guard owner .euroQciTerrestrial == .memberStates
#guard owner .groundUserInfrastructure == .union
#guard owner (.commonSubsystem true) == .union
#guard owner (.commonSubsystem false) == .contractors
#guard owner .commercial == .contractors
#guard financedByContractors .commercial
#guard !financedByContractors .hostedSubsystem

-- Art. 5(3): a centre in a Member State with an administrative agreement; a centre in Norway
-- when no Member State location is possible and an Art. 218 agreement exists; a centre in a
-- third country when a Member State location was possible; a GOVSATCOM Hub.
def msHosting : Hosting := ⟨true, true, false, false⟩
def noMsHosting : Hosting := ⟨false, false, true, false⟩
def hubHosting : Hosting := ⟨true, false, false, true⟩
#guard locationOk .memberState msHosting == some true
#guard locationOk .eeaEfta noMsHosting == some true
#guard locationOk .otherThirdCountry msHosting == some false
#guard locationOk .memberState hubHosting == none

-- Art. 5(5): launches.
#guard launchAllowed true false false
#guard launchAllowed true true true
#guard !launchAllowed true true false
#guard !launchAllowed false false false

/-! ## Services (Arts. 6(2)(b), 9 and 10) -/

def policyOk : PricingPolicy := ⟨true, true, true, true, true⟩
def policyOvercompensates : PricingPolicy := ⟨true, true, true, true, false⟩
#guard charge .restricted none == .free
#guard charge .quantum none == .free
#guard charge .restricted (some policyOk) == .pricingPolicy
#guard charge .restricted (some policyOvercompensates) == .free
#guard charge .governmentalOnCommercial none == .purchasedByCommission
#guard charge .commercial none == .contractTerms
#guard Service.governmentalOnCommercial.governmental
#guard !Service.commercial.governmental
#guard prioritised .restricted .commercial
#guard !prioritised .restricted .quantum

/-! ## Participants and users (Arts. 11 and 12) -/

-- A Member State authorising users; an agency with no administrative arrangement; Norway
-- participating under Art. 39.
#guard isParticipant .memberState ⟨true, false, false, false⟩
#guard !isParticipant .council ⟨false, false, false, false⟩
#guard !isParticipant .unionBody ⟨false, true, false, false⟩
#guard isParticipant .unionBody ⟨false, true, true, false⟩
#guard isParticipant (.thirdCountry .eeaEfta) ⟨false, false, false, true⟩

-- Art. 11(4): designation, deemed compliance, and a GOVSATCOM participant without an
-- Art. 68(4) authority.
#guard authorityRequirementMet ⟨true, false, false⟩
#guard authorityRequirementMet ⟨false, true, true⟩
#guard !authorityRequirementMet ⟨false, true, false⟩

-- Art. 12: a ministry, a contractor acting for and under the control of a ministry, and a
-- private company acting on its own account.
#guard authorisedUser .publicAuthority true true
#guard authorisedUser (.person true) true true
#guard !authorisedUser (.person false) true true
#guard !authorisedUser .entrustedBody false true
#guard !authorisedUser .entrustedBody true false

/-! ## Third countries (Arts. 23, 39 and 40) -/

def goodAgreement : Agreement := ⟨true, true, true, true⟩
def powerAgreement : Agreement := ⟨true, true, false, true⟩
def withAgreement : Arrangements := ⟨some goodAgreement, false, true⟩
def withFramework : Arrangements := ⟨some goodAgreement, true, true⟩
def withPower : Arrangements := ⟨some powerAgreement, true, true⟩
def noAgreement : Arrangements := ⟨none, true, true⟩
def securityFails : Arrangements := ⟨some goodAgreement, true, false⟩
#guard participates .eeaEfta withAgreement
#guard !participates .eeaEfta noAgreement
#guard !participates .candidate withAgreement
#guard participates .candidate withFramework
#guard participates .neighbourhood withFramework
#guard participates .other withAgreement
#guard !participates .other withPower
#guard !participates .other securityFails
#guard !participates .memberState withFramework
#guard organisationParticipates withAgreement
#guard !organisationParticipates noAgreement
#guard FinancialControlRights.complete ⟨true, true, true⟩
#guard !FinancialControlRights.complete ⟨true, false, true⟩
#guard serviceAccess true true
#guard !serviceAccess true false
#guard !serviceAccess false true

/-! ## Security eligibility (Arts. 19(9) and 22) -/

def euEntity : SpaceProgramme.LegalEntity := ⟨true, true, true, false⟩
def controlledEntity : SpaceProgramme.LegalEntity := ⟨true, true, true, true⟩
def guarantees : SpaceProgramme.GuaranteesC := ⟨true, true, true, true⟩
#guard securityEligible true euEntity none none
#guard !securityEligible true controlledEntity none none
#guard securityEligible true controlledEntity none (some guarantees)
#guard securityEligible false controlledEntity none none
-- Art. 19(9): a contractor taken over by a third-country entity during the contract, without
-- guarantees, no longer meets the conditions.
def beforeTakeover : Snapshot := ⟨euEntity, none, none⟩
def afterTakeover : Snapshot := ⟨controlledEntity, none, none⟩
#guard eligibleThroughout true [beforeTakeover]
#guard !eligibleThroughout true [beforeTakeover, afterTakeover]

/-! ## Subcontracting (Art. 21) -/

-- A EUR 100 million contract: EUR 30 million subcontracted complies, EUR 25 million does not
-- unless reasons are given. A EUR 10 million contract is outside the 30 % rule.
#guard minimumSubcontract (eurMillion 100) == eurMillion 30
#guard subcontractingCompliant (eurMillion 100) (eurMillion 30) false
#guard !subcontractingCompliant (eurMillion 100) (eurMillion 25) false
#guard subcontractingCompliant (eurMillion 100) (eurMillion 25) true
#guard subcontractingCompliant (eurMillion 10) 0 false
#guard !subcontractingCompliant (eurMillion 10 + 1) 0 false
#guard minimumSubcontract 1000000001 == 300000001

/-! ## Governance (Arts. 26 to 28, 32 and 35) -/

def ready : Readiness := ⟨true, true⟩
def notReady : Readiness := ⟨false, true⟩
#guard performer .procureAwardSign ready == .commission
#guard performer .contractManagement ready == .agency
#guard performer .contractManagement notReady == .commission
#guard performer .securityAccreditation notReady == .securityAccreditationBoard
#guard performer .supervision ready == .esa
#guard performer .supervision ⟨true, false⟩ == .commission
#guard performer .euroQciSpaceSegment ready == .esa
#guard performer .commercialServices ready == .contractors
#guard accreditationAuthority == .securityAccreditationBoard

/-! ## Implementing acts (Art. 47) -/

-- Votes: `no` vote against, `abst` abstain, all others in favour.
def votes (no abst : List MemberState) (s : MemberState) : Vote :=
  if s ∈ no then .against else if s ∈ abst then .abstain else .inFavour

-- Seven large Member States against and eight abstaining: no opinion. The Commission may adopt
-- a work programme, but not the general security requirements (Art. 47(4)).
def sevenAgainst : EuLaw.Institutions.Ballot := ballot2026 (votes
    [germany, france, italy, spain, poland, romania, netherlands]
    [belgium, czechia, portugal, sweden, greece, hungary, austria, bulgaria])
#guard EuLaw.Institutions.Comitology.examinationOpinion true sevenAgainst == .noOpinion
#guard outcome .workProgramme sevenAgainst == .mayAdopt
#guard outcome .securityRequirements sevenAgainst == .cannotAdopt
#guard outcome .entrustedContribution sevenAgainst == .mayAdopt
#guard ImplementingAct.procedure .memberStateContribution == .advisory
#guard ImplementingAct.procedure .pricingPolicy == .examination
#guard ImplementingAct.configuration .groundCentres == .security
#guard ImplementingAct.configuration .servicePortfolio == .govsatcomWithSecurity
#guard ImplementingAct.configuration .workProgramme == .govsatcom

/-! ## Evaluation, delegated acts and continuity (Arts. 42, 45 and 49) -/

#guard annualInformationDue 0 == ⟨2024, 3, 21⟩
#guard annualInformationDue 2 == ⟨2026, 3, 21⟩
#guard evaluationDue == ⟨2026, 6, 30⟩
-- Full operational capability on 31 December 2027 (holidays ignored): first market report by
-- 31 December 2029, a Monday; the second period ends on Wednesday 31 December 2031.
#guard Date.ofDays (marketReportDue [] ⟨2027, 12, 31⟩ 0) == ⟨2029, 12, 31⟩
#guard Date.ofDays (marketReportDue [] ⟨2027, 12, 31⟩ 1) == ⟨2031, 12, 31⟩
#guard delegationActive ⟨2026, 12, 11⟩
#guard delegationActive ⟨2028, 12, 31⟩
#guard !delegationActive ⟨2029, 1, 1⟩
-- Notified on 10 March 2026: two months end on Sunday 10 May 2026, so the period ends on Monday
-- 11 May (Art. 3(4) of Regulation 1182/71); extended, on Friday 10 July 2026.
#guard (⟨2026, 5, 10⟩ : Date).weekday == .sunday
#guard Date.ofDays (objectionPeriodEnd [] ⟨2026, 3, 10⟩ false) == ⟨2026, 5, 11⟩
#guard Date.ofDays (objectionPeriodEnd [] ⟨2026, 3, 10⟩ true) == ⟨2026, 7, 10⟩
#guard beyond2027Allowed .unfinishedActions
#guard !beyond2027Allowed .other

/-! ## Environmental and space sustainability (Art. 8) -/

#guard SustainabilityClauses.complete ⟨true, true, true, true, true, true⟩
#guard !SustainabilityClauses.complete ⟨true, true, true, true, false, true⟩

end EuLaw.Programmes.IRIS.Tests
