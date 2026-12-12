import EuLawLean.Finance.CrowdfundingTransition

/-!
# National-law continuation under Delegated Regulation 2022/1988
-/

namespace EuLaw.Finance.Crowdfunding.Transition.Tests

open EuLaw.Time

/-- Art. 1: a platform already facilitating loans for businesses in 2020.
    The service can lawfully continue under the applicable national rules. -/
private def businessLoans : Service :=
  { scope := { projectOwnerConsumer := false, nationalLawService := false, withinThreshold := true },
    throughPlatform := true, activity := .loanFacilitation,
    firstProvided := ⟨2020, 9, 1⟩, continuingUnderNationalLaw := true, authorisedOn := none }

/-- Art. 1 and ESMA Q&A 798: the same platform starts placing securities on the day
    Regulation 2020/1503 applies. The existing loan service does not cover this activity. -/
private def newPlacement : Service :=
  { businessLoans with activity := .placingWithoutFirmCommitment, firstProvided := ⟨2021, 11, 10⟩ }

-- Arts. 1 and 2: the predecessor rule, the publication and the start of the added year.
#guard businessLoans.basis ⟨2021, 11, 9⟩ == none
#guard businessLoans.basis ⟨2021, 11, 10⟩ == some .original
#guard businessLoans.basis extensionPublished == some .original
#guard businessLoans.basis extensionInForce == some .original
#guard businessLoans.basis ⟨2022, 11, 10⟩ == some .original
#guard businessLoans.basis ⟨2022, 11, 11⟩ == some .extension
#guard businessLoans.basis ⟨2023, 11, 10⟩ == some .extension
#guard businessLoans.basis ⟨2023, 11, 11⟩ == none
#guard newPlacement.basis ⟨2022, 2, 1⟩ == none
#guard newPlacement.basis extensionApplies == none
#guard ({ newPlacement with firstProvided := ⟨2021, 11, 9⟩ }).basis extensionApplies == some .extension

-- Art. 1: earlier authorisation ends the transition. A grant on the first day of
-- the extension leaves no additional day under national law.
#guard ({ businessLoans with authorisedOn := some extensionApplies }).basis extensionApplies == none
#guard ({ businessLoans with authorisedOn := some ⟨2023, 3, 15⟩ }).basis ⟨2023, 3, 14⟩ == some .extension
#guard ({ businessLoans with authorisedOn := some ⟨2023, 3, 15⟩ }).basis ⟨2023, 3, 15⟩ == none
#guard ({ businessLoans with authorisedOn := some ⟨2022, 4, 1⟩ }).basis ⟨2022, 4, 1⟩ == none

-- Art. 1: extending the deadline never expands the class of eligible services.
#guard ({ businessLoans with continuingUnderNationalLaw := false }).basis extensionApplies == none
#guard ({ businessLoans with throughPlatform := false }).basis extensionApplies == none
#guard ({ businessLoans with activity := .other }).basis extensionApplies == none
#guard ({ businessLoans with scope := ⟨true, false, true⟩ }).basis extensionApplies == none
#guard ({ businessLoans with scope := ⟨false, true, true⟩ }).basis extensionApplies == none
#guard ({ businessLoans with scope := ⟨false, false, false⟩ }).basis extensionApplies == none

end EuLaw.Finance.Crowdfunding.Transition.Tests
