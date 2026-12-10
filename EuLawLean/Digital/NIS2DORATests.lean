import EuLawLean.Digital.DORA

/-!
# Tests for `EuLaw.Digital.NIS2` and `EuLaw.Digital.DORA`

Dates: Friday 4 December 2026, Saturday 5 December 2026, Thursday 7 January 2027, Saturday
9 January 2027, Saturday 30 January 2027, Sunday 28 February 2027, Friday 25 December 2026
(checked with `Date.weekday`). Deadlines are the first minute after the period.
-/

namespace EuLaw.Digital.Tests

open EuLaw.Time EuLaw.Digital.NIS2
open EuLaw.GDPR.Breach (minuteOf)

/-! ## NIS2 sizes -/

def micro : Size := ⟨5, 1000000, 1000000⟩
def small : Size := ⟨49, 10000000, 10000000⟩
def medium : Size := ⟨120, 30000000, 20000000⟩
def large : Size := ⟨300, 80000000, 60000000⟩

#guard !small.mediumOrLarger
#guard (Size.mk 49 10000001 10000001).mediumOrLarger
#guard (Size.mk 50 0 0).mediumOrLarger
#guard !(Size.mk 49 50000000 9000000).mediumOrLarger
#guard (Size.mk 250 0 0).large
#guard !(Size.mk 249 50000001 43000000).large
#guard (Size.mk 249 50000001 43000001).large
#guard !medium.large

/-! ## NIS2 classification (Arts. 2 and 3) -/

-- Annex I, by size.
#guard classify { type := .annexI .energy, size := large } = .essential
#guard classify { type := .annexI .energy, size := medium } = .important
#guard classify { type := .annexI .energy, size := small } = .outOfScope
-- Annex II: never essential by size alone.
#guard classify { type := .annexII .manufacturing, size := large } = .important
#guard classify { type := .annexII .manufacturing, size := medium } = .important
#guard classify { type := .annexII .food, size := small } = .outOfScope
-- Art. 2(2)(b) to (e): identified by a Member State, whatever the size.
#guard classify
  { type := .annexII .food, size := small, memberStateIdentified := some .important } = .important
#guard classify
  { type := .annexII .food, size := small, memberStateIdentified := some .essential } = .essential
-- Art. 3(1)(b): qualified trust service providers, TLD registries, DNS providers.
#guard classify { type := .trustServiceProvider true, size := micro } = .essential
#guard classify { type := .trustServiceProvider false, size := micro } = .important
#guard classify { type := .trustServiceProvider false, size := large } = .essential
#guard classify { type := .tldRegistry, size := micro } = .essential
#guard classify { type := .dnsServiceProvider, size := small } = .essential
-- Cloud computing (Annex I point 8) is not size-independent.
#guard classify { type := .annexI .digitalInfrastructure, size := small } = .outOfScope
#guard classify { type := .annexI .digitalInfrastructure, size := large } = .essential
-- Art. 3(1)(c): public electronic communications.
#guard classify { type := .publicECommsProvider, size := medium } = .essential
#guard classify { type := .publicECommsProvider, size := small } = .important
-- Art. 2(4): domain name registration services.
#guard classify { type := .domainRegistration, size := micro } = .domainRegistrationOnly
-- Art. 2(2)(f), 3(1)(d).
#guard classify { type := .centralGovernment, size := small } = .essential
#guard classify { type := .regionalGovernment true, size := small } = .important
#guard classify { type := .regionalGovernment false, size := small } = .outOfScope
-- Art. 2(7), (9): security public administration excluded.
#guard classify
  { type := .centralGovernment, size := large, securityActivities := true } = .outOfScope
-- Art. 3(1)(f), (g).
#guard classify
  { type := .annexII .research, size := small, criticalEntity := true } = .essential
#guard classify { type := .annexII .chemicals, size := medium, formerOES := true } = .essential
-- Art. 2(10), not in the Union, not in an annex.
#guard classify { type := .annexI .banking, size := large, doraExempted := true } = .outOfScope
#guard classify { type := .annexI .health, size := large, inUnion := false } = .outOfScope
#guard classify { type := .other, size := large } = .outOfScope

/-! ## NIS2 reporting (Art. 23(4)) -/

-- Aware Friday 4 December 2026 at 14:30.
def inc : Incident := { awareAt := minuteOf ⟨2026, 12, 4⟩ 14 30 }

-- Early warning: the hour 14:00 does not count; 24 hours from 15:00, until Saturday 15:00.
#guard earlyWarningDeadline inc = minuteOf ⟨2026, 12, 5⟩ 15 0
-- Notification: 72 hours, until Monday 7 December 15:00 (weekend counts, hour periods).
#guard notificationDeadline inc = minuteOf ⟨2026, 12, 7⟩ 15 0
#guard inTime (notificationDeadline inc) (minuteOf ⟨2026, 12, 7⟩ 14 59)
#guard !inTime (notificationDeadline inc) (minuteOf ⟨2026, 12, 7⟩ 15 0)
-- Trust service provider: 24 hours.
#guard notificationDeadline { inc with trustServiceIncident := true } = minuteOf ⟨2026, 12, 5⟩ 15 0
-- Final report: one month after the notification of 7 December, to the end of Thursday
-- 7 January 2027.
#guard finalReportDeadline [] (minuteOf ⟨2026, 12, 7⟩ 10 0) = minuteOf ⟨2027, 1, 8⟩ 0 0
-- Notified 30 December 2026: 30 January 2027 is a Saturday, so Monday 1 February (1182/71
-- Art. 3(4)).
#guard finalReportDeadline [] (minuteOf ⟨2026, 12, 30⟩ 9 0) = minuteOf ⟨2027, 2, 2⟩ 0 0
-- Notified 25 November 2026: Friday 25 December is a holiday, Saturday and Sunday follow.
#guard finalReportDeadline [⟨2026, 12, 25⟩] (minuteOf ⟨2026, 11, 25⟩ 9 0) =
  minuteOf ⟨2026, 12, 29⟩ 0 0
#guard finalReportDeadline [] (minuteOf ⟨2026, 11, 25⟩ 9 0) = minuteOf ⟨2026, 12, 26⟩ 0 0

/-! ## NIS2 fines (Art. 34) -/

#guard maxFineFloor .essential .art21 1000000000 = some 20000000
#guard maxFineFloor .important .art23 1000000000 = some 14000000
#guard maxFineFloor .essential .art23 100000000 = some 10000000
#guard maxFineFloor .important .art21 100000000 = some 7000000
#guard maxFineFloor .important .other 1000000000 = none
#guard maxFineFloor .outOfScope .art21 1000000000 = none
-- 1.4 % of EUR 750 million is EUR 10.5 million.
#guard maxFineFloor .important .art21 750000000 = some 10500000
#guard nationalMaxCompliant .essential .art21 2000000000 40000000
#guard !nationalMaxCompliant .essential .art21 2000000000 39999999

/-! ## Implementing Regulation 2024/2690 -/

-- Art. 3(1)(a): EUR 300 000 with turnover EUR 4 million (5 % is 200 000): significant.
#guard significant .otherRelevant { financialLoss := 300000, turnover := 4000000 }
-- With turnover EUR 10 million both bounds are 500 000: not significant.
#guard !significant .otherRelevant { financialLoss := 300000, turnover := 10000000 }
#guard !significant .otherRelevant { financialLoss := 500000, turnover := 10000000 }
#guard significant .otherRelevant { financialLoss := 500001, turnover := 10000000 }
-- Art. 3(2): scheduled maintenance.
#guard !significant .cloudLike { scheduled := true, completeUnavailability := 600, turnover := 0 }
-- Art. 7: cloud.
#guard significant .cloudLike { completeUnavailability := 31, turnover := 0 }
#guard !significant .cloudLike { completeUnavailability := 30, turnover := 0 }
#guard significant .cloudLike
  { unionUsers := 10000000, limitedUsers := 500001, limitedDuration := 61, turnover := 0 }
#guard !significant .cloudLike
  { unionUsers := 10000000, limitedUsers := 500001, limitedDuration := 60, turnover := 0 }
#guard !significant .cloudLike
  { unionUsers := 10000000, limitedUsers := 500000, limitedDuration := 90, turnover := 0 }
#guard significant .cloudLike
  { unionUsers := 100000000, limitedUsers := 1000001, limitedDuration := 61, turnover := 0 }
-- Art. 14: trust services (0.1 % of 50 000 is 50).
#guard significant .trustService { unionUsers := 50000, dataUsers := 51, turnover := 0 }
#guard !significant .trustService { unionUsers := 50000, dataUsers := 50, turnover := 0 }
#guard significant .trustService { completeUnavailability := 21, turnover := 0 }
#guard !significant .trustService { completeUnavailability := 20, turnover := 0 }

/-! ## DORA classification (Delegated Regulation 2024/1772) -/

open EuLaw.Digital.DORA

def outage : DORA.Incident :=
  { criticalFunctions := true, clientsAffected := 12000, clientsTotal := 100000,
    costs := 150000 }

#guard outage.major
#guard outage.thresholdsMet = 2
-- One threshold only.
#guard !{ outage with costs := 100000 }.major
-- Exactly 10 % of clients is not "higher than 10 %".
#guard !{ outage with clientsAffected := 10000 }.clientsThreshold
-- No critical service affected.
#guard !{ outage with criticalFunctions := false }.major
-- Downtime of 2 hours 1 minute plus impact in two Member States.
#guard ({ criticalFunctions := true, downtime := 121, memberStates := 2 } : DORA.Incident).major
#guard !({ criticalFunctions := true, downtime := 120, memberStates := 2 } : DORA.Incident).major
-- Art. 9(5)(b): malicious access that may lead to data losses.
#guard ({ maliciousAccess := true, mayLoseData := true } : DORA.Incident).major
#guard !({ maliciousAccess := true } : DORA.Incident).major
#guard ({ occurrences := 2, sameRootCause := true, collectivelyMajor := true } : Recurring).major
#guard !({ occurrences := 2, sameRootCause := true, collectivelyMajor := true, exempt := true } :
  Recurring).major
#guard ({ couldAffect := true, highProbability := true, couldMeetCriteria := true } :
  CyberThreat).significant

/-! ## DORA time limits (Delegated Regulation 2025/301, Art. 5) -/

def insurer : DORA.Entity := { kind := .other }
def bank : DORA.Entity := { kind := .creditInstitution, nis2 := .essential }
def nis2Insurer : DORA.Entity := { kind := .other, nis2 := .important }

-- Aware Thursday 3 December 2026 at 09:10 (24 hours end Friday 10:00).
def aware : Nat := minuteOf ⟨2026, 12, 3⟩ 9 10

-- Classified at 11:20: 4 hours from 12:00, until 16:00.
#guard initialDeadline [] insurer aware (minuteOf ⟨2026, 12, 3⟩ 11 20) =
  minuteOf ⟨2026, 12, 3⟩ 16 0
-- Classified Friday 09:30, within the 24 hours: the 24 hours prevail, Friday 10:00.
#guard initialDeadline [] insurer aware (minuteOf ⟨2026, 12, 4⟩ 9 30) =
  minuteOf ⟨2026, 12, 4⟩ 10 0
-- Classified Saturday 08:15, after the 24 hours (Art. 5(2)): Saturday 13:00, moved to Monday
-- noon for the insurer (Art. 5(4)), not for the bank or a NIS2 entity (Art. 5(5)).
#guard initialDeadline [] bank aware (minuteOf ⟨2026, 12, 5⟩ 8 15) = minuteOf ⟨2026, 12, 5⟩ 13 0
#guard initialDeadline [] nis2Insurer aware (minuteOf ⟨2026, 12, 5⟩ 8 15) =
  minuteOf ⟨2026, 12, 5⟩ 13 0
#guard initialDeadline [] insurer aware (minuteOf ⟨2026, 12, 5⟩ 8 15) =
  minuteOf ⟨2026, 12, 7⟩ 12 0
#guard initialDeadline [] { insurer with authorityDecision := true } aware
  (minuteOf ⟨2026, 12, 5⟩ 8 15) = minuteOf ⟨2026, 12, 5⟩ 13 0

-- Intermediate report: initial notification Thursday 3 December 15:00; 72 hours from 16:00, until
-- Sunday 16:00; Monday noon for the insurer.
#guard intermediateDeadline [] bank (minuteOf ⟨2026, 12, 3⟩ 15 0) = minuteOf ⟨2026, 12, 6⟩ 16 0
#guard intermediateDeadline [] insurer (minuteOf ⟨2026, 12, 3⟩ 15 0) =
  minuteOf ⟨2026, 12, 7⟩ 12 0

-- Final report: intermediate 7 December 2026, end of Thursday 7 January 2027.
#guard finalDeadline [] bank (minuteOf ⟨2026, 12, 7⟩ 18 0) = minuteOf ⟨2027, 1, 8⟩ 0 0
-- Intermediate 9 December: Saturday 9 January 2027, so Monday noon, for the bank too.
#guard finalDeadline [] bank (minuteOf ⟨2026, 12, 9⟩ 18 0) = minuteOf ⟨2027, 1, 11⟩ 12 0
-- Intermediate 31 January 2027: no 31 February, last day Sunday 28 February, Monday 1 March noon.
#guard finalDeadline [] insurer (minuteOf ⟨2027, 1, 31⟩ 8 0) = minuteOf ⟨2027, 3, 1⟩ 12 0
-- Bank holiday: a time limit on Friday 25 December 2026 moves to Monday 28 December noon.
#guard intermediateDeadline [⟨2026, 12, 25⟩] insurer (minuteOf ⟨2026, 12, 22⟩ 9 30) =
  minuteOf ⟨2026, 12, 28⟩ 12 0
#guard intermediateDeadline [] insurer (minuteOf ⟨2026, 12, 22⟩ 9 30) =
  minuteOf ⟨2026, 12, 25⟩ 10 0

/-! ## Theorem instances -/

example : initialBase aware (minuteOf ⟨2026, 12, 4⟩ 9 30) ≤
    NIS2.earlyWarningDeadline { awareAt := aware } :=
  initial_le_nis2_earlyWarning _ _ (by decide)

example : classify { type := .trustServiceProvider true, size := micro } = .essential :=
  qualifiedTSP_essential _ rfl rfl rfl

end EuLaw.Digital.Tests
