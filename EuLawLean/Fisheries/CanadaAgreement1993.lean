import EuLawLean.Trade.Conclusion
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 3675/93: fisheries exchanges of letters with Canada

Source: Council Regulation (EC) No 3675/93 of 20 December 1993 on the conclusion of the
Agreement in the form of exchanges of letters between the European Community and the Government
of Canada concerning fisheries relations, OJ L 340, 31.12.1993, p. 1, ELI
<http://data.europa.eu/eli/reg/1993/3675/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31993R3675>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 6: entry into force on 1 January 1994, the day after the OJ of 31 December 1993.

## Provisions modelled

* Art. 1, 2 and 6: approval of the Agreement and the Council Presidency's mandate to sign it,
  through the shared `Trade/Conclusion` model, effective on 1 January 1994.
* Art. 4: the procedure in the event of difficulties - a Member State may raise the matter in
  the Council within ten days of the opinion being forwarded, and the Council decides within one
  month. Both are Regulation 1182/71 periods bounded below, and ten days are proved to fall
  before the month on a concrete date. Without a decision not to terminate, the Agreement is
  terminated: the default is proved.
* Art. 5(1): the Council's allocation decision within two months of receipt, as a Regulation
  1182/71 period bounded below.

## Assumptions and readings

* Day and month periods are those of Regulation 1182/71 (holidays a parameter).
* The memorandum of understanding is an Annex and is not modelled; nor is the committee's
  consultation role of Art. 3.
-/

namespace EuLaw.Fisheries.CanadaAgreement1993

open EuLaw.Time
open EuLaw.Trade.Conclusion

/-! ## Arts. 1, 2 and 6: approval and entry into force -/

/-- The instrument approved, and a second one to test the boundary. -/
inductive Instrument where
  | canadaAgreement
  | otherAgreement
  deriving DecidableEq, Repr

/-- What the Council Presidency may be authorised to do. -/
inductive Action where
  | sign
  | negotiate
  deriving DecidableEq, Repr

/-- Regulation 3675/93: OJ L 340 of 31 December 1993, entry into force the next day,
    approval of the Canada fisheries Agreement, signature, authorised mandate. -/
def regulation : Regulation Instrument Action :=
  { publication := ⟨1993, 12, 31⟩
    commencement := some .dayFollowing
    approved := .canadaAgreement
    action := .sign
    mandate := .authorised }

/-- Effective on 1 January 1994. -/
theorem effective_eq : regulation.effective = ⟨1994, 1, 1⟩ := by decide

/-- On that day the mandate exists for the approved Agreement and the signature. -/
theorem mandate_on_entry :
    regulation.presidentialMandate .canadaAgreement ⟨1994, 1, 1⟩ .sign = some .authorised := by
  decide

/-- The day before there is no mandate (shared lemma). -/
theorem no_mandate_before :
    regulation.presidentialMandate .canadaAgreement ⟨1993, 12, 31⟩ .sign = none :=
  Regulation.no_early_mandate regulation .canadaAgreement ⟨1993, 12, 31⟩ (by decide) .sign

/-! ## Art. 4: the termination procedure -/

/-- A Member State may raise the matter within ten days. -/
def raiseDays : Nat := 10

/-- The end of that period (a Regulation 1182/71 period, holidays a parameter). -/
def raiseDeadline (hol : List Date) (forwarded : Date) : Nat :=
  Reg1182_71.periodEnd hol forwarded (.days raiseDays)

/-- The deadline never falls before ten days. -/
theorem ten_days_le_raiseDeadline (hol : List Date) (d : Date) :
    d.toDays + 10 ≤ raiseDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 10

/-- The Council decides within one month. -/
def councilMonths : Nat := 1

/-- The end of the Council period. -/
def councilDeadline (hol : List Date) (forwarded : Date) : Nat :=
  Reg1182_71.periodEnd hol forwarded (.months councilMonths)

/-- It never falls before one month. -/
theorem lastDay_le_councilDeadline (hol : List Date) (d : Date) :
    (d.addMonths 1).toDays ≤ councilDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 1)

/-- Ten days fall before one month, on a concrete date. -/
theorem ten_days_before_month :
    (⟨1994, 5, 1⟩ : Date).addDays 10 < (⟨1994, 5, 1⟩ : Date).addMonths 1 := by decide

/-- Art. 4: absent a decision not to terminate within the month, the Agreement is terminated. -/
def terminated (decisionNotToTerminate : Bool) : Bool :=
  !decisionNotToTerminate

/-- No decision: terminated. -/
theorem default_termination : terminated false = true := rfl

/-- A decision not to terminate: kept. -/
theorem decision_keeps : terminated true = false := rfl

/-! ## Art. 5(1): allocation of fishing possibilities -/

/-- The Council decides within two months of receipt. -/
def allocationMonths : Nat := 2

/-- The end of that period. -/
def allocationDeadline (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.months allocationMonths)

/-- It never falls before two months. -/
theorem lastDay_le_allocationDeadline (hol : List Date) (d : Date) :
    (d.addMonths 2).toDays ≤ allocationDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 2)

/-! ## Art. 3: consultations with Canada -/

/-- Art. 3: the memorandum of understanding points under which the Commission conducts the
    consultations: I(d), (e), (g), (h) and II. -/
def consultationPoints : List String := ["I(d)", "I(e)", "I(g)", "I(h)", "II"]

theorem consultationPoints_count : consultationPoints.length = 5 := rfl

/-- Art. 3: the Commission conducts the consultations only when assisted by the committee of
    Member State representatives, and only under the listed points. -/
def consultationValid (byCommission committeeAssisting : Bool) (point : String) : Bool :=
  byCommission && committeeAssisting && consultationPoints.contains point

theorem point_Ig_valid : consultationValid true true "I(g)" = true := by decide

/-- Art. 3: point I(f) is not among them. -/
theorem point_If_not : consultationValid true true "I(f)" = false := by decide

theorem without_committee : consultationValid true false "II" = false := by decide

end EuLaw.Fisheries.CanadaAgreement1993
