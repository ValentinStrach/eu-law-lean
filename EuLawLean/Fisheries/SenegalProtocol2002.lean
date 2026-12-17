import EuLawLean.Trade.Conclusion

/-!
# Regulation (EC) No 2323/2002: the fishing Protocol with Senegal

Source: Council Regulation (EC) No 2323/2002 of 16 December 2002 on the conclusion of the
Protocol setting out the fishing opportunities and the financial contribution provided for by
the Agreement between the European Economic Community and the Government of the Republic of
Senegal on fishing off the coast of Senegal, OJ L 349, 24.12.2002, p. 1, ELI
<http://data.europa.eu/eli/reg/2002/2323/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32002R2323>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 6: entry into force on the seventh day following publication of 24 December 2002.

## Provisions modelled

* Art. 1: the Protocol for 1 July 2002 to 30 June 2006, approved, the period proved to be
  exactly four years (48 months), through the shared `Trade/Conclusion` model.
* Art. 2: the allocation of opportunities, with the rule that the Commission may consider
  other Member States only where the applications do not cover them, proved both ways.
* Art. 3: the direct-landing breakdown, France 44 % and Spain 56 %, proved to sum to exactly
  100 %, with Spain's lead of 12 points computed.
* Art. 5 and 6: the signature mandate, proved to exist only for the approved Protocol, only
  from entry into force and only for signing, and the seventh-day entry into force, on
  31 December 2002.

## Assumptions and readings

* The allocation table is a graphic in the CELLAR text (`>TABLE>`), so only the categories and
  the non-allocation rule are modelled.
* The Protocol itself and its technical annex are not modelled.
-/

namespace EuLaw.Fisheries.SenegalProtocol2002

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-! ## Arts. 1, 5 and 6: approval, mandate, entry into force -/

/-- The instrument approved, and a second one to test the boundary. -/
inductive Instrument where
  | senegalProtocol
  | otherProtocol
  deriving DecidableEq, Repr

/-- What the Council President may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 2323/2002: OJ L 349 of 24 December 2002, seventh-day commencement, approval of
    the Senegal Protocol, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨2002, 12, 24⟩
    commencement := some (.nthDayFollowing 7)
    approved := .senegalProtocol
    action := .sign
    mandate := .authorised }

/-- Effective on 31 December 2002. -/
theorem effective_eq : regulation.effective = ⟨2002, 12, 31⟩ := by decide

/-- On that day the mandate exists for the approved Protocol and the signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .senegalProtocol ⟨2002, 12, 31⟩ .sign =
      some .authorised := by decide

/-- The day before there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .senegalProtocol ⟨2002, 12, 30⟩ .sign = none :=
  Regulation.no_early_mandate regulation .senegalProtocol ⟨2002, 12, 30⟩ (by decide) .sign

/-- No mandate for another Protocol (shared lemma). -/
theorem no_cross_mandate :
    regulation.presidentialMandate .otherProtocol ⟨2003, 1, 10⟩ .sign = none :=
  Regulation.no_cross_mandate regulation .otherProtocol (by decide) ⟨2003, 1, 10⟩ .sign

/-- The mandate is for signing, not negotiating. -/
theorem not_for_negotiation :
    regulation.presidentialMandate .senegalProtocol ⟨2003, 1, 10⟩ .negotiate = none := by
  decide

/-! ## Art. 1: the Protocol period -/

/-- The Protocol starts on 1 July 2002. -/
def periodStart : Date := ⟨2002, 7, 1⟩

/-- And ends on 30 June 2006. -/
def periodEnd : Date := ⟨2006, 6, 30⟩

/-- Exactly four years: the day after the end is the 48th-month anniversary. -/
theorem four_years : periodStart.addMonths 48 = periodEnd.addDays 1 := by decide

/-! ## Art. 2: allocation -/

/-- The opportunities are covered when the applications reach them. -/
def allocationCovered (applications opportunities : Nat) : Bool :=
  decide (opportunities ≤ applications)

/-- Only otherwise may the Commission consider other Member States. -/
def mayConsiderOthers (applications opportunities : Nat) : Bool :=
  !allocationCovered applications opportunities

/-- Fully covered: no need. -/
theorem covered_no_need : mayConsiderOthers 10 10 = false := by decide

/-- One short: the Commission may. -/
theorem uncovered_may : mayConsiderOthers 9 10 = true := by decide

/-! ## Art. 3: the direct-landing breakdown -/

/-- The share of vessels flying the French flag, 44 %. -/
def franceShare : Nat := 44

/-- The share of vessels flying the Spanish flag, 56 %. -/
def spainShare : Nat := 56

/-- The two shares make the whole, exactly 100 %. -/
theorem shares_sum : franceShare + spainShare = 100 := by decide

/-- Spain's share is the larger. -/
theorem spain_leads : franceShare < spainShare := by decide

/-- By twelve points. -/
theorem difference : spainShare - franceShare = 12 := by decide

/-! ## Completion: Art. 4 (catch notification) -/

/-- Art. 4: Member States whose vessels fish under the Regulation notify the Commission of the
quantities of each stock caught in the Senegalese fishing zone, under Regulation 500/2001. -/
def notificationRegulation : String := "500/2001"

def notificationDuty (fishesUnderRegulation : Bool) : Bool := fishesUnderRegulation

theorem no_vessels_no_duty : notificationDuty false = false := rfl

end EuLaw.Fisheries.SenegalProtocol2002
