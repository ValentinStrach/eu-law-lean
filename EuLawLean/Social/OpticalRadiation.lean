import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2006/25/EC: artificial optical radiation

Source: Directive 2006/25/EC of the European Parliament and of the Council of 5 April 2006 on the
minimum health and safety requirements regarding the exposure of workers to risks arising from
physical agents (artificial optical radiation), OJ L 114, 27.4.2006, p. 38, ELI
<http://data.europa.eu/eli/dir/2006/25/oj>, consolidated version of 26 July 2019
(`02006L0025-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02006L0025-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).
* Art. 14: transposition by 27 April 2010, exactly 48 months after the OJ of 27 April 2006.

## Provisions modelled

* Art. 3(1): the Directive's limit values do not concern natural sources of optical radiation,
  proved in both directions.
* Art. 3(1), (2): the split between the non-coherent radiation limit values of Annex I and the
  laser radiation limit values of Annex II, the two annexes proved distinct.
* Art. 14a: the Mayotte derogation of France until 31 December 2017, that day included and the
  next excluded, and the matters which cannot be derogated, the general principles of Directive
  89/391/EEC and the obligations of Art. 5(1), proved not derogable while a specific
  requirement is.
* Art. 14: transposition by 27 April 2010, proved to be exactly 48 months after publication.
* Art. 15: entry into force on the publication day itself, by the `.dayOfPublication` rule,
  proved before the transposition deadline.

## Assumptions and readings

* The limit-value tables of Annexes I and II are data of physical quantities, not modelled;
  only the partition of the two regimes is.
* The derogation matters are modelled as a two-member classification, general principles
  against specific requirements.
-/

namespace EuLaw.Social.OpticalRadiation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: scope and limit values -/

/-- Art. 3(1): natural sources of optical radiation are outside the limit values. -/
def applies (naturalSource : Bool) : Bool :=
  !naturalSource

/-- An artificial source is covered. -/
theorem artificial_covered : applies false = true := rfl

/-- A natural source is not. -/
theorem natural_not_covered : applies true = false := rfl

/-- The two kinds of radiation of Art. 3. -/
inductive Radiation where
  | nonCoherent
  | laser
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): Annex I for non-coherent radiation, Annex II for lasers. -/
def annexFor : Radiation → Nat
  | .nonCoherent => 1
  | .laser => 2

/-- The two regimes have different annexes. -/
theorem annexes_distinct : annexFor .nonCoherent ≠ annexFor .laser := by decide

/-! ## Art. 14a: the Mayotte derogation -/

/-- Art. 14a: France may derogate for Mayotte until 31 December 2017. -/
def mayotteDerogationEnd : Date := ⟨2017, 12, 31⟩

/-- Art. 14a: the derogation is available up to that date. -/
def mayotteDerogation (d : Date) : Bool :=
  decide (d ≤ mayotteDerogationEnd)

/-- The last day counts. -/
theorem mayotte_last_day : mayotteDerogation ⟨2017, 12, 31⟩ = true := by decide

/-- The day after does not. -/
theorem mayotte_day_after : mayotteDerogation ⟨2018, 1, 1⟩ = false := by decide

/-- The matters Art. 14a distinguishes. -/
inductive Matter where
  | generalPrinciples
  | specificRequirement
  deriving DecidableEq, Repr

/-- Art. 14a(1): the general principles and the Art. 5(1) obligations are not covered by the
    derogation, specific requirements are. -/
def derogable : Matter → Bool
  | .generalPrinciples => false
  | .specificRequirement => true

/-- The general principles cannot be derogated from. -/
theorem general_principles_not_derogable : derogable .generalPrinciples = false := rfl

/-- A specific requirement can. -/
theorem specific_derogable : derogable .specificRequirement = true := rfl

/-! ## Arts. 14 and 15: dates -/

/-- OJ L 114 of 27 April 2006. -/
def publication : Date := ⟨2006, 4, 27⟩

/-- Art. 14(1): transposition by 27 April 2010. -/
def transpositionDeadline : Date := ⟨2010, 4, 27⟩

/-- Exactly four years after publication (48 months). -/
theorem transposition_four_years :
    transpositionDeadline = publication.addMonths 48 := by decide

/-- Art. 15: entry into force on the publication day itself. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The publication-day rule returns the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Directive entered into force on 27 April 2006. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2006, 4, 27⟩ := rfl

/-- Entry precedes the transposition deadline. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by decide

end EuLaw.Social.OpticalRadiation
