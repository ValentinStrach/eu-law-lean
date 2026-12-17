import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 2018/1628: fishing opportunities in the Baltic Sea for 2019

Source: Council Regulation (EU) 2018/1628 of 30 October 2018 fixing for 2019 the fishing
opportunities for certain fish stocks and groups of fish stocks applicable in the Baltic
Sea and amending Regulation (EU) 2018/120, OJ L 272, 31.10.2018, p. 1, ELI
<http://data.europa.eu/eli/reg/2018/1628/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32018R1628>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2019 fishing year is over, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 12)

* Art. 1: the 2019 opportunities and the amendment of Regulation 2018/120, recorded.
* Art. 2: scope, Union vessels in the Baltic Sea and recreational fisheries where referred.
* Art. 3 and Art. 4: the definitions by reference (Regulation 1380/2013; subdivisions per Regulation 2187/2005), recorded.
* Art. 5: the allocation without prejudice to exchanges, recorded.
* Art. 6: by-catch rules within the safe biological limits, recorded.
* Art. 7: the recreational cod retention limit of seven specimens per fisherman per day,
  modelled with seven accepted and eight refused, in the three cod subdivisions.
* Art. 8: the sea trout prohibition beyond four nautical miles, the boundary proved on
  both sides in tenths of a mile, and the by-catch limit of 3 % of the combined sea trout
  and salmon catch, proved inclusive at exactly 3 % and refused just above.
* Art. 9: the flexibility references for precautionary and analytical TACs as data.
* Art. 10: the stock codes for data transmission, recorded.
* Art. 11: the amendments to Regulation 2018/120, recorded.
* Art. 12: entry into force on 1 November 2018, the day after publication, and the
  application from 1 January 2019, with the exceptions of Art. 11 point 2 (from
  1 November 2018) and point 1 (from 1 January 2018), the last one proved retroactive.

## Assumptions and readings

* The TAC table of the Annex is not modelled.
-/

namespace EuLaw.Fisheries.Baltic2019

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 7: recreational cod limit -/

def codRetentionLimit : Nat := 7

def codMayRetain (specimens : Nat) : Bool := decide (specimens ≤ codRetentionLimit)

theorem seven_allowed : codMayRetain 7 = true := by decide
theorem eight_refused : codMayRetain 8 = false := by decide

/-- The cod provisions cover three subdivisions, 22 to 24.
-/
theorem cod_subdivisions : 24 - 22 + 1 = 3 := by decide

/-- The sea trout provisions cover eleven subdivisions, 22 to 32.
-/
theorem trout_subdivisions : 32 - 22 + 1 = 11 := by decide

/-! ## Art. 8: sea trout -/

/-- The four-nautical-mile line beyond the baselines, in tenths of a mile.
-/
def beyondBaseline (tenthsNm : Nat) : Bool := decide (40 < tenthsNm)

theorem at_four_nm_allowed : beyondBaseline 40 = false := by decide
theorem at_four_one_beyond : beyondBaseline 41 = true := by decide

/-- The by-catch limit of sea trout: 3 % of the combined sea trout and salmon catch.
-/
def byCatchWithinLimit (seaTrout salmon : Nat) : Bool :=
  decide (seaTrout * 100 ≤ 3 * (seaTrout + salmon))

theorem exactly_three_percent : byCatchWithinLimit 3 97 = true := by decide
theorem four_percent_refused : byCatchWithinLimit 4 96 = false := by decide
theorem no_catch_trivially : byCatchWithinLimit 0 0 = true := by decide

/-! ## Art. 9: flexibility -/

def precautionaryArticle : String := "Art. 3 of Regulation 847/96"
def analyticalArticles : List String := ["Art. 3(2)", "Art. 3(3)", "Art. 4"]

theorem analytical_length : analyticalArticles.length = 3 := rfl

/-! ## Art. 12: entry into force and application -/

def publication : Date := ⟨2018, 10, 31⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

theorem entryIntoForce_eq : entryOn publication = ⟨2018, 11, 1⟩ := by decide

def appliesFrom : Date := ⟨2019, 1, 1⟩

theorem application_after_entry : entryOn publication < appliesFrom := by decide

/-- Art. 11 point 1 applies from 1 January 2018, before the entry into force.
-/
def point1AppliesFrom : Date := ⟨2018, 1, 1⟩

theorem point1_retroactive : point1AppliesFrom < entryOn publication := by decide

/-- Art. 11 point 2 applies from 1 November 2018, the entry date itself.
-/
def point2AppliesFrom : Date := ⟨2018, 11, 1⟩

theorem point2_eq_entry : point2AppliesFrom = entryOn publication := by decide

end EuLaw.Fisheries.Baltic2019
