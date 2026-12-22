import EuLawLean.Time.Calendar

/-!
# Reliefs from customs duty: Regulation (EC) No 1186/2009

Council Regulation (EC) No 1186/2009 of 16 November 2009 setting up a Community system of reliefs
from customs duty, OJ L 324, 10.12.2009, p. 23, consolidated version 02009R1186-20260701 (last
amended by Regulation (EU) 2026/382, which deleted Arts. 23 and 24: see `Customs/LowValue`).
Text retrieved from CELLAR on 22 December 2026.

Every article in force is modelled, Arts. 1 to 22 and 25 to 134. The product lists of Annexes I
to IV (educational materials, articles for the blind) and the correlation tables of Annexes V and
VI are outside the model: "listed in Annex I" and similar tests are inputs.

Conventions:
* values are in euro cents, weights in grams, volumes in millilitres, periods in calendar months
  counted with `Date.addMonths`;
* qualitative tests ("commercial intent", "appropriate to the nature of the undertaking", approval
  by the competent authorities) are Boolean inputs, the model decides how they combine;
* duties recalculated after a loan, a transfer or a change of use follow one rule, `reassess`: rate
  and customs value of the day of the event.
-/

namespace EuLaw.Customs.DutyRelief

open EuLaw.Time

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1: the charges the Regulation relieves, and the operation concerned. -/
inductive Charge where
  | importDuty
  | exportDuty
  /-- Measures based on Art. 133 of the EC Treaty (commercial policy). -/
  | commercialPolicyMeasure
  deriving DecidableEq, Repr

/-- Art. 1: the two customs events at which relief is granted. -/
inductive Operation where
  | releaseForFreeCirculation
  | export
  deriving DecidableEq, Repr

/-- Art. 1: which charge is relieved at which event; commercial policy measures at both. -/
def relievedAt : Charge → Operation → Bool
  | .importDuty, .releaseForFreeCirculation => true
  | .exportDuty, .export => true
  | .commercialPolicyMeasure, _ => true
  | _, _ => false

/-- Art. 2(1)(a) and (b): components of import and export duties. -/
inductive Levy where
  | customsDuty
  | equivalentCharge
  | agriculturalLevy
  | capCharge
  | processedProductCharge
  | vat
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): import duties include customs duties and all the other charges, never VAT. -/
def Levy.isImportDuty : Levy → Bool
  | .vat => false
  | _ => true

/-- Art. 2(1)(b): export duties are the agricultural levies and similar export charges only. -/
def Levy.isExportDuty : Levy → Bool
  | .agriculturalLevy | .capCharge | .processedProductCharge => true
  | _ => false

/-- Kinds of goods distinguished by the definitions and the exclusions of the Regulation. -/
inductive Goods where
  | householdEffects
  | privateVehicle
  | pleasureCraft
  | privateAircraft
  | householdProvisions
  | pet
  | saddleAnimal
  /-- Portable instruments of the applied or liberal arts. -/
  | portableInstrument
  /-- Other articles for a trade or profession. -/
  | professionalArticle
  | commercialTransport
  | alcoholic
  | tobacco
  | coffeeTea
  | ambulance
  | otherMotorVehicle
  | fuel
  | rawMaterialStock
  | finishedGoodsStock
  /-- Livestock or agricultural stocks above normal family needs. -/
  | excessFarmStock
  | dealerLivestock
  | foodOrFeedSupplies
  | productionEquipment
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(c): personal property, the last three kinds being included by the second
    subparagraph. -/
def Goods.isPersonalKind : Goods → Bool
  | .householdEffects | .privateVehicle | .pleasureCraft | .privateAircraft
  | .householdProvisions | .pet | .saddleAnimal | .portableInstrument => true
  | _ => false

/-- Art. 2(1)(c): personal property must not indicate an importation for commercial reasons. -/
def isPersonalProperty (g : Goods) (commercialIndication : Bool) : Bool :=
  g.isPersonalKind && !commercialIndication

/-- Art. 2(1)(d): household effects are personal property. -/
theorem householdEffects_personal : isPersonalProperty .householdEffects false = true := rfl

/-- Art. 2(1)(c): a commercial quantity takes the goods out, whatever their kind. -/
theorem commercial_not_personal (g : Goods) : isPersonalProperty g true = false := by
  cases g <;> rfl

/-- Art. 2(1)(e): alcoholic products are those of headings 2203 to 2208. -/
def isAlcoholicHeading (heading : Nat) : Bool := 2203 ≤ heading && heading ≤ 2208

/-- Art. 2(2): parts of Member States outside the customs territory count as third countries. -/
def isThirdCountry (inMemberState inCustomsTerritory : Bool) : Bool :=
  !(inMemberState && inCustomsTerritory)

/-! ## Shared rules on later disposal and change of use -/

/-- Duty recalculated on the day of an event: rate (per thousand) and customs value of that day. -/
def reassess (rate value : Date → Nat) (event : Date) : Nat := rate event * value event / 1000

/-- A loan, security, hire or transfer of goods admitted duty-free. -/
structure Disposal where
  /-- Acceptance of the entry for free circulation. -/
  accepted : Date
  event : Date
  notified : Bool
  deriving Repr

/-- Whether the event falls within the restricted period of `months` months. -/
def Disposal.within (d : Disposal) (months : Nat) : Bool :=
  decide (d.event < d.accepted.addMonths months)

/-- Within the period, the disposal needs prior notification. -/
def Disposal.lawful (d : Disposal) (months : Nat) : Bool := !d.within months || d.notified

/-- Within the period, the disposal entails payment of the duty of the day, notified or not. -/
def Disposal.duty (d : Disposal) (months : Nat) (rate value : Date → Nat) : Nat :=
  if d.within months then reassess rate value d.event else 0

/-- After the period no duty is due. -/
theorem Disposal.no_duty_after (d : Disposal) (m : Nat) (r v : Date → Nat)
    (h : d.within m = false) : d.duty m r v = 0 := by simp [Disposal.duty, h]

/-- Notification makes the disposal lawful but does not remove the duty. -/
theorem Disposal.notification_keeps_duty (d : Disposal) (m : Nat) (r v : Date → Nat) :
    ({ d with notified := true }.duty m r v) = d.duty m r v := rfl

/-- Outcome of a loan, hire or transfer by a beneficiary body. -/
inductive Outcome where
  | reliefContinues
  | dutyPaidFirst
  /-- Without prior notification the operation is not allowed. -/
  | forbidden
  deriving DecidableEq, Repr

/-- Common rule of Arts. 48, 52, 64, 71, 72(2), 78 and 79: prior notification always; relief
    continues when the recipient is itself entitled and uses the goods for a qualifying purpose;
    otherwise the duty of the day is paid first. -/
def bodyTransfer (notified recipientEntitled qualifyingUse : Bool) : Outcome :=
  if !notified then .forbidden
  else if recipientEntitled && qualifyingUse then .reliefContinues
  else .dutyPaidFirst

/-- Relief continues only if all three conditions hold. -/
theorem bodyTransfer_continues (n e u : Bool) :
    bodyTransfer n e u = .reliefContinues ↔ n = true ∧ e = true ∧ u = true := by
  cases n <;> cases e <;> cases u <;> decide

/-- Common rule of Arts. 49, 52(3) and (4), 65, 73 and 80: a body which loses its entitlement, or
    puts the goods to another use, informs the authorities and owes the duty of that day. -/
structure Lapse where
  conditionsLost : Option Date
  otherUse : Option Date
  deriving Repr

/-- The date whose rate and value apply, if any: loss of the conditions first. -/
def Lapse.date (l : Lapse) : Option Date := l.conditionsLost <|> l.otherUse

/-- Whether the authorities must be informed. -/
def Lapse.mustInform (l : Lapse) : Bool := l.date.isSome

/-- The duty due on a lapse. -/
def Lapse.duty (l : Lapse) (rate value : Date → Nat) : Nat :=
  match l.date with
  | some d => reassess rate value d
  | none => 0

/-! ## Chapter I: transfer of normal residence (Arts. 3 to 11) -/

/-- Arts. 3 to 7: a person moving to the Community and a piece of personal property. -/
structure Removal where
  goods : Goods
  commercialIndication : Bool := false
  /-- Months of possession (and use, for non-consumables) before leaving, Art. 4(a). -/
  monthsUsed : Nat
  /-- Art. 4(b). -/
  samePurpose : Bool
  /-- Continuous months of residence outside the Community, Art. 5(1). -/
  monthsOutside : Nat
  /-- Art. 5(2): clear intention to reside outside for 12 months. -/
  intendedTwelveMonths : Bool := false
  /-- Art. 4: the Member State requires that the goods have borne their normal charges. -/
  chargesRequired : Bool := false
  chargesBorne : Bool := false
  established : Date
  entered : Date
  /-- Arts. 4(a) and 7(1): special case accepted by the authorities. -/
  specialCase : Bool := false
  /-- Art. 11: exceptional political circumstances. -/
  political : Bool := false
  deriving Repr

/-- Art. 6: goods excluded from the relief for removals. -/
def excludedRemoval : Goods → Bool
  | .alcoholic | .tobacco | .commercialTransport | .professionalArticle => true
  | _ => false

/-- Art. 11: political circumstances lift only Art. 6(c) and (d). -/
def excludedRemovalPolitical : Goods → Bool
  | .alcoholic | .tobacco => true
  | _ => false

/-- Art. 4: possession and use, purpose, and the optional charges condition. -/
def Removal.propertyOk (r : Removal) : Bool :=
  ((r.monthsUsed ≥ 6 || r.specialCase) && r.samePurpose || r.political)
    && (!r.chargesRequired || r.chargesBorne)

/-- Art. 5: twelve months outside, or the clear intention with an exception granted. -/
def Removal.personOk (r : Removal) : Bool := r.monthsOutside ≥ 12 || r.intendedTwelveMonths

/-- Art. 7(1): entry within 12 months of establishment, save in special cases. -/
def Removal.inTime (r : Removal) : Bool :=
  r.specialCase || decide (r.entered ≤ r.established.addMonths 12)

/-- Art. 3: relief for a removal, subject to Arts. 4 to 11. -/
def Removal.relief (r : Removal) : Bool :=
  (if r.political then
     (isPersonalProperty r.goods r.commercialIndication || excludedRemoval r.goods)
       && !excludedRemovalPolitical r.goods
   else isPersonalProperty r.goods r.commercialIndication && !excludedRemoval r.goods)
    && r.propertyOk && r.personOk && r.inTime

/-- Art. 6(a): no relief for alcohol, even in political circumstances. -/
theorem removal_no_alcohol (r : Removal) (h : r.goods = .alcoholic) : r.relief = false := by
  simp [Removal.relief, h, excludedRemovalPolitical, isPersonalProperty, Goods.isPersonalKind]

/-- Art. 5 has no political derogation: Art. 11 does not list it. -/
theorem political_still_needs_residence (r : Removal) (h : r.monthsOutside < 12)
    (h2 : r.intendedTwelveMonths = false) : r.relief = false := by
  have : r.personOk = false := by simp [Removal.personOk, h2]; omega
  simp [Removal.relief, this]

/-- Art. 7(2): several consignments, each within the period. -/
def consignmentsInTime (established : Date) (entries : List Date) : Bool :=
  entries.all fun e => decide (e ≤ established.addMonths 12)

/-- Art. 8(1): the restricted period is 12 months from acceptance; Art. 11 lets the authorities waive
    it in political circumstances. -/
def removalRestrictionMonths (political : Bool) : Nat := if political then 0 else 12

/-- Art. 9: entry before establishment, with an undertaking to establish within six months and a
    security. The possession period then runs back from the date of entry. -/
structure EarlyEntry where
  entered : Date
  undertaking : Bool
  security : Bool
  deriving Repr

/-- Art. 9(1): latest date of establishment. -/
def EarlyEntry.establishBy (e : EarlyEntry) : Date := e.entered.addMonths 6

/-- Art. 9(1): the relief may be granted and is kept only if establishment follows in time. -/
def EarlyEntry.kept (e : EarlyEntry) (established : Date) : Bool :=
  e.undertaking && e.security && decide (established ≤ e.establishBy)

/-- Arts. 9(2) and 10(2): the date from which each period runs, by situation. -/
inductive MoveKind where
  | ordinary
  | early
  /-- Art. 10: departure for occupational commitments without establishment in the Community. -/
  | occupational
  deriving DecidableEq, Repr

/-- The events from which periods run. -/
inductive Anchor where
  | leavingThirdCountry
  | broughtIn
  | establishment
  | acceptance
  deriving DecidableEq, Repr

/-- Arts. 4(a), 9(2) and 10(2)(a): anchor of the six months of prior use. -/
def useAnchor : MoveKind → Anchor
  | .ordinary => .leavingThirdCountry
  | _ => .broughtIn

/-- Arts. 7(1) and 10(2)(a): anchor of the 12 months for entry. -/
def entryAnchor : MoveKind → Anchor
  | .occupational => .broughtIn
  | _ => .establishment

/-- Arts. 8(1) and 10(2)(b): anchor of the 12 months without loan or transfer. -/
def disposalAnchor : MoveKind → Anchor
  | .occupational => .establishment
  | _ => .acceptance

/-- Arts. 9(1) and 10(3): a security is mandatory for early entry, optional for Art. 10. -/
def securityMandatory : MoveKind → Bool
  | .early => true
  | _ => false

/-! ## Chapter II: marriage (Arts. 12 to 16) -/

/-- Arts. 12 to 15: goods imported on the occasion of a marriage. -/
structure MarriageGoods where
  /-- Present (Art. 12(2)) rather than trousseau or household effects (Art. 12(1)). -/
  present : Bool
  value : Nat
  goods : Goods := .householdEffects
  /-- Art. 12(2): the giver resides in a third country. -/
  giverOutside : Bool := true
  monthsOutside : Nat
  intendedTwelveMonths : Bool := false
  evidence : Bool
  wedding : Date
  entered : Date
  security : Bool := false
  exceptional : Bool := false
  deriving Repr

/-- Art. 12(2): EUR 1 000 for each present. -/
def presentLimit : Nat := 100000

/-- Art. 15(1): from two months before (with a security) to four months after the wedding. -/
def MarriageGoods.inTime (m : MarriageGoods) : Bool :=
  m.exceptional ||
  (if m.entered < m.wedding then decide (m.wedding ≤ m.entered.addMonths 2) && m.security
   else decide (m.entered ≤ m.wedding.addMonths 4))

/-- Arts. 12 to 15: relief for a trousseau or a wedding present. -/
def MarriageGoods.relief (m : MarriageGoods) : Bool :=
  (!m.present || (m.giverOutside && decide (m.value ≤ presentLimit)))
    && (m.goods != .alcoholic && m.goods != .tobacco)
    && (m.monthsOutside ≥ 12 || m.intendedTwelveMonths) && m.evidence && m.inTime

/-- Art. 13(b): no relief without evidence of the marriage. -/
theorem marriage_needs_evidence (m : MarriageGoods) (h : m.evidence = false) :
    m.relief = false := by simp [MarriageGoods.relief, h]

/-- Art. 14: neither alcohol nor tobacco. -/
theorem marriage_no_tobacco (m : MarriageGoods) (h : m.goods = .tobacco) :
    m.relief = false := by simp [MarriageGoods.relief, h]

/-- Art. 16(1): the same 12 months as Art. 8. -/
def marriageRestrictionMonths : Nat := 12

/-! ## Chapter III: inheritance (Arts. 17 to 20) -/

/-- Art. 18: goods excluded from the relief for inheritance. -/
def excludedInheritance : Goods → Bool
  | .alcoholic | .tobacco | .commercialTransport | .professionalArticle | .rawMaterialStock
  | .finishedGoodsStock | .excessFarmStock => true
  | _ => false

/-- Arts. 17 and 20: who inherits. -/
inductive Heir where
  | residentIndividual
  | nonResidentIndividual
  /-- Art. 20: legal person in a non-profit activity established in the Community. -/
  | nonProfitBody
  | company
  deriving DecidableEq, Repr

/-- Arts. 17(1) and 20: eligible heirs. -/
def Heir.eligible : Heir → Bool
  | .residentIndividual | .nonProfitBody => true
  | _ => false

/-- Arts. 17 to 19: entry within two years of the final settlement, unless extended. -/
def inheritanceRelief (h : Heir) (g : Goods) (settled entered : Date) (extended : Bool) : Bool :=
  h.eligible && !excludedInheritance g && (extended || decide (entered ≤ settled.addMonths 24))

/-- Arts. 6 and 18: whatever is excluded for removals is excluded for inheritance. -/
theorem removal_exclusions_within_inheritance (g : Goods) (h : excludedRemoval g = true) :
    excludedInheritance g = true := by cases g <;> simp_all [excludedRemoval, excludedInheritance]

/-! ## Chapter IV: pupils and students (Arts. 21 and 22) -/

/-- Art. 21(1) and (2): the three classes of goods. -/
inductive StudentGoods where
  | outfit
  | educationalMaterial
  | roomFurnishing
  | other
  deriving DecidableEq, Repr

/-- Art. 21: full-time enrolment, stay for studies, personal use. -/
def studentRelief (g : StudentGoods) (enrolledFullTime comingToStudy personalUse : Bool) : Bool :=
  g != .other && enrolledFullTime && comingToStudy && personalUse

/-- Art. 22: relief at least once per school year; a Member State may be more generous. -/
def studentFrequencyOk (grantsPerSchoolYear : Nat) : Bool := 1 ≤ grantsPerSchoolYear

/-! ## Chapter VI: consignments between private individuals (Arts. 25 to 27) -/

/-- Arts. 25 and 27: a consignment sent by one individual to another. Limited goods in units:
    cigarettes, cigarillos, cigars, grams, millilitres. -/
structure PrivateConsignment where
  bothPrivate : Bool := true
  fromHeligoland : Bool := false
  occasional : Bool := true
  personalUse : Bool := true
  freeOfPayment : Bool := true
  /-- Values of the items, in cents. -/
  items : List Nat
  cigarettes : Nat := 0
  cigarillos : Nat := 0
  cigars : Nat := 0
  smokingTobacco : Nat := 0
  spirits : Nat := 0
  intermediate : Nat := 0
  stillWine : Nat := 0
  perfume : Nat := 0
  toiletWater : Nat := 0
  deriving Repr

/-- Art. 25(2): "not of a commercial nature". -/
def PrivateConsignment.nonCommercial (c : PrivateConsignment) : Bool :=
  c.occasional && c.personalUse && c.freeOfPayment

/-- Art. 26(1): EUR 45 per consignment. -/
def privateLimit : Nat := 4500

/-- Art. 27(a): tobacco in thousandths of the allowance (50, 25, 10 pieces, 50 g). -/
def PrivateConsignment.tobaccoShare (c : PrivateConsignment) : Nat :=
  20 * c.cigarettes + 40 * c.cigarillos + 100 * c.cigars + 20 * c.smokingTobacco

/-- Art. 27: quantity limits, spirits and intermediate products being pooled in one litre. -/
def PrivateConsignment.quantitiesOk (c : PrivateConsignment) : Bool :=
  c.tobaccoShare ≤ 1000 && c.spirits + c.intermediate ≤ 1000 && c.stillWine ≤ 2000
    && (c.perfume = 0 || c.toiletWater = 0) && c.perfume ≤ 50 && c.toiletWater ≤ 250

/-- Art. 26(2): the chosen items (indivisible) are relieved if they fit in EUR 45. -/
def selectionRelieved (chosen : List Nat) : Bool := chosen.sum ≤ privateLimit

/-- Arts. 25 to 27: relief for a selection of the items. -/
def PrivateConsignment.relief (c : PrivateConsignment) (chosen : List Nat) : Bool :=
  c.bothPrivate && !c.fromHeligoland && c.nonCommercial && c.quantitiesOk
    && chosen.all (fun x => c.items.contains x) && selectionRelieved chosen

/-- Art. 25(1): nothing from Heligoland. -/
theorem heligoland_excluded (c : PrivateConsignment) (l : List Nat)
    (h : c.fromHeligoland = true) : c.relief l = false := by simp [PrivateConsignment.relief, h]

/-- Art. 26(2): an item above EUR 45 is never relieved, since its value cannot be split. -/
theorem item_not_split (v : Nat) (h : privateLimit < v) (l : List Nat) :
    selectionRelieved (v :: l) = false := by
  have h' : ¬ (v :: l).sum ≤ privateLimit := by
    rw [List.sum_cons]; omega
  exact decide_eq_false h'

/-! ## Chapter VII: transfer of an undertaking (Arts. 28 to 34) -/

/-- Arts. 28 and 34: who moves the activity. -/
inductive Mover where
  | undertaking
  | farm
  | liberalProfession
  | nonProfitBody
  deriving DecidableEq, Repr

/-- Art. 31: goods excluded on the transfer of an undertaking. Commercial transport is read as an
    instrument of production (point (a)), other vehicles are not. -/
def excludedCapital : Goods → Bool
  | .privateVehicle | .otherMotorVehicle | .foodOrFeedSupplies | .fuel | .rawMaterialStock
  | .finishedGoodsStock | .dealerLivestock => true
  | _ => false

/-- Arts. 28 to 32: capital goods imported when an activity moves to the Community. -/
structure CapitalTransfer where
  mover : Mover := .undertaking
  goods : Goods := .productionEquipment
  definitivelyCeased : Bool
  similarActivity : Bool
  monthsUsed : Nat
  samePurpose : Bool
  appropriate : Bool
  /-- Art. 30: the move serves a merger or absorption without a new activity. -/
  mergerWithoutNewActivity : Bool := false
  ceased : Date
  entered : Date
  specialCase : Bool := false
  deriving Repr

/-- Arts. 28 to 32: relief for capital goods. -/
def CapitalTransfer.relief (t : CapitalTransfer) : Bool :=
  t.definitivelyCeased && t.similarActivity && (t.monthsUsed ≥ 12 || t.specialCase)
    && t.samePurpose && t.appropriate && !t.mergerWithoutNewActivity && !excludedCapital t.goods
    && (t.specialCase || decide (t.entered ≤ t.ceased.addMonths 12))

/-- Art. 28(1), second subparagraph: livestock is relieved for agricultural holdings only. -/
def livestockRelieved (m : Mover) (inDealersPossession : Bool) : Bool :=
  m == .farm && !inDealersPossession

/-- Art. 30: a merger without a new activity never qualifies. -/
theorem merger_excluded (t : CapitalTransfer) (h : t.mergerWithoutNewActivity = true) :
    t.relief = false := by simp [CapitalTransfer.relief, h]

/-- Art. 34: the kind of mover changes nothing in the conditions. -/
theorem mover_irrelevant (t : CapitalTransfer) (m : Mover) :
    ({ t with mover := m } : CapitalTransfer).relief = t.relief := rfl

/-- Art. 33(1): 12 months, extensible to 36 for hire or transfer where abuse is feared; a loan or
    a security stays at 12. -/
def capitalRestrictionMonths (hireOrTransfer riskOfAbuse : Bool) (chosen : Nat) : Nat :=
  if hireOrTransfer && riskOfAbuse then max 12 (min chosen 36) else 12

/-- Art. 33(1): the period always lies between 12 and 36 months. -/
theorem capitalRestriction_bounds (h r : Bool) (n : Nat) :
    12 ≤ capitalRestrictionMonths h r n ∧ capitalRestrictionMonths h r n ≤ 36 := by
  unfold capitalRestrictionMonths; split <;> omega

/-! ## Chapters VIII and IX: frontier farming (Arts. 35 to 40) -/

/-- Arts. 35 to 38: products obtained across the border. -/
structure FrontierProducts where
  /-- Art. 38: fishing or hunting on boundary lakes and waterways. -/
  boundaryWaters : Bool := false
  adjoining : Bool
  principalUndertakingInCommunity : Bool
  /-- Art. 35(2), for stock-farming products only. -/
  animalsFromCommunity : Bool := true
  usualTreatmentOnly : Bool
  byProducerOrOnBehalf : Bool
  deriving Repr

/-- Arts. 35 to 38: relief on import. -/
def FrontierProducts.relief (p : FrontierProducts) : Bool :=
  p.adjoining && p.principalUndertakingInCommunity && p.animalsFromCommunity
    && p.usualTreatmentOnly && p.byProducerOrOnBehalf

/-- Arts. 39 and 40: seeds, fertilisers and soil products for a Community property farmed from a
    neighbouring third country. Quantities in any common unit. -/
structure FrontierInputs where
  adjoining : Bool
  principalUndertakingInThirdCountry : Bool
  directByProducer : Bool
  quantity : Nat
  needed : Nat
  /-- Art. 40(3): reciprocity required by the Member State. -/
  reciprocityRequired : Bool := false
  reciprocity : Bool := false
  deriving Repr

/-- Arts. 39 and 40: relieved quantity, capped at what the property needs. -/
def FrontierInputs.relieved (i : FrontierInputs) : Nat :=
  if i.adjoining && i.principalUndertakingInThirdCountry && i.directByProducer
      && (!i.reciprocityRequired || i.reciprocity)
  then min i.quantity i.needed else 0

/-- Art. 40(1): never more than the quantity needed. -/
theorem inputs_capped (i : FrontierInputs) : i.relieved ≤ i.needed := by
  unfold FrontierInputs.relieved; split <;> omega

/-! ## Chapter X: travellers (Art. 41) -/

/-- Art. 41: duty relief follows the VAT exemption of Directive 2007/74/EC, also in the
    territories of Art. 6(1) of the VAT Directive. -/
def travellerRelief (fromThirdCountry vatExempt : Bool) (_inArt6Territory : Bool) : Bool :=
  fromThirdCountry && vatExempt

/-! ## Chapter XI: educational, scientific and cultural materials (Arts. 42 to 52) -/

/-- Consignees distinguished by Arts. 43, 44 and 53. -/
inductive Consignee where
  /-- Public educational, scientific or cultural establishment. -/
  | publicEstablishment
  /-- Public establishment principally engaged in education or research, or such a department. -/
  | publicResearch
  /-- Private establishment principally engaged in education or research, authorised. -/
  | privateResearchAuthorised
  | privateResearchNotAuthorised
  /-- Category named in column 3 of Annex II, approved. -/
  | annexIIApproved
  | anyone
  deriving DecidableEq, Repr

/-- Art. 42: Annex I materials, whoever the consignee. -/
def annexIRelief (inAnnexI : Bool) (_c : Consignee) : Bool := inAnnexI

/-- Art. 43: Annex II materials, only for public bodies or approved ones. -/
def annexIIRelief (inAnnexII : Bool) : Consignee → Bool
  | .publicEstablishment | .publicResearch | .annexIIApproved => inAnnexII
  | _ => false

/-- Arts. 44(2) and 53(2): the bodies entitled to scientific instruments and research
    substances. -/
def Consignee.scientific : Consignee → Bool
  | .publicResearch | .privateResearchAuthorised => true
  | _ => false

/-- Art. 46: a scientific instrument by its objective characteristics, non-commercial by its
    non-profit research or teaching use. -/
structure Instrument where
  mainlyScientific : Bool
  nonProfitUse : Bool
  /-- Art. 47: excluded because relief harms Community industry. -/
  excludedForIndustry : Bool := false
  deriving Repr

/-- Arts. 44, 46 and 47: relief for a scientific instrument outside Annex II. -/
def Instrument.relief (i : Instrument) (c : Consignee) : Bool :=
  i.mainlyScientific && i.nonProfitUse && !i.excludedForIndustry && c.scientific

/-- Art. 45, also the pattern of Arts. 57(2), 67(2) and 68(2): spare parts and tools follow the
    instrument when imported together, or later if identified as intended for an instrument already
    admitted and still scientific, or one that would qualify now. -/
structure Accessory where
  sameTime : Bool
  identified : Bool := false
  previouslyAdmitted : Bool := false
  stillScientific : Bool := false
  wouldQualifyNow : Bool := false
  deriving Repr

/-- Art. 45: relief of the accessory, given the relief of the instrument it comes with. -/
def Accessory.relief (a : Accessory) (instrument : Bool) : Bool :=
  if a.sameTime then instrument
  else a.identified && (a.previouslyAdmitted && a.stillScientific || a.wouldQualifyNow)

/-- Arts. 48 and 50: loan, hire or transfer of the materials, instruments and accessories. -/
def scientificTransfer (notified : Bool) (recipientEntitled qualifyingUse : Bool) : Outcome :=
  bodyTransfer notified recipientEntitled qualifyingUse

/-- Arts. 49 and 50: duty on Annex II materials and instruments after a lapse. -/
def scientificLapseDuty (l : Lapse) (rate value : Date → Nat) : Nat := l.duty rate value

/-- Art. 51: equipment of a research body based outside the Community. -/
structure VisitingEquipment where
  bodyOutside : Bool
  nonCommercial : Bool
  /-- Art. 51(2)(a): within a scientific cooperation agreement, in an approved establishment. -/
  underCooperationAgreement : Bool
  approvedEstablishment : Bool
  /-- Art. 51(2)(b): it stays the property of a person resident outside. -/
  ownerOutside : Bool
  deriving Repr

/-- Art. 51: relief for the equipment. -/
def VisitingEquipment.relief (e : VisitingEquipment) : Bool :=
  e.bodyOutside && e.nonCommercial && e.underCooperationAgreement && e.approvedEstablishment
    && e.ownerOutside

/-- Art. 52(1), (2): as for instruments, but without prejudice to Arts. 44 and 45, whose own relief
    may take over. -/
def visitingTransfer (notified entitled51 qualifyingUse entitled44 : Bool) : Outcome :=
  if !notified then .forbidden
  else if (entitled51 && qualifyingUse) || entitled44 then .reliefContinues else .dutyPaidFirst

/-- Art. 52(3) and (4): duty after a lapse, unless Arts. 44 and 45 apply. -/
def visitingLapseDuty (l : Lapse) (entitled44 : Bool) (rate value : Date → Nat) : Nat :=
  if entitled44 then 0 else l.duty rate value

/-! ## Chapters XII to XVI: laboratory, blood, medicine, sport (Arts. 53 to 60) -/

/-- Art. 53(1) and (3): animals prepared for laboratory use, or listed substances. -/
inductive LabItem where
  | preparedAnimal
  /-- Substance: no equivalent Community production, and mainly suited to research. -/
  | substance (noEquivalentProduction suitedToResearch listed : Bool)
  deriving DecidableEq, Repr

/-- Art. 53(3): whether a substance may be put on the list. -/
def LabItem.mayBeListed : LabItem → Bool
  | .preparedAnimal => false
  | .substance n s _ => n && s

/-- Art. 53: relief for laboratory animals and listed substances. -/
def LabItem.relief (i : LabItem) (c : Consignee) (nonCommercial : Bool) : Bool :=
  c.scientific && nonCommercial &&
  match i with
  | .preparedAnimal => true
  | .substance _ _ listed => listed

/-- Art. 54: the three classes of products of human origin and reagents. -/
inductive BloodProduct where
  | therapeuticHumanOrigin
  | bloodGroupingReagent
  | tissueTypingReagent
  deriving DecidableEq, Repr

/-- Art. 54(2): the reagents may be of any origin, the therapeutic substances only human. -/
def BloodProduct.originOk : BloodProduct → (human : Bool) → Bool
  | .therapeuticHumanOrigin, h => h
  | _, _ => true

/-- Arts. 54 and 55: approved institution and non-commercial use, certificate, special label. -/
def BloodProduct.relief (p : BloodProduct) (human approvedNonCommercial certificate label : Bool) :
    Bool := p.originOk human && approvedNonCommercial && certificate && label

/-- Art. 56: the packaging, solvents and accessories follow the products. -/
def bloodPackagingRelief (productRelief essential : Bool) : Bool := productRelief && essential

/-- Art. 57: medical instruments, donated or bought with charitable funds. -/
structure MedicalInstrument where
  medicalPurpose : Bool
  approvedRecipient : Bool
  donated : Bool
  /-- Bought entirely with charitable funds or voluntary contributions. -/
  boughtWithCharity : Bool
  donorCommercialIntent : Bool
  donorLinkedToManufacturer : Bool
  excludedForIndustry : Bool := false
  deriving Repr

/-- Arts. 57 and 58 (with Art. 47): relief for the instrument; accessories follow Art. 45. -/
def MedicalInstrument.relief (m : MedicalInstrument) : Bool :=
  m.medicalPurpose && m.approvedRecipient && (m.donated || m.boughtWithCharity)
    && !m.donorCommercialIntent && !m.donorLinkedToManufacturer && !m.excludedForIndustry

/-- Art. 58: Arts. 48 and 49 apply to the instruments of Art. 57. -/
def medicalTransfer (notified recipientEntitled qualifyingUse : Bool) : Outcome :=
  scientificTransfer notified recipientEntitled qualifyingUse

/-- Art. 59: WHO-approved reference substances sent to authorised consignees. -/
def referenceSubstanceRelief (whoApproved authorisedConsignee : Bool) : Bool :=
  whoApproved && authorisedConsignee

/-- Art. 60: medicines for participants from third countries in international sports events, within
    their needs during the stay. -/
def sportsMedicineRelieved (participantFromThirdCountry eventInCommunity : Bool)
    (quantity needed : Nat) : Nat :=
  if participantFromThirdCountry && eventInCommunity then min quantity needed else 0

/-! ## Chapter XVII, A: charitable organisations (Arts. 61 to 65) -/

/-- Art. 61(1): the three uses. -/
inductive CharityUse where
  /-- (a) basic necessities distributed free to the needy. -/
  | basicNecessities
  /-- (b) goods for fund-raising at occasional charity events. -/
  | fundRaising
  /-- (c) equipment and office materials for operating needs. -/
  | operatingNeeds
  deriving DecidableEq, Repr

/-- Arts. 61 to 63: an importation by a charitable organisation. -/
structure CharityImport where
  use : CharityUse
  goods : Goods := .other
  approved : Bool
  /-- Art. 61(1)(a): distributed free of charge. -/
  distributedFree : Bool := false
  /-- Art. 61(1)(b) and (c): sent free, from outside, without commercial intent. -/
  sentFreeFromOutside : Bool := false
  abuseOrDistortion : Bool := false
  /-- Art. 63: accounting open to supervision, and guarantees. -/
  accountingOk : Bool
  deriving Repr

/-- Art. 62: no alcohol, tobacco, coffee, tea or vehicles, except ambulances. -/
def excludedCharity : Goods → Bool
  | .alcoholic | .tobacco | .coffeeTea | .otherMotorVehicle | .privateVehicle
  | .commercialTransport => true
  | _ => false

/-- Arts. 61 to 63: relief for a charity. -/
def CharityImport.relief (i : CharityImport) : Bool :=
  i.approved && i.accountingOk && !i.abuseOrDistortion && !excludedCharity i.goods &&
  match i.use with
  | .basicNecessities => i.distributedFree
  | _ => i.sentFreeFromOutside

/-- Art. 62(d): ambulances are the only motor vehicles relieved. -/
theorem ambulance_not_excluded : excludedCharity .ambulance = false := rfl

/-- Art. 63: no relief without open accounts. -/
theorem charity_needs_accounts (i : CharityImport) (h : i.accountingOk = false) :
    i.relief = false := by simp [CharityImport.relief, h]

/-- Art. 64: only uses other than those of Art. 61(1)(a) and (b) need notification. -/
def charityTransfer (withinPurpose notified recipientEntitled qualifyingUse : Bool) : Outcome :=
  if withinPurpose then .reliefContinues
  else bodyTransfer notified recipientEntitled qualifyingUse

/-- Art. 65: information and duty on a lapse of the charity's entitlement. -/
def charityLapseDuty (l : Lapse) (rate value : Date → Nat) : Nat := l.duty rate value

/-! ## Chapter XVII, B: blind and other handicapped persons (Arts. 66 to 73) -/

/-- Arts. 66 to 68: the three lists of articles. -/
inductive DisabilityArticle where
  /-- Annex III: relieved for anyone. -/
  | blindAnnexIII
  /-- Annex IV: only for the persons or the authorised institutions. -/
  | blindAnnexIV
  /-- Art. 68: education, employment or social advancement of other handicapped persons. -/
  | otherHandicap
  deriving DecidableEq, Repr

/-- Arts. 67(1), 68(1) and 70: who imports. -/
inductive DisabilityImporter where
  /-- The person, whose status national law allows to establish (Art. 70) or not. -/
  | personForOwnUse (statusEstablished : Bool)
  | institution (authorised : Bool)
  | anyone
  deriving DecidableEq, Repr

/-- Arts. 66 to 70: relief, unless the article is excluded to protect industry (Art. 69, which
    concerns the articles of Art. 68). -/
def disabilityRelief (a : DisabilityArticle) (i : DisabilityImporter)
    (excludedForIndustry : Bool) : Bool :=
  match a with
  | .blindAnnexIII => true
  | .blindAnnexIV => importerOk i
  | .otherHandicap => importerOk i && !excludedForIndustry
where
  /-- Arts. 67(1), 68(1) and 70. -/
  importerOk : DisabilityImporter → Bool
    | .personForOwnUse s => s
    | .institution a => a
    | .anyone => false

/-- Arts. 67(2) and 68(2): spare parts and tools follow the article as under Art. 45, without the
    test that it is still scientific. -/
def disabilityAccessoryRelief (a : Accessory) (article : Bool) : Bool :=
  if a.sameTime then article else a.identified && (a.previouslyAdmitted || a.wouldQualifyNow)

/-- Arts. 71 and 72: disposal by a person needs notification; an institution may lend, hire out or
    transfer without duty, on a non-profit basis, to the persons it is concerned with. -/
def disabilityTransfer (i : DisabilityImporter) (toOwnBeneficiaries nonProfit : Bool)
    (notified recipientEntitled qualifyingUse : Bool) : Outcome :=
  match i with
  | .institution _ =>
      if toOwnBeneficiaries && nonProfit then .reliefContinues
      else bodyTransfer notified recipientEntitled qualifyingUse
  | _ => bodyTransfer notified recipientEntitled qualifyingUse

/-- Art. 72(1): an institution lending to its own beneficiaries needs no notification. -/
theorem institution_lends_freely (a n e u : Bool) :
    disabilityTransfer (.institution a) true true n e u = .reliefContinues := rfl

/-- Art. 71(1): a person does need one. -/
theorem person_must_notify (s e u : Bool) :
    disabilityTransfer (.personForOwnUse s) true true false e u = .forbidden := rfl

/-- Art. 73: the lapse rule applies to institutions. -/
def disabilityLapseDuty (l : Lapse) (rate value : Date → Nat) : Nat := l.duty rate value

/-! ## Chapter XVII, C: disaster victims (Arts. 74 to 80) -/

/-- Arts. 74 and 75: the purpose of the goods. -/
inductive DisasterUse where
  | distributedFree
  /-- Lent free of charge, the organisation remaining the owner. -/
  | madeAvailable
  /-- Needs of the relief agency during its activity (Art. 74(2)). -/
  | agencyNeeds
  /-- Art. 75: materials for rebuilding. -/
  | rebuilding
  deriving DecidableEq, Repr

/-- Art. 76: state of the Commission's decision. -/
inductive CommissionDecision where
  | granted
  | refused
  | pending
  deriving DecidableEq, Repr

/-- Treatment of goods for disaster victims. -/
inductive DisasterTreatment where
  | relief
  | suspended
  | dutiable
  deriving DecidableEq, Repr

/-- Arts. 74 to 77: approved organisation with open accounts, disaster in a Member State, no
    rebuilding material, and the Commission's decision; while it is pending, suspension against an
    undertaking to pay. -/
def disasterTreatment (u : DisasterUse) (approved accountingOk inMemberState : Bool)
    (d : CommissionDecision) (undertakingToPay : Bool) : DisasterTreatment :=
  if u == .rebuilding || !approved || !accountingOk || !inMemberState then .dutiable
  else match d with
    | .granted => .relief
    | .refused => .dutiable
    | .pending => if undertakingToPay then .suspended else .dutiable

/-- Art. 75: rebuilding materials never qualify, even with a favourable decision. -/
theorem rebuilding_excluded (a b c u : Bool) (d : CommissionDecision) :
    disasterTreatment .rebuilding a b c d u = .dutiable := rfl

/-- Art. 76: no relief without a decision of the Commission. -/
theorem disaster_needs_decision (u : DisasterUse) (a b c w : Bool) :
    disasterTreatment u a b c .pending w ≠ .relief := by
  cases u <;> cases a <;> cases b <;> cases c <;> cases w <;> decide

/-- Arts. 78 and 79: transfer of the goods; after use by the victims, a charity entitled under
    Art. 61(1)(a) is also a qualifying recipient. -/
def disasterTransfer (afterVictimsUse notified entitled74 entitled61a qualifyingUse : Bool) :
    Outcome := bodyTransfer notified (entitled74 || (afterVictimsUse && entitled61a)) qualifyingUse

/-- Art. 80: on a loss of entitlement, a transfer to an entitled body keeps the relief; another
    use, or no such transfer, brings the duty of the day. -/
def disasterLapseDuty (l : Lapse) (transferredToEntitled : Bool) (rate value : Date → Nat) : Nat :=
  if l.otherUse.isNone && transferredToEntitled then 0 else l.duty rate value

/-! ## Chapters XVIII to XX: awards, presents, Heads of State (Arts. 81 to 85) -/

/-- Art. 81: decorations and awards. -/
inductive Award where
  /-- (a) decoration conferred by a third-country government on a Community resident. -/
  | decoration (residentInCommunity : Bool)
  /-- (b) cup or medal won abroad and imported by the winner. -/
  | wonAbroad (residentInCommunity importedByWinner : Bool)
  /-- (c) cup or medal given free by a third-country body, to be presented here. -/
  | toBePresented (freeOfCharge : Bool)
  /-- (d) souvenirs of limited value for persons resident in third countries at a conference. -/
  | conferenceSouvenir (limitedValue forNonResidents : Bool)
  deriving DecidableEq, Repr

/-- Art. 81: relief on evidence, without commercial character. -/
def Award.relief (a : Award) (evidence commercial : Bool) : Bool :=
  evidence && !commercial &&
  match a with
  | .decoration r => r
  | .wonAbroad r w => r && w
  | .toBePresented f => f
  | .conferenceSouvenir v n => v && n

/-- Art. 82: the three kinds of official presents. -/
inductive OfficialGift where
  | receivedOnVisitAbroad
  | broughtByOfficialVisitor
  /-- Sent between public-interest bodies, the recipient being approved. -/
  | betweenBodies (recipientApproved : Bool)
  deriving DecidableEq, Repr

/-- Arts. 82 to 84: occasional, without commercial interest or use, no alcohol or tobacco. -/
def OfficialGift.relief (g : OfficialGift) (goods : Goods)
    (occasional commercialInterest commercialUse : Bool) : Bool :=
  goods != .alcoholic && goods != .tobacco && occasional && !commercialInterest && !commercialUse
    && match g with
      | .betweenBodies a => a
      | _ => true

/-- Art. 83: a gift of alcohol is never relieved under this chapter. -/
theorem gift_no_alcohol (g : OfficialGift) (o i u : Bool) : g.relief .alcoholic o i u = false := by
  cases g <;> rfl

/-- Art. 85: goods for monarchs and Heads of State, or persons with analogous prerogatives; only
    goods used during the official stay may be made subject to reciprocity. -/
def headOfStateRelief (isGift : Bool) (reciprocityRequired reciprocity : Bool) : Bool :=
  isGift || !reciprocityRequired || reciprocity

/-! ## Chapter XXI: trade promotion (Arts. 86 to 94) -/

/-- Art. 86: a sample of negligible value. -/
structure Sample where
  negligibleValue : Bool
  /-- Art. 86(1) and (3): usable only to seek orders. -/
  onlyForOrders : Bool
  /-- Art. 86(2): the authorities require it to be made unusable. -/
  markingRequired : Bool := false
  marked : Bool := false
  deriving Repr

/-- Art. 86: relief for a sample. -/
def Sample.relief (s : Sample) : Bool :=
  s.negligibleValue && s.onlyForOrders && (!s.markingRequired || s.marked)

/-- Arts. 87 and 88: a consignment of printed advertising matter. -/
structure PrintedAdvertising where
  /-- Art. 87: relates to goods for sale or hire, or transport, insurance or banking services,
      offered by a person established outside. -/
  offerFromOutside : Bool
  nameDisplayed : Bool
  /-- Copies of each document. -/
  copies : Nat
  /-- Gross weight in grams. -/
  weight : Nat
  grouped : Bool
  deriving Repr

/-- Arts. 87 and 88: a single copy, or several up to one kilogram in all. -/
def PrintedAdvertising.relief (p : PrintedAdvertising) : Bool :=
  p.offerFromOutside && p.nameDisplayed && (p.copies ≤ 1 || p.weight ≤ 1000) && !p.grouped

/-- Art. 88(b): one copy is relieved whatever its weight. -/
theorem single_copy_any_weight (p : PrintedAdvertising) (h1 : p.offerFromOutside = true)
    (h2 : p.nameDisplayed = true) (h3 : p.grouped = false) (h4 : p.copies = 1) :
    p.relief = true := by simp [PrintedAdvertising.relief, h1, h2, h3, h4]

/-- Art. 89: advertising articles without intrinsic value, sent free to customers. -/
def advertisingArticleRelief (noIntrinsicValue sentFreeToCustomer otherUse : Bool) : Bool :=
  noIntrinsicValue && sentFreeToCustomer && !otherUse

/-- Art. 90(2): events that count as a trade fair or similar event. -/
inductive Event where
  | tradeExhibition
  | charitable
  | scientificCulturalSporting
  | internationalMeeting
  | officialCeremony
  /-- Private exhibition in a shop to sell third-country goods. -/
  | privateShopSale
  deriving DecidableEq, Repr

/-- Art. 90(2): all but private shop exhibitions. -/
def Event.isFair : Event → Bool
  | .privateShopSale => false
  | _ => true

/-- Art. 90(1): what is relieved at a fair, with the conditions of Arts. 91 to 93. -/
inductive FairGoods where
  /-- (a) samples: Art. 91(a) to (f). -/
  | sample (freeAsSuch distributedFree identifiable notMarketable packagedSmall foodOnTheSpot : Bool)
  /-- (b) goods demonstrated: Art. 92(a). -/
  | demonstration (consumed : Bool)
  /-- (c) materials of little value for stands. -/
  | standMaterial (destroyedByUse : Bool)
  /-- (d) printed matter and advertising: Art. 93(a). -/
  | printedMatter (distributedOnSite : Bool)
  deriving DecidableEq, Repr

/-- Art. 94: exclusions, for the goods of Art. 90(1)(a) and (b) only. -/
def excludedAtFair : FairGoods → Goods → Bool
  | .sample .., g | .demonstration _, g => g == .alcoholic || g == .tobacco || g == .fuel
  | _, _ => false

/-- Arts. 90 to 94: relief at a fair. `appropriate` is the test of total value and quantity of
    Arts. 91(f), 92(b) and 93(b), which does not apply to stand materials. -/
def FairGoods.relief (f : FairGoods) (e : Event) (g : Goods) (appropriate : Bool) : Bool :=
  e.isFair && !excludedAtFair f g &&
  match f with
  | .sample a b c d p s => a && b && c && d && (p || s) && appropriate
  | .demonstration c => c && appropriate
  | .standMaterial d => d
  | .printedMatter o => o && appropriate

/-- Art. 90(2): nothing for a private sale in a shop. -/
theorem no_relief_in_shop (f : FairGoods) (g : Goods) (a : Bool) :
    f.relief .privateShopSale g a = false := by cases f <;> rfl

/-- Art. 94(a): a free wine tasting at a fair is not covered. -/
theorem fair_no_alcohol_samples (a b c d p s x : Bool) (e : Event) :
    (FairGoods.sample a b c d p s).relief e .alcoholic x = false := by
  simp [FairGoods.relief, excludedAtFair]

/-! ## Chapter XXII: examination, analysis and tests (Arts. 95 to 101) -/

/-- Art. 99(1): what happens to the products remaining, with the agreement of the authorities. -/
inductive Remainder where
  /-- Art. 96: nothing remains. -/
  | none
  | destroyed
  | surrenderedToState
  /-- Art. 99(1)(c): exported, in duly justified circumstances. -/
  | exported (justified : Bool)
  /-- Art. 100, second paragraph. -/
  | convertedToScrap
  | keptAsIs
  deriving DecidableEq, Repr

/-- Arts. 95, 97 and 98: goods imported for tests. -/
structure TestGoods where
  /-- Art. 95: purpose of information or research. -/
  research : Bool
  /-- Art. 97: the test itself promotes sales. -/
  salesPromotion : Bool
  quantity : Nat
  /-- Art. 98: quantity strictly necessary, fixed by the authorities. -/
  necessary : Nat
  deriving Repr

/-- Arts. 95 to 98: quantity admitted free. -/
def TestGoods.relieved (t : TestGoods) : Nat :=
  if t.research && !t.salesPromotion then min t.quantity t.necessary else 0

/-- Arts. 96, 99 and 100: duty on the products remaining at the end of the tests: none when they are
    dealt with under Art. 99(1), the duty on scrap at the time of conversion, or the duty of the
    completion date. -/
def remainderDuty (r : Remainder) (fullDuty scrapDuty : Nat) : Nat :=
  match r with
  | .none | .destroyed | .surrenderedToState | .exported true => 0
  | .convertedToScrap => scrapDuty
  | .exported false | .keptAsIs => fullDuty

/-- Art. 97: tests that promote sales get nothing. -/
theorem promotional_tests (t : TestGoods) (h : t.salesPromotion = true) : t.relieved = 0 := by
  simp [TestGoods.relieved, h]

/-- Art. 101: the tests are completed within the period set by the authorities, and the
    formalities are complied with. -/
def testsCompliant (deadline completed : Date) (formalities : Bool) : Bool :=
  decide (completed ≤ deadline) && formalities

/-! ## Chapters XXIII to XXVII: documents, tourism, packing, fodder (Arts. 102 to 106) -/

/-- Art. 102: trade marks, designs and patent applications for the competent bodies. -/
def ipDocumentRelief (submittedToCompetentBody : Bool) : Bool := submittedToCompetentBody

/-- Art. 103: tourist literature. The words "excluding all private commercial advertising for
    Community firms" are read as barring such advertising from the relieved literature. -/
inductive TouristMaterial where
  /-- (a) leaflets, books, posters encouraging visits abroad. -/
  | promotional (free : Bool) (advertisingPercent : Nat) (communityAdvertising : Bool)
  /-- (b) official hotel lists and foreign timetables. -/
  | hotelListOrTimetable (free : Bool) (advertisingPercent : Nat) (communityAdvertising : Bool)
  /-- (c) reference material for accredited representatives, not for distribution. -/
  | reference (accredited forDistribution : Bool)
  deriving DecidableEq, Repr

/-- Art. 103: relief; at most 25 % of advertising and none for Community firms. -/
def TouristMaterial.relief : TouristMaterial → Bool
  | .promotional f p c | .hotelListOrTimetable f p c => f && p ≤ 25 && !c
  | .reference a d => a && !d

/-- Art. 104: the miscellaneous documents and articles, points (a) to (q). -/
inductive Document where
  | sentToPublicServices
  | foreignGovernmentPublication
  | ballotPaper
  | courtEvidence
  | specimenSignature
  | centralBankPrintedMatter
  | thirdCountryCompanyReport
  | recordedMedia
  | internationalMeetingFile
  | technicalDrawing
  | examinationPaper
  | transportConventionForm
  | travelAgencyForm
  | usedCommercialDocument
  | internationalStandardForm
  | pressPhotograph
  | taxStamp
  deriving DecidableEq, Repr

/-- Art. 104(a), (b), (h): the documents that must be sent or distributed free of charge. -/
def Document.mustBeFree : Document → Bool
  | .sentToPublicServices | .foreignGovernmentPublication | .recordedMedia => true
  | _ => false

/-- Art. 104: relief; only recorded media carry the proviso on abuse and distortion. -/
def Document.relief (d : Document) (freeOfCharge abuseOrDistortion : Bool) : Bool :=
  (!d.mustBeFree || freeOfCharge) && !(d == .recordedMedia && abuseOrDistortion)

/-- Art. 105: packing and protection materials from a third country, not normally reusable. -/
def packingRelief (forStowageOrProtection normallyReusable : Bool) : Bool :=
  forStowageOrProtection && !normallyReusable

/-- Art. 106: fodder and litter on board, for the animals carried during the journey. -/
def fodderRelief (onBoard forAnimalsDuringJourney : Bool) : Bool :=
  onBoard && forAnimalsDuringJourney

/-! ## Chapter XXVIII: fuel and lubricants (Arts. 107 to 111) -/

/-- Art. 107(2): vehicles and containers. -/
inductive Vehicle where
  | commercialVehicle
  | privateVehicle
  | motorcycle
  /-- Container with refrigeration, oxygenation, insulation or other special systems. -/
  | specialContainer
  deriving DecidableEq, Repr

/-- Art. 107(2)(a) and (b): a road vehicle is commercial if built for more than nine persons
    including the driver, for goods, or for a special purpose; otherwise private. -/
def classifyVehicle (persons : Nat) (goodsVehicle specialPurpose : Bool) : Vehicle :=
  if persons > 9 || goodsVehicle || specialPurpose then .commercialVehicle else .privateVehicle

/-- Art. 107(2)(c): the tanks that count as standard. -/
def isStandardTank (fittedByManufacturer sameTypeFitting feedsDirectly gasTankForGasVehicle : Bool) :
    Bool := (fittedByManufacturer && sameTypeFitting && feedsDirectly) || gasTankForGasVehicle

/-- Arts. 108 and 109: limits a Member State may set, in millilitres (`none`: no limit). -/
structure FuelOptions where
  /-- Art. 108: at most a cap of 200 litres for commercial vehicles and special containers. -/
  commercialCap : Option Nat := none
  /-- Art. 109: cap for frontier-zone residents. -/
  frontierCap : Option Nat := none
  deriving Repr

/-- Art. 108: the cap may not go below 200 litres. -/
def FuelOptions.valid (o : FuelOptions) : Bool :=
  match o.commercialCap with
  | some c => 200000 ≤ c
  | none => true

/-- Art. 109: the journeys whose fuel may be further limited: residents of the frontier zone, in a
    private vehicle, or in a commercial vehicle going at most 25 km into the zone. -/
def frontierLimited (v : Vehicle) (residentOfZone : Bool) (depthKm : Nat) : Bool :=
  residentOfZone &&
  match v with
  | .commercialVehicle => depthKm ≤ 25
  | .privateVehicle | .motorcycle => true
  | .specialContainer => false

/-- Art. 109(2): the frontier zone: 15 km, or a district partly within it. -/
def inFrontierZone (distanceKm : Nat) (districtPartlyWithin : Bool) : Bool :=
  distanceKm ≤ 15 || districtPartlyWithin

/-- Applying an optional cap. -/
def applyCap (cap : Option Nat) (q : Nat) : Nat :=
  match cap with
  | some c => min c q
  | none => q

/-- Arts. 107 to 109: fuel in the standard tanks admitted free, in millilitres. -/
def tankFuelFree (o : FuelOptions) (v : Vehicle) (residentOfZone : Bool) (depthKm fuel : Nat) :
    Nat :=
  let general := match v with
    | .commercialVehicle | .specialContainer => applyCap o.commercialCap fuel
    | _ => fuel
  if frontierLimited v residentOfZone depthKm then applyCap o.frontierCap general else general

/-- Art. 107(1)(b): portable tanks: 10 litres, private vehicles and motorcycles only. -/
def portableFuelFree (v : Vehicle) (fuel : Nat) : Nat :=
  match v with
  | .privateVehicle | .motorcycle => min 10000 fuel
  | _ => 0

/-- Art. 107(1)(a): without national limits, all the fuel in the tanks is free. -/
theorem no_cap_all_free (v : Vehicle) (r : Bool) (d q : Nat) :
    tankFuelFree {} v r d q = q := by cases v <;> simp [tankFuelFree, applyCap]

/-- Art. 110(1): use in another vehicle, storage or transfer is forbidden, except removal during
    necessary repairs. -/
def fuelMisused (otherVehicle removed duringRepairs transferred : Bool) : Bool :=
  otherVehicle || (removed && !duringRepairs) || transferred

/-- Art. 110(2): the duty of the day of the breach. -/
def fuelMisuseDuty (misused : Bool) (rate value : Date → Nat) (day : Date) : Nat :=
  if misused then reassess rate value day else 0

/-- Art. 111: lubricants needed for normal operation during the journey. -/
def lubricantRelief (inVehicle neededForJourney : Bool) : Bool := inVehicle && neededForJourney

/-! ## Chapters XXIX and XXX: war graves and funerals (Arts. 112 and 113) -/

/-- Art. 112: goods for cemeteries and memorials of third-country war victims buried here. -/
def warGraveRelief (authorisedOrganisation forGravesOrMemorials buriedInCommunity : Bool) : Bool :=
  authorisedOrganisation && forGravesOrMemorials && buriedInCommunity

/-- Art. 113: funeral goods; commercial intent matters only for the flowers of point (b). -/
inductive Funeral where
  | coffinOrUrn
  | accompanyingFlowers
  | broughtByNonResident (attendingOrDecorating commercialIntent : Bool)
  deriving DecidableEq, Repr

/-- Art. 113: relief for funeral goods. -/
def Funeral.relief : Funeral → Bool
  | .broughtByNonResident a c => a && !c
  | _ => true

/-! ## Title III: relief from export duties (Arts. 114 to 121) -/

/-- Art. 114: a letter or parcel of at most EUR 10. -/
def exportParcelRelief (byPost : Bool) (value : Nat) : Bool := byPost && value ≤ 1000

/-- Art. 115: livestock leaving with an undertaking that ceased here; number in proportion. -/
def exportLivestockRelieved (ceasedHere movesToThirdCountry : Bool) (animals appropriate : Nat) :
    Nat := if ceasedHere && movesToThirdCountry then min animals appropriate else 0

/-- Arts. 116 to 118: products of a Community property farmed from a neighbouring third country. -/
structure ExportedProducts where
  adjacent : Bool
  ownerOrLessee : Bool
  principalUndertakingInThirdCountry : Bool
  animalsFromThatCountry : Bool := true
  usualTreatmentOnly : Bool
  byProducerOrOnBehalf : Bool
  deriving Repr

/-- Arts. 116 to 118: relief on export, the mirror of Arts. 35 to 37. -/
def ExportedProducts.relief (p : ExportedProducts) : Bool :=
  p.adjacent && p.ownerOrLessee && p.principalUndertakingInThirdCountry
    && p.animalsFromThatCountry && p.usualTreatmentOnly && p.byProducerOrOnBehalf

/-- Arts. 119 and 120: seeds for a third-country property farmed from the Community, up to the
    needs of the property and exported directly by the producer. -/
def exportedSeedsRelieved (adjacent principalUndertakingHere directByProducer : Bool)
    (quantity needed : Nat) : Nat :=
  if adjacent && principalUndertakingHere && directByProducer then min quantity needed else 0

/-- Art. 121: fodder on board for animals being exported. -/
def exportFodderRelief (onBoard forAnimalsDuringJourney : Bool) : Bool :=
  fodderRelief onBoard forAnimalsDuringJourney

/-! ## Title IV: general and final provisions (Arts. 122 to 134) -/

/-- Art. 122(1) and (2): goods coming directly or after another customs procedure, unless an
    exception was laid down. -/
def procedureEligible (afterOtherProcedure exceptionLaidDown : Bool) : Bool :=
  !(afterOtherProcedure && exceptionLaidDown)

/-- Art. 122(3): goods that may be relieved escape quantitative restrictions. -/
def quantitativeRestrictionApplies (relievable : Bool) : Bool := !relievable

/-- Art. 123: only the Member State where the goods are put to the particular use may grant a
    relief conditional on that use. Member States are numbered. -/
def competentToGrant (conditionalOnUse : Bool) (state stateOfUse : Nat) : Bool :=
  !conditionalOnUse || state == stateOfUse

/-- Art. 124: goods relieved for a particular use may serve another one only if duty is paid or the
    Regulation allows that use. -/
def otherUseAllowed (dutyPaid conformsToRegulation : Bool) : Bool := dutyPaid || conformsToRegulation

/-- Art. 125: reliefs apply concurrently: goods are free if any of them applies. -/
def concurrentRelief (reliefs : List Bool) : Bool := reliefs.any id

/-- Art. 125: adding a ground of relief never removes one. -/
theorem concurrent_mono (b : Bool) (l : List Bool) (h : concurrentRelief l = true) :
    concurrentRelief (b :: l) = true := by simp_all [concurrentRelief]

/-- Art. 126: the person concerned proves the conditions. -/
def grantedOnProof (conditionsMet proved : Bool) : Bool := conditionsMet && proved

/-- Art. 127, second paragraph: the old national amount may be kept if the new conversion changes
    it by less than 5 % or reduces it. -/
def mayKeepNationalAmount (old new : Nat) : Bool := new ≤ old || 100 * (new - old) < 5 * old

/-- Art. 128(1): the reliefs Member States may still grant, points (a) to (g). -/
inductive NationalRelief where
  | viennaConventions
  | headquartersAgreements
  | culturalInstitutes
  | cooperationAgreements
  | protectionOfPersonsOrEnvironment
  | frontierTrade
  | civilAviation
  /-- Any other international convention. -/
  | otherConvention
  deriving DecidableEq, Repr

/-- Art. 128(2) and (3): another convention needs a request to the Commission, unless its relief
    stays within the Community limits. -/
def requestRequired (r : NationalRelief) (withinCommunityLimits : Bool) : Bool :=
  r == .otherConvention && !withinCommunityLimits

/-- Art. 129: conventions concluded after 26 April 1983 are notified, except those of
    Art. 128(1)(a); the Commission forwards them to the other Member States. -/
def notifyConvention (r : NationalRelief) (concluded : Date) : Bool :=
  r != .viennaConventions && decide ((⟨1983, 4, 26⟩ : Date) < concluded)

/-- Art. 130: special reliefs that may be retained. -/
inductive Retained where
  | mountAthos
  | andorra
  | seamen
  | cyprusForces
  deriving DecidableEq, Repr

/-- Art. 130: the Member State or States concerned (`none`: all). -/
def Retained.states : Retained → Option (List String)
  | .mountAthos => some ["EL"]
  | .andorra => some ["ES", "FR"]
  | .seamen => none
  | .cyprusForces => some ["UK"]

/-- Art. 130(c): relief for merchant-navy seamen up to EUR 210, if it existed on 1 January 1983. -/
def seamenRelief (existedIn1983 : Bool) (value : Nat) : Bool := existedIn1983 && value ≤ 21000

/-- Art. 131: pending Community rules, optional relief for foreign armed forces and for workers
    returning after at least six months abroad. -/
def transitionalOption (foreignForcesUnderAgreement : Bool) (workerMonthsAbroad : Nat)
    (alreadyGranted : Bool) : Bool :=
  foreignForcesUnderAgreement || (workerMonthsAbroad ≥ 6 && alreadyGranted)

/-- Art. 132: the rules left untouched. -/
inductive Preserved where
  | customsCode
  | storesOfVesselsAircraftTrains
  | reliefsOfOtherActs
  deriving DecidableEq, Repr

/-- Art. 133: the repealed act, and the reading of references to it. -/
def currentAct (celex : String) : String :=
  if celex == "31983R0918" then "32009R1186" else celex

/-- Art. 134: publication, entry into force on the 20th day following, application. -/
def published : Date := ⟨2009, 12, 10⟩

/-- Art. 134, first paragraph. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 134, second paragraph. -/
def applicationDate : Date := ⟨2010, 1, 1⟩

/-- Art. 134: the Regulation applied two days after its entry into force. -/
theorem force_before_application : entryIntoForce = ⟨2009, 12, 30⟩ ∧
    entryIntoForce < applicationDate := by decide

end EuLaw.Customs.DutyRelief
