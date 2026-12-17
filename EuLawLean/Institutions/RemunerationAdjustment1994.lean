import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (ECSC, EC, Euratom) No 3161/94: remuneration and pensions from 1 July 1994

Source: Council Regulation (ECSC, EC, Euratom) No 3161/94 of 19 December 1994 adjusting, with
effect from 1 July 1994, the remuneration and pensions of officials and other servants of the
European Communities and the weightings applied thereto, OJ L 335, 23.12.1994, p. 1, ELI
<http://data.europa.eu/eli/reg/1994/3161/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31994R3161>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 10: entry into force on 24 December 1994, the day after the OJ of 23 December 1994,
  while the adjustments apply from 1 July 1994: the Regulation is retroactive.

## Provisions modelled

* Art. 3: the fixed allowances for grades C4/C5 and C1 to C3, proved ordered.
* Art. 5: the reference date moved from 1 July 1993 to 1 July 1994, proved to be 365 days.
* Art. 6(1): the seventeen weightings of 1 July 1994 as data in basis points, the maximum
  (Denmark, 120.3 %) and the minimum (Greece, 80.2 %) computed by a fold and proved.
* Art. 6(2): the weightings of the three accession States (Finland, Austria, Sweden) at 100
  from 1 January 1995, each proved 100 and the date proved after 1 July 1994.
* Art. 8: the four shiftwork allowances, proved strictly increasing.
* Art. 9: the tax-scale weighting 3.901609, in millionths, proved between 3 and 4.
* Art. 10: entry into force one day after publication, proved, with the July date proved
  retroactive.

## Assumptions and readings

* Weightings in basis points (120.3 % is 12030), the tax weighting in millionths.
* The salary table of Art. 1, pensions (Art. 4) and the remaining allowances are data, not
  modelled.
-/

namespace EuLaw.Institutions.RemunerationAdjustment1994

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: fixed allowances -/

/-- Art. 3: Bfrs per month for grades C4 and C5. -/
def allowanceC4C5 : Nat := 3762

/-- Art. 3: Bfrs per month for grades C1 to C3. -/
def allowanceC1C3 : Nat := 5767

/-- The lower grades get the smaller allowance. -/
theorem lower_grades_smaller : allowanceC4C5 < allowanceC1C3 := by decide

/-! ## Art. 5: the reference date -/

/-- The replaced date, 1 July 1993. -/
def oldReferenceDate : Date := ⟨1993, 7, 1⟩

/-- Its replacement, 1 July 1994. -/
def newReferenceDate : Date := ⟨1994, 7, 1⟩

/-- 365 days apart, 1994 not being a leap year. -/
theorem reference_span : newReferenceDate.toDays = oldReferenceDate.toDays + 365 := by decide

/-! ## Art. 6(1): the weightings of 1 July 1994 -/

/-- The seventeen weightings of Art. 6(1), in basis points. -/
def weightings : List (String × Nat) :=
  [("Belgium", 10000), ("Denmark", 12030), ("Germany", 11140), ("Bonn", 10160),
   ("Karlsruhe", 9980), ("Munich", 11030), ("Greece", 8020), ("Spain", 8800),
   ("France", 11320), ("Ireland", 9210), ("Italy", 9420), ("Varese", 9030),
   ("Luxembourg", 10000), ("Netherlands", 10300), ("Portugal", 8050),
   ("United Kingdom", 10670), ("Culham", 9110)]

theorem weightings_length : weightings.length = 17 := rfl

/-- The highest is Denmark's, 120.3 %. -/
theorem highest : (weightings.map (·.2)).foldl max 0 = 12030 := by decide

/-- The lowest is Greece's, 80.2 %. -/
theorem lowest : (weightings.map (·.2)).foldl min 100000 = 8020 := by decide

/-- More below 100 % than above: at least five are below. -/
theorem several_below_hundred : ((weightings.map (·.2)).filter (fun w => w < 10000)).length = 8 := by
  decide

/-- Art. 6(2): the weightings of Finland, Austria and Sweden from 1 January 1995. -/
def accessionWeightings : List (String × Nat) := [("Finland", 100), ("Austria", 100), ("Sweden", 100)]

/-- Three new Member States. -/
theorem accession_length : accessionWeightings.length = 3 := rfl

/-- Each is 100. -/
theorem accession_all_hundred : accessionWeightings.all (fun e => e.2 = 100) = true := by decide

/-- The date of these weightings, 1 January 1995. -/
def accessionDate : Date := ⟨1995, 1, 1⟩

/-- It comes after the 1 July 1994 date of Art. 6(1). -/
theorem accession_after : newReferenceDate < accessionDate := by decide

/-! ## Art. 8: shiftwork allowances -/

/-- The four shiftwork allowances, Bfrs. -/
def shiftworkAllowances : List Nat := [10903, 16456, 17993, 24531]

theorem shiftworkAllowances_length : shiftworkAllowances.length = 4 := rfl

/-- They are strictly increasing. -/
theorem shiftwork_ordered :
    10903 < 16456 ∧ 16456 < 17993 ∧ 17993 < 24531 := ⟨by decide, by decide, by decide⟩

/-! ## Art. 9: the tax-scale weighting -/

/-- Art. 9: the weighting 3.901609, in millionths. -/
def taxScaleWeightingMillionths : Nat := 3901609

/-- Above 3. -/
theorem above_three : 3000000 < taxScaleWeightingMillionths := by decide

/-- Below 4. -/
theorem below_four : taxScaleWeightingMillionths < 4000000 := by decide

/-! ## Art. 10: entry into force -/

/-- OJ L 335 of 23 December 1994. -/
def publication : Date := ⟨1994, 12, 23⟩

/-- Art. 10: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The offset lemma. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 24 December 1994. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1994, 12, 24⟩ := by decide

/-- The July adjustment date is retroactive. -/
theorem retroactive : newReferenceDate < entryOn publication := by decide

/-! ## Art. 1: basic salaries of officials (Art. 66 of the Staff Regulations) -/

/-- Art. 1: grade A 1, steps 1 to 6, in Bfrs, from 1 July 1994. -/
def gradeA1 : List Nat := [414118, 436117, 458116, 480115, 502114, 524113]

/-- Art. 1: grade A 4 / LA 4, steps 1 to 8. -/
def gradeA4 : List Nat := [255689, 270021, 284353, 298685, 313017, 327349, 341681, 356013]

theorem gradeA1_even_steps :
    (List.zipWith (fun a b => b - a) gradeA1 gradeA1.tail).all (· == 21999) = true := by decide

theorem gradeA4_even_steps :
    (List.zipWith (fun a b => b - a) gradeA4 gradeA4.tail).all (· == 14332) = true := by decide

/-! ## Art. 2: other servants (Art. 63 of the Conditions of Employment) -/

/-- Art. 2: category A, group I, steps 1 to 4, from 1 July 1994. -/
def groupI : List Nat := [194430, 218514, 242598, 266682]

theorem groupI_even_steps :
    (List.zipWith (fun a b => b - a) groupI groupI.tail).all (· == 24084) = true := by decide

/-! ## Art. 4: pensions -/

/-- Art. 4: pensions accrued by 1 July 1994 are calculated on the Art. 1(a) table from that
    date. -/
def pensionTableFrom : Date := newReferenceDate

def newTableApplies (accrued : Date) : Bool := decide (accrued ≤ pensionTableFrom)

theorem accrued_on_the_day : newTableApplies ⟨1994, 7, 1⟩ = true := by decide

/-! ## Art. 7: daily subsistence allowances (Annex VII, Art. 10(1)) -/

/-- Art. 7: Bfrs per day from 1 July 1994. -/
def subsistenceRates : List (String × List Nat) :=
  [("A 1 to A 3 and LA 3", [2444, 1152, 1679, 963]),
   ("A 4 to A 8, LA 4 to LA 8 and category B", [2372, 1075, 1610, 840]),
   ("Other grades", [2152, 1002, 1385, 692])]

theorem drops_from_day_16 :
    subsistenceRates.all (fun r => match r.2 with
      | [a, b, c, d] => decide (b < a) && decide (d < c)
      | _ => false) = true := by decide

end EuLaw.Institutions.RemunerationAdjustment1994
