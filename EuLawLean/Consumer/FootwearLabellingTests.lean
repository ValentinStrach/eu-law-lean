import EuLawLean.Consumer.FootwearLabelling

/-! # Footwear material labels: examples checked against Directive 94/11/EC -/

namespace EuLaw.Consumer.FootwearLabellingTests

open EuLaw.Time EuLaw.Consumer.FootwearLabelling

-- Sports shoes with an applied sole, and an outersole supplied separately to the consumer.
#guard inScope (.whole true true) true none
#guard inScope (.separatelyMarketed .outersole) true none
#guard !inScope (.whole true true) true (some .secondHandWorn)
#guard !inScope (.whole true true) true (some .toy)
#guard !inScope (.whole true true) true (some .protectiveFootwearUnderPPELegislation)
#guard !inScope (.whole true true) true (some .restrictedSubstancesFootwear)
#guard !inScope (.whole false true) true none
#guard !inScope (.separatelyMarketed .upper) false none

-- The old-stock transition applies if *either* invoice or delivery predates 23 March.
#guard !measuresApplyOn ⟨1996, 3, 22⟩ none none
#guard measuresApplyOn ⟨1996, 3, 23⟩ (some ⟨1996, 3, 23⟩) none
#guard !measuresApplyOn ⟨1997, 9, 22⟩ (some ⟨1996, 3, 22⟩) (some ⟨1996, 3, 24⟩)
#guard !measuresApplyOn ⟨1997, 9, 22⟩ none (some ⟨1996, 3, 22⟩)
#guard measuresApplyOn ⟨1997, 9, 23⟩ none (some ⟨1996, 3, 22⟩)

-- The decorative textile trim is excluded: leather covers exactly 80% of the upper.
-- The lining and sock jointly measure 52 units textile, 29 leather and 19 coated leather.
-- A thick non-leather sole accounts for 85% of the sole by volume, irrespective of how
-- the thin leather tread facing might look from beneath.
private def walkingShoes : ShoeMeasurements :=
  { upperPieces := [⟨.leather, 80, false⟩, ⟨.textile, 20, false⟩, ⟨.textile, 40, true⟩],
    liningAndSockArea := ⟨29, 19, 52, 0⟩, outersoleVolume := ⟨15, 0, 0, 85⟩ }

private def label : PairLabel :=
  { upper := .one .leather, liningAndSock := .two .textile .leather, outersole := .one .other,
    format := .pictograms true true, affixedToAtLeastOneShoe := true,
    visible := true, securelyAttached := true, accessible := true, notMisleading := true }

#guard pairLabelComplies walkingShoes label
#guard !pairLabelComplies walkingShoes { label with upper := .two .leather .textile }
#guard !pairLabelComplies walkingShoes { label with liningAndSock := .one .textile }
#guard !pairLabelComplies walkingShoes { label with liningAndSock := .two .coatedLeather .leather }
#guard !pairLabelComplies walkingShoes { label with outersole := .one .leather }

-- 79.99% is below the threshold and must not be rounded to 80%. Composition is by category,
-- so separate textile pieces of the upper are counted together.
#guard !indicationCorrect ⟨7999, 0, 2001, 0⟩ (.one .leather)
#guard indicationCorrect ⟨7999, 0, 2001, 0⟩ (.two .leather .textile)
#guard upperArea [⟨.textile, 17, false⟩, ⟨.textile, 38, false⟩, ⟨.textile, 30, true⟩] .textile == 55

-- Leather (50) is the largest; textile (25) and coated leather (25) share second place.
-- Either may accompany leather. They may not replace leather or count the same material twice.
private def tied : Amounts := ⟨50, 25, 25, 0⟩
#guard indicationCorrect tied (.two .leather .textile)
#guard indicationCorrect tied (.two .coatedLeather .leather)
#guard !indicationCorrect tied (.two .coatedLeather .textile)
#guard !indicationCorrect tied (.two .leather .leather)
#guard !indicationCorrect ⟨0, 0, 0, 0⟩ (.one .other)
#guard !indicationCorrect ⟨0, 0, 0, 0⟩ (.two .leather .other)

-- A label only on the shoebox fails. Words can be used instead of pictograms, provided
-- the prescribed indications are in the language(s) required in the market of consumption.
#guard !pairLabelComplies walkingShoes { label with affixedToAtLeastOneShoe := false }
#guard !pairLabelComplies walkingShoes { label with format := .pictograms true false }
#guard !pairLabelComplies walkingShoes { label with format := .pictograms false true }
#guard pairLabelComplies walkingShoes { label with format := .words true }
#guard !pairLabelComplies walkingShoes { label with format := .words false }
#guard !pairLabelComplies walkingShoes { label with notMisleading := false }

-- An overseas manufacturer has no EU agent: its first EU placer must supply an accurate
-- label. An EU agent changes that outcome. The shop must still ensure the pair bears its label.
#guard responsibleForSupply false false .firstPlacer
#guard !responsibleForSupply false true .firstPlacer
#guard responsibleForSupply false true .authorisedAgent
#guard responsibleForSupply true false .manufacturer
#guard retailerLabellingBreach (inScope (.whole true true) true none)
  (pairLabelComplies walkingShoes { label with affixedToAtLeastOneShoe := false })
#guard !retailerLabellingBreach (inScope (.whole true true) true none) (pairLabelComplies walkingShoes label)

-- A Member State requires an extra origin indication for an otherwise compliant foreign
-- leather component. C-95/14 also covers third-country components already marketed in the EU.
#guard protectedByOriginRuling true .fromAnotherMemberState
#guard protectedByOriginRuling true .thirdCountryAlreadyMarketedInUnion
#guard !protectedByOriginRuling true .thirdCountryWithoutPriorUnionMarketing
#guard !protectedByOriginRuling false .fromAnotherMemberState

end EuLaw.Consumer.FootwearLabellingTests
