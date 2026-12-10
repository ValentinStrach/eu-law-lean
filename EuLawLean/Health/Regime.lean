import EuLawLean.Time.Calendar

/-!
# EU medicinal products law: old and new regimes (the 2026 pharmaceutical package)

Law in force on 10 December 2026:
* Directive 2001/83/EC (Community code relating to medicinal products for human use),
  consolidated version 02001L0083-20250101;
* Regulation (EC) No 726/2004 (centralised procedure, EMA), consolidated version
  02004R0726-20220128;
* Regulation (EC) No 141/2000 (orphan medicinal products), consolidated version
  02000R0141-20190726;
* Regulation (EC) No 1901/2006 (paediatric medicinal products), consolidated version
  02006R1901-20190128;
* Regulation (EC) No 469/2009 (supplementary protection certificate, SPC), consolidated version
  02009R0469-20190701.

The reform ("pharma package", proposals COM(2023) 192 and 193 of 26 April 2023) was adopted:
* Regulation (EU) 2026/2648 of 25 November 2026 (Union procedures, EMA, orphans, paediatrics;
  repeals Regulations 141/2000, 726/2004 and 1901/2006), OJ L, 2026/2648, 3.12.2026;
* Directive (EU) 2026/2649 of 25 November 2026 (Union code relating to medicinal products for
  human use; repeals Directives 2001/83/EC and 2009/35/EC), OJ L, 2026/2649, 3.12.2026.
Both enter into force on the twentieth day after publication, 23 December 2026 (Reg Art. 187,
Dir Art. 223). The Regulation applies from 24 December 2028 (Art. 187), except Art. 69 (from
24 June 2029), Arts. 41 to 45 (transferable data exclusivity voucher, voluntary subscription
model), 116 to 119 (regulatory sandbox), 133 to 140 (critical medicinal products), 147 and 161(5)
(from entry into force) and Arts. 120 to 132 (shortages, from 24 June 2027). Member States
transpose the Directive by 24 December 2028 and apply it from that date (Dir Art. 222(1));
Directive 2001/83/EC is repealed with effect from 24 December 2028 (Dir Art. 220(1)).

Transitional rules modelled here (the "regime" of a product):
* Dir Art. 221(5) and Reg Art. 186(5): reference products whose marketing authorisation (MA)
  application was submitted before 24 December 2028 keep the data protection periods of
  Art. 10 of Directive 2001/83/EC and Art. 14(11) of Regulation 726/2004.
* Reg Art. 186(10): orphan products whose MA application was submitted before 24 December 2028
  keep the 10-year market exclusivity of Art. 8(1) of Regulation 141/2000 (initial MA only).
* Dir Art. 221(1), Reg Art. 186(2): pending applications are completed under the old rules.
* Dir Art. 221(7), Reg Art. 186(4): renewals of MAs whose validity expires after the date of
  application follow the new procedures (Dir Art. 49, Reg Art. 18).

Pending, not modelled: the SPC reform (unitary SPC and recast SPC Regulations, COM(2023) 221,
222, 223 and 231): Parliament's first-reading position of 28 February 2024; no agreement in
Council on 10 December 2026 (the legal basis of the unitary SPC is still discussed).
-/

namespace EuLaw.Health

open EuLaw.Time

/-- Publication of Regulation 2026/2648 and Directive 2026/2649 in the Official Journal. -/
def packagePublished : Date := ⟨2026, 12, 3⟩
/-- Entry into force of the package: twentieth day after publication (Reg Art. 187, Dir
    Art. 223). -/
def packageInForce : Date := ⟨2026, 12, 23⟩
/-- Date of application of Regulation 2026/2648 (Art. 187) and of the national measures
    transposing Directive 2026/2649 (Art. 222(1)). -/
def packageApplies : Date := ⟨2028, 12, 24⟩
/-- Reg Art. 187(c): shortage provisions (Arts. 120 to 132) apply from this date. -/
def shortageRulesApply : Date := ⟨2027, 6, 24⟩
/-- Dir Art. 222(2): Member States may apply Art. 59 (making available and supply) from this
    date. -/
def art59MayApply : Date := ⟨2027, 12, 24⟩
/-- Entry into force of Regulation 726/2004 (Annex point 3 and Art. 3(2)(a) refer to it). -/
def reg726InForce : Date := ⟨2004, 5, 20⟩

/-- The two legal regimes. -/
inductive Regime where
  /-- Directive 2001/83/EC, Regulations 726/2004, 141/2000 and 1901/2006. -/
  | old
  /-- Directive 2026/2649 and Regulation 2026/2648. -/
  | new
  deriving DecidableEq, Repr

/-- Dir Art. 221(5), Reg Art. 186(5) and (10): the regime is fixed by the date on which the MA
    application of the (reference or orphan) product was submitted. -/
def regimeOf (submitted : Date) : Regime :=
  if submitted < packageApplies then .old else .new

/-- Twenty days after publication: the computed entry into force (the publication day does
    not count). -/
theorem packageInForce_eq : packagePublished.addDays 20 = packageInForce := by decide

/-- Every application submitted today (10 December 2026) or until 23 December 2028 is governed
    by the old protection rules, although the package is already in force. -/
theorem regime_today : regimeOf ⟨2026, 12, 10⟩ = .old ∧ regimeOf ⟨2028, 12, 23⟩ = .old ∧
    regimeOf ⟨2028, 12, 24⟩ = .new := by decide

/-- The regime is monotone: once the new rules apply to an application date, they apply to every
    later application date. -/
theorem regimeOf_new_mono {a b : Date} (h : a ≤ b) (ha : regimeOf a = .new) :
    regimeOf b = .new := by
  unfold regimeOf at *
  have h' : a.toDays ≤ b.toDays := h
  by_cases hb : b < packageApplies
  · have : a < packageApplies := Nat.lt_of_le_of_lt h' hb
    simp [this] at ha
  · simp [hb]

/-! ## Months after a date

Protection periods are counted in years or months from a decision date. They are computed with
`Date.addMonths` (same day, `n` months later, last day of the month if that day does not exist). -/

private theorem key_step' (ia ib da db : Nat) (h : ia < ib) (ha : da ≤ 31) :
    ia / 12 * 10000 + (ia % 12 + 1) * 100 + da ≤ ib / 12 * 10000 + (ib % 12 + 1) * 100 + db := by
  omega

/-- A longer period ends later or on the same day. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  rcases Nat.lt_or_eq_of_le h with h | h
  · obtain ⟨_, _, _, _, h5⟩ := hd
    have := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    have hi : d.year * 12 + (d.month - 1) + m < d.year * 12 + (d.month - 1) + n := by omega
    generalize d.year * 12 + (d.month - 1) + m = ia at *
    generalize d.year * 12 + (d.month - 1) + n = ib at *
    exact key_step' ia ib _ _ hi (Nat.le_trans (Nat.min_le_left _ _) (by omega))
  · rw [h]; exact Nat.le_refl _

/-- The later of two dates. -/
def Date.later (a b : Date) : Date := if a ≤ b then b else a
/-- The earlier of two dates. -/
def Date.earlier (a b : Date) : Date := if a ≤ b then a else b

theorem Date.le_later_left (a b : Date) : a ≤ Date.later a b := by
  unfold Date.later; split
  · assumption
  · exact Nat.le_refl _
theorem Date.le_later_right (a b : Date) : b ≤ Date.later a b := by
  unfold Date.later; split
  · exact Nat.le_refl _
  · rename_i h; exact Nat.le_of_lt (Nat.lt_of_not_le h)
theorem Date.earlier_le_left (a b : Date) : Date.earlier a b ≤ a := by
  unfold Date.earlier; split
  · exact Nat.le_refl _
  · rename_i h; exact Nat.le_of_lt (Nat.lt_of_not_le h)
theorem Date.earlier_le_right (a b : Date) : Date.earlier a b ≤ b := by
  unfold Date.earlier; split
  · assumption
  · exact Nat.le_refl _

end EuLaw.Health
