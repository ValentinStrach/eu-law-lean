import EuLawLean.Security.Firearms
import EuLawLean.Security.CriticalEntities
import EuLawLean.Security.SAFE

/-!
# Tests: firearms exports (Reg 258/2012), critical entities (Dir 2022/2557), SAFE (Reg 2025/1106)

Firearms and critical-entity cases are illustrative files. SAFE amounts are those of the Council
implementing decisions found in CELLAR on 11 December 2026 (in euro cents).
-/

namespace EuLaw.Security.Tests

open EuLaw.Time EuLaw.Institutions

/-! ## Firearms (Regulation (EU) No 258/2012) -/

section Firearms
open EuLaw.Security.Firearms

-- Art. 3(1): a Colt revolver made in 1873 is an antique; a 1911 pistol is not; a replica is.
#guard ({ antiqueUnderNationalLaw := true, manufactureYear := some 1873 } : Transaction).excluded
#guard !({ antiqueUnderNationalLaw := true, manufactureYear := some 1911 } : Transaction).excluded
#guard ({ antiqueUnderNationalLaw := true, replica := true } : Transaction).excluded
-- Art. 3(1)(c): rifles sold to the police of a Member State; (b): fully automatic weapons.
#guard ({ forMemberStateAuthorities := true } : Transaction).excluded
#guard ({ militaryOrFullyAutomatic := true } : Transaction).excluded
-- Art. 4(1): a hunting rifle listed in Annex I (point 9) needs an authorisation.
#guard ({} : Transaction).inScope

-- Art. 2(14): one consignee in Canada, three shipments: multiple authorisation, not single.
#guard AuthKind.multiple.covers 3 1
#guard !AuthKind.single.covers 3 1
#guard AuthKind.global.covers 3 4 && !AuthKind.multiple.covers 3 4

-- Art. 2(11): re-importation planned within 18 months is a temporary export; 30 months is not.
#guard isTemporaryExport 18 && !isTemporaryExport 30

-- Art. 4(3): Belgian application, goods stored in Austria; Austria consulted on Monday
-- 7 December 2026: the 10th working day is Monday 21 December 2026 (no holiday in between).
#guard Date.ofDays (objectionDeadline [] ⟨2026, 12, 7⟩) == ⟨2026, 12, 21⟩
#guard objectionBinds [] ⟨2026, 12, 7⟩ (some ⟨2026, 12, 21⟩)
#guard !objectionBinds [] ⟨2026, 12, 7⟩ (some ⟨2026, 12, 22⟩)
-- With Christmas holidays, the period of a consultation on 14 December 2026 runs into January.
def xmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (objectionDeadline xmas2026 ⟨2026, 12, 14⟩) == ⟨2026, 12, 29⟩

-- Art. 7(4): complete file on 1 June 2026; decision due by the 60th working day.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 6, 1⟩ false) == ⟨2026, 8, 24⟩
#guard Date.ofDays (decisionDeadline [] ⟨2026, 6, 1⟩ true) == ⟨2026, 10, 5⟩

-- Art. 7(1)-(2): shipment by road through Serbia; request on 2 November 2026, no answer.
def serbiaLeg : TransitLeg :=
  { seaOrAir := false, transhipment := false, noObjectionNotice := false,
    requested := ⟨2026, 11, 2⟩, objected := false }
-- Without the tacit option the leg is never cleared; with it, after the 20th working day
-- (30 November 2026).
#guard !serbiaLeg.cleared [] false false ⟨2026, 12, 11⟩
#guard !serbiaLeg.cleared [] true false ⟨2026, 11, 30⟩
#guard serbiaLeg.cleared [] true false ⟨2026, 12, 1⟩
-- Air freight through Dubai without transhipment needs no transit notice.
#guard ({ serbiaLeg with seaOrAir := true } : TransitLeg).cleared [] false false ⟨2026, 11, 3⟩

-- Art. 7(5): the US import permit runs 12 months; 9 months are fine, 14 months are not.
#guard validityAllowed (some 12) false 9 && !validityAllowed (some 12) false 14
-- An import authorisation without validity: at least 9 months, unless exceptional.
#guard !validityAllowed none false 6 && validityAllowed none true 6 && validityAllowed none false 12

-- Art. 9(1)(a)(i): a French hunter to Namibia with 600 rounds and an invitation, leaving from
-- Paris with a European Firearms Pass; a sport shooter with 1 000 rounds; a hunter with 1 000.
def hunterNamibia : Journey :=
  { traveller := .hunter, substantiated := true, rounds := 600, exitViaResidenceState := true,
    europeanFirearmsPass := true }
#guard hunterNamibia.exempt
#guard ({ hunterNamibia with traveller := .sportShooter, rounds := 1000 } : Journey).exempt
#guard !({ hunterNamibia with rounds := 1000 } : Journey).exempt
-- Art. 9(1)(b): leaving through Frankfurt without the Pass fails; through the home State with
-- a national document is enough.
#guard !({ hunterNamibia with exitViaResidenceState := false, europeanFirearmsPass := false } :
  Journey).exempt
#guard ({ hunterNamibia with europeanFirearmsPass := false, otherAcceptedDocument := true } :
  Journey).exempt

-- Arts. 9(1)(c) and 17(3): 10 days, extendable to 30.
#guard suspensionLawful false 10 && !suspensionLawful false 11 && suspensionLawful true 30
#guard !suspensionLawful true 31

-- Art. 11(1)(a): an exporter convicted of fraud (EAW list) must be refused; an export to a
-- country under a UN arms embargo too; a clean file is grantable.
def cleanFile : Application := {}
#guard assess cleanFile == .grantable false
#guard assess { cleanFile with convictions := [{ eawListed := true, maxPenaltyMonths := 24 }] } ==
  .mustRefuse
#guard assess { cleanFile with convictions := [{ eawListed := false, maxPenaltyMonths := 36 }] } ==
  .grantable false
#guard assess { cleanFile with embargo := true } == .mustRefuse
#guard assess { cleanFile with importAuthorised := false } == .mustRefuse
-- Art. 11(3): a refusal by Italy for an essentially identical transaction: grantable, notify.
#guard assess { cleanFile with identicalRefusalElsewhere := true } == .grantable true
-- Art. 9: the hunter's journey needs no authorisation; Art. 3: a deactivated rifle is outside.
#guard assess { cleanFile with simplified := true } == .noAuthorisationNeeded
#guard assess { cleanFile with transaction := { deactivated := true } } == .notCovered

-- Art. 12: 20 years of records, except for Art. 9 exports.
#guard recordsComply false 20 && !recordsComply false 15 && recordsComply true 0

-- Recast Regulation 2025/41, Art. 44(3): an application of 1 February 2029 stays under 258/2012.
#guard governingRegime ⟨2029, 2, 1⟩ == .reg258_2012
#guard governingRegime ⟨2029, 2, 12⟩ == .reg2025_41

end Firearms

/-! ## Critical entities (Directive (EU) 2022/2557) -/

section CER
open EuLaw.Security.CriticalEntities

-- Art. 6(2): a regional water supplier serving 2 million people, infrastructure in the State.
def waterCo : Entity :=
  { sector := .drinkingWater, providesEssentialService := true, operatesInState := true,
    significantDisruptiveEffect := true }
#guard waterCo.critical && waterCo.chapter3Eligible
-- A small supplier whose disruption would not be significant is not identified.
#guard !({ waterCo with significantDisruptiveEffect := false } : Entity).critical
-- Art. 8: a cloud provider identified as critical has no Chapter III obligations.
#guard ({ waterCo with sector := .digitalInfrastructure } : Entity).critical
#guard !({ waterCo with sector := .digitalInfrastructure } : Entity).chapter3Eligible
-- Art. 1(6): a police authority is outside the Directive.
#guard !({ waterCo with sector := .publicAdministration, securityPublicAdministration := true } :
  Entity).critical
-- Art. 1(3): an airport whose sector rules are recognised as equivalent.
#guard !({ waterCo with sector := .transport, equivalentSectoralRules := true } :
  Entity).chapter3Eligible

-- Art. 6(1), (3): identified on 17 July 2026, notified by 17 August 2026; notified on
-- 10 August 2026: risk assessment by 10 May 2027, Chapter III from 10 June 2027.
#guard notificationDeadline identificationDeadline == ⟨2026, 8, 17⟩
#guard riskAssessmentDeadline ⟨2026, 8, 10⟩ == ⟨2027, 5, 10⟩
#guard chapter3Start ⟨2026, 8, 10⟩ == ⟨2027, 6, 10⟩
#guard !chapter3Applies ⟨2026, 8, 10⟩ none ⟨2026, 12, 11⟩
#guard chapter3Applies ⟨2026, 8, 10⟩ none ⟨2027, 6, 10⟩
-- Art. 6(5): delisted on 1 March 2030; the obligations stop that day.
#guard !chapter3Applies ⟨2026, 8, 10⟩ (some ⟨2030, 3, 1⟩) ⟨2030, 3, 1⟩
-- Art. 12(1): a risk assessment of 10 May 2027 must be renewed by 10 May 2031.
#guard nextRiskAssessment ⟨2027, 5, 10⟩ == ⟨2031, 5, 10⟩
-- Art. 4(3): strategy adopted on 17 January 2026, communicated by 17 April 2026.
#guard communicationDeadline strategyDeadline == ⟨2026, 4, 17⟩
-- Art. 9(3): SPOC summary reports in 2028, 2030, 2032.
#guard summaryReport 2 == ⟨2032, 7, 17⟩

-- Art. 15(1): a grid operator becomes aware of a substation attack on 3 March 2027 at 22:00.
def attack : Incident :=
  { significant := true, aware := Instant.at ⟨2027, 3, 3⟩ 22,
    initial := some (Instant.at ⟨2027, 3, 4⟩ 21), report := some ⟨2027, 4, 2⟩,
    affectedStates := [.germany, .austria] }
#guard attack.initialOnTime && attack.reportOnTime
-- Initial notification at 23:00 the next day: too late, unless operationally unable.
#guard !({ attack with initial := some (Instant.at ⟨2027, 3, 4⟩ 23) } : Incident).initialOnTime
#guard ({ attack with initial := some (Instant.at ⟨2027, 3, 4⟩ 23), operationallyUnable := true } :
  Incident).initialOnTime
-- Detailed report on 5 April 2027: more than one month after 4 March.
#guard !({ attack with report := some ⟨2027, 4, 5⟩ } : Incident).reportOnTime
-- Two States affected: no Commission notification; six (counting duplicates once) triggers it.
#guard !attack.commissionNotified
#guard ({ attack with affectedStates :=
  [.germany, .austria, .czechia, .poland, .slovakia, .hungary, .germany] } : Incident).commissionNotified
#guard !({ attack with affectedStates :=
  [.germany, .austria, .czechia, .poland, .slovakia, .germany] } : Incident).commissionNotified

-- Art. 17: a gas TSO serving seven Member States, notified by the Commission on 1 June 2027.
def gasTso : EuropeanCandidate :=
  { identified := true,
    servedStates := [.germany, .netherlands, .belgium, .france, .luxembourg, .austria, .czechia],
    commissionNotification := some ⟨2027, 6, 1⟩ }
#guard gasTso.mustInform
#guard !gasTso.chapter4Applies ⟨2027, 5, 31⟩ && gasTso.chapter4Applies ⟨2027, 6, 1⟩
-- Five Member States only: no particular European significance.
#guard !({ gasTso with servedStates := [.germany, .netherlands, .belgium, .france, .luxembourg] } :
  EuropeanCandidate).chapter4Applies ⟨2027, 6, 1⟩

-- Art. 18: missions requested by the identifying State are compulsory; others need its consent.
#guard missionRequired .identifyingState false
#guard !missionRequired .servedState false && missionRequired .commission true
#guard missionReportDeadline ⟨2027, 9, 30⟩ == ⟨2027, 12, 30⟩

end CER

/-! ## SAFE (Regulation (EU) 2025/1106) -/

section SAFETests
open EuLaw.Security.SAFE

/-- Maximum loans of the Council implementing decisions (cents), Italy as amended by 2026/2606. -/
def loans : List (String × Nat) :=
  [("Romania", 1668005539400), ("Portugal", 584117933200), ("Spain", 100000000000),
   ("Estonia", 234389700000), ("Greece", 78766928300), ("Finland", 100000000000),
   ("Italy", 800095800000), ("Latvia", 349787000000), ("Poland", 4373410080500),
   ("Lithuania", 637548700000), ("Slovakia", 231667436100), ("Croatia", 170000000000),
   ("Denmark", 4679682200), ("Bulgaria", 326170000000), ("Belgium", 834002769800),
   ("Cyprus", 118150392400), ("France", 1509094114400), ("Czechia", 206000000000),
   ("Hungary", 540564410840)]

def amounts : List Nat := loans.map (·.2)

-- Arts. 6 and 13: EUR 128.66 billion committed; the three largest (Poland, Romania, France)
-- hold EUR 75.5 billion, under the EUR 90 billion cap.
#guard sum amounts == 12866450487140
#guard topThree amounts == 4373410080500 + 1668005539400 + 1509094114400
#guard portfolioOk amounts
-- Italy's original EUR 14.9 billion (Decision 2026/410) would also have fitted.
#guard portfolioOk (1490000000000 :: (amounts.filter (· != 800095800000)))

-- Art. 11(1): the pre-financing amounts of the decisions are exactly 15 %.
#guard prefinancingAllowed 1668005539400 250200830910    -- Romania
#guard prefinancingAllowed 4373410080500 656011512075    -- Poland
#guard prefinancingAllowed 540564410840 81084661626      -- Hungary
#guard prefinancingAllowed 4679682200 701952330          -- Denmark
#guard !prefinancingAllowed 4373410080500 656011512076   -- one cent more is too much

-- Art. 8(6): Hungary, proposal COM(2026) 598 of 28 October 2026, decided 19 November 2026:
-- within four weeks; Italy's amendment, proposal of 12 October 2026, decided 17 November 2026:
-- 36 days, beyond the target ("as a rule": not unlawful).
#guard councilOnTarget ⟨2026, 10, 28⟩ ⟨2026, 11, 19⟩
#guard !councilOnTarget ⟨2026, 10, 12⟩ ⟨2026, 11, 17⟩
#guard decisionTimely ⟨2026, 11, 19⟩ && !decisionTimely ⟨2027, 7, 1⟩

-- Art. 12: request on 15 January 2027, assessed by 15 March 2027; payments until end 2030.
#guard assessmentDeadline ⟨2027, 1, 15⟩ == ⟨2027, 3, 15⟩
#guard observationsDeadline ⟨2027, 3, 15⟩ == ⟨2027, 4, 15⟩
#guard paymentPossible ⟨2030, 12, 31⟩ && !paymentPossible ⟨2031, 1, 1⟩
#guard requestsAllowed 2 && !requestsAllowed 3

-- Art. 2(3) and 4(3): Poland and Lithuania buying air defence together; Poland alone with a
-- contract signed on 15 May 2026 (eligible) or on 1 June 2026 (not).
#guard formatEligible [.memberState true, .memberState false] ⟨2026, 9, 1⟩
#guard formatEligible [.memberState true] ⟨2026, 5, 15⟩
#guard !formatEligible [.memberState true] ⟨2026, 6, 1⟩
#guard formatEligible [.memberState true, .eeaEfta, .sdpPartner] ⟨2027, 1, 1⟩
#guard !formatEligible [.memberState false, .ukraine] ⟨2026, 1, 1⟩

-- Art. 16: an ammunition contract with a German contractor, 30 % of components from
-- the United States, no involved non-EU subcontractor.
def shells : Procurement :=
  { category := .one, contractor := { seat := .associated },
    nonAssociatedComponentCost := 30_000_000_00, totalComponentCost := 100_000_000_00 }
#guard shells.eligible
-- 36 % non-associated components: ineligible.
#guard !({ shells with nonAssociatedComponentCost := 36_000_000_00 } : Procurement).eligible
-- Art. 16(5): a Union subsidiary of a US group, screened under Regulation 2019/452: eligible.
def usSubsidiary : Undertaking :=
  { seat := .associated, foreignControlled := true, screenedOrGuarantees := true }
#guard ({ shells with contractor := usSubsidiary } : Procurement).eligible
#guard !({ shells with contractor := { usSubsidiary with screenedOrGuarantees := false } } :
  Procurement).eligible
-- Art. 16(4): a UK subcontractor with 25 % of the value and a pre-2025 contract: eligible;
-- with 40 %: ineligible; with 10 %: not an involved subcontractor.
def ukSub (bp : Nat) : Subcontractor :=
  { undertaking := { seat := .otherThirdCountry }, shareBp := bp, priorContract := true }
#guard ({ shells with subcontractors := [ukSub 2500] } : Procurement).eligible
#guard !({ shells with subcontractors := [ukSub 4000] } : Procurement).eligible
#guard ({ shells with subcontractors := [{ ukSub 1000 with priorContract := false }] } :
  Procurement).eligible
-- Art. 16(11): a category-two air defence system subject to third-country design restrictions.
#guard !({ shells with category := .two, designAuthority := false } : Procurement).eligible
#guard ({ shells with category := .one, designAuthority := false } : Procurement).eligible
-- Art. 1: categories.
#guard Product.smallDrones.category == .one && Product.largerDrones.category == .two

-- Arts. 19 and 20.
#guard deemedUrgent [.memberState true, .memberState false] && !deemedUrgent [.memberState false]
#guard vatExempt true true && !vatExempt true false

end SAFETests

end EuLaw.Security.Tests
