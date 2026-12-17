import EuLawLean.Time.Calendar

/-!
# Regulation (EC) No 889/2008: detailed rules for organic production

Source: Commission Regulation (EC) No 889/2008 laying down detailed rules for the
implementation of Council Regulation (EC) No 834/2007 on organic production and labelling of
organic products, consolidated version of 1 January 2021 (`02008R0889-20210101`), retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/02008R0889-20210101>) on
17 December 2026, 144 articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 3(2): manure spread on the holding may not exceed 170 kg of nitrogen per year and
  hectare of agricultural area. The limit is modelled with a strict exceedance, proved on both
  sides (170 accepted, 171 exceeded).
* Art. 15(1): the total stocking density shall not exceed the limit of Art. 3(2). The
  cross-reference is modelled by definition: the stocking limit IS the manure limit, so the
  exceedance test is shared, and the shared constant is proved to be 170.
* Art. 14(5): poultry shall have access to an open air area for at least one third of their
  life, modelled with an exact cross-multiplied comparison (12 of 36 months accepted, 11
  refused).

## Assumptions and readings

* Nitrogen is counted in whole kilograms per hectare and year; durations in months.
* Not modelled: the 141 other articles (conversion, livestock feed, pest control, packaging,
  labelling, imports, controls and the annexes).
-/

namespace EuLaw.Agriculture.OrganicProduction2008

/-! ## Art. 3(2): the nitrogen limit -/

/-- The manure limit, 170 kg of nitrogen per year and hectare. -/
def manureNitrogenLimit : Nat := 170

/-- Exceeding the limit is a strict comparison, the limit itself being allowed. -/
def exceedsLimit (applied : Nat) : Bool :=
  decide (manureNitrogenLimit < applied)

/-- Exactly 170 is allowed. -/
theorem at_limit_allowed : exceedsLimit 170 = false := by decide

/-- 171 is not. -/
theorem above_limit : exceedsLimit 171 = true := by decide

/-- Nothing applied is trivially allowed. -/
theorem zero_allowed : exceedsLimit 0 = false := by decide

/-! ## Art. 15(1): the stocking density cross-reference -/

/-- Art. 15(1) refers to the same limit as Art. 3(2), so the stocking limit is defined as it. -/
def stockingNitrogenLimit : Nat :=
  manureNitrogenLimit

/-- The two limits are the same number, 170. -/
theorem stocking_same : stockingNitrogenLimit = 170 := rfl

/-- And the exceedance test is literally the same. -/
theorem stocking_exceeds_same (applied : Nat) :
    decide (stockingNitrogenLimit < applied) = exceedsLimit applied := rfl

/-- A stocking of 171 kg is refused, as a manure application of 171 kg. -/
theorem stocking_171_refused : decide (stockingNitrogenLimit < 171) = true := by decide

/-! ## Art. 14(5): poultry open air -/

/-- Poultry have open air for at least one third of their life, cross-multiplied exactly. -/
def openAirSufficient (openAirMonths lifeMonths : Nat) : Bool :=
  decide (lifeMonths ≤ 3 * openAirMonths)

/-- Twelve months of thirty-six is exactly one third: accepted. -/
theorem twelve_of_thirty_six : openAirSufficient 12 36 = true := by decide

/-- Eleven is refused. -/
theorem eleven_of_thirty_six : openAirSufficient 11 36 = false := by decide

/-- More than a third is accepted. -/
theorem twenty_of_thirty_six : openAirSufficient 20 36 = true := by decide

end EuLaw.Agriculture.OrganicProduction2008
