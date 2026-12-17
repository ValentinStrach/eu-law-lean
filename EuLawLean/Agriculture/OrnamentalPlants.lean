import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Marketing of propagating material of ornamental plants, Directive 98/56/EC

Council Directive 98/56/EC of 20 July 1998 on the marketing of propagating material of
ornamental plants (OJ L 226, 13.8.1998, p. 16), ELI <http://data.europa.eu/eli/dir/1998/56/oj>,
consolidated version 01998L0056-20140630,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01998L0056-20140630>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Regulation (EC) No 806/2003 (committee
procedures, Arts. 17(2) and 18(2)), M2 Directive 2003/61/EC (Community comparative tests and
trials, Art. 14(2) to (7)), M3 Regulation (EU) No 652/2014 (Standing Committee on Plants,
Animals, Food and Feed and Regulation 182/2011, Arts. 17(1) and 18(1)). All three predate the
consolidated version; CELLAR records no later amending act.
Pending proposals were not checked against their text; none is modelled.

Case law: C-135/01 Commission v Germany (20 March 2003, judgment and ruling read on CELLAR in
this run): Germany failed to fulfil its obligations by not transposing the Directive within the
prescribed period (Art. 19(1), 1 July 1999); para. 25: a Member State cannot rely on
difficulties in interpreting a directive to delay transposing it. The reading of "production
from complete plants" in Art. 2(1) discussed in paras. 13 to 17 is the parties' argument, not a
finding of the Court; it is not relied on.

Most of the Directive sets qualitative standards ("substantially free", "satisfactory vigour")
whose content is left to implementing acts; these are Boolean inputs here. Amounts are in cents.

## Checked figures and rules
* Art. 1(1): marketing of propagating material of ornamental plants within the Community,
  without prejudice to Regulation 338/97 (wild flora), Directive 94/62 (packaging waste) and, save
  where otherwise provided, the plant health rules of Directive 77/93/EEC.
  Art. 1(2): not (first indent) material shown to be intended for export to third countries,
  identified as such and kept sufficiently isolated (all three), nor (second indent) material whose
  products are not intended for ornamental purposes, if covered by other Community marketing
  legislation. Art. 1(3): exclusion of seed of particular species by the Art. 17 procedure.
* Art. 2(1): propagating material is plant material intended for the propagation or the
  production of ornamental plants; for production from complete plants only where the resulting
  ornamental plant is intended for further marketing. Art. 2(2): supplier (professional, marketing
  or importing). Art. 2(3): marketing (sale or delivery by a supplier to another person; sale
  includes holding available or in stock, display with a view to sale, offering for sale).
  Art. 2(4): responsible official body, delegation and approval by the Art. 17 procedure, each
  without personal interest in the outcome. Art. 2(5): lot.
* Art. 3(1): suppliers market only material meeting the Directive; Art. 3(2): not for trials or
  scientific purposes, selection work, conservation of genetic diversity.
* Art. 4: plant health conditions of Directive 77/93/EEC "where applicable".
* Art. 5(1): five quality conditions (the fourth only for seeds, the fifth only with an Art. 9
  varietal reference); Art. 5(2): treatment or removal; Art. 5(3): citrus (a) to (c), (c) only
  for grafted material; Art. 5(4): flower bulbs; Art. 5(5): a schedule of additional conditions by
  the Art. 18 procedure.
* Art. 6(1): official registration; suppliers registered under Directive 77/93/EEC may be deemed
  registered. Art. 6(2): no registration for suppliers marketing only to persons not
  professionally engaged in production or sale of ornamental plants or propagating material.
* Art. 7(1): four duties of producing suppliers (critical points, information, samples,
  separately identifiable lots). Art. 7(2): report of listed harmful organisms and measures.
  Art. 7(3): registered suppliers keep records of sales or purchases for at least 12 months.
* Art. 8(1): marketing in lots; lots mixed in one consignment if the supplier records composition
  and origin. Art. 8(2): label or other document made out by the supplier. Art. 8(4): Art. 8(1)
  does not apply to marketing to non-professionals (Art. 8(2) still does).
* Art. 9(1): reference to a variety only if protected, officially registered, commonly known or on
  a supplier's list with detailed description and denomination; Art. 9(2): the same denomination
  in all Member States as far as possible; Art. 9(3): group of plants indicated without confusion
  with a varietal denomination.
* Art. 10: less stringent requirements on temporary supply difficulties that cannot be overcome
  within the Community, by the Art. 17 procedure.
* Art. 11(1): equivalence decision for third-country material; Art. 11(2): pending it, import
  only if the importing supplier ensures equivalent guarantees prior to import; Art. 11(3):
  notification and documentary evidence of the contract.
* Art. 12(1): official inspection at least by random checks and at least for marketing to
  professionals; samples; free access at all reasonable times; Commission report by
  31 December 2002.
* Art. 13(1): corrective action or, if not possible, prohibition of marketing in the Community;
  Art. 13(2) and (3): measures against the supplier, withdrawn once future compliance is
  established with sufficient certainty.
* Art. 14(1): trials or tests in the Member States; Commission inspections of trials;
  Art. 14(2) to (7) (M2): Community comparative tests and trials, financial contribution within
  the annual appropriations, performed only by State authorities or legal persons acting under
  the responsibility of the State.
* Art. 15: no restrictions as regards supplier, quality, plant health, labelling and packaging
  other than those of the Directive. Art. 16: release for minimal economic importance, save where
  it would run counter to Art. 15.
* Art. 17(2): Arts. 4 and 7 of Decision 1999/468/EC, period of one month; Art. 18(2): Arts. 5 and
  7, period of three months. Only Art. 5(5) refers to Art. 18.
* Art. 19(1): transposition on 1 July 1999. Art. 20(1): Directive 91/682/EEC repealed with
  effect from 1 July 1999; Art. 20(2) and Annex Part B: correlation table; Art. 20(3):
  implementing provisions continue. Art. 21: addressees.

## Differences from the figures given in the task (the text prevails)
* Supplier duties (critical points, records) are in Art. 7, not Art. 6 (registration only).
* Records are kept "for at least 12 months" (Art. 7(3)), of sales or purchases, by registered
  suppliers.
* The label or supplier's document is Art. 8(2), not Art. 9; the varietal reference is Art. 9(1);
  Art. 9(2) is the uniform denomination.
* Official inspection is Art. 12, not Art. 11; third-country material is Art. 11, not Art. 16;
  Art. 16 is the release of a Member State for minimal economic importance; Community
  inspections of trials are Art. 14(1), second sentence, and comparative trials
  Art. 14(2) to (7).
* Directive 2008/90/EC (fruit plants) is not modelled on main, so nothing is reused from it.

## Assumptions
* Art. 7(3): the text does not say from when the 12 months run; they run from the sale or
  purchase recorded. The end is computed with Regulation 1182/71 by analogy (`periodEnd`, months),
  which can only lengthen the minimum.
* Art. 7(3) binds "registered suppliers"; a supplier required to register under Art. 6(1) is
  treated as bound even if it failed to register (it cannot escape by its own breach).
* Art. 6(1), second sentence: deemed registration is the body's discretion, an input.
* Art. 1(3): an exclusion decision is treated as disapplying all requirements (the text allows
  "some or all").
* Art. 11: after a negative equivalence decision, import is not allowed (Art. 11(2) only applies
  "pending the decision").
* Art. 2(3): holding in stock, display and offering count as sale without a separate recipient;
  delivery counts only to another person.
* References to Directive 77/93/EEC (Arts. 1, 4, 6 and 7(2)) are kept as written; Art. 14(4)
  (M2) cites Directive 2000/29/EC. Whether an organism is "listed" or a supplier "registered"
  under those acts is an input; no redirection to Regulation (EU) 2016/2031 is modelled.
* Arts. 17 and 18: paragraph 1 (M3) cites Regulation 182/2011 while paragraph 2 still cites
  Decision 1999/468/EC; the procedures are modelled as written, the Art. 13 mapping of
  Regulation 182/2011 is not.
* The Directive has no entry-into-force article; only its dates of adoption, publication,
  transposition and repeal are recorded.

Not modelled: the content of implementing acts (labels, schedules, inspection procedures), the
detailed rules of Arts. 3(3), 7(4), 9(4), 11(4), 12(2), 14(6), committee rules of procedure
(Arts. 17(3)), Art. 19(2) and (3). Art. 14(1) and (3) reporting and Art. 21 are in the completion
section at the end of the file; quality standards of Arts. 4, 5 and 15 are Boolean inputs.
-/

namespace EuLaw.Agriculture.OrnamentalPlants

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates: Arts. 12, 19 and 20 -/

/-- Art. 19(1) context: date of adoption of the Directive (title). -/
def adopted : Date := ⟨1998, 7, 20⟩

/-- Art. 19(1) context: publication in OJ L 226, 13.8.1998. -/
def published : Date := ⟨1998, 8, 13⟩

/-- Art. 19(1): Member States bring the transposing measures into force on 1 July 1999. -/
def transpositionDate : Date := ⟨1999, 7, 1⟩

/-- Art. 20(1): Directive 91/682/EEC is repealed with effect from 1 July 1999. -/
def repealOf91_682 : Date := ⟨1999, 7, 1⟩

/-- Art. 12(1), second subparagraph: the Commission reports to the Council by 31 December 2002. -/
def commissionReportDeadline : Date := ⟨2002, 12, 31⟩

/-- Arts. 12, 19 and 20: the dates are in order. -/
theorem dates_in_order :
    adopted < published ∧ published < transpositionDate ∧
      transpositionDate < commissionReportDeadline := by decide

/-- Art. 20(1) and Art. 19(1): the repeal takes effect on the transposition date. -/
theorem repeal_on_transposition : repealOf91_682 = transpositionDate := rfl

/-- Art. 19(1): measures are in force on time if they took effect on or before 1 July 1999.
    The second argument (alleged difficulties of interpretation) is deliberately ignored:
    C-135/01, para. 25. -/
def transposedInTime (measuresInForce : Option Date) (_interpretationDifficulty : Bool) : Bool :=
  match measuresInForce with
  | some d => decide (d ≤ transpositionDate)
  | none => false

/-- Art. 19(1) and C-135/01, para. 25: difficulties of interpretation do not change the answer. -/
theorem difficulty_irrelevant (m : Option Date) (a b : Bool) :
    transposedInTime m a = transposedInTime m b := rfl

/-! ## Scope and definitions: Arts. 1 and 2 -/

/-- Art. 2(1): what the plant material is intended for. -/
inductive Intended where
  /-- First indent: the propagation of ornamental plants. -/
  | propagation
  /-- Second indent: the production of ornamental plants, from complete plants or not; for
      production from complete plants, whether the resulting plant is for further marketing. -/
  | production (fromCompletePlants : Bool) (furtherMarketing : Bool)
  /-- Anything else (e.g. finished plants for the final buyer). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): plant material is propagating material. -/
def Intended.isPropagatingMaterial : Intended → Bool
  | .propagation => true
  | .production false _ => true
  | .production true furtherMarketing => furtherMarketing
  | .other => false

/-- Art. 2(1), second indent, proviso: production from complete plants counts only if the
    resulting ornamental plant is intended for further marketing. -/
theorem completePlants_proviso :
    (Intended.production true false).isPropagatingMaterial = false ∧
      (Intended.production true true).isPropagatingMaterial = true ∧
      (Intended.production false false).isPropagatingMaterial = true := by decide

/-- Art. 1: facts on an item of plant material for the scope test. -/
structure Item where
  /-- Art. 2(1): what it is intended for. -/
  intended : Intended
  /-- Art. 1(2), first indent: shown to be intended for export to third countries. -/
  forExport : Bool := false
  /-- Art. 1(2), first indent: identified as such. -/
  exportIdentified : Bool := false
  /-- Art. 1(2), first indent: kept sufficiently isolated. -/
  exportIsolated : Bool := false
  /-- Art. 1(2), second indent: the products are intended for ornamental purposes. -/
  ornamentalProducts : Bool := true
  /-- Art. 1(2), second indent: covered by other Community marketing legislation. -/
  otherLegislation : Bool := false
  /-- Art. 1(3): seed excluded by a decision under the Art. 17 procedure. -/
  seedExcluded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2), first indent: the export exclusion needs all three conditions. -/
def Item.exportExcluded (i : Item) : Bool :=
  i.forExport && i.exportIdentified && i.exportIsolated

/-- Art. 1(2), second indent: non-ornamental material covered by other legislation. -/
def Item.nonOrnamentalExcluded (i : Item) : Bool :=
  !i.ornamentalProducts && i.otherLegislation

/-- Arts. 1 and 2(1): the Directive applies to the item. -/
def Item.inScope (i : Item) : Bool :=
  i.intended.isPropagatingMaterial && !i.exportExcluded && !i.nonOrnamentalExcluded &&
    !i.seedExcluded

/-- Art. 1(2), first indent: export material not kept isolated stays in scope. -/
theorem export_needs_isolation :
    ({ intended := .propagation, forExport := true, exportIdentified := true } : Item).inScope
      = true := by decide

/-- Art. 1(2), second indent: non-ornamental material not covered elsewhere stays in scope. -/
theorem nonOrnamental_without_other_law :
    ({ intended := .propagation, ornamentalProducts := false } : Item).inScope = true := by
  decide

/-- Art. 2(2): a person engaged professionally in marketing or importing propagating material. -/
def isSupplier (professional marketsOrImports : Bool) : Bool := professional && marketsOrImports

/-- Art. 2(3): acts that may amount to marketing. -/
inductive Act where
  /-- Sale. -/
  | sale
  /-- Holding available or in stock (included in sale). -/
  | holdingInStock
  /-- Display with a view to sale (included in sale). -/
  | display
  /-- Offering for sale (included in sale). -/
  | offerForSale
  /-- Delivery, to another person or not. -/
  | delivery (toAnotherPerson : Bool)
  /-- Use by the supplier itself. -/
  | ownUse
  deriving DecidableEq, Repr

/-- Art. 2(3): marketing is sale or delivery by a supplier to another person. -/
def isMarketing (bySupplier : Bool) : Act → Bool
  | .sale | .holdingInStock | .display | .offerForSale => bySupplier
  | .delivery toAnother => bySupplier && toAnother
  | .ownUse => false

/-- Art. 2(3): nothing is marketing unless done by a supplier. -/
theorem marketing_needs_supplier (a : Act) : isMarketing false a = false := by
  cases a <;> simp [isMarketing]

/-- Art. 2(4): kinds of responsible official body. -/
inductive Body where
  /-- Art. 2(4)(a): authority established or designated under national government supervision. -/
  | designatedAuthority
  /-- Art. 2(4)(b): State authority at national level. -/
  | nationalState
  /-- Art. 2(4)(b): State authority at regional level, under the supervision of national
      authorities, within the constitutional limits. -/
  | regionalState (underNationalSupervision : Bool)
  /-- Art. 2(4), second subparagraph: delegate legal person, under the body's authority and
      supervision, charged exclusively with specific public functions, without personal
      interest in the outcome. -/
  | delegate (underSupervision exclusivePublicFunctions noPersonalInterest : Bool)
  /-- Art. 2(4), third subparagraph: legal person approved by the Art. 17 procedure, established
      on behalf of a body under (a), acting under its authority, without personal interest. -/
  | approved (byArt17 onBehalfOfPointA noPersonalInterest : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(4): the body may act as responsible official body. -/
def Body.qualifies : Body → Bool
  | .designatedAuthority | .nationalState => true
  | .regionalState s => s
  | .delegate s e n => s && e && n
  | .approved a b n => a && b && n

/-- Art. 2(4): a delegate with a personal interest in the outcome never qualifies. -/
theorem delegate_interest (s e : Bool) : (Body.delegate s e false).qualifies = false := by
  cases s <;> cases e <;> rfl

/-! ## Quality and plant health: Arts. 4 and 5 -/

/-- Art. 5(3) and (4): material subject to additional conditions. -/
inductive Kind where
  /-- Art. 5(3): citrus material. -/
  | citrus
  /-- Art. 5(4): flower bulbs. -/
  | flowerBulb
  /-- Other propagating material. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 4 and 5: findings on a lot of propagating material when marketed. -/
structure Material where
  /-- Art. 5(3) and (4). -/
  kind : Kind := .other
  /-- Art. 5(1), fourth indent: seeds. -/
  isSeed : Bool := false
  /-- Art. 4: complies with the relevant plant health conditions, where applicable. -/
  plantHealthOk : Bool := false
  /-- Art. 5(1), first indent: substantially free of harmful organisms impairing quality, at
      least on visual inspection. -/
  freeOfHarmfulOrganisms : Bool := false
  /-- Art. 5(1), second indent: substantially free of defects. -/
  freeOfDefects : Bool := false
  /-- Art. 5(1), third indent: satisfactory vigour and dimensions. -/
  vigourAndDimensions : Bool := false
  /-- Art. 5(1), fourth indent: satisfactory germination capacity. -/
  germination : Bool := false
  /-- Art. 5(1), fifth indent: satisfactory varietal identity and purity. -/
  varietalIdentity : Bool := false
  /-- Art. 5(3)(a): derived from checked initial material without symptoms. -/
  citrusInitialChecked : Bool := false
  /-- Art. 5(3)(b): checked and substantially free since the last cycle of vegetation began. -/
  citrusFreeSinceLastCycle : Bool := false
  /-- Art. 5(3)(c): grafted. -/
  grafted : Bool := false
  /-- Art. 5(3)(c): on rootstocks other than those susceptible to viroids. -/
  rootstockNotViroidSusceptible : Bool := false
  /-- Art. 5(4): derived directly from material checked at the growing-crop stage. -/
  bulbCropChecked : Bool := false
  /-- Art. 5(5): additional conditions of the schedule for the genus or species, if any. -/
  scheduleConditionsMet : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1): the general quality conditions; `withVariety` is an Art. 9 varietal reference. -/
def Material.art5_1 (m : Material) (withVariety : Bool) : Bool :=
  m.freeOfHarmfulOrganisms && m.freeOfDefects && m.vigourAndDimensions &&
    (!m.isSeed || m.germination) && (!withVariety || m.varietalIdentity)

/-- Art. 5(3): citrus conditions ((c) only for grafted material). -/
def Material.art5_3 (m : Material) : Bool :=
  m.kind != .citrus ||
    (m.citrusInitialChecked && m.citrusFreeSinceLastCycle &&
      (!m.grafted || m.rootstockNotViroidSusceptible))

/-- Art. 5(4): flower bulb condition. -/
def Material.art5_4 (m : Material) : Bool :=
  m.kind != .flowerBulb || m.bulbCropChecked

/-- Arts. 4 and 5(1), (3) to (5): the material meets the quality and plant health conditions. -/
def Material.meetsConditions (m : Material) (withVariety : Bool) : Bool :=
  m.plantHealthOk && m.art5_1 withVariety && m.art5_3 && m.art5_4 && m.scheduleConditionsMet

/-- Art. 5(2): consequence of visible signs of harmful organisms. -/
inductive Art5_2Measure where
  /-- No measure needed. -/
  | none
  /-- Proper treatment or, where appropriate, removal. -/
  | treatOrRemove
  deriving DecidableEq, Repr

/-- Art. 5(2): material not substantially free of harmful organisms is treated or removed. -/
def Material.art5_2 (m : Material) : Art5_2Measure :=
  if m.freeOfHarmfulOrganisms then .none else .treatOrRemove

/-- Art. 5(1), fourth indent: germination capacity matters only for seeds. -/
theorem germination_only_seeds (m : Material) (w : Bool) (h : m.isSeed = false) :
    m.art5_1 w = { m with germination := true }.art5_1 w := by
  simp [Material.art5_1, h]

/-- Art. 5(1), fifth indent: varietal identity matters only with a varietal reference. -/
theorem identity_only_with_variety (m : Material) :
    m.art5_1 false = { m with varietalIdentity := true }.art5_1 false := by
  simp [Material.art5_1]

/-- Art. 5(3): citrus material meeting the conditions also meets them as ordinary material. -/
theorem citrus_stricter (m : Material) (w : Bool) (h : m.meetsConditions w = true) :
    { m with kind := .other }.meetsConditions w = true := by
  simp only [Material.meetsConditions, Material.art5_3, Material.art5_4,
    Bool.and_eq_true] at h ⊢
  refine ⟨⟨⟨⟨h.1.1.1.1, h.1.1.1.2⟩, ?_⟩, ?_⟩, h.2⟩ <;> simp

/-- Art. 5(3)(c): an ungrafted citrus plant needs no check on rootstocks. -/
theorem ungrafted_citrus_no_rootstock :
    ({ kind := .citrus, citrusInitialChecked := true, citrusFreeSinceLastCycle := true }
      : Material).art5_3 = true := by decide

/-- Art. 5(2) and Art. 5(1), first indent: a lot needing treatment does not meet Art. 5(1). -/
theorem treat_implies_fail (m : Material) (w : Bool) (h : m.art5_2 = .treatOrRemove) :
    m.art5_1 w = false := by
  unfold Material.art5_2 at h
  unfold Material.art5_1
  cases hf : m.freeOfHarmfulOrganisms <;> simp_all

/-! ## Varietal references: Art. 9 -/

/-- Art. 9(1): status of a variety. -/
structure Variety where
  /-- First indent: protected by a plant variety right. -/
  protectedByPVR : Bool := false
  /-- Second indent: officially registered. -/
  officiallyRegistered : Bool := false
  /-- Third indent: commonly known. -/
  commonlyKnown : Bool := false
  /-- Fourth indent: entered on a list kept by a supplier. -/
  onSupplierList : Bool := false
  /-- Fourth indent: the list gives its detailed description and denomination. -/
  describedAndDenominated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1): material may be marketed with a reference to the variety. -/
def Variety.mayBeReferenced (v : Variety) : Bool :=
  v.protectedByPVR || v.officiallyRegistered || v.commonlyKnown ||
    (v.onSupplierList && v.describedAndDenominated)

/-- Art. 9(1), fourth indent: a supplier's list without description and denomination is not
    enough. -/
theorem bare_list_insufficient :
    ({ onSupplierList := true } : Variety).mayBeReferenced = false := by decide

/-- Art. 9(1): each of the four grounds suffices on its own. -/
theorem each_ground_suffices :
    ({ protectedByPVR := true } : Variety).mayBeReferenced = true ∧
      ({ officiallyRegistered := true } : Variety).mayBeReferenced = true ∧
      ({ commonlyKnown := true } : Variety).mayBeReferenced = true ∧
      ({ onSupplierList := true, describedAndDenominated := true } : Variety).mayBeReferenced
        = true := by decide

/-- Art. 9(1) and (3): what the material is marketed with reference to. -/
inductive Reference where
  /-- No reference. -/
  | none
  /-- Art. 9(1): a variety. -/
  | variety (v : Variety)
  /-- Art. 9(3): a group of plants, indicated without confusion with a varietal denomination
      (`clear`). -/
  | group (clear : Bool)
  deriving DecidableEq, Repr

/-- Art. 9(1) and (3): the reference is lawful. -/
def Reference.lawful : Reference → Bool
  | .none => true
  | .variety v => v.mayBeReferenced
  | .group clear => clear

/-- Art. 5(1), fifth indent: the reference is to a variety pursuant to Art. 9. -/
def Reference.isVariety : Reference → Bool
  | .variety _ => true
  | _ => false

/-! ## Suppliers: Arts. 6 and 7 -/

/-- Arts. 6 and 7: facts on a supplier. -/
structure Supplier where
  /-- Art. 6(1): officially registered. -/
  registered : Bool := false
  /-- Art. 6(1), second sentence: registered under Directive 77/93/EEC and deemed registered by
      the responsible official body. -/
  deemedUnder77_93 : Bool := false
  /-- Art. 6(2): markets only to persons not professionally engaged in the production or sale
      of ornamental plants or propagating material. -/
  onlyNonProfessionalBuyers : Bool := false
  /-- Art. 7(1): engaged in production of propagating material. -/
  producer : Bool := false
  /-- Art. 7(1), first indent: identifies and monitors critical points. -/
  monitorsCriticalPoints : Bool := false
  /-- Art. 7(1), second indent: keeps information on that monitoring. -/
  keepsMonitoringInfo : Bool := false
  /-- Art. 7(1), third indent: takes samples where necessary for laboratory analysis. -/
  takesSamples : Bool := false
  /-- Art. 7(1), fourth indent: lots remain separately identifiable during production. -/
  lotsSeparate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): registration is required. -/
def Supplier.registrationRequired (s : Supplier) : Bool := !s.onlyNonProfessionalBuyers

/-- Art. 6(1): the supplier counts as registered. -/
def Supplier.isRegistered (s : Supplier) : Bool := s.registered || s.deemedUnder77_93

/-- Art. 6: the registration requirement is met. -/
def Supplier.art6Ok (s : Supplier) : Bool := !s.registrationRequired || s.isRegistered

/-- Art. 7(1): the four duties of producing suppliers are met. -/
def Supplier.art7_1Ok (s : Supplier) : Bool :=
  !s.producer || (s.monitorsCriticalPoints && s.keepsMonitoringInfo && s.takesSamples &&
    s.lotsSeparate)

/-- Art. 7(3): the record-keeping duty applies (registered suppliers; see Assumptions for
    suppliers that should have registered). -/
def Supplier.recordDutyApplies (s : Supplier) : Bool := s.isRegistered || s.registrationRequired

/-- Art. 7(2): a producing supplier must report and carry out the body's measures when a harmful
    organism listed in Directive 77/93/EEC or in Art. 5(5) measures appears on its premises. -/
def mustReportOrganism (producer appeared listed77_93 listedArt5_5 : Bool) : Bool :=
  producer && appeared && (listed77_93 || listedArt5_5)

/-- Arts. 6(2) and 7(3): an unregistered retail-only supplier has no record-keeping duty. -/
theorem retail_only_no_records (s : Supplier) (h1 : s.onlyNonProfessionalBuyers = true)
    (h2 : s.isRegistered = false) : s.recordDutyApplies = false := by
  simp [Supplier.recordDutyApplies, Supplier.registrationRequired, h1, h2]

/-- Art. 6(2): a retail-only supplier meets Art. 6 without registering. -/
theorem retail_only_art6 (s : Supplier) (h : s.onlyNonProfessionalBuyers = true) :
    s.art6Ok = true := by
  simp [Supplier.art6Ok, Supplier.registrationRequired, h]

/-- Art. 7(3): end (day number) of the minimum period for keeping the record of a sale or
    purchase made on `transaction`: 12 months, Regulation 1182/71 applied by analogy. -/
def recordsKeptUntil (hol : List Date) (transaction : Date) : Nat :=
  periodEnd hol transaction (.months 12)

/-- Art. 7(3): the record may be discarded on `asOf` only after the minimum period. -/
def mayDiscardRecord (hol : List Date) (transaction asOf : Date) : Bool :=
  decide (recordsKeptUntil hol transaction < asOf.toDays)

/-- Art. 7(3): records are kept at least until the same date 12 months later. -/
theorem records_at_least_twelve_months (hol : List Date) (t : Date) :
    (t.addMonths 12).toDays ≤ recordsKeptUntil hol t :=
  lastDay_le_periodEnd hol t (.months 12)

/-- Art. 7(3): a later transaction is kept at least as long. -/
theorem recordsKeptUntil_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : recordsKeptUntil hol a ≤ recordsKeptUntil hol b :=
  periodEnd_mono ha hb h hol _

/-! ## Marketing: Arts. 3, 8 and 15 -/

/-- Art. 3(2): purposes exempt from Art. 3(1). -/
inductive ExemptPurpose where
  /-- Art. 3(2)(a): trials or scientific purposes. -/
  | trialsOrScience
  /-- Art. 3(2)(b): selection work. -/
  | selection
  /-- Art. 3(2)(c): conservation of genetic diversity. -/
  | conservation
  deriving DecidableEq, Repr

/-- Arts. 3, 8 and 9: one marketing of propagating material. -/
structure Sale where
  /-- Arts. 4 and 5. -/
  material : Material
  /-- Art. 3(2). -/
  exempt : Option ExemptPurpose := none
  /-- Art. 9. -/
  reference : Reference := .none
  /-- Arts. 6(2) and 8(4): the buyer is professionally engaged in production or sale. -/
  professionalBuyer : Bool := true
  /-- Art. 8(1): marketed in lots. -/
  inLots : Bool := false
  /-- Art. 8(1): several lots in a single consignment. -/
  mixedConsignment : Bool := false
  /-- Art. 8(1): the supplier records composition and origin of the lots. -/
  lotsRecorded : Bool := false
  /-- Art. 8(2): accompanied by a label or other document made out by the supplier. -/
  labelOrDocument : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1) and (4): the lot rule is met (or does not apply). -/
def Sale.lotRuleOk (s : Sale) : Bool :=
  !s.professionalBuyer || (s.inLots && (!s.mixedConsignment || s.lotsRecorded))

/-- Arts. 3(1), 4, 5, 8 and 9: the material meets the requirements of the Directive. -/
def Sale.requirementsMet (s : Sale) : Bool :=
  s.material.meetsConditions s.reference.isVariety && s.lotRuleOk && s.labelOrDocument &&
    s.reference.lawful

/-- Art. 3(1) and (2): the supplier may market the material (supplier duties are separate). -/
def Sale.mayMarket (s : Sale) : Bool := s.exempt.isSome || s.requirementsMet

/-- Art. 3(2): material for an exempt purpose may be marketed. -/
theorem exempt_may_market (s : Sale) (p : ExemptPurpose) (h : s.exempt = some p) :
    s.mayMarket = true := by
  simp [Sale.mayMarket, h]

/-- Art. 8(4) lifts the lot rule for non-professional buyers. -/
theorem retail_no_lot_rule (s : Sale) (h : s.professionalBuyer = false) : s.lotRuleOk = true := by
  simp [Sale.lotRuleOk, h]

/-- Art. 8(2) and (4): the label or document is still required for non-professional buyers. -/
theorem retail_label_required (s : Sale) (h : s.labelOrDocument = false) :
    s.requirementsMet = false := by
  simp [Sale.requirementsMet, h]

/-- Art. 15: grounds of restriction. -/
inductive Ground where
  /-- Supplier. -/
  | supplier
  /-- Quality. -/
  | quality
  /-- Plant health. -/
  | plantHealth
  /-- Labelling. -/
  | labelling
  /-- Packaging. -/
  | packaging
  /-- Another ground (e.g. wild flora or packaging waste rules, Art. 1(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15: a national restriction is barred if the material complies, the ground is one of
    the five listed and the restriction is not laid down in the Directive. -/
def restrictionBarred (compliant : Bool) (g : Ground) (laidDownInDirective : Bool) : Bool :=
  compliant && g != .other && !laidDownInDirective

/-- Art. 15: non-compliant material may be restricted. -/
theorem noncompliant_restrictable (g : Ground) (b : Bool) :
    restrictionBarred false g b = false := rfl

/-- Art. 16: a Member State may be released for minimal economic importance, save where this
    would run counter to Art. 15. -/
def releaseAllowed (minimalEconomicImportance counterToArt15 : Bool) : Bool :=
  minimalEconomicImportance && !counterToArt15

/-- Art. 10: less stringent rules may be adopted on temporary supply difficulties that cannot
    be overcome within the Community. -/
def lessStringentPossible (temporaryDifficulty overcomeWithinCommunity : Bool) : Bool :=
  temporaryDifficulty && !overcomeWithinCommunity

/-! ## Third countries: Art. 11 -/

/-- Art. 11(1): state of the equivalence decision for the third country. -/
inductive Equivalence where
  /-- Equivalence decided. -/
  | equivalent
  /-- Non-equivalence decided. -/
  | notEquivalent
  /-- Art. 11(2): pending the decision. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 11: facts on an import of propagating material from a third country. -/
structure Import where
  /-- Art. 11(1). -/
  decision : Equivalence
  /-- Art. 11(2): the importing supplier ensured equivalent guarantees prior to import. -/
  ensuredBeforeImport : Bool := false
  /-- Art. 11(3): the responsible official bodies were notified. -/
  notified : Bool := false
  /-- Art. 11(3): documentary evidence of the contract with the third-country supplier kept. -/
  contractEvidenceKept : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the import is allowed. -/
def Import.allowed (i : Import) : Bool :=
  match i.decision with
  | .equivalent => true
  | .notEquivalent => false
  | .pending => i.ensuredBeforeImport

/-- Art. 11(3): the importer's duties for material imported under Art. 11(2). -/
def Import.art11_3Ok (i : Import) : Bool :=
  i.decision != .pending || (i.notified && i.contractEvidenceKept)

/-- Art. 11(2): pending a decision, import requires prior assurance by the importer. -/
theorem pending_needs_assurance (i : Import) (h : i.decision = .pending) :
    i.allowed = i.ensuredBeforeImport := by
  simp [Import.allowed, h]

/-! ## Official inspection and measures: Arts. 12 and 13 -/

/-- Art. 12(1): intensity of official inspection. -/
inductive Intensity where
  /-- No official inspection. -/
  | none
  /-- Random checks. -/
  | random
  /-- Systematic inspection. -/
  | systematic
  deriving DecidableEq, Repr

/-- Helper for Art. 12(1): order of intensities. -/
def Intensity.rank : Intensity → Nat
  | .none => 0
  | .random => 1
  | .systematic => 2

/-- Art. 12(1): a national inspection regime. -/
structure Regime where
  /-- Inspection of marketing to professionals. -/
  professional : Intensity
  /-- Inspection of marketing to non-professionals (not required). -/
  retail : Intensity := .none
  /-- Free access to all parts of suppliers' establishments at all reasonable times. -/
  freeAccess : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1): at least random checks, at least for marketing to professionals, with access. -/
def Regime.art12Ok (r : Regime) : Bool :=
  decide (1 ≤ r.professional.rank) && r.freeAccess

/-- Art. 12(1): a more intensive regime also complies. -/
theorem art12_mono (r : Regime) (i : Intensity) (hi : r.professional.rank ≤ i.rank)
    (h : r.art12Ok = true) : { r with professional := i }.art12Ok = true := by
  simp only [Regime.art12Ok, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Art. 12(1): inspecting retail is not required. -/
theorem retail_inspection_optional :
    ({ professional := .random, freeAccess := true } : Regime).art12Ok = true := by decide

/-- Art. 13(1): outcome for material found not to meet the requirements. -/
inductive Art13Outcome where
  /-- Requirements met. -/
  | compliant
  /-- The supplier takes appropriate corrective action. -/
  | correctiveAction
  /-- Marketing in the Community is prohibited. -/
  | prohibition
  deriving DecidableEq, Repr

/-- Art. 13(1): corrective action, or prohibition if that is not possible. -/
def art13Outcome (meets correctionPossible : Bool) : Art13Outcome :=
  if meets then .compliant else if correctionPossible then .correctiveAction else .prohibition

/-- Art. 13(1): prohibition only where corrective action is impossible. -/
theorem prohibition_last_resort (m c : Bool) (h : art13Outcome m c = .prohibition) :
    m = false ∧ c = false := by
  cases m <;> cases c <;> simp_all [art13Outcome]

/-- Art. 13(2) and (3): measures against a supplier stay until future compliance is
    established with sufficient certainty. -/
def supplierMeasuresStay (nonComplianceFound futureComplianceCertain : Bool) : Bool :=
  nonComplianceFound && !futureComplianceCertain

/-! ## Trials: Art. 14 -/

/-- Art. 14(7): who performs Community comparative tests and trials. -/
inductive Performer where
  /-- A State authority. -/
  | stateAuthority
  /-- A legal person acting under the responsibility of the State. -/
  | underStateResponsibility
  /-- Any other laboratory. -/
  | privateLab
  deriving DecidableEq, Repr

/-- Art. 14(7): only State authorities or legal persons under State responsibility. -/
def Performer.mayPerform : Performer → Bool
  | .stateAuthority | .underStateResponsibility => true
  | .privateLab => false

/-- Art. 14(5): the Community contribution (cents) does not exceed the annual appropriations. -/
def contributionWithinAppropriations (contributionCents appropriationsCents : Nat) : Bool :=
  decide (contributionCents ≤ appropriationsCents)

/-! ## Committee procedures: Arts. 17 and 18 -/

/-- Arts. 17 and 18: the two procedures. -/
inductive Procedure where
  /-- Art. 17: Arts. 4 and 7 of Decision 1999/468/EC. -/
  | art17
  /-- Art. 18: Arts. 5 and 7 of Decision 1999/468/EC. -/
  | art18
  deriving DecidableEq, Repr

/-- Arts. 17(2) and 18(2): the articles of Decision 1999/468/EC that apply. -/
def Procedure.decisionArticles : Procedure → List Nat
  | .art17 => [4, 7]
  | .art18 => [5, 7]

/-- Arts. 17(2) and 18(2): the period of Art. 4(3) or 5(6) of Decision 1999/468/EC, in months. -/
def Procedure.periodMonths : Procedure → Nat
  | .art17 => 1
  | .art18 => 3

/-- Arts. 17 and 18: the measures that the Directive leaves to a committee procedure. -/
inductive Measure where
  /-- Art. 1(3): seed exclusion. -/
  | seedExclusion
  /-- Art. 2(4), third subparagraph: approval of other legal persons. -/
  | bodyApproval
  /-- Art. 3(3): rules on exempt purposes. -/
  | exemptRules
  /-- Art. 5(5): schedule of additional quality conditions. -/
  | schedule
  /-- Art. 7(4): rules on producers' duties. -/
  | producerRules
  /-- Art. 8(3): label, document and packaging requirements. -/
  | labelRules
  /-- Art. 9(2) and (4): denominations and supplier lists. -/
  | varietyRules
  /-- Art. 10: less stringent requirements. -/
  | lessStringent
  /-- Art. 11(1) and (4): equivalence and import rules. -/
  | thirdCountry
  /-- Art. 12(2): inspection procedures. -/
  | inspectionRules
  /-- Art. 14(4) and (6): comparative trials and financing. -/
  | trials
  /-- Art. 16: release of a Member State. -/
  | release
  deriving DecidableEq, Repr

/-- Arts. 5(5), 17 and 18: the procedure for each measure; only Art. 5(5) refers to Art. 18. -/
def Measure.procedure : Measure → Procedure
  | .schedule => .art18
  | _ => .art17

/-- Art. 5(5): the schedule is the only measure under the Art. 18 procedure. -/
theorem art18_only_schedule (m : Measure) : m.procedure = .art18 ↔ m = .schedule := by
  cases m <;> simp [Measure.procedure]

/-! ## Repeal and correlation table: Art. 20 and Annex Part B -/

/-- Annex Part B: article of this Directive and the corresponding articles of Directive
    91/682/EEC. -/
def correlation : List (Nat × List Nat) :=
  [(1, [1, 2]), (2, [3]), (3, [8]), (4, []), (5, [4]), (6, [6]), (7, [5]), (8, [10, 11]),
   (9, [9]), (10, [13]), (11, [16]), (12, [17, 18]), (13, [19]), (14, [20]), (15, [14]),
   (16, []), (17, [21]), (18, [22]), (19, []), (20, []), (21, [])]

/-- Art. 20(2): a reference to Art. `n` of Directive 91/682/EEC reads as a reference to these
    articles of this Directive. -/
def readOldReference (n : Nat) : List Nat :=
  (correlation.filter (fun p => p.2.contains n)).map (·.1)

/-- Art. 20(2) and Annex Part B: examples. -/
theorem readOldReference_examples :
    readOldReference 8 = [3] ∧ readOldReference 18 = [12] ∧ readOldReference 2 = [1] := by
  decide

/-- Annex Part B: Arts. 7, 12 and 15 of Directive 91/682/EEC have no correspondent. -/
theorem old_without_correspondent :
    readOldReference 7 = [] ∧ readOldReference 12 = [] ∧ readOldReference 15 = [] := by decide

/-- Annex Part B: Arts. 4 (plant health) and 16 (release) are new. -/
theorem new_articles :
    (correlation.lookup 4) = some [] ∧ (correlation.lookup 16) = some [] := by decide

/-! ## Non-vacuity -/

/-- Helper for Arts. 4 and 5: a sound lot of ordinary non-seed material. -/
def soundMaterial : Material :=
  { plantHealthOk := true, freeOfHarmfulOrganisms := true, freeOfDefects := true,
    vigourAndDimensions := true }

/-- Arts. 3 to 9: a fully compliant professional sale exists. -/
theorem compliant_sale_exists :
    ({ material := soundMaterial, inLots := true, labelOrDocument := true } : Sale).mayMarket
      = true := by decide

/-! ## Completion: Art. 14(1) and (3), Art. 21 -/

/-- Art. 14(1) and (3): trials or tests on samples check compliance, harmonise the technical
    methods of examination, and progress reports go to the Commission and the Art. 17
    committee; Art. 14 (consolidated (4)): where organisms of Directive 77/93/EEC are concerned,
    the Standing Committee on Plant Health is notified and consulted on Community protocols. -/
structure TrialReport where
  sentToCommission : Bool
  submittedToCommittee : Bool
  plantHealthOrganisms : Bool
  plantHealthCommitteeConsulted : Bool
  deriving DecidableEq, Repr

def TrialReport.compliant (r : TrialReport) : Bool :=
  r.sentToCommission && r.submittedToCommittee &&
    (!r.plantHealthOrganisms || r.plantHealthCommitteeConsulted)

theorem plant_health_consultation :
    ({ sentToCommission := true, submittedToCommittee := true, plantHealthOrganisms := true,
       plantHealthCommitteeConsulted := false } : TrialReport).compliant = false := by decide

/-- Art. 21: the Directive is addressed to the Member States. -/
def addressedToMemberStates : Bool := true

end EuLaw.Agriculture.OrnamentalPlants
