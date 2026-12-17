import EuLawLean.Digital.GsmBands

/-!
# Directive 87/372/EEC: tests

Worked cases for `GsmBands.lean`: the band boundaries, the widths, the systems and the dates.
-/

namespace EuLaw.Digital.GsmBandsTests

open EuLaw.Time EuLaw.Digital.GsmBands

/-! ## The 900 MHz band -/

#guard !in900Band 879
#guard in900Band 880
#guard in900Band 900
#guard in900Band 915
#guard !in900Band 916
#guard !in900Band 924
#guard in900Band 925
#guard in900Band 960
#guard !in900Band 961
#guard uplinkHigh - uplinkLow == 35
#guard downlinkHigh - downlinkLow == 35
#guard downlinkLow - uplinkHigh == 10

/-! ## The systems -/

#guard available .gsm false
#guard available .umts false
#guard !available .other false
#guard available .other true

/-! ## The dates -/

#guard consolidatedVersionDate == ⟨2009, 11, 9⟩
#guard transpositionDeadline == ⟨2010, 5, 9⟩
#guard consolidatedVersionDate < transpositionDeadline

end EuLaw.Digital.GsmBandsTests
