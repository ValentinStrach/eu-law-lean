import EuLawLean.Transport.HgvMirrors2007

namespace EuLaw.Transport.HgvMirrors2007Tests

open EuLaw.Transport.HgvMirrors2007
open EuLaw.Time

/-! Concrete cases for Directive 2007/38/EC. -/

/-! ### Art. 2: scope and exclusions -/

#guard inScope true == false
#guard inScope false == true
#guard registeredInScope ⟨1999, 12, 31⟩ == false
#guard registeredInScope ⟨2000, 1, 1⟩ == true
#guard massAllowsExclusion 7500 == true
#guard massAllowsExclusion 7501 == false
#guard massAllowsExclusion 3500 == true
#guard heightStrict 199 == false
#guard heightStrict 200 == true
#guard heightWithTolerance 189 == false
#guard heightWithTolerance 190 == true
#guard heightWithTolerance 200 == true

/-! ### Art. 3: the field-of-vision percentages -/

#guard coversClassIV 9499 == false
#guard coversClassIV 9500 == true
#guard coversClassV 8499 == false
#guard coversClassV 8500 == true
#guard (coversClassIV 9500 && coversClassV 8500) == true
#guard (coversClassIV 9500 && coversClassV 8400) == false

/-! ### Art. 3, 4, 5 and 6: the dates -/

#guard retrofitStart == ⟨2007, 8, 6⟩
#guard retrofitLastRequirement == ⟨2009, 3, 31⟩
#guard transpositionDeadline == ⟨2008, 8, 6⟩
#guard commissionMeasuresDeadline == transpositionDeadline
#guard reportDeadline == ⟨2011, 8, 6⟩

/-! ### Art. 7: entry into force -/

#guard publicationDate == ⟨2007, 7, 14⟩
#guard entryDate == ⟨2007, 8, 3⟩
#guard entryDate.toDays < retrofitStart.toDays

end EuLaw.Transport.HgvMirrors2007Tests
