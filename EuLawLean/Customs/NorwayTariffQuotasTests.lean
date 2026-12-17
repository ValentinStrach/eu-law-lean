import EuLawLean.Customs.NorwayTariffQuotas

/-!
# Regulation (EC) No 992/95: tests

Worked cases for `NorwayTariffQuotas.lean`.
-/

namespace EuLaw.Customs.NorwayTariffQuotasTests

open EuLaw.Time EuLaw.Customs.NorwayTariffQuotas

#guard (⟨2021, 5, 1⟩ : Date).addMonths 84 == (⟨2028, 4, 30⟩ : Date).addDays 1
#guard (⟨2028, 4, 30⟩ : Date).addMonths 24 == ⟨2030, 4, 30⟩
#guard managementArticles.length == 6
#guard accessGuaranteed 0 == false
#guard accessGuaranteed 1 == true
#guard !mayDo .carryOverBetweenPeriods
#guard !mayDo .amendTimetables
#guard !mayDo .transferBetweenQuotas
#guard !mayDo .openNewAgreementQuotas
#guard councilWindowMonths == 3
#guard voteCount 27 3 == 27
#guard isInForceFrom ⟨1995, 1, 10⟩ ⟨1995, 1, 11⟩
#guard !isInForceFrom ⟨1995, 1, 10⟩ ⟨1995, 1, 10⟩
#guard applicationStart == ⟨1995, 1, 1⟩

end EuLaw.Customs.NorwayTariffQuotasTests
