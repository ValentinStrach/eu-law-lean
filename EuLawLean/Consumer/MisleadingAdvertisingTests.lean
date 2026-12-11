import EuLawLean.Consumer.MisleadingAdvertising

/-!
# Misleading and Comparative Advertising Directive: tests

Realistic business advertising and the facts of the judgments read for
`EuLaw.Consumer.MisleadingAdvertising` (BEST, Check24, De Landtsheer, Carrefour, Toshiba, Pippig,
O2, L'Oréal, Lidl, Posteshop). Evaluative findings are those of the Court or are stated as
assumptions of each test.
-/

namespace EuLaw.Consumer.MisleadingAdvertisingTests

open EuLaw.Time EuLaw.Consumer.MisleadingAdvertising

/-! ## Dates (Arts. 10 and 11, Annex I) -/

#guard entryIntoForce == ⟨2007, 12, 12⟩
#guard published < entryIntoForce
#guard RepealedAct.dir84_450.transpositionDeadline == ⟨1986, 10, 1⟩
#guard RepealedAct.dir97_55.transpositionDeadline == ⟨2000, 4, 23⟩
#guard RepealedAct.dir2005_29.applicationDate == some ⟨2007, 12, 12⟩
#guard RepealedAct.dir97_55.applicationDate == none

/-! ## Old and new letters (Art. 10, Annex II) -/

-- O2 and Toshiba cite Art. 3a(1)(d) and (g) of Directive 84/450: now Art. 4(h) and (f).
#guard Condition.ofOld 'd' == some .noConfusionAmongTraders
#guard Condition.ofOld 'g' == some .noUnfairAdvantage
-- L'Oréal cites Art. 3a(1)(h) (imitations): now Art. 4(g); Pippig cites (e) (discredit): now (d).
#guard Condition.ofOld 'h' == some .noImitation
#guard Condition.ofOld 'e' == some .noDiscredit
#guard (Condition.ofOld 'f').map Condition.letter == some 'e'
#guard Condition.ofOld 'i' == none

/-! ## Advertising (Art. 2(a)): BEST, C-657/11 -/

-- A sorting-machine maker uses a competitor's product names as metatags: advertising.
def metatagUse : Representation := { form := .metatags }
-- The same undertaking only registers a domain name close to the competitor's name.
def registrationOnly : Representation := { form := .domainNameRegistration }
-- A trade fair catalogue distributed to visitors, not about the supply of goods (a charity
-- appeal): no promotion of supply.
def charityAppeal : Representation := { promotesSupply := false }

#guard metatagUse.isAdvertising
#guard ({ form := .domainNameUse } : Representation).isAdvertising
#guard !registrationOnly.isAdvertising
#guard !charityAppeal.isAdvertising
#guard !({ representation := registrationOnly, comparison := failOnly .notMisleading } : Advert).infringes

/-! ## Traders and code owners (Art. 2(d) and (e)) -/

#guard ({ actsForTrade := false, actsOnBehalfOfTrader := true } : Person).isTrader
#guard !({ actsForTrade := false } : Person).isTrader
#guard isCodeOwner false true

/-! ## Misleading advertising (Arts. 2(b) and 3) -/

-- A wholesaler claims "ISO 9001 certified" without being certified (Art. 3(c)); retailers buy
-- from it on that basis.
def fakeCertificate : Assessment := { deceptiveOn := [.qualifications], affectsBehaviour := true }
-- A false "made in Germany" claim (Art. 3(a), geographical origin) that diverts orders from a
-- German competitor, without any finding on the buyers' behaviour.
def falseOrigin : Assessment :=
  { deceptiveOn := [.characteristic .geographicalOrigin], injuresCompetitor := true }
-- A deceptive but harmless exaggeration with no effect.
def harmless : Assessment := { otherFeatureDeceives := true }

#guard fakeCertificate.misleading
#guard falseOrigin.misleading
#guard !harmless.misleading
#guard !({} : Assessment).misleading

/-! ## Comparative advertising (Art. 2(c)): Check24, C-697/23; De Landtsheer, C-381/05 -/

-- An insurance comparison portal grading an insurer's policies: the portal offers no insurance
-- and is not a competitor (Check24, operative part).
def portal : Identification := { competitor := false }
-- A beer brewer advertising "beer at the price of lager, the quality of champagne": a type of
-- product (champagne) identifying the champagne houses, which are competitors if the products
-- are to some extent substitutable (De Landtsheer, points 1 and 2).
def typeOfProduct : Identification := { explicit := false }

#guard !portal.isComparative
#guard typeOfProduct.isComparative
#guard !({ identification := portal, comparison := failOnly .objectiveComparison } : Advert).unlawfulComparative

/-! ## Art. 4: the eight conditions -/

#guard permitted {}
#guard (allConditions.map Condition.letter) == ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h']
#guard allConditions.all (fun c => !permitted (failOnly c))
#guard failures (failOnly .sameNeeds) == [.sameNeeds]
#guard failures (failOnly .noImitation) == [.noUnfairAdvantage, .noImitation]

/- Carrefour (C-562/15): Carrefour compares its hypermarket prices with those of competitors'
   supermarkets without saying so. The omission is a misleading omission under Art. 7 of Directive
   2005/29 (the average consumer would have bought otherwise), and the comparison is not
   objective; informed clearly in the advertisement, the comparison is lawful. -/
def carrefourOmission : UcpdFacts :=
  { version := .original, omission := { otherNeededOmitted := true },
    effect := { transactionalDecision := true } }
def carrefourHidden : Comparison := { ucpd := some carrefourOmission, objective := false }
def carrefourInformed : Comparison := { ucpd := some { version := .original } }

#guard carrefourOmission.misleading
#guard failures carrefourHidden == [.notMisleading, .objectiveComparison]
#guard permitted carrefourInformed

/- Toshiba (C-112/99): a supplier of compatible toner lists the equipment maker's OEM numbers
   next to its own. The numbers compare material, relevant, verifiable and representative
   features; unfair advantage only if the buyers associate the maker's reputation with the
   supplier's products. -/
def oemFeature : Feature := {}
def toshibaNoAssociation : Comparison := { features := [oemFeature] }
def toshibaAssociation : Comparison := { features := [oemFeature], unfairAdvantage := true }

#guard permitted toshibaNoAssociation
#guard failures toshibaAssociation == [.noUnfairAdvantage]

/- Pippig (C-44/01): Hartlauer compares its spectacle prices with Pippig's, bought by a test
   purchase before its own offer started, through a different channel, showing Pippig's logo
   and shop front: none of this bars the comparison. Omitting the much better-known brand of
   Pippig's frames, which matters for buyers, may be misleading. -/
def pippigAd : Comparison :=
  { sameDistributionChannel := false, testPurchaseBeforeOffer := true,
    showsLogoOrShopFront := true }
def pippigBrandOmitted : Comparison :=
  { pippigAd with misleadingTest := { otherFeatureDeceives := true, affectsBehaviour := true } }

#guard permitted pippigAd
#guard failures pippigBrandOmitted == [.notMisleading]

/- Lidl (C-159/09): Vierzon compares receipts for two selections of food. Verifiability requires
   that the goods can be identified from the advertisement. -/
def unidentifiedBasket : Comparison := { features := [{ isPrice := true, verifiable := false }] }
-- No feature compared at all: Art. 4(c) is not met.
def noFeature : Comparison := { features := [] }

#guard failures unidentifiedBasket == [.objectiveComparison]
#guard failures noFeature == [.objectiveComparison]
#guard !({ sameNeeds := false } : Comparison).sameNeeds

/- Art. 4(e) and De Landtsheer (point 4): a beer without designation of origin may be compared
   with champagne; a Champagne may be compared only with other Champagnes, not with Cava. -/
def beerVsChampagne : Comparison := { comparedDesignations := [some "Champagne"] }
def champagneVsChampagne : Comparison :=
  { advertisedDesignation := some "Champagne", comparedDesignations := [some "Champagne"] }
def champagneVsCava : Comparison :=
  { advertisedDesignation := some "Champagne", comparedDesignations := [some "Cava"] }

#guard permitted beerVsChampagne
#guard permitted champagneVsChampagne
#guard failures champagneVsCava == [.sameDesignation]

/-! ## Trade marks: O2 (C-533/06) and L'Oréal (C-487/07) -/

/- O2: Hutchison 3G shows bubble images similar to O2's bubbles mark in a price comparison; the
   national court found no likelihood of confusion. The comparison is permitted and O2 cannot
   prevent it. Had there been a likelihood of confusion, Art. 4(h) would fail. -/
def bubbles : IP.TradeMark.Conflict := { signs := .similar, goods := .identical }
def bubblesConfusing : IP.TradeMark.Conflict :=
  { signs := .similar, goods := .identical, likelihoodOfConfusion := true }
def o2Ad : Advert := { comparison := { markConflict := some bubbles } }
def o2Confusing : Advert := { comparison := { markConflict := some bubblesConfusing } }
def o2Claim : IP.TradeMark.Infringement := { conflict := bubblesConfusing }

#guard permitted o2Ad.comparison
#guard failures o2Confusing.comparison == [.noConfusionAmongTraders]
#guard !proprietorCanPrevent o2Ad { conflict := bubbles }
#guard proprietorCanPrevent o2Confusing o2Claim

/- L'Oréal: Bellure's comparison lists name L'Oréal's perfume marks next to its smell-alikes:
   presenting imitations fails Art. 4(g) and gives an unfair advantage under Art. 4(f); use of
   the identical marks for identical goods can be prevented. -/
def smellAlike : Advert := { comparison := { presentsAsImitation := true } }
def doubleIdentity : IP.TradeMark.Infringement :=
  { conflict := { signs := .identical, goods := .identical } }

#guard failures smellAlike.comparison == [.noUnfairAdvantage, .noImitation]
#guard smellAlike.unlawfulComparative
#guard proprietorCanPrevent smellAlike doubleIdentity

/-! ## Enforcement (Arts. 5 and 6): Posteshop (C-52/13) -/

-- Posteshop advertises a franchise network with misleading claims, without any comparison.
def posteshopAd : Advert :=
  { identification := { identifiesUndertakingOrGoods := false },
    comparison := { misleadingTest := { otherFeatureDeceives := true, affectsBehaviour := true } } }

#guard posteshopAd.misleading
#guard !posteshopAd.unlawfulComparative
#guard posteshopAd.infringes
#guard orderAvailable posteshopAd true false false false == some .cessation
#guard orderAvailable smellAlike false true false false == some .prohibition
#guard orderAvailable o2Ad true false true true == none

def courtOnly : Enforcement := { courtAction := true, adminComplaint := false }
def regulatorOnly : Enforcement :=
  { courtAction := false, adminComplaint := true, adminExclusive := true,
    adminAlwaysReasons := true, judicialReview := true }
def faultBased : Enforcement := { courtOnly with requiresProofOfLossOrFault := true }
def nothing : Enforcement := { courtAction := false, adminComplaint := false }

#guard courtOnly.compliant
#guard regulatorOnly.compliant
#guard !faultBased.compliant
#guard !nothing.compliant
#guard !({ regulatorOnly with judicialReview := false } : Enforcement).compliant

def withOptions : NationalOptions :=
  { priorRecourseRequired := true, actionsAgainstCodeOwner := true, correctiveMeasures := true }

#guard actionAgainstCodeOwner withOptions true
#guard !actionAgainstCodeOwner withOptions false
#guard correctiveMeasures withOptions true == [.publishDecision, .correctiveStatement]
#guard correctiveMeasures {} true == []
#guard !judicialRecourseOpen withOptions false
#guard judicialRecourseOpen withOptions true
#guard !selfRegulationCompatible false

/-! ## Burden of proof (Art. 7) -/

-- A competitor challenges "30 % faster than X"; the authority asks for test data within 10 days.
def speedClaim : EvidenceRequest :=
  { appropriate := true, comparative := true, shortPeriod := true, furnished := true }
def speedClaimSufficient : EvidenceRequest := { speedClaim with sufficient := true }
def slowRequest : EvidenceRequest := { speedClaim with shortPeriod := false }

#guard speedClaim.valid
#guard speedClaim.treatedInaccurate
#guard !speedClaimSufficient.treatedInaccurate
#guard !slowRequest.valid
#guard !slowRequest.treatedInaccurate
#guard !({ appropriate := false } : EvidenceRequest).treatedInaccurate

/-! ## Level of harmonisation (Art. 8) -/

#guard level .misleading == .minimum
#guard level .comparison == .full
-- A national rule banning a B2B advertisement the Directive does not prohibit.
#guard nationalRuleCompatible .misleading {} false true
#guard !nationalRuleCompatible .comparison {} false true
#guard !nationalRuleCompatible .misleading {} true false
#guard nationalRuleCompatible .comparison {} true true
-- Art. 8(3): a national ban on tobacco advertising in the press covers press comparisons, not
-- comparisons on billboards outside the ban.
def pressBan : NationalContext := { productAdvertisingBan := true, banLimitedToMedia := true }
#guard nationalRuleCompatible .comparison { pressBan with mediumCovered := true } false true
#guard !nationalRuleCompatible .comparison pressBan false true
-- Art. 8(4): a bar association may ban comparisons between law firms.
#guard nationalRuleCompatible .comparison { professionalServices := true } false true
#guard !nationalRuleCompatible .comparison { professionalServices := true } true false

end EuLaw.Consumer.MisleadingAdvertisingTests
