import EuLawLean.Trade.Conclusion
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 373/98: joint enterprises with Latvia

Source: Council Regulation (EC) No 373/98 of 12 February 1998 on the conclusion of Protocol I
laying down the conditions relating to joint enterprises provided for in the Agreement on
fisheries relations between the European Community and the Republic of Latvia, OJ L 48,
19.2.1998, p. 1, ELI <http://data.europa.eu/eli/reg/1998/373/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31998R0373>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 3: entry into force on the seventh day following publication of 19 February 1998.

## Provisions modelled

* Art. 1: approval of Protocol I on behalf of the Community, through the shared
  `Trade/Conclusion` model.
* Art. 2: the Council President's authorisation to designate the signatories, modelled as the
  mandate and proved to exist only for the approved Protocol, only from entry into force and
  only for the signature action.
* Art. 3: the seventh day following publication, a Regulation 1182/71 period, proved to end on
  Thursday 26 February 1998, and the shared model proved to take effect that day.

## Assumptions and readings

* 19 February 1998 is a Thursday: seven days later is Thursday 26 February, a working day, so
  the second working day rule of Art. 3(5) does not extend it.
* The annexed Protocol and its own entry into force conditions are not modelled.
-/

namespace EuLaw.Fisheries.LatviaJointEnterprises

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-- The instrument the Regulation approves, and a second one to test the boundary. -/
inductive Instrument where
  | jointEnterprisesProtocol
  | otherProtocol
  deriving DecidableEq, Repr

/-- What the Council President may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 373/98: OJ L 48 of 19 February 1998, seventh-day commencement, approval of
    Protocol I, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨1998, 2, 19⟩
    commencement := some (.nthDayFollowing 7)
    approved := .jointEnterprisesProtocol
    action := .sign
    mandate := .authorised }

/-- Entry into force on 26 February 1998. -/
theorem effective_eq : regulation.effective = ⟨1998, 2, 26⟩ := by decide

/-- The seventh day is a Regulation 1182/71 period ending on 26 February 1998. -/
theorem entry_deadline :
    Reg1182_71.periodEnd [] ⟨1998, 2, 19⟩ (.days 7) = (⟨1998, 2, 26⟩ : Date).toDays := by
  decide

/-- On the entry into force day, the mandate exists for the approved Protocol and the
    signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .jointEnterprisesProtocol ⟨1998, 2, 26⟩ .sign =
      some .authorised := by decide

/-- Before entry into force there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .jointEnterprisesProtocol ⟨1998, 2, 25⟩ .sign = none :=
  Regulation.no_early_mandate regulation .jointEnterprisesProtocol ⟨1998, 2, 25⟩
    (by decide) .sign

/-- Approving one Protocol confers no mandate for another (shared lemma). -/
theorem no_cross_mandate :
    regulation.presidentialMandate .otherProtocol ⟨1998, 3, 1⟩ .sign = none :=
  Regulation.no_cross_mandate regulation .otherProtocol (by decide) ⟨1998, 3, 1⟩ .sign

/-- The mandate is for signing, not for negotiating. -/
theorem not_for_negotiation :
    regulation.presidentialMandate .jointEnterprisesProtocol ⟨1998, 3, 1⟩ .negotiate = none := by
  decide

/-- Approval starts on the entry into force day, not before. -/
theorem approves_on_entry :
    regulation.approves .jointEnterprisesProtocol ⟨1998, 2, 26⟩ = true := by decide

theorem not_before : regulation.approves .jointEnterprisesProtocol ⟨1998, 2, 25⟩ = false := by
  decide

end EuLaw.Fisheries.LatviaJointEnterprises
