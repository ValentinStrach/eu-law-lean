import EuLawLean.Trade.Conclusion

/-!
# Regulation (EEC) No 3447/93: conclusion of the fisheries Agreement with Argentina

Source: Council Regulation (EEC) No 3447/93 of 28 September 1993 on the conclusion of the
Agreement between the European Economic Community and the Argentine Republic on relations in
the sea fisheries sector, OJ L 318, 20.12.1993, p. 1, ELI
<http://data.europa.eu/eli/reg/1993/3447/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31993R3447>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 4: entry into force on the third day following publication of 20 December 1993.

## Provisions modelled

* Art. 1 and Art. 3: approval of the Agreement and the Council President's mandate to sign it,
  through the shared `Trade/Conclusion` model (approved instrument, signature action,
  authorised mandate), effective on 23 December 1993.
* Art. 2: the overall financing ceiling of ECU 162.5 million, proved to be exactly 1 625 units
  of 100 000 ECU and exactly half a million above 162 million.

## Assumptions and readings

* The financing ceiling is a total over the Agreement's period; the annual appropriations are
  for the budgetary authority and are not modelled.
* The Agreement itself and its attached text are not modelled.
-/

namespace EuLaw.Fisheries.ArgentinaAgreement

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-! ## Arts. 1, 3 and 4: approval, mandate, entry into force -/

/-- The instrument the Regulation approves, and a second one to test the boundary. -/
inductive Instrument where
  | argentinaAgreement
  | otherAgreement
  deriving DecidableEq, Repr

/-- What the Council President may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 3447/93: OJ L 318 of 20 December 1993, third-day commencement, approval of the
    Argentina fisheries Agreement, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨1993, 12, 20⟩
    commencement := some (.nthDayFollowing 3)
    approved := .argentinaAgreement
    action := .sign
    mandate := .authorised }

/-- Entry into force on 23 December 1993. -/
theorem effective_eq : regulation.effective = ⟨1993, 12, 23⟩ := by decide

/-- On that day the mandate exists for the approved Agreement and the signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .argentinaAgreement ⟨1993, 12, 23⟩ .sign =
      some .authorised := by decide

/-- The day before there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .argentinaAgreement ⟨1993, 12, 22⟩ .sign = none :=
  Regulation.no_early_mandate regulation .argentinaAgreement ⟨1993, 12, 22⟩ (by decide) .sign

/-- No mandate for another Agreement (shared lemma). -/
theorem no_cross_mandate :
    regulation.presidentialMandate .otherAgreement ⟨1994, 1, 1⟩ .sign = none :=
  Regulation.no_cross_mandate regulation .otherAgreement (by decide) ⟨1994, 1, 1⟩ .sign

/-- The mandate is for signing, not negotiating. -/
theorem not_for_negotiation :
    regulation.presidentialMandate .argentinaAgreement ⟨1994, 1, 1⟩ .negotiate = none := by
  decide

/-! ## Art. 2: the financing ceiling -/

/-- The overall Community financing, ECU 162.5 million. -/
def envelopeEur : Nat := 162500000

/-- It is exactly 1 625 units of 100 000 ECU. -/
theorem envelope_hundred_thousands : envelopeEur = 1625 * 100000 := by decide

/-- Half a million above 162 million. -/
theorem half_million_above : envelopeEur - 162000000 = 500000 := by decide

/-- Below 163 million. -/
theorem below_163_millions : envelopeEur < 163000000 := by decide

/-- A quarter of it is 40.625 million, an exact figure. -/
theorem quarter_exact : 4 * 40625000 = envelopeEur := by decide

end EuLaw.Fisheries.ArgentinaAgreement
