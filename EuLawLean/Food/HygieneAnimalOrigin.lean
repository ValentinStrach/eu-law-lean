import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar

/-!
# Hygiene of food of animal origin, Regulation (EC) No 853/2004

Regulation (EC) No 853/2004 of the European Parliament and of the Council of 29 April 2004
laying down specific hygiene rules for food of animal origin (OJ L 139, 30.4.2004, p. 55,
corrected OJ L 226, 25.6.2004, p. 22), ELI <http://data.europa.eu/eli/reg/2004/853/oj>.

Source: consolidated version 02004R0853-20260507 (7 May 2026), retrieved from CELLAR. It
includes the amending acts recorded by CELLAR up to Commission Delegated Regulation (EU)
2026/252 (Annex III). Commission Delegated Regulation (EU) 2026/1829 of 24 July 2026 is later
than the version used; its text (read on CELLAR) replaces Annex II Section I point A.3
(exemptions from the identification mark for egg packs and unpurified live bivalve molluscs)
and amends Annex III Section VII (live bivalve molluscs, TRACES registration document), none of
which is modelled here. Pending: the food and feed safety simplification omnibus,
COM(2025) 1030, amends this Regulation; it is not modelled.

Checked figures and rules:
* Art. 1(1), (2): the Regulation supplements Regulation (EC) No 852/2004 for unprocessed and
  processed products of animal origin; it does not apply to food containing both products of
  plant origin and processed products of animal origin (composite products), unless expressly
  indicated.
* Art. 1(3): exclusions (a) primary production for private domestic use, (b) domestic
  preparation for private domestic consumption, (c) direct supply by the producer of small
  quantities of primary products to the final consumer or to local retail directly supplying
  the final consumer, (d) the same for poultry and lagomorph meat slaughtered on the farm,
  (e) hunters supplying small quantities of wild game.
* Art. 1(5): no application to retail, except supply to another establishment, unless the
  operations are only storage or transport (then only the Annex III temperature requirements
  apply) or the supply is to other retail establishments only and marginal, localised and
  restricted; Member States may extend the Regulation to retail (Art. 1(5)(c)).
* Art. 2: definitions by reference to Regulations 178/2002, 852/2004 and Annex I.
* Art. 3(1): compliance with Annexes II and III. Art. 3(2): only potable water, or clean water
  where permitted, may remove surface contamination, unless the substance is approved by the
  Commission, under its conditions of use.
* Art. 4(1): products of animal origin manufactured in the Union are placed on the market only
  if handled exclusively in registered establishments or, where required, approved ones.
  Art. 4(2): establishments handling products for which Annex III lays down requirements need
  approval, except those carrying out only primary production, transport, storage of products
  not requiring temperature control, or retail outside Art. 1(5)(b). Art. 4(3): approval after
  an on-site visit, or conditional approval. Art. 4(4): the establishment ceases to operate if
  approval is withdrawn or a conditional approval is neither prolonged nor made full.
* Art. 5(1): products from approved establishments bear a health mark (Regulation 854/2004,
  now Regulation (EU) 2017/625) or, where none is provided for, an identification mark under
  Annex II Section I. Art. 5(2): an identification mark only on products made in compliance.
  Art. 5(3): a health mark may be removed from meat only when it is cut, processed or worked.
* Annex II Section I: the mark is applied before the product leaves the establishment
  (point 1), shows the country (full name or the two-letter code; point 6 lists the Member
  State codes, transcribed as in the version used) and the approval number (point 7); in the
  Union it is oval and includes one of the abbreviations EC, EU, EL, UE, EE, AE, ES, EU with
  acute accent (point 8); marks applied outside the Union must not include them.
* Art. 6(1): imports only from listed third countries and (where applicable) listed
  establishments; meat products from listed slaughterhouses and cutting plants; live bivalve
  molluscs from listed production areas; compliance with this Regulation (including Art. 5),
  with 852/2004 and with import conditions; certificates. Art. 6(2): derogation for fishery
  products. Art. 6(3): availability for border control and post-import operations under
  Annex III.
* Art. 15: application from 1 January 2006.
* Annex III Section IX Chapter I Part II.B.2: raw milk cooled immediately to not more than
  8 °C (daily collection) or 6 °C (otherwise); B.3: not more than 10 °C on arrival; B.4:
  exemption when the milk meets the Part III criteria and is processed within two hours of
  milking or a higher temperature is authorised for technological reasons.
* Annex III Section IX Chapter I Part III.3: raw cows' milk: plate count at 30 °C at most
  100 000 per ml (rolling geometric average over two months, at least two samples per month),
  somatic cells at most 400 000 per ml (rolling geometric average over three months, at least
  one sample per month); raw milk of other species: plate count at most 1 500 000 per ml, or
  500 000 per ml if intended for raw-milk products made without heat treatment.
* Annex III Section IX Chapter II Part I.1: on acceptance at a processing establishment milk
  is cooled to not more than 6 °C.
* Annex III Section V Chapter III: raw material stored before mincing at not more than 4 °C
  (poultry), 3 °C (offal), 7 °C (other meat) (point 1); minced meat prepared within 3 days
  (poultry), 6 days (other) or 15 days (boned vacuum-packed beef and veal) of slaughter
  (point 2(b)); minced meat chilled to not more than 2 °C, meat preparations to 4 °C, or frozen
  to not more than -18 °C (point 2(c)).

Not modelled: Arts. 7 (documents), 8 (Swedish and Finnish salmonella guarantees), 10 to 14
(delegated and implementing powers, committee, EFSA, report), Annex I (definitions), Annex II
Sections II to IV, and Annex III other than the figures above.

Units: temperatures in tenths of a degree Celsius (`Int`), counts per ml.

Assumptions:
* The rolling geometric average is at most the limit iff the product of the n samples is at
  most the limit to the power n; this is exact over the naturals and avoids roots.
* The rolling period of n months ending on day `d` holds the samples taken on a date `s` with
  `s ≤ d < s + n months` (`Date.addMonths` applied to the sample date, so at month ends a
  sample on the 31st is treated as on the last day of the shorter month); the k-th month counted
  back from `d` holds the samples with `s + k months ≤ d < s + (k+1) months`. "At least two
  samples per month" is checked in each such month.
* Art. 15: the date of application is 1 January 2006, reading the floor of the third
  paragraph as the governing date (852/2004, 854/2004 and Directive 2004/41 entered into force
  in 2004, so 18 months later is before that floor).
* The competent authority's alternative methodology for somatic cells (seasonal variations)
  is not modelled: the three-month default applies.
* Whether a product is one for which Annex III lays down requirements is fixed per category:
  the sixteen sections of Annex III; other products of animal origin (for example honey) are
  outside Art. 4(2).
* Registration, approval, listing of third countries and establishments, conformity with the
  Regulation and the qualitative conditions of Art. 6 are Boolean inputs.
* Retail outside the Regulation (Art. 1(5)(a)) and retail inside it (Art. 1(5)(b)) are
  distinguished by an input; "small quantities" and "local" in Art. 1(3) are left to national
  law (Art. 1(4)) and are inputs.
-/

namespace EuLaw.Food.HygieneAnimalOrigin

open EuLaw.Time

/-! ## Art. 1: scope -/

/-- Art. 1(3): activities outside the Regulation. -/
inductive Exclusion where
  /-- (a) primary production for private domestic use. -/
  | privatePrimaryProduction
  /-- (b) domestic preparation, handling or storage for private domestic consumption. -/
  | domesticPreparation
  /-- (c) direct supply by the producer of small quantities of primary products to the final
      consumer or to local retail directly supplying the final consumer. -/
  | directSupplySmallPrimary
  /-- (d) the same for poultry and lagomorph meat slaughtered on the farm. -/
  | directSupplyFarmPoultry
  /-- (e) hunters supplying small quantities of wild game or wild game meat. -/
  | hunterSmallGame
  deriving DecidableEq, Repr

/-- Art. 1: the facts that decide whether the Regulation applies to an activity. -/
structure Activity where
  /-- Art. 1(3): an excluded activity, if any. -/
  exclusion : Option Exclusion := none
  /-- Art. 1(2): food containing both plant products and processed products of animal origin. -/
  compositeProduct : Bool := false
  /-- Art. 1(5): a retail activity. -/
  retail : Bool := false
  /-- Art. 1(5)(b): supply of food of animal origin to another establishment. -/
  suppliesOtherEstablishment : Bool := false
  /-- Art. 1(5)(b)(i): the operations are only storage or transport. -/
  storageOrTransportOnly : Bool := false
  /-- Art. 1(5)(b)(ii): supply to other retail only, marginal, localised and restricted. -/
  marginalRetailToRetail : Bool := false
  /-- Art. 1(5)(c): a national measure extends the Regulation to this retail establishment. -/
  nationalExtension : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(5)(b): retail to which the Regulation applies. -/
def retailCovered (a : Activity) : Bool :=
  a.suppliesOtherEstablishment && !a.storageOrTransportOnly && !a.marginalRetailToRetail

/-- Art. 1(1) to (3) and (5): the Regulation applies to the activity. -/
def applies (a : Activity) : Bool :=
  a.exclusion.isNone && !a.compositeProduct &&
    (!a.retail || retailCovered a || a.nationalExtension)

/-- Art. 1(5)(b)(i): retail storage or transport for supply to another establishment: only the
    Annex III temperature requirements apply. -/
def temperatureRulesOnly (a : Activity) : Bool :=
  a.retail && a.suppliesOtherEstablishment && a.storageOrTransportOnly && !a.nationalExtension

/-- Art. 1(3): an excluded activity is outside the Regulation. -/
theorem excluded_not_applies (a : Activity) (e : Exclusion) (h : a.exclusion = some e) :
    applies a = false := by
  simp [applies, h]

/-- Art. 1(5)(a): retail to the final consumer only is outside the Regulation, unless a
    Member State extends it. -/
theorem consumerRetail_not_applies (a : Activity) (hr : a.retail = true)
    (hs : a.suppliesOtherEstablishment = false) (hn : a.nationalExtension = false) :
    applies a = false := by
  simp [applies, retailCovered, hr, hs, hn]

/-- Art. 1(5)(b)(i): storage-only retail is outside the full Regulation but under the
    temperature rules. -/
theorem storageRetail_temperatureOnly (a : Activity) (hr : a.retail = true)
    (hs : a.suppliesOtherEstablishment = true) (ho : a.storageOrTransportOnly = true)
    (hn : a.nationalExtension = false) :
    applies a = false ∧ temperatureRulesOnly a = true := by
  simp [applies, retailCovered, temperatureRulesOnly, hr, hs, ho, hn]

/-! ## Art. 3(2): removal of surface contamination -/

/-- Art. 3(2): what is used to remove surface contamination. -/
inductive Decontaminant where
  /-- Potable water. -/
  | potableWater
  /-- Clean water. -/
  | cleanWater
  /-- A substance approved by the Commission (delegated act under Art. 11a). -/
  | approvedSubstance
  /-- Any other substance. -/
  | otherSubstance
  deriving DecidableEq, Repr

/-- Art. 3(2): the use is lawful. `cleanWaterPermitted`: Regulation 852/2004 or this
    Regulation permits clean water for this product; `conditionsMet`: the conditions of use
    adopted with the approval are met. -/
def decontaminationAllowed (d : Decontaminant) (cleanWaterPermitted conditionsMet : Bool) :
    Bool :=
  match d with
  | .potableWater => true
  | .cleanWater => cleanWaterPermitted
  | .approvedSubstance => conditionsMet
  | .otherSubstance => false

/-- Art. 3(2): an unapproved substance is never allowed. -/
theorem otherSubstance_forbidden (c k : Bool) :
    decontaminationAllowed .otherSubstance c k = false := rfl

/-- Art. 3(2): potable water is always allowed. -/
theorem potableWater_allowed (c k : Bool) :
    decontaminationAllowed .potableWater c k = true := rfl

/-! ## Art. 4: registration and approval of establishments -/

/-- Products of animal origin, by the Sections of Annex III that lay down requirements, plus
    products for which Annex III lays down none. -/
inductive Product where
  /-- Section I: meat of domestic ungulates. -/
  | domesticUngulateMeat
  /-- Section II: meat from poultry and lagomorphs. -/
  | poultryLagomorphMeat
  /-- Section III: meat of farmed game. -/
  | farmedGameMeat
  /-- Section IV: wild game meat. -/
  | wildGameMeat
  /-- Section V: minced meat, meat preparations and MSM. -/
  | mincedMeatPreparationsMSM
  /-- Section VI: meat products. -/
  | meatProducts
  /-- Section VII: live bivalve molluscs. -/
  | liveBivalveMolluscs
  /-- Section VIII: fishery products. -/
  | fisheryProducts
  /-- Section IX: raw milk, colostrum, dairy and colostrum-based products. -/
  | milkAndDairy
  /-- Section X: eggs and egg products. -/
  | eggs
  /-- Section XI: frogs' legs and snails. -/
  | frogsLegsSnails
  /-- Section XII: rendered animal fats and greaves. -/
  | renderedFats
  /-- Section XIII: treated stomachs, bladders and intestines. -/
  | treatedStomachs
  /-- Section XIV: gelatine. -/
  | gelatine
  /-- Section XV: collagen. -/
  | collagen
  /-- Section XVI: highly refined products. -/
  | highlyRefined
  /-- Products of animal origin for which Annex III lays down no requirements (e.g. honey). -/
  | otherAnimalOrigin
  deriving DecidableEq, Repr

/-- Art. 4(2): Annex III lays down requirements for the product. -/
def Product.annexIII : Product → Bool
  | .otherAnimalOrigin => false
  | _ => true

/-- Art. 4(2): operations carried out by an establishment. -/
inductive Operation where
  /-- (a) primary production. -/
  | primaryProduction
  /-- (b) transport operations. -/
  | transport
  /-- (c) storage of products not requiring temperature-controlled storage. -/
  | ambientStorage
  /-- Storage of products requiring temperature control (not exempt). -/
  | coldStorage
  /-- (d) retail other than retail covered by Art. 1(5)(b). -/
  | retailExempt
  /-- Retail covered by Art. 1(5)(b) (not exempt). -/
  | retailCovered
  /-- Slaughter, cutting, processing, packing or other handling (not exempt). -/
  | handling
  deriving DecidableEq, Repr

/-- Art. 4(2)(a) to (d): operations that alone do not require approval. -/
def Operation.exempt : Operation → Bool
  | .primaryProduction | .transport | .ambientStorage | .retailExempt => true
  | _ => false

/-- Art. 4: an establishment. -/
structure Establishment where
  /-- Products of animal origin handled. -/
  products : List Product
  /-- Operations carried out. -/
  operations : List Operation
  /-- Art. 4(1)(a): meets the requirements of 852/2004, Annexes II and III and food law. -/
  meetsRequirements : Bool := true
  /-- Art. 4(1)(b): registered by the competent authority. -/
  registered : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(2): approval is required: the establishment handles a product for which Annex III
    lays down requirements and does not carry out only exempt operations. -/
def needsApproval (e : Establishment) : Bool :=
  e.products.any Product.annexIII && !e.operations.all Operation.exempt

/-- Art. 4(3), (4): the approval status. -/
inductive ApprovalStatus where
  /-- No approval. -/
  | none
  /-- Art. 4(3)(b): conditional approval, still running. -/
  | conditional
  /-- Art. 4(3)(a): approval after an on-site visit. -/
  | full
  /-- Art. 4(4): approval withdrawn. -/
  | withdrawn
  /-- Art. 4(4): conditional approval neither prolonged nor made full. -/
  | conditionalLapsed
  deriving DecidableEq, Repr

/-- Art. 4(3): the status allows the establishment to operate. -/
def ApprovalStatus.allowsOperation : ApprovalStatus → Bool
  | .conditional | .full => true
  | _ => false

/-- Art. 4(1) to (4): the establishment may operate and place products on the market. -/
def mayOperate (e : Establishment) (s : ApprovalStatus) : Bool :=
  e.meetsRequirements && (if needsApproval e then s.allowsOperation else e.registered)

/-- Art. 4(2): an establishment handling an Annex III product in a non-exempt operation needs
    approval. -/
theorem annexIII_needsApproval (e : Establishment) (p : Product) (o : Operation)
    (hp : p ∈ e.products) (ha : p.annexIII = true) (ho : o ∈ e.operations)
    (hx : o.exempt = false) : needsApproval e = true := by
  simp only [needsApproval, Bool.and_eq_true, List.any_eq_true, Bool.not_eq_true',
    List.all_eq_false]
  exact ⟨⟨p, hp, ha⟩, ⟨o, ho, by simp [hx]⟩⟩

/-- Art. 4(2), (3): such an establishment cannot operate without (conditional) approval, even
    if registered. -/
theorem no_approval_no_operation (e : Establishment) (h : needsApproval e = true) :
    mayOperate e .none = false ∧ mayOperate e .withdrawn = false ∧
      mayOperate e .conditionalLapsed = false := by
  simp [mayOperate, h, ApprovalStatus.allowsOperation]

/-- Art. 4(3)(b): conditional approval suffices to operate. -/
theorem conditional_allows (e : Establishment) (h : needsApproval e = true)
    (hm : e.meetsRequirements = true) : mayOperate e .conditional = true := by
  simp [mayOperate, h, hm, ApprovalStatus.allowsOperation]

/-- Art. 4(2): establishments handling only products outside Annex III need only
    registration. -/
theorem noAnnexIII_noApproval (e : Establishment)
    (h : ∀ p ∈ e.products, p.annexIII = false) : needsApproval e = false := by
  have : e.products.any Product.annexIII = false := by
    rw [List.any_eq_false]; intro p hp; simp [h p hp]
  simp [needsApproval, this]

/-- Art. 4(2)(b): a pure transport operator needs no approval, whatever it carries. -/
theorem transportOnly_noApproval (ps : List Product) :
    needsApproval ⟨ps, [.transport], true, true⟩ = false := by
  simp [needsApproval, Operation.exempt]

/-- Art. 4(1), read with Art. 14(1) of Regulation (EC) No 178/2002 (reused from
    `GeneralFoodLaw`): a product of animal origin may be placed on the market only if the
    establishment may operate and the food is safe. -/
def mayPlaceOnMarket (e : Establishment) (s : ApprovalStatus)
    (a : GeneralFoodLaw.SafetyAssessment) : Bool :=
  mayOperate e s && GeneralFoodLaw.mayBePlacedOnMarket a

/-- Art. 4(1) with Art. 14 of Regulation 178/2002: approval does not cure unsafe food (for
    example food unfit for human consumption). -/
theorem approval_does_not_cure_unsafe (e : Establishment) (s : ApprovalStatus)
    (a : GeneralFoodLaw.SafetyAssessment) (h : a.unfit = true) :
    mayPlaceOnMarket e s a = false := by
  simp [mayPlaceOnMarket, GeneralFoodLaw.mayBePlacedOnMarket,
    GeneralFoodLaw.unfit_unsafe a h]

/-! ## Art. 5 and Annex II Section I: health and identification marking -/

/-- Annex II Section I point 6, second subparagraph: the Member State codes as listed in the
    version used, with UK(NI) for Northern Ireland. -/
def memberStateCodes : List String :=
  ["BE", "BG", "CZ", "DK", "DE", "EE", "GR", "ES", "FR", "HR", "IE", "IT", "CY", "LV", "LT",
   "LU", "HU", "MT", "NL", "AT", "PL", "PT", "SI", "SK", "FI", "RO", "SE", "UK(NI)"]

/-- Annex II Section I point 8: the abbreviations of 'European Union'. -/
def euAbbreviations : List String := ["EC", "EU", "EL", "UE", "EE", "AE", "ES", "EÚ"]

/-- Annex II Section I point 6: the country, written in full or as a two-letter code. -/
inductive CountryIndication where
  /-- The name written out in full. -/
  | fullName (name : String)
  /-- The two-letter code. -/
  | code (c : String)
  deriving DecidableEq, Repr

/-- Annex II Section I point 6: the indication is acceptable (codes of Member States must be
    those listed; a full name must not be empty). -/
def CountryIndication.ok (inUnion : Bool) : CountryIndication → Bool
  | .fullName n => !n.isEmpty
  | .code c => if inUnion then memberStateCodes.contains c else c.length == 2

/-- Annex II Section I: an identification mark. -/
structure IdMark where
  /-- Point 6: the country. -/
  country : CountryIndication
  /-- Point 7: the approval number of the establishment. -/
  approvalNumber : String
  /-- Point 8: oval shape. -/
  oval : Bool
  /-- Point 8: the abbreviation of 'European Union', if any. -/
  euAbbrev : Option String
  /-- Point 5: legible, indelible, easily decipherable. -/
  legible : Bool := true
  deriving DecidableEq, Repr

/-- Annex II Section I points 5 to 8: the mark is in the required form. `inUnion`: applied
    in an establishment in the Union. -/
def IdMark.valid (inUnion : Bool) (m : IdMark) : Bool :=
  m.legible && m.country.ok inUnion && !m.approvalNumber.isEmpty &&
    (if inUnion then m.oval && m.euAbbrev.any euAbbreviations.contains
     else m.euAbbrev.isNone)

/-- Art. 5(1): the marking regime: a health mark where official control rules provide for
    one, otherwise an identification mark. -/
inductive MarkRegime where
  /-- Art. 5(1)(a): health mark under the official control rules. -/
  | healthMark
  /-- Art. 5(1)(b): identification mark under Annex II Section I. -/
  | identificationMark
  deriving DecidableEq, Repr

/-- Art. 5(1): a product handled in an approval-subject establishment may be placed on the
    market only with the mark required by its regime. -/
def markingOk (approvalSubject : Bool) (r : MarkRegime) (inUnion healthMarkApplied : Bool)
    (m : Option IdMark) : Bool :=
  !approvalSubject ||
    match r with
    | .healthMark => healthMarkApplied
    | .identificationMark => m.any (IdMark.valid inUnion)

/-- Annex II Section I point 8: a mark applied outside the Union must not bear 'EU' (or any of
    its abbreviations). -/
theorem thirdCountry_no_euAbbrev (m : IdMark) (a : String) (h : m.euAbbrev = some a) :
    m.valid false = false := by
  simp [IdMark.valid, h]

/-- Annex II Section I point 8: a Union mark that is not oval is invalid. -/
theorem union_needs_oval (m : IdMark) (h : m.oval = false) : m.valid true = false := by
  simp [IdMark.valid, h]

/-! ## Art. 6: imports -/

/-- Art. 6(1), (3): the checks for an import from a third country. -/
structure ImportCase where
  /-- Art. 6(1)(a): the third country is listed for the product. -/
  countryListed : Bool
  /-- Art. 6(1)(b)(i): the dispatching establishment is listed (`none`: no list applies). -/
  establishmentListed : Option Bool := none
  /-- Art. 6(1)(b)(ii): meat-based products: the meat comes from listed or approved
      slaughterhouses and cutting plants (`none`: not a meat-based product). -/
  meatFromListedPlants : Option Bool := none
  /-- Art. 6(1)(b)(iii): live bivalve molluscs etc.: listed production area (`none`: n/a). -/
  productionAreaListed : Option Bool := none
  /-- Art. 6(1)(c)(i): the product meets this Regulation, including Art. 5. -/
  meetsRegulation : Bool
  /-- Art. 6(1)(c)(ii): the product meets Regulation 852/2004. -/
  meets852 : Bool
  /-- Art. 6(1)(c)(iii): any import conditions of Union law are met. -/
  importConditions : Bool
  /-- Art. 6(1)(d): certificates and documents where applicable. -/
  certificates : Bool
  /-- Art. 6(3)(a): made available for border control. -/
  availableForControl : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(1): an optional list requirement is met. -/
def listOk (o : Option Bool) : Bool := o.getD true

/-- Art. 6(1) and (3)(a): the import may take place. -/
def importAllowed (c : ImportCase) : Bool :=
  c.countryListed && listOk c.establishmentListed && listOk c.meatFromListedPlants &&
    listOk c.productionAreaListed && c.meetsRegulation && c.meets852 && c.importConditions &&
    c.certificates && c.availableForControl

/-- Art. 6(1)(a): no import from a third country that is not listed. -/
theorem unlisted_country_no_import (c : ImportCase) (h : c.countryListed = false) :
    importAllowed c = false := by
  simp [importAllowed, h]

/-! ## Art. 15: application -/

/-- Art. 15: the Regulation applies from 1 January 2006. -/
def applicationDate : Date := ⟨2006, 1, 1⟩

/-! ## Annex III Section IX: raw milk criteria -/

/-- Annex III Section IX Chapter I Part III.3: the rolling geometric average of the samples is
    at most `limit`: the product of n samples is at most `limit ^ n`. -/
def geoMeanAtMost (xs : List Nat) (limit : Nat) : Bool :=
  decide (xs.foldr (· * ·) 1 ≤ limit ^ xs.length)

/-- Helper for Annex III Section IX: if every sample is within the limit, the geometric
    average is too. -/
theorem geoMeanAtMost_of_all (xs : List Nat) (limit : Nat) (h : ∀ x ∈ xs, x ≤ limit) :
    geoMeanAtMost xs limit = true := by
  simp only [geoMeanAtMost, decide_eq_true_eq]
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldr_cons, List.length_cons, Nat.pow_succ]
    have hx : x ≤ limit := h x (by simp)
    have hr := ih (fun y hy => h y (by simp [hy]))
    rw [Nat.mul_comm (limit ^ xs.length) limit]
    exact Nat.mul_le_mul hx hr

/-- Helper for Annex III Section IX: lowering one sample keeps the average within the limit. -/
theorem geoMeanAtMost_lower (x y : Nat) (xs : List Nat) (limit : Nat) (hxy : x ≤ y)
    (h : geoMeanAtMost (y :: xs) limit = true) : geoMeanAtMost (x :: xs) limit = true := by
  unfold geoMeanAtMost at *
  have h' := of_decide_eq_true h
  simp only [List.foldr_cons, List.length_cons] at h' ⊢
  exact decide_eq_true (Nat.le_trans (Nat.mul_le_mul_right _ hxy) h')

/-- Annex III Section IX: a counterexample to "every sample must be within the limit": one
    sample of 200 000 per ml with another of 40 000 gives a geometric average of about
    89 443, within 100 000. -/
theorem single_sample_above_limit_ok :
    geoMeanAtMost [200000, 40000] 100000 = true ∧ ¬ (200000 ≤ 100000) := by decide

/-- Annex III Section IX Chapter I Part III: one raw milk sample. -/
structure MilkSample where
  /-- Date of sampling. -/
  date : Date
  /-- Plate count at 30 °C per ml. -/
  plateCount : Nat
  /-- Somatic cell count per ml. -/
  somaticCells : Nat
  deriving DecidableEq, Repr

/-- Annex III Section IX Part III.3, footnotes: the sample falls in the rolling period of
    `months` months ending on `d`. -/
def inPeriod (d : Date) (months : Nat) (s : MilkSample) : Bool :=
  decide (s.date ≤ d) && decide (d < s.date.addMonths months)

/-- Annex III Section IX Part III.3, footnotes: the sample falls in the k-th month counted back
    from `d`. -/
def inMonthBack (d : Date) (k : Nat) (s : MilkSample) : Bool :=
  decide (s.date.addMonths k ≤ d) && decide (d < s.date.addMonths (k + 1))

/-- Annex III Section IX Part III.3, footnotes: at least `perMonth` samples in each of the
    `months` months of the period. -/
def frequencyOk (samples : List MilkSample) (d : Date) (months perMonth : Nat) : Bool :=
  (List.range months).all fun k => perMonth ≤ (samples.filter (inMonthBack d k)).length

/-- Annex III Section IX Part III.3: a rolling geometric average criterion. -/
structure Criterion where
  /-- Which count is measured. -/
  measure : MilkSample → Nat
  /-- The limit per ml. -/
  limit : Nat
  /-- Length of the rolling period in months. -/
  months : Nat
  /-- Minimum samples per month. -/
  perMonth : Nat

/-- Annex III Section IX Part III.3: the criterion is met on day `d`. -/
def Criterion.met (c : Criterion) (samples : List MilkSample) (d : Date) : Bool :=
  frequencyOk samples d c.months c.perMonth &&
    geoMeanAtMost ((samples.filter (inPeriod d c.months)).map c.measure) c.limit

/-- Annex III Section IX Part III.3(a)(i): plate count of raw cows' milk, at most 100 000 per
    ml, two months, two samples per month. -/
def cowPlateCount : Criterion := ⟨MilkSample.plateCount, 100000, 2, 2⟩

/-- Annex III Section IX Part III.3(a)(i): somatic cells of raw cows' milk, at most 400 000 per
    ml, three months, one sample per month. -/
def cowSomaticCells : Criterion := ⟨MilkSample.somaticCells, 400000, 3, 1⟩

/-- Annex III Section IX Part III.3(a)(ii): plate count of raw milk of other species, at most
    1 500 000 per ml. -/
def otherPlateCount : Criterion := ⟨MilkSample.plateCount, 1500000, 2, 2⟩

/-- Annex III Section IX Part III.3(b): plate count of raw milk of other species for raw-milk
    products made without heat treatment, at most 500 000 per ml. -/
def otherRawProductPlateCount : Criterion := ⟨MilkSample.plateCount, 500000, 2, 2⟩

/-- Annex III Section IX Part III.3: the species. -/
inductive Species where
  /-- Cows. -/
  | cow
  /-- Other species (goats, sheep, buffaloes, ...). -/
  | other
  deriving DecidableEq, Repr

/-- Annex III Section IX Part III.3: the criteria applicable to raw milk.
    `rawMilkProductNoHeat`: intended for products made with raw milk without heat treatment. -/
def criteria : Species → Bool → List Criterion
  | .cow, _ => [cowPlateCount, cowSomaticCells]
  | .other, false => [otherPlateCount]
  | .other, true => [otherRawProductPlateCount]

/-- Annex III Section IX Part III.3: the raw milk meets the criteria on day `d`. -/
def rawMilkCompliant (sp : Species) (noHeat : Bool) (samples : List MilkSample) (d : Date) :
    Bool :=
  (criteria sp noHeat).all fun c => c.met samples d

/-- Annex III Section IX Part III.3: compliance by rolling averages: if the sampling frequency
    is met and every sample in the period is within the limit, the criterion is met. -/
theorem criterion_met_of_samples (c : Criterion) (samples : List MilkSample) (d : Date)
    (hf : frequencyOk samples d c.months c.perMonth = true)
    (hs : ∀ s ∈ samples, inPeriod d c.months s = true → c.measure s ≤ c.limit) :
    c.met samples d = true := by
  simp only [Criterion.met, hf, Bool.true_and]
  apply geoMeanAtMost_of_all
  intro x hx
  simp only [List.mem_map, List.mem_filter] at hx
  obtain ⟨s, ⟨hm, hp⟩, rfl⟩ := hx
  exact hs s hm hp

/-- Annex III Section IX Part III.3: without the minimum sampling frequency the criterion is not
    met, whatever the counts. -/
theorem criterion_needs_frequency (c : Criterion) (samples : List MilkSample) (d : Date)
    (hf : frequencyOk samples d c.months c.perMonth = false) : c.met samples d = false := by
  simp [Criterion.met, hf]

/-- Annex III Section IX Part III.3: no samples, no compliance for cows' milk. -/
theorem no_samples_not_compliant (d : Date) (b : Bool) :
    rawMilkCompliant .cow b [] d = false := by
  simp [rawMilkCompliant, criteria, Criterion.met, frequencyOk, cowPlateCount,
    cowSomaticCells, List.range_succ]

/-- Annex III Section IX Part III.3: the limit for raw-milk products of other species is
    stricter than the general limit, and the cows' limit stricter than both. -/
theorem plateCount_limits_ordered :
    cowPlateCount.limit < otherRawProductPlateCount.limit ∧
      otherRawProductPlateCount.limit < otherPlateCount.limit := by decide

/-- Annex III Section IX Part III.3: a witness that the cows' criteria can be met (non-vacuity):
    two samples a month for three months, all within the limits. -/
def witnessSamples : List MilkSample :=
  [⟨⟨2026, 9, 15⟩, 50000, 200000⟩, ⟨⟨2026, 9, 25⟩, 60000, 210000⟩,
   ⟨⟨2026, 10, 15⟩, 40000, 190000⟩, ⟨⟨2026, 10, 25⟩, 70000, 220000⟩,
   ⟨⟨2026, 11, 15⟩, 30000, 180000⟩, ⟨⟨2026, 11, 25⟩, 80000, 230000⟩]

/-- Annex III Section IX Part III.3: non-vacuity: `witnessSamples` comply on 30 November 2026. -/
theorem witness_compliant : rawMilkCompliant .cow false witnessSamples ⟨2026, 11, 30⟩ = true := by
  decide

/-! ## Annex III Section IX: chilling of raw milk -/

/-- Annex III Section IX Chapter I Part II.B.2(a): the chilling limit in tenths of °C: 8 °C
    with daily collection, 6 °C otherwise. -/
def chillLimit (dailyCollection : Bool) : Int := if dailyCollection then 80 else 60

/-- Annex III Section IX Chapter I Part II.B.3: at most 10 °C on arrival. -/
def arrivalLimit : Int := 100

/-- Annex III Section IX Chapter II Part I.1(a): at most 6 °C after acceptance at the
    processing establishment. -/
def processingAcceptanceLimit : Int := 60

/-- Annex III Section IX Chapter I Part II.B.4: the temperature exemption: the milk meets the
    Part III criteria and is processed within two hours of milking or a higher temperature is
    authorised for technological reasons. -/
def chillExempt (meetsCriteria processedWithinTwoHours technologicalAuthorisation : Bool) :
    Bool :=
  meetsCriteria && (processedWithinTwoHours || technologicalAuthorisation)

/-- Annex III Section IX Chapter I Part II.B.2 to 4: storage at the holding at temperature `t`
    (tenths of °C) and arrival at temperature `arrival` are compliant. -/
def chillingCompliant (dailyCollection : Bool) (t arrival : Int) (exempt : Bool) : Bool :=
  exempt || (decide (t ≤ chillLimit dailyCollection) && decide (arrival ≤ arrivalLimit))

/-- Annex III Section IX Part II.B.2(a): without daily collection the limit is stricter. -/
theorem nonDaily_stricter : chillLimit false < chillLimit true := by decide

/-- Annex III Section IX Part II.B.2: colder storage never breaks compliance. -/
theorem chilling_mono (daily ex : Bool) (t t' a : Int) (h : t ≤ t')
    (hc : chillingCompliant daily t' a ex = true) : chillingCompliant daily t a ex = true := by
  simp only [chillingCompliant, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  rcases hc with hc | ⟨h1, h2⟩
  · exact Or.inl hc
  · exact Or.inr ⟨Int.le_trans h h1, h2⟩

/-- Annex III Section IX Part II.B.2(a): milk kept at 7 °C complies with daily collection but
    not with collection every other day (counterexample to a single limit). -/
theorem sevenDegrees_depends_on_collection :
    chillingCompliant true 70 90 false = true ∧ chillingCompliant false 70 90 false = false := by
  decide

/-! ## Annex III Section V: minced meat and meat preparations -/

/-- Annex III Section V Chapter III point 1: raw material for mincing, by kind. -/
inductive RawMaterial where
  /-- Poultry meat. -/
  | poultry
  /-- Offal. -/
  | offal
  /-- Other meat. -/
  | otherMeat
  deriving DecidableEq, Repr

/-- Annex III Section V Chapter III point 1: storage limit for raw material, tenths of °C:
    4 °C poultry, 3 °C offal, 7 °C other meat. -/
def RawMaterial.storageLimit : RawMaterial → Int
  | .poultry => 40
  | .offal => 30
  | .otherMeat => 70

/-- Annex III Section V Chapter III point 2(c): the finished product. -/
inductive MincedProduct where
  /-- Minced meat. -/
  | mincedMeat
  /-- Meat preparations. -/
  | meatPreparation
  deriving DecidableEq, Repr

/-- Annex III Section V Chapter III point 2(c)(i): chilled limit, tenths of °C: 2 °C for minced
    meat, 4 °C for meat preparations. -/
def MincedProduct.chillLimit : MincedProduct → Int
  | .mincedMeat => 20
  | .meatPreparation => 40

/-- Annex III Section V Chapter III point 2(c)(ii): frozen limit, -18 °C. -/
def frozenLimit : Int := -180

/-- Annex III Section V Chapter III point 2(c): the internal temperature `t` is compliant,
    chilled or frozen; it must be kept during storage and transport. -/
def mincedTempOk (p : MincedProduct) (frozen : Bool) (t : Int) : Bool :=
  if frozen then decide (t ≤ frozenLimit) else decide (t ≤ p.chillLimit)

/-- Annex III Section V Chapter III point 2(b): the source meat for minced meat prepared from
    chilled meat. -/
inductive MinceSource where
  /-- (i) poultry. -/
  | poultry
  /-- (ii) other animals. -/
  | other
  /-- (iii) boned, vacuum-packed beef and veal. -/
  | vacuumPackedBeefVeal
  deriving DecidableEq, Repr

/-- Annex III Section V Chapter III point 2(b): days allowed between slaughter and mincing. -/
def MinceSource.maxDays : MinceSource → Nat
  | .poultry => 3
  | .other => 6
  | .vacuumPackedBeefVeal => 15

/-- Annex III Section V Chapter III point 2(b): minced meat from chilled meat prepared in time. -/
def mincedInTime (src : MinceSource) (slaughter prepared : Date) : Bool :=
  decide (prepared ≤ slaughter.addDays src.maxDays)

/-- Annex III Section V Chapter III point 2(c): minced meat has a stricter chilled limit than
    meat preparations, and poultry raw material a stricter one than other meat. -/
theorem minced_limits_ordered :
    MincedProduct.mincedMeat.chillLimit < MincedProduct.meatPreparation.chillLimit ∧
      RawMaterial.poultry.storageLimit < RawMaterial.otherMeat.storageLimit := by decide

/-- Annex III Section V Chapter III point 2(c): 3 °C is acceptable for a meat preparation but
    not for minced meat. -/
theorem threeDegrees_counterexample :
    mincedTempOk .meatPreparation false 30 = true ∧ mincedTempOk .mincedMeat false 30 = false :=
  by decide

/-- Annex III Section V Chapter III point 2(c): a colder product is never less compliant. -/
theorem mincedTemp_mono (p : MincedProduct) (fr : Bool) (t t' : Int) (h : t ≤ t')
    (hc : mincedTempOk p fr t' = true) : mincedTempOk p fr t = true := by
  cases fr <;> simp [mincedTempOk] at * <;> omega

/-- Annex III Section V Chapter III point 2(b): preparing earlier never breaks the time limit. -/
theorem mincedInTime_mono (src : MinceSource) (sl a b : Date) (h : a ≤ b)
    (hb : mincedInTime src sl b = true) : mincedInTime src sl a = true := by
  simp only [mincedInTime, decide_eq_true_eq] at *
  show a.toDays ≤ (sl.addDays src.maxDays).toDays
  exact Nat.le_trans h hb

end EuLaw.Food.HygieneAnimalOrigin
