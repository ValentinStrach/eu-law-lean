import EuLawLean.Digital.ConditionalAccess

/-!
# Tests for Directive 98/84/EC (conditional access)

Dates are checked against the Official Journal (OJ L 320, 28.11.1998). The foreign decoder
scenario follows the facts of Joined Cases C-403/08 and C-429/08 Football Association Premier
League (a Greek satellite decoder card used in a United Kingdom public house). Other services,
devices and laws are illustrative.
-/

namespace EuLaw.Digital.ConditionalAccessTests

open EuLaw.Time EuLaw.Digital.ConditionalAccess

/-! ## Timeline (Arts. 6, 7, 8) -/

#guard entryIntoForce = ⟨1998, 11, 28⟩
#guard transpositionDeadline = ⟨2000, 5, 28⟩
#guard reportDeadline 0 = ⟨2001, 11, 28⟩
#guard reportDeadline 1 = ⟨2003, 11, 28⟩
#guard reportDeadline 2 = ⟨2005, 11, 28⟩
-- Transposition on the last day is in time, the day after is late.
#guard transposedInTime ⟨2000, 5, 28⟩
#guard !transposedInTime ⟨2000, 5, 29⟩

/-! ## Protected services (Art. 2(a), (b)) -/

def smartCard : AccessArrangement := { technicalMeasure := true, priorIndividualAuthorisation := true }
def noCard : AccessArrangement := { technicalMeasure := false, priorIndividualAuthorisation := false }

-- A pay-TV satellite package.
def payTv : Service := { kind := .television, accessProvisionOnly := false, remunerated := true, access := smartCard }
-- A free-to-air channel.
def freeToAir : Service := { kind := .television, accessProvisionOnly := false, remunerated := false, access := noCard }
-- A paid radio streaming service behind a login.
def payRadio : Service := { kind := .radio, accessProvisionOnly := false, remunerated := true, access := smartCard }
-- A paywalled online newspaper (information society service).
def paywall : Service := { kind := .informationSociety, accessProvisionOnly := false, remunerated := true, access := smartCard }
-- A conditional access operator selling access to broadcasters' channels as its own service.
def accessOperator : Service := { kind := .television, accessProvisionOnly := true, remunerated := true, access := smartCard }
-- A paid cinema ticket: not a listed service.
def cinema : Service := { kind := .other, accessProvisionOnly := false, remunerated := true, access := smartCard }
-- Encrypted with individual cards but free of charge: not against remuneration.
def freeEncrypted : Service := { kind := .television, accessProvisionOnly := false, remunerated := false, access := smartCard }

#guard payTv.isProtected
#guard payRadio.isProtected
#guard paywall.isProtected
#guard accessOperator.isProtected
#guard !freeToAir.isProtected
#guard !cinema.isProtected
#guard !freeEncrypted.isProtected

/-! ## Devices (Art. 2(c), (e)) and FAPL -/

-- A pirate decoder card, manufactured without the broadcaster's authorisation.
def pirateCard : Device :=
  { service := payTv, givesIntelligibleAccess := true, madeOrAdaptedWithoutAuthorisation := true,
    usedOutsideArea := false, falseIdentity := false, breachOfPrivateUseLimit := false }
-- FAPL: a Greek decoder card, authorised, used in a United Kingdom public house, obtained with a
-- false Greek address and used commercially despite a private-use limitation.
def greekCard : Device :=
  { service := payTv, givesIntelligibleAccess := true, madeOrAdaptedWithoutAuthorisation := false,
    usedOutsideArea := true, falseIdentity := true, breachOfPrivateUseLimit := true }
-- The same card after it has been reprogrammed to unlock extra channels.
def reprogrammedCard : Device := { greekCard with madeOrAdaptedWithoutAuthorisation := true }
-- A cracked decoder for a free-to-air channel: no protected service.
def freeCrack : Device := { pirateCard with service := freeToAir }

#guard pirateCard.isConditionalAccessDevice
#guard pirateCard.isIllicit
#guard greekCard.isConditionalAccessDevice
#guard greekCard.isForeignDecoder
#guard !greekCard.isIllicit
#guard reprogrammedCard.isIllicit
#guard !freeCrack.isIllicit

/-! ## Infringing activities (Art. 4) -/

def sellPirate : Activity := ⟨.sale, true, pirateCard⟩
def privatePossession : Activity := ⟨.possession, false, pirateCard⟩
def pubPossession : Activity := ⟨.possession, true, pirateCard⟩
def installPirate : Activity := ⟨.installation, true, pirateCard⟩
def advertPirate : Activity := ⟨.commercialCommunication, true, pirateCard⟩
def watchPirate : Activity := ⟨.useOfDevice, false, pirateCard⟩
def pubGreek : Activity := ⟨.possession, true, greekCard⟩
def importGreek : Activity := ⟨.importation, true, greekCard⟩
def hobbyManufacture : Activity := ⟨.manufacture, false, pirateCard⟩

#guard isInfringing sellPirate
#guard isInfringing pubPossession
#guard isInfringing installPirate
#guard isInfringing advertPirate
-- Private possession and use as such are outside Art. 4 under both readings.
#guard !isInfringing privatePossession
#guard !infringing .possessionOnly privatePossession
#guard !isInfringing watchPirate
-- FAPL: possession of a foreign decoder in a pub, and its import, are not infringing activities.
#guard !isInfringing pubGreek
#guard !infringing .possessionOnly importGreek
-- The two readings of Art. 4(a) differ on non-commercial manufacture.
#guard !isInfringing hobbyManufacture
#guard infringing .possessionOnly hobbyManufacture
#guard Act.point .sale = some .a
#guard Act.point .maintenance = some .b
#guard Act.point .commercialCommunication = some .c
#guard Act.point .useOfDevice = none

/-! ## Sanctions and remedies (Art. 5) -/

def goodSanctions : Sanctions :=
  { effective := true, dissuasive := true, proportionate := true, criminal := false, requiresKnowledge := true }
def weakSanctions : Sanctions := { goodSanctions with dissuasive := false }
def fullRemedies : Remedies := { damages := true, injunctionOrPreventive := true, disposal := true }
def noDisposal : Remedies := { fullRemedies with disposal := false }

-- Recitals 22 and 23: no criminal sanctions and a knowledge requirement are allowed.
#guard goodSanctions.compliant
#guard !weakSanctions.compliant
#guard fullRemedies.compliant true
#guard noDisposal.compliant false
#guard !noDisposal.compliant true
-- The pay-TV provider can sue the seller of pirate cards, not the private possessor.
#guard hasStanding payTv true true sellPirate
#guard !hasStanding payTv true true privatePossession
#guard !hasStanding payTv true false sellPirate

/-! ## Transposition (Arts. 3(1), 6) -/

def goodLaw : NationalLaw :=
  { prohibited := art4Acts, sanctions := goodSanctions, remedies := fullRemedies, referencesDirective := true, adopted := some ⟨2000, 5, 1⟩ }
-- A law that does not prohibit the promotion of illicit devices (Art. 4(c)), as in the Commission's
-- complaint against Spain in Case C-58/02.
def noPromotionBan : NationalLaw := { goodLaw with prohibited := art4Acts.erase .commercialCommunication }
def lateLaw : NationalLaw := { goodLaw with adopted := some ⟨2004, 1, 7⟩ }
def noLaw : NationalLaw := { goodLaw with adopted := none }

#guard goodLaw.transposes true
#guard !noPromotionBan.transposes true
#guard !lateLaw.transposes true
#guard !noLaw.transposes false

/-! ## Internal market (Art. 3(2)) -/

-- A ban on decoders from another Member State to protect against piracy of illicit devices
-- (a reason in the coordinated field) that goes beyond Art. 3(1).
def decoderImportBan : Restriction := ⟨.devices, true, true, false⟩
-- A ban on selling foreign pay-TV subscriptions for Art. 4 reasons.
def foreignServiceBan : Restriction := ⟨.protectedService, true, true, false⟩
-- The same for a domestic service.
def domesticServiceBan : Restriction := ⟨.protectedService, false, true, false⟩
-- A ban on foreign installers of decoders.
def installerBan : Restriction := ⟨.associatedService .installation, true, true, false⟩
-- The national prohibition required by Art. 3(1) itself.
def art3_1Ban : Restriction := ⟨.devices, true, true, true⟩
-- FAPL: a United Kingdom ban on the use of the Greek card.
def ukGreekBan : Restriction := deviceMeasure .devices true greekCard

#guard precludedByArt3_2 decoderImportBan
#guard precludedByArt3_2 foreignServiceBan
#guard precludedByArt3_2 installerBan
#guard !precludedByArt3_2 domesticServiceBan
#guard !precludedByArt3_2 art3_1Ban
#guard !precludedByArt3_2 ukGreekBan
#guard !precludedByArt3_2 privatePossessionBan

/-! ## Art. 56 TFEU (FAPL operative part 3) -/

def ukLaw : ForeignDecoderLegislation :=
  { bansImportSaleAndUse := true, serviceFromOtherMemberState := true, protectedSubjectMatter := true,
    falseIdentity := true, commercialUseDespitePrivateLimit := true }

#guard art56Precludes ukLaw
#guard art56Precludes { ukLaw with falseIdentity := false }
#guard !art56Precludes { ukLaw with serviceFromOtherMemberState := false }

end EuLaw.Digital.ConditionalAccessTests
