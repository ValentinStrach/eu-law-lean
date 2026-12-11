import EuLawLean.Social.Whistleblowers

/-!
# Tests: Directive (EU) 2019/1937, protection of whistleblowers

Concrete cases checked at build time. The entities, persons and dates are invented
illustrations, not the law or practice of any Member State.
-/

namespace EuLaw.Social.WhistleblowersTests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Social.Whistleblowers

-- Art. 2: a breach of an Annex act on product safety is in scope; one in the same area of a
-- non-listed act is not; State aid breaches are in scope (Art. 2(1)(c)).
def productBreach : Breach := ⟨some .productSafety, true, false, false, false⟩
def nonListedBreach : Breach := ⟨some .productSafety, false, false, false, false⟩
def stateAidBreach : Breach := ⟨none, false, false, true, false⟩
def defenceBreach : Breach := ⟨some .publicProcurement, true, false, false, true⟩
#guard materialScope productBreach
#guard !materialScope nonListedBreach
#guard materialScope stateAidBreach
#guard !materialScope defenceBreach

-- Art. 4: former workers and applicants report; colleagues and relatives are only protected.
#guard reportingRole .formerWorker && reportingRole .applicant && reportingRole .trainee
#guard !reportingRole .colleague && chapterVIRole .colleague && chapterVIRole .relative
#guard !chapterVIRole .other

-- Art. 8: entities.
def smallShop : Entity := ⟨.privateSector, 49, false, false, 0, false, false⟩
def midFirm : Entity := ⟨.privateSector, 120, false, false, 0, false, false⟩
def bigFirm : Entity := ⟨.privateSector, 800, false, false, 0, false, false⟩
def smallBroker : Entity := ⟨.privateSector, 12, true, false, 0, false, false⟩
def chemicalSme : Entity := ⟨.privateSector, 30, false, false, 0, false, true⟩
def village : Entity := ⟨.publicSector, 60, false, true, 4000, true, false⟩
def town : Entity := ⟨.publicSector, 60, false, true, 25000, true, false⟩
def smallAgency : Entity := ⟨.publicSector, 20, false, false, 0, false, false⟩
#guard !requiredByDirective smallShop
#guard requiredByDirective midFirm && mayShareResources midFirm
#guard requiredByDirective bigFirm && !mayShareResources bigFirm
#guard requiredByDirective smallBroker
#guard !requiredByDirective chemicalSme && mustEstablish chemicalSme
#guard !requiredByDirective village
#guard requiredByDirective town
-- Art. 8(9): without the national exemption every public entity is bound.
#guard requiredByDirective smallAgency

-- Art. 26: a firm of 120 workers is bound from 17 December 2023, one of 800 from 2021.
#guard !mustEstablishOn midFirm ⟨2023, 6, 1⟩
#guard mustEstablishOn midFirm ⟨2023, 12, 17⟩
#guard mustEstablishOn bigFirm ⟨2022, 1, 10⟩
#guard mustEstablishOn smallBroker ⟨2022, 1, 10⟩

-- Art. 9(1)(b): a report received on Friday 3 October 2025 is acknowledged by Friday
-- 10 October 2025.
#guard Date.ofDays (ackDeadline [] ⟨2025, 10, 3⟩) == ⟨2025, 10, 10⟩
-- Received on Friday 19 December 2025: seven days end on Friday 26 December, a holiday, so the
-- acknowledgment is due on Monday 29 December.
#guard Date.ofDays (ackDeadline christmas2025 ⟨2025, 12, 19⟩) == ⟨2025, 12, 29⟩
-- Art. 9(1)(f): acknowledged on 6 October 2025, feedback by 6 January 2026.
#guard Date.ofDays (internalFeedbackDeadline [] ⟨2025, 10, 3⟩ (some ⟨2025, 10, 6⟩)) == ⟨2026, 1, 6⟩
-- No acknowledgment: three months from 10 October 2025, Saturday 10 January 2026, so Monday 12.
#guard Date.ofDays (internalFeedbackDeadline [] ⟨2025, 10, 3⟩ none) == ⟨2026, 1, 12⟩
-- Art. 11(2)(d): six months in a duly justified case.
#guard Date.ofDays (externalFeedbackDeadline [] ⟨2025, 3, 3⟩ (some ⟨2025, 3, 5⟩) true) == ⟨2025, 9, 5⟩
#guard Date.ofDays (externalFeedbackDeadline [] ⟨2025, 3, 3⟩ (some ⟨2025, 3, 5⟩) false) == ⟨2025, 6, 5⟩

-- Art. 15(1)(a): external report on 3 March 2025, acknowledged 5 March, no action.
def silentAuthority (on : Date) (six : Bool) : Disclosure :=
  ⟨some ⟨2025, 3, 3⟩, some ⟨2025, 3, 5⟩, six, false, on, false, false, false⟩
#guard disclosureProtected [] (silentAuthority ⟨2025, 6, 6⟩ false)
#guard !disclosureProtected [] (silentAuthority ⟨2025, 6, 5⟩ false)
#guard !disclosureProtected [] (silentAuthority ⟨2025, 7, 1⟩ true)
#guard disclosureProtected [] (silentAuthority ⟨2025, 9, 8⟩ true)
-- Action taken: no protection under point (a).
def actingAuthority : Disclosure :=
  ⟨some ⟨2025, 3, 3⟩, some ⟨2025, 3, 5⟩, false, true, ⟨2025, 9, 1⟩, false, false, false⟩
#guard !disclosureProtected [] actingAuthority
-- Art. 15(1)(b)(ii): risk that evidence is destroyed, no prior report needed.
def evidenceAtRisk : Disclosure := ⟨none, none, false, false, ⟨2025, 2, 1⟩, false, true, false⟩
#guard disclosureProtected [] evidenceAtRisk
-- Art. 15(2): direct press disclosure under a national regime falls outside Art. 15.
def pressCase : Disclosure := ⟨none, none, false, false, ⟨2025, 2, 1⟩, true, false, true⟩
#guard !disclosureProtected [] pressCase

-- Art. 6(1): reports.
def workerInternal : Report := ⟨.worker, true, true, true, false, .internal⟩
def applicantExternal : Report := ⟨.applicant, true, true, true, true, .external⟩
def customerReport : Report := ⟨.other, false, true, true, false, .external⟩
def baselessReport : Report := ⟨.worker, true, false, true, false, .internal⟩
def eppoReport : Report := ⟨.formerWorker, true, true, true, false, .unionBody⟩
#guard qualifiesForProtection [] workerInternal
#guard qualifiesForProtection [] applicantExternal
#guard !qualifiesForProtection [] customerReport
#guard !qualifiesForProtection [] baselessReport
#guard qualifiesForProtection [] eppoReport

-- Art. 21(5): dismissal after a report; the employer fails to prove justified grounds.
#guard retaliationFound true true false
#guard !retaliationFound true true true
#guard listedMeasures.contains .blacklisting && !listedMeasures.contains .otherDetriment

end EuLaw.Social.WhistleblowersTests
