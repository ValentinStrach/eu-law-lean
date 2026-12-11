import EuLawLean.Migration.VIS

/-!
# Regulation (EC) No 767/2008 (VIS Regulation): tests

Invented but realistic applicants, border checks, asylum applicants and data subject requests,
checked with `#guard`: dates, data categories, the access matrix of Arts. 15 to 22, retention
under Art. 23, transfers under Art. 31, the deadlines of Art. 38 and the delegation of Art. 48a.
The start of operations under Art. 48(1) is a hypothetical input (`visStart`), not a fact.
-/

namespace EuLaw.Migration.VIS.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.VIS

/-! ## Dates (Arts. 26(3a), 48, 51) -/

#guard entryIntoForce == ⟨2008, 9, 2⟩
-- A hypothetical start of operations, for the provisions applying from the Art. 48(1) date.
def visStart : Date := ⟨2012, 1, 1⟩
#guard applies visStart "27" ⟨2008, 9, 2⟩ && !applies visStart "27" ⟨2008, 9, 1⟩
#guard !applies visStart "23" ⟨2010, 1, 1⟩ && applies visStart "23" ⟨2026, 12, 11⟩
#guard authorityListDue visStart == ⟨2012, 4, 1⟩
#guard commsResponsible ⟨2018, 6, 29⟩ == .commission
#guard commsResponsible ⟨2018, 6, 30⟩ == .managementAuthority
#guard startConditionsMet true true true && !startConditionsMet true false true
#guard distinctionExpiry visStart false == some ⟨2016, 1, 1⟩
#guard distinctionExpiry visStart true == none

/-! ## Data (Arts. 4, 5, 9) -/

#guard art9Data.length == 19 && fileData.length == 24
#guard visPurposes.length == 7
#guard fingerprintCount true == 10 && fingerprintCount false == 5
#guard inCIR .identity && inCIR .identityBirth && inCIR .fingerprints && inCIR .photograph
#guard !inCIR .travelDocIssuer && !inCIR .homeAddress && !inCIR .refusalData
#guard (art9Data.filter inCIR).length == 6
#guard category .fingerprints == .fingerprint && category .inviter == .alphanumeric
#guard !messageRecorded "16"

/-! ## Access (Arts. 3, 6) -/

#guard mayOperate .visa .enter && mayOperate .visa .delete
#guard !mayOperate .border .amend && mayOperate .border .consult
#guard !mayOperate .europol .enter
-- Screening: a previous refusal for a forged passport gives a hit; one for lack of means alone
-- does not.
#guard screeningHit [.falseDocument]
#guard !screeningHit [.noMeans, .noPurposeJustification]
#guard screeningHit [.noMeans, .threat]
-- Law enforcement: reasoned written request in a specific terrorism investigation.
def leCase : LERequest := { specificCase := true, reasonedWritten := true, reasonableGrounds := true }
#guard leAccess leCase && !expostVerification leCase
-- Oral request in urgency: allowed, checked ex post.
def leUrgent : LERequest := { specificCase := true, reasonedWritten := false, reasonableGrounds := true, urgent := true }
#guard leAccess leUrgent && expostVerification leUrgent
-- Fishing expedition: no specific case.
#guard !leAccess { leCase with specificCase := false }
#guard !leTransferAllowed false true && leTransferAllowed true true

/-! ## Files, links and outcomes (Arts. 8 to 14) -/

#guard fileCreated .admissible && fileCreated .admissibleByDerogation
#guard !fileCreated .inadmissible
#guard links true true == [.previous, .fellowTraveller] && links false false == []
#guard ofVisaCode .sisAlert == some .sisAlert && ofVisaCode .reasonableDoubts == none
#guard ofVisaCode .noTransitJustification == none
#guard !mayDiscontinue false && mayDiscontinue true
#guard groundsRecorded (.refused ⟨2026, 3, 2⟩ [.noMeans])
#guard !groundsRecorded (.refused ⟨2026, 3, 2⟩ [])
#guard groundsRecorded (.revoked ⟨2026, 3, 2⟩ [.holderRequest])
#guard groundsRecorded (.annulled ⟨2026, 3, 2⟩ [.listed .falseDocument])
#guard !groundsRecorded (.extended ⟨2026, 9, 1⟩ [])
-- Export to the EES: annulment on 11 December 2026 yes; before the EES started, no.
#guard exportToEES (.revoked ⟨2026, 12, 11⟩ [.holderRequest]) ⟨2026, 12, 11⟩
#guard !exportToEES (.annulled ⟨2025, 6, 1⟩ [.listed .falseDocument]) ⟨2025, 6, 1⟩
#guard !groundsRecorded (.annulled ⟨2026, 3, 2⟩ [.holderRequest])
#guard !exportToEES (.issued ⟨2027, 1, 1⟩) ⟨2026, 12, 11⟩
#guard eesInteroperability ⟨2025, 10, 12⟩ && !eesInteroperability ⟨2025, 10, 11⟩
#guard !etiasConnected none ⟨2026, 12, 11⟩
#guard etiasConnected (some ⟨2026, 12, 1⟩) ⟨2026, 12, 11⟩
-- Art. 12(2)(a)(iv): 90 days used in the 180-day window.
def stays : List SchengenBorders.Stay := [{ entryDate := ⟨2026, 7, 1⟩, exitDate := ⟨2026, 9, 28⟩ }]
#guard ninetyDaysUsed stays ⟨2026, 10, 1⟩
#guard !ninetyDaysUsed [{ entryDate := ⟨2026, 7, 1⟩, exitDate := ⟨2026, 7, 30⟩ }] ⟨2026, 10, 1⟩

/-! ## The access matrix (Arts. 15 to 22, 18d, 45f) -/

#guard (searchKeys .borderCheck).contains .stickerNumber
#guard !(searchKeys .visaExemptCheck).contains .stickerNumber
#guard (searchKeys .identification).head? == some .fingerprints
#guard alphanumericFallback false false && alphanumericFallback true true
#guard !alphanumericFallback true false
#guard (returnedData .identification).contains .refusalData
#guard !(returnedData .borderCheck).contains .refusalData
#guard !(returnedData .asylumExamination).contains .refusalData
#guard (returnedData .etiasManual).contains .fingerprints
#guard (returnedData .asylumResponsibility).length == 7
#guard linksFollowed .etiasManual == [] && (authorisedFor .visaExemptCheck) == [.border]
#guard linksFollowed .borderCheck == [.fellowTraveller]
#guard (authorisedFor .asylumResponsibility) == [.asylum]
#guard teamPurpose .stayConditions == .territoryCheck
-- An asylum application on 1 March 2027; the visa expired on 15 October 2026: within six
-- months, so the Dublin authority may consult.
#guard asylumResponsibilityAccess ⟨2026, 10, 15⟩ ⟨2027, 3, 1⟩
-- Same visa, application on 16 April 2027: more than six months, no access.
#guard asylumResponsibilityAccess ⟨2026, 10, 15⟩ ⟨2027, 4, 15⟩
#guard !asylumResponsibilityAccess ⟨2026, 10, 15⟩ ⟨2027, 4, 16⟩
-- A visa still valid on the date of application.
#guard asylumResponsibilityAccess ⟨2027, 2, 1⟩ ⟨2027, 1, 10⟩
#guard firstRoute true true == .borderCheck && firstRoute true false == .territoryCheck
#guard firstRoute false true == .identification
#guard borderRoute false false == .viaEES && borderRoute true false == .directVIS
#guard borderRoute false true == .directVIS
-- Visa holder not yet in the EES: fingerprint verification against the VIS.
#guard mustVerifyFingerprints true false false
#guard !mustVerifyFingerprints true true false && mustVerifyFingerprints true true true
#guard !mustVerifyFingerprints false false false
#guard identificationFallback true false && !identificationFallback false false
#guard visaExemptCheckRequired true false && !visaExemptCheckRequired true true
#guard examinationIdentification false false && !examinationIdentification true false
#guard statFields.length == 17 - 3

/-! ## Retention and deletion (Arts. 23 to 25, 34) -/

-- Visa issued, expiring on 30 June 2026: stored until 30 June 2031.
def fIssued : ApplicationFile := { created := ⟨2026, 3, 2⟩, outcome := .issued ⟨2026, 6, 30⟩ }
#guard retentionStart fIssued == some ⟨2026, 6, 30⟩
#guard stored fIssued false ⟨2031, 6, 30⟩ && !stored fIssued false ⟨2031, 7, 1⟩
-- Refused on 20 March 2026: five years from the decision.
def fRefused : ApplicationFile := { created := ⟨2026, 3, 2⟩, outcome := .refused ⟨2026, 3, 20⟩ [.noMeans] }
#guard stored fRefused false ⟨2031, 3, 20⟩ && !stored fRefused false ⟨2031, 3, 21⟩
-- Withdrawn: five years from creation of the file.
def fClosed : ApplicationFile := { created := ⟨2026, 3, 2⟩, outcome := .closed }
#guard retentionStart fClosed == some ⟨2026, 3, 2⟩
-- Extended to 15 September 2026: from the new expiry date.
def fExtended : ApplicationFile := { created := ⟨2026, 3, 2⟩, outcome := .extended ⟨2026, 9, 15⟩ [.forceMajeure] }
#guard stored fExtended false ⟨2031, 9, 15⟩ && !stored fExtended false ⟨2031, 9, 16⟩
-- Pending: kept.
#guard stored { created := ⟨2026, 12, 1⟩, outcome := .pending } false ⟨2026, 12, 11⟩
-- Naturalised: deleted at once.
#guard !stored fIssued true ⟨2026, 12, 11⟩
#guard refusalDataDeleted fRefused.outcome true && !refusalDataDeleted fRefused.outcome false
#guard !refusalDataDeleted fIssued.outcome true
-- Records: one more year after the file.
#guard Date.ofDays (recordLastDay ⟨2026, 6, 30⟩) == ⟨2032, 6, 30⟩
#guard recordKept ⟨2026, 6, 30⟩ ⟨2032, 6, 30⟩ false && !recordKept ⟨2026, 6, 30⟩ ⟨2032, 7, 1⟩ false
#guard recordKept ⟨2026, 6, 30⟩ ⟨2033, 1, 1⟩ true
#guard mayAmend "FR" "FR" && !mayAmend "DE" "FR"
#guard mustInformResponsible "DE" "FR" true && !mustInformResponsible "FR" "FR" true
def rec1 : ProcessingRecord := { purpose := .borderCheck, date := ⟨2026, 12, 11⟩, dataTransmitted := [], searchKeysUsed := [.stickerNumber], authority := "Police aux frontieres" }
#guard rec1.consistent
#guard !{ rec1 with searchKeysUsed := [.inviter] }.consistent

/-! ## Transfers (Art. 31) -/

-- Return of a person to a third country with a readmission agreement: identity data only.
def tReturn : Transfer := { items := [.identity, .travelDocument], recipient := .thirdCountry, identityProof := true, adequacyOrReadmission := true, purposeLimitation := true, lawfulTransfer := true, consentOfEnteringState := true }
#guard transferAllowed tReturn
#guard !transferAllowed { tReturn with items := [.identity, .fingerprints] }
#guard !transferAllowed { tReturn with items := [.identity, .inviter] }
#guard transferAllowed { tReturn with recipient := .iom }
#guard !transferAllowed { tReturn with recipient := .otherOrganisation }
#guard !transferAllowed { tReturn with consentOfEnteringState := false }

/-! ## Security, liability, penalties (Arts. 32, 33, 36) -/

#guard securityMeasures.length == 11
#guard securityPlanComplete securityMeasures && !securityPlanComplete [.physical]
#guard liable true false && !liable true true
#guard liableForVisDamage true false && !liableForVisDamage true true
#guard penaltiesCompliant true true true && !penaltiesCompliant true false true

/-! ## Data protection (Arts. 36a to 43) -/

#guard applicableLaw .euLisa == .euidpr && applicableLaw .nationalAuthority == .gdpr
#guard applicableLaw .designatedAuthority == .led && applicableLaw .europol == .europolReg
#guard infoItems.length == 8
-- Access request received on Friday 11 December 2026: reply by Monday 11 January 2027.
#guard Date.ofDays (accessDeadline [] ⟨2026, 12, 11⟩) == ⟨2027, 1, 11⟩
-- Received on 30 January 2026: one month ends on 28 February 2026, a Saturday, so Monday
-- 2 March 2026.
#guard Date.ofDays (rectificationDeadline [] ⟨2026, 1, 30⟩) == ⟨2026, 3, 2⟩
-- Request lodged in Germany on Monday 7 December 2026 about French data: forward by
-- Monday 14 December 2026.
#guard Date.ofDays (forwardDeadline [] ⟨2026, 12, 7⟩) == ⟨2026, 12, 14⟩
#guard Date.ofDays (recordToSupervisorDeadline [] ⟨2026, 12, 9⟩) == ⟨2026, 12, 16⟩
-- The GDPR allows a two-month extension; the VIS Regulation does not.
def gdprReq : GDPR.Rights.Request := { right := .access, receipt := ⟨2026, 12, 11⟩, extensionNecessary := true, extensionNotice := some ⟨2026, 12, 20⟩ }
#guard accessDeadline [] gdprReq.receipt < GDPR.Rights.deadline [] gdprReq
#guard response true == .rectifyOrErase && response false == .refusalDecision
#guard restrictionAllowed [.nationalSecurity] true && !restrictionAllowed [] true
#guard !restrictionAllowed [.inquiries] false
-- No reply by 15 January 2027 to a request received on 11 December 2026: action available.
#guard actionAvailable false (accessDeadline [] ⟨2026, 12, 11⟩) none ⟨2027, 1, 15⟩
#guard !actionAvailable false (accessDeadline [] ⟨2026, 12, 11⟩) (some ⟨2027, 1, 8⟩) ⟨2027, 1, 15⟩
#guard actionAvailable true (accessDeadline [] ⟨2026, 12, 11⟩) (some ⟨2026, 12, 20⟩) ⟨2026, 12, 21⟩
#guard auditIntervalOk ⟨2022, 5, 10⟩ ⟨2026, 5, 10⟩ && !auditIntervalOk ⟨2022, 5, 10⟩ ⟨2026, 5, 11⟩
#guard meetingsOk 2 && !meetingsOk 1
#guard jointReportDue ⟨2025, 6, 1⟩ == ⟨2027, 6, 1⟩

/-! ## European Border and Coast Guard teams (Art. 45f) -/

#guard teamAccess { refersToPlan := true, hostAuthorises := true, necessary := true }
#guard !teamAccess { refersToPlan := true, hostAuthorises := false, necessary := true }
#guard teamMustRefer true false && !teamMustRefer false false

/-! ## Delegation and reporting (Arts. 48a, 50) -/

-- 11 December 2026: the first period has ended; without opposition the power continues.
#guard powerInForce none none ⟨2026, 12, 11⟩
#guard !powerInForce (some 0) none ⟨2026, 12, 11⟩ && powerInForce (some 0) none ⟨2026, 8, 1⟩
#guard !powerInForce none (some ⟨2026, 3, 1⟩) ⟨2026, 3, 2⟩ && powerInForce none (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩
#guard !powerInForce none none ⟨2021, 8, 1⟩
#guard delegationPeriodEnd 1 == ⟨2031, 8, 2⟩
#guard objectionEnd ⟨2026, 12, 11⟩ false == ⟨2027, 2, 11⟩ && objectionEnd ⟨2026, 12, 11⟩ true == ⟨2027, 4, 11⟩
#guard delegatedActEntersIntoForce false && !delegatedActEntersIntoForce true
#guard technicalReportDue visStart 0 == ⟨2014, 1, 1⟩ && evaluationDue visStart 0 == ⟨2015, 1, 1⟩
#guard evaluationDue visStart 1 == ⟨2019, 1, 1⟩

end EuLaw.Migration.VIS.Tests
