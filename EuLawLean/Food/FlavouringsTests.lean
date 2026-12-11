import EuLawLean.Food.Flavourings

/-!
# Tests for the Flavourings Regulation (EC) No 1334/2008

Realistic cases for Arts. 2 to 17, 21, 22, 25 and 30 and Annexes I to V.
-/

namespace EuLaw.Food.FlavouringsTests

open EuLaw.Time EuLaw.Food EuLaw.Food.Flavourings

-- Art. 2: vanilla flavouring is in scope; salt is not; dried oregano only once used in a pizza.
#guard inScope (some .flavouring) none false
#guard !inScope (some .ingredientWithFlavouringProperties) (some .onlySweetSourSalty) false
#guard !inScope (some .foodContaining) (some .spicesHerbsTea) false
#guard inScope (some .foodContaining) (some .spicesHerbsTea) true
#guard !inScope (some .foodContaining) (some .rawFood) true

-- Annex II: frying at 180 °C is traditional, at 260 °C not; pressure cooking at 130 °C not.
#guard (Step.mk (some .heating) 180 false).traditional
#guard !(Step.mk (some .heating) 260 false).traditional
#guard !(Step.mk (some .heating) 130 true).traditional
#guard !(Step.mk none 0 false).traditional

-- Art. 3(2)(c): vanillin extracted from vanilla pods by ethanol extraction is natural;
-- vanillin synthesised from guaiacol is not; vanillin made by ozonolysis is not.
def vanillaPods : SourceMaterial := { origin := .vegetable, isFood := true }
def extraction : Production :=
  { method := .physical {}, material := vanillaPods, steps := [⟨some .drying, 0, false⟩] }
def naturalVanillin : SubstanceFacts := ⟨true, true, extraction, true⟩
def syntheticVanillin : SubstanceFacts :=
  ⟨true, true, { method := .chemicalSynthesis, material := ⟨.mineral, false, false⟩ }, true⟩
def ozoneVanillin : SubstanceFacts :=
  ⟨true, true, { extraction with method := .physical { ozone := true } }, true⟩
#guard naturalVanillin.isNatural
#guard !syntheticVanillin.isNatural && syntheticVanillin.isFlavouringSubstance
#guard !ozoneVanillin.isNatural

-- Art. 3(2)(d): lemon oil from lemon peel is a preparation of point (i); an extract of a
-- non-food plant with no history of use is point (ii); with significant use (Art. 3(3)) point (i).
def lemonPeel : Production := { method := .physical {}, material := ⟨.vegetable, true, false⟩ }
def barkExtract : Production := { method := .enzymatic, material := ⟨.vegetable, false, false⟩ }
def oldBark : Production := { method := .enzymatic, material := ⟨.vegetable, false, true⟩ }
#guard preparationBranch false lemonPeel == some .fromFood
#guard preparationBranch false barkExtract == some .fromOtherMaterial
#guard preparationBranch false oldBark == some .fromFood
#guard preparationBranch true lemonPeel == none

-- Art. 3(2): classification.
def notSubstance : SubstanceFacts := ⟨false, true, lemonPeel, false⟩
def reactionFlavour : ThermalFacts := ⟨true, true, true, true⟩
#guard classify { substance := naturalVanillin } == .substance
#guard classify { substance := notSubstance } == .preparation
#guard classify { thermal := some reactionFlavour, substance := notSubstance } == .thermalProcess
#guard classify { smoke := true, substance := notSubstance } == .smoke
#guard classify { precursor := true, substance := notSubstance } == .precursor
#guard classify { substance := ⟨false, true, { lemonPeel with method := .chemicalSynthesis }, false⟩ } == .other
-- Art. 13(b): an interpretation decision prevails.
#guard classifyWith (some .other) { substance := notSubstance } == .other

-- Annex V: 15 minutes at 180 °C, 30 at 170 °C, 60 at 160 °C, capped at 12 hours.
#guard maxMinutes 180 == 15 && maxMinutes 170 == 30 && maxMinutes 160 == 60
#guard maxMinutes 165 == 30
#guard maxMinutes 100 == 720
def beefReaction : ThermalProduction := ⟨170, 25, 65, 10, 20⟩
#guard beefReaction.annexV
#guard !({ beefReaction with tempC := 190 } : ThermalProduction).annexV
#guard !({ beefReaction with pHTenths := 85 } : ThermalProduction).annexV
#guard !({ beefReaction with phIP := 60 } : ThermalProduction).annexV

-- Arts. 8 and 9: routes.
#guard route (.flavouring .preparation false true) == .noApproval
#guard route (.flavouring .preparation true true) == .unionList
#guard route (.flavouring .thermalProcess false false) == .unionList
#guard route (.flavouring .thermalProcess false true) == .noApproval
#guard route (.flavouring .smoke false true) == .smokeRegulation
#guard route .ingredient == .noApproval
#guard route (.sourceMaterial false) == .unionList
-- Art. 8(2): a Member State doubts a preparation from food.
#guard riskAssessmentRequired (.flavouring .preparation false true) [.memberState]
#guard !riskAssessmentRequired (.flavouring .substance false true) [.memberState]

-- Art. 10 and Annex I: vanillin listed without restriction; 2-phenylcrotonaldehyde restricted.
def vanillinUse : Use :=
  { subject := .flavouring .substance false true, flNo := "05.018", foodCategory := "7.2",
    ugPerKg := 100000 }
#guard mayUse sampleList vanillinUse
#guard !mayUse sampleList { vanillinUse with flNo := "99.999" }
#guard !mayUse sampleList { vanillinUse with misleading := true }
def crotonUse : Use := { vanillinUse with flNo := "05.062", foodCategory := "1.4", ugPerKg := 400 }
#guard mayUse sampleList crotonUse
#guard !mayUse sampleList { crotonUse with ugPerKg := 600 }
#guard !mayUse sampleList { crotonUse with foodCategory := "7.2" }
-- Art. 8(1)(a): a lemon oil needs no listing.
#guard mayUse [] { subject := .flavouring .preparation false true }
-- Art. 2(1)(a): a smoke flavouring needs its Regulation 2065/2003 authorisation.
#guard !mayUse [] { subject := .flavouring .smoke false true }
#guard mayUse [] { subject := .flavouring .smoke false true, smokeAuthorised := true }
-- Art. 5: a safe food with a lawful flavouring.
#guard foodMayBePlaced ⟨false, false⟩ sampleList [vanillinUse, crotonUse]
#guard !foodMayBePlaced ⟨false, false⟩ sampleList [{ crotonUse with ugPerKg := 600 }]

-- Arts. 11 and 12.
#guard mayBeIncluded true true false false
#guard !mayBeIncluded true true true false
#guard !mayBeIncluded false true false false
#guard !newSourceNeedsAuthorisation true true && newSourceNeedsAuthorisation false true

-- Art. 6(1): coumarin may not be added as such; ethyl vanillin may.
#guard !mayBeAddedAsSuch (some .coumarin) && mayBeAddedAsSuch none

-- Annex III, Part B: cinnamon stars (traditional seasonal) at 45 mg/kg pass; a cinnamon muffin
-- (fine bakery ware) at 20 mg/kg fails; desserts limited to 5 mg/kg.
def zimtsterne : CompoundFood := { kind := .bakery, traditionalCinnamon := true, fineBakery := true }
def muffin : CompoundFood := { kind := .bakery, fineBakery := true }
#guard (Measurement.mk .coumarin zimtsterne 45000 1 true false false).compliant
#guard !(Measurement.mk .coumarin muffin 20000 1 true false false).compliant
#guard !(Measurement.mk .coumarin { kind := .dessert } 6000 1 true false false).compliant
-- Ordinary bread has no coumarin level; quassin in bread is limited to 1 mg/kg.
#guard (Measurement.mk .coumarin { kind := .bakery } 90000 1 true false false).compliant
#guard !(Measurement.mk .quassin { kind := .bakery } 1200 1 true false false).compliant
-- Menthofuran: micro breath fresheners 3 000 mg/kg; mint chewing gum 1 000 mg/kg.
#guard (Measurement.mk .menthofuran { kind := .confectionery, containsMint := true, microBreathFreshening := true } 2500000 1 true false false).compliant
#guard !(Measurement.mk .menthofuran { kind := .confectionery, containsMint := true } 2500000 1 true false false).compliant
#guard !(Measurement.mk .menthofuran { kind := .chewingGum } 1200000 1 true false false).compliant
-- Thujone: absinthe (Artemisia) 35 mg/kg; other spirits 10 mg/kg.
#guard (Measurement.mk .thujone { kind := .alcoholicBeverage, fromArtemisia := true } 30000 1 true false false).compliant
#guard !(Measurement.mk .thujone { kind := .alcoholicBeverage } 30000 1 true false false).compliant
-- Teucrin A: bitter 5 mg/kg; other alcoholic beverages 2 mg/kg.
#guard (Measurement.mk .teucrinA { kind := .alcoholicBeverage, bitterSpirit := true } 4000 1 true false false).compliant
#guard !(Measurement.mk .teucrinA { kind := .alcoholicBeverage } 4000 1 true false false).compliant
-- Hydrocyanic acid in marzipan 50 mg/kg.
#guard !(Measurement.mk .hydrocyanicAcid { kind := .nougatMarzipan } 51000 1 true false false).compliant
-- Footnote (*1): pesto with fresh basil only, no added flavouring: no estragole level applies.
def pesto : CompoundFood := { kind := .soupsSauces }
#guard (Measurement.mk .methyleugenol pesto 90000 1 true true true).compliant
#guard !(Measurement.mk .methyleugenol pesto 90000 1 true false true).compliant
-- Art. 6(2): an instant soup concentrate diluted ten times may hold ten times the level.
#guard (Measurement.mk .methyleugenol pesto 500000 10 true false false).compliant
#guard !(Measurement.mk .methyleugenol pesto 500000 1 true false false).compliant
-- Art. 6(2): no flavourings or flavouring ingredients used: Part B does not apply.
#guard (Measurement.mk .coumarin { kind := .dessert } 9000 1 false false false).compliant

-- Art. 7 and Annex IV.
#guard !art7Allowed .acorusTetraploid .alcoholicBeverage
#guard art7Allowed .quassia .bakeryWare && art7Allowed .quassia .nonAlcoholicBeverage
#guard !art7Allowed .quassia .otherFood
#guard art7Allowed .whiteAgaric .alcoholicBeverage && !art7Allowed .whiteAgaric .nonAlcoholicBeverage
#guard !art7Allowed .wallGermander .bakeryWare

-- Art. 15: a drum of flavouring sold to a biscuit maker.
def drum : TradePackage := {}
#guard drum.onPackaging .composition && !drum.onPackaging .storageConditions
def drumNotRetail : TradePackage := { notForRetailMarked := true }
#guard !drumNotRetail.onPackaging .composition && !drumNotRetail.onPackaging .quantitativeLimits
#guard drumNotRetail.onPackaging .lotMark
def tankerLoad : TradePackage := { tanker := true }
#guard allParticulars.all (fun x => !tankerLoad.onPackaging x)
#guard art14Ok true true true && !art14Ok true false true

-- Art. 16: a strawberry flavouring.
def strawberry96 : NaturalFacts :=
  { components := [⟨.preparation, "strawberry", 96⟩, ⟨.naturalSubstance, "other", 4⟩] }
#guard mayDescribe (.naturalSource "strawberry") strawberry96
#guard !mayDescribe .naturalSubstances strawberry96
-- 80 % strawberry, recognisable: "natural strawberry flavouring with other natural flavourings".
def strawberry80 : NaturalFacts :=
  { components := [⟨.preparation, "strawberry", 80⟩, ⟨.naturalSubstance, "raspberry", 20⟩],
    sourceRecognisable := true }
#guard !mayDescribe (.naturalSource "strawberry") strawberry80
#guard mayDescribe (.naturalSourceWithOthers "strawberry") strawberry80
-- Synthetic component: no "natural" at all, only "flavouring".
def withSynthetic : NaturalFacts :=
  { components := [⟨.preparation, "strawberry", 80⟩, ⟨.otherSubstance, "synthesis", 20⟩],
    sourceRecognisable := true }
#guard !mayDescribe (.naturalSourceWithOthers "strawberry") withSynthetic
#guard mayDescribe .flavouring withSynthetic
-- Art. 16(6): a blend of several sources whose names would not reflect the taste.
def blend : NaturalFacts :=
  { components := [⟨.naturalSubstance, "citrus", 50⟩, ⟨.naturalSubstance, "mint", 50⟩],
    referenceWouldNotReflect := true }
#guard mayDescribe .naturalFlavouring blend && mayDescribe .naturalSubstances blend
#guard !mayDescribe .naturalFlavouring { blend with components := [⟨.naturalSubstance, "mint", 100⟩] }

-- Art. 17: a vanilla extract bottle for consumers.
#guard art17Ok (some .forFood) true (.naturalSource "strawberry") strawberry96
#guard !art17Ok none true .flavouring strawberry96

-- Arts. 21 and 22.
#guard procedureFor .interpretation == .regulatory && art5_6PeriodMonths == 3
#guard procedureFor (.annexAmendment false) == .withScrutiny
#guard procedureFor (.annexAmendment true) == .urgency

-- Art. 30: dates. With a hypothetical list date of 1 March 2013, Art. 10 would apply from
-- 1 September 2014.
#guard inForce == ⟨2009, 1, 20⟩
#guard art10From ⟨2013, 3, 1⟩ == ⟨2014, 9, 1⟩
#guard mayStillBeMarketed false ⟨2010, 12, 1⟩ ⟨2011, 6, 30⟩ ⟨2011, 3, 1⟩
#guard !mayStillBeMarketed false ⟨2010, 12, 1⟩ ⟨2011, 6, 30⟩ ⟨2011, 7, 1⟩
#guard !mayStillBeMarketed false ⟨2011, 2, 1⟩ ⟨2011, 6, 30⟩ ⟨2011, 3, 1⟩

-- Art. 25(2).
#guard !nineMonthPeriodApplies false

end EuLaw.Food.FlavouringsTests
