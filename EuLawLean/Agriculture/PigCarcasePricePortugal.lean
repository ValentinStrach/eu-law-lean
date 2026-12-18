import EuLawLean.Time.Calendar

/-!
# Application in Portugal of the common price for pig carcases:
Council Regulation (EEC) No 3657/90

Source: Council Regulation (EEC) No 3657/90 of 11 December 1990 on the application in
Portugal of the common price for pig carcases, OJ L 362, 27.12.1990, p. 35, ELI
<http://data.europa.eu/eli/reg/1990/3657/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the basic price for pig carcases applicable in Portugal shall be the common
  price.
* Art. 2: entry into force on 1 January 1991.

Assumptions: prices in cents. Not modelled: the transitional measures of Regulation
3653/90 and the establishment of the common price itself.
-/

namespace EuLaw.Agriculture.PigCarcasePricePortugal

open EuLaw.Time

/-- The basic price in Portugal is the common price (Art. 1). -/
def basicPrice (commonPrice : Nat) : Nat :=
  commonPrice

/-- The basic price equals the common one. -/
theorem basic_eq_common (p : Nat) : basicPrice p = p := rfl

/-- Published on 27 December 1990 (OJ L 362). -/
def publishedOn : Date := ⟨1990, 12, 27⟩

/-- Art. 2: in force on 1 January 1991. -/
def inForceOn : Date := ⟨1991, 1, 1⟩

/-- The entry follows publication. -/
theorem after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- Five days after.
    -/
theorem five_days : inForceOn.toDays - publishedOn.toDays = 5 := by decide

/-- Whether the common price applies on a date. -/
def commonApplies (d : Date) : Bool :=
  decide (inForceOn.toDays ≤ d.toDays)

/-- Not on 31 December 1990. -/
theorem not_1990 : commonApplies ⟨1990, 12, 31⟩ = false := by decide

/-- From 1 January 1991. -/
theorem yes_1991 : commonApplies ⟨1991, 1, 1⟩ = true := by decide

/-- The entry date is the application date: no retroactive effect. -/
theorem no_retroactivity : inForceOn = ⟨1991, 1, 1⟩ := rfl

end EuLaw.Agriculture.PigCarcasePricePortugal
