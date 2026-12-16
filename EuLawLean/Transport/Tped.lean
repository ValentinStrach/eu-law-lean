import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Transportable pressure equipment: Directive 2010/35/EU

Source: Directive 2010/35/EU of the European Parliament and of the Council of 16 June 2010
on transportable pressure equipment and repealing Council Directives 76/767/EEC,
84/525/EEC, 84/526/EEC, 84/527/EEC and 1999/36/EC, OJ L 165, 30.6.2010, p. 1, ELI
<http://data.europa.eu/eli/dir/2010/35/oj>, consolidated version
02010L0035-20260530, retrieved from CELLAR.

Checked figures and rules:
* Art. 2(16): the `Pi marking` indicates conformity with the applicable requirements
  of the Annexes to Directive 2008/68/EC (transport of dangerous goods) AND of this
  Directive.
* Art. 1(3) and (4): the scope exclusions, among them equipment placed on the market
  before the implementation of Directive 1999/36/EC and not reassessed, and equipment
  used exclusively for transport between Member States and third countries.
* Art. 39: the five earlier Directives are repealed with effect from 1 July 2011.
* Art. 42: transposition by 30 June 2011 at the latest.
* Art. 43: entry into force on the twentieth day following publication (OJ of
  30 June 2010, so 20 July 2010).
* Art. 40 and Art. 41: the recognition of equivalence of EEC pattern approval
  certificates and other earlier certificates, and the Commission's report, described
  only, not formalised.
* Art. 44: addressees.

Assumptions: none. Not modelled: the Annexes' technical requirements and the market
surveillance procedures.
-/

namespace EuLaw.Transport.Tped

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Pi marking (Art. 2) -/

/-- Art. 2(16): the Pi marking requires conformity with both the transport Annexes
    (2008/68) and this Directive. -/
def piValid (transportOk tpedOk : Bool) : Bool := transportOk && tpedOk

/-- Art. 2(16): a marking with both conformities is valid. -/
theorem pi_valid_both : piValid true true = true := rfl

/-- Art. 2(16): without the transport conformity, it is not. -/
theorem pi_invalid_transport : piValid false true = false := by
  cases true <;> rfl

/-- Art. 2(16): without this Directive's conformity, it is not either. -/
theorem pi_invalid_tped : piValid true false = false := rfl

/-! ## Repeal and transposition (Arts. 39 and 42) -/

/-- Art. 39: the five repealed Directives. -/
def repealed : List String := ["76/767", "84/525", "84/526", "84/527", "1999/36"]

/-- Art. 39: five. -/
theorem repealed_count : repealed.length = 5 := rfl

/-- Art. 42: transposition by 30 June 2011. -/
def transpositionDeadline : Date := ⟨2011, 6, 30⟩

/-- Art. 39: the repeal takes effect on 1 July 2011. -/
def repealDate : Date := ⟨2011, 7, 1⟩

/-- Art. 39 and Art. 42: the repeal takes effect the day after the transposition
    deadline. -/
theorem repeal_after_transposition : repealDate.toDays = transpositionDeadline.toDays + 1 :=
  by decide

/-- Art. 42: whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 42: on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨2011, 6, 30⟩ = true := by decide

/-- Art. 42: one day later, late. -/
theorem transposed_late : transposedBy ⟨2011, 7, 1⟩ = false := by decide

/-! ## Scope exclusions (Art. 1) -/

/-- Art. 1(3): an item placed on the market before the earlier Directive and not
    reassessed is excluded. -/
def excludedOldNotReassessed (placedBefore reassessed : Bool) : Bool :=
  placedBefore && !reassessed

/-- Art. 1(3): old and not reassessed, excluded. -/
theorem excluded_old : excludedOldNotReassessed true false = true := rfl

/-- Art. 1(3): once reassessed, it is covered. -/
theorem covered_after_reassessment : excludedOldNotReassessed true true = false := rfl

/-- Art. 1(4): equipment used exclusively between a Member State and a third country is
    excluded. -/
def excludedInterState (onlyBetweenUnionAndThird : Bool) : Bool := onlyBetweenUnionAndThird

/-- Art. 1(4): excluded for purely inter-State use. -/
theorem excluded_between : excludedInterState true = true := rfl

/-- Art. 1(4): not excluded once used in the Union. -/
theorem covered_in_union : excludedInterState false = false := rfl

/-! ## Entry into force (Art. 43) -/

/-- Art. 43: publication in the Official Journal on 30 June 2010. -/
def published : Date := ⟨2010, 6, 30⟩

/-- Art. 43: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 43: the Directive entered into force on 20 July 2010. -/
theorem entry_eq : entryDate = ⟨2010, 7, 20⟩ := by decide

/-- Art. 42: transposition is due almost a year after entry into force. -/
theorem transposition_after_entry : entryDate.toDays < transpositionDeadline.toDays := by
  decide

end EuLaw.Transport.Tped
