import EuLawLean.Finance.AMLD6

/-!
# Tests for the AMLD6 module (Directive (EU) 2024/1640)

Realistic cases: the dates of the register reform, a journalist and a business partner asking
for beneficial ownership data, a third-country authority, discrepancy handling over Christmas, a
trust registered in two Member States, FIU suspensions and requests around the holidays, the
sanctions floors for a bank, its managers and an estate agent, periodic penalty payments and
publication.
-/

namespace EuLaw.Finance.AMLD6.Tests

open EuLaw.Time EuLaw.Finance.AMLD6

/-- Test fixture: public holidays of a Member State around Christmas 2026 (Art. 10(10),
    Art. 24, Art. 31; Regulation 1182/71). -/
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

/-! ## Dates (Arts. 74, 77, 78 and 79) -/

-- Published 19 June 2024, in force 9 July 2024.
#guard entryIntoForce == ⟨2024, 7, 9⟩
-- Art. 74 by 10 July 2025, registers by 10 July 2026, Art. 18 by 10 July 2029.
#guard transposition 74 == ⟨2025, 7, 10⟩
#guard transposition 13 == ⟨2026, 7, 10⟩
#guard transposition 18 == ⟨2029, 7, 10⟩
#guard transposition 24 == ⟨2027, 7, 10⟩
-- Register access in March 2025, September 2025 and December 2026.
#guard accessRegime ⟨2025, 3, 1⟩ == .amld5AsLimitedByCourt
#guard accessRegime ⟨2025, 9, 1⟩ == .amld4AsAmendedByArt74
#guard accessRegime ⟨2026, 12, 11⟩ == .amld6Registers
-- A professional football club: Art. 6 checks only from 10 July 2029.
#guard !art6Applies true ⟨2029, 7, 9⟩
#guard art6Applies true ⟨2029, 7, 10⟩

/-! ## Risk assessment and supervision (Arts. 8 and 54) -/

-- National risk assessment reviewed on 30 June 2027: next review by 30 June 2031.
#guard nraReviewDue ⟨2027, 6, 30⟩ == ⟨2031, 6, 30⟩
-- A branch with systematic breaches needing an immediate remedy: the host supervisor acts.
#guard hostAction true true false == .hostTemporaryMeasures
#guard hostAction true false true == .homeSupervisorActs
#guard hostAction false false false == .requestAndInformHome
-- Disagreement referred to AMLA on 31 January 2028: opinion by 29 February 2028.
#guard amlaOpinionDeadline ⟨2028, 1, 31⟩ == ⟨2028, 2, 29⟩

/-! ## National measures (Art. 3) -/

-- Notified on 1 February 2027: adoption from 1 August 2027, immediately if there is a threat.
#guard earliestNationalAdoption ⟨2027, 2, 1⟩ false == ⟨2027, 8, 1⟩
#guard earliestNationalAdoption ⟨2027, 2, 1⟩ true == ⟨2027, 2, 1⟩
#guard !mayAdoptNationalMeasure ⟨2027, 2, 1⟩ ⟨2027, 7, 31⟩ false false
#guard mayAdoptNationalMeasure ⟨2027, 2, 1⟩ ⟨2027, 8, 1⟩ false false
#guard !mayAdoptNationalMeasure ⟨2027, 2, 1⟩ ⟨2027, 9, 1⟩ false true
-- Detailed opinion received 15 July 2027: report by 15 September 2027.
#guard reportDeadline ⟨2027, 7, 15⟩ == ⟨2027, 9, 15⟩

/-! ## Central registers (Art. 10) -/

-- A Luxembourg company (1) registered in Luxembourg; a trust with trustees in 2 and 3.
#guard registrationFulfilled (.legalEntity 1) [1]
#guard registrationFulfilled (.arrangement [2, 3]) [3]
#guard !registrationFulfilled (.arrangement [2, 3]) [1]
-- A bank sees the "no beneficial owner" statement only after reporting a discrepancy.
#guard !obligedEntitySeesNoOwnerStatement false false
#guard obligedEntitySeesNoOwnerStatement true false
-- A company controlled by a designated person is flagged until the sanctions are lifted.
#guard sanctionsIndication ⟨false, true, false⟩ false
#guard !sanctionsIndication ⟨false, true, false⟩ true
-- Discrepancy reported on Monday 7 December 2026: 30 working days end on 20 January 2027.
#guard Date.ofDays (discrepancyDeadline xmas ⟨2026, 12, 7⟩) == ⟨2027, 1, 20⟩
#guard discrepancyStatus xmas ⟨2026, 12, 7⟩ ⟨2027, 1, 20⟩ false false false == .withinDeadline
#guard discrepancyStatus xmas ⟨2026, 12, 7⟩ ⟨2027, 1, 21⟩ false true true == .complexRecorded
#guard discrepancyStatus xmas ⟨2026, 12, 7⟩ ⟨2027, 1, 21⟩ false false false == .breach
#guard discrepancyMention .complexRecorded && !discrepancyMention .resolved
-- A transliteration difference found after registration: no suspension.
#guard certificateAction .afterSubmission true true == .valid
#guard certificateAction .afterSubmission true false == .suspend
-- Company dissolved on 15 March 2027: data until 15 March 2032, at most until 15 March 2037.
#guard registerRetentionEnd ⟨2027, 3, 15⟩ 0 == ⟨2032, 3, 15⟩
#guard registerRetentionEnd ⟨2027, 3, 15⟩ 7 == ⟨2037, 3, 15⟩

/-! ## Access (Arts. 11 to 15) -/

-- The tax authority and OLAF: full access even with an exemption.
#guard accessLevel true .taxAuthority == .full
#guard accessLevel false .olaf == .full
-- A bank onboarding a customer; the same bank outside due diligence.
#guard accessLevel false (.obligedEntity true false) == .dueDiligence
#guard accessLevel false (.obligedEntity false false) == .none
-- A verified investigative journalist; an unverified one; a curious citizen.
#guard accessLevel false (.legitimate .media true) == .legitimateInterest
#guard accessLevel false (.legitimate .media false) == .none
#guard accessLevel false .generalPublic == .none
-- A journalist sees the history and control structure; a prospective buyer does not.
#guard legitimateInterestField false .media .history
#guard !legitimateInterestField false .prospectiveCounterparty .history
#guard legitimateInterestField false .prospectiveCounterparty .extentOfInterest
#guard !legitimateInterestField true .prospectiveCounterparty .extentOfInterest
-- A procurement authority must show the link with the tenderer.
#guard !legitimateInterestEstablished .procurementAuthority true false false false
#guard legitimateInterestEstablished .procurementAuthority true false false true
-- The beneficial owner never learns which journalist consulted the register.
#guard !identityDisclosableToOwner .media false
#guard !identityDisclosableToOwner .thirdCountryAuthority true
#guard identityDisclosableToOwner .thirdCountryAuthority false
-- A US authority asks for 5 years then 1 more; 2 years at once is not allowed.
#guard nonDisclosureValid 5 [1]
#guard !nonDisclosureValid 5 [2]
#guard !nonDisclosureValid 6 []
-- Application received Monday 16 November 2026: answer by Wednesday 2 December 2026.
#guard (responseDeadline [] ⟨2026, 11, 16⟩ 0 false).map Date.ofDays == some ⟨2026, 12, 2⟩
-- Received on 1 October 2026: the 12 working day rule does not yet apply.
#guard responseDeadline [] ⟨2026, 10, 1⟩ 0 false == none
-- A surge of requests (one extension) and a request for further documents: 31 working days.
#guard responseWorkingDays 1 true == 31
#guard responseWorkingDays 5 true == 43
-- A certificate holder asking again on Monday 7 December 2026: answer by 16 December.
#guard Date.ofDays (subsequentResponseDeadline xmas ⟨2026, 12, 7⟩) == ⟨2026, 12, 16⟩
-- Access granted 2 December 2026: certificate until 2 December 2029, re-check from December 2027.
#guard accessCertificateExpiry ⟨2026, 12, 2⟩ == ⟨2029, 12, 2⟩
#guard !reverificationAllowed ⟨2026, 12, 2⟩ ⟨2027, 6, 1⟩ false
#guard reverificationAllowed ⟨2026, 12, 2⟩ ⟨2027, 12, 2⟩ false
#guard reverificationAllowed ⟨2026, 12, 2⟩ ⟨2027, 6, 1⟩ true
-- Refusal for lack of documents without considering a request for more: unlawful.
#guard !refusalLawful (some .missingInformation) false
#guard refusalLawful (some .missingInformation) true
#guard refusalLawful (some .art15Exemption) false
-- An exemption for a minor, evaluated case by case.
#guard exemptionGrantable ⟨false, true, true⟩
#guard !exemptionGrantable ⟨false, false, true⟩

/-! ## Bank accounts and real estate (Arts. 16 and 18) -/

#guard bankRegisterAccess .fiu == .immediateUnfiltered
#guard bankRegisterAccess .supervisor == .timely
#guard bankRegisterAccess .otherAuthority == .none
#guard !barisSearchable false
-- Crypto-asset account closed 30 June 2028: data until 30 June 2033.
#guard accountDataEnd ⟨2028, 6, 30⟩ 0 == ⟨2033, 6, 30⟩
-- A land registry with history from 1 January 2015 complies; from 2020 it does not.
#guard realEstateHistoryCompliant ⟨2015, 1, 1⟩
#guard !realEstateHistoryCompliant ⟨2020, 1, 1⟩
#guard realEstateAccess .competentAuthority && !realEstateAccess .obligedEntity
#guard realEstateMinimum.length == 15

/-! ## FIUs (Arts. 24, 26 and 31) -/

-- A transfer suspended on Friday 18 December 2026: 10 working days end on 5 January 2027.
#guard Date.ofDays (suspensionEnd xmas ⟨2026, 12, 18⟩ (suspensionCap .transaction)) == ⟨2027, 1, 5⟩
-- An account frozen the same day: 5 working days end on 28 December 2026.
#guard Date.ofDays (suspensionEnd xmas ⟨2026, 12, 18⟩ (suspensionCap .accountOrRelationship)) == ⟨2026, 12, 28⟩
-- A national law with 15 working days needs the asset-recovery function and a court challenge.
#guard !suspensionPeriodCompliant .transaction 15 false true
#guard suspensionPeriodCompliant .transaction 15 true true
#guard !suspensionPeriodCompliant .accountOrRelationship 7 false false
-- An alert from 1 March 2027 may run until 1 September 2027, not one day more.
#guard alertPeriodCompliant ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩
#guard !alertPeriodCompliant ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩
-- Urgent request received on Thursday 24 December 2026: reply due Monday 28 December.
#guard Date.ofDays (fiuReplyDeadline xmas ⟨2026, 12, 24⟩ .urgent false) == ⟨2026, 12, 28⟩
-- Ordinary request received Monday 7 December 2026: 14 December, or 21 December if extended.
#guard Date.ofDays (fiuReplyDeadline xmas ⟨2026, 12, 7⟩ .ordinary false) == ⟨2026, 12, 14⟩
#guard Date.ofDays (fiuReplyDeadline xmas ⟨2026, 12, 7⟩ .ordinary true) == ⟨2026, 12, 21⟩

/-! ## Sanctions (Arts. 55 to 58) -/

-- A serious breach of the reporting obligations (Chapter V) must be sanctionable.
#guard mandatorySanction ⟨.chapterV, false, false, true⟩
#guard !mandatorySanction ⟨.other, true, true, true⟩
-- A bank with EUR 2 billion turnover: the maximum must reach EUR 200 million.
#guard minimumMaximum (.creditFinancialLegal (eur 2000000000)) none == eur 200000000
-- A small payment institution with EUR 30 million turnover: EUR 10 million.
#guard minimumMaximum (.creditFinancialLegal (eur 30000000)) none == eur 10000000
-- The compliance officer of a bank: EUR 5 million.
#guard minimumMaximum .creditFinancialNatural none == eur 5000000
-- An estate agent who earned EUR 3 million from the breach: EUR 6 million; without benefit: 1.
#guard minimumMaximum .other (some (eur 3000000)) == eur 6000000
#guard minimumMaximum .other none == eur 1000000
-- A national maximum of EUR 5 million is too low for a bank.
#guard !nationalMaxCompliant (eur 5000000) (.creditFinancialLegal (eur 30000000)) none
-- Periodic penalty payments only for orders to comply, cease and desist, restrictions, governance.
#guard periodicPenaltyAvailable .orderToComply && !periodicPenaltyAvailable .publicStatement
-- Average daily turnover EUR 100 000: at most EUR 3 000 a day; daily income EUR 300: EUR 6.
#guard periodicPenaltyCap true (eur 100000) == eur 3000
#guard periodicPenaltyCap false (eur 300) == eur 6
-- Decision on 15 January 2027: until 15 July 2027, or 15 January 2028 with the extension.
#guard periodicPenaltyEnd ⟨2027, 1, 15⟩ false == ⟨2027, 7, 15⟩
#guard periodicPenaltyEnd ⟨2027, 1, 15⟩ true == ⟨2028, 1, 15⟩
-- Publication: fines yes, recommendations no, withdrawal of licence for a breach yes.
#guard mustPublish .pecuniary
#guard !mustPublish (.measure .recommendation true)
#guard mustPublish (.measure .withdrawAuthorisation true)
#guard !mustPublish (.measure .withdrawAuthorisation false)
-- Publication on an ongoing investigation: delayed; on the website until 2032.
#guard publicationMode true true false == .delayed
#guard publicationMode true false true == .anonymous
#guard publicationEnd ⟨2027, 9, 1⟩ == ⟨2032, 9, 1⟩

end EuLaw.Finance.AMLD6.Tests
