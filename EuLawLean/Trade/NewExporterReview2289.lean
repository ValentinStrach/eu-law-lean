import EuLawLean.Institutions.OfficialJournal

/-!
# New exporter review of the stainless steel wire duty

Council Regulation (EC) No 2289/2002 of 19 December 2002 terminating a "new exporter" review of
Regulation (EC) No 1600/1999 imposing definitive anti-dumping duties on imports of stainless
steel wire with a diameter of 1 mm or more originating in India, re-imposing the duty with
regard to imports from one exporter in this country and terminating the registration of these
imports (OJ L 348, 21.12.2002, p. 54), version 32002R2289, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2002/2289/oj

Checked figures and rules:
* Art. 1: the product is stainless steel wire of diameter at least 1 mm, containing 2,5 % or
  more of nickel by weight, excluding wire of 28 % or more but no more than 31 % of nickel and
  20 % or more but no more than 22 % of chromium, under CN code ex 7223 00 19; the review of the
  named exporter (Garg Sales Co. PVT Ltd, TARIC additional code A404) is terminated.
* Art. 2: the duty of Regulation (EC) No 1600/1999, repealed by Art. 2 of Regulation (EC) No
  1325/2002, is re-imposed with effect from 24 July 2002.
* Art. 3: the customs authorities terminate the registration of those imports (Art. 14(5) of
  Regulation (EC) No 384/96).
* Art. 4: entry into force on the day following publication, 22 December 2002 for the OJ of
  21 December 2002.

Assumptions:
* The percentages are kept in hundredths of a percent (2,5 % is 250), so every boundary of the
  exclusion window is an exact natural number.
* The recitals (the duty repealed and the imports registered during the review, the duty
  re-imposed and the registration terminated at its end) are modelled together with Arts. 2
  and 3 as the two import regimes.

Not modelled: the CN code and the TARIC additional code, which are identifiers, and the
investigation findings of the recitals.
-/

namespace EuLaw.Trade.NewExporterReview2289

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: product scope -/

/-- Art. 1: stainless steel wire of diameter at least 1 mm, with at least 2,5 % nickel,
    excluding 28 to 31 % nickel with 20 to 22 % chromium. Diameter in millimetres,
    percentages in hundredths. -/
def inScope (diameterMm nickel chromium : Nat) : Bool :=
  decide (1 ≤ diameterMm) && decide (250 ≤ nickel) &&
    !(decide (2800 ≤ nickel) && decide (nickel ≤ 3100) &&
      decide (2000 ≤ chromium) && decide (chromium ≤ 2200))

/-- Art. 1: the 2,5 % nickel threshold, exactly at it and just below. -/
theorem nickel_boundary :
    inScope 1 250 2000 = true ∧ inScope 1 249 2000 = false := by decide

/-- Art. 1: the diameter threshold of 1 mm, included, and just below it. -/
theorem diameter_boundary :
    inScope 1 500 0 = true ∧ inScope 0 500 0 = false := by decide

/-- Art. 1: 28 % nickel and 20 % chromium, both at the bottom of the exclusion window, exclude
    the wire. -/
theorem exclusion_met : inScope 2 2800 2000 = false := by decide

/-- Art. 1: 31 % nickel and 22 % chromium, both at the top of the window, exclude it too. -/
theorem exclusion_top : inScope 2 3100 2200 = false := by decide

/-- Art. 1: 27,99 % nickel is below the window, so the wire is in scope. -/
theorem exclusion_lower_nickel : inScope 2 2799 2000 = true := by decide

/-- Art. 1: 31,01 % nickel is above the window, so the wire is in scope. -/
theorem exclusion_upper_nickel : inScope 2 3101 2000 = true := by decide

/-- Art. 1: 22,01 % chromium leaves the window, so the wire is in scope. -/
theorem exclusion_chromium : inScope 2 2800 2201 = true := by decide

/-- Art. 1: 28 % nickel with 19,99 % chromium is in scope: the exclusion needs both windows. -/
theorem exclusion_needs_both : inScope 2 2800 1999 = true := by decide

/-- Art. 1: the review is open until it is terminated. -/
def reviewOpen (terminated : Bool) : Bool :=
  !terminated

/-- Art. 1: the review of the named exporter is terminated. -/
theorem review_terminated : reviewOpen true = false := rfl

/-! ## Arts. 2 and 3: the import regimes -/

/-- The status of the applicant's imports: during the review the duty is repealed and the
    imports are registered; at its end the duty is re-imposed and the registration terminated
    (recitals, Arts. 2 and 3). -/
inductive ImportStatus where
  | underReview
  | dutyReimposed
  deriving DecidableEq, Repr

/-- The anti-dumping duty applies to the imports. -/
def dutyApplies : ImportStatus → Bool
  | .underReview => false
  | .dutyReimposed => true

/-- The imports are registered under Art. 14(5) of Regulation (EC) No 384/96. -/
def registered : ImportStatus → Bool
  | .underReview => true
  | .dutyReimposed => false

/-- Arts. 2 and 3: exactly one of the duty and the registration is on. -/
theorem duty_xor_registration (s : ImportStatus) :
    (dutyApplies s) ≠ registered s := by
  cases s <;> decide

/-- Art. 2: the duty applies again from 24 July 2002. -/
def dutyAppliesFrom : Date := ⟨2002, 7, 24⟩

/-- Art. 4: publication on 21 December 2002 (OJ L 348). -/
def published : Date := ⟨2002, 12, 21⟩

/-- Art. 2: the re-imposition is retroactive, 150 days before publication. -/
theorem retroactive : published.toDays - dutyAppliesFrom.toDays = 150 := by decide

/-! ## Art. 4: entry into force -/

/-- Art. 4: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 4: 22 December 2002. -/
theorem entry_eq : entryDate = ⟨2002, 12, 22⟩ := by decide

/-- Art. 4: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: the duty applies from a date before the entry into force. -/
theorem applies_before_entry : dutyAppliesFrom.toDays < entryDate.toDays := by decide

end EuLaw.Trade.NewExporterReview2289
