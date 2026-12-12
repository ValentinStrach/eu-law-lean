import EuLawLean.InternalMarket.MEQR

/-!
# Directive 70/50/EEC (measures having equivalent effect): tests

Realistic cases run through `EuLaw.InternalMarket.MEQR`, most of them drawn from the judgments
that CELLAR links to the Directive (operative parts read in this run): Cases 13/78 Eggers,
75/81 Blesgen, 95/81 Commission v Italy, 247/81 Commission v Germany, 249/81 Commission v
Ireland, 155/82 Commission v Belgium, 18/84 Commission v France, 103/84 Commission v Italy,
56/87 Commission v Italy, 127/87 Commission v Greece, 145/88 Torfaen and C-249/88 Commission v
Belgium. The facts are simplified to the inputs of the model; the reading of each judgment as
an instance of a point of Art. 2(3) or of Art. 3 is the model's, not the Court's, unless the
judgment names the point.
-/

namespace EuLaw.InternalMarket.MEQRTests

open EuLaw.Time EuLaw.InternalMarket.MEQR

/-! ## Dates and Treaty articles -/

-- Recital 13: the Directive was published on 19 January 1970, after the end of the
-- transitional period on 31 December 1969.
#guard decide (transitionalPeriodEnd < published)
#guard decide (eecTreatyInForce < adopted)
-- Art. 30 EEC is Art. 34 TFEU, Art. 36 EEC is Art. 36 TFEU, Art. 223 EEC is Art. 346 TFEU.
#guard EECArticle.art30.tfeu == some 34
#guard EECArticle.art36.tfeu == some 36
#guard EECArticle.art223.tfeu == some 346
-- Art. 33(7) EEC, the legal basis, and Art. 44 EEC have no TFEU successor.
#guard EECArticle.art33.tfeu == none
#guard EECArticle.art44.tfeu == none
-- Art. 2(3): nineteen points, (a) to (s).
#guard allPoints.length == 19
#guard (allPoints.map Point.letter).getLast? == some 's'

/-! ## Art. 2: distinctly applicable measures -/

-- Case 127/87: Greek maximum prices on imports of sheepmeat, point (a) (named by the Court).
def greekMaxImportPrices : Measure := { points := [.importPriceLimits] }
#guard classify greekMaxImportPrices == .art2

-- Cases 56/87 and C-249/88: price control schemes, points (c), (d) and (e) (named by the Court).
def pharmaPrices : Measure :=
  { points := [.importPriceComponents, .noPassOnOfImportCosts, .domesticBasedPricing true] }
#guard classify pharmaPrices == .art2
-- Point (e) needs a level creating a hindrance to importation.
#guard classify { points := [.domesticBasedPricing false] } == .notCovered

-- Case 95/81: a 5 % security on advance payments for imports, point (i).
def italianSecurity : Measure := { points := [.guaranteesOrPaymentsOnAccount] }
#guard classify italianSecurity == .art2

-- Cases 247/81 and 155/82: marketing reserved to undertakings established in the importing
-- Member State, point (g).
def localSeat : Measure := { points := [.localRepresentative] }
#guard classify localSeat == .art2

-- Case 249/81: the "Buy Irish" campaign, attributable to the government, point (k).
def buyIrish : Measure := { source := .otherPublicInstrument, points := [.purchasePreference] }
#guard classify buyIrish == .art2
-- The same campaign run by private traders alone is not a measure (recital 1).
#guard classify { buyIrish with source := .privateConduct } == .notAMeasure

-- Case 103/84: subsidies conditional on buying vehicles of national manufacture. Even if the
-- preference is an aid (Art. 2(2)), point (k) still applies.
def italianVehicles : Measure :=
  { favoursDomestic := true, preferenceIsAid := true, points := [.purchasePreference] }
#guard classify italianVehicles == .art2
#guard classify { italianVehicles with points := [] } == .notCovered

-- Case 18/84: tax advantages only for publications printed at home, point (k) (named by the
-- Court).
#guard classify { favoursDomestic := true, points := [.purchasePreference] } == .art2

-- Case 13/78 Eggers: quality designations reserved to spirits distilled at home; the
-- designations are not indicative of origin, point (s) (named by the Court).
def eggers : Measure := { points := [.namesReserved false] }
#guard classify eggers == .art2
-- A name indicative of origin may be reserved under point (s).
#guard classify { points := [.namesReserved true] } == .notCovered

-- Art. 2(1): a hindrance to imports covered by no point is still covered (the list is not
-- exhaustive).
#guard classify { hindersImports := true } == .art2
-- Art. 2(2): an import licence condition harder to meet than the domestic one.
#guard classify { conditionDifferentHarder := true } == .art2
-- Art. 2(2), recital 3: a mere formality is not covered.
#guard classify { conditionImportedOnly := true, conditionIsFormality := true } == .notCovered

-- Point (q): a 10-day payment deadline where the trade normally needs 30 to 60 days is
-- insufficient; 45 days is normal; 120 days is excessive.
#guard classify { points := [.timeLimit 10 30 60] } == .art2
#guard classify { points := [.timeLimit 45 30 60] } == .notCovered
#guard classify { points := [.timeLimit 120 30 60] } == .art2

-- Point (r): systematic laboratory tests on imported cheese only, not needed for equivalent
-- protection, are covered; controls inherent in customs clearance are not.
#guard classify { points := [.controls false false] } == .art2
#guard classify { points := [.controls true false] } == .notCovered
#guard classify { points := [.controls false true] } == .notCovered

/-! ## Art. 3: equally applicable measures -/

-- Case 75/81 Blesgen: a ban on serving strong spirits on premises open to the public applies
-- to all spirits alike and does not exceed the effects intrinsic to trade rules.
def blesgen : Measure := { equallyApplicable := true, governsMarketing := true }
#guard classify blesgen == .notCovered

-- Case 145/88 Torfaen: Sunday trading rules are outside unless their effects exceed what is
-- intrinsic; that is for the national court.
def sundayTrading : Measure :=
  { equallyApplicable := true, governsMarketing := true, hindersImports := true }
#guard classify sundayTrading == .notCovered
#guard classify { sundayTrading with outOfProportion := true } == .art3

-- Art. 3, second indent: a rule on the shape of margarine packs where labelling would protect
-- consumers just as well.
def margarinePacks : Measure :=
  { equallyApplicable := true, governsMarketing := true, lessRestrictiveMeans := true }
#guard classify margarinePacks == .art3
-- An equally applicable listed point does not bring the measure under Art. 2.
#guard classify { equallyApplicable := true, points := [.productConditions] } == .notCovered

/-! ## Arts. 5(1) and title: exclusions and exports -/

-- Art. 5(1)(a): a measure of a State tobacco monopoly falls under Art. 37(1) EEC.
def tobaccoMonopoly : Measure := { greekMaxImportPrices with exclusion := some .stateMonopoly }
#guard classify tobaccoMonopoly == .excluded .stateMonopoly
-- Art. 5(1)(b): a national market organisation is excluded only until it is replaced by a
-- common organisation.
def nmo (replaced : Bool) : Measure :=
  { greekMaxImportPrices with exclusion := some (.nationalMarketOrganisation replaced) }
#guard covered (nmo false) == false
#guard covered (nmo true) == true
-- Title: an export licence requirement is outside the Directive (Art. 35 TFEU).
#guard classify { hindersImports := true, direction := .exports } == .exportsOnly

/-! ## Arts. 1, 4 and 5(2): duty to abolish -/

def ctx1956 : Context := { introducedOn := ⟨1956, 3, 15⟩ }
def ctx1962 : Context := { introducedOn := ⟨1962, 7, 1⟩ }

-- Art. 1: a 1956 rule requiring a local agent must be abolished.
#guard mustAbolish localSeat ctx1956
-- Art. 1: the same rule introduced in 1962 is outside the Directive's duty (Art. 34 TFEU still
-- applies).
#guard mustAbolish localSeat ctx1962 == false
-- Art. 1: a rule introduced before 1958 but repealed before the Treaty entered into force.
#guard mustAbolish localSeat { ctx1956 with repealedBeforeTreaty := true } == false
-- Art. 5(2): justification under Art. 36 TFEU or Art. 346 TFEU.
#guard mustAbolish localSeat { ctx1956 with justifiedArt36 := true } == false
#guard mustAbolish localSeat { ctx1956 with justifiedArt223 := true } == false
-- Art. 4(1): products not in free movement under Arts. 9 and 10 EEC.
#guard mustAbolish localSeat { ctx1956 with freeMovementProducts := false } == false
-- Art. 1: a measure in force on 1 January 1958 itself is operative at that date.
#guard operativeAtTreatyEntry { introducedOn := ⟨1958, 1, 1⟩ }

-- Art. 4(2): a Member State that amended two rules must inform the Commission.
#guard (Report.mk 2 false).compliant == false
#guard (Report.mk 2 true).compliant
#guard (Report.mk 0 false).compliant

-- Art. 6: addressed to the Member States.
#guard addressees == [.memberStates]

end EuLaw.InternalMarket.MEQRTests
