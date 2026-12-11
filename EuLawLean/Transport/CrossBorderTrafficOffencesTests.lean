import EuLawLean.Transport.CrossBorderTrafficOffences

/-!
# Directive (EU) 2015/413: concrete cases

Drivers, vehicles, places and dates are invented illustrations.
-/

namespace EuLaw.Transport.CrossBorderTrafficOffencesTests

open EuLaw.Time EuLaw.Transport.CrossBorderTrafficOffences
open EuLaw.Institutions (MemberState)

/-! ## Arts. 1 and 2(1): scope -/

/-- Art. 2(1)(a): a Dutch car caught speeding by a French camera. -/
def dutchSpeeding : Conduct :=
  { offence := .speeding, offenceState := .france, registration := .memberState .netherlands }
/-- Art. 1: a French car caught speeding in France. -/
def frenchSpeeding : Conduct :=
  { offence := .speeding, offenceState := .france, registration := .memberState .france }
/-- Art. 2(1)(q): a Polish van leaving the scene of a collision in Germany. -/
def polishHitAndRun : Conduct :=
  { offence := .hitAndRun, offenceState := .germany, registration := .memberState .poland }
/-- Art. 2(1)(p), second subparagraph (b): a Belgian car entering a paid low-emission zone in
    Italy without paying the charge. -/
def belgianChargeZone : Conduct :=
  { offence := .vehicleAccess, offenceState := .italy, registration := .memberState .belgium,
    chargeRule := true }
/-- Art. 2(1)(p): a Belgian car entering an Italian school zone, data published via the
    national access point. -/
def belgianSchoolZone : Conduct :=
  { offence := .vehicleAccess, offenceState := .italy, registration := .memberState .belgium }
/-- Art. 2(1)(p), second subparagraph (a): the same, data not published. -/
def belgianSchoolZoneUnpublished : Conduct :=
  { belgianSchoolZone with accessDataPublished := false }
/-- Art. 3(q): an Austrian car with an unpaid parking ticket in Slovenia. -/
def austrianParkingFee : Conduct :=
  { offence := .dangerousParking, offenceState := .slovenia,
    registration := .memberState .austria, parkingFeeOnly := true }
/-- Art. 6(3): a car registered in a third country speeding in Spain. -/
def thirdCountrySpeeding : Conduct :=
  { offence := .speeding, offenceState := .spain, registration := .thirdCountry }

#guard dutchSpeeding.inScope .original
#guard dutchSpeeding.inScope .amended2024
#guard !frenchSpeeding.inScope .amended2024
#guard !polishHitAndRun.inScope .original
#guard polishHitAndRun.inScope .amended2024
#guard !belgianChargeZone.inScope .amended2024
#guard belgianSchoolZone.inScope .amended2024
#guard !belgianSchoolZoneUnpublished.inScope .amended2024
#guard !austrianParkingFee.inScope .amended2024
#guard !thirdCountrySpeeding.inScope .amended2024

-- Versions: the amended rules apply from 20 July 2027.
#guard versionFor ⟨2027, 7, 19⟩ == .original
#guard versionFor ⟨2027, 7, 20⟩ == .amended2024
#guard polishHitAndRun.inScope (versionFor ⟨2028, 3, 1⟩)
#guard !polishHitAndRun.inScope (versionFor ⟨2026, 3, 1⟩)

-- Annex, Section 1: codes.
#guard Offence.drinkDriving.annexCode == 2
#guard Offence.mobilePhone.annexCode == 12
#guard Offence.levelCrossing.annexCode == 35

/-! ## Art. 4: automated search -/

/-- Art. 4(2): a complete outgoing request from the French speed-camera centre. -/
def frenchRequest : OutgoingRequest :=
  { byCompetentAuthority := true, fullRegistrationNumber := true, authorityName := true,
    username := true, caseNumber := true, purpose := .speeding }
/-- Art. 4(2): the same request without a case number. -/
def requestNoCase : OutgoingRequest := { frenchRequest with caseNumber := false }

#guard frenchRequest.valid
#guard !requestNoCase.valid
#guard accessibleParts false == [.I, .II]
#guard AnnexPart.III ∈ accessibleParts true
#guard AnnexPart.VI ∉ accessibleParts false

/-- Art. 4(5)(b) and (c): car and plate both recorded as stolen. -/
def stolenCar : RegisterState := { vehicleStolen := true, plateStolen := true }

#guard messages stolenCar == [.vehicleStolen, .plateStolen]
#guard messages {} == []

-- Art. 4a(2): holder changed on 31 March 2028; retention at least until 31 March 2029.
#guard retentionMinimumEnd ⟨2028, 3, 31⟩ == ⟨2029, 3, 31⟩

/-! ## Art. 5: traffic offence notice -/

/-- Art. 5(2): a notice with a fine and early-payment reduction, sent by the authority in 2028. -/
def fineCtx : NoticeContext :=
  { financialPenalty := true, mitigationPossible := true, issued := ⟨2028, 2, 1⟩ }
/-- Art. 5(2)(j): a notice sent by an empowered private company in 2028. -/
def privateCtx : NoticeContext :=
  { sentByPrivateEntity := true, issued := ⟨2028, 2, 1⟩ }

#guard noticeComplete fineCtx (coreNoticeItems ++ [.payment, .mitigation])
#guard !noticeComplete fineCtx coreNoticeItems
#guard noticeComplete { issued := ⟨2028, 2, 1⟩ } coreNoticeItems
#guard !noticeComplete privateCtx coreNoticeItems
#guard noticeComplete privateCtx (coreNoticeItems ++ [.privateEntity])
#guard roadsideOutcome true == .receiptAndInformation
#guard roadsideOutcome false == .trafficOffenceNotice

/-! ## Art. 5a(2): time limits -/

-- Offence on 15 March 2028, automated search successful: deadline 15 February 2029.
#guard noticeDeadline ⟨2028, 3, 15⟩ .automatedSearch == ⟨2029, 2, 15⟩
#guard noticeInTime ⟨2028, 3, 15⟩ ⟨2029, 2, 15⟩ .automatedSearch
#guard !noticeInTime ⟨2028, 3, 15⟩ ⟨2029, 2, 16⟩ .automatedSearch
-- Offence on 31 March 2028: 11 months later is clamped to 28 February 2029.
#guard noticeDeadline ⟨2028, 3, 31⟩ .automatedSearch == ⟨2029, 2, 28⟩
-- Identity established through mutual assistance on 10 October 2028: deadline 10 March 2029.
#guard noticeDeadline ⟨2028, 3, 15⟩ (.otherwise ⟨2028, 10, 10⟩) == ⟨2029, 3, 10⟩
#guard noticeInTime ⟨2028, 3, 15⟩ ⟨2029, 3, 1⟩ (.otherwise ⟨2028, 10, 10⟩)

/-! ## Art. 5b: languages -/

open EuLaw.Institutions.OfficialJournal (Language)

-- A Polish registration document: notice in Polish; on request, follow-up also in English.
#guard noticeLanguage .pl == .pl
#guard followUpLanguages .pl (some .en) == [.pl, .en]
#guard followUpLanguages .pl (some .pl) == [.pl]
#guard followUpLanguages .pl none == [.pl]
-- 2015 text: no language on the document, Belgian registration: Dutch, French or German.
#guard originalLetterLanguages none [.nl, .fr, .de] == [.nl, .fr, .de]
#guard originalLetterLanguages (some .fr) [.nl, .fr, .de] == [.fr]
-- Art. 5(4): an Italian police patrol gives a receipt in Italian, or in English if deemed fit.
#guard onTheSpotLanguageOk [.it] .it false
#guard onTheSpotLanguageOk [.it] .en true
#guard !onTheSpotLanguageOk [.it] .en false

/-! ## Arts. 5c, 5e, 5f -/

/-- Art. 5c(1): search done, register consulted, driver still unknown. -/
def stillUnknown : IdentificationEffort :=
  { automatedSearch := true, otherDatabases := true, identified := false }

#guard stillUnknown.assistanceAvailable
#guard !({ stillUnknown with identified := true } : IdentificationEffort).assistanceAvailable
#guard IdentificationRefusal.nationalSecurity.mayLeaveUnspecified
#guard !IdentificationRefusal.neBisInIdem.mayLeaveUnspecified
#guard identificationResponseDeadline ⟨2028, 6, 30⟩ == ⟨2028, 8, 30⟩
#guard refusalNoticeDeadline ⟨2028, 12, 31⟩ == ⟨2029, 2, 28⟩
#guard serviceViaOtherState [.addressUncertain]
#guard !serviceViaOtherState []

/-- Art. 5f(3): an unpaid Spanish fine of EUR 200, all conditions met. -/
def spanishFine : EnforcementRequest :=
  { noticeServedAndUnpaid := true, administrativeFinalEnforceable := true,
    proofOfService := true, remediesAvailable := true, fineCents := 20000 }
/-- Art. 5f(3)(d): a fine of exactly EUR 70. -/
def seventyFine : EnforcementRequest := { spanishFine with fineCents := 7000 }
/-- Art. 5f(3)(d): a fine of EUR 70.01. -/
def seventyOneCent : EnforcementRequest := { spanishFine with fineCents := 7001 }
/-- Art. 5f(3)(b): no proof of service. -/
def noProof : EnforcementRequest := { spanishFine with proofOfService := false }

#guard spanishFine.allowed
#guard !seventyFine.allowed
#guard seventyOneCent.allowed
#guard !noProof.allowed
#guard recognised [] true
#guard !recognised [.timeBarred] true
#guard recognised [.timeBarred] false

/-! ## Art. 5h and dates -/

#guard !privateEmpowermentAllowed ⟨2028, 1, 1⟩ .initiateOrConduct
#guard privateEmpowermentAllowed ⟨2029, 7, 19⟩ .other
#guard !privateEmpowermentAllowed ⟨2029, 7, 20⟩ .other
#guard detailsReplyDeadline ⟨2028, 1, 31⟩ == ⟨2028, 2, 29⟩
#guard memberStateReportDue 1 == ⟨2033, 1, 20⟩
#guard originalTranspositionDeadline .unitedKingdom true == postponedTransposition
#guard originalTranspositionDeadline (.memberState .denmark) true == ⟨2017, 5, 6⟩
#guard originalTranspositionDeadline (.memberState .ireland) false == ⟨2015, 5, 6⟩
#guard originalTranspositionDeadline (.memberState .france) true == ⟨2015, 5, 6⟩

end EuLaw.Transport.CrossBorderTrafficOffencesTests
