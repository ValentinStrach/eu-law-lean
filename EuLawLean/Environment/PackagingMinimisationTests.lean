import EuLawLean.Environment.PackagingMinimisation

/-!
# Packaging minimisation: cases during the saving

Examples use cubic centimetres and grams unless indicated. The functional findings are
illustrative facts for the same product and conditions of distribution.
-/

namespace EuLaw.Environment.PackagingMinimisationTests

open EuLaw.Time
open EuLaw.Environment.PackagingMinimisation

private def placement : Date := ⟨2027, 3, 10⟩
private def withoutStandards : StandardsEvidence := ⟨⟨.absent, false⟩, []⟩
private def harmonised : StandardsEvidence := ⟨⟨.referenced true, false⟩, []⟩

-- Art. 9(1), Annex II, point 1, first indent: these two cartons protect an identical vase.
-- The compact version has the same weight. The larger one contains avoidable space.
private def vaseCarton : Design := ⟨8_000, 180, true, true, true⟩
private def compactCarton := { vaseCarton with volumeUnits := 6_000 }
private def excessVolume : Examination := ⟨vaseCarton, [compactCarton], false⟩

#guard compactCarton.showsExcessIn vaseCarton
#guard !vaseCarton.showsExcessIn compactCarton
#guard assessPlacement placement (some excessVolume) withoutStandards == .requirementFailed

-- An alternative of the same volume using 25 g less material also establishes excess.
private def lighterCarton := { vaseCarton with weightUnits := 155 }
#guard assessPlacement placement (some ⟨vaseCarton, [lighterCarton], false⟩)
  withoutStandards == .requirementFailed
#guard !vaseCarton.showsExcessIn vaseCarton

-- A small unpadded box does not protect a vase. No presumption is needed where a technical
-- assessment establishes independently that the padding, volume and weight are necessary.
private def fragileAlternative := { compactCarton with sufficientSafety := false }
private def protectedVase : Examination := ⟨vaseCarton, [fragileAlternative], true⟩
#guard !fragileAlternative.showsExcessIn vaseCarton
#guard assessPlacement placement (some protectedVase) withoutStandards == .demonstrated

-- A smaller carton needs a heavier insert: this trade-off, standing alone, does not decide
-- which combination is the minimum adequate amount. Unsuccessful searches cannot prove it.
private def smallerHeavier := { compactCarton with weightUnits := 190 }
#guard !smallerHeavier.showsExcessIn vaseCarton
#guard assessPlacement placement (some ⟨vaseCarton, [smallerHeavier], false⟩)
  withoutStandards == .unresolved
#guard assessPlacement placement (some ⟨vaseCarton, [], false⟩) withoutStandards == .unresolved
#guard assessPlacement placement none withoutStandards == .unresolved

-- Art. 9(1): performance matters independently of dimensions. These modelled alternative
-- packages respectively cannot maintain necessary hygiene or acceptance for the product
-- and consumer. Neither evidences avoidable excess. The same deficiencies in the proposed
-- packaging itself would prevent it from meeting the saved requirement.
private def unhygienic := { compactCarton with sufficientHygiene := false }
private def unacceptable := { compactCarton with sufficientAcceptance := false }
#guard !unhygienic.showsExcessIn vaseCarton
#guard !unacceptable.showsExcessIn vaseCarton
#guard assessPlacement placement (some ⟨unhygienic, [], false⟩) withoutStandards == .requirementFailed
#guard assessPlacement placement (some ⟨unacceptable, [], false⟩) withoutStandards == .requirementFailed

-- For a small pack the assessor uses milligrams. In this example even a 1 mg reduction
-- without a material or volume trade-off is known to be feasible at the required performance.
private def sleeve : Design := ⟨35, 510, true, true, true⟩
#guard ({ sleeve with weightUnits := 509 } : Design).showsExcessIn sleeve

-- Art. 9(2)(a): EN 13428:2004 on prevention by source reduction was cited in OJ C 44/23,
-- 19 February 2005, replacing EN 13428:2000. Assume conformity to all relevant cited
-- provisions under the current reference in this case. A reference only to the superseded
-- version or to a recycling standard does not establish that fact.
-- https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52005XC0219(02)
#guard assessPlacement placement none harmonised == .presumed
#guard assessPlacement placement none ⟨⟨.referenced false, false⟩, []⟩ == .unresolved
#guard assessPlacement placement (some excessVolume) harmonised == .contraryEvidenceToPresumption
#guard assessPlacement placement (some protectedVase) harmonised == .demonstrated

-- Art. 9(2)(b): the hypothetical area lacks a relevant harmonised standard. A recognised
-- national standard can supply the presumption in that area. The same evidence fails where
-- a harmonised standard exists but its reference has not been published or conformity is absent.
private def national : StandardArea := ⟨.absent, true⟩
#guard assessPlacement placement none ⟨national, []⟩ == .presumed
#guard assessPlacement placement none ⟨⟨.existsWithoutApplicableOJReference, true⟩, []⟩ == .unresolved
#guard assessPlacement placement none ⟨⟨.referenced false, true⟩, []⟩ == .unresolved
#guard assessPlacement placement none ⟨harmonised.first, [national]⟩ == .presumed
#guard assessPlacement placement none ⟨harmonised.first, [withoutStandards.first]⟩ == .unresolved

-- Regulation 2025/40 Art. 70(1)(b): the original pre-repeal regime governed 11 August.
-- The narrow saving includes the last day of 2029, and ends before the new 2030 rules.
#guard assessPlacement ⟨2026, 8, 11⟩ none harmonised == .outsideSaving
#guard assessPlacement ⟨2026, 8, 12⟩ none harmonised == .presumed
#guard assessPlacement ⟨2029, 12, 31⟩ (some excessVolume) withoutStandards == .requirementFailed
#guard assessPlacement ⟨2030, 1, 1⟩ (some protectedVase) harmonised == .outsideSaving

end EuLaw.Environment.PackagingMinimisationTests
