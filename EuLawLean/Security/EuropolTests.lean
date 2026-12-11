import EuLawLean.Security.Europol

/-!
# Tests for the Europol Regulation 2016/794 (`EuLawLean.Security.Europol`)

Realistic cases on competence (Art. 3, Annex I), initiation requests (Art. 6), Annex II
(Art. 18), pre-analysis (Art. 18(6a)), investigative data (Art. 18a), transfers (Art. 25),
storage review (Art. 31), data subject requests (Art. 36), liability (Art. 50) and Management
Board majorities (Art. 15). Deadlines are computed under Regulation 1182/71.
-/

namespace EuLaw.Security.Europol.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Security.Europol

-- Art. 3 and Annex I

/-- Art. 3(1): cocaine trafficking through ports of three Member States. -/
def cocaine : Offence :=
  { form := .drugTrafficking, serious := true, statesAffected := 3, commonInterest := false }

/-- Art. 3(1): a burglary ring active in one Member State only. -/
def localRobbery : Offence :=
  { form := .robberyAggravatedTheft, serious := true, statesAffected := 1, commonInterest := false }

/-- Art. 3(1), Art. 6(1a): sanctions evasion in one Member State, affecting the common foreign
    and security policy. -/
def sanctionsEvasion : Offence :=
  { form := .violationOfRestrictiveMeasures, serious := true, statesAffected := 1,
    commonInterest := true }

/-- Art. 3(1): a terrorist attack prepared in one Member State. -/
def attack : Offence :=
  { form := .terrorism, serious := true, statesAffected := 1, commonInterest := false }

/-- Art. 3(2)(c): bribing a customs officer to cover the cocaine shipments. -/
def bribe : Offence :=
  { form := .corruption, serious := false, statesAffected := 1, commonInterest := false }

#guard cocaine.withinObjectives
#guard !localRobbery.withinObjectives
#guard sanctionsEvasion.withinObjectives
#guard attack.withinObjectives
#guard !bribe.withinObjectives
#guard competent bribe (some (.ensureImpunity, cocaine))
#guard !competent bribe (some (.ensureImpunity, localRobbery))
#guard annexI.length == 31
#guard (annexI.filter CrimeForm.markedM3).length == 2

-- Art. 4

#guard tasks.length == 26
#guard staffMay true .presentDuringMeasure
#guard !staffMay false .presentDuringMeasure
#guard !staffMay true .coerciveMeasure
-- Art. 4(1): information alert proposed on Monday 2 March 2026, outcome by Tuesday 2 March 2027.
#guard alertOutcomeDeadline [] ⟨2026, 3, 2⟩ == (⟨2027, 3, 2⟩ : Date).toDays

-- Art. 6

#guard mayRequestInitiation cocaine
#guard !mayProposeInitiation cocaine
#guard mayProposeInitiation sanctionsEvasion
#guard !mayRequestInitiation localRobbery
#guard reasonsDue .request true []
#guard !reasonsDue .request true [.investigationOrSafety]
#guard !reasonsDue .proposal true []
#guard toInform true == [.eurojust, .eppo]
#guard toInform false == [.eurojust]
-- Art. 6(3): request received Monday 2 March 2026, reasons preferably by Thursday 2 April 2026.
#guard reasonsPreferredBy [] ⟨2026, 3, 2⟩ == (⟨2026, 4, 2⟩ : Date).toDays

-- Art. 18 and Annex II

#guard subjectAllowed .crossChecking .suspectOrConvicted none
#guard !subjectAllowed .crossChecking .victim none
#guard subjectAllowed .crossChecking .victim (some .investigativeData)
#guard subjectAllowed .operationalAnalysis .informant none
#guard !subjectAllowed .publicWanted .witness none
#guard crossCheckDataAllowed .identityDocuments false
#guard !crossCheckDataAllowed .appearanceForensic false
#guard crossCheckDataAllowed .appearanceForensic true
#guard !crossCheckDataAllowed .financial true
#guard analysisDataAllowed .suspectOrConvicted .financial false
#guard analysisDataAllowed .witness .roleSpecific false
#guard !analysisDataAllowed .witness .behavioural false
#guard !analysisDataAllowed .contactOrAssociate .personalDetails false
#guard analysisDataAllowed .contactOrAssociate .personalDetails true
#guard secondDegreeAllowed .contacts && !secondDegreeAllowed .personalDetails
#guard multiCategoryAllowed [.victim, .suspectOrConvicted] .financial false
#guard crossCheckDeletionDue false true

-- Art. 18(6): data received Saturday 10 January 2026, relevance checked by Friday 10 July 2026.
#guard relevanceCheckEnd [] ⟨2026, 1, 10⟩ == (⟨2026, 7, 10⟩ : Date).toDays
-- Art. 18(6a): ascertained Wednesday 15 January 2025: 18 months end Wednesday 15 July 2026.
#guard preAnalysisEnd [] ⟨2025, 1, 15⟩ 0 == (⟨2026, 7, 15⟩ : Date).toDays
-- Art. 18(6a): any extension is capped at three years; 15 January 2028 is a Saturday, so the
-- period ends on Monday 17 January 2028 (Reg 1182/71, Art. 3(4)).
#guard preAnalysisEnd [] ⟨2025, 1, 15⟩ 30 == (⟨2028, 1, 17⟩ : Date).toDays
#guard preAnalysisEnd [] ⟨2025, 1, 15⟩ 6 == (⟨2027, 1, 15⟩ : Date).toDays
#guard extensionLawful 0 false false
#guard !extensionLawful 6 true false
#guard extensionLawful 6 true true
#guard preAnalysisOutcomeDelete false

-- Art. 18a

/-- Art. 18a(1): a Member State provides a seized phone dump for operational analysis. -/
def phoneDump : InvestigativeRequest :=
  { provider := .memberState, ongoingInvestigation := true, purpose := .operationalAnalysis,
    impossibleOtherwise := true }

/-- Art. 18a(6): the same data from a third country without an Art. 25 basis. -/
def thirdCountryDump : InvestigativeRequest :=
  { phoneDump with provider := .thirdCountry, obtainedInInvestigation := true }

/-- Art. 18a(6): with an adequacy decision, an agreement or an Art. 25(4a) basis. -/
def thirdCountryDumpOk : InvestigativeRequest :=
  { thirdCountryDump with thirdCountryBasis := true }

/-- Art. 18a(1)(a)(ii): cross-checking without an exceptional justification. -/
def crossCheckDump : InvestigativeRequest :=
  { phoneDump with purpose := .crossChecking }

#guard mayProcessInvestigative phoneDump
#guard !mayProcessInvestigative thirdCountryDump
#guard mayProcessInvestigative thirdCountryDumpOk
#guard !mayProcessInvestigative crossCheckDump
#guard mayProcessInvestigative { crossCheckDump with exceptionalJustified := true }
#guard !mayProcessInvestigative { thirdCountryDumpOk with manifestlyDisproportionate := true }
#guard mayKeepInvestigative false true true
#guard !mayKeepInvestigative false true false

-- Art. 30

#guard art30Allowed .biometricIdentification true true false false
#guard !art30Allowed .special true true false false
#guard art30Allowed .special true true true false
#guard !art30Allowed .special true true true true
#guard !art30Allowed .vulnerableSubject false true true false

-- Art. 25

/-- Art. 25(1)(a): a transfer under an adequacy decision. -/
def adequacyTransfer : Transfer :=
  { necessary := true, restrictionsRespected := true, basis := .adequacy, date := ⟨2026, 3, 1⟩ }

/-- Art. 25(1)(c): an operational agreement of 2010. -/
def oldAgreement : Transfer :=
  { adequacyTransfer with basis := .cooperationAgreement ⟨2010, 6, 1⟩ }

/-- Art. 25(1)(c): an agreement signed after 1 May 2017 is no basis. -/
def lateAgreement : Transfer :=
  { adequacyTransfer with basis := .cooperationAgreement ⟨2018, 6, 1⟩ }

/-- Art. 25(6): a set of transfers authorised for calendar year 2026. -/
def setTransfer : Transfer :=
  { adequacyTransfer with
    basis := .setOfTransfers .criminalOffences true ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ }

/-- Art. 25(6): an authorisation one day longer than a year. -/
def setTooLong : Transfer :=
  { adequacyTransfer with
    basis := .setOfTransfers .criminalOffences true ⟨2026, 1, 1⟩ ⟨2027, 1, 2⟩ }

#guard adequacyTransfer.lawful
#guard !({ adequacyTransfer with necessary := false } : Transfer).lawful
#guard oldAgreement.lawful
#guard !lateAgreement.lawful
#guard setTransfer.lawful
#guard !setTooLong.lawful
#guard !({ setTransfer with date := ⟨2027, 2, 1⟩ } : Transfer).lawful
#guard !({ adequacyTransfer with basis := .appropriateSafeguards true true } : Transfer).lawful
#guard ({ adequacyTransfer with basis := .appropriateSafeguards false true } : Transfer).lawful
#guard ({ adequacyTransfer with basis := .derogation .vitalInterests false true } : Transfer).lawful
#guard !({ adequacyTransfer with basis := .derogation .criminalOffences false true } : Transfer).lawful
#guard !({ adequacyTransfer with basis := .derogation .criminalOffences true false } : Transfer).lawful
#guard !({ adequacyTransfer with specialData := true } : Transfer).lawful
#guard ({ adequacyTransfer with specialData := true, specialJustified := true } : Transfer).lawful

-- Art. 31

-- Processing started Thursday 15 June 2023: first review by Monday 15 June 2026.
#guard storageEnd [] ⟨2023, 6, 15⟩ [] == (⟨2026, 6, 15⟩ : Date).toDays
-- Review decided Monday 4 May 2026: storage until Friday 4 May 2029.
#guard storageEnd [] ⟨2023, 6, 15⟩ [⟨2026, 5, 4⟩] == (⟨2029, 5, 4⟩ : Date).toDays
-- A decision taken on 1 July 2026, after the deadline, has no effect.
#guard storageEnd [] ⟨2023, 6, 15⟩ [⟨2026, 7, 1⟩] == (⟨2026, 6, 15⟩ : Date).toDays
#guard mustErase [] ⟨2023, 6, 15⟩ [] ⟨2026, 6, 16⟩ []
#guard !mustErase [] ⟨2023, 6, 15⟩ [] ⟨2026, 6, 15⟩ []
#guard !mustErase [] ⟨2023, 6, 15⟩ [] ⟨2026, 6, 16⟩ [.accuracyContested]
#guard !mustErase [] ⟨2023, 6, 15⟩ [⟨2026, 5, 4⟩] ⟨2027, 1, 1⟩ []
#guard edpsInformedOfLongStorage true ⟨2020, 1, 10⟩ ⟨2025, 1, 11⟩
#guard !edpsInformedOfLongStorage true ⟨2020, 1, 10⟩ ⟨2025, 1, 10⟩
#guard !edpsInformedOfLongStorage false ⟨2020, 1, 10⟩ ⟨2026, 1, 10⟩
#guard eraseFollowingProvider true false
#guard !eraseFollowingProvider true true

-- Art. 36

-- Request lodged with a national authority on Tuesday 25 November 2025: one month ends on
-- Thursday 25 December 2025, a holiday, then 26 December and the weekend; referral by Monday
-- 29 December 2025.
#guard referralDeadline christmas2025 ⟨2025, 11, 25⟩ == (⟨2025, 12, 29⟩ : Date).toDays
-- Received by Europol on Monday 2 March 2026: answer by Tuesday 2 June 2026.
#guard answerDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 6, 2⟩ : Date).toDays

/-- Art. 36(3)-(4): referred on 20 November 2025 after lodging on 3 November, answered on
    10 February 2026. -/
def accessCase : AccessRequest :=
  { viaAuthority := some ⟨2025, 11, 3⟩, receivedByEuropol := ⟨2025, 11, 20⟩,
    answered := some ⟨2026, 2, 10⟩ }

#guard accessCase.referralInTime []
#guard accessCase.answeredInTime []
#guard !({ accessCase with answered := some ⟨2026, 2, 23⟩ } : AccessRequest).answeredInTime []
#guard !({ accessCase with receivedByEuropol := ⟨2025, 12, 10⟩ } : AccessRequest).referralInTime []
#guard !({ accessCase with answered := none } : AccessRequest).answeredInTime []

/-- GDPR Art. 12(3), for comparison: an access request received on 2 March 2026. -/
def gdprRequest : EuLaw.GDPR.Rights.Request := { right := .access, receipt := ⟨2026, 3, 2⟩ }

#guard EuLaw.GDPR.Rights.deadline [] gdprRequest == (⟨2026, 4, 2⟩ : Date).toDays
#guard EuLaw.GDPR.Rights.deadline [] gdprRequest < answerDeadline [] ⟨2026, 3, 2⟩

-- Art. 37 and 47

#guard rectifier .memberState == .memberStateWithEuropol
#guard rectifier .publicSource == .europol
#guard restrictInsteadOfErase true
#guard nationalAuthorityConsulted true

-- Art. 50 and C-755/21 P

/-- C-755/21 P: unlawful disclosure in cooperation between Europol and a Member State, not
    attributed to either. -/
def leak : DamageClaim :=
  { unlawfulProcessing := true, damage := true, causalLink := true, inCooperation := true,
    attributedTo := none }

#guard claimSucceeds leak .europol
#guard claimSucceeds leak .memberState
#guard !claimSucceeds { leak with inCooperation := false } .europol
#guard claimSucceeds { leak with inCooperation := false, attributedTo := some .europol } .europol
#guard !claimSucceeds { leak with inCooperation := false, attributedTo := some .memberState } .europol
#guard !claimSucceeds { leak with causalLink := false } .europol

-- Arts. 10, 14, 15

#guard boardMembers 27 == 28
#guard votesNeeded 28 .twoThirds == 19
#guard votesNeeded 27 .twoThirds == 18
#guard votesNeeded 28 .members == 15
#guard votesNeeded 27 .members == 14
#guard adopted 27 18 .annualBudget
#guard !adopted 27 17 .annualBudget
#guard adopted 27 14 .other
#guard !adopted 28 14 .other
#guard !adopted 28 18 .executiveDirectorProposal
#guard adopted 28 19 .compensationResponsibility
#guard extraordinaryMeeting 27 9 false false
#guard !extraordinaryMeeting 27 8 false false
#guard extraordinaryMeeting 27 0 false true
#guard memberTermYears == 4 && chairTermMonths == 18

-- Art. 77

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == earlyApplicationDate
#guard applicationDate == cooperationCutoff

end EuLaw.Security.Europol.Tests
