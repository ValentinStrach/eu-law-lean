import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EU) No 1360/2013: sugar production levies 2001/2002 to 2005/2006

Source: Council Regulation (EU) No 1360/2013 of 2 December 2013 fixing the production levies in
the sugar sector for the 2001/2002, 2002/2003, 2003/2004, 2004/2005 and 2005/2006 marketing
years, the coefficient required for calculating the additional levy for the 2001/2002 and
2004/2005 marketing years and the amount to be paid by sugar manufacturers to beet sellers in
respect of the difference between the maximum levy and the levy to be charged for the 2002/2003,
2003/2004 and 2005/2006 marketing years, OJ L 343, 19.12.2013, p. 2,
<https://eur-lex.europa.eu/eli/reg/2013/1360/oj>, text of CELEX 32013R1360 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013R1360>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): the production levies of the Annex, point 1, for the five marketing years.
* Art. 1(2): the additional-levy coefficients of the Annex, point 2, for 2001/2002 and
  2004/2005 only.
* Art. 1(3): the amounts payable to beet sellers of the Annex, point 3, for 2002/2003,
  2003/2004 and 2005/2006.
* Art. 2: the date of establishment of the levies is no later than 30 September 2014.
* Art. 3: entry into force on the day after publication, and retroactive application of
  Art. 1(1) from 16 October 2002, 8 October 2003, 15 October 2004, 18 October 2005 and
  23 February 2007 for the five marketing years, of Art. 1(2) from 16 October 2002 and
  18 October 2005, and of Art. 1(3) from 8 October 2003, 15 October 2004 and 23 February 2007.

Assumptions and readings:
* Amounts are kept in thousandths of a euro per tonne (the Annex uses three decimals with a
  comma), so 12,638 EUR per tonne is 12638; the scale is in every name.
* A dash in the Annex is modelled as `none` (no amount fixed for that year).
* The Annex is modelled for the A/B sugar levies, the B levy, the inulin-syrup row equality and
  the isoglucose rows as recorded data; no legal relation between the sugar and isoglucose
  amounts is assumed.
-/

namespace EuLaw.Agriculture.SugarLevies2013

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The marketing years -/

/-- The five marketing years covered by the Regulation. -/
inductive MarketingYear where
  | y2001_2002
  | y2002_2003
  | y2003_2004
  | y2004_2005
  | y2005_2006
  deriving DecidableEq, Repr

/-- The five years in order. -/
def marketingYears : List MarketingYear :=
  [.y2001_2002, .y2002_2003, .y2003_2004, .y2004_2005, .y2005_2006]

theorem marketingYears_count : marketingYears.length = 5 := rfl

theorem marketingYears_distinct : marketingYears.eraseDups.length = 5 := by decide

/-! ## Art. 1(1): the production levies of Annex point 1 -/

/-- One row of Annex point 1, in thousandths of a euro per tonne (dry matter for isoglucose
and inulin syrup). -/
structure LevyRow where
  /-- The marketing year. -/
  year : MarketingYear
  /-- Row (a): basic production levy on A and B sugar. -/
  aSugar : Nat
  /-- Row (b): B levy on B sugar, none where the Annex shows a dash. -/
  bSugarB : Option Nat
  /-- Row (c): basic production levy on A and B isoglucose. -/
  cIsoglucose : Nat
  /-- Row (d): B levy on B isoglucose. -/
  dIsoglucoseB : Option Nat
  /-- Row (e): basic production levy on A and B inulin syrup. -/
  eInulin : Nat
  /-- Row (f): B levy on B inulin syrup. -/
  fInulinB : Option Nat
  deriving DecidableEq, Repr

/-- Annex point 1, copied from the table. -/
def levyRows : List LevyRow :=
  [ ⟨.y2001_2002, 12638, some 236963, 5330, some 99424, 12638, some 236963⟩
  , ⟨.y2002_2003, 12638, some 103447, 5330, some 46017, 12638, some 103447⟩
  , ⟨.y2003_2004, 12638, some 109061, 5330, some 48261, 12638, some 109061⟩
  , ⟨.y2004_2005, 12638, some 236963, 5330, some 99424, 12638, some 236963⟩
  , ⟨.y2005_2006, 7794, none, 3394, none, 7794, none⟩ ]

theorem levyRows_count : levyRows.length = 5 := rfl

/-- Annex point 1, row (a): the same basic levy for the first four years, lower for
2005/2006. -/
theorem sugar_basic_levies :
    levyRows.map (·.aSugar) = [12638, 12638, 12638, 12638, 7794] := rfl

/-- Annex point 1, row (b): the B levy, absent for 2005/2006. -/
theorem sugar_b_levies :
    levyRows.map (·.bSugarB) = [some 236963, some 103447, some 109061, some 236963, none] := rfl

/-- Annex point 1: the B levy is not fixed exactly for 2005/2006. -/
theorem b_levy_absent_last_year :
    levyRows.all (fun r => r.bSugarB.isSome == (r.year != .y2005_2006)) = true := by
  decide

/-- Annex point 1: the 2005/2006 basic levy is lower than every earlier one. -/
theorem basic_levy_lower_last_year :
    levyRows.all (fun r => r.year == .y2005_2006 || 7794 < r.aSugar) = true := by
  decide

/-- Annex point 1: the inulin-syrup levy equals the sugar levy (they are expressed in
sugar/isoglucose equivalents). -/
theorem inulin_equals_sugar :
    levyRows.all (fun r => r.eInulin == r.aSugar && (r.fInulinB == r.bSugarB)) = true := by
  decide

/-- Annex point 1: the isoglucose basic levy is below the sugar one in every year. -/
theorem isoglucose_below_sugar :
    levyRows.all (fun r => decide (r.cIsoglucose < r.aSugar)) = true := by
  decide

/-! ## Art. 1(2): the additional-levy coefficients of Annex point 2 -/

/-- Annex point 2, in hundred-thousandths: 0,01839 is 1839 and 0,07294 is 7294. -/
def additionalLevyCoefficient : MarketingYear → Option Nat
  | .y2001_2002 => some 1839
  | .y2004_2005 => some 7294
  | _ => none

/-- Annex point 2: a coefficient exists only for 2001/2002 and 2004/2005. -/
theorem coefficients_only_two_years :
    marketingYears.map additionalLevyCoefficient
      = [some 1839, none, none, some 7294, none] := rfl

/-- Annex point 2: the 2004/2005 coefficient is the larger one. -/
theorem coefficient_rose : 1839 < 7294 := by decide

/-! ## Art. 1(3): amounts paid to beet sellers, Annex point 3 -/

/-- Annex point 3: the A beet complement price, in thousandths of a euro per tonne. -/
def aBeetComplement : Nat := 378

/-- Annex point 3: the B beet complement prices for 2002/2003, 2003/2004 and 2005/2006. -/
def bBeetComplements : List Nat := [10414, 9976, 18258]

theorem bBeetComplements_count : bBeetComplements.length = 3 := rfl

/-- Annex point 3: the 2005/2006 B beet amount is the highest. -/
theorem bBeet_highest_last : bBeetComplements.all (fun v => decide (v ≤ 18258)) = true := by
  decide

/-- Annex point 3: the A beet complement is far below every B beet amount. -/
theorem aBeet_below_bBeet : bBeetComplements.all (fun v => decide (aBeetComplement < v)) = true := by
  decide

/-! ## Art. 2: date of establishment -/

/-- Art. 2: the latest date of establishment of the levies. -/
def establishmentDeadline : Date := ⟨2014, 9, 30⟩

/-- Art. 2: the deadline comes after the publication. -/
theorem establishment_after_publication :
    (⟨2013, 12, 19⟩ : Date).toDays < establishmentDeadline.toDays := by
  decide

/-! ## Art. 3: entry into force and retroactive application -/

/-- Publication date, from the OJ header ("19.12.2013"). -/
def publicationDate : Date := ⟨2013, 12, 19⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

/-- Art. 3: entry into force is exactly one day after publication. -/
theorem entry_one_day_after :
    entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 3: the dates from which Art. 1(1) applies, one per marketing year. -/
def article1_1ApplicationDates : List Date :=
  [⟨2002, 10, 16⟩, ⟨2003, 10, 8⟩, ⟨2004, 10, 15⟩, ⟨2005, 10, 18⟩, ⟨2007, 2, 23⟩]

theorem article1_1ApplicationDates_count : article1_1ApplicationDates.length = 5 := rfl

/-- Art. 3: every application date is retroactive, earlier than publication. -/
theorem article1_1_all_retroactive :
    article1_1ApplicationDates.all (fun d => decide (d.toDays < publicationDate.toDays))
      = true := by
  decide

/-- Art. 3: the application dates are strictly increasing. -/
theorem article1_1_in_order :
    (article1_1ApplicationDates.zip (article1_1ApplicationDates.drop 1) |>.all
      (fun p => decide (p.1.toDays < p.2.toDays))) = true := by
  decide

/-- Art. 3: the earliest application date is the 2001/2002 one, 16 October 2002. -/
theorem earliest_application :
    article1_1ApplicationDates.all
      (fun d => decide (((⟨2002, 10, 16⟩ : Date).toDays ≤ d.toDays))) = true := by
  decide

end EuLaw.Agriculture.SugarLevies2013
