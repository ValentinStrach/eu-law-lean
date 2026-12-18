import EuLawLean.Agriculture.SugarLevies2013

namespace EuLaw.Agriculture.SugarLevies2013Tests

open EuLaw.Agriculture.SugarLevies2013
open EuLaw.Time

/-! Concrete cases for Council Regulation (EU) No 1360/2013. -/

/-! ### The marketing years -/

#guard marketingYears.length == 5
#guard marketingYears.contains .y2005_2006 == true

/-! ### Art. 1(1): the levy table -/

#guard levyRows.length == 5
#guard levyRows.map (·.aSugar) == [12638, 12638, 12638, 12638, 7794]
#guard levyRows.map (·.bSugarB) == [some 236963, some 103447, some 109061, some 236963, none]
#guard levyRows.map (·.cIsoglucose) == [5330, 5330, 5330, 5330, 3394]
#guard levyRows.map (·.eInulin) == [12638, 12638, 12638, 12638, 7794]

/-! ### Art. 1(2): the coefficients -/

#guard additionalLevyCoefficient .y2001_2002 == some 1839
#guard additionalLevyCoefficient .y2004_2005 == some 7294
#guard additionalLevyCoefficient .y2002_2003 == none
#guard additionalLevyCoefficient .y2003_2004 == none
#guard additionalLevyCoefficient .y2005_2006 == none

/-! ### Art. 1(3): the beet seller amounts -/

#guard aBeetComplement == 378
#guard bBeetComplements == [10414, 9976, 18258]

/-! ### Art. 2: date of establishment -/

#guard establishmentDeadline == ⟨2014, 9, 30⟩

/-! ### Art. 3: entry into force and retroactive application -/

#guard publicationDate == ⟨2013, 12, 19⟩
#guard entryDate == ⟨2013, 12, 20⟩
#guard article1_1ApplicationDates == [⟨2002, 10, 16⟩, ⟨2003, 10, 8⟩, ⟨2004, 10, 15⟩, ⟨2005, 10, 18⟩, ⟨2007, 2, 23⟩]
#guard article1_1ApplicationDates.all (fun d => decide (d.toDays < publicationDate.toDays)) == true

end EuLaw.Agriculture.SugarLevies2013Tests
