import EuLawLean.Time.Calendar
import EuLawLean.Chemicals.CLP

/-!
# Cosmetic Products Regulation (EC) No 1223/2009

Regulation (EC) No 1223/2009 of the European Parliament and of the Council of 30 November 2009
on cosmetic products (recast), ELI http://data.europa.eu/eli/reg/2009/1223/oj.

Version used: consolidated text 02009R1223-20260518. The many Commission Regulations recorded by
CELLAR (2013 to 2026, the last one Regulation (EU) 2026/909 of 27 April 2026) amend the Annexes
(lists of substances); they do not change the Articles modelled here. The only change to the
Articles in the consolidated text is Art. 2(4), replaced by Regulation (EU) 2017/745 (M20,
Commission measures on borderline products, not modelled); Art. 2(1)(k) was not adjusted under
Art. 2(3). The preamble point 2 of Annex V (formaldehyde warning) was inserted by Commission
Regulation (EU) 2022/1181 (M45). The lists themselves are not
modelled: an ingredient carries its Annex entries as inputs, and only the annex mechanics are
modelled (product types, maximum concentrations, nanomaterials, formaldehyde warning).

Pending proposals were not checked against their text; none is modelled.

CMR categories reuse `EuLaw.Chemicals.CLP.CmrCat` (Part 3 of Annex VI to Regulation (EC)
No 1272/2008).

## Checked figures and rules
* Art. 2(1)(a) and (2): cosmetic product: contact with the external parts of the body or the
  teeth and oral mucous membranes, exclusively or mainly to clean, perfume, change appearance,
  protect, keep in good condition or correct body odours; not if ingested, inhaled, injected or
  implanted. Art. 2(1)(k): nanomaterial: insoluble or biopersistent, intentionally manufactured,
  one or more external dimensions or an internal structure from 1 to 100 nm. Art. 2(1)(p):
  serious undesirable effect: temporary or permanent functional incapacity, disability,
  hospitalisation, congenital anomalies, immediate vital risk or death.
* Art. 3: safety under normal or reasonably foreseeable conditions of use (Boolean input).
* Art. 4(1), (3) to (6): responsible person: manufacturer established in the Union, a person
  mandated in writing who accepts in writing, the importer for imported products, the
  distributor who markets under his name or modifies the product (translation is not a
  modification); a product with no responsible person may not be placed on the market.
* Art. 5(1): the responsible person ensures compliance with Arts. 3, 8, 10 to 18, Art. 19(1),
  (2) and (5), and Arts. 20, 21, 23 and 24 (cited for context only).
* Art. 10(1), (2), (3): safety assessment and safety report before placing, by a person
  qualified in pharmacy, toxicology, medicine or a similar discipline; non-clinical studies
  after 30 June 1988 under good laboratory practice.
* Art. 11(1), (2): product information file kept for ten years following the date on which the
  last batch was placed on the market; contents (a) to (e), proof of effect only where justified.
* Art. 13(1): notification to the Commission (CPNP) prior to placing, points (a) to (h),
  including nanomaterials (f) and CMR 1A/1B substances (g); point (c) only for imports.
* Art. 14(1): Annex II prohibited substances; Annex III restricted substances used outside
  their conditions; colorants, preservatives and UV-filters not listed in Annexes IV, V and VI
  or not used under their conditions (points (i)); substances listed there but used for
  another function outside the conditions (points (ii)). Art. 14(2): hair colorants.
* Art. 15(1): CMR category 2 prohibited unless evaluated by the SCCS and found safe.
  Art. 15(2): CMR category 1A or 1B prohibited unless all four conditions (a) to (d) are met.
* Art. 16(3): products containing nanomaterials notified six months before placing, except
  products placed by the same responsible person before 11 January 2013 (notified between
  11 January 2013 and 11 July 2013) and products conforming to Annex III; Art. 16(2):
  colorants, UV-filters and preservatives regulated under Art. 14 excluded.
* Art. 17: technically unavoidable traces of prohibited substances permitted if in conformity
  with Art. 3.
* Art. 18(1), (2): marketing ban for products whose final formulation or ingredients were tested
  on animals to meet the Regulation's requirements: deadline 11 March 2009, and 11 March 2013
  for repeated-dose toxicity, reproductive toxicity and toxicokinetics; testing in the Union
  of finished products prohibited.
* Art. 19(1)(b): nominal content not required below 5 g or 5 ml, for free samples and
  single-application packs. Art. 19(1)(c): date of minimum durability; not mandatory where the
  minimum durability is more than 30 months, in which case the period after opening (PAO) is
  indicated, unless durability after opening is not relevant. Art. 19(1)(g): list of
  ingredients in descending order of weight; ingredients below 1 % in any order after those
  above 1 %; nanomaterials followed by "(nano)".
* Art. 23(1) to (4): serious undesirable effects notified without delay by the responsible
  person and distributors to the competent authority of the Member State where the effect
  occurred; transmission to the other Member States and to the responsible person.
* Art. 40(2): application from 11 July 2013; Art. 15(1), (2) from 1 December 2010; Art. 16(3)
  second subparagraph from 11 January 2013.
* Preamble to Annexes II to VI, point 1(a), (b): rinse-off and leave-on products; point 3:
  Annexes III to VI do not cover nanomaterials unless specifically mentioned.
* Annex V, preamble point 2: warning "releases formaldehyde" where the formaldehyde released
  exceeds 0,001 % (10 ppm); products compliant on 30 July 2022 may be placed on the market
  until 31 July 2024 and made available until 31 July 2026.

## Case law
* C-592/14 European Federation for Cosmetic Ingredients, judgment of 21 September 2016 (First
  Chamber), operative part read on CELLAR: Art. 18(1)(b) may prohibit the placing on the Union
  market of cosmetic products containing ingredients tested on animals outside the Union to
  market products in third countries, if the resulting data is used to prove the safety of
  those products for placing them on the Union market. Hence the trigger in `AnimalTest` is
  reliance on the data for the Union safety assessment, not the place or purpose of the test.

## Assumptions
* "Prior to placing" (Arts. 10(1), 13(1)) is strict at day granularity: the assessment and the
  notification are dated on an earlier day than the placing (as for Art. 5(1) of Directive
  2014/40 in `TobaccoProducts`).
* Art. 11(1): "ten years following the date" ends on the same calendar day ten years later
  (`Date.addMonths 120`), which is included.
* Art. 16(3): "six months prior" is counted with `Date.addMonths`: notification date plus six
  months must not be after the placing date. The 2013 window is inclusive at both ends.
* Art. 16(2): the exclusion is taken as an input that every nanomaterial in the product is a
  colorant, UV-filter or preservative regulated under Art. 14.
* Art. 17: an ingredient flagged as a technically unavoidable trace (with Art. 3 conformity) is
  outside Arts. 14 and 15, which govern intended use.
* Art. 14(1)(c)(ii), (d)(ii), (e)(ii): "without prejudice to" the other points is read as: no
  breach where the use is covered by the Annex of its own function or by Annex III.
* Art. 14(2): no Commission decision extending Annex IV to hair colorants is modelled; hair
  colorants are outside Art. 14(1)(c)(i) and are controlled through Annex III.
* Art. 15(2): the four conditions are inputs; the Commission's amendment of the Annexes that
  implements the exception is not required separately.
* Art. 18: the deadlines are those of Art. 18(2) for points (a) and (b); an earlier validation
  of an alternative method (optional date) brings the ban forward for that test.
* Art. 19(1)(g): an ingredient at exactly 1 % is not "less than 1 %" and must stay in
  descending order. Colorants listed at the end (last subparagraph) are not part of the list
  checked. Concentrations are in per cent mille (pcm, 1 % = 1000).
* Art. 4: the distributor of Art. 4(6) takes precedence; otherwise an accepted written mandate
  designates the mandated person; otherwise the importer (imported products) or the
  manufacturer established in the Union.
* Art. 18(1)(a), (b): the ban is keyed on the date of the test (against the deadlines of
  Art. 18(2)), not on the date of placing; the C-592/14 reliance test is applied to point (a)
  (final formulation) as well as to point (b) (ingredients).
* Art. 2(1)(a): the main purpose is an input among the listed purposes or `other`.

Not modelled: Arts. 7 to 9 (identification, GMP, free movement), 12 (sampling), 20 (claims), 21
and 22, 24 to 40 (market surveillance, safeguard, administrative provisions), the substance
lists of Annexes II to VI and VIII, Annex I (safety report content).
-/

namespace EuLaw.Health.Cosmetics

open EuLaw.Time
open EuLaw.Chemicals.CLP (CmrCat)

/-! ## Dates -/

/-- Art. 40(2): date of application. -/
def applicationDate : Date := ⟨2013, 7, 11⟩
/-- Art. 40(2): Art. 15(1) and (2) apply from this date. -/
def cmrRulesFrom : Date := ⟨2010, 12, 1⟩
/-- Art. 16(3): legacy nanomaterial products placed before this date; start of the window. -/
def nanoLegacyStart : Date := ⟨2013, 1, 11⟩
/-- Art. 16(3), second subparagraph: end of the notification window for legacy products. -/
def nanoLegacyEnd : Date := ⟨2013, 7, 11⟩
/-- Art. 18(2), first subparagraph: end of the implementation period for points (a), (b), (d). -/
def animalBanGeneral : Date := ⟨2009, 3, 11⟩
/-- Art. 18(2), second subparagraph: end of the period for repeated-dose toxicity, reproductive
    toxicity and toxicokinetics. -/
def animalBanFinal : Date := ⟨2013, 3, 11⟩
/-- Annex V, preamble point 2: last day for placing legacy products without the formaldehyde
    warning. -/
def formaldehydePlacingEnd : Date := ⟨2024, 7, 31⟩
/-- Annex V, preamble point 2: last day for making legacy products available. -/
def formaldehydeAvailableEnd : Date := ⟨2026, 7, 31⟩

/-- Art. 40(2), Art. 16(3) and Art. 18(2): the key dates are in chronological order. -/
theorem dates_in_order :
    animalBanGeneral < cmrRulesFrom ∧ cmrRulesFrom < nanoLegacyStart ∧
    nanoLegacyStart < animalBanFinal ∧ animalBanFinal < applicationDate ∧
    applicationDate = nanoLegacyEnd ∧ formaldehydePlacingEnd < formaldehydeAvailableEnd := by
  decide

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(a): the body part the product is placed in contact with. -/
inductive Contact where
  /-- Epidermis, hair system, nails, lips and external genital organs. -/
  | externalParts
  /-- Teeth and the mucous membranes of the oral cavity. -/
  | teethOrOralMucosa
  /-- Any other part (for example the eye surface or internal organs). -/
  | otherPart
  deriving DecidableEq, Repr

/-- Art. 2(2): how the product is intended to reach the body. -/
inductive Route where
  | applied | ingested | inhaled | injected | implanted
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): the exclusive or main purpose of the product. -/
inductive Purpose where
  | cleaning | perfuming | changingAppearance | protecting | keepingInGoodCondition
  | correctingBodyOdours
  /-- Any other main purpose (for example treating a disease). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): the facts relevant to the definition of cosmetic product. -/
structure Product where
  contact : Contact
  route : Route
  mainPurpose : Purpose
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) and (2): the product is a cosmetic product. -/
def isCosmeticProduct (p : Product) : Bool :=
  p.contact != .otherPart && p.route == .applied && p.mainPurpose != .other

/-- Art. 2(2): a product intended to be ingested, inhaled, injected or implanted is never a
    cosmetic product. -/
theorem not_cosmetic_of_route (p : Product) (h : p.route ≠ .applied) :
    isCosmeticProduct p = false := by
  simp [isCosmeticProduct, h]

/-- Art. 2(1)(k): the facts of a material relevant to the nanomaterial definition. -/
structure Material where
  insoluble : Bool
  biopersistent : Bool
  intentionallyManufactured : Bool
  /-- Smallest external dimension or internal structure, in nanometres. -/
  scaleNm : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1)(k): the material is a nanomaterial. -/
def isNanomaterial (m : Material) : Bool :=
  (m.insoluble || m.biopersistent) && m.intentionallyManufactured &&
    decide (1 ≤ m.scaleNm) && decide (m.scaleNm ≤ 100)

/-- Art. 2(1)(o), (p): outcome of an undesirable effect. -/
inductive Outcome where
  | minor
  | functionalIncapacity | disability | hospitalisation | congenitalAnomaly
  | immediateVitalRisk | death
  deriving DecidableEq, Repr

/-- Art. 2(1)(p): the undesirable effect is serious. -/
def Outcome.serious : Outcome → Bool
  | .minor => false
  | _ => true

/-! ## Art. 4: responsible person -/

/-- Art. 4: the persons who may be the responsible person. -/
inductive Party where
  | manufacturer | importer | distributor
  /-- Art. 4(3) to (5): a person established in the Union mandated in writing. -/
  | mandatedPerson
  deriving DecidableEq, Repr

/-- Art. 4(3) to (6): facts determining the responsible person. -/
structure SupplyFacts where
  /-- Art. 4(5): imported product (made outside the Union, or exported and imported back). -/
  imported : Bool
  /-- Art. 4(3), (4): the manufacturer is established in the Union. -/
  manufacturerInEU : Bool
  /-- Art. 4(6): a distributor places the product under his name or trademark. -/
  distributorOwnName : Bool := false
  /-- Art. 4(6): a distributor modifies the product so that compliance may be affected
      (translation is not such a modification). -/
  distributorModifies : Bool := false
  /-- Art. 4(3) to (5): written mandate accepted in writing by a person established in the
      Union. -/
  mandateAccepted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(3) to (6): the responsible person, if any. -/
def responsiblePerson (f : SupplyFacts) : Option Party :=
  if f.distributorOwnName || f.distributorModifies then some .distributor
  else if f.mandateAccepted then some .mandatedPerson
  else if f.imported then some .importer
  else if f.manufacturerInEU then some .manufacturer
  else none

/-- Art. 4(1): only products with a designated responsible person may be placed. -/
def hasResponsiblePerson (f : SupplyFacts) : Bool := (responsiblePerson f).isSome

/-- Art. 4(4): a product made in the Union by a manufacturer established outside it, with no
    mandate and no distributor taking over, has no responsible person. -/
theorem outside_manufacturer_needs_mandate (f : SupplyFacts) (hi : f.imported = false)
    (hm : f.manufacturerInEU = false) (hd : f.distributorOwnName = false)
    (hd' : f.distributorModifies = false) (ha : f.mandateAccepted = false) :
    hasResponsiblePerson f = false := by
  simp [hasResponsiblePerson, responsiblePerson, hi, hm, hd, hd', ha]

/-- Art. 4(5): an imported product always has a responsible person (the importer by default). -/
theorem imported_has_rp (f : SupplyFacts) (hi : f.imported = true) :
    hasResponsiblePerson f = true := by
  unfold hasResponsiblePerson responsiblePerson
  by_cases h1 : (f.distributorOwnName || f.distributorModifies) = true
  · simp [h1]
  · by_cases h2 : f.mandateAccepted = true <;> simp [h1, h2, hi]

/-! ## Arts. 10 and 11: safety assessment and product information file -/

/-- Art. 10(2): qualification of the safety assessor. -/
inductive Qualification where
  | pharmacy | toxicology | medicine | similarDiscipline
  /-- A course recognised as equivalent by a Member State. -/
  | recognisedEquivalent
  | unqualified
  deriving DecidableEq, Repr

/-- Art. 10: the safety assessment of a product. -/
structure SafetyAssessment where
  /-- Art. 10(1): safety report set up in accordance with Annex I. -/
  reportDone : Bool
  assessor : Qualification
  date : Date
  /-- Art. 10(3): non-clinical studies after 30 June 1988 comply with good laboratory
      practice. -/
  glpCompliant : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) to (3): the assessment is valid for a placing on date `placing`. -/
def assessmentValid (placing : Date) (a : SafetyAssessment) : Bool :=
  a.reportDone && a.assessor != .unqualified && decide (a.date < placing) && a.glpCompliant

/-- Art. 11(2): contents of the product information file. -/
structure PIF where
  /-- Point (a). -/
  description : Bool
  /-- Point (b): the safety report of Art. 10(1). -/
  safetyReport : Bool
  /-- Point (c): method of manufacturing and GMP statement. -/
  manufacturing : Bool
  /-- Point (d): proof of the effect claimed. -/
  proofOfEffect : Bool
  /-- Point (e): data on any animal testing. -/
  animalTestingData : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2): the file is complete; proof of effect only where justified by the nature or
    effect of the product. -/
def pifComplete (proofJustified : Bool) (p : PIF) : Bool :=
  p.description && p.safetyReport && p.manufacturing && (!proofJustified || p.proofOfEffect) &&
    p.animalTestingData

/-- Art. 11(1): last day on which the file must still be kept: ten years after the date on which
    the last batch was placed on the market. -/
def pifRetentionEnd (lastBatch : Date) : Date := lastBatch.addMonths 120

/-- Art. 11(1): the file must be kept on date `d`; while batches are still placed
    (`lastBatch = none`) it must always be kept. -/
def mustKeepPif (lastBatch : Option Date) (d : Date) : Bool :=
  match lastBatch with
  | none => true
  | some lb => decide (d ≤ pifRetentionEnd lb)

/-- Art. 11(1): the retention period does not end before the last batch. -/
theorem lastBatch_le_retentionEnd {lb : Date} (h : lb.Valid) : lb ≤ pifRetentionEnd lb :=
  Date.toDays_le_addMonths h 120

/-- Art. 11(1): a later last batch never shortens the retention period. -/
theorem retentionEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    pifRetentionEnd a ≤ pifRetentionEnd b :=
  Date.addMonths_mono ha hb h 120

/-! ## Art. 13: notification (CPNP) -/

/-- Art. 13(1): the notification submitted to the Commission. -/
structure Notification where
  submitted : Date
  /-- Points (a), (b), (d), (e), (h). -/
  basicData : Bool
  /-- Point (c): country of origin. -/
  countryOfOrigin : Bool
  /-- Point (f): nanomaterials. -/
  nanoDeclared : Bool
  /-- Point (g): CMR 1A or 1B substances by name and CAS or EC number. -/
  cmrDeclared : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): complete and prior to placing. -/
def notificationOk (placing : Date) (imported containsNano containsCmr1AB : Bool)
    (n : Notification) : Bool :=
  n.basicData && (!imported || n.countryOfOrigin) && (!containsNano || n.nanoDeclared) &&
    (!containsCmr1AB || n.cmrDeclared) && decide (n.submitted < placing)

/-! ## Annex mechanics and Art. 14 -/

/-- Preamble to Annexes II to VI, point 1(a), (b). -/
inductive ProductType where
  | rinseOff | leaveOn
  deriving DecidableEq, Repr

/-- Annexes III to VI: the conditions of one entry (a selection of columns). -/
structure AnnexCondition where
  /-- Column "Product type": `none` means any. -/
  productType : Option ProductType := none
  /-- Column "Maximum concentration in ready for use preparation", pcm; `none` means none. -/
  maxConcPcm : Option Nat := none
  /-- Preamble point 3: the entry specifically covers nanomaterials. -/
  coversNano : Bool := false
  deriving DecidableEq, Repr

/-- Annexes III to VI: the entry's conditions are met for a product type, a concentration and
    the nano form. -/
def AnnexCondition.met (c : AnnexCondition) (t : ProductType) (concPcm : Nat) (nano : Bool) :
    Bool :=
  (match c.productType with
    | none => true
    | some t' => t' == t) &&
  (match c.maxConcPcm with
    | none => true
    | some m => decide (concPcm ≤ m)) &&
  (!nano || c.coversNano)

/-- Art. 14(1): function of an ingredient. -/
inductive Role where
  | colorant | preservative | uvFilter | other
  deriving DecidableEq, Repr

/-- Arts. 14, 15, 17: an ingredient, with its Annex entries as inputs (empty list: not listed). -/
structure Ingredient where
  name : String
  /-- Concentration in the ready for use preparation, pcm (1 % = 1000). -/
  concPcm : Nat
  nano : Bool := false
  role : Role := .other
  /-- Art. 14(2): colorant intended to colour the hair. -/
  hairColorant : Bool := false
  /-- Annex II. -/
  annexII : Bool := false
  annexIII : List AnnexCondition := []
  annexIV : List AnnexCondition := []
  annexV : List AnnexCondition := []
  annexVI : List AnnexCondition := []
  /-- Art. 15: harmonised CMR categories (Part 3 of Annex VI to Regulation 1272/2008), in any
      of the three hazard classes. -/
  cmr : List CmrCat := []
  /-- Art. 15(1): category 2 substance evaluated by the SCCS and found safe. -/
  cat2SccsSafe : Bool := false
  /-- Art. 15(2)(a): food safety requirements of Regulation 178/2002. -/
  foodSafety : Bool := false
  /-- Art. 15(2)(b): no suitable alternative, documented in an analysis of alternatives. -/
  noAlternative : Bool := false
  /-- Art. 15(2)(c): particular use of the product category with a known exposure. -/
  knownExposure : Bool := false
  /-- Art. 15(2)(d): evaluated and found safe by the SCCS. -/
  sccsSafe : Bool := false
  /-- Art. 17: technically unavoidable trace, in conformity with Art. 3. -/
  unavoidableTrace : Bool := false
  deriving Repr

/-- Annexes III to VI: some entry's conditions are met. -/
def conditionsMet (l : List AnnexCondition) (t : ProductType) (i : Ingredient) : Bool :=
  l.any (fun c => c.met t i.concPcm i.nano)

/-- Art. 14(1)(c) to (e): the Annex of a function. -/
def roleAnnex (i : Ingredient) : Role → List AnnexCondition
  | .colorant => i.annexIV
  | .preservative => i.annexV
  | .uvFilter => i.annexVI
  | .other => []

/-- Art. 14(1)(c)(i), (d)(i), (e)(i): the ingredient is used under the Annex of its own
    function. -/
def ownAnnexOk (t : ProductType) (i : Ingredient) : Bool := conditionsMet (roleAnnex i i.role) t i

/-- Art. 14(1)(a): prohibited substance of Annex II. -/
def breach14a (i : Ingredient) : Bool := i.annexII

/-- Art. 14(1)(b): restricted substance not used under the conditions of Annex III. -/
def breach14b (t : ProductType) (i : Ingredient) : Bool :=
  !i.annexIII.isEmpty && !conditionsMet i.annexIII t i

/-- Art. 14(1)(c)(i), (d)(i), (e)(i); Art. 14(2) for hair colorants (see Assumptions). -/
def breachOwnFunction (t : ProductType) (i : Ingredient) : Bool :=
  match i.role with
  | .other => false
  | .colorant => !i.hairColorant && !ownAnnexOk t i
  | _ => !ownAnnexOk t i

/-- Art. 14(1)(c)(ii), (d)(ii), (e)(ii): substance listed in the Annex of another function and
    not used under its conditions, unless covered by its own function or Annex III. -/
def breachOtherFunction (t : ProductType) (i : Ingredient) : Bool :=
  let covered := conditionsMet i.annexIII t i || ownAnnexOk t i
  let chk (r : Role) := i.role != r && !(roleAnnex i r).isEmpty &&
    !conditionsMet (roleAnnex i r) t i && !covered
  chk .colorant || chk .preservative || chk .uvFilter

/-- Art. 14(1): the ingredient breaches Art. 14. -/
def breach14 (t : ProductType) (i : Ingredient) : Bool :=
  breach14a i || breach14b t i || breachOwnFunction t i || breachOtherFunction t i

/-! ## Art. 15: CMR substances -/

/-- Art. 15(2): category 1A or 1B. -/
def isCat1 (c : CmrCat) : Bool := c == .c1A || c == .c1B

/-- Art. 15(2): some classification of the ingredient is 1A or 1B. -/
def isCmr1AB (i : Ingredient) : Bool := i.cmr.any isCat1

/-- Art. 15(2)(a) to (d): all four conditions of the exception are met. -/
def exceptionMet (i : Ingredient) : Bool :=
  i.foodSafety && i.noAlternative && i.knownExposure && i.sccsSafe

/-- Art. 15(1), (2): the use of the ingredient is allowed as regards its CMR classification;
    the 1A/1B rule prevails where the substance is also category 2 in another class. -/
def cmrUseAllowed (i : Ingredient) : Bool :=
  if isCmr1AB i then exceptionMet i
  else if i.cmr.contains .c2 then i.cat2SccsSafe
  else true

/-- Arts. 14, 15 and 17: the ingredient may be present in the product. -/
def ingredientOk (t : ProductType) (i : Ingredient) : Bool :=
  i.unavoidableTrace || (!breach14 t i && cmrUseAllowed i)

/-- Art. 15(2): an intentionally used CMR 1A or 1B substance is prohibited unless all four
    conditions are met. -/
theorem cmr1AB_prohibited (t : ProductType) (i : Ingredient) (h : isCmr1AB i = true)
    (hx : exceptionMet i = false) (ht : i.unavoidableTrace = false) :
    ingredientOk t i = false := by
  simp [ingredientOk, cmrUseAllowed, h, hx, ht]

/-- Art. 15(2): a 1A/1B substance meeting all four conditions passes Art. 15 (the exception is
    real). -/
theorem cmr1AB_exception (i : Ingredient) (h : isCmr1AB i = true) (hx : exceptionMet i = true) :
    cmrUseAllowed i = true := by
  simp [cmrUseAllowed, h, hx]

/-- Art. 15(2)(b): the absence of only one condition, here the analysis of alternatives, is
    enough to prohibit. -/
theorem cmr1AB_missing_alternative (i : Ingredient) (h : isCmr1AB i = true)
    (hb : i.noAlternative = false) : cmrUseAllowed i = false := by
  simp [cmrUseAllowed, exceptionMet, h, hb]

/-- Art. 15(1): a category 2 substance without a favourable SCCS evaluation is prohibited. -/
theorem cmr2_needs_sccs (i : Ingredient) (h1 : isCmr1AB i = false) (h2 : i.cmr.contains .c2 = true)
    (hs : i.cat2SccsSafe = false) : cmrUseAllowed i = false := by
  simp only [cmrUseAllowed, h1, h2, hs, Bool.false_eq_true, ite_false, ite_true]

/-- Art. 14(1)(a): an intentionally used Annex II substance is never allowed. -/
theorem annexII_prohibited (t : ProductType) (i : Ingredient) (h : i.annexII = true)
    (ht : i.unavoidableTrace = false) : ingredientOk t i = false := by
  simp [ingredientOk, breach14, breach14a, h, ht]

/-! ## Annex V preamble point 2: formaldehyde releasers -/

/-- Annex V, preamble point 2: the warning "releases formaldehyde" is required above 10 ppm. -/
def formaldehydeWarningRequired (releasedPpm : Nat) : Bool := decide (10 < releasedPpm)

/-- Annex V, preamble point 2: labelling compliant on date `d` for a product placed on
    `placed`; `legacy` means compliant with the Regulation as applicable on 30 July 2022. -/
def formaldehydeLabelOk (releasedPpm : Nat) (warning legacy : Bool) (placed d : Date) : Bool :=
  !formaldehydeWarningRequired releasedPpm || warning ||
    (legacy && decide (placed ≤ formaldehydePlacingEnd) && decide (d ≤ formaldehydeAvailableEnd))

/-- Annex V, preamble point 2: after 31 July 2026 no product above 10 ppm may lack the
    warning. -/
theorem formaldehyde_after_transition (ppm : Nat) (h : 10 < ppm) (legacy : Bool) (placed d : Date)
    (hd : formaldehydeAvailableEnd < d) : formaldehydeLabelOk ppm false legacy placed d = false := by
  have h1 : ¬ d ≤ formaldehydeAvailableEnd := Nat.not_le.mpr hd
  simp [formaldehydeLabelOk, formaldehydeWarningRequired, h, h1]

/-! ## Art. 16: nanomaterials -/

/-- Art. 16(2), (3): the facts of a product relevant to the nanomaterial notification. -/
structure NanoFacts where
  containsNano : Bool
  /-- Art. 16(2): every nanomaterial is a colorant, UV-filter or preservative regulated under
      Art. 14. -/
  onlyArt14Regulated : Bool := false
  /-- Art. 16(3), third subparagraph: conformity with Annex III. -/
  annexIIIConform : Bool := false
  /-- Art. 16(3), first subparagraph: placed by the same responsible person before
      11 January 2013. -/
  legacy : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(2), (3): the specific nanomaterial notification is required. -/
def nanoNotificationRequired (f : NanoFacts) : Bool :=
  f.containsNano && !f.onlyArt14Regulated && !f.annexIIIConform

/-- Art. 16(3): the nanomaterial notification (date `notified`, if any) is in time for a
    placing on `placing`. -/
def nanoNotifiedInTime (f : NanoFacts) (placing : Date) (notified : Option Date) : Bool :=
  if nanoNotificationRequired f then
    match notified with
    | none => false
    | some n =>
      if f.legacy then decide (nanoLegacyStart ≤ n) && decide (n ≤ nanoLegacyEnd)
      else decide (n.addMonths 6 ≤ placing)
  else true

/-- Art. 16(3): for a new product the nanomaterial notification is at least six months before
    the placing. -/
theorem nano_six_months (f : NanoFacts) (placing n : Date) (hr : nanoNotificationRequired f = true)
    (hl : f.legacy = false) (h : nanoNotifiedInTime f placing (some n) = true) :
    n.addMonths 6 ≤ placing := by
  simp only [nanoNotifiedInTime, hr, hl, ite_true, Bool.false_eq_true, ite_false] at h
  exact of_decide_eq_true h

/-- Art. 16(3): without any notification a product requiring one is never in time. -/
theorem nano_unnotified (f : NanoFacts) (placing : Date) (hr : nanoNotificationRequired f = true) :
    nanoNotifiedInTime f placing none = false := by
  simp [nanoNotifiedInTime, hr]

/-- Art. 16(2): a product whose only nanomaterial is a UV-filter regulated under Art. 14 needs
    no Art. 16(3) notification (counterexample to "every nano product is notified six months
    before"). -/
theorem nano_uvFilter_exempt :
    nanoNotifiedInTime ⟨true, true, false, false⟩ ⟨2026, 12, 1⟩ none = true := by decide

/-- Art. 16(3): five and a half months is not enough. -/
theorem nano_too_late :
    nanoNotifiedInTime ⟨true, false, false, false⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 1, 15⟩) = false := by
  decide

/-! ## Art. 18: animal testing -/

/-- Art. 18(2): the test endpoints with the later deadline, and the others. -/
inductive Endpoint where
  | repeatedDoseToxicity | reproductiveToxicity | toxicokinetics | other
  deriving DecidableEq, Repr

/-- Art. 18(2): end of the implementation period of Art. 18(1)(a), (b) for an endpoint. -/
def marketingBanFrom : Endpoint → Date
  | .other => animalBanGeneral
  | _ => animalBanFinal

/-- Art. 18(1)(a), (b): an animal test (other than a validated alternative method) on the final
    formulation or an ingredient. -/
structure AnimalTest where
  date : Date
  endpoint : Endpoint
  /-- Art. 18(1)(a), (b): an alternative method validated and adopted at Union level before
      the deadline, if any. -/
  alternativeValidatedOn : Option Date := none
  /-- "In order to meet the requirements of this Regulation", read with C-592/14: the data is
      relied on to prove safety for the Union market. -/
  reliedOnForEU : Bool
  /-- Art. 18(2), sixth subparagraph: derogation authorised by the Commission. -/
  derogation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(1)(a), (b): the test triggers the marketing ban. -/
def triggersMarketingBan (t : AnimalTest) : Bool :=
  t.reliedOnForEU && !t.derogation &&
    (decide (marketingBanFrom t.endpoint ≤ t.date) ||
      match t.alternativeValidatedOn with
      | none => false
      | some v => decide (v ≤ t.date))

/-- Art. 18(1)(a), (b): placing on the market is prohibited because of animal tests. -/
def marketingBanned (tests : List AnimalTest) : Bool := tests.any triggersMarketingBan

/-- Art. 18(1)(c): testing of finished products within the Union is prohibited outright. -/
def finishedProductTestingInEUProhibited : Bool := true

/-- Helper for Art. 18(2): every endpoint's deadline is at the latest 11 March 2013. -/
theorem marketingBanFrom_le (e : Endpoint) : marketingBanFrom e ≤ animalBanFinal := by
  cases e <;> decide

/-- Art. 18(2): from 11 March 2013 the marketing ban covers every endpoint. -/
theorem ban_all_endpoints (t : AnimalTest) (hd : animalBanFinal ≤ t.date)
    (hr : t.reliedOnForEU = true) (hn : t.derogation = false) :
    triggersMarketingBan t = true := by
  have h1 : marketingBanFrom t.endpoint ≤ t.date :=
    Nat.le_trans (marketingBanFrom_le t.endpoint) hd
  simp [triggersMarketingBan, hr, hn, h1]

/-- C-592/14: a test whose data is not relied on for the Union market does not trigger the
    ban. -/
theorem not_relied_no_ban (t : AnimalTest) (h : t.reliedOnForEU = false) :
    triggersMarketingBan t = false := by
  simp [triggersMarketingBan, h]

/-- Art. 18(2): a 2011 reproductive toxicity test (no alternative validated) did not yet trigger
    the ban, while a 2011 test on another endpoint did. -/
theorem endpoint_matters_before_2013 :
    triggersMarketingBan ⟨⟨2011, 6, 1⟩, .reproductiveToxicity, none, true, false⟩ = false ∧
    triggersMarketingBan ⟨⟨2011, 6, 1⟩, .other, none, true, false⟩ = true := by
  decide

/-! ## Art. 19: labelling -/

/-- Art. 19(1)(b): the nominal content must be given (`contentUnits` in mg or µl). -/
def nominalContentRequired (contentUnits : Nat) (freeSample singleApplication : Bool) : Bool :=
  decide (5000 ≤ contentUnits) && !freeSample && !singleApplication

/-- Art. 19(1)(c): the date of minimum durability is mandatory (durability in months). -/
def bestBeforeRequired (durabilityMonths : Nat) : Bool := decide (durabilityMonths ≤ 30)

/-- Art. 19(1)(c), fourth subparagraph: the period after opening is required. -/
def paoRequired (durabilityMonths : Nat) (paoRelevant : Bool) : Bool :=
  decide (30 < durabilityMonths) && paoRelevant

/-- Art. 19(1)(c): the durability marks on the label. -/
structure DurabilityLabel where
  bestBefore : Bool
  pao : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1)(c): the label carries every required durability mark. -/
def durabilityLabelOk (months : Nat) (paoRelevant : Bool) (l : DurabilityLabel) : Bool :=
  (!bestBeforeRequired months || l.bestBefore) && (!paoRequired months paoRelevant || l.pao)

/-- Art. 19(1)(c): the two requirements never apply together. -/
theorem durability_exclusive (m : Nat) (r : Bool) :
    ¬ (bestBeforeRequired m = true ∧ paoRequired m r = true) := by
  simp only [bestBeforeRequired, paoRequired, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Art. 19(1)(c): where durability after opening is relevant, exactly one mark is required. -/
theorem durability_one_required (m : Nat) :
    bestBeforeRequired m = true ∨ paoRequired m true = true := by
  simp only [bestBeforeRequired, paoRequired, Bool.and_true, decide_eq_true_eq]
  omega

/-- Art. 19(1)(c): a product with a durability of 30 months or less needs the date, whatever
    else it shows. -/
theorem short_durability_needs_date (m : Nat) (h : m ≤ 30) (r : Bool) (l : DurabilityLabel)
    (hl : l.bestBefore = false) : durabilityLabelOk m r l = false := by
  simp [durabilityLabelOk, bestBeforeRequired, h, hl]

/-- Art. 19(1)(c): a product of more than 30 months showing both marks complies (the date is
    "not mandatory", not forbidden). -/
theorem both_marks_ok : durabilityLabelOk 36 true ⟨true, true⟩ = true := by decide

/-- Art. 19(1)(g): order of the list of ingredients (concentrations in pcm, in listed order):
    ingredients of 1 % or more first, in descending order; those below 1 % in any order after. -/
def ingredientOrderOk : List Nat → Bool
  | a :: b :: rest => (decide (b < 1000) || (decide (1000 ≤ a) && decide (b ≤ a))) &&
      ingredientOrderOk (b :: rest)
  | _ => true

/-- Art. 19(1)(g), fifth subparagraph: name in the list, followed by "(nano)" for
    nanomaterials. -/
def listedName (i : Ingredient) : String := if i.nano then i.name ++ " (nano)" else i.name

/-! ## Art. 23: serious undesirable effects -/

/-- Art. 23(1) to (4): who reports. -/
inductive Reporter where
  | responsiblePerson | distributor | endUserOrHealthProfessional
  deriving DecidableEq, Repr

/-- Art. 23(2) to (4): recipients of the transmission by the competent authority. -/
inductive Recipient where
  | otherAuthorities | responsiblePerson
  deriving DecidableEq, Repr

/-- Art. 23(1): the reporter must notify the competent authority of the Member State where the
    effect occurred, without delay. -/
def mustNotify (r : Reporter) (o : Outcome) : Bool :=
  r != .endUserOrHealthProfessional && o.serious

/-- Art. 23(2) to (4): to whom the authority transmits the report. -/
def transmittedTo : Reporter → List Recipient
  | .responsiblePerson => [.otherAuthorities]
  | .distributor => [.otherAuthorities, .responsiblePerson]
  | .endUserOrHealthProfessional => [.otherAuthorities, .responsiblePerson]

/-- Art. 23(1): a minor effect is not a serious undesirable effect and need not be notified. -/
theorem minor_not_notified (r : Reporter) : mustNotify r .minor = false := by
  cases r <;> rfl

/-! ## Placing on the market -/

/-- The file of a product before its placing on the market (Arts. 3 to 19). -/
structure Dossier where
  product : Product
  supply : SupplyFacts
  /-- Art. 3: safe under normal or reasonably foreseeable conditions of use (input). -/
  safe : Bool
  assessment : SafetyAssessment
  pif : PIF
  proofJustified : Bool := false
  notification : Option Notification
  nano : NanoFacts
  nanoNotified : Option Date := none
  productType : ProductType
  ingredients : List Ingredient
  tests : List AnimalTest := []
  durabilityMonths : Nat
  paoRelevant : Bool := true
  label : DurabilityLabel
  deriving Repr

/-- Arts. 3, 4(1), 10, 11, 13, 14 to 16, 18 and 19(1)(c): the product may be placed on the
    market on `placing`. -/
def mayPlace (placing : Date) (d : Dossier) : Bool :=
  isCosmeticProduct d.product && hasResponsiblePerson d.supply && d.safe &&
    assessmentValid placing d.assessment && pifComplete d.proofJustified d.pif &&
    (match d.notification with
      | none => false
      | some n => notificationOk placing d.supply.imported d.nano.containsNano
          (d.ingredients.any isCmr1AB) n) &&
    d.ingredients.all (ingredientOk d.productType) &&
    nanoNotifiedInTime d.nano placing d.nanoNotified &&
    !marketingBanned d.tests &&
    durabilityLabelOk d.durabilityMonths d.paoRelevant d.label

/-- Art. 15(2), Art. 5(1): a product that may be placed contains no intentionally used CMR 1A or
    1B substance outside the exception. -/
theorem mayPlace_cmr (p : Date) (d : Dossier) (h : mayPlace p d = true) (i : Ingredient)
    (hi : i ∈ d.ingredients) (hc : isCmr1AB i = true) (ht : i.unavoidableTrace = false) :
    exceptionMet i = true := by
  simp only [mayPlace, Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.1.1.2 i hi
  by_cases hx : exceptionMet i = true
  · exact hx
  · simp at hx
    rw [cmr1AB_prohibited d.productType i hc hx ht] at this
    exact absurd this (by decide)

end EuLaw.Health.Cosmetics
