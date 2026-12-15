import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1007/2009 on trade in seal products

ELI: http://data.europa.eu/eli/reg/2009/1007/oj (OJ L 286, 31.10.2009, p. 36).

Version used: consolidated text 02009R1007-20151018, which includes the only amending act
recorded by CELLAR, Regulation (EU) 2015/1775 (OJ L 262, 7.10.2015, p. 1). The text of
2015/1775 was also read on CELLAR in this run: it inserts Art. 2(4a), replaces Art. 3, inserts
Arts. 4a and 5a, amends Art. 5 and replaces Art. 7 (markers M1 in the consolidated text); its
Art. 3 says that it enters into force on the third day following publication and applies from
18 October 2015; its Art. 2 repeals Regulation (EU) No 737/2010 from the date of application of
the implementing act under the new Art. 3(4).

## Checked figures and rules

* Art. 1: harmonised rules on the placing on the market of seal products.
* Art. 2(1)-(2): "seal" covers all pinnipeds (Phocidae, Otariidae, Odobenidae); "seal product"
  is any product, processed or not, derived or obtained from seals.
* Art. 2(3): "placing on the market" is introducing onto the Union market, making available to
  third parties, in exchange for payment (all three elements).
* Art. 2(4), (4a): "Inuit" and "other indigenous communities" (the latter inserted by 2015/1775);
  membership of a community is an input.
* Art. 3(1) (as replaced by 2015/1775): placing on the market is allowed only where the products
  result from hunts conducted by Inuit or other indigenous communities and all of the following
  are fulfilled: (a) the hunt has traditionally been conducted by the community; (b) it is
  conducted for and contributes to the subsistence of the community, and is not conducted
  primarily for commercial reasons; (c) it is conducted with due regard to animal welfare. For
  imported products the conditions apply at the time or point of import.
* Art. 3(1a): at the time of placing on the market the product is accompanied by an attesting
  document issued by a body recognised by the Commission. Note: the attesting document is in
  Art. 3(1a); Art. 3(4) only empowers the Commission to adopt implementing acts on recognised
  bodies and on attesting documents (the brief placed it in Art. 3(4)).
* Art. 3(2): by way of derogation, import is also allowed where it is occasional and consists
  exclusively of goods for the personal use of travellers or their families, the nature and
  quantity not indicating commercial reasons. This derogation concerns import only, not placing
  on the market.
* Art. 3(5): on evidence that a hunt is conducted primarily for commercial reasons, delegated
  acts may prohibit, or limit the quantity of, products of that hunt placed on the market.
* Removal of the marine resource management exception: the original Art. 3(2)(b), quoted in
  C-583/11 P, paragraph 4 (read in this run), allowed by-products of hunting regulated by
  national law and conducted for the sole purpose of the sustainable management of marine
  resources, on a non-profit basis, nature and quantity not indicating commercial reasons.
  2015/1775 replaced Art. 3 without that exception (recital 4 of 2015/1775: "that exception
  should no longer be provided for"). The original Art. 3(1) required only that the hunt be
  traditionally conducted by Inuit or other indigenous communities and contribute to their
  subsistence, with no animal-welfare or "not primarily commercial" condition.
* Art. 4: Member States shall not impede the placing on the market of compliant seal products.
* Art. 4a(2): delegation for five years from 10 October 2015, report not later than nine months
  before the end of the period, tacit extension for identical periods unless the Parliament or
  the Council opposes not later than three months before the end of each period.
* Art. 4a(5): a delegated act enters into force only if no objection is expressed within two
  months of notification (extended by two months at the initiative of either institution), or
  earlier if both inform the Commission that they will not object.
* Art. 6: penalties notified to the Commission by 20 August 2010.
* Art. 7(1)-(2) (as replaced by 2015/1775): Member States report by 31 December 2018 and every
  four years thereafter; the Commission reports within 12 months of the end of each reporting
  period, the first report by 31 December 2019.
* Art. 8: entry into force on the 20th day following publication (31.10.2009, so 20.11.2009);
  Art. 3 applies from 20 August 2010.

## Case law (read on CELLAR in this run)

* C-583/11 P Inuit Tapiriit Kanatami v Parliament and Council (3 October 2013, Grand Chamber):
  appeal against the General Court order in T-18/10 (action against this Regulation held
  inadmissible, the Regulation being a legislative act and not a "regulatory act" under the
  fourth paragraph of Art. 263 TFEU) dismissed. The judgment quotes the original Art. 3 used
  here for the pre-2015 regime.
* C-398/13 P Inuit Tapiriit Kanatami v Commission (3 September 2015): appeal against the
  General Court judgment upholding implementing Regulation 737/2010 dismissed; the Court held
  that the General Court was right that differences between national rules justified recourse
  to Art. 95 EC for this Regulation (paragraphs 128 to 136 and 155 to 159).

Neither judgment changes the conditions modelled here; they are cited for context only.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

* The Art. 3(1) conditions (traditional hunt, subsistence, not primarily commercial, animal
  welfare) and the community status are Boolean inputs: they are qualitative assessments.
* An import outside the travellers' derogation is lawful under this Regulation only if the
  product meets the conditions for placing on the market (Art. 3(1), second subparagraph: the
  conditions apply at the time or point of import), including the attesting document.
* A delegated act under Art. 3(5) is an input (none, a prohibition, or a quantity limit for the
  hunt); a quantity limit is respected when the quantity already placed plus the new quantity
  does not exceed it.
* Before 20 August 2010 Art. 3 did not apply and the Regulation set no condition; from 20 August
  2010 to 17 October 2015 the original Art. 3 applies; from 18 October 2015 the amended Art. 3.
  For the original regime only the substantive conditions are modelled (no document rule).
* "Five years from 10 October 2015" ends on 10 October 2020 (same date, Reg 1182/71 Art. 3(2)(c));
  the report and opposition deadlines are counted back with `addMonths` (51 and 57 months).
* The two-month objection period of Art. 4a(5) is computed with Reg 1182/71 (`periodEnd`); the
  act can enter into force on the day after that period, or on the day both institutions
  declared they would not object, if earlier.
* The Commission reporting period ends on the date of the Member States' report deadline, so the
  Commission deadline is 31 December of the following year (consistent with the first report).
* Art. 3(3) (the application of paragraphs 1 and 2 must not undermine the objective), Art. 3(4)
  and 3(6) (implementing acts), Art. 5 (committee) and Art. 5a (information) are not modelled
  beyond citation; the implementing regulation adopted under Art. 3(4) was not read.
-/

namespace EuLaw.Trade.SealProducts

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1): the three families of pinnipeds. -/
inductive PinnipedFamily where
  | phocidae
  | otariidae
  | odobenidae
  deriving DecidableEq, Repr

/-- Art. 2(1)-(2): the animal a product derives from. -/
inductive Origin where
  /-- A specimen of a pinniped species. -/
  | pinniped (f : PinnipedFamily)
  /-- Any other animal. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)-(2): a product derived or obtained from a seal is a seal product. -/
def isSealProduct : Origin → Bool
  | .pinniped _ => true
  | .other => false

/-- Art. 2(1): every pinniped family is a seal. -/
theorem every_pinniped_is_seal (f : PinnipedFamily) : isSealProduct (.pinniped f) = true := rfl

/-- Art. 2(3): the elements of a supply. -/
structure Supply where
  /-- Introduced onto the Union market. -/
  ontoUnionMarket : Bool
  /-- Made available to third parties. -/
  toThirdParties : Bool
  /-- In exchange for payment. -/
  forPayment : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3): "placing on the market" requires all three elements. -/
def isPlacingOnMarket (s : Supply) : Bool := s.ontoUnionMarket && s.toThirdParties && s.forPayment

/-- Art. 2(3): a free supply (a gift) is not placing on the market. -/
theorem gift_not_placing (s : Supply) (h : s.forPayment = false) : isPlacingOnMarket s = false := by
  simp [isPlacingOnMarket, h]

/-- Art. 1 and 2(3): Art. 3(1) governs a supply only if it is a placing on the market of a seal
    product. -/
def governedByArt3_1 (o : Origin) (s : Supply) : Bool := isSealProduct o && isPlacingOnMarket s

/-- Art. 2(4) and (4a): the community that conducted the hunt. -/
inductive Community where
  /-- Art. 2(4): Inuit. -/
  | inuit
  /-- Art. 2(4a): other indigenous communities. -/
  | otherIndigenous
  /-- Any other hunter (commercial or regulatory hunts). -/
  | nonIndigenous
  deriving DecidableEq, Repr

/-- Art. 3(1): Inuit or another indigenous community. -/
def Community.isIndigenous : Community → Bool
  | .inuit => true
  | .otherIndigenous => true
  | .nonIndigenous => false

/-! ## The hunt and the product (Art. 3) -/

/-- Art. 3(1): facts about the hunt (qualitative assessments are inputs). -/
structure Hunt where
  /-- Art. 3(1): who conducted the hunt. -/
  community : Community
  /-- Art. 3(1)(a): the hunt has traditionally been conducted by the community. -/
  traditional : Bool
  /-- Art. 3(1)(b): conducted for and contributes to the subsistence of the community. -/
  subsistence : Bool
  /-- Art. 3(1)(b) last limb and Art. 3(5): conducted primarily for commercial reasons. -/
  primarilyCommercial : Bool
  /-- Art. 3(1)(c): conducted with due regard to animal welfare. -/
  animalWelfare : Bool
  /-- Original Art. 3(2)(b) (before 2015/1775): hunting regulated by national law and conducted
      for the sole purpose of the sustainable management of marine resources. -/
  marineResourceManagement : Bool
  deriving DecidableEq, Repr

/-- Art. 3(5): a delegated act concerning the hunt. -/
inductive DelegatedMeasure where
  /-- No delegated act. -/
  | noMeasure
  /-- Placing on the market of products of the hunt prohibited. -/
  | prohibition
  /-- Quantity that may be placed on the market limited to `cap`. -/
  | quantityLimit (cap : Nat)
  deriving DecidableEq, Repr

/-- Art. 3(5): whether a placement of `quantity` units, after `already` units, respects the
    delegated measure. -/
def measureOk : DelegatedMeasure → Nat → Nat → Bool
  | .noMeasure, _, _ => true
  | .prohibition, _, _ => false
  | .quantityLimit cap, already, quantity => decide (already + quantity ≤ cap)

/-- Art. 3(1), 3(1a) and 3(5): a proposed placing on the market of a seal product. -/
structure Placement where
  /-- The hunt the product results from. -/
  hunt : Hunt
  /-- Art. 3(1a): accompanied by an attesting document from a recognised body. -/
  attested : Bool
  /-- Art. 3(5): delegated act concerning the hunt. -/
  measure : DelegatedMeasure
  /-- Art. 3(5): quantity of products of the hunt already placed on the market. -/
  alreadyPlaced : Nat
  /-- Quantity placed by this placement. -/
  quantity : Nat
  /-- Original Art. 3(2)(b): placed on the market on a non-profit basis. -/
  nonProfit : Bool
  /-- Original Art. 3(2)(b): nature and quantity indicate commercial reasons. -/
  commercialIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1) and 3(5): the reasons for refusing the placing on the market, in the order they
    are checked. -/
inductive Refusal where
  /-- Art. 3(1): not a hunt by Inuit or another indigenous community. -/
  | notIndigenous
  /-- Art. 3(1)(a). -/
  | notTraditional
  /-- Art. 3(1)(b): not for and contributing to subsistence. -/
  | noSubsistence
  /-- Art. 3(1)(b): conducted primarily for commercial reasons. -/
  | primarilyCommercial
  /-- Art. 3(1)(c). -/
  | noAnimalWelfare
  /-- Art. 3(1a). -/
  | noAttestingDocument
  /-- Art. 3(5): prohibited or quantity limit exceeded by a delegated act. -/
  | delegatedAct
  deriving DecidableEq, Repr

/-- Art. 3(1)(a)-(c): the substantive conditions on the hunt, each with its refusal reason. -/
def huntChecks (h : Hunt) : List (Bool × Refusal) :=
  [ (h.community.isIndigenous, .notIndigenous),
    (h.traditional, .notTraditional),
    (h.subsistence, .noSubsistence),
    (!h.primarilyCommercial, .primarilyCommercial),
    (h.animalWelfare, .noAnimalWelfare) ]

/-- Art. 3(1), 3(1a) and 3(5): all checks on a placement. -/
def checks (p : Placement) : List (Bool × Refusal) :=
  huntChecks p.hunt ++
  [ (p.attested, .noAttestingDocument),
    (measureOk p.measure p.alreadyPlaced p.quantity, .delegatedAct) ]

/-- Helper for Art. 3: the first failed check of a list. -/
def firstFailure (l : List (Bool × Refusal)) : Option Refusal :=
  (l.find? (fun c => !c.1)).map (·.2)

/-- Art. 3(1): the indigenous exception (all conditions on the hunt). -/
def indigenousConditions (h : Hunt) : Bool := (huntChecks h).all (·.1)

/-- Art. 3(1), 3(1a), 3(5) as amended by 2015/1775: the decision procedure, giving the first
    reason for refusal, or `none` where the placing on the market is allowed. -/
def refusal (p : Placement) : Option Refusal := firstFailure (checks p)

/-- Art. 3(1), 3(1a), 3(5) as amended by 2015/1775: placing on the market is allowed. -/
def placingAllowed (p : Placement) : Bool := (checks p).all (·.1)

/-- Helper for Art. 3: no failed check if and only if all checks pass. -/
theorem firstFailure_none_iff (l : List (Bool × Refusal)) :
    firstFailure l = none ↔ l.all (·.1) = true := by
  simp [firstFailure, List.find?_eq_none, List.all_eq_true]

/-- Art. 3: the decision procedure refuses nothing exactly when placing is allowed. -/
theorem refusal_none_iff (p : Placement) : refusal p = none ↔ placingAllowed p = true :=
  firstFailure_none_iff _

/-- Art. 3(1): the indigenous exception holds if and only if every condition holds. -/
theorem indigenousConditions_iff (h : Hunt) :
    indigenousConditions h = true ↔
      h.community.isIndigenous = true ∧ h.traditional = true ∧ h.subsistence = true ∧
        h.primarilyCommercial = false ∧ h.animalWelfare = true := by
  simp [indigenousConditions, huntChecks]

/-- Art. 3(1), 3(1a), 3(5): placing on the market is allowed exactly when the indigenous
    exception holds, the attesting document accompanies the product and no delegated act bars
    it. -/
theorem placingAllowed_iff (p : Placement) :
    placingAllowed p = true ↔
      indigenousConditions p.hunt = true ∧ p.attested = true ∧
        measureOk p.measure p.alreadyPlaced p.quantity = true := by
  simp [placingAllowed, checks, indigenousConditions]

/-! ## The main properties -/

/-- Art. 3(1)(b): a product of a hunt conducted primarily for commercial reasons never qualifies,
    whatever the other facts. -/
theorem commercial_never_qualifies (p : Placement) (h : p.hunt.primarilyCommercial = true) :
    placingAllowed p = false := by
  simp [placingAllowed, checks, huntChecks, h]

/-- Art. 3(1): a product of a hunt not conducted by Inuit or another indigenous community never
    qualifies (after 2015/1775 there is no other exception for placing on the market). -/
theorem nonIndigenous_never_qualifies (p : Placement)
    (h : p.hunt.community = .nonIndigenous) : placingAllowed p = false := by
  simp [placingAllowed, checks, huntChecks, h, Community.isIndigenous]

/-- Art. 3(1)(b): the refusal reason for an indigenous, traditional, subsistence hunt conducted
    primarily for commercial reasons is the commercial purpose. -/
theorem refusal_commercial (p : Placement) (hi : p.hunt.community.isIndigenous = true)
    (ht : p.hunt.traditional = true) (hs : p.hunt.subsistence = true)
    (h : p.hunt.primarilyCommercial = true) : refusal p = some .primarilyCommercial := by
  simp [refusal, firstFailure, checks, huntChecks, hi, ht, hs, h]

/-- Art. 3(1)(a): without a traditional hunt the exception fails. -/
theorem needs_traditional (h : Hunt) :
    indigenousConditions { h with traditional := false } = false := by
  simp [indigenousConditions, huntChecks]

/-- Art. 3(1)(b): without subsistence the exception fails. -/
theorem needs_subsistence (h : Hunt) :
    indigenousConditions { h with subsistence := false } = false := by
  simp [indigenousConditions, huntChecks]

/-- Art. 3(1)(b): a hunt primarily for commercial reasons fails the exception. -/
theorem needs_not_commercial (h : Hunt) :
    indigenousConditions { h with primarilyCommercial := true } = false := by
  simp [indigenousConditions, huntChecks]

/-- Art. 3(1)(c): without due regard to animal welfare the exception fails. -/
theorem needs_animal_welfare (h : Hunt) :
    indigenousConditions { h with animalWelfare := false } = false := by
  simp [indigenousConditions, huntChecks]

/-- Art. 3(1): a hunt by a non-indigenous hunter fails the exception. -/
theorem needs_indigenous (h : Hunt) :
    indigenousConditions { h with community := .nonIndigenous } = false := by
  simp [indigenousConditions, huntChecks, Community.isIndigenous]

/-- Art. 3(1a): without an attesting document the product may not be placed on the market, even
    if the hunt meets every condition. -/
theorem needs_attesting_document (p : Placement) :
    placingAllowed { p with attested := false } = false := by
  simp [placingAllowed, checks]

/-- Art. 3(5): a delegated prohibition bars products even of a compliant hunt. -/
theorem prohibition_bars (p : Placement) :
    placingAllowed { p with measure := .prohibition } = false := by
  simp [placingAllowed, checks, measureOk]

/-- Art. 3(5): under a quantity limit, a placement allowed after `a` units already placed is
    also allowed after fewer units. -/
theorem quantityLimit_antitone (cap a b q : Nat) (hab : b ≤ a)
    (h : measureOk (.quantityLimit cap) a q = true) : measureOk (.quantityLimit cap) b q = true := by
  simp only [measureOk, decide_eq_true_eq] at *
  omega

/-- Art. 3(1), 3(1a): a compliant Inuit hunt product, with an attesting document and no delegated act. -/
def compliantInuit : Placement :=
  { hunt := { community := .inuit, traditional := true, subsistence := true,
              primarilyCommercial := false, animalWelfare := true,
              marineResourceManagement := false },
    attested := true, measure := .noMeasure, alreadyPlaced := 0, quantity := 10,
    nonProfit := false, commercialIndicated := false }

/-- Art. 3(1): non-vacuity, a compliant product may be placed on the market. -/
theorem compliantInuit_allowed : placingAllowed compliantInuit = true := by decide

/-! ## Import (Art. 3(1) second subparagraph and Art. 3(2)) -/

/-- Art. 3(2): a proposed import. -/
structure Import where
  /-- The product, as it would be placed on the market (hunt, document, delegated act). -/
  product : Placement
  /-- Art. 3(2): the import is of an occasional nature. -/
  occasional : Bool
  /-- Art. 3(2): exclusively goods for the personal use of travellers or their families. -/
  personalUseOfTravellers : Bool
  /-- Art. 3(2): nature and quantity indicate import for commercial reasons. -/
  commercialIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the travellers' derogation. -/
def travellerDerogation (i : Import) : Bool :=
  i.occasional && i.personalUseOfTravellers && !i.commercialIndicated

/-- Art. 3(1) second subparagraph and 3(2): the import is allowed (amended regime). -/
def importAllowed (i : Import) : Bool := placingAllowed i.product || travellerDerogation i

/-- Art. 3(1)(b) and 3(2): a product of a commercial hunt can be imported only under the
    travellers' derogation. -/
theorem commercial_import_only_travellers (i : Import)
    (h : i.product.hunt.primarilyCommercial = true) (ha : importAllowed i = true) :
    travellerDerogation i = true := by
  simp [importAllowed, commercial_never_qualifies _ h] at ha
  exact ha

/-- Art. 3(2): an import whose nature or quantity indicates commercial reasons never uses the
    derogation. -/
theorem commercial_quantity_no_derogation (i : Import) (h : i.commercialIndicated = true) :
    travellerDerogation i = false := by
  simp [travellerDerogation, h]

/-- Art. 3(1)(b): a hunt conducted primarily for commercial reasons by non-indigenous hunters. -/
def commercialHunt : Hunt :=
  { community := .nonIndigenous, traditional := false, subsistence := false,
    primarilyCommercial := true, animalWelfare := true, marineResourceManagement := false }

/-- Art. 3(2): a souvenir from a commercial hunt brought in by a traveller. -/
def commercialSouvenir : Import :=
  { product := { compliantInuit with hunt := commercialHunt, attested := false },
    occasional := true, personalUseOfTravellers := true, commercialIndicated := false }

/-- Art. 3(2), counterexample: "a commercial hunt product never enters" is false for imports,
    since the travellers' derogation does not depend on the hunt; it still may not be placed on
    the market. -/
theorem commercialSouvenir_import :
    importAllowed commercialSouvenir = true ∧ placingAllowed commercialSouvenir.product = false := by
  decide

/-! ## The original Art. 3 and the removed marine resource management exception -/

/-- Original Art. 3(1) (2009 text, quoted in C-583/11 P, paragraph 4): hunts traditionally
    conducted by Inuit and other indigenous communities that contribute to their subsistence. -/
def originalIndigenous (h : Hunt) : Bool := h.community.isIndigenous && h.traditional && h.subsistence

/-- Original Art. 3(2)(b): by-products of hunting regulated by national law for the sole purpose
    of the sustainable management of marine resources, on a non-profit basis, nature and quantity
    not indicating commercial reasons. -/
def originalMarineResource (p : Placement) : Bool :=
  p.hunt.marineResourceManagement && p.nonProfit && !p.commercialIndicated

/-- Original Art. 3(1) and 3(2)(b): placing on the market allowed (substantive conditions). -/
def originalAllowed (p : Placement) : Bool := originalIndigenous p.hunt || originalMarineResource p

/-- 2015/1775: the amended rule is stricter; whatever is allowed now was allowed under the
    original Art. 3(1). -/
theorem amended_stricter (p : Placement) (h : placingAllowed p = true) :
    originalAllowed p = true := by
  rw [placingAllowed_iff, indigenousConditions_iff] at h
  obtain ⟨⟨hi, ht, hs, -, -⟩, -, -⟩ := h
  simp [originalAllowed, originalIndigenous, hi, ht, hs]

/-- Original Art. 3(2)(b): a hunt regulated by national law for the sole purpose of marine resource management. -/
def marineHunt : Hunt :=
  { community := .nonIndigenous, traditional := false, subsistence := false,
    primarilyCommercial := false, animalWelfare := true, marineResourceManagement := true }

/-- Original Art. 3(2)(b): a by-product of a marine resource management hunt sold on a non-profit basis. -/
def marineByProduct : Placement :=
  { compliantInuit with hunt := marineHunt, nonProfit := true }

/-- Recital 4 and Art. 1(2) of 2015/1775: the marine resource management exception is removed;
    a product that qualified under it no longer does. -/
theorem marine_exception_removed :
    originalAllowed marineByProduct = true ∧ placingAllowed marineByProduct = false := by decide

/-- Art. 3(1) as amended: the marine resource management facts play no role. -/
theorem marine_irrelevant (p : Placement) (b : Bool) :
    placingAllowed { p with hunt := { p.hunt with marineResourceManagement := b } } =
      placingAllowed p := by
  simp [placingAllowed, checks, huntChecks]

/-- Original Art. 3(1): an indigenous subsistence hunt conducted without due regard to animal
    welfare qualified; Art. 3(1)(c) as amended refuses it. -/
theorem welfare_condition_new :
    originalAllowed { compliantInuit with hunt := { compliantInuit.hunt with animalWelfare := false } }
        = true ∧
      placingAllowed { compliantInuit with hunt := { compliantInuit.hunt with animalWelfare := false } }
        = false := by decide

/-! ## Dates (Art. 6, 7, 8 and 2015/1775) -/

/-- Art. 8: publication in OJ L 286 of 31 October 2009. -/
def published : Date := ⟨2009, 10, 31⟩

/-- Art. 8 first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 8: the Regulation entered into force on 20 November 2009. -/
theorem inForce_eq : inForce = ⟨2009, 11, 20⟩ := by decide

/-- Art. 8 second paragraph: Art. 3 applies from 20 August 2010. -/
def art3Applies : Date := ⟨2010, 8, 20⟩

/-- Art. 6: Member States notify their penalty rules by 20 August 2010. -/
def penaltiesNotification : Date := ⟨2010, 8, 20⟩

/-- Art. 3 of 2015/1775: publication in OJ L 262 of 7 October 2015. -/
def amendPublished : Date := ⟨2015, 10, 7⟩

/-- Art. 3(1) of 2015/1775: entry into force on the third day following publication. -/
def amendInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce amendPublished (some (.nthDayFollowing 3))

/-- Art. 3(2) of 2015/1775: the amendments apply from 18 October 2015. -/
def amendApplies : Date := ⟨2015, 10, 18⟩

/-- Art. 4a(2): the delegation runs from 10 October 2015, the entry into force of 2015/1775. -/
theorem amendInForce_eq : amendInForce = ⟨2015, 10, 10⟩ := by decide

/-- Art. 8 and 2015/1775: the three regimes in time. -/
inductive Regime where
  /-- Before 20 August 2010: Art. 3 does not yet apply. -/
  | beforeArt3
  /-- 20 August 2010 to 17 October 2015: original Art. 3. -/
  | original
  /-- From 18 October 2015: Art. 3 as replaced by 2015/1775. -/
  | amended
  deriving DecidableEq, Repr

/-- Art. 8 and Art. 3(2) of 2015/1775: the regime applicable on a date. -/
def regimeOn (d : Date) : Regime :=
  if d < art3Applies then .beforeArt3 else if d < amendApplies then .original else .amended

/-- Art. 3 by date: placing on the market permitted by this Regulation. -/
def art3Permits (d : Date) (p : Placement) : Bool :=
  match regimeOn d with
  | .beforeArt3 => true
  | .original => originalAllowed p
  | .amended => placingAllowed p

/-- Art. 3(1)(b): from 18 October 2015, a commercial hunt product is never permitted. -/
theorem commercial_never_after_2015 (d : Date) (hd : amendApplies ≤ d) (p : Placement)
    (h : p.hunt.primarilyCommercial = true) : art3Permits d p = false := by
  have h0 : art3Applies.toDays ≤ amendApplies.toDays := by decide
  have hd' : amendApplies.toDays ≤ d.toDays := hd
  have h1 : ¬ d < art3Applies := fun h' => by
    have : d.toDays < art3Applies.toDays := h'
    omega
  have h2 : ¬ d < amendApplies := fun h' => by
    have : d.toDays < amendApplies.toDays := h'
    omega
  simp [art3Permits, regimeOn, h1, h2, commercial_never_qualifies p h]

/-! ## Delegated acts (Art. 4a) -/

/-- Art. 4a(2): start of the delegation. -/
def delegationStart : Date := ⟨2015, 10, 10⟩

/-- Art. 4a(2): end of the `k`-th five-year period (k = 0 for the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 4a(2): the Commission report, nine months before the end of the first period. -/
def delegationReport : Date := delegationStart.addMonths 51

/-- Art. 4a(2): last day to oppose the extension, three months before the end of period `k`. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k + 57)

/-- Art. 4a(2): the first period ends on 10 October 2020, the report is due by 10 January 2020
    and opposition by 10 July 2020. -/
theorem delegation_first_period :
    delegationPeriodEnd 0 = ⟨2020, 10, 10⟩ ∧ delegationReport = ⟨2020, 1, 10⟩ ∧
      oppositionDeadline 0 = ⟨2020, 7, 10⟩ := by decide

/-- Art. 4a(2): for the first periods, report and opposition come before the end of the
    period. -/
theorem delegation_deadlines_ordered :
    delegationReport < oppositionDeadline 0 ∧
      ∀ k, k < 3 → oppositionDeadline k < delegationPeriodEnd k := by decide

/-- Art. 4a(5): a notified delegated act. -/
structure DelegatedActProcedure where
  /-- Date of notification to the Parliament and the Council. -/
  notified : Date
  /-- The objection period was extended by two months. -/
  extended : Bool
  /-- An objection was expressed within the period. -/
  objection : Bool
  /-- Date on which both institutions informed the Commission that they will not object. -/
  noObjectionDeclared : Option Date
  deriving DecidableEq, Repr

/-- Art. 4a(5): last day of the objection period (two months, or four if extended), with
    Reg 1182/71. -/
def objectionPeriodEnd (hol : List Date) (a : DelegatedActProcedure) : Nat :=
  periodEnd hol a.notified (.months (if a.extended then 4 else 2))

/-- Art. 4a(5): the earliest day (as a day number) on which the delegated act can enter into
    force, or `none` after an objection. -/
def earliestEntry (hol : List Date) (a : DelegatedActProcedure) : Option Nat :=
  if a.objection then none
  else match a.noObjectionDeclared with
    | some d => some (min d.toDays (objectionPeriodEnd hol a + 1))
    | none => some (objectionPeriodEnd hol a + 1)

/-- Art. 4a(5): an objection prevents entry into force. -/
theorem objection_blocks (hol : List Date) (a : DelegatedActProcedure) (h : a.objection = true) :
    earliestEntry hol a = none := by
  simp [earliestEntry, h]

/-- Art. 4a(5): without objection, entry into force is possible at the latest on the day after
    the objection period. -/
theorem entry_bounded (hol : List Date) (a : DelegatedActProcedure) (n : Nat)
    (h : earliestEntry hol a = some n) : n ≤ objectionPeriodEnd hol a + 1 := by
  unfold earliestEntry at h
  split at h
  · simp at h
  · split at h <;> (simp only [Option.some.injEq] at h; omega)

/-! ## Free movement (Art. 4) -/

/-- Art. 4: a Member State may impede only products that do not comply with this Regulation. -/
def memberStateMayImpede (p : Placement) : Bool := !placingAllowed p

/-- Art. 4: compliant products move freely. -/
theorem compliant_free_movement (p : Placement) (h : placingAllowed p = true) :
    memberStateMayImpede p = false := by
  simp [memberStateMayImpede, h]

/-! ## Reporting (Art. 7) -/

/-- Art. 7(1): the `k`-th Member State report is due on 31 December 2018 + 4k. -/
def memberStateReport (k : Nat) : Date := ⟨2018 + 4 * k, 12, 31⟩

/-- Art. 7(2): the `k`-th Commission report is due within 12 months of the end of the reporting
    period, the first by 31 December 2019. -/
def commissionReport (k : Nat) : Date := ⟨2019 + 4 * k, 12, 31⟩

/-- Helper for Art. 7: 31 December of any year is a valid date. -/
theorem dec31_valid (y : Nat) (hy : 1 ≤ y) : (⟨y, 12, 31⟩ : Date).Valid := by
  refine ⟨hy, ?_, ?_, ?_, ?_⟩
  · show 1 ≤ 12; omega
  · show 12 ≤ 12; omega
  · show 1 ≤ 31; omega
  · show 31 ≤ daysInMonth y 12
    simp [daysInMonth]

/-- Art. 7(2): the Commission report always follows the Member State reports of the period. -/
theorem commission_after_member_states (k : Nat) : memberStateReport k < commissionReport k :=
  Date.toDays_lt_of_key_lt (dec31_valid _ (by omega)) (dec31_valid _ (by omega))
    (by simp only [memberStateReport, commissionReport, Date.key]; omega)

/-- Art. 7(1): Member State reports are every four years, in increasing order. -/
theorem memberStateReport_increasing (k : Nat) : memberStateReport k < memberStateReport (k + 1) :=
  Date.toDays_lt_of_key_lt (dec31_valid _ (by omega)) (dec31_valid _ (by omega))
    (by simp only [memberStateReport, Date.key]; omega)

/-- Art. 7(2): the Commission report is due 12 months after the Member State report. -/
theorem commissionReport_twelve_months (k : Nat) :
    (memberStateReport k).addMonths 12 = commissionReport k := by
  simp only [memberStateReport, commissionReport, Date.addMonths]
  have h1 : ((2018 + 4 * k) * 12 + (12 - 1) + 12) / 12 = 2019 + 4 * k := by omega
  have h2 : ((2018 + 4 * k) * 12 + (12 - 1) + 12) % 12 + 1 = 12 := by omega
  simp only [h1, h2, daysInMonth]
  simp

/-! ## Recognised bodies, delegation, committee, information and penalties (Arts. 3, 4a to 6) -/

/-- Art. 3(1), second subparagraph: for imported seal products the conditions of Art. 3(1)
    apply at the time or point of import. -/
def conditionsAssessedAt (imported : Bool) : String :=
  if imported then "time or point of import" else "placing on the market"

/-- Art. 3(1a): an attesting document is issued, on request, by a body recognised by the
    Commission, which is independent, competent and subject to an external audit. -/
structure RecognisedBody where
  recognisedByCommission : Bool
  independent : Bool
  competent : Bool
  externallyAudited : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1a): the body may issue attesting documents. -/
def RecognisedBody.mayIssue (b : RecognisedBody) : Bool :=
  b.recognisedByCommission && b.independent && b.competent && b.externallyAudited

/-- Art. 3(1a): an unaudited body never issues a valid attesting document. -/
theorem unaudited_cannot_issue (b : RecognisedBody) (h : b.externallyAudited = false) :
    b.mayIssue = false := by simp [RecognisedBody.mayIssue, h]

/-- Art. 3(4): the implementing measures adopted by the Commission (attesting documents,
    recognised bodies) follow the examination procedure of Art. 5(2). -/
def implementingProcedure : String := "examination procedure, Art. 5(2)"

/-- Art. 4a(2): the delegation is tacitly extended by five-year periods unless Parliament or
    the Council opposes no later than three months before the end of the period; the
    Commission reports at least nine months before that end. -/
def delegationExtended (opposedMonthsBeforeEnd : Option Nat) : Bool :=
  match opposedMonthsBeforeEnd with
  | none => true
  | some m => decide (m < 3)

/-- Art. 4a(2): an opposition three months before the end stops the extension. -/
theorem opposition_in_time_stops : delegationExtended (some 3) = false := rfl

/-- Art. 4a(3): a revocation takes effect the day after publication or at a later date
    stated in it, and does not affect delegated acts already in force. -/
def revocationEffective (published : Date) (stated : Option Date) : Date :=
  match stated with
  | some d => if published < d then d else Date.ofDays (published.toDays + 1)
  | none => Date.ofDays (published.toDays + 1)

/-- Art. 4a(4) and (5): a delegated act enters into force if neither Parliament nor the
    Council objects within two months of notification, extendable by two months at their
    initiative, or earlier if both say they will not object. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 5(1): the committee is that of Art. 18(1) of Regulation 338/97 (trade in wild
    fauna and flora), a committee within the meaning of Regulation 182/2011. -/
def committee : String := "Committee of Article 18(1) of Regulation (EC) No 338/97"

/-- Art. 5(2) and (3): the examination procedure of Art. 5 of Regulation 182/2011; for the
    Art. 3(4) acts, no opinion means no adoption. -/
def mayAdoptWithoutOpinion : Bool := false

/-- Art. 5a: the Commission informs the public and the competent authorities, customs
    included, of the rules on indigenous seal products. -/
def informed : List String := ["public", "competent authorities", "customs authorities"]

/-- Art. 6: national penalties, effective, proportionate and dissuasive, notified to the
    Commission by 20 August 2010, amendments without delay. -/
def penaltiesNotificationDeadline : Date := ⟨2010, 8, 20⟩

/-- Art. 6: penalty rules meet the Regulation. -/
def penaltiesOk (effective proportionate dissuasive : Bool) (notified : Date) : Bool :=
  effective && proportionate && dissuasive && decide (notified ≤ penaltiesNotificationDeadline)

end EuLaw.Trade.SealProducts
