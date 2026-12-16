import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Statute and funding of European political parties and foundations: Regulation (EU,
Euratom) 2025/2445

Source: Regulation (EU, Euratom) 2025/2445 of the European Parliament and of the Council of
26 November 2025 on the statute and funding of European political parties and European
political foundations (recast), OJ L 2025/2445, 8.12.2025, ELI
<http://data.europa.eu/eli/reg/2025/2445/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: subject matter, the statute and funding of European political parties and
  foundations.
* Art. 25(1): donations from natural or legal persons of up to EUR 18 000 per year and
  per donor.
* Art. 25: contributions from citizen members also up to EUR 18 000 per year and per
  member.
* Art. 25: for donations and contributions from natural persons above EUR 1 500 and up
  to EUR 3 000 per year, publication requires the donor's prior written consent; above
  EUR 3 000 it is published; at or below EUR 1 500 it is not.
* Art. 25: single donations above EUR 12 000 are reported immediately to the Authority,
  and donations above EUR 3 000 per year and per donor are published.
* Art. 32: the financial sanction scale on irregular sums: 100 % up to EUR 50 000,
  150 % from 50 000 to 100 000, 200 % from 100 000 to 150 000, 250 % above 150 000, up
  to a maximum of 10 % of the annual budget of the party or foundation.

Assumptions: amounts in euro, percentages as whole percents. Not modelled: the
registration conditions and the Authority's procedure articles.
-/

namespace EuLaw.Institutions.PoliticalPartiesFunding

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Donation caps (Art. 25) -/

/-- Art. 25(1): the per-donor annual cap, EUR 18 000. -/
def donationCap : Nat := 18000

/-- Art. 25: a donation is acceptable within the cap. -/
def acceptDonation (amount : Nat) : Bool := decide (amount ≤ donationCap)

/-- Art. 25: at the cap, accepted. -/
theorem at_cap : acceptDonation 18000 = true := by decide

/-- Art. 25: one euro above, refused. -/
theorem above_cap : acceptDonation 18001 = false := by decide

/-- Art. 25: the cap on member contributions, EUR 18 000 a year and per member. -/
def memberContributionCap : Nat := 18000

/-- Art. 25: the two caps coincide. -/
theorem same_cap : memberContributionCap = donationCap := rfl

/-! ## Publication bands (Art. 25) -/

/-- The three publication regimes of a donation. -/
inductive Publication where
  /-- Not published.
      Published only with the donor's consent.
      Published.
      -/
  | notPublished
  | withConsent
  | published
  deriving DecidableEq, Repr

/-- Art. 25: the publication regime by annual amount. -/
def publicationFor (amount : Nat) : Publication :=
  if amount ≤ 1500 then .notPublished
  else if amount ≤ 3000 then .withConsent
  else .published

/-- Art. 25: at the four boundaries of the two bands. -/
theorem publication_bands :
    publicationFor 1500 = .notPublished ∧ publicationFor 1501 = .withConsent ∧
    publicationFor 3000 = .withConsent ∧ publicationFor 3001 = .published :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Art. 25: only above EUR 3 000 is publication unconditional. -/
theorem unconditional_only_above_3000 : publicationFor 3001 = .published := by decide

/-- Art. 25: the immediate report threshold for single donations, EUR 12 000. -/
def reportImmediately (amount : Nat) : Bool := decide (12000 < amount)

/-- Art. 25: at 12 000, no immediate report (strictly above). -/
theorem report_at_12000 : reportImmediately 12000 = false := by decide

/-- Art. 25: at 12 001, reported. -/
theorem report_at_12001 : reportImmediately 12001 = true := by decide

/-! ## Sanction scale (Art. 32) -/

/-- Art. 32: the sanction percentage of the irregular sums. -/
def sanctionPct (irregular : Nat) : Nat :=
  if irregular ≤ 50000 then 100
  else if irregular ≤ 100000 then 150
  else if irregular ≤ 150000 then 200
  else 250

/-- Art. 32: the scale at and around each boundary. -/
theorem sanction_boundaries :
    sanctionPct 50000 = 100 ∧ sanctionPct 50001 = 150 ∧
    sanctionPct 100000 = 150 ∧ sanctionPct 100001 = 200 ∧
    sanctionPct 150000 = 200 ∧ sanctionPct 150001 = 250 := by decide

/-- Art. 32: the smallest irregular sum bears the lowest rate. -/
theorem smallest_rate : sanctionPct 1 = 100 := by decide

/-- Art. 32: the sanction amount before the budget cap. -/
def sanctionAmount (irregular : Nat) : Nat := irregular * sanctionPct irregular / 100

/-- Art. 32: on EUR 10 000, the sanction is 100 %, EUR 10 000. -/
theorem amount_10k : sanctionAmount 10000 = 10000 := by decide

/-- Art. 32: on EUR 60 000, the sanction is 150 %, EUR 90 000. -/
theorem amount_60k : sanctionAmount 60000 = 90000 := by decide

/-- Art. 32: the maximum, 10 % of the annual budget. -/
def finalSanction (irregular annualBudget : Nat) : Nat :=
  min (sanctionAmount irregular) (annualBudget / 10)

/-- Art. 32: the final sanction never exceeds a tenth of the budget. -/
theorem capped (irregular annualBudget : Nat) :
    finalSanction irregular annualBudget ≤ annualBudget / 10 :=
  Nat.min_le_right _ _

/-- Art. 32: a small irregular sum under a large budget is not capped. -/
theorem uncapped_small : finalSanction 10000 1000000 = 10000 := by decide

/-- Art. 32: a large one is cut by the budget cap. -/
theorem capped_large : finalSanction 200000 1000000 = 100000 := by decide

end EuLaw.Institutions.PoliticalPartiesFunding
