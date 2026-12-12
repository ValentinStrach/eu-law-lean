import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 901/75

Supplementary protocol to the additional agreement on Swiss treaty coverage of Liechtenstein.
Original text 31975R0901, https://eur-lex.europa.eu/eli/reg/1975/901/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.LiechtensteinSupplement

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | supplementaryProtocol | additionalAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President may
    designate the signatory and confer the powers to bind the Community. -/
inductive Action where
  | designateAndConferFullPowers | designateWithoutPowers
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1975, 4, 26⟩
  commencement := some (.fixed ⟨1975, 5, 1⟩)
  approved := .supplementaryProtocol
  action := .designateAndConferFullPowers
  mandate := .authorised

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .supplementaryProtocol regulation.effective
      .designateAndConferFullPowers = some .authorised := by decide

end EuLaw.Trade.LiechtensteinSupplement
