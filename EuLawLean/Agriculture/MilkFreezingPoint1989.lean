import EuLawLean.Time.Calendar

/-!
# Council Directive 89/384/EEC: freezing point checks of untreated milk

Source: Council Directive 89/384/EEC of 20 June 1989 establishing the detailed procedures for
carrying out checks to ensure that the freezing point of untreated milk laid down in Annex A of
Directive 85/397/EEC is complied with, OJ L 181, 28.6.1989, p. 50,
<https://eur-lex.europa.eu/eli/dir/1989/384/oj>, text of CELEX 31989L0384 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31989L0384>) on 18 December 2026. The act was never
consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1), first subparagraph: the untreated milk of each holding is checked regularly by
  random sampling; where one holding delivers directly to a treatment establishment the samples
  are taken at collection from the holding, otherwise (milk of several holdings) when the
  untreated milk enters the treatment establishment or the collection or standardisation
  centre, with spot checks on the holdings.
* Art. 1(1), third subparagraph: an authentic sample represents one completely supervised
  morning or evening milking beginning not less than 11 hours and not more than 13 hours after
  the previous milking.
* Art. 1(1), second subparagraph: a suspected addition of water leads the competent authority to
  take an authentic sample on the holding.
* Art. 1(1), fourth subparagraph: where the Chapter VI, point D standard is exceeded, samples
  are taken at all holdings that took part in the collection, with authentic samples if
  necessary.
* Art. 1(2): if the check refutes the suspicion of added water, the untreated milk may be used
  for producing heat-treated milk.
* Art. 2: Member States bring the necessary provisions into force no later than 1 July 1990,
  which is later than the adoption date of 20 June 1989.
* Art. 3: the Directive is addressed to the Member States (recorded; it adds no rule of its
  own to model).

Assumptions and readings:
* Art. 1(1), third subparagraph: the interval is read inclusively, 11 and 13 hours both being
  accepted, as "not less than ... or more than" states two closed bounds.
* The "standard exceeded" case is modelled as a separate check outcome, since Art. 1(1) treats
  it apart from the suspicion of added water (different consequence: all holdings sampled).
* No quantity of milk, sampling frequency or analytical method is modelled: the Directive sets
  none of them (the freezing-point method and the standard are in Directive 85/397/EEC).
-/

namespace EuLaw.Agriculture.MilkFreezingPoint

open EuLaw.Time

/-! ## Art. 1(1): where the sample is taken -/

/-- The places Art. 1(1) names for taking the sample of untreated milk. -/
inductive SampleStage where
  | collectionFromHolding
  | establishmentEntry
  deriving DecidableEq, Repr

/-- Art. 1(1), first subparagraph: a single holding delivering directly to a treatment
establishment is sampled at collection; otherwise the sample is taken on entry to the
establishment or the collection or standardisation centre. -/
def sampleStage (deliversDirectly : Bool) : SampleStage :=
  if deliversDirectly then .collectionFromHolding else .establishmentEntry

/-- Direct delivery is exactly the case sampled at collection. -/
theorem direct_stage_exclusive (b : Bool) :
    (sampleStage b == .collectionFromHolding) = b := by
  cases b <;> rfl

/-- Several holdings delivering together are sampled on entry, not at collection. -/
theorem several_holdings_stage :
    sampleStage false = .establishmentEntry := rfl

/-! ## Art. 1(1): the authentic sample -/

/-- Art. 1(1), third subparagraph: an authentic sample spans one fully supervised milking that
begins not less than 11 hours and not more than 13 hours after the previous milking. -/
def authenticSampleWindow (hoursSincePreviousMilking : Nat) : Bool :=
  decide (11 ≤ hoursSincePreviousMilking ∧ hoursSincePreviousMilking ≤ 13)

/-- The accepted interval is exactly the closed band from 11 to 13 hours. -/
theorem window_iff (h : Nat) :
    authenticSampleWindow h = true ↔ 11 ≤ h ∧ h ≤ 13 := by
  simp [authenticSampleWindow, decide_eq_true_eq]

theorem ten_hours_refused : authenticSampleWindow 10 = false := by decide

theorem eleven_hours_accepted : authenticSampleWindow 11 = true := by decide

theorem thirteen_hours_accepted : authenticSampleWindow 13 = true := by decide

theorem fourteen_hours_refused : authenticSampleWindow 14 = false := by decide

/-! ## Art. 1(1) and 1(2): what a check outcome requires -/

/-- The outcomes Art. 1 distinguishes after a check. -/
inductive CheckOutcome where
  | suspectWater
  | standardExceeded
  | refuted
  deriving DecidableEq, Repr

/-- The consequence Art. 1 attaches to each outcome. -/
inductive Action where
  | authenticSampleOnHolding
  | sampleAllHoldings
  | mayUseForHeatTreatedMilk
  deriving DecidableEq, Repr

/-- Art. 1(1), second and fourth subparagraphs, and Art. 1(2). -/
def actionFor : CheckOutcome → Action
  | .suspectWater => .authenticSampleOnHolding
  | .standardExceeded => .sampleAllHoldings
  | .refuted => .mayUseForHeatTreatedMilk

/-- Milk may be used for heat-treated milk production only when the suspicion was refuted
(Art. 1(2)). -/
theorem may_use_iff_refuted (o : CheckOutcome) :
    (actionFor o == .mayUseForHeatTreatedMilk) = (o == .refuted) := by
  cases o <;> rfl

/-- A suspected addition of water requires an authentic sample on the holding. -/
theorem suspicion_requires_authentic_sample :
    actionFor .suspectWater = .authenticSampleOnHolding := rfl

/-- Exceeding the standard requires samples at all holdings of the collection, a different
consequence from a mere suspicion. -/
theorem exceeded_samples_all_holdings :
    actionFor .standardExceeded = .sampleAllHoldings := rfl

/-! ## Art. 2: transposition deadline -/

/-- Adoption date, from the header of the text ("Done at Luxembourg, 20 June 1989"). -/
def adoptionDate : Date := ⟨1989, 6, 20⟩

/-- Art. 2: the deadline for bringing the transposing provisions into force. -/
def transpositionDeadline : Date := ⟨1990, 7, 1⟩

/-- The deadline is later than the adoption of the Directive. -/
theorem deadline_after_adoption : adoptionDate.toDays < transpositionDeadline.toDays := by
  decide

end EuLaw.Agriculture.MilkFreezingPoint
