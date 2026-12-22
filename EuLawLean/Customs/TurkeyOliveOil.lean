import EuLawLean.Time.Calendar

/-!
# Special arrangements for imports of olive oil and other products from Turkey:
Council Regulation (EC) No 2008/97

Source: Council Regulation (EC) No 2008/97 of 9 October 1997 laying down certain rules for
the application of the special arrangements for imports of olive oil and certain other
agricultural products originating in Turkey, OJ L 284, 16.10.1997, p. 17, ELI
<http://data.europa.eu/eli/reg/1997/2008/oj>, consolidated version of 9 April 2014
(`01997R2008-20140409`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the rules for the special arrangements for Turkish olive oil and other
  agricultural products.
* Art. 2: unrefined olive oil (CN 1509 10 10, 1509 10 90, 1510 00 10) gets a 10 %
  reduction of the duty, as amended in 1998.
* Art. 3: refined oil, CN 1509 90 00 and 1510 00 90, gets a 5 % reduction.
* Art. 4: durum wheat (CN 1001 10 00) duty less ECU 0,73 per tonne.
* Art. 5: rye duty less the Turkish special export charge, capped at ECU 11,68 per tonne,
  on proof of payment.
* Art. 6: malt (CN 1107) reduced by ECU 6,57 per tonne.
* Art. 7: implementing acts under the examination procedure.
* Art. 8: delegated acts for amendments after a Council decision, with Art. 8a (five years
  from 9 April 2014, report nine months before, two-month objection extended by two) and
  Art. 8b (the committee of Art. 229 of Regulation 1308/2013, written procedure ended by the
  chair or a quarter of the members).
* Art. 9: Arts. 6 to 10 of Regulation 1180/77 deleted.
* Art. 10: entry into force on publication, application from 1 July 1997.

Assumptions: percentages in basis points, amounts in cents per tonne. Outside the
model: the implementing acts themselves.
-/

namespace EuLaw.Customs.TurkeyOliveOil

open EuLaw.Time

/-!
## Scope (Art. 1)
-/

/-- The Regulation concerns Turkish olive oil and other agricultural products. -/
def inScope (turkishProduct : Bool) : Bool :=
  turkishProduct

/-- Turkish products are in scope. -/
theorem turkish_yes : inScope true = true := rfl

/-- Others are not. -/
theorem other_no : inScope false = false := rfl

/-!
## The percentage reductions (Arts. 2 and 3)
-/

/-- The reduction for unrefined oil, 10 % in basis points. -/
def unrefinedReductionBp : Nat := 1000

/-- The reduction for refined oil, 5 %. -/
def refinedReductionBp : Nat := 500

/-- The refined reduction is the smaller. -/
theorem refined_smaller : refinedReductionBp < unrefinedReductionBp := by decide

/-- Neither exceeds the whole duty.
    -/
theorem both_below_whole :
    unrefinedReductionBp < 10000 ∧ refinedReductionBp < 10000 := by decide

/-- The duty after a reduction in basis points, in hundredths of a per cent.
    -/
def reducedRate (reductionBp rate : Nat) : Nat :=
  rate * (10000 - reductionBp) / 10000

/-- A 12 % duty reduced by 10 % becomes 10,8 %. -/
theorem example_unrefined : reducedRate unrefinedReductionBp 1200 = 1080 := rfl

/-- Reduced by 5 % it becomes 11,4 %. -/
theorem example_refined : reducedRate refinedReductionBp 1200 = 1140 := rfl

/-- The 10 % reduction leaves less duty than the 5 % one. -/
theorem unrefined_lower : reducedRate unrefinedReductionBp 1200 <
    reducedRate refinedReductionBp 1200 := by decide

/-!
## The specific amounts (Arts. 4 to 6)
-/

/-- Durum wheat, ECU 0,73 per tonne in cents. -/
def durumWheatCents : Nat := 7300

/-- Rye special charge cap, ECU 11,68 per tonne. -/
def ryeCapCents : Nat := 11680

/-- Malt, ECU 6,57 per tonne. -/
def maltCents : Nat := 6570

/-- The three amounts are ordered. -/
theorem amounts_ordered : maltCents < durumWheatCents ∧ durumWheatCents < ryeCapCents := by
  decide

/-- The special-charge reduction for rye, capped. -/
def ryeReduction (charge : Nat) : Nat :=
  min charge ryeCapCents

/-- Never above the cap. -/
theorem rye_le_cap (c : Nat) : ryeReduction c ≤ ryeCapCents := Nat.min_le_right c ryeCapCents

/-- Never above the charge. -/
theorem rye_le_charge (c : Nat) : ryeReduction c ≤ c := Nat.min_le_left c ryeCapCents

/-- Below the cap, the full charge. -/
theorem rye_full {c : Nat} (h : c ≤ ryeCapCents) : ryeReduction c = c := Nat.min_eq_left h

/-- Above, the cap. -/
theorem rye_capped {c : Nat} (h : ryeCapCents ≤ c) : ryeReduction c = ryeCapCents :=
  Nat.min_eq_right h

/-- The proof of payment is required for the rye arrangement (Art. 5(2)).
    -/
def ryeApplies (proofPaid : Bool) : Bool :=
  proofPaid

/-- With the proof. -/
theorem rye_with_proof : ryeApplies true = true := rfl

/-- Without it. -/
theorem rye_without_proof : ryeApplies false = false := rfl

/-!
## Delegation (Art. 8a)
-/

/-- The delegation starts on 9 April 2014. -/
def delegationStart : Date := ⟨2014, 4, 9⟩

/-- It runs for five years.
    -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Ending on 9 April 2019. -/
theorem delegationEnd_eq : delegationEnd = ⟨2019, 4, 9⟩ := by decide

/-- The report is due nine months before, 9 July 2018. -/
def reportDue : Date := ⟨2018, 7, 9⟩

/-- Before the end. -/
theorem report_before : reportDue.toDays < delegationEnd.toDays := by decide

/-- The objection period is two months, extended by two (Art. 8a(5)). -/
def objectionMonths (extended : Bool) : Nat :=
  if extended then 4 else 2

/-- Two by default. -/
theorem objection_two : objectionMonths false = 2 := rfl

/-- Four when extended. -/
theorem objection_four : objectionMonths true = 4 := rfl

/-!
## Written procedure (Art. 8b(3))
-/

/-- The written procedure ends without result if the chair decides or a quarter of the members request it.
    -/
def writtenEnded (chairDecides quarterRequests : Bool) : Bool :=
  chairDecides || quarterRequests

/-- The chair's decision suffices. -/
theorem chair_ends : writtenEnded true false = true := rfl

/-- A quarter's request suffices. -/
theorem quarter_ends : writtenEnded false true = true := rfl

/-- Neither, it continues. -/
theorem no_end : writtenEnded false false = false := rfl

/-!
## Repeal and entry into force (Arts. 9 and 10)
-/

/-- The deleted articles of Regulation 1180/77, 6 to 10. -/
theorem deleted_articles : 10 - 6 + 1 = 5 := by decide

/-- Entry into force on publication, application from 1 July 1997, so retroactively.
    -/
def appliesFrom : Date := ⟨1997, 7, 1⟩

/-- The publication of 16 October 1997 comes after that date. -/
theorem retroactive : appliesFrom.toDays < (⟨1997, 10, 16⟩ : Date).toDays := by decide

/-! ## Art. 8: adjustments following the Association Agreement -/

/-- Art. 8, as replaced by Regulation (EU) No 255/2014: the event that may call for an
    adjustment of the Regulation. -/
inductive AgreementEvent where
  | specialArrangementsAmended
  | newAgreementConcluded
  | other
  deriving DecidableEq, Repr

/-- Art. 8: the Commission may adopt delegated acts adjusting the Regulation once the Council
    has decided to approve the amendment or to conclude the new agreement. -/
def mayAdjust (e : AgreementEvent) (councilDecided : Bool) : Bool :=
  match e with
  | .other => false
  | _ => councilDecided

/-- Art. 8: without the Council decision there is no power to adjust. -/
theorem no_adjustment_without_council (e : AgreementEvent) : mayAdjust e false = false := by
  cases e <;> rfl

/-- Art. 8: both agreement events open the power once the Council has decided. -/
theorem adjustment_events :
    mayAdjust .specialArrangementsAmended true = true ∧
      mayAdjust .newAgreementConcluded true = true := ⟨rfl, rfl⟩

end EuLaw.Customs.TurkeyOliveOil
