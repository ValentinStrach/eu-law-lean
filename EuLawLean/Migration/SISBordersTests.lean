import EuLawLean.Migration.SISBorders

/-!
# Regulation (EU) 2018/1861 (SIS border checks): tests

Invented but realistic cases checked with `#guard`: the dates of Art. 66, the conditions of
Arts. 24 and 25, the minimum data of Art. 22, the consultations of Arts. 27 to 30 and their
deadlines, biometric data, the review and deletion of alerts, and the retention limits.
Holiday lists, start dates for VIS and ETIAS, and all persons below are hypothetical inputs.
-/

namespace EuLaw.Migration.SISBorders.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.SISBorders

/-! ## Dates (Arts. 64 to 66) -/

#guard entryIntoForce == ⟨2018, 12, 27⟩
#guard appliesFrom "33(4)" == entryIntoForce && appliesFrom "24" == operationsStart
#guard appliesFrom "63(9)" == ⟨2019, 12, 28⟩ && appliesFrom "63(7)" == ⟨2020, 12, 28⟩
#guard regime ⟨2023, 3, 6⟩ == .reg1987_2006 && regime ⟨2023, 3, 7⟩ == .reg2018_1861
#guard cisaArt25InForce ⟨2023, 3, 6⟩ && !cisaArt25InForce ⟨2026, 12, 11⟩
-- Art. 66(4): four yearly reports fell due before the decision of 30 January 2023.
#guard reportsDue == [⟨2019, 12, 28⟩, ⟨2020, 12, 28⟩, ⟨2021, 12, 28⟩, ⟨2022, 12, 28⟩]
#guard !StartConditions.met ⟨true, true, false⟩ && StartConditions.met ⟨true, true, true⟩
-- No VIS start date known: Art. 36a is not operational; a hypothetical date switches it on.
#guard !startedBy none ⟨2026, 12, 11⟩
#guard !startedBy (some ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩ && startedBy (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩

/-! ## Definitions and data (Arts. 3, 20, 22, 36c) -/

#guard isThirdCountryNational false false && !isThirdCountryNational false true
-- A border guard confirms a match on an alert entered by another Member State: a hit.
def guardSearch : Search := ⟨true, true, true, true, false, false, true⟩
#guard guardSearch.isHit
-- A biometric match not yet confirmed by the competent authority is a match but not a hit.
def afisSearch : Search := ⟨true, true, true, false, true, false, true⟩
#guard afisSearch.isMatch && !afisSearch.isHit
-- Own alert found: no match (Art. 3(7)(b)).
#guard !(Search.isMatch ⟨true, false, true, true, false, false, true⟩)

def basicData : List Field :=
  [.surnames, .forenames, .dateOfBirth, .nationalities, .reason, .authority, .decisionReference,
   .action, .basis, .photographs]
#guard dataOk basicData false
-- Missing the reference to the decision (Art. 20(2)(m)): not enough.
#guard !dataOk (basicData.erase .decisionReference) false
-- A tattoo (point (e)) only when strictly necessary.
#guard !dataOk (.physicalCharacteristics :: basicData) false
#guard dataOk (.physicalCharacteristics :: basicData) true
#guard etiasTransmitted.length == 12 && !etiasTransmitted.contains .photographs

/-! ## Arts. 21, 24 and 25 -/

def ok : Proportionality := ⟨true, false⟩
def notAdequate : Proportionality := ⟨false, false⟩

-- Convicted in Italy of armed robbery, an offence carrying up to 10 years: alert.
def robber : Art24Facts :=
  { individualAssessment := true, threat := true, nationalDecision := true, nationalAlert := true,
    convictedInMemberState := true, offencePenaltyMonths := 120 }
#guard bases robber == [.conviction] && art24Outcome robber ok == .mustEnter
#guard art24Outcome robber notAdequate == .notProportionate
-- An offence carrying at most six months does not meet Art. 24(2)(a).
#guard art24Outcome { robber with offencePenaltyMonths := 6 } ok == .noAlert
-- Exactly one year suffices.
#guard bases { robber with offencePenaltyMonths := 12 } == [.conviction]
-- Without an individual assessment, no Art. 24(1)(a) alert.
#guard art24Outcome { robber with individualAssessment := false } ok == .noAlert

-- Suspected foreign terrorist fighter: deemed adequate (Art. 21(2)) even if not assessed so.
def suspect : Art24Facts :=
  { individualAssessment := true, threat := true, nationalDecision := true, nationalAlert := true,
    seriousGrounds := true, terroristOffence := true }
#guard bases suspect == [.seriousThreat] && art24Outcome suspect notAdequate == .mustEnter
-- An alert would compromise an ongoing investigation: the Member State may refrain.
#guard art24Outcome suspect ⟨true, true⟩ == .mayRefrain

-- Overstayer with a fraudulent marriage, entry ban under the Return Directive as well.
def fraud : Art24Facts :=
  { individualAssessment := true, threat := true, nationalDecision := true, nationalAlert := true,
    circumvention := true, returnEntryBan := true }
#guard bases fraud == [.circumvention, .entryBan]

-- Return Directive: no voluntary departure period, ban mandatory: Art. 24(1)(b) alert.
def noPeriod : Return.BanFacts := ⟨true, false, false, false, false⟩
#guard entryBanIssued noPeriod false
#guard art24Outcome { returnEntryBan := entryBanIssued noPeriod false } ok == .mustEnter
#guard bases { returnEntryBan := entryBanIssued noPeriod false } == [.entryBan]
-- Optional ban not issued: no alert.
#guard art24Outcome { returnEntryBan := entryBanIssued ⟨false, false, false, false, false⟩ false } ok == .noAlert
#guard rightToAppeal robber && !rightToAppeal {}
#guard takesEffect false true && !takesEffect false false

-- Art. 25: a Council travel ban adopted under a Presidency without access passes on.
def presidencies : List String := ["PresidencyA", "PresidencyB", "PresidencyC"]
def access : String → Bool := fun s => s != "PresidencyA"
#guard responsibleState presidencies access == some "PresidencyB"
#guard responsibleState presidencies (fun _ => true) == some "PresidencyA"
#guard art25Alert true true && !art25Alert true false
#guard art26Consultation true true && !art26Consultation false true

-- Art. 23: a second alert by the same State is refused; an incompatible one needs consultation.
#guard art23 ["DE"] "DE" false == .duplicate
#guard art23 ["DE"] "FR" true == .consult
#guard art23 ["DE"] "FR" false == .enter && art23 ([] : List String) "FR" true == .enter

/-! ## Consultations (Arts. 27 to 30) -/

def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- Art. 27: request on Friday 11 December 2026: reply due Monday 21 December.
#guard art27Deadline christmas2026 ⟨2026, 12, 11⟩ == ⟨2026, 12, 21⟩
-- Request on Wednesday 9 December: day 10 is Saturday 19 December, extended to Monday 21
-- under Regulation 1182/71; the plain calendar reading stops on the Saturday.
#guard art27Deadline christmas2026 ⟨2026, 12, 9⟩ == ⟨2026, 12, 21⟩
#guard plainDeadline ⟨2026, 12, 9⟩ 10 == ⟨2026, 12, 19⟩
#guard art27Position christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 15⟩ none == .pending
#guard art27Position christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 22⟩ none == .deemedNoObjection
#guard art27Position christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 22⟩ (some (⟨2026, 12, 18⟩, true)) == .objection
-- A late objection does not displace the presumption.
#guard art27Position christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ (some (⟨2026, 12, 23⟩, true)) == .deemedNoObjection
#guard art27MayGrant .objection && art27DeletesAlert true
#guard art27Applies true true && !art27Applies true false

-- Arts. 28 and 29: receipt Friday 11 December 2026; day 14 is Friday 25 December (holiday),
-- so the period ends Monday 28 December; with the full extension, Wednesday 6 January 2027.
#guard responseDeadline christmas2026 ⟨2026, 12, 11⟩ 0 == ⟨2026, 12, 28⟩
#guard responseDeadline christmas2026 ⟨2026, 12, 11⟩ 12 == ⟨2027, 1, 6⟩
#guard responseDeadline christmas2026 ⟨2026, 12, 11⟩ 30 == ⟨2027, 1, 6⟩
#guard consultationEffect christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 20⟩ 0 (some (⟨2026, 12, 18⟩, .maintains)) == .noAlert
#guard consultationEffect christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 20⟩ 0 (some (⟨2026, 12, 18⟩, .withdraws)) == .alertStands
#guard consultationEffect christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 20⟩ 0 none == .pending
#guard consultationEffect christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ 0 none == .silent
-- With the extension, the period is still running on 29 December.
#guard consultationEffect christmas2026 ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ 12 none == .pending

-- Art. 30: a Moroccan holder of a Spanish residence permit, with a French alert, flies into
-- Germany on her way to Spain.
def holder : SchengenBorders.Applicant :=
  { entry := ⟨2026, 12, 11⟩, departure := ⟨2026, 12, 12⟩, documentExpiry := some ⟨2030, 6, 1⟩,
    documentIssued := ⟨2022, 6, 1⟩, visaRequired := true, permitOrLongStayVisa := true,
    sisAlert := true }
#guard art30StartsArt29 true true
#guard SchengenBorders.refusalGrounds holder == [.alert]
#guard SchengenBorders.entryDecision holder none == .refused [.alert]
#guard SchengenBorders.entryDecision holder (some .transit) == .admittedByDerogation .transit
-- On the German national list as well: no transit derogation.
#guard SchengenBorders.entryDecision { holder with nationalAlert := true } (some .transit) == .refused [.alert]

/-! ## Biometric data (Arts. 32 and 33) -/

#guard biometricEntryAllowed true ⟨10, 10, 2⟩
#guard !biometricEntryAllowed false ⟨10, 10, 2⟩
#guard !(Dactylo.ok ⟨10, 10, 3⟩) && !(Dactylo.ok ⟨0, 0, 2⟩) && Dactylo.ok ⟨4, 0, 0⟩
#guard fingerprintSearch false == .compulsory && fingerprintSearch true == .allowed
#guard latentPrintSearch true true true && !latentPrintSearch true true false
#guard !facialIdentificationAllowed true false

/-! ## Review and deletion (Arts. 39 and 40) -/

-- Alert entered on 7 March 2023, national decision valid five years: review by 7 March 2028.
#guard reviewMonths (.months 60) none == 60
#guard reviewEnd [] (.months 60) none ⟨2023, 3, 7⟩ == (⟨2028, 3, 7⟩ : Date).toDays
-- Valid two years: three years, ending Saturday 7 March 2026, extended to Monday 9 March.
#guard reviewEnd [] (.months 24) none ⟨2023, 3, 7⟩ == (⟨2026, 3, 9⟩ : Date).toDays
-- A national rule of two years shortens it (Art. 39(3)).
#guard reviewMonths (.months 24) (some 24) == 24 && reviewMonths .unlimited none == 60
#guard inSIS [] (.months 24) none ⟨2023, 3, 7⟩ [] ⟨2026, 3, 9⟩
#guard !inSIS [] (.months 24) none ⟨2023, 3, 7⟩ [] ⟨2026, 3, 10⟩
-- Extended on 1 February 2026: kept until 1 February 2029.
#guard inSIS [] (.months 24) none ⟨2023, 3, 7⟩ [⟨2026, 2, 1⟩] ⟨2027, 6, 1⟩
#guard keptUntil [] (.months 24) none ⟨2023, 3, 7⟩ [⟨2026, 2, 1⟩] == (⟨2029, 2, 1⟩ : Date).toDays
-- An extension decided after the review period has ended has no effect.
#guard !inSIS [] (.months 24) none ⟨2023, 3, 7⟩ [⟨2026, 4, 1⟩] ⟨2026, 6, 1⟩
#guard noticeTimely ⟨2025, 11, 7⟩ ⟨2026, 3, 9⟩ && !noticeTimely ⟨2025, 12, 1⟩ ⟨2026, 3, 9⟩
-- Art. 39(7): SIRENE notification received Tuesday 1 December 2026: reply by 16 December.
#guard sireneReplyDeadline christmas2026 ⟨2026, 12, 1⟩ == ⟨2026, 12, 16⟩
#guard sireneEnsuresDeletion christmas2026 ⟨2026, 12, 1⟩ ⟨2026, 12, 17⟩ false
#guard !sireneEnsuresDeletion christmas2026 ⟨2026, 12, 1⟩ ⟨2026, 12, 16⟩ false
-- Art. 40: naturalised in Portugal: deleted; a restrictive measure lifted: deleted.
#guard mustDelete .refusal .citizenshipAcquired && mustDelete .restrictiveMeasure .measureEnded
#guard !mustDelete .refusal .other && mustDelete .refusal .permitMaintained

/-! ## Processing and retention (Arts. 41, 42, 44, 46, 49, 50) -/

#guard offlineCopyOk 48 false 0 && !offlineCopyOk 49 false 0
#guard !offlineCopyOk 10 true 24 && offlineCopyOk 10 true 25
#guard nationalFileLimit ⟨2026, 12, 11⟩ none == ⟨2029, 12, 11⟩
#guard nationalFileLimit ⟨2026, 12, 11⟩ (some 60) == ⟨2031, 12, 11⟩
#guard nationalFileMonths (some 12) == 36
-- Art. 44(5): evidence on Friday 11 December 2026: inform by Tuesday 15 December.
#guard incorrectDataDeadline christmas2026 ⟨2026, 12, 11⟩ == ⟨2026, 12, 15⟩
#guard disagreementDeadline christmas2026 ⟨2026, 12, 11⟩ == ⟨2027, 2, 11⟩
#guard crossCheckTimely 12 && !crossCheckTimely 13
#guard crossCheck true == .multipleAlerts && crossCheck false == .approveWithDistinguishingData
#guard sireneFileLimit ⟨2026, 12, 11⟩ == ⟨2027, 12, 11⟩
#guard !transferAllowed true && transferAllowed false

end EuLaw.Migration.SISBorders.Tests
