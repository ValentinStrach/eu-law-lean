import EuLawLean.InternalMarket.ConstructionProducts
import EuLawLean.InternalMarket.MarketSurveillance

/-!
# Regulation (EU) 2024/3110: the new Construction Products Regulation (CPR 2024)

Regulation (EU) 2024/3110 of the European Parliament and of the Council of 27 November 2024
laying down harmonised rules for the marketing of construction products and repealing
Regulation (EU) No 305/2011, OJ L, 2024/3110, 18.12.2024, ELI
<http://data.europa.eu/eli/reg/2024/3110/oj>, CELEX 32024R3110.

## Version used

The original OJ text, read on EUR-Lex on 25 December 2026. The page header says "In force".
The only consolidated version listed is 02024R3110-20241218, which is the original text, so no
amendment has been consolidated. The law is modelled as it applies on 25 December 2026
(`referenceDay`); rules that apply only later are stated with their dates.

The repeal in stages of Regulation (EU) No 305/2011 (Art. 94) and the transitional rules of
Art. 95(2) to (5), (8) to (10) were already encoded in `EuLaw.InternalMarket.ConstructionProducts`
(module on Regulation 305/2011); this module reuses its dates, `Coverage`, `cpr2011Applies`,
`newRulesApplyFrom`, `withdrawalDeadline`, `AVCPSystem` (the six system names are the same in
Annex IX), `Placement` and `retentionEnd`, the CE marking principles of Regulation (EC)
No 765/2008 (`EuLaw.InternalMarket.Accreditation.CEAffixing`), the supply chain roles of
Regulation (EU) 2019/1020 (`EuLaw.InternalMarket.MarketSurveillance.Role`, to which Art. 3(10),
(30), (34) refer) and the time limits of Regulation 1182/71.

## Modelled

* Application dates (Art. 96): entry into force and early application on 7 January 2025 for
  the listed provisions, general application on 8 January 2026, Art. 92 on 8 January 2027.
* Scope and definitions (Arts. 2, 3(1), (17), (20), (25)): construction product, key parts,
  parts on request, the exclusions, the outermost regions, kit, used and remanufactured product.
* The regime of a product family on a date (Arts. 5(8), 95(3), (8) to (10)): the old regime of
  Regulation 305/2011 for products covered by a listed old harmonised standard or EAD, the new
  regime one year after the implementing act, voluntary early application, and the overlap.
* Declaration of performance and conformity (Arts. 13 to 16), CE marking (Arts. 17, 18), other
  claims (Art. 19(4)).
* Economic operators (Arts. 20, 22 to 27, 29(1)), using the roles of Regulation 2019/1020.
* Assessment and verification systems (Art. 10(1), (2), Annex IX), simplified procedures
  (Arts. 59 to 61).
* Transitional rules for bodies and documents (Art. 95(2), (4) to (7)).

## Checked figures and rules

* Art. 96: entry into force on the twentieth day after publication on 18 December 2024, that is
  7 January 2025; early provisions from 7 January 2025 (Arts. 1 to 4, 5(1) to (7), 7(1), 9, 10,
  12(1) first subparagraph, 16(3), 37(4), 63, 89, 90, Annexes I, II, III, IV, VII, IX, X); the
  rest from 8 January 2026; Art. 92 from 8 January 2027.
* Art. 92: penalties notified by 8 December 2026, which is before Art. 92 itself applies.
* Art. 5(8), Art. 95(9): new rules one year after the implementing act unless a later date is
  set; voluntary application from the adoption of the implementing act.
* Art. 95(10): references of the old standards and EADs withdrawn within one year after that.
* Art. 15(3): Annex II points (a) to (d) from 8 January 2026, (e) to (m) from 9 January 2030,
  (n) to (s) from 9 January 2032 (19 characteristics: 4, 9 and 6).
* Art. 16(1): an electronic copy for each product, one copy for a batch to a single user, none
  where the declaration is in a digital product passport; Art. 16(2)(a) to (f) website.
* Art. 18(2)(a): the last two digits of the year of first affixing, or for a used product of the
  year of deinstallation followed by the year of affixing.
* Art. 20(4): 10 years after supplying or being supplied; documents presented within 10 days.
* Art. 22(7): digital product passport by 18 months after the entry into force of the delegated
  act under Art. 75(1); Art. 22(8): spare parts for 10 years unless the delegated act differs;
  Art. 22(12): risk notified within three working days.
* Annex IX: systems 1+, 1, 2+, 3+, 3, 4; audit testing only in 1+; a notified body in every
  system except 4; system 3 now ends with a certificate of performance and of conformity.
* Art. 60: micro-enterprises, only system 3, only replacement of type-testing or
  type-calculation, with certification by a notified body or TAB.
* Art. 95(2): re-designation by 8 January 2030; Art. 95(4): listed EADs valid until
  9 January 2031 and ETA placing until 9 January 2036.

## Assumptions

* An implementing act under Art. 5(8) or Art. 6(1) can be adopted only once those provisions
  apply, that is from 8 January 2026 (they are not in the early list of Art. 96). Hence no
  product family can be under the mandatory new regime before 8 January 2027
  (`not_mandatory_before_2027`). Whether any such implementing act has been adopted by
  25 December 2026 was not checked; it is an input.
* Art. 95(9), (3), (8): from the date on which the new rules apply to a family until the old
  reference is withdrawn under Art. 95(10), both texts apply to a product still covered by a
  listed old standard (`Regime.both`). The text does not say which prevails; the module does not
  decide it.
* The voluntary route of Art. 95(9), second sentence, is open from the adoption of the
  implementing act (Art. 5(8), last sentence). The ETA route of Arts. 13(1), third sentence, and
  37(6) under new EADs is voluntary and is not gated by Art. 95(9).
* Art. 95(2): a body deemed notified keeps that status until 8 January 2030 inclusive unless
  assessed and designated anew earlier; afterwards only re-designated bodies keep it.
* Art. 96 "Article 12(1) first subparagraph" is represented by `para 12 1`.
* Art. 2(2)(b) excludes requirements and assessments under Directive (EU) 2020/2184, not whole
  products; it is an input on the aspect.
* Art. 18(2)(f): the notified body number is required whenever a system with a notified body
  applies ("if applicable").
* Art. 18(1): a label attached to the product and the packaging are on the same footing, after
  the product itself; accompanying documents come last.
* Art. 26(3)(b): repackaging that may affect the original condition is a modification under
  Art. 26(1)(b), an input.
* Arts. 23(3), 24(2), 25(2), 27(2): the CE marking and declaration checks apply only where a
  declaration is required (Art. 25(2)(a), (b) "where required" generalised).
* Qualitative conditions (non-series process, compliance, risk) are Boolean inputs.

Not modelled: the working plan, standardisation and the content of harmonised technical
specifications (Arts. 4 to 9 beyond Arts. 5(8), 7(2)), the harmonised zone other than Art. 11(3)(c)
and national measures (Art. 11), Art. 12, rights of manufacturers (Art. 21), online
marketplaces (Art. 28), EADs and ETAs (Arts. 31 to 37 beyond Art. 37(6)), TABs, notifying
authorities and notified bodies (Arts. 38 to 58), recognition between notified bodies
(Art. 62), market surveillance, safeguard and complaint portal (Arts. 63 to 70), information
systems and contact points (Arts. 71 to 74), the digital product passport (Arts. 75 to 80
beyond the Art. 22(7) deadline), international cooperation, incentives, green public
procurement and regulatory status (Arts. 81 to 84), emergency procedures (Arts. 85 to 88),
delegated and implementing powers (Arts. 89 to 91), evaluation (Art. 93) and the Annexes other
than II and IX.
-/

namespace EuLaw.InternalMarket.ConstructionProducts2024

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-- Art. 3(10), (30), (34), (35): the roles, as defined in Regulation (EU) 2019/1020 (the
    distributor definition of Art. 3(35) matches it). -/
abbrev Role := EuLaw.InternalMarket.MarketSurveillance.Role

/-- Annex IX: the six systems; their names are those of Annex V of Regulation 305/2011. -/
abbrev AVS := EuLaw.InternalMarket.ConstructionProducts.AVCPSystem

/-! ## Dates (Arts. 92, 96) -/

/-- Art. 96: publication in the Official Journal on 18 December 2024. -/
def published : Date := ConstructionProducts.r3110Published

/-- Art. 96, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 96, first paragraph: 7 January 2025. -/
theorem inForce_eq : inForce = ⟨2025, 1, 7⟩ := by decide

/-- Art. 96, second paragraph: the early provisions apply from 7 January 2025. -/
def earlyApplication : Date := ⟨2025, 1, 7⟩

/-- Art. 96, second paragraph: the Regulation applies as from 8 January 2026. -/
def generalApplication : Date := ⟨2026, 1, 8⟩

/-- Art. 96, second paragraph: Art. 92 (penalties) applies from 8 January 2027. -/
def penaltiesApplication : Date := ⟨2027, 1, 8⟩

/-- Art. 92: Member States notify their rules on penalties by 8 December 2026. -/
def penaltiesNotification : Date := ⟨2026, 12, 8⟩

/-- The day on which the law is modelled: 25 December 2026. -/
def referenceDay : Date := ⟨2026, 12, 25⟩

/-- Arts. 94 and 96: general application coincides with the first stage of the repeal of
    Regulation 305/2011. -/
theorem general_is_first_repeal : generalApplication = ConstructionProducts.firstRepeal := rfl

/-- Art. 96: the early provisions apply from the very day of entry into force. -/
theorem early_on_entry_into_force : earlyApplication = inForce := by decide

/-- Arts. 92 and 96: the notification deadline of Art. 92 falls before Art. 92 applies. -/
theorem penalties_notified_before_applicable : penaltiesNotification < penaltiesApplication := by
  decide

/-- Art. 96: the dates are in order, with the reference day between the notification deadline
    and the application of Art. 92. -/
theorem dates_ordered :
    inForce ≤ earlyApplication ∧ earlyApplication < generalApplication ∧
      generalApplication < penaltiesNotification ∧ penaltiesNotification < referenceDay ∧
      referenceDay < penaltiesApplication := by decide

/-- Art. 96: a provision of Regulation 2024/3110. -/
inductive Provision where
  /-- A whole article, by number (1 to 96). -/
  | art (n : Nat)
  /-- A paragraph `p` of article `n`. -/
  | para (n p : Nat)
  /-- An annex, by number (I to XI). -/
  | annex (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 96, second paragraph: the whole articles applying early. -/
def artEarly (n : Nat) : Bool :=
  (decide (1 ≤ n) && decide (n ≤ 4)) || n == 9 || n == 10 || n == 63 || n == 89 || n == 90

/-- Art. 96, second paragraph: the provision applies from 7 January 2025. -/
def Provision.early : Provision → Bool
  | .art n => artEarly n
  | .para n p => artEarly n || (n == 5 && decide (1 ≤ p) && decide (p ≤ 7))
      || (n == 7 && p == 1) || (n == 12 && p == 1) || (n == 16 && p == 3) || (n == 37 && p == 4)
  | .annex n => [1, 2, 3, 4, 7, 9, 10].contains n

/-- Art. 96: the provision is Art. 92 or one of its paragraphs. -/
def Provision.isArt92 : Provision → Bool
  | .art n => n == 92
  | .para n _ => n == 92
  | .annex _ => false

/-- Art. 96: the provision exists in the Regulation (96 articles, 11 annexes). -/
def Provision.exists : Provision → Bool
  | .art n | .para n _ => decide (1 ≤ n) && decide (n ≤ 96)
  | .annex n => decide (1 ≤ n) && decide (n ≤ 11)

/-- Art. 96, second paragraph: the date from which the provision applies. -/
def Provision.appliesFrom (p : Provision) : Date :=
  if p.isArt92 then penaltiesApplication
  else if p.early then earlyApplication else generalApplication

/-- Art. 96: the provision applies on day `d`. -/
def Provision.appliesOn (p : Provision) (d : Date) : Bool :=
  p.exists && decide (p.appliesFrom ≤ d)

/-- Art. 96: every provision other than Art. 92 applies from 8 January 2026 at the latest. -/
theorem applies_by_general (p : Provision) (h : p.isArt92 = false) :
    p.appliesFrom ≤ generalApplication := by
  unfold Provision.appliesFrom
  simp only [h, Bool.false_eq_true, ↓reduceIte]
  split <;> decide

/-- Art. 96: on 25 December 2026 every existing provision applies except Art. 92. -/
theorem reference_day_all_but_92 (p : Provision) (he : p.exists = true) :
    p.appliesOn referenceDay = !p.isArt92 := by
  unfold Provision.appliesOn
  cases h : p.isArt92
  · have h1 := applies_by_general p h
    have h2 : generalApplication ≤ referenceDay := by decide
    have : p.appliesFrom ≤ referenceDay := Nat.le_trans h1 h2
    simp [he, decide_eq_true this]
  · unfold Provision.appliesFrom
    simp [he, h]
    decide

/-! ## Scope and definitions (Arts. 2, 3) -/

/-- Arts. 2 and 3(1): the facts about an item. -/
structure Item where
  /-- Art. 3(1): a formed or formless physical item (3D-printed included) or a kit. -/
  physicalItemOrKit : Bool := true
  /-- Art. 3(1), (3): placed on the market for incorporation in a permanent manner into
      construction works. -/
  permanentIncorporation : Bool := true
  /-- Art. 3(1): it must first be integrated into a kit or another construction product. -/
  needsPriorIntegration : Bool := false
  /-- Art. 2(1)(a), 3(16): a key part specified by a harmonised technical specification. -/
  keyPart : Bool := false
  /-- Art. 2(1)(b): a part or material for products covered, whose manufacturer so requests. -/
  partOnRequest : Bool := false
  /-- Art. 2(2)(a): a lift subject to Directive 2014/33/EU, an escalator or their components. -/
  liftOrEscalator : Bool := false
  /-- Art. 2(3): placed on the market in an outermost region under a national exemption. -/
  outermostExempted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): construction product. Unlike Art. 2(1) of Regulation 305/2011 there is no
    condition that the item affect the performance of the works. -/
def Item.isConstructionProduct (i : Item) : Bool :=
  i.physicalItemOrKit && i.permanentIncorporation && !i.needsPriorIntegration

/-- Art. 2(1), (2)(a): the item is within the scope ("product", Art. 3(2)). -/
def Item.inScope (i : Item) : Bool :=
  (i.isConstructionProduct || i.keyPart || i.partOnRequest) && !i.liftOrEscalator

/-- Art. 2(3): the item counts as placed on the Union market under this Regulation. -/
def Item.placedInUnion (i : Item) : Bool := i.inScope && !i.outermostExempted

/-- Art. 2(3): an item may bear the CE marking only if not exempted for an outermost region. -/
def Item.mayBearCE (i : Item) : Bool := !i.outermostExempted

/-- Art. 2(2)(b): an aspect governed by Directive (EU) 2020/2184 and its delegated acts is
    outside the Regulation even for a product within its scope. -/
def aspectCovered (drinkingWaterAspect : Bool) : Bool := !drinkingWaterAspect

/-- Art. 3(1) contrasted with Art. 2(1) of Regulation 305/2011: an item permanently
    incorporated that does not affect the performance of the works was not a construction
    product under the old Regulation and is one under the new. -/
theorem scope_widened :
    ({ affectsWorks := false } : ConstructionProducts.Product).isConstructionProduct = false ∧
      ({} : Item).isConstructionProduct = true := by decide

/-- Art. 3(1): an item that must first be integrated into another product is not a
    construction product. -/
theorem prior_integration_excluded (i : Item) (h : i.needsPriorIntegration = true) :
    i.isConstructionProduct = false := by
  simp [Item.isConstructionProduct, h]

/-- Art. 2(2)(a): lifts and escalators are outside the scope whatever else holds. -/
theorem lifts_excluded (i : Item) (h : i.liftOrEscalator = true) : i.inScope = false := by
  simp [Item.inScope, h]

/-- Art. 3(17): a kit is placed on the market by a single economic operator as a set of at
    least two separate items, none of which needs to be a product itself. -/
def isKit (separateItems : Nat) (singleOperator : Bool) : Bool :=
  singleOperator && decide (2 ≤ separateItems)

/-- Art. 3(20), (25): the process an item underwent after deinstallation. -/
inductive Process where
  /-- No process. -/
  | none
  /-- Checking, cleaning or repairing recovery operations only (Art. 3(20)(a)). -/
  | checkCleanRepair
  /-- A transformative process qualified as non-essential to performance (Art. 3(20)(b)). -/
  | transformNonEssential
  /-- A transformative process qualified as essential to performance (Art. 3(25)). -/
  | transformEssential
  deriving DecidableEq, Repr

/-- Art. 3(20), (25): the status of an item. -/
inductive Status where
  /-- Never installed in a construction work. -/
  | new
  /-- Art. 3(20): used product. -/
  | used
  /-- Art. 3(25): remanufactured product. -/
  | remanufactured
  deriving DecidableEq, Repr

/-- Art. 3(20), (25): status of an item; `none` if it is waste (Directive 2008/98/EC). -/
def status (installedBefore isWaste : Bool) (p : Process) : Option Status :=
  if isWaste then none
  else if !installedBefore then some .new
  else match p with
    | .transformEssential => some .remanufactured
    | _ => some .used

/-- Art. 3(20)(b), (25): the qualification of the transformative process in the harmonised
    technical specification decides between used and remanufactured. -/
theorem essential_transformation_remanufactures :
    status true false .transformEssential = some .remanufactured ∧
      status true false .transformNonEssential = some .used := by decide

/-! ## Regime of a product family on a date (Arts. 5(8), 95(3), (8) to (10)) -/

/-- Arts. 5(8), 6(1), 95: the situation of a product family or category. -/
structure Family where
  /-- Art. 95(9): date of adoption of the implementing act under Art. 5(8) or 6(1), if any. -/
  implementingAct : Option Date := none
  /-- Art. 95(9): a later application date specified in the implementing act, if any. -/
  laterDate : Option Date := none
  /-- Art. 95(3), (4), (8): coverage by a listed old harmonised standard or EAD. -/
  old : ConstructionProducts.Coverage := {}
  deriving DecidableEq, Repr

/-- Art. 95(9): the date from which Chapters I to III apply to the family, if known. -/
def Family.newRulesFrom (f : Family) : Option Date :=
  f.implementingAct.map (fun a => ConstructionProducts.newRulesApplyFrom a f.laterDate)

/-- Art. 95(9), first sentence: the requirements and obligations of Chapters I to III apply to
    the family on `d`. -/
def Family.newRulesMandatory (f : Family) (d : Date) : Bool :=
  match f.newRulesFrom with
  | none => false
  | some x => decide (x ≤ d)

/-- Art. 95(9), second sentence, Art. 5(8), last sentence: an economic operator may choose to
    apply the new specifications on `d`. -/
def Family.mayOptIn (f : Family) (d : Date) : Bool :=
  match f.implementingAct with
  | none => false
  | some a => decide (a ≤ d)

/-- Art. 95(10): latest date for withdrawing the old references for the family, if known. -/
def Family.withdrawalDeadline (f : Family) : Option Date :=
  f.implementingAct.map (fun a => ConstructionProducts.withdrawalDeadline a f.laterDate)

/-- Art. 95(3), (8) with Art. 94: the retained provisions of Regulation 305/2011 apply. -/
def Family.oldApplies (f : Family) (d : Date) : Bool :=
  ConstructionProducts.cpr2011Applies f.old d

/-- Arts. 94, 95: the regime governing the placing on the market of a product of the family. -/
inductive Regime where
  /-- Only the retained provisions of Regulation 305/2011. -/
  | old
  /-- Only Chapters I to III of Regulation 2024/3110. -/
  | new
  /-- Both, until the old reference is withdrawn (Art. 95(10)); see the assumptions. -/
  | both
  /-- Neither: outside the harmonised regimes (a voluntary ETA route may still exist). -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 94, 95(3), (8), (9): the regime on `d`. -/
def Family.regime (f : Family) (d : Date) : Regime :=
  match f.newRulesMandatory d, f.oldApplies d with
  | true, true => .both
  | true, false => .new
  | false, true => .old
  | false, false => .none

/-- Art. 95(9): the new rules never become mandatory less than a year after the implementing
    act. -/
theorem new_rules_year_after (f : Family) (a d : Date) (ha : f.implementingAct = some a)
    (hd : d < a.addMonths 12) : f.newRulesMandatory d = false := by
  unfold Family.newRulesMandatory Family.newRulesFrom
  rw [ha]
  have h1 := ConstructionProducts.newRules_not_before_year a f.laterDate
  have : ¬ (ConstructionProducts.newRulesApplyFrom a f.laterDate ≤ d) := by
    intro h2
    have h3 : (a.addMonths 12).toDays ≤ d.toDays := Nat.le_trans h1 h2
    have h4 : d.toDays < (a.addMonths 12).toDays := hd
    omega
  simp [this]

/-- Arts. 5(8), 6(1), 95(9), 96 (assumption: no implementing act before its legal basis
    applies on 8 January 2026): no family is under the mandatory new regime before
    8 January 2027, so not on 25 December 2026. -/
theorem not_mandatory_before_2027 (f : Family) (a d : Date) (ha : f.implementingAct = some a)
    (hv : a.Valid) (hg : generalApplication ≤ a) (hd : d < ⟨2027, 1, 8⟩) :
    f.newRulesMandatory d = false := by
  apply new_rules_year_after f a d ha
  have h1 := Date.addMonths_mono (by decide : generalApplication.Valid) hv hg 12
  have h2 : generalApplication.addMonths 12 = ⟨2027, 1, 8⟩ := by decide
  rw [h2] at h1
  have h3 : d.toDays < (⟨2027, 1, 8⟩ : Date).toDays := hd
  have h4 : (⟨2027, 1, 8⟩ : Date).toDays ≤ (a.addMonths 12).toDays := h1
  show d.toDays < (a.addMonths 12).toDays
  omega

/-- Arts. 94, 95(8): from 8 January 2040 the old regime has ended for every family. -/
theorem old_regime_ends (f : Family) (d : Date) (h : ConstructionProducts.finalRepeal ≤ d) :
    f.oldApplies d = false :=
  ConstructionProducts.cpr2011_ends f.old d h

/-- Art. 95(8), second subparagraph: an old listed standard not withdrawn is treated as a
    performance harmonised standard for Arts. 5(7), 6(1) and 31(2). -/
def treatedAsPerformanceStandard (listed withdrawn : Bool) : Bool := listed && !withdrawn

/-! ## Declaration of performance and conformity (Arts. 13 to 16) -/

/-- Art. 14(a), (b): the facts for the exemptions. -/
structure Ex14Facts where
  /-- Art. 14(a): individually manufactured or custom-made (Art. 3(37), (39)). -/
  customMade : Bool := false
  /-- Art. 14(a)(i), (b): manufactured using a non-series process (Art. 3(44)). -/
  nonSeries : Bool := false
  /-- Art. 14(a)(ii): produced in response to a specific order. -/
  specificOrder : Bool := false
  /-- Art. 14(a)(iii): installed in a single identified work by a manufacturer responsible for
      its safe incorporation. -/
  singleWorkByManufacturer : Bool := false
  /-- Art. 14(a)(iv): compliant with national rules and under the supervision of those
      responsible for the safe execution of the works. -/
  nationalRulesAndSupervision : Bool := false
  /-- Art. 14(b): manufactured in a manner exclusively appropriate to heritage conservation. -/
  heritage : Bool := false
  /-- Art. 14(b): for renovating officially protected works. -/
  protectedWorks : Bool := false
  /-- Art. 14(b): in compliance with the applicable national rules. -/
  nationalRules : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(a): all four conditions are fulfilled. -/
def Ex14Facts.groundA (f : Ex14Facts) : Bool :=
  f.customMade && f.nonSeries && f.specificOrder && f.singleWorkByManufacturer
    && f.nationalRulesAndSupervision

/-- Art. 14(b): heritage conservation. -/
def Ex14Facts.groundB (f : Ex14Facts) : Bool :=
  f.heritage && f.nonSeries && f.protectedWorks && f.nationalRules

/-- Art. 14: an exemption is available. -/
def Ex14Facts.available (f : Ex14Facts) : Bool := f.groundA || f.groundB

/-- Arts. 13 and 14: placing a product on the market under the new regime. -/
structure Placing where
  /-- Art. 13(1): covered by a harmonised technical specification under Art. 5 or 6. -/
  performanceSpec : Bool := true
  /-- Art. 13(1), second sentence, Art. 7(2): product requirements set by delegated acts. -/
  productRequirements : Bool := false
  /-- Art. 13(1), third sentence: a European technical assessment has been issued. -/
  etaIssued : Bool := false
  /-- Art. 14: the facts for the exemption. -/
  facts : Ex14Facts := {}
  /-- Art. 14: the manufacturer decides not to draw up a declaration ("may decide"). -/
  usesExemption : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 13(1) and 14: a declaration of performance and conformity must be drawn up, after the
    applicable assessment and verification system. -/
def Placing.dopcRequired (p : Placing) : Bool :=
  p.performanceSpec && !(p.usesExemption && p.facts.available)

/-- Art. 13(1): a declaration may be drawn up (compulsorily, or on the basis of an ETA). -/
def Placing.dopcPossible (p : Placing) : Bool := p.performanceSpec || p.etaIssued

/-- Art. 13(1), second sentence, Art. 7(2): compliance with product requirements is verified. -/
def Placing.mustVerifyRequirements (p : Placing) : Bool := p.productRequirements

/-- Art. 13(2), second subparagraph: the product may be made available on the market. -/
def Placing.mayBeMadeAvailable (p : Placing) (compliant dopcDrawnUp : Bool) : Bool :=
  compliant && (dopcDrawnUp || !p.dopcRequired)

/-- Art. 13(2), first subparagraph: the declaration is presumed accurate and reliable absent
    objective indications to the contrary. -/
def presumedAccurate (objectiveContraryIndications : Bool) : Bool :=
  !objectiveContraryIndications

/-- Art. 13(1): a product outside every harmonised technical specification needs no
    declaration. -/
theorem no_spec_no_dopc (p : Placing) (h : p.performanceSpec = false) : p.dopcRequired = false :=
  by simp [Placing.dopcRequired, h]

/-- Art. 14: without a ground the manufacturer cannot escape the declaration by choice. -/
theorem no_ground_no_exemption (p : Placing) (h1 : p.performanceSpec = true)
    (h2 : p.facts.available = false) : p.dopcRequired = true := by
  simp [Placing.dopcRequired, h1, h2]

/-- Art. 13(2): a required declaration that is missing bars making the product available. -/
theorem missing_dopc_blocks (p : Placing) (c : Bool) (h : p.dopcRequired = true) :
    p.mayBeMadeAvailable c false = false := by
  simp [Placing.mayBeMadeAvailable, h]

/-- Art. 14 contrasted with Art. 5(b) of Regulation 305/2011: manufacture on the construction
    site is no longer a ground of exemption. -/
theorem on_site_ground_dropped :
    ({ facts := { onSite := true }, refrains := true } : ConstructionProducts.Placing).dopRequired
        = false ∧
      ({ usesExemption := true } : Placing).dopcRequired = true := by decide

/-- Art. 14(a): a custom-made window installed by its maker in one identified building meets
    the exemption. -/
theorem custom_window_exempt :
    ({ usesExemption := true,
       facts := { customMade := true, nonSeries := true, specificOrder := true,
                  singleWorkByManufacturer := true, nationalRulesAndSupervision := true } }
      : Placing).dopcRequired = false := by decide

/-- Annex II: index of a predetermined environmental characteristic, 0 for point (a) to 18 for
    point (s). -/
abbrev EnvChar := Nat

/-- Art. 15(3)(a) to (c): date from which the characteristic must be covered. -/
def envCharFrom (c : EnvChar) : Option Date :=
  if c ≤ 3 then some ⟨2026, 1, 8⟩
  else if c ≤ 12 then some ⟨2030, 1, 9⟩
  else if c ≤ 18 then some ⟨2032, 1, 9⟩
  else none

/-- Art. 15(3): the Annex II characteristics the declaration must cover on `d`. -/
def mandatoryEnvChars (d : Date) : List EnvChar :=
  (List.range 19).filter (fun c => match envCharFrom c with
    | some s => decide (s ≤ d)
    | none => false)

/-- Art. 15(3): on 25 December 2026 points (a) to (d) are mandatory. -/
theorem env_reference_day : mandatoryEnvChars referenceDay = [0, 1, 2, 3] := by decide

/-- Art. 15(3): from 9 January 2032 all 19 characteristics of Annex II are mandatory. -/
theorem env_all_2032 : (mandatoryEnvChars ⟨2032, 1, 9⟩).length = 19 := by decide

/-- Art. 15(3)(a) to (c): the three phases have 4, 9 and 6 characteristics. -/
theorem env_phases :
    (mandatoryEnvChars ⟨2030, 1, 8⟩).length = 4 ∧
      (mandatoryEnvChars ⟨2030, 1, 9⟩).length = 13 ∧
      (mandatoryEnvChars ⟨2032, 1, 8⟩).length = 13 := by decide

/-- Art. 15: the content of a declaration of performance and conformity. -/
structure Declaration where
  /-- Art. 15(1): drawn up using the model of Annex V. -/
  annexVModel : Bool := true
  /-- Art. 15(2), (3): the Annex II characteristics declared. -/
  envDeclared : List EnvChar := [0, 1, 2, 3]
  /-- Art. 15(3), second subparagraph: the characteristics always to be declared under the
      delegated acts of Art. 5(5) are covered. -/
  alwaysDeclaredCovered : Bool := true
  /-- Art. 15(1), second subparagraph: states that product requirements have been met. -/
  requirementsStatement : Bool := false
  /-- Art. 15(4): a marking other than the CE marking is placed on it. -/
  otherMarking : Bool := false
  /-- Art. 15(6): the information of Art. 31 or 33 of Regulation 1907/2006 is provided. -/
  reachInformation : Bool := true
  deriving DecidableEq, Repr

/-- Art. 15: the declaration is complete on `d`, given whether product requirements apply. -/
def Declaration.valid (dc : Declaration) (requirementsApply : Bool) (d : Date) : Bool :=
  dc.annexVModel && (mandatoryEnvChars d).all (dc.envDeclared.contains ·)
    && dc.alwaysDeclaredCovered && (!requirementsApply || dc.requirementsStatement)
    && !dc.otherMarking && dc.reachInformation

/-- Art. 15(3)(b): a declaration covering only points (a) to (d) is complete in 2026 and no
    longer from 9 January 2030. -/
theorem declaration_ages :
    ({} : Declaration).valid false referenceDay = true ∧
      ({} : Declaration).valid false ⟨2030, 1, 9⟩ = false := by decide

/-- Art. 15(4): a declaration carrying another marking is never valid. -/
theorem no_other_marking (dc : Declaration) (r : Bool) (d : Date) (h : dc.otherMarking = true) :
    dc.valid r d = false := by
  simp [Declaration.valid, h]

/-- Art. 16(1): the number of electronic copies to supply. -/
def copiesRequired (units : Nat) (batchToSingleUser inDPP : Bool) : Nat :=
  if inDPP then 0 else ConstructionProducts.copiesToSupply units batchToSingleUser

/-- Art. 16(2)(a) to (f): the conditions for website publication. -/
structure Website where
  /-- Art. 16(2)(a): unamendable electronic format. -/
  unamendable : Bool := true
  /-- Art. 16(2)(b): human- and machine-readable, downloadable. -/
  readableDownloadable : Bool := true
  /-- Art. 16(2)(c): monitored and maintained, continuously available. -/
  maintained : Bool := true
  /-- Art. 16(2)(d): free of charge. -/
  freeOfCharge : Bool := true
  /-- Art. 16(2)(e): instructions on access given to recipients. -/
  accessInstructions : Bool := true
  /-- Art. 16(2)(f): product linked through the unique identification code of the type. -/
  linkedByTypeCode : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16(2): the derogation by website is used lawfully. -/
def Website.lawful (w : Website) : Bool :=
  w.unamendable && w.readableDownloadable && w.maintained && w.freeOfCharge
    && w.accessInstructions && w.linkedByTypeCode

/-- Art. 16: how the declaration reaches recipients. -/
inductive Channel where
  /-- Art. 16(1): electronic copies. -/
  | copies (supplied : Nat)
  /-- Art. 16(1): in a digital product passport available through the Art. 75 system. -/
  | dpp (available : Bool)
  /-- Art. 16(2): on a website. -/
  | website (w : Website)
  deriving DecidableEq, Repr

/-- Art. 16(1), (2), (4): the declaration is supplied lawfully. -/
def supplyLawful (c : Channel) (units : Nat) (batchToSingleUser languagesOK : Bool) : Bool :=
  languagesOK && match c with
    | .copies n => decide (copiesRequired units batchToSingleUser false ≤ n)
    | .dpp a => a
    | .website w => w.lawful

/-- Art. 16(1): never more copies than units. -/
theorem copies_le_units (u : Nat) (b d : Bool) : copiesRequired u b d ≤ u := by
  unfold copiesRequired
  split
  · exact Nat.zero_le _
  · exact ConstructionProducts.copies_le_units u b

/-! ## CE marking (Arts. 17, 18) and other claims (Art. 19) -/

/-- Art. 18(2)(a): the year digits following the CE marking. -/
def yearDigits (affixYear : Nat) (deinstalledYear : Option Nat) : List Nat :=
  match deinstalledYear with
  | none => [affixYear % 100]
  | some y => [y % 100, affixYear % 100]

/-- Art. 18(2)(b) to (g): the particulars following the CE marking. -/
structure Particulars where
  /-- Art. 18(2)(a): the year digits are given. -/
  year : Bool := true
  /-- Art. 18(2)(b): name and registered address (or identifying mark) of the manufacturer. -/
  manufacturer : Bool := true
  /-- Art. 18(2)(c): the manufacturer has no place of business in the Union or chose an
      authorised representative. -/
  representativeNeeded : Bool := false
  /-- Art. 18(2)(c): name and address of the authorised representative. -/
  representative : Bool := false
  /-- Art. 18(2)(d): unique identification code of the product type. -/
  typeCode : Bool := true
  /-- Art. 18(2)(e): declaration code. -/
  declarationCode : Bool := true
  /-- Art. 18(2)(f): identification number of the notified body or bodies. -/
  bodyNumber : Bool := false
  /-- Art. 18(2)(g): a digital product passport is available through the Art. 75 system. -/
  dppAvailable : Bool := false
  /-- Art. 18(2)(g): data carrier connected to it. -/
  dppCarrier : Bool := false
  /-- Art. 18(2), second subparagraph: data carrier to a declaration on a website (Art. 16(2)). -/
  websiteCarrier : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(2): the particulars are complete, given whether a notified body is involved. -/
def Particulars.complete (p : Particulars) (bodyInvolved : Bool) : Bool :=
  p.year && p.manufacturer && (!p.representativeNeeded || p.representative)
    && (!bodyInvolved || p.bodyNumber) && (!p.dppAvailable || p.dppCarrier)
    && ((p.typeCode && p.declarationCode) || p.websiteCarrier || (p.dppAvailable && p.dppCarrier))

/-- Arts. 17 and 18: the facts of a CE marking under the new regime. -/
structure CEMarking where
  /-- Art. 17(2): the manufacturer has drawn up a declaration under Arts. 13 and 15. -/
  dopcDrawnUp : Bool := true
  /-- Art. 17(1): the affixing as seen by Art. 30 of Regulation 765/2008. -/
  general : EuLaw.InternalMarket.Accreditation.CEAffixing := {}
  /-- Art. 18(3): affixed before the product is placed on the market. -/
  beforePlacing : Bool := true
  /-- Art. 18(1): where it is affixed. -/
  placement : ConstructionProducts.Placement := .product
  /-- Art. 18(1): affixing to the product is possible and warranted. -/
  productPossible : Bool := true
  /-- Art. 18(1): affixing to a label attached to the product or to the packaging is possible. -/
  labelOrPackagingPossible : Bool := true
  /-- Art. 18(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  /-- Art. 18(2): the particulars. -/
  particulars : Particulars := {}
  /-- Arts. 10, 18(2)(f): the systems applied. -/
  systems : List AVS := [.s4]
  deriving DecidableEq, Repr

/-- Art. 18(1): the placement follows the order product, label or packaging, documents. -/
def CEMarking.placementOK (m : CEMarking) : Bool :=
  match m.placement with
  | .product => m.productPossible
  | .label | .packaging => !m.productPossible && m.labelOrPackagingPossible
  | .documents => !m.productPossible && !m.labelOrPackagingPossible

/-- Art. 18(2)(f): a notified body is involved in one of the systems applied. -/
def CEMarking.bodyInvolved (m : CEMarking) : Bool :=
  m.systems.any ConstructionProducts.AVCPSystem.involvesNotifiedBody

/-- Arts. 17(1), (2) and 18: the CE marking is lawfully affixed. -/
def CEMarking.lawful (m : CEMarking) : Bool :=
  m.dopcDrawnUp && m.general.lawful && m.beforePlacing && m.placementOK
    && m.visibleLegibleIndelible && m.particulars.complete m.bodyInvolved

/-- Art. 17(2): no lawful CE marking without a declaration of performance and conformity. -/
theorem ce_requires_dopc (m : CEMarking) (h : m.lawful = true) : m.dopcDrawnUp = true := by
  simp only [CEMarking.lawful, Bool.and_eq_true] at h
  exact h.1.1.1.1.1

/-- Arts. 14, 17(2): a product exempted under Art. 14 (no declaration) cannot lawfully bear the
    CE marking. -/
theorem exempt_no_ce (m : CEMarking) (h : m.dopcDrawnUp = false) : m.lawful = false := by
  simp [CEMarking.lawful, h]

/-- Art. 18(2)(f): with a notified body involved, a lawful marking carries its number. -/
theorem body_number_needed (m : CEMarking) (h : m.lawful = true) (hb : m.bodyInvolved = true) :
    m.particulars.bodyNumber = true := by
  simp only [CEMarking.lawful, Particulars.complete, Bool.and_eq_true, hb, Bool.not_true,
    Bool.false_or] at h
  exact h.2.1.1.2

/-- Art. 18(1) contrasted with Art. 9(1) of Regulation 305/2011: a label is no longer on the
    same footing as the product itself. -/
theorem label_now_second_tier :
    ({ placement := .label } : ConstructionProducts.CEMarking).placementOK = true ∧
      ({ placement := .label } : CEMarking).placementOK = false := by decide

/-- Art. 18(1): packaging is allowed where the product itself cannot carry the marking, which
    under Art. 9(1) of Regulation 305/2011 required the label to be impossible too. -/
theorem packaging_when_product_impossible :
    ({ placement := .packaging, productPossible := false } : CEMarking).placementOK = true := by
  decide

/-- Art. 18(2), second subparagraph: a data carrier to a digital product passport replaces the
    type and declaration codes. -/
theorem dpp_carrier_replaces_codes :
    ({ typeCode := false, declarationCode := false, dppAvailable := true, dppCarrier := true }
      : Particulars).complete false = true := by decide

/-- Art. 19(4): a performance claim outside the declaration is allowed only if the declaration
    already contains it, unless no declaration was drawn up under Art. 14. -/
def claimAllowed (inDeclaration exemptedUnderArt14 : Bool) : Bool :=
  inDeclaration || exemptedUnderArt14

/-- Art. 11(3)(c): within the harmonised zone no marking other than the CE marking may be
    required for declared performance. -/
def nationalMarkingMayBeRequired (inHarmonisedZone : Bool) : Bool := !inHarmonisedZone

/-! ## Economic operators (Arts. 20, 22 to 27, 29) -/

/-- Art. 20(1), with Art. 95(9): the obligations of Chapter III apply to the product. -/
def chapterIIIApplies (newRulesApply ceMarkedOnETA : Bool) : Bool :=
  newRulesApply || ceMarkedOnETA

/-- Art. 20(4): the documents are kept for 10 years. -/
def retentionYears : Nat := 10

/-- Art. 20(4): end of the retention period, counted from the day the operator supplied or was
    supplied with the product. -/
def retentionEnd (supplied : Date) : Date :=
  ConstructionProducts.retentionEnd supplied retentionYears

/-- Art. 20(4): retention is not required where the information is in the digital product
    passport of Art. 76. -/
def mustRetain (inDPP : Bool) : Bool := !inDPP

/-- Art. 20(4): deadline for presenting documents, 10 days after the request (Regulation
    1182/71), as a day count. -/
def presentationDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.days 10)

/-- Art. 20(4): the deadline is at least 10 days after the request. -/
theorem presentation_at_least_10 (hol : List Date) (r : Date) :
    r.toDays + 10 ≤ presentationDeadline hol r :=
  days_le_periodEnd hol r 10

/-- Art. 22(12): risk notified at the latest within three working days. -/
def riskNoticeTimely (workingDaysTaken : Nat) : Bool := decide (workingDaysTaken ≤ 3)

/-- Art. 22(12), last sentence: with a serious risk the manufacturer withdraws and recalls the
    product at its own cost. -/
def mustWithdrawAndRecall (seriousRisk : Bool) : Bool := seriousRisk

/-- Art. 22(7): deadline for the digital product passport, 18 months after the entry into force
    of the delegated act under Art. 75(1); none while that act is not in force. -/
def dppDeadline (delegatedActInForce : Option Date) : Option Date :=
  delegatedActInForce.map (·.addMonths 18)

/-- Art. 22(8): end of the spare parts obligation, 10 years after the last product of the type
    is placed on the market unless the delegated act sets another period (in years). -/
def sparePartsUntil (lastPlaced : Date) (otherYears : Option Nat) : Date :=
  lastPlaced.addMonths (12 * otherYears.getD 10)

/-- Art. 22(5), second subparagraph: a product not labelled "Only for professional use" is
    deemed also intended for consumers. -/
def deemedForConsumers (labelledProfessionalOnly : Bool) : Bool := !labelledProfessionalOnly

/-- Arts. 23(2)(a) to (e): the minimum tasks of the authorised representative's mandate. -/
inductive MandateTask where
  /-- Art. 23(2)(a): keep the declaration and technical documentation available. -/
  | keepDocuments
  /-- Art. 23(2)(b): provide information on reasoned request. -/
  | provideInformation
  /-- Art. 23(2)(c): terminate the contract if the manufacturer breaches. -/
  | terminate
  /-- Art. 23(2)(d): inform of non-compliance or risk. -/
  | informRisk
  /-- Art. 23(2)(e): cooperate with authorities. -/
  | cooperate
  /-- Art. 23(1), second subparagraph: drawing up the technical documentation (excluded). -/
  | technicalDocumentation
  deriving DecidableEq, Repr

/-- Art. 23(1): the facts of an appointment. -/
structure Mandate where
  /-- Art. 23(1): the manufacturer is established in the Union. -/
  manufacturerInUnion : Bool := false
  /-- Art. 23(1): a representative has been appointed. -/
  appointed : Bool := true
  /-- Art. 23(1): written mandate. -/
  written : Bool := true
  /-- Art. 23(1): the representative is established in the Union. -/
  representativeInUnion : Bool := true
  /-- Art. 23(1): a single representative. -/
  single : Bool := true
  /-- Art. 23(1), (2): the tasks in the mandate. -/
  tasks : List MandateTask :=
    [.keepDocuments, .provideInformation, .terminate, .informRisk, .cooperate]
  deriving DecidableEq, Repr

/-- Art. 23(2): the tasks every mandate must allow. -/
def minimumTasks : List MandateTask :=
  [.keepDocuments, .provideInformation, .terminate, .informRisk, .cooperate]

/-- Art. 23(1), (2): the situation complies. -/
def Mandate.lawful (m : Mandate) : Bool :=
  if !m.appointed then m.manufacturerInUnion
  else m.written && m.representativeInUnion && m.single
    && minimumTasks.all (m.tasks.contains ·) && !m.tasks.contains .technicalDocumentation

/-- Art. 23(1): a manufacturer outside the Union must appoint a representative. -/
theorem non_union_must_appoint (m : Mandate) (h1 : m.manufacturerInUnion = false)
    (h2 : m.appointed = false) : m.lawful = false := by
  simp [Mandate.lawful, h1, h2]

/-- Art. 23(1), second subparagraph: the technical documentation cannot be delegated. -/
theorem no_tech_doc_mandate (m : Mandate) (h : m.tasks.contains .technicalDocumentation = true)
    (ha : m.appointed = true) : m.lawful = false := by
  unfold Mandate.lawful
  simp only [ha, Bool.not_true, Bool.false_eq_true, ↓reduceIte, h, Bool.and_false]

/-- Arts. 23(3), 24(2), (3), (6), 25(2), 27(2): the documentary checks before acting. -/
inductive Check where
  /-- CE marking and the Art. 22(9) labelling. -/
  | ceMarking
  /-- Declaration accompanies the product or is available under Art. 16. -/
  | declaration
  /-- Art. 22(3): technical documentation drawn up. -/
  | technicalDocumentation
  /-- Art. 22(5): type code, batch or serial number, professional use label. -/
  | identification
  /-- Art. 22(6): general product information, instructions and safety information. -/
  | instructions
  /-- Art. 22(7): digital product passport where due. -/
  | passport
  /-- Art. 24(6): importer's name and address on the product. -/
  | importerDetails
  deriving DecidableEq, Repr

/-- Art. 23(3): checks of the authorised representative. -/
def representativeChecks : List Check :=
  [.ceMarking, .declaration, .identification, .instructions, .passport]

/-- Art. 24(2), (3): checks of the importer. -/
def importerOwnChecks : List Check :=
  [.technicalDocumentation, .ceMarking, .declaration, .identification, .instructions, .passport]

/-- Art. 25(2): checks of the distributor. -/
def distributorChecks : List Check :=
  [.ceMarking, .declaration, .instructions, .identification, .passport, .importerDetails]

/-- Art. 27(2): checks of the fulfilment service provider. -/
def fulfilmentChecks : List Check := [.ceMarking, .declaration, .instructions]

/-- Art. 24(9): an importer selling to end users also has the distributor's obligations. -/
def importerChecks (sellsToEndUsers : Bool) : List Check :=
  if sellsToEndUsers then importerOwnChecks ++ [.importerDetails] else importerOwnChecks

/-- Arts. 23(3), 24(2), 25(2), 27(2): the checks of a role (manufacturers check nothing: they
    carry out the procedure themselves). -/
def requiredChecks (sellsToEndUsers : Bool) : Role → List Check
  | .authorisedRepresentative => representativeChecks
  | .importer => importerChecks sellsToEndUsers
  | .distributor => distributorChecks
  | .fulfilmentServiceProvider => fulfilmentChecks
  | .manufacturer | .other => []

/-- Arts. 13(2), 24(5), 25(4), 27(5): the operator may act, given the checks done and whether a
    declaration is required (CE and declaration checks only where required). -/
def mayProceed (r : Role) (sellsToEndUsers dopcRequired : Bool) (done : List Check) : Bool :=
  (requiredChecks sellsToEndUsers r).all fun c =>
    done.contains c || (!dopcRequired && (c == .ceMarking || c == .declaration))

/-- Art. 24(2)(a): only the importer checks that the technical documentation exists. -/
theorem only_importer_checks_tech_doc (r : Role) (s : Bool)
    (h : Check.technicalDocumentation ∈ requiredChecks s r) : r = .importer := by
  cases r <;> cases s <;> simp_all [requiredChecks, representativeChecks, importerChecks,
    importerOwnChecks, distributorChecks, fulfilmentChecks]

/-- Art. 27(2): every check of the fulfilment service provider is also one of the distributor. -/
theorem fulfilment_within_distributor :
    fulfilmentChecks.all (distributorChecks.contains ·) = true := by decide

/-- Art. 24(9): an importer selling to end users does every check of a distributor. -/
theorem importer_selling_covers_distributor :
    distributorChecks.all ((importerChecks true).contains ·) = true := by decide

/-- Art. 26(1), (2): the conduct of an importer, distributor or other operator. -/
structure Conduct where
  /-- Art. 26(1)(a): places the product on the market under its own name or trademark. -/
  ownName : Bool := false
  /-- Art. 26(1)(b): modifies it so that compliance may be affected. -/
  modifies : Bool := false
  /-- Art. 26(1)(c): makes it available with a different declared use. -/
  differentDeclaredUse : Bool := false
  /-- Art. 26(1)(d): claims deviating characteristics. -/
  deviatingClaims : Bool := false
  /-- Art. 26(1)(e): opts to assume the role of manufacturer. -/
  optsIn : Bool := false
  /-- Art. 26(2)(a), (b): places a used product covered by a harmonised technical
      specification with used product provisions, or not covered by one and not placed on the
      Union market before. -/
  placesQualifyingUsed : Bool := false
  /-- Art. 26(2)(c): places a remanufactured product. -/
  placesRemanufactured : Bool := false
  /-- Art. 26(3)(a): adds translations. -/
  translates : Bool := false
  /-- Art. 26(3)(b): replaces the outer packaging without affecting the original condition. -/
  repackages : Bool := false
  deriving DecidableEq, Repr

/-- Art. 26(1), (2): the operator is considered a manufacturer subject to Art. 22. -/
def deemedManufacturer (r : Role) (c : Conduct) : Bool :=
  ((r == .importer || r == .distributor)
      && (c.ownName || c.modifies || c.differentDeclaredUse || c.deviatingClaims || c.optsIn))
    || (r.isEconomicOperator && (c.placesQualifyingUsed || c.placesRemanufactured))

/-- Art. 26(3): translating and repackaging alone never make an operator a manufacturer. -/
theorem translate_repackage_only (r : Role) :
    deemedManufacturer r { translates := true, repackages := true } = false := by
  cases r <;> decide

/-- Art. 26(2)(c): any economic operator placing a remanufactured product is a manufacturer. -/
theorem remanufacturer_is_manufacturer (r : Role) (h : r.isEconomicOperator = true) :
    deemedManufacturer r { placesRemanufactured := true } = true := by
  simp [deemedManufacturer, h]

/-- Art. 29(1): the facts on an online or distance offer. -/
structure Offer where
  /-- Art. 29(1)(a): the currency of a Member State is used. -/
  memberStateCurrency : Bool := false
  /-- Art. 29(1)(b): a domain of a Member State or referring to the Union is used. -/
  unionDomain : Bool := false
  /-- Art. 29(1)(c): dispatch is available to a Member State. -/
  dispatchToMemberState : Bool := false
  /-- Art. 29(1): another way of directing activities to a Member State ("inter alia"). -/
  otherDirecting : Bool := false
  /-- Art. 29(1), second subparagraph: the Union market is explicitly and effectively
      excluded. -/
  excludesUnion : Bool := false
  deriving DecidableEq, Repr

/-- Art. 29(1): the offer is targeted at customers in the Union, so the product is deemed made
    available on the market. -/
def Offer.targetsUnion (o : Offer) : Bool :=
  !o.excludesUnion
    && (o.memberStateCurrency || o.unionDomain || o.dispatchToMemberState || o.otherDirecting)

/-! ## Assessment and verification systems (Art. 10, Annex IX) -/

/-- Annex IX: the tasks of the assessment and verification. -/
inductive Task where
  /-- Factory production control (point 7(b): gate to gate). -/
  | fpc
  /-- Testing of samples taken at the plant under the test plan. -/
  | sampleTesting
  /-- Assessment of performance (testing, calculation, tabulated values, documentation). -/
  | performanceAssessment
  /-- Point 5(a)(i): further assessment of performance by the manufacturer in system 3. -/
  | furtherAssessment
  /-- Point 6(a)(ii): determination of product type and category by the manufacturer. -/
  | typeDetermination
  /-- Technical documentation on the assessment of performance. -/
  | docPerformance
  /-- Technical documentation on conformity with product requirements. -/
  | docRequirements
  /-- Introductory paragraph: confirmation that the type and category were correctly
      determined. -/
  | typeConfirmation
  /-- Initial inspection of the plant and factory production control. -/
  | initialInspection
  /-- Continuing surveillance of factory production control. -/
  | continuingSurveillance
  /-- Point 1(b)(v): audit-testing of samples taken before placing on the market. -/
  | auditTesting
  /-- Verification of the manufacturer's technical documentation. -/
  | verifyDocumentation
  /-- Point 4(b)(i) to (iv): validation of the environmental sustainability assessment. -/
  | validation
  deriving DecidableEq, Repr

/-- Annex IX, points 1(a) to 6(a): tasks of the manufacturer. -/
def manufacturerTasks : AVS → List Task
  | .s1plus | .s1 => [.fpc, .sampleTesting, .docPerformance, .docRequirements]
  | .s2plus => [.performanceAssessment, .fpc, .sampleTesting, .docPerformance, .docRequirements]
  | .s3plus => [.performanceAssessment, .fpc]
  | .s3 => [.furtherAssessment, .fpc, .docPerformance, .docRequirements]
  | .s4 => [.performanceAssessment, .typeDetermination, .fpc, .docPerformance, .docRequirements]

/-- Annex IX, introductory paragraph and points 1(b) to 6(b): tasks of the notified body. -/
def bodyTasks : AVS → List Task
  | .s1plus => [.typeConfirmation, .performanceAssessment, .initialInspection,
      .continuingSurveillance, .auditTesting, .verifyDocumentation]
  | .s1 => [.typeConfirmation, .performanceAssessment, .initialInspection,
      .continuingSurveillance, .verifyDocumentation]
  | .s2plus => [.typeConfirmation, .initialInspection, .continuingSurveillance,
      .verifyDocumentation]
  | .s3plus => [.typeConfirmation, .validation, .initialInspection]
  | .s3 => [.performanceAssessment, .typeConfirmation]
  | .s4 => []

/-- Annex IX: the document the notified body decides on. -/
inductive Deliverable where
  /-- Points 1(b), 2(b): certificate of constancy of performance and of conformity. -/
  | constancyCertificate
  /-- Point 3(b): certificate of conformity of the factory production control. -/
  | fpcCertificate
  /-- Point 4(b): validation report. -/
  | validationReport
  /-- Point 5(b): certificate of performance and of conformity. -/
  | performanceCertificate
  deriving DecidableEq, Repr

/-- Annex IX: the deliverable of each system (none in system 4). -/
def deliverable : AVS → Option Deliverable
  | .s1plus | .s1 => some .constancyCertificate
  | .s2plus => some .fpcCertificate
  | .s3plus => some .validationReport
  | .s3 => some .performanceCertificate
  | .s4 => none

/-- Annex IX, point 7(e): with a European technical assessment, it is the assessment of
    performance and nobody repeats that task. -/
def withETA (eta : Bool) (ts : List Task) : List Task :=
  if eta then ts.filter (· != .performanceAssessment) else ts

/-- Annex IX, point 6(b): system 4 is the only one without a notified body, as under Annex V of
    Regulation 305/2011. -/
theorem no_body_iff_s4 (s : AVS) : bodyTasks s = [] ↔ s = .s4 := by
  cases s <;> decide

/-- Annex IX, introductory paragraph: whenever a notified body is involved it confirms the
    product type. -/
theorem body_confirms_type (s : AVS) (h : s ≠ .s4) : Task.typeConfirmation ∈ bodyTasks s := by
  cases s <;> simp_all [bodyTasks]

/-- Annex IX: the manufacturer always carries out factory production control. -/
theorem fpc_always (s : AVS) : Task.fpc ∈ manufacturerTasks s := by
  cases s <;> decide

/-- Annex IX, point 1(b)(v): audit testing only in system 1+. -/
theorem audit_only_1plus (s : AVS) : Task.auditTesting ∈ bodyTasks s ↔ s = .s1plus := by
  cases s <;> decide

/-- Annex IX: the performance assessment proper is made exactly once, by the manufacturer or by
    the notified body. -/
theorem assessment_once (s : AVS) :
    (manufacturerTasks s).count .performanceAssessment +
      (bodyTasks s).count .performanceAssessment = 1 := by
  cases s <;> decide

/-- Annex IX, point 5(b) contrasted with Annex V, point 1.4, of Regulation 305/2011: system 3
    now ends with a certificate. -/
theorem s3_now_certified :
    deliverable .s3 = some .performanceCertificate ∧
      ConstructionProducts.AVCPSystem.deliverable .s3 = none := by decide

/-- Annex IX, point 7(e): with an ETA the notified body of system 3 only confirms the type. -/
theorem s3_eta : withETA true (bodyTasks .s3) = [.typeConfirmation] := by decide

/-- Art. 10(2): the systems applying to a product may differ per essential characteristic;
    the most demanding body tasks are the union. -/
def combinedBodyTasks (ss : List AVS) : List Task := (ss.map bodyTasks).flatten

/-- Arts. 59(2), 61(2): the system includes a performance assessment by a notified body. -/
def bodyAssessesPerformance (s : AVS) : Bool := (bodyTasks s).contains .performanceAssessment

/-- Arts. 59(2), 61(2): systems 1+, 1 and 3 include an assessment by the notified body. -/
theorem body_assessment_systems :
    ([.s1plus, .s1, .s2plus, .s3plus, .s3, .s4] : List AVS).filter bodyAssessesPerformance =
      [.s1plus, .s1, .s3] := by decide

/-! ## Simplified procedures (Arts. 59 to 61) -/

/-- Art. 59(1)(a) to (c): the grounds for replacing type-testing or type-calculation. -/
inductive Art59Ground where
  /-- Art. 59(1)(a): deemed to achieve a level or class without testing (Art. 5(6)). -/
  | withoutTesting
  /-- Art. 59(1)(b): a system of components assembled following the provider's instructions. -/
  | systemOfComponents
  /-- Art. 59(1)(c): same product type as another manufacturer's tested product. -/
  | sharedResults
  deriving DecidableEq, Repr

/-- Art. 59(1): the use is lawful (authorisation needed only for shared results). -/
def art59Lawful (g : Art59Ground) (conditionsMet otherManufacturerAuthorised : Bool) : Bool :=
  conditionsMet && (g != .sharedResults || otherManufacturerAuthorised)

/-- Art. 59(2), 61(2): a notified body or TAB certifies the documentation in place of its own
    performance assessment, when the system includes one. -/
def certificationOfDocumentation (s : AVS) : Bool := bodyAssessesPerformance s

/-- Art. 60(1): the micro-enterprise route is available. -/
def art60Available (micro : Bool) (s : AVS) : Bool := micro && s == .s3

/-- Art. 60(1): only system 3; unlike Art. 37 of Regulation 305/2011, not system 4. -/
theorem art60_only_s3 :
    art60Available true .s4 = false ∧
      ConstructionProducts.art37Available true true .s4 = true := by decide

/-- Art. 60(2) contrasted with Art. 37 of Regulation 305/2011: the notified body (or TAB) is
    not dropped; it certifies the documentation, while the old rule let system 3 be treated as
    system 4. -/
theorem art60_keeps_body :
    certificationOfDocumentation .s3 = true ∧
      ConstructionProducts.effectiveSystem true true true .s3 = .s4 := by decide

/-- Art. 61(1): the custom-made route is open only to products meeting Art. 14(a). -/
def art61Available (f : Ex14Facts) : Bool := f.groundA

/-! ## Transitional rules for bodies and documents (Art. 95) -/

/-- Art. 95(2): a body notified or designated under Regulation 305/2011 is notified or
    designated under this Regulation on `d`. -/
def deemedNotified (underOld redesignated : Bool) (d : Date) : Bool :=
  redesignated || (underOld && decide (d ≤ ConstructionProducts.redesignationDeadline))

/-- Art. 95(2): after 8 January 2030 only bodies designated anew keep their status. -/
theorem redesignation_needed (d : Date) (h : ConstructionProducts.redesignationDeadline < d) :
    deemedNotified true false d = false := by
  have : ¬ (d.toDays ≤ ConstructionProducts.redesignationDeadline.toDays) := Nat.not_le.mpr h
  simp only [deemedNotified, Bool.false_or, Bool.true_and, decide_eq_false_iff_not]
  exact this

/-- Art. 95(6): an ETA under an EAD not listed by 8 January 2026 is treated as a request under
    this Regulation, at no cost for the manufacturer. -/
def treatedAsRequest (eadListedBy2026 : Bool) : Bool := !eadListedBy2026

/-- Art. 95(7): an old certificate, test report or ETA may serve as technical basis. -/
def oldDocumentUsable (typeCorresponds methodsValid : Bool) : Bool :=
  typeCorresponds && methodsValid

/-- Art. 95(4): on 25 December 2026 a listed EAD is valid and its ETAs may still be used. -/
theorem ead_route_open_reference_day :
    ConstructionProducts.eadValid referenceDay = true ∧
      ({ coveredByHEN := false, conformsToETA := true } : ConstructionProducts.Coverage).etaRoute
        referenceDay = true := by decide

end EuLaw.InternalMarket.ConstructionProducts2024
