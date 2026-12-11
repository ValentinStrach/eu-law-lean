import EuLawLean.Social.CollectiveRedundancies

/-!
# Tests: Directive 98/59/EC (collective redundancies)

Invented cases: a printing works closing a line, a call centre, a retail chain, a regional
ministry, a shipping company. Member State options are set explicitly where a case uses them;
they describe no particular Member State.
-/

namespace EuLaw.Social.CollectiveRedundanciesTests

open EuLaw.Time EuLaw.Social.CollectiveRedundancies

/-! ## Art. 1(1)(a)(i): threshold edges -/

-- 20 workers: outside option (i) whatever the number dismissed.
#guard !thresholdI 20 20
-- 21 to 99 workers: 10 dismissals.
#guard thresholdI 21 10
#guard !thresholdI 99 9
-- 100 to 299 workers: 10 %.
#guard thresholdI 100 10
#guard !thresholdI 101 10
#guard thresholdI 101 11
#guard !thresholdI 299 29
#guard thresholdI 299 30
-- 300 or more: 30.
#guard thresholdI 300 30
#guard !thresholdI 5000 29

/-! ## Art. 1(1)(a)(ii) -/

#guard thresholdII 25 20
#guard thresholdII 10000 20
#guard !thresholdII 25 19

/-! ## Art. 1(1), second subparagraph, and C-422/14 -/

-- Four redundancies proper and 20 voluntary departures pushed by the employer: the
-- assimilated terminations are not counted (C-422/14 point 2).
#guard countedNat 4 20 == 4
-- Five redundancies proper: the assimilated terminations are added.
#guard countedNat 5 20 == 25

/-- A printing works of 80 workers (70 permanent, 10 fixed-term): 8 dismissals, one significant
    unilateral pay cut, one early termination of a fixed-term contract, two fixed-term contracts
    expiring and three dismissals for misconduct, all in March 2026. -/
def printingWorks : Establishment := { id := 1, permanent := 70, fixedTerm := 10 }

/-- The terminations at the printing works (Art. 1(1)(a), C-392/13 and C-422/14). -/
def printingTerminations : List Termination :=
  List.replicate 8 ⟨1, ⟨2026, 3, 2⟩, .redundancy⟩ ++
    [⟨1, ⟨2026, 3, 9⟩, .unilateralChange⟩, ⟨1, ⟨2026, 3, 16⟩, .redundancy⟩,
     ⟨1, ⟨2026, 3, 20⟩, .fixedTermExpiry⟩, ⟨1, ⟨2026, 3, 20⟩, .fixedTermExpiry⟩,
     ⟨1, ⟨2026, 3, 23⟩, .individual⟩, ⟨1, ⟨2026, 3, 23⟩, .individual⟩,
     ⟨1, ⟨2026, 3, 23⟩, .individual⟩]

-- Fixed-term workers count among those normally employed (C-422/14 point 1).
#guard printingWorks.normallyEmployed == 80
-- 8 + 1 + 1 = 10 counted within 30 days: a collective redundancy under option (i).
#guard countList printingTerminations == 10
#guard collectiveAt .thirtyDays printingTerminations printingWorks
-- Without the unilateral pay cut, only 9: no collective redundancy.
#guard !collectiveAt .thirtyDays (printingTerminations.filter (·.kind != .unilateralChange))
  printingWorks
-- Under option (ii), 10 is below 20.
#guard !collectiveAt .ninetyDays printingTerminations printingWorks

/-- A call centre of 40 workers: 6 dismissals on 1 April, 6 more on 4 May (Art. 1(1)(a)). -/
def callCentre : Establishment := { id := 2, permanent := 40 }

/-- The call-centre dismissals: 33 days apart. -/
def callCentreDismissals : List Termination :=
  List.replicate 6 ⟨2, ⟨2026, 4, 1⟩, .redundancy⟩ ++ List.replicate 6 ⟨2, ⟨2026, 5, 4⟩, .redundancy⟩

-- No 30-day window holds 10 of them; the 90-day window holds 12, still below 20.
#guard !collectiveAt .thirtyDays callCentreDismissals callCentre
#guard !collectiveAt .ninetyDays callCentreDismissals callCentre

/-- Window boundary (Art. 1(1)(a)(i)): 5 dismissals on 1 March and 5 on 30 March, inside one
    30-day window. -/
def edgeIn : List Termination :=
  List.replicate 5 ⟨2, ⟨2026, 3, 1⟩, .redundancy⟩ ++ List.replicate 5 ⟨2, ⟨2026, 3, 30⟩, .redundancy⟩

/-- Window boundary (Art. 1(1)(a)(i)): 5 dismissals on 1 March and 5 on 31 March, 31 days. -/
def edgeOut : List Termination :=
  List.replicate 5 ⟨2, ⟨2026, 3, 1⟩, .redundancy⟩ ++ List.replicate 5 ⟨2, ⟨2026, 3, 31⟩, .redundancy⟩

#guard collectiveAt .thirtyDays edgeIn callCentre
#guard !collectiveAt .thirtyDays edgeOut callCentre

/-! ## Establishment against undertaking (C-80/14, C-392/13) -/

#guard !collective .ninetyDays stores storeDismissals
#guard collectiveUndertakingOnly .ninetyDays stores storeDismissals
#guard collective .thirtyDays rabalSites rabalDismissals
#guard !collectiveUndertakingOnly .thirtyDays rabalSites rabalDismissals

/-! ## Art. 1(2)(b) -/

/-- A regional ministry dismissing 10 of the 50 civil servants of one office (the other office
    has 450): excluded (Art. 1(2)(b)). -/
def ministry : Employer := { publicAdministration := true, establishments := rabalSites }
#guard !triggered .thirtyDays ministry rabalDismissals
#guard triggered .thirtyDays { ministry with publicAdministration := false } rabalDismissals

/-! ## Art. 2 -/

/-- Consultation without the selection criteria in writing (Art. 2(3)(b)(v)). -/
def noCriteria : Consultation := { writtenParticulars := { selectionCriteria := false } }
#guard !noCriteria.compliant
#guard ({} : Consultation).compliant
/-- The copy to the authority need not include the payment method (Art. 2(3), second
    subparagraph). -/
def copyWithoutPayment : Consultation := { copyToAuthority := { paymentMethod := false } }
#guard copyWithoutPayment.compliant
/-- Decision taken by the parent company, which withheld information: no defence (Art. 2(4)). -/
def parentDecided : Consultation :=
  { noCriteria with decidedByController := true, controllerWithheldInformation := true }
#guard !parentDecided.compliant

/-! ## Art. 3 -/

/-- A shipping company notifying the dismissal of a crew to its home State instead of the flag
    State (Art. 3(1), third subparagraph). -/
def crewNotice : Notification := { date := ⟨2026, 6, 1⟩, seagoingCrew := true }
#guard !crewNotice.compliant
/-- The same notification sent to the flag State's authority. -/
def crewNoticeFlag : Notification := { crewNotice with toFlagStateAuthority := true }
#guard crewNoticeFlag.compliant
/-- Judicial liquidation, notification only on request (Art. 3(1), second subparagraph). -/
def liquidationLaw : NationalLaw := { option := .thirtyDays, judicialNotifyOnRequest := true }
#guard !notificationRequired liquidationLaw true false
#guard notificationRequired liquidationLaw true true
#guard notificationRequired liquidationLaw false false

/-! ## Art. 4 -/

/-- A national law with option (i), a 30-day period, powers to reduce and to extend to 60 days. -/
def law : NationalLaw :=
  { option := .thirtyDays, authorityMayReduce := true, authorityMayExtend := true }

/-- Notification on 1 June 2026. -/
def notified : Date := ⟨2026, 6, 1⟩

-- The period ends on 1 July 2026; the redundancies may take effect from 2 July.
#guard Date.ofDays ((Reg1182_71.Period.days 30).lastDay notified) == ⟨2026, 7, 1⟩
#guard !mayTakeEffect law false notified .none ⟨2026, 7, 1⟩
#guard mayTakeEffect law false notified .none ⟨2026, 7, 2⟩
-- Reduced to 15 days: effect possible from 17 June.
#guard mayTakeEffect law false notified (.reduce 15) ⟨2026, 6, 17⟩
-- Extension to 75 days asked: capped at 60 (Art. 4(3), first subparagraph).
#guard periodDays law false notified (.extend 75 ⟨2026, 6, 20⟩) == 60
-- Employer informed on 2 July, after the initial period expired: no extension.
#guard periodDays law false notified (.extend 60 ⟨2026, 7, 2⟩) == 30
/-- Wider powers of extension (Art. 4(3), second subparagraph). -/
def widerLaw : NationalLaw := { law with widerExtension := true }
#guard periodDays widerLaw false notified (.extend 90 ⟨2026, 6, 20⟩) == 90
-- Without reduction power, a reduction request has no effect.
#guard periodDays { option := .thirtyDays } false notified (.reduce 10) == 30
/-- Art. 4(4): judicial termination exempted. -/
def exemptLaw : NationalLaw := { law with exemptJudicialTermination := true }
#guard periodDays exemptLaw true notified .none == 0
#guard periodDays exemptLaw false notified .none == 30
-- Art. 5: a 45-day national period is valid; a 20-day one is not.
#guard ({ option := .thirtyDays, initialDays := 45 } : NationalLaw).valid
#guard !({ option := .thirtyDays, initialDays := 20 } : NationalLaw).valid

/-! ## C-188/03 (Junk) -/

-- Notice given on 10 June, after consultation (ended 5 June) and notification (1 June).
#guard noticeMayBeGiven ⟨2026, 6, 5⟩ notified ⟨2026, 6, 10⟩
-- Notice given before consultation ended.
#guard !noticeMayBeGiven ⟨2026, 6, 15⟩ notified ⟨2026, 6, 10⟩

/-! ## Arts. 8 and 9 -/

#guard entryIntoForce == ⟨1998, 9, 1⟩
#guard repealed.length == 2

end EuLaw.Social.CollectiveRedundanciesTests
