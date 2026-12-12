import EuLawLean.CivilJustice.ServiceOfDocuments

/-!
# Service of Documents Regulation 2020/1784: tests

Cross-border services in typical situations. Persons and dates are fictitious; the dates of entry
into force of the implementing acts used for Art. 37(2) and (3) are hypothetical inputs.
-/

namespace EuLaw.CivilJustice.ServiceOfDocuments.Tests

open EuLaw.CivilJustice.ServiceOfDocuments
open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa (Country Matter)

-- Application in time (Arts. 24, 36 and 37)

#guard inForce == ⟨2020, 12, 22⟩
#guard application == ⟨2022, 7, 1⟩
#guard itSystemApplication ⟨2022, 3, 24⟩ == ⟨2025, 4, 1⟩
#guard accessPointApplication ⟨2025, 6, 10⟩ == ⟨2027, 7, 1⟩
#guard oldArticleRepealed 7 ⟨2022, 3, 24⟩ == application
#guard oldArticleRepealed 4 ⟨2022, 3, 24⟩ == ⟨2025, 4, 1⟩
#guard evaluationDeadline ⟨2022, 3, 24⟩ == ⟨2030, 4, 1⟩
#guard delegationEnd 0 == ⟨2025, 12, 22⟩
#guard delegationEnd 1 == ⟨2030, 12, 22⟩
#guard delegationReportDeadline == ⟨2025, 3, 22⟩
#guard oppositionDeadline 0 == ⟨2025, 9, 22⟩
#guard objectionMonths false == 2 && objectionMonths true == 4
#guard designationExpiry ⟨2022, 7, 1⟩ 1 == ⟨2032, 7, 1⟩

-- Scope (Arts. 1, 7 and 21): a German court serves a claim on a defendant in Poland

def claimDEtoPL : Request :=
  { matter := .civilCommercial, kind := .judicial, origin := .DE, addressed := .PL,
    addressKnown := true, onRepresentativeInForum := false }

def unknownAddress : Request := { claimDEtoPL with addressKnown := false }
def taxClaim : Request := { claimDEtoPL with matter := .revenueCustomsAdministrative }
def domestic : Request := { claimDEtoPL with addressed := .DE }
def toSwitzerland : Request := { claimDEtoPL with addressed := .CH }
def representative : Request := { claimDEtoPL with onRepresentativeInForum := true }
def notarialDeed : Request := { claimDEtoPL with kind := .extrajudicial }
def divorce : Request := { claimDEtoPL with matter := .statusOrMatrimonialProperty }

#guard claimDEtoPL.inScope
#guard notarialDeed.inScope
#guard divorce.inScope
#guard !unknownAddress.inScope && unknownAddress.addressAssistance
#guard !taxClaim.inScope && !taxClaim.addressAssistance
#guard !domestic.inScope
#guard !toSwitzerland.inScope
#guard !representative.inScope
#guard !(civilOrCommercial .actaIureImperii)
#guard assistanceCompliant [.portalInformation]
#guard !assistanceCompliant []

-- Transmission and receipt (Arts. 8 and 10)

#guard formALanguageOk [.eu .pl] [.eu .en] (.eu .en)
#guard !formALanguageOk [.eu .pl] [.eu .en] (.eu .de)

def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

-- received on Monday 2 March 2026: acknowledgment by other means by Monday 9 March
#guard ackDeadline [] ⟨2026, 3, 2⟩ .otherMeans == some (⟨2026, 3, 9⟩ : Date).toDays
#guard ackDeadline [] ⟨2026, 3, 2⟩ .itSystem == none
-- received on Friday 18 December 2026: day seven is Christmas, extended to Monday 28 December
#guard ackDeadline christmas2026 ⟨2026, 12, 18⟩ .otherMeans == some (⟨2026, 12, 28⟩ : Date).toDays
#guard forwardedAckDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays

def cleanReceipt : ReceiptFacts :=
  { manifestlyOutsideScope := false, formalDefectPreventsService := false,
    missingInformation := false, territoriallyCompetent := true, compliesArt8_2 := true }
def wrongAgency : ReceiptFacts := { cleanReceipt with territoriallyCompetent := false }
def wrongAgencyBadForm : ReceiptFacts := { wrongAgency with compliesArt8_2 := false }
def incomplete : ReceiptFacts := { cleanReceipt with missingInformation := true }
def taxRequest : ReceiptFacts := { cleanReceipt with manifestlyOutsideScope := true }

#guard receiptOutcome cleanReceipt == .proceed
#guard receiptOutcome wrongAgency == .forward
#guard receiptOutcome wrongAgencyBadForm == .requestMissing
#guard receiptOutcome incomplete == .requestMissing
#guard receiptOutcome taxRequest == .returnRequest

-- Service within one month (Art. 11): received 15 January 2026, 15 February is a Sunday
#guard serviceDeadline [] ⟨2026, 1, 15⟩ == (⟨2026, 2, 16⟩ : Date).toDays
#guard !serviceLate [] ⟨2026, 1, 15⟩ ⟨2026, 2, 16⟩
#guard serviceLate [] ⟨2026, 1, 15⟩ ⟨2026, 2, 17⟩
#guard delayForm true == .formJ && delayForm false == .formK
#guard continueService true false
#guard !continueService true true

-- Refusal for language reasons (Art. 12)

-- a German claim served in Poland on an addressee who reads only Polish
def germanOnly : LanguageFacts :=
  { docLanguages := [.eu .de], understood := [.eu .pl], placeOfficial := [.eu .pl] }
def withPolishTranslation : LanguageFacts := { germanOnly with docLanguages := [.eu .de, .eu .pl] }
def readsGerman : LanguageFacts := { germanOnly with understood := [.eu .pl, .eu .de] }
def turkishSpeaker : LanguageFacts :=
  { docLanguages := [.other "tr"], understood := [.other "tr"], placeOfficial := [.eu .pl] }

#guard germanOnly.refusalGround && germanOnly.formLRequired
#guard !withPolishTranslation.refusalGround && !withPolishTranslation.formLRequired
-- form L is enclosed even where the addressee understands the language
#guard !readsGerman.refusalGround && readsGerman.formLRequired
#guard !turkishSpeaker.refusalGround && turkishSpeaker.formLRequired
#guard formLLanguages (.eu .de) (.eu .pl) (some (.eu .fr)) == [.eu .de, .eu .pl, .eu .fr]

-- served Wednesday 4 March 2026: written refusal possible until Wednesday 18 March
#guard refusalDeadline [] ⟨2026, 3, 4⟩ == (⟨2026, 3, 18⟩ : Date).toDays
#guard refusalTimely [] ⟨2026, 3, 4⟩ ⟨2026, 3, 18⟩ true
#guard !refusalTimely [] ⟨2026, 3, 4⟩ ⟨2026, 3, 19⟩ true
#guard refusalTimely [] ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ false
#guard !refusalTimely [] ⟨2026, 3, 4⟩ ⟨2026, 3, 10⟩ false
#guard validRefusal [] germanOnly ⟨2026, 3, 4⟩ ⟨2026, 3, 12⟩ true
#guard !validRefusal [] readsGerman ⟨2026, 3, 4⟩ ⟨2026, 3, 12⟩ true

-- Date of service (Arts. 12(5), 13 and 19a(2))

def refusedThenRemedied : ServiceDates :=
  { method := .agency, served := ⟨2026, 3, 4⟩, remedied := some ⟨2026, 4, 20⟩,
    periodLawDate := some ⟨2026, 3, 2⟩ }
def remediedNoPeriod : ServiceDates := { refusedThenRemedied with periodLawDate := none }
def accessPointRemedied : ServiceDates := { refusedThenRemedied with method := .accessPoint }

#guard refusedThenRemedied.dateOfService == ⟨2026, 4, 20⟩
#guard refusedThenRemedied.dateForApplicant == ⟨2026, 3, 2⟩
#guard remediedNoPeriod.dateForApplicant == ⟨2026, 4, 20⟩
#guard accessPointRemedied.dateForApplicant == ⟨2026, 3, 4⟩

-- Other means (Arts. 15 to 20)

def noFacts : MethodFacts :=
  { exceptionalCircumstances := false, coercive := false, addressedOpposesArt17 := false,
    addresseeNationalOfOrigin := false, registeredWithAck := false,
    knownAddressForService := false, availableDomestically := false, qualifiedDelivery := false,
    priorConsentElectronic := false, priorConsentEmail := false, ackWithDate := false,
    addressedConditionsMet := true, priorConsentAccessPoint := false, interestedPerson := false,
    directPermitted := false }
def opposed : MethodFacts := { noFacts with addressedOpposesArt17 := true }
def opposedNational : MethodFacts := { opposed with addresseeNationalOfOrigin := true }
def registered : MethodFacts := { noFacts with registeredWithAck := true }
def email : MethodFacts :=
  { noFacts with
    knownAddressForService := true
    availableDomestically := true
    priorConsentEmail := true
    ackWithDate := true }
def emailNoAck : MethodFacts := { email with ackWithDate := false }
def emailStricterState : MethodFacts := { email with addressedConditionsMet := false }
def eDelivery : MethodFacts :=
  { noFacts with
    knownAddressForService := true
    availableDomestically := true
    qualifiedDelivery := true
    priorConsentElectronic := true }
def portal : MethodFacts :=
  { noFacts with knownAddressForService := true, priorConsentAccessPoint := true }
def bailiff : MethodFacts := { noFacts with interestedPerson := true, directPermitted := true }

def apFrom : Date := ⟨2027, 7, 1⟩

#guard available noFacts apFrom ⟨2026, 6, 1⟩ .agency
#guard !available noFacts apFrom ⟨2026, 6, 1⟩ .diplomaticChannel
#guard available noFacts apFrom ⟨2026, 6, 1⟩ .consular
#guard !available opposed apFrom ⟨2026, 6, 1⟩ .consular
#guard available opposedNational apFrom ⟨2026, 6, 1⟩ .consular
#guard available registered apFrom ⟨2026, 6, 1⟩ .postal
#guard !available noFacts apFrom ⟨2026, 6, 1⟩ .postal
#guard available email apFrom ⟨2026, 6, 1⟩ .electronic
#guard !available emailNoAck apFrom ⟨2026, 6, 1⟩ .electronic
#guard !available emailStricterState apFrom ⟨2026, 6, 1⟩ .electronic
#guard available eDelivery apFrom ⟨2026, 6, 1⟩ .electronic
#guard !available portal apFrom ⟨2026, 6, 1⟩ .accessPoint
#guard available portal apFrom ⟨2027, 7, 1⟩ .accessPoint
#guard available bailiff apFrom ⟨2026, 6, 1⟩ .direct
#guard !available noFacts apFrom ⟨2026, 6, 1⟩ .direct

#guard applicantPays .translation && applicantPays .judicialOfficer
#guard applicantPays .particularMethod && !applicantPays .addressedStateServices
#guard feeCompliant 5000 5000 && !feeCompliant 5000 7500

-- Defendant not entering an appearance (Art. 22)

def noCertificate : DefaultFacts :=
  { instituting := true, appeared := false, sufficientTime := false, domesticMethod := false,
    actuallyDelivered := false, derogationCommunicated := true,
    transmittedByRegulationMethod := true, transmitted := ⟨2026, 1, 10⟩, adequateMonths := 4,
    certificateReceived := false, reasonableEfforts := true }
def served : DefaultFacts := { noCertificate with sufficientTime := true, domesticMethod := true }
def noDerogation : DefaultFacts := { noCertificate with derogationCommunicated := false }
def appeared : DefaultFacts := { noDerogation with appeared := true }
def longerPeriod : DefaultFacts := { noCertificate with adequateMonths := 8 }

-- six months from 10 January 2026 end on Friday 10 July 2026; a four-month period counts as six
#guard noCertificate.minMonths == 6
#guard !noCertificate.judgmentAllowed [] ⟨2026, 7, 10⟩
#guard noCertificate.judgmentAllowed [] ⟨2026, 7, 11⟩
#guard !longerPeriod.judgmentAllowed [] ⟨2026, 8, 11⟩
#guard longerPeriod.judgmentAllowed [] ⟨2026, 9, 11⟩
#guard !noDerogation.judgmentAllowed [] ⟨2027, 7, 11⟩
#guard served.judgmentAllowed [] ⟨2026, 2, 1⟩
#guard appeared.judgmentAllowed [] ⟨2026, 2, 1⟩
#guard provisionalMeasuresAllowed true

-- Arts. 18 and 22(1)(b): the German court considers the postal evidence for its claim
-- sent to Poland. There is time for a defence and no separate domestic service or derogation.
private def postalClaim : DefaultFacts := { noDerogation with sufficientTime := true }
private def housemate : PostalDelivery :=
  { evidence := .acknowledgement, recipient := .householdMember, atAddresseesHome := true,
    adult := true, ableToAccept := true, willingToAccept := true }
private def onPostalEvidence (p : PostalDelivery) : Bool :=
  postalClaim.judgmentAllowed [] ⟨2026, 2, 1⟩ (some p)

-- A housemate living with the defendant need not be a relative. The next-door neighbour
-- in the same block is a different case even if they accept and sign at the defendant's door.
#guard onPostalEvidence housemate
#guard !onPostalEvidence { housemate with recipient := .other }
#guard !onPostalEvidence { housemate with adult := false }
#guard !onPostalEvidence { housemate with willingToAccept := false }
#guard !onPostalEvidence { housemate with ableToAccept := false }
#guard !onPostalEvidence { housemate with atAddresseesHome := false }

-- The original return slip is missing. The carrier supplies an equally reliable delivery
-- record identifying the employee who received the letter at the home and how it was handed over.
private def employee : PostalDelivery :=
  { housemate with recipient := .employeeAtHome, evidence := .otherDocument true true }
#guard onPostalEvidence employee
#guard !onPostalEvidence { employee with evidence := .otherDocument true false }
#guard !onPostalEvidence { employee with evidence := .otherDocument false true }
#guard !onPostalEvidence { employee with evidence := .noProofOfDelivery }

-- The addressee proves that the employee never passed on the claim and that they could
-- not learn of the proceedings. A documented, otherwise qualifying handover no longer suffices.
#guard !onPostalEvidence { employee with substituteDeliveryRebutted := true }
-- Where forum law requires this claim to be served in person, delivery to the employee fails.
-- The defendant's own receipt at their workplace satisfies the personal-service requirement.
#guard !onPostalEvidence { employee with personalServiceRequired := true }
#guard onPostalEvidence { evidence := .acknowledgement, recipient := .addressee,
                          personalServiceRequired := true }

-- Even proved delivery cannot make up for a hearing set too early for a defence.
#guard !(noDerogation.judgmentAllowed [] ⟨2026, 2, 1⟩ (some housemate))
-- Where the court examines the actual postal handover, a general delivery flag cannot
-- replace missing proof. An independently established domestic service under (1)(a) can suffice.
private def withoutProof : PostalDelivery := { housemate with evidence := .noProofOfDelivery }
#guard !({ postalClaim with actuallyDelivered := true } : DefaultFacts).judgmentAllowed
  [] ⟨2026, 2, 1⟩ (some withoutProof)
#guard served.judgmentAllowed [] ⟨2026, 2, 1⟩ (some withoutProof)
#guard noCertificate.judgmentAllowed [] ⟨2026, 7, 11⟩ (some withoutProof)

def relief : ReliefFacts :=
  { instituting := true, defaultJudgment := true, noKnowledgeWithoutFault := true,
    primaFacieDefence := true, reasonableTime := true, statusOrCapacity := false,
    nationalDeadline := some ⟨2026, 9, 1⟩ }
def reliefLawfulDeadline : ReliefFacts := { relief with nationalDeadline := some ⟨2027, 6, 1⟩ }
def reliefStatus : ReliefFacts := { relief with statusOrCapacity := true }

-- judgment of 1 March 2026: a deadline of 1 September 2026 is too early; one year runs anyway
#guard !deadlineLawful ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩
#guard deadlineLawful ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩
#guard reliefAvailable relief ⟨2026, 3, 1⟩ ⟨2027, 2, 1⟩
#guard reliefAvailable relief ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩
#guard !reliefAvailable relief ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩
#guard reliefAvailable reliefLawfulDeadline ⟨2026, 3, 1⟩ ⟨2027, 5, 1⟩
#guard !reliefAvailable reliefLawfulDeadline ⟨2026, 3, 1⟩ ⟨2027, 6, 2⟩
#guard !reliefAvailable reliefStatus ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩

-- Non-vacuity of the theorems on Art. 12 and Art. 22

example : germanOnly.refusalGround = true := by decide
example : noCertificate.derogation [] ⟨2026, 7, 11⟩ = true := by decide

end EuLaw.CivilJustice.ServiceOfDocuments.Tests
