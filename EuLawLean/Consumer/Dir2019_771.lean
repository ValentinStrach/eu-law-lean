import EuLawLean.Time.Calendar

/-!
# Directive (EU) 2019/771 (Sale of Goods Directive): legal guarantee

Liability of the seller for lack of conformity of goods sold to consumers, in the consolidated
text of 31 July 2026 (02019L0771-20260731), which includes the only amendment so far, Art. 16 of
Directive (EU) 2024/1799 (Right to Repair Directive):
<https://eur-lex.europa.eu/eli/dir/2019/771/2026-07-31/eng>.

Directive 2024/1799 (transposition and application from 31 July 2026, its Art. 22(1)) amends
Directive 2019/771 as follows (its Art. 16):
* Art. 7(1)(d): durability and repairability among the objective features;
* new Art. 10(2a): where, in accordance with Art. 13(2), repair takes place as the remedy, the
  liability period is extended once by 12 months; Art. 10(3) now allows longer limits than
  paragraphs 1, 2 and 2a;
* new Art. 10(5a): Member States without fixed liability periods, or with only a limitation
  period, may derogate from Art. 10(2a) if liability or limitation in the event of repair is at
  least equivalent to three years;
* new Art. 13(2a): before providing the remedy, the seller informs the consumer of the right to
  choose between repair and replacement and of the extension of Art. 10(2a);
* Art. 14(1): replacement goods on loan during repair, refurbished goods as replacement at the
  consumer's explicit request.
By its Art. 21, Art. 16 of Directive 2024/1799 does not apply to sales contracts concluded before
31 July 2026.

Correction to the brief: Directive 2024/1799 does not amend Art. 13(4), and the final text does
not contain the "repair first" preference of the Commission proposal (COM(2023) 155, which would
have obliged the consumer to choose repair where its cost is equal to or lower than replacement).
The consumer keeps the free choice of Art. 13(2); the 12-month extension (Art. 10(2a)) and the
information duty (Art. 13(2a)) are the incentives to choose repair.

Pending: the Digital Fairness Act proposal (COM(2026) 1100, procedure 2026/0356(COD), adopted by
the Commission on 11 November 2026) concerns commercial practices, not the legal guarantee; it
is not modelled. The review of the level of harmonisation of liability periods is left to the
Art. 25 review of Directive 2019/771 (Art. 19(5) of Directive 2024/1799).

Modelled:
* Arts. 5 to 8: conformity requirements (subjective, objective, updates, installation), with
  public statements and the three seller defences under Art. 7(1)(d) and (2),
  Art. 7(4) (updates not installed) and Art. 7(5) (accepted deviation). Compliance with
  the applicable duration of the update duty in Art. 7(3) is a finding supplied by the caller.
* Art. 10(1), (2), (2a), (3), (5a), (6): the liability period and the Member State options.
* Art. 11: reversal of the burden of proof, one year or two years.
* Art. 12: optional notification duty, at least two months.
* Art. 13: hierarchy of remedies, Art. 13(2a) information duty.
* A table of national choices (`NationalRules`), with sources, in `GuaranteeTests.lean`.

Periods are counted in whole months from delivery. Assumptions:
* A national rule "without fixed time limit" (Netherlands, Finland: liability for the expected
  lifespan of the goods) is represented by `liability := none`; such a rule is taken to satisfy
  Art. 10(1) and Art. 10(5a), whose equivalence test (lifespan at least two or three years) is a
  matter of fact not modelled.
* An Art. 10(5) "limitation period only" regime is represented by its length in
  `liability := some m`: the Directive's floor is the same.
* The 12-month extension counts once, whatever the number of repairs (Art. 10(2a) "once");
  national extensions beyond 12 months are the parameter `repairExtension`.
* A second-hand shortening (Art. 10(6)) only applies when agreed and when the Member State has
  used the option; an agreed period longer than the national one has no shortening effect.
* For continuous digital supply, the applicable fixed period takes account of the contract
  duration, national period, any agreed second-hand reduction and qualifying repair. A
  second-hand agreement supplied for a digital defect is assumed to cover that component.
* Art. 24(2) limits the liability and proof tests to contracts concluded from 1 January 2022.
  The assessment assumes a consumer sale, the applicable expected lifespan and coherent
  findings about the same defect. Separate national procedural limitation rules are not modelled.
-/

namespace EuLaw.Consumer.Dir2019_771

open EuLaw.Time

/-! ## Conformity (Arts. 5 to 8) -/

/-- Art. 7(5): one particular departure from an objective requirement of Art. 7(1) or (3).
    Both findings concern this characteristic at the time the sales contract was concluded.
    See [Art. 7](https://eur-lex.europa.eu/eli/dir/2019/771/2026-07-31/eng#art_7). -/
structure ObjectiveDeviation where
  characteristic : String
  specificallyInformed : Bool
  expresslyAndSeparatelyAccepted : Bool
  deriving Repr, DecidableEq

/-- Art. 7(5): the consumer received specific information and expressly and separately
    accepted this deviation at the conclusion of the sales contract. -/
def ObjectiveDeviation.accepted (d : ObjectiveDeviation) : Bool :=
  d.specificallyInformed && d.expresslyAndSeparatelyAccepted

/-- Art. 7(1)(d),(2): one public statement about the goods, including advertising and
    labelling. The source must be the seller or an earlier link in the chain, including the
    producer, or someone speaking on their behalf. The exception findings are facts the
    seller has proved. An ordinary failure to notice a statement does not suffice. -/
structure PublicStatement where
  fromSellerOrEarlierLinkOrOnTheirBehalf : Bool := true
  sellerShowsUnaware : Bool := false
  sellerShowsCouldNotReasonablyKnow : Bool := false
  sellerShowsCorrectionByConclusion : Bool := false
  sellerShowsSameOrComparableManner : Bool := false
  sellerShowsPurchaseCouldNotBeInfluenced : Bool := false
  deriving Repr, DecidableEq

/-- Art. 7(1)(d),(2)(a)-(c): whether this statement must be taken into account when
    assessing the characteristics a consumer may reasonably expect, given the nature of the
    goods. Each of the three defences is sufficient independently. -/
def PublicStatement.bindsSeller (s : PublicStatement) : Bool :=
  s.fromSellerOrEarlierLinkOrOnTheirBehalf &&
    !((s.sellerShowsUnaware && s.sellerShowsCouldNotReasonablyKnow) ||
      (s.sellerShowsCorrectionByConclusion && s.sellerShowsSameOrComparableManner) ||
      s.sellerShowsPurchaseCouldNotBeInfluenced)

/-- Art. 7(1)(d),(2),(5): an observed shortfall from one characteristic that would be
    reasonably expected in light of the nature of the goods and the listed statements.
    Each listed statement supports this finding on the facts if binding. A statement that
    creates no such reasonable expectation supplies no basis for a shortfall.
    Record the specific acceptance here if the seller invokes Art. 7(5) for this same
    characteristic. -/
structure PublicStatementShortfall where
  departure : ObjectiveDeviation
  supportingStatements : List PublicStatement
  deriving Repr, DecidableEq

/-- Art. 7(1)(d),(2),(5): a shortfall on the basis of public statements defeats objective
    conformity when a supporting statement binds and the consumer did not validly accept
    the departure. Another, ordinary basis for expecting the same quality remains separate. -/
def PublicStatementShortfall.defeatsConformity (s : PublicStatementShortfall) : Bool :=
  s.supportingStatements.any PublicStatement.bindsSeller && !s.departure.accepted

/-- Art. 7(2): excusing a statement does not release the seller from a separate statement
    supporting the same unaccepted shortfall. -/
theorem binding_statement_still_counts (d : ObjectiveDeviation) (s : PublicStatement)
    (others : List PublicStatement) (binding : s.bindsSeller = true) (unaccepted : d.accepted = false) :
    (PublicStatementShortfall.mk d (s :: others)).defeatsConformity = true := by
  simp [PublicStatementShortfall.defeatsConformity, binding, unaccepted]

/-- Facts on the goods relevant to conformity. Record each particular deviation to be assessed
    under Art. 7(5) in `deviations`. The objective requirement flags describe the remaining
    characteristics. For example, an agreed scratch goes in the list and missing instructions
    can be recorded by setting `expectedAccessories` to false. Use `statementShortfalls`
    for particular departures assessed on the basis of a public statement, recording their
    acceptance there once. Both lists describe observed departures other than issues
    caused solely by qualifying non-installation of an update under Art. 7(4). -/
structure ConformityFacts where
  /-- Art. 6(a): description, type, quantity, quality, functionality, compatibility,
      interoperability and other features required by the contract. -/
  contractFeatures : Bool := true
  /-- Art. 6(b): fit for the particular purpose made known to and accepted by the seller. -/
  particularPurpose : Bool := true
  /-- Art. 6(c): accessories and instructions stipulated by the contract. -/
  contractAccessories : Bool := true
  /-- Art. 6(d): updates as stipulated by the contract. -/
  contractUpdates : Bool := true
  /-- Art. 7(1)(a): fit for the normal purposes of goods of the same type. -/
  normalPurpose : Bool := true
  /-- Art. 7(1)(b): corresponds to a sample or model shown to the consumer. -/
  sample : Bool := true
  /-- Art. 7(1)(c): accessories, packaging and instructions reasonably expected. -/
  expectedAccessories : Bool := true
  /-- Art. 7(1)(d) as amended by Directive 2024/1799: quantity, qualities and features,
      including durability, repairability, functionality, compatibility and security, normal
      for goods of the same type and reasonably expected given their nature, independently
      of any shortfalls recorded in the lists. -/
  normalQualities : Bool := true
  /-- Art. 7(3): the consumer is informed of and supplied with necessary updates (including
      security updates) throughout the applicable period. Its duration is a case input. -/
  necessaryUpdates : Bool := true
  /-- Art. 7(5): a separate record for each particular deviation, including deviations
      within the same objective requirement. -/
  deviations : List ObjectiveDeviation := []
  /-- Art. 7(4): any remaining lack of conformity is solely due to the consumer's failure
      to install an update in a reasonable time, after being informed of the update and the
      consequences, with adequate instructions. -/
  onlyUninstalledUpdate : Bool := false
  /-- Art. 8: incorrect installation by the seller, or by the consumer because of shortcomings
      in the instructions. -/
  incorrectInstallation : Bool := false
  /-- Art. 7(1)(d),(2),(5): actual shortfalls potentially supported by public statements. -/
  statementShortfalls : List PublicStatementShortfall := []
  deriving Repr, DecidableEq

/-- Art. 6: subjective requirements met. -/
def ConformityFacts.subjective (f : ConformityFacts) : Bool :=
  f.contractFeatures && f.particularPurpose && f.contractAccessories && f.contractUpdates

/-- Art. 7(1)-(5): check ordinary deviations and statement-based shortfalls separately. The remaining
    characteristics must meet the objective requirements, subject to the exclusion for a
    defect caused solely by the failure to install an update under Art. 7(4). -/
def ConformityFacts.objective (f : ConformityFacts) : Bool :=
  f.deviations.all ObjectiveDeviation.accepted &&
    !f.statementShortfalls.any PublicStatementShortfall.defeatsConformity &&
    (f.onlyUninstalledUpdate ||
      (f.normalPurpose && f.sample && f.expectedAccessories && f.normalQualities &&
        f.necessaryUpdates))

/-- Art. 5: the goods conform, Art. 8 counting incorrect installation as lack of conformity. -/
def ConformityFacts.conforms (f : ConformityFacts) : Bool :=
  f.subjective && f.objective && !f.incorrectInstallation

/-- Art. 7(5) only covers the objective requirements: a breach of the contract itself remains a
    lack of conformity, whatever the consumer accepted. -/
theorem subjective_breach_not_cured (f : ConformityFacts) (h : f.subjective = false) :
    f.conforms = false := by
  simp [ConformityFacts.conforms, h]

/-- Art. 7(5): adding a properly disclosed and accepted deviation leaves the assessment
    of every other characteristic in place, including another deviation of the same kind. -/
theorem accepted_deviation (f : ConformityFacts) (d : ObjectiveDeviation)
    (ha : d.accepted = true) :
    ({ f with deviations := d :: f.deviations }).conforms = f.conforms := by
  simp [ConformityFacts.conforms, ConformityFacts.subjective, ConformityFacts.objective, ha]

/-- Art. 8: incorrect installation attributable to the seller is a lack of conformity. -/
theorem installation_is_nonconformity (f : ConformityFacts) (h : f.incorrectInstallation = true) :
    f.conforms = false := by
  simp [ConformityFacts.conforms, h]

/-! ## National rules -/

/-- The choices a Member State makes within the Directive, with lengths in months. -/
structure NationalRules where
  /-- Art. 10(1), (3), (5): liability (or limitation) period from delivery; `none` for liability
      without a fixed time limit (expected lifespan). -/
  liability : Option Nat
  /-- Art. 11(1), (2): the presumption period, 12 or 24 months. -/
  presumption : Nat
  /-- Art. 12: notification duty, if any, in months from detection. -/
  notification : Option Nat := none
  /-- Art. 10(6): the minimum period that may be agreed for second-hand goods, if the option is
      used. -/
  secondHandMin : Option Nat := none
  /-- Art. 10(2a), (3): extension in the event of repair (12 months, or more). -/
  repairExtension : Nat := 12
  deriving Repr, DecidableEq

/-- Whether the national rules stay within the Directive, for contracts concluded before
    31 July 2026 (`afterRepairDirective = false`) or on or after it.
    * Art. 10(1), (3), (5): a fixed period is at least 24 months.
    * Art. 11(1), (2): the presumption is exactly 12 or 24 months (maximum harmonisation,
      Art. 4).
    * Art. 12: a notification period is at least 2 months.
    * Art. 10(6): a second-hand minimum is at least 12 months.
    * Art. 10(2a), (5a): with a fixed period, the repair extension is at least 12 months. -/
def NationalRules.lawful (r : NationalRules) (afterRepairDirective : Bool) : Bool :=
  (match r.liability with | some m => 24 ≤ m | none => true) &&
  (r.presumption == 12 || r.presumption == 24) &&
  (match r.notification with | some n => 2 ≤ n | none => true) &&
  (match r.secondHandMin with | some k => 12 ≤ k | none => true) &&
  (!afterRepairDirective || r.liability.isNone || 12 ≤ r.repairExtension)

/-- The rules of the Directive itself, with no option used: two years, one-year presumption. -/
def directiveMinimum : NationalRules := { liability := some 24, presumption := 12 }

/-! ## Contracts -/

/-- Day from which Directive 2024/1799 amends Directive 2019/771 (its Art. 21): contracts
    concluded on or after this day. -/
def repairDirectiveCutoff : Date := ⟨2026, 7, 31⟩

/-- Digital elements of the goods (Art. 2(5)(b), Art. 10(2)). -/
inductive DigitalElements where
  /-- No digital elements. -/
  | none
  /-- Single act of supply of the digital content or service. -/
  | singleSupply
  /-- Continuous supply over the given number of months. -/
  | continuous (months : Nat)
  deriving Repr, DecidableEq

/-- A consumer sales contract, as far as the legal guarantee is concerned. -/
structure Contract where
  concludedOn : Date
  deliveredOn : Date
  secondHand : Bool := false
  /-- Art. 10(6): a shorter period agreed for second-hand goods. -/
  agreedSecondHand : Option Nat := none
  digital : DigitalElements := .none
  /-- Art. 10(2a): repair has taken place as the remedy chosen under Art. 13(2). -/
  repaired : Bool := false
  deriving Repr

/-- Art. 21 of Directive 2024/1799: the amendments apply to this contract. -/
def Contract.amended (c : Contract) : Bool := decide (repairDirectiveCutoff ≤ c.concludedOn)

/-- Art. 10(6): the agreed period for second-hand goods, raised to the national minimum, if the
    Member State used the option and the parties agreed. -/
def secondHandAgreed (r : NationalRules) (c : Contract) : Option Nat :=
  if c.secondHand then
    match c.agreedSecondHand, r.secondHandMin with
    | some a, some k => some (max a k)
    | _, _ => none
  else none

/-- Art. 10(1), (3), (6): base liability period in months, before any repair extension.
    `none` means no fixed time limit. -/
def baseLiability (r : NationalRules) (c : Contract) : Option Nat :=
  r.liability.map fun m =>
    match secondHandAgreed r c with
    | some s => min m s
    | none => m

theorem secondHandAgreed_ge (r : NationalRules) (c : Contract) {s : Nat}
    (h : secondHandAgreed r c = some s) : ∃ k, r.secondHandMin = some k ∧ k ≤ s := by
  unfold secondHandAgreed at h
  split at h
  · split at h
    · rename_i a k _ hk
      cases h
      exact ⟨k, hk, Nat.le_max_right _ _⟩
    · cases h
  · cases h

theorem secondHandAgreed_none (r : NationalRules) (c : Contract)
    (hc : c.secondHand = false ∨ c.agreedSecondHand = none) : secondHandAgreed r c = none := by
  unfold secondHandAgreed
  rcases hc with hc | hc
  · simp [hc]
  · split
    · split
      · rename_i a k ha _; rw [hc] at ha; cases ha
      · rfl
    · rfl

/-- Art. 10(2a): extension in the event of repair, for contracts concluded on or after
    31 July 2026. -/
def extension (r : NationalRules) (c : Contract) : Nat :=
  if c.repaired && c.amended then r.repairExtension else 0

/-- Art. 10(1), (2a), (3), (6): liability period for the goods, in months from delivery. -/
def liabilityMonths (r : NationalRules) (c : Contract) : Option Nat :=
  (baseLiability r c).map (· + extension r c)

/-- Art. 10(2), (2a), (3), (6): for continuous digital supply, take the longer of the
    ordinary national period and the promised supply period. A valid second-hand agreement
    can shorten this period; a qualifying repair extends the resulting fixed period. -/
def digitalLiabilityMonths (r : NationalRules) (c : Contract) : Option Nat :=
  match c.digital with
  | .continuous d => liabilityMonths { r with liability := r.liability.map (max d) } c
  | _ => liabilityMonths r c

/-- Art. 10(1), (2): the component affected and the facts established about this defect.
    The ordinary goods assessment assumes a defect existing at delivery unless specified.
    For continuous digital supply, an independently established occurrence may qualify even
    when the consumer discovers the defect later. -/
structure DefectFacts where
  digitalDefect : Bool := false
  existedAtDelivery : Bool := true
  occurredOn : Option Date := none
  deriving Repr

/-- Art. 24(2): this Directive applies to sales contracts concluded from 1 January 2022. -/
def salesApplicationDate : Date := ⟨2022, 1, 1⟩

/-- Arts. 10, 11 and 24(2): the inclusive window from delivery for an in-scope contract,
    with no upper time limit where the
    national rules use the expected lifespan instead of a fixed period. -/
private def withinMonthsOfDelivery (c : Contract) (months : Option Nat) (d : Date) : Bool :=
  decide (salesApplicationDate ≤ c.concludedOn ∧ c.deliveredOn ≤ d) &&
    months.all (fun m => decide (d ≤ c.deliveredOn.addMonths m))

/-- Art. 10(1), (2): liability for an established lack of conformity. For a continuously
    supplied digital element, either occurrence or manifestation in its own liability period
    suffices. For the physical good or a single digital supply, the defect must exist at
    delivery and become apparent within the goods period. National procedural time bars under
    Art. 10(4) and (5), and the independent update obligation under Art. 7(3), are separate.
    The duration of a liability period does not itself promise supply after the contract ends. -/
def sellerLiable (r : NationalRules) (c : Contract) (apparentOn : Date)
    (defect : DefectFacts := {}) : Bool :=
  match c.digital, defect.digitalDefect with
  | .continuous _, true =>
      let within := withinMonthsOfDelivery c (digitalLiabilityMonths r c)
      within apparentOn || defect.occurredOn.any (fun d => decide (d ≤ apparentOn) && within d)
  | _, _ => defect.existedAtDelivery && withinMonthsOfDelivery c (liabilityMonths r c) apparentOn

/-- Art. 11(1), (2): the period during which a lack of conformity is presumed to have
    existed at delivery, assuming the presumption is compatible and unrebutted. Art. 11(3):
    for continuous digital supply, this instead assigns the burden of showing conformity
    during the period under Art. 10(2). Only manifestation triggers this allocation. -/
def presumedAtDelivery (r : NationalRules) (c : Contract) (apparentOn : Date)
    (digitalDefect : Bool := false) : Bool :=
  match c.digital, digitalDefect with
  | .continuous d, true => withinMonthsOfDelivery c (some (max 24 d)) apparentOn
  | _, _ => withinMonthsOfDelivery c (some r.presumption) apparentOn

/-- Art. 12: a notification sent on `notifiedOn` for a lack detected on `detectedOn` keeps the
    consumer's rights. -/
def notifiedInTime (r : NationalRules) (detectedOn notifiedOn : Date) : Bool :=
  match r.notification with
  | some n => decide (notifiedOn ≤ detectedOn.addMonths n)
  | none => true

/-! ## Theorems on periods -/

/-- Art. 10(1), (3), (5): under lawful national rules, the liability period for goods that are
    not second-hand goods with an agreed shorter period is at least two years. -/
theorem liability_ge_two_years (r : NationalRules) (b : Bool) (hl : r.lawful b = true)
    (c : Contract) (hc : c.secondHand = false ∨ c.agreedSecondHand = none) {m : Nat}
    (hm : liabilityMonths r c = some m) : 24 ≤ m := by
  unfold liabilityMonths baseLiability at hm
  rw [secondHandAgreed_none r c hc] at hm
  unfold NationalRules.lawful at hl
  cases hr : r.liability with
  | none => simp [hr] at hm
  | some n =>
    rw [hr] at hl hm
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hl
    simp only [Option.map_some, Option.some.injEq] at hm
    omega

/-- Art. 10(6): even for second-hand goods with an agreed shorter period, the liability period
    under lawful rules is at least one year. -/
theorem liability_ge_one_year (r : NationalRules) (b : Bool) (hl : r.lawful b = true)
    (c : Contract) {m : Nat} (hm : liabilityMonths r c = some m) : 12 ≤ m := by
  unfold liabilityMonths baseLiability at hm
  unfold NationalRules.lawful at hl
  cases hr : r.liability with
  | none => simp [hr] at hm
  | some n =>
    rw [hr] at hl hm
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hl
    cases hs : secondHandAgreed r c with
    | none =>
      simp only [hs, Option.map_some, Option.some.injEq] at hm
      omega
    | some s =>
      obtain ⟨k, hk, hks⟩ := secondHandAgreed_ge r c hs
      rw [hk] at hl
      simp only [hs, Option.map_some, Option.some.injEq] at hm
      simp only [decide_eq_true_eq] at hl
      omega

/-- Under the Directive's own rules (no option used), the period is exactly two years for a
    contract without repair. -/
theorem directive_two_years (c : Contract) (h : c.repaired = false) :
    liabilityMonths directiveMinimum c = some 24 := by
  have : secondHandAgreed directiveMinimum c = none := by
    unfold secondHandAgreed; split
    · split
      · rename_i k hk; cases hk
      · rfl
    · rfl
  simp only [liabilityMonths, baseLiability, this]
  simp [directiveMinimum, extension, h]

/-- Art. 10(2a): repair, for a contract concluded on or after 31 July 2026, extends a fixed
    period by the national extension, at least 12 months under lawful rules. -/
theorem repair_extends (r : NationalRules) (hl : r.lawful true = true) (c : Contract)
    (hrep : c.repaired = true) (ham : c.amended = true) {m : Nat}
    (hm : baseLiability r c = some m) :
    ∃ m', liabilityMonths r c = some m' ∧ m + 12 ≤ m' := by
  refine ⟨m + r.repairExtension, ?_, ?_⟩
  · simp [liabilityMonths, hm, extension, hrep, ham]
  · have hfix : r.liability.isSome = true := by
      unfold baseLiability at hm
      cases hr : r.liability with
      | none => rw [hr] at hm; simp at hm
      | some _ => rfl
    unfold NationalRules.lawful at hl
    have : r.liability.isNone = false := by
      cases hr : r.liability <;> simp_all
    simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_true, Bool.false_eq_true,
      false_or, this, decide_eq_true_eq] at hl
    omega

/-- Repair after 31 July 2026, with a fixed period and lawful rules, gives at least three years
    for goods that are not second-hand goods with an agreed shorter period. -/
theorem repaired_three_years (r : NationalRules) (hl : r.lawful true = true) (c : Contract)
    (hc : c.secondHand = false ∨ c.agreedSecondHand = none) (hrep : c.repaired = true)
    (ham : c.amended = true) {m : Nat} (hm : liabilityMonths r c = some m) : 36 ≤ m := by
  unfold liabilityMonths baseLiability at hm
  rw [secondHandAgreed_none r c hc] at hm
  unfold NationalRules.lawful at hl
  cases hr : r.liability with
  | none => simp [hr] at hm
  | some n =>
    rw [hr] at hl hm
    simp only [extension, hrep, ham, Bool.and_self, ite_true, Option.map_some,
      Option.some.injEq] at hm
    simp only [Bool.and_eq_true, decide_eq_true_eq, Option.isNone_some, Bool.not_true,
      Bool.false_or] at hl
    omega

/-- Art. 21 of Directive 2024/1799: a contract concluded before 31 July 2026 gets no extension,
    whatever the national rules. -/
theorem no_extension_before_cutoff (r : NationalRules) (c : Contract) (h : c.amended = false) :
    liabilityMonths r c = baseLiability r c := by
  simp [liabilityMonths, extension, h]

/-- Repair never shortens the period. -/
theorem repair_never_shortens (r : NationalRules) (c : Contract) {m m' : Nat}
    (h1 : liabilityMonths r { c with repaired := false } = some m)
    (h2 : liabilityMonths r { c with repaired := true } = some m') : m ≤ m' := by
  have hb : baseLiability r { c with repaired := true } = baseLiability r { c with repaired := false } :=
    rfl
  unfold liabilityMonths at h1 h2
  rw [hb] at h2
  cases hx : baseLiability r { c with repaired := false } with
  | none => rw [hx] at h1; cases h1
  | some n =>
    rw [hx] at h1 h2
    simp only [Option.map_some, Option.some.injEq] at h1 h2
    have : extension r { c with repaired := false } = 0 := by simp [extension]
    omega

/-- Art. 10(2), (2a), (3), (6): in the absence of an agreed second-hand reduction, a
    qualifying repair extends the longer of the promised digital supply and national period. -/
theorem digital_covers_supply (r : NationalRules) (c : Contract) (d n : Nat)
    (hd : c.digital = .continuous d) (hn : r.liability = some n)
    (hs : secondHandAgreed r c = none) :
    digitalLiabilityMonths r c = some (max d n + extension r c) := by
  simp only [digitalLiabilityMonths, hd, liabilityMonths, baseLiability, hn, Option.map_some]
  change some ((match secondHandAgreed r c with
    | some s => min (max d n) s | none => max d n) + extension r c) = _
  rw [hs]

/-- Art. 11: under lawful rules the presumption lasts one or two years. -/
theorem presumption_one_or_two_years (r : NationalRules) (b : Bool) (hl : r.lawful b = true) :
    r.presumption = 12 ∨ r.presumption = 24 := by
  unfold NationalRules.lawful at hl
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hl
  exact hl.1.1.1.2

/-- Art. 12: whatever the national rules, notifying on the day of detection always keeps the rights. -/
theorem notify_same_day (r : NationalRules) (d : Date)
    (hd : d.Valid) : notifiedInTime r d d = true := by
  unfold notifiedInTime
  split
  · exact decide_eq_true (Date.toDays_le_addMonths hd _)
  · rfl

/-- Art. 10(1), (3): in a lifespan regime, an established defect of the goods existing at
    delivery may become apparent on any day from delivery, subject to the expected lifespan. -/
theorem lifespan_always_liable (r : NationalRules) (c : Contract) (hr : r.liability = none)
    (d : Date) (hd : c.deliveredOn ≤ d) (hc : salesApplicationDate ≤ c.concludedOn) :
    sellerLiable r c d = true := by
  cases h : c.digital <;> simp [sellerLiable, h, withinMonthsOfDelivery, liabilityMonths,
    baseLiability, hr, hd, hc]

/-! ## Remedies (Art. 13) -/

/-- The two ways to bring goods into conformity (Art. 13(2)). -/
inductive Cure where
  | repair
  | replacement
  deriving Repr, DecidableEq

/-- Facts after a lack of conformity was notified to the seller. -/
structure RemedyFacts where
  /-- Art. 13(2): the consumer's choice. -/
  choice : Cure
  /-- Art. 13(2): the chosen remedy is impossible or disproportionate compared to the other. -/
  choiceUnavailable : Bool := false
  /-- Art. 13(3): both remedies are impossible or disproportionate. -/
  bothUnavailable : Bool := false
  /-- Art. 13(3): the seller refused to bring the goods into conformity. -/
  sellerRefused : Bool := false
  /-- Art. 13(4)(a): the seller has not completed repair or replacement in accordance with
      Art. 14(1) to (3) (reasonable time, free of charge, no significant inconvenience). -/
  notCompleted : Bool := false
  /-- Art. 13(4)(b): a lack of conformity appears despite the seller's attempt. -/
  reappeared : Bool := false
  /-- Art. 13(4)(c): the lack is serious enough to justify immediate price reduction or
      termination. -/
  serious : Bool := false
  /-- Art. 13(4)(d): the seller declared, or it is clear, that it will not cure within a
      reasonable time or without significant inconvenience. -/
  sellerWillNot : Bool := false
  /-- Art. 13(5): the lack of conformity is only minor (burden on the seller). -/
  minor : Bool := false
  deriving Repr, DecidableEq

/-- Art. 13(2): the remedy used to bring the goods into conformity: the consumer's choice,
    unless impossible or disproportionate, then the other one; none if both are unavailable. -/
def cure (f : RemedyFacts) : Option Cure :=
  if f.bothUnavailable then none
  else if f.choiceUnavailable then
    some (match f.choice with | .repair => .replacement | .replacement => .repair)
  else some f.choice

/-- Art. 13(3) and (4)(a): the seller lawfully refused, or failed to complete the cure. -/
def groundA (f : RemedyFacts) : Bool := (f.sellerRefused && f.bothUnavailable) || f.notCompleted

/-- Art. 13(4): one of the grounds for the second tier of remedies. -/
def secondTier (f : RemedyFacts) : Bool :=
  groundA f || f.reappeared || f.serious || f.sellerWillNot

/-- Art. 13(4), Art. 15: price reduction. -/
def priceReduction (f : RemedyFacts) : Bool := secondTier f

/-- Art. 13(4), (5), Art. 16: termination, never for a minor lack of conformity. -/
def termination (f : RemedyFacts) : Bool := secondTier f && !f.minor

/-- Art. 13(2a): before providing the cure under a contract concluded on or after
    31 July 2026, the seller must inform the consumer of the choice between repair and
    replacement and of the extension of Art. 10(2a). -/
def mustInformOfChoice (c : Contract) : Bool := c.amended

/-- Art. 13(4), (5): termination is only ever available when repair or replacement was refused,
    not completed or failed, or when the seller will not cure, or the lack is serious. -/
theorem termination_requires_ground (f : RemedyFacts) (h : termination f = true) :
    groundA f = true ∨ f.reappeared = true ∨ f.serious = true ∨ f.sellerWillNot = true := by
  simp only [termination, secondTier, Bool.and_eq_true, Bool.or_eq_true] at h
  rcases h.1 with ((h | h) | h) | h <;> simp [h]

/-- Termination before any attempt to cure: unless the lack is serious (Art. 13(4)(c)) or the
    seller will not cure (13(4)(d)), the consumer cannot terminate while the seller has not yet
    had the chance to repair or replace. -/
theorem no_termination_before_attempt (f : RemedyFacts) (hr : f.sellerRefused = false)
    (hn : f.notCompleted = false) (ha : f.reappeared = false) (hs : f.serious = false)
    (hw : f.sellerWillNot = false) : termination f = false ∧ priceReduction f = false := by
  simp [termination, priceReduction, secondTier, groundA, hr, hn, ha, hs, hw]

/-- Art. 13(5): never termination for a minor lack of conformity. -/
theorem minor_no_termination (f : RemedyFacts) (h : f.minor = true) : termination f = false := by
  simp [termination, h]

/-- A minor lack still allows price reduction when a ground of Art. 13(4) exists. -/
theorem minor_price_reduction (f : RemedyFacts) (h : secondTier f = true) :
    priceReduction f = true := h

/-- Termination always implies price reduction would be available too (same grounds). -/
theorem termination_implies_reduction (f : RemedyFacts) (h : termination f = true) :
    priceReduction f = true := by
  simp only [termination, Bool.and_eq_true] at h
  exact h.1

/-- Art. 13(2): when the chosen remedy is available, it is the one used: the consumer chooses
    repair, gets repair. -/
theorem consumer_choice_respected (f : RemedyFacts) (hb : f.bothUnavailable = false)
    (hc : f.choiceUnavailable = false) : cure f = some f.choice := by
  simp [cure, hb, hc]

/-- Art. 13(3), (4)(a): when both cures are impossible or disproportionate and the seller
    refuses, price reduction is available. -/
theorem refusal_opens_second_tier (f : RemedyFacts) (hb : f.bothUnavailable = true)
    (hr : f.sellerRefused = true) : priceReduction f = true := by
  simp [priceReduction, secondTier, groundA, hb, hr]

end EuLaw.Consumer.Dir2019_771
