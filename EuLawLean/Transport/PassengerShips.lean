import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/45/EC: safety rules and standards for passenger ships (recast)

Source: Directive 2009/45/EC of the European Parliament and of the Council of 6 May 2009 on
safety rules and standards for passenger ships (Recast), OJ L 163, 25.6.2009, p. 1,
ELI <http://data.europa.eu/eli/dir/2009/45/oj>, CELEX 32009L0045.

Version used: the consolidated text 02009L0045-20220731, retrieved from CELLAR, which includes
Commission Directive 2010/36/EU (OJ L 162, 29.6.2010), Commission Directive (EU) 2016/844
(OJ L 141, 28.5.2016), Directive (EU) 2017/2108 (OJ L 315, 30.11.2017), Commission Delegated
Regulation (EU) 2020/411 (OJ L 83, 19.3.2020) and Commission Delegated Regulation (EU) 2022/1180
(OJ L 184, 11.7.2022). CELLAR records no amending act dated after that version. Article 14 is
absent from the consolidated text (a deletion mark follows Article 13); Arts. 2(s), 5(3), 6(1)(c),
6(2)(b)(ii), 7(2) and following, 8(4), 11(3), 12(2) are likewise shown as deleted.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(e): a passenger ship carries more than 12 passengers. Art. 2(g): a high-speed passenger
  craft is a SOLAS X/1 high-speed craft carrying more than 12 passengers, except passenger ships
  on domestic voyages in sea areas of Class B, C or D with a displacement at the design
  waterline below 500 m3 and a maximum speed below 20 knots. Art. 2(h): new ship, keel laid or
  similar stage on or after 1 July 1998; similar stage: construction identifiable with the ship
  begun and assembly of at least 50 tonnes or 1 % of the estimated structural mass, whichever is
  less. Art. 2(k): infants under one year and crew are not passengers. Art. 2(l): length is 96 %
  of the waterline length at 85 % of the least moulded depth, or stem to rudder stock, if
  greater. Art. 2(w): a mile is 1 852 metres. Art. 2(z): a sailing ship stays one even with
  auxiliary mechanical propulsion. Art. 2(zc): traditional ship, designed before 1965.
  Art. 2(zd): pleasure yacht, not engaged in trade. Art. 2(zh): major repairs.
* Art. 3(1): domestic voyages, regardless of flag; (a) new and existing passenger ships of
  24 metres in length and above; (b) high-speed passenger craft (no length threshold).
  Art. 3(2)(a): ten exclusions for passenger ships; Art. 3(2)(b): four for craft. Art. 3(3):
  Member States without seaports and without ships in scope under their flag may derogate;
  communication by 21 December 2019.
* Art. 4(1): Area D, at any point no more than 3 miles from the line of coast (medium tide
  height) and probability of significant wave height above 1,5 m smaller than 10 %; Area C, no
  more than 5 miles and probability above 2,5 m smaller than 10 %, outside Area D; Area B, at no
  point more than 20 miles, outside Areas C and D, with no wave criterion; Area A, outside
  Areas B, C and D. The probability is over one year, or a specific period for seasonal
  operation. Art. 4(2) and (3): lists of sea areas; Greece may list sea routes. Art. 4(4):
  Class A in Areas A, B, C and D; Class B in B, C and D; Class C in C and D; Class D in D.
* Art. 5(2): no withholding of compliant ships; mutual recognition of certificates.
* Art. 6(1) to (3): requirements by class and by new or existing ship; Class D new ships exempt
  from the minimum bow height; full deck for all new ships. Art. 6(4): high-speed craft,
  1 January 1996, keel by June 1998, delivery by December 1998, DSC Code, 4 June 1998.
  Art. 6(5): major repairs to new-ship standards. Art. 6(6): ships of equivalent material built
  before 20 December 2017 comply by 22 December 2025. Art. 6(7): more than 60 aluminium
  passenger ships on 20 December 2017; Classes B, C and D; 10 years (built after that date) or
  12 years (built before); notification by 21 December 2019.
* Art. 7(1): ro-ro passenger ships of Class C with keel on or after 1 October 2004 and all ro-ro
  passenger ships of Classes A and B comply with Arts. 6, 8 and 9 of Directive 2003/25/EC.
* Art. 8(1) and (3): persons with reduced mobility, keel cut-off 1 October 2004.
* Art. 9(3) and (4): exemptions under operating conditions; Commission decision within six
  months of notification; exemptions apply only while the conditions are met. Art. 9(5):
  suspension of a compliant ship in case of serious danger.
* Art. 10a(2): delegation for seven years from 20 December 2017, report nine months and
  opposition three months before the end. Art. 10a(6): objection period of two months,
  extendable by two months. Art. 10(4): delegated acts at least three months before the expiry
  of the tacit acceptance period.
* Art. 12(1): initial survey before service, periodical survey once every 12 months, additional
  surveys. Art. 12(3): craft surveyed under the HSC or DSC Code. Art. 12(5): surveyors.
* Art. 13(1): certificate after the initial survey. Art. 13(2): validity not exceeding
  12 months; grace extension of up to one month; after an extension the new period starts from
  the expiry date before extension. Art. 13(3): craft certificates.
* Art. 16a: evaluation by 22 December 2026. Art. 17: repeal of Directive 98/18/EC.
  Art. 18: entry into force on the twentieth day following publication (25 June 2009), that
  is 15 July 2009.

Not modelled: the technical requirements of Annex I, the certificate format of Annex II, the
guidelines of Annex III, the high-speed craft categories of Art. 4(5), the content of the
Art. 10 adaptations, the committee (Art. 11), penalties and notification (Arts. 15, 16).

## Units

Distances and lengths in metres or millimetres, displacement in cubic decimetres, speed in
tenths of a knot, probabilities in basis points (10 % = 1 000).

## Assumptions

1. Art. 4(1): an area meeting the criteria of several categories belongs to the most sheltered
   one ("outside of areas C and D"); `AreaFacts.category` therefore tests D, then C, then B.
   A sea area is described by its greatest distance from the line of coast and by the two wave
   probabilities for the period of operation considered; a seasonal category is computed with
   the seasonal probabilities.
2. Art. 2(g): "engaged on domestic voyages in sea areas of Class B, C or D" means that none of
   the areas of its domestic voyages is an Area A.
3. Art. 2(e) and (g): a high-speed craft carrying more than 12 passengers that falls within the
   Art. 2(g) exception is treated as a passenger ship (Art. 3(1)(a), with its 24 m threshold).
4. Art. 3(2)(a)(vii) and Art. 2(zd): a pleasure yacht is a vessel not engaged in trade.
5. Art. 6(4)(a): "not later than June 1998" is 30 June 1998 and "not later than December 1998"
   is 31 December 1998.
6. Art. 6(7): the 10 and 12 years run from 20 December 2017 and end on 20 December 2027 and
   2029 (included). A ship built on 20 December 2017 itself is neither "after" nor "before" that
   date and is left outside the derogation (doubt for the maintainer). Notification by
   21 December 2019 is treated as a condition.
7. Art. 8(1) and (3): the keel date qualifies both the ships of Classes A to D and the craft.
8. Art. 9(4): a negative Commission decision taken after the six months does not bind.
9. Art. 13(2): without an extension, a renewed certificate runs from its date of issue.
   Its second subparagraph refers to point (b) of Art. 12(2), which is shown as deleted; only
   Art. 12(1)(b) is used.
-/

namespace EuLaw.Transport.PassengerShips

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 2: definitions -/

/-- Art. 2(w): a mile is 1 852 metres. -/
def mile : Nat := 1852

/-- Art. 3(1)(a): 24 metres, in millimetres. -/
def minLengthMm : Nat := 24000

/-- Art. 2(l): the measurements from which the length of a ship is derived, in millimetres. -/
structure LengthFacts where
  /-- Total length on a waterline at 85 % of the least moulded depth. -/
  waterlineLengthMm : Nat
  /-- Length from the fore side of the stem to the axis of the rudder stock on that
      waterline. -/
  stemToRudderStockMm : Nat
  deriving Repr

/-- Art. 2(l): 96 % of the waterline length, or the stem to rudder stock length if that is
    greater (rounded down to the millimetre). -/
def LengthFacts.length (l : LengthFacts) : Nat :=
  max (l.waterlineLengthMm * 96 / 100) l.stemToRudderStockMm

/-- Art. 2(l): the length is never smaller than the stem to rudder stock length. -/
theorem LengthFacts.stem_le_length (l : LengthFacts) : l.stemToRudderStockMm ≤ l.length := by
  unfold LengthFacts.length; omega

/-- Art. 2(k): persons on board, by category. -/
structure PersonsOnBoard where
  /-- Master, crew and persons employed or engaged on board on the business of the ship. -/
  crewAndEmployed : Nat
  /-- Children under one year of age. -/
  childrenUnderOne : Nat
  /-- Every other person. -/
  others : Nat
  deriving Repr

/-- Art. 2(k): passengers are the persons on board other than crew and children under one. -/
def PersonsOnBoard.passengers (p : PersonsOnBoard) : Nat := p.others

/-- Art. 2(k): the number of passengers never exceeds the number of persons on board. -/
theorem PersonsOnBoard.passengers_le (p : PersonsOnBoard) :
    p.passengers ≤ p.crewAndEmployed + p.childrenUnderOne + p.others := by
  unfold PersonsOnBoard.passengers; omega

/-- Art. 2(e): a passenger ship carries more than 12 passengers. -/
def carriesPassengers (passengers : Nat) : Bool := 12 < passengers

/-- Art. 2(h): the cut-off date for new ships, 1 July 1998. -/
def newShipCutoff : Date := ⟨1998, 7, 1⟩

/-- Art. 2(h)(i) and (ii): a "similar stage of construction" is reached when construction
    identifiable with the ship has begun and at least 50 tonnes or 1 % of the estimated mass of
    all structural material, whichever is less, has been assembled (masses in kilograms). -/
def similarStage (identifiable : Bool) (assembledKg estimatedMassKg : Nat) : Bool :=
  identifiable && (decide (50000 ≤ assembledKg) || decide (estimatedMassKg ≤ 100 * assembledKg))

/-- Art. 2(h)(ii): assembling more never undoes a similar stage of construction. -/
theorem similarStage_mono {i : Bool} {a b m : Nat} (hab : a ≤ b)
    (h : similarStage i a m = true) : similarStage i b m = true := by
  simp only [similarStage, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  obtain ⟨hi, h⟩ := h
  refine ⟨hi, ?_⟩
  cases h with
  | inl h => left; omega
  | inr h => right; omega

/-- Art. 2(h) and (i): a ship is new if its keel was laid, or it was at a similar stage of
    construction, on or after 1 July 1998; otherwise it is existing. -/
def isNewShip (keelOrSimilarStage : Date) : Bool := decide (newShipCutoff ≤ keelOrSimilarStage)

/-- Art. 2(zc): the facts that make a ship a traditional ship. -/
structure TraditionalFacts where
  /-- Year in which the historical passenger ship (or the original of a replica) was
      designed. -/
  designYear : Nat
  /-- For a replica: built predominantly with the original materials (true for an
      original). -/
  originalMaterials : Bool
  /-- Operated according to traditional principles of seamanship and technique. -/
  traditionalOperation : Bool
  deriving Repr

/-- Art. 2(zc): a traditional ship is a historical passenger ship designed before 1965, or a
    replica built predominantly with the original materials, operated according to traditional
    principles of seamanship and technique. -/
def TraditionalFacts.isTraditional (t : TraditionalFacts) : Bool :=
  decide (t.designYear < 1965) && t.originalMaterials && t.traditionalOperation

/-- Art. 2(zh) and Art. 6(5): the features of a repair, alteration or modification. -/
structure Alteration where
  /-- Substantially alters the dimensions, such as lengthening by a new midbody. -/
  altersDimensions : Bool := false
  /-- Substantially alters the passenger-carrying capacity. -/
  altersCapacity : Bool := false
  /-- Substantially increases the service life. -/
  increasesServiceLife : Bool := false
  /-- Converts a ship of any type into a passenger ship. -/
  conversionToPassengerShip : Bool := false
  /-- Intended solely to achieve a higher survivability standard. -/
  solelyHigherSurvivability : Bool := false
  deriving Repr

/-- Art. 2(zh) with the last clause of Art. 6(5): a repair, alteration or modification of a
    major character; alterations solely for higher survivability are never major. -/
def Alteration.major (a : Alteration) : Bool :=
  !a.solelyHigherSurvivability &&
    (a.altersDimensions || a.altersCapacity || a.increasesServiceLife ||
      a.conversionToPassengerShip)

/-! ## Art. 4: sea areas and classes of passenger ships -/

/-- Art. 4(1): the four categories of sea area. -/
inductive SeaArea where
  | A
  | B
  | C
  | D
  deriving DecidableEq, Repr

/-- Helper for Art. 4(1) and (4): the shelter rank of a sea area, 0 for Area A (open sea) to 3
    for Area D (closest to the coast). -/
def SeaArea.rank : SeaArea → Nat
  | .A => 0
  | .B => 1
  | .C => 2
  | .D => 3

/-- Art. 4(1): "smaller than 10 %", in basis points. -/
def waveProbabilityLimit : Nat := 1000

/-- Art. 4(1): the facts on which a sea area is categorised, for one year (all-year-round
    operation) or a specific period (seasonal operation). -/
structure AreaFacts where
  /-- Greatest distance, over all points of the area, from the line of coast corresponding to
      the medium tide height, in metres. -/
  maxDistanceFromCoast : Nat
  /-- Probability that the significant wave height exceeds 2,5 metres over the period, in basis
      points. -/
  probAbove250cm : Nat
  /-- Probability that the significant wave height exceeds 1,5 metres over the period, in basis
      points. -/
  probAbove150cm : Nat
  deriving Repr

/-- Helper for Art. 4(1): a wave height above 2,5 m is also above 1,5 m, so consistent data
    have the first probability at most equal to the second. -/
def AreaFacts.WellFormed (f : AreaFacts) : Prop := f.probAbove250cm ≤ f.probAbove150cm

/-- Art. 4(1), Area D: at any point no more than 3 miles from the line of coast and a
    probability of the significant wave height exceeding 1,5 m smaller than 10 %. -/
def AreaFacts.meetsD (f : AreaFacts) : Bool :=
  decide (f.maxDistanceFromCoast ≤ 3 * mile) && decide (f.probAbove150cm < waveProbabilityLimit)

/-- Art. 4(1), Area C: at any point no more than 5 miles from the line of coast and a
    probability of the significant wave height exceeding 2,5 m smaller than 10 %. -/
def AreaFacts.meetsC (f : AreaFacts) : Bool :=
  decide (f.maxDistanceFromCoast ≤ 5 * mile) && decide (f.probAbove250cm < waveProbabilityLimit)

/-- Art. 4(1), Area B: at no point more than 20 miles from the line of coast (no wave
    criterion). -/
def AreaFacts.meetsB (f : AreaFacts) : Bool := decide (f.maxDistanceFromCoast ≤ 20 * mile)

/-- Art. 4(1): the category of a sea area. Area C is "outside of sea area D", Area B "outside
    of areas C and D" and Area A "outside of areas B, C and D" (Assumption 1). -/
def AreaFacts.category (f : AreaFacts) : SeaArea :=
  if f.meetsD then .D else if f.meetsC then .C else if f.meetsB then .B else .A

/-- Art. 4(1): an area meeting the Area D criteria also meets those of Area C (3 miles is
    within 5 miles, and a wave above 2,5 m is a wave above 1,5 m). -/
theorem meetsC_of_meetsD {f : AreaFacts} (hw : f.WellFormed) (h : f.meetsD = true) :
    f.meetsC = true := by
  unfold AreaFacts.WellFormed at hw
  simp only [AreaFacts.meetsD, AreaFacts.meetsC, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  simp only [mile] at h ⊢
  obtain ⟨h1, h2⟩ := h
  exact ⟨by omega, by omega⟩

/-- Art. 4(1): an area meeting the Area C criteria lies within 20 miles. -/
theorem meetsB_of_meetsC {f : AreaFacts} (h : f.meetsC = true) : f.meetsB = true := by
  simp only [AreaFacts.meetsB, AreaFacts.meetsC, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  simp only [mile] at h ⊢
  omega

/-- Helper for Art. 4(1): closer and calmer areas keep the Area D criteria. -/
theorem meetsD_mono {f g : AreaFacts} (hd : g.maxDistanceFromCoast ≤ f.maxDistanceFromCoast)
    (h1 : g.probAbove150cm ≤ f.probAbove150cm) (h : f.meetsD = true) : g.meetsD = true := by
  simp only [AreaFacts.meetsD, Bool.and_eq_true, decide_eq_true_eq] at *
  obtain ⟨ha, hb⟩ := h
  exact ⟨by omega, by omega⟩

/-- Helper for Art. 4(1): closer and calmer areas keep the Area C criteria. -/
theorem meetsC_mono {f g : AreaFacts} (hd : g.maxDistanceFromCoast ≤ f.maxDistanceFromCoast)
    (h2 : g.probAbove250cm ≤ f.probAbove250cm) (h : f.meetsC = true) : g.meetsC = true := by
  simp only [AreaFacts.meetsC, Bool.and_eq_true, decide_eq_true_eq] at *
  obtain ⟨ha, hb⟩ := h
  exact ⟨by omega, by omega⟩

/-- Helper for Art. 4(1): closer areas keep the Area B criterion. -/
theorem meetsB_mono {f g : AreaFacts} (hd : g.maxDistanceFromCoast ≤ f.maxDistanceFromCoast)
    (h : f.meetsB = true) : g.meetsB = true := by
  simp only [AreaFacts.meetsB, decide_eq_true_eq] at *
  omega

/-- Art. 4(1): an area that is nowhere farther from the coast and nowhere rougher than another
    is at least as sheltered a category. -/
theorem category_rank_mono {f g : AreaFacts}
    (hd : g.maxDistanceFromCoast ≤ f.maxDistanceFromCoast)
    (h2 : g.probAbove250cm ≤ f.probAbove250cm) (h1 : g.probAbove150cm ≤ f.probAbove150cm) :
    f.category.rank ≤ g.category.rank := by
  have hD := meetsD_mono hd h1
  have hC := meetsC_mono hd h2
  have hB := meetsB_mono (f := f) (g := g) hd
  unfold AreaFacts.category
  cases hfD : f.meetsD <;> cases hfC : f.meetsC <;> cases hfB : f.meetsB <;>
    cases hgD : g.meetsD <;> cases hgC : g.meetsC <;> cases hgB : g.meetsB <;>
    simp_all [SeaArea.rank]

/-- Art. 4(1): an area is in category D exactly when it meets the Area D criteria. -/
theorem category_eq_D_iff (f : AreaFacts) : f.category = .D ↔ f.meetsD = true := by
  unfold AreaFacts.category
  cases f.meetsD <;> cases f.meetsC <;> cases f.meetsB <;> simp

/-- Art. 4(1): an area more than 20 miles from the coast at some point is an Area A. -/
theorem category_A_of_far (f : AreaFacts) (h : 20 * mile < f.maxDistanceFromCoast) :
    f.category = .A := by
  simp only [AreaFacts.category, AreaFacts.meetsD, AreaFacts.meetsC, AreaFacts.meetsB, mile]
    at *
  have h3 : ¬ f.maxDistanceFromCoast ≤ 3 * 1852 := by omega
  have h5 : ¬ f.maxDistanceFromCoast ≤ 5 * 1852 := by omega
  have h20 : ¬ f.maxDistanceFromCoast ≤ 20 * 1852 := by omega
  simp [h3, h5, h20]

/-- Art. 4(2) and (3): the instrument by which a Member State categorises its waters. -/
inductive Listing where
  /-- Art. 4(2)(a): a list of sea areas. -/
  | seaAreas
  /-- Art. 4(3): a list of sea routes (Greece only). -/
  | seaRoutes
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): every Member State lists sea areas; Greece may instead list sea
    routes. -/
def permittedListings (greece : Bool) : List Listing :=
  if greece then [.seaAreas, .seaRoutes] else [.seaAreas]

/-- Art. 4(4): the four classes of passenger ships. -/
inductive ShipClass where
  | A
  | B
  | C
  | D
  deriving DecidableEq, Repr

/-- Helper for Art. 4(4): the rank of a class, 0 for Class A to 3 for Class D. -/
def ShipClass.rank : ShipClass → Nat
  | .A => 0
  | .B => 1
  | .C => 2
  | .D => 3

/-- Helper for Art. 4(4): the sea area bearing the same letter as the class. -/
def ShipClass.ownArea : ShipClass → SeaArea
  | .A => .A
  | .B => .B
  | .C => .C
  | .D => .D

/-- Art. 4(4): the sea areas in which a passenger ship of each class is engaged on domestic
    voyages. -/
def ShipClass.areas : ShipClass → List SeaArea
  | .A => [.A, .B, .C, .D]
  | .B => [.B, .C, .D]
  | .C => [.C, .D]
  | .D => [.D]

/-- Art. 4(4): a passenger ship of class `c` may operate in sea area `a`. -/
def ShipClass.mayOperateIn (c : ShipClass) (a : SeaArea) : Bool := c.areas.contains a

/-- Art. 4(4): a ship may operate in an area exactly when the area is at least as sheltered as
    its class. -/
theorem mayOperateIn_iff_rank (c : ShipClass) (a : SeaArea) :
    c.mayOperateIn a = true ↔ c.rank ≤ a.rank := by
  cases c <;> cases a <;> decide

/-- Art. 4(4): a ship certified for a class may operate in the area of the same letter. -/
theorem mayOperateIn_ownArea (c : ShipClass) : c.mayOperateIn c.ownArea = true := by
  cases c <;> decide

/-- Art. 4(4): a ship permitted in an area is also permitted in every more sheltered area
    (Class B: Areas B, C and D). -/
theorem mayOperateIn_sheltered {c : ShipClass} {a b : SeaArea} (hab : a.rank ≤ b.rank)
    (h : c.mayOperateIn a = true) : c.mayOperateIn b = true := by
  rw [mayOperateIn_iff_rank] at *
  omega

/-- Art. 4(4): a ship of a class at least as high may operate wherever a lower class may. -/
theorem mayOperateIn_higherClass {c c' : ShipClass} {a : SeaArea} (hc : c'.rank ≤ c.rank)
    (h : c.mayOperateIn a = true) : c'.mayOperateIn a = true := by
  rw [mayOperateIn_iff_rank] at *
  omega

/-- Art. 4(4): a ship certified for a class may operate in the areas of its own class and of
    every lower class (in rank order A, B, C, D). -/
theorem mayOperateIn_own_and_lower (c d : ShipClass) (h : c.rank ≤ d.rank) :
    c.mayOperateIn d.ownArea = true := by
  rw [mayOperateIn_iff_rank]
  cases c <;> cases d <;> simp_all [ShipClass.rank, ShipClass.ownArea, SeaArea.rank]

/-- Art. 4(4): only Class A ships may operate in Area A. -/
theorem areaA_only_classA (c : ShipClass) : c.mayOperateIn .A = true ↔ c = .A := by
  cases c <;> decide

/-- Art. 4(4): a domestic voyage through several sea areas is permitted for class `c` when
    every area crossed is permitted. -/
def voyagePermitted (c : ShipClass) (route : List SeaArea) : Bool := route.all c.mayOperateIn

/-- Art. 4(4): a voyage is permitted exactly when every area crossed is at least as sheltered
    as the class. -/
theorem voyagePermitted_iff (c : ShipClass) (route : List SeaArea) :
    voyagePermitted c route = true ↔ ∀ a ∈ route, c.rank ≤ a.rank := by
  simp [voyagePermitted, List.all_eq_true, mayOperateIn_iff_rank]

/-- Art. 4(4): a Class A ship may undertake every domestic voyage. -/
theorem classA_any_route (route : List SeaArea) : voyagePermitted .A route = true := by
  rw [voyagePermitted_iff]
  intro a _
  simp [ShipClass.rank]

/-- Art. 4(1) and (4): a ship of class `c` may operate in an area described by `f`. -/
def ShipClass.mayOperateOn (c : ShipClass) (f : AreaFacts) : Bool := c.mayOperateIn f.category

/-- Art. 4(1) and (4): a ship allowed on an area is allowed on any area nowhere farther from the
    coast and nowhere rougher. -/
theorem mayOperateOn_mono {c : ShipClass} {f g : AreaFacts}
    (hd : g.maxDistanceFromCoast ≤ f.maxDistanceFromCoast)
    (h2 : g.probAbove250cm ≤ f.probAbove250cm) (h1 : g.probAbove150cm ≤ f.probAbove150cm)
    (h : c.mayOperateOn f = true) : c.mayOperateOn g = true :=
  mayOperateIn_sheltered (category_rank_mono hd h2 h1) h

/-! ## Arts. 2(g) and 3: scope -/

/-- Art. 2(z) and Art. 3(2)(a)(ii) and (iii): means of propulsion. -/
inductive Propulsion where
  /-- Propelled by mechanical means. -/
  | mechanical
  /-- Propelled by sails, even if fitted with auxiliary or emergency mechanical propulsion
      (Art. 2(z)). -/
  | sail
  /-- Not propelled by mechanical means (towed barges, rowing boats). -/
  | unpropelled
  deriving DecidableEq, Repr

/-- Art. 3: the facts on which the scope of the Directive depends. -/
structure Vessel where
  /-- Art. 2(k): number of passengers. -/
  passengers : Nat
  /-- Art. 2(g): a high-speed craft as defined in SOLAS Regulation X/1. -/
  highSpeedCraft : Bool := false
  /-- Art. 2(l): length in millimetres. -/
  lengthMm : Nat
  /-- Art. 2(p): engaged on domestic voyages. -/
  domesticVoyage : Bool := true
  /-- Art. 2(g): the sea areas of its domestic voyages. -/
  domesticAreas : List SeaArea := []
  /-- Art. 2(g)(i): displacement at the design waterline, in cubic decimetres. -/
  displacementDm3 : Nat := 0
  /-- Art. 2(g)(ii): maximum speed, in tenths of a knot. -/
  maxSpeedDeciKnots : Nat := 0
  /-- Art. 3(2)(a)(i) and (b)(i): ship or craft of war, troopship or troopcraft. -/
  warOrTroop : Bool := false
  /-- Art. 3(2)(a)(ii) and (iii): propulsion. -/
  propulsion : Propulsion := .mechanical
  /-- Art. 3(2)(a)(iv): constructed in steel or equivalent material. -/
  steelOrEquivalent : Bool := true
  /-- Art. 3(2)(a)(iv): covered by the High Speed Craft (MSC 36(63) or MSC.97(73)) or Dynamically
      Supported Craft (A.373(X)) standards. -/
  hscOrDscStandards : Bool := false
  /-- Art. 3(2)(a)(v): wooden ship of primitive build. -/
  woodenPrimitive : Bool := false
  /-- Art. 3(2)(a)(vi) and Art. 2(zc): traditional ship. -/
  traditional : Bool := false
  /-- Art. 2(zd): engaged in trade (otherwise a pleasure yacht or pleasure craft). -/
  engagedInTrade : Bool := true
  /-- Art. 3(2)(a)(viii) and (b)(iii): exclusively engaged in port areas (Art. 2(r)). -/
  onlyPortAreas : Bool := false
  /-- Art. 3(2)(a)(ix) and (b)(iv), Art. 2(zf) and (zg): offshore service ship or craft. -/
  offshoreService : Bool := false
  /-- Art. 3(2)(a)(x) and Art. 2(ze): tender. -/
  tender : Bool := false
  /-- Art. 3(1): flies the flag of a Member State (irrelevant to scope). -/
  memberStateFlag : Bool := true
  deriving Repr

/-- Art. 2(e) and (g): the two categories of the Directive. -/
inductive Category where
  /-- Art. 2(e): passenger ship. -/
  | passengerShip
  /-- Art. 2(g): high-speed passenger craft. -/
  | highSpeedPassengerCraft
  deriving DecidableEq, Repr

/-- Art. 2(g): the exception for passenger ships on domestic voyages in sea areas of Class B, C
    or D, with a displacement below 500 m3 and a maximum speed below 20 knots
    (Assumption 2). -/
def Vessel.art2gException (v : Vessel) : Bool :=
  v.domesticVoyage && v.domesticAreas.all (fun a => a != .A) &&
    decide (v.displacementDm3 < 500000) && decide (v.maxSpeedDeciKnots < 200)

/-- Art. 2(e) and (g): the category of a vessel, if any (Assumption 3). -/
def Vessel.category (v : Vessel) : Option Category :=
  if v.passengers ≤ 12 then none
  else if v.highSpeedCraft && !v.art2gException then some .highSpeedPassengerCraft
  else some .passengerShip

/-- Art. 3(2)(a): the ten exclusions for passenger ships. -/
def Vessel.shipExcluded (v : Vessel) : Bool :=
  v.warOrTroop || v.propulsion == .sail || v.propulsion == .unpropelled ||
    (!v.steelOrEquivalent && !v.hscOrDscStandards) || v.woodenPrimitive || v.traditional ||
    !v.engagedInTrade || v.onlyPortAreas || v.offshoreService || v.tender

/-- Art. 3(2)(b): the four exclusions for high-speed passenger craft. -/
def Vessel.craftExcluded (v : Vessel) : Bool :=
  v.warOrTroop || !v.engagedInTrade || v.onlyPortAreas || v.offshoreService

/-- Art. 3(1) and (2): the Directive applies, regardless of flag, to passenger ships of 24 m
    and above and to high-speed passenger craft engaged on domestic voyages, unless
    excluded. -/
def Vessel.inScope (v : Vessel) : Bool :=
  v.domesticVoyage &&
    (match v.category with
     | some .passengerShip => decide (minLengthMm ≤ v.lengthMm) && !v.shipExcluded
     | some .highSpeedPassengerCraft => !v.craftExcluded
     | none => false)

/-- Art. 3(1): the scope does not depend on the flag. -/
theorem inScope_flag (v : Vessel) (b : Bool) :
    ({ v with memberStateFlag := b }).inScope = v.inScope := rfl

/-- Art. 2(e) and Art. 3(1): a vessel with at most 12 passengers is outside the scope. -/
theorem not_inScope_of_few (v : Vessel) (h : v.passengers ≤ 12) : v.inScope = false := by
  simp [Vessel.inScope, Vessel.category, h]

/-- Art. 3(1): only domestic voyages are covered. -/
theorem not_inScope_of_international (v : Vessel) (h : v.domesticVoyage = false) :
    v.inScope = false := by
  simp [Vessel.inScope, h]

/-- Art. 3(1)(a): a passenger ship under 24 metres is outside the scope. -/
theorem not_inScope_of_short (v : Vessel) (hc : v.category = some .passengerShip)
    (h : v.lengthMm < minLengthMm) : v.inScope = false := by
  have hl : ¬ minLengthMm ≤ v.lengthMm := by omega
  simp [Vessel.inScope, hc, hl]

/-- Art. 3(1)(b): a high-speed passenger craft is in scope whatever its length, unless
    excluded. -/
theorem inScope_craft (v : Vessel) (hd : v.domesticVoyage = true)
    (hc : v.category = some .highSpeedPassengerCraft) (hx : v.craftExcluded = false) :
    v.inScope = true := by
  simp [Vessel.inScope, hd, hc, hx]

/-- Art. 3(2)(a): an excluded passenger ship is outside the scope whatever its length. -/
theorem not_inScope_of_shipExcluded (v : Vessel) (hc : v.category = some .passengerShip)
    (hx : v.shipExcluded = true) : v.inScope = false := by
  simp [Vessel.inScope, hc, hx]

/-- Art. 2(g): a high-speed craft with more than 12 passengers that also operates in an
    Area A is always a high-speed passenger craft. -/
theorem craft_of_areaA (v : Vessel) (hp : 12 < v.passengers) (hh : v.highSpeedCraft = true)
    (ha : SeaArea.A ∈ v.domesticAreas) : v.category = some .highSpeedPassengerCraft := by
  have hx : v.art2gException = false := by
    simp only [Vessel.art2gException, Bool.and_eq_false_iff]
    left; left; right
    rw [List.all_eq_false]
    exact ⟨.A, ha, by decide⟩
  have hn : ¬ v.passengers ≤ 12 := by omega
  simp [Vessel.category, hn, hh, hx]

/-- Art. 3(1), second subparagraph, and Art. 5(1): a ship or craft in scope, under any flag,
    may be engaged on domestic voyages only if it fully complies with the Directive. -/
def mayEngageOnDomesticVoyages (v : Vessel) (fullyComplies : Bool) : Bool :=
  !v.inScope || fullyComplies

/-- Art. 3(3): a Member State without seaports and without ships or craft in scope under its
    flag may derogate (except from the port State obligation). -/
def mayDerogate (hasSeaports : Bool) (shipsInScopeUnderFlag : Nat) : Bool :=
  !hasSeaports && shipsInScopeUnderFlag == 0

/-- Art. 3(3): the communication deadline, 21 December 2019. -/
def derogationCommunicationDeadline : Date := ⟨2019, 12, 21⟩

/-! ## Art. 5: application -/

/-- Art. 5(2) with Art. 9(5): a Member State may withhold a ship from operation for reasons
    arising from the Directive only if it does not comply (additional Art. 9(1) requirements
    included) or if it creates a risk of serious danger. -/
def mayWithhold (complies seriousDanger : Bool) : Bool := !complies || seriousDanger

/-- Art. 5(2): a compliant ship that creates no serious danger may not be withheld. -/
theorem compliant_not_withheld : mayWithhold true false = false := rfl

/-! ## Art. 6: safety requirements -/

/-- Art. 6: the sets of rules a passenger ship must comply with. -/
inductive Requirement where
  /-- Art. 6(1)(a): classification rules of a recognised organisation, or equivalent. -/
  | classificationRules
  /-- Art. 6(1)(b): SOLAS Chapters IV (with the 1988 GMDSS amendments), V and VI. -/
  | solasIVtoVI
  /-- Art. 6(2)(a)(i): SOLAS entirely. -/
  | solasNewFull
  /-- Art. 6(3)(a): SOLAS regulations for existing passenger ships. -/
  | solasExisting
  /-- Art. 6(2)(a)(i) and 6(3)(a): Annex I interpretations of discretionary SOLAS rules. -/
  | annexIInterpretations
  /-- Art. 6(2)(a) and 6(3): the specific relevant requirements of the Directive. -/
  | directiveSpecific
  /-- Art. 6(3)(c): flag State rules of an equivalent level of safety. -/
  | flagStateRules
  /-- Art. 6(2)(b)(i): the 1966 Load Lines Convention. -/
  | loadLines
  /-- Art. 6(2)(b)(iii): the minimum bow height of the Load Lines Convention. -/
  | minimumBowHeight
  /-- Art. 6(2)(b)(iv): a full deck. -/
  | fullDeck
  deriving DecidableEq, Repr

/-- Art. 6(2)(a): general requirements for new ships (also the standard for major repairs
    under Art. 6(5)). -/
def generalNew : ShipClass → List Requirement
  | .A => [.solasNewFull, .annexIInterpretations, .directiveSpecific]
  | _ => [.directiveSpecific]

/-- Art. 6(3)(a) to (c): general requirements for existing ships. -/
def generalExisting : ShipClass → List Requirement
  | .A => [.solasExisting, .annexIInterpretations, .directiveSpecific]
  | .B => [.directiveSpecific]
  | _ => [.directiveSpecific, .flagStateRules]

/-- Art. 6(2)(b)(i) and (iii): new ships of 24 m and above comply with the Load Lines
    Convention; Class D ships are exempt from its minimum bow height. -/
def loadLineRequirements (c : ShipClass) (lengthMm : Nat) : List Requirement :=
  if minLengthMm ≤ lengthMm then
    (if c = .D then [.loadLines] else [.loadLines, .minimumBowHeight])
  else []

/-- Art. 6(1) to (3): the requirements applicable to a passenger ship of class `c`, new or
    existing, of the given length. -/
def requirements (c : ShipClass) (new : Bool) (lengthMm : Nat) : List Requirement :=
  [.classificationRules, .solasIVtoVI] ++
    (if new then generalNew c ++ loadLineRequirements c lengthMm ++ [.fullDeck]
     else generalExisting c)

/-- Art. 6(2)(a) and 6(3): every ship complies with the specific requirements of the
    Directive. -/
theorem directiveSpecific_mem (c : ShipClass) (new : Bool) (l : Nat) :
    Requirement.directiveSpecific ∈ requirements c new l := by
  cases c <;> cases new <;> simp [requirements, generalNew, generalExisting]

/-- Art. 6(1): classification rules and SOLAS Chapters IV to VI apply to every class. -/
theorem common_mem (c : ShipClass) (new : Bool) (l : Nat) :
    Requirement.classificationRules ∈ requirements c new l ∧
      Requirement.solasIVtoVI ∈ requirements c new l := by
  simp [requirements]

/-- Art. 6(2)(b)(iv): every new ship has a full deck. -/
theorem fullDeck_new (c : ShipClass) (l : Nat) : Requirement.fullDeck ∈ requirements c true l := by
  simp [requirements]

/-- Art. 6(2)(b)(iii): new Class D ships are exempt from the minimum bow height. -/
theorem classD_no_bowHeight (new : Bool) (l : Nat) :
    Requirement.minimumBowHeight ∉ requirements .D new l := by
  by_cases h : minLengthMm ≤ l <;> cases new <;>
    simp [requirements, generalNew, generalExisting, loadLineRequirements, h]

/-- Art. 6(2)(a)(i): only Class A new ships must comply with SOLAS entirely. -/
theorem solasFull_iff (c : ShipClass) (l : Nat) :
    Requirement.solasNewFull ∈ requirements c true l ↔ c = .A := by
  by_cases h : minLengthMm ≤ l <;> cases c <;>
    simp [requirements, generalNew, loadLineRequirements, h]

/-- Art. 6(3)(c): existing ships of Classes C and D also follow flag State rules. -/
theorem flagStateRules_existing (c : ShipClass) (l : Nat) :
    Requirement.flagStateRules ∈ requirements c false l ↔ (c = .C ∨ c = .D) := by
  cases c <;> simp [requirements, generalExisting]

/-- Art. 6(3)(c): before an existing Class C or D ship is engaged on regular domestic voyages
    in a port State, the flag State must obtain that port State's agreement on its rules. -/
def needsPortStateAgreement (c : ShipClass) (new regular inPortState : Bool) : Bool :=
  !new && (c == .C || c == .D) && regular && inPortState

/-- Art. 6(5): the requirements that a major repair, alteration or modification and its
    outfitting must meet: those of Art. 6(2)(a) for new ships. -/
def repairRequirements (c : ShipClass) (a : Alteration) : List Requirement :=
  if a.major then generalNew c else []

/-- Art. 6(5): an alteration made solely for higher survivability triggers no new-ship
    requirement. -/
theorem survivability_not_major (c : ShipClass) (a : Alteration)
    (h : a.solelyHigherSurvivability = true) : repairRequirements c a = [] := by
  simp [repairRequirements, Alteration.major, h]

/-- Art. 6(4): the code governing a high-speed passenger craft. -/
inductive CraftRegime where
  /-- SOLAS Regulations X/2 and X/3, that is the HSC Code. -/
  | hscCode
  /-- The DSC Code (Resolution A.373(10)). -/
  | dscCode
  /-- The DSC Code, continued domestic operation in the Member State where it operated on
      4 June 1998 only. -/
  | dscCodeThatStateOnly
  /-- May not be engaged on domestic voyages. -/
  | barred
  deriving DecidableEq, Repr

/-- Art. 6(4): the facts on which the regime of a craft depends. -/
structure CraftHistory where
  /-- Date of construction. -/
  built : Date
  /-- Date of repairs, alterations or modifications of a major character, if any. -/
  majorRepair : Option Date := none
  /-- Keel laid or similar stage of construction. -/
  keel : Date
  /-- Delivery and commissioning. -/
  delivery : Date
  /-- Complies with the High-Speed Craft Code. -/
  compliesHSC : Bool := false
  /-- Fully complies with the DSC Code. -/
  compliesDSC : Bool := false
  /-- In operation on domestic voyages in a Member State on 4 June 1998. -/
  inDomesticOperation1998 : Bool := false
  deriving Repr

/-- Art. 6(4): 1 January 1996. -/
def hscCutoff : Date := ⟨1996, 1, 1⟩

/-- Art. 6(4)(a): last keel date, "not later than June 1998" (Assumption 5). -/
def dscKeelLimit : Date := ⟨1998, 6, 30⟩

/-- Art. 6(4)(a): last delivery date, "not later than December 1998" (Assumption 5). -/
def dscDeliveryLimit : Date := ⟨1998, 12, 31⟩

/-- Art. 6(4)(a): constructed, or subjected to major repairs, on or after 1 January 1996. -/
def CraftHistory.recent (h : CraftHistory) : Bool :=
  decide (hscCutoff ≤ h.built) || h.majorRepair.any (fun d => decide (hscCutoff ≤ d))

/-- Art. 6(4)(a) and (b): the code governing a high-speed passenger craft. -/
def CraftHistory.regime (h : CraftHistory) : CraftRegime :=
  if h.recent then
    (if decide (h.keel ≤ dscKeelLimit) && decide (h.delivery ≤ dscDeliveryLimit) &&
        h.compliesDSC then .dscCode else .hscCode)
  else if h.compliesHSC then .hscCode
  else if h.inDomesticOperation1998 then .dscCodeThatStateOnly
  else .barred

/-- Art. 6(4)(a): a craft constructed in 1999 or later always follows the HSC Code. -/
theorem regime_late (h : CraftHistory) (hk : dscKeelLimit < h.keel)
    (hr : h.recent = true) : h.regime = .hscCode := by
  have : ¬ h.keel ≤ dscKeelLimit := fun x => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hk x)
  simp [CraftHistory.regime, hr, this]

/-- Art. 6(4)(b): an old craft is barred only if it complies with no code and was not in
    domestic operation on 4 June 1998. -/
theorem regime_barred_iff (h : CraftHistory) :
    h.regime = .barred ↔
      (h.recent = false ∧ h.compliesHSC = false ∧ h.inDomesticOperation1998 = false) := by
  unfold CraftHistory.regime
  cases h.recent <;> cases h.compliesHSC <;> cases h.inDomesticOperation1998 <;> simp <;>
    split <;> simp

/-- Art. 12(3) and Art. 13(3): the certificates issued to a high-speed passenger craft. -/
inductive CraftCertificate where
  /-- High Speed Craft Safety Certificate. -/
  | hscSafety
  /-- Permit to Operate High Speed Craft. -/
  | hscPermit
  /-- DSC Construction and Equipment Certificate. -/
  | dscConstruction
  /-- DSC Permit to Operate. -/
  | dscPermit
  deriving DecidableEq, Repr

/-- Art. 13(3): the certificates issued by the flag State under each code. -/
def craftCertificates : CraftRegime → List CraftCertificate
  | .hscCode => [.hscSafety, .hscPermit]
  | .dscCode => [.dscConstruction, .dscPermit]
  | .dscCodeThatStateOnly => [.dscConstruction, .dscPermit]
  | .barred => []

/-- Art. 6(6): 20 December 2017. -/
def equivalentMaterialRef : Date := ⟨2017, 12, 20⟩

/-- Art. 6(6): 22 December 2025. -/
def equivalentMaterialDeadline : Date := ⟨2025, 12, 22⟩

/-- Art. 6(6): ships built in an equivalent material before 20 December 2017 must comply from
    22 December 2025; other ships must comply at all times. -/
def complianceRequired (equivalentMaterial : Bool) (built today : Date) : Bool :=
  if equivalentMaterial && decide (built < equivalentMaterialRef) then
    decide (equivalentMaterialDeadline ≤ today)
  else true

/-- Art. 6(6): from 22 December 2025, every ship must comply. -/
theorem complianceRequired_after (e : Bool) (built today : Date)
    (h : equivalentMaterialDeadline ≤ today) : complianceRequired e built today = true := by
  unfold complianceRequired
  split <;> simp [h]

/-- Art. 6(7): the minimum aluminium fleet, more than 60 passenger ships on 20 December
    2017. -/
def aluminiumFleetThreshold : Nat := 60

/-- Art. 6(7)(a) and (b): end of the derogation, 10 years after 20 December 2017 for ships
    built after that date, 12 years for ships built before; none for a ship built on that date
    (Assumption 6). -/
def aluminiumExemptionEnd (built : Date) : Option Date :=
  if equivalentMaterialRef < built then some (equivalentMaterialRef.addMonths 120)
  else if built < equivalentMaterialRef then some (equivalentMaterialRef.addMonths 144)
  else none

/-- Art. 6(7): the notification deadline, 21 December 2019. -/
def aluminiumNotificationDeadline : Date := ⟨2019, 12, 21⟩

/-- Art. 6(7): the facts on which the aluminium derogation depends. -/
structure AluminiumCase where
  /-- Passenger ships built in aluminium alloy flying the flag of the Member State on
      20 December 2017. -/
  fleetOn2017 : Nat
  /-- Class of the ship. -/
  shipClass : ShipClass
  /-- Date on which the ship was built. -/
  built : Date
  /-- The ship operates exclusively between ports of that Member State. -/
  onlyDomesticPorts : Bool
  /-- Date on which the Member State notified the Commission, if it did. -/
  notified : Option Date
  deriving Repr

/-- Art. 6(7): a Member State may exempt an aluminium ship on date `today`. -/
def AluminiumCase.exempt (a : AluminiumCase) (today : Date) : Bool :=
  decide (aluminiumFleetThreshold < a.fleetOn2017) && a.shipClass != .A && a.onlyDomesticPorts &&
    a.notified.any (fun d => decide (d ≤ aluminiumNotificationDeadline)) &&
    (aluminiumExemptionEnd a.built).any (fun e => decide (today ≤ e))

/-- Art. 6(7)(a) and (b): the derogation ends on 20 December 2029 at the latest. -/
theorem aluminiumExemptionEnd_le (built e : Date) (h : aluminiumExemptionEnd built = some e) :
    e ≤ ⟨2029, 12, 20⟩ := by
  unfold aluminiumExemptionEnd at h
  split at h
  · simp at h; subst h; decide
  · split at h
    · simp at h; subst h; decide
    · simp at h

/-- Art. 6(7): Class A ships can never be exempted. -/
theorem aluminium_classA (a : AluminiumCase) (today : Date) (h : a.shipClass = .A) :
    a.exempt today = false := by
  simp [AluminiumCase.exempt, h]

/-- Art. 6(7): after 20 December 2029 no ship is exempt. -/
theorem aluminium_expired (a : AluminiumCase) (today : Date) (h : (⟨2029, 12, 20⟩ : Date) < today) :
    a.exempt today = false := by
  unfold AluminiumCase.exempt
  cases he : aluminiumExemptionEnd a.built with
  | none => simp
  | some e =>
    have hle := aluminiumExemptionEnd_le a.built e he
    have : ¬ today ≤ e := fun x => Nat.lt_irrefl _
      (Nat.lt_of_lt_of_le h (Nat.le_trans x hle))
    simp [this]

/-! ## Arts. 7 and 8: ro-ro passenger ships and persons with reduced mobility -/

/-- Art. 7(1) and Art. 8: 1 October 2004. -/
def keelCutoff2004 : Date := ⟨2004, 10, 1⟩

/-- Art. 7(1): ro-ro passenger ships of Classes A and B, and of Class C with keel on or after
    1 October 2004, comply with Arts. 6, 8 and 9 of Directive 2003/25/EC. -/
def mustMeetDir2003_25 (roro : Bool) (c : ShipClass) (keel : Date) : Bool :=
  roro && (c == .A || c == .B || (c == .C && decide (keelCutoff2004 ≤ keel)))

/-- Art. 7(1): Class D ro-ro passenger ships are not caught. -/
theorem dir2003_25_not_classD (roro : Bool) (keel : Date) :
    mustMeetDir2003_25 roro .D keel = false := by
  simp [mustMeetDir2003_25]

/-- Art. 8(1) and (3): what a Member State owes persons with reduced mobility. -/
inductive PRMDuty where
  /-- Art. 8(1): appropriate measures for safe access, based where practicable on Annex III. -/
  | safeAccess
  /-- Art. 8(3): on modification, apply Annex III as far as reasonable and practicable in
      economic terms. -/
  | guidelinesOnModification
  deriving DecidableEq, Repr

/-- Art. 8(1) and (3): the duty for a passenger ship of Class A to D or a high-speed passenger
    craft used for public transport, by keel date (Assumption 7). -/
def prmDuty (keel : Date) : PRMDuty :=
  if keelCutoff2004 ≤ keel then .safeAccess else .guidelinesOnModification

/-! ## Art. 9: additional requirements, equivalents and exemptions -/

/-- Art. 9(3): operating conditions under which an exemption may be granted. -/
inductive OperatingCondition where
  | smallerWaveHeight
  | restrictedYearPeriod
  | daylightOnly
  | suitableWeather
  | restrictedTripDuration
  | proximityOfRescue
  deriving DecidableEq, Repr

/-- Art. 9(4), sixth subparagraph: an Art. 9(3) exemption applies only while the ship operates
    under all the specified conditions. -/
def exemptionApplies (specified current : List OperatingCondition) : Bool :=
  specified.all current.contains

/-- Art. 9(4), sixth subparagraph: meeting more conditions never loses an exemption. -/
theorem exemptionApplies_mono {s c c' : List OperatingCondition} (hc : ∀ x ∈ c, x ∈ c')
    (h : exemptionApplies s c = true) : exemptionApplies s c' = true := by
  simp only [exemptionApplies, List.all_eq_true, List.contains_iff_mem] at *
  intro x hx
  exact hc x (h x hx)

/-- Art. 9(4), third subparagraph: end of the six months within which the Commission may decide
    that a notified measure is not justified. -/
def commissionDecisionDeadline (notified : Date) : Date := notified.addMonths 6

/-- Art. 9(4), third subparagraph: a notified measure may be adopted unless the Commission
    decides within six months that it is not justified (Assumption 8). -/
def measureMayBeAdopted (notified : Date) (negativeDecision : Option Date) : Bool :=
  match negativeDecision with
  | some d => !decide (d ≤ commissionDecisionDeadline notified)
  | none => true

/-! ## Art. 10a: delegated acts -/

/-- Art. 10a(2): start of the delegation, 20 December 2017. -/
def delegationStart : Date := ⟨2017, 12, 20⟩

/-- Art. 10a(2): end of the `n`th period of seven years (period 0 ends on 20 December 2024),
    if tacitly extended. -/
def delegationEnd (n : Nat) : Date := delegationStart.addMonths (84 * (n + 1))

/-- Art. 10a(2): the Commission report, not later than nine months before the end of the
    period. -/
def delegationReportDeadline (n : Nat) : Date := delegationStart.addMonths (84 * (n + 1) - 9)

/-- Art. 10a(2): opposition to the extension, not later than three months before the end of the
    period. -/
def delegationOppositionDeadline (n : Nat) : Date := delegationStart.addMonths (84 * (n + 1) - 3)

/-- Art. 10a(2): the first period ends on 20 December 2024, the report was due by 20 March 2024
    and opposition by 20 September 2024. -/
theorem delegation_first_period :
    delegationEnd 0 = ⟨2024, 12, 20⟩ ∧ delegationReportDeadline 0 = ⟨2024, 3, 20⟩ ∧
      delegationOppositionDeadline 0 = ⟨2024, 9, 20⟩ := by decide

/-- Art. 10a(2): if extended, the second period ends on 20 December 2031. -/
theorem delegation_second_period : delegationEnd 1 = ⟨2031, 12, 20⟩ := by decide

/-- Art. 10a(6): the objection period, two months from notification, extended by two months at
    the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 10(4), second subparagraph: a delegated act disapplying an IMO amendment is adopted at
    least three months before the end of the tacit acceptance period or the entry into force of
    the amendment. -/
def art10_4Timely (adopted expiry : Date) : Bool := decide (adopted.addMonths 3 ≤ expiry)

/-! ## Arts. 12 and 13: surveys and certificates -/

/-- Art. 12(1): the surveys of a passenger ship. -/
inductive SurveyKind where
  /-- Art. 12(1)(a): before the ship is put into service. -/
  | initial
  /-- Art. 12(1)(b): once every 12 months. -/
  | periodical
  /-- Art. 12(1)(c): as the occasion arises. -/
  | additional
  deriving DecidableEq, Repr

/-- Art. 12(1)(b): the date by which the next periodical survey is due. -/
def nextPeriodicalSurvey (lastSurvey : Date) : Date := lastSurvey.addMonths 12

/-- Art. 12(1)(a) and Art. 13(1): a ship may be put into service, and receive its certificate,
    only after the initial survey. -/
def mayEnterService (initialSurveyDone : Bool) : Bool := initialSurveyDone

/-- Art. 12(5): who may carry out the surveys. -/
inductive Surveyor where
  /-- Surveyors of the Administration of the flag State. -/
  | flagAdministration
  /-- Surveyors of a recognised organisation (Art. 2(v)). -/
  | recognisedOrganisation
  /-- Surveyors of the Member State authorised by the flag State. -/
  | authorisedMemberState
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12(5): surveys are carried out exclusively by the three listed surveyors. -/
def Surveyor.permitted : Surveyor → Bool
  | .other => false
  | _ => true

/-- Art. 13(1) and (2): a Passenger Ship Safety Certificate. -/
structure Certificate where
  /-- Date of issue (or start of validity). -/
  issued : Date
  /-- Expiry date stated on it. -/
  expiry : Date
  deriving Repr

/-- Art. 13(2): the certificate is issued for a period not exceeding 12 months. -/
def Certificate.validPeriod (c : Certificate) : Bool :=
  decide (c.issued ≤ c.expiry) && decide (c.expiry ≤ c.issued.addMonths 12)

/-- Art. 13(2): the period of grace, up to one month from the stated expiry date. -/
def Certificate.graceLimit (c : Certificate) : Date := c.expiry.addMonths 1

/-- Art. 13(2): an extension to `newExpiry` is lawful if it lies within the period of
    grace. -/
def Certificate.extensionLawful (c : Certificate) (newExpiry : Date) : Bool :=
  decide (c.expiry ≤ newExpiry) && decide (newExpiry ≤ c.graceLimit)

/-- Art. 13(2): the start of validity of the renewed certificate: after an extension, the expiry
    date of the existing certificate before its extension; otherwise the renewal date
    (Assumption 9). -/
def renewalStart (original : Certificate) (extended : Bool) (renewalDate : Date) : Date :=
  if extended then original.expiry else renewalDate

/-- Art. 13(2): after an extension, the renewed certificate runs from the original expiry, so
    the period of grace is not added to the next certificate. -/
theorem renewalStart_extended (c : Certificate) (d : Date) : renewalStart c true d = c.expiry :=
  rfl

/-! ## Final provisions -/

/-- Art. 16a: the evaluation is due by 22 December 2026. -/
def reviewDeadline : Date := ⟨2026, 12, 22⟩

/-- Art. 18: publication in OJ L 163 of 25 June 2009, from which entry into force is counted. -/
def publication : Date := ⟨2009, 6, 25⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication none

/-- Art. 18: the Directive entered into force on 15 July 2009. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2009, 7, 15⟩ := by decide

/-- Art. 17: Directive 98/18/EC is repealed from the entry into force of this Directive. -/
def repealOf98_18 : Date := entryIntoForceDate

/-- Art. 3(3), 6(6), 6(7), 10a(2) and 16a: the dates are in chronological order. -/
theorem dates_in_order :
    entryIntoForceDate < delegationStart ∧ delegationStart < derogationCommunicationDeadline ∧
      derogationCommunicationDeadline = aluminiumNotificationDeadline ∧
      aluminiumNotificationDeadline < delegationEnd 0 ∧
      delegationEnd 0 < equivalentMaterialDeadline ∧ equivalentMaterialDeadline < reviewDeadline := by
  decide

end EuLaw.Transport.PassengerShips
