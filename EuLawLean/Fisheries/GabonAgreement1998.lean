import EuLawLean.Trade.Conclusion

/-!
# Regulation (EC) No 2469/98: conclusion of the fisheries Agreement with Gabon

Source: Council Regulation (EC) No 2469/98 of 9 November 1998 on the conclusion of the
Agreement between the European Community and the Gabonese Republic on fishing off the coast of
Gabon, OJ L 308, 18.11.1998, p. 3, ELI <http://data.europa.eu/eli/reg/1998/2469/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31998R2469>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 4: entry into force on the day of publication, 18 November 1998.
* A later Protocol on the same fisheries is modelled in `EuLaw.Fisheries.GabonAllocation`
  (Regulation 2021/1116), a different act with different vessel categories.

## Provisions modelled

* Art. 1 and Art. 3: approval of the Agreement and the Council President's mandate to sign
  it, through the shared `Trade/Conclusion` model (approved instrument, signature action,
  authorised mandate), effective on the publication day itself.
* Art. 2: the two vessel categories of the allocation table (tuna seiners, surface
  longliners) as data, counted and distinct, and the rule that the Commission may consider
  applications from another Member State only where those Member States' applications do not
  cover all the opportunities, proved in both directions.
* Art. 4: entry into force on the publication day, proved through the `.dayOfPublication`
  rule, and no mandate on the day before.

## Assumptions and readings

* The allocation table is a graphic in the CELLAR text (`>TABLE>`): the per-Member-State
  vessel numbers are data of the Annex, not modelled, only the categories and the
  non-allocation rule.
* The Agreement and its Protocol are not modelled.
-/

namespace EuLaw.Fisheries.GabonAgreement1998

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-! ## Arts. 1, 3 and 4: approval, mandate and entry into force -/

/-- The instrument the Regulation approves, and a second one to test the boundary. -/
inductive Instrument where
  | gabonAgreement
  | otherAgreement
  deriving DecidableEq, Repr

/-- What the Council President may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 2469/98: OJ L 308 of 18 November 1998, entry into force on the publication day,
    approval of the Gabon fisheries Agreement, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨1998, 11, 18⟩
    commencement := some .dayOfPublication
    approved := .gabonAgreement
    action := .sign
    mandate := .authorised }

/-- The Regulation takes effect on its publication day (Art. 4). -/
theorem effective_eq : regulation.effective = ⟨1998, 11, 18⟩ := rfl

/-- On that day the mandate exists for the approved Agreement and the signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .gabonAgreement ⟨1998, 11, 18⟩ .sign = some .authorised := by
  decide

/-- The day before there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .gabonAgreement ⟨1998, 11, 17⟩ .sign = none :=
  Regulation.no_early_mandate regulation .gabonAgreement ⟨1998, 11, 17⟩ (by decide) .sign

/-- No mandate for another Agreement (shared lemma). -/
theorem no_cross_mandate :
    regulation.presidentialMandate .otherAgreement ⟨1998, 12, 1⟩ .sign = none :=
  Regulation.no_cross_mandate regulation .otherAgreement (by decide) ⟨1998, 12, 1⟩ .sign

/-- The mandate is for signing, not negotiating. -/
theorem not_for_negotiation :
    regulation.presidentialMandate .gabonAgreement ⟨1998, 12, 1⟩ .negotiate = none := by
  decide

/-! ## Art. 2: allocation of the fishing opportunities -/

/-- The two vessel categories of the allocation table. -/
inductive VesselType where
  | tunaSeiners
  | surfaceLongliners
  deriving DecidableEq, Repr

/-- Art. 2(a), (b). -/
def vesselTypes : List VesselType := [.tunaSeiners, .surfaceLongliners]

theorem vesselTypes_length : vesselTypes.length = 2 := rfl

theorem vesselTypes_nodup : vesselTypes.Nodup := by decide

/-- Art. 2: the opportunities are covered when the applications reach them. -/
def allocationCovered (applications opportunities : Nat) : Bool :=
  decide (opportunities ≤ applications)

/-- Art. 2: only when they are not covered may the Commission consider applications from any
    other Member State. -/
def mayConsiderOthers (applications opportunities : Nat) : Bool :=
  !allocationCovered applications opportunities

/-- Fully covered: no need to look elsewhere. -/
theorem covered_no_need : mayConsiderOthers 10 10 = false := by decide

/-- One short: the Commission may. -/
theorem uncovered_may : mayConsiderOthers 9 10 = true := by decide

end EuLaw.Fisheries.GabonAgreement1998
