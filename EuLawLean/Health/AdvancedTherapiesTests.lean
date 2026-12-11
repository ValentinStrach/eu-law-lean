import EuLawLean.Health.AdvancedTherapies

/-!
# Tests: advanced therapy medicinal products, Regulation (EC) No 1394/2007

Illustrative products (types of ATMPs, no real product is classified here); amounts in cents.
-/

namespace EuLaw.Health.AdvancedTherapies.Tests

open EuLaw.Time EuLaw.Health EuLaw.Health.AdvancedTherapies

-- Art. 2(5): autologous T cells modified with a viral vector; they also meet the somatic cell
-- therapy definition, but gene therapy prevails
def carT : Product :=
  { geneTherapy := true, somaticCellTherapy := true, cells := true, humanCells := true,
    substantialManipulation := true, viable := true, autologous := true }

-- Art. 2(1)(b): autologous chondrocytes expanded in culture to repair cartilage
def chondrocytes : Product :=
  { cells := true, humanCells := true, substantialManipulation := true, regenerative := true,
    viable := true, autologous := true }

-- Art. 2(4): expanded cells presented both to repair tissue and to treat a disease by their
-- pharmacological action (meets both definitions)
def dualCells : Product :=
  { somaticCellTherapy := true, cells := true, humanCells := true,
    substantialManipulation := true, regenerative := true, viable := true, allogeneic := true }

-- Art. 2(1)(a): allogeneic expanded stromal cells given for their immunomodulatory action
def stromalCells : Product :=
  { somaticCellTherapy := true, cells := true, humanCells := true,
    substantialManipulation := true, viable := true, allogeneic := true }

-- Art. 2(1)(c): bone marrow cells only centrifuged and used for the same essential function
def marrowSameFunction : Product :=
  { cells := true, humanCells := true, regenerative := true, viable := true, autologous := true }

-- Art. 2(1)(c), second indent: unmanipulated cells used for a different essential function
def marrowOtherFunction : Product := { marrowSameFunction with differentEssentialFunction := true }

-- Art. 2(1)(b), last subparagraph: a decellularised matrix acting mechanically only
def deadMatrix : Product :=
  { cells := true, humanCells := true, substantialManipulation := true, regenerative := true }

-- Art. 2(1)(d): engineered skin cells seeded on an integral device scaffold
def seededScaffold : Product := { chondrocytes with integralDevice := true }

-- Art. 2(1)(a): an in vivo viral vector, without cells
def aavVector : Product := { geneTherapy := true }

-- Art. 2(3): a product mixing autologous and allogeneic cells
def mixedCells : Product := { chondrocytes with allogeneic := true }

#guard classify carT == some .gene
#guard classify chondrocytes == some .tissue
#guard classify dualCells == some .tissue
#guard classify stromalCells == some .somatic
#guard classify marrowSameFunction == none
#guard classify marrowOtherFunction == some .tissue
#guard classify deadMatrix == none
#guard classify { deadMatrix with nonViablePIM := true } == some .tissue
#guard classify aavVector == some .gene

-- Art. 2(4) and (5): each ATMP above has exactly one prevailing category
#guard prevailsFor dualCells .tissue && !prevailsFor dualCells .somatic && !prevailsFor dualCells .gene
#guard prevailsFor carT .gene && !prevailsFor carT .somatic && !prevailsFor carT .tissue

-- Art. 2(1)(d) and (3): full classification
#guard classification seededScaffold == some ⟨.tissue, true, .autologous⟩
#guard classification chondrocytes == some ⟨.tissue, false, .autologous⟩
#guard classification aavVector == some ⟨.gene, false, .neither⟩
#guard classification mixedCells == some ⟨.tissue, false, .allogeneic⟩
#guard classification marrowSameFunction == none
#guard !isCombined { marrowSameFunction with integralDevice := true }

-- Art. 12: immediate packaging
#guard immediatePackaging carT == [.donationAndProductCodes, .patientIdentifier, .autologousOnlyStatement]
#guard immediatePackaging mixedCells == [.donationAndProductCodes]
#guard immediatePackaging aavVector == []

-- Art. 27(3)(a): an ATMP is in the mandatory centralised scope, before and after the package
#guard Scope.access (toScope carT) ⟨2026, 12, 11⟩ == .mandatory
#guard Scope.access (toScope carT) ⟨2029, 1, 10⟩ == .mandatory
-- a non-ATMP is not caught by Annex point 1a (only the optional scope remains)
#guard Scope.access (toScope marrowSameFunction) ⟨2026, 12, 11⟩ != .mandatory

-- Art. 30 and Art. 182 of Regulation 2026/2648: articles in force
#guard articleInForce "17" ⟨2026, 12, 11⟩
#guard !articleInForce "17" ⟨2029, 1, 1⟩
#guard !articleInForce "21" ⟨2028, 12, 24⟩
#guard articleInForce "21" ⟨2028, 12, 23⟩
#guard articleInForce "15" ⟨2029, 1, 1⟩
#guard articleInForce "7a" ⟨2029, 1, 1⟩
#guard !articleInForce "7a" ⟨2026, 12, 11⟩
#guard !articleInForce "2" ⟨2007, 12, 29⟩

-- Art. 8 and Art. 9(3): committees
#guard draftingCommittee ⟨2026, 12, 11⟩ == .cat
#guard draftingCommittee ⟨2028, 12, 24⟩ == .chmp
#guard waivingCommittee ⟨2029, 3, 1⟩ == .chmp
#guard (catTasks ⟨2026, 12, 11⟩).length == 7
#guard catTasks ⟨2029, 3, 1⟩ == []

-- Art. 8(2): 16 of 31 members is a majority, 15 is not
#guard catAdopts false 16 31
#guard !catAdopts false 15 31
#guard catAdopts true 0 31

-- Art. 8(3): application received on 1 January 2026, 210 days: 30 July 2026
#guard draftInTime ⟨2026, 1, 1⟩ 0 false ⟨2026, 7, 30⟩
#guard !draftInTime ⟨2026, 1, 1⟩ 0 false ⟨2026, 7, 31⟩
-- with a 90-day clock stop
#guard draftInTime ⟨2026, 1, 1⟩ 90 false ⟨2026, 10, 28⟩

-- Art. 8(4)
#guard explanationRequired true false
#guard !explanationRequired true true

-- Art. 9(3): one month, clamped to the end of February
#guard notifiedBodyDeadline ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard notifiedBodyOpinionNeeded seededScaffold false false
#guard !notifiedBodyOpinionNeeded seededScaffold true false
#guard !notifiedBodyOpinionNeeded chondrocytes false false

-- Art. 21: composition
#guard catMembers 27 == 31
#guard deviceExpertiseOk 2 2
#guard !deviceExpertiseOk 1 3
#guard memberEligible true false
#guard !memberEligible true true
#guard chairMayServe 1
#guard !chairMayServe 2

-- Art. 15(4): product expiring on 30 June 2027
#guard retentionEnd ⟨2027, 6, 30⟩ 0 == ⟨2057, 6, 30⟩
#guard retentionEnd ⟨2027, 6, 30⟩ 40 == ⟨2067, 6, 30⟩
#guard retentionEnd ⟨2028, 2, 29⟩ 0 == ⟨2058, 2, 28⟩
-- Art. 15(5) and (6)
#guard keeper true false == .agency
#guard keeper true true == .holder
#guard keeper false false == .holder
#guard traceabilityDutyApplies .revoked

-- Art. 16(2): scientific advice fee of EUR 100 000
#guard adviceFee 10000000 true == 1000000
#guard adviceFee 10000000 false == 3500000

-- Art. 19 and Art. 29(3): MA fee of EUR 1 000 000
#guard maFee 100000000 true true false == 50000000
#guard maFee 100000000 true false false == 100000000
#guard maFee 100000000 false true false == 100000000
#guard maFee 100000000 false false true == 0
-- Art. 19(2): first year after a grant on 1 March 2026
#guard postAuthFee 2000000 ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ true true == 1000000
#guard postAuthFee 2000000 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true true == 2000000

-- Art. 17 and Art. 63 of Regulation 2026/2648
#guard recommendationDeadline ⟨2026, 12, 11⟩ false == ⟨2027, 2, 9⟩
#guard recommendationDeadline ⟨2026, 12, 11⟩ true == ⟨2027, 2, 9⟩
#guard recommendationDeadline ⟨2029, 1, 10⟩ false == ⟨2029, 3, 11⟩
#guard recommendationDeadline ⟨2029, 1, 10⟩ true == ⟨2029, 4, 10⟩
#guard mayRequest ⟨2026, 12, 11⟩ .developer true false
#guard !mayRequest ⟨2026, 12, 11⟩ .competentAuthority true true
#guard mayRequest ⟨2029, 1, 10⟩ .competentAuthority false true

-- Art. 28(2) and Art. 3 of Directive 2026/2649: hospital exemption
def hospitalPrep : HospitalUse :=
  ⟨true, true, true, true, true, true, true, false⟩
def hospitalPrepNew : HospitalUse := { hospitalPrep with hospitalExemptionApproval := true }
def serialPrep : HospitalUse := { hospitalPrepNew with nonRoutine := false }

#guard hospitalExempt ⟨2026, 12, 11⟩ hospitalPrep
#guard !hospitalExempt ⟨2029, 1, 10⟩ hospitalPrep
#guard hospitalExempt ⟨2029, 1, 10⟩ hospitalPrepNew
#guard !hospitalExempt ⟨2026, 12, 11⟩ serialPrep
#guard !needsCentralisedMA ⟨2026, 12, 11⟩ chondrocytes hospitalPrep
#guard needsCentralisedMA ⟨2026, 12, 11⟩ chondrocytes serialPrep
#guard !needsCentralisedMA ⟨2026, 12, 11⟩ marrowSameFunction serialPrep

-- Art. 29 and Art. 30
#guard complianceDeadline .gene == ⟨2011, 12, 30⟩
#guard complianceDeadline .tissue == ⟨2012, 12, 30⟩
#guard inForce == ⟨2007, 12, 30⟩

end EuLaw.Health.AdvancedTherapies.Tests
