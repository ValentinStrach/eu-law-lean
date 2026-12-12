import EuLawLean.Institutions.AccessToDocuments

/-!
# Tests: Regulation (EC) No 1049/2001, realistic requests

The facts (harm, overriding public interest) are inputs, chosen as the case law decided them or
as a typical file would present them. Holidays: `commissionHolidays2026` (illustrative).
-/

namespace EuLaw.Institutions.AccessToDocuments.Tests

open EuLaw.Time EuLaw.Institutions.AccessToDocuments

/-! ## Art. 2: beneficiaries -/

-- A Belgian journalist; a Swiss resident of Lyon; a US NGO with no office in the Union.
#guard ({ unionCitizen := true, residentOrRegistered := true } : Applicant).hasRight
#guard ({ unionCitizen := false, residentOrRegistered := true } : Applicant).hasRight
#guard !({ unionCitizen := false, residentOrRegistered := false } : Applicant).hasRight
-- Art. 2(2): the Commission extends access to non-residents.
#guard ({ unionCitizen := false, residentOrRegistered := false } : Applicant).mayObtainAccess true

/-! ## Exceptions -/

-- Turco: Council legal service opinion on a legislative proposal; disclosure would affect legal
-- advice, but the openness of the legislative process prevails.
def turcoOpinion : Document :=
  { parts := [{ harms := [.courtProceedingsLegalAdvice], legislativeLegalAdvice := true }],
    ageYears := 1 }
#guard decision turcoOpinion == .fullAccess
-- The same opinion, particularly sensitive: refused.
#guard decision { turcoOpinion with
  parts := [{ harms := [.courtProceedingsLegalAdvice], legislativeLegalAdvice := true,
              particularlySensitiveAdvice := true }] } == .refusal
-- Legal advice in pending litigation (no legislative context): refused.
#guard decision { parts := [{ harms := [.courtProceedingsLegalAdvice] }], ageYears := 0 }
  == .refusal

-- Bavarian Lager: minutes of a meeting with an industry association; the names of participants
-- are personal data, the applicant shows no necessity: the names are redacted (partial access).
def lobbyMinutes (pd : PersonalData) : Document :=
  { parts := [{ personalData := some pd }, {}], ageYears := 2 }
#guard decision (lobbyMinutes ⟨false, true, false⟩) == .partialAccess
#guard (releasedParts (lobbyMinutes ⟨false, true, false⟩)).length == 1
-- Necessity for a specific purpose in the public interest established, no risk of prejudice:
-- the names are released (Reg 2018/1725 Art. 9(1)(b)).
#guard decision (lobbyMinutes ⟨true, false, false⟩) == .fullAccess
-- Necessity established, risk of prejudice, not proportionate: redacted.
#guard decision (lobbyMinutes ⟨true, true, false⟩) == .partialAccess
-- An overriding public interest does not override privacy (Art. 4(1)(b) is absolute).
#guard decision { parts := [{ personalData := some ⟨false, true, false⟩,
                              overridingPublicInterest := true }], ageYears := 2 } == .refusal

-- Aarhus Art. 6(1): emissions data of an installation, claimed as commercially sensitive.
def emissionsData (em : Bool) : Document :=
  { parts := [{ harms := [.commercialInterests], emissions := em }], ageYears := 3 }
#guard decision (emissionsData true) == .fullAccess
#guard decision (emissionsData false) == .refusal
-- Emissions information in an infringement investigation file: Art. 6(1) does not apply.
#guard decision { parts := [{ harms := [.investigations], emissions := true }], ageYears := 1 }
  == .refusal

-- Art. 4(3): preparatory documents on a pending Commission decision; overriding public interest.
#guard decision { parts := [{ harms := [.decisionPending], overridingPublicInterest := true }],
                  ageYears := 0 } == .fullAccess
#guard decision { parts := [{ harms := [.decisionPending] }], ageYears := 0 } == .refusal

-- Art. 4(1)(a): negotiating directives for an international agreement; a strong public interest
-- does not help.
#guard decision { parts := [{ harms := [.internationalRelations],
                              overridingPublicInterest := true }], ageYears := 4 } == .refusal

-- IFAW: a Member State letter on a habitats derogation; the Member State asked for prior
-- agreement under Art. 4(5).
def msLetter (objection : List Ground) : Document :=
  { parts := [{}], ageYears := 5, origin := .memberStateArt45 objection }
#guard decision (msLetter []) == .fullAccess               -- no valid reasons: no veto
#guard decision (msLetter [.internationalRelations]) == .refusal
#guard (msLetter []).origin.consultationRequired
#guard !(Origin.thirdParty true).consultationRequired      -- clear case: no consultation
-- Reasoned objection on commercial interests, but an overriding public interest exists.
#guard decision { msLetter [.commercialInterests] with
                  parts := [{ overridingPublicInterest := true }] } == .fullAccess

-- A Member State report contains a public summary and a confidential supplier price.
-- The State substantiates commercial harm only for the annex. The summary is released.
def priceAnnex : Part := { memberStateGrounds := [.commercialInterests] }
def stateReport : Document := {
  parts := [{}, priceAnnex], ageYears := 1, origin := .memberStateArt45ByPart [] }
#guard stateReport.origin.consultationRequired
#guard decision stateReport == .partialAccess
#guard (releasedParts stateReport).map Part.memberStateGrounds == [[]]
-- The annex is also released if the interest in disclosure overrides the commercial harm.
#guard decision { stateReport with parts := [{}, { priceAnnex with overridingPublicInterest := true }] }
  == .fullAccess
-- A separate ground justified for the whole report continues to protect both parts.
#guard decision { stateReport with origin := .memberStateArt45ByPart [.internationalRelations] }
  == .refusal
-- The institution can protect a passage independently of the State's objection.
#guard decision { stateReport with parts := [{ harms := [.privacy] }, priceAnnex] } == .refusal

-- Art. 4(7): a 1990 defence document requested in 2026 (36 years old): released.
#guard decision { parts := [{ harms := [.defence] }], ageYears := 36 } == .fullAccess
-- A 36-year-old document covered by commercial interests: the exception may continue.
#guard decision { parts := [{ harms := [.commercialInterests] }], ageYears := 36 } == .refusal
-- Art. 9: a SECRET document, 40 years old, no consent of the originator: refused.
#guard decision { parts := [{}], ageYears := 40, sensitive := some .secret } == .refusal
-- With consent, its defence exception still applies after 30 years (sensitive document).
#guard decision { parts := [{ harms := [.defence] }], ageYears := 40, sensitive := some .secret,
                  originatorConsent := true } == .refusal
#guard decision { parts := [{}], ageYears := 40, sensitive := some .secret,
                  originatorConsent := true } == .fullAccess

-- General presumptions: a State aid file (TGI) is presumed confidential unless rebutted.
#guard presumedConfidential "C-139/07 P Commission v Technische Glaswerke Ilmenau" false
#guard !presumedConfidential "C-139/07 P Commission v Technische Glaswerke Ilmenau" true
#guard !presumedConfidential "C-57/16 P ClientEarth v Commission" false
#guard presumptions.length == 12

/-! ## Art. 10: delivery after access has been granted -/

-- Art. 10(1): 15 pages on paper are free, 45 pages may be charged, direct electronic access is free.
#guard copyFree 15 false && !copyFree 45 false && copyFree 45 true

-- Art. 10(1): the English wording permits a charge from 20 A4 pages. The French wording
-- includes exactly 20 in the free allowance. Both chargeable ceilings include postage.
#guard maximumChargeCents (.suppliedCopy (some 19)) 95 85 == 0
#guard maximumChargeCents (.suppliedCopy (some 20)) 100 85 == 185
#guard maximumChargeCents (.suppliedCopy (some 21)) 105 85 == 190
#guard maximumChargeCentsUnder .upToTwenty (.suppliedCopy (some 19)) 95 85 == 0
#guard maximumChargeCentsUnder .upToTwenty (.suppliedCopy (some 20)) 100 85 == 0
#guard maximumChargeCentsUnder .upToTwenty (.suppliedCopy (some 21)) 105 85 == 190
#guard maximumChargeCents (.suppliedCopy none) 240 85 == 325
#guard maximumChargeCents .onSite 100 0 == 0
#guard maximumChargeCents .directElectronic 100 0 == 0
#guard maximumChargeCents .throughRegister 100 0 == 0

-- Parliament's Bureau decision, Art. 21, for paper copies of unpublished documents:
-- no fee up to 20 pages inclusive; 21 pages at 10 cents each plus 85 cents postage.
#guard parliamentUnpublishedPaperCeilingCents 19 95 85 == 0
#guard parliamentUnpublishedPaperCeilingCents 20 100 85 == 0
#guard parliamentUnpublishedPaperCeilingCents 21 420 85 == 295
-- If actual copying costs only 105 cents, the general ceiling remains binding.
#guard parliamentUnpublishedPaperCeilingCents 21 105 85 == 190

-- Art. 10(2): a pointer suffices for a decision already on the institution's accessible
-- website. A third-party leak alone, or a release inaccessible to this applicant, fails.
#guard mayReferToReleasedDocument true true
#guard !mayReferToReleasedDocument false true
#guard !mayReferToReleasedDocument true false

-- Art. 10(1) and (3): the signed decision exists in large print, but only the draft exists
-- in Braille. Supply the applicant's next choice for the signed version.
#guard preferredAccess? [("signed", "large print"), ("draft", "Braille")]
    [.copy "signed" "Braille", .copy "signed" "large print", .consultOnSite] ==
  some (.copy "signed" "large print")
#guard preferredAccess? [("signed", "PDF")] [.consultOnSite, .copy "signed" "PDF"] ==
  some .consultOnSite
#guard preferredAccess? [("signed", "PDF")] [.copy "signed" "tape"] == none

/-! ## Time limits -/

-- Application registered Monday 7 December 2026 at the Commission: 15 working days, skipping
-- 24 December 2026 to 1 January 2027, end on Wednesday 6 January 2027.
#guard replyDeadlineDate commissionHolidays2026 ⟨2026, 12, 7⟩ none == ⟨2027, 1, 6⟩
-- Without any holidays, on Monday 28 December 2026.
#guard replyDeadlineDate [] ⟨2026, 12, 7⟩ none == ⟨2026, 12, 28⟩
-- Very large number of documents, extension notified on 18 December with detailed reasons:
-- Wednesday 27 January 2027.
def bigExtension : Extension := { exceptional := true, detailedReasons := true,
                                  notifiedOn := ⟨2026, 12, 18⟩ }
#guard replyDeadlineDate commissionHolidays2026 ⟨2026, 12, 7⟩ (some bigExtension)
  == ⟨2027, 1, 27⟩
-- Extension notified on 7 January 2027, after the time limit expired: no effect.
#guard replyDeadlineDate commissionHolidays2026 ⟨2026, 12, 7⟩
  (some { bigExtension with notifiedOn := ⟨2027, 1, 7⟩ }) == ⟨2027, 1, 6⟩
-- Extension without detailed reasons: no effect.
#guard replyDeadlineDate commissionHolidays2026 ⟨2026, 12, 7⟩
  (some { bigExtension with detailedReasons := false }) == ⟨2027, 1, 6⟩
-- Easter: registered Wednesday 1 April 2026; Holy Thursday, Good Friday and Easter Monday do
-- not count: Monday 27 April 2026.
#guard replyDeadlineDate commissionHolidays2026 ⟨2026, 4, 1⟩ none == ⟨2026, 4, 27⟩

-- Art. 7(2): partial refusal received Wednesday 6 January 2027: confirmatory application by
-- Wednesday 27 January 2027.
#guard Date.ofDays (confirmatoryApplicationDeadline commissionHolidays2026 ⟨2027, 1, 6⟩)
  == ⟨2027, 1, 27⟩

-- Initial stage: partial access sent on 5 January 2027, in time: a refusal (Art. 7(2)).
#guard initialStatus (replyDeadline commissionHolidays2026 ⟨2026, 12, 7⟩ none)
  (some (⟨2027, 1, 5⟩, .partialAccess)) == .refused
-- Full access in time: nothing left to confirm.
#guard (initialStatus (replyDeadline commissionHolidays2026 ⟨2026, 12, 7⟩ none)
  (some (⟨2027, 1, 5⟩, .fullAccess))).confirmatoryAvailable == false
-- Reply sent on 8 January 2027, too late: Art. 7(4).
#guard initialStatus (replyDeadline commissionHolidays2026 ⟨2026, 12, 7⟩ none)
  (some (⟨2027, 1, 8⟩, .fullAccess)) == .noTimelyReply
-- Confirmatory application registered on 20 January 2027, no reply: deemed refusal on the
-- expiry of the time limit (Wednesday 10 February 2027), court action or Ombudsman complaint.
#guard replyDeadlineDate commissionHolidays2026 ⟨2027, 1, 20⟩ none == ⟨2027, 2, 10⟩
#guard finalStatus (replyDeadline commissionHolidays2026 ⟨2027, 1, 20⟩ none) none
  == .deemedRefusal
#guard (finalStatus 0 none).remediesAvailable

-- A reasoned initial refusal concerning a sensitive document (Art. 9(3)). The merits of
-- withholding it for lack of the originator's consent are separate from the applicant's
-- right to challenge it. January 6 is the last day for the initial reply.
private def sensitiveFile : Document := { parts := [{}], ageYears := 1, sensitive := some .secret }
private def refusalWithNotice : ExpressReply := {
  outcome := decision sensitiveFile, written := true, reasonsForRefusalGiven := true,
  informsOfConfirmatoryApplication := true }
private def refusalWithoutNotice := { refusalWithNotice with informsOfConfirmatoryApplication := false }
private def jan6 : Date := ⟨2027, 1, 6⟩
private def jan8 : Date := ⟨2027, 1, 8⟩
#guard refusalWithNotice.outcome == .refusal && refusalWithNotice.refusalRequirementsMet .initial
#guard (initialStatus jan6.toDays (some (jan6, refusalWithNotice.outcome))).confirmatoryAvailable
#guard !initialRefusalDefinitiveForMissingNotice jan6 (some (jan6, refusalWithNotice))
#guard !({ refusalWithNotice with written := false } : ExpressReply).refusalRequirementsMet .initial
#guard !({ refusalWithNotice with reasonsForRefusalGiven := false } : ExpressReply).refusalRequirementsMet .initial
-- Dragnea: a partial or total initial refusal without notice can be treated as definitive.
#guard !refusalWithoutNotice.refusalRequirementsMet .initial
#guard initialRefusalDefinitiveForMissingNotice jan6 (some (jan6, refusalWithoutNotice))
#guard initialRefusalDefinitiveForMissingNotice jan6
    (some (jan6, { refusalWithoutNotice with outcome := .partialAccess }))
-- Consent permits full access to this file. Omission of the notice in a grant triggers no
-- refusal duty or direct challenge on the Dragnea ground.
private def grantWithConsent := { refusalWithoutNotice with
  outcome := decision { sensitiveFile with originatorConsent := true }, reasonsForRefusalGiven := false }
#guard grantWithConsent.outcome == .fullAccess && grantWithConsent.refusalRequirementsMet .initial
#guard !initialRefusalDefinitiveForMissingNotice jan6 (some (jan6, grantWithConsent))
-- At expiry on January 6, silence opens confirmatory review. The unnotified refusal actually
-- received January 8 can be challenged on the Dragnea ground only once it has been received.
#guard initialStatus jan6.toDays (some (jan8, refusalWithoutNotice.outcome)) == .noTimelyReply
#guard !initialRefusalDefinitiveForMissingNotice jan6 none
#guard !initialRefusalDefinitiveForMissingNotice jan6 (some (jan8, refusalWithoutNotice))
#guard initialRefusalDefinitiveForMissingNotice jan8 (some (jan8, refusalWithoutNotice))
-- At the confirmatory stage, information about both avenues is required even if one of them
-- is enough for the applicant's purposes.
private def confirmatoryRefusal := { refusalWithoutNotice with
  informsOfCourtAction := true, informsOfOmbudsman := true }
#guard confirmatoryRefusal.refusalRequirementsMet .confirmatory
#guard !({ confirmatoryRefusal with informsOfOmbudsman := false } : ExpressReply).refusalRequirementsMet .confirmatory
#guard !({ confirmatoryRefusal with informsOfCourtAction := false } : ExpressReply).refusalRequirementsMet .confirmatory
#guard (finalStatus jan6.toDays (some (jan6, confirmatoryRefusal.outcome))).remediesAvailable
-- Strack: even if the applicant agrees to wait for a response on January 28, the single
-- valid extension until January 27 still controls the position at expiry.
#guard finalStatus (replyDeadline commissionHolidays2026 ⟨2026, 12, 7⟩ (some bigExtension))
    (some (⟨2027, 1, 28⟩, confirmatoryRefusal.outcome)) == .deemedRefusal

example : replyDeadline commissionHolidays2026 ⟨2026, 12, 7⟩ none
    ≤ addWorkingDays commissionHolidays2026 (Date.toDays ⟨2026, 12, 7⟩) 30 :=
  replyDeadline_le_30 _ _ _

end EuLaw.Institutions.AccessToDocuments.Tests
