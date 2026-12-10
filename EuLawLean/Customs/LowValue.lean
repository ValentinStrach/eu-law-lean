import EuLawLean.Time.Calendar

/-!
# Low-value consignments: end of the EUR 150 relief, EUR 3 duty, Union handling fee

Sources, texts retrieved from CELLAR on 10 December 2026:
* Council Regulation (EC) No 1186/2009 (duty reliefs), OJ L 324, 10.12.2009, p. 23,
  Arts. 23 and 24 (Chapter V of Title II), in their version before 1 July 2026: consignments of
  goods of negligible value, the intrinsic value of which does not exceed a total of EUR 150 per
  consignment, dispatched direct from a third country to a consignee in the Union, are admitted
  free of import duties (Art. 23); except (a) alcoholic products, (b) perfumes and toilet waters,
  (c) tobacco or tobacco products (Art. 24).
* Council Regulation (EU) 2026/382 of 11 February 2026, OJ L, 2026/382, 18.2.2026, applying from
  1 July 2026: Art. 1 deletes Chapter V of Title II of Regulation 1186/2009 (the brief's
  "planned abolition" is thus adopted and applies). Art. 2: "From 1 July 2026 until
  1 July 2028, a customs duty of EUR 3 per item in a consignment the intrinsic value of which
  does not exceed a total of EUR 150 shall apply instead of the relief", where (a) the
  importation is exempt from VAT under Art. 143(1)(ca) of Directive 2006/112/EC (IOSS), or (b)
  the goods are in a postal consignment within Art. 1(24) of Delegated Regulation 2015/2446.
  Other operators pay the Common Customs Tariff (recital 6). Art. 3: monthly assessment of
  trade diversion from 1 October 2026; by 1 December 2027, assessment of whether the EU Customs
  Data Hub will be operational by 1 July 2028, with a possible proposal to extend.
* Commission Delegated Regulation (EU) 2026/1022 of 30 June 2026, OJ L, 2026/1022, 1.7.2026:
  Art. 1(1) defines in Delegated Regulation 2015/2446 "item" (point 61): "one or more goods in a
  consignment sharing the same tariff classification, description and, if provided ...,
  origin", and redefines "goods in postal consignment" (point 24) as goods in a consignment of
  intrinsic value not exceeding EUR 150 sold in distance sales of imported goods, excluding
  IOSS-exempt imports and goods benefiting from preferential measures.
* Regulation (EU) 2026/2108 (new Union Customs Code), Art. 20(2) to (6), applying from 10 days
  after the delegated act (Art. 287(4)): a Union handling fee of a fixed amount per item for
  handling a request for release for free circulation of goods sold in distance sales, paid by
  the debtor of the customs debt (or the person who would be), non-refundable; lower for goods
  from a customs warehouse for distance sales (Art. 20(4), applicable from 1 July 2028).
  Commission Delegated Regulation (EU) 2026/2152 of 21 September 2026, OJ L, 2026/2152,
  22.10.2026, Art. 1: EUR 2 per item; Art. 2: applies from 1 November 2026.

Correction to the brief: the relief was not merely planned to be abolished in the reform; it was
abolished by Council Regulation 2026/382 with effect from 1 July 2026, replaced until
1 July 2028 by the flat EUR 3 duty per item for IOSS and postal consignments, and a separate
EUR 2 handling fee per item applies from 1 November 2026 under the new Union Customs Code.

Assumptions:
* The relevant date is the date the customs debt is incurred (acceptance of the declaration,
  UCC Art. 77(2)). "Until 1 July 2028" is read as: the EUR 3 duty applies to debts incurred
  before 1 July 2028. An extension under Art. 3(2) of Regulation 2026/382 is not modelled.
* The consignment is dispatched direct from a third country to a consignee in the Union; values
  are intrinsic values in euro cents.
* The handling fee applies to every item of goods sold in distance sales from 1 November 2026,
  whatever the value (Art. 20(2) of Regulation 2026/2108 sets no value limit); the lower amount
  for customs warehouses for distance sales is not modelled.
-/

namespace EuLaw.Customs.LowValue

open EuLaw.Time

/-- How the consignment is declared. -/
inductive Channel where
  /-- Import exempt from VAT under Art. 143(1)(ca) of the VAT Directive (IOSS). -/
  | ioss
  /-- Postal consignment, Art. 1(24) of Delegated Regulation 2015/2446. -/
  | postal
  /-- Any other declaration (for example a courier without IOSS). -/
  | other
  deriving DecidableEq, Repr

/-- Treatment of a low-value consignment for import duty. -/
inductive Treatment where
  /-- Relief under Art. 23 of Regulation 1186/2009 (until 30 June 2026). -/
  | relief
  /-- EUR 3 per item, Art. 2 of Regulation 2026/382. -/
  | flat3
  /-- Common Customs Tariff duties. -/
  | tariff
  deriving DecidableEq, Repr

/-- A consignment. -/
structure Consignment where
  /-- Total intrinsic value, in cents. -/
  value : Nat
  channel : Channel
  /-- Art. 24 of Regulation 1186/2009: alcoholic products, perfumes and toilet waters, tobacco. -/
  excludedGoods : Bool := false
  /-- Goods sold in distance sales of imported goods (for the handling fee). -/
  distanceSale : Bool := true
  /-- Items, each given by (CN code, description, origin): Art. 1(61) of Reg. 2015/2446. -/
  goods : List (Nat × String × String)
  deriving Repr

def reformDate : Date := ⟨2026, 7, 1⟩
def flatEnd : Date := ⟨2028, 7, 1⟩
def feeStart : Date := ⟨2026, 11, 1⟩

/-- Art. 1(61) of Delegated Regulation 2015/2446: goods sharing tariff classification,
    description and origin are one item. -/
def Consignment.items (c : Consignment) : Nat := c.goods.eraseDups.length

/-- The treatment on the date the customs debt is incurred. -/
def treatment (d : Date) (c : Consignment) : Treatment :=
  if d < reformDate then
    if c.value ≤ 15000 && !c.excludedGoods then .relief else .tariff
  else if d < flatEnd then
    if c.value ≤ 15000 && (c.channel == .ioss || c.channel == .postal) then .flat3 else .tariff
  else .tariff

/-- The EUR 3 duty in cents, when applicable (`none`: Common Customs Tariff duties apply, to be
    computed with `EuLaw.Customs.Duty`). -/
def flatDuty (d : Date) (c : Consignment) : Option Nat :=
  match treatment d c with
  | .relief => some 0
  | .flat3 => some (300 * c.items)
  | .tariff => none

/-- Union handling fee in cents (Art. 20(2) of Regulation 2026/2108, Delegated Regulation
    2026/2152). -/
def handlingFee (d : Date) (c : Consignment) : Nat :=
  if feeStart ≤ d && c.distanceSale then 200 * c.items else 0

/-! ## Theorems -/

/-- Until 30 June 2026, an eligible consignment of at most EUR 150 paid no duty. -/
theorem relief_before_reform (d : Date) (c : Consignment) (hd : d < reformDate)
    (hv : c.value ≤ 15000) (he : c.excludedGoods = false) : flatDuty d c = some 0 := by
  simp [flatDuty, treatment, hd, hv, he]

/-- From 1 July 2026 the relief no longer exists, whatever the value and the channel. -/
theorem no_relief_after_reform (d : Date) (c : Consignment) (hd : ¬ d < reformDate) :
    treatment d c ≠ .relief := by
  unfold treatment; simp only [hd, ↓reduceIte]
  split
  · split <;> simp
  · simp

/-- During the transition, the EUR 3 duty does not depend on the declared value (up to
    EUR 150): undervaluation does not reduce it. -/
theorem flat_value_independent (d : Date) (c : Consignment) (v : Nat) (hd1 : ¬ d < reformDate)
    (hd2 : d < flatEnd) (hv : c.value ≤ 15000) (hv' : v ≤ 15000)
    (hch : c.channel = .ioss ∨ c.channel = .postal) :
    flatDuty d c = flatDuty d { c with value := v } := by
  rcases hch with h | h <;> simp [flatDuty, treatment, hd1, hd2, hv, hv', h, Consignment.items]

/-- During the transition, an IOSS or postal consignment of at most EUR 150 pays EUR 3 per item:
    the duty is charged per item, not per parcel. -/
theorem flat_per_item (d : Date) (c : Consignment) (hd1 : ¬ d < reformDate) (hd2 : d < flatEnd)
    (hv : c.value ≤ 15000) (hch : c.channel = .ioss ∨ c.channel = .postal) :
    flatDuty d c = some (300 * c.items) := by
  rcases hch with h | h <;> simp [flatDuty, treatment, hd1, hd2, hv, h]

/-- From 1 July 2028 (absent extension), Common Customs Tariff duties apply. -/
theorem tariff_after_transition (d : Date) (c : Consignment) (hd : ¬ d < flatEnd) :
    treatment d c = .tariff := by
  have : ¬ d < reformDate := by
    intro h; apply hd
    exact Nat.lt_trans h (by decide : reformDate.toDays < flatEnd.toDays)
  simp [treatment, this, hd]

end EuLaw.Customs.LowValue
