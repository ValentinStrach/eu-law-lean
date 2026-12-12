import EuLawLean.Transport.SeafarerTraining

/-! # Certificate cases under Directive (EU) 2022/993 -/

namespace EuLaw.Transport.SeafarerTraining.Tests

open EuLaw.Time

private def trader (gt : Nat) (kw : Rat) (coastal : Bool := false) : Ship :=
  ⟨true, true, .ordinary, gt, kw, coastal⟩

private def evidence : Evidence :=
  {
    age := 25, identityAndMedicalFitness := true, requiredEducationAndCompetence := true,
    documentaryEvidenceVerified := true }

-- Arts. 1-3 and Annex I II/2-3: a small ship on an ocean voyage needs the corresponding
-- larger-ship qualification. A trading yacht can be an ordinary commercial ship.
#guard entryIntoForce == ⟨2022, 7, 17⟩
#guard completedServiceMonths 11 29 == 11
#guard completedServiceMonths 11 30 == 12
#guard completedServiceMonths 10 60 == 12
#guard !(trainingMeetsArticle7 true false)
#guard trainingMeetsArticle7 true true
#guard ((trader 499 800 true).requirement .master) == .ordinary .masterNear
#guard ((trader 499 800).requirement .master) == .ordinary .masterMedium
#guard ((trader 499 800).requirement .navigationWatchOfficer) == .ordinary .deckWatch
#guard ((trader 499 800 true).requirement .navigationWatchOfficer) == .ordinary .nearDeckWatch
#guard ((trader 500 800 true).requirement .master) == .ordinary .masterMedium
#guard ((trader 2999 800).requirement .chiefMate) == .ordinary .chiefMateMedium
#guard ((trader 3000 800).requirement .chiefMate) == .ordinary .chiefMateLarge
#guard ((trader 3000 800).requirement .master) == .ordinary .masterLarge
#guard ((trader 499 800 true).requirement .master false true) == .individualTerms
#guard ((trader 500 800 true).requirement .master false true) == .ordinary .masterMedium
#guard ({ trader 500 800 with memberStateFlag := false } : Ship).requirement .master == .outsideDirective
#guard ({ trader 500 800 with seagoing := false } : Ship).requirement .master == .outsideDirective
#guard ({ trader 500 800 with use := .fishing } : Ship).requirement .master == .outsideDirective
#guard ({ trader 500 800 with use := .nonTradingPleasureYacht } : Ship).requirement .master == .outsideDirective

-- II/1: 12 months in the recorded programme or 36 months ordinary service; six supervised
-- bridge-watch months remain necessary in both. The certificate requires verified documents.
private def cadet : Evidence :=
  { evidence with
    age := 18, approvedSeaMonths := 12, approvedRecordedProgramme := true,
    supervisedWatchMonths := 6, radioRequirementsMet := true }
#guard (trader 500 900).ordinaryCandidate .navigationWatchOfficer cadet == some true
#guard !Ticket.deckWatch.eligible { cadet with approvedSeaMonths := 11 }
#guard !Ticket.deckWatch.eligible { cadet with approvedRecordedProgramme := false }
#guard Ticket.deckWatch.eligible { cadet with approvedRecordedProgramme := false, approvedSeaMonths := 36 }
#guard !Ticket.deckWatch.eligible { cadet with approvedSeaMonths := 36, supervisedWatchMonths := 5 }
#guard !Ticket.deckWatch.eligible { cadet with radioRequirementsMet := false }
#guard !Ticket.deckWatch.eligible { cadet with age := 17 }
#guard !Ticket.deckWatch.eligible { cadet with documentaryEvidenceVerified := false }
#guard !Ticket.deckWatch.eligible { cadet with identityAndMedicalFitness := false }
#guard Ticket.nearDeckWatch.eligible { evidence with
  age := 18, appropriateCoastalTrainingAndService := true,
  radioRequirementsMet := true }
#guard !Ticket.masterNear.eligible { evidence with age := 19, officerServiceMonths := 12 }
#guard Ticket.masterNear.eligible { evidence with age := 20, officerServiceMonths := 12 }

-- II/2: below 3,000 GT the chief mate can qualify without the additional twelve months
-- required on a 3,000 GT ship. Time in another capacity cannot be counted as chief mate.
private def navigatingOfficer : Evidence := { evidence with priorWatchQualification := true }
#guard (trader 2999 900).ordinaryCandidate .chiefMate navigatingOfficer == some true
#guard (trader 3000 900).ordinaryCandidate .chiefMate navigatingOfficer == some false
#guard Ticket.chiefMateLarge.eligible { navigatingOfficer with officerServiceMonths := 12 }
private def mate : Evidence := { navigatingOfficer with
  officerServiceMonths := 24,
  monthsAsSeniorDeputy := 12, shorterRoutePermitted := true }
#guard Ticket.masterLarge.eligible mate
#guard !Ticket.masterLarge.eligible { mate with shorterRoutePermitted := false }
#guard !Ticket.masterMedium.eligible { mate with officerServiceMonths := 23 }
#guard !Ticket.masterMedium.eligible { mate with monthsAsSeniorDeputy := 11 }
#guard Ticket.masterMedium.eligible { navigatingOfficer with officerServiceMonths := 36 }

-- III/1-3: size is assessed in kW of main propulsion, not in GT. In the lower band the
-- chief engineer criterion is service WHILE qualified as second, not service IN that post.
#guard (trader 9000 749.99).requirement .chiefEngineer == .outsideListedRequirements
#guard (trader 499 750).requirement .chiefEngineer == .ordinary .chiefEngineerMedium
#guard (trader 499 2999.99).requirement .chiefEngineer == .ordinary .chiefEngineerMedium
#guard (trader 499 3000).requirement .chiefEngineer == .ordinary .chiefEngineerLarge
private def juniorEngineer : Evidence :=
  { evidence with
    age := 18, combinedWorkshopAndSeaMonths := 36, engineDepartmentSeaMonths := 30,
    supervisedWatchMonths := 6 }
#guard Ticket.engineeringWatch.eligible juniorEngineer
#guard !Ticket.engineeringWatch.eligible { juniorEngineer with engineDepartmentSeaMonths := 29 }
#guard !Ticket.engineeringWatch.eligible { juniorEngineer with supervisedWatchMonths := 5 }
#guard Ticket.engineeringWatch.eligible { juniorEngineer with
  approvedRecordedProgramme := true,
  combinedWorkshopAndSeaMonths := 12, engineDepartmentSeaMonths := 6 }
private def engineer : Evidence := { evidence with
  priorWatchQualification := true, approvedSeaMonths := 24,
  monthsWhileQualifiedAsSecondEngineer := 12, assistantOrEngineerMonths := 12 }
#guard (trader 1000 2999).ordinaryCandidate .chiefEngineer engineer == some true
#guard (trader 1000 3000).ordinaryCandidate .chiefEngineer engineer == some false
#guard Ticket.secondEngineerMedium.eligible engineer
#guard !Ticket.secondEngineerLarge.eligible engineer
#guard Ticket.secondEngineerLarge.eligible { engineer with officerServiceMonths := 12 }
#guard !Ticket.chiefEngineerMedium.eligible { engineer with monthsWhileQualifiedAsSecondEngineer := 11 }
#guard Ticket.chiefEngineerLarge.eligible mate
#guard (trader 300 500).canServeAsChiefOnSecondEngineerTicket true true
#guard (trader 300 2999.99).canServeAsChiefOnSecondEngineerTicket true true
#guard !(trader 300 2999.99).canServeAsChiefOnSecondEngineerTicket true false
#guard !(trader 300 3000).canServeAsChiefOnSecondEngineerTicket true true

-- II/4-5, III/4-7: watch trainees, separate rating and able-seafarer routes, and the
-- technical qualifications route with three approved months. Only relevant service counts.
#guard (trader 1000 750).requirement .navigationWatchRating true == .outsideListedRequirements
#guard (trader 1000 750).requirement .engineWatchRating true == .outsideListedRequirements
#guard (trader 1000 750).requirement .ableDeck true == .ordinary .ableDeck
private def rating : Evidence := { evidence with
  age := 16, ratingWatchDutiesSupervised := true,
  approvedSeaMonths := 2, specialRatingTraining := true, documentaryEvidenceVerified := false }
#guard Ticket.deckRating.eligible rating
#guard Ticket.engineRating.eligible rating
#guard !Ticket.engineRating.eligible { rating with age := 15 }
#guard !Ticket.engineRating.eligible { rating with ratingWatchDutiesSupervised := false }
#guard !Ticket.deckRating.eligible { rating with approvedSeaMonths := 1 }
#guard Ticket.deckRating.eligible { rating with specialRatingTraining := false, ratingTrainingAndExperienceMonths := 6 }
private def able : Evidence := { rating with
  age := 18, priorWatchQualification := true,
  monthsAsQualifiedWatchRating := 6, additionalApprovedTraining := true }
#guard Ticket.ableEngine.eligible able
#guard !Ticket.ableDeck.eligible able
#guard Ticket.ableDeck.eligible { able with monthsAsQualifiedWatchRating := 12 }
#guard !Ticket.ableDeck.eligible { able with monthsAsQualifiedWatchRating := 17, additionalApprovedTraining := false }
#guard Ticket.ableDeck.eligible { able with monthsAsQualifiedWatchRating := 18, additionalApprovedTraining := false }
#guard !Ticket.electroOfficer.eligible { evidence with
  approvedRecordedProgramme := true,
  combinedWorkshopAndSeaMonths := 12, approvedSeaMonths := 5 }
#guard Ticket.electroOfficer.eligible { evidence with
  approvedRecordedProgramme := true,
  combinedWorkshopAndSeaMonths := 12, approvedSeaMonths := 6 }
#guard (trader 499 750).requirement .electroTechnicalOfficer false true == .individualTerms
#guard Ticket.electroRating.eligible { evidence with technicalTableQualifications := true, approvedSeaMonths := 3 }
#guard !Ticket.electroRating.eligible { evidence with technicalTableQualifications := true, approvedSeaMonths := 2 }
#guard Ticket.electroRating.eligible { evidence with additionalApprovedTraining := true, approvedSeaMonths := 6 }
#guard Ticket.electroRating.eligible { evidence with ratingTrainingAndExperienceMonths := 12 }

-- Arts. 4, 6, 12: expiry of the underlying certificate truncates an endorsement, and an
-- earlier suspension prevails. A recently expired certificate alone does not grant urgent leave.
private def jan : Date := ⟨2025, 1, 1⟩
#guard endorsementEndBy jan ⟨2035, 1, 1⟩ none == ⟨2030, 1, 1⟩
#guard endorsementEndBy jan ⟨2028, 1, 1⟩ none == ⟨2028, 1, 1⟩
#guard endorsementEndBy jan ⟨2028, 1, 1⟩ (some ⟨2026, 12, 12⟩) == ⟨2026, 12, 12⟩
#guard MemberStateDocument.masterOfficerTankerProficiency.hostDecision true true true false true == .requirementsOutstanding
#guard MemberStateDocument.masterOfficerTankerProficiency.hostDecision true true true true true == .endorseWithinScope
#guard MemberStateDocument.validArticle12Medical.hostDecision true true false false false == .accept
#guard MemberStateDocument.documentaryEvidence.hostDecision false true false false true == .outsideMemberStateProcedure
#guard hostAppealRight false true
#guard pendingRecognitionService ⟨2026, 1, 31⟩ ⟨2026, 4, 30⟩ true true true
#guard !pendingRecognitionService ⟨2026, 1, 31⟩ ⟨2026, 5, 1⟩ true true true
#guard !pendingRecognitionService jan ⟨2025, 3, 10⟩ true true false
#guard medicalCertificateRequired true true
#guard !medicalCertificateRequired false true
#guard !medicalCertificateRequired true false
#guard ordinaryMedicalEndBy jan 15 true true true == none
#guard ordinaryMedicalEndBy jan 16 true true true == some ⟨2026, 1, 1⟩
#guard ordinaryMedicalEndBy jan 17 true true true == some ⟨2026, 1, 1⟩
#guard ordinaryMedicalEndBy jan 18 true true true == some ⟨2027, 1, 1⟩
#guard ordinaryMedicalEndBy jan 18 false true true == none
#guard MedicalContinuation.expiredDuringVoyage.endBy jan ⟨2025, 2, 3⟩ == some ⟨2025, 2, 3⟩
#guard MedicalContinuation.expiredDuringVoyage.endBy jan ⟨2025, 5, 3⟩ == some ⟨2025, 4, 1⟩
#guard (MedicalContinuation.urgentCase false true).endBy jan ⟨2025, 2, 3⟩ == none
#guard (MedicalContinuation.urgentCase true false).endBy jan ⟨2025, 2, 3⟩ == none
#guard (MedicalContinuation.urgentCase true true).endBy jan ⟨2025, 2, 3⟩ == some ⟨2025, 2, 3⟩

-- Art. 13. A cargo officer returns on the fifth anniversary. Three qualifying months in
-- the last six can stand in for twelve in five years. A tanker going to polar waters needs
-- both additional competencies and each has a different sea service threshold.
private def returningOfficer : ContinuingService := {
  holder := .masterOrOfficer, certificate := .ordinary, servingOrReturning := true,
  lastGeneralAssessment := ⟨2020, 1, 1⟩, medicallyFitNow := true,
  professional := { monthsInFiveYears := 3, monthsInLastSix := 3 } }
#guard returningOfficer.meetsArticle13 jan == some true
#guard returningOfficer.meetsArticle13 ⟨2025, 1, 2⟩ == some false
#guard ({ returningOfficer with professional := { monthsInFiveYears := 11, monthsInLastSix := 2 } }).meetsArticle13 jan == some false
#guard ({ returningOfficer with professional := { monthsInFiveYears := 12 } }).meetsArticle13 jan == some true
#guard ({ returningOfficer with professional := { monthsInImmediateQualifyingRole := 3 } }).meetsArticle13 jan == some true
#guard ({ returningOfficer with professional := { passedApprovedTest := true } }).meetsArticle13 jan == some true
#guard ({ returningOfficer with medicallyFitNow := false }).meetsArticle13 jan == some false
#guard ({ returningOfficer with certificate := .regV3 }).meetsArticle13 jan == none
#guard ({ returningOfficer with certificate := .chapterVI }).meetsArticle13 jan == none
#guard ({ returningOfficer with certificate := .chapterVI, specialTrainingRequired := true }).meetsArticle13 jan == some false
#guard ({ returningOfficer with holder := .rating }).meetsArticle13 jan == none
private def polarTanker : ContinuingService := { returningOfficer with
  tanker := true, polar := true,
  tankerAssessment := some { onDate := jan, appropriateMonthsInFiveYears := 3 },
  polarAssessment := some { onDate := jan, appropriateMonthsInFiveYears := 2 } }
#guard polarTanker.meetsArticle13 jan == some true
#guard ({ polarTanker with tankerAssessment := some { onDate := jan, appropriateMonthsInFiveYears := 2 } }).meetsArticle13 jan == some false
#guard ({ polarTanker with polarAssessment := none }).meetsArticle13 jan == some false
#guard ({ polarTanker with polarAssessment := some { onDate := ⟨2019, 12, 31⟩, passedApprovedTest := true } }).meetsArticle13 jan == some false
#guard ({ polarTanker with polarAssessment := some { onDate := ⟨2025, 1, 2⟩, passedApprovedTest := true } }).meetsArticle13 jan == some false
#guard ({ polarTanker with polarAssessment := some { onDate := jan, performedEquivalentFunctions := true } }).meetsArticle13 jan == some true
#guard ({ polarTanker with tankerAssessment := some { onDate := jan, passedApprovedTest := true } }).meetsArticle13 jan == some false
#guard ({ returningOfficer with holder := .radioOperator, tanker := true }).meetsArticle13 jan == some true

-- Art. 17: a vacancy as master needs force majeure and the shortest possible replacement
-- period in addition to the general conditions. A radio vacancy also requires a radio rule.
private def vacancy : Dispensation := {
  exceptionalNecessity := true, authoritySatisfiedSafeAndQualified := true,
  masterOrChiefEngineer := false, radioOperator := false, lowerPost := .certificationRequired true }
#guard vacancy.mayGrant jan ⟨2025, 7, 1⟩
#guard !vacancy.mayGrant jan ⟨2025, 7, 2⟩
#guard !({ vacancy with masterOrChiefEngineer := true, forceMajeure := true }).mayGrant jan ⟨2025, 2, 1⟩
#guard ({ vacancy with masterOrChiefEngineer := true, forceMajeure := true, shortestPossible := true }).mayGrant jan ⟨2025, 2, 1⟩
#guard !({ vacancy with lowerPost := .certificationRequired false }).mayGrant jan ⟨2025, 2, 1⟩
#guard !({ vacancy with lowerPost := .noCertificationRequired true false false }).mayGrant jan ⟨2025, 2, 1⟩
#guard ({ vacancy with lowerPost := .noCertificationRequired true false true }).mayGrant jan ⟨2025, 2, 1⟩
#guard !({ vacancy with radioOperator := true }).mayGrant jan ⟨2025, 2, 1⟩
#guard ({ vacancy with radioOperator := true, radioRegulationsAllow := true }).mayGrant jan ⟨2025, 2, 1⟩

end EuLaw.Transport.SeafarerTraining.Tests
