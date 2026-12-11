import EuLawLean.Digital.EIDAS

/-!
# Tests for Regulation (EU) No 910/2014 (eIDAS) as amended by Regulation (EU) 2024/1183

Dates of the Regulation, of Regulation 2024/1183 and of the implementing acts are checked
against CELLAR. Companies, times and amounts are illustrative round figures. Holiday lists are
empty unless stated (weekends only).
-/

namespace EuLaw.Digital.EIDASTests

open EuLaw.Time EuLaw.Digital.EIDAS

/-! ## Dates (Art. 52, Arts. 5a(1), 5f(2)) -/

#guard entryIntoForce = ⟨2014, 9, 17⟩
#guard art6Applies = ⟨2018, 9, 29⟩
-- Art. 5a(1): wallets by Thursday 24 December 2026.
#guard walletDeadline [] = ⟨2026, 12, 24⟩
-- A Member State where 24 December is a public holiday: the period ends on Monday 28 December
-- (25 December holiday, 26 and 27 December weekend).
def xmasHolidays : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩]
#guard walletDeadline xmasHolidays = ⟨2026, 12, 28⟩
-- Art. 5f(2): private relying parties by Friday 24 December 2027.
#guard privateRelianceDeadline [] = ⟨2027, 12, 24⟩
-- On 11 December 2026 no Member State is yet in breach, even without any wallet.
#guard !walletProvisionBreach [] none ⟨2026, 12, 11⟩
#guard walletProvisionBreach [] none ⟨2026, 12, 25⟩
-- A wallet launched on 1 December 2026 avoids any breach; one launched in March 2027 does not.
#guard !walletProvisionBreach [] (some ⟨2026, 12, 1⟩) ⟨2027, 1, 15⟩
#guard walletProvisionBreach [] (some ⟨2027, 3, 1⟩) ⟨2027, 1, 15⟩
#guard !walletProvisionBreach [] (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩

/-! ## Assurance levels and mutual recognition (Arts. 6, 8) -/

-- A listed high means for a service at substantial: mandatory.
#guard recognition ⟨true, .high⟩ .substantial = .mandatory
#guard recognition ⟨true, .substantial⟩ .substantial = .mandatory
-- A substantial means for a service at high: not mandatory, and not optional (Art. 6(2) is only
-- for level low).
#guard recognition ⟨true, .substantial⟩ .high = .notRequired
-- A low means: optional under Art. 6(2).
#guard recognition ⟨true, .low⟩ .low = .optional
#guard recognition ⟨true, .low⟩ .substantial = .optional
-- A service at level low: no duty even for a high means.
#guard recognition ⟨true, .high⟩ .low = .notRequired
-- Unlisted scheme.
#guard recognition ⟨false, .high⟩ .high = .notRequired
-- Art. 52(3): scheme listed on 7 September 2017 (before Art. 6 applies): recognition due on
-- 29 September 2018, not 7 September 2018.
#guard recognitionDeadline [] ⟨2017, 9, 7⟩ = ⟨2018, 9, 29⟩
-- Scheme listed on 13 December 2019: 12 months later, Monday 14 December 2020.
#guard recognitionDeadline [] ⟨2019, 12, 13⟩ = ⟨2020, 12, 14⟩

/-! ## Wallets: charges, relying parties, acceptance (Arts. 5a, 5b, 5f) -/

#guard mustBeFree true false .issuance
#guard !mustBeFree false false .use
#guard mustBeFree true true (.qualifiedSignature false)
#guard !mustBeFree true true (.qualifiedSignature true)
#guard mustBeFree true false (.qualifiedSignature true)

def bank : RelyingParty := ⟨true, ["name", "dateOfBirth", "address"]⟩
#guard requestLawful bank ["name", "dateOfBirth"]
#guard !requestLawful bank ["name", "nationality"]
#guard !requestLawful ⟨false, ["name"]⟩ ["name"]

-- An energy supplier with 400 staff using strong authentication by contract.
def supplier : PrivateRelyingParty := ⟨⟨400, 90000000, 60000000⟩, true⟩
-- A small online shop with 20 staff.
def shop : PrivateRelyingParty := ⟨⟨20, 3000000, 2000000⟩, true⟩
#guard !mustAcceptWallet [] supplier true ⟨2027, 12, 23⟩
#guard mustAcceptWallet [] supplier true ⟨2027, 12, 24⟩
#guard !mustAcceptWallet [] supplier false ⟨2028, 1, 10⟩
#guard !mustAcceptWallet [] shop true ⟨2028, 1, 10⟩

/-! ## Wallet and scheme breaches (Arts. 5e, 10) -/

-- Suspended on 15 January 2027: remedy period ends on Thursday 15 April 2027.
#guard remedyDeadline [] ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩
#guard breachStatus [] ⟨2027, 1, 15⟩ none false ⟨2027, 3, 1⟩ = .suspended
#guard breachStatus [] ⟨2027, 1, 15⟩ none false ⟨2027, 4, 16⟩ = .withdrawn
#guard breachStatus [] ⟨2027, 1, 15⟩ (some ⟨2027, 2, 1⟩) false ⟨2027, 3, 1⟩ = .active
-- Remedy after the three months comes too late.
#guard breachStatus [] ⟨2027, 1, 15⟩ (some ⟨2027, 5, 1⟩) false ⟨2027, 5, 2⟩ = .withdrawn
#guard breachStatus [] ⟨2027, 1, 15⟩ none true ⟨2027, 1, 16⟩ = .withdrawn

/-! ## Trust service breach notification (Arts. 19a, 24(2)(fb)) -/

-- Incident at 09:40 on 2 March 2027, noticed at 15:10 the same day.
def incident : SecurityBreach :=
  ⟨EuLaw.GDPR.Breach.minuteOf ⟨2027, 3, 2⟩ 9 40, EuLaw.GDPR.Breach.minuteOf ⟨2027, 3, 2⟩ 15 10, true⟩
-- Qualified provider: by the end of 09:59 on 3 March (the hour of the incident does not count).
#guard notificationDeadline true incident = some (EuLaw.GDPR.Breach.minuteOf ⟨2027, 3, 3⟩ 10 0)
-- Non-qualified provider: by the end of 15:59 on 3 March.
#guard notificationDeadline false incident = some (EuLaw.GDPR.Breach.minuteOf ⟨2027, 3, 3⟩ 16 0)
#guard notificationDeadline true { incident with significantImpact := false } = none
#guard revocationDeadline (EuLaw.GDPR.Breach.minuteOf ⟨2027, 3, 2⟩ 23 30) = EuLaw.GDPR.Breach.minuteOf ⟨2027, 3, 4⟩ 0 0

/-! ## Supervision and initiation (Arts. 20, 21, 23, 24(2)(a)) -/

-- Audit on 10 June 2025: next audit by Thursday 10 June 2027.
#guard nextAuditDue [] ⟨2025, 6, 10⟩ = ⟨2027, 6, 10⟩
#guard auditInTime [] ⟨2025, 6, 10⟩ ⟨2027, 6, 10⟩
#guard !auditInTime [] ⟨2025, 6, 10⟩ ⟨2027, 6, 11⟩
-- Report received Thursday 10 June 2027: due Tuesday 15 June 2027.
#guard Date.ofDays (reportDeadline [] ⟨2027, 6, 10⟩) = ⟨2027, 6, 15⟩
-- Notice of a planned audit on 10 June 2027 given on 10 May 2027: in time; on 11 May: late.
#guard noticeInTime 1 ⟨2027, 5, 10⟩ ⟨2027, 6, 10⟩
#guard !noticeInTime 1 ⟨2027, 5, 11⟩ ⟨2027, 6, 10⟩
-- Cessation on 1 October 2027 announced on 1 August 2027: too late (three months).
#guard !noticeInTime 3 ⟨2027, 8, 1⟩ ⟨2027, 10, 1⟩
#guard noticeInTime 3 ⟨2027, 7, 1⟩ ⟨2027, 10, 1⟩
-- Notification on 3 February 2027: decision by Monday 3 May 2027.
#guard statusDecisionDeadline [] ⟨2027, 2, 3⟩ = ⟨2027, 5, 3⟩
#guard grantsStatus true true
#guard !grantsStatus false true
#guard !mayStartQualified (some ⟨2027, 4, 20⟩) ⟨2027, 4, 19⟩
#guard mayStartQualified (some ⟨2027, 4, 20⟩) ⟨2027, 4, 20⟩
#guard mustWithdrawStatus ⟨true, false, false, false, true⟩
#guard !mustWithdrawStatus ⟨true, false, false, false, false⟩
#guard mustWithdrawStatus ⟨false, false, true, false, true⟩
#guard (IdVerification.notifiedEId .high).admissible
#guard !(IdVerification.notifiedEId .substantial).admissible

/-! ## Liability and fines (Arts. 13, 16) -/

#guard liable ⟨true, true, .unclear, false⟩
#guard !liable ⟨true, true, .noFaultProven, false⟩
#guard !liable ⟨false, true, .unclear, false⟩
#guard liable ⟨false, true, .faultProven, false⟩
#guard !liable ⟨true, true, .faultProven, true⟩
-- Legal person, turnover EUR 2 billion: 1 % is EUR 20 million.
#guard minimumMaxFine true 200000000000 = 2000000000
-- Legal person, turnover EUR 100 million: EUR 5 million applies.
#guard minimumMaxFine true 10000000000 = 500000000
#guard minimumMaxFine false 200000000000 = 500000000
#guard !nationalMaxCompliant true 200000000000 1000000000

/-! ## Legal effects (Arts. 25, 35, 41, 43; C-362/21, C-466/22) -/

#guard effects .signature true = [.handwrittenEquivalent]
#guard effects .registeredDelivery true = [.integrity, .sending, .receipt, .dateTime]
#guard effects .timeStamp false = []
#guard !denialPermitted [.electronicForm, .notQualified]
#guard denialPermitted [.notQualified, .formRequirement]
-- C-362/21: a signature without qualified certificate, even if advanced, is not qualified.
def advancedOnly : Signature := ⟨true, true, true, true, true, false⟩
#guard advancedOnly.advanced
#guard !advancedOnly.qualified
#guard (⟨true, true, true, true, true, true⟩ : Signature).qualified
#guard handwrittenValueRequired ⟨true, true, true, true, true, true⟩ true
#guard !handwrittenValueRequired advancedOnly true

/-! ## Transitional measures (Art. 51) -/

#guard legacyCertificateQualified ⟨2026, 5, 21⟩
#guard !legacyCertificateQualified ⟨2026, 12, 11⟩
#guard legacyDeviceQualified ⟨2026, 12, 11⟩
#guard !legacyDeviceQualified ⟨2027, 5, 22⟩

end EuLaw.Digital.EIDASTests
