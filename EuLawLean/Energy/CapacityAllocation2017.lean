import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2017/459: capacity allocation mechanisms in gas transmission

Source: Commission Regulation (EU) 2017/459 establishing a network code on capacity allocation
mechanisms in gas transmission systems, consolidated version of 1 April 2024
(`02017R0459-20240401`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02017R0459-20240401>) on 17 December 2026, 40
articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 26: the amount set aside at each interconnection point, at least 10 % and up to 20 % of
  the technical capacity, both boundaries proved and the width of the band computed.
* Art. 27: the publication window of the main terms and conditions, a minimum of 1 month and no
  longer than 2 months, all four boundary cases proved.
* Art. 11: the 15-year maximum for offer levels, computed as 180 months.
* Art. 40: entry into force on the twentieth day following publication, proved as an offset
  for any publication date. Unlike many acts, this one has no separate application date: it
  applies as from entry into force, as its Art. 40 states.

## Assumptions and readings

* Percentages are whole points, durations in months.
* Not modelled: the auctions, the incremental capacity process and the remaining articles.
-/

namespace EuLaw.Energy.CapacityAllocation2017

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 26: the band set aside -/

/-- The minimum set-aside, 10 %. -/
def minSetAsidePct : Nat := 10

/-- The maximum set-aside, 20 %. -/
def maxSetAsidePct : Nat := 20

/-- A percentage is in the band when between the two. -/
def inSetAsideBand (pct : Nat) : Bool :=
  decide (minSetAsidePct ≤ pct ∧ pct ≤ maxSetAsidePct)

/-- Ten is in. -/
theorem ten_in : inSetAsideBand 10 = true := by decide

/-- Nine is out. -/
theorem nine_out : inSetAsideBand 9 = false := by decide

/-- Twenty is in. -/
theorem twenty_in : inSetAsideBand 20 = true := by decide

/-- Twenty-one is out. -/
theorem twenty_one_out : inSetAsideBand 21 = false := by decide

/-- The band is ten points wide. -/
theorem band_width : maxSetAsidePct - minSetAsidePct = 10 := by decide

/-! ## Art. 27: the publication window -/

/-- The minimum publication, 1 month. -/
def minPublicationMonths : Nat := 1

/-- The maximum, 2 months. -/
def maxPublicationMonths : Nat := 2

/-- A duration is in the window when between them. -/
def inPublicationWindow (months : Nat) : Bool :=
  decide (minPublicationMonths ≤ months ∧ months ≤ maxPublicationMonths)

/-- Zero months is too short. -/
theorem zero_out : inPublicationWindow 0 = false := by decide

/-- One is in. -/
theorem one_in : inPublicationWindow 1 = true := by decide

/-- Two is in. -/
theorem two_in : inPublicationWindow 2 = true := by decide

/-- Three is too long. -/
theorem three_out : inPublicationWindow 3 = false := by decide

/-! ## Art. 11: the 15-year maximum -/

/-- Fifteen years. -/
def maxOfferYears : Nat := 15

/-- In months, 180. -/
theorem max_offer_months : maxOfferYears * 12 = 180 := by decide

/-! ## Art. 40: entry into force -/

/-- Art. 40: entry into force on the twentieth day following publication. -/
def entryOn (publication : Date) : Date :=
  entryIntoForce publication (some .twentiethDay)

/-- The offset lemma, for any publication date. -/
theorem entryOn_offset (publication : Date) : (entryOn publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

end EuLaw.Energy.CapacityAllocation2017
