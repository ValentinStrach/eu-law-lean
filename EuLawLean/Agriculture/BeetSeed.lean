import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.VarietiesCatalogue
import EuLawLean.Agriculture.VegetableSeed

/-!
# Marketing of beet seed, Directive 2002/54/EC

Council Directive 2002/54/EC of 13 June 2002 on the marketing of beet seed (OJ L 193, 20.7.2002,
p. 12), ELI <http://data.europa.eu/eli/dir/2002/54/oj>, consolidated version
02002L0054-20220901,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0054-20220901>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Directive 2003/61/EC (Art. 2(1)(c)(iv),
(d)(iv), Art. 2(3), Art. 9(1)), M2 Directive 2004/117/EC (examination and sampling under official
supervision, Arts. 2(3), 2(4), 9(1a), 9(1b), third-country certification in Art. 22(3), Arts. 26
and 30a), M3 Implementing Directive (EU) 2016/317 (officially assigned serial number, Annex III(A)
item 2a and Annex IV), M4 Implementing Directive (EU) 2021/971 (biochemical or molecular
identity check, Annex I(A)(5a)). All four are dated before the consolidated version and are
included in it; CELLAR records no amending act after 1 September 2022.
Pending proposals were not checked against their text; none is modelled.

The definition of marketing (Art. 2(1)(a)) is worded as Art. 2(1)(a) of the Vegetable Seed
Directive 2002/55/EC, so `VegetableSeed.Supply` and `VegetableSeed.isMarketing` are reused, as are
its label colours, the 5 % check share and the label completeness test. "Official measures"
(Art. 2(1)(g)) are worded as Art. 2 of Directive 2002/53/EC (`VarietiesCatalogue.isOfficialMeasure`).
Percentages are in basis points (97 % = 9 700), weights in grams or kilograms, distances in
metres.

## Checked figures and rules
* Art. 1: production with a view to marketing and marketing of beet seed; not seed shown to be
  intended for export to third countries.
* Art. 2(1)(a): marketing; supply to official testing bodies, to processors or packers without
  title and to industrial raw material producers without title is not marketing.
* Art. 2(1)(b): beet is sugar and fodder beet of Beta vulgaris L.
* Art. 2(1)(c): basic seed: breeder maintenance, intended for certified seed, Annex I for basic
  seed subject to Art. 5, official examination, or for the Annex I(B) conditions also examination
  under official supervision. Art. 2(1)(d): certified seed: direct descent from basic seed,
  intended for the production of beet, Annex I for certified seed subject to Art. 5(b), official
  examination or examination under official supervision.
* Art. 2(1)(e) and (f): monogerm seed is genetically monogerm seed; precision seed gives single
  seedlings as required by Annex I(B)(3)(b)(bb) and (cc).
* Art. 2(1)(h): small EC packages of certified seed: monogerm or precision seed up to 100 000
  clusters or grains or 2.5 kg net; other seed up to 10 kg net (additives excluded).
* Art. 2(3)(A)(c), (B)(e) and Art. 9(1a)(e): at least 5 % official check inspection, check
  testing and check sampling. Art. 2(3)(A)(a): licensed inspectors; Art. 2(3)(B)(c) and
  Art. 9(1a)(c): company laboratories and employed samplers only for their own company's lots
  unless otherwise agreed.
* Art. 3(1): beet seed may be placed on the market only if officially certified as basic seed or
  certified seed. Art. 4: bred seed of generations prior to basic seed, and seed as grown marketed
  for processing with its identity ensured, may be placed on the market.
* Art. 5(a): basic seed not meeting the Annex I germination standard, with a supplier guarantee
  on a special label; Art. 5(b): certification before the germination examination is concluded,
  marketing only as far as the first buyer, on a provisional analytical report with the first
  recipient named. Not for seed imported from third countries, except multiplication under
  Art. 22.
* Art. 6(1): small quantities for scientific purposes or selection work; appropriate quantities
  for tests or trials of varieties with a pending catalogue application; GM material only with
  all appropriate measures. Art. 6(3): authorisations granted before 14 December 1998.
* Art. 7: stricter national requirements only for seed produced in the Member State's own
  territory. Art. 8: confidentiality of genealogical components at the breeder's request.
* Art. 9(1): sampling officially or under official supervision; sampling for Art. 25 controls
  officially. Art. 9(2) and Annex II: lots up to 20 tonnes (tolerance 5 %), samples at least
  500 grams.
* Art. 10: sufficiently homogeneous lots in sealed and marked packages; Art. 10(2): derogation for
  small quantities to the final consumer.
* Art. 11(1): official sealing or sealing under official supervision except for small EC
  packages; the sealing system comprises at least the official label or an official seal, unless
  it is non-reusable. Art. 11(2): resealing only officially or under official supervision, stated
  on the label. Art. 11(3): small EC packages tamper-evident, resealing under official
  supervision.
* Art. 12(a): official label, white for basic seed and blue for certified seed; Art. 5(a) seed:
  germination shortfall stated on the label. Art. 12(b): official document of the same colour
  with Annex III(A)(I) items 3, 5, 6, 11 and 12, not needed if printed indelibly or on an adhesive
  or non-tear label.
* Art. 13(1): small EC packages bear a supplier's label (white for basic, blue for certified)
  with an officially assigned serial number. Art. 14: on request, small EC packages sealed and
  marked under Arts. 11(1) and 12.
* Arts. 17 and 18: GM varieties indicated on every label or document; chemical treatment noted.
* Art. 19: temporary experiments last at most seven years.
* Art. 21: pre-basic seed: officially inspected as basic seed, packed under the Directive, official
  label with the listed particulars, white with a diagonal violet line.
* Art. 22(1): seed produced directly from basic seed certified in a Member State or an equivalent
  third country and harvested in another Member State is certified as certified seed on Annex I(A)
  field inspection and Annex I(B) examination; seed produced directly from pre-basic seed may be
  certified as basic seed. Art. 22(2) and Annex IV: grey label and document unless the authorities
  are the same or agree. Art. 22(3): seed harvested in a third country, on an Art. 23(1)(a)
  equivalence decision for the field inspection.
* Art. 24(1) and (2): temporary supply difficulties: seed of a less stringent category, or of a
  variety in no catalogue (brown label); the label states the less stringent requirements.
* Art. 25(2): particulars for marketing more than 2 kg of seed imported from third countries.
* Art. 30a: release on minimal economic importance, except from Art. 20.
* Art. 34: entry into force on the twentieth day following publication: 9 August 2002.
* Annex I(A)(4): certified seed at least one field inspection (official or under official
  supervision); basic seed at least two official inspections (stecklings and seed-producing
  plants). Annex I(A)(6): isolation 1 000 m for basic seed; for certified seed 1 000 m from other
  Beta sources, 600 m across ploidy or for unknown ploidy, 300 m for the same ploidy; none between
  crops using the same pollinator; disregarded with sufficient protection; ploidy unknown when the
  catalogues do not give it.
* Annex I(B)(3)(a): purity at least 97 %, moisture at most 15 %, other seeds at most 0.3 %;
  germination of sugar beet: monogerm 80 %, precision 75 %, multigerm of varieties with more than
  85 % diploids 73 %, other 68 %; fodder beet: monogerm, precision and multigerm with more than
  85 % diploids 73 %, other 68 %.
* Annex I(B)(3)(b): single seedlings at least 90 % (monogerm), 70 % (sugar beet precision), 58 %
  or 63 % (fodder beet precision, above or not above 85 % diploids); clusters with three or more
  seedlings at most 5 %; inert matter at most 1.0 % (basic) or 0.5 % (certified).
  Annex I(B)(3)(c): at most 0.5 % inert matter to enter rhizomania-free zones.
* Annex III(A)(I) and (II): official label items and minimum size 110 x 67 mm. Annex III(B):
  small EC package items.

## Assumptions
* Art. 2(1)(h)(i): the limit of 100 000 clusters or grains or 2.5 kg applies to whichever of
  number or weight is declared on the package; Art. 2(1)(h)(ii): other seed is measured by weight
  only.
* Annex I(A)(6): a source of fodder beet pollen near a sugar beet seed crop (and conversely) is a
  "pollen source of the genus Beta not included below" (1 000 m). The 300 m row between two seed
  production fields without male sterility is read together with the ploidy rows, the stricter
  distance applying, so it never lowers the distance.
* Art. 11(3): resealing of small EC packages "under official supervision" also covers official
  resealing.
* Art. 5: the supplier guarantee and the special label (and, for point (b), the provisional
  report, the named first recipient and the limit to the first buyer) are one Boolean input.
* Art. 3(1) does not itself require the variety to be in a catalogue; catalogue acceptance comes
  from Directive 2002/53/EC (Art. 22(1) is "without prejudice" to it, and Art. 24 relies on it), so
  it is not modelled here.

Not modelled: the committee procedure (Arts. 27, 28), Arts. 15 and 16 beyond the duty to check
identity, comparative trials (Art. 26), specific conditions (Art. 30), transposition and spent
provisions (Arts. 31 to 33, 35), Annexes V and VI, the pelleted-seed sampling rule of
Annex I(B)(3)(b)(dd), and the content of equivalence decisions (Art. 23).
-/

namespace EuLaw.Agriculture.BeetSeed

open EuLaw.Time

/-! ## Scope and marketing (Arts. 1 and 2(1)(a)) -/

/-- Art. 2(1)(a): a supply of seed to a third party. Worded as Art. 2(1)(a) of Directive
    2002/55/EC, so the same structure is reused; its export flag is Art. 1, second paragraph. -/
abbrev Supply := VegetableSeed.Supply

/-- Art. 2(1)(a): the supply is marketing. -/
def isMarketing (s : Supply) : Bool := VegetableSeed.isMarketing s

/-- Art. 1: the Directive applies to the supply (marketing, not for export). -/
def inScope (s : Supply) : Bool := VegetableSeed.marketingInScope s

/-- Art. 1, second paragraph: seed shown to be intended for export is outside the Directive. -/
theorem export_outOfScope (s : Supply) (h : s.exportToThirdCountry = true) : inScope s = false :=
  VegetableSeed.export_outOfScope s h

/-- Art. 2(1)(a), second subparagraph: supply to a processor without title is not marketing. -/
theorem processor_not_marketing (s : Supply) (h : s.toProcessorWithoutTitle = true) :
    isMarketing s = false := by
  simp [isMarketing, VegetableSeed.isMarketing, h]

/-! ## Definitions (Art. 2(1)(b) to (g)) -/

/-- Art. 2(1)(b): beet is sugar and fodder beet of the species Beta vulgaris L. -/
inductive BeetType where
  /-- Sugar beet. -/
  | sugar
  /-- Fodder beet. -/
  | fodder
  deriving DecidableEq, Repr

/-- Art. 2(1)(e) and (f) and Annex I(B)(3): the form of the seed. -/
inductive SeedForm where
  /-- Art. 2(1)(e): genetically monogerm seed. -/
  | monogerm
  /-- Art. 2(1)(f): precision seed, designed for precision drills, giving single seedlings. -/
  | precision
  /-- Multigerm seed (neither monogerm nor precision seed). -/
  | multigerm
  deriving DecidableEq, Repr

/-- Art. 2(1)(g): who takes a measure (same wording as Art. 2 of Directive 2002/53/EC). -/
abbrev Actor := VarietiesCatalogue.Actor

/-- Art. 2(1)(g): an "official measure"; legal persons acting under the responsibility of the
    State and sworn natural persons must derive no private gain. -/
def isOfficialMeasure (a : Actor) (privateGain : Bool) : Bool :=
  VarietiesCatalogue.isOfficialMeasure a privateGain

/-- Art. 2(1)(c)(iv), (d)(iv), Art. 2(3) and Art. 9(1): how an examination or a sampling is
    carried out. -/
inductive Examination where
  /-- Official examination. -/
  | official
  /-- Examination under official supervision (Art. 2(3)). -/
  | underOfficialSupervision
  /-- Neither. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(1)(c), (d), Art. 4 and Art. 21: the categories of seed. -/
inductive Category where
  /-- Arts. 4 and 21: bred seed of generations prior to basic seed ("pre-basic seed"). -/
  | preBasic
  /-- Art. 2(1)(c): basic seed. -/
  | basic
  /-- Art. 2(1)(d): certified seed. -/
  | certified
  deriving DecidableEq, Repr

/-! ## Examination and sampling under official supervision (Arts. 2(3) and 9(1a)) -/

/-- Art. 2(3)(A)(c), (B)(e) and Art. 9(1a)(e): the official check share (inspection, testing,
    sampling) is at least 5 %, in basis points. -/
def officialCheckShareOk (shareBp : Nat) : Bool := VegetableSeed.officialCheckShareOk shareBp

/-- Art. 2(3)(A)(a): an inspector carrying out field inspection under official supervision. -/
structure Inspector where
  /-- Art. 2(3)(A)(a)(i): necessary technical qualifications. -/
  qualified : Bool
  /-- Art. 2(3)(A)(a)(ii): derives a private gain from the inspections. -/
  privateGain : Bool
  /-- Art. 2(3)(A)(a)(iii): officially licensed, sworn in or bound by a written statement. -/
  licensed : Bool
  /-- Art. 2(3)(A)(a)(iv): inspects under the rules applicable to official inspections. -/
  followsOfficialRules : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3)(A)(a): the inspector may carry out inspections under official supervision. -/
def Inspector.eligible (i : Inspector) : Bool :=
  i.qualified && !i.privateGain && i.licensed && i.followsOfficialRules

/-- Art. 2(3)(B)(c) and Art. 9(1a)(c): a laboratory or sampler of a seed company may act only on
    lots produced on behalf of that company, unless otherwise agreed between the company, the
    applicant and the certification authority. -/
def mayActOnLot (independent ownCompanyLot agreed : Bool) : Bool :=
  independent || ownCompanyLot || agreed

/-- Art. 9(1): the purpose of a sampling. -/
inductive SamplingPurpose where
  /-- Checking of varieties or examination of seed for certification. -/
  | certification
  /-- Controls under Art. 25. -/
  | art25Control
  deriving DecidableEq, Repr

/-- Art. 9(1): sampling officially or under official supervision; for Art. 25 controls only
    officially. -/
def samplingOk (p : SamplingPurpose) (e : Examination) : Bool :=
  match p with
  | .certification => e != .none
  | .art25Control => e == .official

/-- Art. 9(1): sampling acceptable for Art. 25 controls is acceptable for certification. -/
theorem samplingOk_control_imp_certification (e : Examination)
    (h : samplingOk .art25Control e = true) : samplingOk .certification e = true := by
  cases e <;> simp_all [samplingOk]

/-! ## Annex I(A): the crop -/

/-- Annex I(A)(6): ploidy of a seed crop's pollinator. -/
inductive Pollinator where
  /-- The intended pollinator or one of the intended pollinators is diploid. -/
  | includesDiploid
  /-- The intended pollinator is exclusively tetraploid. -/
  | exclusivelyTetraploid
  deriving DecidableEq, Repr

/-- Annex I(A)(6): ploidy of a beet pollen source. -/
inductive Ploidy where
  /-- Diploid. -/
  | diploid
  /-- Tetraploid. -/
  | tetraploid
  /-- Unknown, including where the catalogues do not give it (last subparagraph). -/
  | unknown
  deriving DecidableEq, Repr

/-- Annex I(A)(6), last subparagraph: ploidy is taken from the common or national catalogues;
    if they do not give it, it is unknown. -/
def ploidyFromCatalogue : Option Ploidy → Ploidy
  | some p => p
  | none => .unknown

/-- Annex I(A)(6): a neighbouring pollen source. -/
inductive SourceKind where
  /-- Any pollen source of the genus Beta not covered by the beet rows (e.g. chard, red beet). -/
  | otherBeta
  /-- A sugar beet or fodder beet pollen source of a given ploidy. -/
  | beet (t : BeetType) (p : Ploidy)
  deriving DecidableEq, Repr

/-- Annex I(A)(6): a pollen source near a seed crop. -/
structure Source where
  /-- What sheds the pollen. -/
  kind : SourceKind
  /-- A seed crop using the same pollinator (no isolation necessary). -/
  samePollinator : Bool
  deriving DecidableEq, Repr

/-- Annex I(A)(6)(2): minimum distance in metres for certified seed of beet type `t`. -/
def certifiedDistance (t : BeetType) (p : Pollinator) : SourceKind → Nat
  | .otherBeta => 1000
  | .beet t' q =>
    if t' = t then
      match p, q with
      | _, .unknown => 600
      | .includesDiploid, .tetraploid => 600
      | .exclusivelyTetraploid, .diploid => 600
      | _, _ => 300
    else 1000

/-- Annex I(A)(6): minimum distance in metres from a pollen source; 1 000 m for basic seed,
    none between crops using the same pollinator. -/
def requiredDistance (basic : Bool) (t : BeetType) (p : Pollinator) (s : Source) : Nat :=
  if s.samePollinator then 0 else if basic then 1000 else certifiedDistance t p s.kind

/-- Annex I(A)(6)(2): no certified-seed distance exceeds 1 000 m. -/
theorem certifiedDistance_le (t : BeetType) (p : Pollinator) (k : SourceKind) :
    certifiedDistance t p k ≤ 1000 := by
  cases k with
  | otherBeta => cases t <;> cases p <;> decide
  | beet t' q => cases t <;> cases t' <;> cases p <;> cases q <;> decide

/-- Annex I(A)(6)(2): every certified-seed distance is at least 300 m. -/
theorem certifiedDistance_ge (t : BeetType) (p : Pollinator) (k : SourceKind) :
    300 ≤ certifiedDistance t p k := by
  cases k with
  | otherBeta => cases t <;> cases p <;> decide
  | beet t' q => cases t <;> cases t' <;> cases p <;> cases q <;> decide

/-- Annex I(A)(6): the basic-seed distance is never shorter than the certified-seed distance. -/
theorem requiredDistance_certified_le_basic (t : BeetType) (p : Pollinator) (s : Source) :
    requiredDistance false t p s ≤ requiredDistance true t p s := by
  unfold requiredDistance
  by_cases h : s.samePollinator = true
  · simp [h]
  · simp [h, certifiedDistance_le]

/-- Annex I(A)(6), last subparagraph: unknown ploidy requires 600 m from same-type beet. -/
theorem unknown_ploidy_600 (t : BeetType) (p : Pollinator) :
    certifiedDistance t p (.beet t .unknown) = 600 := by
  cases t <;> cases p <;> decide

/-- Annex I(A): the crop of a seed production field. -/
structure Crop where
  /-- Annex I(A)(6): sugar or fodder beet. -/
  type : BeetType
  /-- Annex I(A)(6): ploidy of the intended pollinator. -/
  pollinator : Pollinator
  /-- Annex I(A)(1): previous cropping not incompatible. -/
  previousCroppingCompatible : Bool
  /-- Annex I(A)(1): sufficiently free from volunteers. -/
  freeOfVolunteers : Bool
  /-- Annex I(A)(2): sufficient identity and purity of variety. -/
  varietalIdentity : Bool
  /-- Annex I(A)(3): all multiplications submitted for examination. -/
  allMultiplicationsSubmitted : Bool
  /-- Annex I(A)(5): cultural condition and stage of development permit the check. -/
  conditionPermitsCheck : Bool
  /-- Annex I(A)(4): number of official field inspections. -/
  officialInspections : Nat
  /-- Annex I(A)(4): number of field inspections under official supervision. -/
  supervisedInspections : Nat
  /-- Annex I(A)(4): the official inspections covered stecklings and seed-producing plants. -/
  stecklingsAndSeedPlants : Bool
  /-- Annex I(A)(6): sufficient protection from undesirable foreign pollen. -/
  protectedFromPollen : Bool
  /-- Annex I(A)(6): neighbouring pollen sources with their distance in metres. -/
  sources : List (Source × Nat)
  deriving DecidableEq, Repr

/-- Annex I(A)(4): at least one field inspection (official or under official supervision) for
    certified seed; at least two official ones, of stecklings and of seed-producing plants, for
    basic seed. -/
def inspectionsOk (basic : Bool) (c : Crop) : Bool :=
  if basic then decide (2 ≤ c.officialInspections) && c.stecklingsAndSeedPlants
  else decide (1 ≤ c.officialInspections + c.supervisedInspections)

/-- Annex I(A)(6): isolation distances respected, or sufficient protection. -/
def isolationOk (basic : Bool) (c : Crop) : Bool :=
  c.protectedFromPollen ||
    c.sources.all (fun x => decide (requiredDistance basic c.type c.pollinator x.1 ≤ x.2))

/-- Annex I(A): the crop conditions for basic seed (`basic = true`) or certified seed. -/
def annexIA (basic : Bool) (c : Crop) : Bool :=
  c.previousCroppingCompatible && c.freeOfVolunteers && c.varietalIdentity &&
    c.allMultiplicationsSubmitted && c.conditionPermitsCheck && inspectionsOk basic c &&
    isolationOk basic c

/-- Annex I(A)(5a) (inserted by 2021/971): a biochemical or molecular identity check may be used
    only where doubt remains after points 2 to 5. -/
def molecularCheckAllowed (doubtAfterPoints2to5 : Bool) : Bool := doubtAfterPoints2to5

/-- Helper for Annex I(A)(6): isolation for basic seed implies isolation for certified seed. -/
theorem isolationOk_basic_imp_certified (c : Crop) (h : isolationOk true c = true) :
    isolationOk false c = true := by
  unfold isolationOk at *
  simp only [Bool.or_eq_true, List.all_eq_true, decide_eq_true_eq] at *
  cases h with
  | inl h => exact Or.inl h
  | inr h =>
    exact Or.inr (fun x hx =>
      Nat.le_trans (requiredDistance_certified_le_basic c.type c.pollinator x.1) (h x hx))

/-- Annex I(A): a crop fit for basic seed is fit for certified seed. -/
theorem annexIA_basic_imp_certified (c : Crop) (h : annexIA true c = true) :
    annexIA false c = true := by
  unfold annexIA at *
  simp only [Bool.and_eq_true] at *
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
  refine ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, ?_⟩, isolationOk_basic_imp_certified c h7⟩
  simp only [inspectionsOk, ite_true, Bool.and_eq_true, decide_eq_true_eq] at h6
  simp only [inspectionsOk, Bool.false_eq_true, ite_false, decide_eq_true_eq]
  omega

/-! ## Annex I(B): the seed -/

/-- Annex I(B)(3)(a): minimum germination in basis points of clusters or pure seed;
    `diploidOver85` is true for varieties with more than 85 % diploids. -/
def minGermination : BeetType → SeedForm → Bool → Nat
  | .sugar, .monogerm, _ => 8000
  | .sugar, .precision, _ => 7500
  | .sugar, .multigerm, true => 7300
  | .sugar, .multigerm, false => 6800
  | .fodder, .multigerm, false => 6800
  | .fodder, _, _ => 7300

/-- Annex I(B)(3)(a): minimum analytical purity, 97 % by weight. -/
def minPurity : Nat := 9700

/-- Annex I(B)(3)(a): maximum moisture content, 15 % by weight. -/
def maxMoisture : Nat := 1500

/-- Annex I(B)(3)(a): maximum share of other seeds, 0.3 % by weight. -/
def maxOtherSeeds : Nat := 30

/-- Annex I(B)(3)(b): minimum share of germinated clusters giving single seedlings. -/
def minSingleSeedlings : BeetType → SeedForm → Bool → Option Nat
  | _, .monogerm, _ => some 9000
  | .sugar, .precision, _ => some 7000
  | .fodder, .precision, true => some 5800
  | .fodder, .precision, false => some 6300
  | _, .multigerm, _ => none

/-- Annex I(B)(3)(b)(aa) to (cc): at most 5 % of germinated clusters give three or more
    seedlings (monogerm and precision seed). -/
def maxThreeOrMore : Nat := 500

/-- Annex I(B)(3)(b)(dd): maximum inert matter, 1.0 % for basic seed, 0.5 % for certified seed. -/
def maxInert (basic : Bool) : Nat := if basic then 100 else 50

/-- Annex I(B)(3)(c): maximum inert matter for seed introduced into rhizomania-free zones. -/
def rhizomaniaMaxInert : Nat := 50

/-- Annex I(B): a seed lot as examined (percentages in basis points). -/
structure Lot where
  /-- Art. 2(1)(b): sugar or fodder beet. -/
  type : BeetType
  /-- Art. 2(1)(e), (f): monogerm, precision or multigerm seed. -/
  form : SeedForm
  /-- Annex I(B)(3): the variety has more than 85 % diploids. -/
  diploidOver85 : Bool
  /-- Annex I(B)(1): sufficient identity and purity of variety. -/
  varietalIdentity : Bool
  /-- Annex I(B)(2): diseases reducing usefulness at the lowest possible level. -/
  diseasesLowest : Bool
  /-- Annex I(B)(3)(a): analytical purity. -/
  purity : Nat
  /-- Annex I(B)(3)(a): germination. -/
  germination : Nat
  /-- Annex I(B)(3)(a): moisture content. -/
  moisture : Nat
  /-- Annex I(B)(3)(a): other seeds by weight. -/
  otherSeeds : Nat
  /-- Annex I(B)(3)(b)(dd): inert matter by weight. -/
  inert : Nat
  /-- Annex I(B)(3)(b): germinated clusters giving single seedlings. -/
  singleSeedlings : Nat
  /-- Annex I(B)(3)(b): germinated clusters giving three or more seedlings. -/
  threeOrMore : Nat
  deriving DecidableEq, Repr

/-- Annex I(B)(3)(b): single-seedling conditions for monogerm and precision seed. -/
def seedlingsOk (l : Lot) : Bool :=
  match minSingleSeedlings l.type l.form l.diploidOver85 with
  | some m => decide (m ≤ l.singleSeedlings) && decide (l.threeOrMore ≤ maxThreeOrMore)
  | none => true

/-- Annex I(B)(3)(a): germination standard met. -/
def germinationOk (l : Lot) : Bool :=
  decide (minGermination l.type l.form l.diploidOver85 ≤ l.germination)

/-- Annex I(B): every seed condition other than germination, for basic seed (`basic = true`) or
    certified seed. -/
def annexIBQuality (basic : Bool) (l : Lot) : Bool :=
  l.varietalIdentity && l.diseasesLowest && decide (minPurity ≤ l.purity) &&
    decide (l.moisture ≤ maxMoisture) && decide (l.otherSeeds ≤ maxOtherSeeds) &&
    decide (l.inert ≤ maxInert basic) && seedlingsOk l

/-- Annex I(B): all seed conditions, germination included. -/
def annexIB (basic : Bool) (l : Lot) : Bool := annexIBQuality basic l && germinationOk l

/-- Annex I(B)(3)(c): the seed may be introduced into a rhizomania-free zone. -/
def mayEnterRhizomaniaFreeZone (l : Lot) : Bool := decide (l.inert ≤ rhizomaniaMaxInert)

/-- Annex I(B)(3)(a): germination minima lie between 68 % and 80 %. -/
theorem minGermination_bounds (t : BeetType) (f : SeedForm) (d : Bool) :
    6800 ≤ minGermination t f d ∧ minGermination t f d ≤ 8000 := by
  cases t <;> cases f <;> cases d <;> decide

/-- Annex I(B)(3)(a): sugar beet germination minima are never below fodder beet ones. -/
theorem fodder_le_sugar (f : SeedForm) (d : Bool) :
    minGermination .fodder f d ≤ minGermination .sugar f d := by
  cases f <;> cases d <;> decide

/-- Annex I(B)(3)(a): monogerm and precision seed never have a lower minimum than multigerm
    seed of the same beet and diploid share. -/
theorem multigerm_le (t : BeetType) (f : SeedForm) (d : Bool) :
    minGermination t .multigerm d ≤ minGermination t f d := by
  cases t <;> cases f <;> cases d <;> decide

/-- Annex I(B)(3)(a): the germination test is monotone in the germination found. -/
theorem germinationOk_mono (l : Lot) (g : Nat) (hg : l.germination ≤ g)
    (h : germinationOk l = true) : germinationOk { l with germination := g } = true := by
  simp only [germinationOk, decide_eq_true_eq] at *
  omega

/-- Annex I(B)(3)(b)(dd) and (c): certified seed meeting Annex I(B) may always enter a
    rhizomania-free zone. -/
theorem certified_rhizomania (l : Lot) (h : annexIBQuality false l = true) :
    mayEnterRhizomaniaFreeZone l = true := by
  have h' : l.inert ≤ 50 := by
    simp [annexIBQuality, maxInert] at h
    omega
  unfold mayEnterRhizomaniaFreeZone rhizomaniaMaxInert
  exact decide_eq_true h'

/-- Annex I(B)(3)(b)(dd): a basic-seed lot with 0.8 % inert matter (counterexample lot). -/
def inertBasicLot : Lot :=
  ⟨.sugar, .monogerm, false, true, true, 9800, 8500, 1100, 0, 80, 9400, 200⟩

/-- Annex I(B)(3)(b)(dd): basic-seed quality does not imply certified-seed quality, because basic
    seed may carry up to 1.0 % inert matter and certified seed only 0.5 %. -/
theorem basic_quality_not_certified :
    annexIBQuality true inertBasicLot = true ∧ annexIBQuality false inertBasicLot = false ∧
      mayEnterRhizomaniaFreeZone inertBasicLot = false := by
  decide

/-! ## Categories and derogations (Arts. 2(1)(c), (d) and 5) -/

/-- Art. 5: derogations from Art. 3 as regards germination. -/
inductive Derogation where
  /-- No derogation. -/
  | none
  /-- Art. 5(a): basic seed not meeting the germination standard, supplier guarantee. -/
  | art5a
  /-- Art. 5(b): certification before the germination examination is concluded. -/
  | art5b
  deriving DecidableEq, Repr

/-- Art. 5(a) applies only to basic seed; Art. 5(b) to basic and certified seed. -/
def Derogation.appliesTo : Derogation → Category → Bool
  | .none, _ => true
  | .art5a, .basic => true
  | .art5b, .basic => true
  | .art5b, .certified => true
  | _, _ => false

/-- Art. 5, second subparagraph: the derogations do not apply to seed imported from third
    countries, save for multiplication outside the Community under Art. 22. -/
def derogationAvailable (d : Derogation) (importedFromThirdCountry multipliedUnderArt22 : Bool) :
    Bool :=
  d == .none || !importedFromThirdCountry || multipliedUnderArt22

/-- Art. 2(1)(c) and (d): the facts relevant to a category. -/
structure SeedFacts where
  /-- Art. 2(1)(c)(i): produced under the breeder's responsibility for maintenance. -/
  breederMaintenance : Bool
  /-- Art. 2(1)(c)(ii): intended for the production of certified seed. -/
  intendedForCertified : Bool
  /-- Art. 2(1)(d)(i): of direct descent from basic seed. -/
  directDescentFromBasic : Bool
  /-- Art. 2(1)(d)(ii): intended for the production of beet. -/
  intendedForBeet : Bool
  /-- Annex I(A): the crop. -/
  crop : Crop
  /-- Annex I(B): the lot. -/
  lot : Lot
  /-- Art. 2(1)(c)(iv), (d)(iv): examination of the crop conditions and of (i) and (ii). -/
  cropExam : Examination
  /-- Art. 2(1)(c)(iv), (d)(iv): examination of the Annex I(B) seed conditions. -/
  seedExam : Examination
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): basic seed; germination may be waived under Art. 5(a) or (b); only the
    Annex I(B) conditions may be examined under official supervision. -/
def basicOk (d : Derogation) (f : SeedFacts) : Bool :=
  f.breederMaintenance && f.intendedForCertified && annexIA true f.crop &&
    annexIBQuality true f.lot && (germinationOk f.lot || d != .none) &&
    f.cropExam == .official && f.seedExam != .none

/-- Art. 2(1)(d): certified seed; germination may be waived only under Art. 5(b); examination
    official or under official supervision. -/
def certifiedOk (d : Derogation) (f : SeedFacts) : Bool :=
  f.directDescentFromBasic && f.intendedForBeet && annexIA false f.crop &&
    annexIBQuality false f.lot && (germinationOk f.lot || d == .art5b) &&
    f.cropExam != .none && f.seedExam != .none

/-- Arts. 2(1)(c), (d), 3(1) and 5: the seed meets a certifiable category under a derogation;
    pre-basic seed is not certified under Art. 3(1). -/
def meetsCategory (d : Derogation) : Category → SeedFacts → Bool
  | .preBasic, _ => false
  | .basic, f => d.appliesTo .basic && basicOk d f
  | .certified, f => d.appliesTo .certified && certifiedOk d f

/-- Art. 2(1)(d)(iii): without a derogation, certified seed meets the germination standard. -/
theorem certified_germination (f : SeedFacts) (h : certifiedOk .none f = true) :
    germinationOk f.lot = true := by
  simp only [certifiedOk, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨_, _⟩, _⟩, _⟩, hg⟩, _⟩, _⟩ := h
  simpa using hg

/-- Art. 5(a): the germination derogation of point (a) is not available for certified seed. -/
theorem art5a_not_certified (f : SeedFacts) : meetsCategory .art5a .certified f = false := by
  simp [meetsCategory, Derogation.appliesTo]

/-- Art. 2(1)(c)(iv): basic seed needs an official examination of the crop; supervision does not
    suffice. -/
theorem basic_needs_official_crop (d : Derogation) (f : SeedFacts)
    (h : f.cropExam = .underOfficialSupervision) : basicOk d f = false := by
  simp [basicOk, h]

/-! ## Placing on the market (Arts. 3, 4, 5, 6 and 24) -/

/-- Arts. 3, 4, 6 and 24: the footing on which seed is placed on the market. -/
inductive Status where
  /-- Art. 3(1): officially certified in a category, possibly under an Art. 5 derogation. -/
  | certified (c : Category) (d : Derogation) (f : SeedFacts)
  /-- Art. 4, first indent: bred seed of generations prior to basic seed; true if the Art. 21
      conditions are met. -/
  | preBasicBred (art21Ok : Bool)
  /-- Art. 4, second indent: seed as grown, marketed for processing; true if identity ensured. -/
  | asGrownForProcessing (identityEnsured : Bool)
  /-- Art. 6(1)(a): small quantities for scientific purposes or selection work. -/
  | scientific
  /-- Art. 6(1)(b): quantities for test or trial purposes; true if a catalogue application has
      been submitted in the Member State. -/
  | trial (applicationSubmitted : Bool)
  /-- Art. 24: temporary supply difficulties; true if a decision under Art. 24(1) covers it. -/
  | supplyDifficulty (decision : Bool)
  /-- Not certified and on no other footing. -/
  | uncertified
  deriving DecidableEq, Repr

/-- Arts. 1 to 6 and 24: a proposed placing on the market. -/
structure MarketingCase where
  /-- Art. 2(1)(a): the supply. -/
  supply : Supply
  /-- The footing claimed. -/
  status : Status
  /-- Art. 6(1): the Member State authorised the producer. -/
  authorised : Bool
  /-- Art. 6(1), second subparagraph: genetically modified material. -/
  gm : Bool
  /-- Art. 6(1), second subparagraph: all appropriate measures taken for GM material. -/
  gmMeasures : Bool
  /-- Art. 5, second subparagraph: imported from a third country. -/
  importedFromThirdCountry : Bool
  /-- Art. 5, second subparagraph and Art. 22: multiplied outside the Community. -/
  multipliedUnderArt22 : Bool
  /-- Art. 5(a) and (b): supplier guarantee, special label and, for (b), provisional report,
      first recipient named and marketing only as far as the first buyer. -/
  art5Safeguards : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 to 6 and 24: grounds on which marketing is permitted. -/
inductive Ground where
  /-- Art. 1: outside the Directive. -/
  | outOfScope
  /-- Art. 3(1): officially certified. -/
  | art3Certified
  /-- Art. 5: certified under a germination derogation. -/
  | art5Derogation
  /-- Art. 4, first indent. -/
  | art4PreBasic
  /-- Art. 4, second indent. -/
  | art4Processing
  /-- Art. 6(1)(a). -/
  | art6Scientific
  /-- Art. 6(1)(b). -/
  | art6Trial
  /-- Art. 24. -/
  | art24SupplyDifficulty
  deriving DecidableEq, Repr

/-- Arts. 3 to 6 and 24: reasons for which marketing is prohibited. -/
inductive Refusal where
  /-- Art. 3(1): not officially certified as basic or certified seed. -/
  | notCertified
  /-- Art. 2(1)(c), (d): the category's conditions are not met. -/
  | categoryNotMet
  /-- Art. 5: the derogation is unavailable or its safeguards are missing. -/
  | derogationUnavailable
  /-- Art. 21: the pre-basic conditions are not met. -/
  | art21NotMet
  /-- Art. 4, second indent: identity not ensured. -/
  | identityNotEnsured
  /-- Art. 6(1): no authorisation. -/
  | noAuthorisation
  /-- Art. 6(1), second subparagraph: GM measures missing. -/
  | gmMeasuresMissing
  /-- Art. 6(1)(b): no catalogue application submitted. -/
  | noApplication
  deriving DecidableEq, Repr

/-- Arts. 3 to 6 and 24: the outcome. -/
inductive Verdict where
  /-- Marketing permitted on a ground. -/
  | permitted (g : Ground)
  /-- Marketing prohibited for a reason. -/
  | prohibited (r : Refusal)
  deriving DecidableEq, Repr

/-- Art. 6(1): the authorisation conditions for scientific and trial quantities. -/
def art6Check (c : MarketingCase) (g : Ground) : Verdict :=
  if !c.authorised then .prohibited .noAuthorisation
  else if c.gm && !c.gmMeasures then .prohibited .gmMeasuresMissing
  else .permitted g

/-- Arts. 1, 3(1), 4, 5, 6 and 24: may the seed be placed on the market? -/
def verdict (c : MarketingCase) : Verdict :=
  if !inScope c.supply then .permitted .outOfScope else
  match c.status with
  | .certified k d f =>
    if k == .preBasic then .prohibited .notCertified
    else if !derogationAvailable d c.importedFromThirdCountry c.multipliedUnderArt22 then
      .prohibited .derogationUnavailable
    else if d != .none && !c.art5Safeguards then .prohibited .derogationUnavailable
    else if meetsCategory d k f then
      .permitted (if d == .none then .art3Certified else .art5Derogation)
    else .prohibited .categoryNotMet
  | .preBasicBred ok => if ok then .permitted .art4PreBasic else .prohibited .art21NotMet
  | .asGrownForProcessing ok =>
    if ok then .permitted .art4Processing else .prohibited .identityNotEnsured
  | .scientific => art6Check c .art6Scientific
  | .trial appl => if appl then art6Check c .art6Trial else .prohibited .noApplication
  | .supplyDifficulty dec =>
    if dec then .permitted .art24SupplyDifficulty else .prohibited .notCertified
  | .uncertified => .prohibited .notCertified

/-- Art. 1: seed for export is outside the Directive. -/
theorem verdict_export (c : MarketingCase) (h : c.supply.exportToThirdCountry = true) :
    verdict c = .permitted .outOfScope := by
  simp [verdict, export_outOfScope _ h]

/-- Art. 3(1): uncertified seed on no other footing may not be marketed. -/
theorem uncertified_prohibited (c : MarketingCase) (hs : inScope c.supply = true)
    (h : c.status = .uncertified) : verdict c = .prohibited .notCertified := by
  simp [verdict, hs, h]

/-- Art. 3(1): pre-basic seed is not certified as such; it is marketed only under Art. 4. -/
theorem preBasic_not_certified (c : MarketingCase) (d : Derogation) (f : SeedFacts)
    (hs : inScope c.supply = true) (h : c.status = .certified .preBasic d f) :
    verdict c = .prohibited .notCertified := by
  simp [verdict, hs, h]

/-- Art. 5, second subparagraph: no germination derogation for seed imported from a third
    country unless multiplied under Art. 22. -/
theorem art5_third_country (c : MarketingCase) (k : Category) (d : Derogation) (f : SeedFacts)
    (hs : inScope c.supply = true) (h : c.status = .certified k d f) (hk : k ≠ .preBasic)
    (hd : d ≠ .none) (hi : c.importedFromThirdCountry = true)
    (hm : c.multipliedUnderArt22 = false) :
    verdict c = .prohibited .derogationUnavailable := by
  cases k <;> cases d <;> simp_all [verdict, derogationAvailable]

/-- Arts. 2(1)(d) and 3(1): certified seed failing its category conditions may not be marketed. -/
theorem certified_needs_category (c : MarketingCase) (f : SeedFacts)
    (hs : inScope c.supply = true) (h : c.status = .certified .certified .none f)
    (hf : certifiedOk .none f = false) : verdict c = .prohibited .categoryNotMet := by
  simp [verdict, hs, h, meetsCategory, Derogation.appliesTo, derogationAvailable, hf]

/-- Art. 6(1)(b): trial quantities need a pending catalogue application. -/
theorem trial_needs_application (c : MarketingCase) (hs : inScope c.supply = true)
    (h : c.status = .trial false) : verdict c = .prohibited .noApplication := by
  simp [verdict, hs, h]

/-- Art. 6(3): authorisations granted before this date remain in force pending the Art. 6(2)
    rules. -/
def art6_3Cutoff : Date := ⟨1998, 12, 14⟩

/-- Art. 6(3): an earlier national authorisation remains in force; once the Art. 6(2) rules are
    determined, it must respect them. -/
def priorAuthorisationValid (granted : Date) (rulesDetermined compliesWithRules : Bool) : Bool :=
  decide (granted < art6_3Cutoff) && (!rulesDetermined || compliesWithRules)

/-! ## National measures and experiments (Arts. 7, 8, 19, 20, 29, 30a) -/

/-- Art. 7: additional or more stringent Annex I requirements apply only to seed produced in the
    Member State's own territory. -/
def stricterRequirementApplies (producedInOwnTerritory : Bool) : Bool := producedInOwnTerritory

/-- Art. 8: the description of genealogical components is confidential if the breeder asks. -/
def genealogyConfidential (breederRequests : Bool) : Bool := breederRequests

/-- Art. 19: a temporary experiment lasts at most seven years. -/
def experimentDurationOk (years : Nat) : Bool := decide (years ≤ 7)

/-- Arts. 20 and 29: a marketing restriction on characteristics, examination, marking or sealing
    is lawful only if laid down in a Directive, or justified on Art. 29 grounds (health and life
    of humans, animals or plants, industrial and commercial property). -/
def restrictionLawful (laidDownInDirective art29Ground : Bool) : Bool :=
  laidDownInDirective || art29Ground

/-- Art. 30a: a Member State may be released from provisions of the Directive where beet growing
    and beet seed marketing are of minimal economic importance, except from Art. 20. -/
def art30aReleasable (minimalImportance : Bool) (article : String) : Bool :=
  minimalImportance && article != "20"

/-- Art. 30a: Art. 20 always applies. -/
theorem art20_never_released (b : Bool) : art30aReleasable b "20" = false := by
  cases b <;> decide

/-! ## Lots, samples and small EC packages (Arts. 2(1)(h), 9(2), Annex II) -/

/-- Annex II: maximum lot weight, 20 tonnes. -/
def maxLotKg : Nat := 20000

/-- Annex II: the maximum lot weight may be exceeded by at most 5 %. -/
def lotWeightOk (kg : Nat) : Bool := decide (kg * 100 ≤ maxLotKg * 105)

/-- Annex II: minimum sample weight, 500 grams. -/
def sampleOk (grams : Nat) : Bool := decide (500 ≤ grams)

/-- Annex II: lot weight acceptance is downward closed. -/
theorem lotWeightOk_anti {a b : Nat} (hab : a ≤ b) (h : lotWeightOk b = true) :
    lotWeightOk a = true := by
  unfold lotWeightOk maxLotKg at *
  have hb := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Art. 2(1)(h): the declared content of a package (Annex III(A)(I)(9)). -/
inductive Quantity where
  /-- Number of clusters or grains. -/
  | clusters (n : Nat)
  /-- Net weight in grams, additives excluded. -/
  | netGrams (g : Nat)
  deriving DecidableEq, Repr

/-- Art. 2(1)(h): a small EC package of certified seed: monogerm or precision seed up to 100 000
    clusters or grains or 2.5 kg net; other seed up to 10 kg net. -/
def isSmallEcPackage (c : Category) (f : SeedForm) (q : Quantity) : Bool :=
  c == .certified &&
    match f, q with
    | .multigerm, .netGrams g => decide (g ≤ 10000)
    | .multigerm, .clusters _ => false
    | _, .clusters n => decide (n ≤ 100000)
    | _, .netGrams g => decide (g ≤ 2500)

/-- Art. 2(1)(h): basic seed never forms a small EC package. -/
theorem basic_not_small (f : SeedForm) (q : Quantity) : isSmallEcPackage .basic f q = false := by
  simp [isSmallEcPackage]

/-- Art. 15: identity of seed in small packages must be checkable when lots are divided; the
    Member State may require official sealing of packages divided in its territory. -/
def divisionSealingRequired (dividedInTerritory nationalRequirement : Bool) : Bool :=
  dividedInTerritory && nationalRequirement

/-! ## Sealing (Arts. 10, 11 and 14) -/

/-- Art. 11: who seals a package. -/
inductive Sealing where
  /-- Art. 11(1): officially or under official supervision. -/
  | officialOrSupervised
  /-- Art. 11(3): small EC packages, tamper-evident sealing. -/
  | tamperEvident
  deriving DecidableEq, Repr

/-- Arts. 11(1), 11(3) and 14: sealing of a package; small EC packages are sealed officially on
    request (Art. 14). -/
def sealingFor (smallEc art14Request : Bool) : Sealing :=
  if smallEc && !art14Request then .tamperEvident else .officialOrSupervised

/-- Art. 11(1), second and third subparagraphs: the sealing system comprises at least the official
    label or an official seal, unless a non-reusable system is used. -/
def sealingSystemOk (officialLabel officialSeal nonReusable : Bool) : Bool :=
  officialLabel || officialSeal || nonReusable

/-- Art. 11(2) and (3): resealing only officially or under official supervision. -/
def resealingOk (by_ : Examination) : Bool := by_ != .none

/-- Art. 10(2): packaging, sealing and marking may be waived for small quantities to the final
    consumer, if the Member State so provides. -/
def packagingWaivable (toFinalConsumer smallQuantity nationalDerogation : Bool) : Bool :=
  toFinalConsumer && smallQuantity && nationalDerogation

/-! ## Labels (Arts. 12, 13, 17, 18, 21, 22, 24, Annexes III and IV) -/

/-- Arts. 12, 13, 21, 24 and Annex IV(B): label colours (shared with Directive 2002/55/EC). -/
abbrev Colour := VegetableSeed.Colour

/-- Arts. 12 and 13: who issues the label (shared with Directive 2002/55/EC). -/
abbrev LabelKind := VegetableSeed.LabelKind

/-- Arts. 12(a), 13(1)(a) and 21: colour by category: white for basic seed, blue for certified
    seed, white with a diagonal violet line for pre-basic seed. -/
def categoryColour : Category → Colour
  | .preBasic => .whiteVioletDiagonal
  | .basic => .white
  | .certified => .blue

/-- Arts. 12, 13(1)(a) and 14: an official label, except on small EC packages not sealed under
    Art. 14, which bear a supplier's label of the category colour. -/
def labelFor (c : Category) (smallEc art14Request : Bool) : LabelKind × Colour :=
  if smallEc && !art14Request then (.supplier, categoryColour c) else (.official, categoryColour c)

/-- Art. 12(b): an official document of the label colour is needed, unless the information is
    printed indelibly or an adhesive or non-tear label is used; none for small EC packages. -/
def officialDocument (c : Category) (smallEc printedIndelibly adhesiveOrNonTear : Bool) :
    Option Colour :=
  if smallEc || printedIndelibly || adhesiveOrNonTear then none else some (categoryColour c)

/-- Art. 24(2): the label of the corresponding category, brown for varieties not in the
    catalogues. -/
def art24Colour (c : Category) (notInCatalogue : Bool) : Colour :=
  if notInCatalogue then .brown else categoryColour c

/-- Art. 22(2) and Annex IV(B): seed not finally certified bears a grey label. -/
def notFinallyCertifiedColour : Colour := .grey

/-- Arts. 12, 13 and 21: the colour identifies the category. -/
theorem colour_identifies_category (c₁ c₂ : Category)
    (h : categoryColour c₁ = categoryColour c₂) : c₁ = c₂ := by
  cases c₁ <;> cases c₂ <;> first | rfl | (simp [categoryColour] at h)

/-- Art. 24(2): the brown label is never a category colour. -/
theorem brown_distinct (c : Category) : categoryColour c ≠ .brown := by
  cases c <;> decide

/-- Arts. 12(a) and 13(1)(a): certified seed is blue whether or not in small EC packages. -/
theorem certified_blue (s r : Bool) : (labelFor .certified s r).2 = .blue := by
  cases s <;> cases r <;> rfl

/-- Annex III(A)(I): items of the official label. -/
inductive OfficialItem where
  /-- Item 1: "EC rules and standards". -/
  | ecRules
  /-- Item 2: certification authority and Member State. -/
  | authority
  /-- Item 2a (inserted by 2016/317): officially assigned serial number. -/
  | serialNumber
  /-- Item 3: reference number of the lot. -/
  | lotReference
  /-- Item 4: month and year of sealing or of the last official sampling. -/
  | sealedOrSampled
  /-- Item 5: species, and whether sugar or fodder beet. -/
  | species
  /-- Item 6: variety. -/
  | variety
  /-- Item 7: category. -/
  | category
  /-- Item 8: country of production. -/
  | countryOfProduction
  /-- Item 9: declared net or gross weight or number of clusters or pure seeds. -/
  | declaredQuantity
  /-- Item 10: additive and approximate ratio, where weight is indicated and additives used. -/
  | additiveRatio
  /-- Item 11: the word "monogerm". -/
  | monogermWord
  /-- Item 12: the word "precision". -/
  | precisionWord
  /-- Item 13: "retested" (optional). -/
  | retested
  deriving DecidableEq, Repr

/-- Annex III(A)(I): items required on the official label. -/
def requiredOfficialItems (f : SeedForm) (weightWithAdditives : Bool) : List OfficialItem :=
  [.ecRules, .authority, .serialNumber, .lotReference, .sealedOrSampled, .species, .variety,
    .category, .countryOfProduction, .declaredQuantity] ++
    (if weightWithAdditives then [.additiveRatio] else []) ++
    (if f == .monogerm then [.monogermWord] else []) ++
    (if f == .precision then [.precisionWord] else [])

/-- Art. 12(b): items required in the official document: Annex III(A)(I) items 3, 5, 6, 11, 12. -/
def requiredDocumentItems (f : SeedForm) : List OfficialItem :=
  [.lotReference, .species, .variety] ++
    (if f == .monogerm then [.monogermWord] else []) ++
    (if f == .precision then [.precisionWord] else [])

/-- Annex III(B): items of the supplier's label or package information on small EC packages. -/
inductive SmallPackageItem where
  /-- Item 1: "Small EC package". -/
  | smallEcPackage
  /-- Item 2: supplier responsible for marking or his identification mark. -/
  | supplier
  /-- Item 3: officially assigned serial number. -/
  | serialNumber
  /-- Item 4: service assigning the serial number and Member State. -/
  | serialService
  /-- Item 5: reference number, if the serial number does not identify the lot. -/
  | lotReference
  /-- Item 6: species, and whether sugar or fodder beet. -/
  | species
  /-- Item 7: variety. -/
  | variety
  /-- Item 8: category. -/
  | category
  /-- Item 9: net or gross weight or number of clusters or pure seeds. -/
  | quantity
  /-- Item 10: additive and approximate ratio. -/
  | additiveRatio
  /-- Item 11: the word "monogerm". -/
  | monogermWord
  /-- Item 12: the word "precision". -/
  | precisionWord
  deriving DecidableEq, Repr

/-- Annex III(B): items required on a small EC package. -/
def requiredSmallPackageItems (f : SeedForm) (serialIdentifiesLot weightWithAdditives : Bool) :
    List SmallPackageItem :=
  [.smallEcPackage, .supplier, .serialNumber, .serialService] ++
    (if serialIdentifiesLot then [] else [.lotReference]) ++
    [.species, .variety, .category, .quantity] ++
    (if weightWithAdditives then [.additiveRatio] else []) ++
    (if f == .monogerm then [.monogermWord] else []) ++
    (if f == .precision then [.precisionWord] else [])

/-- Art. 21(c): particulars of the official label of pre-basic seed. -/
inductive PreBasicItem where
  /-- Certification authority and Member State. -/
  | authority
  /-- Lot reference number. -/
  | lotReference
  /-- Month and year of sealing or of the last official sampling. -/
  | sealedOrSampled
  /-- Species, and whether sugar or fodder beet. -/
  | species
  /-- Variety. -/
  | variety
  /-- The description "pre-basic seed". -/
  | preBasicWord
  /-- Number of generations preceding certified seed. -/
  | generations
  deriving DecidableEq, Repr

/-- Art. 21(c): items required on the pre-basic label. -/
def requiredPreBasicItems : List PreBasicItem :=
  [.authority, .lotReference, .sealedOrSampled, .species, .variety, .preBasicWord, .generations]

/-- Annex III: a label is complete when it shows every required item (shared test). -/
def labelComplete {α : Type} [DecidableEq α] (required present : List α) : Bool :=
  VegetableSeed.labelComplete required present

/-- Annex III(A)(II): official labels measure at least 110 x 67 mm. -/
def officialDimensionsOk (widthMm heightMm : Nat) : Bool :=
  decide (110 ≤ widthMm) && decide (67 ≤ heightMm)

/-- Art. 21: pre-basic seed may be marketed under Art. 4 if officially inspected as basic seed,
    packed under the Directive and labelled with the Art. 21(c) particulars on a white label with
    a diagonal violet line. -/
def art21Ok (officiallyInspected packed : Bool) (present : List PreBasicItem) (col : Colour) :
    Bool :=
  officiallyInspected && packed && labelComplete requiredPreBasicItems present &&
    col == .whiteVioletDiagonal

/-- Arts. 5(a), 11(2), 17, 18 and 24(2): statements on labels. -/
inductive Statement where
  /-- Art. 12(a): Art. 5(a) basic seed does not meet the germination condition. -/
  | germinationNotMet
  /-- Art. 17: the variety is genetically modified (on every label and document). -/
  | geneticallyModified
  /-- Art. 18: chemical treatment. -/
  | chemicallyTreated
  /-- Art. 24(2): seed of a category satisfying less stringent requirements. -/
  | lessStringent
  /-- Art. 11(2): resealing, its date and the responsible authority. -/
  | resealed
  deriving DecidableEq, Repr

/-- Arts. 11(2), 12(a), 17, 18 and 24(2): statements required on a label. -/
def requiredStatements (art5a gm treated art24 resealed : Bool) : List Statement :=
  (if art5a then [.germinationNotMet] else []) ++ (if gm then [.geneticallyModified] else []) ++
    (if treated then [.chemicallyTreated] else []) ++ (if art24 then [.lessStringent] else []) ++
    (if resealed then [.resealed] else [])

/-! ## Seed harvested elsewhere (Arts. 22, 23 and 25(2)) -/

/-- Art. 22: where the seed was harvested. -/
inductive Harvest where
  /-- Art. 22(1): another Member State. -/
  | otherMemberState
  /-- Art. 22(3): a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 22: seed not finally certified, presented for certification. -/
structure ForeignSeed where
  /-- Where harvested. -/
  harvest : Harvest
  /-- Produced directly from basic seed certified in a Member State or in a third country granted
      equivalence under Art. 23(1)(b). -/
  fromCertifiedBasic : Bool
  /-- Art. 22(1), second subparagraph: produced directly from certified pre-basic seed. -/
  fromPreBasic : Bool
  /-- Art. 22(1): field inspection meeting Annex I(A) for the category. -/
  fieldInspectionAnnexIA : Bool
  /-- Art. 22(3)(b): field inspection meeting an Art. 23(1)(a) equivalence decision. -/
  fieldInspectionEquivalent : Bool
  /-- Art. 22(1), (3)(c): official examination shows Annex I(B) is met. -/
  annexIBOk : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1) and (3): the seed is to be certified in the target category on request; basic
    seed from pre-basic seed harvested in another Member State only if the Member State
    authorises it. -/
def art22Certifiable (s : ForeignSeed) (target : Category) (memberStateAllowsBasic : Bool) :
    Bool :=
  match s.harvest, target with
  | .otherMemberState, .certified => s.fromCertifiedBasic && s.fieldInspectionAnnexIA && s.annexIBOk
  | .otherMemberState, .basic =>
    memberStateAllowsBasic && s.fromPreBasic && s.fieldInspectionAnnexIA && s.annexIBOk
  | .thirdCountry, .certified =>
    s.fromCertifiedBasic && s.fieldInspectionEquivalent && s.annexIBOk
  | _, _ => false

/-- Art. 22(2): grey label and Annex IV(C) document, unless the authorities are the same or agree
    on exemption. -/
def art22PackingRequired (sameAuthorities agreeExemption : Bool) : Bool :=
  !(sameAuthorities || agreeExemption)

/-- Art. 22(3): seed harvested in a third country is never certified as basic seed under
    Art. 22. -/
theorem thirdCountry_not_basic (s : ForeignSeed) (b : Bool) (h : s.harvest = .thirdCountry) :
    art22Certifiable s .basic b = false := by
  simp [art22Certifiable, h]

/-- Art. 25(2): particulars supplied when marketing seed imported from third countries. -/
inductive ImportParticular where
  /-- (a) species. -/
  | species
  /-- (b) variety. -/
  | variety
  /-- (c) category. -/
  | category
  /-- (d) country of production and official inspection authority. -/
  | countryOfProduction
  /-- (e) country of dispatch. -/
  | countryOfDispatch
  /-- (f) importer. -/
  | importer
  /-- (g) quantity of seed. -/
  | quantity
  deriving DecidableEq, Repr

/-- Art. 25(2): the particulars are required for quantities exceeding two kilograms. -/
def importParticulars (fromThirdCountry : Bool) (grams : Nat) : List ImportParticular :=
  if fromThirdCountry && decide (2000 < grams) then
    [.species, .variety, .category, .countryOfProduction, .countryOfDispatch, .importer, .quantity]
  else []

/-! ## Entry into force (Art. 34) -/

/-- Art. 34: publication in OJ L 193 of 20 July 2002. -/
def published : Date := ⟨2002, 7, 20⟩

/-- Art. 34: entry into force on the twentieth day following publication: 9 August 2002. -/
theorem entryIntoForce_2002 :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2002, 8, 9⟩ := by
  decide

/-! ## Non-vacuity -/

/-- Annex I(A): a sugar beet certified-seed crop with a fodder beet field at 1 200 m. -/
def witnessCrop : Crop :=
  ⟨.sugar, .includesDiploid, true, true, true, true, true, 1, 0, false, false,
    [(⟨.beet .fodder .diploid, false⟩, 1200), (⟨.beet .sugar .diploid, false⟩, 400)]⟩

/-- Annex I(B): a monogerm sugar beet lot meeting every condition for certified seed. -/
def witnessLot : Lot :=
  ⟨.sugar, .monogerm, false, true, true, 9900, 9200, 1100, 10, 30, 9500, 100⟩

/-- Art. 2(1)(d): facts of a certified-seed lot. -/
def witnessFacts : SeedFacts :=
  ⟨false, false, true, true, witnessCrop, witnessLot, .underOfficialSupervision, .official⟩

/-- Art. 2(1)(d): the certified-seed conditions can be met. -/
theorem exists_certified : ∃ f, certifiedOk .none f = true := ⟨witnessFacts, by decide⟩

end EuLaw.Agriculture.BeetSeed
