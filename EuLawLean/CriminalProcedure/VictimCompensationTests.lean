import EuLawLean.CriminalProcedure.VictimCompensation

/-!
# Directive 2004/80/EC: tests

Worked cases for `VictimCompensation.lean`. Member States are written as ISO codes (`String`).
The cases are invented and typical of the Directive: a German tourist assaulted in Italy, an
Italian resident assaulted in Italy, and a hearing by video conference.
-/

namespace EuLaw.CriminalProcedure.VictimCompensationTests

open EuLaw.Time EuLaw.CriminalProcedure.VictimCompensation

/-! ## Dates (Arts. 13, 14, 18 to 20) -/

-- Art. 20: published 6 August 2004, in force 26 August 2004.
#guard entryIntoForce == ⟨2004, 8, 26⟩
-- Art. 18(1): Art. 12(2) due from 1 July 2005, the rest from 1 January 2006.
#guard due .nationalScheme ⟨2005, 7, 1⟩
#guard !due .rest ⟨2005, 7, 1⟩
#guard due .rest ⟨2006, 1, 1⟩
#guard !due .nationalScheme ⟨2005, 6, 30⟩
-- Art. 18(2): with the option used, a crime of 30 June 2005 is outside, 1 July 2005 inside.
#guard !temporallyCovered true ⟨2005, 6, 30⟩
#guard temporallyCovered true ⟨2005, 7, 1⟩
#guard temporallyCovered false ⟨2004, 1, 1⟩

/-! ## Arts. 1 and 2: a German resident assaulted in Rome -/

/-- Art. 1: a violent intentional crime in Italy against a person resident in Germany. -/
def touristCase : Case String := ⟨"IT", "DE", true⟩

/-- Art. 1, counterexample: the same crime against a person resident in Italy. -/
def domesticCase : Case String := ⟨"IT", "IT", true⟩

/-- Art. 1, counterexample: a non-violent crime (fraud) in Italy against a German resident. -/
def fraudCase : Case String := ⟨"IT", "DE", false⟩

#guard crossBorder touristCase
#guard !crossBorder domesticCase
#guard !crossBorder fraudCase
#guard channelAvailable touristCase .viaAssisting
#guard channelAvailable touristCase .direct
#guard !channelAvailable domesticCase .viaAssisting
#guard channelAvailable domesticCase .direct
#guard !channelAvailable fraudCase .direct
#guard route fraudCase false none .viaAssisting == none

-- Art. 2 and Art. 3(2): Italian deciding authority, German assisting authority, Italy pays.
#guard decidingAuthority touristCase == ⟨"IT", .deciding⟩
#guard assistingAuthority touristCase == ⟨"DE", .assisting⟩
#guard payingState touristCase == "IT"
#guard firstAuthority touristCase .viaAssisting == ⟨"DE", .assisting⟩
#guard firstAuthority touristCase .direct == ⟨"IT", .deciding⟩

/-! ## Arts. 6 to 10: the route through the assisting authority -/

#guard procedure touristCase false none .viaAssisting ==
  [.submitted ⟨"DE", .assisting⟩, .transmitted ⟨"DE", .assisting⟩ ⟨"IT", .deciding⟩, .receiptInfoSent ⟨"IT", .deciding⟩ (some ⟨"DE", .assisting⟩), .decided ⟨"IT", .deciding⟩, .decisionSent ⟨"IT", .deciding⟩ (some ⟨"DE", .assisting⟩), .paid "IT"]
-- Arts. 8 and 9(1)(b): supplementary information and a hearing report add two transmissions.
#guard (procedure touristCase true (some .byAssisting) .viaAssisting).length == 8
#guard ((procedure touristCase true (some .byAssisting) .viaAssisting).filter (fun e => e == .transmitted ⟨"DE", .assisting⟩ ⟨"IT", .deciding⟩)).length == 3
-- Art. 9(1)(a): a video hearing by the deciding authority adds no transmission.
#guard (procedure touristCase false (some .directByDeciding) .viaAssisting).length == 6
-- Direct route: submission, decision and payment only.
#guard procedure domesticCase false none .direct == [.submitted ⟨"IT", .deciding⟩, .decided ⟨"IT", .deciding⟩, .paid "IT"]
#guard (procedure touristCase true (some .byAssisting) .viaAssisting).countP Event.isDecision == 1

/-! ## Art. 9: hearings -/

#guard hearingAllowed true true false .directByDeciding
#guard !hearingAllowed false true false .directByDeciding
#guard !hearingAllowed true false false .directByDeciding
#guard !hearingAllowed true true true .directByDeciding
#guard hearingAllowed false false false .byAssisting
#guard hearingConductedBy touristCase .byAssisting == ⟨"DE", .assisting⟩
#guard hearingConductedBy touristCase .directByDeciding == ⟨"IT", .deciding⟩

/-! ## Arts. 5, 6, 8 and 11: the assisting authority -/

/-- Arts. 5, 6, 8 and 11: a German assisting authority that does everything right. -/
def goodAssistance : AssistingConduct :=
  ⟨true, true, true, false, true, true, true, true, false, false, false⟩

/-- Art. 11(2), counterexample: the same authority charging the applicant a fee. -/
def feeCharged : AssistingConduct := { goodAssistance with chargedApplicant := true }

/-- Art. 5(3), counterexample: the same authority assessing the merits. -/
def assessedMerits : AssistingConduct := { goodAssistance with assessed := true }

#guard goodAssistance.compliant
#guard !feeCharged.compliant
#guard !assessedMerits.compliant
#guard !({ goodAssistance with standardForm := false } : AssistingConduct).compliant
#guard ({ goodAssistance with guidanceRequested := false, guidanceGiven := false } : AssistingConduct).compliant

-- Art. 11(1): German application sent to Italy needs Italian or an accepted language.
#guard languageOk .application ⟨true, false, true, false⟩
#guard languageOk .application ⟨false, true, true, false⟩
#guard !languageOk .application ⟨false, false, true, false⟩
#guard !languageOk .application ⟨true, true, false, false⟩
-- Art. 11(1)(i) and (ii): exceptions for the full decision and the hearing report.
#guard languageOk .decisionFullText ⟨false, false, false, false⟩
#guard languageOk .hearingReport ⟨false, false, true, true⟩
#guard !languageOk .hearingReport ⟨true, true, false, true⟩

/-! ## Art. 7: receipt information -/

#guard receiptItemsOwed true == [.contact, .acknowledgement, .approximateTime]
#guard receiptCompliant true [.contact, .acknowledgement, .approximateTime] [.approximateTime, .acknowledgement, .contact] true
#guard !receiptCompliant true [.contact, .acknowledgement] [.contact, .acknowledgement, .approximateTime] true
#guard !receiptCompliant false [.contact, .acknowledgement] [.contact] true
#guard !receiptCompliant false [.contact, .acknowledgement] [.contact, .acknowledgement] false

/-! ## Art. 12: national schemes and the case law -/

#guard schemeState touristCase == "IT"
#guard schemeMustCover domesticCase
#guard !baselineScheme.precluded
-- C-601/14: a scheme covering only some violent intentional crimes.
#guard ({ baselineScheme with allViolentIntentionalCrimes := false } : Scheme).defects == [.crimesExcluded]
-- C-129/19: a scheme for cross-border victims only, and a flat rate ignoring seriousness.
#guard ({ baselineScheme with residents := false } : Scheme).precluded
#guard ({ baselineScheme with accountsForSeriousness := false } : Scheme).defects == [.seriousnessIgnored]
-- C-126/23: parents only in the absence of spouse and children.
#guard ({ baselineScheme with relativesHierarchy := true } : Scheme).precluded
-- C-284/24: no pain and suffering; complete reparation is not required.
#guard ({ baselineScheme with excludesPainAndSuffering := true } : Scheme).defects == [.painAndSufferingExcluded]
#guard !({ baselineScheme with completeReparation := true } : Scheme).precluded

/-! ## Arts. 13 and 17 -/

#guard commissionInfoCompliant ⟨2005, 6, 30⟩ commissionInfoItems
#guard !commissionInfoCompliant ⟨2005, 7, 2⟩ commissionInfoItems
#guard !commissionInfoCompliant ⟨2005, 6, 1⟩ [.authorities, .languages]
-- Art. 17(b): Germany may add its own scheme for crimes abroad; Italy always pays.
#guard compensatingStates touristCase false == ["IT"]
#guard compensatingStates touristCase true == ["IT", "DE"]
#guard compensatingStates domesticCase true == ["IT"]

end EuLaw.CriminalProcedure.VictimCompensationTests
