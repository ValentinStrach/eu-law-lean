import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 3396/80

Norway additional protocol on Greek accession.
Original text 31980R3396, https://eur-lex.europa.eu/eli/reg/1980/3396/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.NorwayAccession

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | greekAccessionProtocol | tradeAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    notify completion under Art. 13 of the approved instrument. -/
inductive Action where
  | notifyUnderArticle (article : Nat)
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1980, 12, 30⟩
  commencement := some .dayFollowing
  approved := .greekAccessionProtocol
  action := .notifyUnderArticle 13
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .greekAccessionProtocol regulation.effective
      (.notifyUnderArticle 13) = some .required := by decide

end EuLaw.Trade.NorwayAccession
