import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EEC) No 2006/84: fraud-prevention cooperation with Switzerland

Source: Council Regulation (EEC) No 2006/84 of 9 July 1984 providing for direct cooperation
between the authorities of the Member States of the European Economic Community responsible for
the prevention of fraud and the competent authorities in the Swiss Confederation, OJ L 187,
14.7.1984, p. 1, <https://eur-lex.europa.eu/eli/reg/1984/2006/oj>, text of CELEX 31984R2006
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31984R2006>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the exchange of letters between the European Economic Community and the Swiss
  Confederation, founding direct cooperation between the Member States' fraud-prevention
  authorities and the competent Swiss authorities, is approved; its text is annexed.
* Art. 2: the President of the Council designates the person empowered to sign the exchange of
  letters for the Community.
* Art. 3: entry into force on the third day following publication (OJ of 14 July 1984).

Assumptions and readings:
* The "third day following publication" is a period of days under Regulation (EEC, Euratom)
  No 1182/71: the day of publication does not count, and the period never ends on a weekend,
  so from the Saturday 14 July 1984 it ends on Tuesday 17 July 1984.
* The content of the exchange of letters is not modelled: only its approval and the parties.
-/

namespace EuLaw.Agriculture.SwissFraudCooperation1984

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the parties and the approval -/

/-- Art. 1: the parties to the exchange of letters. -/
def parties : List String := ["European Economic Community", "Swiss Confederation"]

theorem parties_count : parties.length = 2 := rfl

theorem parties_distinct : parties.eraseDups.length = 2 := by decide

/-- Art. 1: the exchange of letters is approved, which is what gives it effect. -/
def approved (agreementSigned : Bool) : Bool := agreementSigned

theorem not_approved_when_unsigned : approved false = false := rfl

theorem approved_when_signed : approved true = true := rfl

/-! ## Art. 2: the signatory -/

/-- Art. 2: only a person designated by the President of the Council may sign. -/
def maySign (designated : Bool) : Bool := designated

theorem no_signature_without_designation : maySign false = false := rfl

theorem signature_after_designation : maySign true = true := rfl

/-! ## Art. 3: entry into force -/

/-- Publication date, from the OJ header ("14.7.1984"). -/
def publicationDate : Date := ⟨1984, 7, 14⟩

/-- Adoption date, from the title of the text ("9 July 1984"). -/
def adoptionDate : Date := ⟨1984, 7, 9⟩

/-- Art. 3: the day at whose end the third-day period expires, under Regulation 1182/71. -/
def entryDay : Nat := periodEnd [] publicationDate (.days 3)

/-- Art. 3: the period never ends before three days after publication. -/
theorem entry_not_before_third_day :
    publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Art. 3: entry into force comes after adoption, which precedes publication. -/
theorem adoption_before_entry : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.Agriculture.SwissFraudCooperation1984
