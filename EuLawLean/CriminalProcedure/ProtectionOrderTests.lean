import EuLawLean.CriminalProcedure.ProtectionOrder

/-!
# Directive 2011/99/EU: tests

Worked cases for `ProtectionOrder.lean`. The cases are invented and typical of the situations
the Directive addresses: a victim of domestic violence moving from Spain to France, a stalked
student spending a term in Italy, a child protected through a guardian, a civil protection order
that belongs to Regulation 606/2013, an executing State that does not criminalise the conduct,
a breach, a revocation and the expiry of the national maximum duration.
-/

namespace EuLaw.CriminalProcedure.ProtectionOrderTests

open EuLaw.Time EuLaw.CriminalProcedure.ProtectionOrder
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 19, 21, 23 to 25) -/

-- Art. 24: published 21 December 2011, in force 10 January 2012.
#guard entryIntoForce == ⟨2012, 1, 10⟩
-- Art. 21(1): transposition by 11 January 2015.
#guard !obligationsApply ⟨2015, 1, 10⟩
#guard obligationsApply ⟨2015, 1, 11⟩
#guard reviewReportDue == ⟨2016, 1, 11⟩
-- Art. 19(3): a bilateral agreement signed on 30 June 2012 is notified by 30 September 2012.
#guard newAgreementNotificationDeadline ⟨2012, 6, 30⟩ == ⟨2012, 9, 30⟩
-- Recitals 41 and 42: Denmark and Ireland not bound.
#guard !bound .denmark
#guard !bound .ireland
#guard bound .otherMemberState

/-! ## Directive 2023/2843 -/

#guard amendmentInForce == ⟨2024, 1, 16⟩
-- Without the implementing act, the 2011 wording.
#guard wording none ⟨2026, 12, 11⟩ == .original2011
-- A hypothetical implementing act in force on 10 March 2025: new wording from 1 April 2027.
#guard amendedWordingFrom ⟨2025, 3, 10⟩ == ⟨2027, 4, 1⟩
#guard wording (some ⟨2025, 3, 10⟩) ⟨2027, 3, 31⟩ == .original2011
#guard wording (some ⟨2025, 3, 10⟩) ⟨2027, 4, 1⟩ == .digital2023
-- Art. 8(1): registered post is fine under the 2011 wording, not under the 2023 wording.
#guard transmissionCompliant .original2011 .writtenRecord
#guard !transmissionCompliant .digital2023 .writtenRecord
#guard transmissionCompliant .digital2023 .decentralisedIT

/-! ## Arts. 5 and 6: issuing -/

-- A Spanish criminal court bars a former partner from contacting the victim and from coming
-- within 500 metres of her; she moves to Lyon.
/-- Arts. 2(2) and 5(b), (c): contact and approach bans adopted by a Spanish criminal court. -/
def spanishMeasure : ProtectionMeasure :=
  { matter := .criminal, authorityNature := .criminal, adoptedInIssuingState := true,
    offenceEstablishedByFinalDecision := false,
    interests := [.physicalIntegrity, .psychologicalIntegrity],
    restrictions := [.contactProhibition, .approachProhibition] }

/-- Art. 6(1), (2): the victim asks for an EPO before moving to Lyon. -/
def moveToLyon : Request :=
  { requester := .protectedPerson, hasGuardian := false, presence := .decidedToReside,
    submittedIn := .issuing, dangerPersonHeard := true }

#guard spanishMeasure.eligible
#guard spanishMeasure.mustInformOfEPO
#guard mayIssue spanishMeasure moveToLyon
-- Art. 6(2): the former partner cannot ask for an EPO, nor can the court of its own motion.
/-- Art. 6(2): the same request made by the person causing danger. -/
def askedByDanger : Request := { moveToLyon with requester := .personCausingDanger }
/-- Art. 6(2): the court acting of its own motion. -/
def ownMotion : Request := { moveToLyon with requester := .ownMotion }
#guard !mayIssue spanishMeasure askedByDanger
#guard !mayIssue spanishMeasure ownMotion
-- Art. 6(3): asked in France, the request is transferred to Spain, which decides.
/-- Art. 6(3): the request submitted to the French authority. -/
def askedInFrance : Request := { moveToLyon with submittedIn := .executing }
#guard mustTransferRequest askedInFrance
#guard decidingSide askedInFrance == .issuing
#guard mayIssue spanishMeasure askedInFrance
-- Art. 6(4): not heard, no EPO yet.
/-- Art. 6(4): the person causing danger has not been heard. -/
def notHeard : Request := { moveToLyon with dangerPersonHeard := false }
#guard !mayIssue spanishMeasure notHeard
-- Art. 6(1): a stalked student staying in Bologna for a term.
/-- Art. 5(a), (b): an administrative order against a stalker. -/
def stalkingMeasure : ProtectionMeasure :=
  { spanishMeasure with
    authorityNature := .administrative, interests := [.personalLiberty],
    restrictions := [.entryProhibition, .contactRegulation] }
/-- Art. 6(1): a student staying in Bologna for a term. -/
def termInBologna : Request := { moveToLyon with presence := .stays }
#guard mayIssue stalkingMeasure termInBologna
-- No link with another Member State.
#guard !mayIssue stalkingMeasure { termInBologna with presence := .noLink }
-- Art. 6(6): a 15-year-old through her guardian.
/-- Art. 6(6): a request by the guardian of a 15-year-old. -/
def throughGuardian : Request :=
  { moveToLyon with requester := .guardianOrRepresentative, hasGuardian := true }
#guard mayIssue spanishMeasure throughGuardian
#guard !mayIssue spanishMeasure { throughGuardian with hasGuardian := false }
-- Art. 5: a duty to report to the police alone does not found an EPO.
/-- Art. 5: a measure imposing only a duty to report to the police. -/
def reportingOnly : ProtectionMeasure := { spanishMeasure with restrictions := [.other] }
#guard !reportingOnly.eligible
-- Recital 10: a civil protection order goes through Regulation 606/2013.
/-- Recital 10: a protection order in civil matters. -/
def civilOrder : ProtectionMeasure := { spanishMeasure with matter := .civil }
#guard !mayIssue civilOrder moveToLyon
#guard instrument .civil == .reg606_2013
#guard instrument .criminal == .europeanProtectionOrder

/-! ## Art. 7: content -/

/-- Art. 7(a), (b), (g): a child protected person, arrival date known, GPS bracelet. -/
def childCase : Circumstances :=
  { protectedAge := 15, legallyIncapacitated := false, arrivalDateKnown := true,
    periodsKnown := false, technicalDeviceUsed := true, legalAidKnown := false,
    otherCircumstancesRelevant := false, transferredToOtherSupervisionState := false }

#guard (requiredItems childCase).contains .guardianIdentity
#guard (requiredItems childCase).contains .technicalDevice
#guard !(requiredItems childCase).contains .periodsOfStay
#guard complete childCase allItems
-- Missing the technical device (a GPS bracelet): incomplete.
#guard !complete childCase [.protectedIdentity, .guardianIdentity, .arrivalDate,
  .issuingAuthority, .legalAct, .facts, .restrictionsDurationPenalty, .dangerPersonIdentity]
/-- Art. 7(a): an adult protected person without a technical device. -/
def adultCase : Circumstances := { childCase with protectedAge := 34, technicalDeviceUsed := false }
#guard !(requiredItems adultCase).contains .guardianIdentity

/-! ## Arts. 9 and 10: recognition -/

-- Art. 9(4): incomplete on receipt, France sets 20 March 2026.
/-- Art. 9(4): missing information supplied before the time limit. -/
def completedInTime : Completion :=
  { completeOnReceipt := false, limit := some ⟨2026, 3, 20⟩, completedOn := some ⟨2026, 3, 18⟩ }
/-- Arts. 9(4) and 10(1)(a): missing information supplied after the time limit. -/
def completedLate : Completion := { completedInTime with completedOn := some ⟨2026, 3, 25⟩ }
/-- Arts. 9(4) and 10(1)(a): missing information never supplied. -/
def neverCompleted : Completion := { completedInTime with completedOn := none }
#guard !completedInTime.groundA
#guard completedLate.groundA
#guard neverCompleted.groundA

-- The executing State does not criminalise the conduct (10(1)(c)).
/-- Art. 10(1)(c): the conduct is not an offence in the executing State. -/
def noOffence : ExecutingFacts :=
  { completion := completedInTime, meetsArt5 := true, offenceInExecutingState := false,
    amnesty := false, executingCompetence := false, immunity := false, statuteBarred := false,
    neBisInIdem := false, belowAgeOfResponsibility := false, committedInTerritory := false }
#guard groundsAvailable noOffence == [.noDoubleCriminality]
#guard lawfulOutcome noOffence (.refused .noDoubleCriminality)
#guard lawfulOutcome noOffence .recognised
#guard !lawfulOutcome noOffence (.refused .immunity)
-- Everything in order: recognition is the only lawful outcome.
/-- Art. 9(1): no ground for non-recognition. -/
def clean : ExecutingFacts := { noOffence with offenceInExecutingState := true }
#guard groundsAvailable clean == []
#guard !lawfulOutcome clean (.refused .noDoubleCriminality)
-- Amnesty counts only within the competence of the executing State (10(1)(d)).
/-- Art. 10(1)(d): an amnesty for an act outside the competence of the executing State. -/
def amnestyNoCompetence : ExecutingFacts := { clean with amnesty := true }
#guard groundsAvailable amnestyNoCompetence == []
#guard groundsAvailable { amnestyNoCompetence with executingCompetence := true } == [.amnesty]
-- Art. 10(2): duties on refusal.
#guard refusalDuties true == [.informRefusalAndGrounds, .informNationalMeasure, .informRemedies]
#guard refusalDuties false == [.informRefusalAndGrounds, .informRemedies]
-- Art. 9(3): the address of the victim stays confidential.
#guard !discloseAddress false
#guard measureInformed.contains .protectedPerson

/-! ## Arts. 11 to 14: breach, changes, discontinuation -/

#guard breachPowers true == [.criminalPenalty, .nonCriminalDecision, .urgentProvisionalMeasure]
#guard breachPowers false == [.nonCriminalDecision, .urgentProvisionalMeasure]
#guard mustReportBreach false true
#guard !mustReportBreach true true
#guard breachNotificationTo false == .issuingAuthority
#guard breachNotificationTo true == .stateOfSupervision
-- Art. 13: only Spain can revoke; France enforces.
#guard competent .revoke == .issuing
#guard competent .enforceMeasure == .executing
#guard reaction true .revoked == .discontinue
#guard reaction true (.modified [.contactRegulation]) == .modify
#guard reaction true (.modified [.other]) == .refuseModified
#guard reaction false (.modified [.contactRegulation]) == .refuseModified
#guard reaction true .renewed == .maintain
-- Art. 14(1)(b): one year maximum under French law from 15 January 2026.
#guard !maxDurationExpired ⟨2026, 1, 15⟩ (some 365) ⟨2027, 1, 14⟩
#guard maxDurationExpired ⟨2026, 1, 15⟩ (some 365) ⟨2027, 1, 15⟩
#guard !maxDurationExpired ⟨2026, 1, 15⟩ none ⟨2040, 1, 1⟩
/-- Art. 14(1)(a): the protected person has definitively left. -/
def victimLeft : DiscontinuationFacts :=
  { protectedPersonLeft := true, maxDurationExpired := false, modifiedRefused := false,
    frameworkDecisionTransferred := false }
/-- Art. 14(1): no ground of discontinuation. -/
def noGround : DiscontinuationFacts := { victimLeft with protectedPersonLeft := false }
#guard discontinuation false victimLeft == .permitted
#guard discontinuation false noGround == .notAllowed
#guard discontinuation true noGround == .required
#guard discontinuationInformed false == [.issuingAuthority]

/-! ## Arts. 17 and 18 -/

#guard translationAccepted .fr [.fr] []
#guard translationAccepted .en [.fr] [.en]
#guard !translationAccepted .de [.fr] []
#guard costBearer false == .executing
#guard costBearer true == .issuing

end EuLaw.CriminalProcedure.ProtectionOrderTests
