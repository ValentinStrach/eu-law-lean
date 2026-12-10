import EuLawLean.Health.Regime

/-!
# Supplementary protection certificate (SPC) and the paediatric extension

Regulation (EC) No 469/2009 (consolidated 02009R0469-20190701; the 2019 amendment, Regulation
2019/933, added the manufacturing waiver, not modelled):
* Art. 13(1): the SPC takes effect at the end of the lawful term of the basic patent, for a
  period equal to the time between the filing of the patent application and the first MA in the
  Union, reduced by five years.
* Art. 13(2): at most five years.
* Art. 13(3): both periods are extended by six months when Art. 36 of Regulation 1901/2006
  applies (paediatric extension), only once.
* Recital 9: the holder of both patent and SPC should enjoy at most fifteen years of exclusivity
  from the first MA in the Union. This is not a separate rule: it follows from Art. 13(1) when
  the patent term is 20 years (theorem `spc_fifteen_years`).

Regulation (EC) No 1901/2006, Art. 36: six-month extension when the MA application includes the
results of all studies under an agreed PIP (and, for national procedures, the product is
authorised in all Member States, Art. 36(3)); not for designated orphan products (Art. 36(4)),
which get two more years of market exclusivity instead (Art. 37). New law: Dir 2026/2649 Art. 88
keeps the six-month extension (without the orphan exclusion).

Case law:
* C-471/14 Seattle Genetics (2015): the date of the first MA in the Union is the date of
  notification of the MA decision to its addressee. The model takes that date as `firstMA`.
* C-125/10 Merck Sharp & Dohme (2011): an SPC may be granted with a zero or negative duration,
  so that the paediatric extension runs from the (theoretical) negative expiry; the six months
  are then partly or wholly absorbed. Here the paediatric extension is added to the signed
  duration: protection beyond the patent is `max 0 (min (gap - 60) 60 + 6)` months.

Assumptions: the basic patent has the standard 20-year term from filing (Art. 63(1) EPC) and is
not lapsed; time is counted with `Date.addMonths` (patent expiry on the twentieth anniversary of
filing; national offices count the last day differently by one day, which is ignored). The
pending SPC reform (unitary SPC, recast) is not modelled.
-/

namespace EuLaw.Health.SPC

open EuLaw.Time EuLaw.Health

/-! ## Months -/

/-- Art. 13(1) and (2): SPC duration in months, from the months `gap` between the patent filing
    and the first MA (a negative raw duration gives 0, no SPC). -/
def spcMonths (gap : Nat) : Nat := min 60 (gap - 60)

/-- Months of protection after the filing date: patent (240 months), SPC, and the paediatric
    extension `p` (6 or 0), applied to the signed duration (C-125/10). -/
def protectionMonths (gap p : Nat) : Nat := max 240 (min (gap + 180 + p) (300 + p))

/-- Art. 13(2): an SPC lasts at most five years. -/
theorem spcMonths_le (gap : Nat) : spcMonths gap ≤ 60 := Nat.min_le_left _ _

/-- No SPC (zero duration) when the first MA came within five years of the filing. -/
theorem spcMonths_zero (gap : Nat) : spcMonths gap = 0 ↔ gap ≤ 60 := by
  unfold spcMonths; omega

/-- The SPC duration formula: min(5 years, (MA date - filing date) - 5 years). -/
theorem spcMonths_formula (gap : Nat) (_h : 60 ≤ gap) : spcMonths gap = min 60 (gap - 60) := rfl

/-- Recital 9: patent plus SPC never extend beyond fifteen years after the first MA, unless the
    patent itself runs longer. -/
theorem spc_fifteen_years (gap : Nat) : 240 + spcMonths gap ≤ max 240 (gap + 180) := by
  unfold spcMonths; omega

/-- The total term is the patent plus the SPC when there is no paediatric extension. -/
theorem protectionMonths_no_paed (gap : Nat) : protectionMonths gap 0 = 240 + spcMonths gap := by
  unfold protectionMonths spcMonths; omega

/-- With a positive SPC the paediatric extension adds exactly six months. -/
theorem paed_adds_six (gap : Nat) (h : 60 ≤ gap) :
    protectionMonths gap 6 = protectionMonths gap 0 + 6 := by
  unfold protectionMonths; omega

/-- C-125/10: with a negative SPC duration of less than six months, the paediatric extension
    still gives some protection beyond the patent. -/
theorem merck_negative (gap : Nat) (h1 : 54 < gap) (h2 : gap < 60) :
    spcMonths gap = 0 ∧ 240 < protectionMonths gap 6 := by
  unfold spcMonths protectionMonths; omega

/-- Overall bound with the paediatric extension: 15.5 years after the first MA, 25.5 years after
    the filing, unless the patent runs longer. -/
theorem protection_bounds (gap : Nat) :
    protectionMonths gap 6 ≤ max 240 (gap + 186) ∧ protectionMonths gap 6 ≤ 306 := by
  unfold protectionMonths; omega

/-- Monotonicity: a later first MA never shortens the protection. -/
theorem protectionMonths_mono {g₁ g₂ : Nat} (h : g₁ ≤ g₂) (p : Nat) :
    protectionMonths g₁ p ≤ protectionMonths g₂ p := by
  unfold protectionMonths; omega

/-! ## Dates -/

/-- Facts for an SPC. -/
structure Case where
  /-- Filing date of the basic patent. -/
  filing : Date
  /-- First MA in the Union: date of notification of the decision (C-471/14). -/
  firstMA : Date
  /-- Reg 1901/2006 Art. 36 (or Dir 2026/2649 Art. 88): PIP results included. -/
  paediatric : Bool := false
  /-- Designated orphan product under the old law: no SPC extension (Art. 36(4)). -/
  orphanOld : Bool := false
  deriving Repr

/-- Paediatric months: 6, or 0. -/
def Case.paedMonths (c : Case) : Nat := if c.paediatric && !c.orphanOld then 6 else 0

/-- Expiry of the basic patent. -/
def Case.patentExpiry (c : Case) : Date := c.filing.addMonths 240

/-- Art. 13(1) to (3): the earlier of fifteen years after the first MA and five years after
    the patent, plus the paediatric months. -/
def Case.candidate (c : Case) : Date :=
  Date.earlier (c.firstMA.addMonths (180 + c.paedMonths)) (c.filing.addMonths (300 + c.paedMonths))

/-- Expiry of the SPC (with any paediatric extension), `none` if it gives no protection beyond
    the patent. -/
def Case.spcExpiry (c : Case) : Option Date :=
  if c.patentExpiry < c.candidate then some c.candidate else none

/-- End of patent-based protection: the later of the patent and the SPC. -/
def Case.protectionEnd (c : Case) : Date :=
  match c.spcExpiry with
  | some e => e
  | none => c.patentExpiry

/-- Recital 9 in dates: an SPC never runs beyond fifteen years (fifteen and a half with the
    paediatric extension) after the first MA. -/
theorem spcExpiry_le_fifteen (c : Case) (e : Date) (h : c.spcExpiry = some e) :
    e ≤ c.firstMA.addMonths (180 + c.paedMonths) := by
  unfold Case.spcExpiry at h
  split at h
  · cases h; exact Date.earlier_le_left _ _
  · cases h

/-- Art. 13(2) in dates: never more than five years (plus six months) after the patent. -/
theorem spcExpiry_le_five (c : Case) (e : Date) (h : c.spcExpiry = some e) :
    e ≤ c.filing.addMonths (300 + c.paedMonths) := by
  unfold Case.spcExpiry at h
  split at h
  · cases h; exact Date.earlier_le_right _ _
  · cases h

/-- The protection never ends before the patent. -/
theorem patent_le_protectionEnd (c : Case) : c.patentExpiry ≤ c.protectionEnd := by
  unfold Case.protectionEnd
  split
  · rename_i e h
    unfold Case.spcExpiry at h
    split at h
    · cases h; rename_i hl; exact Nat.le_of_lt hl
    · cases h
  · exact Nat.le_refl _

/-- Old law: an orphan product gets no paediatric SPC extension (Reg 1901/2006 Art. 36(4)). -/
theorem orphan_no_paed (c : Case) (h : c.orphanOld = true) : c.paedMonths = 0 := by
  simp [Case.paedMonths, h]

end EuLaw.Health.SPC
