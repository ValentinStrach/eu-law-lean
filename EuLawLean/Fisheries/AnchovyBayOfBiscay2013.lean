import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 713/2013: anchovy in the Bay of Biscay, 2013/14

Source: Council Regulation (EU) No 713/2013 of 23 July 2013 establishing the fishing
opportunities for anchovy in the Bay of Biscay for the 2013/14 fishing season,
OJ L 201, 26.7.2013, p. 8, ELI <http://data.europa.eu/eli/reg/2013/713/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32013R0713>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2013/14 season is over, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1(1): the TAC of 17 100 tonnes and its allocation to Spain (15 390) and France
  (1 710), the sum proved to be exactly the TAC and the Spanish share proved to be exactly
  nine tenths; the TAC proved lower than the previous season's 20 700 tonnes (recorded
  as a figure of the 2012 Regulation, documented in prose only).
* Art. 1(2): the two conditions articles of Regulation 39/2013 as data (8 and 10).
* Art. 1(3): the analytical TAC classification, with the three provisions of Regulation
  847/96 applied (3(2), 3(3) and 4) as data.
* Art. 2: the stock code "ANE/08." for data transmission under Arts 33 and 34 of
  Regulation 1224/2009, its length recorded.
* Art. 3: entry into force on 27 July 2013, the day after the 26 July 2013 publication,
  and application from 1 July 2013, proved to precede the entry by 26 days.

## Assumptions and readings

* Quotas are kept in tonnes.
-/

namespace EuLaw.Fisheries.AnchovyBayOfBiscay2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the TAC and the allocation -/

def spainQuota : Nat := 15390
def franceQuota : Nat := 1710
def tac : Nat := 17100

theorem quotas_sum : spainQuota + franceQuota = tac := by decide
theorem spain_nine_tenths : spainQuota * 10 = tac * 9 := by decide
theorem france_one_tenth : franceQuota * 10 = tac := by decide

/-- The previous season's TAC, for comparison, in tonnes. -/
def tac2012 : Nat := 20700

/-- The 2013/14 TAC is 3 600 tonnes lower than the 2012/13 one. -/
theorem tac_lower : tac < tac2012 := by decide
theorem tac_drop : tac2012 - tac = 3600 := by decide

def analytical : Bool := true
def conditionsArticles : List Nat := [8, 10]

theorem conditions_length : conditionsArticles.length = 2 := rfl

def regulation847Provisions : List String := ["Art. 3(2)", "Art. 3(3)", "Art. 4"]

theorem provisions_length : regulation847Provisions.length = 3 := rfl

/-! ## Art. 2: the stock code -/

def stockCode : String := "ANE/08."

theorem stock_code_length : stockCode.length = 7 := by decide

/-- The data articles of Regulation 1224/2009 referenced. -/
def dataArticles : List Nat := [33, 34]

theorem dataArticles_length : dataArticles.length = 2 := rfl

/-! ## Art. 3: the season and entry into force -/

def seasonStart : Date := ⟨2013, 7, 1⟩
def seasonEnd : Date := ⟨2014, 6, 30⟩

theorem season_one_year : seasonStart.addMonths 12 = ⟨2014, 7, 1⟩ := by decide
theorem season_end_is_eve : seasonEnd.toDays + 1 = (⟨2014, 7, 1⟩ : Date).toDays := by decide

def publication : Date := ⟨2013, 7, 26⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2013, 7, 27⟩ := by decide

theorem retroactive_days : (entryOn publication).toDays - seasonStart.toDays = 26 := by
  decide

end EuLaw.Fisheries.AnchovyBayOfBiscay2013
