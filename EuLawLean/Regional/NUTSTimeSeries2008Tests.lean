import EuLawLean.Regional.NUTSTimeSeries2008

/-! Tests for Regulation (EC) No 11/2008 on the transmission of NUTS time series. -/

namespace EuLaw.Regional.NUTSTimeSeries2008

open EuLaw.Time

#guard startYears.length == 19
#guard startYears.foldl min 100000 == 1990
#guard startYears.foldl max 0 == 2007
#guard startYear "demography" == 1990
#guard startYear "agriculture" == 2007
#guard seriesComplete 2007 2007 == true
#guard seriesComplete 2007 2006 == false

end EuLaw.Regional.NUTSTimeSeries2008
