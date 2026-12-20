import EuLawLean.InternalMarket.MeasuringInstruments2009

namespace EuLaw.InternalMarket.MeasuringInstruments2009Tests

open EuLaw.InternalMarket.MeasuringInstruments2009
open EuLaw.Time

/-! Concrete cases for Directive 2009/34/EC. -/

/-! ### Art. 5: validity -/

#guard approvalValidityYears == 10
#guard manufactureLimit == none
#guard approvalExpiry ⟨2000, 1, 1⟩ == ⟨2010, 1, 1⟩
#guard approvalExpiry ⟨2000, 2, 29⟩ == ⟨2010, 2, 28⟩
#guard limitedApprovalBaseYears == 2
#guard limitedApprovalExtensionYears == 3
#guard limitedApprovalMaxYears == 5

/-! ### Art. 7 and Art. 8 -/

#guard withdrawalGrounds.length == 3
#guard withdrawalMandatory true == true
#guard withdrawalMandatory false == false
#guard requiresInitialVerification .new == true
#guard requiresInitialVerification .reconditioned == true
#guard requiresInitialVerification .inService == false
#guard obligationEndYear 2009 == 2010

/-! ### Art. 9 and Art. 13 -/

#guard examinationAspects.length == 4
#guard mayExamine true == true
#guard mayExamine false == false

/-! ### Art. 16a: delegation -/

#guard delegationStart == ⟨2019, 7, 26⟩
#guard delegationEnd == ⟨2024, 7, 26⟩

/-! ### Art. 18 and Art. 20 -/

#guard RefusalDecision.complete ⟨true, true⟩ == true
#guard RefusalDecision.complete ⟨true, false⟩ == false
#guard RefusalDecision.complete ⟨false, true⟩ == false
#guard supersededTranspositionDates.length == 6
#guard supersededTranspositionDates.contains ("71/316", ⟨1973, 1, 30⟩) == true
#guard supersededTranspositionDates.contains ("2007/13", ⟨2008, 3, 9⟩) == true

/-! ### Art. 21: entry into force -/

#guard publicationDate == ⟨2009, 4, 28⟩
#guard entryDate.toDays == (⟨2009, 5, 18⟩ : Date).toDays

end EuLaw.InternalMarket.MeasuringInstruments2009Tests
