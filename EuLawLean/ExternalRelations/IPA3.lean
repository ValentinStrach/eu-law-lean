import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Instrument for Pre-Accession Assistance (IPA III): Regulation (EU) 2021/1529

Source: Regulation (EU) 2021/1529 of the European Parliament and of the Council of
15 September 2021 establishing the Instrument for Pre-Accession assistance (IPA III), OJ L 330,
20.9.2021, p. 1, CELEX 32021R1529, ELI <https://eur-lex.europa.eu/eli/reg/2021/1529/oj>,
retrieved from CELLAR on 16 December 2026 (never consolidated; the CELEX text carries version
32021R1529).

Checked figures and rules:
* Art. 1: IPA III for the 2021-2027 multiannual financial framework, its objectives, budget,
  forms of assistance and rules.
* Art. 2: cross-border cooperation between Member States and beneficiaries, between
  beneficiaries, or between beneficiaries and other countries.
* Art. 3: the general objective (reforms for alignment with the Union acquis with a view to
  membership) and six specific objectives (a) to (f); twenty thematic priorities (a) to (t);
  ten cross-border priorities (a) to (j); each priority may contribute to more than one
  specific objective (5); delegated act for certain objectives (6).
* Art. 4: the financial envelope of EUR 14 162 000 000 in current prices for 2021-2027.
* Art. 14 and Art. 15: delegated acts, two months of objection, extended by two.
* Art. 16 and Art. 17: implementing rules by the examination procedure; the IPA III committee,
  with proportionate time limits, the written procedure terminated at the request of the
  chair or of a simple majority, an EIB observer on EIB questions, competence also for the
  earlier Regulations, and no competence for the Erasmus+ contribution.
* Art. 18: information, communication and visibility.
* Art. 19: transitional provisions, with appropriations beyond 2027 for actions not completed
  by 31 December 2027.
* Art. 20: entry into force on the day of publication (OJ of 20 September 2021) and
  application from 1 January 2021.

Assumptions:
- The priorities and objectives are counted from the structure of Art. 3 (the text lists six
  specific objectives, twenty thematic priorities and ten cross-border priorities).
- The amount is in euro.
- Dates are calendar days.

Not modelled: the Annexes and the programming and management provisions (Arts. 5 to 13).
-/

namespace EuLaw.ExternalRelations.IPA3

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: objectives and priorities -/

/-- Art. 3(2): the six specific objectives. -/
def specificObjectiveCount : Nat := 6

/-- Art. 3(3): the twenty thematic priorities. -/
def thematicPriorityCount : Nat := 20

/-- Art. 3(4): the ten cross-border priorities. -/
def crossBorderPriorityCount : Nat := 10

/-- Art. 3: six specific objectives. -/
theorem objectives_six : specificObjectiveCount = 6 := rfl

/-- Art. 3: twenty thematic priorities. -/
theorem thematic_twenty : thematicPriorityCount = 20 := rfl

/-- Art. 3: ten cross-border priorities. -/
theorem cross_border_ten : crossBorderPriorityCount = 10 := rfl

/-- Art. 3(5): a priority may contribute to more than one specific objective. -/
def mayContribute (objectiveCount : Nat) : Bool := decide (1 < objectiveCount)

/-- Art. 3(5): contributing to two objectives is allowed. -/
theorem two_objectives : mayContribute 2 = true := rfl

/-- Art. 3(5): a single objective is the ordinary case. -/
theorem one_objective : mayContribute 1 = false := rfl

/-- Art. 3: the cross-border priorities are fewer than the thematic ones. -/
theorem cross_border_fewer : crossBorderPriorityCount < thematicPriorityCount := by decide

/-! ## Art. 4: budget -/

/-- Art. 4(1): the envelope for 2021-2027, in euro. -/
def envelope : Nat := 14162000000

/-- Art. 4(1): the envelope is positive. -/
theorem positive : 0 < envelope := by decide

/-- Art. 4(1): the seven years of the MFF. -/
def mffYears : Nat := 7

/-- Art. 4(1): 2027 minus 2021 plus one is seven years. -/
theorem seven_years : 2027 - 2021 + 1 = mffYears := rfl

/-! ## Arts. 14 and 15: delegation -/

/-- Art. 15(5): the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 15(5): extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 15(5): the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 15(5): any objection period is positive. -/
theorem objection_positive : 0 < objectionMonths := by decide

/-! ## Art. 17: the committee -/

/-- Art. 17(5): the written procedure is terminated without result at the request of the chair
    or of a simple majority. -/
def writtenTerminated (chairRequests majorityRequests : Bool) : Bool :=
  chairRequests || majorityRequests

/-- Art. 17(5): the chair's request suffices. -/
theorem chair_terminates : writtenTerminated true false = true := rfl

/-- Art. 17(5): the majority's request suffices too. -/
theorem majority_terminates : writtenTerminated false true = true := rfl

/-- Art. 17(6): the EIB observer takes part on EIB questions. -/
def eibObserver (eibQuestion : Bool) : Bool := eibQuestion

/-- Art. 17(8): the committee is not competent for the Erasmus+ contribution. -/
def committeeCompetent (erasmusContribution : Bool) : Bool := !erasmusContribution

/-- Art. 17(8): not for the Erasmus+ contribution. -/
theorem not_competent_erasmus : committeeCompetent true = false := rfl

/-! ## Art. 19: transition -/

/-- Art. 19(3): appropriations beyond 2027 for actions not completed by then. -/
def beyond2027 (completedBy2027 : Bool) : Bool := !completedBy2027

/-- Unfinished actions keep the possibility of appropriations. -/
theorem unfinished_beyond : beyond2027 false = true := rfl

/-- Completed actions do not. -/
theorem completed_within : beyond2027 true = false := rfl

/-! ## Art. 20: entry into force and application -/

/-- Publication in the Official Journal (OJ L 330, 20.9.2021, p. 1). -/
def published : Date := ⟨2021, 9, 20⟩

/-- Art. 20: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 20: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 20: the date of application. -/
def appliesFrom : Date := ⟨2021, 1, 1⟩

/-- Art. 20: application precedes entry into force by more than six months (retroactive). -/
theorem retroactive : appliesFrom.toDays + 180 < (entryOn published).toDays := by decide

end EuLaw.ExternalRelations.IPA3
