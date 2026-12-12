import EuLawLean.Trade.Conclusion

/-!
# Council Regulation (EEC) No 2112/78

Geneva TIR Convention of 14 November 1975.
Original text 31978R2112, https://eur-lex.europa.eu/eli/reg/1978/2112/oj.
The rules concern the conclusion regulation. The international instrument has its own terms.
-/

namespace EuLaw.Trade.Tir

open EuLaw.Time EuLaw.Trade.Conclusion

/-- Art. 1: distinguish the approved instrument from a different scope of approval. -/
inductive Instrument where
  | tirConvention | otherCustomsConvention
  deriving DecidableEq, Repr

/-- Art. 2: the Council President may
    deposit ratification under Convention Art. 52(1)(b). -/
inductive Action where
  | depositRatification | depositAccession
  deriving DecidableEq, Repr

/-- Art. 1: approval on behalf of the Community. Art. 2: presidential mandate.
    Art. 191 EEC (default twentieth day in the absence of an express clause): commencement of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 14⟩
  commencement := none
  approved := .tirConvention
  action := .depositRatification
  mandate := .authorised

/-- Arts. 1 and 2: the mandate applies from the first day in force. -/
theorem mandate_at_entry :
    regulation.presidentialMandate .tirConvention regulation.effective
      .depositRatification = some .authorised := by decide

end EuLaw.Trade.Tir
