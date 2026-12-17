import EuLawLean.Time.Calendar

/-!
# Regulation (EEC) No 1726/77: EEC-Israel Joint Committee Decision No 2/76

Source: Council Regulation (EEC) No 1726/77 of 18 July 1977 on the application of Decision
No 2/76 of the EEC-Israel Joint Committee amending Protocol No 3 of the EEC-Israel Agreement
as regards the rules of origin, OJ L 190, 29.7.1977, p. 1, ELI
<http://data.europa.eu/eli/reg/1977/1726/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31977R1726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* The Decision annexed to the Regulation is not reproduced in the fetched OJ text.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1: the annexed Decision No 2/76 of the EEC-Israel Joint Committee identified as data
  (number 2, year 1976), with its application in the Community and the Regulation's own
  binding force and direct applicability recorded.
* Recitals: the EEC-Israel Agreement signed on 11 May 1975 and in force from 1 July 1975,
  proved to be in force already at the Regulation's publication and entry into force.
* Art. 2: entry into force on the fixed date of 1 September 1977, proved after the
  publication of 29 July 1977, and proved not to follow the twentieth-day default of
  Regulation 1182/71 (which would give 18 August 1977).

## Assumptions and readings

* The Decision's own text (annexed in the OJ) is outside the model; only its identity and
  the Regulation's provisions are modelled.
-/

namespace EuLaw.Institutions.IsraelJointCommittee1977

open EuLaw.Time

/-! ## Art. 1: the annexed Decision -/

/-- Art. 1: the Decision of the EEC-Israel Joint Committee as data. -/
structure Decision where
  number : Nat
  year : Nat
  deriving DecidableEq, Repr

/-- Art. 1: Decision No 2/76. -/
def decision : Decision := ⟨2, 1976⟩

theorem decision_number : decision.number = 2 := rfl
theorem decision_year : decision.year = 1976 := rfl

/-- The Decision is applied in the Community (Art. 1), and the Regulation is binding in its
entirety and directly applicable (Art. 2). -/
def appliesInCommunity : Bool := true
def directlyApplicable : Bool := true

theorem applied : appliesInCommunity = true := rfl
theorem applicable : directlyApplicable = true := rfl

/-! ## Recitals: the Agreement dates -/

/-- The EEC-Israel Agreement was signed on 11 May 1975. -/
def agreementSigned : Date := ⟨1975, 5, 11⟩

/-- And entered into force on 1 July 1975. -/
def agreementInForce : Date := ⟨1975, 7, 1⟩

/-- Signing precedes entry into force. -/
theorem signed_before_in_force : agreementSigned < agreementInForce := by decide

/-! ## Art. 2: entry into force -/

/-- OJ L 190 of 29 July 1977. -/
def publication : Date := ⟨1977, 7, 29⟩

/-- Art. 2: the Regulation enters into force on 1 September 1977, a fixed date. -/
def entryDate : Date := ⟨1977, 9, 1⟩

/-- The Agreement was already in force when the Regulation was published, more than two
years earlier. -/
theorem agreement_in_force_at_publication : agreementInForce < publication := by decide

/-- It was also in force at the Regulation's entry into force. -/
theorem agreement_in_force_at_entry : agreementInForce < entryDate := by decide

/-- Entry follows publication. -/
theorem entry_after_publication : publication < entryDate := by decide

/-- The fixed entry date is not the twentieth day after publication of Regulation 1182/71,
which would have given 18 August 1977. -/
theorem entry_not_twentieth_day : publication.addDays 20 ≠ entryDate := by decide

/-- The Regulation entered into force more than a month after publication. -/
theorem entry_more_than_month : publication.addDays 30 < entryDate := by decide

end EuLaw.Institutions.IsraelJointCommittee1977
