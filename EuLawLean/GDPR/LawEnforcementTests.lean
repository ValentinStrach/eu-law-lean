import EuLawLean.GDPR.LawEnforcement

/-!
# Tests for Directive (EU) 2016/680 (Law Enforcement Directive)

Cases on scope (Arts. 2 and 9), lawfulness (Arts. 8 and 10, with C-205/21), rights (Arts. 12 to
18), logging deadlines (Art. 63), breaches (Arts. 30 and 31) and transfers (Arts. 35 to 39).
-/

namespace EuLaw.GDPR.LawEnforcementTests

open EuLaw.Time EuLaw.GDPR.LawEnforcement

/-! ## Scope -/

/-- Art. 2(1): the police investigating a burglary. -/
def policeBurglary : ScopeFacts := { publicAuthority := true, purpose := .investigation }

/-- Art. 9(2): the police issuing firearms licences, a non-criminal task. -/
def policeLicences : ScopeFacts := { publicAuthority := true, purpose := .other }

/-- Art. 2(3)(b): a Union agency (for example Europol). -/
def unionAgency : ScopeFacts :=
  { publicAuthority := true, purpose := .prevention, unionInstitution := true }

/-- Art. 2(3)(a): a national intelligence service protecting national security. -/
def intelligence : ScopeFacts :=
  { publicAuthority := true, purpose := .publicSecurityThreats, outsideUnionLaw := true }

/-- Art. 3(7)(b): a private prison operator entrusted with the execution of penalties. -/
def privatePrison : ScopeFacts := { entrustedBody := true, purpose := .executionOfPenalties }

/-- Art. 2(1): a bank screening its customers is not a competent authority. -/
def bankScreening : ScopeFacts := { purpose := .prevention }

#guard regime policeBurglary == .led
#guard regime policeLicences == .gdpr
#guard regime unionAgency == .unionInstitutions
#guard regime intelligence == .outside
#guard regime privatePrison == .led
#guard regime bankScreening == .gdpr

/-! ## Lawfulness (Arts. 8 and 10) -/

/-- Art. 8: a database search for an investigation, based on the code of criminal procedure. -/
def search : Processing := {}

/-- Art. 8 (Recital 35): consent of a witness but no legal basis. -/
def consentOnly : Processing := { basedOnLaw := false, consent := true }

/-- C-205/21, point 3: systematic DNA and fingerprint collection of every accused person, without
    verifying strict necessity. -/
def systematicDNA : Processing :=
  { special := true, safeguards := true, grounds := [.a_authorisedByLaw] }

/-- C-205/21: the same collection after a case-by-case verification of strict necessity. -/
def verifiedDNA : Processing :=
  { special := true, safeguards := true, grounds := [.a_authorisedByLaw],
    strictNecessityVerified := true, noLessIntrusiveMeans := true }

/-- C-205/21, point 1: the authorising law is not sufficiently clear and precise. -/
def vagueLawDNA : Processing := { verifiedDNA with clearPreciseLaw := false }

/-- Art. 10(c): data manifestly made public by the data subject, with verification. -/
def publicPost : Processing :=
  { special := true, safeguards := true, grounds := [.c_manifestlyPublic],
    strictNecessityVerified := true, noLessIntrusiveMeans := true }

#guard lawful search
#guard !lawful consentOnly
#guard !lawful systematicDNA
#guard lawful verifiedDNA
#guard !lawful vagueLawDNA
#guard lawful publicPost
#guard gdprBasisHasCounterpart .e_publicTask
#guard !gdprBasisHasCounterpart .a_consent
#guard furtherProcessingPermitted .prosecution true true
#guard !furtherProcessingPermitted .other true true

/-- Art. 5: review every 365 days, last review on 1 March 2026. -/
def review : StorageRule := .reviewEvery 365

#guard review.due ⟨2026, 3, 1⟩ == ⟨2027, 3, 1⟩
#guard review.observed ⟨2026, 3, 1⟩ ⟨2026, 12, 11⟩
#guard !review.observed ⟨2025, 3, 1⟩ ⟨2026, 12, 11⟩

/-! ## Automated decisions (Art. 11) -/

/-- Art. 11(1): a risk score deciding detention, no human review. -/
def riskScore : AutomatedDecision :=
  { solelyAutomated := true, significantEffect := true, authorisedByLaw := true }

/-- Art. 11(1): the same score, with a right to human intervention. -/
def riskScoreHuman : AutomatedDecision := { riskScore with humanIntervention := true }

#guard !riskScore.permitted
#guard riskScoreHuman.permitted
#guard !({ riskScoreHuman with discriminatoryProfiling := true } : AutomatedDecision).permitted

/-! ## Rights (Arts. 12 to 18) -/

/-- Art. 15(1)(b): access refused to protect an ongoing investigation. -/
def accessDuringInvestigation : Request :=
  { right := .access, restriction := some .b_criminal, necessaryAndProportionate := true }

/-- Art. 13(1): the general information cannot be withheld. -/
def basicInfo : Request :=
  { right := .basicInformation, restriction := some .c_publicSecurity,
    necessaryAndProportionate := true }

/-- Art. 12(4): the tenth identical request in a month. -/
def repetitive : Request := { right := .access, manifestlyUnfounded := true }

/-- Art. 18: access to a criminal case file, governed by national law. -/
def caseFile : Request := { right := .access, inJudicialFile := true, nationalLawForFiles := true }

#guard outcome accessDuringInvestigation == .restricted
#guard indirectExercise accessDuringInvestigation
#guard outcome basicInfo == .granted
#guard fee repetitive
#guard outcome caseFile == .nationalLaw
#guard outcome { right := .rectification } == .granted

-- Art. 16(2) and (3): unlawful data are erased, unless needed as evidence.
#guard dataAction { infringes := true } == .erase
#guard dataAction { infringes := true, evidence := true } == .restrict
#guard dataAction { accuracyContested := true } == .restrict
#guard dataAction {} == .keep

/-! ## Logging (Arts. 25 and 63) -/

#guard mustLog .consultation && mustLog .combination && !mustLog .otherOp
#guard !({ op := .consultation, timestamp := true } : LogEntry).complete
#guard ({ op := .disclosure, justification := true, timestamp := true } : LogEntry).complete
#guard LogUse.permitted .selfMonitoring && !LogUse.permitted .otherUse

/-- Art. 63(2): a 2010 national police register, conformity a disproportionate effort. -/
def register2010 : System := { setUp := ⟨2010, 1, 1⟩, disproportionateEffort := true }

/-- Art. 63(3): the same register, Commission notified, specified period to 30 November 2025. -/
def register2010b : System := { register2010 with specifiedEnd := some ⟨2025, 11, 30⟩ }

/-- Art. 63(3): a specified period beyond the longstop is capped at 6 May 2026. -/
def register2010c : System := { register2010 with specifiedEnd := some ⟨2027, 6, 1⟩ }

/-- Art. 63(2): a system set up in 2017 has no extension. -/
def system2017 : System := { setUp := ⟨2017, 1, 1⟩, disproportionateEffort := true }

#guard loggingDeadline register2010 == ⟨2023, 5, 6⟩
#guard loggingDeadline register2010b == ⟨2025, 11, 30⟩
#guard loggingDeadline register2010c == ⟨2026, 5, 6⟩
#guard loggingDeadline system2017 == ⟨2018, 5, 6⟩

/-! ## Breaches (Arts. 30 and 31) -/

/-- Art. 30: ransomware at a police force, aware Friday 4 December 2026 at 14:30, high risk. -/
def policeRansomware : LEDBreach :=
  { base := { risk := .highRisk, awareAt := Breach.minuteOf ⟨2026, 12, 4⟩ 14 30 },
    otherMemberState := true }

/-- Art. 31(5): the same breach, communication omitted to protect an investigation. -/
def policeRansomwareRestricted : LEDBreach := { policeRansomware with art13_3Restriction := true }

-- Deadline: end of 14:59 on Monday 7 December 2026, as under the GDPR.
#guard policeRansomware.deadline == Breach.minuteOf ⟨2026, 12, 7⟩ 15 0
#guard policeRansomware.notifyAuthority
#guard policeRansomware.communicateSubjects
#guard policeRansomware.informOtherController
#guard !policeRansomwareRestricted.communicateSubjects

#guard dpoRequired false true
#guard !dpoRequired true true

/-! ## Transfers (Arts. 35 to 39) -/

/-- Art. 37(1)(a): to a third-country police force under a binding agreement. -/
def toPolice : Transfer := { safeguard := some .a_bindingInstrument }

/-- Art. 35(1)(c): data from another Member State, without its authorisation. -/
def unauthorised : Transfer := { toPolice with fromOtherMemberState := true }

/-- Art. 35(2): the same, but to prevent an immediate and serious threat. -/
def urgent : Transfer := { unauthorised with urgentThreat := true }

/-- Art. 38(2): an individual-case derogation where rights override. -/
def overridden : Transfer := { derogation := some .d_individualCase, rightsOverride := true }

/-- Art. 39: direct transfer to an airline in a third country, all conditions met. -/
def toAirline : Transfer :=
  { recipientCompetent := false, derogation := some .d_individualCase, lawProvidesArt39 := true,
    strictlyNecessary := true, noOverride := true, competentIneffective := true,
    thirdCountryInformed := true, purposeInformed := true }

/-- Art. 39(1)(c): the same, but the competent authority could have been used in good time. -/
def toAirlineNoUrgency : Transfer := { toAirline with competentIneffective := false }

#guard toPolice.permitted
#guard !unauthorised.permitted
#guard urgent.permitted
#guard !overridden.permitted
#guard toAirline.permitted
#guard toAirline.documented
#guard !toAirlineNoUrgency.permitted
#guard !toPolice.documented
#guard toAirline.informAuthority && !toPolice.informAuthority

/-! ## Dates -/

#guard entryIntoForce == ⟨2016, 5, 5⟩
#guard transposition == ⟨2018, 5, 6⟩

end EuLaw.GDPR.LawEnforcementTests
