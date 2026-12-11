import EuLawLean.Environment.EMAS

/-! Tests for Regulation (EC) No 1221/2009 (EMAS), consolidated 02009R1221-20230712. -/

namespace EuLaw.Environment.EMAS

open EuLaw.Time

-- Arts. 50 to 52: dates.
#guard entryIntoForce == ⟨2010, 1, 11⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce publication none == entryIntoForce
#guard reviewBy == ⟨2015, 1, 11⟩
#guard repealedActs.length == 3
-- Art. 51(2)(b): a verification due on 1 May 2010 may move to 1 November 2010; one due on
-- 11 July 2010 may not move.
#guard transitionalVerification ⟨2010, 5, 1⟩ true == ⟨2010, 11, 1⟩
#guard transitionalVerification ⟨2010, 5, 1⟩ false == ⟨2010, 5, 1⟩
#guard transitionalVerification ⟨2010, 7, 11⟩ true == ⟨2010, 7, 11⟩

-- Art. 2(28): small organisations.
def village : SizeFacts := ⟨.localAuthority, false, 8000, 40, 1500000000, 0⟩
def city : SizeFacts := ⟨.localAuthority, false, 300000, 2500, 90000000000, 0⟩
def agency : SizeFacts := ⟨.otherPublicAuthority, false, 0, 120, 6000000000, 3000000000⟩
def bigAgency : SizeFacts := ⟨.otherPublicAuthority, false, 0, 250, 1000000000, 1000000000⟩
def richAgency : SizeFacts := ⟨.otherPublicAuthority, false, 0, 100, 6000000000, 4300000000⟩
def sme : SizeFacts := ⟨.enterprise, true, 0, 49, 0, 0⟩
#guard isSmall village
#guard !isSmall city
-- Budget EUR 60 million, but balance sheet EUR 30 million: small.
#guard isSmall agency
-- 250 persons is not "fewer than 250".
#guard !isSmall bigAgency
-- Balance sheet of exactly EUR 43 million is "not exceeding": small.
#guard isSmall richAgency
#guard isSmall sme
#guard !isSmall { sme with smeUnderRecommendation := false }

-- Art. 3: Competent Body.
#guard competentBody (.single (.inMemberState "AT")) == .memberState "AT"
#guard competentBody (.single .thirdCountry) == .anyAcceptingThirdCountries
#guard competentBody (.corporate [.inMemberState "FR", .inMemberState "BE", .thirdCountry] "BE")
  == .memberState "BE"
#guard competentBody (.corporate [.thirdCountry, .thirdCountry] "DE") == .anyAcceptingThirdCountries
def accepts (ms : String) : Bool := ms == "DE" || ms == "IT"
#guard mayApplyIn accepts (.single .thirdCountry) "IT"
#guard !mayApplyIn accepts (.single .thirdCountry) "FR"
#guard !mayApplyIn accepts (.single (.inMemberState "FR")) "DE"
#guard thirdCountryVerifierOk "IT" "IT"
#guard !thirdCountryVerifierOk "IT" "FR"

-- Arts. 4, 5 and 13: a first registration.
def prep : Preparation := ⟨true, true, true, true, false, false, false, true, true, true⟩
-- A certified management system recognised under Art. 45(4) replaces the own management system.
def prepIso : Preparation := ⟨true, false, true, true, false, true, false, true, true, true⟩
def app : Application := ⟨true, true, true, true, true, true⟩
def appNoFee : Application := ⟨true, true, true, false, false, true⟩
#guard prepared prep
#guard prepared prepIso
#guard !prepared { prep with legalComplianceEvidence := false }
#guard mayApply prep app
#guard mayApply prep appNoFee
#guard !mayApply prep { app with feeEvidence := false }
#guard !mayApply prep { app with officialLanguage := false }
def file : RegistrationFile := ⟨app, true, true, true, true, true, false⟩
#guard registrationDecision file == .register
#guard registrationDecision { file with complaintsResolved := false } == .refuse
#guard registrationDecision { file with adverseSupervisionReport := true }
  == .refuseAndInviteNewApplication

-- Arts. 6 and 7: the yearly cycle.
#guard (List.range 6).map (fun j => obligationInYear standardFrequency (j + 1)) ==
  [.validatedUpdate, .validatedUpdate, .fullRenewal, .validatedUpdate, .validatedUpdate,
   .fullRenewal]
#guard (List.range 3).map (fun j => obligationInYear ⟨3, 2⟩ (j + 1)) ==
  [.nonValidatedUpdate, .validatedUpdate, .fullRenewal]
#guard obligationInYear maxDerogation 8 == .fullRenewal
#guard dueDate ⟨2024, 3, 15⟩ 3 == ⟨2027, 3, 15⟩
-- Registered on 29 February 2024: the first anniversary is 28 February 2025.
#guard dueDate ⟨2024, 2, 29⟩ 1 == ⟨2025, 2, 28⟩
#guard publicAccessDeadline [] ⟨2024, 3, 15⟩ == ⟨2024, 4, 15⟩
#guard substantialChangeDeadline [] ⟨2025, 9, 30⟩ == ⟨2026, 3, 30⟩
-- Registered on 14 November 2025: one month ends on Sunday 14 December, so Monday 15 December.
#guard publicAccessDeadline [] ⟨2025, 11, 14⟩ == ⟨2025, 12, 15⟩
#guard maxAuditCycleYears false == 3
#guard maxAuditCycleYears true == 4
#guard maxValidationIntervalMonths maxDerogation == 24

-- Art. 7: the derogation.
def allOk : VerifierConfirmation := ⟨true, true, true⟩
#guard derogationDecision true allOk ⟨true, true⟩ == some ⟨4, 2⟩
#guard derogationDecision true allOk ⟨false, true⟩ == some ⟨3, 2⟩
#guard derogationDecision true allOk ⟨true, false⟩ == some ⟨4, 1⟩
#guard derogationDecision false allOk ⟨true, true⟩ == none
#guard derogationDecision true ⟨true, false, true⟩ ⟨true, true⟩ == none
#guard standardFrequency.lawful false
#guard !maxDerogation.lawful false
#guard maxDerogation.lawful true
#guard !(Frequency.mk 5 1).lawful true

-- Art. 14: renewal.
def renewal : RenewalFile :=
  ⟨.validatedUpdate, some .validatedUpdate, true, false, false, true, true, true, true⟩
#guard renews renewal
#guard !renews { renewal with received := some .nonValidatedUpdate }
#guard !renews { renewal with evidenceOfNonCompliance := true }
#guard renews { renewal with feeApplicable := false, feeReceived := false }
-- Over-compliance: a full validated statement in an update year, a validated update in an exempt
-- year.
#guard renews { renewal with received := some .fullRenewal }
#guard renews { renewal with due := .nonValidatedUpdate }
#guard !renews { renewal with due := .fullRenewal }

-- Art. 15: suspension and deletion.
#guard permittedMeasures ⟨false, false, false, false⟩ == .noMeasure
#guard permittedMeasures ⟨false, true, false, false⟩ == .suspensionOnly
#guard permittedMeasures ⟨false, true, false, true⟩ == .suspensionOrDeletion
#guard measureAllowed ⟨false, false, true, false⟩ .delete
#guard !measureAllowed ⟨false, true, false, false⟩ .delete
#guard measureAllowed ⟨false, true, false, false⟩ .suspend
#guard liftSuspension .suspended true == .registered
#guard liftSuspension .suspended false == .suspended
-- Art. 15(3): required on 10 January 2026, the two months end on 10 March 2026.
#guard submissionDeadline [] ⟨2026, 1, 10⟩ == ⟨2026, 3, 10⟩
#guard !missedSubmission [] ⟨2026, 1, 10⟩ (some ⟨2026, 3, 10⟩) ⟨2026, 6, 1⟩
#guard missedSubmission [] ⟨2026, 1, 10⟩ (some ⟨2026, 3, 11⟩) ⟨2026, 6, 1⟩
#guard !missedSubmission [] ⟨2026, 1, 10⟩ none ⟨2026, 2, 20⟩
#guard missedSubmission [] ⟨2026, 1, 10⟩ none ⟨2026, 4, 1⟩
-- Required on 7 January 2026: two months end on Saturday 7 March, so Monday 9 March.
#guard submissionDeadline [] ⟨2026, 1, 7⟩ == ⟨2026, 3, 9⟩
#guard !missedSubmission [] ⟨2026, 1, 7⟩ (some ⟨2026, 3, 9⟩) ⟨2026, 6, 1⟩

-- Arts. 10 and 35(2): the logo.
def letterhead : LogoUse :=
  ⟨.organisation .registered, true, .threeColours, true, false, false, false, false, false⟩
#guard logoUseLawful letterhead
#guard !logoUseLawful { letterhead with bearsRegistrationNumber := false }
#guard !logoUseLawful { letterhead with onProductOrPackaging := true }
#guard !logoUseLawful { letterhead with user := .organisation .suspended }
#guard !logoUseLawful { letterhead with colour := .otherColours }
#guard logoUseLawful { letterhead with colour := .greyScale }
#guard !logoUseLawful { letterhead with partialCorporate := true }
#guard logoUseLawful { letterhead with partialCorporate := true, sitesMadeClear := true }
def campaign : LogoUse := ⟨.promoter, false, .black, true, false, false, false, false, false⟩
#guard logoUseLawful campaign
#guard !logoUseLawful { campaign with bearsRegistrationNumber := true }
#guard !logoUseLawful { campaign with suggestsRegistration := true }
def info : InformationValidation := ⟨true, true, true, true, true, true, true⟩
#guard informationMayBearLogo .registered info
#guard !informationMayBearLogo .registered { info with representative := false }
#guard !informationMayBearLogo .deleted info

-- Arts. 18 and 20 to 22: verifiers.
#guard (checksFor .fullRenewal).contains .auditCycleCompleted
#guard !(checksFor .registration).contains .auditCycleCompleted
#guard (checksFor .update).length == 3
def firm : Candidate :=
  ⟨false, competenceFields, true, true, true, true, true, false, []⟩
#guard eligible false firm
#guard !eligible true { firm with independent := false }
#guard !eligible true { firm with evidenced := competenceFields.erase .auditing }
def individual : Candidate :=
  ⟨true, competenceFields, true, true, true, true, false, true, []⟩
#guard eligible true individual
#guard !eligible false individual
-- Art. 22(3): competence for Brazil through a contract with an independent local expert.
#guard eligible false { firm with thirdCountries := [⟨false, false, true, true⟩] }
#guard !eligible false { firm with thirdCountries := [⟨true, false, false, false⟩] }

-- Arts. 20(1), 25(1) and 28(5): scope by NACE code.
#guard withinScope ["20", "35.11"] "20.14"
#guard withinScope ["20", "35.11"] "35.11"
#guard !withinScope ["20", "35.11"] "35.12"
#guard mayValidate ["20"] "20.14" ⟨true, true, true⟩
#guard !mayValidate ["20"] "21.10" ⟨true, true, true⟩

-- Arts. 23, 24 and 27: supervision and notice.
#guard supervisingBody "DE" (.memberState "AT") == "AT"
#guard supervisingBody "DE" .thirdCountry == "DE"
#guard notifiedBodies "DE" "FR" .thirdCountry == ["FR", "DE"]
-- Verification in Austria on 30 March 2026: notice on 2 March is exactly four weeks.
#guard noticeInTime (.memberState "AT") ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩
#guard !noticeInTime (.memberState "AT") ⟨2026, 3, 3⟩ ⟨2026, 3, 30⟩
#guard !noticeInTime .thirdCountry ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩
#guard noticeInTime .thirdCountry ⟨2026, 2, 16⟩ ⟨2026, 3, 30⟩
#guard nextSupervisionDue ⟨2025, 6, 30⟩ == ⟨2027, 6, 30⟩
#guard !accreditationMeasureLawful false true
#guard liftAccreditationSuspension .suspended true == .active
#guard liftAccreditationSuspension .withdrawn true == .withdrawn

-- Arts. 17, 31, 32(5), 41 and 47.
-- Aware on 31 January 2026: one month ends on Saturday 28 February, so Monday 2 March.
#guard enforcementNotificationDeadline [] ⟨2026, 1, 31⟩ == ⟨2026, 3, 2⟩
#guard peerEvaluationMaxYears == 4
#guard memberStateReportYears == 2
#guard commissionReportYears == 5

end EuLaw.Environment.EMAS
