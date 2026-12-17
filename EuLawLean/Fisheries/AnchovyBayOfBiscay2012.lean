import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 694/2012: anchovy in the Bay of Biscay, 2012/13

Source: Council Regulation (EU) No 694/2012 of 27 July 2012 establishing the fishing
opportunities for anchovy in the Bay of Biscay for the 2012/13 fishing season,
OJ L 203, 31.7.2012, p. 26, ELI <http://data.europa.eu/eli/reg/2012/694/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32012R0694>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2012/13 season is over, so its operation is spent.

## Provisions modelled (Art. 1 and Art. 2)

* Art. 1(1): the TAC of 20 700 tonnes and its allocation to Spain (18 630) and France
  (2 070), the sum proved to be exactly the TAC and the Spanish share proved to be
  exactly nine tenths of it.
* Art. 1(2): the three conditions articles of Regulation 43/2012 as data (8, 10, 13).
* Art. 1(3): the analytical TAC classification, with the three provisions of Regulation
  847/96 applied (3(2), 3(3) and 4) as data.
* Art. 2: entry into force on 1 August 2012, the day after the 31 July 2012 publication,
  and application from 1 July 2012, proved to precede the entry by 31 days: the season
  starts retroactively.

## Assumptions and readings

* Quotas are kept in tonnes.
-/

namespace EuLaw.Fisheries.AnchovyBayOfBiscay2012

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the TAC and the allocation -/

def spainQuota : Nat := 18630
def franceQuota : Nat := 2070
def tac : Nat := 20700

/-- The two national quotas add up exactly to the TAC. -/
theorem quotas_sum : spainQuota + franceQuota = tac := by decide

/-- Spain takes exactly nine tenths. -/
theorem spain_nine_tenths : spainQuota * 10 = tac * 9 := by decide

/-- France takes exactly one tenth. -/
theorem france_one_tenth : franceQuota * 10 = tac := by decide

theorem spain_above_france : franceQuota < spainQuota := by decide

/-- The stock is an analytical TAC. -/
def analytical : Bool := true

/-- The conditions article of Regulation 43/2012 as data. -/
def conditionsArticles : List Nat := [8, 10, 13]

theorem conditions_length : conditionsArticles.length = 3 := rfl

/-- The provisions of Regulation 847/96 applied, paragraph data for Art. 3. -/
def regulation847Provisions : List String := ["Art. 3(2)", "Art. 3(3)", "Art. 4"]

theorem provisions_length : regulation847Provisions.length = 3 := rfl
theorem art4_included : "Art. 4" ∈ regulation847Provisions := by decide

/-! ## Art. 2: the season and entry into force -/

def seasonStart : Date := ⟨2012, 7, 1⟩
def seasonEnd : Date := ⟨2013, 6, 30⟩

/-- The season lasts exactly one year. -/
theorem season_one_year : seasonStart.addMonths 12 = ⟨2013, 7, 1⟩ := by decide
theorem season_end_is_eve : seasonEnd.toDays + 1 = (⟨2013, 7, 1⟩ : Date).toDays := by decide

def publication : Date := ⟨2012, 7, 31⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2012, 8, 1⟩ := by decide

/-- The entry comes one month after the season start: 31 days of retroactive application.
-/
theorem retroactive_days : (entryOn publication).toDays - seasonStart.toDays = 31 := by
  decide

end EuLaw.Fisheries.AnchovyBayOfBiscay2012
