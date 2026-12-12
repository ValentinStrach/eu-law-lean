import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 3179/78

Convention on Future Multilateral Cooperation in the Northwest Atlantic Fisheries.
Original text 31978R3179, https://eur-lex.europa.eu/eli/reg/1978/3179/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.NorthwestAtlantic

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | northwestAtlanticConvention | bilateralFisheriesAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    deposit the instrument of approval with Canada (Convention Art. XXII). -/
inductive Action where
  | depositApprovalWithCanada | depositApprovalElsewhere
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 12, 30⟩
  commencement := some .dayFollowing
  approved := .northwestAtlanticConvention
  action := .depositApprovalWithCanada
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .northwestAtlanticConvention regulation.effective
      .depositApprovalWithCanada = some .required := by decide

end EuLaw.Trade.NorthwestAtlantic
