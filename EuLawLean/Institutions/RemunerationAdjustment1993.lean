import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (Euratom, ECSC, EC) No 3608/93: remuneration and pensions in 1993

Source: Council Regulation (Euratom, ECSC, EC) No 3608/93 of 20 December 1993 adjusting, with
effect from 1 July 1993, the remuneration and pensions of officials and other servants of the
European Communities and the weightings applied thereto, OJ L 328, 29.12.1993, p. 1, ELI
<http://data.europa.eu/eli/reg/1993/3608/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31993R3608>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on 30 December 1993, the day after the OJ of 29 December 1993,
  while the adjustments apply from 16 May and 1 July 1993: the Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances for grades C4/C5 and C1 to C3, proved ordered.
* Art. 5: the reference date moved from 1 July 1992 to 1 July 1993, proved to be 365 days
  (no leap day in between, unlike the 1987-1988 move of 366).
* Art. 6(1): the seven weightings of 16 May 1993 as data in basis points, the maximum (Italy
  except Varese, 122.8 %) and minimum (Greece, 94.1 %) computed by a fold and proved.
* Art. 6(1), (2): the 16 May 1993 date proved earlier than the 1 July 1993 date.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the tax-scale weighting 3.882198, in millionths, proved between 3 and 4.
* Art. 10: entry into force one day after publication, proved, with both weighting dates proved
  retroactive.

## Assumptions and readings

* Weightings in basis points (122.8 % is 12280), the tax weighting in millionths.
* The salary table of Art. 1 (grade and step figures) is data and is not modelled, nor are the
  full 1 July weighting table of Art. 6(2) and the pensions of Art. 4.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1993

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for grades C4 and C5. -/
def allowanceC4C5 : Nat := 3743

/-- Art. 3: Bfrs per month for grades C1 to C3. -/
def allowanceC1C3 : Nat := 5738

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 5: the reference date -/

/-- The replaced date, 1 July 1992. -/
def oldReferenceDate : Date := ⟨1992, 7, 1⟩

/-- Its replacement, 1 July 1993. -/
def newReferenceDate : Date := ⟨1993, 7, 1⟩

/-- 365 days apart, no leap day in between. -/
theorem reference_span : newReferenceDate.toDays = oldReferenceDate.toDays + 365 := by decide

/-! ## Art. 6(1): the weightings of 16 May 1993 -/

/-- The seven weightings of Art. 6(1), in basis points. -/
def weightings16May : List (String × Nat) :=
  [("Berlin", 11420), ("Munich", 11170), ("Greece", 9410), ("Spain", 11430),
   ("Italy except Varese", 12280), ("Portugal", 10240), ("Culham", 10880)]

theorem weightings16May_length : weightings16May.length = 7 := rfl

/-- The highest is Italy's, 122.8 %. -/
theorem highest : (weightings16May.map (·.2)).foldl max 0 = 12280 := by decide

/-- The lowest is Greece's, 94.1 %. -/
theorem lowest : (weightings16May.map (·.2)).foldl min 100000 = 9410 := by decide

/-- Not all are above 100 %: Greece is below, Italy above. -/
theorem mixed_around_hundred : 9410 < 10000 ∧ 10000 < 12280 := ⟨by decide, by decide⟩

/-- Art. 6(1) applies from 16 May 1993. -/
def firstWeightingDate : Date := ⟨1993, 5, 16⟩

/-- Art. 6(2) applies from 1 July 1993. -/
def secondWeightingDate : Date := ⟨1993, 7, 1⟩

/-- The first date is earlier than the second. -/
theorem dates_ordered : firstWeightingDate < secondWeightingDate := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- The four shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [10849, 16374, 17903, 24409]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 4 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered :
    10849 < 16374 ∧ 16374 < 17903 ∧ 17903 < 24409 := ⟨by decide, by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.882198, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3882198

/-- Above 3. -/
theorem above_three : 3000000 < taxScaleWeightingMillionths := by decide

/-- Below 4. -/
theorem below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 328 of 29 December 1993. -/
def publication : Date := ⟨1993, 12, 29⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The offset lemma. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 30 December 1993. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1993, 12, 30⟩ := by decide

/-- The May weighting date is retroactive. -/
theorem retroactive_may : firstWeightingDate < entryOn publication := by decide

/-- The July weighting date is retroactive too. -/
theorem retroactive_july : secondWeightingDate < entryOn publication := by decide

/-! ## Art. 1: basic salaries of officials (Art. 66 of the Staff Regulations) -/

/-- Art. 1: grade A 1, steps 1 to 6, in Bfrs, from 1 July 1993. -/
def gradeA1 : List Nat := [412056, 433946, 455836, 477726, 499616, 521506]

/-- Art. 1: grade A 3 / LA 3, steps 1 to 8. -/
def gradeA3 : List Nat := [302840, 321110, 339380, 357650, 375920, 394190, 412460, 430730]

/-- Art. 1: A 1 steps rise by 21 890 each. -/
theorem gradeA1_even_steps :
    (List.zipWith (fun a b => b - a) gradeA1 gradeA1.tail).all (· == 21890) = true := by decide

/-- Art. 1: A 3 steps rise by 18 270 each. -/
theorem gradeA3_even_steps :
    (List.zipWith (fun a b => b - a) gradeA3 gradeA3.tail).all (· == 18270) = true := by decide

/-- Art. 1: the top A 3 step overlaps the bottom of A 1. -/
theorem a3_top_above_a1_start : 412056 < 430730 := by decide

/-! ## Art. 2: other servants (Art. 63 of the Conditions of Employment) -/

/-- Art. 2: category A, group I, steps 1 to 4, from 1 July 1993. -/
def groupI : List Nat := [193463, 217427, 241391, 265355]

theorem groupI_even_steps :
    (List.zipWith (fun a b => b - a) groupI groupI.tail).all (· == 23964) = true := by decide

/-! ## Art. 4: pensions -/

/-- Art. 4: pensions accrued by 1 July 1993 are calculated on the Art. 1(a) table from that
    date. -/
def pensionTableFrom : Date := newReferenceDate

def newTableApplies (accrued : Date) : Bool := decide (accrued ≤ pensionTableFrom)

theorem accrued_before : newTableApplies ⟨1990, 3, 1⟩ = true := by decide

/-! ## Art. 7: daily subsistence allowances (Annex VII, Art. 10(1)) -/

/-- Art. 7: Bfrs per day from 1 July 1993 (with household allowance: days 1-15, from day 16;
    without: same split). -/
def subsistenceRates : List (String × List Nat) :=
  [("A 1 to A 3 and LA 3", [2432, 1146, 1671, 959]),
   ("A 4 to A 8, LA 4 to LA 8 and category B", [2360, 1070, 1602, 836]),
   ("Other grades", [2141, 997, 1378, 689])]

theorem drops_from_day_16 :
    subsistenceRates.all (fun r => match r.2 with
      | [a, b, c, d] => decide (b < a) && decide (d < c)
      | _ => false) = true := by decide

end EuLaw.Institutions.RemunerationAdjustment1993
