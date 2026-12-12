import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 2616/85

Trade and economic cooperation agreement with China.
Original text 31985R2616, https://eur-lex.europa.eu/eli/reg/1985/2616/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.ChinaTrade

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | tradeAndCooperationAgreement | otherTradeAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    notify completion under Art. 18 of the approved instrument. -/
inductive Action where
  | notifyUnderArticle (article : Nat)
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 4: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1985, 9, 19⟩
  commencement := some (.nthDayFollowing 3)
  approved := .tradeAndCooperationAgreement
  action := .notifyUnderArticle 18
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .tradeAndCooperationAgreement regulation.effective
      (.notifyUnderArticle 18) = some .required := by decide

/-- Art. 3: the Commission represents the Community on the Joint Committee with
    assistance from Member State representatives. -/
def representationComplies (commissionRepresents memberStatesAssist : Bool) : Bool :=
  commissionRepresents && memberStatesAssist

end EuLaw.Trade.ChinaTrade
