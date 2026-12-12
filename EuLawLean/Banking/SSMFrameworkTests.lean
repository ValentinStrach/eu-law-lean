import EuLawLean.Banking.SSMFramework

/-!
# Regulation (EU) No 468/2014 (SSM Framework Regulation): tests

Invented institutions and figures, amounts in whole euros. A large universal bank, a bank in a
small economy, a cross-border group, a bank receiving ESM assistance, a small third-largest
bank. The ECB holiday list is illustrative (24, 25, 26 and 31 December 2026, 1 January 2027).
-/

namespace EuLaw.Banking.SSMFrameworkTests

open EuLaw.Time EuLaw.Banking.SSMFramework
open EuLaw.Banking.SSM (Authority)

def hol : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

def dn (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-! ## Significance (Arts. 39 to 72) -/

def base : Facts :=
  { totalAssets := 0, gdp := 1000000000000, totalLiabilities := 0, crossBorderAssets := 0,
    crossBorderLiabilities := 0, otherStatesWithBankSubsidiaries := 0,
    ecbCrossBorderDecision := false, ecbEconomicImportance := false, esmAssistance := false,
    rankBySize := 0, particularCircumstances := false, takeover := false }

def bigBank : Facts := { base with totalAssets := 45000000000 }
def smallEconomyBank : Facts := { base with totalAssets := 5500000000, gdp := 20000000000 }
def tinyBank : Facts := { base with totalAssets := 4000000000, gdp := 15000000000 }
def crossBorderGroup : Facts :=
  { base with totalAssets := 12000000000, totalLiabilities := 11000000000,
              crossBorderAssets := 3000000000, otherStatesWithBankSubsidiaries := 3,
              ecbCrossBorderDecision := true }
def esmBank : Facts := { base with totalAssets := 2000000000, esmAssistance := true,
                                   particularCircumstances := true }
def thirdLargest : Facts := { base with totalAssets := 2000000000, rankBySize := 3 }

-- Art. 50(2): "exceeds EUR 30 billion", so exactly 30 billion is not enough.
#guard !sizeMet { base with totalAssets := 30000000000 }
#guard sizeMet { base with totalAssets := 30000000001 }
#guard basis bigBank == some .size
#guard status bigBank == .significant
-- Art. 56: 5.5 billion is 27.5 % of a 20 billion GDP and at least 5 billion.
#guard basis smallEconomyBank == some .economicImportance
#guard status smallEconomyBank == .significant
-- Art. 56: 26.7 % of GDP, but below EUR 5 billion.
#guard !nationalImportanceMet tinyBank
#guard status tinyBank == .lessSignificant
-- Art. 56: exactly 20 % of GDP and exactly 5 billion qualify ("≥").
#guard nationalImportanceMet { base with totalAssets := 5000000000, gdp := 25000000000 }
#guard !nationalImportanceMet { base with totalAssets := 5000000000, gdp := 25000000001 }
-- Art. 59: 25 % cross-border assets, three other Member States, above 5 billion.
#guard crossBorderEligible crossBorderGroup
#guard basis crossBorderGroup == some .crossBorder
#guard !crossBorderMet { crossBorderGroup with ecbCrossBorderDecision := false }
#guard !crossBorderEligible { crossBorderGroup with otherStatesWithBankSubsidiaries := 1 }
#guard !crossBorderEligible { crossBorderGroup with crossBorderAssets := 2400000000 }
#guard crossBorderEligible { crossBorderGroup with crossBorderAssets := 0, crossBorderLiabilities := 2300000000 }
#guard !crossBorderEligible { crossBorderGroup with totalAssets := 5000000000, crossBorderAssets := 2000000000 }
-- Arts. 61 to 64: ESM assistance is not displaced by particular circumstances.
#guard status esmBank == .significant
#guard basis esmBank == some .directAssistance
-- Arts. 65 and 70 (C-450/17 P): particular circumstances displace size and top three.
#guard status { bigBank with particularCircumstances := true } == .lessSignificant
#guard status thirdLargest == .significant
#guard status { thirdLargest with particularCircumstances := true } == .lessSignificant
-- Art. 39(5): an ECB take-over counts as significant.
#guard status { tinyBank with takeover := true } == .significant
-- Art. 40(2): group-level criteria reach every member; Art. 64 ESM reaches the whole group.
#guard groupMemberSignificant bigBank [tinyBank]
#guard groupMemberSignificant tinyBank [tinyBank, esmBank]
#guard groupMemberSignificant tinyBank [tinyBank, thirdLargest]
#guard !groupMemberSignificant tinyBank [tinyBank]
-- Art. 41: three branches in Germany and one in France are two supervised entities.
#guard (branchEntities ["DE", "DE", "FR", "DE"]).length == 2
-- Art. 65: rank by size; ties share a rank.
#guard isTopThree [80, 50, 20, 10] 30
#guard !isTopThree [80, 50, 40, 10] 30
#guard rankAmong [80, 30] 30 == 2
#guard topThreeReviewDate 2027 == ⟨2027, 10, 1⟩

/-! ## Classification procedure (Arts. 44 to 48, 52) -/

-- Art. 45(1): at least one month after notification of 2 February 2026.
#guard !startDateValid ⟨2026, 2, 2⟩ ⟨2026, 3, 1⟩ false
#guard startDateValid ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ false
-- Art. 45(2): one week in ESM cases.
#guard startDateValid ⟨2026, 2, 2⟩ ⟨2026, 2, 9⟩ true
#guard !startDateValid ⟨2026, 2, 2⟩ ⟨2026, 2, 8⟩ true
-- Art. 45(4): at the latest 12 months after.
#guard startDateValid ⟨2026, 2, 2⟩ ⟨2027, 2, 2⟩ false
#guard !startDateValid ⟨2026, 2, 2⟩ ⟨2027, 2, 3⟩ false
-- Art. 46(1): the end decision at least one month before.
#guard endDecisionInTime ⟨2026, 11, 30⟩ ⟨2026, 12, 31⟩
#guard !endDecisionInTime ⟨2026, 12, 15⟩ ⟨2027, 1, 1⟩
-- Art. 47(1): three consecutive calendar years (newest first).
#guard mustDeclassify [false, false, false, true]
#guard !mustDeclassify [false, false, true, false]
#guard !mustDeclassify [true, false, false, false]
-- Art. 52(3): after a merger the ECB decides at once.
#guard classificationEnds [true] (some false)
#guard !classificationEnds [false, false, false] (some true)
-- Art. 47(2): denial at once; return or termination three years later.
#guard esmDeclassificationAllowed .denied ⟨2026, 1, 1⟩
#guard !esmDeclassificationAllowed (.ended ⟨2024, 6, 30⟩) ⟨2027, 6, 29⟩
#guard esmDeclassificationAllowed (.ended ⟨2024, 6, 30⟩) ⟨2027, 6, 30⟩
#guard !esmDeclassificationAllowed .pending ⟨2030, 1, 1⟩
-- Art. 48(3) and (4): pending procedures.
#guard pendingProcedureAuthority .nca .ecb true == .ecb
#guard pendingProcedureAuthority .nca .ecb false == .nca
#guard pendingProcedureAuthority .ecb .nca true == .ecb
#guard takeoverInTime ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩
#guard !takeoverInTime ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩

/-! ## Passporting (Arts. 11 to 17) -/

#guard passportNotificationAddressee .significant == .nca
#guard branchDecider .significant == .ecb
#guard branchDecider .lessSignificant == .nca
-- Art. 11(3): notification received 15 January 2026; two months end on 15 March.
#guard !branchMayStart ⟨2026, 1, 15⟩ ⟨2026, 3, 14⟩ false
#guard branchMayStart ⟨2026, 1, 15⟩ ⟨2026, 3, 15⟩ false
#guard !branchMayStart ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ true
-- Month end: from 31 December 2026, two months end on 28 February 2027.
#guard branchMayStart ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ false
#guard changeNoticeInTime ⟨2026, 5, 4⟩ ⟨2026, 6, 4⟩
#guard !changeNoticeInTime ⟨2026, 5, 4⟩ ⟨2026, 6, 3⟩
#guard servicesInformed .lessSignificant == [.ecb, .nca]
#guard branchPreparationDeadline ⟨2026, 4, 30⟩ == ⟨2026, 6, 30⟩
#guard hostAuthorityServices .lessSignificant == .ecb
#guard hostAuthorityBranch .lessSignificant == .nca
#guard hostAuthorityBranch .significant == .ecb
#guard homeAuthorityOutward .lessSignificant == .nca

/-! ## Language (Art. 24) -/

#guard documentLanguageOk none 0 .mt
#guard !documentLanguageOk (some ⟨.en, none⟩) 100 .de
#guard documentLanguageOk (some ⟨.en, none⟩) 100 .en
#guard documentLanguageOk (some ⟨.en, some 200⟩) 250 .de
#guard !documentLanguageOk (some ⟨.en, some 200⟩) 150 .de
#guard oralHearingLanguageOk .en .fr true
#guard !oralHearingLanguageOk .en .fr false

/-! ## Due process (Arts. 26, 31, 33, 35) -/

#guard isParty .applicant && isParty .addressee && !isParty .other

def ordinary : HearingCase :=
  { adverse := true, urgent := false, penaltyProcedure := false, shortenedByECB := false,
    art14or15 := false, extensionDays := 0 }

-- Art. 31(3): statement received Monday 21 December 2026; two weeks end 4 January 2027.
#guard ordinary.commentDeadline hol (dn 2026 12 21) == dn 2027 1 4
#guard { ordinary with extensionDays := 7 }.commentDeadline hol (dn 2026 12 21) == dn 2027 1 11
-- Three working days (Arts. 14 and 15 situations): 22, 23 and 28 December.
#guard { ordinary with art14or15 := true }.commentDeadline hol (dn 2026 12 21) == dn 2026 12 28
#guard ordinary.priorHearingRequired
#guard !{ ordinary with urgent := true }.priorHearingRequired
#guard { ordinary with urgent := true, penaltyProcedure := true }.priorHearingRequired
#guard !{ ordinary with adverse := false }.priorHearingRequired
-- Art. 31(5): two weeks after receipt; extension capped at six months.
#guard expostCommentDeadline ⟨2026, 3, 2⟩ 0 == dn 2026 3 16
#guard expostCommentDeadline ⟨2026, 3, 2⟩ 365 == dn 2026 9 2
-- Art. 33(3).
#guard decisionBasisLawful false [1, 2] [1, 2, 3]
#guard !decisionBasisLawful false [4] [1, 2, 3]
#guard decisionBasisLawful true [4] []
-- Art. 35(4), (5), (9).
#guard deemedServed .registeredMail ⟨2026, 6, 1⟩ none == ⟨2026, 6, 11⟩
#guard deemedServed .courier ⟨2026, 6, 1⟩ (some ⟨2026, 6, 3⟩) == ⟨2026, 6, 3⟩
#guard deemedServed .telefax ⟨2026, 6, 1⟩ none == ⟨2026, 6, 1⟩

/-! ## Common procedures (Arts. 73 to 88) -/

-- Art. 73(1): application received Tuesday 1 December 2026; 15 working days end 22 December.
#guard applicationNoticeDeadline hol (dn 2026 12 1) == dn 2026 12 22
-- Art. 76(2): draft notified 2 November 2026; 20 working days later is 30 November.
#guard draftAuthorisationInTime hol (dn 2026 11 2) (dn 2026 11 30)
#guard !draftAuthorisationInTime hol (dn 2026 11 2) (dn 2026 11 27)

def application : EuLaw.Banking.SSM.AuthorisationCase :=
  { nationalConditionsMet := true, unionConditionsMet := true, draftNotified := dn 2026 11 2,
    extended := false, objection := none }

-- Art. 78(3): silence means deemed adoption; Art. 78(1): an objection within ten working days.
#guard authorisationOutcome hol application == .granted
#guard authorisationOutcome hol { application with objection := some (dn 2026 11 16) } == .objectedByEcb
#guard authorisationOutcome hol { application with objection := some (dn 2026 11 17) } == .granted
#guard authorisationOutcome hol { application with nationalConditionsMet := false } == .rejectedByNca
-- Art. 82(2): 25 working days from 2 November 2026 is 7 December; five if urgent.
#guard withdrawalConsultationInTime hol (dn 2026 11 2) (dn 2026 12 7) false
#guard !withdrawalConsultationInTime hol (dn 2026 11 2) (dn 2026 12 4) false
#guard withdrawalConsultationInTime hol (dn 2026 11 2) (dn 2026 11 9) true
-- Art. 84 with Art. 14(6) SSM Regulation.
#guard !withdrawalMayProceed ⟨true, true, false, false⟩
#guard withdrawalMayProceed ⟨true, true, true, false⟩
-- Art. 85(1): acknowledgement Friday 18 December 2026; five working days end 29 December.
#guard qhNoticeDeadline hol (dn 2026 12 18) == dn 2026 12 29
-- Art. 86(2): 15 working days from 2 November 2026 is 23 November.
#guard qhDraftInTime hol (dn 2026 11 2) (dn 2026 11 23)
#guard !qhDraftInTime hol (dn 2026 11 2) (dn 2026 11 20)
#guard EuLaw.Banking.SSM.qhForwardedInTime hol (dn 2026 11 2) (dn 2026 11 20)

/-! ## Administrative penalties (Arts. 120 to 137) -/

#guard ecbImposes2532 .significant false
#guard ecbImposes2532 .lessSignificant true
#guard !ecbImposes2532 .lessSignificant false
#guard referToInvestigatingUnit .unionLaw .significant true
#guard !referToInvestigatingUnit .unionLaw .lessSignificant true
#guard referToInvestigatingUnit .ecbAct .lessSignificant true
#guard !referToInvestigatingUnit .ecbAct .significant false
-- Art. 123(2): two years' cooling-off.
#guard officerEligible false (some ⟨2024, 3, 1⟩) ⟨2026, 3, 1⟩
#guard !officerEligible false (some ⟨2024, 3, 2⟩) ⟨2026, 3, 1⟩
#guard !officerEligible true none ⟨2026, 3, 1⟩
#guard submissionMustBeConsidered 10 10 && !submissionMustBeConsidered 11 10
#guard boardAction .agreesBreachOnly == .adoptOwnPenalty
#guard boardAction .differentBreach == .newObjections
#guard !penaltyBasisLawful [7] []

-- Art. 128 with Art. 18 SSM Regulation: a subsidiary of a group with EUR 5 billion turnover.
def breach : EuLaw.Banking.SSM.Breach :=
  { intentionalOrNegligent := true, directlyApplicable := true, profits := some 2000000,
    ownTurnover := 900000000, parentTurnover := some 5000000000 }
#guard relevantTurnover breach.ownTurnover breach.parentTurnover == 5000000000
#guard breach.maxFine == 500000000
#guard relevantTurnover 900000000 none == 900000000

-- Art. 129: reasons notified 2 March 2026, payments from 9 March, EUR 10 000 a day.
def ppp : PeriodicPenalty := { reasonsNotified := ⟨2026, 3, 2⟩, start := ⟨2026, 3, 9⟩, dailyAmount := 10000 }
#guard ppp.startValid
#guard !{ ppp with start := ⟨2026, 3, 1⟩ }.startValid
#guard ppp.days ⟨2026, 3, 19⟩ == 10
#guard ppp.total ⟨2026, 3, 19⟩ == 100000
-- Art. 129(4): never beyond six months (9 March to 9 September 2026, 184 days).
#guard ppp.days ⟨2027, 3, 1⟩ == 184
#guard ppp.withinCap 10000 && !ppp.withinCap 9999

-- Art. 130: breach ended 30 June 2020.
def lim : Limitation :=
  { start := ⟨2020, 6, 30⟩, interruptions := [], pecuniary := true, reviewSuspension := 0,
    criminalSuspension := 0 }
#guard lim.expiry == dn 2025 6 30
#guard lim.timeBarred ⟨2025, 7, 1⟩
#guard !lim.timeBarred ⟨2025, 6, 30⟩
-- Two interruptions: the period would run to 2033, the long stop ends it on 30 June 2030.
def lim2 : Limitation := { lim with interruptions := [⟨2024, 1, 15⟩, ⟨2028, 9, 1⟩] }
#guard lim2.restart == ⟨2028, 9, 1⟩
#guard lim2.expiry == dn 2030 6 30
-- An act after expiry does not revive the period; non-pecuniary penalties are not interrupted.
#guard { lim with interruptions := [⟨2026, 1, 1⟩] }.expiry == dn 2025 6 30
#guard { lim2 with pecuniary := false }.expiry == dn 2025 6 30
-- Art. 130(4) and (5): review suspension does not move the long stop; criminal proceedings do.
#guard { lim2 with reviewSuspension := 400 }.expiry == dn 2030 6 30
#guard { lim2 with criminalSuspension := 100 }.expiry == dn 2030 6 30 + 100
#guard { lim with reviewSuspension := 30 }.expiry == dn 2025 6 30 + 30

-- Art. 131: enforcement.
#guard enforcementExpiry ⟨2026, 1, 10⟩ none 0 == dn 2031 1 10
#guard enforcementExpiry ⟨2026, 1, 10⟩ (some ⟨2030, 5, 5⟩) 30 == dn 2035 5 5 + 30

-- Art. 132.
#guard publicationMode false false false false == .named
#guard publicationMode true false true true == .postponed
#guard publicationMode false true false true == .anonymised
#guard onlineAtLeastUntil ⟨2026, 12, 11⟩ == ⟨2031, 12, 11⟩
-- Arts. 134 and 137.
#guard !ncaMayOpenProceedings .significant false false
#guard ncaMayOpenProceedings .significant true false
#guard ncaMayOpenProceedings .significant false true
#guard ncaMayOpenProceedings .lessSignificant false false
#guard proceedsOwner .fine == .ecb

/-! ## Definitions and final provisions (Arts. 2, 147, 153) -/

#guard !isSupervisedEntity .mixedFinancialHoldingCompany true false
#guard isSupervisedEntity .branchOfNonParticipating true false
#guard !isSupervisedEntity .creditInstitution false true
#guard isECBWorkingDay hol (dn 2026 12 23) && !isECBWorkingDay hol (dn 2026 12 24)
#guard initialDecisionInTime ⟨2014, 9, 4⟩
#guard !initialDecisionInTime ⟨2014, 9, 5⟩
#guard inForce == ⟨2014, 5, 15⟩

end EuLaw.Banking.SSMFrameworkTests
