import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 743/85

Protocol extending the ASEAN cooperation agreement to Brunei Darussalam.
Original text 31985R0743, https://eur-lex.europa.eu/eli/reg/1985/743/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.Brunei

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | bruneiExtension | originalCooperationAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President must
    notify completion of the Community procedures for entry into force. -/
inductive Action where
  | notifyCompletion | appointSignatory
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1985, 3, 23⟩
  commencement := some (.nthDayFollowing 3)
  approved := .bruneiExtension
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .bruneiExtension regulation.effective
      .notifyCompletion = some .required := by decide

end EuLaw.Trade.Brunei
