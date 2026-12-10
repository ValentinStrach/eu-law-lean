import EuLawLean.Tax.ExciseCooperation

/-!
# Regulation (EU) No 389/2012: tests

Illustrative cases; dates are real calendar dates, holidays as stated (none unless given).
-/

namespace EuLaw.Tax.ExciseCooperationTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Tax.ExciseCooperation

/-- Day number of a date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-! ## Key dates (Arts. 37, 39) -/

-- Published 8 May 2012, in force 28 May 2012, applicable 1 July 2012.
#guard entryIntoForce == ⟨2012, 5, 28⟩
#guard entryIntoForce < applicationDate
-- Art. 37: five-yearly reports; the third is due on 28 May 2027.
#guard reportDate 1 == ⟨2017, 5, 28⟩
#guard reportDate 3 == ⟨2027, 5, 28⟩
#guard !afterReform ⟨2023, 2, 12⟩ && afterReform ⟨2023, 2, 13⟩

/-! ## Time limits (Arts. 6(3), 11, 13(3), 14(4)) -/

-- Received Monday 12 January 2026: three months end Sunday 12 April, moved to Monday 13 April.
#guard replyDeadline [] { receipt := ⟨2026, 1, 12⟩ } == day 2026 4 13
-- Already held: one month, Thursday 12 February 2026.
#guard replyDeadline [] { receipt := ⟨2026, 1, 12⟩, alreadyHeld := true } == day 2026 2 12
-- Art. 11(3): the delay notice is due on the same day as a held-information reply.
#guard delayNoticeDeadline [] { receipt := ⟨2026, 1, 12⟩ } == day 2026 2 12
-- Art. 11(2): an agreed period of six weeks prevails.
#guard replyDeadline [] { receipt := ⟨2026, 1, 12⟩, agreedPeriod := some (.weeks 6) } ==
  day 2026 2 23
-- Art. 6(3): received 2 March 2026, forwarded only on 20 March: the period runs from 9 March.
#guard replyDeadline [] { receipt := ⟨2026, 3, 2⟩, forwarded := some ⟨2026, 3, 20⟩ } ==
  day 2026 6 9
-- Forwarded promptly on 4 March: runs from 4 March.
#guard replyDeadline [] { receipt := ⟨2026, 3, 2⟩, forwarded := some ⟨2026, 3, 4⟩ } ==
  day 2026 6 4
-- Held information requested 25 November 2026: 25 December is a holiday (Friday), then the
-- weekend: due Monday 28 December.
#guard replyDeadline [⟨2026, 12, 25⟩] { receipt := ⟨2026, 11, 25⟩, alreadyHeld := true } ==
  day 2026 12 28
-- Art. 13(3): proposal received Saturday 31 January 2026: one month ends Saturday 28 February,
-- answer due Monday 2 March.
#guard proposalAnswerDeadline [] ⟨2026, 1, 31⟩ == day 2026 3 2
#guard inabilityNoticeDeadline [] ⟨2026, 6, 15⟩ == day 2026 7 15
#guard enquiryOutcome false == .declinedWithReasons

/-! ## Forms, presence, simultaneous controls, notification -/

#guard form true false == .maad
#guard form false false == .fallbackMaad
#guard form false true == .fallbackMaad
#guard form true true == .otherMeansWithExplanation
#guard mustProvideOriginals true false == false
#guard mayAskQuestions ⟨true, true, true⟩
#guard !mayAskQuestions ⟨true, true, false⟩
#guard !mayBePresent ⟨true, false, true⟩
#guard !mayExerciseInspectionPowers ⟨true, true, true⟩

def fullProposal : Proposal := ⟨true, true, true, true⟩
#guard SimultaneousControl.lawful ⟨3, true, true, fullProposal⟩
-- One Member State alone is not a simultaneous control.
#guard !SimultaneousControl.lawful ⟨1, true, true, fullProposal⟩
-- Persons not individually identified (Art. 13(2)(b)).
#guard !SimultaneousControl.lawful ⟨2, true, true, { fullProposal with personsIdentified := false }⟩

#guard NotificationRequest.admissible ⟨true, false, true, true, false⟩
-- The requesting State could notify itself without difficulty.
#guard !NotificationRequest.admissible ⟨false, false, true, true, false⟩
-- Recovery documents go under Directive 2010/24 (Art. 14(6)).
#guard !NotificationRequest.admissible ⟨true, false, true, true, true⟩

/-! ## Exchange without request (Arts. 15, 16) -/

/-- Excise goods released for consumption, destroyed during a B2B movement. -/
def destroyedReleased : Situation :=
  { irregularityInOtherState := false, irregularityWithRepercussions := false,
    fraudRiskInOtherState := false, destructionOrLoss := true, underSuspension := false,
    exceptionalEventDuringMovement := false, otherwiseUseful := true }

-- Before Reg 2023/246 only spontaneous exchange; since 13 February 2023 mandatory (point (d)).
#guard exchange ⟨2022, 6, 1⟩ destroyedReleased == .optionalSpontaneous
#guard exchange ⟨2026, 6, 1⟩ destroyedReleased == .mandatoryAutomatic
#guard mandatoryCases ⟨2026, 6, 1⟩ destroyedReleased == [.d]
-- Under suspension it was always mandatory.
#guard exchange ⟨2022, 6, 1⟩ { destroyedReleased with underSuspension := true } == .mandatoryAutomatic
#guard exchange ⟨2026, 6, 1⟩
  { destroyedReleased with destructionOrLoss := false, otherwiseUseful := false } == .none
#guard mandatoryCases ⟨2026, 6, 1⟩
  { destroyedReleased with fraudRiskInOtherState := true, exceptionalEventDuringMovement := true }
  == [.c, .d, .e]

/-! ## Registers and SEED (Arts. 19 to 21) -/

#guard !Category.certifiedConsignor.registeredOn ⟨2022, 12, 31⟩
#guard Category.certifiedConsignor.registeredOn ⟨2026, 12, 10⟩
#guard Category.authorisedWarehousekeeper.registeredOn ⟨2012, 7, 1⟩
#guard (requiredFields ⟨2026, 12, 10⟩ (.operator { cat := .certifiedConsignor, occasional := true })).contains .occasionalConsignor
#guard !(requiredFields ⟨2026, 12, 10⟩ (.operator { cat := .certifiedConsignor })).contains .occasionalConsignor
#guard (requiredFields ⟨2026, 12, 10⟩ (.operator { cat := .registeredConsignee, wine := true })) ==
  [.exciseNumber, .nameAndAddress, .productCategory, .contactOffice, .validityDates,
   .directDelivery, .wineAuth]
#guard (requiredFields ⟨2022, 1, 1⟩ (.operator { cat := .registeredConsignee, temporary := true })).length == 6
#guard (requiredFields ⟨2026, 1, 1⟩ .taxWarehouse).contains .warehousekeepers
-- A distance seller of released goods: in SEED only since the 2023 reform.
#guard !inCentralRegister ⟨2022, 1, 1⟩ false true
#guard inCentralRegister ⟨2026, 1, 1⟩ false true
#guard mayCheckValidity ⟨2015, 1, 1⟩ true false
-- Art. 21: a movement begun in 2020 must be kept to 31 December 2025.
#guard !mayErase 2020 false ⟨2025, 12, 31⟩
#guard mayErase 2020 false ⟨2026, 1, 1⟩
#guard mayErase 2011 true ⟨2015, 1, 1⟩
#guard !mayErase 2011 false ⟨2015, 1, 1⟩

/-! ## Refusals, expenses, use, statistics (Arts. 25 to 34) -/

#guard !mayRefuse {}
#guard grounds { commercialSecret := true } == [.secret]
-- Art. 25(6): information held by a bank is not by itself a ground.
#guard !mayRefuse { heldByBankOrFiduciary := true }
#guard grounds { usualSourcesExhausted := false, requesterReciprocates := false } ==
  [.sourcesNotExhausted, .noReciprocity]
#guard mayRefuse { consignorNotExhausted := true }
#guard (refusalStatistics [.secret, .secret, .publicPolicy]).lookup .secret == some 2
#guard ((refusalStatistics [.secret, .secret, .publicPolicy]).map Prod.snd).sum == 3
#guard reimbursable .expertFees && !reimbursable .other
#guard permittedUse .riskAnalysis false false
#guard !permittedUse .other false true
#guard mayForwardToOtherState true true false == false
#guard mayForwardToOtherState true false false
#guard !mayCommunicateToThirdCountry true false
#guard StatCommunication.compliant ⟨[.experience, .fraudMethods], false⟩
#guard !StatCommunication.compliant ⟨[.experience, .fraudMethods, .otherInformation], true⟩
#guard !StatCommunication.compliant ⟨[.experience], false⟩
#guard !StatItem.otherInformation.mandatory
#guard translationRequired false == false

/-! ## Correlation table -/

#guard correlation.lookup 3 == some [3, 4, 5, 6]
#guard correlation.lookup 23 == some []
#guard newArticles == [24, 26, 36]

end EuLaw.Tax.ExciseCooperationTests
