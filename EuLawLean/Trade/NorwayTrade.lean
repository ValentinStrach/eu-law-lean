import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 1691/73

Norway trade agreement, including annexes, protocols and Final Act declarations.
Original text 31973R1691, https://eur-lex.europa.eu/eli/reg/1973/1691/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.NorwayTrade

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | tradeAgreementWithAnnexesProtocolsAndDeclarations | tradeAgreementAlone
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    notify completion under Art. 36 of the approved instrument. -/
inductive Action where
  | notifyUnderArticle (article : Nat)
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 4: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1973, 6, 27⟩
  commencement := some (.fixed ⟨1973, 7, 1⟩)
  approved := .tradeAgreementWithAnnexesProtocolsAndDeclarations
  action := .notifyUnderArticle 36
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .tradeAgreementWithAnnexesProtocolsAndDeclarations regulation.effective
      (.notifyUnderArticle 36) = some .required := by decide

/-- Art. 3: the Commission represents the Community on the Joint Committee with
    assistance from Member State representatives. -/
def representationComplies (commissionRepresents memberStatesAssist : Bool) : Bool :=
  commissionRepresents && memberStatesAssist

end EuLaw.Trade.NorwayTrade
