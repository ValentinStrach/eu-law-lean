import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 3392/84

Exchange of letters consolidating and modifying Protocol 3 with Iceland.
Original text 31984R3392, https://eur-lex.europa.eu/eli/reg/1984/3392/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.IcelandOrigin

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | protocolThreeExchange | otherProtocol
  deriving DecidableEq, Repr

/-- Art. 2: the Council President may
    appoint a signatory empowered to bind the Community. -/
inductive Action where
  | designateSignatory | notifyCompletion
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 12, 11⟩
  commencement := some .dayFollowing
  approved := .protocolThreeExchange
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .protocolThreeExchange regulation.effective
      .designateSignatory = some .authorised := by decide

end EuLaw.Trade.IcelandOrigin
