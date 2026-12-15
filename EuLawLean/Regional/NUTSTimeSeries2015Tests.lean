import EuLawLean.Regional.NUTSTimeSeries2015

/-! Tests for Regulation (EU) 2015/2381 on the transmission of NUTS time series. -/

namespace EuLaw.Regional.NUTSTimeSeries2015

open EuLaw.Time

#guard startYears.length == 20
#guard startYears.foldl min 100000 == 1990
#guard startYears.foldl max 0 == 2012
#guard startYear "demography" == 1990
#guard startYear "tourism" == 2012
#guard seriesComplete 2012 2012 == true
#guard seriesComplete 2012 2013 == true
#guard seriesComplete 2012 2011 == false

end EuLaw.Regional.NUTSTimeSeries2015
