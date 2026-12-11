import EuLawLean.CriminalProcedure.ViolenceAgainstWomen

/-!
# Directive (EU) 2024/1385: tests

Worked cases for `ViolenceAgainstWomen.lean`. The cases are invented and typical of the
situations the Directive addresses: FGM performed on a girl abroad, a forced marriage, a deepfake
posted online, cyber stalking with a tracking app, cyber flashing, doxing, a helpline and a
shelter.
-/

namespace EuLaw.CriminalProcedure.ViolenceAgainstWomenTests

open EuLaw.Time EuLaw.CriminalProcedure.ViolenceAgainstWomen
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 39, 45, 49 to 51) -/

-- Art. 50: published 24 May 2024, in force 13 June 2024.
#guard entryIntoForce == ⟨2024, 6, 13⟩
-- Art. 49(1): transposition by 14 June 2027.
#guard !obligationsApply ⟨2027, 6, 13⟩
#guard obligationsApply ⟨2027, 6, 14⟩
#guard actionPlanDeadline == ⟨2029, 6, 14⟩
#guard evaluationInformationDeadline == ⟨2032, 6, 14⟩
-- Recitals 93 and 94: Ireland bound, Denmark not.
#guard bound .ireland
#guard !bound .denmark

/-! ## Arts. 2 to 8: offences -/

/-- Art. 3(a): a mutilation performed on a girl. -/
def fgmOnGirl : Facts := { intentional := true, genitalMutilation := true }
/-- Art. 3(b): parents procuring the mutilation of their daughter. -/
def parentsArrangedIt : Facts :=
  { intentional := true, coercedOrProcured := true, victimFemale := true }
/-- Art. 4(a): a forced wedding. -/
def forcedWedding : Facts := { intentional := true, forcedIntoMarriage := true }
/-- Art. 4(b): a young woman lured abroad on a pretext holiday to be married. -/
def holidayTrap : Facts :=
  { intentional := true, luredToOtherCountry := true, purposeForcedMarriage := true }
/-- Art. 5(1)(b): a sexually explicit deepfake posted publicly. -/
def deepfakePost : Facts :=
  { intentional := true, viaICT := true, manipulated := true, madePublic := true,
    appearsSexuallyExplicit := true, likelySeriousHarm := true }
/-- Art. 5(1)(b): the same post with consent. -/
def consentedPost : Facts := { deepfakePost with consent := true }
/-- Art. 6: a tracking app installed on a partner phone. -/
def trackingApp : Facts :=
  { intentional := true, viaICT := true, repeatedOrContinuous := true, surveillance := true,
    likelySeriousHarm := true }
/-- Art. 6: a tracker authorised by law. -/
def policeTracking : Facts := { trackingApp with legalAuthorisation := true }
/-- Art. 7(c): unsolicited genital images. -/
def flashing : Facts :=
  { intentional := true, viaICT := true, unsolicitedGenitalImage := true,
    likelySeriousPsychologicalHarm := true }
/-- Art. 7(d): publication of an address to incite attacks. -/
def doxingPost : Facts :=
  { intentional := true, viaICT := true, madePublic := true, personalData := true,
    purposeInciteHarm := true }
/-- Art. 8(1): a video inciting hatred against women. -/
def hateVideo : Facts :=
  { intentional := true, viaICT := true, incitesViolenceOrHatred := true, genderGroup := true,
    publicDissemination := true }

-- Art. 3(a) and (b).
#guard constituted .fgm fgmOnGirl
#guard constituted .fgmCoercing parentsArrangedIt
#guard !constituted .fgmCoercing { parentsArrangedIt with victimFemale := false }
-- Art. 4(a) and (b).
#guard constituted .forcedMarriage forcedWedding
#guard constituted .luringForMarriage holidayTrap
-- Art. 5(1)(b): a deepfake is an offence; with consent it is not.
#guard constituted .deepfake deepfakePost
#guard !constituted .deepfake consentedPost
-- Art. 6: a tracking app is cyber stalking; an authorised police tracker is not.
#guard constituted .cyberStalking trackingApp
#guard !constituted .cyberStalking policeTracking
-- Art. 7(c) and (d).
#guard constituted .cyberFlashing flashing
#guard constituted .doxing doxingPost
-- Art. 8(2): with the option used, incitement must also disturb public order or be threatening.
#guard punishable false .cyberIncitement hateVideo
#guard !punishable true .cyberIncitement hateVideo
#guard punishable true .cyberIncitement { hateVideo with threateningAbusiveInsulting := true }
-- Art. 8(2) does not affect other offences.
#guard punishable true .doxing doxingPost
-- Art. 2(c) and (g): a child witnessing domestic violence is a victim; a cared-for parent is a
-- dependant.
#guard isVictim false true
#guard isDependant false true true false

/-! ## Art. 9: participation -/

#guard mustCriminalise .attempt .fgm
#guard mustCriminalise .attempt .luringForMarriage
#guard !mustCriminalise .attempt .deepfake
#guard mustCriminalise .incitement .cyberMobbing
#guard !mustCriminalise .incitement .cyberThreats
#guard mustCriminalise .aidingAbetting .cyberIncitement

/-! ## Arts. 10 and 11: penalties -/

-- Art. 10(2): a national maximum of four years for FGM is too low, six is enough.
#guard !penaltyCompliant .principal .fgm true 48
#guard penaltyCompliant .principal .fgm true 72
-- Art. 10(3): three years for forced marriage.
#guard penaltyCompliant .principal .forcedMarriage true 36
#guard !penaltyCompliant .principal .forcedMarriage true 30
-- Art. 10(4): one year for doxing; cyber flashing has no minimum.
#guard !penaltyCompliant .principal .doxing true 6
#guard penaltyCompliant .principal .cyberFlashing true 6
-- Art. 10(1): a fine-only regime that is not dissuasive fails anyway.
#guard !penaltyCompliant .principal .cyberFlashing false 6
-- Assumption: the minima do not apply to attempt.
#guard penaltyCompliant .attempt .fgm true 24
-- Art. 11: FGM on a child by two persons; joint action does not aggravate cyber mobbing.
/-- Art. 11(c) and (e): FGM on a child by two persons acting together. -/
def fgmCircumstances : List Circumstance := [.againstChild, .jointly]
#guard aggravatingInCase (fun _ => false) .fgm fgmCircumstances == fgmCircumstances
#guard aggravatingInCase (fun _ => false) .cyberMobbing [.jointly, .publicRole] == [.publicRole]
#guard aggravatingInCase (fun c => c == .againstChild) .fgm [.againstChild, .honour] == [.honour]

/-! ## Art. 12: jurisdiction -/

-- FGM committed abroad by a national: jurisdiction, no double criminality, no report condition.
/-- Art. 12(1)(b): an offence abroad by a national. -/
def abroadByNational : Links := { offenderNational := true }
#guard mandatoryJurisdiction .principal .fgm abroadByNational
#guard doubleCriminalityExcluded .fgm abroadByNational
#guard !doubleCriminalityExcluded .doxing abroadByNational
#guard reportConditionExcluded abroadByNational
-- A deepfake hosted abroad and viewed from the territory.
/-- Art. 12(3): material accessed from the territory. -/
def viewedHere : Links := { ictFromTerritory := true }
#guard mandatoryJurisdiction .principal .deepfake viewedHere
#guard !mandatoryJurisdiction .principal .forcedMarriage viewedHere
#guard mandatoryJurisdiction .incitement .forcedMarriage viewedHere
-- Art. 12(2): a victim resident here, offence abroad by a foreigner: optional.
/-- Art. 12(2)(a): a resident victim of an offence abroad. -/
def residentVictim : Links := { victimNationalOrResident := true }
#guard !mandatoryJurisdiction .principal .fgm residentVictim
#guard optionalJurisdiction residentVictim

/-! ## Art. 13: limitation -/

-- A girl born 10 March 2012, cut on 5 August 2020: the period starts on 10 March 2030 at the
-- earliest.
/-- Art. 13(2): birth date of the victim. -/
def girlBirth : Date := ⟨2012, 3, 10⟩
#guard adulthood girlBirth == ⟨2030, 3, 10⟩
#guard limitationEarliestStart .fgm ⟨2020, 8, 5⟩ girlBirth == ⟨2030, 3, 10⟩
#guard !startCompliant .fgm ⟨2020, 8, 5⟩ girlBirth ⟨2020, 8, 5⟩
#guard startCompliant .fgm ⟨2020, 8, 5⟩ girlBirth ⟨2030, 3, 10⟩
-- With a national period of 10 years it ends on 10 March 2040.
#guard limitationEnd ⟨2030, 3, 10⟩ 10 == ⟨2040, 3, 10⟩
-- An adult victim: the period may start on the day of the offence.
#guard limitationEarliestStart .fgm ⟨2031, 1, 1⟩ girlBirth == ⟨2031, 1, 1⟩
-- Born on 29 February 2008: majority on 28 February 2026.
#guard adulthood ⟨2008, 2, 29⟩ == ⟨2026, 2, 28⟩

/-! ## Arts. 14 to 20: reporting and protection -/

#guard onlineReportingRequired .cyberStalking
#guard !onlineReportingRequired .fgm
#guard professionalMayReportChild true true false false
#guard !professionalMayReportChild true true true false
#guard !parentalConsentMayBeRequired true
#guard !complaintMayBeRequired true
#guard mayDiscontinue false true false
#guard !mayDiscontinue true true false
#guard art16Applies false true
-- Art. 16(8): a dependant child with indications to the contrary is still presumed under 2012/29.
#guard specificProtectionNeeds true false true true
#guard !specificProtectionNeeds false false true true
-- Art. 18(5): last contact 1 September 2027, storage until 1 September 2032.
#guard retentionLimit ⟨2027, 9, 1⟩ == ⟨2032, 9, 1⟩
#guard retentionAllowed true ⟨2027, 9, 1⟩ ⟨2032, 9, 1⟩
#guard !retentionAllowed false ⟨2027, 9, 1⟩ ⟨2028, 1, 1⟩
-- Art. 19: an adult victim who has not asked, where national law requires a request.
#guard !emergencyOrderAvailable true true true false false false
#guard emergencyOrderAvailable true true false false false false
#guard protectionOrderAvailable true true true true
#guard !pastSexualConductAdmissible true false

/-! ## Art. 23: online material -/

#guard removalScope .deepfake
#guard removalScope .cyberFlashing
#guard !removalScope .cyberStalking
#guard mayAddressOrder .hosting true false
#guard mayAddressOrder .otherIntermediary false true
#guard orderDischarged true false
#guard !orderDischarged true true

/-! ## Arts. 25 to 30 and 44: support -/

/-- Art. 29(1): a compliant national helpline. -/
def nationalHelpline : Helpline :=
  { stateWide := true, freeOfCharge := true, hoursPerDay := 24, daysPerWeek := 7, confidential :=
    true, number116016 := false }
/-- Art. 29(1): a helpline open only in office hours. -/
def officeHoursLine : Helpline := { nationalHelpline with hoursPerDay := 9, daysPerWeek := 5 }
#guard nationalHelpline.compliant
#guard !officeHoursLine.compliant
#guard (SexualViolenceCentre.mk true 7).compliant
#guard !(SexualViolenceCentre.mk true 5).compliant
#guard specialistSupportAccess true .concluded true false
#guard !specialistSupportAccess true .concluded false true
#guard shelterEligible false (some 12) false
#guard !shelterEligible false (some 19) true
#guard statisticsCompliant requiredStatistics.reverse false
#guard !statisticsCompliant [.helplineCalls, .shelters] false
#guard !statisticsCompliant requiredStatistics true

end EuLaw.CriminalProcedure.ViolenceAgainstWomenTests
