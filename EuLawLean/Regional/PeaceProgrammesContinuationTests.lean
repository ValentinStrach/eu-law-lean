import EuLawLean.Regional.PeaceProgrammesContinuation

/-! Tests for Regulation (EU) 2019/491 on the PEACE IV and UK-Ireland programmes. -/

namespace EuLaw.Regional.PeaceProgrammesContinuation

open EuLaw.Time

-- Arts. 1 and 2: programmes and regions.
#guard programmes.length == 2
#guard ukRegionLevel == 3
#guard validRegion 3 == true
#guard validRegion 4 == false

-- Art. 3: authorities.
#guard authorityHolder .managing == "Special EU Programmes Body"
#guard authorityHolder .audit == "Department of Finance of Northern Ireland"
#guard roleCount == 3

-- Art. 4 and 5: controls and ceiling.
#guard agreed true true == true
#guard agreed false true == false
#guard seriousDeficiency false == true
#guard ceilingApplied == false

-- Art. 6: application.
#guard applies true == false
#guard applies false == true

end EuLaw.Regional.PeaceProgrammesContinuation
