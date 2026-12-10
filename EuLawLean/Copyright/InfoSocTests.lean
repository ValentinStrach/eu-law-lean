import EuLawLean.Copyright.InfoSoc

/-!
# InfoSoc Directive 2001/29/EC and Satellite and Cable Directive 93/83/EEC: tests

Leading CJEU cases replayed through `EuLaw.Copyright.InfoSoc`, plus satellite and cable
scenarios. The national law used (`frLaw`) is an assumption of the tests, not the actual
French transposition.
-/

namespace EuLaw.Copyright.InfoSocTests

open EuLaw.Time EuLaw.Copyright.InfoSoc

/-! ## Rights -/

#guard hasRight .author .communication
#guard !hasRight .performer .communication
#guard hasRight .broadcaster .makingAvailable
#guard !hasRight .phonogramProducer .distribution
#guard infoSocReportDue 0 = ⟨2004, 12, 22⟩
#guard infoSocReportDue 2 = ⟨2010, 12, 22⟩

/-! ## Communication to the public -/

/-- SGAE (C-306/05): TV sets in hotel rooms, a new public of successive guests. -/
def sgaeHotel : Communication :=
  { deliberateIntervention := true, indeterminate := true, fairlyLargeNumber := true,
    differentTechnicalMeans := false, publicTakenIntoAccount := false }
#guard sgaeHotel.isCommunicationToPublic

/-- Del Corso (C-135/10): background radio in a dentist's surgery. -/
def delCorso : Communication :=
  { deliberateIntervention := true, indeterminate := false, fairlyLargeNumber := false,
    differentTechnicalMeans := false, publicTakenIntoAccount := false }
#guard !delCorso.isCommunicationToPublic

/-- Reha Training (C-117/15): TV in a rehabilitation centre, patients counted cumulatively. -/
def rehaTraining : Communication :=
  { deliberateIntervention := true, indeterminate := true, fairlyLargeNumber := true,
    differentTechnicalMeans := false, publicTakenIntoAccount := false }
#guard rehaTraining.isCommunicationToPublic

/-- ITV v TVCatchup (C-607/11): internet live stream of free-to-air broadcasts, a different
    technical means, so no new public is needed. -/
def tvCatchup : Communication :=
  { deliberateIntervention := true, indeterminate := true, fairlyLargeNumber := true,
    differentTechnicalMeans := true, publicTakenIntoAccount := true }
#guard tvCatchup.isCommunicationToPublic

/-- Stim and SAMI (C-753/18): radios fitted in rental cars, no act of communication. -/
def rentalCars : Communication :=
  { deliberateIntervention := false, indeterminate := true, fairlyLargeNumber := true,
    differentTechnicalMeans := false, publicTakenIntoAccount := false }
#guard !rentalCars.isCommunicationToPublic

/-- Ziggo (C-610/15): The Pirate Bay indexes torrents of unauthorised works. -/
def pirateBay : Communication :=
  { deliberateIntervention := true, indeterminate := true, fairlyLargeNumber := true,
    differentTechnicalMeans := false, initialAuthorised := false,
    publicTakenIntoAccount := false }
#guard pirateBay.isCommunicationToPublic

/-- Renckhoff (C-161/17): a photo copied and reposted on a school website: new public, the
    rightholder only took into account visitors of the original site. -/
def renckhoff : Communication :=
  { deliberateIntervention := true, indeterminate := true, fairlyLargeNumber := true,
    differentTechnicalMeans := false, publicTakenIntoAccount := false }
#guard renckhoff.isCommunicationToPublic

/-! ## Links -/

/-- Svensson: links to freely accessible newspaper articles. -/
def svenssonLink : Link := { targetAuthorised := true, targetFreelyAccessible := true }
#guard !svenssonLink.isCommunicationToPublic

/-- Svensson para. 31: a link circumventing a paywall. -/
def paywallLink : Link :=
  { targetAuthorised := true, targetFreelyAccessible := false, circumventsRestriction := true }
#guard paywallLink.isCommunicationToPublic

/-- GS Media: GeenStijl, a for-profit site, linking to leaked Playboy photos. -/
def geenStijl : Link :=
  { targetAuthorised := false, targetFreelyAccessible := true, forProfit := true }
#guard geenStijl.isCommunicationToPublic

/-- A private blogger, not for profit, unaware of the unlawfulness. -/
def blogger : Link := { targetAuthorised := false, targetFreelyAccessible := true }
#guard !blogger.isCommunicationToPublic

/-- VG Bild-Kunst: framing despite anti-framing measures. -/
def framing : Link :=
  { targetAuthorised := true, targetFreelyAccessible := true, circumventsRestriction := true }
#guard framing.isCommunicationToPublic

/-! ## Distribution and exhaustion -/

/-- Laserdisken: DVDs bought in the United States with consent. -/
def usDvd : Dealing :=
  { tangible := true, transferOfOwnership := true, inUnion := false, byOrWithConsent := true }
#guard usDvd.isDistribution
#guard !usDvd.exhausts

/-- A book sold in Germany by the publisher: resale anywhere in the Union is free. -/
def germanBook : Dealing :=
  { tangible := true, transferOfOwnership := true, inUnion := true, byOrWithConsent := true }
#guard germanBook.exhausts
#guard exhaustedBy [usDvd, germanBook]

/-- Tom Kabinet: a "second-hand" e-book. -/
def eBook : Dealing :=
  { tangible := false, transferOfOwnership := true, inUnion := true, byOrWithConsent := true }
#guard !eBook.isDistribution
#guard !eBook.exhausts

/-- Peek and Cloppenburg: furniture copies exhibited in shop windows, no transfer. -/
def shopDisplay : Dealing :=
  { tangible := true, transferOfOwnership := false, inUnion := true, byOrWithConsent := false }
#guard !shopDisplay.isDistribution

/-- Dimensione Direct: advertising unauthorised furniture copies to Italian consumers. -/
def advertising : Dealing :=
  { tangible := true, transferOfOwnership := false, offerOrAdvertising := true,
    inUnion := true, byOrWithConsent := false }
#guard advertising.isDistribution

-- Art and Allposters: posters transferred onto canvas are new objects; the history of the
-- canvas is empty, so the right is not exhausted.
#guard !exhaustedBy []

/-! ## Exceptions -/

#guard Exception.all.length = 20
#guard (Exception.all.filter Exception.inParagraph2).length = 5
#guard !Exception.reprography.covers .communication
#guard Exception.quotation.covers .makingAvailable
#guard Exception.teachingResearch.requiresSource
#guard Exception.privateCopying.requiresFairCompensation
#guard !Exception.quotation.requiresFairCompensation

def passes : ThreeStep :=
  { specialCase := true, noConflictNormalExploitation := true, noUnreasonablePrejudice := true }
def fails : ThreeStep := { passes with noConflictNormalExploitation := false }

/-- An assumed national law transposing private copying, quotation, parody and teaching,
    exercising Art. 6(4) for private copying. -/
def frLaw : NationalLaw :=
  { exceptions := [.privateCopying, .quotation, .parodyPastiche, .teachingResearch,
    .reprography], tpmPrivateCopying := true }

/-- A film critic quoting a short clip in an online review. -/
def critique : Use :=
  { exception := .quotation, right := .makingAvailable, specificConditions := true,
    threeStep := passes }
#guard critique.permitted frLaw

-- The same quotation in a Member State that did not transpose 5(3)(d).
#guard !critique.permitted { exceptions := [.privateCopying] }

-- Panorama not transposed in `frLaw`.
#guard !({ critique with exception := .panorama } : Use).permitted frLaw

-- Teaching use for a commercial course.
#guard !({ critique with exception := .teachingResearch, nonCommercial := false } : Use).permitted frLaw

-- Failing the second step of the three-step test.
#guard !({ critique with threeStep := fails } : Use).permitted frLaw

-- Private copying cannot justify making available (VCAST).
#guard !({ critique with exception := .privateCopying, right := .makingAvailable } : Use).permitted frLaw

/-! ### Art. 5(1) -/

def browsingCopy : TemporaryCopy :=
  { temporary := true, transientOrIncidental := true, integralEssentialPartOfProcess := true,
        forIntermediaryTransmission := false, forLawfulUse := true,
        noIndependentEconomicSignificance := true, threeStep := passes }
-- PRCA (C-360/13): screen and cache copies when viewing a website.
#guard browsingCopy.exempt
-- Filmspeler (C-527/15): streaming pirated films through a media player.
#guard !({ browsingCopy with forLawfulUse := false } : TemporaryCopy).exempt
-- Infopaq (C-5/08): printing out an 11-word extract is not transient.
#guard !({ browsingCopy with transientOrIncidental := false } : TemporaryCopy).exempt

/-! ### Private copying and levies -/

def homeCopy : PrivateCopy :=
  { byNaturalPerson := true, forPrivateUse := true, nonCommercialEnds := true,
        lawfulSource := true }
#guard homeCopy.conditions
-- ACI Adam: copy of a downloaded pirated film.
#guard !({ homeCopy with lawfulSource := false } : PrivateCopy).conditions
-- VCAST: cloud recording service retransmitting broadcasts.
#guard !({ homeCopy with noCommunicationInvolved := false } : PrivateCopy).conditions

/-- Padawan: Spanish levy charged indiscriminately on business equipment. -/
def padawan : Levy :=
  { chargedOnPrivateEquipment := true, indiscriminateBusinessUse := true,
    professionalReimbursement := false }
#guard !padawan.compatible
#guard ({ padawan with professionalReimbursement := true } : Levy).compatible

/-! ### Quotation, parody and pastiche -/

/-- Spiegel Online (C-516/17): manuscript published by the newspaper with the source. -/
def spiegel : Quotation :=
  { lawfullyMadeAvailable := true, sourceIndicatedOrImpossible := true, fairPractice := true,
    withinPurposeExtent := true, dialogue := true }
#guard spiegel.conditions
-- Pelham (C-476/17): an unrecognisable sample does not enter into dialogue.
#guard !({ spiegel with dialogue := false } : Quotation).conditions

/-- Deckmyn (C-201/13): a political cartoon, humorous but discriminatory: no fair balance. -/
def deckmyn : Parody :=
  { evokesExistingWork := true, noticeablyDifferent := true, humourOrMockery := true,
    recognisableAsPastiche := false, fairBalance := false }
#guard !deckmyn.conditions
#guard ({ deckmyn with fairBalance := true } : Parody).conditions

/-- Pelham II (C-590/23): a sample recognisable as pastiche, no humour needed. -/
def samplePastiche : Parody :=
  { evokesExistingWork := true, noticeablyDifferent := true, humourOrMockery := false,
    recognisableAsPastiche := true, fairBalance := true }
#guard samplePastiche.conditions
#guard !({ samplePastiche with concealedImitation := true } : Parody).conditions

/-! ## Technological measures -/

def consoleTpm : Measure := { restrictsUnauthorisedActs := true, achievesObjective := true }
/-- Nintendo (C-355/12): mod chips mainly used to run pirated games. -/
def modChip : Device :=
  { promotedForCircumvention := false, onlyLimitedOtherPurpose := true,
    primarilyDesignedForCircumvention := true, commercialDealing := true }
#guard modChip.prohibited consoleTpm
#guard !modChip.prohibited { consoleTpm with proportionate := false }
#guard circumventionLiable consoleTpm true
#guard !circumventionLiable consoleTpm false

/-- A teacher with a lawfully bought DVD, no voluntary measure: the State must act. -/
def teacher : BeneficiaryClaim :=
  { exception := .teachingResearch, legalAccess := true, voluntaryMeasures := false,
    onDemandContractual := false }
#guard teacher.stateMustEnsure frLaw
-- The same work on a streaming service on contractual terms.
#guard !({ teacher with onDemandContractual := true } : BeneficiaryClaim).stateMustEnsure frLaw
-- Quotation is not privileged.
#guard !({ teacher with exception := .quotation } : BeneficiaryClaim).stateMustEnsure frLaw
-- Private copying: optional, exercised in `frLaw`.
#guard ({ teacher with exception := .privateCopying } : BeneficiaryClaim).stateMustEnsure frLaw
#guard !({ teacher with exception := .privateCopying } : BeneficiaryClaim).stateMustEnsure
  { frLaw with tpmPrivateCopying := false }

def stripMetadata : RMIAct :=
  { removalOrDealing := true, knowingly := true, withoutAuthority := true,
        knowsInfringementLink := true }
#guard stripMetadata.prohibited
#guard !({ stripMetadata with knowsInfringementLink := false } : RMIAct).prohibited

#guard injunctionAvailable true
#guard !actAffected ⟨2002, 12, 21⟩
#guard actAffected ⟨2002, 12, 22⟩

/-! ## Satellite: country of origin -/

/-- A French broadcaster uplinking in Paris to a pan-European satellite. -/
def parisUplink : SatelliteTransmission := { introductionState := "FR" }
#guard parisUplink.origin = some ("FR", .broadcaster)

/-- Premier League: encrypted Greek satellite broadcast, decoder cards supplied by the
    broadcaster: the act occurs in Greece only. -/
def greekPayTv : SatelliteTransmission :=
  { introductionState := "GR", encrypted := true, decryptionProvided := true }
#guard greekPayTv.origin = some ("GR", .broadcaster)

-- Encrypted feed with no consented decoders: no communication by satellite.
#guard ({ greekPayTv with decryptionProvided := false } : SatelliteTransmission).origin = none

/-- Art. 1(2)(d)(i): introduced from an unprotective third State but uplinked from Malta. -/
def thirdStateUplink : SatelliteTransmission :=
  { introductionState := "XX", uplinkState := some "MT" }
#guard thirdStateUplink.origin = some ("MT", .uplinkOperator)

/-- Art. 1(2)(d)(ii): no Union uplink, commissioned by a broadcaster seated in Luxembourg. -/
def commissioned : SatelliteTransmission :=
  { introductionState := "XX", commissioningBroadcasterSeat := some "LU" }
#guard commissioned.origin = some ("LU", .broadcaster)

-- A third State offering Chapter II protection: no Union law fiction.
#guard ({ commissioned with thirdStateAdequate := true } : SatelliteTransmission).origin = none

/-! ## Satellite acquisition -/

def radioSimulcast : Extension :=
  { memberStateProvides := true, simulcastSameBroadcaster := true, optOutAvailable := true,
        cinematographic := false }
#guard radioSimulcast.valid
#guard !({ radioSimulcast with cinematographic := true } : Extension).valid
#guard !({ radioSimulcast with simulcastSameBroadcaster := false } : Extension).valid

-- Art. 7(2): a 1990 licence expiring in 2005 is subject to country of origin from 2000.
#guard !agreementSubject ⟨1990, 6, 1⟩ ⟨2005, 1, 1⟩ ⟨1999, 12, 31⟩
#guard agreementSubject ⟨1990, 6, 1⟩ ⟨2005, 1, 1⟩ ⟨2000, 1, 1⟩
-- One expiring in 1998 never is.
#guard !agreementSubject ⟨1990, 6, 1⟩ ⟨1998, 12, 31⟩ ⟨1998, 6, 1⟩
#guard agreementSubject ⟨1996, 1, 1⟩ ⟨1998, 1, 1⟩ ⟨1996, 6, 1⟩

#guard coproductionConsentNeeded true true true true
#guard isAuthorOfFilm true false

/-! ## Cable retransmission -/

/-- Belgian cable operator retransmitting a Dutch channel. -/
def belgianCable : Retransmission :=
  { simultaneous := true, unalteredUnabridged := true, byCableOrMicrowave := true,
    forPublic := true, initialFromOtherMemberState := true }
#guard belgianCable.isCableRetransmission
-- Delayed or edited retransmissions are outside.
#guard !({ belgianCable with simultaneous := false } : Retransmission).isCableRetransmission
-- Retransmission of a domestic channel is outside the Directive (national law).
#guard !({ belgianCable with initialFromOtherMemberState := false } : Retransmission).isCableRetransmission

def outsider : CableRightholder := { broadcasterOwnTransmission := false, memberOf := none }
#guard mandatedSociety outsider ["SABAM"] = some "SABAM"
#guard mandatedSociety { outsider with choice := some "AGICOA" } ["SABAM", "AGICOA"] = some "AGICOA"
#guard mandatedSociety { outsider with memberOf := some "SACD" } ["SABAM"] = some "SACD"
#guard !mayExerciseIndividually outsider
def vrt : CableRightholder := { broadcasterOwnTransmission := true, memberOf := none }
#guard mayExerciseIndividually vrt
#guard mandatedSociety vrt ["SABAM"] = none

#guard claimPeriodValid 36
#guard !claimPeriodValid 24
#guard claimDeadline ⟨2026, 3, 15⟩ 36 = ⟨2029, 3, 15⟩

#guard statutoryLicenceLawful true ⟨1997, 12, 31⟩
#guard !statutoryLicenceLawful true ⟨1998, 1, 1⟩
#guard !statutoryLicenceLawful false ⟨1995, 1, 1⟩

-- Mediator proposal served 10 January 2026; deadline 10 April 2026.
#guard proposalAccepted ⟨2026, 1, 10⟩ [] ⟨2026, 4, 11⟩
#guard !proposalAccepted ⟨2026, 1, 10⟩ [] ⟨2026, 4, 10⟩
#guard !proposalAccepted ⟨2026, 1, 10⟩ [⟨2026, 4, 10⟩] ⟨2026, 5, 1⟩
-- A late opposition does not prevent deemed acceptance.
#guard proposalAccepted ⟨2026, 1, 10⟩ [⟨2026, 4, 11⟩] ⟨2026, 5, 1⟩

#guard bodyRetained true ⟨2002, 12, 31⟩
#guard !bodyRetained true ⟨2003, 1, 1⟩

end EuLaw.Copyright.InfoSocTests
