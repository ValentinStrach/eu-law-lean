import EuLawLean.Aviation.AirTransportExemption

/-!
# Regulation (EC) No 487/2009: tests

Worked cases for `AirTransportExemption.lean`: the practice and content lists, the exemption
Regulation, its period, the accession transition, the comment period and the entry into force.
-/

namespace EuLaw.Aviation.AirTransportExemptionTests

open EuLaw.Time EuLaw.Aviation.AirTransportExemption

/-! ## Art. 2: categories and contents -/

#guard exemptiblePractices.length == 5
#guard exemptiblePractices.contains .slotAllocation
#guard consistencyPractices.length == 2
#guard regulationContents.length == 2

/-! ## Arts. 3 and 4: the exemption Regulation -/

#guard wellFormed ⟨true, true⟩
#guard !wellFormed ⟨true, false⟩
#guard !wellFormed ⟨false, true⟩

-- A period of 30 days from day 100: first and last days inside, the day after outside.
#guard withinPeriod 100 30 100
#guard withinPeriod 100 30 129
#guard !withinPeriod 100 30 130
#guard !withinPeriod 100 30 99

/-! ## Art. 5: accession transition -/

#guard accessionTransition true false
#guard !accessionTransition true true
#guard !accessionTransition false false
#guard accessionDate < entryOn publication

/-! ## Art. 6: comment period -/

#guard commentPeriodMonths 0 == 1
#guard commentPeriodMonths 1 == 1
#guard commentPeriodMonths 3 == 3

/-! ## Art. 7: consultation stages -/

#guard consultationStages.length == 2
#guard consultationStages.contains .beforeAdopting

/-! ## Art. 9: entry into force -/

#guard publication == ⟨2009, 6, 11⟩
#guard entryOn publication == ⟨2009, 7, 1⟩

end EuLaw.Aviation.AirTransportExemptionTests
