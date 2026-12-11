import EuLawLean.Fisheries.Mediterranean

/-!
# Tests for Regulation (EC) No 1967/2006 (Mediterranean management measures)

Realistic cases for `EuLaw.Fisheries.Mediterranean`. Distances in metres, depths in metres,
lengths in centimetres; vessels, areas and catches are illustrative.
-/

namespace EuLaw.Fisheries.Mediterranean.Tests

open EuLaw.Time EuLaw.Fisheries.Mediterranean

-- Art. 1: scope (Gulf of Lion trawler; Spanish vessel off Algeria; Atlantic off Cadiz;
-- scientific survey; marketing in Rome of fish caught off Sicily)
def gulfOfLion : Activity := ⟨true, 240, true, true, true, false, false⟩
def offAlgeria : Activity := ⟨true, 60, false, true, true, false, false⟩
def offCadiz : Activity := ⟨false, -380, true, true, true, false, false⟩
def survey : Activity := ⟨true, 240, true, true, true, false, true⟩
def thirdCountryInHighSeas : Activity := ⟨true, 900, false, false, false, false, false⟩
def romeMarket : Activity := ⟨false, 750, false, false, false, true, false⟩
#guard gulfOfLion.inScope
#guard offAlgeria.inScope
#guard !offCadiz.inScope
#guard !survey.inScope
#guard !thirdCountryInHighSeas.inScope
#guard romeMarket.inScope
#guard eastOfLimit (-335)
#guard !eastOfLimit (-336)

-- Art. 2: gear classes
#guard Gear.bottomTrawl.isTowed
#guard Gear.hydraulicDredge.isTowed
#guard !Gear.handDredge.isTowed
#guard !Gear.trollLine.isTowed
#guard Gear.shoreSeine.isTowedNet
#guard Gear.combinedBottomSetNet.isBottomSetNet

-- Art. 4: habitats
def trawlOnPosidonia : HabitatUse := { habitat := .seagrass true, gear := .bottomTrawl }
def purseSeineOnSeagrassPlan : HabitatUse :=
  { habitat := .seagrass true, gear := .purseSeine, notTouchingSeagrass := true, planAuthorised := true }
def purseSeineTouching : HabitatUse :=
  { habitat := .seagrass true, gear := .purseSeine, notTouchingSeagrass := false, planAuthorised := true }
def dredgeOnMaerl : HabitatUse := { habitat := .maerl, gear := .boatDredge }
def purseSeineOnCoralligenous : HabitatUse := { habitat := .coralligenous, gear := .purseSeine }
def longlineOnPosidonia : HabitatUse := { habitat := .seagrass true, gear := .bottomSetLongline }
#guard trawlOnPosidonia.prohibited
#guard !purseSeineOnSeagrassPlan.prohibited
#guard purseSeineTouching.prohibited
#guard dredgeOnMaerl.prohibited
#guard !purseSeineOnCoralligenous.prohibited
#guard !longlineOnPosidonia.prohibited

-- Art. 4(5): a 10 m, 80 kW gangui-type trawler under an Art. 19 plan
def ganguiOk : PosidoniaDerogation := ⟨1000, 80, true, true, true, 3000, 900, 20000, 1500⟩
def ganguiTooMuch : PosidoniaDerogation := ⟨1000, 80, true, true, true, 3000, 1000, 20000, 1500⟩
def ganguiTooBig : PosidoniaDerogation := ⟨1250, 80, true, true, true, 3000, 900, 20000, 1500⟩
def ganguiUse : HabitatUse := { habitat := .seagrass true, gear := .bottomTrawl, posidonia := some ganguiOk }
#guard ganguiOk.conditionsMet
#guard !ganguiTooMuch.conditionsMet
#guard !ganguiTooBig.conditionsMet
#guard !ganguiUse.prohibited
#guard ({ ganguiUse with habitat := .seagrass false } : HabitatUse).prohibited
#guard !specialPermitMayBeReissued true
#guard firstReportInTime ⟨2009, 7, 30⟩
#guard !firstReportInTime ⟨2009, 7, 31⟩

-- Arts. 5 to 7: fishing protected areas; two years from 21 December 2006 end on Sunday
-- 21 December 2008, so the period runs to Monday 22 December 2008
#guard art5InTime ⟨2007, 12, 30⟩
#guard !art5InTime ⟨2007, 12, 31⟩
#guard designationDeadline [] == ⟨2008, 12, 22⟩
def fpaOk : NationalArea := ⟨⟨2008, 12, 22⟩, true, true, true, true, true⟩
def fpaLate : NationalArea := ⟨⟨2009, 2, 1⟩, true, true, true, true, true⟩
def fpaNoConsult : NationalArea := ⟨⟨2008, 6, 1⟩, true, true, true, true, false⟩
def fpaLaterRound : NationalArea := ⟨⟨2015, 5, 4⟩, false, true, true, false, false⟩
#guard fpaOk.compliant []
#guard !fpaLate.compliant []
#guard !fpaNoConsult.compliant []
#guard fpaLaterRound.compliant []

-- Art. 13: distances (1 nautical mile = 1 852 m)
def day : Date := ⟨2026, 3, 2⟩
def early : Date := ⟨2007, 6, 1⟩
-- bottom trawl 2 nm out at 40 m: inside 3 nm and the 50 m isobath
#guard !({ gear := .bottomTrawl, pos := ⟨3704, 40⟩, date := day } : GearUse).lawful
-- 2 nm out at 80 m: beyond the isobath, beyond 1.5 nm
#guard ({ gear := .bottomTrawl, pos := ⟨3704, 80⟩, date := day } : GearUse).lawful
-- 1 nm out at 80 m: inside 1.5 nm
#guard !({ gear := .bottomTrawl, pos := ⟨1852, 80⟩, date := day } : GearUse).lawful
-- the same in June 2007 (Art. 13(6) transitional derogation, deeper than 50 m)
#guard ({ gear := .bottomTrawl, pos := ⟨1852, 80⟩, date := early } : GearUse).lawful
-- exactly 50 m deep is not "greater than the 50 metres isobath"
#guard !({ gear := .bottomTrawl, pos := ⟨1852, 50⟩, date := early } : GearUse).lawful
-- Art. 13(11): 1 nm out at 60 m with the coastal trawl derogation
def coastalOk : CoastalTrawl := ⟨true, true, true, true, true⟩
#guard ({ gear := .bottomTrawl, pos := ⟨1852, 60⟩, date := day, coastalTrawl := some coastalOk } : GearUse).lawful
#guard !({ gear := .bottomTrawl, pos := ⟨1200, 60⟩, date := day, coastalTrawl := some coastalOk } : GearUse).lawful
#guard !({ gear := .bottomTrawl, pos := ⟨1852, 45⟩, date := day, coastalTrawl := some coastalOk } : GearUse).lawful
-- boundaries: 3 nm is 5 556 m, 1.5 nm is 2 778 m, 0.3 nm is 555.6 m
#guard within limit3nm ⟨5555, 0⟩
#guard !within limit3nm ⟨5556, 0⟩
#guard within limit0_3nm ⟨555, 0⟩
#guard !within limit0_3nm ⟨556, 0⟩
-- Art. 13(1) second subparagraph and Art. 20: clam dredge 1 km out at 6 m
def clamOk : Catch := ⟨900, 100, 0, 0⟩
def clamBad : Catch := ⟨800, 150, 0, 0⟩
def clamTranship : Catch := ⟨800, 100, 0, 60⟩
#guard clamOk.dredgeConditionMet
#guard !clamBad.dredgeConditionMet
#guard !clamTranship.dredgeConditionMet
#guard ({ gear := .hydraulicDredge, pos := ⟨1000, 6⟩, date := day, haul := clamOk } : GearUse).lawful
#guard !({ gear := .hydraulicDredge, pos := ⟨1000, 6⟩, date := day, haul := clamBad } : GearUse).lawful
#guard !({ gear := .hydraulicDredge, pos := ⟨400, 4⟩, date := day, haul := clamOk } : GearUse).lawful
-- mechanised dredges are not in the 0.3 nm rule of Art. 13(2)
#guard ({ gear := .mechanisedDredge, pos := ⟨400, 4⟩, date := day, haul := clamOk } : GearUse).lawful
-- Art. 13(3): purse seine with a 120 m drop
#guard ({ gear := .purseSeine, pos := ⟨2000, 90⟩, date := day, dropM := 120 } : GearUse).lawful
#guard !({ gear := .purseSeine, pos := ⟨2000, 80⟩, date := day, dropM := 120 } : GearUse).lawful
#guard !({ gear := .purseSeine, pos := ⟨250, 40⟩, date := day, dropM := 50 } : GearUse).lawful
#guard ({ gear := .purseSeine, pos := ⟨250, 40⟩, date := early, dropM := 50 } : GearUse).lawful
#guard !({ gear := .purseSeine, pos := ⟨250, 20⟩, date := early, dropM := 20 } : GearUse).lawful
-- Art. 13(4): sponge dredge
#guard !({ gear := .boatDredge, pos := ⟨5000, 45⟩, date := day, spongeFishing := true, haul := ⟨0, 10, 0, 0⟩ } : GearUse).lawful
#guard ({ gear := .boatDredge, pos := ⟨6000, 70⟩, date := day, spongeFishing := true, haul := ⟨0, 10, 0, 0⟩ } : GearUse).lawful
-- Art. 13(5) and (9): Commission derogation
def derogOk : Art13Derogation := ⟨true, true, true, true, true, true, true, 8, true, true, true, true, false⟩
def derogNew : Art13Derogation := ⟨true, true, true, true, true, true, true, 5, true, true, true, true, false⟩
#guard derogOk.valid
#guard !derogNew.valid
#guard ({ gear := .bottomTrawl, pos := ⟨1000, 30⟩, date := day, derogation := some derogOk } : GearUse).lawful
#guard !({ gear := .bottomTrawl, pos := ⟨1000, 30⟩, date := day, derogation := some derogNew } : GearUse).lawful
-- Art. 13(10): fishery under an Art. 4(5) derogation
#guard ({ gear := .bottomTrawl, pos := ⟨1000, 30⟩, date := day, posidoniaFishery := true } : GearUse).lawful
-- other gears: trammel net close inshore
#guard ({ gear := .trammelNet, pos := ⟨100, 5⟩, date := day } : GearUse).lawful

-- Arts. 14a, 15a and 29a: delegation from 1 June 2015 to 31 May 2020
#guard delegationEnd == ⟨2020, 6, 1⟩
#guard empowermentAvailable ⟨2018, 1, 10⟩ true
#guard !empowermentAvailable ⟨2018, 1, 10⟩ false
#guard !empowermentAvailable ⟨2020, 6, 1⟩ true
#guard !empowermentAvailable ⟨2015, 5, 31⟩ true
#guard revocationEffective ⟨2019, 3, 8⟩ none == ⟨2019, 3, 9⟩
#guard revocationEffective ⟨2019, 3, 8⟩ (some ⟨2019, 4, 1⟩) == ⟨2019, 4, 1⟩
-- objection period: notified Wednesday 3 February 2016, two months end on Sunday 3 April 2016
#guard objectionPeriodEnd [] ⟨2016, 2, 3⟩ false == ⟨2016, 4, 4⟩
#guard objectionPeriodEnd [] ⟨2016, 2, 3⟩ true == ⟨2016, 6, 3⟩
#guard !delegatedActMayEnter [] ⟨2016, 2, 3⟩ ⟨2016, 4, 4⟩ false false false
#guard delegatedActMayEnter [] ⟨2016, 2, 3⟩ ⟨2016, 4, 5⟩ false false false
#guard delegatedActMayEnter [] ⟨2016, 2, 3⟩ ⟨2016, 3, 1⟩ false false true
-- Art. 15a and Art. 2(18): hake of 18 cm is an unintended catch; 21 cm is not
def withSize : LandingObligation.Species := ⟨false, true⟩
#guard unintendedCatch .hake withSize false [(.totalLength, 180)]
#guard !unintendedCatch .hake withSize false [(.totalLength, 210)]
#guard !unintendedCatch .hake withSize true [(.totalLength, 180)]
#guard unintendedCatch .norwayLobster withSize false [(.carapaceLength, 18)]

-- Art. 17: leisure fisheries
#guard leisureProhibited .trammelNet false
#guard leisureProhibited .otherSurroundingNet false
#guard leisureProhibited .surfaceLongline true
#guard !leisureProhibited .surfaceLongline false
#guard !leisureProhibited .other false
#guard leisureSeparateRecording true

-- Art. 18: Union plans; reply to a suggestion received on Monday 16 March 2026
#guard (PlanMeasure.vmsExtension 1200).admissible false false
#guard !(PlanMeasure.vmsExtension 1600).admissible false false
#guard !(PlanMeasure.technical true).admissible true false
#guard (PlanMeasure.technical true).admissible true true
#guard replyDeadline [] ⟨2026, 3, 16⟩ == ⟨2026, 6, 16⟩
#guard specialPermitRequired 1500 false
#guard !specialPermitRequired 900 false
#guard specialPermitRequired 900 true
#guard annualRevisionMet [2024, 2025, 2026] 2026

-- Art. 19: national plans
#guard Gear.purseSeine.art19
#guard !Gear.trammelNet.art19
def planFirst : NationalPlan := ⟨true, ⟨2007, 12, 20⟩, ⟨2007, 9, 28⟩, ⟨2008, 1, 1⟩, [.selectivity], false, false⟩
def planLateNotice : NationalPlan := ⟨true, ⟨2007, 12, 20⟩, ⟨2007, 10, 15⟩, ⟨2008, 1, 1⟩, [], false, false⟩
def planLater : NationalPlan := ⟨false, ⟨2025, 1, 10⟩, ⟨2025, 1, 15⟩, ⟨2025, 7, 15⟩, [.effort, .discards], true, true⟩
def planShortNotice : NationalPlan := ⟨false, ⟨2025, 1, 10⟩, ⟨2025, 1, 16⟩, ⟨2025, 7, 15⟩, [], false, false⟩
def planNoConsult : NationalPlan := ⟨false, ⟨2025, 1, 10⟩, ⟨2025, 1, 15⟩, ⟨2025, 7, 15⟩, [], true, false⟩
#guard planFirst.compliant
#guard !planLateNotice.compliant
#guard planLater.compliant
#guard !planShortNotice.compliant
#guard !planNoConsult.compliant

-- Arts. 22 and 23: designated ports and logbook
#guard !landingLawful .bottomTrawl false
#guard landingLawful .bottomTrawl true
#guard landingLawful .trammelNet false
#guard landingLawful .mechanisedDredge false
#guard mustRecord false 16
#guard !mustRecord false 15
#guard !mustRecord true 40
#guard mustRecord true 51

-- Art. 26: Malta 25-mile zone
def smallNetter : MaltaVessel := { loaCm := 1100, gear := .trammelNet }
def trawler20m : MaltaVessel :=
  { loaCm := 2000, gear := .bottomTrawl, permitAndListed := true, annexVArea := true, depthM := 150, powerKw := 180 }
def trawlerStrong : MaltaVessel := { trawler20m with powerKw := 300 }
def trawlerStrongDeep : MaltaVessel := { trawlerStrong with depthM := 250 }
def trawlerOutsideArea : MaltaVessel := { trawler20m with annexVArea := false }
def bigLongliner : MaltaVessel := { loaCm := 2200, gear := .surfaceLongline, permitAndListed := true }
def smallTrawler : MaltaVessel := { loaCm := 1100, gear := .bottomTrawl }
#guard smallNetter.access
#guard trawler20m.access
#guard !trawlerStrong.access
#guard trawlerStrongDeep.access
#guard !trawlerOutsideArea.access
#guard bigLongliner.access
#guard !smallTrawler.access
#guard effortCeilingMet 1900 80000 4000
#guard !effortCeilingMet 1951 80000 4000
#guard surplusKw trawlerCeilingKw == 1200
-- ceiling lowered to 4 000 kW: 3 000 kW fished in 2000-2001, 1 500 kW at another time
#guard priorityAllocation 4000 3000 1500 == (3000, 1000, 0)
#guard priorityAllocation 4000 2500 1000 == (2500, 1000, 500)
#guard mustSignalEntryExit false

-- Art. 27: dolphinfish
#guard dolphinfishVesselsLawful 130
#guard !dolphinfishVesselsLawful 131
#guard fadAllocationBy 2026 == ⟨2026, 6, 30⟩
#guard !fadLineAllowed false true
#guard fadLineAllowed false false
#guard fadLineAllowed true true

-- Arts. 28 to 32
#guard procedureFor .annexAmendment == .committee30_3
#guard procedureFor .discardPlan == .delegatedAct
#guard correlation .art8a == ["Art. 26"]
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 30)) == ⟨2007, 1, 29⟩

end EuLaw.Fisheries.Mediterranean.Tests

namespace EuLaw.Fisheries.Mediterranean.Tests

open EuLaw.Fisheries.Mediterranean

-- Annex I: a 40 mm square mesh bottom trawl with a 120 mm strengthening bag
def rigOk : TrawlRigging :=
  { bottomTrawl := true, squareMeshCodend := true, bodyRearCircumference := 9000,
    codendFrontCircumference := 3000, codendMeshMm := 40, strengtheningBag := some (120, 4000),
    codendCircumference := 3000, lacingRope := some (700), codendTwine := 30, maxTwine := 50 }
def rigSmallBag : TrawlRigging := { rigOk with strengtheningBag := some (100, 4000) }
def rigTightBag : TrawlRigging := { rigOk with strengtheningBag := some (120, 3800) }
def rigNarrowBody : TrawlRigging := { rigOk with bodyRearCircumference := 5000 }
def rigThick : TrawlRigging := { rigOk with codendTwine := 32 }
def rigShortRope : TrawlRigging := { rigOk with lacingRope := some 500 }
#guard rigOk.compliant
#guard !rigSmallBag.compliant
#guard !rigTightBag.compliant
#guard !rigNarrowBody.compliant
#guard !rigThick.compliant
#guard !rigShortRope.compliant
#guard ({ rigOk with codendMeshMm := 60, strengtheningBag := some (100, 4000) } : TrawlRigging).compliant

end EuLaw.Fisheries.Mediterranean.Tests
