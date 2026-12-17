import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 2470/96: extension of the plant variety right for potatoes

Source: Council Regulation (EC) No 2470/96 of 17 December 1996 providing for an extension
of the terms of a Community plant variety right in respect of potatoes, OJ L 335,
24.12.1996, p. 10, ELI <http://data.europa.eu/eli/reg/1996/2470/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/31996R2470>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the five-year extension of the Community plant variety right duration for
  potato varieties under Art. 19(1) of Regulation 2100/94, modelled as an extension of
  five years, reduced by prior national protection.
* Art. 1(2): the reduction by the longest full-year period of effective national
  protection, modelled by a saturating subtraction, proved to leave the full five years
  without a national right, to fall by one year per national year, to vanish at five
  years and to stay at zero beyond, with monotonicity proved.
* Art. 2: entry into force on 25 December 1996, the day after the 24 December 1996
  publication.
* The two referenced provisions of Regulation 2100/94 (Art. 19(1) and Art. 116(4)) as
  data, proved distinct.

## Assumptions and readings

* The base duration of Art. 19(1) of Regulation 2100/94 is a parameter of the model, as
  that Regulation is not modelled here.
-/

namespace EuLaw.Agriculture.PotatoVarietyRight1996

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the extension -/

/-- Art. 1(1): the extension is five years. -/
def extensionYears : Nat := 5

/-- Art. 1(2): the extension reduced by the longest full-year national protection period,
    with a floor of zero. -/
def reducedExtension (nationalYears : Nat) : Nat := extensionYears - nationalYears

/-- Without national protection, the full five years apply. -/
theorem full_without_national : reducedExtension 0 = 5 := rfl

/-- One year of national protection takes one year off. -/
theorem one_year_less : reducedExtension 1 = 4 := rfl

/-- Five years exhaust it. -/
theorem exhausted_at_five : reducedExtension 5 = 0 := rfl

/-- Beyond five years it stays at zero. -/
theorem zero_beyond : reducedExtension 10 = 0 := rfl

/-- The reduced extension never grows with longer prior protection. -/
theorem monotone_decreasing (n : Nat) : reducedExtension (n + 1) ≤ reducedExtension n := by
  unfold reducedExtension
  omega

/-- And it never exceeds the five years. -/
theorem at_most_five (n : Nat) : reducedExtension n ≤ extensionYears := by
  unfold reducedExtension
  omega

/-- The total duration is the base duration of Regulation 2100/94 plus the reduced
    extension. -/
def totalDuration (baseDuration nationalYears : Nat) : Nat :=
  baseDuration + reducedExtension nationalYears

theorem total_without_national (base : Nat) : totalDuration base 0 = base + 5 := rfl

theorem total_monotone_in_base (n : Nat) {b b' : Nat} (h : b ≤ b') :
    totalDuration b n ≤ totalDuration b' n := by
  unfold totalDuration
  omega

/-! ## The referenced provisions -/

/-- Art. 1 references Art. 19(1) and Art. 116(4) of Regulation 2100/94. -/
def referencedProvisions : List String := ["Art. 19(1)", "Art. 116(4)"]

theorem referenced_length : referencedProvisions.length = 2 := rfl
theorem distinct_articles : "Art. 19(1)" ≠ "Art. 116(4)" := by decide

/-! ## Art. 2: entry into force -/

/-- OJ L 335 of 24 December 1996. -/
def publication : Date := ⟨1996, 12, 24⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 25 December 1996. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1996, 12, 25⟩ := by decide

end EuLaw.Agriculture.PotatoVarietyRight1996
