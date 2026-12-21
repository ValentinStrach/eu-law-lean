import EuLawLean.Institutions.OfficialJournal

/-!
# Termination of the tungsten electrodes review

Council Implementing Regulation (EU) No 151/2010 of 22 February 2010 terminating the partial
interim review of the anti-dumping measures applicable to imports of certain tungsten
electrodes originating in the People's Republic of China (OJ L 48, 25.2.2010, p. 1), version
32010R0151, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg_impl/2010/151/oj

Checked figures and rules:
* Art. 1: the partial interim review under Art. 11(3) of Regulation (EC) No 1225/2009 is
  terminated without amending the measures in force. The recitals give individual duties of
  17 % to 38,8 % for three companies and a residual duty of 63,5 %, the product scope
  (tungsten welding electrodes with 94 % or more tungsten by weight, other than those obtained
  simply by sintering, CN ex 8101 99 10 and ex 8515 90 00), the investigation period from
  1 October 2007 to 30 September 2008, the request of May 2008 and its withdrawal on
  9 November 2009.
* Art. 2: entry into force on the day following publication, 26 February 2010 for the OJ of
  25 February 2010.
* Art. 3: publication in the Official Journal.

Assumptions:
* The duty rates are in tenths of a percent (17 % is 170).
* The termination is read as effective for the measures unchanged, so the review is closed
  while the duty remains.

Not modelled: the individual duty rates of the companies, which Regulation (EC) No 260/2007
fixes.
-/

namespace EuLaw.Trade.TungstenElectrodeReview151

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: duty band and product scope -/

/-- The individual duties of the three companies, in tenths of a percent (recital 1). -/
def individualDutyBand (tenths : Nat) : Bool :=
  decide (170 ≤ tenths) && decide (tenths ≤ 388)

/-- The lower boundary: 17 % is inside, 16,9 % is not. -/
theorem lower_boundary : individualDutyBand 169 = false ∧ individualDutyBand 170 = true := by
  decide

/-- The upper boundary: 38,8 % is inside, 38,9 % is not. -/
theorem upper_boundary : individualDutyBand 388 = true ∧ individualDutyBand 389 = false := by
  decide

/-- The residual duty, in tenths of a percent. -/
def residualDuty : Nat := 635

/-- The residual duty is above every individual duty. -/
theorem residual_above_band (t : Nat) (h : individualDutyBand t = true) : t < residualDuty := by
  unfold individualDutyBand at h
  rw [Bool.and_eq_true] at h
  have h2 : t ≤ 388 := by simpa using h.2
  unfold residualDuty
  omega

/-- The product scope: at least 94 % tungsten, and not simply sintered (recital 5). -/
def inProductScope (tungstenPct : Nat) (sinteredOnly : Bool) : Bool :=
  decide (94 ≤ tungstenPct) && !sinteredOnly

/-- The tungsten threshold at its boundary. -/
theorem tungsten_boundary :
    inProductScope 93 false = false ∧ inProductScope 94 false = true := by decide

/-- A product obtained simply by sintering is outside the scope. -/
theorem sintered_excluded : inProductScope 95 true = false := by
  simp [inProductScope]

/-! ## Art. 1: investigation period and withdrawal -/

/-- The start of the investigation period, 1 October 2007 (recital 6). -/
def periodStart : Date := ⟨2007, 10, 1⟩

/-- The end of the investigation period, 30 September 2008 (recital 6). -/
def periodEndDate : Date := ⟨2008, 9, 30⟩

/-- The investigation covers exactly twelve months. -/
theorem twelve_months : periodStart.addMonths 12 = ⟨2008, 10, 1⟩ := by decide

/-- The last day of the period is the day before the end of the twelve months. -/
theorem last_day : periodEndDate.toDays + 1 = (⟨2008, 10, 1⟩ : Date).toDays := by decide

/-- The request was made in May 2008 (recital 2). -/
def requested : Date := ⟨2008, 5, 1⟩

/-- The request was withdrawn on 9 November 2009 (recital 8). -/
def withdrawn : Date := ⟨2009, 11, 9⟩

/-- The withdrawal came after the request. -/
theorem withdrawal_after_request : requested.toDays < withdrawn.toDays := by decide

/-- The withdrawal came after the end of the investigation period. -/
theorem withdrawal_after_period : periodEndDate.toDays < withdrawn.toDays := by decide

/-- Art. 1: the review is terminated. -/
def reviewOpen (terminated : Bool) : Bool :=
  !terminated

/-- Art. 1: after the termination the review is closed.
    -/
theorem review_terminated : reviewOpen true = false := rfl

/-- Art. 1: the termination does not amend the duty, which remains in force. -/
def dutyInForce (measuresAmended : Bool) : Bool :=
  !measuresAmended

/-- Art. 1: the measures being unamended, the duty stays. -/
theorem duty_stays : dutyInForce false = true := rfl

/-! ## Arts. 2 and 3: entry into force and publication -/

/-- Art. 2: publication on 25 February 2010 (OJ L 48). -/
def published : Date := ⟨2010, 2, 25⟩

/-- Art. 2: adoption on 22 February 2010. -/
def adopted : Date := ⟨2010, 2, 22⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: 26 February 2010. -/
theorem entry_eq : entryDate = ⟨2010, 2, 26⟩ := by decide

/-- Art. 2: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: adopted three days before publication. -/
theorem adopted_three_days_before : adopted.toDays + 3 = published.toDays := by decide

end EuLaw.Trade.TungstenElectrodeReview151
