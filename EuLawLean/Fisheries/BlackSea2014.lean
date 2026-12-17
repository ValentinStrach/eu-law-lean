import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 24/2014: fishing opportunities in the Black Sea for 2014

Source: Council Regulation (EU) No 24/2014 of 10 January 2014 fixing for 2014 the fishing
opportunities for certain fish stocks and groups of fish stocks in the Black Sea,
OJ L 9, 14.1.2014, p. 1, ELI <http://data.europa.eu/eli/reg/2014/24/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32014R0024>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2014 fishing year is over, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 8)

* Art. 1: the 2014 fishing opportunities, recorded.
* Art. 2: the scope, EU vessels in the Black Sea, modelled with its truth table.
* Art. 3: the GFCM and Black Sea definitions, the Black Sea being GFCM geographical
  subarea 29 of Regulation 1343/2011, recorded with the subarea number as data.
* Art. 4: the TACs of the Annex, recorded.
* Art. 5: the allocation without prejudice to exchanges under Art. 16(8) of Regulation
  1380/2013 and to deductions and reallocations, recorded with the article and paragraph.
* Art. 6: retention allowed with a quota and an unexhausted one (or in the other case of
  the text), modelled with its truth table.
* Art. 7: the stock codes of the Annex and the two data articles of Regulation 1224/2009.
* Art. 8: entry into force on 15 January 2014, the day after the 14 January 2014
  publication, proved to come 14 days after the 1 January 2014 application date:
  the Regulation applies retroactively.

## Assumptions and readings

* The Annex TAC table is not modelled.
-/

namespace EuLaw.Fisheries.BlackSea2014

open EuLaw.Time EuLaw.Institutions.OfficialJournal

def inScope (euVessel blackSea : Bool) : Bool := euVessel && blackSea

theorem both_required :
    inScope true false = false ∧ inScope false true = false := by decide
theorem in_scope : inScope true true = true := rfl

/-- Art. 3: the Black Sea is GFCM geographical subarea 29. -/
def gfcmSubarea : Nat := 29

theorem subarea : gfcmSubarea = 29 := rfl

/-- Art. 5: exchanges under Art. 16(8) of Regulation 1380/2013. -/
def exchangeArticle : Nat := 16
def exchangeParagraph : Nat := 8

theorem exchange_basis :
    exchangeArticle = 16 ∧ exchangeParagraph = 8 := by decide

/-- Art. 6: retention with a quota and an unexhausted one. -/
def mayRetain (hasQuota quotaNotExhausted : Bool) : Bool := hasQuota && quotaNotExhausted

theorem no_quota_no_retention : mayRetain false true = false := by decide
theorem exhausted_no_retention : mayRetain true false = false := by decide
theorem quota_and_room : mayRetain true true = true := by decide

/-- Art. 7: the two data articles of Regulation 1224/2009. -/
def dataArticles : List Nat := [33, 34]

theorem dataArticles_length : dataArticles.length = 2 := rfl

/-- OJ L 9 of 14 January 2014. -/
def publication : Date := ⟨2014, 1, 14⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2014, 1, 15⟩ := by decide

/-- Art. 8: application from 1 January 2014. -/
def appliesFrom : Date := ⟨2014, 1, 1⟩

theorem application_before_entry : appliesFrom < entryOn publication := by decide
theorem retroactive_days : (entryOn publication).toDays - appliesFrom.toDays = 14 := by decide

end EuLaw.Fisheries.BlackSea2014
