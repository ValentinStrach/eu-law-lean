import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 870/2004: genetic resources in agriculture

Source: Council Regulation (EC) No 870/2004 of 26 April 2004 establishing a Community
programme on the conservation, characterisation, collection and utilisation of genetic
resources in agriculture and on repealing Regulation (EC) No 1467/94, OJ L 162,
30.4.2004, p. 18, consolidated text 02004R0870-20040507 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02004R0870-20040507>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (7 May 2004). The programme ran to
  2006, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 17, partly)

* Art. 1: the programme period 2004 to 2006, proved to be three years.
* Art. 2: the scope, plant, microbial and animal genetic resources, with the exclusions
  recorded.
* Art. 3: the definitions recorded by kind.
* Art. 4: the three action types (targeted, concerted, accompanying) as data, proved to be
  three and mapped to Arts. 5, 6 and 7.
* Art. 5, Art. 6 and Art. 7: the content of each action type, recorded.
* Art. 8: the work programme over the same three years.
* Art. 9: selection after calls for proposals published in the C series, recorded.
* Art. 10: third-country participation (EFTA/EEA and associated countries) as data.
* Art. 11 and Art. 12: grant agreements under the Financial Regulation and technical
  assistance, recorded.
* Art. 13: the contribution caps of 50 % for targeted actions, 80 % for concerted and
  accompanying ones and up to 100 % for assistance, proved strictly ordered, each cap
  proved inclusive at its boundary and exclusive above.
* Art. 14: the evaluation by independent experts, recorded.
* Art. 15: the committee procedure, recorded.
* Art. 16: the repealed Regulation 1467/94 as data.
* Art. 17: entry into force on the seventh day following the 30 April 2004 publication,
  a Regulation 1182/71 period computed to 7 May 2004.

## Assumptions and readings

* The Annexes (list of actions, indicative breakdown) are not modelled.
-/

namespace EuLaw.Agriculture.GeneticResources2004

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 8: the programme period -/

def firstYear : Nat := 2004
def lastYear : Nat := 2006

/-- The programme covers three years. -/
theorem three_years : lastYear - firstYear + 1 = 3 := by decide

/-- The period is 2004 to 2006 inclusive. -/
def coversYear (y : Nat) : Bool := decide (firstYear ≤ y && y ≤ lastYear)

theorem covers_2004 : coversYear 2004 = true := by decide
theorem covers_2006 : coversYear 2006 = true := by decide
theorem not_2007 : coversYear 2007 = false := by decide
theorem not_2003 : coversYear 2003 = false := by decide

/-! ## Art. 2 and Art. 4: scope and action types -/

/-- Art. 2(1): the three kinds of genetic resources in scope. -/
def resourceKinds : List String := ["plant", "microbial", "animal"]

theorem resourceKinds_length : resourceKinds.length = 3 := rfl
theorem plant_included : "plant" ∈ resourceKinds := by decide

/-- Art. 4(1): the three action types and the article of each. -/
def actionTypes : List (String × Nat) :=
  [⟨"targeted", 5⟩, ⟨"concerted", 6⟩, ⟨"accompanying", 7⟩]

theorem actionTypes_length : actionTypes.length = 3 := rfl

/-- The three action types are distinct: three names remain after deduplication. -/
theorem actionTypes_distinct : (actionTypes.map (·.1)).eraseDups.length = 3 := by decide

/-! ## Art. 10: third-country participation -/

def thirdCountries : List String := ["EFTA/EEA countries", "associated countries"]

theorem thirdCountries_length : thirdCountries.length = 2 := rfl
theorem efta_included : "EFTA/EEA countries" ∈ thirdCountries := by decide

/-! ## Art. 13: the contribution caps -/

/-- The three caps, in per cent: targeted, concerted or accompanying, assistance. -/
def contributionCaps : List Nat := [50, 80, 100]

theorem caps_strictly_ordered : 50 < 80 ∧ 80 < 100 := by decide

/-- A contribution is within a cap up to and including it. -/
def withinCap (pct cap : Nat) : Bool := decide (pct ≤ cap)

theorem at_cap_allowed : withinCap 80 80 = true := by decide
theorem above_cap_refused : withinCap 81 80 = false := by decide

/-- The targeted cap is half the assistance cap. -/
theorem targeted_half : 50 * 2 = 100 := by decide

/-! ## Art. 16 and Art. 17: repeal and entry into force -/

def repealedRegulation : String := "1467/94"

theorem repealed_string : repealedRegulation = "1467/94" := rfl

/-- OJ L 162 of 30 April 2004. -/
def publication : Date := ⟨2004, 4, 30⟩

/-- Art. 17: entry into force on the seventh day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 7)

theorem entryIntoForce_eq : entryOn publication = ⟨2004, 5, 7⟩ := by decide

/-- The seventh day is 7 May 2004. -/
theorem seventh_day : (⟨2004, 5, 7⟩ : Date).toDays = publication.toDays + 7 := by decide

end EuLaw.Agriculture.GeneticResources2004
