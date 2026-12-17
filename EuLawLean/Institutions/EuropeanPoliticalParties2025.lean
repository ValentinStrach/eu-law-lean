import EuLawLean.Time.Calendar

/-!
# Regulation (EU, Euratom) 2025/2445: European political parties and foundations

Source: Regulation (EU, Euratom) 2025/2445 of the European Parliament and of the Council on the
statute and funding of European political parties and European political foundations, OJ
L series 2025/2445, ELI <http://data.europa.eu/eli/reg/2025/2445/oj>, text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32025R2445>) on 17 December 2026.

## Legal status on 17 December 2026

* In force (replacing the 2014 regulation on the same subject).

## Provisions modelled

* Art. 3: the registration condition on votes - at least 3 % of the votes cast in at least one
  quarter of the Member States - modelled with the quarter of 27 Member States computed as 7
  (the ceiling), proved sufficient (4 x 7 >= 27) and minimal (4 x 6 < 27), and the 3 %
  threshold proved at its boundary.
* The donation publication band, above EUR 1 500 and up to EUR 3 000 (the band in which the
  donor's prior written consent governs publication): both boundaries proved.
* The funding condition - at least one member in the European Parliament - proved at its
  boundary (0 refused, 1 accepted).

## Assumptions and readings

* Vote shares are in basis points (3 % is 300).
* The number of Member States is 27 at the date of this file; the quarter function is written
  for any number.
* Not modelled: the other 48 articles (registration procedure, funding amounts, donations
  details, prohibitions, controls, the Authority and the committee).
-/

namespace EuLaw.Institutions.EuropeanPoliticalParties2025

/-- Art. 3: the vote threshold, 3 % in basis points. -/
def voteThresholdBp : Nat := 300

/-- A quarter of a number of Member States, rounded up: the minimum number reaching "at least
    one quarter". -/
def quarterCeil (total : Nat) : Nat :=
  (total + 3) / 4

/-- For 27 Member States a quarter is 7 (6.75 rounded up). -/
theorem quarter_27 : quarterCeil 27 = 7 := by decide

/-- Seven States are enough for 27: 4 x 7 >= 27. -/
theorem seven_sufficient : 27 ≤ 4 * quarterCeil 27 := by decide

/-- Six are not: 4 x 6 < 27. -/
theorem six_insufficient : 4 * 6 < 27 := by decide

/-- Art. 3: the votes and States condition - at least 3 % in at least a quarter. -/
def meetsVoteCondition (votesBp statesReached : Nat) : Bool :=
  decide (voteThresholdBp ≤ votesBp) && decide (quarterCeil 27 ≤ statesReached)

/-- Exactly 3 % in exactly 7 States: met. -/
theorem at_both_limits : meetsVoteCondition 300 7 = true := by decide

/-- 2.99 % is not enough. -/
theorem below_threshold : meetsVoteCondition 299 7 = false := by decide

/-- Six States are not enough. -/
theorem too_few_states : meetsVoteCondition 300 6 = false := by decide

/-- The band above 1 500 and up to 3 000 euro, where the donor's consent governs publication. -/
def inConsentBand (amountEur : Nat) : Bool :=
  decide (1500 < amountEur) && decide (amountEur ≤ 3000)

/-- 1 500 is outside: the rule applies above it. -/
theorem at_1500_outside : inConsentBand 1500 = false := by decide

/-- 1 501 is inside. -/
theorem at_1501_inside : inConsentBand 1501 = true := by decide

/-- 3 000 is still inside. -/
theorem at_3000_inside : inConsentBand 3000 = true := by decide

/-- 3 001 is out. -/
theorem at_3001_outside : inConsentBand 3001 = false := by decide

/-- The funding condition: at least one member in the European Parliament. -/
def represents (members : Nat) : Bool :=
  decide (1 ≤ members)

/-- No member: no funding. -/
theorem no_member : represents 0 = false := by decide

/-- One member suffices. -/
theorem one_member : represents 1 = true := by decide

end EuLaw.Institutions.EuropeanPoliticalParties2025
