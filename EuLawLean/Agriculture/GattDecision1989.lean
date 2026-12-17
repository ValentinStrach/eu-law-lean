import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 3488/89: method of decision for agricultural products

Source: Council Regulation (EEC) No 3488/89 of 21 November 1989 laying down the method of
decision for certain provisions laid down for agricultural products in the framework of
Mediterranean agreements, OJ L 340, 23.11.1989, p. 2, ELI
<http://data.europa.eu/eli/reg/1989/3488/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31989R3488>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the wine quantities of the five countries for wine up to 15 % vol and of Cyprus
  for liqueur wine, in hectolitres, as data, their total proved to be 927 000 hl and
  Yugoslavia's allocation proved the largest.
* Art. 2: the fruit and vegetable quantities as data (oranges for five countries,
  mandarins for two, lemons for three, table grapes for Cyprus and tomatoes for Morocco),
  the oranges' total proved to be 660 000 t with Israel's the largest, and the April and
  May tomato sub-quotas proved to fit within the Moroccan 86 000 t.
* Art. 3: entry into force on the third day following the 23 November 1989 publication,
  the third day being Sunday 26 November, so proved to be Monday 27 November 1989.

## Assumptions and readings

* The special frontier price and entry price procedures referenced (Art. 83 of Regulation
  822/87, Art. 33 of Regulation 1035/72) are recorded by article number only.
-/

namespace EuLaw.Agriculture.GattDecision1989

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the wine quantities (hectolitres) -/

def wineQuantities : List (String × Nat) :=
  [⟨"Algeria", 160000⟩, ⟨"Cyprus", 26000⟩, ⟨"Morocco", 75000⟩, ⟨"Tunisia", 150000⟩,
   ⟨"Yugoslavia", 516000⟩]

theorem wine_total : (wineQuantities.map (·.2)).sum = 927000 := by decide
theorem wine_max : (wineQuantities.map (·.2)).foldl max 0 = 516000 := by decide
theorem wine_countries : wineQuantities.length = 5 := rfl

/-- The liqueur wine allocation of Cyprus. -/
def cyprusLiqueurHl : Nat := 73000

/-- Cyprus' liqueur wine allocation (73 000 hl) exceeds its ordinary wine allocation
(26 000 hl).
-/
theorem cyprus_liqueur_above_ordinary : 26000 < cyprusLiqueurHl := by decide

/-! ## Art. 2: the fruit and vegetable quantities (tonnes) -/

def orangeQuantities : List (String × Nat) :=
  [⟨"Cyprus", 67000⟩, ⟨"Egypt", 7000⟩, ⟨"Israel", 293000⟩, ⟨"Morocco", 265000⟩,
   ⟨"Tunisia", 28000⟩]

theorem orange_total : (orangeQuantities.map (·.2)).sum = 660000 := by decide
theorem orange_max : (orangeQuantities.map (·.2)).foldl max 0 = 293000 := by decide
theorem orange_min : (orangeQuantities.map (·.2)).foldl min 1000000 = 7000 := by decide

/-- The Moroccan tomato quota, with its April and May sub-quotas. -/
def tomatoQuota : Nat := 86000
def tomatoApril : Nat := 15000
def tomatoMay : Nat := 10000

theorem tomato_subquotas_fit : tomatoApril + tomatoMay ≤ tomatoQuota := by decide

/-- The two sub-quotas are under half the annual quota. -/
theorem tomato_subquotas_small : 2 * (tomatoApril + tomatoMay) ≤ tomatoQuota := by decide

/-- The other product allocations as data. -/
def otherAllocations : List (String × Nat) :=
  [⟨"mandarins, Israel", 14200⟩, ⟨"mandarins, Morocco", 110000⟩,
   ⟨"lemons, Cyprus", 15000⟩, ⟨"lemons, Israel", 6400⟩, ⟨"lemons, Turkey", 12000⟩,
   ⟨"grapes, Cyprus", 10500⟩]

theorem other_length : otherAllocations.length = 6 := rfl

/-- The Moroccan mandarins allocation is the largest of those.
-/
theorem mandarins_max : (otherAllocations.map (·.2)).foldl max 0 = 110000 := by decide

/-! ## Art. 3: entry into force -/

def publication : Date := ⟨1989, 11, 23⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

/-- The third day is Sunday 26 November 1989. -/
theorem third_day : (⟨1989, 11, 26⟩ : Date).toDays = publication.toDays + 3 := by decide

/-- Entry into force is on Monday 27 November 1989.
-/
theorem entryIntoForce_eq : entryOn publication = ⟨1989, 11, 27⟩ := by decide

theorem entry_after_publication : publication < entryOn publication := by decide

end EuLaw.Agriculture.GattDecision1989
