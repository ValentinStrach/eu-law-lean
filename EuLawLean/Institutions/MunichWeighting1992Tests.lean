import EuLawLean.Institutions.MunichWeighting1992

/-!
# Regulation (EEC, Euratom, ECSC) No 1180/92: tests

Worked cases for `MunichWeighting1992.lean`: the table, the applicable weighting by date and the
entry into force.
-/

namespace EuLaw.Institutions.MunichWeighting1992Tests

open EuLaw.Time EuLaw.Institutions.MunichWeighting1992

/-! ## The table -/

#guard weightings.length == 5
#guard weightings.contains ⟨⟨1991, 7, 1⟩, 10280⟩

/-! ## The applicable weighting -/

#guard weightingOn ⟨1987, 12, 31⟩ == 0
#guard weightingOn ⟨1988, 1, 1⟩ == 10780
#guard weightingOn ⟨1988, 6, 30⟩ == 10780
#guard weightingOn ⟨1988, 7, 1⟩ == 10830
#guard weightingOn ⟨1989, 6, 30⟩ == 10830
#guard weightingOn ⟨1989, 7, 1⟩ == 10730
#guard weightingOn ⟨1990, 7, 1⟩ == 10330
#guard weightingOn ⟨1991, 7, 1⟩ == 10280
#guard weightingOn ⟨2026, 12, 17⟩ == 10280

-- Not monotone: 1 July 1989 is lower than 1 July 1988.
#guard weightingOn ⟨1989, 7, 1⟩ < weightingOn ⟨1988, 7, 1⟩

/-! ## Entry into force and retroactivity -/

#guard publication == ⟨1992, 5, 8⟩
#guard entryOn publication == ⟨1992, 5, 9⟩
#guard (⟨1988, 1, 1⟩ : Date) < entryOn publication

end EuLaw.Institutions.MunichWeighting1992Tests
