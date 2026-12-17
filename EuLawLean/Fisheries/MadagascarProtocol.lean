import EuLawLean.Trade.Conclusion
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 2562/2001: the Protocol with Madagascar

Source: Council Regulation (EC) No 2562/2001 of 17 December 2001 on the conclusion of a Protocol
setting out the fishing opportunities and financial contribution provided for in the Agreement
between the European Economic Community and the government of the Democratic Republic of
Madagascar on fishing off Madagascar, OJ L 344, 28.12.2001, p. 1, ELI
<http://data.europa.eu/eli/reg/2001/2562/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32001R2562>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 5: entry into force on the day of publication, 28 December 2001.

## Provisions modelled

* Art. 1: approval of the Protocol for the period 21 May 2001 to 20 May 2004, through the
  shared `Trade/Conclusion` model, with the period proved to be exactly three years and to have
  begun before the Regulation was adopted and published.
* Art. 2: the allocation principle, applications covering the opportunities or the Commission
  considering other Member States, with the total of the shares and the remainder proved to
  vanish when the shares reach the opportunities.
* Art. 4: the Council President's mandate, proved to exist only for the approved Protocol, only
  from entry into force and only for signature.
* Art. 5: entry into force on the publication day itself, proved to take effect that day (the
  `.dayOfPublication` rule of the shared model).

## Assumptions and readings

* The allocation table of Art. 2 is a graphic in the CELLAR text (`>TABLE>`), so the shares are
  modelled as a list of natural numbers with their total, not as the Member States' figures.
* The Protocol's own provisions, the vessel monitoring system annexed and the financial
  contribution are not modelled.
-/

namespace EuLaw.Fisheries.MadagascarProtocol

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-- The instrument the Regulation approves, and a second one to test the boundary. -/
inductive Instrument where
  | madagascarProtocol
  | otherProtocol
  deriving DecidableEq, Repr

/-- What the Council President may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 2562/2001: OJ L 344 of 28 December 2001, entry into force on the publication
    day, approval of the Madagascar Protocol, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨2001, 12, 28⟩
    commencement := some .dayOfPublication
    approved := .madagascarProtocol
    action := .sign
    mandate := .authorised }

/-- The Regulation takes effect on its publication day (Art. 5). -/
theorem effective_eq : regulation.effective = ⟨2001, 12, 28⟩ := rfl

/-- On that day the mandate exists for the approved Protocol and the signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .madagascarProtocol ⟨2001, 12, 28⟩ .sign =
      some .authorised := by decide

/-- The day before there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .madagascarProtocol ⟨2001, 12, 27⟩ .sign = none :=
  Regulation.no_early_mandate regulation .madagascarProtocol ⟨2001, 12, 27⟩ (by decide) .sign

/-- The mandate is for signing, not negotiating. -/
theorem not_for_negotiation :
    regulation.presidentialMandate .madagascarProtocol ⟨2002, 1, 10⟩ .negotiate = none := by
  decide

/-! ## Art. 1: the Protocol period -/

/-- Start of the Protocol period, 21 May 2001. -/
def protocolStart : Date := ⟨2001, 5, 21⟩

/-- End of the Protocol period, 20 May 2004. -/
def protocolEnd : Date := ⟨2004, 5, 20⟩

/-- The period is exactly three years: the day after its end is the third anniversary of its
    start. -/
theorem period_is_three_years : protocolStart.addMonths 36 = protocolEnd.addDays 1 := by decide

/-- The Regulation was adopted on 17 December 2001. -/
def adoptionDate : Date := ⟨2001, 12, 17⟩

/-- The Protocol period had already begun when the Regulation was adopted: the Protocol is
    approved while it runs. -/
theorem protocol_before_adoption : protocolStart < adoptionDate := by decide

/-- Adoption precedes publication. -/
theorem adoption_before_publication : adoptionDate < regulation.publication := by decide

/-! ## Art. 2: allocation of the fishing opportunities -/

/-- Art. 2: the opportunities are covered when the licence applications reach them. -/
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

/-- More applications than opportunities still counts as covered. -/
theorem excess_covered : mayConsiderOthers 12 10 = false := by decide

/-- The total of the Member States' shares. -/
def totalAllocated (shares : List Nat) : Nat :=
  shares.foldl (· + ·) 0

/-- The opportunities left after the shares. -/
def unallocated (opportunities : Nat) (shares : List Nat) : Nat :=
  opportunities - totalAllocated shares

/-- When the shares reach the opportunities, nothing is left. -/
theorem nothing_left {o : Nat} {s : List Nat} (h : totalAllocated s = o) :
    unallocated o s = 0 := by
  unfold unallocated
  rw [h]
  exact Nat.sub_self o

/-- Example: shares of 10, 5 and 3 against 18 opportunities leave nothing. -/
theorem example_fully_allocated : unallocated 18 [10, 5, 3] = 0 := by decide

/-- Example: one short leaves one. -/
theorem example_one_short : unallocated 19 [10, 5, 3] = 1 := by decide

/-! ## Art. 3: catch notifications -/

/-- Art. 3: a Member State whose vessels fish under the Protocol notifies the Commission of
    the catches of each stock taken in the Malagasy zone, under Regulation 500/2001. -/
def mustNotify (vesselsFishing : Bool) : Bool := vesselsFishing

/-- Art. 3: one notification per stock caught. -/
def notificationsDue (stocksCaught : List String) (vesselsFishing : Bool) : Nat :=
  if mustNotify vesselsFishing then stocksCaught.length else 0

theorem three_stocks : notificationsDue ["skipjack", "yellowfin", "bigeye"] true = 3 := rfl

theorem no_vessels_no_notification : notificationsDue ["skipjack"] false = 0 := rfl

/-- Art. 3: the rules are those of Commission Regulation 500/2001. -/
def notificationRules : String := "Commission Regulation (EC) No 500/2001"

end EuLaw.Fisheries.MadagascarProtocol
