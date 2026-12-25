import EuLawLean.Finance.EMIR
import EuLawLean.Banking.Waterfall

/-!
# CCP Recovery and Resolution Regulation, Regulation (EU) 2021/23 (partial)

Regulation (EU) 2021/23 of the European Parliament and of the Council of 16 December 2020 on a
framework for the recovery and resolution of central counterparties and amending Regulations
(EU) No 1095/2010, (EU) No 648/2012, (EU) No 600/2014, (EU) No 806/2014 and (EU) 2015/2365 and
Directives 2002/47/EC, 2004/25/EC, 2007/36/EC, 2014/59/EU and (EU) 2017/1132,
OJ L 22, 22.1.2021, p. 1, ELI http://data.europa.eu/eli/reg/2021/23/oj, CELEX 32021R0023.

## Version used

Original OJ text, 32021R0023, read on EUR-Lex on 25 December 2026. EUR-Lex marks the act
"In force" and lists no consolidated version and no amending act (only delegated acts that
complete it, such as Delegated Regulation (EU) 2023/840 on the second skin in the game, which
are not modelled). Entry into force on the twentieth day after publication, 11 February 2021
(Art. 97, proved with `entryIntoForce`).

## Checked figures and rules

* Art. 97: general application from 12 August 2022; Art. 95 from 4 July 2020; Art. 87(2) from
  11 February 2021; Arts. 9(1) to (4), (6), (7), (9), (10), (12), (13), (16) to (19), 10(1) to
  (3), (8) to (12) and 11 from 12 February 2022; Arts. 9(14) and 20 from 12 February 2023.
* Art. 9: recovery plan for default, non-default and combined events (para. 1); content
  (para. 2 (a) to (d)); indicators (para. 3); deviation from indicators to be notified
  (para. 6); activation notice and the duty to restrict distributions, with discretion over
  variable remuneration (paras. 7, 8); annual review (para. 9); no assumed public or
  non-standard central bank support, no unlimited exposures (para. 11); second skin in the game
  between 10 % and 25 % of the risk-based capital requirement of EMIR Art. 16(2), used before
  the Annex Section A point 15 measures (para. 14); board approval (para. 17); recovery cash call
  and gains reduction not required for EMIR Art. 1(4) and (5) entities (para. 22).
* Art. 10: assessment within six months (para. 2); resolution authority recommendations within
  two months (para. 5); parental support only if contractually binding (para. 4); revised plan
  within two months, extendable by one month (para. 8).
* Art. 18: early intervention triggers and measures (a) to (m) (para. 1); point (i) only in the
  public interest and for one of three objectives, never for transfers of another CCP's property
  (para. 4); duty to inform when non-defaulters' default fund contributions are used (para. 5).
  Art. 19(1): removal of management. Art. 20(1): recompense for gains reduction in a non-default
  recovery that avoided resolution, proportionate to the loss beyond contractual commitments.
* Art. 21: four resolution objectives of equal significance. Art. 22(1): three cumulative
  conditions; para. 3: five failing or likely to fail circumstances; para. 4: State guarantees
  that are not extraordinary public financial support; para. 5: resolution where recovery
  measures would cause significant adverse effects.
* Art. 23(1)(a) to (f) and (2): enforcement of outstanding recovery obligations, shareholders
  first, creditors by insolvency priority, equal treatment, no creditor worse off, deviations
  still compensated under Art. 62.
* Art. 27: four resolution tools (para. 1); prior enforcement of outstanding obligations and the
  derogation (paras. 3, 4); remaining obligations enforceable within 18 months of the failing or
  likely to fail determination, with three to six months' notice (para. 5); compensation of
  non-defaulting clearing members deducted from the Art. 62 entitlement (para. 6); write-down
  and conversion sequencing (para. 7); residual CCP wound up (para. 8).
* Arts. 28 to 31: scope and non-default cap of gains reduction (Art. 28(3)), exemption of EMIR
  Art. 1(4) and (5) entities (Art. 28(4)); contract termination (Art. 29(1), (5), (6)); gains
  reduction proportional to amounts due, residual still owed (Art. 30(2), (5)); resolution cash
  call up to twice the default fund contribution, the affected fund for a default event, all
  funds for a non-default event, pro rata (Art. 31(1)).
* Arts. 32, 33: write-down of instruments of ownership before debt, insolvency priority, the
  excluded liabilities of Art. 33(4)(a) to (e), cancellation or dilution where net value stays
  positive (Art. 33(2)), conditions for conversion (Art. 33(7)).
* Arts. 40, 42, 43: transfers; consideration returned in reverse order of loss imposition, then
  by insolvency priority (Arts. 40(4), 42(5)); purchaser to apply for authorisation within one
  month (Art. 40(7)); access to FMIs for at most 12 months (Arts. 40(11), 42(12)); liabilities
  transferred to a bridge CCP not above assets (Art. 42(3)); bridge CCP ownership (Art. 42(2));
  EMIR waiver at most 12 months, prudential waiver three months plus up to two three-month
  extensions (Art. 43(1)); termination two years after the last transfer, extendable by one-year
  periods for the outcomes of Art. 43(3)(a) to (d) (Art. 43(5), (6)); winding up in cases (d)
  and (e) (Art. 43(7)).
* Arts. 60 to 62: the counterfactual is normal insolvency at the time of the Art. 22(1)
  determination after full application of the operating rules; payment of the difference.

## Assumptions

* Amounts are natural numbers in cents (or any common unit). Pro rata shares are rounded down,
  in favour of the clearing member who pays or whose gains are reduced.
* Second skin in the game (Art. 9(14)): for a default event the additional dedicated own
  resources are used after the EMIR Art. 45 default waterfall (`EMIR.waterfall`) is exhausted
  and before the Annex Section A point 15 measures. For a non-default event the input loss is
  the loss left after the CCP's other own resources; the model then starts at the second skin.
  Delegated Regulation (EU) 2023/840 (calculation methodology) is not modelled.
* The Annex Section A point 15 measures that put losses on clearing members (gains reduction,
  recovery cash call) are summed into one capacity, `memberRecoveryCapacity`.
* Gains reduction for a non-default event (Art. 28(3)): the cap and the distribution key are the
  default fund contributions; no member loses more than its gains due.
* Legal and qualitative assessments (public interest, proportionality, significant adverse
  effects, reasonable prospect) are Boolean inputs.
* Write-down and conversion: claims are grouped by insolvency level (0 = instruments of
  ownership, higher = more senior); a conversion counts at face value, as in
  `EuLaw.Banking.absorb`.
* NCWO: the valuer's figures (Art. 61) are inputs; the counterfactual loss is the loss under the
  operating rules plus the loss in normal insolvency.

Not modelled: authorities, colleges and ESMA committee (Arts. 3 to 8), coordination procedures
(Arts. 11, 14, 17), resolution plans and resolvability (Arts. 12, 13, 15, 16), valuation
methodology and provisional valuation (Arts. 24 to 26), procedural rules of write-down
(Arts. 34, 35), business reorganisation plans (Arts. 36 to 39), sale procedure (Art. 41),
alternative funding and government stabilisation tools (Arts. 44 to 47, except the
Art. 27(2) condition), resolution powers (Arts. 48 to 59), other safeguards (Arts. 63 to 69),
procedure and appeals (Arts. 70 to 75), third countries (Arts. 76 to 80), penalties
(Arts. 81 to 85), amendments to other acts (Arts. 86 to 95) and the review (Art. 96).
-/

namespace EuLaw.Finance.CCPRecoveryResolution

open EuLaw.Time

/-! ## Dates (Art. 97) -/

/-- Art. 97: publication in OJ L 22 of 22 January 2021. -/
def published : Date := ⟨2021, 1, 22⟩

/-- Art. 97, first paragraph: entry into force on 11 February 2021. -/
def inForce : Date := ⟨2021, 2, 11⟩

/-- Art. 97, first paragraph: the twentieth day following publication. -/
theorem inForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 97, second paragraph: general date of application, 12 August 2022. -/
def generalApplication : Date := ⟨2022, 8, 12⟩

/-- Art. 97, second paragraph, first indent: Art. 95 applies from 4 July 2020. -/
def art95From : Date := ⟨2020, 7, 4⟩

/-- Art. 97, second paragraph, third indent: the early recovery plan paragraphs apply from
    12 February 2022. -/
def earlyRecoveryFrom : Date := ⟨2022, 2, 12⟩

/-- Art. 97, second paragraph, fourth indent: Arts. 9(14) and 20 apply from
    12 February 2023. -/
def secondSkinFrom : Date := ⟨2023, 2, 12⟩

/-- Art. 97, third indent: paragraphs of Art. 9 applying from 12 February 2022. -/
def art9EarlyParas : List Nat := [1, 2, 3, 4, 6, 7, 9, 10, 12, 13, 16, 17, 18, 19]

/-- Art. 97, third indent: paragraphs of Art. 10 applying from 12 February 2022. -/
def art10EarlyParas : List Nat := [1, 2, 3, 8, 9, 10, 11, 12]

/-- Art. 97: date from which paragraph `para` of article `art` applies (pass `para = 0` for a
    whole article). -/
def appliesFrom (art para : Nat) : Date :=
  if art = 95 then art95From
  else if art = 87 ∧ para = 2 then inForce
  else if art = 9 ∧ para = 14 then secondSkinFrom
  else if art = 20 then secondSkinFrom
  else if art = 9 ∧ para ∈ art9EarlyParas then earlyRecoveryFrom
  else if art = 10 ∧ para ∈ art10EarlyParas then earlyRecoveryFrom
  else if art = 11 then earlyRecoveryFrom
  else generalApplication

/-- Art. 97: whether a provision applies on day `d`. -/
def applies (art para : Nat) (d : Date) : Bool := decide (appliesFrom art para ≤ d)

/-- Art. 97: the duty to restrict distributions on activation (Art. 9(8)) is not in the early
    list, so it applies only from 12 August 2022, after the activation notice itself
    (Art. 9(7), from 12 February 2022). -/
theorem art9_8_later_than_9_7 :
    appliesFrom 9 7 = earlyRecoveryFrom ∧ appliesFrom 9 8 = generalApplication ∧
    earlyRecoveryFrom < generalApplication := by decide

/-- Art. 97: the dates of application are in chronological order, the second skin last. -/
theorem dates_ordered :
    art95From < inForce ∧ inForce < earlyRecoveryFrom ∧
    earlyRecoveryFrom < generalApplication ∧
    generalApplication < secondSkinFrom := by decide

/-- Arts. 9(5), 9(12), 18(8), 22(6), 29(7): ESMA's guidelines are due on 12 February 2022,
    the day after the first anniversary of entry into force. -/
theorem guidelines_one_year : (inForce.addMonths 12).addDays 1 = earlyRecoveryFrom := by decide

/-! ## Recovery plans (Arts. 9, 10) -/

/-- Art. 9: the features of a recovery plan that the model checks. -/
structure RecoveryPlan where
  /-- Art. 9(1): measures for default events. -/
  defaultEvents : Bool
  /-- Art. 9(1): measures for non-default events. -/
  nonDefaultEvents : Bool
  /-- Art. 9(1): measures for combinations of both. -/
  combinedEvents : Bool
  /-- Art. 9(2)(b): matched book and full allocation of uncovered default losses. -/
  matchedBookFullAllocation : Bool
  /-- Art. 9(2)(c): loss-absorbing arrangements for all types of non-default events. -/
  nonDefaultLossAbsorption : Bool
  /-- Art. 9(2)(d): replenishment of financial resources. -/
  replenishment : Bool
  /-- Art. 9(3): framework of indicators. -/
  indicators : Bool
  /-- Art. 9(11)(a): the plan assumes extraordinary public financial support or non-standard
      central bank liquidity. -/
  assumesPublicSupport : Bool
  /-- Art. 9(11)(c): clearing members could have unlimited exposures toward the CCP. -/
  unlimitedExposures : Bool
  /-- Art. 9(17): approved by the board after the risk committee's advice. -/
  boardApproved : Bool
  /-- Annex Section A point 15(viii): recovery cash call of at least one default fund
      contribution. -/
  recoveryCashCall : Bool
  /-- Annex Section A point 15(vii): reduction of gains payable, where applicable. -/
  gainsReduction : Bool

/-- Arts. 9(1), (2), (3), (11), (17) and (22): the plan meets the modelled requirements. The
    cash call and gains reduction are not required for an entity of EMIR Art. 1(4) or (5)
    (`emirArt1Exempt`). -/
def RecoveryPlan.compliant (p : RecoveryPlan) (emirArt1Exempt : Bool) : Bool :=
  p.defaultEvents && p.nonDefaultEvents && p.combinedEvents && p.matchedBookFullAllocation &&
  p.nonDefaultLossAbsorption && p.replenishment && p.indicators && !p.assumesPublicSupport &&
  !p.unlimitedExposures && p.boardApproved &&
  (emirArt1Exempt || (p.recoveryCashCall && p.gainsReduction))

/-- Art. 9(11)(a): a plan that relies on public support is never compliant. -/
theorem compliant_no_public_support (p : RecoveryPlan) (e : Bool)
    (h : p.assumesPublicSupport = true) : p.compliant e = false := by
  simp [RecoveryPlan.compliant, h]

/-- Annex Section A point 15(viii) and Art. 9(22): without a recovery cash call, the plan of a
    CCP that is not an EMIR Art. 1(4) or (5) entity is never compliant. -/
theorem cash_call_needed_unless_exempt (p : RecoveryPlan) (h : p.recoveryCashCall = false) :
    p.compliant false = false := by
  simp [RecoveryPlan.compliant, h]

/-- Art. 9(9): latest date of the next review, at least annually after the last one; a
    material change requires an immediate review (`changed`). -/
def nextReviewDue (lastReview changed : Date) (materialChange : Bool) : Date :=
  if materialChange ∧ changed < lastReview.addMonths 12 then changed
  else lastReview.addMonths 12

/-- Art. 9(9): a review is never due later than one year after the last one. -/
theorem nextReview_le_year (l c : Date) (m : Bool) :
    nextReviewDue l c m ≤ l.addMonths 12 := by
  unfold nextReviewDue
  split
  · next h => exact Nat.le_of_lt h.2
  · exact Nat.le_refl _

/-- Art. 10(2): the competent authority assesses the plan within six months of submission. -/
def assessmentDeadline (submitted : Date) : Date := submitted.addMonths 6

/-- Art. 10(5): the resolution authority's recommendations within two months of
    transmission. -/
def recommendationDeadline (transmitted : Date) : Date := transmitted.addMonths 2

/-- Art. 10(8): a revised plan within two months, extendable by one month with approval. -/
def revisedPlanDeadline (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 3 else 2)

/-- Art. 10(4): a parental support agreement counts in the assessment only if contractually
    binding. -/
def parentalSupportCounts (contractuallyBinding : Bool) : Bool := contractuallyBinding

/-- Art. 9(6): the CCP deviates from its indicators when it acts although they are not met, or
    does not act although they are met. -/
def deviatesFromIndicators (indicatorsMet measuresTaken : Bool) : Bool :=
  indicatorsMet != measuresTaken

/-- Art. 9(6) and (7), third subparagraph: a deviation must be notified without delay and the
    competent authority must immediately assess the use of early intervention powers. -/
def deviationConsequences (indicatorsMet measuresTaken : Bool) : Bool × Bool :=
  let d := deviatesFromIndicators indicatorsMet measuresTaken
  (d, d)

/-- Art. 9(8), second subparagraph: once informed of an activation, the competent authority
    must restrict or prohibit dividends and buybacks; restricting variable remuneration is a
    discretion. Returns (duty on distributions, power over variable remuneration). -/
def onActivation (activationNotified : Bool) : Bool × Bool :=
  (activationNotified, activationNotified)

/-! ## Second skin in the game (Art. 9(14)) and the recovery sequence -/

/-- Art. 9(14): the additional dedicated own resources are at least 10 % and at most 25 % of
    the risk-based capital requirement of EMIR Art. 16(2) (`rbc`), compared exactly. -/
def secondSkinWithinBounds (amount rbc : Nat) : Bool :=
  decide (10 * rbc ≤ 100 * amount) && decide (100 * amount ≤ 25 * rbc)

/-- Art. 9(14): the minimum, rounded up. -/
def secondSkinMin (rbc : Nat) : Nat := (10 * rbc + 99) / 100

/-- Art. 9(14): the maximum, rounded down. -/
def secondSkinMax (rbc : Nat) : Nat := 25 * rbc / 100

/-- Art. 9(14): the minimum lies within the bounds. -/
theorem secondSkinMin_within (rbc : Nat) :
    secondSkinWithinBounds (secondSkinMin rbc) rbc = true ↔ 100 * secondSkinMin rbc ≤ 25 * rbc
    := by
  unfold secondSkinWithinBounds secondSkinMin
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · exact fun h => h.2
  · intro h; exact ⟨by omega, h⟩

/-- Art. 9(14): no amount satisfies the bounds when it is below the minimum. -/
theorem below_min_fails (a rbc : Nat) (h : a < secondSkinMin rbc) :
    secondSkinWithinBounds a rbc = false := by
  unfold secondSkinWithinBounds secondSkinMin at *
  have : ¬ (10 * rbc ≤ 100 * a) := by omega
  simp [this]

/-- Art. 2(8), (9): the event that caused the losses. -/
inductive Event where
  /-- Art. 2(8): a clearing member or interoperable CCP declared in default. -/
  | default
  /-- Art. 2(9): any other loss (business, custody, investment, legal, operational, fraud,
      cyber-attacks). -/
  | nonDefault
  deriving DecidableEq, Repr

/-- Art. 9(14) with EMIR Art. 45: how a loss is borne in recovery. -/
structure RecoveryAllocation where
  /-- EMIR Art. 45: default waterfall layers (zero for a non-default event). -/
  waterfall : EMIR.Allocation
  /-- Art. 9(14): the second skin in the game used. -/
  secondSkin : Nat
  /-- Annex Section A point 15: losses borne by clearing members through recovery measures. -/
  members : Nat
  /-- Loss left uncovered after recovery, relevant for Art. 22(3)(c). -/
  uncovered : Nat
  deriving Repr

/-- EMIR Art. 45: the default waterfall applies to a default event only (Art. 2(8), (9)). -/
def waterfallFor (ev : Event) (r : EMIR.Resources) (loss : Nat) : EMIR.Allocation :=
  match ev with
  | .default => EMIR.waterfall r loss
  | .nonDefault => ⟨0, 0, 0, 0, 0, 0⟩

/-- EMIR Art. 45: the waterfall never covers more than the loss. -/
theorem waterfallFor_le (ev : Event) (r : EMIR.Resources) (l : Nat) :
    (waterfallFor ev r l).total ≤ l := by
  cases ev
  · simp only [waterfallFor]; rw [EMIR.waterfall_total]; omega
  · simp [waterfallFor, EMIR.Allocation.total]

/-- Art. 9(14), Annex Section A point 15 and EMIR Art. 45: the recovery sequence. For a
    default event the EMIR waterfall comes first; then the second skin in the game (required only
    from 12 February 2023, Art. 97); then the clearing members' recovery measures up to their
    capacity. -/
def recover (d : Date) (ev : Event) (r : EMIR.Resources) (secondSkin memberRecoveryCapacity
    loss : Nat) : RecoveryAllocation :=
  let w := waterfallFor ev r loss
  let rest := loss - w.total
  let sk := if secondSkinFrom ≤ d then min rest secondSkin else 0
  let m := min (rest - sk) memberRecoveryCapacity
  ⟨w, sk, m, rest - sk - m⟩

/-- Art. 9(14): clearing members bear recovery losses only once the second skin in the game is
    exhausted (from 12 February 2023). -/
theorem members_after_second_skin (d : Date) (ev : Event) (r : EMIR.Resources) (s c l : Nat)
    (hd : secondSkinFrom ≤ d) (h : 0 < (recover d ev r s c l).members) :
    (recover d ev r s c l).secondSkin = s := by
  unfold recover at *
  simp only [hd, ite_true] at *
  omega

/-- Art. 9(14) with EMIR Art. 45: for a default event the second skin is used only once the
    whole usable default waterfall is exhausted. -/
theorem second_skin_after_waterfall (d : Date) (r : EMIR.Resources) (s c l : Nat)
    (h : 0 < (recover d .default r s c l).secondSkin) :
    (EMIR.waterfall r l).total = r.usable := by
  have ht := EMIR.waterfall_total r l
  unfold recover at h
  simp only [waterfallFor] at h
  split at h
  · rw [ht] at h ⊢; omega
  · omega

/-- Arts. 9(14) and 97: before 12 February 2023 no second skin is required. -/
theorem no_second_skin_before (d : Date) (ev : Event) (r : EMIR.Resources) (s c l : Nat)
    (hd : d < secondSkinFrom) : (recover d ev r s c l).secondSkin = 0 := by
  unfold recover
  have : ¬ (secondSkinFrom ≤ d) := fun h => absurd (Nat.lt_of_lt_of_le hd h) (Nat.lt_irrefl _)
  simp [this]

/-- Art. 9(14) and EMIR Art. 45(4): margins of non-defaulting members are never used in
    recovery. -/
theorem recover_survivorsMargin (d : Date) (ev : Event) (r : EMIR.Resources) (s c l : Nat) :
    (recover d ev r s c l).waterfall.survivorsMargin = 0 := by
  cases ev <;> rfl

/-- Conservation: the layers of the recovery sequence add up to the loss. -/
theorem recover_total (d : Date) (ev : Event) (r : EMIR.Resources) (s c l : Nat) :
    (recover d ev r s c l).waterfall.total + (recover d ev r s c l).secondSkin +
      (recover d ev r s c l).members + (recover d ev r s c l).uncovered = l := by
  have hw := waterfallFor_le ev r l
  unfold recover
  simp only
  split <;> omega

/-! ## Early intervention (Arts. 18 to 20) -/

/-- Art. 18(1): the early intervention triggers. -/
structure EarlyInterventionFacts where
  /-- Art. 18(1): infringes or is likely to infringe in the near future the capital and
      prudential requirements of EMIR. -/
  prudentialBreach : Bool
  /-- Art. 18(1): poses a risk to financial stability in the Union or a Member State. -/
  stabilityRisk : Bool
  /-- Art. 18(1): other indications of an emerging crisis affecting the CCP's operations. -/
  emergingCrisis : Bool

/-- Art. 18(1): any one trigger suffices. -/
def EarlyInterventionFacts.triggered (f : EarlyInterventionFacts) : Bool :=
  f.prudentialBreach || f.stabilityRisk || f.emergingCrisis

/-- Art. 18(1)(a) to (m): early intervention measures. -/
inductive EIMeasure where
  /-- Art. 18(1)(a): update the recovery plan. -/
  | updatePlan
  /-- Art. 18(1)(b): implement arrangements of the recovery plan within a timeframe. -/
  | implementArrangements
  /-- Art. 18(1)(c): identify causes and draw up an action programme. -/
  | actionProgramme
  /-- Art. 18(1)(d): convene a shareholders' meeting. -/
  | shareholdersMeeting
  /-- Art. 18(1)(e): remove or replace unfit board members or senior managers. -/
  | removeUnfit
  /-- Art. 18(1)(f): change the business strategy. -/
  | businessStrategy
  /-- Art. 18(1)(g): change legal or operational structures. -/
  | structures
  /-- Art. 18(1)(h): information to the resolution authority. -/
  | informResolutionAuthority
  /-- Art. 18(1)(i): require the implementation of recovery measures. -/
  | implementRecoveryMeasures
  /-- Art. 18(1)(j): abstain from certain recovery measures. -/
  | abstainFromMeasures
  /-- Art. 18(1)(k): replenish financial resources. -/
  | replenish
  /-- Art. 18(1)(l): invite clients to auctions. -/
  | clientAuctions
  /-- Art. 18(1)(m): restrict distributions and remuneration. -/
  | restrictDistributions
  deriving DecidableEq, Repr

/-- Art. 18(4): the conditions for point (i). -/
structure PointIFacts where
  /-- Art. 18(4): the measure is in the public interest. -/
  publicInterest : Bool
  /-- Art. 18(4)(a): necessary for financial stability. -/
  forStability : Bool
  /-- Art. 18(4)(b): necessary for continuity of critical functions. -/
  forContinuity : Bool
  /-- Art. 18(4)(c): necessary to maintain or restore financial resilience. -/
  forResilience : Bool
  /-- Art. 18(4), second subparagraph: the recovery measure transfers property, rights or
      liabilities of another CCP. -/
  transfersOtherCCP : Bool

/-- Art. 18(1) and (4): whether the competent authority may apply a measure. -/
def measureAllowed (f : EarlyInterventionFacts) (m : EIMeasure) (p : PointIFacts) : Bool :=
  f.triggered &&
  (m != .implementRecoveryMeasures ||
    (p.publicInterest && (p.forStability || p.forContinuity || p.forResilience) &&
      !p.transfersOtherCCP))

/-- Art. 18(1): no early intervention without a trigger. -/
theorem no_measure_without_trigger (f : EarlyInterventionFacts) (m : EIMeasure) (p : PointIFacts)
    (h : f.triggered = false) : measureAllowed f m p = false := by
  simp [measureAllowed, h]

/-- Art. 18(4), second subparagraph: point (i) never covers a transfer of another CCP's
    property. -/
theorem point_i_not_other_ccp (f : EarlyInterventionFacts) (p : PointIFacts)
    (h : p.transfersOtherCCP = true) : measureAllowed f .implementRecoveryMeasures p = false := by
  simp [measureAllowed, h]

/-- Art. 18(5): the CCP must inform both authorities when the waterfall reaches the
    non-defaulting members' default fund contributions (EMIR Art. 45(3)). -/
def mustInformOfSurvivorsDF (a : EMIR.Allocation) : Bool := decide (0 < a.survivorsDF)

/-- Art. 19(1): removal of senior management or board. -/
def removalAllowed (significantDeterioration infringement art18Insufficient : Bool) : Bool :=
  (significantDeterioration || infringement) && art18Insufficient

/-- Art. 20(1): recompense for gains reduction may be required only after a recovery caused by
    a non-default event that applied gains reduction and avoided resolution, from
    12 February 2023 (Art. 97). -/
def recompenseAvailable (d : Date) (ev : Event) (gainsReduced enteredResolution : Bool) : Bool :=
  decide (secondSkinFrom ≤ d) && ev == .nonDefault && gainsReduced && !enteredResolution

/-- Art. 20(1), second subparagraph: recompense is proportionate to the loss in excess of the
    member's contractual commitments. -/
def recompenseBase (loss contractuallyCommitted : Nat) : Nat := loss - contractuallyCommitted

/-- Art. 20(1): no recompense for default events. -/
theorem no_recompense_default (d : Date) (g r : Bool) :
    recompenseAvailable d .default g r = false := by
  simp [recompenseAvailable]

/-! ## Resolution objectives and conditions (Arts. 21, 22) -/

/-- Art. 21(1)(a) to (d): the resolution objectives, of equal significance. -/
inductive Objective where
  /-- Art. 21(1)(a): continuity of critical functions. -/
  | criticalFunctions
  /-- Art. 21(1)(b): continuity of links with other FMIs. -/
  | fmiLinks
  /-- Art. 21(1)(c): avoid significant adverse effects on the financial system. -/
  | financialSystem
  /-- Art. 21(1)(d): protect public funds. -/
  | publicFunds
  deriving DecidableEq, Repr

/-- Art. 21(1): the four objectives. -/
def Objective.all : List Objective :=
  [.criticalFunctions, .fmiLinks, .financialSystem, .publicFunds]

/-- Art. 22(3)(a) to (e): failing or likely to fail circumstances. -/
structure FoltfFacts where
  /-- Art. 22(3)(a): authorisation breach justifying withdrawal under EMIR Art. 20. -/
  authorisationBreach : Bool
  /-- Art. 22(3)(b): unable or likely unable to provide a critical function. -/
  criticalFunctionFailure : Bool
  /-- Art. 22(3)(c): unable or likely unable to restore viability through recovery. -/
  recoveryFails : Bool
  /-- Art. 22(3)(d): unable or likely unable to pay debts as they fall due. -/
  illiquid : Bool
  /-- Art. 22(3)(e): receives or requires public financial support. -/
  publicSupport : Bool

/-- Art. 22(4): features of public financial support. -/
structure SupportFacts where
  /-- Art. 22(4)(a): a State guarantee of central bank liquidity or of new liabilities. -/
  stateGuarantee : Bool
  /-- Art. 22(4)(b): to remedy a serious disturbance and preserve financial stability. -/
  seriousDisturbance : Bool
  /-- Art. 22(4)(c): the CCP is solvent. -/
  solvent : Bool
  /-- Art. 22(4)(c): final approval under the Union State aid framework. -/
  stateAidApproved : Bool
  /-- Art. 22(4)(c): precautionary, temporary and proportionate. -/
  precautionaryTemporary : Bool
  /-- Art. 22(4)(c): used to offset incurred or likely losses. -/
  offsetsLosses : Bool

/-- Art. 22(4): the support is not extraordinary only if all conditions hold. -/
def SupportFacts.extraordinary (s : SupportFacts) : Bool :=
  !(s.stateGuarantee && s.seriousDisturbance && s.solvent && s.stateAidApproved &&
    s.precautionaryTemporary && !s.offsetsLosses)

/-- Art. 22(3): the CCP is failing or likely to fail; point (e) counts only extraordinary
    support (Art. 22(4)). -/
def FoltfFacts.foltf (f : FoltfFacts) (s : SupportFacts) : Bool :=
  f.authorisationBreach || f.criticalFunctionFailure || f.recoveryFails || f.illiquid ||
  (f.publicSupport && s.extraordinary)

/-- Art. 22(1)(a): who determined failing or likely to fail. -/
inductive Determiner where
  /-- Art. 22(1)(a)(i): the competent authority, after consulting the resolution authority. -/
  | competentAuthority (consultedRA : Bool)
  /-- Art. 22(1)(a)(ii): the resolution authority, after consulting the competent authority,
      where it has the necessary tools. -/
  | resolutionAuthority (consultedCA hasTools : Bool)
  deriving DecidableEq, Repr

/-- Art. 22(1)(a): the determination is validly made. -/
def Determiner.valid : Determiner → Bool
  | .competentAuthority c => c
  | .resolutionAuthority c t => c && t

/-- Art. 22(1)(c): the public interest test. -/
structure PublicInterest where
  /-- Art. 22(1)(c): objectives that resolution is necessary to achieve. -/
  objectives : List Objective
  /-- Art. 22(1)(c): resolution is proportionate to them. -/
  proportionate : Bool
  /-- Art. 22(1)(c): winding up under normal insolvency would meet them to the same extent. -/
  insolvencyEquallyGood : Bool

/-- Art. 22(1)(c): resolution is in the public interest. -/
def PublicInterest.met (p : PublicInterest) : Bool :=
  !p.objectives.isEmpty && p.proportionate && !p.insolvencyEquallyGood

/-- Art. 22(1) and (5): the resolution authority takes resolution action. `alternative` is
    the reasonable prospect of private or supervisory measures (Art. 22(1)(b));
    `harmfulRecovery` is the Art. 22(5) case of recovery measures with significant adverse
    effects on the financial system. -/
def resolutionAction (f : FoltfFacts) (s : SupportFacts) (who : Determiner) (alternative : Bool)
    (p : PublicInterest) (harmfulRecovery : Bool) : Bool :=
  (f.foltf s && who.valid && !alternative && p.met) || harmfulRecovery

/-- Art. 22(1)(b): with a reasonable prospect of an alternative, and outside Art. 22(5), there
    is no resolution. -/
theorem no_resolution_with_alternative (f : FoltfFacts) (s : SupportFacts) (w : Determiner)
    (p : PublicInterest) : resolutionAction f s w true p false = false := by
  simp [resolutionAction]

/-- Art. 22(4): qualifying precautionary State guarantees alone do not make a CCP failing or
    likely to fail. -/
theorem precautionary_guarantee_not_foltf (f : FoltfFacts) (s : SupportFacts)
    (h1 : f.authorisationBreach = false) (h2 : f.criticalFunctionFailure = false)
    (h3 : f.recoveryFails = false) (h4 : f.illiquid = false) (hg : s.stateGuarantee = true)
    (hd : s.seriousDisturbance = true) (hs : s.solvent = true) (ha : s.stateAidApproved = true)
    (hp : s.precautionaryTemporary = true) (ho : s.offsetsLosses = false) :
    f.foltf s = false := by
  simp [FoltfFacts.foltf, SupportFacts.extraordinary, h1, h2, h3, h4, hg, hd, hs, ha, hp, ho]

/-- Art. 22(1)(c): when insolvency meets the objectives equally well, there is no public
    interest. -/
theorem insolvency_equally_good (p : PublicInterest) (h : p.insolvencyEquallyGood = true) :
    p.met = false := by
  simp [PublicInterest.met, h]

/-! ## General principles and resolution tools (Arts. 23, 27) -/

/-- Art. 27(1)(a) to (d): the resolution tools. -/
inductive Tool where
  /-- Art. 27(1)(a): position and loss allocation tools (Arts. 28 to 31). -/
  | positionLossAllocation
  /-- Art. 27(1)(b): write-down and conversion tool (Arts. 32 to 35). -/
  | writeDownConversion
  /-- Art. 27(1)(c): sale of business tool (Art. 40). -/
  | saleOfBusiness
  /-- Art. 27(1)(d): bridge CCP tool (Art. 42). -/
  | bridgeCCP
  deriving DecidableEq, Repr

/-- Art. 27(1): tools may be applied individually or in any combination. -/
def validToolSet (ts : List Tool) : Bool := !ts.isEmpty

/-- Art. 27(8): where only the sale of business and bridge CCP tools transfer part of the CCP,
    the residual CCP is wound up under normal insolvency proceedings. -/
def residualWoundUp (ts : List Tool) (partialTransfer : Bool) : Bool :=
  partialTransfer && ts.all (fun t => t == .saleOfBusiness || t == .bridgeCCP)

/-- Art. 27(2): government stabilisation tools as a last resort in a systemic crisis, with prior
    State aid approval and credible recovery of the funds. -/
def governmentToolsAllowed (systemicCrisis lastResort stateAidApproved recoveryArrangements
    writtenDown : Bool) : Bool :=
  systemicCrisis && lastResort && stateAidApproved && recoveryArrangements && writtenDown

/-- Art. 27(7), first subparagraph: no government tool before write-down and conversion. -/
theorem government_needs_write_down (a b c d : Bool) :
    governmentToolsAllowed a b c d false = false := by
  simp [governmentToolsAllowed]

/-- Art. 27(7), second subparagraph: write-down and conversion must accompany or immediately
    precede a tool that puts losses on clearing members, unless another sequence minimises
    deviations from NCWO and better achieves the objectives. -/
def sequencingOk (membersBearLosses wdcBeforeOrTogether otherSequenceBetter : Bool) : Bool :=
  !membersBearLosses || wdcBeforeOrTogether || otherSequenceBetter

/-- Art. 27(3) and (4): outstanding recovery obligations (cash calls, contractual support) are
    enforced before the tools, in full, partially if full enforcement is not possible in time,
    or not at all under the derogation. Returns the amount enforced first. -/
def enforcedFirst (outstanding feasibleInTime : Nat) (refrain : Bool) : Nat :=
  if refrain then 0 else min outstanding feasibleInTime

/-- Art. 27(5): enforcement of the remaining obligations after a refrain decision. -/
def deferredEnforcementOk (foltfDate notice enforcement : Date) (reasonsCeased : Bool) : Bool :=
  reasonsCeased && decide (enforcement ≤ foltfDate.addMonths 18) &&
  decide (notice.addMonths 3 ≤ enforcement) && decide (enforcement ≤ notice.addMonths 6)

/-- Arts. 23(1)(a) to (c) and 27(3): resolution losses are borne first by outstanding recovery
    obligations, then by shareholders, then by creditors level by level in insolvency priority
    (`creditorLevels`, junior first). Reuses `EuLaw.Banking.absorb`. -/
def resolutionLosses (outstandingObligations ownership : Nat) (creditorLevels : List Nat)
    (loss : Nat) : List Nat :=
  Banking.absorb (outstandingObligations :: ownership :: creditorLevels) loss

/-- Art. 23(1)(b): shareholders bear losses only after the outstanding recovery obligations are
    used in full. -/
theorem shareholders_after_obligations (o s : Nat) (cs : List Nat) (l : Nat)
    (h : 0 < (resolutionLosses o s cs l).getD 1 0) : (resolutionLosses o s cs l).getD 0 0 = o :=
  Banking.absorb_junior_full _ l 0 1 (by omega) h

/-- Art. 23(1)(c): creditors bear losses only after the shareholders bear them in full. -/
theorem creditors_after_shareholders (o s : Nat) (cs : List Nat) (l j : Nat)
    (h : 0 < (resolutionLosses o s cs l).getD (j + 2) 0) :
    (resolutionLosses o s cs l).getD 1 0 = s :=
  Banking.absorb_junior_full _ l 1 (j + 2) (by omega) h

/-! ## Position and loss allocation tools (Arts. 28 to 31) -/

/-- A non-defaulting clearing member, amounts in cents. -/
structure Member where
  /-- Identifier. -/
  id : Nat
  /-- Art. 30(1): gains due by the CCP (variation margin or equivalent). -/
  gainsDue : Nat
  /-- Art. 31(1), second subparagraph: contribution to the default fund of the affected clearing
      service or asset class. -/
  dfAffected : Nat
  /-- Art. 31(1), third subparagraph: sum of contributions to all default funds. -/
  dfAll : Nat
  deriving DecidableEq, Repr

/-- Art. 29(1)(a) to (c): categories of contracts that may be terminated. -/
inductive ContractCategory where
  /-- Art. 29(1)(a): contracts with the defaulting clearing member. -/
  | defaulter
  /-- Art. 29(1)(b): contracts of the affected clearing service or asset class. -/
  | affectedService
  /-- Art. 29(1)(c): other contracts. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 29(1), second subparagraph: the defaulter's contracts may be terminated only where the
    porting of EMIR Art. 48(5) and (6) has not taken place. -/
def terminationAllowed (c : ContractCategory) (ported : Bool) : Bool :=
  c != .defaulter || !ported

/-- Arts. 29(5) and 31(2): a non-defaulting member who does not pay may be placed in default,
    and its initial margin and default fund contribution used (EMIR Art. 45). -/
def mayPlaceInDefault (required paid : Nat) : Bool := decide (paid < required)

/-- Art. 29(6): clearing of the terminated type may resume only if the CCP complies with EMIR
    and a notice is published. -/
def resumeClearing (emirCompliant noticePublished : Bool) : Bool :=
  emirCompliant && noticePublished

/-- Art. 28(4): loss allocation tools are not available against entities of EMIR Art. 1(4)
    and (5). -/
def lossAllocationAvailable (emirArt1Exempt : Bool) : Bool := !emirArt1Exempt

/-- Pro rata share `amount * part / whole`, rounded down; zero when `whole` is zero. -/
def proRata (amount part whole : Nat) : Nat := if whole = 0 then 0 else amount * part / whole

/-- Pro rata never exceeds the amount when the part is within the whole. -/
theorem proRata_le (a p w : Nat) (h : p ≤ w) : proRata a p w ≤ a := by
  unfold proRata
  split
  · exact Nat.zero_le _
  · next hw =>
    have : a * p ≤ a * w := Nat.mul_le_mul_left a h
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm w a]; exact this)

/-- Art. 28(3), last subparagraph: for a non-default event the total gains reduction is capped
    at the non-defaulting members' default fund contributions. -/
def gainsReductionCap (ev : Event) (ms : List Member) (amount : Nat) : Nat :=
  match ev with
  | .default => min amount (ms.map (·.gainsDue)).sum
  | .nonDefault => min amount (ms.map (·.dfAll)).sum

/-- Art. 30(2) and Art. 28(3): the reduction of each member's gains, proportional to the
    amounts due for a default event and to default fund contributions for a non-default event;
    never more than the gains due. -/
def gainsReduction (ev : Event) (ms : List Member) (amount : Nat) (m : Member) : Nat :=
  let total := gainsReductionCap ev ms amount
  match ev with
  | .default => min m.gainsDue (proRata total m.gainsDue (ms.map (·.gainsDue)).sum)
  | .nonDefault => min m.gainsDue (proRata total m.dfAll (ms.map (·.dfAll)).sum)

/-- Art. 30(5): the residual amount is still owed to the member. -/
def gainsStillOwed (ev : Event) (ms : List Member) (amount : Nat) (m : Member) : Nat :=
  m.gainsDue - gainsReduction ev ms amount m

/-- Art. 30(1): a reduction never exceeds the gains due. -/
theorem gainsReduction_le (ev : Event) (ms : List Member) (a : Nat) (m : Member) :
    gainsReduction ev ms a m ≤ m.gainsDue := by
  unfold gainsReduction; cases ev <;> exact Nat.min_le_left _ _

/-- Art. 30(5): reduction and residual add up to the gains due. -/
theorem gains_conserved (ev : Event) (ms : List Member) (a : Nat) (m : Member) :
    gainsReduction ev ms a m + gainsStillOwed ev ms a m = m.gainsDue := by
  have := gainsReduction_le ev ms a m
  unfold gainsStillOwed; omega

/-- Art. 31(1), second and third subparagraphs: the default fund contribution of reference. -/
def relevantDF (ev : Event) (m : Member) : Nat :=
  match ev with
  | .default => m.dfAffected
  | .nonDefault => m.dfAll

/-- Art. 31(1), first subparagraph: cap of twice the default fund contribution. -/
def cashCallCap (ev : Event) (m : Member) : Nat := 2 * relevantDF ev m

/-- Art. 31(1), fifth subparagraph: each member's resolution cash call, in proportion to its
    contribution, up to the cap. -/
def cashCall (ev : Event) (ms : List Member) (total : Nat) (m : Member) : Nat :=
  min (cashCallCap ev m) (proRata total (relevantDF ev m) (ms.map (relevantDF ev)).sum)

/-- Art. 31(1): no member is called for more than twice its contribution. -/
theorem cashCall_le_cap (ev : Event) (ms : List Member) (t : Nat) (m : Member) :
    cashCall ev ms t m ≤ 2 * relevantDF ev m := Nat.min_le_left _ _

/-- Art. 31(1), first subparagraph: a call above the default fund contribution requires a
    prior impact assessment. -/
def needsImpactAssessment (ev : Event) (ms : List Member) (total : Nat) : Bool :=
  ms.any (fun m => decide (relevantDF ev m < cashCall ev ms total m))

/-! ## Write-down and conversion (Arts. 32, 33) -/

/-- Art. 33(4): kinds of liabilities and instruments of the CCP. -/
inductive LiabilityKind where
  /-- Art. 2(33): instruments of ownership. -/
  | ownership
  /-- Art. 2(40): debt instruments. -/
  | debtInstrument
  /-- Art. 32(1): other unsecured liabilities. -/
  | otherUnsecured
  /-- Art. 33(4)(a): accrued salary, pensions and fixed remuneration of employees. -/
  | employeeFixed
  /-- Art. 33(4)(a): variable remuneration not regulated by a collective agreement
      (not excluded). -/
  | employeeVariableNonCBA
  /-- Art. 33(4)(b): critical commercial or trade creditors. -/
  | criticalSupplier
  /-- Art. 33(4)(c): tax and social security, `preferred` under insolvency law. -/
  | taxSocial (preferred : Bool)
  /-- Art. 33(4)(d): designated systems, their participants, other CCPs, central banks. -/
  | systemsCCPsCentralBanks
  /-- Art. 33(4)(e): initial margins. -/
  | initialMargin
  deriving DecidableEq, Repr

/-- Art. 33(4): liabilities excluded from write-down and conversion. -/
def LiabilityKind.excluded : LiabilityKind → Bool
  | .employeeFixed | .criticalSupplier | .systemsCCPsCentralBanks | .initialMargin => true
  | .taxSocial p => p
  | _ => false

/-- A class of claims or instruments: its insolvency level (0 = instruments of ownership,
    higher = more senior) and amount. -/
structure Claim where
  /-- Art. 33(1): level in the priority of claims under normal insolvency proceedings. -/
  level : Nat
  /-- Kind of liability or instrument. -/
  kind : LiabilityKind
  /-- Amount (nominal or principal). -/
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 33(4): the write-down capacity at one level. -/
def levelCapacity (cs : List Claim) (k : Nat) : Nat :=
  ((cs.filter (fun c => c.level == k && !c.kind.excluded)).map (·.amount)).sum

/-- Arts. 33(1) to (3): losses by level, instruments of ownership first, then debt by priority,
    up to `need` (Art. 32(2)). Levels `0` to `top`. Reuses `EuLaw.Banking.absorb`. -/
def writeDown (cs : List Claim) (top need : Nat) : List Nat :=
  Banking.absorb ((List.range (top + 1)).map (levelCapacity cs)) need

/-- Art. 33(2): no debt level is written down before the instruments of ownership are reduced
    to their full value. -/
theorem ownership_first (cs : List Claim) (top need j : Nat)
    (h : 0 < (writeDown cs top need).getD (j + 1) 0) :
    (writeDown cs top need).getD 0 0 = ((List.range (top + 1)).map (levelCapacity cs)).getD 0 0 :=
  Banking.absorb_junior_full _ need 0 (j + 1) (by omega) h

/-- Art. 33(4)(e): initial margins never count in the write-down capacity. -/
theorem initialMargin_excluded : LiabilityKind.excluded .initialMargin = true := rfl

/-- Art. 33(4)(a): variable remuneration outside a collective agreement can be written down. -/
theorem variable_pay_not_excluded : LiabilityKind.excluded .employeeVariableNonCBA = false := rfl

/-- Art. 33(2), second subparagraph: if the CCP keeps a positive net value after the reduction,
    instruments of ownership are cancelled or diluted. -/
def cancelOrDilute (netValueAfterReduction : Int) : Bool := decide (0 < netValueAfterReduction)

/-- Art. 33(7): conversion only if the new instruments precede any State-provided own funds and
    the conversion rate gives appropriate compensation. -/
def conversionAllowed (beforeStateOwnFunds appropriateRate : Bool) : Bool :=
  beforeStateOwnFunds && appropriateRate

/-! ## Sale of business and bridge CCP (Arts. 40, 42, 43) -/

/-- Arts. 40(4) and 42(5): the consideration is returned in reversal of the order in which
    losses were imposed (`lossesInOrder`, first imposed first). Returns the refund to each
    layer, in the same order. Reuses `EuLaw.Banking.absorb` on the reversed list. -/
def refundConsideration (lossesInOrder : List Nat) (consideration : Nat) : List Nat :=
  (Banking.absorb lossesInOrder.reverse consideration).reverse

/-- Arts. 40(4) and 42(5), second subparagraph: what remains is allocated in accordance with
    the priority of claims under normal insolvency proceedings. -/
def remainingConsideration (lossesInOrder : List Nat) (consideration : Nat) : Nat :=
  consideration - lossesInOrder.sum

/-- Arts. 40(4), 42(5): refunds and the remainder use the whole consideration when it is at least
    the total losses. -/
theorem refund_total (ls : List Nat) (c : Nat) :
    (refundConsideration ls c).sum = min c ls.sum := by
  unfold refundConsideration
  rw [List.sum_reverse, Banking.sum_absorb, List.sum_reverse]

/-- Art. 40(7): the purchaser applies for authorisation within one month. -/
def purchaserAuthorisationDeadline (applied : Date) : Date := applied.addMonths 1

/-- Arts. 40(11), 42(12): transitional access to FMIs for at most 12 months. -/
def accessPeriodOk (months : Nat) : Bool := decide (months ≤ 12)

/-- Art. 42(2): requirements of a bridge CCP. -/
def bridgeEligible (controlledByRA publiclyOwned forCriticalFunctionsAndSale : Bool) : Bool :=
  controlledByRA && publiclyOwned && forCriticalFunctionsAndSale

/-- Art. 42(3): liabilities transferred to the bridge CCP do not exceed the assets. -/
def bridgeBalanced (liabilitiesTransferred assetsTransferred : Nat) : Bool :=
  decide (liabilitiesTransferred ≤ assetsTransferred)

/-- Art. 43(1), second subparagraph: the EMIR waiver lasts at most 12 months. -/
def emirWaiverOk (months : Nat) : Bool := decide (months ≤ 12)

/-- Art. 43(1), third subparagraph: the waiver of prudential requirements lasts three months,
    with at most two further periods of three months. -/
def prudentialWaiverMax (extensions : Nat) : Nat := 3 * (1 + min extensions 2)

/-- Art. 43(1): the prudential waiver never exceeds nine months, within the 12-month cap. -/
theorem prudentialWaiver_le (e : Nat) :
    prudentialWaiverMax e ≤ 9 ∧ prudentialWaiverMax e ≤ 12 := by
  unfold prudentialWaiverMax; omega

/-- Art. 43(5) and (6): the bridge CCP is terminated two years after the last transfer,
    extended by one-year periods when needed for the outcomes of Art. 43(3)(a) to (d). -/
def bridgeTermination (lastTransfer : Date) (extensions : Nat) : Date :=
  lastTransfer.addMonths (24 + 12 * extensions)

/-- Art. 43(3)(a) to (f): grounds on which the bridge CCP ceases to be one. -/
inductive BridgeEnd where
  /-- Art. 43(3)(a): resolution objectives fulfilled. -/
  | objectivesFulfilled
  /-- Art. 43(3)(b): merger with another entity. -/
  | merger
  /-- Art. 43(3)(c): Art. 42(2) requirements no longer met. -/
  | requirementsNotMet
  /-- Art. 43(3)(d): sold, or substantially all of its assets sold. -/
  | sold
  /-- Art. 43(3)(e): the period of Art. 43(5) or (6) expired. -/
  | periodExpired
  /-- Art. 43(3)(f): all cleared contracts settled, expired or closed out. -/
  | contractsDischarged
  deriving DecidableEq, Repr

/-- Art. 43(7): wound up under normal insolvency proceedings in cases (d) and (e). -/
def BridgeEnd.woundUp : BridgeEnd → Bool
  | .sold | .periodExpired => true
  | _ => false

/-! ## No creditor worse off (Arts. 23(1)(e), 23(2), 27(6), 60 to 62) -/

/-- Art. 61(2): the valuation of one shareholder, clearing member or other creditor. -/
structure NcwoValuation where
  /-- Identifier of the claimant. -/
  claimant : Nat
  /-- Art. 61(2)(b): the actual loss in resolution. -/
  resolutionLoss : Nat
  /-- Arts. 60, 61(2)(a): the loss from the full application of the operating rules. -/
  operatingRulesLoss : Nat
  /-- Arts. 60, 61(2)(a), (3)(b): the further loss in normal insolvency, ignoring public
      support (Art. 61(3)(a)). -/
  insolvencyLoss : Nat
  deriving DecidableEq, Repr

/-- Art. 60: the counterfactual loss. -/
def NcwoValuation.counterfactual (v : NcwoValuation) : Nat :=
  v.operatingRulesLoss + v.insolvencyLoss

/-- Art. 62: the payment of the difference. -/
def NcwoValuation.payment (v : NcwoValuation) : Nat := v.resolutionLoss - v.counterfactual

/-- Art. 27(6), third subparagraph: instruments issued as compensation are deducted from the
    entitlement under Art. 62. -/
def paymentAfterCompensation (v : NcwoValuation) (instruments : Nat) : Nat :=
  v.payment - instruments

/-- Art. 60: the principle is respected for the claimant. -/
def NcwoValuation.respected (v : NcwoValuation) : Bool :=
  decide (v.resolutionLoss ≤ v.counterfactual)

/-- Art. 62: a payment is due exactly when the principle is not respected. -/
theorem payment_pos_iff (v : NcwoValuation) : 0 < v.payment ↔ v.respected = false := by
  simp [NcwoValuation.payment, NcwoValuation.respected]; omega

/-- Art. 62: after the payment, the claimant is no worse off than in the counterfactual. -/
theorem compensated_not_worse (v : NcwoValuation) :
    v.resolutionLoss - v.payment ≤ v.counterfactual := by
  unfold NcwoValuation.payment; omega

/-- Art. 23(2): a deviation from equal treatment or NCWO in the public interest does not remove
    the payment: the entitlement is computed on the same valuation. -/
def paymentWithDeviation (v : NcwoValuation) (_deviationJustified : Bool) : Nat := v.payment

/-- Art. 23(2): the deviation never reduces the Art. 62 entitlement. -/
theorem deviation_still_paid (v : NcwoValuation) (b : Bool) :
    paymentWithDeviation v b = v.payment := rfl

/-- Arts. 60 to 62 with `EuLaw.Banking.compensationFor`: the payment per claimant computed with
    the bank resolution NCWO machinery, in exact rationals. -/
def art62Payments (vs : List NcwoValuation) : List (Nat × Rat) :=
  Banking.ncwoCompensation (vs.map fun v =>
    ⟨v.claimant, (v.resolutionLoss : Rat), (v.counterfactual : Rat)⟩)

end EuLaw.Finance.CCPRecoveryResolution
