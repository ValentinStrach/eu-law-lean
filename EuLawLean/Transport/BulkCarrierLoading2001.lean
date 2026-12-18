import EuLawLean.Time.Reg1182_71

/-!
# Directive 2001/96/EC: safe loading and unloading of bulk carriers

Source: Directive 2001/96/EC of the European Parliament and of the Council of 4 December 2001
establishing harmonised requirements and procedures for the safe loading and unloading of bulk
carriers, OJ L 13, 16.1.2002, p. 9, <https://eur-lex.europa.eu/eli/dir/2001/96/oj>,
consolidated version 02001L0096-20081211, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02001L0096-20081211>) on 18 December 2026.

Checked figures and rules:
* Art. 1: purpose, the safety of bulk carriers at terminals through agreed procedures.
* Art. 2: scope, all bulk carriers irrespective of flag and all terminals in the Member States.
* Art. 3: definitions, including the international conventions in force on 4 December 2001.
* Art. 4: further definitions (terminal, terminal operator, administration of the flag State,
  port State control authority).
* Art. 5: the terminal's suitability requirements, including a terminal representative.
* Art. 6: a temporary authorisation of no more than 12 months for newly established terminals,
  conditional on the plan to implement a quality management system.
* Art. 7 and Art. 8: the responsibilities of the master and terminal representative and the
  agreed procedures between them before loading or unloading.
* Art. 9: the role of the competent authorities in preventing or halting operations.
* Art. 10: repair of damage incurred during loading or unloading.
* Art. 11 and Art. 12: verification and reporting, and the Commission evaluation report.
* Art. 13: notification to the IMO.
* Art. 14 and Art. 15: the COSS committee procedure and the amendment procedure.
* Art. 16: penalties.
* Art. 17: publication before 5 August 2003, application from 1 March 2004.
* Art. 18: entry into force on the 20th day following publication.
* Art. 19: addressed to the Member States (recorded).

Assumptions and readings:
* The temporary authorisation is capped in months.
* Art. 10 is read as: once structural impairment is possible, operations may resume only after repair.
* The entry into force is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.Transport.BulkCarrierLoading2001

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 6: the temporary authorisation -/

/-- Art. 6: the maximum validity of a temporary authorisation, in months.
-/
def temporaryMaxMonths : Nat := 12

/-- Art. 6: a validity is accepted up to the cap.
-/
def withinTemporary (months : Nat) : Bool :=
  decide (months ≤ temporaryMaxMonths)

theorem twelve_months_accepted : withinTemporary 12 = true := by decide

theorem thirteen_months_refused : withinTemporary 13 = false := by decide

/-! ## Art. 10: resuming after damage -/

/-- Art. 10: operations may resume when there is no structural impairment, or after repair.
-/
def mayResume (structuralImpairment repaired : Bool) : Bool :=
  !structuralImpairment || repaired

/-- Art. 10: resuming is possible exactly when there is no impairment or the damage is repaired.
-/
theorem resume_iff (s r : Bool) :
    mayResume s r = true ↔ s = false ∨ r = true := by
  cases s <;> cases r <;> simp [mayResume]

/-- Art. 10: with a possible structural impairment, a repair is required.
-/
theorem repair_required :
    mayResume true false = false := rfl

theorem resume_after_repair :
    mayResume true true = true := rfl

/-! ## Art. 17 and Art. 18: the dates -/

/-- Publication date, from the OJ reference ("16.1.2002").
-/
def publicationDate : Date := ⟨2002, 1, 16⟩

/-- Art. 18: the twentieth-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 20)

/-- Art. 18: the period never ends before the twentieth day.
-/
theorem entry_not_before_twentieth_day : publicationDate.toDays + 20 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 20

/-- Art. 17(1): the deadline for adopting and publishing the national provisions.
-/
def transpositionDeadline : Date := ⟨2003, 8, 5⟩

/-- Art. 17(1): the date from which the national provisions apply.
-/
def applicationDate: Date := ⟨2004, 3, 1⟩

/-- Art. 17(1): application comes after transposition.
-/
theorem application_after_transposition :
    transpositionDeadline.toDays < applicationDate.toDays := by
  decide

end EuLaw.Transport.BulkCarrierLoading2001
