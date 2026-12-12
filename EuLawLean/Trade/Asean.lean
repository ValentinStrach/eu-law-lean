import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 1440/80

Cooperation with Indonesia, Malaysia, the Philippines, Singapore and Thailand.
Original text 31980R1440, https://eur-lex.europa.eu/eli/reg/1980/1440/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.Asean

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | cooperationAgreement | bruneiExtension
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    notify completion under Art. 8 of the approved instrument. -/
inductive Action where
  | notifyUnderArticle (article : Nat)
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1980, 6, 10⟩
  commencement := some .dayFollowing
  approved := .cooperationAgreement
  action := .notifyUnderArticle 8
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .cooperationAgreement regulation.effective
      (.notifyUnderArticle 8) = some .required := by decide

end EuLaw.Trade.Asean
