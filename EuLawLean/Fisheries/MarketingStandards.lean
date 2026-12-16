import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Common marketing standards for certain fishery products: Council Regulation (EC)
No 2406/96

Source: Council Regulation (EC) No 2406/96 of 26 November 1996 laying down common
marketing standards for certain fishery products, OJ L 334, 23.12.1996, p. 1, ELI
<http://data.europa.eu/eli/reg/1996/2406/oj>, consolidated version
01996R2406-20050602, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the definitions (marketing, lot, fishing grounds, presentation, visible
  parasite); the freshness rules without prejudice to the health Directive 91/493/EEC.
* Art. 2: products may be marketed only if they meet the standards, except small
  quantities sold directly by inshore fishermen to retailers or consumers.
* Art. 3: the species covered, saltwater fish of CN 0302 among them, and the standards,
  freshness categories and size categories.
* Art. 4: the freshness category by lot: Extra, A or B for fish, selachii, cephalopods
  and Norway lobsters; Extra or A for shrimps; live Norway lobsters in E.
* Art. 7: the size table, with the kg per fish bounds, e.g. Atlantic herring of size 1
  at 0,250 kg and over.
* Art. 9: sampling for the pelagic species.
* Art. 10: exemptions from minimum sizes for local or regional supplies.
* Art. 13: Member States notify one month before entry into force.
* Art. 14: the Commission report before 31 December 2001 on Art. 6(1).
* Art. 15: the repeal of Regulations 103/76 and 104/76.
* Art. 16: entry into force on 1 January 1997, with Art. 6(1) applying from
  1 January 2000.

Assumptions: weights in grams. Not modelled: the full species list and size tables.
-/

namespace EuLaw.Fisheries.MarketingStandards

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Freshness categories (Art. 4) -/

/-- Art. 4: the number of freshness categories, three for fish and two for shrimps. -/
def freshnessCount (shrimps : Bool) : Nat := if shrimps then 2 else 3

/-- Art. 4: the fish have three categories, Extra, A and B. -/
theorem fish_three : freshnessCount false = 3 := rfl

/-- Art. 4: the shrimps only two, Extra and A. -/
theorem shrimps_two : freshnessCount true = 2 := rfl

/-- The shrimps have one category fewer. -/
theorem shrimps_fewer : freshnessCount true < freshnessCount false := by decide

/-- Art. 4: the categories of a lot. -/
def categories (shrimps : Bool) : List String :=
  if shrimps then ["Extra", "A"] else ["Extra", "A", "B"]

/-- The Extra category is common to both. -/
theorem extra_common : (categories true).head? = (categories false).head? := rfl

/-- The B category exists only for fish. -/
theorem b_only_fish : (categories false).contains "B" ∧ !(categories true).contains "B" := by
  decide

/-- Art. 4(2): the Extra category requires the absence of pressure marks and the like. -/
def extraClear (pressureMarks injuries blemishes : Bool) : Bool :=
  !pressureMarks && !injuries && !blemishes

/-- With none, the Extra conditions hold. -/
theorem extra_ok : extraClear false false false = true := by decide

/-- A pressure mark excludes Extra. -/
theorem extra_with_marks : extraClear true false false = false := rfl

/-! ## The herring size class (Art. 7) -/

/-- Art. 7: the weight of herring of size 1, 250 g and over. -/
def herringSize1Grams : Nat := 250

/-- The maximum number per kg of a 250-gram fish, four. -/
theorem four_per_kg : 1000 / herringSize1Grams = 4 := by decide

/-- A heavier fish means fewer per kg: at 500 g, two. -/
theorem two_per_kg_heavier : 1000 / 500 < 1000 / herringSize1Grams := by decide

/-- Art. 7: whether a weight belongs to size class 1, 250 g and over. -/
def size1 (grams : Nat) : Bool := decide (herringSize1Grams ≤ grams)

/-- A 250-gram herring is size 1. -/
theorem at_250 : size1 250 = true := by decide

/-- A 249-gram one is not. -/
theorem at_249 : size1 249 = false := by decide

/-! ## Marketing conditions (Art. 2) -/

/-- Art. 2: small direct sales by inshore fishermen are exempt from the standards. -/
def standardsApply (directSaleByInshore : Bool) : Bool := !directSaleByInshore

/-- For a direct sale, they do not apply. -/
theorem direct_exempt : standardsApply true = false := rfl

/-- Otherwise they do. -/
theorem otherwise_applies : standardsApply false = true := rfl

/-! ## Dates (Arts. 13, 14 and 16) -/

/-- Art. 16: entry into force on 1 January 1997. -/
def entryDate : Date := ⟨1997, 1, 1⟩

/-- Art. 16: Art. 6(1) applies from 1 January 2000. -/
def article6Date : Date := ⟨2000, 1, 1⟩

/-- The three years between them, 1 095 days. -/
theorem three_years : article6Date.toDays - entryDate.toDays = 1095 := by decide

/-- Art. 16: whether Art. 6(1) applies on a date. -/
def article6Applies (d : Date) : Bool := decide (article6Date.toDays ≤ d.toDays)

/-- On 1 January 2000, it applies. -/
theorem applies_2000 : article6Applies ⟨2000, 1, 1⟩ = true := by decide

/-- On 31 December 1999, not yet. -/
theorem not_1999 : article6Applies ⟨1999, 12, 31⟩ = false := by decide

/-- Art. 13: the notification is one month before the entry, so 1 December 1996. -/
theorem notification_before : (⟨1996, 12, 1⟩ : Date).toDays < entryDate.toDays := by decide

/-- Art. 14: the Commission report before 31 December 2001, after the Art. 6(1) start. -/
theorem report_after : article6Date.toDays < (⟨2001, 12, 31⟩ : Date).toDays := by decide

end EuLaw.Fisheries.MarketingStandards
