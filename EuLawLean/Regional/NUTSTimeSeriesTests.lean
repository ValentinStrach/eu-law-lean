import EuLawLean.Regional.NUTSTimeSeries

/-! Tests for Regulation (EU) No 1046/2012 on the transmission of NUTS time series. -/

namespace EuLaw.Regional.NUTSTimeSeries

open EuLaw.Time

-- The Annex starting years.
#guard startYears.length == 16
#guard startYears.foldl min 100000 == 1990
#guard startYears.foldl max 0 == 2010
#guard startYear "demography" == 1990
#guard startYear "milk production" == 2010
#guard seriesComplete 1990 1990 == true
#guard seriesComplete 1990 1991 == true
#guard seriesComplete 2005 2004 == false
#guard transmit "demography" == true

end EuLaw.Regional.NUTSTimeSeries
