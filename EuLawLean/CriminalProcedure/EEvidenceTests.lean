import EuLawLean.CriminalProcedure.EEvidence

/-!
# Regulation (EU) 2023/1543: tests

Worked cases for `EEvidence.lean`. The cases are invented and typical of the Regulation: a fraud
investigation needing messaging content, an IP address behind a threat, a fugitive serving a
sentence, a terrorist offence, and preservation of cloud data pending a production request.
Member States are numbers and all are taken as bound (the list of bound States is a parameter).
-/

namespace EuLaw.CriminalProcedure.EEvidenceTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.CriminalProcedure.EEvidence
open EuLaw.CriminalProcedure.InvestigationOrder (AnnexD)

/-! ## Dates (Arts. 25, 28, 31 to 34) -/

-- Art. 34(1): published 28 July 2023, in force 17 August 2023.
#guard entryIntoForce == ⟨2023, 8, 17⟩
-- Art. 34(2): applies from 18 August 2026.
#guard !applies ⟨2026, 8, 17⟩
#guard applies ⟨2026, 8, 18⟩
#guard statisticsDue 2026 == ⟨2027, 3, 31⟩
#guard commissionReportDue 0 == ⟨2028, 6, 30⟩
#guard evaluationDue == ⟨2029, 8, 18⟩
-- Art. 34(2), second subparagraph: with implementing acts adopted on 1 March 2026 (a
-- hypothetical date), the IT system is mandatory from 1 March 2027.
#guard itSystemMandatoryFrom ⟨2026, 3, 1⟩ == ⟨2027, 3, 1⟩
#guard !mustUseITSystem ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ true
#guard mustUseITSystem ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true
-- Art. 19(5): disruption of the system allows alternative means.
#guard !mustUseITSystem ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ false
-- Adopted by the Art. 25(3) deadline (hypothetically 1 August 2025): mandatory from
-- 18 August 2026 only, when the Regulation applies.
#guard !mustUseITSystem ⟨2025, 8, 1⟩ ⟨2026, 8, 10⟩ true
#guard mustUseITSystem ⟨2025, 8, 1⟩ ⟨2026, 8, 18⟩ true

/-! ## Scope (Arts. 2 and 3) -/

def euMessenger : UnionNexus := ⟨true, false, true, false⟩
def noUsers : UnionNexus := ⟨true, false, false, false⟩

#guard serviceInScope .interpersonal euMessenger
#guard serviceInScope (.storage true) euMessenger
-- Art. 3(3)(c)(ii): storage only incidental to the service.
#guard !serviceInScope (.storage false) euMessenger
-- Art. 3(3): financial services are excluded.
#guard !serviceInScope .financial euMessenger
-- Art. 3(4)(b): no establishment, no significant users, no targeting.
#guard !serviceInScope .interpersonal noUsers
-- Art. 3(1): the addressee must be in another Member State.
#guard crossBorder (fun _ => true) 1 2
#guard !crossBorder (fun _ => true) 1 1
#guard !crossBorder (fun s => s != 3) 1 3

/-! ## Issuing authorities (Art. 4) -/

def prosecutorSubscriber : Issuance := { kind := .production, category := .subscriber, issuer := .prosecutor }
def prosecutorContent : Issuance := { kind := .production, category := .content, issuer := .prosecutor }
def policeContentProsecutorValidated : Issuance := { kind := .production, category := .content, issuer := .investigatingAuthority, validator := some .prosecutor }
def policeContentJudgeValidated : Issuance := { kind := .production, category := .content, issuer := .investigatingAuthority, validator := some .investigatingJudge }
def policeIpEmergency : Issuance := { kind := .production, category := .identification, issuer := .investigatingAuthority, emergency := true, validationInTime := false, domesticWithoutValidation := true }
def policeTrafficEmergency : Issuance := { policeIpEmergency with category := .traffic }
def policePreservationEmergency : Issuance := { policeIpEmergency with kind := .preservation, category := .content }

-- Art. 4(1)(a): a prosecutor may issue alone for subscriber data.
#guard prosecutorSubscriber.lawful
-- Art. 4(2)(a): not for content data.
#guard !prosecutorContent.lawful
-- Art. 4(2)(b): validation by a prosecutor is not enough; by an investigating judge it is.
#guard !policeContentProsecutorValidated.lawful
#guard policeContentJudgeValidated.lawful
-- Art. 4(5): emergency issuing without validation for an IP address and for preservation.
#guard policeIpEmergency.lawful
#guard policePreservationEmergency.lawful
-- Art. 4(5): never for traffic data.
#guard !policeTrafficEmergency.lawful
-- Art. 4(5): if validation could be obtained in time, the exception does not apply.
#guard !({ policeIpEmergency with validationInTime := true } : Issuance).lawful
-- Art. 4(5): ex post validation within 48 hours; issued at 14:20 (minute 860 of day 0), due
-- from 15:00 two days later.
#guard exPostValidationDue 860 == 2 * 1440 + 15 * 60
#guard mustWithdrawAndDelete policeIpEmergency false
#guard !mustWithdrawAndDelete policeIpEmergency true

/-! ## Offences and purposes (Arts. 2(2), 5(3), 5(4)) -/

def fraud5y : Offence := { maxSentenceMonths := 60 }
def theft2y : Offence := { maxSentenceMonths := 24 }
-- Art. 5(4)(b)(ii): Art. 5 of Directive 2011/93 (child sexual abuse material).
def csamOnline : Offence := { maxSentenceMonths := 24, listed := some (.childSexualAbuse 5), byInformationSystem := true }
def csamOffline : Offence := { csamOnline with byInformationSystem := false }
-- Art. 5(4)(c): Art. 14 of Directive 2017/541 (aiding, abetting, inciting, attempting).
def terrorism14 : Offence := { maxSentenceMonths := 24, listed := some (.terrorism 14) }
def terrorism13 : Offence := { maxSentenceMonths := 24, listed := some (.terrorism 13) }

#guard fraud5y.serious
#guard !theft2y.serious
#guard csamOnline.serious
#guard !csamOffline.serious
#guard terrorism14.serious
#guard !terrorism13.serious
-- Art. 5(4)(b)(iii): Art. 9 of Directive 2013/40 is outside Arts. 3 to 8.
#guard !({ maxSentenceMonths := 24, listed := some (.informationSystems 9), byInformationSystem := true } : Offence).serious

-- Art. 2(2): fugitive with a six-month sentence, not in absentia, absconded.
def fugitiveTheft : Purpose := .sentenceExecution theft2y 6 false true
def fugitiveFraud : Purpose := .sentenceExecution fraud5y 6 false true
#guard purposeAllows .subscriber fugitiveTheft
#guard !purposeAllows .content fugitiveTheft
-- Art. 5(4)(d): execution of a sentence for an offence of point (a).
#guard purposeAllows .traffic fugitiveFraud
-- Art. 2(2): three months, or in absentia, is outside.
#guard !purposeAllows .subscriber (.sentenceExecution fraud5y 3 false true)
#guard !purposeAllows .subscriber (.sentenceExecution fraud5y 12 true true)

/-! ## Production and preservation conditions (Arts. 5 and 6) -/

def contentFraud : ProductionFacts := { purpose := .proceedings fraud5y }
#guard productionAllowed .content contentFraud
-- Art. 5(2): not available in a similar domestic case.
#guard !productionAllowed .content { contentFraud with domesticallyAvailable := false }
-- Art. 5(8): data of a public authority of another Member State.
#guard !productionAllowed .content { contentFraud with publicAuthorityInfrastructure := true }
-- Art. 5(9): a lawyer's cloud, lawyer resident abroad, no waiver; subscriber data unaffected.
def lawyerCloud : ProductionFacts := { contentFraud with privilegedInfrastructure := true }
#guard !productionAllowed .content lawyerCloud
#guard productionAllowed .content { lawyerCloud with privilegeWaived := true }
#guard productionAllowed .subscriber lawyerCloud
-- Art. 5(10): protected by press freedom rules of the enforcing State.
#guard !productionAllowed .content { contentFraud with protectedInEnforcingState := true }
-- Art. 5(6): processor only by exception.
#guard mayAddress .controller false false
#guard !mayAddress .processor false false
#guard mayAddress .processor true false
-- Art. 6(3): preservation for a minor offence is possible.
#guard preservationAllowed { purpose := .proceedings theft2y }
#guard !preservationAllowed { purpose := .proceedings theft2y, domesticallyAvailable := false }
#guard preservationAllowed { purpose := fugitiveTheft }

/-! ## Notification and certificates (Arts. 7 to 9) -/

-- Art. 8(2): content data, offence in the issuing State, suspect resident there: no notification.
#guard !notificationRequired .production .content true true
#guard notificationRequired .production .content true false
#guard !notificationRequired .production .identification false false
#guard !notificationRequired .preservation .content false false
#guard suspensive true false
#guard !suspensive true true
#guard (epocItems false).length == 8
#guard (epocItems true).length == 10
#guard anyEstablishmentAllowed true false
#guard !anyEstablishmentAllowed false false

/-! ## Time limits (Arts. 10 to 12) -/

-- EPOC received on Monday 7 September 2026 at 10:30.
def rcv : Moment := ⟨⟨2026, 9, 7⟩, 630⟩
def rcvDay : Nat := (⟨2026, 9, 7⟩ : Date).toDays
def day17 : Nat := (⟨2026, 9, 17⟩ : Date).toDays

-- Art. 10(3): within 10 days, that is by the end of Thursday 17 September 2026.
#guard periodEnd [] rcv.date (.days 10) == day17
#guard productionDeadline [] rcv false == (day17 + 1) * 1440
#guard transmissionOnTime [] rcv false false none ((day17 + 1) * 1440 - 1)
#guard !transmissionOnTime [] rcv false false none ((day17 + 1) * 1440)
-- Art. 10(4): emergency, 8 hours: by 19:00 the same day (the hour of receipt does not count).
#guard productionDeadline [] rcv true == rcvDay * 1440 + 19 * 60
#guard transmissionOnTime [] rcv true true none (rcvDay * 1440 + 18 * 60 + 59)
#guard !transmissionOnTime [] rcv true true none (rcvDay * 1440 + 19 * 60)
-- Art. 10(2): notified, no confirmation: transmission at the end of the 10-day period, not before.
#guard !transmissionOnTime [] rcv true false none (rcvDay * 1440 + 700)
#guard transmissionOnTime [] rcv true false none ((day17 + 1) * 1440)
-- Art. 10(2): confirmation by the enforcing authority on day 3 allows earlier transmission.
#guard transmissionOnTime [] rcv true false (some ((rcvDay + 3) * 1440)) ((rcvDay + 3) * 1440 + 60)
-- Art. 12(1): the enforcing authority has the same 10 days; in emergencies 96 hours, until
-- Friday 11 September 2026 at 11:00.
#guard refusalDeadline [] rcv false == (day17 + 1) * 1440
#guard refusalDeadline [] rcv true == (rcvDay + 4) * 1440 + 11 * 60
-- Reg 1182/71 Art. 3(4): received Wednesday 9 September, the tenth day is Saturday 19 September,
-- so the period ends on Monday 21 September 2026.
#guard periodEnd [] ⟨2026, 9, 9⟩ (.days 10) == (⟨2026, 9, 21⟩ : Date).toDays
-- Art. 10(6): five days to clarify.
#guard clarificationDue [] ⟨2026, 9, 7⟩ == (⟨2026, 9, 14⟩ : Date).toDays
#guard suspendsObligations .incomplete
#guard !suspendsObligations .other

-- Art. 11(1): EPOC-PR received Thursday 1 October 2026: 60 days to Monday 30 November 2026;
-- with the extension, 90 days to Wednesday 30 December 2026.
def prRcv : Date := ⟨2026, 10, 1⟩
#guard preservationEnd [] prRcv false == (⟨2026, 11, 30⟩ : Date).toDays
#guard preservationEnd [] prRcv true == (⟨2026, 12, 30⟩ : Date).toDays
#guard preservationUntil [] prRcv none none == some (⟨2026, 11, 30⟩ : Date).toDays
#guard preservationUntil [] prRcv (some ⟨2026, 11, 20⟩) none == some (⟨2026, 12, 30⟩ : Date).toDays
-- Art. 11(1): an extension sent after the 60 days does not count.
#guard preservationUntil [] prRcv (some ⟨2026, 12, 2⟩) none == some (⟨2026, 11, 30⟩ : Date).toDays
-- Art. 11(2): confirmation of a production request within the period: open-ended.
#guard preservationUntil [] prRcv none (some ⟨2026, 11, 25⟩) == none
#guard preservationUntil [] prRcv none (some ⟨2026, 12, 1⟩) == some (⟨2026, 11, 30⟩ : Date).toDays
-- Art. 11(5): no reaction within five days exempts the provider.
#guard exemptForNoClarification [] ⟨2026, 10, 1⟩ none
#guard !exemptForNoClarification [] ⟨2026, 10, 1⟩ (some ⟨2026, 10, 5⟩)
#guard exemptForNoClarification [] ⟨2026, 10, 1⟩ (some ⟨2026, 10, 9⟩)

/-! ## Grounds for refusal (Art. 12) -/

-- Fraud (Annex IV point 8) punishable by five years, not an offence in the enforcing State.
def annexFraud : Offence := { maxSentenceMonths := 60, annexIV := some .fraud, offenceInEnforcingState := false }
def annexSwindling2y : Offence := { maxSentenceMonths := 24, annexIV := some .swindling, offenceInEnforcingState := false }
#guard !doubleCriminalityAvailable annexFraud
#guard doubleCriminalityAvailable annexSwindling2y
#guard !doubleCriminalityAvailable fraud5y
#guard refusalGroundAvailable true { offence := annexSwindling2y } .doubleCriminality
#guard !refusalGroundAvailable false { offence := annexSwindling2y } .doubleCriminality
#guard refusalGroundAvailable true { offence := fraud5y, neBisInIdem := true } .neBisInIdem
#guard mayRaiseAfterConsultation true false
#guard !mayRaiseAfterConsultation true true
#guard dataUse .all == .blocked
#guard dataUse .conditions == .underConditions

/-! ## Penalties and enforcement (Arts. 15 and 16) -/

-- Art. 15(1): turnover of EUR 1 billion, ceiling EUR 20 million.
#guard maxPenalty 100000000000 == 2000000000
#guard !liableToUsers true true
-- Art. 16(2): received Friday 2 October 2026, five working days to Friday 9 October 2026.
#guard recognitionDue [] ⟨2026, 10, 2⟩ == (⟨2026, 10, 9⟩ : Date).toDays
def enfContentTheft : EnforcementFacts := { issuance := policeContentJudgeValidated, offence := theft2y }
#guard enforcementGroundAvailable enfContentTheft .offenceNotInArt5_4
#guard !recognised enfContentTheft
#guard recognised { enfContentTheft with offence := fraud5y }
-- Art. 16(5): a preservation order for theft is enforced.
#guard recognised { issuance := policePreservationEmergency, offence := theft2y }
#guard !recognised { issuance := policeTrafficEmergency, offence := fraud5y }
#guard penaltyDue true false

/-! ## Conflicting obligations (Art. 17) -/

#guard ObjectionBasis.admissible .thirdCountryObligation
#guard !ObjectionBasis.admissible .storageLocationOnly
-- Art. 17(9): with a national rule counting calendar days.
#guard objectionTimely (fun d n => d.toDays + n) ⟨2026, 9, 7⟩ ⟨2026, 9, 17⟩
#guard !objectionTimely (fun d n => d.toDays + n) ⟨2026, 9, 7⟩ ⟨2026, 9, 18⟩
#guard courtReview true true true == .lift
#guard courtReview true false true == .uphold
#guard courtReview true true false == .uphold

end EuLaw.CriminalProcedure.EEvidenceTests
