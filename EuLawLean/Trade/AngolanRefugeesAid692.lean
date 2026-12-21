import EuLawLean.Institutions.OfficialJournal

/-!
# Cereals for Angolan refugees in Zaire

Council Regulation (EEC) No 692/76 of 25 March 1976 derogating from Regulation (EEC) No 2750/75
in respect of mobilization procedures for cereals to be supplied as emergency food aid to the
United Nations High Commissioner for Refugees for the benefit of Angolan refugees in Zaire
(OJ L 83, 30.3.1976, p. 2), version 31976R0692, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1976/692/oj

Checked figures and rules:
* Art. 1: by way of derogation from Art. 4(1) and (2) of Regulation (EEC) No 2750/75, a
  procedure other than tendering may be used for the supply and transport to the port of
  unloading of the cereals supplied as food aid to the UNHCR for Angolan refugees in Zaire.
* Art. 2: entry into force on the third day following publication, 2 April 1976 for the OJ of
  30 March 1976.

Assumptions:
* The derogation is modelled as a permission for any non-tendering procedure, the text not
  naming which one.

Not modelled: the quantities and the cost of the aid, which the mobilization procedure
determines.
-/

namespace EuLaw.Trade.AngolanRefugeesAid692

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the derogation -/

/-- The procedures of Art. 1: tendering under Regulation 2750/75, or another one. -/
inductive Procedure where
  | tendering
  | other
  deriving DecidableEq, Repr

/-- Art. 1: tendering always, another procedure only under the derogation. -/
def procedureAllowed (derogation : Bool) : Procedure → Bool
  | .tendering => true
  | .other => derogation

/-- Art. 1: without the derogation, no other procedure. -/
theorem no_other_procedure : procedureAllowed false .other = false := rfl

/-- Art. 1: with it, another procedure is allowed. -/
theorem other_procedure_under_derogation : procedureAllowed true .other = true := rfl

/-- Art. 1: tendering remains allowed in any case. -/
theorem tendering_always : procedureAllowed false .tendering = true := rfl

/-- Art. 1: the derogation only removes the tendering requirement, it does not change the
    destination. The transport to the port of unloading is part of the operation. -/
def coversTransport (operation : String) : Bool :=
  operation == "supply and transport to the port of unloading"

/-- Art. 1: that operation is covered. -/
theorem transport_covered :
    coversTransport "supply and transport to the port of unloading" = true := rfl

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

end EuLaw.Trade.AngolanRefugeesAid692
