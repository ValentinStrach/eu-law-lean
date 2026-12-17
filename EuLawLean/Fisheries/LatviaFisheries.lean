import EuLawLean.Trade.Conclusion
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 2394/96: conclusion of the fisheries Agreement with Latvia

Source: Council Regulation (EC) No 2394/96 of 2 December 1996 on the conclusion of an Agreement
on fisheries relations between the European Community and the Republic of Latvia, OJ L 332,
20.12.1996, p. 1, ELI <http://data.europa.eu/eli/reg/1996/2394/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31996R2394>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 3: entry into force on the seventh day following publication of 20 December 1996.

## Provisions modelled

* Art. 1: approval of the Agreement on behalf of the Community, through the shared
  `Trade/Conclusion` model (approved instrument, signature action, authorised mandate,
  commencement rule).
* Art. 2: the Council President's authorisation to designate the signatories, modelled as the
  mandate and proved to exist only for the approved Agreement, only from entry into force and
  only for the signature action.
* Art. 3: the seventh day following publication, a Regulation 1182/71 period, proved to end on
  Friday 27 December 1996, and the shared model proved to take effect that day.

## Assumptions and readings

* 20 December 1996 is a Friday: seven days later is Friday 27 December, and the second working
  day rule of Art. 3(5) is earlier, so the deadline is 27 December.
* The Agreement itself, attached to the Regulation, and its own entry into force conditions are
  not modelled, as in the shared model's docstring.
-/

namespace EuLaw.Fisheries.LatviaFisheries

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-- The instrument the Regulation approves, and a second one to test the boundary. -/
inductive Instrument where
  | latviaFisheriesAgreement
  | otherAgreement
  deriving DecidableEq, Repr

/-- What the Council President may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 2394/96: OJ L 332 of 20 December 1996, seventh-day commencement, approval of
    the Latvia fisheries Agreement, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨1996, 12, 20⟩
    commencement := some (.nthDayFollowing 7)
    approved := .latviaFisheriesAgreement
    action := .sign
    mandate := .authorised }

/-- Entry into force on 27 December 1996. -/
theorem effective_eq : regulation.effective = ⟨1996, 12, 27⟩ := by decide

/-- The seventh day is a Regulation 1182/71 period ending on 27 December 1996. -/
theorem entry_deadline :
    Reg1182_71.periodEnd [] ⟨1996, 12, 20⟩ (.days 7) = (⟨1996, 12, 27⟩ : Date).toDays := by
  decide

/-- On the entry into force day, the mandate exists for the approved Agreement and the
    signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .latviaFisheriesAgreement ⟨1996, 12, 27⟩ .sign =
      some .authorised := by decide

/-- Before entry into force there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .latviaFisheriesAgreement ⟨1996, 12, 26⟩ .sign = none :=
  Regulation.no_early_mandate regulation .latviaFisheriesAgreement ⟨1996, 12, 26⟩
    (by decide) .sign

/-- Approving one Agreement confers no mandate for another (shared lemma). -/
theorem no_cross_mandate :
    regulation.presidentialMandate .otherAgreement ⟨1997, 1, 1⟩ .sign = none :=
  Regulation.no_cross_mandate regulation .otherAgreement (by decide) ⟨1997, 1, 1⟩ .sign

/-- The mandate is for signing, not for negotiating. -/
theorem not_for_negotiation :
    regulation.presidentialMandate .latviaFisheriesAgreement ⟨1997, 1, 1⟩ .negotiate = none := by
  decide

/-- Approval starts on the entry into force day, not before. -/
theorem approves_on_entry :
    regulation.approves .latviaFisheriesAgreement ⟨1996, 12, 27⟩ = true := by decide

theorem not_before : regulation.approves .latviaFisheriesAgreement ⟨1996, 12, 26⟩ = false := by
  decide

end EuLaw.Fisheries.LatviaFisheries
