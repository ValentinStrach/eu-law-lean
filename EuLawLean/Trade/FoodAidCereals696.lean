import EuLawLean.Institutions.OfficialJournal

/-!
# Mobilization procedures for cereals supplied as food aid

Council Regulation (EEC) No 696/76 of 25 March 1976 derogating from Regulation (EEC) No 2750/75
in respect of mobilization procedures for cereals to be supplied as food aid
(OJ L 83, 30.3.1976, p. 8), version 31976R0696, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1976/696/oj

Checked figures and rules:
* Art. 1: by way of derogation from Art. 4(1) and (3) of Regulation (EEC) No 2750/75, a
  procedure other than tendering may be used in exceptional cases, for food aid delivered fob
  or at a corresponding stage, or at a later stage.
* Art. 2: entry into force on the third day following publication, 2 April 1976 for the OJ of
  30 March 1976.

Assumptions:
* The delivery stages are modelled as three cases, fob, later than fob, earlier than fob, the
  text naming only the first two as covered.

Not modelled: the quantities and the costs of the aid.
-/

namespace EuLaw.Trade.FoodAidCereals696

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: stage and procedure -/

/-- The delivery stages relevant to Art. 1. -/
inductive Stage where
  | fob
  | laterThanFob
  | earlierThanFob
  deriving DecidableEq, Repr

/-- Art. 1: the derogation covers fob and later stages only. -/
def stageCovered : Stage → Bool
  | .earlierThanFob => false
  | _ => true

/-- Art. 1: fob is covered. -/
theorem fob_covered : stageCovered .fob = true := rfl

/-- Art. 1: a later stage is covered. -/
theorem later_covered : stageCovered .laterThanFob = true := rfl

/-- Art. 1: an earlier stage is not. -/
theorem earlier_not_covered : stageCovered .earlierThanFob = false := rfl

/-- Art. 1: a non-tendering procedure is allowed only in exceptional cases. -/
def otherProcedureAllowed (exceptional : Bool) : Bool :=
  exceptional

/-- Art. 1: without exceptional circumstances, no other procedure. -/
theorem no_other_procedure_ordinarily : otherProcedureAllowed false = false := rfl

/-- Art. 1: in exceptional cases it is allowed. -/
theorem other_procedure_in_exceptional_cases : otherProcedureAllowed true = true := rfl

/-! ## Art. 2: entry into force -/

/-- Art. 2: publication on 30 March 1976 (OJ L 83). -/
def published : Date := ⟨1976, 3, 30⟩

/-- Art. 2: adoption on 25 March 1976. -/
def adopted : Date := ⟨1976, 3, 25⟩

/-- Art. 2: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 2: 2 April 1976. -/
theorem entry_eq : entryDate = ⟨1976, 4, 2⟩ := by decide

/-- Art. 2: exactly three days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 3 :=
  entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 2: adopted five days before publication. -/
theorem adopted_five_days_before : adopted.toDays + 5 = published.toDays := by decide

end EuLaw.Trade.FoodAidCereals696
