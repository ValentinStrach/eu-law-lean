import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 1172/85

Salmon fishing exchange of letters with Denmark and the Faroese Home Government.
Original text 31985R1172, https://eur-lex.europa.eu/eli/reg/1985/1172/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.FaroesSalmon

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | salmonExchange | generalFisheriesAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President may
    designate the persons empowered to sign for the Community. -/
inductive Action where
  | designateSignatories | notifyCompletion
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1985, 5, 7⟩
  commencement := some .dayOfPublication
  approved := .salmonExchange
  action := .designateSignatories
  mandate := .authorised

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .salmonExchange regulation.effective
      .designateSignatories = some .authorised := by decide

end EuLaw.Trade.FaroesSalmon
