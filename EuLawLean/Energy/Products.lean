import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Energy-related and sustainable products: ecodesign, energy labelling, tyre labelling

Sources (texts retrieved from CELLAR on 10 December 2026):

* Directive 2009/125/EC of 21 October 2009 establishing a framework for the setting of ecodesign
  requirements for energy-related products (recast), OJ L 285, 31.10.2009, p. 10
  (CELEX 32009L0125).
* Regulation (EU) 2017/1369 of 4 July 2017 setting a framework for energy labelling and repealing
  Directive 2010/30/EU, OJ L 198, 28.7.2017, p. 1 (CELEX 32017R1369), as amended by Art. 16 of
  Regulation (EU) 2020/740 (purpose of the product database, Art. 12(2)(a)).
* Regulation (EU) 2024/1781 of 13 June 2024 establishing a framework for the setting of ecodesign
  requirements for sustainable products (ESPR), OJ L, 2024/1781, 28.6.2024 (CELEX 32024R1781),
  with Commission Delegated Regulation (EU) 2026/296 of 9 February 2026 (derogations from the
  destruction ban, OJ L, 2026/296, 22.4.2026, applicable from 19 July 2026) and Commission
  Implementing Regulation (EU) 2026/2 of 9 February 2026 (format of the disclosure of discarded
  unsold consumer products, OJ L, 2026/2, 10.2.2026, applicable from 2 March 2027).
* Regulation (EU) 2020/740 of 25 May 2020 on the labelling of tyres with respect to fuel
  efficiency and other parameters, OJ L 177, 5.6.2020, p. 1 (CELEX 32020R0740).

## Legal status on 10 December 2026

* **Directive 2009/125/EC** is *partly* repealed. Art. 79(1) ESPR repeals it "with effect from
  18 July 2024", except: (a) Arts. 1, 2, 8(2), 11, 14, 15, 18, 19 and Annexes I, II, IV, V, VII,
  which continue to apply instead of the ESPR provisions on setting requirements, (i) until
  31 December 2026 for 19 listed product groups (photovoltaic panels, heaters, ... imaging
  equipment) and (ii) until 31 December 2030 for technical amendments to existing implementing
  measures; (b) Arts. 1(3), 2, 3(1), 4, 5, 8, 9(3), 10, 14, 20 and Annexes IV to VI (market
  surveillance, conformity, CE marking, penalties), which keep applying to products regulated by
  Art. 15 implementing measures until those are repealed or declared obsolete. CELLAR still flags
  the Directive in force, which is right for these retained provisions: no override needed.
  Modelled below (`directiveApplies`).
* **Regulation 2017/1369** is in force, amended only by Art. 16 of Regulation 2020/740 (no
  consolidated text beyond that). Pending: proposal COM(2026) 565 of 24 June 2026
  (2026/0169(COD), energy-related products "omnibus") amending Regulations 2017/1369 and
  2020/740 (digital delivery of labels, EPREL simplification). Described only, not modelled.
* **Regulation 2024/1781 (ESPR)** in force since 18 July 2024 (Art. 80: twentieth day after
  publication on 28 June 2024), not amended. The destruction ban of Art. 25(1) applies from
  19 July 2026 (medium-sized enterprises from 19 July 2030; never to micro and small
  enterprises).
* **Regulation 2020/740** in force since 25 June 2020, applicable from 1 May 2021 (Art. 18); it
  repealed Regulation 1222/2009 with effect from 1 May 2021 (Art. 17). Not amended; also
  covered by the pending COM(2026) 565.

## Provisions modelled

* Dir 2009/125: Art. 79(1) ESPR transitional regime by product group, purpose and date;
  Art. 15(2) criteria for an implementing measure (more than 200 000 units a year, indicatively);
  Art. 79(4) ESPR documentation period for products placed under the Directive.
* Reg 2017/1369: Art. 2(14) and Art. 11(11) A to G scale; Art. 11(6) review triggers (30 % of
  units in class A, or 50 % in A and B, with further technological development expected);
  Art. 11(7) 36-month study deadline and 8-year barrier review; Art. 11(8), (9) empty top
  classes at introduction and the 10-year horizon; Art. 11(10) grey classes; Art. 11(13)
  changeover (dual labels from four months before the display date, replacement within 14
  working days, nine-month sell-off); Art. 11(4), (5) statutory rescaling deadlines; Art. 3(2)
  five working days; Art. 4 EPREL registration (from 1 January 2019, legacy models by
  30 June 2019, 15-year retention); Art. 20(3) five-year documentation for Directive 2010/30
  models.
* ESPR: Art. 1(2) scope; Art. 2 definitions of destruction and SME sizes (Recommendation
  2003/361); Art. 4(4), (7) application dates of delegated acts; Arts. 9, 10 digital product
  passport essentials and the five-working-day copy; Art. 13 registry date; Art. 18(5), (6)
  first working plan and cement window; Art. 21 self-regulation admissibility (two operators,
  80 % market share); Art. 24 disclosure (who, which financial years, Implementing Regulation
  2026/2 twelve-month deadline and five-year retention); Art. 25 destruction ban with Annex VII
  (CN headings) and the derogations of Delegated Regulation 2026/296; Art. 25(2)
  circumvention; Art. 26 reporting cycle; Art. 65 green public procurement (weighting 15 % to
  30 %, target at least 50 %); Art. 79 transitional rules.
* Reg 2020/740: Art. 2 scope; Annex I Parts A to E (fuel efficiency and wet grip classes A to E
  per tyre class C1, C2, C3; grading by the highest tyre class; wet grip index G = G(T) - 0,03;
  external rolling noise classes A to C with the decibel value; snow and ice grip pictograms);
  Art. 5 EPREL registration and five-year retention; Annex II minimum label size.

## Assumptions and readings

* Percentages are exact Nat arithmetic: "30 % of the units" is `100 * a ≥ 30 * total`. The text
  says the Commission "estimates that 30 % ... fall into" class A; "at least 30 %" is the
  reading used, as in the Commission's practice.
* Rolling resistance is in tenths of N/kN, wet grip index in hundredths, as in the one-decimal
  and two-decimal tables of Annex I; there are no gaps between rows at that precision.
* Art. 24(1) ESPR: for large enterprises the first disclosure covers "the first full financial
  year during which this Regulation is in force", read as the financial years starting on or
  after 18 July 2024; for medium-sized enterprises ("from 19 July 2030") the financial years
  starting on or after 19 July 2030 (an assumption: the text does not say).
* Art. 25(2) ESPR is modelled as a flag (`suppliedToCircumvent`): whether products were supplied
  to an exempt operator to circumvent the ban is a question of fact.
* Enterprise size uses the headcount and the turnover or balance-sheet ceilings of Art. 2 of the
  Annex to Recommendation 2003/361 (amounts in thousands of euros); the linked and partner
  enterprise rules of its Art. 6 are not modelled (figures are given already aggregated).
* Not computable, documented only: the ecodesign requirements themselves (set product by product
  in delegated acts), Annex I parameters, conformity assessment modules, notified bodies,
  market surveillance procedures, penalties (Art. 74: national, with the factors listed).
-/

namespace EuLaw.Energy.Products

open EuLaw.Time EuLaw.Time.Reg1182_71

/-- `t` is on or after `x`. -/
def onOrAfter (t x : Date) : Bool := decide (x.toDays ≤ t.toDays)

/-- `t` is on or before `x`. -/
def onOrBefore (t x : Date) : Bool := decide (t.toDays ≤ x.toDays)

/-- The same day `n` months earlier (last day of the month if that month is shorter). -/
def subMonths (d : Date) (n : Nat) : Date :=
  let idx := d.year * 12 + (d.month - 1) - n
  let y := idx / 12
  let m := idx % 12 + 1
  ⟨y, m, min d.day (daysInMonth y m)⟩

/-! ## Part 1: Directive 2009/125/EC after Art. 79 ESPR -/

/-- The product groups listed in Art. 79(1)(a)(i) ESPR, for which the Directive's provisions on
    setting requirements still apply until 31 December 2026. -/
inductive LegacyGroup where
  | photovoltaicPanels | spaceAndCombinationHeaters | waterHeaters | solidFuelLocalSpaceHeaters
  | airConditionersAndComfortFans | solidFuelBoilers | airHeatingAndCoolingProducts
  | ventilationUnits | vacuumCleaners | cookingAppliances | waterPumps | industrialFans
  | circulators | externalPowerSupplies | computers | serversAndDataStorage | powerTransformers
  | professionalRefrigeration | imagingEquipment
  deriving DecidableEq, Repr

/-- All 19 groups of Art. 79(1)(a)(i). -/
def LegacyGroup.all : List LegacyGroup :=
  [.photovoltaicPanels, .spaceAndCombinationHeaters, .waterHeaters, .solidFuelLocalSpaceHeaters,
   .airConditionersAndComfortFans, .solidFuelBoilers, .airHeatingAndCoolingProducts,
   .ventilationUnits, .vacuumCleaners, .cookingAppliances, .waterPumps, .industrialFans,
   .circulators, .externalPowerSupplies, .computers, .serversAndDataStorage, .powerTransformers,
   .professionalRefrigeration, .imagingEquipment]

/-- A product group: one of the Art. 79(1)(a)(i) groups, or any other. -/
inductive ProductGroup where
  | legacy (g : LegacyGroup)
  | other
  deriving DecidableEq, Repr

/-- Whether a group is listed in Art. 79(1)(a)(i). -/
def ProductGroup.isLegacy : ProductGroup → Bool
  | .legacy _ => true
  | .other => false

/-- The purposes for which the retained provisions of the Directive may be used. -/
inductive DirectiveUse where
  /-- Art. 79(1)(a)(i): adopting implementing measures (Arts. 1, 2, 8(2), 11, 14, 15, 18, 19). -/
  | newMeasure
  /-- Art. 79(1)(a)(ii): amendments to Art. 15 measures, only to address technical issues. -/
  | technicalAmendment
  /-- Art. 79(1)(b): market surveillance, conformity, CE marking, penalties (Arts. 1(3), 2,
      3(1), 4, 5, 8, 9(3), 10, 14, 20). -/
  | marketSurveillance
  deriving DecidableEq, Repr

/-- A product as seen under Art. 79 ESPR. -/
structure LegacyProduct where
  group : ProductGroup
  /-- Regulated by an implementing measure adopted under Art. 15 of the Directive. -/
  art15Measure : Bool
  /-- That measure has been repealed or declared obsolete. -/
  measureRepealed : Bool
  deriving DecidableEq, Repr

/-- Art. 79(1): the Directive is repealed with effect from 18 July 2024. -/
def repealDate : Date := ⟨2024, 7, 18⟩
/-- Art. 79(1)(a)(i): end of the transitional period for the listed groups. -/
def legacyEnd : Date := ⟨2026, 12, 31⟩
/-- Art. 79(1)(a)(ii): end of the period for technical amendments. -/
def technicalEnd : Date := ⟨2030, 12, 31⟩

/-- Art. 79(1) ESPR: whether the retained provisions of Directive 2009/125/EC apply to product
    `p`, for purpose `u`, on date `t`. Before 18 July 2024 the whole Directive applied. -/
def directiveApplies (p : LegacyProduct) (u : DirectiveUse) (t : Date) : Bool :=
  if t.toDays < repealDate.toDays then true
  else match u with
    | .newMeasure => p.group.isLegacy && onOrBefore t legacyEnd
    | .technicalAmendment => p.art15Measure && onOrBefore t technicalEnd
    | .marketSurveillance => p.art15Measure && !p.measureRepealed

/-- Art. 79(1)(a)(i) lists exactly 19 product groups. -/
theorem legacy_groups_count : LegacyGroup.all.length = 19 := rfl

/-- After 31 December 2026 no new implementing measure can be adopted under the Directive for
    any product: the ESPR (delegated acts under its Art. 4) governs. -/
theorem no_new_measure_after_2026 (p : LegacyProduct) (t : Date)
    (h : legacyEnd.toDays < t.toDays) : directiveApplies p .newMeasure t = false := by
  have h1 : repealDate.toDays ≤ legacyEnd.toDays := by decide
  unfold directiveApplies onOrBefore
  have h2 : ¬ t.toDays < repealDate.toDays := by omega
  have h3 : ¬ t.toDays ≤ legacyEnd.toDays := by omega
  simp [h2, h3]

/-- After 18 July 2024, a group not listed in Art. 79(1)(a)(i) gets no new Directive measure. -/
theorem other_group_no_new_measure (p : LegacyProduct) (hp : p.group = .other) (t : Date)
    (h : repealDate.toDays ≤ t.toDays) : directiveApplies p .newMeasure t = false := by
  unfold directiveApplies
  have h2 : ¬ t.toDays < repealDate.toDays := by omega
  simp [h2, hp, ProductGroup.isLegacy]

/-- After 31 December 2030 not even technical amendments are made under the Directive. -/
theorem no_technical_amendment_after_2030 (p : LegacyProduct) (t : Date)
    (h : technicalEnd.toDays < t.toDays) : directiveApplies p .technicalAmendment t = false := by
  have h1 : repealDate.toDays ≤ technicalEnd.toDays := by decide
  unfold directiveApplies onOrBefore
  have h2 : ¬ t.toDays < repealDate.toDays := by omega
  have h3 : ¬ t.toDays ≤ technicalEnd.toDays := by omega
  simp [h2, h3]

/-- Art. 79(1)(b): the Directive's market surveillance and conformity provisions keep applying,
    without time limit, to a product regulated by an Art. 15 measure that is still in force. -/
theorem market_surveillance_persists (p : LegacyProduct) (h1 : p.art15Measure = true)
    (h2 : p.measureRepealed = false) (t : Date) :
    directiveApplies p .marketSurveillance t = true := by
  unfold directiveApplies; split <;> simp [h1, h2]

/-- Art. 15(2) Dir 2009/125: a product must be covered by an implementing measure (or a
    self-regulation measure) if it has a significant volume of sales and trade (indicatively more
    than 200 000 units a year in the Union), a significant environmental impact and a significant
    potential for improvement without excessive costs. -/
def qualifiesForMeasure (unitsPerYear : Nat) (significantImpact improvementPotential : Bool) :
    Bool :=
  decide (unitsPerYear > 200000) && significantImpact && improvementPotential

/-- Art. 79(4) ESPR: for products placed under the Directive before an ESPR delegated act for the
    same products applies, documentation stays available for 10 years after the last product
    was manufactured, on request within 10 days. -/
def legacyDocumentationEnd (lastManufactured : Date) : Date := lastManufactured.addMonths 120

/-- Art. 79(4) ESPR: the 10-day period to provide the documentation, from the request. -/
def legacyDocumentationDue (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.days 10)

/-! ## Part 2: Energy labelling, Regulation (EU) 2017/1369 -/

/-- Art. 2(14): the energy efficiency classes A (best) to G. -/
inductive EClass where
  | A | B | C | D | E | F | G
  deriving DecidableEq, Repr

/-- Rank of a class, 0 for A to 6 for G. -/
def EClass.rank : EClass → Nat
  | .A => 0 | .B => 1 | .C => 2 | .D => 3 | .E => 4 | .F => 5 | .G => 6

/-- Units of models of a product group sold in the Union, by energy class. -/
structure Distribution where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  e : Nat
  f : Nat
  g : Nat
  deriving DecidableEq, Repr

/-- Total units sold. -/
def Distribution.total (x : Distribution) : Nat := x.a + x.b + x.c + x.d + x.e + x.f + x.g

/-- Art. 11(6)(a): 30 % of the units fall into the top class A. -/
def Distribution.triggerA (x : Distribution) : Bool := decide (30 * x.total ≤ 100 * x.a)

/-- Art. 11(6)(b): 50 % of the units fall into the top two classes A and B. -/
def Distribution.triggerAB (x : Distribution) : Bool := decide (50 * x.total ≤ 100 * (x.a + x.b))

/-- Art. 11(6): the Commission shall review the label with a view to rescaling if either
    condition is met and further technological development can be expected. -/
def reviewDue (x : Distribution) (furtherDevelopment : Bool) : Bool :=
  furtherDevelopment && (x.triggerA || x.triggerAB)

/-- Art. 11(8), (9): when a label is introduced or rescaled, no products are expected in class A
    (and also none in class B where technology is expected to develop more rapidly), and the
    majority of models is expected to reach class A at least 10 years later. -/
def validIntroduction (expected : Distribution) (rapidTechnology : Bool)
    (introYear majorityInAYear : Nat) : Bool :=
  expected.a == 0 && (!rapidTechnology || expected.b == 0) &&
    (rapidTechnology || decide (introYear + 10 ≤ majorityInAYear))

/-- Moving `k` units from class B to class A. -/
def Distribution.promoteBA (x : Distribution) (k : Nat) : Distribution :=
  { x with a := x.a + k, b := x.b - k }

/-- The two triggers of Art. 11(6) are independent: (a) without (b). -/
theorem triggerA_not_imp_triggerAB :
    ∃ x : Distribution, x.triggerA = true ∧ x.triggerAB = false :=
  ⟨⟨30, 0, 70, 0, 0, 0, 0⟩, by decide, by decide⟩

/-- The two triggers of Art. 11(6) are independent: (b) without (a). -/
theorem triggerAB_not_imp_triggerA :
    ∃ x : Distribution, x.triggerAB = true ∧ x.triggerA = false :=
  ⟨⟨10, 40, 50, 0, 0, 0, 0⟩, by decide, by decide⟩

/-- A freshly rescaled label (empty class A, some units sold) cannot meet trigger (a). -/
theorem empty_A_no_triggerA (x : Distribution) (ha : x.a = 0) (ht : 0 < x.total) :
    x.triggerA = false := by
  unfold Distribution.triggerA; simp [ha]; omega

/-- With classes A and B empty (Art. 11(9)), neither trigger can be met. -/
theorem empty_AB_no_review (x : Distribution) (ha : x.a = 0) (hb : x.b = 0)
    (ht : 0 < x.total) (dev : Bool) : reviewDue x dev = false := by
  unfold reviewDue Distribution.triggerA Distribution.triggerAB
  simp [ha, hb]; omega

/-- Improvement of models from B to A never removes trigger (a). -/
theorem promote_keeps_triggerA (x : Distribution) (k : Nat) (hk : k ≤ x.b)
    (h : x.triggerA = true) : (x.promoteBA k).triggerA = true := by
  unfold Distribution.triggerA Distribution.promoteBA Distribution.total at *
  simp at *; omega

/-- Improvement of models from B to A never removes trigger (b). -/
theorem promote_keeps_triggerAB (x : Distribution) (k : Nat) (hk : k ≤ x.b)
    (h : x.triggerAB = true) : (x.promoteBA k).triggerAB = true := by
  unfold Distribution.triggerAB Distribution.promoteBA Distribution.total at *
  simp at *; omega

/-- A valid introduction expects no product in class A. -/
theorem validIntroduction_empty_A (x : Distribution) (r : Bool) (i m : Nat)
    (h : validIntroduction x r i m = true) : x.a = 0 := by
  unfold validIntroduction at h; simp at h; exact h.1.1

/-- Art. 11(7): the review study is finalised within 36 months of the Commission's estimate. -/
def reviewStudyDeadline (estimate : Date) : Date := estimate.addMonths 36

/-- Art. 11(7): barriers are investigated if no trigger is met within 8 years of the entry into
    force of the delegated act. -/
def barrierReviewDate (delegatedActInForce : Date) : Date := delegatedActInForce.addMonths 96

/-- Art. 11(10): classes worse than the minimum class allowed by an ecodesign measure are shown in
    grey (for new units only). -/
def isGrey (worstAllowed c : EClass) : Bool := decide (worstAllowed.rank < c.rank)

/-- Art. 11(4): rescaled labels for the Directive 2010/30 groups to be adopted by this date. -/
def rescalingDeadline : Date := ⟨2023, 8, 2⟩
/-- Art. 11(5)(b): the five early groups (dishwashers, washing machines, fridges, televisions,
    lamps, plus household combined washer-driers under Directive 96/60) by 2 November 2018. -/
def earlyRescalingDeadline : Date := ⟨2018, 11, 2⟩
/-- Art. 11(5)(a): heaters (Delegated Regulations 811/2013, 812/2013, 2015/1187), review by
    2 August 2025 and rescaled labels, where appropriate, by 2 August 2026. -/
def heaterReviewDeadline : Date := ⟨2025, 8, 2⟩
/-- Art. 11(5)(a): heater rescaled labels where appropriate. -/
def heaterRescalingDeadline : Date := ⟨2026, 8, 2⟩
/-- Art. 11(5)(a): in any event, heater rescaled labels no later than 2 August 2030. -/
def heaterRescalingLongStop : Date := ⟨2030, 8, 2⟩

/-- Art. 11(4) and (5)(b): display of the rescaled label starts 18 months (12 months for the
    early groups) after the entry into force of the delegated act. -/
def rescaledDisplayStart (delegatedActInForce : Date) (earlyGroup : Bool) : Date :=
  delegatedActInForce.addMonths (if earlyGroup then 12 else 18)

/-- Art. 11(13)(a): suppliers deliver both labels from four months before the display date. -/
def dualLabelStart (display : Date) : Date := subMonths display 4

/-- Art. 11(13)(c): dealers replace the labels on display within 14 working days after the
    display date. -/
def replacementDeadline (hol : List Date) (display : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol display.toDays 14

/-- Art. 11(13)(b)(i), (ii): stock that can only be sold with the old label (supplier ceased
    activity, or different testing and no units after the four-month period) may be sold with it
    until nine months after the display date. -/
def sellOffEnd (display : Date) : Date := display.addMonths 9

/-- Art. 11(13)(c): the dealer may display the rescaled label only from the display date. -/
def mayShowRescaled (display t : Date) : Bool := onOrAfter t display

/-- Art. 11(13): whether the dealer may still show the old label on day `t` (day number). -/
def mayShowOld (hol : List Date) (display : Date) (sellOffCase : Bool) (t : Nat) : Bool :=
  if sellOffCase then decide (t ≤ (sellOffEnd display).toDays)
  else decide (t ≤ replacementDeadline hol display)

/-- Before the display date only the old label may be shown. -/
theorem before_display_old_only (hol : List Date) (display t : Date) (s : Bool)
    (hd : display.Valid) (h : t.toDays < display.toDays) :
    mayShowRescaled display t = false ∧ mayShowOld hol display s t.toDays = true := by
  constructor
  · unfold mayShowRescaled onOrAfter; simp; omega
  · have h14 := EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol display.toDays 14
    have h9 := Date.toDays_le_addMonths hd 9
    unfold mayShowOld replacementDeadline sellOffEnd
    split
    · simp; omega
    · simp; omega

/-- Art. 3(2): a supplier delivers labels to a dealer within five working days of a request. -/
def labelDeliveryDeadline (hol : List Date) (request : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays 5

/-- Art. 4 and Art. 21: what a supplier must do in EPREL for a model, by the date the first unit
    of the model was placed on the market. -/
inductive EprelDuty where
  /-- Art. 4(1): register before placing on the market (from 1 January 2019). -/
  | beforePlacing
  /-- Art. 4(2): models placed from 1 August 2017 to 1 January 2019, register by 30 June 2019. -/
  | by30June2019
  /-- Art. 4(3): models placed exclusively before 1 August 2017, registration optional. -/
  | optional
  deriving DecidableEq, Repr

/-- Art. 4(1) to (3) EPREL duty by first placing date. -/
def eprelDuty (firstPlaced : Date) : EprelDuty :=
  if onOrAfter firstPlaced ⟨2019, 1, 1⟩ then .beforePlacing
  else if onOrAfter firstPlaced ⟨2017, 8, 1⟩ then .by30June2019
  else .optional

/-- Art. 4(6): information stays in the compliance part for 15 years after the final unit was
    placed on the market (the public part is never deleted). -/
def eprelComplianceRetentionEnd (finalUnitPlaced : Date) : Date := finalUnitPlaced.addMonths 180

/-- Art. 20(3): for models placed under Directive 2010/30 before 1 August 2017, technical
    documentation is available for five years after the final unit was manufactured. -/
def dir2010_30DocumentationEnd (finalUnitManufactured : Date) : Date :=
  finalUnitManufactured.addMonths 60

/-! ## Part 3: ESPR, Regulation (EU) 2024/1781 -/

/-- Art. 80: entry into force, twentieth day after publication on 28 June 2024. -/
def esprInForce : Date := ⟨2024, 7, 18⟩
/-- Art. 18(5): first working plan by 19 April 2025. -/
def firstWorkingPlanDeadline : Date := ⟨2025, 4, 19⟩
/-- Art. 4(7): the first delegated act may not enter into force before 19 July 2025. -/
def firstDelegatedActEarliest : Date := ⟨2025, 7, 19⟩
/-- Art. 13(1): the digital product passport registry is set up by 19 July 2026. -/
def registryDeadline : Date := ⟨2026, 7, 19⟩
/-- Art. 25(1): the destruction ban applies from 19 July 2026. -/
def banStart : Date := ⟨2026, 7, 19⟩
/-- Art. 24(1), 25(1): medium-sized enterprises from 19 July 2030. -/
def mediumStart : Date := ⟨2030, 7, 19⟩
/-- Art. 26: first consolidated information on destruction by 19 July 2027. -/
def firstConsolidatedInfo : Date := ⟨2027, 7, 19⟩

/-- Art. 80 and Art. 79(1): the ESPR enters into force on the very day the Directive's repeal
    takes effect. -/
theorem espr_in_force_on_repeal : esprInForce = repealDate := rfl

/-- Art. 26: the `k`-th consolidated publication (k = 0 is the first), every 36 months. -/
def consolidatedInfoDue (k : Nat) : Date := firstConsolidatedInfo.addMonths (36 * k)

/-- Art. 18(6): ecodesign requirements for cement not earlier than 31 December 2028 and not later
    than 1 January 2030 (if the construction products Regulation does not cover its footprint). -/
def cementWindowOk (adoption : Date) : Bool :=
  onOrAfter adoption ⟨2028, 12, 31⟩ && onOrBefore adoption ⟨2030, 1, 1⟩

/-- Art. 4(4): the date of application of a delegated act is not earlier than 18 months from
    its entry into force, except in duly justified cases (and partial repeal or amendment). -/
def applicationDateOk (inForce application : Date) (justified : Bool) : Bool :=
  justified || onOrAfter application (inForce.addMonths 18)

/-- Art. 1(2): kinds of physical goods excluded from the ESPR. -/
inductive Exclusion where
  | food | feed | medicinalProduct | veterinaryMedicinalProduct | livingOrganism
  | humanOrigin | reproductiveMaterial
  /-- Art. 1(2)(h): vehicles, only for aspects covered by sector-specific vehicle legislation. -/
  | vehicleAspectCoveredBySectorLaw
  deriving DecidableEq, Repr

/-- Art. 1(2): any physical good placed on the market or put into service, including components
    and intermediate products, unless excluded. -/
def inEsprScope (physicalGood placedOrInService : Bool) (excl : Option Exclusion) : Bool :=
  physicalGood && placedOrInService && excl.isNone

/-- Enterprise size, Recommendation 2003/361 as referred to in Art. 2 ESPR. -/
inductive Size where
  | micro | small | medium | large
  deriving DecidableEq, Repr

/-- Art. 2 of the Annex to Recommendation 2003/361: headcount and turnover or balance-sheet
    total, in thousands of euros. -/
def classify (staff turnoverK balanceK : Nat) : Size :=
  if staff < 10 && (turnoverK ≤ 2000 || balanceK ≤ 2000) then .micro
  else if staff < 50 && (turnoverK ≤ 10000 || balanceK ≤ 10000) then .small
  else if staff < 250 && (turnoverK ≤ 50000 || balanceK ≤ 43000) then .medium
  else .large

/-- Whether the ESPR obligations of Arts. 24(1) and 25(1) can reach an enterprise of this size
    at all (micro and small enterprises are outside both). -/
def Size.coveredByDestructionRules : Size → Bool
  | .micro | .small => false
  | .medium | .large => true

/-- Art. 2: what is done with an unsold product. "Destruction" is the intentional damaging or
    discarding as waste, except discarding solely to deliver it for preparing for reuse
    (including refurbishment or remanufacturing). -/
inductive Disposal where
  | preparingForReuse | recycling | energyRecovery | disposalOperation | intentionalDamage
  deriving DecidableEq, Repr

/-- Art. 2: whether a disposal is destruction. Recycling is destruction. -/
def Disposal.isDestruction : Disposal → Bool
  | .preparingForReuse => false
  | _ => true

/-- Annex VII: products whose destruction is prohibited, by four-digit CN heading: 4203, chapters
    61 and 62, 6504, 6505 (apparel and clothing accessories) and 6401 to 6405 (footwear). -/
def inAnnexVII (heading : Nat) : Bool :=
  heading == 4203 || heading / 100 == 61 || heading / 100 == 62 || heading == 6504 ||
    heading == 6505 || (6401 ≤ heading && heading ≤ 6405)

/-- The facts relevant to the derogations of Art. 2 of Delegated Regulation 2026/296. -/
structure DerogationFacts where
  /-- (a) dangerous product under the GPSR 2023/988. -/
  dangerous : Bool := false
  /-- (b) non-compliant for other reasons, destruction required or the proportionate action. -/
  nonCompliant : Bool := false
  /-- (c) IP infringement found and substantiated. -/
  ipInfringement : Bool := false
  /-- (d) licence period expired, further transfer infringes, destruction proportionate. -/
  licenceExpired : Bool := false
  /-- (e) protected or inappropriate marks cannot technically be removed for reuse. -/
  marksNotRemovable : Bool := false
  /-- (f) damage, deterioration or contamination making it unacceptable for consumer use. -/
  damaged : Bool := false
  /-- (f), (g) repair or refurbishment technically feasible. -/
  repairFeasible : Bool := true
  /-- Art. 1(2): cost of repair or refurbishment. -/
  repairCost : Nat := 0
  /-- Art. 1(2): total cost of destruction and of replacing the product (materials,
      manufacturing, packaging, transport, stocking, other expenses). -/
  replacementCost : Nat := 0
  /-- (g) unfit for purpose because of a design or manufacturing defect. -/
  defective : Bool := false
  /-- (h) number of suitable social economy entities in the Union offered the product. -/
  entitiesOffered : Nat := 0
  /-- (h) days the product was offered on an easily accessible page of the website. -/
  websiteOfferDays : Nat := 0
  /-- (h) the donation was accepted. -/
  donationAccepted : Bool := false
  /-- (i) received as a donation by a social economy entity, no recipient found. -/
  donatedNoRecipient : Bool := false
  /-- (j) made available after preparation for reuse by a waste operator, no recipient. -/
  reusedNoRecipient : Bool := false
  /-- Art. 3: documentation kept and presentable. -/
  documented : Bool := true
  deriving Repr

/-- Art. 1(2) DR 2026/296: repair is cost-effective if it does not outweigh the total cost of
    destruction and replacement. -/
def DerogationFacts.costEffective (f : DerogationFacts) : Bool :=
  decide (f.repairCost ≤ f.replacementCost)

/-- Art. 2(a) to (g) DR 2026/296. -/
def DerogationFacts.primary (f : DerogationFacts) : Bool :=
  f.dangerous || f.nonCompliant || f.ipInfringement || f.licenceExpired || f.marksNotRemovable ||
    (f.damaged && (!f.repairFeasible || !f.costEffective)) ||
    (f.defective && !f.repairFeasible)

/-- Art. 2(h) DR 2026/296: failed donation, only where none of (a) to (g) applies: offered to at
    least three suitable social economy entities, or on the website for at least eight weeks,
    and not accepted. -/
def DerogationFacts.failedDonation (f : DerogationFacts) : Bool :=
  !f.primary && (decide (3 ≤ f.entitiesOffered) || decide (56 ≤ f.websiteOfferDays)) &&
    !f.donationAccepted

/-- Art. 2 DR 2026/296 with Art. 3 (documentation must be presentable). -/
def DerogationFacts.applies (f : DerogationFacts) : Bool :=
  f.documented &&
    (f.primary || f.failedDonation || f.donatedNoRecipient || f.reusedNoRecipient)

/-- Art. 25(1): whether the ban applies to an operator of this size on day `t`. -/
def banApplies (s : Size) (t : Date) : Bool :=
  match s with
  | .large => onOrAfter t banStart
  | .medium => onOrAfter t mediumStart
  | .micro | .small => false

/-- A destruction under examination. -/
structure DestructionCase where
  size : Size
  date : Date
  /-- Four-digit CN heading of the product. -/
  heading : Nat
  /-- A consumer product (primarily intended for consumers, not a component). -/
  consumerProduct : Bool := true
  /-- Unsold (including returns under the right of withdrawal). -/
  unsold : Bool := true
  disposal : Disposal
  facts : DerogationFacts := {}
  /-- Art. 25(2): supplied to an operator outside the ban to circumvent it. -/
  suppliedToCircumvent : Bool := false
  deriving Repr

/-- Art. 25(1), (2) ESPR with DR 2026/296: whether the destruction is prohibited. -/
def prohibited (c : DestructionCase) : Bool :=
  c.disposal.isDestruction && c.consumerProduct && c.unsold && inAnnexVII c.heading &&
    !c.facts.applies &&
    (banApplies c.size c.date || (c.suppliedToCircumvent && onOrAfter c.date banStart))

/-- Before 19 July 2026 no destruction is prohibited. -/
theorem nothing_prohibited_before_ban (c : DestructionCase)
    (h : c.date.toDays < banStart.toDays) : prohibited c = false := by
  have hm : banStart.toDays ≤ mediumStart.toDays := by decide
  unfold prohibited banApplies onOrAfter
  cases c.size <;> simp <;> omega

/-- Micro and small enterprises are outside the ban, unless used to circumvent it. -/
theorem micro_small_exempt (c : DestructionCase) (hs : c.size = .micro ∨ c.size = .small)
    (hc : c.suppliedToCircumvent = false) : prohibited c = false := by
  unfold prohibited banApplies
  rcases hs with h | h <;> simp [h, hc]

/-- Medium-sized enterprises are outside the ban before 19 July 2030 (absent circumvention). -/
theorem medium_exempt_until_2030 (c : DestructionCase) (hs : c.size = .medium)
    (hc : c.suppliedToCircumvent = false) (h : c.date.toDays < mediumStart.toDays) :
    prohibited c = false := by
  unfold prohibited banApplies onOrAfter
  simp [hs, hc]; omega

/-- Delivering products for preparing for reuse is never prohibited (it is not destruction). -/
theorem reuse_never_prohibited (c : DestructionCase) (h : c.disposal = .preparingForReuse) :
    prohibited c = false := by
  simp [prohibited, h, Disposal.isDestruction]

/-- Products outside Annex VII (e.g. electronics) are not covered by the ban yet. -/
theorem outside_annexVII (c : DestructionCase) (h : inAnnexVII c.heading = false) :
    prohibited c = false := by
  simp [prohibited, h]

/-- A documented derogation always lifts the ban. -/
theorem derogation_lifts_ban (c : DestructionCase) (h : c.facts.applies = true) :
    prohibited c = false := by
  simp [prohibited, h]

/-- `onOrAfter` is monotone in the date tested. -/
theorem onOrAfter_mono {t t' x : Date} (ht : t.toDays ≤ t'.toDays) (h : onOrAfter t x = true) :
    onOrAfter t' x = true := by
  unfold onOrAfter at *; simp at *; omega

/-- Once the ban applies to an operator, it keeps applying. -/
theorem banApplies_mono (s : Size) {t t' : Date} (ht : t.toDays ≤ t'.toDays)
    (h : banApplies s t = true) : banApplies s t' = true := by
  cases s <;> simp [banApplies] at * <;> exact onOrAfter_mono ht h

/-- Once a destruction is prohibited, the same destruction later is prohibited too. -/
theorem prohibited_mono (c : DestructionCase) (t : Date) (ht : c.date.toDays ≤ t.toDays)
    (h : prohibited c = true) : prohibited { c with date := t } = true := by
  unfold prohibited at *
  simp only [Bool.and_eq_true, Bool.or_eq_true] at *
  obtain ⟨h1, h2⟩ := h
  refine ⟨h1, ?_⟩
  rcases h2 with h2 | ⟨h3, h4⟩
  · exact Or.inl (banApplies_mono _ ht h2)
  · exact Or.inr ⟨h3, onOrAfter_mono ht h4⟩

/-- The failed-donation route (h) is subsidiary: it never applies when a route (a) to (g) does. -/
theorem failedDonation_subsidiary (f : DerogationFacts) (h : f.primary = true) :
    f.failedDonation = false := by
  simp [DerogationFacts.failedDonation, h]

/-- Art. 24(1): whether the disclosure obligation covers a financial year starting on `fyStart`
    (see the module docstring for the readings). -/
def disclosureApplies (s : Size) (fyStart : Date) : Bool :=
  match s with
  | .large => onOrAfter fyStart esprInForce
  | .medium => onOrAfter fyStart mediumStart
  | .micro | .small => false

/-- Implementing Regulation 2026/2, Art. 1: disclosure within 12 months after the end of the
    financial year (format applicable from the first full financial year after 2 March 2027). -/
def disclosureDeadline (fyEnd : Date) : Date := fyEnd.addMonths 12

/-- Implementing Regulation 2026/2, Art. 1 and 7: the prescribed format applies to financial
    years starting on or after 2 March 2027. -/
def formatApplies (fyStart : Date) : Bool := onOrAfter fyStart ⟨2027, 3, 2⟩

/-- Implementing Regulation 2026/2, Art. 4: supporting documentation kept five years after the
    disclosure. -/
def disclosureRecordsEnd (disclosure : Date) : Date := disclosure.addMonths 60

/-- Art. 24(2): documentation on delivery and reception provided within 30 days of a request
    (also Art. 3 DR 2026/296 for derogations). -/
def documentsDue (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.days 30)

/-- DR 2026/296, Art. 3: derogation documentation kept five years after the destruction. -/
def derogationRecordsEnd (destroyed : Date) : Date := destroyed.addMonths 60

/-- Micro and small enterprises never have to disclose under Art. 24(1). -/
theorem micro_small_no_disclosure (s : Size) (hs : s = .micro ∨ s = .small) (d : Date) :
    disclosureApplies s d = false := by
  rcases hs with h | h <;> simp [h, disclosureApplies]

/-- Arts. 9 and 10(1): the essential requirements of a digital product passport. -/
structure Passport where
  /-- (a) connected through a data carrier to a persistent unique product identifier. -/
  uniqueIdentifier : Bool
  /-- (b) data carrier physically present on the product, packaging or documentation. -/
  carrierPresent : Bool
  /-- (c) carrier and identifier comply with the Annex III standards (or equivalent). -/
  standardsCompliant : Bool
  /-- (d) open standards, interoperable, machine-readable. -/
  openInteroperable : Bool
  /-- (e) customers' personal data stored only with their explicit consent. -/
  personalDataOnlyWithConsent : Bool
  /-- (f) data refer to the model, batch or item level fixed by the delegated act. -/
  rightLevel : Bool
  /-- Art. 10(4): back-up copy with a passport service provider. -/
  backUp : Bool
  /-- Art. 13(4): identifiers uploaded in the registry. -/
  registered : Bool
  deriving DecidableEq, Repr

/-- Arts. 9(1), 10, 13(4): the passport conditions for placing on the market. -/
def Passport.compliant (p : Passport) : Bool :=
  p.uniqueIdentifier && p.carrierPresent && p.standardsCompliant && p.openInteroperable &&
    p.personalDataOnlyWithConsent && p.rightLevel && p.backUp && p.registered

/-- Art. 9(1): a product may be placed on the market if the delegated act requires no passport,
    or a compliant passport is available. -/
def mayPlaceOnMarket (passportRequired : Bool) (p : Option Passport) : Bool :=
  !passportRequired || (match p with | some q => q.compliant | none => false)

/-- Art. 10(3)(b): a digital copy of the data carrier or a web link is provided to dealers and
    marketplaces within five working days of a request. -/
def passportCopyDeadline (hol : List Date) (request : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays 5

/-- Art. 21(3)(a), (b): a self-regulation measure needs at least two economic operators
    representing at least 80 % of the units placed on the market; points (c) to (e) are
    qualitative and passed as one flag. -/
def selfRegulationAdmissible (signatories signatoryUnits marketUnits : Nat)
    (qualitative : Bool) : Bool :=
  decide (2 ≤ signatories) && decide (80 * marketUnits ≤ 100 * signatoryUnits) && qualitative

/-- Art. 21(2)(e): a signatory without sufficient corrective action within three months of
    non-compliance is removed. -/
def signatoryRemovalDate (nonCompliance : Date) : Date := nonCompliance.addMonths 3

/-- Art. 65(3): award criteria, where appropriate, weigh between 15 % and 30 %. -/
def awardWeightingOk (weightPercent : Nat) : Bool := 15 ≤ weightPercent && weightPercent ≤ 30

/-- Art. 65(3): targets require at least 50 % of procurement of the most sustainable products. -/
def targetOk (sharePercent : Nat) : Bool := 50 ≤ sharePercent

/-- Art. 65(3): minimum requirements are based on the two highest performance classes. -/
def gppEligibleClass (c : EClass) : Bool := c.rank ≤ 1

/-- Art. 27(3): technical documentation and declaration kept 10 years after placing on the market
    (unless the delegated act sets another period). -/
def documentationEnd (placed : Date) (otherMonths : Option Nat := none) : Date :=
  placed.addMonths (otherMonths.getD 120)

/-! ## Part 4: Tyre labelling, Regulation (EU) 2020/740 -/

/-- Art. 3: tyre classes (C1 passenger car, C2 light commercial, C3 heavy-duty). -/
inductive TyreClass where
  | C1 | C2 | C3
  deriving DecidableEq, Repr

/-- Order of tyre classes (C3 highest). -/
def TyreClass.rank : TyreClass → Nat
  | .C1 => 0 | .C2 => 1 | .C3 => 2

/-- Annex I, Part A: a tyre type belonging to several tyre classes is graded on the scale of the
    highest one (e.g. C2, not C1). -/
def gradingClass : List TyreClass → TyreClass
  | [] => .C1
  | c :: cs => let d := gradingClass cs; if d.rank < c.rank then c else d

/-- Classes A (best) to E for fuel efficiency and wet grip. -/
inductive Grade where
  | A | B | C | D | E
  deriving DecidableEq, Repr

/-- Rank of a grade, 0 for A to 4 for E. -/
def Grade.rank : Grade → Nat
  | .A => 0 | .B => 1 | .C => 2 | .D => 3 | .E => 4

/-- A five-band grading where the best band is at or below `t₁` and so on (lower is better). -/
def gradeBelow (t₁ t₂ t₃ t₄ v : Nat) : Grade :=
  if v ≤ t₁ then .A else if v ≤ t₂ then .B else if v ≤ t₃ then .C else if v ≤ t₄ then .D else .E

/-- A five-band grading where the best band is at or above `t₁` and so on (higher is better). -/
def gradeAbove (t₁ t₂ t₃ t₄ v : Nat) : Grade :=
  if t₁ ≤ v then .A else if t₂ ≤ v then .B else if t₃ ≤ v then .C else if t₄ ≤ v then .D else .E

/-- Annex I, Part A: fuel efficiency class from the rolling resistance coefficient, in tenths
    of N/kN (C1: A ≤ 6,5, B ≤ 7,7, C ≤ 9,0, D ≤ 10,5; C2: 5,5, 6,7, 8,0, 9,0; C3: 4,0, 5,0, 6,0,
    7,0). -/
def fuelClass (tc : TyreClass) (rrcTenths : Nat) : Grade :=
  match tc with
  | .C1 => gradeBelow 65 77 90 105 rrcTenths
  | .C2 => gradeBelow 55 67 80 90 rrcTenths
  | .C3 => gradeBelow 40 50 60 70 rrcTenths

/-- Annex I, Part B, point 2: G = G(T) - 0,03, in hundredths. -/
def wetGripIndex (gtHundredths : Nat) : Nat := gtHundredths - 3

/-- Annex I, Part B: wet grip class from G, in hundredths (C1: A ≥ 1,55, B ≥ 1,40, C ≥ 1,25,
    D ≥ 1,10; C2: 1,40, 1,25, 1,10, 0,95; C3: 1,25, 1,10, 0,95, 0,80). -/
def wetGripClass (tc : TyreClass) (gHundredths : Nat) : Grade :=
  match tc with
  | .C1 => gradeAbove 155 140 125 110 gHundredths
  | .C2 => gradeAbove 140 125 110 95 gHundredths
  | .C3 => gradeAbove 125 110 95 80 gHundredths

/-- External rolling noise classes. -/
inductive NoiseClass where
  | A | B | C
  deriving DecidableEq, Repr

/-- Annex I, Part C: noise class from the measured value N and the limit value LV of
    Regulation 661/2009 (repealed by Regulation 2019/2144, which refers to UNECE Regulation
    No 117 for those limits), both in dB(A): A if N ≤ LV - 3, B if
    LV - 3 < N ≤ LV, C if N > LV. -/
def noiseClass (n lv : Nat) : NoiseClass :=
  if n + 3 ≤ lv then .A else if n ≤ lv then .B else .C

/-- Annex II: the information on a tyre label. -/
structure TyreLabel where
  fuel : Grade
  wetGrip : Grade
  noiseDb : Nat
  noise : NoiseClass
  /-- Annex I, Part D: severe snow conditions pictogram (UNECE Regulation No 117 snow index). -/
  snow : Bool
  /-- Annex I, Part E: ice grip pictogram. -/
  ice : Bool
  deriving DecidableEq, Repr

/-- Measured data of a tyre type. -/
structure TyreData where
  classes : List TyreClass
  rrcTenths : Nat
  gtHundredths : Nat
  noiseDb : Nat
  noiseLimit : Nat
  snowIndexMet : Bool
  iceIndexMet : Bool
  deriving DecidableEq, Repr

/-- Annex I: the label of a tyre type. -/
def label (t : TyreData) : TyreLabel :=
  let tc := gradingClass t.classes
  { fuel := fuelClass tc t.rrcTenths
    wetGrip := wetGripClass tc (wetGripIndex t.gtHundredths)
    noiseDb := t.noiseDb
    noise := noiseClass t.noiseDb t.noiseLimit
    snow := t.snowIndexMet
    ice := t.iceIndexMet }

/-- Art. 2(2): features excluding a tyre from the Regulation. -/
structure TyreScope where
  offRoadProfessional : Bool := false
  onlyVehiclesBefore1990 : Bool := false
  tTypeTemporarySpare : Bool := false
  speedRatingKmh : Nat
  rimDiameterMm : Nat
  studded : Bool := false
  racingOnly : Bool := false
  secondHand : Bool := false
  importedFromThirdCountry : Bool := false
  deriving Repr

/-- Art. 2: C1, C2 and C3 tyres placed on the market, minus the exclusions of Art. 2(2). -/
def TyreScope.inScope (s : TyreScope) : Bool :=
  !s.offRoadProfessional && !s.onlyVehiclesBefore1990 && !s.tTypeTemporarySpare &&
    decide (80 ≤ s.speedRatingKmh) && decide (254 < s.rimDiameterMm) &&
    decide (s.rimDiameterMm < 635) && !s.studded && !s.racingOnly &&
    (!s.secondHand || s.importedFromThirdCountry)

/-- Art. 5: EPREL duty of a tyre supplier by production date. -/
def tyreEprelDuty (produced : Date) : EprelDuty :=
  if onOrAfter produced ⟨2021, 5, 1⟩ then .beforePlacing
  else if onOrAfter produced ⟨2020, 6, 25⟩ then .by30June2019
  else .optional

/-- Art. 5(2): the registration deadline for tyres produced between 25 June 2020 and
    30 April 2021 (the `by30June2019` duty of `tyreEprelDuty` means this date for tyres). -/
def tyreLegacyDeadline : Date := ⟨2021, 11, 30⟩

/-- Art. 5(7): tyre information stays in the compliance part five years after the final unit. -/
def tyreRetentionEnd (finalUnitPlaced : Date) : Date := finalUnitPlaced.addMonths 60

/-- Art. 5(4): technical documentation within 10 working days of a request (until registered). -/
def tyreDocumentationDeadline (hol : List Date) (request : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays 10

/-- Annex II, point 2.2(a): minimum label size, 75 mm by 110 mm. -/
def labelSizeOk (widthMm heightMm : Nat) : Bool := 75 ≤ widthMm && 110 ≤ heightMm

/-- A lower-is-better grading is monotone: a lower value never gets a worse class (whatever the
    thresholds, since the first matching band is taken). -/
theorem gradeBelow_mono (t₁ t₂ t₃ t₄ : Nat)
    {v w : Nat} (h : v ≤ w) : (gradeBelow t₁ t₂ t₃ t₄ v).rank ≤ (gradeBelow t₁ t₂ t₃ t₄ w).rank := by
  unfold gradeBelow
  repeat' split
  all_goals (simp only [Grade.rank]; omega)

/-- A higher-is-better grading is monotone. -/
theorem gradeAbove_mono (t₁ t₂ t₃ t₄ : Nat)
    {v w : Nat} (h : v ≤ w) : (gradeAbove t₁ t₂ t₃ t₄ w).rank ≤ (gradeAbove t₁ t₂ t₃ t₄ v).rank := by
  unfold gradeAbove
  repeat' split
  all_goals (simp only [Grade.rank]; omega)

/-- Lower rolling resistance never gives a worse fuel efficiency class. -/
theorem fuelClass_mono (tc : TyreClass) {v w : Nat} (h : v ≤ w) :
    (fuelClass tc v).rank ≤ (fuelClass tc w).rank := by
  cases tc <;> exact gradeBelow_mono _ _ _ _ h

/-- A higher wet grip index never gives a worse wet grip class. -/
theorem wetGripClass_mono (tc : TyreClass) {v w : Nat} (h : v ≤ w) :
    (wetGripClass tc w).rank ≤ (wetGripClass tc v).rank := by
  cases tc <;> exact gradeAbove_mono _ _ _ _ h

/-- The C2 scale is stricter than the C1 scale: the same rolling resistance never gets a better
    class on the C2 scale. -/
theorem fuel_C2_stricter (v : Nat) : (fuelClass .C1 v).rank ≤ (fuelClass .C2 v).rank := by
  simp only [fuelClass, gradeBelow]
  repeat' split
  all_goals (simp only [Grade.rank]; omega)

/-- The C3 scale is stricter than the C2 scale. -/
theorem fuel_C3_stricter (v : Nat) : (fuelClass .C2 v).rank ≤ (fuelClass .C3 v).rank := by
  simp only [fuelClass, gradeBelow]
  repeat' split
  all_goals (simp only [Grade.rank]; omega)

/-- Noise class A means at least 3 dB below the limit; class C means above the limit. -/
theorem noise_A_iff (n lv : Nat) : noiseClass n lv = .A ↔ n + 3 ≤ lv := by
  unfold noiseClass; split
  · simp_all
  · split <;> simp_all

/-- Noise class C exactly when the measured value exceeds the limit value. -/
theorem noise_C_iff (n lv : Nat) : noiseClass n lv = .C ↔ lv < n := by
  unfold noiseClass; split
  · simp; omega
  · split
    · simp; omega
    · simp; omega

/-- The grading class is one of the tyre's classes (when it has any). -/
theorem gradingClass_mem (c : TyreClass) (cs : List TyreClass) :
    gradingClass (c :: cs) ∈ c :: cs := by
  induction cs generalizing c with
  | nil => cases c <;> decide
  | cons d ds ih =>
    have := ih d
    show (if (gradingClass (d :: ds)).rank < c.rank then c else gradingClass (d :: ds)) ∈ _
    split
    · simp
    · exact List.mem_cons_of_mem _ this

/-- The grading class is at least as high as every class of the tyre. -/
theorem gradingClass_max (cs : List TyreClass) (c : TyreClass) (h : c ∈ cs) :
    c.rank ≤ (gradingClass cs).rank := by
  induction cs with
  | nil => simp at h
  | cons d ds ih =>
    simp only [gradingClass]
    rcases List.mem_cons.1 h with rfl | h'
    · split <;> omega
    · have := ih h'; split <;> omega

end EuLaw.Energy.Products
