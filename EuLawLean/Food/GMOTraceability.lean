import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Environment.GMO
import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Food.GMFoodFeed

/-!
# Traceability and labelling of GMOs, Regulation (EC) No 1830/2003

Regulation (EC) No 1830/2003 of the European Parliament and of the Council of 22 September 2003
concerning the traceability and labelling of genetically modified organisms and the
traceability of food and feed products produced from genetically modified organisms and
amending Directive 2001/18/EC (OJ L 268, 18.10.2003, p. 24), ELI
<http://data.europa.eu/eli/reg/2003/1830/oj>.

Version used: consolidated version 02003R1830-20190726 (26 July 2019), retrieved from CELLAR.
CELLAR records two amending acts, Regulation (EC) No 1137/2008 (regulatory procedure with
scrutiny) and Regulation (EU) 2019/1243 (delegated acts: Art. 8 and the new Art. 9a, deletion
in Art. 10); both predate the version used, so the text read is the text in force. Pending
proposals were not checked against their text; none is modelled.

Checked figures and rules:
* Art. 1: the objectives (accurate labelling, monitoring of effects, risk management including
  withdrawal); the chain theorems below show the "one step" records reach the whole chain.
* Art. 2(1)(a) to (c): products consisting of or containing GMOs, and food and feed produced
  from GMOs, placed on the market in accordance with Community legislation, at all stages.
  Art. 2(2): medicinal products authorised under Regulation 2309/93 are excluded.
* Art. 3(1): GMO as in Art. 2(2) of Directive 2001/18/EC, excluding Annex I B techniques
  (`EuLaw.Environment.GMO.Organism.inScope`). Art. 3(2): "produced from GMOs" means derived
  from GMOs but not containing or consisting of them. Art. 3(5), (6): operators exclude the
  final consumer (`GeneralFoodLaw.Party`). Art. 3(11): first stage of placing on the market.
  Art. 3(12): pre-packaged product.
* Art. 4(1): at the first stage, written information that the product contains or consists of
  GMOs and the unique identifiers. Art. 4(2): at all subsequent stages the information received
  is passed on in writing. Art. 4(3): for mixtures used only and directly as food, feed or for
  processing, a declaration of use with the list of identifiers of all GMOs used to constitute
  the mixture may replace point (b). Art. 4(4): systems to hold the information and identify the
  supplying and receiving operators for five years from each transaction.
* Art. 4(6)(a), (b): the words "This product contains genetically modified organisms" or "This
  product contains genetically modified [name of organism(s)]", on a label for pre-packaged
  products, on or in connection with the display for non-pre-packaged products offered to the
  final consumer.
* Art. 4(7), (8): Arts. 4(1) to 4(6) do not apply to adventitious or technically unavoidable
  traces not above the thresholds of Art. 21(2) or (3) of Directive 2001/18/EC (Art. 21(3),
  inserted by Art. 7(2) of this Regulation: 0.9 % or lower thresholds, for products intended for
  direct processing) or of Arts. 12, 24 or 47 of Regulation 1829/2003 (0.9 % under Arts. 12(2)
  and 24(2), `GMFoodFeed.labellingThresholdBp`; the Art. 47 transitional 0.5 % expired on
  18 April 2007). The 0.9 % figure is not written in Art. 4 itself: it comes by reference.
* Art. 5(1)(a) to (c): for products produced from GMOs, written indication of each food
  ingredient, each feed material or additive produced from GMOs, or, without a list of
  ingredients, that the product is produced from GMOs. Art. 5(2): five-year systems. Art. 5(4):
  the 1829/2003 thresholds.
* Art. 6(1), (2): lot numbering exemption from holding the information, not for the first
  stage, primary manufacture or re-packaging.
* Art. 7(1), (2): Art. 4(6) of Directive 2001/18/EC deleted; Art. 21(3) added (0.9 %).
* Art. 9(1): inspections, sample checks, qualitative and quantitative testing, holding of a
  product. Art. 9(2): technical guidance under the procedure of Art. 10(3). Art. 9(3): central
  register of sequencing information and reference material.
* Art. 9a(2): delegation for five years from 26 July 2019, report nine months before the end,
  tacit extension unless opposed three months before the end of each period. Art. 9a(3):
  revocation takes effect the day after publication or later. Art. 9a(6): two months to object,
  extended by two months.
* Art. 10(3): Arts. 3 and 7 of Decision 1999/468/EC (advisory procedure).
* Art. 11: penalties notified by 18 April 2004. Art. 12: review report by 18 October 2005.
* Art. 13(1): in force on the 20th day after publication, 7 November 2003.

Case law (operative part read on CELLAR in this run):
* C-442/09 Bablok (6 September 2011), point 3: a labelling tolerance threshold such as that of
  Art. 12(2) of Regulation 1829/2003 cannot be applied by analogy to the authorisation
  obligation. Here: `exempt_but_not_authorised`.

Assumptions:
* Art. 2(1): "placed on the market in accordance with Community legislation" is an input
  (`lawfullyPlaced`); the authorisation requirement itself is in Regulation 1829/2003.
* Arts. 4(7), 4(8), 5(4): "adventitious or technically unavoidable" is one Boolean finding;
  for food and feed it is established as Arts. 12(3) and 24(3) of Regulation 1829/2003 require
  (evidence of appropriate steps). The proportion is an input, computed as the threshold-setting
  act provides (per ingredient for food under Art. 12(2) of Regulation 1829/2003).
* Art. 4(7): for products intended neither for direct use as food or feed nor for processing
  (for example seeds for cultivation), the thresholds of Art. 21(2) of Directive 2001/18/EC are
  a parameter, by default none (whether any was adopted was not checked).
* For products for direct processing both Art. 4(7) (Directive 2001/18/EC, Art. 21(3)) and
  Art. 4(8) (Regulation 1829/2003) may apply; the higher of the two thresholds is used.
* Arts. 4(4), 5(2): "five years from each transaction" is counted with Art. 3(2)(c) of
  Regulation 1182/71 (same date five years later), without the working-day shift of Art. 3(4),
  since it is a retention period, not a time limit for an act.
* Art. 9a(2): the five-year period is read as ending on 26 July 2024 (same calendar date), and
  the report and opposition limits are counted back from that date.
-/

namespace EuLaw.Food.GMOTraceability

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Art. 13 and final dates -/

/-- Art. 13(1): date of publication (OJ L 268, 18.10.2003). -/
def published : Date := ⟨2003, 10, 18⟩

/-- Art. 13(1): entry into force on the 20th day following publication. -/
def entryIntoForce : Date := ⟨2003, 11, 7⟩

/-- Art. 13(1): the 20th day after 18 October 2003 is 7 November 2003. -/
theorem entryIntoForce_eq : published.addDays 20 = entryIntoForce := by decide

/-- Art. 13(1): published in the same Official Journal issue as Regulation 1829/2003, so both
    entered into force on the same day. -/
theorem same_day_as_1829 :
    published = GMFoodFeed.published ∧ entryIntoForce = GMFoodFeed.entryIntoForce := ⟨rfl, rfl⟩

/-- Art. 11: Member States notify their penalty rules by 18 April 2004. -/
def penaltiesNotificationDeadline : Date := ⟨2004, 4, 18⟩

/-- Art. 11: the penalties are effective, proportionate and dissuasive (findings). -/
structure Penalties where
  /-- Art. 11: effective. -/
  effective : Bool
  /-- Art. 11: proportionate. -/
  proportionate : Bool
  /-- Art. 11: dissuasive. -/
  dissuasive : Bool
  /-- Art. 11: date of notification to the Commission. -/
  notified : Date
  deriving DecidableEq, Repr

/-- Art. 11: the national penalty rules meet the Regulation. -/
def Penalties.compliant (p : Penalties) : Bool :=
  p.effective && p.proportionate && p.dissuasive && decide (p.notified ≤ penaltiesNotificationDeadline)

/-- Art. 11: the notification deadline is the date of application of Regulation 1829/2003. -/
theorem penalties_deadline_eq : penaltiesNotificationDeadline = GMFoodFeed.applicationDate := rfl

/-- Art. 12: the Commission review report (in particular on Art. 4(3)) is due by
    18 October 2005. -/
def reviewReportDeadline : Date := ⟨2005, 10, 18⟩

/-- Art. 12: the review report is due two years after publication. -/
theorem review_two_years : published.addMonths 24 = reviewReportDeadline := by decide

/-! ## Art. 2: scope -/

/-- Art. 2(1): how a product relates to GMOs. -/
inductive Kind where
  /-- Art. 2(1)(a): consisting of, or containing, GMOs. -/
  | containsGMO
  /-- Art. 2(1)(b): food produced from GMOs. -/
  | foodFromGMO
  /-- Art. 2(1)(c): feed produced from GMOs. -/
  | feedFromGMO
  /-- Produced from GMOs, but neither food nor feed (for example textiles): outside Art. 2(1). -/
  | otherFromGMO
  deriving DecidableEq, Repr

/-- Arts. 4(7) and 4(8): the intended use, which selects the threshold. -/
inductive IntendedUse where
  /-- Art. 4(8): direct use as food. -/
  | directFood
  /-- Art. 4(8): direct use as feed. -/
  | directFeed
  /-- Arts. 4(7) (Directive 2001/18/EC, Art. 21(3)) and 4(8): direct processing. -/
  | directProcessing
  /-- Art. 4(7): other uses (for example cultivation), Art. 21(2) of Directive 2001/18/EC. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 2, 4 and 5: a product at one stage of the placing on the market. -/
structure Product where
  /-- Art. 2(1): relation to GMOs. -/
  kind : Kind
  /-- Art. 2(1): placed on the market in accordance with Community legislation. -/
  lawfullyPlaced : Bool := true
  /-- Art. 2(2): medicinal product authorised under Regulation (EEC) No 2309/93. -/
  authorisedMedicinal : Bool := false
  /-- Arts. 4(7), 4(8): intended use. -/
  use : IntendedUse := .other
  /-- Arts. 4(7), 4(8), 5(4): proportion of GM material, in hundredths of a per cent. -/
  traceBp : Nat
  /-- Arts. 4(7), 4(8), 5(4): the presence is adventitious or technically unavoidable. -/
  adventitious : Bool := false
  /-- Arts. 3(12), 4(6)(a): pre-packaged product. -/
  prePackaged : Bool := false
  /-- Art. 4(6)(b): offered to the final consumer. -/
  offeredToFinalConsumer : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2: the Regulation applies to the product. -/
def Product.inScope (p : Product) : Bool :=
  p.kind != .otherFromGMO && p.lawfullyPlaced && !p.authorisedMedicinal

/-- Art. 2(2): authorised medicinal products are outside the Regulation. -/
theorem medicinal_out (p : Product) (h : p.authorisedMedicinal = true) : p.inScope = false := by
  simp [Product.inScope, h]

/-! ## Art. 3: definitions -/

/-- Art. 3(1): a GMO within the meaning of Directive 2001/18/EC, Annex I B techniques
    excluded. -/
def isGMO (o : EuLaw.Environment.GMO.Organism) : Bool := o.inScope

/-- Art. 3(2): "produced from GMOs": derived, in whole or in part, from GMOs, but not
    containing or consisting of GMOs. -/
def producedFromGMOs (derivedFromGMO containsOrConsistsOfGMO : Bool) : Bool :=
  derivedFromGMO && !containsOrConsistsOfGMO

/-- Art. 3(2): a product containing GMOs is never "produced from GMOs": the two classes of
    Art. 2(1)(a) and (b), (c) are exclusive. -/
theorem containing_not_producedFrom (d : Bool) : producedFromGMOs d true = false := by
  simp [producedFromGMOs]

/-- Art. 3(5), (6): operators are businesses, never the final consumer. -/
def isOperator : GeneralFoodLaw.Party → Bool
  | .business _ => true
  | .finalConsumer => false

/-- Art. 3(11): the first stage is the initial transaction in which the product is made
    available to a third party (no earlier transaction). -/
def isFirstStage (earlierTransactions : Nat) : Bool := earlierTransactions == 0

/-- Art. 3(12): a single item offered for sale, packaged before being offered, whose contents
    cannot be altered without opening or changing the packaging. -/
def isPrePackaged (singleItem packagedBeforeOffer alterableWithoutOpening : Bool) : Bool :=
  singleItem && packagedBeforeOffer && !alterableWithoutOpening

/-! ## Arts. 4(7), 4(8), 5(4) and 7: thresholds -/

/-- Arts. 4(7), 4(8) and 5(4): the thresholds established by the acts referred to. -/
structure Thresholds where
  /-- Art. 4(8) and 5(4): Arts. 12(2) and 24(2) of Regulation 1829/2003, 0.9 % or lower. -/
  foodFeedBp : Nat := GMFoodFeed.labellingThresholdBp
  /-- Art. 4(7): Art. 21(3) of Directive 2001/18/EC (inserted by Art. 7(2)), direct
      processing, 0.9 % or lower thresholds under its Art. 30(2). -/
  directProcessingBp : Nat := EuLaw.Environment.GMO.traceThresholdBp
  /-- Art. 4(7): thresholds under Art. 21(2) of Directive 2001/18/EC for other products. -/
  otherBp : Option Nat := none
  deriving DecidableEq, Repr

/-- Arts. 4(8) and 7(2): the thresholds for food, feed and processing do not exceed 0.9 %. -/
def Thresholds.wellFormed (t : Thresholds) : Bool :=
  decide (t.foodFeedBp ≤ 90) && decide (t.directProcessingBp ≤ 90)

/-- Art. 7(2): the threshold inserted as Art. 21(3) of Directive 2001/18/EC is 0.9 %, the same
    as Arts. 12(2) and 24(2) of Regulation 1829/2003. -/
theorem art7_threshold :
    EuLaw.Environment.GMO.traceThresholdBp = 90 ∧ GMFoodFeed.labellingThresholdBp = 90 :=
  ⟨rfl, rfl⟩

/-- Arts. 4(7), 4(8) and 7(2): the default thresholds are well formed. -/
theorem default_wellFormed : ({} : Thresholds).wellFormed = true := by decide

/-- Arts. 4(7), 4(8) and 5(4): the threshold applicable to a product, if any. -/
def exemptionThreshold (t : Thresholds) (p : Product) : Option Nat :=
  match p.kind, p.use with
  | .containsGMO, .directFood => some t.foodFeedBp
  | .containsGMO, .directFeed => some t.foodFeedBp
  | .containsGMO, .directProcessing => some (max t.foodFeedBp t.directProcessingBp)
  | .containsGMO, .other => t.otherBp
  | .foodFromGMO, _ => some t.foodFeedBp
  | .feedFromGMO, _ => some t.foodFeedBp
  | .otherFromGMO, _ => none

/-- Arts. 4(7), 4(8) and 5(4): the traces are exempt: adventitious or technically unavoidable
    and not above the applicable threshold. -/
def tracesExempt (t : Thresholds) (p : Product) : Bool :=
  match exemptionThreshold t p with
  | some thr => p.adventitious && decide (p.traceBp ≤ thr)
  | none => false

/-- Arts. 4(8) and 5(4): for food, feed and processing the threshold is at most 0.9 % when the
    thresholds are well formed. -/
theorem threshold_le_090 (t : Thresholds) (ht : t.wellFormed = true) (p : Product)
    (hu : p.use ≠ .other) {thr : Nat} (h : exemptionThreshold t p = some thr) : thr ≤ 90 := by
  simp only [Thresholds.wellFormed, Bool.and_eq_true, decide_eq_true_eq] at ht
  have hm : max t.foodFeedBp t.directProcessingBp ≤ 90 := Nat.max_le.mpr ht
  obtain ⟨k, _, _, u, _⟩ := p
  cases k <;> cases u <;> simp only [exemptionThreshold, Option.some.injEq] at h <;>
    first | exact absurd rfl hu | simp at h | (subst h; omega)

/-- Arts. 4(7), 4(8), 5(4): an exempt presence is adventitious and not above the threshold. -/
theorem exempt_spec (t : Thresholds) (p : Product) (h : tracesExempt t p = true) :
    p.adventitious = true ∧ ∃ thr, exemptionThreshold t p = some thr ∧ p.traceBp ≤ thr := by
  unfold tracesExempt at h
  split at h
  · rename_i thr hthr
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact ⟨h.1, thr, hthr, h.2⟩
  · simp at h

/-- Arts. 4(7), 4(8): intentional GM content is never exempt, whatever the proportion. -/
theorem intentional_not_exempt (t : Thresholds) (p : Product) (h : p.adventitious = false) :
    tracesExempt t p = false := by
  unfold tracesExempt
  split <;> simp [h]

/-- Arts. 4(7), 4(8): a presence above the applicable threshold is never exempt. -/
theorem above_not_exempt (t : Thresholds) (p : Product) {thr : Nat}
    (hthr : exemptionThreshold t p = some thr) (h : thr < p.traceBp) : tracesExempt t p = false := by
  unfold tracesExempt
  rw [hthr]
  have : ¬ p.traceBp ≤ thr := by omega
  simp [this]

/-- Arts. 4(7), 4(8): the exemption is monotone: a smaller adventitious presence of an exempt
    product is exempt too. -/
theorem exempt_mono (t : Thresholds) (p : Product) (k : Nat) (hk : k ≤ p.traceBp)
    (h : tracesExempt t p = true) : tracesExempt t { p with traceBp := k } = true := by
  obtain ⟨ha, thr, hthr, hle⟩ := exempt_spec t p h
  have hthr' : exemptionThreshold t { p with traceBp := k } = some thr := by
    rw [← hthr]; rfl
  unfold tracesExempt
  rw [hthr']
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨ha, by omega⟩

/-- Art. 4(7) with Art. 21(3) of Directive 2001/18/EC (inserted by Art. 7(2)): every presence
    exempt under the Directive is also exempt from this Regulation. -/
theorem directive_exempt_implies (p : Product) (thr : Nat)
    (hk : p.kind = .containsGMO) (hu : p.use = .directProcessing)
    (h : EuLaw.Environment.GMO.labellingExempt true p.adventitious p.traceBp thr = true) :
    tracesExempt { directProcessingBp := thr } p = true := by
  simp only [EuLaw.Environment.GMO.labellingExempt, Bool.true_and, Bool.and_eq_true,
    decide_eq_true_eq] at h
  obtain ⟨⟨ha, _⟩, hle⟩ := h
  have hthr : exemptionThreshold { directProcessingBp := thr } p =
      some (max GMFoodFeed.labellingThresholdBp thr) := by
    obtain ⟨k, _, _, u, _⟩ := p
    simp only at hk hu
    subst hk; subst hu; rfl
  unfold tracesExempt
  rw [hthr]
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨ha, by omega⟩

/-- Art. 4(8) with Arts. 12(2) and 12(3) of Regulation 1829/2003: for food the exemption
    coincides with the labelling exemption of Regulation 1829/2003 (steps shown). -/
theorem food_matches_1829 (p : Product) (hk : p.kind = .containsGMO) (hu : p.use = .directFood) :
    tracesExempt {} p = (⟨p.traceBp, p.adventitious, true⟩ : GMFoodFeed.Presence).labellingExempt := by
  obtain ⟨k, _, _, u, _⟩ := p
  simp only at hk hu
  subst hk; subst hu
  simp [tracesExempt, exemptionThreshold, GMFoodFeed.Presence.labellingExempt, Bool.and_comm]

/-! ## Arts. 4 and 5: which regime applies -/

/-- Arts. 4(1) to 4(6): the traceability and labelling rules for products consisting of or
    containing GMOs apply. -/
def art4Applies (t : Thresholds) (p : Product) : Bool :=
  p.inScope && p.kind == .containsGMO && !tracesExempt t p

/-- Arts. 5(1) to 5(3): the traceability rules for food and feed produced from GMOs apply. -/
def art5Applies (t : Thresholds) (p : Product) : Bool :=
  p.inScope && (p.kind == .foodFromGMO || p.kind == .feedFromGMO) && !tracesExempt t p

/-- Arts. 4 and 5: the two regimes are exclusive. -/
theorem art4_art5_exclusive (t : Thresholds) (p : Product) :
    !(art4Applies t p && art5Applies t p) = true := by
  obtain ⟨k, _⟩ := p
  cases k <;> simp [art4Applies, art5Applies]

/-! ## Art. 4(6): labelling -/

/-- Art. 4(6): where the words must appear. -/
inductive LabelPlacement where
  /-- Art. 4(6)(a): on a label of a pre-packaged product. -/
  | onLabel
  /-- Art. 4(6)(b): on, or in connection with, the display of a non-pre-packaged product
      offered to the final consumer. -/
  | onOrWithDisplay
  deriving DecidableEq, Repr

/-- Art. 4(6): the labelling requirement for the product, if any. -/
def labelPlacement (t : Thresholds) (p : Product) : Option LabelPlacement :=
  if art4Applies t p then
    if p.prePackaged then some .onLabel
    else if p.offeredToFinalConsumer then some .onOrWithDisplay
    else none
  else none

/-- Art. 4(6): the product must bear the GMO words. -/
def mustBeLabelled (t : Thresholds) (p : Product) : Bool := (labelPlacement t p).isSome

/-- Art. 4(6)(a), (b): the words, generic or with the name of the organism(s). -/
def labelWords : Option String → String
  | none => "This product contains genetically modified organisms"
  | some names => s!"This product contains genetically modified {names}"

/-- Art. 4(6): helper: labelling is required exactly when Art. 4 applies and the product is
    pre-packaged or offered to the final consumer. -/
theorem mustBeLabelled_iff (t : Thresholds) (p : Product) :
    mustBeLabelled t p = (art4Applies t p && (p.prePackaged || p.offeredToFinalConsumer)) := by
  unfold mustBeLabelled labelPlacement
  by_cases h1 : art4Applies t p = true <;> by_cases h2 : p.prePackaged = true <;>
    by_cases h3 : p.offeredToFinalConsumer = true <;> simp_all

/-- Arts. 4(6), 4(7), 4(8): a product in scope containing GMOs above the applicable
    threshold, pre-packaged or offered to the final consumer, must be labelled. -/
theorem above_threshold_labelled (t : Thresholds) (p : Product) (hs : p.inScope = true)
    (hk : p.kind = .containsGMO) {thr : Nat} (hthr : exemptionThreshold t p = some thr)
    (h : thr < p.traceBp) (hd : (p.prePackaged || p.offeredToFinalConsumer) = true) :
    mustBeLabelled t p = true := by
  rw [mustBeLabelled_iff]
  simp [art4Applies, hs, hk, above_not_exempt t p hthr h, hd]

/-- Arts. 4(6), 4(8) and 7(2): for food, feed or processing, any presence above 0.9 % must be
    labelled, whatever lower thresholds are set. -/
theorem above_090_labelled (t : Thresholds) (ht : t.wellFormed = true) (p : Product)
    (hs : p.inScope = true) (hk : p.kind = .containsGMO) (hu : p.use ≠ .other)
    (h : 90 < p.traceBp) (hd : (p.prePackaged || p.offeredToFinalConsumer) = true) :
    mustBeLabelled t p = true := by
  cases hthr : exemptionThreshold t p with
  | none =>
    rw [mustBeLabelled_iff]
    simp [art4Applies, tracesExempt, hthr, hs, hk, hd]
  | some thr =>
    exact above_threshold_labelled t p hs hk hthr
      (by have := threshold_le_090 t ht p hu hthr; omega) hd

/-- Arts. 4(6), 4(7), 4(8): intentional GM content must be labelled at any proportion. -/
theorem intentional_labelled (t : Thresholds) (p : Product) (hs : p.inScope = true)
    (hk : p.kind = .containsGMO) (ha : p.adventitious = false)
    (hd : (p.prePackaged || p.offeredToFinalConsumer) = true) : mustBeLabelled t p = true := by
  rw [mustBeLabelled_iff]
  simp [art4Applies, hs, hk, intentional_not_exempt t p ha, hd]

/-- Arts. 4(6), 4(7), 4(8): an unlabelled product in scope containing GMOs, pre-packaged or
    offered to the final consumer, has only adventitious traces not above the threshold. -/
theorem unlabelled_only_if_exempt (t : Thresholds) (p : Product) (hs : p.inScope = true)
    (hk : p.kind = .containsGMO) (hd : (p.prePackaged || p.offeredToFinalConsumer) = true)
    (h : mustBeLabelled t p = false) :
    p.adventitious = true ∧ ∃ thr, exemptionThreshold t p = some thr ∧ p.traceBp ≤ thr := by
  apply exempt_spec
  rw [mustBeLabelled_iff] at h
  simpa [art4Applies, hs, hk, hd] using h

/-- Art. 4(6): products produced from GMOs are never labelled under this Regulation (their
    labelling is in Arts. 12, 13, 24 and 25 of Regulation 1829/2003). -/
theorem producedFrom_no_label (t : Thresholds) (p : Product) (hk : p.kind ≠ .containsGMO) :
    mustBeLabelled t p = false := by
  rw [mustBeLabelled_iff]
  simp [art4Applies, hk]

/-! ## Art. 4(1) to 4(3): information to transmit -/

/-- Art. 4(1), (3): the GMOs in a product, by unique identifier (Art. 3(4), Art. 8). -/
structure GMOContent where
  /-- Art. 4(1)(b): identifiers of the GMOs the product contains or consists of. -/
  present : List String
  /-- Art. 4(3): a mixture of GMOs to be used only and directly as food, feed or processing. -/
  mixtureForDirectUse : Bool := false
  /-- Art. 4(3): identifiers of all GMOs used to constitute the mixture. -/
  usedInMixture : List String := []
  deriving DecidableEq, Repr

/-- Arts. 4(1) and 4(2): the information transmitted to the receiving operator. -/
structure Art4Info where
  /-- Art. 4(1): transmitted in writing. -/
  written : Bool
  /-- Art. 4(1)(a): that the product contains or consists of GMOs. -/
  statesGMO : Bool
  /-- Art. 4(1)(b) or 4(3): the unique identifiers. -/
  identifiers : List String
  /-- Art. 4(3): declaration of use. -/
  declarationOfUse : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1), (3): the information is sufficient: in writing, stating GMO content, with the
    identifiers of the GMOs present, or, for mixtures for direct use, a declaration of use with
    the identifiers of all GMOs used for the mixture. -/
def Art4Info.sufficient (c : GMOContent) (i : Art4Info) : Bool :=
  i.written && i.statesGMO &&
    (c.present.all (fun x => decide (x ∈ i.identifiers)) ||
      (c.mixtureForDirectUse && i.declarationOfUse &&
        c.usedInMixture.all (fun x => decide (x ∈ i.identifiers))))

/-- Art. 4(2): the operator passes on in writing the information it received. -/
def Art4Info.passesOn (recv sent : Art4Info) : Bool :=
  sent.written && (!recv.statesGMO || sent.statesGMO) &&
    recv.identifiers.all (fun x => decide (x ∈ sent.identifiers)) &&
    (!recv.declarationOfUse || sent.declarationOfUse)

/-- Art. 4(2): helper: passing on the information keeps it sufficient. -/
theorem passesOn_sufficient (c : GMOContent) {recv sent : Art4Info}
    (h1 : recv.sufficient c = true) (h2 : recv.passesOn sent = true) :
    sent.sufficient c = true := by
  obtain ⟨rw, rs, rid, rd⟩ := recv
  obtain ⟨sw, ss, sid, sd⟩ := sent
  simp only [Art4Info.sufficient, Art4Info.passesOn, Bool.and_eq_true, Bool.or_eq_true,
    List.all_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h1 h2 ⊢
  obtain ⟨⟨_, hs⟩, hid⟩ := h1
  obtain ⟨⟨⟨hw, hss⟩, hsub⟩, hdd⟩ := h2
  refine ⟨⟨hw, ?_⟩, ?_⟩
  · rcases hss with h | h
    · subst hs; simp at h
    · exact h
  · rcases hid with h | ⟨⟨hm, hd⟩, hu⟩
    · exact Or.inl fun x hx => hsub x (h x hx)
    · refine Or.inr ⟨⟨hm, ?_⟩, fun x hx => hsub x (hu x hx)⟩
      rcases hdd with h | h
      · subst hd; simp at h
      · exact h

/-- Art. 4(2): each message after the first passes on the previous one. -/
def passesOnAll : Art4Info → List Art4Info → Bool
  | _, [] => true
  | prev, next :: rest => prev.passesOn next && passesOnAll next rest

/-- Arts. 4(1) and 4(2): the chain of written information, first stage first, is compliant. -/
def chainCompliant (c : GMOContent) : List Art4Info → Bool
  | [] => true
  | first :: rest => first.sufficient c && passesOnAll first rest

/-- Art. 4(2): helper: along a chain that passes the information on, it stays sufficient. -/
theorem passesOnAll_sufficient (c : GMOContent) :
    ∀ (rest : List Art4Info) (prev : Art4Info), prev.sufficient c = true →
      passesOnAll prev rest = true → ∀ m ∈ rest, m.sufficient c = true := by
  intro rest
  induction rest with
  | nil => intro _ _ _ m hm; simp at hm
  | cons next rest ih =>
    intro prev hp hall m hm
    simp only [passesOnAll, Bool.and_eq_true] at hall
    have hn := passesOn_sufficient c hp hall.1
    rcases List.mem_cons.mp hm with h | h
    · subst h; exact hn
    · exact ih next hn hall.2 m h

/-- Arts. 1, 4(1) and 4(2): in a compliant chain every operator receives the GMO statement and
    identifiers required at the first stage. -/
theorem chain_all_sufficient (c : GMOContent) (msgs : List Art4Info)
    (h : chainCompliant c msgs = true) : ∀ m ∈ msgs, m.sufficient c = true := by
  cases msgs with
  | nil => intro m hm; simp at hm
  | cons first rest =>
    simp only [chainCompliant, Bool.and_eq_true] at h
    intro m hm
    rcases List.mem_cons.mp hm with hm | hm
    · subst hm; exact h.1
    · exact passesOnAll_sufficient c rest first h.1 h.2 m hm

/-! ## Art. 5(1): products produced from GMOs -/

/-- Art. 5(1)(a), (b): a food ingredient, feed material or additive. -/
structure Component where
  /-- Name. -/
  name : String
  /-- Art. 3(2): produced from GMOs. -/
  producedFromGMO : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the information transmitted. -/
structure Art5Info where
  /-- Art. 5(1): in writing. -/
  written : Bool
  /-- Art. 5(1)(a), (b): the components indicated as produced from GMOs. -/
  indicated : List String
  /-- Art. 5(1)(c): an indication that the product is produced from GMOs. -/
  generalIndication : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1): sufficient information; `ingredients` is the list of ingredients, if any. -/
def Art5Info.sufficient (ingredients : Option (List Component)) (i : Art5Info) : Bool :=
  i.written &&
    match ingredients with
    | some cs => cs.all (fun x => !x.producedFromGMO || decide (x.name ∈ i.indicated))
    | none => i.generalIndication

/-- Art. 5(1)(c): without a list of ingredients, naming components is not enough: the general
    indication is required. -/
theorem no_list_needs_general (i : Art5Info) (h : i.generalIndication = false) :
    i.sufficient none = false := by
  simp [Art5Info.sufficient, h]

/-! ## Arts. 4(4), 5(2) and 6: holding the information -/

/-- Arts. 4(4), 5(2): the last day (day number) on which the information about a transaction
    must still be held: five years from the transaction (Regulation 1182/71, Art. 3(2)(c)). -/
def retentionEnd (transaction : Date) : Nat := (Period.years 5).lastDay transaction

/-- Arts. 4(4), 5(2): on day `d` the information about the transaction must be held. -/
def mustStillHold (transaction d : Date) : Bool :=
  decide (transaction.toDays ≤ d.toDays) && decide (d.toDays ≤ retentionEnd transaction)

/-- Arts. 4(4), 5(2): the retention period starts on the transaction day. -/
theorem hold_on_transaction_day (tx : Date) (h : tx.Valid) : mustStillHold tx tx = true := by
  simp only [mustStillHold, retentionEnd, Period.lastDay, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.le_refl _, decide_eq_true (Date.toDays_le_addMonths h _)⟩

/-- Arts. 4(4), 5(2): a later transaction ends its retention period no earlier. -/
theorem retentionEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    retentionEnd a ≤ retentionEnd b :=
  Date.addMonths_mono ha hb h _

/-- Arts. 4(4), 5(2): the operator by whom and to whom the products were made available can be
    identified: the one-step records of Art. 18 of Regulation 178/2002. -/
def recordsSystem (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records) : Prop :=
  GeneralFoodLaw.traceable log r

/-- Arts. 1 and 4(4): with the records of Art. 4(4), a GM lot can be followed forward through the
    whole chain from the operators' own records (withdrawal, Art. 1). -/
theorem gmo_trace_forward (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records)
    (h : recordsSystem log r) {l : Nat} {a b : GeneralFoodLaw.Operator}
    (hr : GeneralFoodLaw.Reaches log l a b) : GeneralFoodLaw.TracedForward r l a b :=
  GeneralFoodLaw.chain_forward log r h.2 hr

/-- Arts. 1 and 4(4): and back to every operator it came through. -/
theorem gmo_trace_back (log : List GeneralFoodLaw.Transfer) (r : GeneralFoodLaw.Records)
    (h : recordsSystem log r) {l : Nat} {a b : GeneralFoodLaw.Operator}
    (hr : GeneralFoodLaw.Reaches log l a b) : GeneralFoodLaw.TracedBack r l b a :=
  GeneralFoodLaw.chain_back log r h.1 hr

/-- Art. 6(1), (2): facts for the lot-numbering exemption. -/
structure LotFacts where
  /-- Art. 6(1): Community legislation provides a specific identification system. -/
  specificIdSystem : Bool
  /-- Art. 6(1): the information and the lot number are clearly marked on the package. -/
  markedOnPackage : Bool
  /-- Art. 6(1): information about lot numbers is held for the periods of Arts. 4(4), 5(2). -/
  lotInfoHeld : Bool
  /-- Art. 6(2): first stage of placing on the market. -/
  firstStage : Bool := false
  /-- Art. 6(2): primary manufacture. -/
  primaryManufacture : Bool := false
  /-- Art. 6(2): re-packaging. -/
  repackaging : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1), (2): the operator need not hold the information of Arts. 4(1) to 4(3) and 5(1). -/
def holdingExempt (f : LotFacts) : Bool :=
  f.specificIdSystem && f.markedOnPackage && f.lotInfoHeld &&
    !f.firstStage && !f.primaryManufacture && !f.repackaging

/-- Arts. 4(4), 5(2) and 6: the operator must hold the information. -/
def mustHoldInformation (t : Thresholds) (p : Product) (f : LotFacts) : Bool :=
  (art4Applies t p || art5Applies t p) && !holdingExempt f

/-- Art. 6(2): at the first stage the lot-numbering exemption is never available. -/
theorem firstStage_must_hold (t : Thresholds) (p : Product) (f : LotFacts)
    (ha : (art4Applies t p || art5Applies t p) = true) (hf : f.firstStage = true) :
    mustHoldInformation t p f = true := by
  simp [mustHoldInformation, holdingExempt, ha, hf]

/-! ## Arts. 9 and 10: controls and committee -/

/-- Art. 9(1): inspection and control measures. -/
inductive ControlMeasure where
  /-- Art. 9(1): sample checks. -/
  | sampleCheck
  /-- Art. 9(1): qualitative testing. -/
  | qualitativeTest
  /-- Art. 9(1): quantitative testing. -/
  | quantitativeTest
  /-- Art. 9(1): inspection regarding the holding of a product. -/
  | holdingInspection
  deriving DecidableEq, Repr

/-- Art. 10(3): comitology procedures of Decision 1999/468/EC. -/
inductive Procedure where
  /-- Art. 3 of Decision 1999/468/EC: advisory procedure. -/
  | advisory
  /-- Art. 5 of Decision 1999/468/EC: regulatory procedure. -/
  | regulatory
  deriving DecidableEq, Repr

/-- Arts. 9(2) and 10(3): the technical guidance on sampling and testing follows Arts. 3 and 7
    of Decision 1999/468/EC, the advisory procedure. -/
def guidanceProcedure : Procedure := .advisory

/-- Art. 9(3): an entry of the central register. -/
structure RegisterEntry where
  /-- Art. 9(3): unique identifier of the GMO. -/
  identifier : String
  /-- Art. 9(3): authorised to be put into circulation in the Community. -/
  authorised : Bool
  /-- Art. 9(3): sequencing information available. -/
  sequencing : Bool
  /-- Art. 9(3): reference material available. -/
  referenceMaterial : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): the register covers every authorised GMO (identifiers given). -/
def registerComplete (reg : List RegisterEntry) (authorised : List String) : Bool :=
  authorised.all fun id => reg.any fun e => e.identifier == id && e.authorised

/-! ## Arts. 8 and 9a: delegated acts on unique identifiers -/

/-- Art. 9a(2): start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 9a(2): end of the `k`-th five-year period (k = 0 for the first). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 9a(2): the report on the delegation is due nine months before the end of the first
    five-year period. -/
def delegationReportDeadline : Date := delegationStart.addMonths 51

/-- Art. 9a(2): last day for the Parliament or the Council to oppose the tacit extension at the
    end of period `k`: three months before its end. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 9a(2): first period ends 26 July 2024; report by 26 October 2023; opposition by
    26 April 2024. -/
theorem delegation_dates :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDeadline = ⟨2023, 10, 26⟩ ∧
      oppositionDeadline 0 = ⟨2024, 4, 26⟩ ∧ delegationPeriodEnd 1 = ⟨2029, 7, 26⟩ := by
  decide

/-- Art. 9a(2): the delegation is extended tacitly for identical periods unless opposed in time;
    `opposition` is the date of an opposition to the extension after period `k`, if any. -/
def delegationExtended (k : Nat) (opposition : Option Date) : Bool :=
  match opposition with
  | none => true
  | some d => !decide (d ≤ oppositionDeadline k)

/-- Art. 9a(3): a revocation takes effect the day after publication or at a later date it
    specifies. -/
def revocationEffect (publication : Date) (laterDate : Option Date) : Date :=
  match laterDate with
  | some d => if publication.addDays 1 ≤ d then d else publication.addDays 1
  | none => publication.addDays 1

/-- Art. 9a(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (pub : Date) (later : Option Date) :
    pub.toDays < (revocationEffect pub later).toDays := by
  have h : (pub.addDays 1).toDays = pub.toDays + 1 := (Date.ofDays_spec _).2
  cases later with
  | none => simp only [revocationEffect]; omega
  | some d =>
    simp only [revocationEffect]
    split
    · rename_i hle
      have : (pub.addDays 1).toDays ≤ d.toDays := hle
      omega
    · omega

/-- Art. 9a(6): last day (day number) of the objection period: two months from notification,
    four if extended. -/
def objectionEnd (notified : Date) (extended : Bool) : Nat :=
  (Period.months (if extended then 4 else 2)).lastDay notified

/-- Art. 9a(6): the delegated act may enter into force on day `d`: no objection, and either the
    period has expired or both institutions said they will not object. -/
def delegatedActInForce (notified d : Date) (extended objection bothWaived : Bool) : Bool :=
  !objection && (decide (objectionEnd notified extended < d.toDays) || bothWaived)

/-- Art. 9a(6): an objection always blocks entry into force. -/
theorem objection_blocks (n d : Date) (e w : Bool) : delegatedActInForce n d e true w = false := by
  simp [delegatedActInForce]

/-! ## Counterexamples and witnesses -/

/-- Art. 4(6), fixture: a bulk ship cargo of GM soya beans for processing, 100 % GM. -/
def bulkSoya : Product :=
  { kind := .containsGMO, use := .directProcessing, traceBp := 10000 }

/-- Arts. 4(1) and 4(6): a bulk cargo between operators needs the written information but no
    label: Art. 4(6) covers only pre-packaged products and products offered to the final
    consumer. -/
theorem bulk_traceability_without_label :
    art4Applies {} bulkSoya = true ∧ mustBeLabelled {} bulkSoya = false := by decide

/-- Art. 5(1), fixture: refined oil produced from GM soya, offered to the final consumer. -/
def soyaOil : Product :=
  { kind := .foodFromGMO, use := .directFood, traceBp := 10000, prePackaged := true }

/-- Arts. 4(6) and 5(1): food produced from GMOs carries Art. 5 information but no label under
    this Regulation. -/
theorem producedFrom_info_without_label :
    art5Applies {} soyaOil = true ∧ mustBeLabelled {} soyaOil = false := by decide

/-- Arts. 4(7), 4(8), fixture: pre-packaged maize flour with 0.5 % adventitious GM maize. -/
def maizeFlour : Product :=
  { kind := .containsGMO, use := .directFood, traceBp := 50, adventitious := true,
    prePackaged := true }

/-- Art. 4(8), non-vacuity: the exemption is used, and an intentional 0.5 % is labelled. -/
theorem exemption_witness :
    mustBeLabelled {} maizeFlour = false ∧
      mustBeLabelled {} { maizeFlour with adventitious := false } = true := by decide

/-- Art. 4(7): under the default parameters no threshold exists for other uses (seeds for
    cultivation), so even 0.1 % adventitious GM seed is labelled. -/
theorem seeds_no_threshold :
    mustBeLabelled {} { maizeFlour with use := .other, traceBp := 10 } = true := by decide

/-- C-442/09 Bablok, point 3, with Art. 4(8): exemption from this Regulation does not make
    unauthorised GM material lawful under Art. 4(2) of Regulation 1829/2003 after the
    transitional period. -/
theorem exempt_but_not_authorised :
    tracesExempt {} { maizeFlour with traceBp := 10 } = true ∧
      GMFoodFeed.mayPlaceOnMarket ⟨2026, 12, 11⟩ ⟨10, true, true⟩ false false
        ⟨true, true, true⟩ = false := by decide

/-- Art. 2(1): a produced-from product that is neither food nor feed is outside the
    Regulation. -/
theorem textile_out :
    ({ kind := .otherFromGMO, traceBp := 10000 } : Product).inScope = false := by decide

end EuLaw.Food.GMOTraceability
