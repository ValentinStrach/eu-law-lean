import EuLawLean.Aviation.AirportCharges

/-!
# Directive 2009/12/EC: concrete cases

Airports, carriers and figures are hypothetical but realistic; the Luxembourg, Charleroi and Hahn
traffic figures are those pleaded in C-176/09 (para. 19). Amounts in euro cents.
-/

namespace EuLaw.Aviation.AirportCharges.Tests

open EuLaw.Time
open EuLaw.Aviation.AirportCharges

-- Art. 1(2), C-176/09: Luxembourg-Findel, 1.7 million passengers, is the only commercial
-- airport of Luxembourg and is covered as the largest airport of the Member State.
def findel : Airport := { name := "Findel", passengers := 1700000 }
#guard inScope [findel] findel
#guard !findel.overThreshold

-- Art. 1(2): Charleroi (2.9 million) is not the largest Belgian airport and is below the
-- threshold; the national hub is covered by the threshold.
def brusselsHub : Airport := { name := "Hub", passengers := 26000000 }
def charleroi : Airport := { name := "Charleroi", passengers := 2900000 }
def belgium : List Airport := [brusselsHub, charleroi]
#guard (covered belgium).map (·.name) == ["Hub"]
#guard !inScope belgium charleroi

-- Art. 1(2), Assumption 1: exactly five million is not "over five million".
def fiveM : Airport := { name := "Five", passengers := 5000000 }
def fiveM1 : Airport := { name := "FiveOne", passengers := 5000001 }
#guard !inScope [brusselsHub, fiveM] fiveM
#guard inScope [brusselsHub, fiveM1] fiveM1

-- Art. 1(2): two airports above the threshold in one Member State are both covered.
def hubA : Airport := { name := "A", passengers := 40000000 }
def hubB : Airport := { name := "B", passengers := 12000000 }
def regional : Airport := { name := "R", passengers := 900000 }
#guard (covered [hubA, hubB, regional]).map (·.name) == ["A", "B"]

-- Art. 1(2), counterexample: scope is NOT monotone in the other airports' traffic. With 3 and
-- 2 million, the first is covered; when the second grows to 4 million, the first drops out.
def first : Airport := { name := "First", passengers := 3000000 }
def second : Airport := { name := "Second", passengers := 2000000 }
def secondGrown : Airport := { second with passengers := 4000000 }
#guard inScope [first, second] first
#guard !inScope [first, secondGrown] first
#guard inScope [first, secondGrown] secondGrown

-- Art. 1(2), Assumption 2: ties at the top are all covered.
def twinA : Airport := { name := "TwinA", passengers := 2500000 }
def twinB : Airport := { name := "TwinB", passengers := 2500000 }
#guard (covered [twinA, twinB]).length == 2

-- Art. 1(2): an airport closed to commercial traffic is neither covered nor counted.
def military : Airport := { name := "Base", passengers := 3000000, commercial := false }
def civil : Airport := { name := "Civil", passengers := 800000 }
#guard (covered [military, civil]).map (·.name) == ["Civil"]

-- Art. 1(2): an airport outside the Treaty territory is not covered.
def overseas : Airport := { name := "OCT", passengers := 6000000, treatyTerritory := false }
#guard !inScope [overseas] overseas

-- Art. 1(4) and Art. 2(4): a landing charge is governed; ramp-handling and PRM charges and car
-- park fees are not.
def landingFee : Levy :=
  { forManagingBody := true, paidByUsers := true, exclusivelyProvided := true, purpose := .landing }
def rampFee : Levy := { landingFee with excluded := some (.groundhandling .rampHandling) }
def prmFee : Levy := { landingFee with purpose := .passengerProcessing, excluded := some .reducedMobility }
def carPark : Levy := { landingFee with purpose := .other }
def thirdPartyFee : Levy := { landingFee with exclusivelyProvided := false }
#guard landingFee.governed
#guard !rampFee.governed
#guard !prmFee.governed
#guard !carPark.governed
#guard !thirdPartyFee.governed

-- Art. 2(3) and Art. 6(2), C-680/24 point 1: a carrier operating only charter flights in summer
-- is an airport user and must be consulted.
def legacy : User := { name := "Legacy", carriesByAir := true }
def lowCost : User := { name := "LowCost", carriesByAir := true }
def charter : User := { name := "Charter", carriesByAir := true, regular := false }
def caterer : User := { name := "Caterer", carriesByAir := false }
def users : List User := [legacy, lowCost, charter, caterer]
#guard regularOnly users == ["Legacy", "LowCost"]
#guard !consultationComplete users (regularOnly users)
#guard consultationComplete users ["Legacy", "LowCost", "Charter"]
-- C-680/24 point 2: under a mandatory approval procedure the authority consults the charter.
#guard (authorityMustConsult users (regularOnly users)).map (·.name) == ["Charter"]

-- Art. 3 and Art. 10(1): a standard tier and a premium terminal; a noise modulation.
def standard : Tier := { name := "Standard" }
def premium : Tier := { name := "Premium" }
def noisy : Modulation :=
  { label := "Noise", publicInterest := true, relevant := true, objective := true,
    transparent := true }
def secret : Modulation := { noisy with label := "Secret", transparent := false }
def c1 : Charge := { user := "Legacy", tier := standard, amount := 1250 }
def c2 : Charge := { user := "LowCost", tier := standard, amount := 1250 }
def c3 : Charge := { user := "Legacy", tier := premium, amount := 2100 }
def c4 : Charge := { user := "Charter", tier := standard, modulation := some noisy, amount := 1600 }
#guard nonDiscriminatory [c1, c2, c3, c4]
-- Art. 3: a cheaper rate for one user on the same basis is discrimination.
def c2cheap : Charge := { c2 with amount := 1100 }
#guard !nonDiscriminatory [c1, c2cheap]
-- C-379/18 point 1: a rate agreed bilaterally below the approved level.
def c2bilateral : Charge := { c2 with amount := 1100, bilateral := true }
#guard !nonDiscriminatory [c1, c2bilateral]
-- Art. 3: a modulation on non-transparent criteria.
def c4secret : Charge := { c4 with modulation := some secret }
#guard !nonDiscriminatory [c1, c4secret]
-- Art. 10(1): a tier without any justification.
def arbitrary : Tier := { name := "Arbitrary", qualityScopeCost := false }
#guard !nonDiscriminatory [{ c3 with tier := arbitrary }]

-- Art. 10(2): eight carriers want the dedicated low-cost pier, which has room for five.
def pier : AccessRule := { applicants := 8, capacity := 5, criteriaSound := true }
#guard pier.lawful
#guard !({ pier with endorsementRequired := true } : AccessRule).lawful
#guard ({ pier with endorsementRequired := true, endorsed := true } : AccessRule).lawful
#guard ({ applicants := 3, capacity := 5, criteriaSound := false } : AccessRule).lawful

-- Art. 4 and Art. 5: an airport network and a city system.
def network : CommonSystem :=
  { allowed := true, transparent := true, designatedNetwork := true, sameManagingBody := true }
def citySystem : CommonSystem :=
  { allowed := true, transparent := true, sameConurbation := true, commissionInformed := true,
    eachArt7Compliant := true }
#guard network.lawful
#guard citySystem.lawful
#guard !({ citySystem with commissionInformed := false } : CommonSystem).lawful
#guard !({ network with sameManagingBody := false } : CommonSystem).lawful

-- Art. 7: complete information packages.
def mgrInfo : ManagerInfo := ⟨true, true, true, true, true, true, true, true⟩
#guard mgrInfo.complete
#guard !({ mgrInfo with publicFinancing := false } : ManagerInfo).complete
#guard (UserInfo.mk true true true true).complete

-- Art. 6(1): last consultation on 10 March 2026.
#guard nextDue ⟨2026, 3, 10⟩ .annual none = ⟨2027, 3, 10⟩
#guard nextDue ⟨2026, 3, 10⟩ .annual (some 6) = ⟨2026, 9, 10⟩
#guard nextDue ⟨2026, 3, 10⟩ (.agreedInterval 18) none = ⟨2027, 9, 10⟩
#guard nextDue ⟨2026, 3, 10⟩ (.multiAnnual ⟨2028, 3, 1⟩) (some 24) = ⟨2028, 3, 1⟩

-- Art. 6(2): new charges from 1 April 2027.
def change : Change :=
  { proposed := ⟨2026, 11, 30⟩, published := ⟨2027, 1, 29⟩, entryIntoForce := ⟨2027, 4, 1⟩,
    justified := true }
#guard change.compliant
-- A proposal on 2 December 2026 gives less than four months.
#guard !({ change with proposed := ⟨2026, 12, 2⟩ } : Change).noticeOk
#guard ({ change with proposed := ⟨2026, 12, 2⟩, exceptional := true } : Change).noticeOk
-- Publication on 15 February 2027 is late unless a reason is recorded.
#guard !({ change with published := ⟨2027, 2, 15⟩ } : Change).compliant
#guard ({ change with published := ⟨2027, 2, 15⟩, latePublicationJustified := true } : Change).compliant
-- No agreement and no justification against the users' views.
#guard !({ change with justified := false } : Change).compliant
#guard ({ change with justified := false, agreed := true } : Change).compliant

-- Art. 6(4) and Art. 11(7): a disagreement brought on Tuesday 30 June 2026.
def june30 : Date := ⟨2026, 6, 30⟩
#guard Date.ofDays (interimDeadline [] june30) = ⟨2026, 7, 28⟩
#guard Date.ofDays (finalDeadline [] june30 false) = ⟨2026, 10, 30⟩
#guard Date.ofDays (finalDeadline [] june30 true) = ⟨2026, 12, 30⟩
-- Deadlines in order on this case.
#guard interimDeadline [] june30 < finalDeadline [] june30 false
-- Assumption 6: brought on Saturday 31 October 2026, four months end on Sunday 28 February 2027
-- and roll to Monday 1 March; six months end on Friday 30 April 2027, whereas two months after
-- the four-month day would give 28 April.
def oct31 : Date := ⟨2026, 10, 31⟩
#guard Date.ofDays (finalDeadline [] oct31 false) = ⟨2027, 3, 1⟩
#guard Date.ofDays (finalDeadline [] oct31 true) = ⟨2027, 4, 30⟩
#guard (oct31.addMonths 4).addMonths 2 = ⟨2027, 4, 28⟩
#guard (oct31.addMonths 4).addMonths 2 ≠ oct31.addMonths 6

-- Art. 11(7): the final decision on 15 December 2026 is in time only with a lawful extension.
def referral : Referral := { brought := june30, finalDecision := some ⟨2026, 12, 15⟩ }
#guard !referral.finalInTime []
#guard !({ referral with extended := true } : Referral).finalInTime []
#guard ({ referral with extended := true, exceptional := true } : Referral).finalInTime []
-- Art. 6(4): an interim decision is needed; not if the final decision comes within four weeks.
#guard referral.interimNeeded []
#guard !({ referral with finalDecision := some ⟨2026, 7, 20⟩ } : Referral).interimNeeded []

-- Art. 6(4): charges planned for 1 August 2026 wait for the authority's examination, which
-- comes only on 10 August.
def examined : Referral := { brought := june30, examined := some ⟨2026, 8, 10⟩, allowsEntry := true }
#guard !mayTakeEffect ⟨2026, 8, 1⟩ ⟨2026, 8, 5⟩ (some examined) true
#guard mayTakeEffect ⟨2026, 8, 1⟩ ⟨2026, 8, 10⟩ (some examined) true
#guard mayTakeEffect ⟨2026, 8, 1⟩ ⟨2026, 8, 5⟩ none true
-- Art. 6(5)(a): where the authority approves the charges and the State opted out, no suspension.
#guard !remedyApplies .determinedByAuthority true true
#guard remedyApplies .none true true
def optedOut : Bool := remedyApplies .determinedByAuthority true true
#guard mayTakeEffect ⟨2026, 8, 1⟩ ⟨2026, 8, 5⟩ (some examined) optedOut

-- Art. 11(3): a transport ministry that also exercises the State's shareholding is not
-- independent; a separate regulator is.
def ministry : Authority :=
  { legallyDistinct := true, functionallyIndependent := true, ownershipFunctions := true }
def regulator : Authority := { legallyDistinct := true, functionallyIndependent := true }
#guard !ministry.independent
#guard regulator.compliant
#guard delegationLawful regulator true true
#guard !delegationLawful ministry true true

-- Art. 11(5), C-204/23: a turnover-based contribution, also on foreign carriers.
def contribution : FundingCharge :=
  { proportionate := true, nonDiscriminatory := true, onNonEstablished := true }
#guard contribution.allowed
#guard !({ contribution with nonDiscriminatory := false } : FundingCharge).allowed

-- Art. 11(6)(b) and C-379/18 point 2.
#guard !complaintAdmissible true false
#guard ReviewRoute.directChallenge.adequate
#guard !ReviewRoute.civilInequityOnly.adequate

-- Art. 8: consultation one week before the masterplan is finalised; not on the same day.
#guard infrastructureConsulted ⟨2026, 5, 4⟩ ⟨2026, 5, 11⟩
#guard !infrastructureConsulted ⟨2026, 5, 11⟩ ⟨2026, 5, 11⟩

-- Art. 9(2).
#guard (ServiceLevelAgreement.mk true true true).wellFormed

-- Arts. 12 to 14.
#guard inForce = ⟨2009, 3, 15⟩
#guard inForce < transpositionDeadline
#guard transpositionDeadline < reportDeadline

end EuLaw.Aviation.AirportCharges.Tests
