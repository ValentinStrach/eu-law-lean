import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Simulants for migration testing of plastic food contact materials: Directive 85/572/EEC

Source: Council Directive 85/572/EEC of 19 December 1985 laying down the list of simulants to
be used for testing migration of constituents of plastic materials and articles intended to
come into contact with foodstuffs, OJ L 372, 31.12.1985, p. 14, CELEX 31985L0572, ELI
<https://eur-lex.europa.eu/eli/dir/1985/572/oj>, consolidated version 01985L0572-20121231
(amended by Commission Directive 2012/39/EU), retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: under Art. 2(3) of Directive 82/711/EEC, the simulants and their concentration for
  a single foodstuff or a specific group of foodstuffs are those of the Annex.
* The Annex, as replaced by Commission Directive 2012/39/EU: the food simulants are set out
  in point 3 of Annex III to Commission Regulation (EU) No 10/2011 (the list itself is no
  longer in this Directive).
* Art. 2: a list of authorised substances or materials may lay down different migration
  testing procedures for particular constituents where this is appropriate.
* Art. 3: adaptations of the Annex follow the committee procedure (Art. 10 of Directive
  76/893/EEC, now Regulation 182/2011).
* Art. 4: the Member States transpose at the latest when they implement Directive
  82/711/EEC.
* Art. 5: the Directive is addressed to the Member States.

Assumptions:
- The Annex is a cross-reference after the 2012 amendment: the simulant table of Regulation
  10/2011 is not reproduced or modelled.
- "Appropriate" in Art. 2 is a Boolean.

Not modelled: the simulant table of Regulation 10/2011, Annex III, point 3.
-/

namespace EuLaw.Food.MigrationSimulants

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the simulants of the Annex -/

/-- Art. 1: the Annex applies to a single foodstuff or a specific group of foodstuffs. -/
def usesAnnex (singleFoodstuffOrGroup : Bool) : Bool := singleFoodstuffOrGroup

/-- Art. 1: a single foodstuff is tested as the Annex says. -/
theorem single_foodstuff_uses_annex : usesAnnex true = true := rfl

/-- Art. 1: since the 2012 amendment, the Annex refers to point 3 of Annex III to Regulation
    10/2011. -/
def annexSource : String := "Annex III, point 3, of Regulation (EU) No 10/2011"

/-- Art. 1: the Annex is now a cross-reference only. -/
theorem annex_is_reference : annexSource = "Annex III, point 3, of Regulation (EU) No 10/2011" :=
  rfl

/-- Art. 1: the test condition has a simulant and its concentration. -/
structure TestCondition where
  simulant : Bool
  concentration : Bool
  deriving Repr

/-- Art. 1: both the simulant and its concentration are given by the Annex. -/
def conditionComplete (t : TestCondition) : Bool := t.simulant && t.concentration

/-- Art. 1: without the simulant the test is incomplete. -/
theorem incomplete_without_simulant : conditionComplete ⟨false, true⟩ = false := rfl

/-- Art. 1: without the concentration it is incomplete. -/
theorem incomplete_without_concentration : conditionComplete ⟨true, false⟩ = false := rfl

/-- Art. 1: with both it is complete. -/
theorem complete_condition : conditionComplete ⟨true, true⟩ = true := rfl

/-! ## Art. 2: substance-specific lists -/

/-- Art. 2: a list of authorised substances may provide different procedures where
    appropriate. -/
def specificProcedureAllowed (specificList appropriate : Bool) : Bool :=
  specificList && appropriate

/-- Art. 2: both conditions are needed. -/
theorem specific_needs_both : specificProcedureAllowed true false = false := rfl

/-- Art. 2: with both, the different procedure is allowed. -/
theorem specific_allowed : specificProcedureAllowed true true = true := rfl

/-! ## Art. 3: adaptations -/

/-- Art. 3: the Annex is adapted by the committee procedure. -/
def adaptationAllowed (committeeProcedure : Bool) : Bool := committeeProcedure

/-- Art. 3: without the committee, no adaptation. -/
theorem no_adaptation_without_committee : adaptationAllowed false = false := rfl

/-! ## Art. 4: transposition -/

/-- Art. 4: the measures are taken by the time Directive 82/711/EEC is implemented. -/
def transpositionTied (directive82_711Implemented : Bool) : Bool := directive82_711Implemented

/-- Art. 4: the transposition date is the implementation date of Directive 82/711/EEC. -/
theorem transposition_coincides : transpositionTied true = true := rfl

/-! ## Art. 5: addressees -/

/-- Art. 5: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 5: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-- Art. 5: any other subject is not. -/
theorem not_addressed_other : addressed false = false := rfl

end EuLaw.Food.MigrationSimulants
