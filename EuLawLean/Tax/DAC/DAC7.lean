import EuLawLean.Time.Calendar

/-!
# Directive 2011/16/EU as amended by Directive (EU) 2021/514 (DAC7): reporting by platform
# operators, Art. 8ac and Annex V

Source: consolidated text 02011L0016-20260101,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02011L0016-20260101>.

* Annex V, Section I, A(8): Relevant Activities are (a) the rental of immovable property,
  (b) Personal Services, (c) the sale of Goods, (d) the rental of any mode of transport.
* Section I, B(1)-(2): a Seller is registered on the Platform during the Reportable Period; an
  Active Seller provides a Relevant Activity, or is paid or credited Consideration for one, during
  that period.
* Section I, B(3): a Reportable Seller is an Active Seller, other than an Excluded Seller,
  resident in a Member State or that rented out immovable property located in a Member State.
* Section I, B(4): an Excluded Seller is (a) a Governmental Entity, (b) a listed Entity or a
  related Entity of one, (c) an Entity for which the operator facilitated more than 2 000 rentals
  of immovable property in respect of a Property Listing, or (d) a Seller for which the operator
  facilitated less than 30 sales of Goods and for which the total Consideration did not exceed
  EUR 2 000 during the period.
* Section I, C: the Reportable Period is the calendar year.
* Section III, A(1)-(3): the operator reports no later than 31 January of the year following the
  calendar year in which the Seller is identified as a Reportable Seller; A(4): it informs the
  Seller by the same date.
* Art. 8ac(3): the competent authority exchanges the information within two months following the
  end of the Reportable Period; first exchange for Reportable Periods from 1 January 2023.

So 25 sales and EUR 1 500: excluded; 30 sales (or EUR 2 000.01): reportable. The two conditions
of (d) are cumulative, so either threshold alone makes the Seller reportable.

Assumptions:
* Amounts are in euro cents.
* Point (d) is read as concerning Sellers whose only Relevant Activity is the sale of Goods: read
  literally ("less than 30 Relevant Activities by means of the sale of Goods" and a total
  Consideration up to EUR 2 000), it would exclude a Seller with no sale of Goods at all, for
  example one renting out a flat for EUR 1 000, which contradicts the purpose of the rule.
  `goodsConsideration` is then the Seller's whole Consideration.
* 31 January is a fixed date, not a period, so Reg 1182/71 Art. 3(4) does not move it; whether a
  31 January falling on a weekend (as in 2027) moves to the next working day is a matter of
  national law.

Not modelled: who is a Reporting Platform Operator and where it reports (Section I, A; Section
III, A(1)-(3); registration, Art. 8ac(4)); the due diligence (Section II); the content of the
report (Art. 8ac(2), Section III, B); the 2 000 rentals test per Property Listing is an input.
-/

namespace EuLaw.Tax.DAC.DAC7

open EuLaw.Time

/-- A Seller on a Platform during one Reportable Period (a calendar year). -/
structure Seller where
  isEntity : Bool := false
  /-- B(4)(a). -/
  governmentalEntity : Bool := false
  /-- B(4)(b): stock regularly traded on an established securities market, or related Entity. -/
  listedOrRelated : Bool := false
  /-- Highest number of rentals facilitated in respect of one Property Listing (B(4)(c)). -/
  maxRentalsPerListing : Nat := 0
  /-- Number of sales of Goods facilitated. -/
  goodsSales : Nat := 0
  /-- Consideration paid or credited for them, in euro cents. -/
  goodsConsideration : Nat := 0
  /-- The Seller also carried out other Relevant Activities (rental of property or transport,
      Personal Services). -/
  otherActivities : Bool := false
  /-- B(2): provided a Relevant Activity or was paid Consideration during the period. -/
  active : Bool := true
  /-- B(3): resident in a Member State. -/
  residentInMemberState : Bool := true
  /-- B(3): rented out immovable property located in a Member State. -/
  rentedPropertyInMemberState : Bool := false
  deriving DecidableEq, Repr

/-- The de minimis thresholds of B(4)(d). -/
def maxGoodsSales : Nat := 30
def maxConsiderationCents : Nat := 200000

/-- B(4)(d): fewer than 30 sales of Goods and at most EUR 2 000 of Consideration. -/
def deMinimis (s : Seller) : Bool :=
  !s.otherActivities && s.goodsSales < maxGoodsSales && s.goodsConsideration ≤ maxConsiderationCents

/-- B(4): Excluded Seller. -/
def excluded (s : Seller) : Bool :=
  s.governmentalEntity || s.listedOrRelated ||
    (s.isEntity && s.maxRentalsPerListing > 2000) || deMinimis s

/-- B(3): Reportable Seller. -/
def reportable (s : Seller) : Bool :=
  s.active && !excluded s && (s.residentInMemberState || s.rentedPropertyInMemberState)

/-- Section III, A: reporting deadline for the Reportable Period `year`: 31 January of the next
    year. -/
def reportingDeadline (year : Nat) : Date := ⟨year + 1, 1, 31⟩

/-- Art. 8ac(3): exchange between authorities within two months following the end of the
    Reportable Period. -/
def exchangeDeadline (year : Nat) : Date := (⟨year, 12, 31⟩ : Date).addMonths 2

/-! ## Theorems -/

/-- 30 sales of Goods or more: never excluded under the de minimis rule. -/
theorem not_deMinimis_of_sales (s : Seller) (h : 30 ≤ s.goodsSales) : deMinimis s = false := by
  have : ¬ s.goodsSales < 30 := by omega
  simp [deMinimis, maxGoodsSales, this]

/-- More than EUR 2 000: never excluded under the de minimis rule. -/
theorem not_deMinimis_of_consideration (s : Seller) (h : 200000 < s.goodsConsideration) :
    deMinimis s = false := by
  have : ¬ s.goodsConsideration ≤ 200000 := by omega
  simp [deMinimis, maxConsiderationCents, this]

/-- An active individual resident in a Member State, selling Goods only, is reportable exactly
    when they reach 30 sales or exceed EUR 2 000. -/
theorem goods_seller_reportable (n c : Nat) :
    reportable { goodsSales := n, goodsConsideration := c } = decide (30 ≤ n ∨ 200000 < c) := by
  simp only [reportable, excluded, deMinimis, maxGoodsSales, maxConsiderationCents]
  by_cases h1 : n < 30 <;> by_cases h2 : c ≤ 200000 <;> simp [h1, h2] <;> omega

/-- Selling more never makes a reportable goods seller excluded. -/
theorem reportable_mono (n₁ n₂ c₁ c₂ : Nat) (hn : n₁ ≤ n₂) (hc : c₁ ≤ c₂)
    (h : reportable { goodsSales := n₁, goodsConsideration := c₁ } = true) :
    reportable { goodsSales := n₂, goodsConsideration := c₂ } = true := by
  rw [goods_seller_reportable] at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- A Governmental Entity is never reportable. -/
theorem governmental_not_reportable (s : Seller) (h : s.governmentalEntity = true) :
    reportable s = false := by
  simp [reportable, excluded, h]

/-- The report is always due in January of the following year. -/
theorem reportingDeadline_january (y : Nat) :
    (reportingDeadline y).year = y + 1 ∧ (reportingDeadline y).month = 1 := ⟨rfl, rfl⟩

/-! ## Tests -/

-- 25 sales for EUR 1 500: excluded.
#guard !reportable { goodsSales := 25, goodsConsideration := 150000 }
-- 30 sales for EUR 1 500: reportable (fewer than 30 is required).
#guard reportable { goodsSales := 30, goodsConsideration := 150000 }
-- 29 sales for exactly EUR 2 000: excluded; one more cent: reportable.
#guard !reportable { goodsSales := 29, goodsConsideration := 200000 }
#guard reportable { goodsSales := 29, goodsConsideration := 200001 }
-- 3 sales for EUR 2 500: reportable.
#guard reportable { goodsSales := 3, goodsConsideration := 250000 }
-- A host renting out a flat once for EUR 1 000: reportable (no de minimis for rentals).
#guard reportable { otherActivities := true, goodsConsideration := 100000 }
-- A hotel company with more than 2 000 rentals of one listing: excluded.
#guard !reportable { isEntity := true, otherActivities := true, maxRentalsPerListing := 2500 }
-- A seller resident outside the Union, selling goods: not reportable.
#guard !reportable { goodsSales := 100, residentInMemberState := false }

-- Reportable Period 2026: report by Sunday 31 January 2027, exchange by 28 February 2027.
#guard reportingDeadline 2026 == ⟨2027, 1, 31⟩
#guard Date.weekday (reportingDeadline 2026) == .sunday
#guard exchangeDeadline 2026 == ⟨2027, 2, 28⟩
#guard exchangeDeadline 2027 == ⟨2028, 2, 29⟩

end EuLaw.Tax.DAC.DAC7
