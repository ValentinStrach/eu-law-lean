import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Autonomous tariff quotas for fishery products:
Council Regulation (EC) No 2448/2000

Source: Council Regulation (EC) No 2448/2000 of 7 November 2000 opening and providing for
the administration of autonomous Community tariff quotas for certain fishery products,
OJ L 282, 8.11.2000, p. 1, ELI <http://data.europa.eu/eli/reg/2000/2448/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the import duties on the Annex goods are suspended at the indicated rate
  for the periods and amounts of the Annex.
* Art. 1(2): the quota covers the imports only where the free-at-frontier price,
  determined under Art. 22 of Regulation 3759/92, is at least equal to the reference
  price.
* Art. 2: the quotas are administered under Arts. 308a to 308c of Regulation 2454/93.
* Art. 3: close cooperation of the Member States and the Commission.
* Art. 4: entry into force on the day of publication (8 November 2000), application from
  1 November 2000, so a week earlier.

Assumptions: prices in cents. Not modelled: the Annex table (rate, periods, amounts), a
CELLAR placeholder, which keeps the act partial.
-/

namespace EuLaw.Customs.FisheryTariffQuotas2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Price condition (Art. 1) -/

/-- The quota covers an import only if the free-at-frontier price is at least the
    reference price (Art. 1(2)). -/
def coveredByQuota (frontierPrice referencePrice : Nat) : Bool :=
  decide (referencePrice ≤ frontierPrice)

/-- At exactly the reference price, covered. -/
theorem at_reference : coveredByQuota 1000 1000 = true := by decide

/-- One unit below, not. -/
theorem below_reference : coveredByQuota 999 1000 = false := by decide

/-- Above, covered. -/
theorem above_reference : coveredByQuota 1001 1000 = true := by decide

/-- A higher reference price never makes an import covered when it was not. -/
theorem not_covered_of_below {p r : Nat} (h : p < r) : coveredByQuota p r = false := by
  unfold coveredByQuota
  exact decide_eq_false (Nat.not_le_of_lt h)

/-! ## Suspension (Art. 1) -/

/-- The duty applicable: suspended, the rate is not charged. -/
def applicableDuty (suspended : Bool) (rate : Nat) : Nat :=
  if suspended then 0 else rate

/-- Suspended, nothing is due. -/
theorem suspended_zero (r : Nat) : applicableDuty true r = 0 := rfl

/-- Not suspended, the rate applies. -/
theorem rate_applies : applicableDuty false 12 = 12 := rfl

/-! ## Management (Art. 2) -/

/-- The management articles of Regulation 2454/93, 308a to 308c. -/
theorem management_articles : 308 + 3 - 308 - 1 + 1 = 3 := by decide

/-- Equal access while the balance permits, as in the quota framework. -/
def access (balance : Nat) : Bool :=
  balance > 0

/-- With a balance. -/
theorem access_positive : access 1 = true := by decide

/-- None at zero. -/
theorem access_zero : access 0 = false := by decide

/-! ## Cooperation and entry into force (Arts. 3 and 4) -/

/-- The two cooperating actors (Art. 3). -/
def cooperating : List String := ["Member States", "Commission"]

/-- Two actors. -/
theorem cooperating_count : cooperating.length = 2 := rfl

/-- Published on 8 November 2000 (OJ L 282). -/
def publishedOn : Date := ⟨2000, 11, 8⟩

/-- Art. 4: entry on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry is the publication day. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 4: application from 1 November 2000. -/
def appliesFrom : Date := ⟨2000, 11, 1⟩

/-- The application precedes publication by a week. -/
theorem application_before_publication :
    appliesFrom.toDays < publishedOn.toDays := by decide

/-- Exactly seven days. -/
theorem application_span : publishedOn.toDays - appliesFrom.toDays = 7 := by decide

end EuLaw.Customs.FisheryTariffQuotas2000
