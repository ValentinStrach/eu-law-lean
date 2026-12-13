import EuLawLean.Time.Calendar

/-!
# Asset recovery and confiscation: Directive (EU) 2024/1260

Source: Directive (EU) 2024/1260 of the European Parliament and of the Council of 24 April 2024
on asset recovery and confiscation, OJ L, 2024/1260, 2.5.2024, ELI
<http://data.europa.eu/eli/dir/2024/1260/oj>, original text 32024L1260 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: minimum rules on tracing, identification, freezing, confiscation and management of
  property.
* Art. 2(4): the tracing and identification provisions apply to all offences punishable by
  deprivation of liberty of at least one year.
* Art. 12: confiscation after a final conviction, which may be in absentia, of
  instrumentalities and proceeds or of corresponding property.
* Art. 14: extended confiscation where the offence may give economic benefit, the court is
  satisfied that the property derives from criminal conduct, and the offence carries at least
  four years; a value disproportionate to lawful income is relevant evidence.
* Art. 15: non-conviction-based confiscation after proceedings could not continue because of
  illness, absconding, death, or a limitation period below 15 years that expired after
  initiation; limited to cases of substantial economic benefit and a court finding.
* Art. 16: confiscation of unexplained wealth linked to a criminal organisation, only where
  Arts. 12 to 15 cannot be applied, with a substantial economic benefit and a court finding;
  bona fide third parties are protected; prior freezing optional.
* Art. 33: transposition by 23 November 2026.
* Art. 37: entry into force on the twentieth day following publication (OJ, 2 May 2024, so
  22 May 2024).

Assumptions:
* The court's findings, the value of the property and the lawful income are inputs.
* The offences are those listed in Art. 2(1) to (3); the scope list is not transcribed.

Not modelled: asset-tracing investigations (Art. 4), asset recovery offices and access to
information (Arts. 5 to 10), freezing (Art. 11), confiscation from third parties and execution
(Arts. 13, 17), victims (Art. 18), further use (Art. 19), asset management and offices
(Arts. 20 to 22), information and remedies (Arts. 23, 24), national strategy and resources
(Arts. 25, 26), statistics and cooperation (Arts. 27 to 31), designated authorities (Art. 32),
reporting (Art. 34), relation with other instruments (Art. 35), replacement of the Joint Action
(Art. 36) and addressees (Art. 38).
-/

namespace EuLaw.CriminalProcedure.AssetRecovery

open EuLaw.Time

/-! ## Scope and tracing (Arts. 1 and 2) -/

/-- Art. 1: the measures covered. -/
inductive Measure where
  | tracing
  | freezing
  | confiscation
  | management
  deriving DecidableEq, Repr

/-- Art. 1: the four measures. -/
def measures : List Measure := [.tracing, .freezing, .confiscation, .management]

/-- Art. 1: four measures. -/
theorem measures_length : measures.length = 4 := rfl

/-- Art. 2(4): the tracing provisions apply from one year of imprisonment. -/
def tracingApplies (maxSentenceMonths : Nat) : Bool :=
  decide (12 ≤ maxSentenceMonths)

/-- Art. 2(4): exactly one year is enough. -/
theorem tracing_at_one_year : tracingApplies 12 = true := by decide

/-- Art. 2(4): less than one year is not. -/
theorem tracing_below_one_year : tracingApplies 11 = false := by decide

/-! ## Confiscation (Arts. 12, 14, 15 and 16) -/

/-- Art. 12(1): confiscation requires a conviction, which may be in absentia, that has become
    final. -/
def confiscationPossible (convicted inAbsentia final : Bool) : Bool :=
  (convicted || inAbsentia) && final

/-- Art. 12: no confiscation without a final decision. -/
theorem no_confiscation_without_final (a b : Bool) :
    confiscationPossible a b false = false := by
  cases a <;> cases b <;> rfl

/-- Art. 14: extended confiscation. -/
structure ExtendedCase where
  offenceMayGiveBenefit : Bool
  courtSatisfiedCriminalConduct : Bool
  maxSentenceMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 14(1) and (3): the three conditions of extended confiscation. -/
def extendedConfiscation (c : ExtendedCase) : Bool :=
  c.offenceMayGiveBenefit && c.courtSatisfiedCriminalConduct && decide (48 ≤ c.maxSentenceMonths)

/-- Art. 14(3): under four years, no extended confiscation. -/
theorem extended_needs_four_years (a b : Bool) :
    extendedConfiscation ⟨a, b, 47⟩ = false := by
  cases a <;> cases b <;> rfl

/-- Art. 14(2): a value disproportionate to lawful income is evidence of criminal origin. -/
def disproportionate (value lawfulIncome : Nat) : Bool :=
  decide (lawfulIncome < value)

/-- Art. 14(2): the disproportion is evidence, not a condition, but it is recognised. -/
theorem disproportionate_recognised : disproportionate 100 10 = true := by decide

/-- Art. 15(1): the circumstances in which proceedings could not continue. -/
inductive NonConvictionGround where
  | illness
  | absconding
  | death
  | limitationExpired
  deriving DecidableEq, Repr

/-- Art. 15(1): the four circumstances (a) to (d). -/
def nonConvictionGrounds : List NonConvictionGround :=
  [.illness, .absconding, .death, .limitationExpired]

/-- Art. 15(1): four circumstances. -/
theorem nonConvictionGrounds_length : nonConvictionGrounds.length = 4 := rfl

/-- Art. 15(1) and (2): non-conviction-based confiscation needs a ground, a substantial
    economic benefit and a court finding. -/
def nonConvictionConfiscation (ground : Option NonConvictionGround)
    (substantialBenefit courtSatisfied : Bool) : Bool :=
  ground.isSome && substantialBenefit && courtSatisfied

/-- Art. 15: without one of the circumstances, no non-conviction-based confiscation. -/
theorem non_conviction_needs_ground (a b : Bool) :
    nonConvictionConfiscation none a b = false := by
  cases a <;> cases b <;> rfl

/-- Art. 16: the facts of a confiscation of unexplained wealth. -/
structure WealthCase where
  otherMeasuresUnavailable : Bool
  criminalOrganisation : Bool
  substantialBenefit : Bool
  courtSatisfied : Bool
  derivesFromCriminalConduct : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): the conditions of the confiscation of unexplained wealth. -/
def unexplainedWealthConfiscation (c : WealthCase) : Bool :=
  c.otherMeasuresUnavailable && c.criminalOrganisation && c.substantialBenefit &&
    c.courtSatisfied && c.derivesFromCriminalConduct

/-- Art. 16(1): it applies only where Arts. 12 to 15 cannot be applied. -/
theorem wealth_is_subsidiary (c : WealthCase) (h : c.otherMeasuresUnavailable = false) :
    unexplainedWealthConfiscation c = false := by
  simp [unexplainedWealthConfiscation, h]

/-- Art. 16(2): the factors taken into account. -/
inductive WealthFactor where
  | disproportionateToIncome
  | noPlausibleLicitSource
  | connectedToOrganisation
  deriving DecidableEq, Repr

/-- Art. 16(2): the three factors (a) to (c). -/
def wealthFactors : List WealthFactor :=
  [.disproportionateToIncome, .noPlausibleLicitSource, .connectedToOrganisation]

/-- Art. 16(2): three factors. -/
theorem wealthFactors_length : wealthFactors.length = 3 := rfl

/-- Art. 16(3): the rights of bona fide third parties are not prejudiced. -/
def thirdPartyProtected (bonaFide : Bool) : Bool :=
  bonaFide

/-- Art. 16(3): a bona fide third party is protected. -/
theorem bona_fide_protected : thirdPartyProtected true = true := rfl

/-! ## Transposition and entry into force (Arts. 33 and 37) -/

/-- Art. 33(1): transposition by 23 November 2026. -/
def transpositionDate : Date := ⟨2026, 11, 23⟩

/-- Art. 34(1): Commission report by 24 November 2028. -/
def reportDate : Date := ⟨2028, 11, 24⟩

/-- OJ publication on 2 May 2024. -/
def published : Date := ⟨2024, 5, 2⟩

/-- Art. 37: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 37: 22 May 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 22⟩ := by decide

/-- Arts. 33, 34 and 37: entry into force, transposition and report are in order. -/
theorem dates_ordered : entryIntoForce < transpositionDate ∧
    transpositionDate < reportDate := by decide

end EuLaw.CriminalProcedure.AssetRecovery
