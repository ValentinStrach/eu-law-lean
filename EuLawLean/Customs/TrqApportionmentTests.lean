import EuLawLean.Customs.TrqApportionment

/-! Tests for Regulation (EU) 2019/216 on the TRQ apportionment after the UK withdrawal. -/

namespace EuLaw.Customs.TrqApportionment

open EuLaw.Time

-- Art. 1: the methodology.
#guard representativePeriodYears == 3
#guard unionShare 1000 5000 == 500
#guard unionShare 1000 10000 == 1000
#guard unionShare 1000 0 == 0
#guard fallbackSources.length == 2
#guard annexParts.length == 3

-- Arts. 2 to 5: delegated and implementing acts.
#guard delegationFrom == ⟨2019, 2, 9⟩
#guard delegationYears == 5
#guard reportBeforeEndMonths == 9
#guard oppositionBeforeEndMonths == 3
#guard objectionMaxMonths == 4
#guard revocationEffective ⟨2021, 3, 1⟩ == ⟨2021, 3, 2⟩
#guard adjustedRegulation == "847/2006"
#guard art4Procedure == .examination

-- Art. 6: the inserted Articles.
#guard insertedArticles == ["10a", "10b"]

-- Art. 7: entry into force and the deferred application.
#guard entryDate == ⟨2019, 2, 9⟩
#guard published == ⟨2019, 2, 8⟩
#guard appliesFrom true == ⟨2020, 2, 1⟩
#guard appliesFrom false == ⟨2019, 2, 9⟩
#guard entryDate.toDays < ukWithdrawalDay.toDays

end EuLaw.Customs.TrqApportionment
