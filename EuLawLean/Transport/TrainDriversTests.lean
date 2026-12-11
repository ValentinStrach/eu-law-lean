import EuLawLean.Transport.TrainDrivers

/-!
# Directive 2007/59/EC: concrete cases

Drivers, lines and dates are invented illustrations.
-/

namespace EuLaw.Transport.TrainDrivers.Tests

open EuLaw.Time EuLaw.Transport.TrainDrivers
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 36, 38) -/

#guard entryIntoForceDate == ⟨2007, 12, 4⟩
#guard transpositionLastDay < ⟨2009, 12, 4⟩
#guard !transpositionBinding .malta false
#guard transpositionBinding .malta true
#guard transpositionBinding .austria false

/-! ## Age (Art. 10) -/

-- Born 10 May 2006: 17 the day before the 2024 birthday, 18 on it.
#guard ageAt ⟨2006, 5, 10⟩ ⟨2024, 5, 9⟩ == 17
#guard ageAt ⟨2006, 5, 10⟩ ⟨2024, 5, 10⟩ == 18
-- Born 29 February 2008: reaches 18 on 1 March 2026 (Assumption 1).
#guard ageAt ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ == 17
#guard ageAt ⟨2008, 2, 29⟩ ⟨2026, 3, 1⟩ == 18
#guard !nationalMinimumOk 17
#guard nationalMinimumOk 18

/-- Art. 11: a candidate with all examinations passed, born 10 May 2006. -/
def candidate : Applicant :=
  { birth := ⟨2006, 5, 10⟩, yearsOfEducation := 12, level3Training := true,
    medicalPassed := true, psychologicalPassed := true, generalCompetencePassed := true }

-- A Member State using the age of 18 may issue in June 2024; one using 20 may not.
#guard mayIssueLicence 18 candidate ⟨2024, 6, 1⟩
#guard !mayIssueLicence 20 candidate ⟨2024, 6, 1⟩
#guard mayIssueLicence 20 candidate ⟨2026, 6, 1⟩
-- Art. 11(1): eight years of education are not enough.
#guard !mayIssueLicence 18 { candidate with yearsOfEducation := 8 } ⟨2024, 6, 1⟩

/-! ## Territorial validity (Arts. 7, 10, 37(3)) -/

/-- Art. 10: licence issued by Austria to the candidate at 18. -/
def youngLicence : Licence := { issuer := .austria, holderBirth := ⟨2006, 5, 10⟩, issued := ⟨2024, 6, 3⟩ }

/-- Art. 7(1): licence issued by Germany to a driver aged 31. -/
def fullLicence : Licence := { issuer := .germany, holderBirth := ⟨1990, 3, 1⟩, issued := ⟨2021, 9, 15⟩ }

/-- Art. 37(3): licence with a medical exemption for Belgium and Luxembourg. -/
def exemptLicence : Licence :=
  { issuer := .belgium, holderBirth := ⟨1960, 1, 1⟩, issued := ⟨2011, 1, 1⟩,
    medicalExemption := some [.belgium, .luxembourg] }

#guard youngLicence.under20
#guard youngLicence.validIn .austria
#guard !youngLicence.validIn .germany
#guard !fullLicence.under20
#guard fullLicence.validIn .germany
#guard fullLicence.validIn .austria
#guard exemptLicence.validIn .luxembourg
#guard !exemptLicence.validIn .france

/-! ## Ten-year validity (Art. 14) -/

#guard fullLicence.expiry == ⟨2031, 9, 15⟩
#guard fullLicence.inValidityPeriod ⟨2031, 9, 14⟩
#guard !fullLicence.inValidityPeriod ⟨2031, 9, 15⟩
#guard issueDeadline ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩

/-! ## Medical periodicity (Annex II 3.1) -/

-- Born 1 March 1990, examined 1 March 2023 at 33: due 1 March 2026.
#guard nextMedicalDue ⟨1990, 3, 1⟩ ⟨2023, 3, 1⟩ == ⟨2026, 3, 1⟩
-- Born 1 January 1970, examined 1 July 2024 at 54: due 1 July 2027 (main reading) or by the
-- 56th birthday, 1 January 2026 (stricter reading): the readings differ.
#guard nextMedicalDue ⟨1970, 1, 1⟩ ⟨2024, 7, 1⟩ == ⟨2027, 7, 1⟩
#guard nextMedicalDueAnnualFrom55 ⟨1970, 1, 1⟩ ⟨2024, 7, 1⟩ == ⟨2026, 1, 1⟩
-- Examined at 56 on 1 July 2026: due 1 July 2027.
#guard nextMedicalDue ⟨1970, 1, 1⟩ ⟨2026, 7, 1⟩ == ⟨2027, 7, 1⟩
#guard nextMedicalDueAnnualFrom55 ⟨1970, 1, 1⟩ ⟨2026, 7, 1⟩ == ⟨2027, 7, 1⟩
-- Annex II 3.2: ECG at the periodic examination from 40.
#guard !ecgRequired ⟨1990, 3, 1⟩ ⟨2026, 2, 28⟩
#guard ecgRequired ⟨1980, 3, 1⟩ ⟨2026, 2, 28⟩
#guard additionalExamMayBeOrdered 30
#guard !additionalExamMayBeOrdered 29

/-- Art. 16(1): upkeep of the German licence, last medical examination 1 March 2023. -/
def fullUpkeep : LicenceUpkeep := { lastMedical := ⟨2023, 3, 1⟩ }

#guard licenceValidAt fullLicence fullUpkeep ⟨2026, 3, 1⟩
#guard !licenceValidAt fullLicence fullUpkeep ⟨2026, 3, 2⟩
#guard !licenceValidAt fullLicence { fullUpkeep with suspended := true } ⟨2025, 1, 1⟩

/-! ## Vision and hearing (Annex II 1.2, 1.3) -/

#guard visionOk { acuity := 100, worseEye := 60, myopia := 300 }
#guard !visionOk { acuity := 100, worseEye := 40 }
#guard !visionOk { acuity := 100, worseEye := 80, myopia := 900 }
#guard visionOk { acuity := 100, worseEye := 80, myopia := 900, correctionDerogation := true }
#guard hearingGuidelinesMet 35 40 45
#guard !hearingGuidelinesMet 35 40 50

/-! ## Certificate and driving (Arts. 4, 7(2), 16(2), 17) -/

/-- Art. 7(2): a line in Austria. -/
def wienSalzburg : Infra := { state := .austria, line := 101 }
/-- Art. 7(2): a line in Germany, across the border from Salzburg. -/
def salzburgMuenchen : Infra := { state := .germany, line := 202 }

/-- Art. 4(1)(b): certificate of the young driver for both lines, category B, stock 1. -/
def youngCertificate : Certificate :=
  { categories := [.B], rollingStock := [1], infrastructures := [wienSalzburg, salzburgMuenchen],
    rollingStockCheck := ⟨⟨2024, 6, 3⟩, ⟨2025, 6, 1⟩⟩,
    infraCheck := ⟨⟨2024, 6, 3⟩, ⟨2025, 6, 1⟩⟩ }

/-- Art. 16(1): upkeep of the young driver's licence. -/
def youngUpkeep : LicenceUpkeep := { lastMedical := ⟨2024, 5, 20⟩ }

-- Art. 10: drives in Austria, but not on the German line even with a certificate for it.
#guard mayDrive youngLicence youngUpkeep youngCertificate wienSalzburg 1 .B none ⟨2025, 7, 1⟩
#guard !mayDrive youngLicence youngUpkeep youngCertificate salzburgMuenchen 1 .B none ⟨2025, 7, 1⟩
-- Art. 4(3): no category A on this certificate; Art. 7(2): no stock 2.
#guard !mayDrive youngLicence youngUpkeep youngCertificate wienSalzburg 1 .A none ⟨2025, 7, 1⟩
#guard !mayDrive youngLicence youngUpkeep youngCertificate wienSalzburg 2 .B none ⟨2025, 7, 1⟩
-- Annex VII(b): more than one year off the route since 1 June 2025.
#guard !mayDrive youngLicence youngUpkeep youngCertificate wienSalzburg 1 .B none ⟨2026, 6, 2⟩
-- Art. 17: cessation of employment.
#guard !mayDrive youngLicence youngUpkeep youngCertificate.cease wienSalzburg 1 .B none ⟨2025, 7, 1⟩

/-- Art. 4(1)(b): a German driver's certificate covering only the Austrian line. -/
def fullCertificate : Certificate :=
  { categories := [.A, .B], rollingStock := [1], infrastructures := [wienSalzburg],
    rollingStockCheck := ⟨⟨2024, 1, 10⟩, ⟨2025, 1, 10⟩⟩,
    infraCheck := ⟨⟨2024, 1, 10⟩, ⟨2025, 1, 10⟩⟩,
    languageCheck := some ⟨⟨2024, 1, 10⟩, ⟨2025, 1, 10⟩⟩ }

/-- Art. 4(2)(a): diversion onto the German line with a certified driver alongside. -/
def diversion : PilotArrangement :=
  { case := .disturbance, certifiedDriverAlongside := true, managerInformed := true }

#guard mayDrive fullLicence fullUpkeep fullCertificate wienSalzburg 1 .B none ⟨2025, 7, 1⟩
#guard !mayDrive fullLicence fullUpkeep fullCertificate salzburgMuenchen 1 .B none ⟨2025, 7, 1⟩
#guard mayDrive fullLicence fullUpkeep fullCertificate salzburgMuenchen 1 .B (some diversion) ⟨2025, 7, 1⟩
-- Art. 4(2)(c): one-off freight without the manager's agreement.
#guard !pilotApplies { diversion with case := .oneOffFreight }
#guard pilotApplies { diversion with case := .oneOffFreight, managerAgrees := true }
-- Art. 4(2), third subparagraph: manager not informed beforehand.
#guard !pilotApplies { diversion with managerInformed := false }
-- Art. 10: the pilot does not help the young driver abroad.
#guard !mayDrive youngLicence youngUpkeep { youngCertificate with infrastructures := [wienSalzburg] } salzburgMuenchen 1 .B (some diversion) ⟨2025, 7, 1⟩

/-! ## Annex VII -/

/-- Annex VII: a record checked 1 January 2024, last on the route 1 March 2024. -/
def rec2024 : CheckRecord := ⟨⟨2024, 1, 1⟩, ⟨2024, 3, 1⟩⟩

#guard checkCurrent false rec2024 ⟨2027, 1, 1⟩
#guard !checkCurrent false rec2024 ⟨2027, 1, 2⟩
#guard checkCurrent true rec2024 ⟨2025, 3, 1⟩
#guard !checkCurrent true rec2024 ⟨2025, 3, 2⟩

/-! ## Language, scope, tasks, controls -/

#guard languageOk .B1 false
#guard !languageOk .A2 false
#guard languageOk .A2 true
#guard pilotDurationOk [12, 12, 12]
#guard !pilotDurationOk [24, 18]
#guard pilotDecisionDeadline ⟨2026, 1, 1⟩ == ⟨2026, 3, 2⟩

/-- Art. 2(3)(a): a tram driver of a public transport operator also holding a safety
    certificate. -/
def tramDriver : Activity :=
  { forCertifiedUndertaking := true, forAuthorisedManager := false, exclusivelyOn := some .lightRail }

#guard inScope tramDriver
#guard !nationalMeasuresApply [.lightRail] tramDriver
#guard nationalMeasuresApply [] tramDriver
#guard !inScope { forCertifiedUndertaking := false, forAuthorisedManager := false }

#guard !(CompetentAuthority.isValid { isSafetyAuthority := false })
#guard !delegationAllowed .g false false false
#guard !delegationAllowed .a true false false
#guard delegationAllowed .a true true false
#guard delegationAllowed .e true false false

#guard incapacityReportable ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩
#guard !incapacityReportable ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩
#guard responseDeadline ⟨2026, 3, 2⟩ == ⟨2026, 3, 30⟩
#guard commissionOpinionDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard nextAssessmentDue ⟨2021, 6, 30⟩ == ⟨2026, 6, 30⟩

-- Art. 37 with an illustrative parameter date, 1 January 2010, registers set up 1 June 2011.
#guard crossBorderDeadline ⟨2010, 1, 1⟩ == ⟨2012, 1, 1⟩
#guard newDocumentsDeadline ⟨2011, 6, 1⟩ == ⟨2013, 6, 1⟩
#guard allDriversDeadline ⟨2011, 6, 1⟩ == ⟨2018, 6, 1⟩

end EuLaw.Transport.TrainDrivers.Tests
