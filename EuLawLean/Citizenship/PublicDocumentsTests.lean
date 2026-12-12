import EuLawLean.Citizenship.PublicDocuments

/-!
# Public documents in circulation: worked cases

The authorities, their findings and language policies are hypothetical. Dates and amounts
test the boundaries of Regulation (EU) 2016/1191. Amounts are cents.
-/

namespace EuLaw.Citizenship.PublicDocuments.Tests

open EuLaw.Time EuLaw.Institutions.Languages

/-- Art. 2(1)(a). A French administrative birth certificate for use in Belgium. -/
private def birth : Document where
  presented := ⟨2026, 12, 17⟩
  issuer := some .france
  host := .belgium
  kind := .administrative
  lawfullyIssuedByAuthority := true
  forHostAuthority := true
  primary := [.birth]

-- Art. 27. The document rules start on a Saturday, without rolling forward to Monday.
#guard entryIntoForce == ⟨2016, 8, 15⟩
#guard !({ birth with presented := ⟨2019, 2, 15⟩ : Document }.covered)
#guard { birth with presented := ⟨2019, 2, 16⟩ : Document }.covered
#guard !(mustUseIMI ⟨2018, 8, 15⟩ .initialNotice)
#guard mustUseIMI ⟨2018, 8, 16⟩ .initialNotice
#guard !(mustUseIMI ⟨2018, 8, 16⟩ .request)
#guard mustUseIMI ⟨2019, 2, 16⟩ .assistance

-- Art. 2(1), (3)-(4) and Art. 3(1). Same-State, private and excluded instruments.
#guard birth.covered
#guard !({ birth with host := .france : Document }.covered)
#guard !({ birth with recognitionOfEffects := true : Document }.covered)
#guard !({ birth with kind := .privateInstrument : Document }.covered)
#guard { birth with kind := .officialCertificate : Document }.covered
#guard !({ birth with kind := .passport : Document }.covered)
#guard !({ birth with kind := .iccsCivilStatus : Document }.covered)
#guard { birth with kind := .diplomaticOrConsular .receivingMissionInThirdState : Document }.covered
#guard !({ birth with kind := .diplomaticOrConsular .elsewhere : Document }.covered)
#guard !({ birth with primary := [.other] : Document }.covered)
#guard { birth with primary := [.other, .name] : Document }.covered

/-- Art. 2(1)(m). A resident can have more than one Member State of nationality. -/
private def record : Document :=
  { birth with primary := [.noCriminalRecord], nationalities := [.spain, .france] }

#guard record.covered
#guard !({ record with issuer := some .italy : Document }.covered)
#guard !({ record with nationalities := [] : Document }.covered)

/-- Art. 2(2). Evidence required to stand in a municipal election in the host State.
It has no ordinary civil-status subject. -/
private def candidacy : Document :=
  { birth with
    primary := []
    nationalities := [.france]
    election := some ⟨.municipalCandidacy, .belgium, true⟩ }

#guard candidacy.covered
#guard !({ candidacy with nationalities := [.belgium, .france] : Document }.covered)
#guard !({ candidacy with host := .italy : Document }.covered)
#guard !({ candidacy with election := some ⟨.other, .belgium, true⟩ : Document }.covered)
#guard !({ candidacy with election := some ⟨.europeanVote, .belgium, false⟩ : Document }.covered)
#guard { candidacy with election := some ⟨.europeanVote, .belgium, true⟩ : Document }.covered

/-- Art. 3(7). French certification directly from the original in France. -/
private def cert : Certification where
  state := .france
  empowered := true
  signed := true
  attestsAccuracy := true
  attestsCompleteness := true
  directlyFromOriginal := true

-- Arts. 1 to 5. Neither legalisation nor apostille may be imposed on a qualifying copy.
#guard authenticationBarred birth .original .legalisation true
#guard authenticationBarred birth (.copy cert) .apostille true
#guard !(authenticationBarred birth .original .apostille false)
#guard !(authenticationBarred birth (.copy { cert with state := .belgium }) .legalisation true)
#guard !(authenticationBarred { birth with issuer := none } (.copy cert) .apostille true)
#guard extraCopyBarred birth true
#guard !(extraCopyBarred birth false)
#guard mustAcceptCopy birth cert true
#guard !(mustAcceptCopy birth cert false)
#guard !(mustAcceptCopy birth { cert with state := .italy } true)
#guard !(mustAcceptCopy birth { cert with attestsCompleteness := false } true)
#guard !(mustAcceptCopy birth { cert with directlyFromOriginal := false } true)
#guard !(mustAcceptCopy birth { cert with empowered := false } true)
#guard takesPriority birth true true false
#guard !(takesPriority birth true true true)

/-- Art. 6(1)(a). Presentation in a Dutch-speaking locality accepting English expressly. -/
private def policy : LanguagesAtPlaces :=
  ⟨[.eu .fr], [.eu .nl], [.eu .en]⟩

/-- Art. 9 and Art. 10. Standard text plus national headings and a complete glossary. -/
private def text : FormText where
  title := true
  legalBasis := true
  stateReference := true
  importantNotice := true
  noteToIssuer := true
  standardCodedHeadings := true
  signatureBox := true
  countryPartApplicable := true
  relevantCodedCountryHeadings := true
  glossary := Lang.all
  completedIn := .eu .fr
  standardLanguages := [.fr, .nl]
  countryLanguages := [.fr, .nl]
  singleForm := true

/-- Art. 7(2) and Art. 8. A dated, signed form under Annex I attached to the document. -/
private def aid : Form where
  annex := .I
  notified := true
  issuedIn := .france
  issuedByAuthority := true
  dated := true
  signed := true
  sealApplicable := true
  sealedOrStamped := true
  useAs := .attachedAid
  contents := text

-- Art. 7(1). A person must request the form and be entitled to the underlying document.
#guard formOwed birth .I true true true
#guard !(formOwed birth .I true false true)
#guard !(formOwed birth .I true true false)
#guard !(formOwed birth .I false true true)
#guard formOwed record .XI true true true
#guard !(formOwed { birth with primary := [.divorce] } .VI true true true)
#guard formOwed { birth with primary := [.maritalStatus] } .VI true true true

-- Art. 6. The apostille exemption survives even when neither translation route succeeds.
#guard authenticationBarred birth .original .apostille true
#guard !(translationWaived birth .original policy (.eu .fr) none false)
#guard !(translationWaived { birth with issuer := none } .original policy (.eu .nl) none true)
#guard translationWaived birth .original { policy with expresslyAccepted := [.other "local"] }
  (.other "local") none false
#guard translationWaived birth .original policy (.eu .en) none false
#guard translationWaived birth .original policy (.eu .nl) (some aid) false
#guard translationWaived birth (.copy cert) policy (.eu .fr) (some aid) true
#guard !(translationWaived birth .original policy (.eu .fr) (some aid) false)
#guard mustAcceptTranslation birth .original true (some .italy)
#guard !(mustAcceptTranslation birth .original false (some .italy))
#guard !(mustAcceptTranslation birth .original true none)

-- Arts. 7 to 10. A sufficient-looking but irregular aid does not establish a waiver.
#guard !({ aid with issuedIn := .italy : Form }.validFor birth policy)
#guard !({ aid with annex := .II : Form }.validFor birth policy)
#guard !({ aid with signed := false : Form }.validFor birth policy)
#guard !({ aid with sealedOrStamped := false : Form }.validFor birth policy)
#guard { aid with sealApplicable := false, sealedOrStamped := false : Form }.validFor birth policy
#guard !({ aid with useAs := .civilStatusExtractOrCopy : Form }.validFor birth policy)
#guard !(translationWaived birth .original policy (.eu .fr) (some { aid with notified := false }) true)
#guard !({ text with glossary := [.fr, .nl] : FormText }.hasContents)
#guard !({ text with completedIn := .eu .nl : FormText }.languagesValid policy)
#guard !({ text with countryLanguages := [.fr] : FormText }.languagesValid policy)
#guard !({ text with standardLanguages := [.fr, .en] : FormText }.languagesValid policy)
#guard { text with countryPartApplicable := false, countryLanguages := [] : FormText }.languagesValid policy

-- Art. 11. Swap the cheaper component, cross the cap by one cent, or have zero cost.
#guard feePermitted 250 250 470
#guard feePermitted 250 470 250
#guard !(feePermitted 251 470 250)
#guard !(feePermitted 251 250 470)
#guard feePermitted 0 0 0
#guard !(feePermitted 1 800 0)

/-- Art. 14(1)-(4). The receiving authority detected possible tampering with the copy. -/
private def inquiry : Inquiry where
  route := .both
  groundsStated := [.forgeryOrTampering]
  electronicCopyViaIMI := true
  competentAuthorities := true
  onlyToVerifyAuthenticity := true
  requestCharge := 0
  replyCharge := 0

/-- Art. 14(1)(b). Evaluate an exchange after an inconclusive comparison. -/
private def checkInquiry (q : Inquiry) : Bool :=
  q.compliant birth (.copy cert) (some .forgeryOrTampering) .doubtRemains

#guard nextStep birth .original none .pending == .none
#guard nextStep birth .original (some .signature) .pending == .checkModels
#guard nextStep birth .original (some .signature) .dispelled == .none
#guard nextStep birth .original (some .sealOrStamp) .doubtRemains == .requestInformation
#guard checkInquiry inquiry
#guard !(inquiry.compliant birth .original (some .forgeryOrTampering) .doubtRemains)
#guard !(checkInquiry { inquiry with groundsStated := [.signature] })
#guard !(checkInquiry { inquiry with groundsStated := [] })
#guard !(inquiry.compliant birth (.copy cert) (some .forgeryOrTampering) .pending)
#guard !(checkInquiry { inquiry with electronicCopyViaIMI := false })
#guard !(checkInquiry { inquiry with requestCharge := 1 })
#guard !(checkInquiry { inquiry with replyCharge := 1 })
#guard !(checkInquiry { inquiry with onlyToVerifyAuthenticity := false })

/-- Art. 14(5). Friday receipt. The two following Fridays are holidays in this example. -/
private def received : Date := ⟨2026, 12, 18⟩

/-- Art. 14(5) and recital 37. The responding office observes Christmas and New Year. -/
private def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

/-- Art. 14(5). A flood has exceptionally cut off all access to the relevant archive
for the whole ordinary period. -/
private def flood : Impediment := ⟨true, true⟩

/-- Art. 14(5). The two authorities agree a later end date after access is restored. -/
private def agreement : Extension := ⟨true, true, ⟨2027, 1, 7⟩⟩

/-- Art. 14(5). Direct route for both the original and the certified copy. -/
private def directLimit (i : Impediment) (e : Option Extension) : Nat :=
  replyDeadline holidays received .both i e

-- Art. 14(5). Count from Monday 21 December. The 5th and 10th working days straddle New Year.
#guard ordinaryDeadline holidays received .issuer == (Date.mk 2026 12 28).toDays
#guard ordinaryDeadline holidays received .certifier == (Date.mk 2026 12 28).toDays
#guard ordinaryDeadline holidays received .central == (Date.mk 2027 1 5).toDays
#guard ordinaryDeadline [] received .issuer == (Date.mk 2026 12 25).toDays
#guard replyTimely holidays received ⟨2026, 12, 28⟩ .issuer ⟨false, false⟩ none true
#guard !(replyTimely holidays received ⟨2026, 12, 29⟩ .issuer ⟨false, false⟩ none true)
#guard replyTimely holidays received ⟨2027, 1, 5⟩ .central ⟨false, false⟩ none true
#guard !(replyTimely holidays received ⟨2027, 1, 6⟩ .central ⟨false, false⟩ none true)
#guard !(replyTimely holidays received ⟨2026, 12, 21⟩ .issuer ⟨false, false⟩ none false)
#guard !(replyTimely holidays received ⟨2026, 12, 17⟩ .issuer ⟨false, false⟩ none true)

-- Art. 14(5). Routine backlog, a manageable incident and one-sided notices all fail.
#guard flood.agreementDue
#guard directLimit flood none == (Date.mk 2026 12 28).toDays
#guard directLimit ⟨false, true⟩ (some agreement) == directLimit flood none
#guard directLimit ⟨true, false⟩ (some agreement) == directLimit flood none
#guard directLimit flood (some { agreement with requestedAuthorityAgrees := false }) ==
  directLimit flood none
#guard directLimit flood (some { agreement with requestingAuthorityAgrees := false }) ==
  directLimit flood none
#guard directLimit flood (some { agreement with untilDate := ⟨2026, 12, 24⟩ }) ==
  directLimit flood none
#guard directLimit flood (some agreement) == (Date.mk 2027 1 7).toDays
-- The same agreed date may extend the direct period yet fall inside the central period.
#guard directLimit flood (some { agreement with untilDate := ⟨2026, 12, 31⟩ }) ==
  (Date.mk 2026 12 31).toDays
#guard replyDeadline holidays received .central flood
  (some { agreement with untilDate := ⟨2026, 12, 31⟩ }) == (Date.mk 2027 1 5).toDays
#guard replyTimely holidays received ⟨2027, 1, 7⟩ .central flood (some agreement) true
#guard !(replyTimely holidays received ⟨2027, 1, 8⟩ .central flood (some agreement) true)

-- Art. 14(6). Failure to confirm, silence and an outstanding extension are distinct.
#guard !(releasedFromProcessing none (directLimit flood none) ⟨2026, 12, 28⟩)
#guard releasedFromProcessing none (directLimit flood none) ⟨2026, 12, 29⟩
#guard !(releasedFromProcessing none (directLimit flood (some agreement)) ⟨2026, 12, 29⟩)
#guard releasedFromProcessing (some .unableToVerify) (directLimit flood none) ⟨2026, 12, 21⟩
#guard !(releasedFromProcessing (some .confirmed) (directLimit flood none) ⟨2026, 12, 29⟩)

-- Art. 15 and Art. 16. The forwarding authority must be one of those designated.
#guard !(designationsValid 0 none)
#guard designationsValid 1 none
#guard !(designationsValid 2 none)
#guard designationsValid 2 (some 1)
#guard !(designationsValid 2 (some 2))
#guard assistanceComplete true true true true false false
#guard !(assistanceComplete true true true true true false)

-- Art. 12, Art. 22 and Arts. 24 to 26. Disclosure limits and the reporting calendar.
#guard portalModelComplete true true Lang.all
#guard !(portalModelComplete true true [.fr, .nl])
#guard IMINotice.mustPublish false .authoritiesAndContacts
#guard !(IMINotice.mustPublish true .anonymisedForgery)
#guard !(IMINotice.mustPublish false (commonDocumentNotice false))
#guard NationalInfo.identificationMethods.mustPublish false
#guard !(NationalInfo.copyFeatures.mustPublish false)
#guard firstNoticeDue .nationalHeadings == some ⟨2017, 2, 16⟩
#guard firstNoticeDue .publishedHeadings == some ⟨2018, 2, 16⟩
#guard firstNoticeDue .nationalLists == some ⟨2018, 8, 16⟩
#guard !(headingChangeComplete true true true false)
#guard assessmentDue == ⟨2021, 2, 16⟩
#guard reviewDue 0 == ⟨2024, 2, 16⟩
#guard reviewDue 1 == ⟨2027, 2, 16⟩

end EuLaw.Citizenship.PublicDocuments.Tests
