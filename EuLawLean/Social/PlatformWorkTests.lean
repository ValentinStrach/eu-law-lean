import EuLawLean.Social.PlatformWork

/-!
# Tests: Directive (EU) 2024/2831, platform work

Concrete cases checked at build time. The platforms, persons and dates are invented
illustrations, not the law or practice of any Member State. No public holidays are used unless
stated.
-/

namespace EuLaw.Social.PlatformWorkTests

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Social.PlatformWork

-- Dates (Arts. 29, 30, 31)
#guard inForce == ⟨2024, 12, 1⟩
#guard transpositionDeadline == ⟨2026, 12, 2⟩
#guard reviewDate == ⟨2029, 12, 2⟩

-- Art. 2: services
def delivery : Service :=
  { atDistanceElectronic := true, atRecipientRequest := true, organisesPaidWork := true,
    usesAutomatedSystems := true }
def homeSharing : Service := { delivery with assetSharing := true }
def resaleSite : Service := { delivery with nonProfessionalResale := true }
def noAlgorithms : Service := { delivery with usesAutomatedSystems := false }

#guard delivery.isDigitalLabourPlatform
#guard !homeSharing.isDigitalLabourPlatform
#guard !resaleSite.isDigitalLabourPlatform
#guard !noAlgorithms.isDigitalLabourPlatform

-- Art. 2(1)(b) to (d): engagements
def courier : Engagement := { service := delivery, employment := false }
def employedRider : Engagement := { service := delivery, employment := true }
def viaAgency : Engagement := { courier with counterparty := .intermediary }
def outsideUnion : Engagement := { courier with performedInUnion := false }
def thirdCountryPlatform : Engagement := { courier with platformEstablishedInUnion := false }
def shopOwner : Engagement := { courier with businessUserP2B := true }

#guard courier.isPlatformWork && !courier.isPlatformWorker
#guard employedRider.isPlatformWorker
#guard viaAgency.isPlatformWork
#guard !outsideUnion.isPlatformWork
#guard protects .art7 thirdCountryPlatform

-- Scope per provision (Arts. 7 to 16)
#guard protects .art9 courier && protects .art11 courier
#guard !protects .art12 courier && !protects .art16 courier
#guard protects .art12 employedRider && protects .art16 employedRider
#guard !protects .art11 shopOwner && protects .art10 shopOwner

-- Art. 5: the presumption
def riderCase : StatusCase :=
  { controlFacts := true, platformProvesNoEmployment := false, personProvesEmployment := false,
    day := ⟨2027, 3, 15⟩ }
def rebutted : StatusCase := { riderCase with platformProvesNoEmployment := true }
def noControl : StatusCase := { riderCase with controlFacts := false }
def taxCase : StatusCase := { riderCase with proceedings := .tax }
def taxOptIn : StatusCase := { taxCase with nationalOptIn := true }
def oldDay : StatusCase := { riderCase with day := ⟨2026, 12, 1⟩ }
def firstDay : StatusCase := { riderCase with day := ⟨2026, 12, 2⟩ }

#guard employmentFound riderCase
#guard !employmentFound rebutted
#guard !employmentFound noControl
#guard !presumed taxCase && presumed taxOptIn
#guard !presumed oldDay && presumed firstDay
#guard mayInitiate .person false false && !mayInitiate .representatives false false

-- Art. 7: prohibited processing
def moodScan : Operation := { system := .monitoring, emotionalData := true }
def chatReading : Operation := { system := .decisionMaking, privateConversation := true }
def unionPredictor : Operation := { system := .decisionMaking, predictsFundamentalRights := true }
def healthInference : Operation := { system := .decisionMaking, infers := [.health] }
def faceMatch : Operation := { system := .monitoring, biometricIdentification := true }
def gpsOnShift : Operation := { system := .monitoring, isCollection := true }
def gpsOffShift : Operation := { gpsOnShift with personOnDuty := false }
def candidateMood : Operation := { moodScan with stage := .recruitment }
def scoringTool : Operation := { system := .otherAutomated, emotionalData := true }
def paperFile : Operation := { system := .nonAutomated, emotionalData := true }

#guard prohibited7 moodScan && prohibited7 chatReading && prohibited7 unionPredictor
#guard prohibited7 healthInference && prohibited7 faceMatch
#guard !prohibited7 gpsOnShift && prohibited7 gpsOffShift
#guard prohibited7 candidateMood && prohibited7 scoringTool
#guard !prohibited7 paperFile

-- Art. 8: DPIA
#guard dpiaRequired8 .monitoring && dpiaRequired8 .decisionMaking
#guard !dpiaRequired8 .nonAutomated
#guard !art8Compliant .decisionMaking ⟨true, false, true⟩
#guard art8Compliant .decisionMaking ⟨true, true, true⟩

-- Art. 9: information
def fullInfo : List InfoItem :=
  [.m_inUse, .m_dataCategories, .m_aim, .m_recipients, .d_inUse, .d_decisionCategories,
    .d_parameters, .d_grounds, .c_allDecisionCategories]
def monitoringOnly : List InfoItem := [.m_inUse, .m_dataCategories, .m_aim, .m_recipients]

#guard infoComplete fullInfo true true false
#guard !infoComplete monitoringOnly true false false
#guard infoComplete (monitoringOnly ++ [.c_allDecisionCategories]) true false false
#guard (requiredItems true true true).length == 9
#guard timely .firstWorkingDay ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩
#guard !timely .beforeChange ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩
#guard timely .beforeRecruitment ⟨2027, 2, 1⟩ ⟨2027, 1, 29⟩
#guard triggers .authority == [.onRequest] && comprehensive .workersRepresentatives
#guard portability9_6 ratingsCase true && !portability9_6 ratingsCase false

-- Art. 10: evaluation every two years (Friday 4 December 2026 + 2 years = Monday 4 Dec 2028)
#guard Date.ofDays (evaluationDue [] ⟨2026, 12, 4⟩) == ⟨2028, 12, 4⟩
#guard evaluationTimely [] ⟨2026, 12, 4⟩ ⟨2028, 11, 30⟩
#guard !evaluationTimely [] ⟨2026, 12, 4⟩ ⟨2028, 12, 5⟩
#guard stepsRequired10_3 true false && !stepsRequired10_3 false false
#guard !lawful10_5 .suspendAccount false && lawful10_5 .suspendAccount true
#guard lawful10_5 .other false

-- Art. 11: review within two weeks of receipt
-- Request received Monday 1 March 2027: reply by Monday 15 March 2027.
#guard Date.ofDays (reviewReplyDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 3, 15⟩
-- Received Saturday 6 March 2027: day 14 is Saturday 20 March, moved to Monday 22 March.
#guard Date.ofDays (reviewReplyDeadline [] ⟨2027, 3, 6⟩) == ⟨2027, 3, 22⟩
-- Decision adopted Friday 17 December 2027, holiday on 31 December: rectify by 3 January 2028.
def newYear : List Date := [⟨2027, 12, 31⟩]
#guard Date.ofDays (rectificationDeadline newYear ⟨2027, 12, 17⟩) == ⟨2028, 1, 3⟩
#guard statementTimely ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ && !statementTimely ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩
#guard writtenStatementDue .refusePayment true && !writtenStatementDue .other true
#guard !writtenStatementDue .terminateAccount false
#guard remedy true == .rectify && remedy false == .compensate

-- Arts. 12 to 16
#guard art12Compliant ⟨true, true, true, false⟩ && !art12Compliant ⟨true, true, true, true⟩
#guard !expertPaidByPlatform 250 true && expertPaidByPlatform 251 true
#guard !expertPaidByPlatform 5000 false
#guard directInformationDue false && !directInformationDue true
#guard nonWorkerRepMay .art11_2 true true && !nonWorkerRepMay .other true true
#guard !nonWorkerRepMay .art9_1 false true
#guard declarationRequired employedRider && !declarationRequired courier

-- Art. 17: updates every six months, yearly for SMEs where the Member State so provides
#guard updateMonths false true == 6 && updateMonths true true == 12 && updateMonths true false == 6
#guard Date.ofDays (nextUpdateDue [] ⟨2027, 1, 15⟩ false false) == ⟨2027, 7, 15⟩
#guard Art17Item.onlyOnRequest .c_averages && !Art17Item.onlyOnRequest .a_numbers

-- Art. 23: dismissal
def dismissal : DismissalCase :=
  { personEstablishesFacts := true, platformProvesOtherGrounds := false,
    personProvesGround := false }
def criminalTrial : DismissalCase := { dismissal with criminal := true }
def inquiry : DismissalCase := { dismissal with inquisitorial := true }

#guard prohibitedDismissal dismissal
#guard !prohibitedDismissal { dismissal with platformProvesOtherGrounds := true }
#guard !burdenShifted criminalTrial && burdenShifted { criminalTrial with criminalShift := true }
#guard !burdenShifted inquiry && burdenShifted { inquiry with inquisitorialShift := true }

-- Art. 24(1): Art. 83(5) GDPR cap, in euros
#guard maxFine (.undertaking 100000000) == 20000000
#guard maxFine (.undertaking 2000000000) == 80000000

-- Art. 28: collective agreements
#guard collectiveDerogation 12 false && collectiveDerogation 13 false
#guard !collectiveDerogation 17 false && collectiveDerogation 17 true
#guard !collectiveDerogation 7 true

end EuLaw.Social.PlatformWorkTests
