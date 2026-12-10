import EuLawLean.Digital.CRA
import EuLawLean.Digital.DataAct

/-!
# Cyber Resilience Act and Data Act: tests

Worked cases for `CRA.lean` and `DataAct.lean`. Holidays are empty unless stated; weekdays were
checked with `Date.weekday` (18 September 2026 is a Friday, 2 January 2027 a Saturday,
28 February 2027 a Sunday).
-/

namespace EuLaw.Digital.CRADataTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.GDPR.Breach

/-! ## CRA: classes and routes -/

section CRATests
open CRA

-- A smart TV (no Annex III or IV core functionality): default class, self-assessment allowed.
#guard classify [] == .default
#guard allowed { cls := .default } .moduleA
#guard allowed { cls := .default } (.certification .basic)

-- A password manager (Annex III class I, point 3), without harmonised standards: B+C or H only.
def pwm : Product := { cls := classify [.classI .passwordManager] }
#guard pwm.cls == .importantI
#guard !allowed pwm .moduleA
#guard allowed pwm .moduleBC
#guard allowed pwm .moduleH
-- With harmonised standards applied in full: module A becomes available (Art. 32(2)).
#guard allowed { pwm with standardsAppliedInFull := true } .moduleA
-- The same product as open-source software with public documentation (Art. 32(5)).
#guard allowed { pwm with fossPublicDocs := true } .moduleA

-- A firewall that is also an operating system: the strictest class (class II) applies.
def fw : Product := { cls := classify [.classI .operatingSystem, .classII .firewallIds] }
#guard fw.cls == .importantII
#guard !allowed fw .moduleA
#guard !allowed { fw with standardsAppliedInFull := true } .moduleA
#guard allowed fw (.certification .substantial)
#guard !allowed fw (.certification .basic)

-- A smartcard (Annex IV point 3): no Art. 8(1) delegated act on 10 December 2026, so Art. 32(3).
def card : Product := { cls := classify [.critical .smartcardSecureElement, .classI .browser] }
#guard card.cls == .critical
#guard allowed card .moduleBC
#guard !allowed card .moduleA
-- If a delegated act required certification at level "high": only that.
#guard !allowed { card with art8Level := some .high } .moduleBC
#guard !allowed { card with art8Level := some .high } (.certification .substantial)
#guard allowed { card with art8Level := some .high } (.certification .high)
-- A delegated act cannot require less than "substantial".
#guard !allowed { card with art8Level := some .basic } (.certification .basic)

-- An EHR system: EHDS Chapter III procedure only (Art. 32(5a)).
#guard allowed { cls := .default, ehrSystem := true } .ehds
#guard !allowed { cls := .default, ehrSystem := true } .moduleA

/-! ## CRA: reporting (Art. 14) -/

-- Aware of an actively exploited vulnerability on Friday 18 September 2026 at 14:30: early
-- warning before 15:00 on Saturday 19 September, notification before 15:00 on Monday 21.
def aware : Nat := minuteOf ⟨2026, 9, 18⟩ 14 30
#guard earlyWarningDeadline aware == minuteOf ⟨2026, 9, 19⟩ 15 0
#guard notificationDeadline aware == minuteOf ⟨2026, 9, 21⟩ 15 0
-- A patch available on Friday 2 October 2026: final report by Friday 16 October.
#guard Date.ofDays (vulnerabilityFinalDeadline [] ⟨2026, 10, 2⟩) == ⟨2026, 10, 16⟩
-- Incident notification submitted on 31 October 2026: final report by Monday 30 November.
#guard Date.ofDays (incidentFinalDeadline [] ⟨2026, 10, 31⟩) == ⟨2026, 11, 30⟩
-- Submitted on 31 January 2027: the month ends on Sunday 28 February, moved to Monday 1 March.
#guard Date.ofDays (incidentFinalDeadline [] ⟨2027, 1, 31⟩) == ⟨2027, 3, 1⟩

def vulnCase : Case :=
  { event := .vulnerability, awareAt := aware, measureAvailable := some ⟨2026, 10, 2⟩ }
-- Early warning at 09:00 Saturday, notification at 14:59 Monday, final report on 16 October.
#guard compliance [] vulnCase
  { earlyWarning := some (minuteOf ⟨2026, 9, 19⟩ 9 0),
    notification := some (minuteOf ⟨2026, 9, 21⟩ 14 59),
    finalReport := some (minuteOf ⟨2026, 10, 16⟩ 18 0) } == (true, true, true)
-- Early warning at 15:00 Saturday is late; final report on 17 October is late.
#guard compliance [] vulnCase
  { earlyWarning := some (minuteOf ⟨2026, 9, 19⟩ 15 0),
    notification := some (minuteOf ⟨2026, 9, 20⟩ 10 0),
    finalReport := some (minuteOf ⟨2026, 10, 17⟩ 9 0) } == (false, true, false)

-- Incident: notification on 20 September 2026 at 10:00, final report due by 20 October.
def incCase : Case := { event := .incident, awareAt := minuteOf ⟨2026, 9, 18⟩ 11 0 }
#guard compliance [] incCase
  { earlyWarning := some (minuteOf ⟨2026, 9, 19⟩ 10 0),
    notification := some (minuteOf ⟨2026, 9, 20⟩ 10 0),
    finalReport := some (minuteOf ⟨2026, 10, 20⟩ 10 0) } == (true, true, true)

-- Dates of application.
#guard Provision.chapterIV.appliesOn ⟨2026, 6, 11⟩
#guard !Provision.art14.appliesOn ⟨2026, 9, 10⟩
#guard Provision.art14.appliesOn ⟨2026, 9, 11⟩
#guard !Provision.rest.appliesOn ⟨2027, 12, 10⟩
-- A router placed on the market in 2026 is subject to Art. 14 but not to Annex I, unless
-- substantially modified from 11 December 2027 (Art. 69(2), (3)).
#guard !requirementsApply ⟨2026, 3, 1⟩ false ⟨2028, 1, 1⟩
#guard requirementsApply ⟨2026, 3, 1⟩ true ⟨2028, 1, 1⟩
#guard requirementsApply ⟨2028, 3, 1⟩ false ⟨2028, 3, 1⟩

/-! ## CRA: support period, fines -/

-- A device expected to be used 3 years: 36 months suffice; one expected for 8 years: 60 months.
#guard supportPeriodLawful 36 36
#guard !supportPeriodLawful 36 24
#guard supportPeriodLawful 96 60
#guard !supportPeriodLawful 96 59
-- An update issued on 1 March 2028 with support until 30 June 2040: available until 2040.
#guard updateAvailableUntil ⟨2028, 3, 1⟩ ⟨2040, 6, 30⟩ == ⟨2040, 6, 30⟩
-- Support ending in 2031: 10 years from issue.
#guard updateAvailableUntil ⟨2028, 3, 1⟩ ⟨2031, 6, 30⟩ == ⟨2038, 3, 1⟩

-- Fines: turnover EUR 1 billion: 2.5 % = EUR 25 million.
#guard maxFine .annexI { kind := .undertaking 1000000000 } == some 25000000
#guard maxFine (.obligation 28 0) { kind := .undertaking 1000000000 } == some 20000000
#guard maxFine .incorrectInformation { kind := .undertaking 1000000000 } == some 10000000
-- Turnover EUR 100 million: fixed amounts.
#guard maxFine .art13 { kind := .undertaking 100000000 } == some 15000000
-- Art. 32(1) to (3) are in Art. 64(3); Art. 32(4) is not.
#guard maxFine (.obligation 32 2) { kind := .nonUndertaking } == some 10000000
#guard maxFine (.obligation 32 4) { kind := .nonUndertaking } == none
-- A small manufacturer late with its early warning: no fine; late with the notification: fine.
#guard maxFine .art14EarlyWarning { kind := .undertaking 5000000, microOrSmall := true } == some 0
#guard maxFine .art14Other { kind := .undertaking 5000000, microOrSmall := true } == some 15000000
-- An open-source software steward: no fine.
#guard maxFine .annexI { kind := .nonUndertaking, openSourceSteward := true } == some 0
-- A public authority in a Member State that caps fines at EUR 1 million (Art. 64(7)).
#guard maxFine .annexI { kind := .publicAuthority (some 1000000) } == some 1000000

end CRATests

/-! ## Data Act -/

section DataActTests
open DataAct

-- Application dates (Art. 50).
#guard !art3_1Applies ⟨2026, 9, 12⟩
#guard art3_1Applies ⟨2026, 9, 13⟩
-- A data-sharing contract concluded in 2024 for an indefinite duration: Art. 13 applies only
-- from 12 September 2027; one expiring in 2030 is never covered; a new contract is covered.
#guard !chapterIVApplies { concluded := ⟨2024, 5, 1⟩, expiry := none } ⟨2027, 9, 11⟩
#guard chapterIVApplies { concluded := ⟨2024, 5, 1⟩, expiry := none } ⟨2027, 9, 12⟩
#guard !chapterIVApplies { concluded := ⟨2024, 5, 1⟩, expiry := some ⟨2030, 1, 1⟩ } ⟨2028, 1, 1⟩
#guard chapterIVApplies { concluded := ⟨2024, 5, 1⟩, expiry := some ⟨2034, 1, 11⟩ } ⟨2028, 1, 1⟩
#guard chapterIVApplies { concluded := ⟨2025, 10, 1⟩, expiry := some ⟨2026, 10, 1⟩ } ⟨2026, 1, 1⟩

-- Access (Art. 4): free, trade secrets withheld without agreed measures.
#guard access {} == .granted
#guard access { directlyAccessible := true } == .direct
#guard access { tradeSecret := true, measuresAgreed := false } == .withheld
#guard access { tradeSecret := true, seriousDamageDemonstrated := true } == .refused
#guard notifyAuthority (access { securityRestriction := true })
#guard userCharge {} == 0

-- Compensation (Art. 9): an SME recipient pays at most the costs (EUR 2 000 here).
#guard compensationWithinCap { smeOrResearch := true } 2000 2000
#guard !compensationWithinCap { smeOrResearch := true } 2000 2001
-- An SME belonging to a large group: no cap beyond reasonableness.
#guard compensationWithinCap { smeOrResearch := true, nonSmePartnerOrLinked := true } 2000 5000

-- Unfair terms (Art. 13).
#guard !binding { kind := .excludeLiabilityIntentGrossNegligence }
#guard !binding { kind := .preventCopy }
#guard binding { kind := .preventCopy, presumptionRebutted := true }
#guard binding { kind := .excludeRemedies, unilaterallyImposed := false }
#guard binding { kind := .other }
#guard !binding { kind := .other, grossDeviation := true }
#guard binding { kind := .limitRemedies, mainSubjectOrPrice := true }

-- Exceptional need: request received on Wednesday 23 December 2026 in a public emergency,
-- with 25, 26 December and 1 January as holidays: 5 working days end on Thursday 31 December.
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (declineDeadline hol { need := .publicEmergency, received := ⟨2026, 12, 23⟩ })
  == ⟨2026, 12, 31⟩
-- 30 working days from Tuesday 1 December 2026 (no holidays): Tuesday 12 January 2027.
#guard Date.ofDays (declineDeadline [] { need := .otherTask, received := ⟨2026, 12, 1⟩ })
  == ⟨2027, 1, 12⟩
#guard !mustComply { need := .otherTask, received := ⟨2026, 12, 1⟩, holderMicroOrSmall := true }
#guard mustComply { need := .publicEmergency, received := ⟨2026, 12, 1⟩, holderMicroOrSmall := true }
#guard compensation { need := .publicEmergency, received := ⟨2026, 12, 1⟩ } == .free
#guard compensation { need := .otherTask, received := ⟨2026, 12, 1⟩ } == .fair
#guard compensation
  { need := .otherTask, received := ⟨2026, 12, 1⟩, officialStatisticsNoPurchase := true } == .free

-- Switching: request on Monday 2 November 2026 with a two-month notice: the transitional
-- period starts on Saturday 2 January 2027 and ends at the latest on Monday 1 February 2027.
def sw : Switch := { request := ⟨2026, 11, 2⟩, noticeMonths := 2 }
#guard transitionStart sw == ⟨2027, 1, 2⟩
#guard Date.ofDays (latestTransitionEnd [] sw) == ⟨2027, 2, 1⟩
-- Unfeasibility must be notified by Friday 20 November 2026; then up to Monday 2 August 2027.
#guard Date.ofDays (unfeasibilityDeadline [] sw) == ⟨2026, 11, 20⟩
#guard Date.ofDays (latestTransitionEnd [] { sw with unfeasibilityNotified := some ⟨2026, 11, 20⟩ })
  == ⟨2027, 8, 2⟩
-- Notified on 23 November: too late, the 30 days stand.
#guard Date.ofDays (latestTransitionEnd [] { sw with unfeasibilityNotified := some ⟨2026, 11, 23⟩ })
  == ⟨2027, 2, 1⟩
-- Contract terms.
#guard termsCompliant
  { noticeMonths := 2, transitionDays := 30, retrievalDays := 30, customerExtensionOnce := true }
#guard !termsCompliant
  { noticeMonths := 3, transitionDays := 30, retrievalDays := 30, customerExtensionOnce := true }
#guard !termsCompliant
  { noticeMonths := 1, transitionDays := 30, retrievalDays := 14, customerExtensionOnce := true }

-- Switching charges (Art. 29): direct costs EUR 800.
#guard maxSwitchingCharge .standard ⟨2026, 12, 10⟩ 800 == some 800
#guard maxSwitchingCharge .standard ⟨2027, 1, 11⟩ 800 == some 800
#guard maxSwitchingCharge .standard ⟨2027, 1, 12⟩ 800 == some 0
#guard maxSwitchingCharge .customBuilt ⟨2027, 6, 1⟩ 800 == none

-- The concrete 30-day period ends before the seven months.
example : periodEnd [] (transitionStart sw) (.days 30) ≤
    periodEnd [] (transitionStart sw) (.months 7) := by decide

end DataActTests

end EuLaw.Digital.CRADataTests
