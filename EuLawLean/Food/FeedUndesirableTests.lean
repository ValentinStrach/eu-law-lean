import EuLawLean.Food.FeedUndesirable

/-!
# Tests for Directive 2002/32/EC (undesirable substances in animal feed)

Realistic cases for Arts. 2 to 10a, 10b, 13 to 16 and the modelled rows of Annexes I and II.
-/

namespace EuLaw.Food.FeedUndesirableTests

open EuLaw.Time EuLaw.Food.FeedUndesirable

-- Arts. 14 to 16: in force 30 May 2002, transposition by 30 April 2003, application and repeal
-- of Directive 1999/29/EC on 1 August 2003.
#guard entryIntoForce == ⟨2002, 5, 30⟩
#guard application == ⟨2003, 8, 1⟩ && repealOf1999_29 == application

-- Art. 10a(2): first period ends 26 July 2024, report by 26 October 2023, opposition to the
-- tacit extension by 26 April 2024; the second period ends 26 July 2029.
#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDue == ⟨2023, 10, 26⟩
#guard extensionOppositionDeadline 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩

-- Art. 10a(6): an act notified on 31 January 2024 can be objected to until 31 March 2024, or
-- 31 May 2024 if the period is extended.
#guard objectionPeriodEnd ⟨2024, 1, 31⟩ false == ⟨2024, 3, 31⟩
#guard objectionPeriodEnd ⟨2024, 1, 31⟩ true == ⟨2024, 5, 31⟩

-- Art. 10b: an urgent act applies at once and falls on objection.
#guard delegatedActInForce ⟨.urgency, false, false, false⟩
#guard !delegatedActInForce ⟨.urgency, false, false, true⟩
#guard delegatedActInForce ⟨.ordinary, false, true, false⟩

-- Art. 2(k): giving feed away to a neighbour is circulation; feeding one's own herd is not.
#guard (Dealing.transferToThirdParty true).isCirculation && !Dealing.ownUse.isCirculation

-- Art. 2(l): salmonella is a pathogen, not an undesirable substance; lead is one.
#guard !isUndesirable ⟨true, true, true, true⟩
#guard isUndesirable ⟨false, true, true, false⟩

-- Annex I, moisture: hay at 20 % moisture with 28 mg/kg lead is 30,8 mg/kg at 12 %, above the
-- 30 mg/kg forage level; the same reading at 12 % passes; fresh grass at 80 % moisture with
-- 5 mg/kg is 22 mg/kg at 12 % and passes.
#guard leadLevel (.material .forage) == some 30000
#guard !withinLimit .moisture12 28000 2000 30000
#guard withinLimit .moisture12 28000 1200 30000
#guard withinLimit .moisture12 5000 8000 30000

-- Section I, row 1: fishmeal at 20 mg/kg arsenic passes its 25 mg/kg level; seaweed meal at
-- 35 passes its 40; complete feed for pigs at 2,5 fails, for salmon it passes.
def fishmeal : Product := .material (.aquatic .other .compoundFoodProducing)
#guard arsenicLevel fishmeal == some 25000
#guard (Result.complies fishmeal ⟨.arsenic, 20000, 1200⟩)
#guard arsenicLevel (.material .seaweed) == some 40000
#guard !(Result.complies (.complete .pigOther false) ⟨.arsenic, 2500, 1200⟩)
#guard (Result.complies (.complete .fish true) ⟨.arsenic, 2500, 1200⟩)
#guard arsenicLevel (.complete .dog true) == some 10000 && arsenicLevel (.complete .dog false) == some 2000
#guard arsenicLevel (.additive (.traceElement .zincOxide)) == some 100000
#guard arsenicLevel (.additive (.traceElement .cupricSulphatePentahydrate)) == some 50000
#guard arsenicLevel .ironTracer == some 50000 && arsenicLevel .premixture == none
#guard inorganicArsenicCheck (.material .seaweed) && !inorganicArsenicCheck (.material .phosphates)

-- Section I, row 2: cadmium; mineral feed with 6 %, 7 %, 10 % and 12 % phosphorus.
#guard cadmiumMineral 600 == 5000
#guard cadmiumMineral 700 == 5250
#guard cadmiumMineral 1000 == 7500 && cadmiumMineral 1200 == 7500
#guard cadmiumLevel (.material .phosphates) == some 10000
#guard cadmiumLevel (.material .vegetableOther) == some 1000
#guard cadmiumLevel (.material .landAnimalOther) == some 2000
#guard cadmiumLevel (.complete .dairyCattle false) == some 1000
#guard cadmiumLevel (.complete .calf false) == some 500
#guard cadmiumLevel (.complete .cat false) == some 2000
#guard cadmiumLevel (.additive (.traceElement .zincOxide)) == some 30000

-- Section I, row 4: lead.
#guard leadLevel (.material .calciumCarbonate) == some 20000
#guard leadLevel (.material (.yeasts .other)) == some 5000
#guard leadLevel (.additive (.traceElement .zincOxide)) == some 400000
#guard leadLevel (.additive (.binder true)) == some 60000
#guard leadLevel .premixture == some 200000
#guard leadLevel (.complementary (.mineral 500) .pigOther false) == some 15000
#guard leadLevel (.complete .poultryOther false) == some 5000

-- Section I, row 5 and footnote 13: fish for pet food at 0,9 mg/kg mercury, wet sample at
-- 70 % moisture, passes on wet weight; the same fish for pig feed fails at 0,6 (dry basis).
def petFish : Product := .material (.aquatic .other .compoundPetFur)
#guard basis .mercury petFish == .wetWeight
#guard (Result.complies petFish ⟨.mercury, 900, 7000⟩)
#guard !(Result.complies fishmeal ⟨.mercury, 600, 1200⟩)
#guard mercuryLevel (.complete .ornamentalFish false) == some 300
#guard mercuryLevel (.complete .fish false) == some 200
#guard mercuryLevel (.complementary (.mineral 300) .dog false) == some 200
#guard mercuryLevel (.complete .pigOther false) == some 100
#guard mercuryLevel (.additive .other) == none

-- Section II: aflatoxin B1; 6 µg/kg fails for dairy feed, 15 passes for beef cattle feed.
#guard !(Result.complies (.complete .dairyCattle false) ⟨.aflatoxinB1, 6, 1200⟩)
#guard (Result.complies (.complete .cattleOther false) ⟨.aflatoxinB1, 15, 1200⟩)
#guard aflatoxinLevel (.material .vegetableOther) == some 20
#guard aflatoxinLevel (.complete .dog false) == some 10

-- Section III: hydrocyanic acid.
#guard hydrocyanicLevel (.material .linseedCake) == some 350000
#guard hydrocyanicLevel (.complete .youngChicken false) == some 10000
#guard hydrocyanicLevel (.complementary .other .youngChicken false) == none

-- Section V: dioxins and the sum with dioxin-like PCBs.
def fishOil : Product := .material (.aquatic .fishOil .compoundFoodProducing)
#guard maxLevel .dioxins fishOil == some 5000
#guard maxLevel .dioxinsAndDLPCBs fishOil == some 20000
#guard maxLevel .dioxins (.material (.aquatic .crustaceaMeal .other)) == some 1750
#guard maxLevel .dioxinsAndDLPCBs (.material (.aquatic .crustaceaMeal .other)) == some 4000
#guard maxLevel .dioxins (.complete .dog false) == some 1750
#guard maxLevel .dioxins (.complete .furAnimal false) == none
#guard maxLevel .dioxins (.additive (.traceElement .other)) == some 1000

-- Annex II and Art. 4(2): fish oil at 4,5 ng TEQ/kg is below the maximum but above the
-- threshold: record only. Vegetable oil at 0,6 ng: investigate the source. Exceeded maximum
-- on fish oil (6 ng): investigate.
#guard thresholdResponse .dioxins fishOil 4500 == .recordOnly
#guard thresholdResponse .dioxins (.material .vegetableOil) 600 == .investigateSource
#guard thresholdResponse .dlPCBs (.material .vegetableOil) 400 == .none
#guard art4Response true (thresholdResponse .dioxins fishOil 6000) == .investigateSource
#guard channel true == .immediate && channel false == .annualReport

-- Art. 3: a sound lot of maize at 25 µg/kg aflatoxin B1 may not be imported.
def maize : Product := .material .vegetableOther
#guard !permitted ⟨true, true, true, true⟩ maize [⟨.aflatoxinB1, 25, 1400⟩] .entryFromThirdCountry
#guard permitted ⟨true, true, true, true⟩ maize [⟨.aflatoxinB1, 15, 1400⟩] .use
#guard !permitted ⟨true, false, true, true⟩ maize [⟨.aflatoxinB1, 15, 1400⟩] .use

-- Art. 5: fishmeal at 20 mg/kg arsenic is compliant on its own and may go into compound feed;
-- maize at 25 µg/kg aflatoxin B1 may not be blended down.
def fishmealLot : Lot := ⟨fishmeal, [⟨.arsenic, 20000, 1000⟩]⟩
def badMaize : Lot := ⟨maize, [⟨.aflatoxinB1, 25, 1300⟩]⟩
def goodMaize : Lot := ⟨maize, [⟨.aflatoxinB1, 2, 1300⟩]⟩
#guard art5Allows .dilution [fishmealLot, goodMaize]
#guard !art5Allows .dilution [badMaize, goodMaize]
#guard blendLevel 25 1 2 3 == 7

-- Art. 6: complementary feed for young chickens with 40 mg/kg hydrocyanic acid at 20 % of the
-- daily ration passes the 10 mg/kg complete feed level, at 30 % it does not; arsenic has its own
-- complementary row.
#guard shareOfRationBp 20 100 == 2000
#guard art6Compliant .hydrocyanicAcid .other .youngChicken false 40000 2000
#guard !art6Compliant .hydrocyanicAcid .other .youngChicken false 40000 3000
#guard hasSpecialProvision .arsenic .other .pigOther false

-- Art. 7: a Member State may lower the dioxin level for fish oil from 5 to 4 ng, not raise it,
-- and only until the Commission decides.
def grounds : SafeguardFacts := ⟨true, true, true, false⟩
#guard safeguardMayApply grounds (some 5000) (.reduce 4000)
#guard !safeguardMayApply grounds (some 5000) (.reduce 6000)
#guard !safeguardMayApply grounds (some 5000) (.fix 4000)
#guard safeguardMayApply grounds none (.fix 100)
#guard !safeguardMayApply { grounds with commissionDecided := true } (some 5000) .prohibit

-- Art. 8(3): a detoxified lot of maize still has to meet the 20 µg/kg level.
#guard detoxifiedConforms true maize [⟨.aflatoxinB1, 10, 1200⟩]
#guard !detoxifiedConforms true maize [⟨.aflatoxinB1, 30, 1200⟩]
#guard !detoxifiedConforms false maize [⟨.aflatoxinB1, 10, 1200⟩]

-- Art. 9: a compliant product may not be stopped on another basis; Directive 95/53/EC checks
-- remain possible.
#guard !restrictionAllowed true .other && restrictionAllowed true .dir95_53
#guard restrictionAllowed false .other

-- Art. 13: export of a non-compliant product needs a re-export authorisation.
#guard !mayExport false false && mayExport false true && mayExport true false

end EuLaw.Food.FeedUndesirableTests
