import EuLawLean.IP.TradeMarkApplications

/-! # EUIPO application and evidence cases for Implementing Regulation 2018/626 -/

namespace EuLaw.IP.TradeMarkApplicationsTests

open EuLaw.Time
open EuLaw.IP.TradeMarkApplications

private def digital := Medium.electronic true
private def a4 := Medium.paper true 297_000 210_000 25_000
private def sign (kind : MarkType) (depiction : Depiction) (medium := digital) : Representation :=
  { subject := kind, indicated := some kind, depiction, medium, meetsRegisterStandard := true }

-- Art. 3(1)-(3): an application for the plain word 'LUMEN' and its separately stylised logo.
private def word := sign .word (.word true)
#guard word.compliant
#guard !{ word with indicated := none }.compliant
#guard !(sign .word (.word false)).compliant
#guard (sign .figurative (.figurative true)).compliant
#guard !(sign .word (.figurative true)).compliant
#guard !(sign .figurative (.figurative false)).compliant
#guard !{ word with meetsRegisterStandard := false }.compliant

-- Art. 3(3)(c),(5)-(8): six photographic views of a bottle fit on one separate A4 sheet.
-- A 1-micrometre excess or deficient margin falls outside the literal dimension.
private def bottle := sign .shape (.shape (.staticGraphicOrPhotographic 6)) a4
#guard bottle.compliant
#guard !{ bottle with medium := .paper true 297_001 210_000 25_000 }.compliant
#guard !{ bottle with medium := .paper true 297_000 210_001 25_000 }.compliant
#guard !{ bottle with medium := .paper true 297_000 210_000 24_999 }.compliant
#guard !{ bottle with medium := .paper false 297_000 210_000 25_000 }.compliant
#guard !{ bottle with orientationClearOrEachMarkedTop := false }.compliant
#guard !{ bottle with scalableWhereApplicable := false }.compliant
#guard !{ bottle with depiction := .shape (.staticGraphicOrPhotographic 7) }.compliant
#guard !(sign .shape (.shape (.staticGraphicOrPhotographic 7))).compliant
#guard !(sign .shape (.shape (.staticGraphicOrPhotographic 0))).compliant
#guard (sign .shape (.shape .computerGeneratedModel)).compliant
#guard !(sign .shape (.shape .computerGeneratedModel) (.electronic false)).compliant
#guard !(sign .shape (.shape .computerGeneratedModel) a4).compliant

-- Art. 3(2),(3)(d)-(f): only the claimed stripe on the shoe is protected. A suitable
-- visual disclaimer need not consist of dotted lines. A description cannot add a second stripe.
private def stripe := sign .position (.position true true)
#guard { stripe with descriptionWithinScope := some true }.compliant
#guard !{ stripe with descriptionWithinScope := some false }.compliant
#guard !(sign .position (.position true false)).compliant
#guard (sign .pattern (.pattern true)).compliant
#guard !(sign .pattern (.pattern false)).compliant
#guard (sign .colour (.singleColour true true)).compliant
#guard !(sign .colour (.singleColour true false)).compliant
#guard !{ sign .colour (.singleColour true true) with descriptionWithinScope := some true }.compliant
#guard { sign .colour (.colourCombination true true) with descriptionWithinScope := some true }.compliant
#guard !(sign .colour (.colourCombination false true)).compliant
#guard !(sign .colour (.colourCombination true false)).compliant

-- Art. 3(3)(g)-(j): accurate musical notation represents a jingle even on paper.
-- Sequential stills can represent a motion mark, but do not produce a multimedia mark.
#guard (sign .sound (.sound .accurateMusicalNotation) a4).compliant
#guard (sign .sound (.sound .reproducingAudio)).compliant
#guard !(sign .sound (.sound .reproducingAudio) a4).compliant
#guard !(sign .sound (.sound .other)).compliant
#guard { sign .motion (.motion .sequentialStillsShowingMovement) a4 with
    descriptionWithinScope := some true }.compliant
#guard (sign .motion (.motion .reproducingVideo)).compliant
#guard !{ sign .motion (.motion .reproducingVideo) with descriptionWithinScope := some true }.compliant
#guard (sign .multimedia (.multimedia true)).compliant
#guard !(sign .multimedia (.motion .sequentialStillsShowingMovement)).compliant
#guard !(sign .multimedia (.multimedia false)).compliant
#guard (sign .hologram (.hologram .reproducingVideo)).compliant
#guard (sign .hologram (.hologram (.graphicOrPhotographicViews true)) a4).compliant
#guard !(sign .hologram (.hologram (.graphicOrPhotographicViews false)) a4).compliant

-- Art. 3(4),(9): an unlisted sign can use an appropriate, sufficiently determinate
-- representation. Posting a specimen alone fails irrespective of its label.
private def other := { sign .other .otherRepresentation with indicated := none }
#guard other.compliant
#guard !{ other with meetsRegisterStandard := false }.compliant
#guard !{ other with depiction := .specimenAlone, descriptionWithinScope := some true }.compliant

-- Art. 2(1): two joint applicants, the second previously assigned an EUIPO ID.
private def applicant : Applicant := ⟨true, false, [41, 79], true⟩
private def knownApplicant : Applicant := ⟨true, true, [], false⟩
private def application : Application :=
  { requestedEURegistration := true
    applicants := [applicant, knownApplicant]
    representation := word
    goodsAndServicesIdentified := true
    languages := some (.pl, .fr)
    signedByApplicantOrRepresentative := true }

#guard application.generalFormComplete
#guard application.claimNoticesComplete
#guard !{ application with applicants := [] }.generalFormComplete
#guard !{ application with applicants := [{knownApplicant with properName := false}] }.generalFormComplete
#guard !{ application with applicants := [{applicant with stateOfDomicileSeatOrEstablishment := false}]
  }.generalFormComplete
#guard { application with representatives := [⟨true, true, false⟩] }.generalFormComplete
#guard !{ application with representatives := [⟨false, true, false⟩] }.generalFormComplete
#guard !{ application with signedByApplicantOrRepresentative := false }.generalFormComplete
#guard !{ application with goodsAndServicesIdentified := false }.generalFormComplete
#guard serviceAddress [41, 79] none == some 41
#guard serviceAddress [41, 79] (some 79) == some 79
#guard serviceAddress [41, 79] (some 88) == some 41
#guard serviceAddress [] none == none
#guard !{ application with languages := some (.fr, .fr) }.generalFormComplete
#guard !{ application with languages := some (.fr, .pl) }.generalFormComplete
#guard !{ application with languages := some (.tr, .en) }.generalFormComplete
#guard { application with languages := some (.de, .en) }.generalFormComplete
#guard !{ application with category := .collective }.generalFormComplete
#guard { application with category := .certification, indicatedCategory := some .certification
  }.generalFormComplete

-- Art. 2(1)(f)-(h), Art. 39: an omitted earlier file number affects that claim.
-- In a proceeding assessed today it leaves the general-form result intact.
private def claims := { application with claimsAtFiling := [.priority true true true false] }
#guard claims.review ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ == some ⟨true, false⟩
#guard { application with claimsAtFiling := [.priority true true true true, .exhibition true true true,
  .seniority true true true true true] }.claimNoticesComplete
#guard !{ application with claimsAtFiling := [.exhibition true false true] }.claimNoticesComplete
-- Art. 2(1)(h) and EUTMR Art. 39(2). The number and filing date are separate.
#guard !(ClaimNotice.seniority true true (earlierFilingDate := false) true true).complete
#guard !(ClaimNotice.seniority true true (earlierFilingDate := true) false true).complete
#guard !{ application with claimsAtFiling := [.seniority true true false true true] }.claimNoticesComplete
#guard application.review ⟨2017, 9, 30⟩ ⟨2026, 12, 12⟩ == none
#guard application.review ⟨2017, 10, 1⟩ ⟨2018, 5, 13⟩ == none
#guard application.review ⟨2017, 10, 1⟩ ⟨2018, 5, 14⟩ == some ⟨true, true⟩

-- Art. 2(3): the association's regulations may follow the collective-mark application.
#guard regulationsOfUseOnTime [] .individual ⟨2026, 9, 15⟩ none
#guard !regulationsOfUseOnTime [] .collective ⟨2026, 9, 15⟩ none
#guard regulationsOfUseOnTime [] .collective ⟨2026, 9, 15⟩ (some ⟨2026, 11, 16⟩)
#guard !regulationsOfUseOnTime [] .certification ⟨2026, 9, 15⟩ (some ⟨2026, 11, 17⟩)

-- Arts. 4 and 6: a claim of seniority received on 30 November carries a different
-- documentary deadline from ordinary priority claimed at the EU filing on 30 October.
-- 28 February 2027 is a Sunday, so the former deadline reaches Monday 1 March.
private def document : EarlierDocument := ⟨⟨2027, 3, 1⟩, .officialBulletinExtract, true, true⟩
private def registrationCopy : EarlierEvidence := ⟨false, false, some document⟩
#guard !registrationCopy.priorityProof [] ⟨2026, 10, 30⟩
#guard registrationCopy.seniorityProof [] ⟨2026, 11, 30⟩
#guard !{ registrationCopy with document := some { document with received := ⟨2027, 3, 2⟩ }
    }.seniorityProof [] ⟨2026, 11, 30⟩
#guard !{ registrationCopy with document := some { document with source := .other }
    }.seniorityProof [] ⟨2026, 11, 30⟩
#guard !{ registrationCopy with document := some { document with coloursFaithfullyRecorded := false }
    }.seniorityProof [] ⟨2026, 11, 30⟩
#guard (EarlierEvidence.mk true true none).priorityProof [] ⟨2026, 10, 30⟩
#guard !(EarlierEvidence.mk false true none).priorityProof [] ⟨2026, 10, 30⟩
#guard !(EarlierEvidence.mk true false none).priorityProof [] ⟨2026, 10, 30⟩
#guard (EarlierEvidence.mk true false none).seniorityProof [] ⟨2026, 11, 30⟩
#guard { registrationCopy with document := some { document with received := ⟨2026, 10, 30⟩ }
    }.seniorityProof [] ⟨2026, 11, 30⟩

-- Art. 4(2): for a request under the Regulation itself, the Office sets the deadline.
-- An outside-Office-language application does not by itself constitute such a request.
private def translationLimit : Date := ⟨2027, 4, 9⟩
#guard meetsTranslationRequest false .pl .en none none
#guard !meetsTranslationRequest false .pl .en (some translationLimit) none
#guard meetsTranslationRequest false .pl .en (some translationLimit) (some (.en, translationLimit))
#guard !meetsTranslationRequest false .pl .en (some translationLimit) (some (.fr, translationLimit))
#guard !meetsTranslationRequest false .pl .en (some translationLimit) (some (.en, ⟨2027, 4, 10⟩))
#guard meetsTranslationRequest true .pl .en (some translationLimit) none

-- Art. 5: an official exhibition opened on 10 March. The applicant first displayed the mark
-- on 12 March. A certificate received on 11 December is timely for the 11 September filing.
private def opening : Date := ⟨2026, 3, 10⟩
private def display : Date := ⟨2026, 3, 12⟩
private def filed : Date := ⟨2026, 9, 11⟩
private def certificate : ExhibitionCertificate :=
  ⟨⟨2026, 12, 11⟩, true, true, some opening, some display, true⟩
#guard exhibitionPrecedence [] true true opening display filed (some certificate) == some display
#guard exhibitionPrecedence [] true true opening display filed (some certificate)
  (some (Date.mk 2026 9 10).toDays) == none
#guard exhibitionPrecedence [] false true opening display filed (some certificate) == none
#guard exhibitionPrecedence [] true false opening display filed (some certificate) == none
#guard exhibitionPrecedence [] true true opening display filed none == none
#guard !{ certificate with firstPublicUseStated := none }.sufficient [] opening display filed
#guard { certificate with firstPublicUseStated := none }.sufficient [] opening opening filed
#guard !{ certificate with openingStated := none }.sufficient [] opening display filed
#guard !{ certificate with identificationOfActualUseDulyCertified := false }.sufficient [] opening display filed
#guard !{ certificate with received := ⟨2026, 12, 12⟩ }.sufficient [] opening display filed
#guard !{ certificate with issuedAtExhibitionByCompetentIndustrialPropertyAuthority := false
  }.sufficient [] opening display filed

end EuLaw.IP.TradeMarkApplicationsTests
