import EuLawLean.Transport.RoadSafetyTrafficInformation

/-!
# Tests for the road safety-related traffic information

Concrete cases for Commission Delegated Regulation (EU) No 886/2013, checked with `#guard`.
-/

namespace EuLaw.Transport.RoadSafetyTrafficInformation

open EuLaw.Time

-- Art. 11: entry into force on 8 October 2013, twenty days after the OJ of 18 September 2013.
#guard entryDate == ⟨2013, 10, 8⟩

-- Art. 11: application from 1 October 2013 and from 1 October 2015 for existing services.
#guard applicationDate == ⟨2013, 10, 1⟩
#guard existingServiceDate == ⟨2015, 10, 1⟩

-- Art. 10: the first communication is due on 8 October 2014.
#guard firstReportDeadline == ⟨2014, 10, 8⟩

-- Art. 3: eight event categories.
#guard safetyEvents.length == 8

-- Art. 7(1): DATEX II and compatible formats accepted, others refused.
#guard formatAccepted .datexII == true
#guard formatAccepted .other == false

-- Art. 7(3): all four access conditions together.
#guard accessCompliant ⟨true, true, true, true⟩ == true
#guard accessCompliant ⟨true, true, true, false⟩ == false

-- Art. 8: safety information first.
#guard priority .safety == 0

-- Art. 8(2)(b): no charge where free provision is possible.
#guard charge true false == true
#guard charge true true == false

-- Art. 9(1): independence is needed to assess.
#guard mayAssess true false == false

end EuLaw.Transport.RoadSafetyTrafficInformation
