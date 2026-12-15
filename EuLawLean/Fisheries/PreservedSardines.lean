import EuLawLean.Time.Calendar

/-!
# Common marketing standards for preserved sardines: Council Regulation (EEC) No 2136/89

Source: Council Regulation (EEC) No 2136/89 of 21 June 1989 laying down common marketing
standards for preserved sardines and trade descriptions for preserved sardines and sardine-type
products, OJ L 212, 22.7.1989, p. 79, ELI <http://data.europa.eu/eli/reg/1989/2136/oj>,
consolidated version 01989R2136-20081231 (amended by Regulation (EC) No 1181/2003 and
Regulation (EC) No 1345/2008), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: subject matter, marketing standards for preserved sardines and trade descriptions for
  preserved sardines and sardine-type products.
* Art. 1a: 'preserved sardines' are prepared from Sardina pilchardus; 'preserved sardine-type
  products' are prepared from the 21 species of the 11 points (a) to (k).
* Art. 2: only Sardina pilchardus products under CN codes 1604 13 11, 1604 13 19 and
  ex 1604 20 50, pre-packaged in hermetically sealed containers and sterilized, may be
  marketed as preserved sardines.
* Art. 3: trimming to good presentation, the ova, milt and kidneys being the internal organs
  that may be retained.
* Art. 4: five regulated presentations; sardine trunks are portions of at least 3 cm; any other
  presentation must be clearly distinguished.
* Art. 5: six covering media; the media may be mixed, but olive oil may not be mixed with other
  oils.
* Art. 6(1)(b): in an oil medium, the oil may not contain aqueous exudate in excess of 8 % of
  net weight. Art. 6(2): no external oxidation or deformation of the container.
* Art. 7: minimum ratios of drained sardine weight to net weight: 70 % for the covering media
  of points 1, 2, 4 and 5 of Art. 5, 65 % for tomato sauce (point 3), 50 % for other media
  (point 6), 35 % for the presentations of point 6 of Art. 4, and at least 25 % of sardine in
  homogenized preparations by way of derogation from Art. 2 second indent. The trade
  description is reserved for the products of Art. 2.
* Art. 7a: the trade description of sardine-type products joins 'sardines', the scientific name
  (generic and specific Latin names) and the geographic area; only one species per trade
  description.
* Art. 8: implementing measures under Art. 33 of Regulation (EEC) No 3796/81.
* Art. 9: entry into force on the third day following publication (OJ of 22 July 1989, so
  25 July 1989) and application from 1 January 1990.

Assumptions:
- Ratios and shares are in basis points, lengths in centimetres.
- The organoleptic criteria of Art. 6(1) and the trimming practice of Art. 3 are qualitative;
  only their quantitative or enumerable content is modelled.
- The Annex of Art. 7a(4) (geographic area names) is not modelled (Not covered).
-/

namespace EuLaw.Fisheries.PreservedSardines

open EuLaw.Time

/-! ## Definitions (Arts. 1 and 1a) -/

/-- Art. 1a(1): preserved sardines are prepared only from Sardina pilchardus. -/
def sardinaPilchardus : String := "Sardina pilchardus"

/-- Art. 1a(2): the genera of the species allowed in preserved sardine-type products, along
    with their number of species in the text: (a) 5 Sardinops and (b) 5 Sardinella, then 1
    of each of (c) to (h), (j) and (k) and (i) 3 Engraulis. -/
def sardineTypeGenera : List (String × Nat) :=
  [("Sardinops", 5), ("Sardinella", 5), ("Clupea", 1), ("Sprattus", 1), ("Hyperlophus", 1),
    ("Nematalosa", 1), ("Etrumeus", 1), ("Ethmidium", 1), ("Engraulis", 3),
    ("Opisthonema", 1), ("Strangomera", 1)]

/-- Art. 1a(2): the species of preserved sardine-type products, points (a) to (k). -/
def sardineTypeSpecies : List String :=
  ["Sardinops melanosticus", "Sardinops neopilchardus", "Sardinops ocellatus", "Sardinops sagax",
    "Sardinops caeryleus",
   "Sardinella aurita", "Sardinella brasiliensis", "Sardinella maderensis",
    "Sardinella longiceps", "Sardinella gibbosa",
   "Clupea harengus", "Sprattus sprattus", "Hyperlophus vittatus", "Nematalosa vlaminghi",
    "Etrumeus teres", "Ethmidium maculatum",
   "Engraulis anchoita", "Engraulis mordax", "Engraulis ringens",
   "Opisthonema oglinum", "Strangomera bentincki"]

/-- Art. 1a(2): the text lists 21 sardine-type species in 11 points. -/
theorem sardine_type_count : sardineTypeSpecies.length = 21 := rfl

/-- Art. 1a(2): the genus shares add up to the species count. -/
theorem genus_shares_sum :
    (sardineTypeGenera.map Prod.snd).sum = sardineTypeSpecies.length := rfl

/-- Art. 1a(2): the anchovies Engraulis appear three times. -/
theorem engraulis_three : sardineTypeGenera[8]? = some ("Engraulis", 3) := rfl

/-- Art. 2: a preserved sardine product is prepared exclusively from Sardina pilchardus. -/
def fromPilchardusOnly (species : List String) : Bool :=
  decide (species ≠ []) && species.all (· == sardinaPilchardus)

/-- Art. 2: a product of two pilchardus is allowed; one with a sprat is not. -/
theorem pilchardus_only :
    fromPilchardusOnly ["Sardina pilchardus", "Sardina pilchardus"] = true ∧
      fromPilchardusOnly ["Sardina pilchardus", "Sprattus sprattus"] = false ∧
        fromPilchardusOnly [] = false := by
  decide

/-- Art. 2: the CN codes under which preserved sardines must be classified. -/
def sardineCnCodes : List String := ["1604 13 11", "1604 13 19", "ex 1604 20 50"]

/-- Art. 2: three CN codes. -/
theorem cn_code_count : sardineCnCodes.length = 3 := rfl

/-! ## Trimming (Art. 3) -/

/-- Art. 3: the internal organs which need not be trimmed away: ova, milt and kidneys. -/
inductive RetainedOrgan where
  | ova
  | milt
  | kidneys
  deriving DecidableEq, Repr

/-- Art. 3: the retained organs. -/
def retainedOrgans : List RetainedOrgan := [.ova, .milt, .kidneys]

/-- Art. 3: three organs may be retained. -/
theorem retained_count : retainedOrgans.length = 3 := rfl

/-! ## Presentations (Art. 4) -/

/-- Art. 4: the five regulated presentations; any other presentation (point 6) must be clearly
    distinguished from them. -/
inductive Presentation where
  /-- 1: the basic sardine. -/
  | sardines
  /-- 2: without bones. -/
  | withoutBones
  /-- 3: without skin or bones. -/
  | withoutSkinOrBones
  /-- 4: fillets. -/
  | fillets
  /-- 5: trunks. -/
  | trunks
  deriving DecidableEq, Repr

/-- Art. 4: the five regulated presentations. -/
def presentations : List Presentation :=
  [.sardines, .withoutBones, .withoutSkinOrBones, .fillets, .trunks]

/-- Art. 4: five regulated presentations. -/
theorem presentation_count : presentations.length = 5 := rfl

/-- Art. 4(5): sardine trunks are portions adjacent to the head measuring at least 3 cm. -/
def trunkMinLengthCm : Nat := 3

/-- Art. 4(5): a trunk of at least 3 cm is admissible; a shorter one is not. -/
def trunkAdmissible (lengthCm : Nat) : Bool := decide (trunkMinLengthCm ≤ lengthCm)

/-- Art. 4(5): exactly 3 cm is admissible, the text saying "at least". -/
theorem trunk_at_3 : trunkAdmissible 3 = true := by decide

/-- Art. 4(5): 2 cm is not. -/
theorem trunk_at_2 : trunkAdmissible 2 = false := by decide

/-! ## Covering media (Art. 5) -/

/-- Art. 5: the six covering media distinguished by the trade description. -/
inductive CoveringMedium where
  /-- 1: olive oil. -/
  | oliveOil
  /-- 2: other refined vegetable oils, including olive-residue oil, singly or in mixtures. -/
  | otherVegetableOils
  /-- 3: tomato sauce. -/
  | tomatoSauce
  /-- 4: natural juice, saline solution or water. -/
  | naturalJuiceSalineWater
  /-- 5: marinade, with or without wine. -/
  | marinade
  /-- 6: any other covering medium, clearly distinguished. -/
  | otherMedium
  deriving DecidableEq, Repr

/-- Art. 5: the six covering media. -/
def coveringMedia : List CoveringMedium :=
  [.oliveOil, .otherVegetableOils, .tomatoSauce, .naturalJuiceSalineWater, .marinade,
    .otherMedium]

/-- Art. 5: six covering media. -/
theorem medium_count : coveringMedia.length = 6 := rfl

/-- Art. 5: the media may be mixed, but olive oil may not be mixed with other oils. -/
def mixtureAllowed (a b : CoveringMedium) : Bool :=
  (a == .oliveOil && b == .oliveOil) || (a != .oliveOil && b != .oliveOil)

/-- Art. 5: olive oil mixes only with olive oil. -/
theorem olive_mixes (h : b ≠ CoveringMedium.oliveOil) :
    mixtureAllowed .oliveOil b = false := by
  cases b <;> simp_all [mixtureAllowed]

/-- Art. 5: tomato sauce mixes with marinade. -/
theorem sauce_marinade_mix : mixtureAllowed .tomatoSauce .marinade = true := rfl

/-- Art. 5: any oil other than olive oil may not be mixed with olive oil either, the mixture
    relation being symmetric. -/
theorem mixture_symm (a b : CoveringMedium) : mixtureAllowed a b = mixtureAllowed b a := by
  cases a <;> cases b <;> rfl

/-- Art. 6(1)(b): in an oil medium the aqueous exudate may not exceed 8 % of net weight, in
    basis points. -/
def oilExudateMaxBp : Nat := 800

/-- Art. 6(1)(b): below or at 8 % passes. -/
def exudateOk (shareBp : Nat) : Bool := decide (shareBp ≤ oilExudateMaxBp)

/-- Art. 6(1)(b): exactly 8 % passes. -/
theorem exudate_at_max : exudateOk 800 = true := by decide

/-- Art. 6(1)(b): 8,01 % does not. -/
theorem exudate_above_max : exudateOk 801 = false := by decide

/-! ## Drained weight ratios and trade descriptions (Arts. 7 and 7a) -/

/-- Art. 7(a): the minimum drained weight of the sardines as a share of the net weight, in
    basis points, for a covering medium of one of the first five points of Art. 5. -/
def mediumRatio : CoveringMedium → Nat
  | .oliveOil => 7000
  | .otherVegetableOils => 7000
  | .tomatoSauce => 6500
  | .naturalJuiceSalineWater => 7000
  | .marinade => 7000
  | .otherMedium => 5000

/-- Art. 7(b): for the presentations of point 6 of Art. 4, the minimum ratio is 35 %. -/
def otherPresentationRatioBp : Nat := 3500

/-- Art. 7(c): in a homogenized preparation the proportion of sardine is at least 25 %, by way
    of derogation from Art. 2 second indent. -/
def homogenizedMinRatioBp : Nat := 2500

/-- Art. 7: tomato sauce tolerates a lower ratio than the oil-based media. -/
theorem tomato_lower :
    mediumRatio .otherMedium < mediumRatio .tomatoSauce ∧
      mediumRatio .tomatoSauce < mediumRatio .oliveOil := by
  decide

/-- Art. 7: the ratios are ordered: other presentations below other media below the named
    media, and homogenized preparations below all of them. -/
theorem ratios_ordered :
    homogenizedMinRatioBp < otherPresentationRatioBp ∧
      otherPresentationRatioBp < mediumRatio .otherMedium ∧
        mediumRatio .otherMedium < mediumRatio .oliveOil := by
  decide

/-- Art. 7(a): the hand product passes the 70 % test with 71 % drained weight and fails with
    69 % for an oil medium. -/
def ratioOk (medium : CoveringMedium) (drainedBp : Nat) : Bool :=
  decide (mediumRatio medium ≤ drainedBp)

/-- Art. 7(a): 70 % exactly passes, the text saying "not less than". -/
theorem ratio_at_70 : ratioOk .oliveOil 7000 = true := by decide

/-- Art. 7(a): 69,99 % fails for olive oil. -/
theorem ratio_below_70 : ratioOk .oliveOil 6999 = false := by decide

/-- Art. 7(a): tomato sauce passes at 65 %. -/
theorem tomato_at_65 : ratioOk .tomatoSauce 6500 = true := by decide

/-- Art. 7(a): 64,99 % fails for tomato sauce. -/
theorem tomato_below : ratioOk .tomatoSauce 6499 = false := by decide

/-- Art. 7a(5): only one species is marketed under a single trade description. -/
def singleSpeciesDescription (speciesCount : Nat) : Bool := decide (speciesCount = 1)

/-- Art. 7a(5): one species passes. -/
theorem single_species_ok : singleSpeciesDescription 1 = true := by decide

/-- Art. 7a(5): two species under one description is not allowed. -/
theorem two_species_not : singleSpeciesDescription 2 = false := by decide

/-- Art. 7a(5): a description needs at least one species. -/
theorem no_species_not : singleSpeciesDescription 0 = false := by decide

/-! ## Implementing measures and final provisions (Arts. 8 and 9) -/

/-- Art. 8: the Commission adopts the implementing measures, including the sampling plan,
    under the procedure of Art. 33 of Regulation (EEC) No 3796/81. -/
def implementingProcedure : String := "Art. 33 of Regulation (EEC) No 3796/81"

/-- Art. 9: publication in the OJ on 22 July 1989. -/
def published : Date := ⟨1989, 7, 22⟩

/-- Art. 9: the third day following publication. -/
def entryIntoForce : Date := published.addDays 3

/-- Art. 9: entry into force on 25 July 1989. -/
theorem entry_eq : entryIntoForce = ⟨1989, 7, 25⟩ := by decide

/-- Art. 9: application from 1 January 1990. -/
def applicationDate : Date := ⟨1990, 1, 1⟩

/-- Art. 9: entry into force precedes application. -/
theorem entry_before_application : entryIntoForce.toDays < applicationDate.toDays := by decide

/-- Art. 9: already applicable in 1990 and onwards. -/
def appliesOn (d : Date) : Bool := decide (applicationDate.toDays ≤ d.toDays)

/-- Art. 9: applicable on 1 January 1990. -/
theorem applies_1990 : appliesOn ⟨1990, 1, 1⟩ = true := by decide

/-- Art. 9: not yet applicable in 1989. -/
theorem not_applies_1989 : appliesOn ⟨1989, 12, 31⟩ = false := by decide

end EuLaw.Fisheries.PreservedSardines
