import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.VarietiesCatalogue
import EuLawLean.Agriculture.VegetableSeed

/-!
# Marketing of seed potatoes, Directive 2002/56/EC

Council Directive 2002/56/EC of 13 June 2002 on the marketing of seed potatoes (OJ L 193,
20.7.2002, p. 60), ELI <http://data.europa.eu/eli/dir/2002/56/oj>, consolidated version
02002L0056-20240109,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0056-20240109>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Decision 2003/66/EC, M3 Decision 2005/908/EC,
M4 Decision 2008/973/EC, M5 Implementing Decision 2011/820/EU, M7 Implementing Decision
2014/367/EU, M9 Implementing Decision (EU) 2019/119 and M11 Implementing Decision (EU) 2024/202
(successive extensions of the date in Art. 21(3), now 31 March 2031); M2 Directive 2003/61/EC (Art. 20, Community comparative tests and trials);
M6 Implementing Directive 2013/63/EU (Annexes I and II); M8 Implementing Directive (EU) 2016/317
(Annex III(A)(2a), serial number); M10 Implementing Directive (EU) 2020/177 (regulated
non-quarantine pests in Annexes I(3) and II(6)).

One amending act postdates the consolidated version: Implementing Directive (EU) 2026/2250 of
12 October 2026 (OJ L, 2026/2250, 13.10.2026), read on CELLAR in this run. Its Art. 2 replaces
Annex III(A)(5): the variety is followed, where applicable, by the indication "true potato seed
variety". Its Art. 1 amends only Implementing Directive 2014/21/EU (pre-basic seed potatoes from
true potato seed). Member States apply it from 1 January 2028 (its Art. 3(1)); it enters into
force on the twentieth day after publication (its Art. 4). This module models the Annex III
change with that application date.
Pending proposals were not checked against their text; none is modelled.

Percentages are in basis points (1 % = 100, 0.1 % = 10), sizes in millimetres, quantities in
grams. Art. 2(a) and Art. 2(d) are worded as Art. 2(1)(a) of Directive 2002/55/EC and Art. 2 of
Directive 2002/53/EC, so their structures are reused.

## Checked figures and rules
* Art. 1: production with a view to marketing and marketing of seed potatoes; not seed potatoes
  shown to be intended for export to third countries.
* Art. 2(a): marketing (sale, holding with a view to sale, offer for sale, disposal aimed at
  commercial exploitation to third parties); supplies to official testing bodies, to processors
  or packers without title, and to industrial raw material providers without title are not.
* Art. 2(b): basic seed potatoes: maintenance of variety and health, intended mainly for
  certified seed potatoes, Annexes I and II for basic, official examination.
* Art. 2(c): certified seed potatoes: directly from basic or certified seed, or from a generation
  prior to basic seed found on official examination to satisfy the basic conditions; intended
  mainly for potatoes other than seed potatoes; Annexes I and II for certified; official
  examination.
* Art. 2(d): official measures (State authorities, legal persons under State responsibility,
  sworn natural persons for ancillary activities; no private gain for the latter two).
* Art. 3(1): marketing only if officially certified as basic or certified and Annexes I and II
  satisfied; lots failing Annex II during marketing may be sorted and the tubers not rejected
  undergo a further official examination. Art. 3(2): grades within categories. Art. 3(3):
  Community grades by comitology. Art. 3(4): derogations for micropropagated seed potatoes not
  meeting the size requirements.
* Art. 4 and Art. 18: bred seed potatoes of generations prior to basic may be marketed if
  (a) maintenance practices, (b) intended mainly for basic seed potatoes, (c) minimum conditions
  for pre-basic seed potatoes set by comitology, (d) official examination, (e) packages under the
  Directive, (f) official label with six particulars, white with a diagonal violet line.
* Art. 5: additional or more stringent requirements only for own-territory production.
* Art. 6(1): national authorisation of small quantities for scientific purposes or selection
  work, and of appropriate quantities for tests or trials of varieties with a catalogue
  application in that Member State; GM material only with all appropriate measures.
  Art. 6(3): authorisations granted before 14 December 1998.
* Art. 7: official sampling. Art. 8: separation for plant health reasons (own territory).
* Art. 9: no marketing of seed potatoes treated with sprout inhibitors.
* Art. 10(1): minimum size: no passing through a 25 x 25 mm square mesh; limits in multiples of
  five above 35 mm; variation within a lot at most 25 mm between the two meshes. Art. 10(2): at
  most 3 % by weight undersized and 3 % oversized. Art. 10(3): narrower variation for own
  production.
* Art. 11(1): sufficiently homogeneous lots, closed sealed packages or containers, new packages,
  clean containers. Art. 11(2): derogation for small quantities to the final consumer.
* Art. 12(1): official sealing (or under official supervision), tamper-evident; the label or an
  official seal is part of the system unless the sealing system is non-reusable. Art. 12(2):
  resealing only officially or under official supervision, stated on the label with the most
  recent date and the authority. Art. 12(3): small packages sealed in own territory.
* Art. 13(1)(a): an unused official label, Annex III, white for basic, blue for certified;
  string-hole labels fixed with an official seal. Art. 13(1)(b): an official document of the same
  colour with Annex III(A)(3), (4) and (6), not needed if printed indelibly, adhesive or
  tear-resistant. Art. 13(2): small packages.
* Art. 15: GM varieties indicated on any label or document. Art. 16: chemical treatment noted.
* Art. 17(1): no other marketing restrictions. Art. 17(2): Commission authorisation of more
  stringent measures against harmful organisms; interim national measures on imminent danger
  once the request is submitted.
* Art. 19: temporary experiments at most seven years.
* Art. 20(7): area prohibition after three successive years of appreciable shortfall; Art. 20(8):
  withdrawal.
* Art. 21: third-country equivalence by the Council; national decisions until 1 July 1975, their
  validity extendable until 31 March 2031 (M11), and beyond by comitology for third countries
  where information is lacking; Art. 21(4) new Member States.
* Art. 22: temporary supply difficulties: less stringent category or non-listed varieties; label
  of the corresponding category, brown for non-listed varieties, always stating the less
  stringent requirements.
* Art. 23(1): official inspections at least by random checks. Art. 23(2): seven particulars for
  imports from third countries above two kilograms.
* Art. 25(2): Arts. 4 and 7 of Decision 1999/468/EC, period of one month.
* Art. 29: repeal of Directive 66/403/EEC. Art. 30: entry into force on the twentieth day after
  publication on 20 July 2002, that is 9 August 2002.
* Annex I(1) to (3): 0.1 % / 0.25 % (basic) and 0.5 % / 0.5 % (certified) off-types and other
  varieties; blackleg 1 % / 4 %; Candidatus Liberibacter solanacearum, Candidatus Phytoplasma
  solani and PSTVd 0 %; mosaic and leaf roll 0.8 % / 6 %; virus in direct progeny 4 % / 10 %.
  Annex I(4): at most four basic generations, seven combined pre-basic field and basic
  generations, two certified generations; no generation on the label means the maximum.
* Annex II: earth and extraneous matter 1 % / 2 %; dry and wet rot 0.5 %, of which wet rot 0.2 %;
  external blemishes 3 %; common scab over one third of the surface 5 %; shrivelled 1 %;
  Liberibacter and Ditylenchus destructor 0 %; black scurf (over 10 % of surface) 5 %; powdery
  scab (over 10 % of surface) 3 %; total for items 2 to 6: 6 % basic, 8 % certified.
* Annex III(A): nine items plus 2a (serial number); Annex III(B): at least 110 mm x 67 mm.

## Notes on the text
* The label white with a diagonal violet line is the pre-basic label (Art. 18(f)); basic is
  white and certified blue (Art. 13(1)(a)); brown is for non-listed varieties (Art. 22(2)).
* Art. 16 is the chemical treatment notice, not a derogation; derogations are in Arts. 3(4), 4,
  6, 11(2), 12(3), 13(2), 19 and 22. Packaging and labels are Arts. 11 to 13 (Art. 10 is size).
* The Directive does not require catalogue listing in Art. 3; catalogues appear only in
  Art. 6(1)(b) and Art. 22. "Protected zones" do not appear; the nearest rule is Art. 17(2).
* Annex I(3) blackleg is 1 % (basic) and 4 % (certified); Rhizoctonia is the black scurf item of
  Annex II(6), at 5 % for both categories.

## Assumptions
* Art. 10(1), "tubers which are too large to pass through a square mesh of 35 x 35 mm": read as
  a size grade whose lower limit is at least 35 mm; both its limits must then be multiples of 5.
* Annex III(B): the minimum dimensions are met in either orientation.
* Annex II(2): the rot inputs exclude rot caused by the three quarantine organisms named there,
  which are left to plant health law; wet rot is counted within the 0.5 %.
* Annex II(7): the total adds item 2 (dry and wet rot), items 3 to 5 and the four rows of
  item 6; earth (item 1) is outside it.
* Art. 6 material is not subject to Arts. 11 to 13 (they address basic and certified seed
  potatoes); its marking is left to the Art. 6(2) implementing rules.
* Art. 18(c): the pre-basic minimum conditions are in Implementing Directive 2014/21/EU and are
  an input here. Art. 22: the content of the Commission decision is an input.
* Art. 20(7) cites Annex I(1)(c) and (2)(c), which no longer exist since Annex I was replaced;
  the shortfall is an input per year.
* Art. 16 lets the treatment be noted on the official or the supplier's label; only the
  official label is modelled. Where the treatment is noted on the supplier's label instead, the
  caller sets `treated := false`.
* Art. 2(b)(ii) and (c)(ii): `intendedMainly` means the intended use proper to the category
  claimed (certified seed production for basic, non-seed potatoes for certified, basic seed
  production for pre-basic under Art. 18(b)).
* Arts. 11(2), 12(3) and 13(2) are merged into one `smallPackageDerogation` flag waiving
  packaging, sealing and marking (and with the label the Art. 15 and 16 indications); the
  Art. 11(1) homogeneity of lots is not waived.
* Art. 21(2): a national decision must be taken before 1 July 1975 (a decision taken on that day
  is out). Art. 21(3): validity runs to 31 March 2031 without modelling the Member State's own
  act of extension; the same limit is applied to Art. 21(4) decisions of new Member States.
* Art. 10(3): the narrower national variation is applied as given; the caller checks that the
  seed potatoes were produced in that Member State's territory.
-/

namespace EuLaw.Agriculture.SeedPotatoes

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal

/-! ## Scope, marketing and official measures (Arts. 1 and 2) -/

/-- Art. 2(a): a supply of seed potatoes to a third party. Worded as Art. 2(1)(a) of Directive
    2002/55/EC, so the same structure is reused; its export flag is Art. 1, second paragraph. -/
abbrev Supply := VegetableSeed.Supply

/-- Art. 2(a): the supply is marketing. -/
def isMarketing (s : Supply) : Bool := VegetableSeed.isMarketing s

/-- Art. 1: the Directive applies (marketing, not shown to be for export to third countries). -/
def inScope (s : Supply) : Bool := VegetableSeed.marketingInScope s

/-- Art. 1, second paragraph: seed potatoes for export to third countries are outside. -/
theorem export_outOfScope (s : Supply) (h : s.exportToThirdCountry = true) : inScope s = false :=
  VegetableSeed.export_outOfScope s h

/-- Art. 2(d): who takes a measure (same wording as Art. 2 of Directive 2002/53/EC). -/
abbrev Actor := VarietiesCatalogue.Actor

/-- Art. 2(d): an official measure; persons under (ii) and (iii) must derive no private gain. -/
def isOfficialMeasure (a : Actor) (privateGain : Bool) : Bool :=
  VarietiesCatalogue.isOfficialMeasure a privateGain

/-! ## Categories (Arts. 2(b), 2(c), 4 and 18) -/

/-- Art. 2(b) and (c): the two certification categories. -/
inductive Category where
  /-- Art. 2(b): basic seed potatoes. -/
  | basic
  /-- Art. 2(c): certified seed potatoes. -/
  | certified
  deriving DecidableEq, Repr

/-- Art. 2(c)(i): the material from which certified seed potatoes were produced. -/
inductive Origin where
  /-- Basic seed potatoes. -/
  | basicSeed
  /-- Certified seed potatoes. -/
  | certifiedSeed
  /-- Seed of a generation prior to basic seed. -/
  | priorGeneration
  /-- Anything else (e.g. ware potatoes). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(c)(i): certified seed potatoes come directly from basic or certified seed, or from a
    prior generation found on official examination to satisfy the conditions for basic seed. -/
def originOk (o : Origin) (priorFoundBasic : Bool) : Bool :=
  match o with
  | .basicSeed => true
  | .certifiedSeed => true
  | .priorGeneration => priorFoundBasic
  | .other => false

/-! ## Annex I: growing crop and generations -/

/-- Annex I(1) to (3): field and progeny results, in basis points of plants. -/
structure FieldResults where
  /-- Annex I(1), (2): plants not true to the variety plus plants of another variety. -/
  offTypes : Nat
  /-- Annex I(1), (2): the same in the direct progeny. -/
  progenyOffTypes : Nat
  /-- Annex I(3): blackleg (Dickeya spp., Pectobacterium spp.). -/
  blackleg : Nat
  /-- Annex I(3): Candidatus Liberibacter solanacearum. -/
  liberibacter : Nat
  /-- Annex I(3): Candidatus Phytoplasma solani. -/
  phytoplasma : Nat
  /-- Annex I(3): mosaic symptoms caused by viruses and symptoms of potato leaf roll virus,
      one combined threshold. -/
  mosaicLeafRoll : Nat
  /-- Annex I(3): potato spindle tuber viroid. -/
  pstvd : Nat
  /-- Annex I(3), second table: symptoms of virus infection in the direct progeny. -/
  progenyVirus : Nat
  deriving DecidableEq, Repr

/-- Annex I(1) to (3): the maxima for one category (basis points). -/
structure FieldLimits where
  /-- Annex I(1), (2): off-types in the growing plants. -/
  offTypes : Nat
  /-- Annex I(1), (2): off-types in the direct progeny. -/
  progenyOffTypes : Nat
  /-- Annex I(3): blackleg. -/
  blackleg : Nat
  /-- Annex I(3): mosaic and leaf roll. -/
  mosaicLeafRoll : Nat
  /-- Annex I(3): virus in the direct progeny. -/
  progenyVirus : Nat
  deriving DecidableEq, Repr

/-- Annex I(1) to (3): basic 0.1 %, 0.25 %, 1 %, 0.8 %, 4 %; certified 0.5 %, 0.5 %, 4 %, 6 %,
    10 %. -/
def fieldLimits : Category → FieldLimits
  | .basic => ⟨10, 25, 100, 80, 400⟩
  | .certified => ⟨50, 50, 400, 600, 1000⟩

/-- Annex I(1) to (3): the field and progeny results satisfy the minimum conditions; the zero
    thresholds (Liberibacter, Phytoplasma solani, PSTVd) are the same for both categories. -/
def fieldOk (c : Category) (r : FieldResults) : Bool :=
  let l := fieldLimits c
  decide (r.offTypes ≤ l.offTypes) && decide (r.progenyOffTypes ≤ l.progenyOffTypes) &&
    decide (r.blackleg ≤ l.blackleg) && r.liberibacter == 0 && r.phytoplasma == 0 &&
    decide (r.mosaicLeafRoll ≤ l.mosaicLeafRoll) && r.pstvd == 0 &&
    decide (r.progenyVirus ≤ l.progenyVirus)

/-- Annex I(4): the maximum generation of the category (four basic, two certified). -/
def maxGeneration : Category → Nat
  | .basic => 4
  | .certified => 2

/-- Annex I(4), last subparagraph: without a generation on the official label the lot belongs
    to the maximum generation of its category. -/
def effectiveGeneration (c : Category) (labelled : Option Nat) : Nat :=
  labelled.getD (maxGeneration c)

/-- Annex I(4): generations within the maxima; for basic seed potatoes, the pre-basic field
    generations plus the basic generations are at most seven. -/
def generationOk (c : Category) (labelled : Option Nat) (preBasicField : Nat) : Bool :=
  let g := effectiveGeneration c labelled
  match c with
  | .basic => decide (g ≤ 4) && decide (preBasicField + g ≤ 7)
  | .certified => decide (g ≤ 2)

/-- Annex I(4): an unlabelled certified lot (treated as generation two) is within the maximum. -/
theorem unlabelled_certified_ok (p : Nat) : generationOk .certified none p = true := by
  simp [generationOk, effectiveGeneration, maxGeneration]

/-- Annex I(4): an unlabelled basic lot counts as generation four, so at most three pre-basic
    field generations may precede it. -/
theorem unlabelled_basic_iff (p : Nat) : generationOk .basic none p = true ↔ p ≤ 3 := by
  simp [generationOk, effectiveGeneration, maxGeneration] <;> omega

/-- Annex I(1) to (3): every basic maximum is at most the certified one, so a crop meeting the
    basic field conditions meets the certified ones. -/
theorem fieldOk_basic_certified (r : FieldResults) (h : fieldOk .basic r = true) :
    fieldOk .certified r = true := by
  simp only [fieldOk, Bool.and_eq_true, decide_eq_true_iff, beq_iff_eq] at h ⊢
  simp only [fieldLimits] at h ⊢
  omega

/-! ## Annex II: lots -/

/-- Annex II: lot results, in basis points by mass. -/
structure LotResults where
  /-- Annex II(1): earth and extraneous matter. -/
  earth : Nat
  /-- Annex II(2): dry and wet rot combined (other than the quarantine organisms named). -/
  rot : Nat
  /-- Annex II(2): of which wet rot. -/
  wetRot : Nat
  /-- Annex II(3): external blemishes (misshapen or damaged tubers). -/
  blemishes : Nat
  /-- Annex II(4): common scab over more than one third of the surface. -/
  commonScab : Nat
  /-- Annex II(5): shrivelled tubers (excessive dehydration or silver scurf). -/
  shrivelled : Nat
  /-- Annex II(6): Candidatus Liberibacter solanacearum. -/
  liberibacter : Nat
  /-- Annex II(6): Ditylenchus destructor. -/
  ditylenchus : Nat
  /-- Annex II(6): black scurf (Rhizoctonia, Thanatephorus cucumeris) over 10 % of the surface. -/
  blackScurf : Nat
  /-- Annex II(6): powdery scab (Spongospora subterranea) over 10 % of the surface. -/
  powderyScab : Nat
  deriving DecidableEq, Repr

/-- Annex II(1): earth and extraneous matter, 1 % basic, 2 % certified. -/
def earthLimit : Category → Nat
  | .basic => 100
  | .certified => 200

/-- Annex II(7): total tolerance for items 2 to 6, 6 % basic, 8 % certified. -/
def totalLimit : Category → Nat
  | .basic => 600
  | .certified => 800

/-- Annex II(7): the total of items 2 to 6 (wet rot is within item 2, so not added again). -/
def LotResults.total (l : LotResults) : Nat :=
  l.rot + l.blemishes + l.commonScab + l.shrivelled + l.liberibacter + l.ditylenchus +
    l.blackScurf + l.powderyScab

/-- Annex II(2) to (6): every item within its own tolerance (the same for both categories). -/
def itemsOk (l : LotResults) : Bool :=
  decide (l.rot ≤ 50) && decide (l.wetRot ≤ 20) && decide (l.blemishes ≤ 300) &&
    decide (l.commonScab ≤ 500) && decide (l.shrivelled ≤ 100) && l.liberibacter == 0 &&
    l.ditylenchus == 0 && decide (l.blackScurf ≤ 500) && decide (l.powderyScab ≤ 300)

/-- Annex II: the lot satisfies the minimum quality conditions of the category. -/
def lotOk (c : Category) (l : LotResults) : Bool :=
  decide (l.earth ≤ earthLimit c) && itemsOk l && decide (l.total ≤ totalLimit c)

/-- Annex II: a lot meeting the basic conditions meets the certified ones. -/
theorem lotOk_basic_certified (l : LotResults) (h : lotOk .basic l = true) :
    lotOk .certified l = true := by
  simp only [lotOk, Bool.and_eq_true, decide_eq_true_iff] at h ⊢
  simp only [earthLimit, totalLimit] at h ⊢
  exact ⟨⟨by omega, h.1.2⟩, by omega⟩

/-- Annex II(7): the total binds. A lot at the item maxima for rot, blemishes and common scab
    (0.5 + 3 + 5 = 8.5 %) passes every item but fails the total in both categories. -/
theorem total_binds :
    let l : LotResults := ⟨0, 50, 0, 300, 500, 0, 0, 0, 0, 0⟩
    itemsOk l = true ∧ lotOk .basic l = false ∧ lotOk .certified l = false := by
  decide

/-- Annex II(7): earth is outside the total; a certified lot with 2 % earth and 8 % of items 2
    to 6 still passes. -/
theorem earth_outside_total :
    lotOk .certified ⟨200, 50, 20, 300, 350, 100, 0, 0, 0, 0⟩ = true := by
  decide

/-- Art. 3(1), second and third sentences: a lot failing Annex II during marketing may be
    sorted; the tubers not rejected are marketed again only after a further official
    examination showing Annex II is met. -/
def mayResumeAfterSorting (c : Category) (afterSorting : LotResults) (reexamined : Bool) : Bool :=
  reexamined && lotOk c afterSorting

/-! ## Size (Art. 10) -/

/-- Art. 10: a size grade, the two square meshes (mm) and the share by weight outside them. -/
structure SizeGrade where
  /-- Art. 10(1): the lower square mesh (tubers do not pass through it). -/
  lower : Nat
  /-- Art. 10(1): the upper square mesh. -/
  upper : Nat
  /-- Art. 10(2): tubers smaller than the minimum size, basis points by weight. -/
  undersize : Nat
  /-- Art. 10(2): tubers larger than the maximum size, basis points by weight. -/
  oversize : Nat
  deriving DecidableEq, Repr

/-- Art. 10(1): minimum size 25 x 25 mm square mesh. -/
def minimumMesh : Nat := 25

/-- Art. 10(1), second subparagraph: maximum difference between the two meshes, 25 mm. -/
def maxVariation : Nat := 25

/-- Art. 10(1) and (2): the size grade is lawful; `nationalVariation` is a narrower variation
    fixed under Art. 10(3) for own production, if any. -/
def sizeOk (g : SizeGrade) (nationalVariation : Option Nat) : Bool :=
  decide (minimumMesh ≤ g.lower) && decide (g.lower ≤ g.upper) &&
    decide (g.upper - g.lower ≤ (nationalVariation.getD maxVariation).min maxVariation) &&
    (!decide (35 ≤ g.lower) || (g.lower % 5 == 0 && g.upper % 5 == 0)) &&
    decide (g.undersize ≤ 300) && decide (g.oversize ≤ 300)

/-- Art. 10(1): a grade below 25 mm is never lawful. -/
theorem below_minimum (g : SizeGrade) (n : Option Nat) (h : g.lower < 25) : sizeOk g n = false := by
  have : ¬ (25 ≤ g.lower) := by omega
  simp [sizeOk, minimumMesh, this]

/-- Art. 10(3): a narrower national variation can only make the test stricter. -/
theorem national_variation_stricter (g : SizeGrade) (k : Nat) (h : sizeOk g (some k) = true) :
    sizeOk g none = true := by
  simp [sizeOk, maxVariation, Nat.min_def] at h ⊢
  split at h <;> omega

/-! ## Packaging, sealing and labels (Arts. 11 to 16, 18(f), 22(2), Annex III) -/

/-- Arts. 13(1)(a), 18(f) and 22(2): the colour of the official label. -/
inductive Colour where
  /-- Art. 13(1)(a): basic seed potatoes. -/
  | white
  /-- Art. 13(1)(a): certified seed potatoes. -/
  | blue
  /-- Art. 18(f): pre-basic seed potatoes, white with a diagonal violet line. -/
  | whiteVioletLine
  /-- Art. 22(2): varieties not in the catalogues. -/
  | brown
  deriving DecidableEq, Repr

/-- Arts. 13, 18 and 22: what is labelled. -/
inductive LabelKind where
  /-- Art. 18: bred seed potatoes of generations prior to basic. -/
  | preBasic
  /-- Art. 13 (or Art. 22(2) for a listed variety of this category). -/
  | basic
  /-- Art. 13 (or Art. 22(2) for a listed variety of this category). -/
  | certified
  /-- Art. 22(2): a variety in neither the common nor a national catalogue. -/
  | unlistedVariety
  deriving DecidableEq, Repr

/-- Arts. 13(1)(a), 18(f) and 22(2): the label colour. -/
def labelColour : LabelKind → Colour
  | .preBasic => .whiteVioletLine
  | .basic => .white
  | .certified => .blue
  | .unlistedVariety => .brown

/-- Arts. 13(1)(a), 18(f), 22(2): different kinds never share a label colour. -/
theorem labelColour_injective (a b : LabelKind) (h : labelColour a = labelColour b) : a = b := by
  cases a <;> cases b <;> simp_all [labelColour]

/-- Art. 13(1)(a): the label kind of a category. -/
def Category.labelKind : Category → LabelKind
  | .basic => .basic
  | .certified => .certified

/-- Annex III(A), Art. 18(f) and Arts. 12(2), 15, 16, 22(2): particulars of an official label. -/
inductive Particular where
  /-- Annex III(A)(1): "EC rules and standards". -/
  | ecRules
  /-- Annex III(A)(2), Art. 18(f): certification authority and Member State. -/
  | authority
  /-- Annex III(A)(2a): officially assigned serial number. -/
  | serialNumber
  /-- Annex III(A)(3), Art. 18(f): producer's identification or lot reference number. -/
  | producerOrLot
  /-- Annex III(A)(4), Art. 18(f): month and year of sealing. -/
  | monthYearSealing
  /-- Annex III(A)(5), Art. 18(f): variety. -/
  | variety
  /-- Annex III(A)(5) as replaced by Implementing Directive 2026/2250: "true potato seed
      variety". -/
  | trueSeedVariety
  /-- Annex III(A)(6): country of production. -/
  | countryOfProduction
  /-- Annex III(A)(7): category and, if desirable, grade. -/
  | category
  /-- Annex III(A)(8): size. -/
  | size
  /-- Annex III(A)(9): declared net weight. -/
  | netWeight
  /-- Art. 18(f): species. -/
  | species
  /-- Art. 18(f): the description "pre-basic seed potatoes". -/
  | preBasicDescription
  /-- Art. 15: the variety is genetically modified. -/
  | gmIndication
  /-- Art. 16: chemical treatment. -/
  | chemicalTreatment
  /-- Art. 12(2): resealing, its most recent date and the authority. -/
  | resealing
  /-- Art. 22(2): a category satisfying less stringent requirements. -/
  | lessStringent
  deriving DecidableEq, Repr

/-- Implementing Directive 2026/2250, Art. 3(1): Member States apply it from 1 January 2028. -/
def tpsApplication : Date := ⟨2028, 1, 1⟩

/-- Annex III(A)(5): Implementing Directive 2026/2250, which amends it, was published in the
    Official Journal on 13 October 2026. -/
def tpsPublished : Date := ⟨2026, 10, 13⟩

/-- Implementing Directive 2026/2250, Art. 4: in force on the twentieth day after publication,
    2 November 2026, before it applies. -/
theorem tps_inForce :
    entryIntoForce tpsPublished none = ⟨2026, 11, 2⟩ ∧
      entryIntoForce tpsPublished none < tpsApplication := by
  decide

/-- Annex III(A) (as amended by 2016/317 and, from 1 January 2028, by 2026/2250): the
    particulars of the official label of basic or certified seed potatoes. -/
def annexIIIParticulars (d : Date) (tps : Bool) : List Particular :=
  [.ecRules, .authority, .serialNumber, .producerOrLot, .monthYearSealing, .variety] ++
    (if tps && decide (tpsApplication ≤ d) then [.trueSeedVariety] else []) ++
    [.countryOfProduction, .category, .size, .netWeight]

/-- Art. 18(f): the particulars of the pre-basic label. -/
def preBasicParticulars : List Particular :=
  [.authority, .producerOrLot, .monthYearSealing, .species, .variety, .preBasicDescription]

/-- Annex III(A) and Art. 18(f), with Arts. 12(2), 15, 16 and 22(2): every particular required
    on the official label. -/
def requiredParticulars (d : Date) (k : LabelKind) (tps gm treated resealed art22 : Bool) :
    List Particular :=
  (match k with
    | .preBasic => preBasicParticulars
    | _ => annexIIIParticulars d tps) ++
  (if gm then [.gmIndication] else []) ++ (if treated then [.chemicalTreatment] else []) ++
  (if resealed then [.resealing] else []) ++ (if art22 then [.lessStringent] else [])

/-- Annex III(A)(5) as amended: before 1 January 2028 the true potato seed indication is not
    yet required. -/
theorem tps_not_before (d : Date) (h : d < tpsApplication) :
    Particular.trueSeedVariety ∉ annexIIIParticulars d true := by
  have : ¬ (tpsApplication ≤ d) := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (show d.toDays < tpsApplication.toDays from h)
      (show tpsApplication.toDays ≤ d.toDays from h'))
  simp [annexIIIParticulars, this]

/-- Annex III(B): minimum label dimensions 110 mm x 67 mm (either orientation). -/
def dimensionsOk (w h : Nat) : Bool :=
  (decide (110 ≤ w) && decide (67 ≤ h)) || (decide (110 ≤ h) && decide (67 ≤ w))

/-- Arts. 11 to 13: a package or container of seed potatoes as presented for marketing. -/
structure Package where
  /-- Art. 11(1): sufficiently homogeneous lot. -/
  homogeneous : Bool
  /-- Art. 11(1): closed package or container. -/
  closed : Bool
  /-- Art. 11(1): a package is new, a container is clean. -/
  newOrClean : Bool
  /-- Art. 12(1): sealed officially or under official supervision, so that it cannot be opened
      without damage or evidence of tampering. -/
  sealedOfficially : Bool
  /-- Art. 12(1), second subparagraph: the official label or an official seal is part of the
      sealing system. -/
  labelOrSealInSystem : Bool
  /-- Art. 12(1), third subparagraph: a non-reusable sealing system is used. -/
  nonReusable : Bool
  /-- Art. 12(2): resealed. -/
  resealed : Bool
  /-- Art. 12(2): resealing was official or under official supervision. -/
  resealedOfficially : Bool
  /-- Art. 13(1)(a): the official label has not previously been used. -/
  labelUnused : Bool
  /-- Art. 13(1)(a): the label colour. -/
  colour : Colour
  /-- Art. 13(1)(a): particulars in an official language of the Union. -/
  officialLanguage : Bool
  /-- Annex III and Art. 18(f): particulars shown. -/
  particulars : List Particular
  /-- Annex III(B): label width and height (mm). -/
  width : Nat
  /-- Annex III(B): label height (mm). -/
  height : Nat
  /-- Art. 13(1)(a): label with a string-hole. -/
  stringHole : Bool
  /-- Art. 13(1)(a): its attachment ensured with an official seal. -/
  stringHoleSealed : Bool
  /-- Art. 13(1)(b), second subparagraph: particulars printed indelibly, or an adhesive or
      tear-resistant label. -/
  printedOrAdhesive : Bool
  /-- Art. 13(1)(b): official document of the label colour inside, with Annex III(A)(3), (4)
      and (6). -/
  documentInside : Bool
  /-- Arts. 11(2), 12(3), 13(2): a national derogation for small quantities to the final
      consumer or small packages sealed in the territory applies. -/
  smallPackageDerogation : Bool
  deriving Repr

/-- Art. 12(1): the sealing requirement. -/
def sealingOk (p : Package) : Bool :=
  p.sealedOfficially && (p.labelOrSealInSystem || p.nonReusable) &&
    (!p.resealed || p.resealedOfficially)

/-- Arts. 11(1), 12 and 13(1), Annex III: packaging, sealing and labelling, for a label kind,
    on date `d`; `tps`, `gm`, `treated` and `art22` trigger the extra particulars. -/
def packageOk (d : Date) (k : LabelKind) (tps gm treated art22 : Bool) (p : Package) : Bool :=
  p.homogeneous && (p.smallPackageDerogation ||
  (p.closed && p.newOrClean && sealingOk p && p.labelUnused &&
    p.colour == labelColour k && p.officialLanguage &&
    (requiredParticulars d k tps gm treated p.resealed art22).all (· ∈ p.particulars) &&
    (k == .preBasic || dimensionsOk p.width p.height) &&
    (!p.stringHole || p.stringHoleSealed) &&
    (k == .preBasic || p.printedOrAdhesive || p.documentInside)))

/-- Art. 13(1)(a): a basic lot under a blue label fails (unless a small-package derogation). -/
theorem wrong_colour (d : Date) (tps gm t a : Bool) (p : Package) (h1 : p.colour = .blue)
    (h2 : p.smallPackageDerogation = false) : packageOk d .basic tps gm t a p = false := by
  simp [packageOk, h1, h2, labelColour]

/-- Art. 15: a GM variety whose label omits the indication fails. -/
theorem gm_needs_indication (d : Date) (k : LabelKind) (tps t a : Bool) (p : Package)
    (h1 : Particular.gmIndication ∉ p.particulars) (h2 : p.smallPackageDerogation = false) :
    packageOk d k tps true t a p = false := by
  have hall : (requiredParticulars d k tps true t p.resealed a).all (· ∈ p.particulars) = false := by
    rw [List.all_eq_false]
    exact ⟨.gmIndication, by cases k <;> simp [requiredParticulars], by simp [h1]⟩
  simp [packageOk, h2, hall]

/-! ## Marketing (Arts. 3, 4, 6, 9, 10, 18 and 22) -/

/-- Arts. 3(1), 4, 6(1) and 22: the legal basis on which seed potatoes are placed on the market. -/
inductive Route where
  /-- Art. 3(1): official certification as basic or certified seed potatoes. -/
  | certification
  /-- Arts. 4 and 18: bred seed potatoes of generations prior to basic. -/
  | preBasic
  /-- Art. 6(1)(a): small quantities for scientific purposes or selection work. -/
  | scientific
  /-- Art. 6(1)(b): appropriate quantities for other tests or trials. -/
  | trial
  /-- Art. 22: a Commission decision on temporary supply difficulties. -/
  | supplyDifficulty
  deriving DecidableEq, Repr

/-- Arts. 2, 3, 6, 9, 10 and 18: the facts of a placing on the market of seed potatoes. -/
structure Case where
  /-- The legal basis relied on. -/
  route : Route
  /-- Art. 2(b), (c): the category claimed (also the category of the Art. 22 label). -/
  category : Category
  /-- Art. 2(b)(i), Art. 18(a): produced according to accepted maintenance practices. -/
  maintenance : Bool
  /-- Art. 2(b)(ii), (c)(ii), Art. 18(b): intended mainly for the next stage. -/
  intendedMainly : Bool
  /-- Art. 2(c)(i): origin of certified seed potatoes. -/
  origin : Origin
  /-- Art. 2(c)(i): a prior generation found to satisfy the conditions for basic seed. -/
  priorFoundBasic : Bool
  /-- Annex I(1) to (3). -/
  field : FieldResults
  /-- Annex I(4): generation on the label, if any. -/
  generation : Option Nat
  /-- Annex I(4): pre-basic generations in the field. -/
  preBasicField : Nat
  /-- Annex II. -/
  lot : LotResults
  /-- Art. 2(b)(iv), (c)(iv), Art. 18(d): official examination found the conditions met. -/
  officialExamination : Bool
  /-- Art. 3(1): officially certified. -/
  certified : Bool
  /-- Art. 18(c): minimum conditions for pre-basic seed potatoes (Implementing Directive
      2014/21/EU) met. -/
  preBasicConditions : Bool
  /-- Art. 10. -/
  size : SizeGrade
  /-- Art. 10(3): narrower national variation, if any. -/
  nationalVariation : Option Nat
  /-- Art. 3(4): a micropropagation derogation from the size rules applies. -/
  microDerogation : Bool
  /-- Art. 9: treated with sprout inhibitors. -/
  sproutInhibitors : Bool
  /-- Art. 6(1): national authorisation of the producer. -/
  authorised : Bool
  /-- Art. 6(1)(b): a catalogue application submitted in that Member State. -/
  applicationSubmitted : Bool
  /-- Art. 15, Art. 6(1): genetically modified variety. -/
  gm : Bool
  /-- Art. 6(1), second subparagraph: all appropriate measures against adverse effects. -/
  gmMeasures : Bool
  /-- Art. 22(1): a decision covering this case. -/
  supplyDecision : Bool
  /-- Art. 22(2): the variety is in neither the common nor a national catalogue. -/
  unlisted : Bool
  /-- Art. 16: chemically treated. -/
  treated : Bool
  /-- Annex III(A)(5) as amended by 2026/2250: a true potato seed variety. -/
  tps : Bool
  /-- Arts. 11 to 13. -/
  package : Package
  deriving Repr

/-- Art. 2(b): the lot is basic seed potatoes (with Annex I(4) generations). -/
def isBasic (c : Case) : Bool :=
  c.maintenance && c.intendedMainly && fieldOk .basic c.field &&
    generationOk .basic c.generation c.preBasicField && lotOk .basic c.lot && c.officialExamination

/-- Art. 2(c): the lot is certified seed potatoes (with Annex I(4) generations). -/
def isCertified (c : Case) : Bool :=
  originOk c.origin c.priorFoundBasic && c.intendedMainly && fieldOk .certified c.field &&
    generationOk .certified c.generation c.preBasicField && lotOk .certified c.lot &&
    c.officialExamination

/-- Art. 2(b) or (c), according to the category claimed. -/
def meetsCategory (c : Case) : Bool :=
  match c.category with
  | .basic => isBasic c
  | .certified => isCertified c

/-- Arts. 13(1)(a), 18(f), 22(2): the label kind for the route. -/
def Case.labelKind (c : Case) : LabelKind :=
  match c.route with
  | .preBasic => .preBasic
  | .supplyDifficulty => if c.unlisted then .unlistedVariety else c.category.labelKind
  | _ => c.category.labelKind

/-- Arts. 11 to 16: packaging and labelling for the case. -/
def Case.packageOk (d : Date) (c : Case) : Bool :=
  SeedPotatoes.packageOk d c.labelKind c.tps c.gm c.treated (c.route == .supplyDifficulty)
    c.package

/-- Art. 6(1), second subparagraph: GM material only with all appropriate measures. -/
def Case.gmOk (c : Case) : Bool := !c.gm || c.gmMeasures

/-- The route-specific conditions: Art. 3(1); Arts. 4 and 18; Art. 6(1)(a), (b); Art. 22. -/
def routeOk (d : Date) (c : Case) : Bool :=
  match c.route with
  | .certification => c.certified && meetsCategory c && c.packageOk d
  | .preBasic => c.maintenance && c.intendedMainly && c.preBasicConditions &&
      c.officialExamination && c.packageOk d
  | .scientific => c.authorised && c.gmOk
  | .trial => c.authorised && c.applicationSubmitted && c.gmOk
  | .supplyDifficulty => c.supplyDecision && c.packageOk d

/-- Arts. 3, 4, 6, 9, 10, 18 and 22: the seed potatoes may be placed on the market on `d`. -/
def mayMarket (d : Date) (c : Case) : Bool :=
  !c.sproutInhibitors && (c.microDerogation || sizeOk c.size c.nationalVariation) && routeOk d c

/-- Art. 9: seed potatoes treated with sprout inhibitors may never be marketed. -/
theorem sprout_inhibitors_bar (d : Date) (c : Case) (h : c.sproutInhibitors = true) :
    mayMarket d c = false := by
  simp [mayMarket, h]

/-- Art. 3(1): certification without official certification fails. -/
theorem certification_needs_certificate (d : Date) (c : Case) (h1 : c.route = .certification)
    (h2 : c.certified = false) : mayMarket d c = false := by
  simp [mayMarket, routeOk, h1, h2]

/-- Art. 3(1) with Annex II: a certified lot failing Annex II cannot be marketed on certification. -/
theorem certification_needs_annexII (d : Date) (c : Case) (h1 : c.route = .certification)
    (h2 : c.category = .certified) (h3 : lotOk .certified c.lot = false) :
    mayMarket d c = false := by
  simp [mayMarket, routeOk, meetsCategory, isCertified, h1, h2, h3]

/-- Art. 6(1)(b): trial quantities need a catalogue application in the Member State. -/
theorem trial_needs_application (d : Date) (c : Case) (h1 : c.route = .trial)
    (h2 : c.applicationSubmitted = false) : mayMarket d c = false := by
  simp [mayMarket, routeOk, h1, h2]

/-! ## National measures (Arts. 3(2), 5, 8, 10(3), 17, 26) -/

/-- Arts. 3(2), 5, 8, 10(3), 17 and 26: kinds of national requirement on seed potatoes. -/
inductive NationalMeasure where
  /-- Art. 3(2): subdivision of the categories into grades. -/
  | grades
  /-- Art. 5: additional or more stringent Annex I or II requirements for certification. -/
  | stricterConditions
  /-- Art. 8: separation of seed and other potatoes for plant health reasons. -/
  | separation
  /-- Art. 10(3): narrower variation in size. -/
  | narrowerSize
  /-- Art. 17(2): more stringent measures against harmful organisms in a region. -/
  | harmfulOrganisms
  /-- Art. 26: national laws on health, life or industrial and commercial property grounds. -/
  | healthOrProperty
  /-- Art. 17(1): any other marketing restriction. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 3(2), 5, 8, 10(3), 17 and 26: the national measure is allowed. `ownProduction`: it
    applies only to seed potatoes produced in the Member State's territory; `authorised`: the
    Commission authorised it under Art. 17(2); `interim`: request submitted under imminent danger;
    `annexTolerance`: it concerns a tolerance for diseases or harmful organisms already set in
    Annexes I and II. -/
def nationalMeasureOk (m : NationalMeasure) (ownProduction authorised interim annexTolerance : Bool) :
    Bool :=
  match m with
  | .grades => true
  | .stricterConditions => ownProduction
  | .separation => ownProduction
  | .narrowerSize => ownProduction
  | .harmfulOrganisms => authorised || interim
  | .healthOrProperty => !annexTolerance
  | .other => false

/-- Arts. 5, 8, 10(3) and 17(1): stricter conditions cannot be imposed on seed potatoes produced
    in other Member States. -/
theorem stricter_only_own (a i t : Bool) :
    nationalMeasureOk .stricterConditions false a i t = false ∧
      nationalMeasureOk .separation false a i t = false ∧
      nationalMeasureOk .narrowerSize false a i t = false := by
  simp [nationalMeasureOk]

/-! ## Experiments, comparative trials, third countries, supply and imports
    (Arts. 19 to 23) -/

/-- Art. 19: maximum duration of a temporary experiment, seven years. -/
def maxExperimentYears : Nat := 7

/-- Art. 19: the experiment's duration is lawful. -/
def experimentOk (years : Nat) : Bool := decide (years ≤ maxExperimentYears)

/-- Art. 20(7): the progeny fell appreciably below the conditions for three successive years
    (one entry per year, in order). -/
def threeSuccessive : List Bool → Bool
  | a :: b :: c :: rest => (a && b && c) || threeSuccessive (b :: c :: rest)
  | _ => false

/-- Art. 20(7): two bad years are never enough. -/
theorem two_years_not_enough : threeSuccessive [true, true, false, true, true] = false := by
  decide

/-- Art. 20(7): a later run of three successive years is found. -/
theorem later_run : threeSuccessive [false, true, true, true] = true := by
  decide

/-- Art. 20(7), (8): the Commission may prohibit marketing from the area while the shortfall
    is established and future compliance is not established with adequate certainty. -/
def areaProhibitionPossible (years : List Bool) (futureCompliance : Bool) : Bool :=
  threeSuccessive years && !futureCompliance

/-- Art. 21(2): the right of Member States to take equivalence decisions expired on this date. -/
def nationalRightExpiry : Date := ⟨1975, 7, 1⟩

/-- Art. 21(3) as amended by Implementing Decision (EU) 2024/202: national decisions may be
    extended until 31 March 2031. -/
def extensionLimit : Date := ⟨2031, 3, 31⟩

/-- Art. 21: the third-country equivalence relied on, on date `d`. -/
inductive Equivalence where
  /-- Art. 21(1): a Council decision. -/
  | council
  /-- Art. 21(2), (3): a national decision taken on the given date. -/
  | national (taken : Date)
  /-- Art. 21(4): a decision of a new Member State between accession and its transposition
      date. -/
  | newMemberState (taken accession transposition : Date)
  /-- No equivalence decision. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 21: seed potatoes harvested in the third country are treated as equivalent on `d`.
    `extended`: a further extension under the second subparagraph of Art. 21(3); `plantHealth`:
    use consistent with the plant health rules. -/
def equivalent (d : Date) (e : Equivalence) (extended plantHealth : Bool) : Bool :=
  match e with
  | .council => true
  | .national t => decide (t < nationalRightExpiry) && plantHealth &&
      (decide (d ≤ extensionLimit) || extended)
  | .newMemberState t a tr => decide (a ≤ t) && decide (t ≤ tr) && plantHealth &&
      (decide (d ≤ extensionLimit) || extended)
  | .none => false

/-- Art. 21: the dates are in order. -/
theorem art21_dates : nationalRightExpiry < extensionLimit := by decide

/-- Art. 21(3): after 31 March 2031 a national decision is valid only if extended under the
    comitology procedure. -/
theorem national_lapses (d t : Date) (h : extensionLimit < d) (p : Bool) :
    equivalent d (.national t) false p = false := by
  have : ¬ (d ≤ extensionLimit) := fun h' =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (show extensionLimit.toDays < d.toDays from h)
      (show d.toDays ≤ extensionLimit.toDays from h'))
  simp [equivalent, this]

/-- Art. 23(2): the particulars to be supplied for imports from third countries. -/
inductive ImportParticular where
  /-- Art. 23(2)(a). -/
  | species
  /-- Art. 23(2)(b). -/
  | variety
  /-- Art. 23(2)(c). -/
  | category
  /-- Art. 23(2)(d): country of production and control authority. -/
  | countryAndAuthority
  /-- Art. 23(2)(e). -/
  | countryOfDispatch
  /-- Art. 23(2)(f). -/
  | importer
  /-- Art. 23(2)(g). -/
  | quantity
  deriving DecidableEq, Repr

/-- Art. 23(2): the particulars are required for quantities exceeding two kilograms. -/
def importParticulars (grams : Nat) : List ImportParticular :=
  if 2000 < grams then
    [.species, .variety, .category, .countryAndAuthority, .countryOfDispatch, .importer, .quantity]
  else []

/-- Art. 23(2): exactly two kilograms requires no particulars. -/
theorem two_kg_exempt : importParticulars 2000 = [] := by decide

/-! ## Procedure and final provisions (Arts. 25, 29, 30) -/

/-- Art. 25(2): the period of Art. 4(3) of Decision 1999/468/EC, one month. -/
def committeePeriodMonths : Nat := 1

/-- Art. 30: publication in the Official Journal, 20 July 2002. -/
def published : Date := ⟨2002, 7, 20⟩

/-- Art. 30: entry into force on the twentieth day following publication, 9 August 2002. -/
theorem art30_inForce : entryIntoForce published none = ⟨2002, 8, 9⟩ := by decide

/-- Art. 29: the repealed directive (Directive 66/403/EEC); references to it are read as
    references to this Directive under Annex V. -/
def repealed : String := "Council Directive 66/403/EEC"

end EuLaw.Agriculture.SeedPotatoes
