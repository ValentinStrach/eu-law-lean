import EuLawLean.Social.ProfessionalQualifications

/-!
# Directive 2005/36/EC: tests

Realistic cases under the consolidated text of 29 October 2025. Public holidays are left out
(`[]`) unless stated; Reg. 1182/71 still moves deadlines off weekends.
-/

namespace EuLaw.Social.ProfessionalQualificationsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Social.ProfessionalQualifications

/-! ## Title II: services (Arts. 5 and 7) -/

/-- A mountain guide established in a State where the profession is not regulated, with 14 months
    of practice in the last ten years. -/
def guide : Provider :=
  { legallyEstablished := true, professionRegulated := false, monthsInLastTenYears := 14 }

-- Art. 5(1)(b): one year suffices today; it did not under the original two-year rule.
#guard freeProvision guide
#guard !freeProvisionWith practiceMonthsRequired2005 guide
-- Ten months are not enough.
#guard !freeProvision { guide with monthsInLastTenYears := 10 }
-- Unless the training leading to the profession is regulated (Art. 5(1)(b), last sentence).
#guard freeProvision { guide with monthsInLastTenYears := 0, trainingRegulated := true }
-- A regulated profession needs no practice at all.
#guard freeProvision { guide with monthsInLastTenYears := 0, professionRegulated := true }
-- Not temporary and occasional: Title II does not apply (Art. 5(2)).
#guard !freeProvision { guide with temporaryAndOccasional := false }
-- Not legally established: no free provision.
#guard !freeProvision { guide with legallyEstablished := false }

-- Art. 7(1): first move, declaration due; a declaration of 15 March 2026 covers 10 March 2027
-- but not 20 March 2027.
#guard declarationDue none ⟨2026, 3, 15⟩
#guard !declarationDue (some ⟨2026, 3, 15⟩) ⟨2027, 3, 10⟩
#guard !declarationDue (some ⟨2026, 3, 15⟩) ⟨2027, 3, 15⟩
#guard declarationDue (some ⟨2026, 3, 15⟩) ⟨2027, 3, 20⟩
-- Art. 4c(1): a card issued on 1 February 2026 dispenses with declarations until 1 August 2027.
#guard epcDispensesDeclaration ⟨2026, 2, 1⟩ ⟨2027, 8, 1⟩
#guard !epcDispensesDeclaration ⟨2026, 2, 1⟩ ⟨2027, 8, 2⟩

-- Art. 7(4): a prior check is possible for a first provision of a public health or safety
-- profession without automatic recognition only.
#guard priorCheckAllowed true true false
#guard !priorCheckAllowed false true false
#guard !priorCheckAllowed true false false
#guard !priorCheckAllowed true true true

-- Declaration received on Friday 15 January 2027: decision by Monday 15 February 2027.
#guard Date.ofDays (checkDeadline [] ⟨2027, 1, 15⟩) == ⟨2027, 2, 15⟩
-- Worst case under the difficulty procedure: notice on 15 February, solved by 15 March, decision
-- two months later, 15 May 2027 being a Saturday: Monday 17 May 2027.
#guard Date.ofDays (worstCaseDecision [] ⟨2027, 1, 15⟩) == ⟨2027, 5, 17⟩
-- A difficulty notified on 10 February and solved on 1 March: decision by 3 May 2027
-- (1 May 2027 is a Saturday).
#guard (CheckTrack.difficulty ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩).timely [] ⟨2027, 1, 15⟩
#guard Date.ofDays (checkDecisionDeadline [] ⟨2027, 1, 15⟩
  (.difficulty ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩)) == ⟨2027, 5, 3⟩
-- A notice sent after the first month is too late: the one-month deadline stands, and the
-- service may be provided from 16 February 2027.
#guard !(CheckTrack.difficulty ⟨2027, 2, 16⟩ ⟨2027, 3, 1⟩).timely [] ⟨2027, 1, 15⟩
#guard Date.ofDays (checkDecisionDeadline [] ⟨2027, 1, 15⟩
  (.difficulty ⟨2027, 2, 16⟩ ⟨2027, 3, 1⟩)) == ⟨2027, 2, 15⟩
#guard tacitPermission [] ⟨2027, 1, 15⟩ (.difficulty ⟨2027, 2, 16⟩ ⟨2027, 3, 1⟩) false
  ⟨2027, 2, 16⟩
-- A difficulty notified on 10 February but only solved on 30 April: the solution counts from
-- 10 March, so the decision is due on 10 May 2027.
#guard Date.ofDays (checkDecisionDeadline [] ⟨2027, 1, 15⟩
  (.difficulty ⟨2027, 2, 10⟩ ⟨2027, 4, 30⟩)) == ⟨2027, 5, 10⟩
-- Art. 7(4), fifth subparagraph: silence until 16 February 2027: the service may be provided.
#guard tacitPermission [] ⟨2027, 1, 15⟩ .normal false ⟨2027, 2, 16⟩
#guard !tacitPermission [] ⟨2027, 1, 15⟩ .normal false ⟨2027, 2, 15⟩
#guard !tacitPermission [] ⟨2027, 1, 15⟩ .normal true ⟨2027, 2, 16⟩
-- Aptitude test imposed on 15 February 2027: service possible by 15 March 2027.
#guard Date.ofDays (serviceAfterTestBy [] ⟨2027, 2, 15⟩) == ⟨2027, 3, 15⟩
-- Art. 7(3): titles.
#guard titleUsed false false == .establishmentTitle
#guard titleUsed true false == .hostTitle
#guard titleUsed false true == .hostTitle

/-! ## Title I: partial access (Art. 4f) -/

-- C-575/11 Nasiopoulos type case: a masseur-hydrotherapist seeking part of physiotherapy, the gap
-- amounting to the full programme, activity separable: partial access.
#guard grantsPartialAccess
  { fullyQualifiedInHome := true, differencesAmountToFullTraining := true, separable := true }
-- Comparable professions: compensation measures instead.
#guard !grantsPartialAccess
  { fullyQualifiedInHome := true, differencesAmountToFullTraining := false, separable := true }
-- Not separable, or refusal justified, or automatic recognition: no partial access.
#guard !grantsPartialAccess
  { fullyQualifiedInHome := true, differencesAmountToFullTraining := true, separable := false }
#guard !grantsPartialAccess
  { fullyQualifiedInHome := true, differencesAmountToFullTraining := true, separable := true,
    overridingReasonsForRefusal := true }
#guard !grantsPartialAccess
  { fullyQualifiedInHome := true, differencesAmountToFullTraining := true, separable := true,
    automaticRecognition := true }

-- Art. 3(3): third-country diploma with three certified years in the recognising State.
#guard thirdCountryQualificationCounts 3 true
#guard !thirdCountryQualificationCounts 2 true
#guard !thirdCountryQualificationCounts 5 false

/-! ## Title III, Chapter I: general system (Arts. 11, 13, 14) -/

-- Art. 11: post-secondary diplomas by duration.
#guard levelOfPostSecondary 6 == none
#guard levelOfPostSecondary 24 == some .c
#guard levelOfPostSecondary 36 == some .d
#guard levelOfPostSecondary 60 == some .e

-- Art. 13(2): a translator from a State that does not regulate the profession, with 18 months at
-- 50 % and 3 months full-time: exactly one year full-time equivalent.
def translator : Applicant :=
  { level := .d, homeRegulates := false,
    experience := [⟨18, 50⟩, ⟨3, 100⟩] }

#guard fteHundredths translator.experience == 1200
#guard eligible translator
-- One month less part-time: not enough.
#guard !eligible { translator with experience := [⟨16, 50⟩, ⟨3, 100⟩] }
-- Regulated education and training: no experience needed.
#guard eligible { translator with experience := [], regulatedTraining := true }
-- Art. 13(1): profession regulated in the home State.
#guard eligible { translator with experience := [], homeRegulates := true }
-- Art. 13(4): level (a) against (e) may be refused; (b) against (e) may not.
#guard mayRefuseLevelGap { translator with level := .a } .e
#guard !mayRefuseLevelGap { translator with level := .b } .e

/-- An engineer with substantial differences, nothing else special. -/
def engineerGap : Compensation := { substantialDifferences := true }

-- Art. 14(2): the applicant chooses (level (d) against (e)).
#guard applicantChooses engineerGap .d .e
-- Art. 14(3) fourth subparagraph: (b) against (d): the host stipulates.
#guard !applicantChooses engineerGap .b .d
-- (a) against (c): the host stipulates; (a) against (d): both may be imposed.
#guard !applicantChooses engineerGap .a .c
#guard measureLawful engineerGap .a .d (.both 12)
#guard !measureLawful engineerGap .d .e (.both 12)
-- Art. 14(3) first subparagraph: a lawyer (national law): the host stipulates.
#guard !applicantChooses { engineerGap with nationalLawProfession := true } .e .e
-- Art. 14(3): Art. 10(b) (a doctor without the practice for acquired rights).
#guard !applicantChooses { engineerGap with art10 := .b } .e .e
-- Art. 10(d) for a specialist nurse: the applicant chooses; for a dentist, the host stipulates.
#guard applicantChooses { engineerGap with art10 := .dOther } .e .e
#guard !applicantChooses { engineerGap with art10 := .dDoctorOrDentist } .e .e
-- Art. 10(a) with specific national rules for the self-employed: the host stipulates.
#guard !applicantChooses { engineerGap with art10 := .a, specificNationalRules := true } .c .c
#guard applicantChooses { engineerGap with art10 := .a } .c .c
-- Art. 14(5): experience covers the differences: no measure at all.
#guard !mayRequireCompensation { engineerGap with coveredByExperience := true }
#guard !measureLawful { engineerGap with coveredByExperience := true } .d .e .aptitudeTest
-- Art. 14(1): adaptation period of three years lawful, of 37 months not.
#guard measureLawful engineerGap .d .e (.adaptation 36)
#guard !measureLawful engineerGap .d .e (.adaptation 37)
-- Art. 14(7): test imposed on 31 March 2027: available by 30 September 2027.
#guard Date.ofDays (aptitudeTestDeadline [] ⟨2027, 3, 31⟩) == ⟨2027, 9, 30⟩
-- Art. 14(2): derogation notified with complete information on 28 December 2026: the
-- Commission may object until 30 March 2027 (28 March 2027 is Easter Sunday, 29 March Easter
-- Monday, a public holiday here).
#guard Date.ofDays (commissionObjectionDeadline [⟨2027, 3, 29⟩] ⟨2026, 12, 28⟩) ==
  ⟨2027, 3, 30⟩

/-! ## Title III, Chapter II: experience (Arts. 17 to 19) -/

/-- A self-employed carpenter (list I), six years, finished 1 March 2020, applying on
    1 June 2026. -/
def carpenter : Experience :=
  { list := .I, capacity := .selfEmployed, years := 6,
    ended := ⟨2020, 3, 1⟩, application := ⟨2026, 6, 1⟩ }

#guard recognisedByExperience carpenter
-- Art. 17(2): activity finished more than ten years before the application.
#guard !recognisedByExperience { carpenter with application := ⟨2030, 3, 2⟩ }
#guard recognisedByExperience { carpenter with application := ⟨2030, 3, 1⟩ }
-- Five years self-employed: not list I, but list II (Art. 18(1)(a)).
#guard !recognisedByExperience { carpenter with years := 5 }
#guard recognisedByExperience { carpenter with years := 5, list := .II }
-- Art. 17(1)(b): three years with three years of certified training, even if old.
#guard recognisedByExperience
  { carpenter with
    years := 3, trainingCertified := true, trainingYears := 3, application := ⟨2035, 1, 1⟩ }
-- Art. 17(1)(d): three years self-employed after five employed.
#guard recognisedByExperience { carpenter with years := 3, priorEmployedYears := 5 }
-- As a manager, point (d) of Art. 17 does not apply, but Art. 18(1)(d) does.
#guard !recognisedByExperience
  { carpenter with
    capacity := .manager, years := 3, priorEmployedYears := 5 }
#guard recognisedByExperience
  { carpenter with
    list := .II, capacity := .manager, years := 3, priorEmployedYears := 5 }
-- Art. 17(1)(e): five years as an executive, three with technical duties, three years of
-- training, an old activity.
#guard recognisedByExperience
  { carpenter with
    capacity := .executive, years := 5, technicalYears := 3, trainingCertified := true,
    trainingYears := 3, application := ⟨2035, 1, 1⟩ }
-- Only two of the five years with technical duties: point (e) fails.
#guard !recognisedByExperience
  { carpenter with
    capacity := .executive, years := 5, technicalYears := 2, trainingCertified := true,
    trainingYears := 3, application := ⟨2035, 1, 1⟩ }
-- Art. 17(3): a hairdresser cannot use point (e) (theorem `hairdressing_executive_excluded`),
-- but the same record qualifies for a list II activity under Art. 18(1)(e).
#guard !recognisedByExperience
  { carpenter with
    capacity := .executive, years := 5, technicalYears := 3, trainingCertified := true,
    trainingYears := 3, application := ⟨2035, 1, 1⟩, hairdressing := true }
#guard recognisedByExperience
  { carpenter with
    list := .II, capacity := .executive, years := 5, technicalYears := 3,
    trainingCertified := true, trainingYears := 3, application := ⟨2035, 1, 1⟩,
    hairdressing := true }
-- A manager throughout, four years and two years of training: Art. 17(1)(c), even if old.
#guard recognisedByExperience
  { carpenter with
    capacity := .manager, years := 4, trainingCertified := true, trainingYears := 2,
    application := ⟨2035, 1, 1⟩ }
#guard !recognisedByExperience
  { carpenter with
    capacity := .manager, years := 4, trainingCertified := true, trainingYears := 1,
    application := ⟨2035, 1, 1⟩ }
-- Employed only: never list I.
#guard !recognisedByExperience
  { carpenter with
    capacity := .employed, years := 10, trainingCertified := true, trainingYears := 3 }
-- Art. 18(1)(e) and (f): employed with training.
#guard recognisedByExperience
  { carpenter with
    list := .II, capacity := .employed, years := 5, trainingCertified := true, trainingYears := 3 }
#guard !recognisedByExperience
  { carpenter with
    list := .II, capacity := .employed, years := 5, trainingCertified := true, trainingYears := 2 }
#guard recognisedByExperience
  { carpenter with
    list := .II, capacity := .employed, years := 6, trainingCertified := true, trainingYears := 2 }
-- Art. 19(1)(b): two years and certified training, for list III.
#guard recognisedByExperience
  { carpenter with
    list := .III, years := 2, trainingCertified := true, trainingYears := 1 }
#guard !recognisedByExperience
  { carpenter with
    list := .II, years := 2, trainingCertified := true, trainingYears := 1 }
-- Art. 19(2): point (c) needs recency, point (b) does not.
#guard !recognisedByExperience
  { carpenter with
    list := .III, years := 2, priorEmployedYears := 3, application := ⟨2031, 1, 1⟩ }

/-! ## Title III, Chapter III: automatic recognition -/

/-- A doctor: six years, 5 600 hours. -/
def doctorTraining : Training := { months := 72, hours := 5600 }

#guard meetsMinimum .doctor doctorTraining
#guard !meetsMinimum .doctor { doctorTraining with months := 54 }
#guard !meetsMinimum .doctor { doctorTraining with hours := 5400 }
#guard !meetsMinimum .doctor { doctorTraining with universityAccess := false }

/-- A nurse: three years, 4 600 hours, 1 600 theory, 2 300 clinical, ten years of school. -/
def nurseTraining : Training :=
  { months := 36, hours := 4600, theoryHours := 1600, clinicalHours := 2300,
    generalEducationYears := 10 }

#guard meetsMinimum .nurse nurseTraining
-- Art. 31(3): clinical training below half of 4 600 hours.
#guard !meetsMinimum .nurse { nurseTraining with clinicalHours := 2299 }
-- Theory below a third (1 533 hours).
#guard !meetsMinimum .nurse { nurseTraining with theoryHours := 1533 }
-- Art. 31(1): nine years of general education.
#guard !meetsMinimum .nurse { nurseTraining with generalEducationYears := 9 }

-- Art. 34(2): dentists, five years and 5 000 hours.
#guard meetsMinimum .dentist { months := 60, hours := 5000 }
#guard !meetsMinimum .dentist { months := 60, hours := 4900 }
-- Art. 38(1): veterinary surgeons, five years; no hours.
#guard meetsMinimum .veterinarian { months := 60 }
#guard !meetsMinimum .veterinarian { months := 59 }

-- Arts. 40 and 41: midwives.
-- Route I, three years, 4 600 hours, 1 600 clinical.
#guard meetsMinimum .midwife { months := 36, hours := 4600, clinicalHours := 1600 }
-- Clinical below a third.
#guard !meetsMinimum .midwife { months := 36, hours := 4600, clinicalHours := 1500 }
-- Route II, 18 months, 3 000 hours: only with the practice certificate (Art. 41(1)(c)).
#guard !meetsMinimum .midwife { months := 18, hours := 3000, nurseQualified := true }
#guard meetsMinimum .midwife
  { months := 18, hours := 3000, nurseQualified := true, practiceCertificate := true }
-- Route II, two years and 3 600 hours (Art. 41(1)(b)).
#guard meetsMinimum .midwife { months := 24, hours := 3600, nurseQualified := true }
-- Art. 43(1a): route I after ten years of school, if started before 18 January 2016.
#guard meetsMinimum .midwife
  { months := 36, hours := 4600, clinicalHours := 1600, generalEducationYears := 10,
    started := ⟨2015, 9, 1⟩ }
#guard !meetsMinimum .midwife
  { months := 36, hours := 4600, clinicalHours := 1600, generalEducationYears := 10,
    started := ⟨2016, 9, 1⟩ }

-- Art. 44(2): pharmacists, five years with four at university and six months' traineeship.
#guard meetsMinimum .pharmacist { months := 60, universityMonths := 54, traineeshipMonths := 6 }
#guard !meetsMinimum .pharmacist { months := 60, universityMonths := 54, traineeshipMonths := 5 }
#guard !meetsMinimum .pharmacist { months := 60, universityMonths := 42, traineeshipMonths := 18 }

-- Art. 46: architects; five years, or four plus a two-year traineeship after the third year.
#guard meetsMinimum .architect { months := 60 }
#guard meetsMinimum .architect { months := 48, traineeshipMonths := 24 }
#guard !meetsMinimum .architect
  { months := 48, traineeshipMonths := 24, traineeshipAfterThirdYear := false }
#guard !meetsMinimum .architect { months := 48, traineeshipMonths := 18 }

-- Art. 23(4): a doctor trained in Lithuania from 1 September 1987 (before 11 March 1990) with
-- three consecutive years of practice: acquired rights.
def lithuanianDoctor : AcquiredRights :=
  { basis := .formerState .lithuania, trainingStarted := ⟨1987, 9, 1⟩, consecutiveYears := 3 }

#guard lithuanianDoctor.holds .doctor
#guard !{ lithuanianDoctor with consecutiveYears := 2 }.holds .doctor
#guard !{ lithuanianDoctor with trainingStarted := ⟨1990, 9, 1⟩ }.holds .doctor
-- Art. 23(4), third subparagraph: an Estonian veterinary surgeon needs five years in seven; an
-- Estonian doctor three in five.
def estonianVet : AcquiredRights :=
  { basis := .formerState .estonia, trainingStarted := ⟨1989, 9, 1⟩, consecutiveYears := 3 }

#guard !estonianVet.holds .veterinarian
#guard estonianVet.holds .doctor
#guard { estonianVet with consecutiveYears := 5 }.holds .veterinarian
-- Art. 23(3): former Czechoslovakia covers architects but not dental practitioners.
#guard { lithuanianDoctor with basis := .formerState .czechoslovakia }.holds .architect
#guard !{ lithuanianDoctor with basis := .formerState .czechoslovakia }.holds .dentist
-- Art. 23(1): a pharmacist whose training began before an Annex V reference date of
-- 1 October 1987; the general rule does not cover architects.
#guard { lithuanianDoctor with basis := .general ⟨1987, 10, 1⟩ }.holds .pharmacist
#guard !{ lithuanianDoctor with basis := .general ⟨1987, 10, 1⟩ }.holds .architect
-- Training of five years without the hours: recognised only through acquired rights.
#guard !automaticRecognition .doctor { months := 60, hours := 4000 } none
#guard automaticRecognition .doctor { months := 60, hours := 4000 } (some lithuanianDoctor)

-- Art. 21(4): new pharmacy (open 20 months) refused, unless three years of practice in the host
-- after recognition for other purposes.
#guard mayRefuseNewPharmacy true (some 20) false 0
#guard !mayRefuseNewPharmacy true (some 40) false 0
#guard !mayRefuseNewPharmacy true none true 3
#guard mayRefuseNewPharmacy true none true 2
#guard !mayRefuseNewPharmacy false none false 0

/-! ## Procedure (Art. 51) -/

-- Complete file on Monday 30 November 2026: three months end on Sunday 28 February 2027, so on
-- Monday 1 March 2027; with the extension, 1 April 2027.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 11, 30⟩ .generalSystem false) == ⟨2027, 3, 1⟩
#guard Date.ofDays (decisionDeadline [] ⟨2026, 11, 30⟩ .generalSystem true) == ⟨2027, 4, 1⟩
#guard Date.ofDays (decisionDeadline [] ⟨2026, 11, 30⟩ .experience true) == ⟨2027, 4, 1⟩
-- Chapter III: no extension.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 11, 30⟩ .automatic true) == ⟨2027, 3, 1⟩
-- The other reading of Art. 51(2) (four months from the file) gives 30 March 2027.
#guard Date.ofDays (periodEnd [] ⟨2026, 11, 30⟩ (.months 4)) == ⟨2027, 3, 30⟩
-- Art. 51(1): acknowledgement by 30 December 2026.
#guard Date.ofDays (ackDeadline [] ⟨2026, 11, 30⟩) == ⟨2026, 12, 30⟩

/-! ## European Professional Card (Arts. 4b to 4d) -/

-- Application on Monday 21 December 2026: acknowledgement by 28 December 2026.
#guard Date.ofDays (epcAckDeadline [] ⟨2026, 12, 21⟩) == ⟨2026, 12, 28⟩
-- No document missing: three weeks from the expiry of the week, 18 January 2027 (Art. 4c(1)).
#guard Date.ofDays (epcServicesDeadline [] ⟨2026, 12, 21⟩ none) == ⟨2027, 1, 18⟩
-- Missing documents received on 8 January 2027: the home State verifies by 8 February 2027.
#guard Date.ofDays (epcHomeDeadline [] ⟨2026, 12, 21⟩ (some ⟨2027, 1, 8⟩)) ==
  ⟨2027, 2, 8⟩
-- Host, Art. 14 case, transmitted 1 February 2027: 1 April 2027; with two extensions,
-- 29 April 2027; a third extension changes nothing.
#guard Date.ofDays (epcHostDeadline [] ⟨2027, 2, 1⟩ .compensationOrCheck 0) == ⟨2027, 4, 1⟩
#guard Date.ofDays (epcHostDeadline [] ⟨2027, 2, 1⟩ .compensationOrCheck 2) == ⟨2027, 4, 29⟩
#guard epcHostDeadline [] ⟨2027, 2, 1⟩ .compensationOrCheck 3 ==
  epcHostDeadline [] ⟨2027, 2, 1⟩ .compensationOrCheck 2
-- Host, automatic recognition case: one month, 1 March 2027.
#guard Date.ofDays (epcHostDeadline [] ⟨2027, 2, 1⟩ .automaticOrExperience 0) ==
  ⟨2027, 3, 1⟩
-- Art. 4d(5): no decision by 1 March: the card is deemed issued on 2 March.
#guard epcDeemedIssued [] ⟨2027, 2, 1⟩ .automaticOrExperience 0 false ⟨2027, 3, 2⟩
#guard !epcDeemedIssued [] ⟨2027, 2, 1⟩ .automaticOrExperience 0 false ⟨2027, 3, 1⟩
#guard !epcDeemedIssued [] ⟨2027, 2, 1⟩ .automaticOrExperience 0 true ⟨2027, 3, 2⟩

end EuLaw.Social.ProfessionalQualificationsTests
