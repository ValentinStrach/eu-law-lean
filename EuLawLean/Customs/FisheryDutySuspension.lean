import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Suspension of tariff duties on fishery products from Ceuta and Melilla:
Council Regulation (EC) No 1140/2004

Source: Council Regulation (EC) No 1140/2004 suspending the autonomous Common Customs
Tariff duties on certain fishery products originating in Ceuta and Melilla, ELI
<http://data.europa.eu/eli/reg/2004/1140/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the autonomous Common Customs Tariff duties are totally suspended for the
  products of the Annex originating in Ceuta and Melilla.
* Art. 2: the proof of origin follows Regulation (EC) No 82/2001, the origin rules for
  trade with Ceuta and Melilla (modelled separately in Trade/CeutaMelillaOrigin).
* Art. 3: entry into force on the third day following publication.
* Annex: the whole Chapter 3 (fish, crustaceans, molluscs) and a list of prepared or
  preserved fish codes of heading 1604, among them salmon twice (1604 11 00 whole, 1604 20 10
  preparations), herrings, sardines, tunas, mackerel, anchovies and surimi.

Assumptions: none. Not modelled: the whole of the Annex list, which continues beyond the
printed extract.
-/

namespace EuLaw.Customs.FisheryDutySuspension

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Annex codes -/

/-- The whole Chapter 3 is covered. -/
def wholeChapter : String := "3"

/-- The prepared fish codes read in the Annex. -/
def preparedCodes : List String :=
  ["1604 11 00", "1604 12", "1604 13", "1604 14", "1604 15", "1604 16 00",
   "1604 19 10", "1604 19 50", "1604 20 05", "1604 20 10"]

/-- Ten prepared codes read. -/
theorem prepared_count : preparedCodes.length = 10 := rfl

/-- Whether a code is covered by the suspension. -/
def coveredCode (c : String) : Bool := c == wholeChapter || preparedCodes.contains c

/-- The whole Chapter 3 is covered. -/
theorem chapter_covered : coveredCode "3" = true := by decide

/-- A prepared salmon code is covered. -/
theorem salmon_covered : coveredCode "1604 11 00" = true := by decide

/-- An unrelated code is not. -/
theorem unrelated_not : coveredCode "9999" = false := by decide

/-- Salmon appears under two codes, whole and preparations. -/
def salmonCodes : List String := ["1604 11 00", "1604 20 10"]

/-- Two salmon codes. -/
theorem salmon_twice : salmonCodes.length = 2 ∧
    salmonCodes.all preparedCodes.contains = true := by decide

/-! ## Origin (Arts. 1 and 2) -/

/-- The two territories of origin, Ceuta and Melilla. -/
def originTerritories : List String := ["Ceuta", "Melilla"]

/-- Two territories. -/
theorem territory_count : originTerritories.length = 2 := rfl

/-- Whether a product of a given origin benefits: the origin must be one of the two. -/
def benefits (origin : String) : Bool :=
  originTerritories.contains origin && coveredCode "3"

/-- A Ceuta product benefits. -/
theorem ceuta_benefits : benefits "Ceuta" = true := by decide

/-- A Melilla product benefits. -/
theorem melilla_benefits : benefits "Melilla" = true := by decide

/-- A third-country product does not. -/
theorem other_not : benefits "Canada" = false := by decide

/-- Art. 2: the proof of origin follows Regulation 82/2001. -/
def proofRegulation : String := "Regulation (EC) No 82/2001"

/-- The proof regulation is the Ceuta and Melilla one. -/
theorem proof_is_ceuta : proofRegulation = "Regulation (EC) No 82/2001" := rfl

/-! ## The duty suspension (Art. 1) -/

/-- The applicable duty: zero when suspended, the tariff otherwise. -/
def applicableDuty (tariff : Nat) (suspended : Bool) : Nat :=
  if suspended then 0 else tariff

/-- Suspended, the duty is zero whatever the tariff. -/
theorem suspended_zero (tariff : Nat) : applicableDuty tariff true = 0 := rfl

/-- Not suspended, the tariff applies. -/
theorem normal_duty : applicableDuty 12 false = 12 := rfl

/-- A 12 % tariff is not zero. -/
theorem normal_not_zero : applicableDuty 12 false ≠ 0 := by decide

/-! ## Entry into force (Art. 3) -/

/-- Art. 3: entry on the third day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some (.nthDayFollowing 3))

/-- Art. 3: three days after. -/
theorem entry_three (d : Date) : (entryRule d).toDays = d.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d (.nthDayFollowing 3) 3 rfl

/-- Art. 3: a publication on 1 January 2026 gives an entry on 4 January 2026. -/
theorem entry_example : entryRule ⟨2026, 1, 1⟩ = ⟨2026, 1, 4⟩ := by decide

end EuLaw.Customs.FisheryDutySuspension
