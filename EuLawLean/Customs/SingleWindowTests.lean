import EuLawLean.Customs.SingleWindow

/-!
# Tests for Regulation (EU) 2022/2399 (EU Single Window Environment for Customs)

Scenarios for the Annex dates (as replaced by Delegated Regulation 2024/2514), the connection
duties of Art. 5, personal data in EU CSW-CERTEX (Art. 6), the national single window
functionalities (Art. 8), quantity management (Art. 10(1)(b)), the deferred provisions
(Arts. 11, 14 and 24), reports (Art. 20) and delegated acts (Art. 21).
-/

namespace EuLaw.Customs.SingleWindow.Tests

open EuLaw.Time
open EuLaw.Customs.SingleWindow

-- Art. 24: entry into force on 12 December 2022, deferred provisions from 13 December 2031.
#guard entryIntoForce == ⟨2022, 12, 12⟩
#guard applicationDate .art14 == ⟨2031, 12, 13⟩
#guard applicationDate .other == ⟨2022, 12, 12⟩
#guard applies .art11 ⟨2031, 12, 12⟩ == false
#guard applies .art11 ⟨2031, 12, 13⟩ == true
#guard applies .other ⟨2023, 1, 1⟩ == true

-- Annex: dates and systems.
#guard Formality.chedA.date == ⟨2025, 3, 3⟩
#guard Formality.icgL.date == ⟨2025, 6, 28⟩
#guard Formality.cbam.date == ⟨2026, 1, 1⟩
#guard Formality.cites.date == ⟨2025, 10, 1⟩
#guard Formality.icsms.date == ⟨2025, 12, 16⟩
#guard Formality.cbam.system == .cbamRegistry
#guard Formality.dues.system == .eLicensing
#guard Formality.noa.system == .traces
#guard Formality.fgas.legislation == "Regulation (EU) 2024/573"
#guard Formality.cbam.systemUseMandatory == true
#guard Formality.cites.systemUseMandatory == false

-- Art. 5: connection duties. A Member State connecting CBAM on 2 January 2026 is late.
#guard connectionDeadline .memberState .cbam == some ⟨2026, 1, 1⟩
#guard connectionDeadline .memberState .cites == none
#guard connectionDeadline .commission .cites == some ⟨2025, 10, 1⟩
#guard connectionLate .memberState .cbam (some ⟨2026, 1, 2⟩) ⟨2026, 3, 1⟩ == true
#guard connectionLate .memberState .cbam (some ⟨2025, 12, 1⟩) ⟨2026, 3, 1⟩ == false
#guard connectionLate .commission .icsms none ⟨2026, 1, 5⟩ == true
#guard connectionLate .memberState .icsms none ⟨2026, 1, 5⟩ == false

-- Art. 5(7): Part B amendments.
#guard partBAmendmentAllowed false true == true
#guard partBAmendmentAllowed false false == false

-- Art. 6: personal data in EU CSW-CERTEX.
def importerName : Processing := ⟨.exchange, .inDeclaration, .name, true, false, true⟩
def staffSignature : Processing := ⟨.transformation, .authorityStaff, .signature, false, true, true⟩
def staffAddress : Processing := ⟨.exchange, .authorityStaff, .address, true, false, true⟩
def offshoreTransform : Processing := ⟨.transformation, .inSupportingDocument, .idNumber, true, true, false⟩
def profiling : Processing := ⟨.other, .inDeclaration, .name, true, false, true⟩
#guard importerName.permitted == true
#guard staffSignature.permitted == true
#guard staffAddress.permitted == false
#guard offshoreTransform.permitted == false
#guard profiling.permitted == false
#guard mayStore .technicalLog == true
#guard mayStore .exchangedInformation == false
#guard controllerLaw .commission == .euiRegulation2018_1725
#guard controllerLaw .partnerAuthority == .gdpr

-- Art. 8: functionalities of a national single window.
def chedCtx : NSWContext := ⟨false, true, false⟩
def odsCtx : NSWContext := ⟨false, false, true⟩
def citesConnected : NSWContext := ⟨true, true, true⟩
#guard Functionality.automaticVerification.due .chedA chedCtx ⟨2025, 3, 2⟩ == false
#guard Functionality.automaticVerification.due .chedA chedCtx ⟨2025, 3, 3⟩ == true
#guard Functionality.singleChannel.due .chedA chedCtx ⟨2030, 1, 1⟩ == false
#guard Functionality.singleChannel.due .chedA chedCtx ⟨2031, 12, 13⟩ == true
#guard Functionality.singleChannel.due .ods odsCtx ⟨2032, 1, 1⟩ == false
#guard Functionality.quantityManagement.due .ods odsCtx ⟨2025, 6, 1⟩ == true
#guard Functionality.quantityManagement.due .cites ⟨false, true, true⟩ ⟨2026, 1, 1⟩ == false
#guard Functionality.quantityManagement.due .cites citesConnected ⟨2026, 1, 1⟩ == true

-- Art. 9(3): breach notification to the Commission.
#guard mustNotifyCommission ⟨true, true⟩ == true
#guard mustNotifyCommission ⟨false, true⟩ == false

-- Art. 10(2)(b): format transformation keeps the content.
def chedMsg : Message := ⟨.supportingDocument, [(1, 42), (2, 7)]⟩
#guard (transform chedMsg .customsDeclaration).content == chedMsg.content
#guard (transform chedMsg .customsDeclaration).format == .customsDeclaration

-- Art. 10(1)(b): an F-gas quota of 1000 units; 600 released, 300 declared but not released.
def fgasDecls : List Release := [⟨600, true⟩, ⟨300, false⟩]
#guard consumed fgasDecls == 600
#guard balance 1000 fgasDecls == 400
#guard covers 1000 fgasDecls 400 == true
#guard covers 1000 fgasDecls 401 == false

-- Art. 11: Part A requires both functionalities; Part B none or both.
#guard art11Compliant .chedP [.submission, .feedback] == true
#guard art11Compliant .chedP [.submission] == false
#guard art11Compliant .flegt [] == true
#guard art11Compliant .flegt [.feedback] == false
#guard art11Ok .chedP true ⟨2031, 12, 12⟩ [] == true
#guard art11Ok .chedP true ⟨2031, 12, 13⟩ [] == false
#guard art11Ok .chedP false ⟨2035, 1, 1⟩ [] == true

-- Art. 12(2): all four criteria.
#guard Criteria.met ⟨true, true, true, true⟩ == true
#guard Criteria.met ⟨true, false, true, true⟩ == false

-- Art. 13.
def cbamSets : DataSets := ⟨[1, 2], [10], [20, 21]⟩
#guard cbamSets.integrated == [1, 2, 10, 20, 21]
#guard partnerDataSetName .cbam == "CBAM partner competent authority data set"
#guard partnerDataSetName .chedPP == "CHED-PP partner competent authority data set"

-- Art. 14: one submission instead of two, from 13 December 2031 (non-vacuity witness).
def subm2032 : IntegratedSubmission := ⟨.chedP, .customs, true, true, true, ⟨2032, 2, 1⟩⟩
def subm2030 : IntegratedSubmission := ⟨.chedP, .customs, true, true, true, ⟨2030, 2, 1⟩⟩
def submUndetermined : IntegratedSubmission := ⟨.coi, .reExport, true, false, false, ⟨2032, 2, 1⟩⟩
#guard subm2032.deemed == true
#guard subm2032.submissions == 1
#guard subm2030.deemed == false
#guard subm2030.submissions == 2
#guard submUndetermined.deemed == false

-- Art. 15(2) and Art. 16.
#guard exchangeId (some "DE123456789012345") "x" == .eori "DE123456789012345"
#guard exchangeId none "VAT-1" == .other "VAT-1"
#guard partnerEoriAccess .validation == true

-- Art. 18: costs.
#guard payer .certexInterfaces == .unionBudget
#guard payer .nationalConnection == .memberState

-- Art. 19: work programme adopted on 15 March 2024, review due by 15 March 2027.
#guard nextReviewDue ⟨2024, 3, 15⟩ == ⟨2027, 3, 15⟩
#guard reviewOverdue ⟨2024, 3, 15⟩ ⟨2027, 3, 16⟩ == true
#guard reviewOverdue ⟨2024, 3, 15⟩ ⟨2027, 3, 15⟩ == false

-- Art. 20(3): reports in 2027 (with evaluation), 2028, 2029, 2030 (with evaluation).
#guard reportDeadline 0 == ⟨2027, 12, 31⟩
#guard reportDeadline 3 == ⟨2030, 12, 31⟩
#guard includesEvaluation 0 == true
#guard includesEvaluation 1 == false
#guard includesEvaluation 3 == true

-- Art. 21: delegation, revocation and objection period.
#guard delegationActive none ⟨2022, 12, 11⟩ == false
#guard delegationActive none ⟨2022, 12, 12⟩ == true
#guard delegationActive (some ⟨2030, 1, 1⟩) ⟨2030, 1, 1⟩ == false
#guard revocationEffective ⟨2029, 5, 10⟩ none == ⟨2029, 5, 11⟩
#guard revocationEffective ⟨2029, 5, 10⟩ (some ⟨2029, 9, 1⟩) == ⟨2029, 9, 1⟩
#guard revocationEffective ⟨2029, 5, 10⟩ (some ⟨2029, 5, 1⟩) == ⟨2029, 5, 11⟩
#guard objectionPeriodEnd ⟨2024, 7, 3⟩ false == ⟨2024, 9, 3⟩
#guard objectionPeriodEnd ⟨2024, 7, 3⟩ true == ⟨2024, 11, 3⟩
def delAct : DelegatedAct := ⟨⟨2024, 7, 3⟩, false, false, none⟩
def delActEarly : DelegatedAct := ⟨⟨2024, 7, 3⟩, false, false, some ⟨2024, 8, 1⟩⟩
#guard delAct.mayEnterIntoForce ⟨2024, 9, 3⟩ == false
#guard delAct.mayEnterIntoForce ⟨2024, 9, 4⟩ == true
#guard delActEarly.mayEnterIntoForce ⟨2024, 8, 1⟩ == true

-- Art. 23: Art. 163(1) of the Union Customs Code as amended.
#guard supportingDocumentsDeemedHeld ⟨true, true⟩ == true
#guard supportingDocumentsDeemedHeld ⟨true, false⟩ == false
#guard isCustomsLegislation ⟨2022, 12, 12⟩ == true

end EuLaw.Customs.SingleWindow.Tests
