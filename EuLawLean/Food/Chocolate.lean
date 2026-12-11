import EuLawLean.Food.FoodInformation
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Cocoa and chocolate products, Directive 2000/36/EC

Directive 2000/36/EC of the European Parliament and of the Council of 23 June 2000 relating to
cocoa and chocolate products intended for human consumption (OJ L 197, 3.8.2000, p. 19),
ELI <http://data.europa.eu/eli/dir/2000/36/oj>.

Version used: consolidated version 02000L0036-20131118, retrieved from CELLAR. CELLAR records
three amending acts: the 2003 Act of Accession (marker A1 on Annex I(A)(4)(d)), Regulation (EC)
No 1137/2008 (M1, no provision of the text read carries its marker) and Regulation (EU)
No 1021/2013 (M2 on Arts. 5 and 6). All predate the version used, so the text read is the text
in force. Pending proposals were not checked against their text; none is
modelled.

Checked figures and rules:
* Art. 1: scope, the cocoa and chocolate products for human consumption defined in Annex I.
* Annex I(A)(1): cocoa butter, free fatty acids at most 1,75 % (as oleic acid), unsaponifiable
  matter at most 0,5 %, or 0,35 % for press cocoa butter.
* Annex I(A)(2)(a) to (d): cocoa powder (at least 20 % cocoa butter on the dry matter, at most
  9 % water); fat-reduced cocoa (less than 20 %); powdered chocolate (at least 32 % cocoa
  powder); drinking chocolate (at least 25 % cocoa powder, with 'fat-reduced' where the powder
  is fat-reduced).
* Annex I(A)(3): chocolate at least 35 % total dry cocoa solids, of which at least 18 % cocoa
  butter and at least 14 % dry non-fat cocoa solids; vermicelli or flakes 32 / 12 / 14;
  couverture 35 / 31 / 2,5; Gianduja nut chocolate from chocolate with 32 % total and 8 % non-fat
  cocoa solids, 20 to 40 g ground hazelnuts per 100 g, at most 5 % dry milk solids, nuts in
  total at most 60 %.
* Annex I(A)(4): milk chocolate at least 25 % total dry cocoa solids, 14 % dry milk solids,
  2,5 % dry non-fat cocoa solids, 3,5 % milk fat and 25 % total fat (cocoa butter and milk fat);
  vermicelli or flakes 20 / 12 / total fat 12; couverture total fat 31; Gianduja nut milk
  chocolate from milk chocolate with 10 % dry milk solids, 15 to 40 g ground hazelnuts per
  100 g, nuts in total at most 60 %; 'cream' at least 5,5 % milk fat, 'skimmed milk' at most
  1 % milk fat; point (d): Ireland, Malta and the United Kingdom may authorise 'milk chocolate'
  for family milk chocolate, with 'milk solids: ... % minimum'.
* Annex I(A)(5): family milk chocolate 20 / 20 / 2,5 / milk fat 5 / total fat 25.
* Annex I(A)(6): white chocolate, at least 20 % cocoa butter and 14 % dry milk solids, of which
  at least 3,5 % milk fat.
* Annex I(A)(7): filled chocolate, outer part one of the products of points 3 to 6, not bakery
  products, pastry, biscuit or edible ice inside, outer chocolate at least 25 % of the total.
* Annex I(A)(8), (9): chocolate a la taza 35 / 18 / 14 with at most 8 % flour or starch;
  chocolate familiar a la taza 30 / 18 / 12 with at most 18 % flour or starch.
* Annex I(A)(10): a chocolate or praline, single-mouthful size, filled chocolate or chocolate
  of points 3 to 6 with other edible substances, chocolate at least 25 % of the total.
* Annex I(B): other edible substances at most 40 % of the finished product, no animal fats not
  deriving solely from milk, flour or starch only in points 8 and 9, no flavourings mimicking
  the taste of chocolate or milk fat (points 2 to 6, 8 and 9).
* Annex I(C): minimum contents after deducting Section B ingredients, and for points 7 and 10
  also the filling; the chocolate share of points 7 and 10 on the total including the filling.
* Art. 2(1) and Annex II: vegetable fats other than cocoa butter only in points 3, 4, 5, 6, 8
  and 9, only the six fats of Annex II (illipe, palm oil, sal, shea, kokum gurgi, mango kernel)
  meeting criteria (a) to (c), at most 5 % of the finished product after deducting the Section
  B edible matter, without reducing the cocoa butter or total dry cocoa solids minima; coconut
  oil only where a Member State allows it in chocolate for ice cream. Art. 2(2): the statement
  'contains vegetable fats in addition to cocoa butter', conspicuous and legible, in the field
  of vision of the list of ingredients, separate from it, lettering at least as large, in bold,
  with the sales name nearby. Art. 2(3), (4): Annex II amended under Art. 95 EC; Commission
  proposal by 3 February 2006.
* Art. 3: Directive 79/112/EEC applies; (1) the sales names are reserved and compulsory, with
  additional customary use for products that cannot be confused; (2) 'assorted chocolates' for
  points 3, 4, 5, 6, 7 and 10; (3) 'cocoa solids: ... % minimum' for points 2(c), 2(d), 3, 4, 5,
  8 and 9 (not white chocolate, filled chocolate or pralines); (4) cocoa butter content for
  points 2(b) and fat-reduced 2(d); (5) quality descriptors only for chocolate (43 % total,
  26 % cocoa butter), milk chocolate (30 % total cocoa, 18 % dry milk solids, 4,5 % milk fat) and
  couverture chocolate (16 % dry non-fat cocoa solids).
* Art. 4: no national provisions not provided for by the Directive.
* Arts. 5, 6: delegated acts only for Annex I, Sections C and D; five years from
  18 November 2013, report nine months before the end, tacit extension unless opposed three
  months before the end of each period; revocation from the day after publication or a later
  date; two months for objections, extended by two months.
* Art. 7: Directive 73/241/EEC repealed from 3 August 2003. Art. 8: transposition before
  3 August 2003, marketing rules from that date, stocks labelled before it under Directive
  73/241/EEC until exhausted. Art. 9: in force on the day of publication (3 August 2000).
  Art. 10: addressed to the Member States.

Case law (operative parts read on CELLAR in this run):
* C-47/09 Commission v Italy (25 November 2010): adding 'pure' to the sales name of chocolate
  products without vegetable fats other than cocoa butter infringes Art. 3(5), and Art. 3(1)
  read with Art. 2(1)(a) of Directive 2000/13/EC. The Court (paras. 29, 36, 45) reads Arts. 3
  and 4 as a full harmonisation of sales names, and (paras. 33, 41) accepts a neutral and
  objective statement of the absence of other vegetable fats in another part of the labelling.
  Here: `ChocolateLabel.pure`, `ChocolateLabel.noOtherVegetableFats`, `pure_never_compliant`,
  `NationalMeasure.additionalSalesName`.
* C-12/00 Commission v Spain and C-14/00 Commission v Italy (16 January 2003), on the
  predecessor Directive 73/241/EEC and Art. 30 EC (now Art. 34 TFEU): a Member State may not
  ban, or impose the name 'chocolate substitute' on, chocolate with other vegetable fats lawfully
  made in another Member State. These are predecessor case law, not rulings on this Directive;
  Art. 2(2) now states the free movement expressly. Here: `NationalMeasure.substituteName`.

Assumptions:
* Annex I(C): all weights are given per product; `Recipe.base` is the product without the
  Section B edible substances, and the vegetable fats of Art. 2 stay in the base (Section B(1)
  is "without prejudice to Article 2"). A base of zero meets no definition.
* Total dry cocoa solids are cocoa butter plus dry non-fat cocoa solids; dry milk solids
  include milk fat; total fat is cocoa butter plus milk fat (as the text says), not the
  vegetable fats.
* The variants of points 3(b) and 4(b) replace only the figures they state; the other figures
  of point (a) still apply (so milk couverture keeps 25 % cocoa, 14 % milk solids, 2,5 %
  non-fat cocoa solids and 3,5 % milk fat). Point 4(c) applies to the plain name only and
  replaces the 3,5 % milk fat figure (otherwise 'skimmed milk' could never be met).
* Gianduja: the 32 % / 8 % (and the remaining 18 % cocoa butter) figures apply to the chocolate
  component (base minus nuts and, for the dark kind, milk); the hazelnut, milk and 60 % nut
  limits are on the base; the hazelnuts and nuts are part of the definition, not Section B
  additions, so the 40 % Section B ceiling does not count them.
* White chocolate: the 3,5 % milk fat is a share of the product; "obtained from cocoa butter,
  milk or milk products and sugars" is read as excluding dry non-fat cocoa solids.
* Nuts: the ground hazelnut and whole nut fields are used only for Gianduja; in any other
  product nuts are Section B edible substances, so a recipe with those fields fails the other
  names.
* Annex I(A)(4)(d): the indication is required only where the family milk chocolate is sold as
  'milk chocolate' in an authorising State, and it states 20 % (the amount laid down for point
  5); 'in all three cases' could also be read as requiring it on ordinary milk chocolate there.
  The national authorisation is a Boolean input.
* Art. 3(3): the total dry cocoa solids of a cocoa mixture are the dry matter of the powder
  used, in proportion to its weight.
* Annex I(C), second paragraph: the chocolate share of points 7 and 10 counts the Section B
  additions of the chocolate part.
* Chocolate a la taza and familiar a la taza need some flour or starch, at most 8 % or 18 % of
  the base.
* Fat-reduced cocoa (point 2(b)) keeps the 9 % water ceiling of point 2(a). Water is a share of
  the total; the cocoa powder used in points 2(c) and (d) is a product of point 2(a) or (b).
* Art. 3(3): the declared minimum must not exceed the actual content. Art. 3(4): the content
  must be shown; its accuracy is not checked.
* Art. 3: Directive 79/112/EEC was repealed and replaced by Directive 2000/13/EC, itself replaced
  by Regulation (EU) No 1169/2011; the reference is read as one to Regulation 1169/2011 and
  modelled with `FoodInformation.compliant` (the repeal clauses were not read in this run). The
  'lettering at least as large' of Art. 2(2) is compared with the x-height of the FoodInformation
  label.
* Annex I(A)(4)(d) still names the United Kingdom; the text is transcribed as it stands.
* Art. 6(2): a delegation opposed in period `k` ends at the end of that period (exclusive). The
  extension of the objection period runs two months from the end of the first two months.
-/

namespace EuLaw.Food.Chocolate

open EuLaw.Time

/-! ## Percentages in basis points -/

/-- Helper for Annex I: `part` is at least `bp` basis points of `whole`. -/
def atLeast (bp part whole : Nat) : Bool := decide (bp * whole ≤ part * 10000)

/-- Helper for Annex I: `part` is at most `bp` basis points of `whole`. -/
def atMost (bp part whole : Nat) : Bool := decide (part * 10000 ≤ bp * whole)

/-- Helper for Annex I(A)(2)(b): `part` is less than `bp` basis points of `whole`. -/
def below (bp part whole : Nat) : Bool := decide (part * 10000 < bp * whole)

/-- Helper for Annex I: a higher minimum is harder to meet. -/
theorem atLeast_mono {a b part whole : Nat} (h : a ≤ b) (hb : atLeast b part whole = true) :
    atLeast a part whole = true := by
  simp only [atLeast, decide_eq_true_eq] at hb ⊢
  exact Nat.le_trans (Nat.mul_le_mul h (Nat.le_refl _)) hb

/-- Helper for Annex I: a higher maximum is easier to meet. -/
theorem atMost_mono {a b part whole : Nat} (h : a ≤ b) (ha : atMost a part whole = true) :
    atMost b part whole = true := by
  simp only [atMost, decide_eq_true_eq] at ha ⊢
  exact Nat.le_trans ha (Nat.mul_le_mul h (Nat.le_refl _))

/-! ## Annex I(A): points and sales names -/

/-- Annex I(A): the ten points (point 2 split into its letters). -/
inductive AnnexPoint where
  | p1 | p2a | p2b | p2c | p2d | p3 | p4 | p5 | p6 | p7 | p8 | p9 | p10
  deriving DecidableEq, Repr

/-- Annex I(A): the sales names, with the variants of points 3(b), 4(b) and 4(c). -/
inductive SalesName where
  /-- Point 1. -/
  | cocoaButter
  /-- Point 2(a): 'cocoa powder', 'cocoa'. -/
  | cocoaPowder
  /-- Point 2(b): 'fat-reduced cocoa', 'fat-reduced cocoa powder'. -/
  | fatReducedCocoa
  /-- Point 2(c): 'powdered chocolate', 'chocolate in powder'. -/
  | powderedChocolate
  /-- Point 2(d): 'drinking chocolate', 'sweetened cocoa', 'sweetened cocoa powder'. -/
  | drinkingChocolate
  /-- Point 3(a). -/
  | chocolate
  /-- Point 3(b), first indent: 'vermicelli' or 'flakes'. -/
  | chocolateVermicelli
  /-- Point 3(b), second indent. -/
  | couvertureChocolate
  /-- Point 3(b), third indent: 'Gianduja' nut chocolate. -/
  | giandujaChocolate
  /-- Point 4(a). -/
  | milkChocolate
  /-- Point 4(b), first indent. -/
  | milkChocolateVermicelli
  /-- Point 4(b), second indent. -/
  | milkCouvertureChocolate
  /-- Point 4(b), third indent: 'Gianduja' nut milk chocolate. -/
  | giandujaMilkChocolate
  /-- Point 4(c), first indent: 'cream chocolate'. -/
  | creamChocolate
  /-- Point 4(c), second indent: 'skimmed milk chocolate'. -/
  | skimmedMilkChocolate
  /-- Point 5. -/
  | familyMilkChocolate
  /-- Point 6. -/
  | whiteChocolate
  /-- Point 7: 'filled chocolate', 'chocolate with ... filling', 'chocolate with ... centre'. -/
  | filledChocolate
  /-- Point 8. -/
  | chocolateALaTaza
  /-- Point 9. -/
  | chocolateFamiliarALaTaza
  /-- Point 10: 'a chocolate' or 'a praline'. -/
  | praline
  deriving DecidableEq, Repr

/-- Annex I(A): the point defining each sales name. -/
def SalesName.point : SalesName → AnnexPoint
  | .cocoaButter => .p1
  | .cocoaPowder => .p2a
  | .fatReducedCocoa => .p2b
  | .powderedChocolate => .p2c
  | .drinkingChocolate => .p2d
  | .chocolate | .chocolateVermicelli | .couvertureChocolate | .giandujaChocolate => .p3
  | .milkChocolate | .milkChocolateVermicelli | .milkCouvertureChocolate
  | .giandujaMilkChocolate | .creamChocolate | .skimmedMilkChocolate => .p4
  | .familyMilkChocolate => .p5
  | .whiteChocolate => .p6
  | .filledChocolate => .p7
  | .chocolateALaTaza => .p8
  | .chocolateFamiliarALaTaza => .p9
  | .praline => .p10

/-- Annex I(A): every sales name, in the order of the Annex. -/
def allNames : List SalesName :=
  [.cocoaButter, .cocoaPowder, .fatReducedCocoa, .powderedChocolate, .drinkingChocolate,
   .chocolate, .chocolateVermicelli, .couvertureChocolate, .giandujaChocolate, .milkChocolate,
   .milkChocolateVermicelli, .milkCouvertureChocolate, .giandujaMilkChocolate, .creamChocolate,
   .skimmedMilkChocolate, .familyMilkChocolate, .whiteChocolate, .filledChocolate,
   .chocolateALaTaza, .chocolateFamiliarALaTaza, .praline]

/-- Annex I(A): `allNames` lists every sales name. -/
theorem allNames_complete (n : SalesName) : n ∈ allNames := by cases n <;> decide

/-- Art. 2(1): the products to which other vegetable fats may be added. -/
def art2Points : List AnnexPoint := [.p3, .p4, .p5, .p6, .p8, .p9]

/-- Art. 3(2): the products that may be sold as 'assorted chocolates'. -/
def art3_2Points : List AnnexPoint := [.p3, .p4, .p5, .p6, .p7, .p10]

/-- Art. 3(3): the products whose labelling states the total dry cocoa solids. -/
def art3_3Points : List AnnexPoint := [.p2c, .p2d, .p3, .p4, .p5, .p8, .p9]

/-- Annex I(A)(7), (10): the products that may form the chocolate of a filled chocolate or of a
    praline (points 3, 4, 5 and 6). -/
def shellPoints : List AnnexPoint := [.p3, .p4, .p5, .p6]

/-- Annex I(B)(2): the products to which no flavouring mimicking chocolate or milk fat may be
    added. -/
def flavouringPoints : List AnnexPoint := [.p2a, .p2b, .p2c, .p2d, .p3, .p4, .p5, .p6, .p8, .p9]

/-! ## Annex II: vegetable fats other than cocoa butter -/

/-- Annex II: vegetable fats (the six listed, coconut oil and any other). -/
inductive VegetableFat where
  /-- 1. Illipe, Borneo tallow or Tengkawang (Shorea spp.). -/
  | illipe
  /-- 2. Palm-oil (Elaeis guineensis, Elaeis olifera). -/
  | palmOil
  /-- 3. Sal (Shorea robusta). -/
  | sal
  /-- 4. Shea (Butyrospermum parkii). -/
  | shea
  /-- 5. Kokum gurgi (Garcinia indica). -/
  | kokumGurgi
  /-- 6. Mango kernel (Mangifera indica). -/
  | mangoKernel
  /-- Coconut oil, last paragraph of Annex II. -/
  | coconut
  /-- Any other vegetable fat. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II: the list of the six permitted fats. -/
def annexIIList : List VegetableFat := [.illipe, .palmOil, .sal, .shea, .kokumGurgi, .mangoKernel]

/-- Annex II: a fat may be used if listed, or (coconut oil) where the Member State allows it in
    chocolate used for the manufacture of ice cream and similar frozen products. -/
def VegetableFat.permitted (coconutAllowed forIceCream : Bool) (f : VegetableFat) : Bool :=
  annexIIList.contains f || (f == .coconut && coconutAllowed && forIceCream)

/-- Annex II: the list has six fats. -/
theorem annexIIList_length : annexIIList.length = 6 := rfl

/-! ## Annex I(A)(3) to (9): the recipe -/

/-- Annex I(A)(3) to (9): a solid chocolate product, by weight of each component (any unit,
    for example mg). -/
structure Recipe where
  /-- Cocoa butter. -/
  cocoaButter : Nat := 0
  /-- Dry non-fat cocoa solids. -/
  nonFatCocoa : Nat := 0
  /-- Milk fat. -/
  milkFat : Nat := 0
  /-- Dry non-fat milk solids. -/
  milkNonFat : Nat := 0
  /-- Art. 2(1): vegetable fats other than cocoa butter. -/
  vegetableFat : Nat := 0
  /-- Art. 2(1), Annex II: the kinds of those fats. -/
  fats : List VegetableFat := []
  /-- Annex II, criteria (a) to (c): non-lauric, rich in POP, POSt and StOSt, miscible with
      cocoa butter, obtained only by refining or fractionation. -/
  fatsMeetCriteria : Bool := true
  /-- Annex I(D): sugars. -/
  sugars : Nat := 0
  /-- Annex I(A)(8), (9): flour or starch from wheat, rice or maize. -/
  flourStarch : Nat := 0
  /-- Annex I(A)(3)(b), (4)(b): finely ground hazelnuts (Gianduja). -/
  groundHazelnuts : Nat := 0
  /-- Annex I(A)(3)(b), (4)(b): whole or broken almonds, hazelnuts and other nuts (Gianduja). -/
  wholeNuts : Nat := 0
  /-- Annex I(B)(1): other edible substances added. -/
  sectionB : Nat := 0
  /-- Anything else (emulsifiers, flavourings, water). -/
  rest : Nat := 0
  /-- Annex I(A)(3)(b), (4)(b): presented in the form of granules or flakes. -/
  granulesOrFlakes : Bool := false
  /-- Annex I(B)(1): animal fats or preparations not deriving solely from milk added. -/
  animalFatNotMilk : Bool := false
  /-- Annex I(B)(2): flavouring mimicking the taste of chocolate or milk fat added. -/
  mimickingFlavouring : Bool := false
  /-- Annex II, last paragraph: chocolate used for ice cream or similar frozen products. -/
  forIceCream : Bool := false
  deriving DecidableEq, Repr

/-- Annex I(C): the weight on which minimum contents are calculated (without Section B
    ingredients). -/
def Recipe.base (r : Recipe) : Nat :=
  r.cocoaButter + r.nonFatCocoa + r.milkFat + r.milkNonFat + r.vegetableFat + r.sugars +
    r.flourStarch + r.groundHazelnuts + r.wholeNuts + r.rest

/-- Annex I(B)(1): the total weight of the finished product. -/
def Recipe.total (r : Recipe) : Nat := r.base + r.sectionB

/-- Annex I(A)(3): total dry cocoa solids (cocoa butter and dry non-fat cocoa solids). -/
def Recipe.cocoaSolids (r : Recipe) : Nat := r.cocoaButter + r.nonFatCocoa

/-- Annex I(A)(4) to (6): dry milk solids, including milk fat. -/
def Recipe.milkSolids (r : Recipe) : Nat := r.milkFat + r.milkNonFat

/-- Annex I(A)(4), (5): total fat (cocoa butter and milk fat). -/
def Recipe.totalFat (r : Recipe) : Nat := r.cocoaButter + r.milkFat

/-- Annex I(A)(3)(b), third indent: the chocolate component of Gianduja nut chocolate (the base
    without nuts and milk). -/
def Recipe.chocolatePart (r : Recipe) : Nat :=
  r.cocoaButter + r.nonFatCocoa + r.vegetableFat + r.sugars + r.flourStarch + r.rest

/-- Annex I(A)(4)(b), third indent: the milk chocolate component of Gianduja nut milk
    chocolate (the base without nuts). -/
def Recipe.milkChocolatePart (r : Recipe) : Nat := r.chocolatePart + r.milkSolids

/-- Annex I(A)(3), (8), (9): minima for chocolate without milk, in basis points. -/
structure DarkMinima where
  /-- Total dry cocoa solids. -/
  total : Nat
  /-- Cocoa butter. -/
  butter : Nat
  /-- Dry non-fat cocoa solids. -/
  nonFat : Nat
  deriving DecidableEq, Repr

/-- Annex I(A)(3), (8), (9) with (C): a recipe meets the minima on its base. -/
def DarkMinima.meets (m : DarkMinima) (r : Recipe) : Bool :=
  decide (0 < r.base) && atLeast m.total r.cocoaSolids r.base &&
    atLeast m.butter r.cocoaButter r.base && atLeast m.nonFat r.nonFatCocoa r.base

/-- Annex I(A)(3)(a): 35 % total, 18 % cocoa butter, 14 % dry non-fat cocoa solids. -/
def chocolateMin : DarkMinima := ⟨3500, 1800, 1400⟩

/-- Annex I(A)(3)(b), first indent: vermicelli or flakes, 32 / 12 / 14. -/
def vermicelliMin : DarkMinima := ⟨3200, 1200, 1400⟩

/-- Annex I(A)(3)(b), second indent: couverture, 35 / 31 / 2,5. -/
def couvertureMin : DarkMinima := ⟨3500, 3100, 250⟩

/-- Annex I(A)(3)(b), third indent: the chocolate of Gianduja, 32 % total, 8 % non-fat cocoa
    solids (cocoa butter of point (a) kept, see Assumptions). -/
def giandujaMin : DarkMinima := ⟨3200, 1800, 800⟩

/-- Annex I(A)(8): chocolate a la taza, 35 / 18 / 14. -/
def tazaMin : DarkMinima := ⟨3500, 1800, 1400⟩

/-- Annex I(A)(9): chocolate familiar a la taza, 30 / 18 / 12. -/
def familiarTazaMin : DarkMinima := ⟨3000, 1800, 1200⟩

/-- Annex I(A)(4), (5): minima for milk chocolate, in basis points. -/
structure MilkMinima where
  /-- Total dry cocoa solids. -/
  cocoa : Nat
  /-- Dry milk solids. -/
  milkSolids : Nat
  /-- Dry non-fat cocoa solids. -/
  nonFatCocoa : Nat
  /-- Minimum milk fat. -/
  milkFatMin : Nat
  /-- Maximum milk fat (point 4(c), 'skimmed milk'). -/
  milkFatMax : Option Nat := none
  /-- Total fat (cocoa butter and milk fat). -/
  totalFat : Nat
  deriving DecidableEq, Repr

/-- Annex I(A)(4), (5) with (C): a recipe meets the milk minima on the given weight. -/
def MilkMinima.meetsOn (m : MilkMinima) (r : Recipe) (w : Nat) : Bool :=
  decide (0 < w) && atLeast m.cocoa r.cocoaSolids w && atLeast m.milkSolids r.milkSolids w &&
    atLeast m.nonFatCocoa r.nonFatCocoa w && atLeast m.milkFatMin r.milkFat w &&
    (match m.milkFatMax with
     | none => true
     | some x => atMost x r.milkFat w) &&
    atLeast m.totalFat r.totalFat w

/-- Annex I(A)(4), (5) with (C): a recipe meets the milk minima on its base. -/
def MilkMinima.meets (m : MilkMinima) (r : Recipe) : Bool := m.meetsOn r r.base

/-- Annex I(A)(4)(a): 25 % cocoa, 14 % milk solids, 2,5 % non-fat cocoa, 3,5 % milk fat, 25 %
    total fat. -/
def milkChocolateMin : MilkMinima :=
  { cocoa := 2500, milkSolids := 1400, nonFatCocoa := 250, milkFatMin := 350, totalFat := 2500 }

/-- Annex I(A)(4)(b), first indent: vermicelli or flakes, 20 % cocoa, 12 % milk solids, 12 %
    total fat. -/
def milkVermicelliMin : MilkMinima :=
  { milkChocolateMin with cocoa := 2000, milkSolids := 1200, totalFat := 1200 }

/-- Annex I(A)(4)(b), second indent: couverture, 31 % total fat. -/
def milkCouvertureMin : MilkMinima := { milkChocolateMin with totalFat := 3100 }

/-- Annex I(A)(4)(b), third indent: the milk chocolate of Gianduja, 10 % milk solids. -/
def giandujaMilkMin : MilkMinima := { milkChocolateMin with milkSolids := 1000 }

/-- Annex I(A)(4)(c), first indent: 'cream', at least 5,5 % milk fat. -/
def creamMin : MilkMinima := { milkChocolateMin with milkFatMin := 550 }

/-- Annex I(A)(4)(c), second indent: 'skimmed milk', at most 1 % milk fat. -/
def skimmedMin : MilkMinima := { milkChocolateMin with milkFatMin := 0, milkFatMax := some 100 }

/-- Annex I(A)(5): family milk chocolate, 20 / 20 / 2,5 / milk fat 5 / total fat 25. -/
def familyMin : MilkMinima :=
  { cocoa := 2000, milkSolids := 2000, nonFatCocoa := 250, milkFatMin := 500, totalFat := 2500 }

/-- Annex I(A)(3)(b), third indent: Gianduja nut chocolate. -/
def giandujaOk (r : Recipe) : Bool :=
  decide (0 < r.chocolatePart) && atLeast giandujaMin.total r.cocoaSolids r.chocolatePart &&
    atLeast giandujaMin.butter r.cocoaButter r.chocolatePart &&
    atLeast giandujaMin.nonFat r.nonFatCocoa r.chocolatePart &&
    atLeast 2000 r.groundHazelnuts r.base && atMost 4000 r.groundHazelnuts r.base &&
    atMost 500 r.milkSolids r.base && atMost 6000 (r.groundHazelnuts + r.wholeNuts) r.base

/-- Annex I(A)(4)(b), third indent: Gianduja nut milk chocolate. -/
def giandujaMilkOk (r : Recipe) : Bool :=
  giandujaMilkMin.meetsOn r r.milkChocolatePart &&
    atLeast 1500 r.groundHazelnuts r.base && atMost 4000 r.groundHazelnuts r.base &&
    atMost 6000 (r.groundHazelnuts + r.wholeNuts) r.base

/-- Annex I(A)(6): white chocolate, 20 % cocoa butter, 14 % milk solids, 3,5 % milk fat. -/
def whiteOk (r : Recipe) : Bool :=
  decide (0 < r.base) && r.nonFatCocoa == 0 && atLeast 2000 r.cocoaButter r.base && atLeast 1400 r.milkSolids r.base &&
    atLeast 350 r.milkFat r.base

/-- Annex I(A)(3) to (6), (8), (9): the composition required by each sales name of a solid
    product. -/
def meets (n : SalesName) (r : Recipe) : Bool :=
  match n with
  | .chocolate => chocolateMin.meets r
  | .chocolateVermicelli => r.granulesOrFlakes && vermicelliMin.meets r
  | .couvertureChocolate => couvertureMin.meets r
  | .giandujaChocolate => giandujaOk r
  | .milkChocolate => milkChocolateMin.meets r
  | .milkChocolateVermicelli => r.granulesOrFlakes && milkVermicelliMin.meets r
  | .milkCouvertureChocolate => milkCouvertureMin.meets r
  | .giandujaMilkChocolate => giandujaMilkOk r
  | .creamChocolate => creamMin.meets r
  | .skimmedMilkChocolate => skimmedMin.meets r
  | .familyMilkChocolate => familyMin.meets r
  | .whiteChocolate => whiteOk r
  | .chocolateALaTaza => tazaMin.meets r && atMost 800 r.flourStarch r.base
  | .chocolateFamiliarALaTaza => familiarTazaMin.meets r && atMost 1800 r.flourStarch r.base
  | _ => false

/-! ## Annex I(B) and Art. 2(1) -/

/-- Annex I(A)(8), (9) and (B)(1), second indent: flour or starch only (and necessarily) in
    chocolate a la taza and chocolate familiar a la taza. -/
def flourOk (pt : AnnexPoint) (r : Recipe) : Bool :=
  if pt = .p8 ∨ pt = .p9 then decide (0 < r.flourStarch) else r.flourStarch == 0

/-- Annex I(B)(1), (2): other edible substances at most 40 % of the finished product, no animal
    fat not deriving solely from milk, no flavouring mimicking chocolate or milk fat. -/
def sectionBOk (pt : AnnexPoint) (r : Recipe) : Bool :=
  atMost 4000 r.sectionB r.total && !r.animalFatNotMilk &&
    !(flavouringPoints.contains pt && r.mimickingFlavouring)

/-- Art. 2(1) and Annex II: other vegetable fats only in points 3, 4, 5, 6, 8 and 9, only
    permitted fats meeting criteria (a) to (c), at most 5 % of the finished product after
    deducting the Section B edible matter. The minima are checked separately, on cocoa butter
    alone ("without reducing the minimum content"). -/
def vegFatOk (coconutAllowed : Bool) (pt : AnnexPoint) (r : Recipe) : Bool :=
  r.vegetableFat == 0 ||
    (art2Points.contains pt && atMost 500 r.vegetableFat r.base && r.fatsMeetCriteria &&
      !r.fats.isEmpty && r.fats.all (VegetableFat.permitted coconutAllowed r.forIceCream))

/-- Annex I(A)(3)(b), (4)(b): the nut fields are only for Gianduja (other nuts are Section B
    substances, see Assumptions). -/
def nutsOk (n : SalesName) (r : Recipe) : Bool :=
  n == .giandujaChocolate || n == .giandujaMilkChocolate || r.groundHazelnuts + r.wholeNuts == 0

/-- Annex I(A), (B) and Art. 2(1): a solid product may bear the sales name. -/
def solidQualifies (coconutAllowed : Bool) (n : SalesName) (r : Recipe) : Bool :=
  flourOk n.point r &&
    (meets n r && nutsOk n r && sectionBOk n.point r && vegFatOk coconutAllowed n.point r)

/-! ## Annex I(A)(1), (2): cocoa butter and cocoa powders -/

/-- Annex I(A)(1): analysis of a cocoa butter, in basis points. -/
structure CocoaButterFacts where
  /-- Free fatty acids, expressed as oleic acid. -/
  freeFattyAcids : Nat
  /-- Unsaponifiable matter (petroleum ether). -/
  unsaponifiable : Nat
  /-- Press cocoa butter. -/
  press : Bool := false
  deriving DecidableEq, Repr

/-- Annex I(A)(1): at most 1,75 % free fatty acids and 0,5 % unsaponifiable matter (0,35 % for
    press cocoa butter). -/
def CocoaButterFacts.ok (b : CocoaButterFacts) : Bool :=
  decide (b.freeFattyAcids ≤ 175) && decide (b.unsaponifiable ≤ if b.press then 35 else 50)

/-- Annex I(A)(2)(a), (b): a cocoa powder, by weight. -/
structure CocoaPowder where
  /-- Cocoa butter. -/
  cocoaButter : Nat
  /-- Dry matter (all dry cocoa solids). -/
  dryMatter : Nat
  /-- Water. -/
  water : Nat
  /-- Total weight. -/
  total : Nat
  /-- Annex I(B)(2): flavouring mimicking chocolate or milk fat. -/
  mimickingFlavouring : Bool := false
  deriving DecidableEq, Repr

/-- Annex I(A)(2)(a): at least 20 % cocoa butter on the dry matter, at most 9 % water. -/
def CocoaPowder.isCocoaPowder (p : CocoaPowder) : Bool :=
  decide (0 < p.dryMatter) && atLeast 2000 p.cocoaButter p.dryMatter && atMost 900 p.water p.total

/-- Annex I(A)(2)(b): less than 20 % cocoa butter on the dry matter (water as in (a)). -/
def CocoaPowder.isFatReduced (p : CocoaPowder) : Bool :=
  decide (0 < p.dryMatter) && below 2000 p.cocoaButter p.dryMatter && atMost 900 p.water p.total

/-- Annex I(A)(2)(c), (d): a mixture of cocoa powder and sugars. -/
structure CocoaMix where
  /-- The cocoa powder used. -/
  powder : CocoaPowder
  /-- Weight of cocoa powder in the mixture. -/
  powderWeight : Nat
  /-- Total weight of the mixture. -/
  total : Nat
  /-- Annex I(B)(2): flavouring mimicking chocolate or milk fat. -/
  mimickingFlavouring : Bool := false
  deriving DecidableEq, Repr

/-- Annex I(A)(2)(c), (d): the powder is a product of point 2(a) or (b). -/
def CocoaMix.powderOk (m : CocoaMix) : Bool := m.powder.isCocoaPowder || m.powder.isFatReduced

/-- Annex I(A)(2)(c): powdered chocolate, at least 32 % cocoa powder. -/
def CocoaMix.isPowdered (m : CocoaMix) : Bool :=
  m.powderOk && decide (0 < m.total) && atLeast 3200 m.powderWeight m.total

/-- Annex I(A)(2)(d): drinking chocolate, at least 25 % cocoa powder. -/
def CocoaMix.isDrinking (m : CocoaMix) : Bool :=
  m.powderOk && decide (0 < m.total) && atLeast 2500 m.powderWeight m.total

/-- Annex I(A)(2)(d), Art. 3(4): the drinking chocolate is fat-reduced as defined at (b). -/
def CocoaMix.fatReduced (m : CocoaMix) : Bool := m.powder.isFatReduced

/-! ## Annex I(A)(7), (10): filled chocolate and pralines -/

/-- Annex I(A)(7): what the inside of a filled product consists of. -/
inductive FillingKind where
  | bakery | pastry | biscuit | edibleIce | other
  deriving DecidableEq, Repr

/-- Annex I(A)(7): fillings that exclude the designation. -/
def FillingKind.excluded : FillingKind → Bool
  | .bakery | .pastry | .biscuit | .edibleIce => true
  | .other => false

/-- Annex I(A)(7), (10): chocolate combined with something else. -/
structure Composite where
  /-- The chocolate part, a product of points 3 to 6 (Annex I(C): minima on it alone). -/
  chocolate : Recipe
  /-- The sales name the chocolate part meets. -/
  chocolateName : SalesName
  /-- Weight of the filling or other edible substances. -/
  other : Nat
  /-- What the filling consists of. -/
  otherKind : FillingKind := .other
  /-- The chocolate is the outer part. -/
  enclosed : Bool := true
  /-- Single-mouthful size (point 10). -/
  mouthful : Bool := false
  deriving DecidableEq, Repr

/-- Annex I(C), second paragraph: chocolate at least 25 % of the total including the filling. -/
def Composite.chocolateShareOk (c : Composite) : Bool :=
  atLeast 2500 c.chocolate.total (c.chocolate.total + c.other)

/-- Annex I(A)(7), (10): the chocolate part is a product of points 3, 4, 5 or 6. -/
def Composite.chocolatePartOk (coconutAllowed : Bool) (c : Composite) : Bool :=
  shellPoints.contains c.chocolateName.point &&
    solidQualifies coconutAllowed c.chocolateName c.chocolate

/-- Annex I(A)(7): filled chocolate. -/
def Composite.isFilled (coconutAllowed : Bool) (c : Composite) : Bool :=
  c.enclosed && !c.otherKind.excluded && c.chocolatePartOk coconutAllowed && c.chocolateShareOk

/-- Annex I(A)(10): a chocolate or praline, single-mouthful size, filled chocolate or chocolate
    with other edible substances, chocolate at least 25 %. -/
def Composite.isPraline (coconutAllowed : Bool) (c : Composite) : Bool :=
  c.mouthful && (c.isFilled coconutAllowed || (c.chocolatePartOk coconutAllowed && c.chocolateShareOk))

/-! ## Classification -/

/-- Art. 1, Annex I: a cocoa or chocolate product. -/
inductive Product where
  | butter (b : CocoaButterFacts)
  | powder (p : CocoaPowder)
  | mix (m : CocoaMix)
  | solid (r : Recipe)
  | composite (c : Composite)
  deriving DecidableEq, Repr

/-- Annex I(A), (B), Art. 2(1): the product may bear the sales name. `coconutAllowed` is the
    Annex II option of the Member State. -/
def qualifies (coconutAllowed : Bool) (n : SalesName) : Product → Bool
  | .butter b => n == .cocoaButter && b.ok
  | .powder p => !p.mimickingFlavouring &&
      ((n == .cocoaPowder && p.isCocoaPowder) || (n == .fatReducedCocoa && p.isFatReduced))
  | .mix m => !m.mimickingFlavouring && !m.powder.mimickingFlavouring &&
      ((n == .powderedChocolate && m.isPowdered) || (n == .drinkingChocolate && m.isDrinking))
  | .solid r => solidQualifies coconutAllowed n r
  | .composite c =>
      (n == .filledChocolate && c.isFilled coconutAllowed) ||
        (n == .praline && c.isPraline coconutAllowed)

/-- Annex I(A): every sales name the product may bear (the definitions overlap). -/
def eligibleNames (coconutAllowed : Bool) (p : Product) : List SalesName :=
  allNames.filter (qualifies coconutAllowed · p)

/-- Art. 2(1): the weight of other vegetable fats in the product. -/
def Product.vegetableFat : Product → Nat
  | .solid r => r.vegetableFat
  | .composite c => c.chocolate.vegetableFat
  | _ => 0

/-- Art. 3(3): the actual total dry cocoa solids, in basis points (of the base for solid
    products; for mixtures, the dry matter of the powder used). -/
def Product.cocoaSolidsBp : Product → Nat
  | .solid r => r.cocoaSolids * 10000 / r.base
  | .mix m => m.powderWeight * m.powder.dryMatter * 10000 / (m.powder.total * m.total)
  | .powder p => p.dryMatter * 10000 / p.total
  | _ => 0

/-- Art. 3(4): the product is fat-reduced cocoa or fat-reduced drinking chocolate. -/
def Product.needsCocoaButterContent (n : SalesName) : Product → Bool
  | .powder p => n == .fatReducedCocoa && p.isFatReduced
  | .mix m => n == .drinkingChocolate && m.fatReduced
  | _ => false

/-! ## Art. 2(2), Art. 3: labelling -/

/-- Art. 2(2): the wording of the statement. -/
def vegFatWording : String := "contains vegetable fats in addition to cocoa butter"

/-- Art. 2(2): presentation of the vegetable fat statement. -/
structure VegFatStatement where
  /-- Conspicuous and clearly legible. -/
  conspicuous : Bool
  /-- In the same field of vision as the list of ingredients. -/
  sameFieldOfVision : Bool
  /-- Clearly separated from that list. -/
  separated : Bool
  /-- In bold. -/
  bold : Bool
  /-- With the sales name nearby (it may also appear elsewhere). -/
  salesNameNearby : Bool
  /-- x-height of the lettering, in hundredths of a mm. -/
  xHeight : Nat
  deriving DecidableEq, Repr

/-- Art. 2(2): the statement is properly presented, in lettering at least as large as the list
    of ingredients (x-height `listXHeight`). -/
def VegFatStatement.ok (s : VegFatStatement) (listXHeight : Nat) : Bool :=
  s.conspicuous && s.sameFieldOfVision && s.separated && s.bold && s.salesNameNearby &&
    decide (listXHeight ≤ s.xHeight)

/-- Annex I(A)(4)(d): the Member States named, and the others. -/
inductive Country where
  | ireland | malta | unitedKingdom | otherMemberState
  deriving DecidableEq, Repr

/-- Annex I(A)(4)(d): the countries that may authorise 'milk chocolate' for family milk
    chocolate. -/
def Country.mayAuthoriseFamilyAsMilk : Country → Bool
  | .ireland | .malta | .unitedKingdom => true
  | .otherMemberState => false

/-- Art. 2(2), Art. 3: the chocolate-specific elements of the labelling. -/
structure ChocolateLabel where
  /-- Art. 3(1): the sales name used. -/
  name : SalesName
  /-- Art. 3(5): a description relating to quality criteria supplements the name. -/
  qualityDescriptor : Bool := false
  /-- C-47/09: the adjective 'pure' is added to or incorporated in the sales name. -/
  pure : Bool := false
  /-- C-47/09, paras. 33, 41: a neutral statement elsewhere that no vegetable fats other than
      cocoa butter were added. -/
  noOtherVegetableFats : Bool := false
  /-- Art. 2(2): the vegetable fat statement. -/
  vegFat : Option VegFatStatement := none
  /-- Art. 3(3): 'cocoa solids: ... % minimum', in basis points. -/
  cocoaSolids : Option Nat := none
  /-- Art. 3(4): cocoa butter content, in basis points. -/
  cocoaButterContent : Option Nat := none
  /-- Annex I(A)(2)(d): the term 'fat-reduced' accompanies the name. -/
  fatReducedTerm : Bool := false
  /-- Annex I(A)(4)(d): 'milk solids: ... % minimum', in basis points. -/
  milkSolids : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 3(1) and Annex I(A)(4)(d): the sales name is the one of the product, or 'milk
    chocolate' for family milk chocolate where Ireland, Malta or the United Kingdom authorised it,
    with 'milk solids: 20 % minimum' (the amount laid down for point 5). -/
def nameOk (coconutAllowed : Bool) (country : Country) (authorised : Bool) (p : Product)
    (l : ChocolateLabel) : Bool :=
  qualifies coconutAllowed l.name p ||
    (l.name == .milkChocolate && country.mayAuthoriseFamilyAsMilk && authorised &&
      qualifies coconutAllowed .familyMilkChocolate p && l.milkSolids == some 2000)

/-- Art. 3(5): quality descriptions for chocolate (43 % total, 26 % cocoa butter), milk
    chocolate (30 % cocoa, 18 % milk solids, 4,5 % milk fat) and couverture chocolate (16 %
    dry non-fat cocoa solids). -/
def qualityOk (n : SalesName) (r : Recipe) : Bool :=
  match n with
  | .chocolate => atLeast 4300 r.cocoaSolids r.base && atLeast 2600 r.cocoaButter r.base
  | .milkChocolate =>
      atLeast 3000 r.cocoaSolids r.base && atLeast 1800 r.milkSolids r.base &&
        atLeast 450 r.milkFat r.base
  | .couvertureChocolate => atLeast 1600 r.nonFatCocoa r.base
  | _ => false

/-- Art. 3(5): the quality description is allowed for this product. -/
def qualityAllowed (n : SalesName) : Product → Bool
  | .solid r => qualityOk n r
  | _ => false

/-- Art. 3(3): the declared minimum is given and does not exceed the actual content. -/
def cocoaSolidsStatementOk (actual : Nat) : Option Nat → Bool
  | some d => decide (d ≤ actual)
  | none => false

/-- Arts. 2(2), 3(1), (3) to (5), Annex I(A)(2)(d) and (4)(d), and C-47/09: the chocolate
    labelling is compliant. `listXHeight` is the x-height of the list of ingredients. -/
def labelOk (coconutAllowed : Bool) (country : Country) (authorised : Bool) (p : Product)
    (l : ChocolateLabel) (listXHeight : Nat) : Bool :=
  nameOk coconutAllowed country authorised p l && !l.pure &&
    (!l.qualityDescriptor || qualityAllowed l.name p) &&
    (!l.noOtherVegetableFats || p.vegetableFat == 0) &&
    (p.vegetableFat == 0 ||
      match l.vegFat with
      | some s => s.ok listXHeight
      | none => false) &&
    (!art3_3Points.contains l.name.point || cocoaSolidsStatementOk p.cocoaSolidsBp l.cocoaSolids) &&
    (!p.needsCocoaButterContent l.name || l.cocoaButterContent.isSome) &&
    (!(l.name == .drinkingChocolate && p.needsCocoaButterContent l.name) || l.fatReducedTerm)

/-- Art. 3, first sentence: the general labelling rules (Directive 79/112/EEC, now Regulation
    (EU) No 1169/2011, see Assumptions) and the chocolate rules both apply. -/
def fullyCompliant (coconutAllowed : Bool) (country : Country) (authorised : Bool) (p : Product)
    (food : FoodInformation.Food) (fl : FoodInformation.Label) (l : ChocolateLabel) : Bool :=
  FoodInformation.compliant food fl && labelOk coconutAllowed country authorised p l fl.xHeight

/-- Art. 3(1), second subparagraph: a sales name of Annex I may also designate another product
    under national provisions or customs, if it cannot be confused with an Annex I product. -/
def additionalUseOk (nationalCustom confusable : Bool) : Bool := nationalCustom && !confusable

/-- Art. 3(2): an assortment of products of points 3, 4, 5, 6, 7 and 10 may be sold as
    'assorted chocolates' or 'assorted filled chocolates', with a single list of ingredients. -/
def assortmentNameOk (items : List SalesName) : Bool :=
  !items.isEmpty && items.all (fun n => art3_2Points.contains n.point)

/-! ## Art. 4: no other national provisions -/

/-- Art. 4: kinds of national measure for the products of Annex I. -/
inductive NationalMeasure where
  /-- A further sales name, such as 'pure chocolate' (C-47/09). -/
  | additionalSalesName
  /-- Requiring 'chocolate substitute' for products with other vegetable fats (C-14/00 under
      Directive 73/241/EEC; now Art. 2(2)). -/
  | substituteName
  /-- Barring compliant products with other vegetable fats from marketing under their name
      (C-12/00 under Directive 73/241/EEC; now Art. 2(2)). -/
  | vegetableFatBan
  /-- Stricter composition than Annex I. -/
  | stricterComposition
  /-- Annex I(A)(4)(d): 'milk chocolate' for family milk chocolate. -/
  | milkChocolateForFamily
  /-- Annex II: coconut oil in chocolate for ice cream. -/
  | coconutOilForIceCream
  /-- Art. 3(1), second subparagraph: customary additional use of a sales name. -/
  | customaryAdditionalUse
  deriving DecidableEq, Repr

/-- Art. 4: whether the Directive provides for the national measure. -/
def nationalMeasureAllowed (c : Country) : NationalMeasure → Bool
  | .additionalSalesName | .substituteName | .vegetableFatBan | .stricterComposition => false
  | .milkChocolateForFamily => c.mayAuthoriseFamilyAsMilk
  | .coconutOilForIceCream | .customaryAdditionalUse => true

/-! ## Arts. 2(3), 5: amendment routes -/

/-- Arts. 2(3), 5: the parts of the Annexes. -/
inductive AnnexPart where
  | i_A | i_B | i_C | i_D | ii
  deriving DecidableEq, Repr

/-- Arts. 2(3), 5: how a part may be amended. -/
inductive Route where
  /-- Art. 5: delegated act of the Commission. -/
  | delegatedAct
  /-- Art. 2(3) (Art. 95 EC, now Art. 114 TFEU) or the ordinary legislative procedure. -/
  | legislative
  deriving DecidableEq, Repr

/-- Art. 5: only Sections C and D of Annex I by delegated act; Annex II under Art. 2(3). -/
def amendmentRoute : AnnexPart → Route
  | .i_C | .i_D => .delegatedAct
  | .i_A | .i_B | .ii => .legislative

/-! ## Dates: Arts. 2(4), 6 to 9 -/

/-- Art. 9: publication in OJ L 197 of 3 August 2000. -/
def published : Date := ⟨2000, 8, 3⟩

/-- Art. 9: in force on the day of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 9: entry into force on 3 August 2000. -/
theorem inForce_eq : inForce = ⟨2000, 8, 3⟩ := rfl

/-- Arts. 7, 8: 3 August 2003, repeal of Directive 73/241/EEC and the marketing rules. -/
def applicationDate : Date := ⟨2003, 8, 3⟩

/-- Art. 2(4): the Commission proposal on Annex II at the latest by 3 February 2006. -/
def annexIIProposalDeadline : Date := ⟨2006, 2, 3⟩

/-- Art. 8(1): national measures in force before 3 August 2003. -/
def transposedInTime (d : Date) : Bool := decide (d < applicationDate)

/-- Art. 7: Directive 73/241/EEC applies on the day `d`. -/
def dir73_241Applies (d : Date) : Bool := decide (d < applicationDate)

/-- Art. 7, second paragraph: the acts a reference may name. -/
inductive Act where
  | dir73_241 | dir2000_36
  deriving DecidableEq, Repr

/-- Art. 7, second paragraph: references to Directive 73/241/EEC are construed as references to
    this Directive. -/
def construeReference : Act → Act
  | .dir73_241 | .dir2000_36 => .dir2000_36

/-- Art. 8(2): marketing on `d`: `none` before 3 August 2003 (Directive 73/241/EEC still
    governs); from then, conforming products, or products labelled before that date under
    Directive 73/241/EEC (`oldLabel`) until stocks are exhausted. -/
def marketingLawful (d : Date) (conforms : Bool) (oldLabel : Option Date) (stocksExhausted : Bool) :
    Option Bool :=
  if d < applicationDate then none
  else some (conforms || (match oldLabel with
    | some l => decide (l < applicationDate) && !stocksExhausted
    | none => false))

/-- Art. 8(3): the national measures refer to the Directive, in their text or on publication. -/
def referenceOk (inText onPublication : Bool) : Bool := inText || onPublication

/-- Art. 10: the Directive is addressed to the Member States (it has no addressee among
    operators). -/
def addressedToMemberStates : Bool := true

/-- Art. 6(2): the delegation runs from 18 November 2013. -/
def delegationStart : Date := ⟨2013, 11, 18⟩

/-- Art. 6(2): end of the `k`-th five-year period (`k = 0` is the first). -/
def periodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 6(2): latest date to oppose the extension at the end of period `k` (three months
    before its end). -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 6(2): the Commission report, nine months before the end of the five-year period. -/
def reportDeadline : Date := delegationStart.addMonths 51

/-- Art. 6(2): the first period ends on 18 November 2018. -/
theorem first_period_end : periodEnd 0 = ⟨2018, 11, 18⟩ := by decide

/-- Art. 6(2): report by 18 February 2018, opposition by 18 August 2018, both before the end of
    the first period. -/
theorem first_period_order :
    reportDeadline = ⟨2018, 2, 18⟩ ∧ oppositionDeadline 0 = ⟨2018, 8, 18⟩ ∧
      reportDeadline < oppositionDeadline 0 ∧ oppositionDeadline 0 < periodEnd 0 := by
  decide

/-- Art. 6(2): the second period ends on 18 November 2023 and the third on 18 November 2028. -/
theorem later_periods : periodEnd 1 = ⟨2023, 11, 18⟩ ∧ periodEnd 2 = ⟨2028, 11, 18⟩ := by
  decide

/-- Art. 6(2), (3): the delegation is in force on `d` unless opposed for the period `k` (it
    then ends with that period) or revoked from a date not after `d`. -/
def delegationActive (d : Date) (opposedPeriod : Option Nat) (revokedFrom : Option Date) : Bool :=
  decide (delegationStart ≤ d) &&
    (match opposedPeriod with
     | some k => decide (d < periodEnd k)
     | none => true) &&
    (match revokedFrom with
     | some r => decide (d < r)
     | none => true)

/-- Art. 6(3): a revocation takes effect the day after its publication or on a later date
    specified in it. -/
def revocationEffective (pub : Date) (later : Option Date) : Date :=
  match later with
  | some d => if pub.addDays 1 ≤ d then d else pub.addDays 1
  | none => pub.addDays 1

/-- Art. 6(3): a revocation never takes effect on or before the day of its publication. -/
theorem revocation_after_publication (pub : Date) (later : Option Date) :
    pub < revocationEffective pub later := by
  have h1 : (pub.addDays 1).toDays = pub.toDays + 1 := (Date.ofDays_spec _).2
  cases later with
  | none => show pub.toDays < (pub.addDays 1).toDays; omega
  | some d =>
    simp only [revocationEffective]
    split
    · rename_i h
      have h2 : (pub.addDays 1).toDays ≤ d.toDays := h
      show pub.toDays < d.toDays
      omega
    · show pub.toDays < (pub.addDays 1).toDays
      omega

/-- Art. 6(5): the end of the objection period, two months from notification, extended by two
    months at the initiative of the Parliament or the Council. -/
def objectionDeadline (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 2).addMonths 2 else notified.addMonths 2

/-- Art. 6(5): the extension never shortens the objection period. -/
theorem objection_extension_later {notified : Date} (hd : notified.Valid) :
    objectionDeadline notified false ≤ objectionDeadline notified true := by
  show (notified.addMonths 2).toDays ≤ ((notified.addMonths 2).addMonths 2).toDays
  exact Date.toDays_le_addMonths (Date.addMonths_valid hd 2) 2

/-- Art. 6(5): a delegated act may enter into force on `d` if neither institution objected and
    either both said they would not object or the objection period has expired. -/
def delegatedActMayEnter (notified d : Date) (extended objected bothNoObjection : Bool) : Bool :=
  !objected && (bothNoObjection || decide (objectionDeadline notified extended < d))

/-! ## Theorems -/

/-- Annex I(A)(3)(a): a 35 % chocolate with 21 % cocoa butter and 14 % dry non-fat cocoa solids
    (and 65 % sugars). -/
def darkWitness : Recipe := { cocoaButter := 21, nonFatCocoa := 14, sugars := 65 }

/-- Annex I(A)(3)(a): the three minima are consistent: 18 + 14 = 32 does not exceed 35, which
    does not exceed 100, and a product meets them all (non-vacuity). -/
theorem chocolate_consistent :
    chocolateMin.butter + chocolateMin.nonFat ≤ chocolateMin.total ∧
      chocolateMin.total ≤ 10000 ∧ solidQualifies false .chocolate darkWitness = true := by
  decide

/-- Annex I(A)(3)(a): the cocoa butter and non-fat minima alone do not give 35 % total: 18 %
    and 14 % is only 32 %. -/
theorem chocolate_parts_not_enough :
    meets .chocolate { cocoaButter := 18, nonFatCocoa := 14, sugars := 68 } = false := by decide

/-- Annex I(A)(3)(b): the couverture and vermicelli minima are consistent too. -/
theorem variants_consistent :
    couvertureMin.butter + couvertureMin.nonFat ≤ couvertureMin.total ∧
      vermicelliMin.butter + vermicelliMin.nonFat ≤ vermicelliMin.total ∧
      familiarTazaMin.butter + familiarTazaMin.nonFat ≤ familiarTazaMin.total := by decide

/-- Helper for Annex I(A)(3), (8), (9): lower minima are met by any product meeting higher
    ones. -/
theorem DarkMinima.meets_mono {m m' : DarkMinima} (ht : m.total ≤ m'.total)
    (hb : m.butter ≤ m'.butter) (hn : m.nonFat ≤ m'.nonFat) (r : Recipe)
    (h : m'.meets r = true) : m.meets r = true := by
  unfold DarkMinima.meets at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ := h
  exact ⟨⟨⟨h0, atLeast_mono ht h1⟩, atLeast_mono hb h2⟩, atLeast_mono hn h3⟩

/-- Annex I(A)(3): granules or flakes of chocolate meet the vermicelli minima. -/
theorem chocolate_granules_vermicelli (r : Recipe) (hg : r.granulesOrFlakes = true)
    (h : meets .chocolate r = true) : meets .chocolateVermicelli r = true := by
  simp only [meets, hg, Bool.true_and]
  exact DarkMinima.meets_mono (by decide) (by decide) (by decide) r h

/-- Annex I(A)(8), (9): chocolate a la taza meets the composition of chocolate familiar a la
    taza. -/
theorem taza_implies_familiar (r : Recipe) (h : meets .chocolateALaTaza r = true) :
    meets .chocolateFamiliarALaTaza r = true := by
  simp only [meets, Bool.and_eq_true] at h ⊢
  exact ⟨DarkMinima.meets_mono (by decide) (by decide) (by decide) r h.1,
    atMost_mono (by decide) h.2⟩

/-- Annex I(A)(3), (8) and (B)(1): no product is both chocolate and chocolate a la taza, since
    flour is required in one and barred in the other (the compositions alone overlap). -/
theorem chocolate_taza_exclusive (c : Bool) (r : Recipe)
    (h1 : solidQualifies c .chocolate r = true) (h2 : solidQualifies c .chocolateALaTaza r = true) :
    False := by
  simp only [solidQualifies, Bool.and_eq_true] at h1 h2
  have a := h1.1
  have b := h2.1
  simp [flourOk, SalesName.point] at a b
  omega

/-- Annex I(A)(3), (8): the composition minima overlap (a recipe with a little flour meets
    both), so the exclusivity comes from Section B. -/
theorem chocolate_taza_compositions_overlap :
    meets .chocolate { cocoaButter := 21, nonFatCocoa := 14, sugars := 60, flourStarch := 5 } ∧
      meets .chocolateALaTaza
        { cocoaButter := 21, nonFatCocoa := 14, sugars := 60, flourStarch := 5 } := by decide

/-- Annex I(A)(3)(b): couverture is not always chocolate (2,5 % non-fat cocoa solids is
    enough for couverture, not for chocolate). -/
theorem couverture_not_chocolate :
    meets .couvertureChocolate { cocoaButter := 32, nonFatCocoa := 3, sugars := 65 } ∧
      meets .chocolate { cocoaButter := 32, nonFatCocoa := 3, sugars := 65 } = false := by decide

/-- Helper for Annex I(A)(4), (5): a product meeting milk minima has a positive base and at
    least the minimum milk fat. -/
theorem MilkMinima.milkFat_of_meets {m : MilkMinima} {r : Recipe} (h : m.meets r = true) :
    0 < r.base ∧ m.milkFatMin * r.base ≤ r.milkFat * 10000 := by
  simp only [MilkMinima.meets, MilkMinima.meetsOn, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨h0, _⟩, _⟩, _⟩, h4⟩, _⟩, _⟩ := h
  simp only [atLeast, decide_eq_true_eq] at h0 h4
  exact ⟨h0, h4⟩

/-- Helper for Annex I(A)(4)(c): a product meeting minima with a milk fat ceiling stays below
    it. -/
theorem MilkMinima.milkFat_le_of_meets {m : MilkMinima} {r : Recipe} {x : Nat}
    (hx : m.milkFatMax = some x) (h : m.meets r = true) : r.milkFat * 10000 ≤ x * r.base := by
  simp only [MilkMinima.meets, MilkMinima.meetsOn, Bool.and_eq_true] at h
  obtain ⟨⟨_, h5⟩, _⟩ := h
  rw [hx] at h5
  simpa only [atMost, decide_eq_true_eq] using h5

/-- Annex I(A)(4)(c): 'skimmed milk chocolate' can never meet the 3,5 % milk fat of milk
    chocolate, so point (c) must replace that figure. -/
theorem skimmed_not_milk (r : Recipe) (h1 : milkChocolateMin.meets r = true)
    (h2 : skimmedMin.meets r = true) : False := by
  obtain ⟨h0, h3⟩ := MilkMinima.milkFat_of_meets h1
  have h4 := MilkMinima.milkFat_le_of_meets (x := 100) rfl h2
  have e : milkChocolateMin.milkFatMin = 350 := rfl
  rw [e] at h3
  omega

/-- Annex I(A)(4)(c): cream chocolate and skimmed milk chocolate exclude each other. -/
theorem cream_skimmed_exclusive (r : Recipe) (h1 : creamMin.meets r = true)
    (h2 : skimmedMin.meets r = true) : False := by
  obtain ⟨h0, h3⟩ := MilkMinima.milkFat_of_meets h1
  have h4 := MilkMinima.milkFat_le_of_meets (x := 100) rfl h2
  have e : creamMin.milkFatMin = 550 := rfl
  rw [e] at h3
  omega

/-- Annex I(A)(4)(c): cream chocolate meets the milk chocolate minima. -/
theorem cream_is_milk (r : Recipe) (h : creamMin.meets r = true) :
    milkChocolateMin.meets r = true := by
  simp only [MilkMinima.meets, MilkMinima.meetsOn, Bool.and_eq_true] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, atLeast_mono (b := 550) (by decide) h4⟩, h5⟩, h6⟩

/-- Annex I(A)(4), (5): a product can be both milk chocolate and family milk chocolate. -/
theorem milk_family_overlap :
    meets .milkChocolate
        { cocoaButter := 23, nonFatCocoa := 3, milkFat := 5, milkNonFat := 15, sugars := 54 } ∧
      meets .familyMilkChocolate
        { cocoaButter := 23, nonFatCocoa := 3, milkFat := 5, milkNonFat := 15, sugars := 54 } := by
  decide

/-- Annex I(A)(2)(a), (b): for a powder within the water ceiling, cocoa powder and fat-reduced
    cocoa exclude each other and cover every case. -/
theorem powder_exclusive_exhaustive (p : CocoaPowder) (h0 : 0 < p.dryMatter)
    (hw : atMost 900 p.water p.total = true) :
    (p.isCocoaPowder = true ∨ p.isFatReduced = true) ∧
      ¬ (p.isCocoaPowder = true ∧ p.isFatReduced = true) := by
  simp only [CocoaPowder.isCocoaPowder, CocoaPowder.isFatReduced, hw, atLeast, below,
    Bool.and_true, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Annex I(A)(2)(c), (d): powdered chocolate meets the drinking chocolate minimum. -/
theorem powdered_is_drinking (m : CocoaMix) (h : m.isPowdered = true) : m.isDrinking = true := by
  simp only [CocoaMix.isPowdered, CocoaMix.isDrinking, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, atLeast_mono (by decide) h.2⟩

/-- Art. 2(1): other vegetable fats are capped at 5 % of the base. -/
theorem vegFat_cap (c : Bool) (pt : AnnexPoint) (r : Recipe) (hv : 0 < r.vegetableFat)
    (h : vegFatOk c pt r = true) : r.vegetableFat * 10000 ≤ 500 * r.base := by
  simp only [vegFatOk, atMost, Bool.or_eq_true, beq_iff_eq, Bool.and_eq_true,
    decide_eq_true_eq] at h
  rcases h with h | h
  · omega
  · exact h.1.1.1.2

/-- Art. 2(1): vegetable fats are barred from cocoa powders, whatever the amount. -/
theorem vegFat_not_in_powder (c : Bool) (r : Recipe) (hv : 0 < r.vegetableFat) :
    vegFatOk c .p2a r = false := by
  simp only [vegFatOk, art2Points]
  have : (r.vegetableFat == 0) = false := by simp; omega
  simp [this]

/-- Art. 2(1): replacing cocoa butter by another vegetable fat does not keep the chocolate
    minima ("without reducing the minimum content of cocoa butter"). -/
theorem vegFat_not_cocoa_butter :
    solidQualifies false .chocolate
        { cocoaButter := 18, nonFatCocoa := 17, vegetableFat := 5, fats := [.shea], sugars := 60 }
      = true ∧
    solidQualifies false .chocolate
        { cocoaButter := 13, nonFatCocoa := 17, vegetableFat := 5, fats := [.shea], sugars := 65 }
      = false := by decide

/-- Annex II: coconut oil only where the Member State allows it, and only for ice cream. -/
theorem coconut_conditions :
    VegetableFat.permitted true true .coconut = true ∧
      VegetableFat.permitted true false .coconut = false ∧
      VegetableFat.permitted false true .coconut = false := by decide

/-- Art. 3(3): white chocolate, filled chocolate and pralines need no cocoa solids statement. -/
theorem no_cocoa_statement :
    art3_3Points.contains SalesName.whiteChocolate.point = false ∧
      art3_3Points.contains SalesName.filledChocolate.point = false ∧
      art3_3Points.contains SalesName.praline.point = false := by decide

/-- Arts. 2(1), 3(2), 3(3): the three lists differ (filled chocolate may be in an assortment
    but takes no vegetable fat of its own; a la taza takes vegetable fat but cannot be sold as
    'assorted chocolates'). -/
theorem lists_differ :
    art3_2Points.contains .p7 = true ∧ art2Points.contains .p7 = false ∧
      art2Points.contains .p8 = true ∧ art3_2Points.contains .p8 = false := by decide

/-- Art. 3(5): the quality figures do not restate the 14 % non-fat cocoa solids; a recipe can
    meet them and still not be chocolate. -/
theorem quality_without_definition :
    qualityOk .chocolate { cocoaButter := 30, nonFatCocoa := 13, sugars := 57 } = true ∧
      meets .chocolate { cocoaButter := 30, nonFatCocoa := 13, sugars := 57 } = false := by decide

/-- Art. 3(5): the quality figures for chocolate are stricter than the definition's total and
    cocoa butter figures. -/
theorem quality_stricter :
    chocolateMin.total < 4300 ∧ chocolateMin.butter < 2600 ∧ milkChocolateMin.cocoa < 3000 ∧
      milkChocolateMin.milkSolids < 1800 ∧ milkChocolateMin.milkFatMin < 450 := by decide

/-- Art. 3(1), C-47/09: a label adding 'pure' to the sales name is never compliant. -/
theorem pure_never_compliant (c : Bool) (country : Country) (a : Bool) (p : Product)
    (l : ChocolateLabel) (x : Nat) (h : l.pure = true) : labelOk c country a p l x = false := by
  simp [labelOk, h]

/-- Art. 2(2): a product with other vegetable fats needs the statement. -/
theorem vegFat_statement_required (c : Bool) (country : Country) (a : Bool) (p : Product)
    (l : ChocolateLabel) (x : Nat) (hv : p.vegetableFat ≠ 0) (h : l.vegFat = none) :
    labelOk c country a p l x = false := by
  have : (p.vegetableFat == 0) = false := by simp [hv]
  simp [labelOk, h, this]

/-- Art. 4: the measures condemned in C-47/09, C-12/00 and C-14/00 are not provided for. -/
theorem condemned_measures (c : Country) :
    nationalMeasureAllowed c .additionalSalesName = false ∧
      nationalMeasureAllowed c .substituteName = false ∧
      nationalMeasureAllowed c .vegetableFatBan = false := by
  cases c <;> decide

/-- Art. 5: sales names (Annex I, Section A) cannot be amended by delegated act. -/
theorem sales_names_not_delegated : amendmentRoute .i_A = .legislative := rfl

/-- Art. 8(1), Art. 7: transposition and repeal both turn on 3 August 2003. -/
theorem transposition_matches_repeal (d : Date) : transposedInTime d = dir73_241Applies d := rfl

/-- Art. 8(2): from 3 August 2003, a product labelled under Directive 73/241/EEC before that date
    may be sold until stocks are exhausted, even if it does not conform. -/
theorem old_stock :
    marketingLawful ⟨2003, 9, 1⟩ false (some ⟨2003, 7, 1⟩) false = some true ∧
      marketingLawful ⟨2003, 9, 1⟩ false (some ⟨2003, 7, 1⟩) true = some false ∧
      marketingLawful ⟨2003, 9, 1⟩ false (some ⟨2003, 8, 10⟩) false = some false := by decide

end EuLaw.Food.Chocolate
