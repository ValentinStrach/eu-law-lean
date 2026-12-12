import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 2214/80

Fisheries agreement with Norway.
Original text 31980R2214, https://eur-lex.europa.eu/eli/reg/1980/2214/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.NorwayFisheries

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | fisheriesAgreement | tradeAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    notify completion under Art. 12 of the approved instrument. -/
inductive Action where
  | notifyUnderArticle (article : Nat)
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1980, 8, 29⟩
  commencement := some (.nthDayFollowing 3)
  approved := .fisheriesAgreement
  action := .notifyUnderArticle 12
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .fisheriesAgreement regulation.effective
      (.notifyUnderArticle 12) = some .required := by decide

end EuLaw.Trade.NorwayFisheries
