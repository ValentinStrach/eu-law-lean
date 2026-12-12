import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 1737/93

Iceland fisheries and marine environment agreement by exchange of letters.
Original text 31993R1737, https://eur-lex.europa.eu/eli/reg/1993/1737/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.IcelandFisheries

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | fisheriesAndMarineEnvironmentExchange | tradeAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the Council President may
    appoint a signatory empowered to bind the Community. -/
inductive Action where
  | designateSignatory | notifyCompletion
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 3: commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1993, 7, 2⟩
  commencement := some (.nthDayFollowing 3)
  approved := .fisheriesAndMarineEnvironmentExchange
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .fisheriesAndMarineEnvironmentExchange regulation.effective
      .designateSignatory = some .authorised := by decide

end EuLaw.Trade.IcelandFisheries
