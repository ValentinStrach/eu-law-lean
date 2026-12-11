import EuLawLean.Agriculture.FodderSeed
import EuLawLean.Institutions.OfficialJournal

/-!
# Marketing of seed of oil and fibre plants, Directive 2002/57/EC

Council Directive 2002/57/EC of 13 June 2002 on the marketing of seed of oil and fibre plants
(OJ L 193, 20.7.2002, p. 74), ELI <http://data.europa.eu/eli/dir/2002/57/oj>, consolidated version
02002L0057-20241224,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0057-20241224>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Directive 2002/68/EC (varietal associations,
Arts. 2(3a), 12(1)(a) and 19a), M2 Directive 2003/45/EC (Annex IV(A)(aa)), M3 Directive 2003/61/EC
(comparative trials, Art. 23), M4 Directive 2004/117/EC (examination under official supervision,
Arts. 2(5), 9(1a), 19(3), 20), M5 Directive 2009/74/EC (botanical names, Annexes I to III, with
corrigendum C1, OJ L 154, 19.6.2010, p. 31, on the Annex I(2) headings), M6 Implementing Directive
(EU) 2016/11 (Annex II(I)(2)(b), hybrid swede rape), M7 Implementing Directive (EU) 2016/317
(serial number on labels), M8 Implementing Directive (EU) 2020/177 (RNQPs, Annex I(4) and
Annex II(I)(5)), M9 Implementing Directive (EU) 2021/971 (Annex I(3a)) and M10 Implementing
Directive (EU) 2024/3010 (tobacco ringspot virus row of Annex II(I)(5)). CELLAR records no
amending act after the consolidated version. No judgment of the Court of Justice is linked to the
act by CELLAR; none is cited. Pending proposals were not checked against their text; none is
modelled.

The definition of marketing (Art. 2(1)(a)) is worded as in Directive 66/401/EEC (Art. 1a) and
Directive 2002/55/EC, so `FodderSeed.Supply` is reused; so are the label colours
(`FodderSeed.Colour`), the 5 % check share (`FodderSeed.shareOk`), the seven-year experiment limit
(`FodderSeed.experimentOk`), the two-kilogram import particulars (`FodderSeed.importParticulars`)
and the Annex IV(B) label size (`FodderSeed.labelDimensionsOk`), whose figures are identical.
Percentages are in basis points (97 % = 9 700), distances in metres, lot weights in kilograms,
sample weights in grams, numbers of seeds are counts in the Annex III column 4 sample.

## Checked figures and rules
* Art. 1: production with a view to marketing and marketing of seed of oil and fibre plants for
  agricultural production, not for ornamental purposes; not seed shown to be for export.
* Art. 2(1)(a): marketing and its exclusions (official testing, processing without title,
  industrial raw materials without title to seed or harvest).
* Art. 2(1)(b): the 14 genera and species (groundnut to white mustard).
* Art. 2(1)(c) and (d): basic seed of varieties (breeder maintenance, intended for certified seed
  of any generation), of inbred lines, and of simple hybrids (for three-way or double-cross
  hybrids).
* Art. 2(1)(e): certified seed of turnip rape, brown mustard, swede rape, dioecious hemp,
  safflower, black mustard, caraway, sunflower, opium poppy, white mustard; (f) first generation
  of groundnut, monoecious hemp, flax, linseed, soya, cotton; (g) second generation of groundnut,
  flax, linseed, soya, cotton; (h) second generation of monoecious hemp, only from first
  generation seed in a crop controlled for that purpose, for hemp harvested in flower; (i) third
  generation of flax and linseed; (j) commercial seed.
* Art. 2(4): flax basic seed may be subdivided by generation; Brassica napus Annex II(I)(4)
  checks on doubt only. Art. 2(5)(A)(c), (B)(e) and Art. 9(1a)(e): at least 5 % official
  checks; Art. 2(5)(B)(c) and Art. 9(1a)(c): laboratories and samplers of the seed trade act
  only on their own lots unless otherwise agreed.
* Art. 3(1): Brassica napus, Brassica rapa, hemp, safflower, caraway, cotton, sunflower, flax and
  linseed only as certified basic or certified seed; Art. 3(2): the other species also as
  commercial seed.
* Art. 4: pre-basic seed and seed as grown for processing (identity ensured). Art. 18: pre-basic
  seed officially inspected, packed, labelled white with a diagonal violet line.
* Art. 5(a): basic seed below the Annex II germination with a supplier guarantee and special
  label; Art. 5(b): provisional analysis, up to the first buyer; neither for third-country seed.
* Art. 6(1): small quantities for science or selection, test or trial quantities of varieties
  with a catalogue application; GM material only with all appropriate measures.
* Arts. 9(2), 10, 11 and 12: homogeneous lots, sealed packages, official labels; label colours
  white (basic), blue (certified, first generation), red (later generations), brown (commercial),
  blue with a diagonal green line (varietal association); the document in the label's colour.
* Arts. 14 and 15: GM and chemical treatment indications. Art. 16: experiments up to seven years.
* Art. 19: certification of seed harvested in another Member State or a third country.
  Art. 19a: varietal associations, components dressed in different colours.
* Art. 21: temporary supply difficulties, label of the category or commercial seed label, stating
  less stringent requirements. Art. 22(2): import particulars above two kilograms.
* Art. 28: release for safflower or species not normally reproduced or marketed, except Art. 17.
* Art. 30: Commission evaluation due by 1 February 2004. Art. 32: entry into force on the
  twentieth day following publication on 20 July 2002, that is 9 August 2002.
* Annex I(1): hybrid swede rape five years after Brassicaceae. Annex I(2): isolation distances
  (Brassica spp. other than B. napus, dioecious hemp, safflower, caraway, white mustard 400/200 m;
  B. napus 200/500/100/300 m; monoecious hemp 5 000/1 000 m; sunflower 1 500/750/500 m; cotton
  100, 200, 30, 800, 150, 800, 200, 150, 800 m), disregarded with sufficient protection.
* Annex I(3)(A): one off-type per 30 m2 (basic) or 10 m2 (certified); (B) sunflower hybrids 0.2 %,
  0.2 %, 0.5 % (basic) and 0.5 %, 1.0 % (certified), shedders 0.5 %; (C) rape hybrids 0.1 %, 0.1 %,
  0.2 % and 0.3 %, 1.0 %, male sterility 99 % and 98 %; (D) cotton hybrids purity 99.8 % and 99.5 %,
  male sterility 99.9 % and 99.7 %. Annex I(4): Plasmopara halstedii 0 % in sunflower crops.
  Annex I(5)(B): one inspection; two for sunflower hybrids; three for rape and cotton hybrids.
* Annex II(I)(1): minimum varietal purity (groundnut 99.7/99.5; rape and turnip rape 99.9/99.7,
  fodder varieties 99.7/99.0 as sunflower other than hybrids and white mustard; soya 99.5/99.0;
  flax 99.7/98.0/97.5; poppy 99.0/98.0). Annex II(I)(2)(b): hybrid rape 99.0 % (female), 99.9 %
  (male), 90 % (winter), 85 % (spring).
* Annex II(I)(4)(A): every cell of the table, read in the CELLAR XHTML with its empty cells
  (germination, analytical purity, other species by weight and number, Avena, Cuscuta, Raphanus
  raphanistrum, Rumex, Alopecurus myosuroides, Lolium remotum, Orobanche), with notes (a) to (e).
* Annex II(I)(5): RNQP thresholds. Annex II(II): commercial seed meets Annex II(I) except
  Section 1.
* Annex III: maximum lot, minimum sample and count sample weights; lots up to 5 % over.
* Annex IV(A): label items for basic and certified seed, varietal associations and commercial
  seed; Annex IV(B): 110 mm x 67 mm. Annex V(B): grey label for seed not finally certified.

## Assumptions
* Art. 12(1)(a): "certified seed" (Art. 2(1)(e)) and the first generation take the blue label;
  the second and third generations, including monoecious hemp under Art. 2(1)(h), the red one.
* Annex II(I)(4)(A): the Brassica spp. and Sinapis alba rows distinguish basic and certified
  seed; commercial seed (Annex II(II)) of Brassica juncea, Brassica nigra and Sinapis alba is
  checked against the certified seed row. Pre-basic seed is checked against the basic seed rows.
* Annex I(2): after corrigendum C1, the first heading covers hemp other than monoecious hemp
  (400 m and 200 m) and the "Cannabis sativa, monoecious Cannabis sativa" heading is read as
  monoecious hemp only (5 000 m and 1 000 m).
* Annex II(I)(2)(b): basic seed of an inbred line of hybrid rape that is not the female component
  is checked against the male component figure (99.9 %).
* Annex II(I)(4)(B)(a): the number checked against column 5 is at least the sum of columns 6 to
  11; a Cuscuta seed tolerated under note (d) is not counted.
* Qualitative duties (sufficient varietal identity, practically free from pests, official
  supervision, sealing, random checks) are Boolean inputs.

## Not modelled
Supplier's labels (Art. 13), comparative trials (Art. 23), Annex amendments and committee
(Arts. 24, 25), national health and property rules (Art. 26), specific conditions (Art. 27),
communication and addressees (Arts. 29, 33), Annexes VI and VII; Art. 20 only as an input.
-/

namespace EuLaw.Agriculture.OilFibreSeed

open EuLaw.Time

/-! ## Scope and marketing (Arts. 1 and 2(1)(a)) -/

/-- Art. 2(1)(a): a supply of seed to a third party, worded as Art. 1a of Directive 66/401/EEC;
    its export flag is Art. 1, second paragraph. -/
abbrev Supply := FodderSeed.Supply

/-- Art. 2(1)(a): the supply is marketing (commercial exploitation, none of the excluded
    supplies). -/
def isMarketing (s : Supply) : Bool := FodderSeed.isMarketing s

/-- Art. 1: the Directive applies to the marketing of seed for agricultural production, not for
    ornamental purposes, and not shown to be for export to third countries. -/
def inScope (s : Supply) (ornamental : Bool) : Bool := !ornamental && FodderSeed.inScope s

/-- Art. 1, first paragraph: seed for ornamental purposes is outside the Directive. -/
theorem ornamental_outOfScope (s : Supply) : inScope s true = false := rfl

/-- Art. 1, second paragraph: seed shown to be for export is outside the Directive. -/
theorem export_outOfScope (s : Supply) (o : Bool) (h : s.exportToThirdCountry = true) :
    inScope s o = false := by
  simp [inScope, FodderSeed.export_outOfScope s h]

/-! ## Species (Art. 2(1)(b)) -/

/-- Art. 2(1)(b): the oil and fibre plants. -/
inductive Species where
  /-- Arachis hypogaea L., groundnut. -/
  | arachisHypogaea
  /-- Brassica juncea (L.) Czern, brown mustard. -/
  | brassicaJuncea
  /-- Brassica napus L. (partim), swede rape. -/
  | brassicaNapus
  /-- Brassica nigra (L.) W.D.J. Koch, black mustard. -/
  | brassicaNigra
  /-- Brassica rapa L. var. silvestris (Lam.) Briggs, turnip rape. -/
  | brassicaRapa
  /-- Cannabis sativa L., hemp. -/
  | cannabisSativa
  /-- Carthamus tinctorius L., safflower. -/
  | carthamusTinctorius
  /-- Carum carvi L., caraway. -/
  | carumCarvi
  /-- Glycine max (L.) Merr., soya bean. -/
  | glycineMax
  /-- Gossypium spp., cotton. -/
  | gossypium
  /-- Helianthus annuus L., sunflower. -/
  | helianthusAnnuus
  /-- Linum usitatissimum L., flax and linseed. -/
  | linumUsitatissimum
  /-- Papaver somniferum L., poppy. -/
  | papaverSomniferum
  /-- Sinapis alba L., white mustard. -/
  | sinapisAlba
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): the full list. -/
def allSpecies : List Species :=
  [.arachisHypogaea, .brassicaJuncea, .brassicaNapus, .brassicaNigra, .brassicaRapa,
   .cannabisSativa, .carthamusTinctorius, .carumCarvi, .glycineMax, .gossypium,
   .helianthusAnnuus, .linumUsitatissimum, .papaverSomniferum, .sinapisAlba]

/-- Art. 2(1)(b): every species is listed, and there are 14. -/
theorem mem_allSpecies (s : Species) : s ∈ allSpecies := by
  cases s <;> decide

/-- Art. 2(1)(b): the list has 14 entries. -/
theorem allSpecies_length : allSpecies.length = 14 := rfl

/-- Art. 3(1): species which may be marketed only as certified basic or certified seed. -/
def Species.art3Listed : Species → Bool
  | .brassicaNapus | .brassicaRapa | .cannabisSativa | .carthamusTinctorius | .carumCarvi
  | .gossypium | .helianthusAnnuus | .linumUsitatissimum => true
  | _ => false

/-- Annex I(2), third heading: cotton species and hybrids. -/
inductive CottonType where
  /-- Gossypium hirsutum. -/
  | hirsutum
  /-- Gossypium barbadense. -/
  | barbadense
  /-- Fixed interspecific hybrids, and hybrids, of Gossypium hirsutum and Gossypium
      barbadense. -/
  | interspecific
  deriving DecidableEq, Repr

/-- Arts. 2(1)(b), (e) to (i), Annexes I and II: the crop, with the features the rules use. -/
structure Crop where
  /-- Art. 2(1)(b): the species. -/
  species : Species
  /-- Art. 2(1)(d), Annexes I and II: a hybrid variety (or its components). -/
  hybrid : Bool := false
  /-- Art. 2(1)(e), (f), (h), Annex I(2): monoecious hemp (else dioecious). -/
  monoecious : Bool := false
  /-- Annex II(I)(4)(A): Linum usitatissimum grown as linseed (else flax). -/
  linseed : Bool := false
  /-- Annex II(I)(1): Brassica napus or rapa variety to be used solely for fodder purposes. -/
  fodderOnly : Bool := false
  /-- Annex II(I)(2)(b): winter (else spring) swede rape variety. -/
  winter : Bool := false
  /-- Annex I(2), (3)(D): the cotton type. -/
  cotton : CottonType := .hirsutum
  /-- Annex I(2): cotton hybrid produced with cytoplasmic male sterility (CMS). -/
  cms : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(f), (h): monoecious hemp. -/
def Crop.monoeciousHemp (c : Crop) : Bool := c.species == .cannabisSativa && c.monoecious

/-- Art. 2(1)(e): species whose certified seed is a single category ("certified seed"); the
    others (groundnut, monoecious hemp, flax, linseed, soya, cotton) have generations. -/
def Crop.singleGeneration (c : Crop) : Bool :=
  match c.species with
  | .arachisHypogaea | .glycineMax | .gossypium | .linumUsitatissimum => false
  | .cannabisSativa => !c.monoecious
  | _ => true

/-! ## Categories (Art. 2(1)(c) to (j), Arts. 4 and 18) -/

/-- Art. 2(1)(c) to (j), Arts. 4 and 18: categories of seed. -/
inductive Category where
  /-- Art. 4, first indent, and Art. 18: bred seed of generations prior to basic seed. -/
  | preBasic
  /-- Art. 2(1)(c), (d): basic seed. -/
  | basic
  /-- Art. 2(1)(e): certified seed. -/
  | certified
  /-- Art. 2(1)(f): certified seed, first generation. -/
  | certified1
  /-- Art. 2(1)(g), (h): certified seed, second generation. -/
  | certified2
  /-- Art. 2(1)(i): certified seed, third generation. -/
  | certified3
  /-- Art. 2(1)(j): commercial seed. -/
  | commercial
  deriving DecidableEq, Repr

/-- Art. 2(1)(e) to (i): certified seed of some generation ("certified seed of all
    categories", Arts. 10 to 12). -/
def Category.isCertified : Category → Bool
  | .certified | .certified1 | .certified2 | .certified3 => true
  | _ => false

/-- Art. 2(1)(c) to (j), Art. 3(1), (2) and Art. 4: the category exists for the crop. -/
def available (c : Crop) : Category → Bool
  | .preBasic => true
  | .basic => true
  | .certified => c.singleGeneration
  | .certified1 => !c.singleGeneration
  | .certified2 => !c.singleGeneration
  | .certified3 => c.species == .linumUsitatissimum
  | .commercial => !c.species.art3Listed

/-- Art. 2(1)(e), (f): a crop has either single certified seed or a first generation. -/
theorem certified_xor_first (c : Crop) :
    available c .certified = !available c .certified1 := by
  simp [available]

/-- Art. 2(1)(i): only flax and linseed have a third generation. -/
theorem third_only_linum (c : Crop) (h : available c .certified3 = true) :
    c.species = .linumUsitatissimum := by
  simpa [available] using h

/-- Art. 3(1), (2): commercial seed exists exactly for the species outside Art. 3(1). -/
theorem commercial_iff (c : Crop) : available c .commercial = !c.species.art3Listed := rfl

/-- Art. 2(1)(e), (f): dioecious hemp has certified seed, monoecious hemp generations. -/
theorem hemp_split :
    available ⟨.cannabisSativa, false, false, false, false, false, .hirsutum, false⟩ .certified
      = true ∧
    available ⟨.cannabisSativa, false, true, false, false, false, .hirsutum, false⟩ .certified1
      = true := by
  decide

/-- Art. 2(1)(c) to (i): what the seed is intended for. -/
inductive Use where
  /-- Art. 2(1)(c)(ii): production of certified seed (of any generation). -/
  | certifiedSeedProduction
  /-- Art. 2(1)(f)(ii), (g)(ii): production of seed of the next certified generation. -/
  | nextGeneration
  /-- Art. 2(1)(d)(2)(i): production of three-way-cross or double-cross hybrids. -/
  | hybridCross
  /-- Art. 2(1)(h)(ii): production of hemp to be harvested in flower. -/
  | hempInFlower
  /-- Art. 2(1)(e)(ii) to (i)(ii): purposes other than the production of seed of oil or fibre
      plants. -/
  | notForSeed
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(e)(i) to (i)(i): the seed the lot was produced from. -/
inductive Parent where
  /-- Seed of a generation prior to basic seed. -/
  | preBasic
  /-- Basic seed. -/
  | basic
  /-- Certified seed of the first generation. -/
  | certified1
  /-- Certified seed of the second generation. -/
  | certified2
  /-- Any other seed. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(c), (d): the kind of basic seed. -/
inductive BasicKind where
  /-- Art. 2(1)(c): basic seed of a variety other than a hybrid. -/
  | variety
  /-- Art. 2(1)(d)(1): basic seed of inbred lines. -/
  | inbredLine
  /-- Art. 2(1)(d)(2): basic seed of simple hybrids. -/
  | simpleHybrid
  deriving DecidableEq, Repr

/-- Art. 2(1)(c) to (j), Art. 18(a): facts on which a category depends. -/
structure SeedFacts where
  /-- Art. 2(1)(c)(i): produced under the breeder's responsibility for variety maintenance. -/
  breederMaintenance : Bool := false
  /-- Art. 2(1)(c), (d): the kind of basic seed. -/
  basicKind : BasicKind := .variety
  /-- Art. 2(1)(e)(i) to (i)(i): parent seed. -/
  parent : Parent := .other
  /-- Art. 2(1)(e)(i) to (i)(i): the breeder requested the use of an earlier generation. -/
  breederRequest : Bool := false
  /-- Art. 2(1)(e)(i) to (i)(i): that earlier generation was found by official examination to
      satisfy Annexes I and II for basic seed. -/
  parentExamined : Bool := false
  /-- Art. 2(1)(h)(i): the first generation crop was established and officially controlled for
      second generation production. -/
  controlledForSecond : Bool := false
  /-- Art. 2(1)(c)(ii) to (i)(ii): intended use. -/
  use : Use := .other
  /-- Art. 2(1)(j)(i): identifiable as belonging to the species. -/
  identifiable : Bool := false
  /-- Art. 2(1)(c)(iii) to (j)(ii): meets Annexes I and II for the category (Annex II only for
      commercial seed), subject to Art. 5. -/
  meetsAnnexes : Bool := false
  /-- Art. 2(1)(c)(iv) to (j)(iii), Art. 18(a): found so by official examination (or, where
      allowed, examination under official supervision). -/
  examined : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(e)(i), (f)(i): produced directly from basic seed or, at the breeder's request, from
    officially examined seed of an earlier generation. -/
def SeedFacts.fromBasicOrEarlier (f : SeedFacts) : Bool :=
  f.parent == .basic || (f.parent == .preBasic && f.breederRequest && f.parentExamined)

/-- Art. 2(1)(c) to (j), Art. 18(a): the seed qualifies for the category. -/
def qualifies (c : Crop) (f : SeedFacts) : Category → Bool
  | .preBasic => f.breederMaintenance && f.examined
  | .basic =>
      match f.basicKind with
      | .variety => !c.hybrid && f.breederMaintenance && f.use == .certifiedSeedProduction &&
          f.meetsAnnexes && f.examined
      | .inbredLine => c.hybrid && f.meetsAnnexes && f.examined
      | .simpleHybrid => c.hybrid && f.use == .hybridCross && f.meetsAnnexes && f.examined
  | .certified => c.singleGeneration && f.fromBasicOrEarlier && f.use == .notForSeed &&
      f.meetsAnnexes && f.examined
  | .certified1 => !c.singleGeneration && f.fromBasicOrEarlier &&
      (f.use == .nextGeneration || f.use == .notForSeed) && f.meetsAnnexes && f.examined
  | .certified2 =>
      if c.monoeciousHemp then
        f.parent == .certified1 && f.controlledForSecond && f.use == .hempInFlower &&
          f.meetsAnnexes && f.examined
      else
        !c.singleGeneration && (f.fromBasicOrEarlier || f.parent == .certified1) &&
          (f.use == .notForSeed ||
            (f.use == .nextGeneration && c.species == .linumUsitatissimum)) &&
          f.meetsAnnexes && f.examined
  | .certified3 => c.species == .linumUsitatissimum &&
      (f.fromBasicOrEarlier || f.parent == .certified1 || f.parent == .certified2) &&
      f.use == .notForSeed && f.meetsAnnexes && f.examined
  | .commercial => f.identifiable && f.meetsAnnexes && f.examined

/-- Art. 2(1)(e)(ii): certified seed is never intended for seed production. -/
theorem certified_not_for_seed (c : Crop) (f : SeedFacts) (h : qualifies c f .certified = true) :
    f.use = .notForSeed := by
  cases hu : f.use <;> simp_all [qualifies]

/-- Art. 2(1)(h)(i): second generation monoecious hemp comes only from first generation seed. -/
theorem hemp_second_from_first (c : Crop) (f : SeedFacts) (hm : c.monoeciousHemp = true)
    (h : qualifies c f .certified2 = true) : f.parent = .certified1 := by
  cases hp : f.parent <;> simp_all [qualifies]

/-- Art. 2(1)(i): third generation seed is only of flax or linseed. -/
theorem third_requires_linum (c : Crop) (f : SeedFacts) (h : qualifies c f .certified3 = true) :
    c.species = .linumUsitatissimum := by
  cases hs : c.species <;> simp_all [qualifies]

/-- Art. 2(1)(f)(i): first generation seed may not come from first generation seed. -/
theorem first_not_from_first (c : Crop) (f : SeedFacts) (hp : f.parent = .certified1) :
    qualifies c f .certified1 = false := by
  simp [qualifies, SeedFacts.fromBasicOrEarlier, hp]

/-- Art. 2(1)(c), (d): every basic seed was found to meet the annexes by examination. -/
theorem basic_examined (c : Crop) (f : SeedFacts) (h : qualifies c f .basic = true) :
    f.meetsAnnexes = true ∧ f.examined = true := by
  cases hk : f.basicKind <;> simp_all [qualifies]

/-- Art. 2(4): options of the Member States. -/
structure Art2_4Options where
  /-- Art. 2(4)(a): several generations of flax or linseed basic seed, subdivided by
      generation. -/
  flaxBasicGenerations : Bool
  /-- Art. 2(4)(b): Brassica napus Annex II(I)(4) checked only where in doubt. -/
  napusCheckOnDoubt : Bool
  deriving DecidableEq, Repr

/-- Art. 2(4): number of basic seed generations a Member State may distinguish for the crop
    (one, or `n` for flax and linseed under point (a)). -/
def basicGenerations (o : Art2_4Options) (c : Crop) (n : Nat) : Nat :=
  if o.flaxBasicGenerations && c.species == .linumUsitatissimum then max n 1 else 1

/-- Art. 2(4)(b): every lot is officially checked against Annex II(I)(4) unless the option is
    used for Brassica napus and there is no doubt. -/
def annexIICheckRequired (o : Art2_4Options) (c : Crop) (doubt : Bool) : Bool :=
  !(o.napusCheckOnDoubt && c.species == .brassicaNapus) || doubt

/-! ## Examination under official supervision (Arts. 2(5), 9(1) and (1a)) -/

/-- Art. 2(5)(A)(a): an inspector licensed for field inspection under official supervision. -/
structure Inspector where
  /-- (i) the necessary technical qualifications. -/
  qualified : Bool
  /-- (ii) no private gain in connection with the inspections. -/
  noPrivateGain : Bool
  /-- (iii) officially licensed, sworn in or bound by a written statement. -/
  licensed : Bool
  /-- (iv) inspections in accordance with the rules for official inspections. -/
  followsOfficialRules : Bool
  deriving DecidableEq, Repr

/-- Art. 2(5)(A)(a) and (b): the inspector qualifies and the crop was grown from seed with a
    satisfactory official post-control. -/
def supervisedInspectionOk (i : Inspector) (postControlOk : Bool) : Bool :=
  i.qualified && i.noPrivateGain && i.licensed && i.followsOfficialRules && postControlOk

/-- Art. 2(5)(B)(c) and Art. 9(1a)(c): the affiliation of a laboratory or seed sampler. -/
inductive Affiliation where
  /-- Art. 2(5)(B)(c)(i), Art. 9(1a)(c)(i): independent. -/
  | independent
  /-- Art. 9(1a)(c)(ii): employed by a person outside seed production, growing, processing and
      trade. -/
  | outsideSeedTrade
  /-- Art. 2(5)(B)(c)(ii), Art. 9(1a)(c)(iii): belonging to a seed company or employed in seed
      production, growing, processing or trade. -/
  | seedTrade
  deriving DecidableEq, Repr

/-- Art. 2(5)(B)(c) and Art. 9(1a)(c), second subparagraph: a laboratory or sampler of the seed
    trade acts only on lots produced on behalf of its company, unless otherwise agreed between
    the company, the applicant and the certification authority. -/
def mayActOn (a : Affiliation) (ownLot agreed : Bool) : Bool :=
  match a with
  | .seedTrade => ownLot || agreed
  | _ => true

/-- Art. 2(5)(B)(c)(ii): without an agreement a seed company laboratory may not test other lots. -/
theorem seedTrade_own_lots_only : mayActOn .seedTrade false false = false := rfl

/-- Art. 2(5)(A)(c), (B)(e), Art. 9(1a)(e): at least 5 % officially checked (reused from
    Directive 66/401/EEC, same figure). -/
def checkShareOk (checked total : Nat) : Bool := FodderSeed.shareOk checked total

/-- Art. 9(1): sampling for controls under Art. 22 is official; other sampling may be under
    official supervision. -/
def samplingAllowed (forArt22Control official : Bool) : Bool := official || !forArt22Control

/-! ## Marketing permission (Arts. 3 to 6, 18, 21 and 28) -/

/-- Arts. 1 to 6, 18, 21 and 28: a proposed marketing of seed of oil and fibre plants. -/
structure MarketingCase where
  /-- Arts. 1 and 2(1)(a): the supply. -/
  supply : Supply
  /-- Art. 1: seed for ornamental purposes. -/
  ornamental : Bool := false
  /-- Art. 2(1)(b): the crop. -/
  crop : Crop
  /-- Art. 3(1), (2): the category in which the seed was officially certified or examined. -/
  category : Option Category := none
  /-- Art. 3(1), (2): the seed satisfies Annex II (see `meetsAnnexII`). -/
  satisfiesAnnexII : Bool := false
  /-- Art. 18(a) to (c): pre-basic seed inspected, packed and labelled as required. -/
  preBasicConditions : Bool := false
  /-- Art. 4, second indent: seed as grown, marketed for processing. -/
  asGrownForProcessing : Bool := false
  /-- Art. 4, second indent: the identity of the seed is ensured. -/
  identityEnsured : Bool := false
  /-- Art. 6(1)(a): authorisation for small quantities for scientific purposes or selection. -/
  art6Scientific : Bool := false
  /-- Art. 6(1)(b): authorisation for test or trial purposes. -/
  art6Trial : Bool := false
  /-- Art. 6(1)(b): an application for entry in the catalogue was submitted. -/
  catalogueApplication : Bool := false
  /-- Art. 6(1), second subparagraph: genetically modified material. -/
  gm : Bool := false
  /-- Art. 6(1), second subparagraph: all appropriate measures to avoid adverse effects. -/
  gmMeasures : Bool := false
  /-- Art. 21(1): a temporary supply difficulties decision covers the seed. -/
  art21Decision : Bool := false
  /-- Art. 28: the Member State has been released for the species. -/
  art28Release : Bool := false
  /-- Art. 28(b): the species is not normally reproduced or marketed in that Member State. -/
  notNormallyReproduced : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3, 4, 6 and 21: the legal basis of a permitted marketing. -/
inductive Ground where
  /-- Art. 3(1), (2): officially certified basic or certified seed. -/
  | art3Certified
  /-- Art. 3(2): commercial seed of a species outside Art. 3(1). -/
  | art3Commercial
  /-- Art. 4, first indent, with Art. 18: pre-basic seed. -/
  | art4PreBasic
  /-- Art. 4, second indent: seed as grown for processing. -/
  | art4Processing
  /-- Art. 6(1)(a): scientific purposes or selection work. -/
  | art6Scientific
  /-- Art. 6(1)(b): test or trial purposes. -/
  | art6Trial
  /-- Art. 21(1): temporary supply difficulties. -/
  | art21Supply
  deriving DecidableEq, Repr

/-- Arts. 2, 3, 4 and 18: reason for a prohibition. -/
inductive Refusal where
  /-- Art. 3(1), (2): neither certified nor commercial seed. -/
  | notCertified
  /-- Art. 2(1)(e) to (i): the category does not exist for the crop. -/
  | categoryNotAvailable
  /-- Art. 3(1): commercial seed of a listed species. -/
  | commercialNotAllowed
  /-- Art. 3(1), (2): Annex II not satisfied. -/
  | annexII
  /-- Art. 18: pre-basic seed conditions not met. -/
  | preBasicConditions
  /-- Art. 4, second indent: identity not ensured. -/
  | identityNotEnsured
  deriving DecidableEq, Repr

/-- Arts. 1, 3 and 28: result of the decision procedure. -/
inductive Verdict where
  /-- Arts. 1 and 2(1)(a): outside the Directive. -/
  | outOfScope
  /-- Art. 28: the Member State is released from the Directive (except Art. 17). -/
  | released
  /-- Marketing permitted on the ground given. -/
  | permitted (g : Ground)
  /-- Marketing prohibited for the reason given. -/
  | prohibited (r : Refusal)
  deriving DecidableEq, Repr

/-- Art. 6(1), second subparagraph: the GM condition for an Art. 6 authorisation. -/
def MarketingCase.gmOk (c : MarketingCase) : Bool := !c.gm || c.gmMeasures

/-- Art. 28(a), (b): the species may be the subject of a release. -/
def MarketingCase.releasable (c : MarketingCase) : Bool :=
  c.crop.species == .carthamusTinctorius || c.notNormallyReproduced

/-- Arts. 2(1)(c) to (j), 3, 4 and 18: the verdict for seed certified or examined in
    category `k`. -/
def categoryVerdict (c : MarketingCase) (k : Category) : Verdict :=
  if k == .commercial && c.crop.species.art3Listed then .prohibited .commercialNotAllowed
  else if !available c.crop k then .prohibited .categoryNotAvailable
  else if k == .preBasic then
    if c.preBasicConditions then .permitted .art4PreBasic else .prohibited .preBasicConditions
  else if !c.satisfiesAnnexII then .prohibited .annexII
  else if k == .commercial then .permitted .art3Commercial
  else .permitted .art3Certified

/-- Arts. 1 to 6, 18, 21 and 28: may the seed be placed on the market? -/
def verdict (c : MarketingCase) : Verdict :=
  if !inScope c.supply c.ornamental then .outOfScope
  else if c.art28Release && c.releasable then .released
  else if c.art21Decision then .permitted .art21Supply
  else if c.art6Scientific && c.gmOk then .permitted .art6Scientific
  else if c.art6Trial && c.catalogueApplication && c.gmOk then .permitted .art6Trial
  else if c.asGrownForProcessing then
    if c.identityEnsured then .permitted .art4Processing else .prohibited .identityNotEnsured
  else
    match c.category with
    | none => .prohibited .notCertified
    | some k => categoryVerdict c k

/-- Art. 1: a supply outside the Directive gets no verdict on the merits. -/
theorem verdict_outOfScope (c : MarketingCase) (h : inScope c.supply c.ornamental = false) :
    verdict c = .outOfScope := by
  simp [verdict, h]

/-- Art. 3: absent a derogation or release, uncertified seed may not be marketed. -/
theorem uncertified_prohibited (c : MarketingCase) (hs : inScope c.supply c.ornamental = true)
    (h28 : c.art28Release = false) (h21 : c.art21Decision = false)
    (ha : c.art6Scientific = false) (ht : c.art6Trial = false)
    (hp : c.asGrownForProcessing = false) (hk : c.category = none) :
    verdict c = .prohibited .notCertified := by
  simp [verdict, hs, h28, h21, ha, ht, hp, hk]

/-- Art. 3: absent a derogation or release, certified seed is judged on its category. -/
theorem verdict_category (c : MarketingCase) (k : Category)
    (hs : inScope c.supply c.ornamental = true) (h28 : c.art28Release = false)
    (h21 : c.art21Decision = false) (ha : c.art6Scientific = false) (ht : c.art6Trial = false)
    (hp : c.asGrownForProcessing = false) (hk : c.category = some k) :
    verdict c = categoryVerdict c k := by
  simp [verdict, hs, h28, h21, ha, ht, hp, hk]

/-- Art. 3(1): commercial seed of a listed species may not be marketed. -/
theorem art3_1_no_commercial (c : MarketingCase) (hl : c.crop.species.art3Listed = true) :
    categoryVerdict c .commercial = .prohibited .commercialNotAllowed := by
  simp [categoryVerdict, hl]

/-- Arts. 2(1)(e) to (j) and 3: every permitted category exists for the crop. -/
theorem categoryVerdict_available (c : MarketingCase) (k : Category) (g : Ground)
    (h : categoryVerdict c k = .permitted g) : available c.crop k = true := by
  unfold categoryVerdict at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i hav
      simpa using hav

/-- Art. 3(1), (2): every permitted basic, certified or commercial seed meets Annex II. -/
theorem categoryVerdict_annexII (c : MarketingCase) (k : Category) (g : Ground)
    (hk : k ≠ .preBasic) (h : categoryVerdict c k = .permitted g) :
    c.satisfiesAnnexII = true := by
  unfold categoryVerdict at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · rename_i hp
        simp at hp
        exact absurd hp hk
      · split at h
        · cases h
        · rename_i hA
          simpa using hA

/-- Art. 4, second indent: seed as grown for processing needs no certification. -/
theorem processing_without_certification (c : MarketingCase)
    (hs : inScope c.supply c.ornamental = true) (h28 : c.art28Release = false)
    (h21 : c.art21Decision = false) (ha : c.art6Scientific = false) (ht : c.art6Trial = false)
    (hp : c.asGrownForProcessing = true) (hi : c.identityEnsured = true) :
    verdict c = .permitted .art4Processing := by
  simp [verdict, hs, h28, h21, ha, ht, hp, hi]

/-- Art. 28(a): a released Member State need not apply the Directive to safflower. -/
theorem safflower_release (c : MarketingCase) (hs : inScope c.supply c.ornamental = true)
    (hr : c.art28Release = true) (hc : c.crop.species = .carthamusTinctorius) :
    verdict c = .released := by
  simp [verdict, hs, hr, MarketingCase.releasable, hc]

/-- Art. 6(1), second subparagraph: GM material without appropriate measures gets no Art. 6
    authorisation. -/
theorem gm_needs_measures (c : MarketingCase) (hg : c.gm = true) (hm : c.gmMeasures = false) :
    c.gmOk = false := by
  simp [MarketingCase.gmOk, hg, hm]

/-! ## Annex II: conditions to be satisfied by the seed -/

/-- Annex II(I)(4)(A): a row of the table (columns 2 to 12), in basis points or numbers of
    seeds; `none` is a dash or an empty cell. -/
structure SeedRow where
  /-- Column 2: minimum germination, % of pure seed. -/
  germination : Nat
  /-- Column 3: minimum analytical purity, % by weight. -/
  purity : Nat
  /-- Column 4: maximum content of seeds of other plant species, % by weight. -/
  otherWeight : Option Nat
  /-- Column 5: other plant species, maximum number (total, note (a)). -/
  otherCount : Option Nat
  /-- Column 8: Raphanus raphanistrum. -/
  raphanus : Option Nat
  /-- Column 9: Rumex spp. other than Rumex acetosella. -/
  rumex : Option Nat
  /-- Column 10: Alopecurus myosuroides. -/
  alopecurus : Option Nat
  /-- Column 11: Lolium remotum. -/
  loliumRemotum : Option Nat
  /-- Column 5, note (b): the count need be determined only where in doubt. -/
  countOnDoubt : Bool
  /-- Column 7, note (d): one Cuscuta seed tolerated if a second sample is free. -/
  cuscutaNoteD : Bool
  /-- Column 12, note (e): the seed shall be free from Orobanche spp. -/
  orobancheNoteE : Bool
  deriving DecidableEq, Repr

/-- Annex II(I)(4)(A): the table, read cell by cell (columns 6 and 7 are 0 for every row);
    `basic` selects the basic seed rows of Brassica spp. and Sinapis alba. -/
def seedRow (s : Species) (linseed basic : Bool) : SeedRow :=
  match s with
  | .arachisHypogaea => ⟨7000, 9900, none, some 5, none, none, none, none, false, false, false⟩
  | .brassicaJuncea | .brassicaNapus | .brassicaNigra | .brassicaRapa | .sinapisAlba =>
      ⟨8500, 9800, some 30, none, some 10, some (if basic then 2 else 5), none, none,
        false, true, false⟩
  | .cannabisSativa => ⟨7500, 9800, none, some 30, none, none, none, none, true, false, true⟩
  | .carthamusTinctorius => ⟨7500, 9800, none, some 5, none, none, none, none, false, false, true⟩
  | .carumCarvi => ⟨7000, 9700, none, some 25, some 10, none, some 3, none, true, true, false⟩
  | .glycineMax => ⟨8000, 9800, none, some 5, none, none, none, none, false, false, false⟩
  | .gossypium => ⟨8000, 9800, none, some 15, none, none, none, none, false, false, false⟩
  | .helianthusAnnuus => ⟨8500, 9800, none, some 5, none, none, none, none, false, false, false⟩
  | .linumUsitatissimum =>
      ⟨if linseed then 8500 else 9200, 9900, none, some 15, none, none, some 4, some 2,
        false, true, false⟩
  | .papaverSomniferum => ⟨8000, 9800, none, some 25, none, none, none, none, true, true, false⟩

/-- Annex II(I)(5): RNQP findings on a seed lot (percentages in basis points). -/
structure Health where
  /-- Plasmopara halstedii, sunflower. -/
  plasmopara : Nat := 0
  /-- Tobacco ringspot virus, soya bean. -/
  trsv : Nat := 0
  /-- Botrytis cinerea, sunflower and flax. -/
  botrytis : Nat := 0
  /-- Diaporthe caulivora and Diaporthe phaseolorum var. sojae (Phomopsis complex), soya. -/
  phomopsis : Nat := 0
  /-- Sclerotinia sclerotiorum: sclerotia or fragments in the Annex III column 4 sample. -/
  sclerotia : Nat := 0
  /-- Alternaria linicola, flax. -/
  alternaria : Nat := 0
  /-- Boeremia exigua var. linicola, flax. -/
  boeremia : Nat := 0
  /-- Colletotrichum lini, flax. -/
  colletotrichum : Nat := 0
  /-- Fusarium spp., flax. -/
  fusarium : Nat := 0
  /-- Flax seed affected with any of the four fungi above. -/
  linumAffected : Nat := 0
  deriving DecidableEq, Repr

/-- Annex II(I)(5): the RNQP thresholds (identical for pre-basic, basic and certified seed). -/
def rnqpOk (s : Species) (linseed : Bool) (h : Health) : Bool :=
  match s with
  | .helianthusAnnuus => h.plasmopara == 0 && h.botrytis ≤ 500 && h.sclerotia ≤ 10
  | .glycineMax => h.trsv == 0 && h.phomopsis ≤ 1500
  | .linumUsitatissimum => h.botrytis ≤ 500 && h.alternaria ≤ 500 &&
      h.boeremia ≤ (if linseed then 500 else 100) && h.colletotrichum ≤ 500 &&
      h.fusarium ≤ 500 && h.linumAffected ≤ 500
  | .brassicaNapus => h.sclerotia ≤ 10
  | .brassicaRapa | .sinapisAlba => h.sclerotia ≤ 5
  | _ => true

/-- Annex I(3), Annex II(I)(2): the component a lot or crop belongs to. -/
inductive Line where
  /-- A variety other than a hybrid component (or the hybrid itself). -/
  | variety
  /-- An inbred line. -/
  | inbredLine
  /-- The male component (male parent, pollinator). -/
  | male
  /-- The female component (female parent, seed-bearing parent). -/
  | female
  deriving DecidableEq, Repr

/-- Annex II(I)(1) and (2)(b): minimum varietal purity in basis points (`none`: no figure);
    Section 1 does not apply to commercial seed (Annex II(II)). -/
def minVarietalPurity (s : Species) (hybrid fodderOnly winter : Bool) (line : Line)
    (k : Category) : Option Nat :=
  if k == .commercial || k == .preBasic then none
  else
    let b := k == .basic
    match s with
    | .arachisHypogaea => some (if b then 9970 else 9950)
    | .brassicaNapus =>
        if hybrid then
          if b then some (if line == .female then 9900 else 9990)
          else some (if winter then 9000 else 8500)
        else if fodderOnly then some (if b then 9970 else 9900)
        else some (if b then 9990 else 9970)
    | .brassicaRapa =>
        if fodderOnly then some (if b then 9970 else 9900) else some (if b then 9990 else 9970)
    | .helianthusAnnuus => if hybrid then none else some (if b then 9970 else 9900)
    | .sinapisAlba => some (if b then 9970 else 9900)
    | .glycineMax => some (if b then 9950 else 9900)
    | .linumUsitatissimum => some (if b then 9970 else if k == .certified1 then 9800 else 9750)
    | .papaverSomniferum => some (if b then 9900 else 9800)
    | _ => none

/-- Annex II(I)(4)(A), (B) and (5), Annex II(I)(1) and (2)(b): laboratory findings on a lot. -/
structure Analysis where
  /-- Germination, % of pure seed. -/
  germination : Nat := 0
  /-- Analytical purity, % by weight. -/
  purity : Nat := 0
  /-- Seeds of other plant species, % by weight. -/
  otherWeight : Nat := 0
  /-- Seeds of other plant species, number (column 5). -/
  otherCount : Nat := 0
  /-- Avena fatua, Avena sterilis (column 6). -/
  avena : Nat := 0
  /-- Cuscuta spp. (column 7). -/
  cuscuta : Nat := 0
  /-- Note (d): a second sample of the same weight is free from Cuscuta. -/
  cuscutaSecondFree : Bool := false
  /-- Raphanus raphanistrum (column 8). -/
  raphanus : Nat := 0
  /-- Rumex spp. other than Rumex acetosella (column 9). -/
  rumex : Nat := 0
  /-- Alopecurus myosuroides (column 10). -/
  alopecurus : Nat := 0
  /-- Lolium remotum (column 11). -/
  loliumRemotum : Nat := 0
  /-- Orobanche seeds in a 100 g sample (column 12). -/
  orobanche : Nat := 0
  /-- Note (e): a second sample of 200 g is free from Orobanche. -/
  orobancheSecondFree : Bool := false
  /-- Varietal purity (Annex II(I)(1), (2)(b)). -/
  varietalPurity : Nat := 10000
  /-- RNQP findings (Annex II(I)(5)). -/
  health : Health := {}
  deriving DecidableEq, Repr

/-- Annex II(I)(4)(B)(d): the Cuscuta finding is tolerated (one seed, second sample free). -/
def cuscutaTolerated (r : SeedRow) (a : Analysis) : Bool :=
  r.cuscutaNoteD && a.cuscuta == 1 && a.cuscutaSecondFree

/-- Annex II(I)(4)(A), column 7, with note (d): no Cuscuta seed, or one tolerated seed. -/
def cuscutaOk (r : SeedRow) (a : Analysis) : Bool := a.cuscuta == 0 || cuscutaTolerated r a

/-- Annex II(I)(4)(B)(a): the column 5 total includes the seeds of columns 6 to 11 (a tolerated
    Cuscuta seed is not an impurity). -/
def totalOther (r : SeedRow) (a : Analysis) : Nat :=
  max a.otherCount (a.avena + (if cuscutaTolerated r a then 0 else a.cuscuta) + a.raphanus +
    a.rumex + a.alopecurus + a.loliumRemotum)

/-- Annex II(I)(4)(A), column 12, with note (e): free from Orobanche, one seed in 100 g being
    tolerated where a second sample of 200 g is free. -/
def orobancheOk (r : SeedRow) (a : Analysis) : Bool :=
  !r.orobancheNoteE || a.orobanche == 0 || (a.orobanche == 1 && a.orobancheSecondFree)

/-- Annex II(I)(4)(A), columns 2 to 12 (germination waived where Art. 5 applies). -/
def tableOk (r : SeedRow) (a : Analysis) (germDerogation : Bool) : Bool :=
  (germDerogation || r.germination ≤ a.germination) && r.purity ≤ a.purity &&
    FodderSeed.withinCell a.otherWeight r.otherWeight &&
    FodderSeed.withinCell (totalOther r a) r.otherCount && a.avena == 0 && cuscutaOk r a &&
    FodderSeed.withinCell a.raphanus r.raphanus && FodderSeed.withinCell a.rumex r.rumex &&
    FodderSeed.withinCell a.alopecurus r.alopecurus &&
    FodderSeed.withinCell a.loliumRemotum r.loliumRemotum && orobancheOk r a

/-- Annex II(I)(1) and (2)(b): varietal purity at least the minimum, where one is set. -/
def varietalPurityOk (c : Crop) (line : Line) (k : Category) (vp : Nat) : Bool :=
  match minVarietalPurity c.species c.hybrid c.fodderOnly c.winter line k with
  | none => true
  | some m => m ≤ vp

/-- Annex II(I) and (II): the lot of category `k` meets Annex II; `germDerogation` is an
    Art. 5 derogation (see `germinationDerogationOk`). -/
def meetsAnnexII (c : Crop) (k : Category) (line : Line) (a : Analysis)
    (germDerogation : Bool) : Bool :=
  tableOk (seedRow c.species c.linseed (k == .basic || k == .preBasic)) a germDerogation &&
    varietalPurityOk c line k a.varietalPurity && rnqpOk c.species c.linseed a.health

/-- Annex II(I)(4)(A): every row has germination and purity of at most 100 %. -/
theorem row_bounds (s : Species) (l b : Bool) :
    (seedRow s l b).germination ≤ 10000 ∧ (seedRow s l b).purity ≤ 10000 := by
  cases s <;> cases l <;> cases b <;> decide

/-- Annex II(I)(4)(A): flax needs a higher germination (92 %) than linseed (85 %). -/
theorem flax_germination_higher (b : Bool) :
    (seedRow .linumUsitatissimum true b).germination <
      (seedRow .linumUsitatissimum false b).germination := by
  cases b <;> decide

/-- Annex II(I)(4)(A), column 9: the Rumex limit for basic seed is never looser than for
    certified seed. -/
theorem basic_rumex_stricter (s : Species) (l : Bool) (x : Nat)
    (h : FodderSeed.withinCell x (seedRow s l true).rumex = true) :
    FodderSeed.withinCell x (seedRow s l false).rumex = true := by
  cases s <;> cases l <;> simp_all [seedRow, FodderSeed.withinCell] <;> omega

/-- Annex II(I)(4)(A): the only row where the basic and certified seed rows differ is
    column 9 (Brassica spp., Sinapis alba). -/
theorem rows_differ_only_rumex (s : Species) (l : Bool) :
    { seedRow s l true with rumex := none } = { seedRow s l false with rumex := none } := by
  cases s <;> cases l <;> rfl

/-- Annex II(I)(4)(A): analytical purity is monotone. -/
theorem tableOk_purity_mono (r : SeedRow) (a : Analysis) (g : Bool) (p : Nat)
    (hp : a.purity ≤ p) (h : tableOk r a g = true) : tableOk r { a with purity := p } g = true := by
  simp only [tableOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
  exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, Nat.le_trans h2 hp⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩

/-- Art. 5: under a germination derogation the germination figure is not checked. -/
theorem derogation_waives_germination (r : SeedRow) (a : Analysis) (g : Nat) :
    tableOk r { a with germination := g } true = tableOk r a true := by
  simp [tableOk, cuscutaOk, cuscutaTolerated, totalOther, orobancheOk]

/-- Annex II(I)(1): basic seed needs at least the varietal purity of certified seed (varieties
    other than hybrids). -/
theorem basic_varietal_ge (s : Species) (f w : Bool) (k : Category) :
    k.isCertified = true →
      (minVarietalPurity s false f w .variety k).getD 0 ≤
        (minVarietalPurity s false f w .variety .basic).getD 0 := by
  cases s <;> cases f <;> cases w <;> cases k <;> decide

/-- Annex II(I)(2)(b): certified seed of hybrid winter rape needs 90 %, of spring rape 85 %. -/
theorem hybrid_rape_certified :
    minVarietalPurity .brassicaNapus true false true .variety .certified = some 9000 ∧
    minVarietalPurity .brassicaNapus true false false .variety .certified = some 8500 := by
  decide

/-- Annex II(II): Section 1 (varietal purity) does not apply to commercial seed. -/
theorem commercial_no_varietal (s : Species) (h f w : Bool) (l : Line) :
    minVarietalPurity s h f w l .commercial = none := by
  simp [minVarietalPurity]

/-- Annex II(I)(5): flax tolerates 1 % Boeremia, linseed 5 %. -/
theorem boeremia_flax_stricter :
    rnqpOk .linumUsitatissimum true { boeremia := 300 } = true ∧
    rnqpOk .linumUsitatissimum false { boeremia := 300 } = false := by
  decide

/-! ## Art. 5: germination derogations -/

/-- Art. 5(a), (b): the derogation used. -/
inductive GermDerogation where
  /-- Art. 5(a): basic seed with a germination guaranteed by the supplier. -/
  | basicGuaranteed
  /-- Art. 5(b): provisional analytical report, marketing as far as the first buyer. -/
  | provisional
  deriving DecidableEq, Repr

/-- Art. 5: facts on a germination derogation. -/
structure DerogationFacts where
  /-- Art. 5(a), (b): the kind of derogation. -/
  kind : GermDerogation
  /-- Art. 5: the Member State authorises it. -/
  authorised : Bool
  /-- Art. 5(a), (b): the supplier guarantees the stated germination. -/
  supplierGuarantee : Bool
  /-- Art. 5(a), (b): special label with the supplier's name and address and the lot number. -/
  specialLabel : Bool
  /-- Art. 5(b): a provisional analytical report was presented. -/
  provisionalReport : Bool
  /-- Art. 5(b): name and address of the first recipient given. -/
  firstRecipientNamed : Bool
  /-- Art. 5(b): the marketing goes no further than the first buyer by way of trade. -/
  uptoFirstBuyer : Bool
  /-- Art. 5, second paragraph: seed imported from third countries. -/
  imported : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the derogation is available for category `k`. -/
def germinationDerogationOk (k : Category) (f : DerogationFacts) : Bool :=
  f.authorised && !f.imported && f.supplierGuarantee && f.specialLabel &&
    match f.kind with
    | .basicGuaranteed => k == .basic
    | .provisional => k != .preBasic && f.provisionalReport && f.firstRecipientNamed &&
        f.uptoFirstBuyer

/-- Art. 5(a): only basic seed. -/
theorem art5a_basic_only (k : Category) (f : DerogationFacts) (hk : f.kind = .basicGuaranteed)
    (h : germinationDerogationOk k f = true) : k = .basic := by
  simp [germinationDerogationOk, hk] at h
  exact h.2

/-- Art. 5, second paragraph: not for seed imported from third countries. -/
theorem derogation_not_imported (k : Category) (f : DerogationFacts) (h : f.imported = true) :
    germinationDerogationOk k f = false := by
  simp [germinationDerogationOk, h]

/-! ## Annex I: conditions to be satisfied by the crop -/

/-- Annex I(2): cotton distances in metres. -/
def cottonDistance (t : CottonType) (cms basic : Bool) : Nat :=
  if basic then
    match t with
    | .hirsutum => 100
    | .barbadense => 200
    | .interspecific => 200
  else if cms then 800
  else
    match t with
    | .hirsutum => 30
    | .barbadense => 150
    | .interspecific => 150

/-- Annex I(2): minimum distance from neighbouring pollen sources in metres (`none`: no figure);
    `basic` is the production of basic seed (and pre-basic seed). -/
def isolation (s : Species) (hybrid monoecious : Bool) (t : CottonType) (cms basic : Bool) :
    Option Nat :=
  match s with
  | .brassicaJuncea | .brassicaNigra | .brassicaRapa | .carthamusTinctorius | .carumCarvi
  | .sinapisAlba => some (if basic then 400 else 200)
  | .cannabisSativa =>
      if monoecious then some (if basic then 5000 else 1000) else some (if basic then 400 else 200)
  | .brassicaNapus =>
      some (if basic then (if hybrid then 500 else 200) else (if hybrid then 300 else 100))
  | .helianthusAnnuus => some (if basic then (if hybrid then 1500 else 750) else 500)
  | .gossypium => some (cottonDistance t cms basic)
  | _ => none

/-- Annex I(2): the distance `x` reaches the minimum `o`, if any. -/
def atLeast (x : Nat) : Option Nat → Bool
  | none => true
  | some m => m ≤ x

/-- Helper for Annex I(2): a longer distance also suffices. -/
theorem atLeast_mono {x y : Nat} {o : Option Nat} (h : atLeast x o = true) (hxy : x ≤ y) :
    atLeast y o = true := by
  cases o with
  | none => rfl
  | some m =>
    simp only [atLeast, decide_eq_true_eq] at *
    omega

/-- Annex I(2): the isolation condition, disregarded where there is sufficient protection from
    undesirable foreign pollination. -/
def isolationOk (c : Crop) (basic : Bool) (metres : Nat) (protection : Bool) : Bool :=
  protection || atLeast metres (isolation c.species c.hybrid c.monoecious c.cotton c.cms basic)

/-- Annex I(2), last sentence: with sufficient protection any distance suffices. -/
theorem protection_disregards (c : Crop) (b : Bool) (m : Nat) : isolationOk c b m true = true := by
  simp [isolationOk]

/-- Annex I(2): a larger distance never breaks the isolation condition. -/
theorem isolationOk_mono (c : Crop) (b p : Bool) {m m' : Nat} (hm : m ≤ m')
    (h : isolationOk c b m p = true) : isolationOk c b m' p = true := by
  cases p with
  | true => rfl
  | false =>
    simp only [isolationOk, Bool.false_or] at h ⊢
    exact atLeast_mono h hm

/-- Annex I(2): except for cotton, basic seed needs at least the distance of certified seed. -/
theorem basic_distance_ge (s : Species) (h m : Bool) (t : CottonType) (cms : Bool) :
    s ≠ .gossypium →
      (isolation s h m t cms false).getD 0 ≤ (isolation s h m t cms true).getD 0 := by
  cases s <;> cases h <;> cases m <;> cases t <;> cases cms <;> decide

/-- Annex I(2): counterexample for cotton: certified CMS hybrids of Gossypium hirsutum need
    800 m, basic seed of Gossypium hirsutum 100 m. -/
theorem cotton_cms_exceeds_basic :
    isolation .gossypium true false .hirsutum true false = some 800 ∧
    isolation .gossypium true false .hirsutum true true = some 100 := by
  decide

/-- Annex I(2): no distance exceeds 5 000 m (basic seed of monoecious hemp). -/
theorem isolation_le (s : Species) (h m : Bool) (t : CottonType) (cms b : Bool) :
    (isolation s h m t cms b).getD 0 ≤ 5000 := by
  cases s <;> cases h <;> cases m <;> cases t <;> cases cms <;> cases b <;> decide

/-- Annex I(3)(A): species subject to the off-type count per area. -/
def offTypeRuleApplies (c : Crop) : Bool :=
  match c.species with
  | .brassicaJuncea | .brassicaNigra | .cannabisSativa | .carthamusTinctorius | .carumCarvi =>
      true
  | .gossypium => !c.hybrid
  | _ => false

/-- Annex I(3)(A): at most one off-type per 30 m2 (basic seed) or 10 m2 (certified seed). -/
def offTypesOk (basic : Bool) (offTypes areaM2 : Nat) : Bool :=
  offTypes * (if basic then 30 else 10) ≤ areaM2

/-- Annex I(3)(A): a crop good enough for basic seed is good enough for certified seed. -/
theorem offTypes_basic_certified (n a : Nat) (h : offTypesOk true n a = true) :
    offTypesOk false n a = true := by
  simp [offTypesOk] at *
  omega

/-- Annex I(3)(B)(a): sunflower hybrids, maximum off-types per line, basis points. -/
def sunflowerOffTypeMax (basic : Bool) : Line → Option Nat
  | .inbredLine => if basic then some 20 else none
  | .male => some (if basic then 20 else 50)
  | .female => some (if basic then 50 else 100)
  | .variety => none

/-- Annex I(3)(C)(a): rape hybrids, maximum off-types per line, basis points. -/
def rapeOffTypeMax (basic : Bool) : Line → Option Nat
  | .inbredLine => if basic then some 10 else none
  | .male => some (if basic then 10 else 30)
  | .female => some (if basic then 20 else 100)
  | .variety => none

/-- Annex I(1), (3) to (5): facts found on the crop. -/
structure FieldFacts where
  /-- Annex I(1): previous cropping compatible and the field free from volunteers. -/
  previousCropOk : Bool := true
  /-- Annex I(1), second subparagraph: years since Brassicaceae were last grown. -/
  yearsSinceBrassicaceae : Nat := 0
  /-- Annex I(2): distance from neighbouring pollen sources, metres. -/
  distance : Nat := 0
  /-- Annex I(2): sufficient protection from undesirable foreign pollination. -/
  protection : Bool := false
  /-- Annex I(3): sufficient varietal identity and purity. -/
  varietalIdentity : Bool := true
  /-- Annex I(3)(A): plants obviously not true to the variety. -/
  offTypes : Nat := 0
  /-- Annex I(3)(A): area inspected, m2. -/
  areaM2 : Nat := 0
  /-- Annex I(3)(B), (C): the line inspected. -/
  line : Line := .variety
  /-- Annex I(3)(B)(a), (C)(a): plants not true to the line, basis points. -/
  lineOffTypes : Nat := 0
  /-- Annex I(3)(B)(b)(aa): sufficient pollen shed by the male component. -/
  sufficientPollen : Bool := true
  /-- Annex I(3)(B)(b)(bb): female plants which have shed or are shedding pollen, basis
      points. -/
  femaleShedders : Nat := 0
  /-- Annex I(3)(B)(b)(cc): off-type female plants shedding pollen, basis points. -/
  offTypeShedders : Nat := 0
  /-- Annex I(3)(C)(b), (D): male sterility, basis points. -/
  maleSterility : Nat := 10000
  /-- Annex I(3)(D): varietal purity of the parental lines, basis points. -/
  parentalPurity : Nat := 10000
  /-- Annex I(4): plants affected with Plasmopara halstedii, basis points. -/
  plasmopara : Nat := 0
  /-- Annex I(4): practically free from pests reducing usefulness and quality. -/
  practicallyPestFree : Bool := true
  /-- Annex I(5)(B): number of field inspections. -/
  inspections : Nat := 0
  /-- Annex I(5): the inspections were official (else under official supervision). -/
  official : Bool := true
  deriving DecidableEq, Repr

/-- Annex I(3)(B) to (D): conditions for hybrid crops of sunflower, rape and cotton. -/
def hybridLineOk (c : Crop) (basic : Bool) (f : FieldFacts) : Bool :=
  if c.hybrid then
    match c.species with
    | .helianthusAnnuus =>
        atLeast (sunflowerOffTypeMax basic f.line |>.getD 10000) (some f.lineOffTypes) &&
          f.sufficientPollen && f.femaleShedders ≤ 50 && (!basic || f.offTypeShedders ≤ 50)
    | .brassicaNapus =>
        atLeast (rapeOffTypeMax basic f.line |>.getD 10000) (some f.lineOffTypes) &&
          (if basic then 9900 else 9800) ≤ f.maleSterility
    | .gossypium =>
        (if basic then 9980 else 9950) ≤ f.parentalPurity &&
          (if basic then 9990 else 9970) ≤ f.maleSterility
    | _ => true
  else true

/-- Annex I(5)(B): minimum number of field inspections. -/
def minInspections (c : Crop) : Nat :=
  if c.hybrid then
    match c.species with
    | .helianthusAnnuus => 2
    | .brassicaNapus | .gossypium => 3
    | _ => 1
  else 1

/-- Annex I: the crop satisfies the conditions for producing basic (`basic = true`) or certified
    seed; basic seed crops are inspected officially (Annex I(5)). -/
def cropOk (c : Crop) (basic : Bool) (f : FieldFacts) : Bool :=
  f.previousCropOk &&
    (!(c.species == .brassicaNapus && c.hybrid) || 5 ≤ f.yearsSinceBrassicaceae) &&
    isolationOk c basic f.distance f.protection && f.varietalIdentity &&
    (!offTypeRuleApplies c || offTypesOk basic f.offTypes f.areaM2) &&
    hybridLineOk c basic f && (c.species != .helianthusAnnuus || f.plasmopara == 0) &&
    f.practicallyPestFree && minInspections c ≤ f.inspections && (!basic || f.official)

/-- Annex I(5)(B): every crop needs at least one inspection and at most three are required. -/
theorem minInspections_bounds (c : Crop) : 1 ≤ minInspections c ∧ minInspections c ≤ 3 := by
  unfold minInspections
  split <;> (try split) <;> decide

/-- Annex I(1): a hybrid rape crop four years after Brassicaceae fails. -/
theorem rape_rotation (f : FieldFacts) (h : f.yearsSinceBrassicaceae < 5) :
    cropOk { species := .brassicaNapus, hybrid := true } true f = false := by
  have h5 : decide (5 ≤ f.yearsSinceBrassicaceae) = false := by simp; omega
  simp [cropOk, h5]

/-! ## Lots and samples (Art. 9(2), Annex III) -/

/-- Annex III: maximum lot weight (kg), minimum sample weight (g) and the weight of the sample
    for determinations by number (g). -/
structure LotRow where
  /-- Column 2, in kilograms. -/
  maxLotKg : Nat
  /-- Column 3, in grams. -/
  minSampleG : Nat
  /-- Column 4, in grams. -/
  countSampleG : Nat
  deriving DecidableEq, Repr

/-- Annex III: the table. -/
def lotRow : Species → LotRow
  | .arachisHypogaea => ⟨30000, 1000, 1000⟩
  | .brassicaJuncea => ⟨10000, 100, 40⟩
  | .brassicaNapus => ⟨10000, 200, 100⟩
  | .brassicaNigra => ⟨10000, 100, 40⟩
  | .brassicaRapa => ⟨10000, 200, 70⟩
  | .cannabisSativa => ⟨10000, 600, 600⟩
  | .carthamusTinctorius => ⟨25000, 900, 900⟩
  | .carumCarvi => ⟨10000, 200, 80⟩
  | .glycineMax => ⟨30000, 1000, 1000⟩
  | .gossypium => ⟨25000, 1000, 1000⟩
  | .helianthusAnnuus => ⟨25000, 1000, 1000⟩
  | .linumUsitatissimum => ⟨10000, 300, 150⟩
  | .papaverSomniferum => ⟨10000, 50, 10⟩
  | .sinapisAlba => ⟨10000, 400, 200⟩

/-- Art. 9(2) and Annex III, last sentence: the lot does not exceed the maximum weight by more
    than 5 %. -/
def lotWeightOk (s : Species) (kg : Nat) : Bool := kg * 100 ≤ (lotRow s).maxLotKg * 105

/-- Art. 9(2) and Annex III: the sample drawn reaches the minimum weight. -/
def sampleOk (s : Species) (grams : Nat) : Bool := (lotRow s).minSampleG ≤ grams

/-- Annex III: the count sample never exceeds the minimum sample. -/
theorem countSample_le (s : Species) : (lotRow s).countSampleG ≤ (lotRow s).minSampleG := by
  cases s <;> decide

/-- Annex III: no lot exceeds 31 500 kg (30 tonnes plus 5 %). -/
theorem lot_le (s : Species) (kg : Nat) (h : lotWeightOk s kg = true) : kg ≤ 31500 := by
  have hm : (lotRow s).maxLotKg ≤ 30000 := by cases s <;> decide
  simp only [lotWeightOk, decide_eq_true_eq] at h
  omega

/-- Annex III: a lighter lot also complies. -/
theorem lotWeightOk_anti (s : Species) {a b : Nat} (hab : a ≤ b) (h : lotWeightOk s b = true) :
    lotWeightOk s a = true := by
  simp only [lotWeightOk, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right (k := 100) hab) h

/-! ## Packaging, sealing and labelling (Arts. 10 to 12, 14, 15, 18, Annexes IV and V) -/

/-- Art. 10(1), (2): marketing in homogeneous consignments and sealed, marked packages, unless a
    small-quantity derogation for final consumers applies. -/
def packagingOk (homogeneous sealedAndMarked smallQuantityDerogation : Bool) : Bool :=
  smallQuantityDerogation || (homogeneous && sealedAndMarked)

/-- Art. 11(1): the sealing system comprises at least the official label or an official seal,
    except where a non-reusable system is used; Art. 11(3): small packages may be excepted. -/
def sealingOk (officialLabel officialSeal nonReusable smallPackageException : Bool) : Bool :=
  smallPackageException || nonReusable || officialLabel || officialSeal

/-- Art. 11(2): resealing only officially or under official supervision. -/
def resealingOk (officially underSupervision : Bool) : Bool := officially || underSupervision

/-- Arts. 12(1)(a), 18, 19a and Annex V(B): label colours, extending those of Directive
    66/401/EEC with the varietal association label. -/
inductive LabelColour where
  /-- A plain colour of `FodderSeed.Colour` (with white and a diagonal violet line). -/
  | plain (c : FodderSeed.Colour)
  /-- Art. 12(1)(a), third sentence: blue with a diagonal green line. -/
  | blueDiagonalGreen
  deriving DecidableEq, Repr

/-- Arts. 12(1)(a), 18, 19 and 19a: the kind of seed the label is for. -/
inductive LabelKind where
  /-- A category of Art. 2 or pre-basic seed. -/
  | category (k : Category)
  /-- Art. 19a and Art. 12(1)(a): certified seed of a varietal association. -/
  | varietalAssociation
  /-- Art. 19(2) and Annex V: seed not finally certified, harvested in another Member State. -/
  | notFinallyCertified
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), Art. 18(c) and Annex V(B): the colour of the official label. -/
def labelColour : LabelKind → LabelColour
  | .category .preBasic => .plain .whiteVioletLine
  | .category .basic => .plain .white
  | .category .certified | .category .certified1 => .plain .blue
  | .category .certified2 | .category .certified3 => .plain .red
  | .category .commercial => .plain .brown
  | .varietalAssociation => .blueDiagonalGreen
  | .notFinallyCertified => .plain .grey

/-- Art. 12(1)(b): the official document has the colour of the label. -/
def documentColour (k : LabelKind) : LabelColour := labelColour k

/-- Art. 21(2): under a supply difficulties decision the label is that of the category, or the
    commercial seed label for a variety in no catalogue. -/
def art21LabelColour (listed : Bool) (k : Category) : LabelColour :=
  if listed then labelColour (.category k) else labelColour (.category .commercial)

/-- Art. 12(1)(a): the blue label is for certified seed and its first generation. -/
theorem blue_iff (k : Category) :
    labelColour (.category k) = .plain .blue ↔ (k = .certified ∨ k = .certified1) := by
  cases k <;> decide

/-- Art. 12(1)(a): the green line marks only varietal associations. -/
theorem green_line_only_association (k : LabelKind) (h : labelColour k = .blueDiagonalGreen) :
    k = .varietalAssociation := by
  cases k with
  | category c => cases c <;> simp [labelColour] at h
  | varietalAssociation => rfl
  | notFinallyCertified => simp [labelColour] at h

/-- Art. 21(2): seed of a variety in no catalogue takes the brown label. -/
theorem art21_unlisted_brown (k : Category) : art21LabelColour false k = .plain .brown := rfl

/-- Art. 12(1)(b): the document is not needed if the information is printed indelibly on the
    package, or an adhesive or non-tear label is used. -/
def documentRequired (printedIndelibly adhesive nonTear : Bool) : Bool :=
  !(printedIndelibly || adhesive || nonTear)

/-- Annex IV(A), Art. 18(c): items on the official label. -/
inductive Item where
  /-- (a)(1), (b)(1): "EC rules and standards". -/
  | ecRules
  /-- (a)(2), (b)(3), Art. 18(c): certification authority and Member State. -/
  | authority
  /-- (a)(2a), (b)(3a): officially assigned serial number. -/
  | serialNumber
  /-- (a)(3), (b)(4), Art. 18(c): month and year of sealing (or of the last official
      sampling). -/
  | sealingDate
  /-- (a)(4), (b)(5), Art. 18(c): reference number of the lot. -/
  | lotReference
  /-- (a)(5), (b)(6), Art. 18(c): species. -/
  | species
  /-- (a)(6), Art. 18(c): variety (for a varietal association, its name, (aa)). -/
  | variety
  /-- (a)(7): category. -/
  | category
  /-- (a)(8): country of production. -/
  | countryOfProduction
  /-- (a)(9), (b)(8): declared net or gross weight. -/
  | weight
  /-- (a)(10), (b)(9): nature of solid additives and the pure seed ratio. -/
  | additive
  /-- (a)(11): name of the component or variety, with "component" or "hybrid". -/
  | componentName
  /-- (aa): "varietal association" and the percentages by weight of the components. -/
  | associationComposition
  /-- (b)(2): "Commercial seed (not certified as to variety)". -/
  | commercialNotCertified
  /-- (b)(7): region of production. -/
  | regionOfProduction
  /-- Art. 18(c): the description "pre-basic seed". -/
  | preBasicDescription
  /-- Art. 18(c): number of generations preceding certified seed. -/
  | generationsBeforeCertified
  deriving DecidableEq, Repr

/-- Annex IV(A)(a), (aa), (b) and Art. 18(c): items required on the official label. -/
def requiredItems (k : Category) (hybridOrInbred additive association : Bool) : List Item :=
  let extra := if additive then [Item.additive] else []
  match k with
  | .preBasic => [.authority, .lotReference, .sealingDate, .species, .variety,
      .preBasicDescription, .generationsBeforeCertified]
  | .commercial => [.ecRules, .commercialNotCertified, .authority, .serialNumber, .sealingDate,
      .lotReference, .species, .regionOfProduction, .weight] ++ extra
  | _ => [.ecRules, .authority, .serialNumber, .sealingDate, .lotReference, .species, .variety,
      .category, .countryOfProduction, .weight] ++ extra ++
      (if hybridOrInbred then [Item.componentName] else []) ++
      (if association then [Item.associationComposition] else [])

/-- Annex IV(A)(b): the commercial seed label names no variety. -/
theorem commercial_no_variety (h a s : Bool) : Item.variety ∉ requiredItems .commercial h a s := by
  cases h <;> cases a <;> cases s <;> decide

/-- Annex IV(A)(a)(2a), (b)(3a): basic, certified and commercial seed labels carry the serial
    number (Art. 18(c) does not require it on pre-basic labels). -/
theorem serial_number_required (k : Category) (h a s : Bool) (hk : k ≠ .preBasic) :
    Item.serialNumber ∈ requiredItems k h a s := by
  cases k <;> cases a <;> cases h <;> cases s <;> simp_all [requiredItems]

/-- Art. 12(1)(b): items the official document gives at least (Annex IV(A)(a)(4) to (6), or
    (b)(2), (5) and (6) for commercial seed). -/
def documentItems (commercial : Bool) : List Item :=
  if commercial then [.commercialNotCertified, .lotReference, .species]
  else [.lotReference, .species, .variety]

/-- Annex IV(B): the label measures at least 110 mm x 67 mm (same as Directive 66/401/EEC). -/
def labelDimensionsOk (widthMm heightMm : Nat) : Bool :=
  FodderSeed.labelDimensionsOk widthMm heightMm

/-- Arts. 5(a), 11(2), 12(3), 14, 15 and 21(2): statements required on the label. -/
inductive Statement where
  /-- Art. 12(1)(a): basic seed under Art. 5(a) does not meet the Annex II germination. -/
  | germinationNotMet
  /-- Art. 11(2): resealing, the latest date and the authority. -/
  | resealed
  /-- Art. 14: the variety has been genetically modified. -/
  | geneticallyModified
  /-- Art. 15: chemical treatment (official or supplier's label, or on or in the package). -/
  | chemicallyTreated
  /-- Art. 21(2): a category satisfying less stringent requirements. -/
  | lessStringent
  /-- Art. 12(3): a national rule for seed not for agricultural production. -/
  | notForAgriculture
  deriving DecidableEq, Repr

/-- Arts. 5(a), 11(2), 12(3), 14, 15 and 21(2): facts that call for statements. -/
structure LabelFacts where
  /-- Art. 5(a) basic seed below the Annex II germination. -/
  art5aBelowGermination : Bool := false
  /-- Art. 11(2): the package was resealed. -/
  resealed : Bool := false
  /-- Art. 14: the variety has been genetically modified. -/
  gm : Bool := false
  /-- Art. 15: the seed was chemically treated. -/
  treated : Bool := false
  /-- Art. 21(2): marketed under a supply difficulties decision. -/
  art21 : Bool := false
  /-- Art. 12(3): the Member State requires the statement for seed shown to be for purposes
      other than agricultural production. -/
  nonAgriculturalRule : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 5(a), 11(2), 12(3), 14, 15 and 21(2): the statements required. -/
def requiredStatements (f : LabelFacts) : List Statement :=
  (if f.art5aBelowGermination then [Statement.germinationNotMet] else []) ++
  (if f.resealed then [Statement.resealed] else []) ++
  (if f.gm then [Statement.geneticallyModified] else []) ++
  (if f.treated then [Statement.chemicallyTreated] else []) ++
  (if f.art21 then [Statement.lessStringent] else []) ++
  (if f.nonAgriculturalRule then [Statement.notForAgriculture] else [])

/-- Art. 14: a GM variety is always indicated. -/
theorem gm_indicated (f : LabelFacts) (h : f.gm = true) :
    Statement.geneticallyModified ∈ requiredStatements f := by
  simp [requiredStatements, h]

/-- Art. 15: a chemical treatment is always noted. -/
theorem treatment_noted (f : LabelFacts) (h : f.treated = true) :
    Statement.chemicallyTreated ∈ requiredStatements f := by
  simp [requiredStatements, h]

/-! ## Pre-basic seed (Art. 18) and seed from elsewhere (Arts. 19, 19a, 20, 22) -/

/-- Art. 18(a) to (c): conditions for marketing pre-basic seed under Art. 4, first indent. -/
def preBasicOk (inspectedAsBasic packed labelled : Bool) : Bool :=
  inspectedAsBasic && packed && labelled

/-- Art. 19(1), (3): where the parent seed was officially certified. -/
inductive CertifiedIn where
  /-- In one or more Member States. -/
  | memberState
  /-- In a third country granted equivalence under Art. 20(1)(b). -/
  | equivalentThirdCountry
  /-- Elsewhere. -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 19(1), (3): where the seed was harvested. -/
inductive HarvestedIn where
  /-- In the Member State of certification (Art. 19 not needed). -/
  | sameMemberState
  /-- In another Member State (Art. 19(1)). -/
  | otherMemberState
  /-- In a third country (Art. 19(3)). -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 19(1), (3): a request to certify seed harvested elsewhere. -/
structure Art19Case where
  /-- Art. 19(1), first indent, (3)(a)(i): basic seed or certified seed of the first
      generation (or, for the second subparagraph, pre-basic seed). -/
  parent : Parent
  /-- Art. 19(1), (3)(a)(i): where the parent was certified. -/
  parentCertifiedIn : CertifiedIn
  /-- Art. 19(1), (3)(a)(ii): produced by crossing Member State basic seed with basic seed of an
      equivalent third country. -/
  crossWithThirdCountry : Bool
  /-- Art. 19(1), (3): where the seed was harvested. -/
  harvestedIn : HarvestedIn
  /-- Art. 19(1): field inspection under Annex I; Art. 19(3)(b): under the Art. 20(1)(a)
      equivalence decision. -/
  fieldInspectionOk : Bool
  /-- Art. 19(1), (3)(c): official examination shows Annex II is met. -/
  annexIIOk : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1), (3)(a): the parent seed is eligible. -/
def Art19Case.parentEligible (c : Art19Case) : Bool :=
  c.crossWithThirdCountry ||
    ((c.parent == .basic || c.parent == .certified1) && c.parentCertifiedIn != .elsewhere)

/-- Art. 19(1), (3): the seed shall, on request, be officially certified as certified seed. -/
def art19Certifiable (c : Art19Case) : Bool :=
  c.harvestedIn != .sameMemberState && c.parentEligible && c.fieldInspectionOk && c.annexIIOk

/-- Art. 19(1), second subparagraph: seed produced directly from officially certified
    pre-basic seed may be certified as basic seed if the Member State so authorises. -/
def art19BasicAuthorised (c : Art19Case) (authorised : Bool) : Bool :=
  authorised && c.harvestedIn == .otherMemberState && c.parent == .preBasic &&
    c.parentCertifiedIn != .elsewhere && c.fieldInspectionOk && c.annexIIOk

/-- Art. 19(1), (3): seed from second generation parents is not certified under Art. 19. -/
theorem art19_not_second (c : Art19Case) (hp : c.parent = .certified2)
    (hx : c.crossWithThirdCountry = false) : art19Certifiable c = false := by
  simp [art19Certifiable, Art19Case.parentEligible, hp, hx]

/-- Art. 19a(2): a varietal association. -/
structure VarietalAssociation where
  /-- (a): certified seed of a pollinator-dependant hybrid admitted under Directive 2002/53. -/
  hybridAdmitted : Bool
  /-- (a): certified seed of one or more pollinators similarly admitted. -/
  pollinatorsAdmitted : Bool
  /-- (a): combination in jointly determined proportions notified to the certification
      authority. -/
  notified : Bool
  /-- Art. 19a(3): colour code of the seed dressing of the female component. -/
  femaleDressing : Nat
  /-- Art. 19a(3): colour code of the seed dressing of the male component. -/
  maleDressing : Nat
  deriving DecidableEq, Repr

/-- Art. 19a(1) to (3): the varietal association may be marketed. -/
def associationOk (a : VarietalAssociation) : Bool :=
  a.hybridAdmitted && a.pollinatorsAdmitted && a.notified && a.femaleDressing != a.maleDressing

/-- Art. 19a(3): components dressed in the same colour are not a valid association. -/
theorem same_dressing_fails (a : VarietalAssociation) (h : a.femaleDressing = a.maleDressing) :
    associationOk a = false := by
  simp [associationOk, h]

/-- Art. 22(2): particulars to be supplied when more than two kilograms of seed imported from
    third countries are marketed (reused from Directive 66/401/EEC, Art. 19(2), same list). -/
def importParticulars (grams : Nat) : List FodderSeed.Particular :=
  FodderSeed.importParticulars grams

/-- Art. 22(2): no particulars up to 2 kg; seven above. -/
theorem importParticulars_threshold (g : Nat) :
    (g ≤ 2000 → importParticulars g = []) ∧ (2000 < g → (importParticulars g).length = 7) :=
  FodderSeed.importParticulars_threshold g

/-! ## Other provisions (Arts. 6(3), 7, 8, 16, 17, 30, 31, 32) -/

/-- Art. 7: stricter national requirements may be imposed only on seed produced in the Member
    State's own territory. -/
def stricterRequirementsApply (producedInOwnTerritory : Bool) : Bool := producedInOwnTerritory

/-- Art. 8: genealogical components are confidential if the breeder so requests. -/
def componentsConfidential (breederRequest : Bool) : Bool := breederRequest

/-- Art. 16: a temporary experiment lasts at most seven years (same as Directive 66/401/EEC). -/
def experimentOk (years : Nat) : Bool := FodderSeed.experimentOk years

/-- Art. 17: no marketing restriction other than those of this or another Directive; it binds
    a Member State even when released under Art. 28. -/
def restrictionAllowed (laidDownInDirective : Bool) : Bool := laidDownInDirective

/-- Art. 6(3): authorisations granted before this date remain in force pending the Art. 6(2)
    rules. -/
def art6Cutoff : Date := ⟨1998, 12, 14⟩

/-- Art. 32: publication in the Official Journal (OJ L 193, 20.7.2002). -/
def published : Date := ⟨2002, 7, 20⟩

/-- Art. 32: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 32: the Directive entered into force on 9 August 2002. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2002, 8, 9⟩ := by decide

/-- Art. 30: the Commission evaluation of the Directive 98/96/EC simplifications was due by
    1 February 2004. -/
def evaluationDeadline : Date := ⟨2004, 2, 1⟩

/-- Art. 30: the evaluation deadline falls after entry into force. -/
theorem evaluation_after_entry : entryIntoForce < evaluationDeadline := by decide

/-- Art. 31(1): the repealed Directive. -/
def repealedDirective : String := "69/208/EEC"

/-- Art. 31(2): a reference to the repealed Directive 69/208/EEC is read as a reference to this
    Directive. -/
def readReference (act : String) : String :=
  if act == repealedDirective then "2002/57/EC" else act

end EuLaw.Agriculture.OilFibreSeed
