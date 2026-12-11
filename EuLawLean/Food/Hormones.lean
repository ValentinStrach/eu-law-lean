import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Hormones in stockfarming, Council Directive 96/22/EC

Council Directive 96/22/EC of 29 April 1996 concerning the prohibition on the use in
stockfarming of certain substances having a hormonal or thyrostatic action and of
beta-agonists, and repealing Directives 81/602/EEC, 88/146/EEC and 88/299/EEC (OJ L 125,
23.5.1996, p. 3), ELI <http://data.europa.eu/eli/dir/1996/22/oj>.

Version used: consolidated version 01996L0022-20081218, retrieved from CELLAR, which
incorporates Directive 2003/74/EC (OJ L 262, 14.10.2003, p. 17) and Directive 2008/97/EC
(OJ L 318, 28.11.2008, p. 9). CELLAR records no later amending act. Both amending acts were
read on CELLAR in this run, because the consolidated text shows two artefacts:
* Art. 4(1) still shows "oestradiol 17 β" between the M1 markers, but Art. 1(2) of
  Directive 2003/74 deletes those words. This module follows the amending act: Art. 4(1)
  covers testosterone and progesterone only (consistent with Annex II, List A, Art. 5,
  Art. 11b and Art. 14a).
* Arts. 3, 6, 7, 8, 11 and 14a still show references to Art. 5a, but Art. 1(4) and (5) of
  Directive 2008/97 delete Art. 5a and every reference to it. Those references are ignored.
References to Directives 81/851/EEC and 81/852/EEC are read as references to Directive
2001/82/EC (Art. 1(11) of Directive 2003/74). Whether Directive 2001/82 and Directive 96/23,
to which the act refers, were later repealed or replaced was not checked here. Pending
proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(2)(a): farm animals are domestic bovine, porcine, ovine and caprine animals,
  domestic solipeds, poultry and rabbits, wild animals of those species and wild ruminants
  raised on a holding. Art. 1(2)(b) (as replaced by 2008/97): therapeutic treatment is the
  treatment, after examination by a veterinarian, of a fertility problem (including the
  termination of unwanted gestation) and, for beta-agonists, tocolysis in calving cows and
  respiratory problems, navicular disease, laminitis and tocolysis in equidae.
  Art. 1(2)(c): zootechnical treatment (oestrus synchronisation and embryo transfer
  preparation for individual farm animals; sex inversion of a group of breeding aquaculture
  animals on prescription). Art. 1(2)(d): illegal treatment.
* Annex II (as replaced by 2008/97): List A (thyrostatic substances; stilbenes, their
  derivatives, salts and esters; oestradiol 17β and its ester-like derivatives) and List B
  (beta-agonists). Annex III: substances having oestrogenic (other than oestradiol 17β),
  androgenic or gestagenic action are provisionally prohibited.
* Art. 2 (as replaced by 2008/97): no placing on the market of Annex II substances for
  administering to animals whose meat or products are intended for human consumption, other
  than for the purposes of Art. 4(2). Pets are outside (recitals 3 to 6 of 2008/97).
* Art. 3(a) to (e): administering, holding (except under official control), placing on the
  market or slaughter of animals containing the substances unless treated under Arts. 4 or 5;
  aquaculture animals; meat; processing of meat.
* Art. 4(1): testosterone and progesterone for therapeutic purposes, by a veterinarian only,
  by injection or (ovarian dysfunction) vaginal spirals, never by implant, to clearly
  identified animals, with registration of the type of treatment, product, date and
  identity of the animals. Art. 4(2)(i): allyl trenbolone orally or beta-agonists to
  equidae per the manufacturer's instructions; (ii) beta-agonists by injection for
  tocolysis in calving cows; administered by a veterinarian or, for (i), under his direct
  responsibility. Farmers may not hold beta-agonists usable for tocolysis. Therapeutic
  treatment of production animals, including breeding animals at the end of their
  reproductive life, is prohibited, except point 2(ii).
* Art. 5: zootechnical treatment with oestrogenic (not oestradiol 17β), androgenic or
  gestagenic products, by a veterinarian to clearly identified animals, or under his
  responsibility where the Member State allows it; young fish for the first three months
  for sex inversion with androgenic products; a non-renewable prescription; no zootechnical
  treatment of production animals, including breeding animals at the end of their
  reproductive life during the fattening period.
* Art. 6(2): no authorisation of hormonal products acting as a deposit, with a withdrawal
  period over 15 days, or (cumulatively) old products of unknown conditions of use without
  detection method; no beta-agonist products with a withdrawal period over 28 days.
* Art. 7(1): trade in treated breeding animals; high-value horses treated under Art. 4 may
  be traded before the end of the withdrawal period if the type and date of treatment are on
  the passport. Art. 7(2): meat of treated animals only after the withdrawal period.
* Art. 8(1), (2), (4): possession restricted to authorised persons, unannounced checks,
  confiscation and official supervision, or measures consistent with the gravity.
* Art. 9: registers of undertakings buying, producing or marketing the substances.
* Art. 10: recourse to Directive 89/608 when the country of origin fails to comply.
* Art. 11(1) (as replaced by 2008/97): third countries authorising stilbenes or thyrostatic
  substances for food-producing animals may not be listed. Art. 11(2): import bans (List A by
  any means; List B and Annex III unless under Arts. 4, 5 and 7 with the withdrawal periods
  of international recommendations). Art. 11(3): breeding animals with equivalent
  guarantees.
* Art. 13: repeal of Directives 81/602, 88/146 and 88/299 from 1 July 1997. Art. 14(1):
  transposition on 1 July 1997. Art. 14a: oestradiol 17β administered before 14 October 2004
  for therapeutic or zootechnical purposes follows the Art. 4(1) and Art. 5 regime.
  Art. 15: in force on the day of publication, 23 May 1996.
* Former Art. 5a (inserted by 2003/74, deleted by 2008/97): oestradiol 17β for foetus
  maceration or mummification and pyometra in cattle, and for oestrus induction in cattle,
  horses, sheep or goats until 14 October 2006. Directive 2008/97 entered into force on the
  20th day following publication (18 December 2008); transposition by 1 January 2009.

Case law (operative part and paragraph 45 read on CELLAR):
* C-448/06 cp-Pharma (17 July 2008): no factor affecting the validity of Regulation
  1873/2003 (progesterone MRL limited to intravaginal therapeutic or zootechnical use);
  paragraph 45: Art. 4, read with Art. 6 of Directive 2001/82, allows Member States to
  authorise progesterone only if the substance is listed in Annex I, II or III to Regulation
  2377/90. Here: `Product.authorised` includes that listing.

Assumptions:
* "Production animal" is not defined: read as an animal kept for fattening or meat
  production. Breeding animals at the end of their reproductive life are banned from
  therapeutic treatment at any time (Art. 4) but from zootechnical treatment only during the
  fattening period (Art. 5); the two categories `endOfLife` and `endOfLifeFattening` keep
  that difference.
* Art. 4(2)(i): "to equidae" governs both allyl trenbolone and beta-agonists; allyl
  trenbolone is classed as gestagenic (Annex III) and used for a fertility purpose.
* Art. 4(2)(i) and (ii) do not repeat "clearly identified"; identification is required only
  for Art. 4(1) and Art. 5. Veterinary examination is required for every therapeutic
  treatment (Art. 1(2)(b)).
* Art. 5, second paragraph, covers both zootechnical purposes for farm animals; a treatment
  under the veterinarian's responsibility needs no prior examination by him (Art. 1(2)(c)(i)).
* Art. 5, third paragraph: "the first three months" means fewer than three completed months.
* Art. 6(2)(a)(iii): the three indents are cumulative. Art. 6 applies to farm animals only,
  so not to aquaculture sex inversion.
* Derivatives which readily yield the parent compound are treated as the parent substance.
* Art. 11(3) lifts the Art. 11(2) bans for breeding animals with equivalent guarantees, but
  not the List A ban: guarantees at least equivalent to the Directive cannot cover a List A
  substance, which the Directive never allows for food-producing animals.
* Former Art. 5a applies from the entry into force of 2003/74 (14 October 2003) to the day
  before the entry into force of 2008/97 (18 December 2008); "until 14 October 2006" is
  inclusive. National transposition periods are not modelled.
* Art. 8(4): point (a) covers prohibited substances and residues of illegal treatment;
  point (b) covers illegal treatment found under point 2(b) and withdrawal periods (2(c));
  a breach of the restrictions of Arts. 4 and 5 (point 2(d)) is named in neither and is
  left to the national penalties of Art. 14(1).
* "Cows when calving" (Art. 4(2)(ii)): any bovine animal treated for tocolysis at calving;
  the sex of the animal is not modelled, the purpose implies it.
* The category `companion` (an animal kept for no food purpose) is not named in the act; it
  is treated like a breeding animal for the last paragraphs of Arts. 4 and 5.
* Art. 5, second paragraph: where the Member State allows treatment under the
  veterinarian's responsibility, no prior examination is required, even if the
  veterinarian then administers the product himself.
* Whether a product is authorised under Directive 2001/82 (including, after C-448/06, the
  MRL listing of the substance) is an input (`Product.authorised`), not checked here.
-/

namespace EuLaw.Food.Hormones

open EuLaw.Time

/-! ## Annexes II and III: the substances -/

/-- Annexes II and III: the substances, grouped as the Directive names them. -/
inductive Substance where
  /-- Annex II, List A: thyrostatic substances. -/
  | thyrostatic
  /-- Annex II, List A: stilbenes, stilbene derivatives, their salts and esters. -/
  | stilbene
  /-- Annex II, List A: oestradiol 17β and its ester-like derivatives. -/
  | oestradiol
  /-- Annex II, List B: beta-agonists. -/
  | betaAgonist
  /-- Annex III (androgenic); named in Art. 4(1). -/
  | testosterone
  /-- Annex III (gestagenic); named in Art. 4(1). -/
  | progesterone
  /-- Annex III (gestagenic, assumption); named in Art. 4(2)(i). -/
  | allylTrenbolone
  /-- Annex III: other substances having oestrogenic action. -/
  | otherOestrogenic
  /-- Annex III: other substances having androgenic action. -/
  | otherAndrogenic
  /-- Annex III: other substances having gestagenic action. -/
  | otherGestagenic
  /-- A substance in neither Annex (for example an antibiotic). -/
  | unlisted
  deriving DecidableEq, Repr

/-- Annexes II and III: the list on which a substance appears. -/
inductive Listing where
  /-- Annex II, List A: prohibited substances. -/
  | listA
  /-- Annex II, List B: prohibited substances with derogations. -/
  | listB
  /-- Annex III: provisionally prohibited substances. -/
  | annexIII
  /-- Not listed. -/
  | none
  deriving DecidableEq, Repr

/-- Annexes II and III (as replaced by 2008/97 and inserted by 2003/74). -/
def Substance.listing : Substance → Listing
  | .thyrostatic | .stilbene | .oestradiol => .listA
  | .betaAgonist => .listB
  | .testosterone | .progesterone | .allylTrenbolone
  | .otherOestrogenic | .otherAndrogenic | .otherGestagenic => .annexIII
  | .unlisted => .none

/-- Art. 2 and Art. 3: listed in Annex II. -/
def Substance.annexII (s : Substance) : Bool := s.listing == .listA || s.listing == .listB

/-- Art. 3: listed in Annex II or Annex III. -/
def Substance.listed (s : Substance) : Bool := s.listing != .none

/-- Art. 6(2)(a): a hormonal product (oestrogenic, androgenic or gestagenic action). -/
def Substance.hormonal : Substance → Bool
  | .oestradiol | .testosterone | .progesterone | .allylTrenbolone
  | .otherOestrogenic | .otherAndrogenic | .otherGestagenic => true
  | _ => false

/-- Art. 5, first paragraph: oestrogenic (other than oestradiol 17β), androgenic or
    gestagenic action. -/
def Substance.zootechnicalFarm : Substance → Bool
  | .testosterone | .progesterone | .allylTrenbolone
  | .otherOestrogenic | .otherAndrogenic | .otherGestagenic => true
  | _ => false

/-- Art. 5, third paragraph: products having an androgenous action. -/
def Substance.androgenic : Substance → Bool
  | .testosterone | .otherAndrogenic => true
  | _ => false

/-- Annex II, List A: exactly thyrostatics, stilbenes and oestradiol 17β. -/
theorem listA_iff (s : Substance) :
    s.listing = .listA ↔ s = .thyrostatic ∨ s = .stilbene ∨ s = .oestradiol := by
  cases s <;> simp [Substance.listing]

/-- Annex III and Art. 5: oestradiol 17β is excluded from the zootechnical derogation. -/
theorem oestradiol_not_zootechnical : Substance.zootechnicalFarm .oestradiol = false := rfl

/-! ## Art. 1(2): animals, purposes, treatments -/

/-- Art. 1(2)(a): the species relevant to the definition of farm animals, plus aquaculture
    animals and other animals (pets). -/
inductive Species where
  /-- Art. 1(2)(a): bovine species. -/
  | bovine
  /-- Art. 1(2)(a): porcine species. -/
  | porcine
  /-- Art. 1(2)(a): ovine species. -/
  | ovine
  /-- Art. 1(2)(a): caprine species. -/
  | caprine
  /-- Art. 1(2)(a): domestic solipeds (equidae). -/
  | soliped
  /-- Art. 1(2)(a): poultry. -/
  | poultry
  /-- Art. 1(2)(a): rabbits. -/
  | rabbit
  /-- Art. 1(2)(a): wild ruminants. -/
  | wildRuminant
  /-- Art. 1(1), Art. 3(c), Art. 5: aquaculture animals (fish). -/
  | fish
  /-- Any other animal, for example a dog or a cat. -/
  | pet
  deriving DecidableEq, Repr

/-- Art. 1(2)(a): farm animals: domestic animals of the listed species, and wild animals of
    those species and wild ruminants raised on a holding. -/
def isFarmAnimal (sp : Species) (wild raisedOnHolding : Bool) : Bool :=
  match sp with
  | .wildRuminant => raisedOnHolding
  | .fish | .pet => false
  | _ => !wild || raisedOnHolding

/-- A wild ruminant not raised on a holding is not a farm animal (Art. 1(2)(a)). -/
theorem wild_deer_not_farm : isFarmAnimal .wildRuminant true false = false := rfl

/-- Arts. 4 and 5, last paragraphs: the category of the animal (assumption on "production
    animals"). -/
inductive Category where
  /-- A breeding animal during its reproductive life. -/
  | breeding
  /-- Art. 4, last paragraph: a breeding animal at the end of its reproductive life. -/
  | endOfLife
  /-- Art. 5, last paragraph: the same, during the fattening period. -/
  | endOfLifeFattening
  /-- A production (fattening) animal. -/
  | production
  /-- A companion animal kept for no food purpose. -/
  | companion
  deriving DecidableEq, Repr

/-- Art. 4, last paragraph: therapeutic treatment of production animals, including breeding
    animals at the end of their reproductive life, is prohibited. -/
def Category.therapeuticBanned : Category → Bool
  | .production | .endOfLife | .endOfLifeFattening => true
  | _ => false

/-- Art. 5, last paragraph: zootechnical treatment of production animals, including breeding
    animals at the end of their reproductive life during the fattening period, is
    prohibited. -/
def Category.zootechnicalBanned : Category → Bool
  | .production | .endOfLifeFattening => true
  | _ => false

/-- Art. 1(2)(b), (c): the purpose of a treatment. -/
inductive Purpose where
  /-- Art. 1(2)(b): a fertility problem. -/
  | fertility
  /-- Art. 4(1): ovarian dysfunction (a fertility problem). -/
  | ovarianDysfunction
  /-- Art. 1(2)(b): termination of unwanted gestation. -/
  | gestationTermination
  /-- Art. 1(2)(b), Art. 4(2)(ii): tocolysis in cows when calving. -/
  | tocolysisCalving
  /-- Art. 1(2)(b): respiratory problems (beta-agonists). -/
  | respiratory
  /-- Art. 1(2)(b): navicular disease (beta-agonists). -/
  | navicular
  /-- Art. 1(2)(b): laminitis (beta-agonists). -/
  | laminitis
  /-- Art. 1(2)(b): tocolysis in equidae. -/
  | tocolysisEquine
  /-- Art. 1(2)(c)(i): synchronising oestrus. -/
  | oestrusSynchronisation
  /-- Art. 1(2)(c)(i): preparing donors and recipients for embryo implantation. -/
  | embryoTransfer
  /-- Art. 1(2)(c)(ii): sex inversion of aquaculture breeding animals. -/
  | sexInversion
  /-- Growth promotion (fattening), the use the Directive exists to forbid (Art. 8(2)(a)). -/
  | growthPromotion
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2)(b): the hormonal therapeutic purposes (a fertility problem). -/
def Purpose.hormonalTherapeutic : Purpose → Bool
  | .fertility | .ovarianDysfunction | .gestationTermination => true
  | _ => false

/-- Art. 1(2)(b): the beta-agonist purposes in equidae. -/
def Purpose.betaEquine : Purpose → Bool
  | .respiratory | .navicular | .laminitis | .tocolysisEquine => true
  | _ => false

/-- Art. 1(2)(b): therapeutic purposes. -/
def Purpose.therapeutic (p : Purpose) : Bool :=
  p.hormonalTherapeutic || p.betaEquine || p == .tocolysisCalving

/-- Art. 1(2)(c): zootechnical purposes. -/
def Purpose.zootechnical : Purpose → Bool
  | .oestrusSynchronisation | .embryoTransfer | .sexInversion => true
  | _ => false

/-- Growth promotion is neither therapeutic nor zootechnical (Art. 1(2)(b), (c)). -/
theorem growth_not_derogation :
    Purpose.therapeutic .growthPromotion = false ∧ Purpose.zootechnical .growthPromotion = false :=
  ⟨rfl, rfl⟩

/-- Arts. 4 and 5: who administers the product. -/
inductive Administrator where
  /-- The veterinarian himself. -/
  | veterinarian
  /-- Art. 4(2), second subparagraph: under his direct responsibility. -/
  | underDirectResponsibility
  /-- Art. 5, second paragraph: under his responsibility. -/
  | underResponsibility
  /-- The farmer acting alone. -/
  | farmer
  deriving DecidableEq, Repr

/-- Helper for Arts. 4 and 5: direct responsibility includes responsibility. -/
def Administrator.atLeastResponsibility : Administrator → Bool
  | .farmer => false
  | _ => true

/-- Art. 4: the route of administration. -/
inductive Route where
  /-- Art. 4(1), Art. 4(2)(ii): injection. -/
  | injection
  /-- Art. 4(1): vaginal spirals (ovarian dysfunction). -/
  | vaginalSpiral
  /-- Art. 4(1): implants, excluded. -/
  | implant
  /-- Art. 4(2)(i): oral administration. -/
  | oral
  /-- In feed or drinking water (Art. 8(3)(a)). -/
  | feedOrWater
  deriving DecidableEq, Repr

/-- Art. 6: the veterinary medicinal product used. -/
structure Product where
  /-- Art. 4(1), Art. 5, Art. 6(1): authorised under Directive 2001/82 (C-448/06,
      paragraph 45: including the MRL listing). -/
  authorised : Bool
  /-- Art. 6(2)(a)(i): acts as a deposit. -/
  deposit : Bool
  /-- Art. 6(2)(a)(ii), (b): withdrawal period in days after the end of treatment. -/
  withdrawalDays : Nat
  /-- Art. 6(2)(a)(iii), first indent: authorised under rules preceding Regulation 2309/93. -/
  preReg2309 : Bool
  /-- Art. 6(2)(a)(iii), second indent: conditions of use not known. -/
  conditionsUnknown : Bool
  /-- Art. 6(2)(a)(iii), third indent: no reagents or equipment to detect residues. -/
  noDetectionMethod : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the product may be authorised for the substance. -/
def art6Authorisable (s : Substance) (p : Product) : Bool :=
  (!s.hormonal || (!p.deposit && decide (p.withdrawalDays ≤ 15) &&
    !(p.preReg2309 && p.conditionsUnknown && p.noDetectionMethod))) &&
  (!(s == .betaAgonist) || decide (p.withdrawalDays ≤ 28))

/-- Art. 6(2)(a)(ii): an authorisable hormonal product has a withdrawal period of at most
    15 days. -/
theorem art6_hormonal_15 (s : Substance) (p : Product) (hs : s.hormonal = true)
    (h : art6Authorisable s p = true) : p.withdrawalDays ≤ 15 := by
  simp only [art6Authorisable, hs, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq] at h
  rcases h with ⟨h1, _⟩
  rcases h1 with h1 | h1
  · exact absurd h1 (by decide)
  · exact h1.1.2

/-- Art. 6(2)(b): an authorisable beta-agonist product has a withdrawal period of at most
    28 days. -/
theorem art6_beta_28 (p : Product) (h : art6Authorisable .betaAgonist p = true) :
    p.withdrawalDays ≤ 28 := by
  simp only [art6Authorisable, Substance.hormonal, Bool.and_eq_true, Bool.or_eq_true,
    decide_eq_true_eq] at h
  rcases h with ⟨_, h2⟩
  rcases h2 with h2 | h2
  · exact absurd h2 (by decide)
  · exact h2

/-- Art. 1(2)(b), (c), Arts. 4 to 6: one administration to one animal (or group of fish). -/
structure Treatment where
  /-- The substance administered. -/
  substance : Substance
  /-- Art. 1(2)(a): the species. -/
  species : Species
  /-- Art. 1(2)(a): a wild animal. -/
  wild : Bool
  /-- Art. 1(2)(a): raised on a holding. -/
  raisedOnHolding : Bool
  /-- Arts. 4 and 5, last paragraphs: the category of the animal. -/
  category : Category
  /-- Art. 1(2)(b), (c): the purpose. -/
  purpose : Purpose
  /-- Art. 4: the route. -/
  route : Route
  /-- Arts. 4 and 5: who administers. -/
  administrator : Administrator
  /-- Art. 4(1), Art. 5: the animal is clearly identified. -/
  identified : Bool
  /-- Art. 1(2)(b), (c)(i): examined by a veterinarian beforehand. -/
  vetExamined : Bool
  /-- Art. 4(1), (2), Art. 5: registered by the veterinarian responsible. -/
  registered : Bool
  /-- Art. 5, fourth paragraph: non-renewable veterinary prescription. -/
  prescription : Bool
  /-- Art. 4(2)(i): used in accordance with the manufacturer's instructions. -/
  manufacturerInstructions : Bool
  /-- Art. 5, third paragraph: age of the fish in completed months. -/
  ageMonths : Nat
  /-- Art. 6: the product used. -/
  product : Product
  deriving DecidableEq, Repr

/-- Art. 1(2)(a): the treated animal is a farm animal. -/
def Treatment.farm (t : Treatment) : Bool := isFarmAnimal t.species t.wild t.raisedOnHolding

/-- Arts. 4 and 5: "Member States may authorise": the derogations each Member State has
    adopted. -/
structure Options where
  /-- Art. 4(1). -/
  therapeutic1 : Bool
  /-- Art. 4(2)(i). -/
  therapeutic2i : Bool
  /-- Art. 4(2)(ii). -/
  therapeutic2ii : Bool
  /-- Art. 5, first and third paragraphs. -/
  zootechnical : Bool
  /-- Art. 5, second paragraph: treatment under the veterinarian's responsibility. -/
  delegation : Bool
  deriving DecidableEq, Repr

/-- Arts. 4 and 5: a Member State that uses every derogation. -/
def Options.all : Options := ⟨true, true, true, true, true⟩

/-- Arts. 4 and 5: a Member State that uses none. -/
def Options.none : Options := ⟨false, false, false, false, false⟩

/-! ## Arts. 4 and 5: the derogations -/

/-- Art. 4(1): testosterone or progesterone for therapeutic purposes, by the veterinarian,
    by injection or (ovarian dysfunction) vaginal spirals, not by implant, to clearly
    identified farm animals, registered; not for production animals (last paragraph). -/
def art4_1 (o : Options) (t : Treatment) : Bool :=
  o.therapeutic1 &&
  (t.substance == .testosterone || t.substance == .progesterone) &&
  t.farm && t.purpose.hormonalTherapeutic && t.vetExamined &&
  t.administrator == .veterinarian &&
  (t.route == .injection || (t.route == .vaginalSpiral && t.purpose == .ovarianDysfunction)) &&
  t.identified && t.registered && t.product.authorised &&
  !t.category.therapeuticBanned && art6Authorisable t.substance t.product

/-- Art. 4(2)(i): allyl trenbolone orally, or beta-agonists, to equidae, per the
    manufacturer's instructions, by the veterinarian or under his direct responsibility,
    registered; not for production animals (last paragraph). -/
def art4_2i (o : Options) (t : Treatment) : Bool :=
  o.therapeutic2i && t.species == .soliped && t.farm &&
  ((t.substance == .allylTrenbolone && t.route == .oral && t.purpose.hormonalTherapeutic) ||
    (t.substance == .betaAgonist && t.purpose.betaEquine)) &&
  t.manufacturerInstructions && t.vetExamined &&
  (t.administrator == .veterinarian || t.administrator == .underDirectResponsibility) &&
  t.registered && t.product.authorised &&
  !t.category.therapeuticBanned && art6Authorisable t.substance t.product

/-- Art. 4(2)(ii): beta-agonists by injection to induce tocolysis in cows when calving, by
    the veterinarian, registered; allowed even for production animals ("without prejudice to
    the first subparagraph of point 2(ii)"). -/
def art4_2ii (o : Options) (t : Treatment) : Bool :=
  o.therapeutic2ii && t.substance == .betaAgonist && t.species == .bovine && t.farm &&
  t.purpose == .tocolysisCalving && t.route == .injection && t.vetExamined &&
  t.administrator == .veterinarian && t.registered && t.product.authorised &&
  art6Authorisable t.substance t.product

/-- Art. 5, first, second and fourth paragraphs: zootechnical treatment of identified farm
    animals with oestrogenic (not oestradiol 17β), androgenic or gestagenic products, by the
    veterinarian after examination or, where allowed, under his responsibility, on a
    non-renewable prescription, recorded; not for production animals (last paragraph). -/
def art5Farm (o : Options) (t : Treatment) : Bool :=
  o.zootechnical && t.substance.zootechnicalFarm && t.farm &&
  (t.purpose == .oestrusSynchronisation || t.purpose == .embryoTransfer) &&
  ((t.administrator == .veterinarian && t.vetExamined) ||
    (o.delegation && t.administrator.atLeastResponsibility)) &&
  t.identified && t.registered && t.prescription && t.product.authorised &&
  !t.category.zootechnicalBanned && art6Authorisable t.substance t.product

/-- Art. 5, third and fourth paragraphs, Art. 1(2)(c)(ii): young fish in their first three
    months, sex inversion, androgenic products, on a prescription and under the
    veterinarian's responsibility. -/
def art5Fish (o : Options) (t : Treatment) : Bool :=
  o.zootechnical && t.species == .fish && t.substance.androgenic &&
  t.purpose == .sexInversion && decide (t.ageMonths < 3) && t.prescription &&
  t.administrator.atLeastResponsibility && t.product.authorised &&
  !t.category.zootechnicalBanned

/-- Arts. 4 and 5: the treatment is covered by a derogation the Member State has adopted. -/
def authorised (o : Options) (t : Treatment) : Bool :=
  art4_1 o t || art4_2i o t || art4_2ii o t || art5Farm o t || art5Fish o t

/-- Arts. 4 and 5: a derogation applies only where the Member State has adopted it. -/
theorem none_authorises_nothing (t : Treatment) : authorised .none t = false := by
  simp [authorised, art4_1, art4_2i, art4_2ii, art5Farm, art5Fish, Options.none]

/-- Arts. 4 and 5 with Art. 1(2)(b), (c): every authorised treatment has a therapeutic or
    zootechnical purpose. -/
theorem authorised_purpose (o : Options) (t : Treatment) (h : authorised o t = true) :
    t.purpose.therapeutic = true ∨ t.purpose.zootechnical = true := by
  cases hp : t.purpose <;>
    simp_all [authorised, art4_1, art4_2i, art4_2ii, art5Farm, art5Fish,
      Purpose.therapeutic, Purpose.zootechnical, Purpose.hormonalTherapeutic, Purpose.betaEquine]

/-- Arts. 4 and 5: no derogation ever allows a growth-promotion purpose, whatever the
    Member State has adopted. -/
theorem no_growth_promotion (o : Options) (t : Treatment) (h : authorised o t = true) :
    t.purpose ≠ .growthPromotion := by
  intro hp
  rcases authorised_purpose o t h with h1 | h1 <;> simp [hp] at h1 <;> contradiction

/-- Annex II, List A with Arts. 4 and 5: no List A substance (thyrostatics, stilbenes,
    oestradiol 17β) is ever authorised. -/
theorem listA_never (o : Options) (t : Treatment) (hA : t.substance.listing = .listA) :
    authorised o t = false := by
  rcases (listA_iff _).1 hA with hs | hs | hs <;>
    simp [authorised, art4_1, art4_2i, art4_2ii, art5Farm, art5Fish, hs,
      Substance.zootechnicalFarm, Substance.androgenic]

/-- Arts. 4 and 5, last paragraphs: a production animal may receive only beta-agonists by
    injection for tocolysis at calving (Art. 4(2)(ii)). -/
theorem production_only_tocolysis (o : Options) (t : Treatment) (hc : t.category = .production)
    (h : authorised o t = true) :
    t.substance = .betaAgonist ∧ t.purpose = .tocolysisCalving ∧ t.route = .injection := by
  simp [authorised, art4_1, art4_2i, art4_2ii, art5Farm, art5Fish, hc,
    Category.therapeuticBanned, Category.zootechnicalBanned] at h
  simp_all

/-- Art. 4(1): an implant is never an allowed route for the Art. 4(1) hormones. -/
theorem art4_1_no_implant (o : Options) (t : Treatment) (hr : t.route = .implant) :
    art4_1 o t = false := by
  simp [art4_1, hr]

/-- Arts. 4 and 5: a farmer acting alone never administers a derogated product. -/
theorem farmer_never (o : Options) (t : Treatment) (ha : t.administrator = .farmer) :
    authorised o t = false := by
  simp [authorised, art4_1, art4_2i, art4_2ii, art5Farm, art5Fish, ha,
    Administrator.atLeastResponsibility]

/-- Art. 4(1) with Art. 6(2)(a)(ii): an Art. 4(1) treatment uses a product with a
    withdrawal period of at most 15 days. -/
theorem art4_1_withdrawal (o : Options) (t : Treatment) (h : art4_1 o t = true) :
    t.product.withdrawalDays ≤ 15 := by
  have hs : t.substance.hormonal = true := by
    simp only [art4_1, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
    rcases h.1.1.1.1.1.1.1.1.1.1.2 with hs | hs <;> simp [hs, Substance.hormonal]
  have h6 : art6Authorisable t.substance t.product = true := by
    simp only [art4_1, Bool.and_eq_true] at h
    exact h.2
  exact art6_hormonal_15 _ _ hs h6

/-! ## Non-vacuity witnesses and counterexamples for the therapeutic exception -/

/-- Art. 6: a compliant product with a 3-day withdrawal period. -/
def goodProduct : Product :=
  { authorised := true, deposit := false, withdrawalDays := 3, preReg2309 := false,
    conditionsUnknown := false, noDetectionMethod := false }

/-- Art. 4(1): a veterinarian injects progesterone into an identified breeding cow with a
    fertility problem. -/
def progesteroneCow : Treatment :=
  { substance := .progesterone, species := .bovine, wild := false, raisedOnHolding := true,
    category := .breeding, purpose := .fertility, route := .injection,
    administrator := .veterinarian, identified := true, vetExamined := true,
    registered := true, prescription := true, manufacturerInstructions := true,
    ageMonths := 40, product := goodProduct }

/-- Art. 4(1): the witness is authorised. -/
theorem progesteroneCow_ok : authorised .all progesteroneCow = true := by decide

/-- Art. 4(1): the same hormone by implant is not authorised. -/
theorem implant_counterexample :
    authorised .all { progesteroneCow with route := .implant } = false := by decide

/-- Art. 4(1): the same treatment by the farmer is not authorised. -/
theorem farmer_counterexample :
    authorised .all { progesteroneCow with administrator := .farmer } = false := by decide

/-- Art. 4, last paragraph: the same treatment of a fattening animal is not authorised. -/
theorem production_counterexample :
    authorised .all { progesteroneCow with category := .production } = false := by decide

/-- Art. 4, last paragraph: nor of a cull cow at the end of its reproductive life. -/
theorem endOfLife_counterexample :
    authorised .all { progesteroneCow with category := .endOfLife } = false := by decide

/-- Art. 4(1): an animal not clearly identified may not be treated. -/
theorem unidentified_counterexample :
    authorised .all { progesteroneCow with identified := false } = false := by decide

/-- Art. 6(2)(a)(ii): a 20-day withdrawal period bars the product. -/
theorem withdrawal_counterexample :
    authorised .all { progesteroneCow with product := { goodProduct with withdrawalDays := 20 } } = false := by
  decide

/-- Art. 6(2)(a)(i): a deposit product is barred. -/
theorem deposit_counterexample :
    authorised .all { progesteroneCow with product := { goodProduct with deposit := true } } = false := by
  decide

/-- Art. 1(2)(b) names respiratory problems, but Art. 4(2) reaches only equidae: a
    beta-agonist for a calf's respiratory problem is not authorised. -/
def betaCalf : Treatment :=
  { progesteroneCow with substance := .betaAgonist, purpose := .respiratory }

/-- Art. 4(2): the calf counterexample. -/
theorem betaCalf_counterexample : authorised .all betaCalf = false := by decide

/-- Art. 4(2)(i): the same treatment of a horse is authorised. -/
theorem betaHorse_ok : authorised .all { betaCalf with species := .soliped } = true := by decide

/-- Art. 4(1) after Directive 2003/74 (and Art. 5a deleted by 2008/97): oestradiol 17β for
    a fertility problem of a breeding cow is not authorised. -/
theorem oestradiol_counterexample :
    authorised .all { progesteroneCow with substance := .oestradiol } = false := by decide

/-- Art. 1(2)(b) with Arts. 4 to 6: a therapeutic purpose is not sufficient. -/
theorem therapeutic_not_sufficient :
    ∃ t, t.purpose.therapeutic = true ∧ authorised .all t = false :=
  ⟨{ progesteroneCow with route := .implant }, rfl, by decide⟩

/-- Art. 4(2)(ii): tocolysis at calving is authorised even in a fattening cow. -/
def tocolysisCow : Treatment :=
  { progesteroneCow with
    substance := .betaAgonist
    purpose := .tocolysisCalving
    category := .production
    identified := false }

/-- Art. 4(2)(ii): the tocolysis witness. -/
theorem tocolysisCow_ok : authorised .all tocolysisCow = true := by decide

/-! ## Arts. 2 and 3: the prohibitions -/

/-- Art. 2: placing an Annex II substance on the market for administering to animals whose
    meat or products are intended for human consumption is prohibited unless for an
    Art. 4(2) purpose. -/
def art2Prohibited (s : Substance) (foodAnimal : Bool) (p : Purpose) : Bool :=
  s.annexII && foodAnimal &&
  !(s == .betaAgonist && (p.betaEquine || p == .tocolysisCalving))

/-- Art. 2 (as replaced by 2008/97): a thyrostatic for a cat is not caught. -/
theorem art2_pets (p : Purpose) : art2Prohibited .thyrostatic false p = false := rfl

/-- Art. 2: List A substances for food-producing animals are always caught. -/
theorem art2_listA (s : Substance) (hA : s.listing = .listA) (p : Purpose) :
    art2Prohibited s true p = true := by
  rcases (listA_iff _).1 hA with hs | hs | hs <;> subst hs <;> rfl

/-- Art. 3(a): administering an Annex II or Annex III substance to a farm or aquaculture
    animal is prohibited unless a derogation of Art. 4 or 5 applies. -/
def administeringProhibited (o : Options) (t : Treatment) : Bool :=
  t.substance.listed && (t.farm || t.species == .fish) && !authorised o t

/-- Art. 3(a): administering a listed substance to a farm animal for growth promotion is
    always prohibited. -/
theorem growth_promotion_prohibited (o : Options) (t : Treatment)
    (hl : t.substance.listed = true) (hf : t.farm = true) (hp : t.purpose = .growthPromotion) :
    administeringProhibited o t = true := by
  have : authorised o t = false := by
    cases h : authorised o t
    · rfl
    · exact absurd hp (no_growth_promotion o t h)
  simp [administeringProhibited, hl, hf, this]

/-- Art. 3(b), (d), (e): the facts about a farm animal containing a substance. -/
structure AnimalFacts where
  /-- Art. 3(b): contains an Annex II or III substance, or its presence is established. -/
  containsListed : Bool
  /-- Art. 3(b): proof that it was treated under Art. 4 or 5 (or Art. 14a). -/
  lawfullyTreated : Bool
  /-- Art. 3(b), first indent: held under official control. -/
  officialControl : Bool
  deriving DecidableEq, Repr

/-- Art. 3(b), first indent: holding on a farm is prohibited except under official
    control. -/
def holdingProhibited (a : AnimalFacts) : Bool :=
  a.containsListed && !a.lawfullyTreated && !a.officialControl

/-- Art. 3(b), second indent, (d), (e): placing on the market, slaughter for human
    consumption, placing the meat on the market and processing it are prohibited. -/
def marketingProhibited (a : AnimalFacts) : Bool := a.containsListed && !a.lawfullyTreated

/-- Art. 3(b): official control lifts the holding ban but not the marketing ban. -/
theorem official_control_not_marketing :
    holdingProhibited ⟨true, false, true⟩ = false ∧ marketingProhibited ⟨true, false, true⟩ = true :=
  ⟨rfl, rfl⟩

/-- Art. 3(c): placing treated aquaculture animals or their products on the market for human
    consumption is prohibited (unless treated under Art. 5). -/
def aquacultureMarketingProhibited (administered lawfullyTreated : Bool) : Bool :=
  administered && !lawfullyTreated

/-- Art. 4(2), third subparagraph: farmers may not hold beta-agonist products usable for
    inducing tocolysis. -/
def farmerHoldingProhibited (isFarmer : Bool) (s : Substance) (tocolysisUsable : Bool) : Bool :=
  isFarmer && s == .betaAgonist && tocolysisUsable

/-! ## Art. 7: trade and meat of treated animals -/

/-- Art. 7(2): the withdrawal period ends `withdrawalDays` after the end of treatment. -/
def withdrawalEnd (treatmentEnd : Date) (withdrawalDays : Nat) : Date :=
  treatmentEnd.addDays withdrawalDays

/-- Art. 7(2): meat of an animal treated under the derogations may be placed on the market
    only if the product met Art. 6 and the withdrawal period was observed before slaughter. -/
def art7MeatAllowed (art6Ok : Bool) (treatmentEnd slaughter : Date) (withdrawalDays : Nat) :
    Bool :=
  art6Ok && decide (withdrawalEnd treatmentEnd withdrawalDays ≤ slaughter)

/-- Art. 7(2): a later slaughter never turns an allowed carcass into a forbidden one. -/
theorem art7_mono (ok : Bool) (e s₁ s₂ : Date) (w : Nat) (hs : s₁ ≤ s₂)
    (h : art7MeatAllowed ok e s₁ w = true) : art7MeatAllowed ok e s₂ w = true := by
  simp only [art7MeatAllowed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  show (withdrawalEnd e w).toDays ≤ s₂.toDays
  have : (withdrawalEnd e w).toDays ≤ s₁.toDays := h2
  have : s₁.toDays ≤ s₂.toDays := hs
  omega

/-- Art. 7(1), first subparagraph: a Member State may authorise trade in breeding animals
    (or breeding animals at the end of their reproductive life) treated under Art. 4 or 5
    during that period, and the Community stamp on their meat where the conditions of
    Arts. 4 and 5 and the withdrawal periods of the marketing authorisation are met. -/
def breedingTradeAndStamp (msAllows : Bool) (c : Category) (derogationMet withdrawalMet : Bool) :
    Bool :=
  msAllows && (c == .breeding || c == .endOfLife || c == .endOfLifeFattening) &&
  derogationMet && withdrawalMet

/-- Art. 7(1), first subparagraph: never for a production animal. -/
theorem breedingTrade_not_production (b d w : Bool) :
    breedingTradeAndStamp b .production d w = false := by
  cases b <;> rfl

/-- Art. 7(1), second subparagraph: a high-value horse treated under Art. 4 may be traded
    before the end of the withdrawal period if the conditions of administration are met and
    the type and date of treatment are on its passport. -/
def horseEarlyTrade (highValue conditionsMet onPassport : Bool) : Bool :=
  highValue && conditionsMet && onPassport

/-- Art. 7(1) and (2): early trade of a horse does not allow its meat before the end of the
    withdrawal period. -/
theorem horse_trade_not_meat (e s : Date) (w : Nat) (hs : s < withdrawalEnd e w) :
    horseEarlyTrade true true true = true ∧ art7MeatAllowed true e s w = false := by
  refine ⟨rfl, ?_⟩
  have : ¬ (withdrawalEnd e w ≤ s) := by
    intro h
    have h1 : (withdrawalEnd e w).toDays ≤ s.toDays := h
    have h2 : s.toDays < (withdrawalEnd e w).toDays := hs
    omega
  simp [art7MeatAllowed, this]

/-- Art. 7(2) with Art. 14 of Regulation 178/2002: meat must pass both the hormone rules and
    the general food safety requirement. -/
def meatMayBePlaced (safety : GeneralFoodLaw.SafetyAssessment) (hormoneRulesMet : Bool) :
    Bool :=
  GeneralFoodLaw.mayBePlacedOnMarket safety && hormoneRulesMet

/-- Helper for Art. 7(2): the combined test implies the Regulation 178/2002 test. -/
theorem meat_implies_gfl (a : GeneralFoodLaw.SafetyAssessment) (b : Bool)
    (h : meatMayBePlaced a b = true) : GeneralFoodLaw.mayBePlacedOnMarket a = true := by
  simp only [meatMayBePlaced, Bool.and_eq_true] at h
  exact h.1

/-- Helper for Art. 7(2): safe food may still be barred by the hormone rules. -/
theorem safe_but_barred : meatMayBePlaced ⟨false, false⟩ false = false := rfl

/-! ## Art. 8: controls -/

/-- Art. 8(2): what an unannounced official check finds. -/
inductive Finding where
  /-- Art. 8(2)(a): possession or presence of prohibited substances for fattening. -/
  | prohibitedSubstance
  /-- Art. 8(4)(a): residues of substances whose administering is illegal treatment. -/
  | residuesOfIllegalTreatment
  /-- Art. 8(2)(b): illegal treatment (Art. 1(2)(d)). -/
  | illegalTreatment
  /-- Art. 8(2)(c): withdrawal periods of Art. 6 not observed. -/
  | withdrawalNotObserved
  /-- Art. 8(2)(d): restrictions of Arts. 4 and 5 not observed. -/
  | restrictionBreached
  deriving DecidableEq, Repr

/-- Art. 8(4): the consequence of a finding. -/
inductive Consequence where
  /-- Art. 8(4)(a): confiscation and official supervision of the animals or meat until the
      penalties are applied. -/
  | confiscateAndSupervise
  /-- Art. 8(4)(b): appropriate measures consistent with the gravity. -/
  | proportionateMeasures
  /-- No measure under Art. 8(4) (national penalties under Art. 14(1) remain). -/
  | nationalPenalties
  deriving DecidableEq, Repr

/-- Art. 8(4): consequences. Point (a): prohibited substances or products present, or
    residues of illegally administered substances; point (b): failure to comply with points
    2(b) (illegal treatment) and (c) (withdrawal periods). Point 2(d) is named in neither
    point and is left to national penalties (Art. 14(1)). -/
def consequence : Finding → Consequence
  | .prohibitedSubstance | .residuesOfIllegalTreatment => .confiscateAndSupervise
  | .illegalTreatment | .withdrawalNotObserved => .proportionateMeasures
  | .restrictionBreached => .nationalPenalties

/-- Art. 8(1): possession of the substances of Arts. 2 and 3 is restricted to persons
    authorised by national law (Art. 68 of Directive 2001/82). -/
def possessionLawful (s : Substance) (authorisedPerson : Bool) : Bool :=
  !s.listed || authorisedPerson

/-! ## Art. 9: registers of undertakings -/

/-- Art. 9: what an undertaking does with the substances. -/
inductive UndertakingKind where
  /-- Buys or produces the substances. -/
  | buyerOrProducer
  /-- Is authorised to market them. -/
  | marketer
  /-- Buys or produces medicinal products from them. -/
  | medicineMaker
  /-- None of these. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 9: thyrostatic, oestrogenic, androgenic or gestagenic substances and
    beta-agonists. -/
def Substance.art9 (s : Substance) : Bool := s.listed

/-- Art. 9: the undertaking must keep a chronological register of quantities and
    counterparties, available to the competent authority. -/
def mustKeepRegister (k : UndertakingKind) (s : Substance) : Bool :=
  k != .unrelated && s.art9

/-! ## Art. 10: mutual assistance -/

/-- Art. 10: where checks show non-compliance in the country of origin, the competent
    authority has recourse to Directive 89/608. -/
def mutualAssistance (nonComplianceInOrigin : Bool) : Bool := nonComplianceInOrigin

/-! ## Art. 11: third countries -/

/-- Art. 11(1) (as replaced by 2008/97): a third country authorising stilbenes or
    thyrostatics for food-producing animals may not be listed. -/
def mayBeListed (authorisesStilbenesOrThyrostatics : Bool) : Bool :=
  !authorisesStilbenesOrThyrostatics

/-- Art. 11(2), (3): an import of farm or aquaculture animals or their meat. -/
structure Import where
  /-- Art. 11(1): from a listed third country. -/
  listedCountry : Bool
  /-- The substances administered to the animals. -/
  administered : List Substance
  /-- Art. 11(2)(a)(ii): administered under Arts. 4, 5 and 7. -/
  compliant : Bool
  /-- Art. 11(2)(a)(ii): withdrawal periods of international recommendations observed. -/
  intlWithdrawal : Bool
  /-- Art. 11(3): breeding animals, breeding animals at the end of reproductive life, or
      their meat. -/
  breeding : Bool
  /-- Art. 11(3): guarantees at least equivalent, established under Directive 96/23. -/
  equivalentGuarantees : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2)(a)(i): a List A substance was administered. -/
def Import.listA (i : Import) : Bool := i.administered.any (·.listing == .listA)

/-- Art. 11(2)(a)(ii): a List B or Annex III substance was administered. -/
def Import.listBorIII (i : Import) : Bool :=
  i.administered.any (fun s => s.listing == .listB || s.listing == .annexIII)

/-- Art. 11(2)(a)(ii): the List B and Annex III limb. -/
def Import.listBorIIIBarred (i : Import) : Bool :=
  i.listBorIII && !(i.compliant && i.intlWithdrawal)

/-- Art. 11(1) to (3): the import may take place (assumption: Art. 11(3) does not lift the
    List A ban). -/
def importAllowed (i : Import) : Bool :=
  i.listedCountry && !i.listA &&
  (!i.listBorIIIBarred || (i.breeding && i.equivalentGuarantees))

/-- Art. 11(2)(a)(i): an animal given a List A substance is never imported. -/
theorem import_listA (i : Import) (h : i.listA = true) : importAllowed i = false := by
  simp [importAllowed, h]

/-- Art. 11(1): no import from an unlisted country. -/
theorem import_unlisted (i : Import) (h : i.listedCountry = false) : importAllowed i = false := by
  simp [importAllowed, h]

/-! ## Art. 14a and former Art. 5a: oestradiol 17β over time -/

/-- Art. 14a: the cut-off date, 14 October 2004. -/
def art14aCutoff : Date := ⟨2004, 10, 14⟩

/-- Art. 14a: an animal certified to have received oestradiol 17β for therapeutic or
    zootechnical purposes before 14 October 2004 follows the Art. 4(1) and Art. 5 regime. -/
def art14aLegacy (treated : Date) (certified therapeuticOrZootechnical : Bool) : Bool :=
  certified && therapeuticOrZootechnical && decide (treated < art14aCutoff)

/-- Art. 14a: a treatment on 14 October 2004 itself is too late. -/
theorem art14a_cutoff_excluded : art14aLegacy ⟨2004, 10, 14⟩ true true = false := by decide

/-- Former Art. 5a (Directive 2003/74): the oestradiol 17β uses. -/
inductive OestradiolUse where
  /-- Former Art. 5a(1): foetus maceration or mummification in cattle. -/
  | foetusMaceration
  /-- Former Art. 5a(1): pyometra in cattle. -/
  | pyometra
  /-- Former Art. 5a(2): oestrus induction in cattle, horses, sheep or goats. -/
  | oestrusInduction
  deriving DecidableEq, Repr

/-- Directive 2003/74, Art. 3: in force on the day of publication, 14 October 2003. -/
def dir2003_74InForce : Date := ⟨2003, 10, 14⟩

/-- Art. 11b and former Art. 5a: Directive 2008/97 was published on 28 November 2008. -/
def dir2008_97Published : Date := ⟨2008, 11, 28⟩

/-- Directive 2008/97, Art. 3: in force on the 20th day following publication. -/
def dir2008_97InForce : Date := Institutions.OfficialJournal.entryIntoForce dir2008_97Published none

/-- Art. 11b and former Art. 5a: Directive 2008/97 is in force on 18 December 2008, the date
    of the consolidated version. -/
theorem dir2008_97_inForce : dir2008_97InForce = ⟨2008, 12, 18⟩ := by decide

/-- Former Art. 5a(2): the oestrus induction use ended on 14 October 2006. -/
def art5aOestrusEnd : Date := ⟨2006, 10, 14⟩

/-- Former Art. 5a: the use was open on date `d` under the text then in force. -/
def oestradiolUseOpen (d : Date) : OestradiolUse → Bool
  | .oestrusInduction => decide (dir2003_74InForce ≤ d) && decide (d ≤ art5aOestrusEnd)
  | _ => decide (dir2003_74InForce ≤ d) && decide (d < dir2008_97InForce)

/-- Directive 2008/97 (recital 7 to 10, Art. 11b "complete ban"): from its entry into force
    no oestradiol 17β use remains. -/
theorem oestradiol_closed (d : Date) (hd : dir2008_97InForce ≤ d) (u : OestradiolUse) :
    oestradiolUseOpen d u = false := by
  have h1 : dir2008_97InForce.toDays ≤ d.toDays := hd
  have h2 : art5aOestrusEnd.toDays < dir2008_97InForce.toDays := by decide
  cases u <;> simp only [oestradiolUseOpen, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  · right; intro h; exact absurd (Nat.lt_of_lt_of_le h h1) (Nat.lt_irrefl _)
  · right; intro h; exact absurd (Nat.lt_of_lt_of_le h h1) (Nat.lt_irrefl _)
  · right; intro h
    have h3 : d.toDays ≤ art5aOestrusEnd.toDays := h
    omega

/-! ## Arts. 13 to 15: dates -/

/-- Art. 15: published in OJ L 125 of 23 May 1996. -/
def published : Date := ⟨1996, 5, 23⟩

/-- Art. 15: in force on the day of publication. -/
theorem entry_into_force :
    Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication) = ⟨1996, 5, 23⟩ :=
  by decide

/-- Art. 13(1): Directives 81/602, 88/146 and 88/299 repealed from 1 July 1997; Art. 14(1):
    national measures in force on 1 July 1997. -/
def repealAndTransposition : Date := ⟨1997, 7, 1⟩

/-- Arts. 13 to 15: the repeal follows entry into force. -/
theorem entry_before_repeal : published < repealAndTransposition := by decide

end EuLaw.Food.Hormones
