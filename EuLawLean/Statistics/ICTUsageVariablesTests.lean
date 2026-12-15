import EuLawLean.Statistics.ICTUsageVariables

/-! Tests for Delegated Regulation (EU) 2020/1432 on ICT usage variables. -/

namespace EuLaw.Statistics.ICTUsageVariables

open EuLaw.Time

#guard referenceYear == 2021
#guard mandatoryTechnical == 15
#guard optionalTechnical == 2
#guard mandatoryTechnical + optionalTechnical == 17
#guard nutsOptional 1 == false
#guard nutsOptional 2 == true
#guard nutsOptional 3 == true
#guard technicalIdentifiers.length == 15
#guard technicalIdentifiers.contains "REFYEAR" == true
#guard technicalIdentifiers.contains "GEO_NUTS3" == true

end EuLaw.Statistics.ICTUsageVariables
