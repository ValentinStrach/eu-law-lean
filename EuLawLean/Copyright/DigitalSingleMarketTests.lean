import EuLawLean.Copyright.DigitalSingleMarket

/-!
# Directive (EU) 2019/790 (DSM Directive): tests

Realistic scenarios run through `EuLaw.Copyright.DigitalSingleMarket`: a university and a
commercial developer mining web content, a remote course, an out-of-commerce book collection, a
news aggregator, start-up and established content-sharing platforms, a musician's contract.
Names of entities are illustrations; the facts are assumptions of the tests.
-/

namespace EuLaw.Copyright.DigitalSingleMarketTests

open EuLaw.Time EuLaw.Copyright.DigitalSingleMarket

/-! ## Dates -/

#guard inForce = ⟨2019, 6, 6⟩
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce
#guard actUnaffected ⟨2021, 6, 6⟩
#guard !actUnaffected ⟨2021, 6, 7⟩
#guard negotiationNotifiedInTime ⟨2021, 6, 7⟩
#guard !negotiationNotifiedInTime ⟨2021, 6, 8⟩

/-! ## Definitions (Art. 2) -/

def university : ResearchEntity := ⟨true, true, false, false⟩
def corporateLab : ResearchEntity := ⟨true, true, false, true⟩
#guard university.isResearchOrganisation
#guard !corporateLab.isResearchOrganisation

def privateLibrary : Institution := { kind := .library, publiclyAccessible := false, establishedIn := "DE" }
def nationalLibrary : Institution := { kind := .library, establishedIn := "FR" }
#guard nationalLibrary.isCulturalHeritage
#guard !privateLibrary.isCulturalHeritage

def newspaper : Publication := ⟨true, true, true, true, false⟩
def journal : Publication := ⟨true, true, true, true, true⟩
#guard newspaper.isPress
#guard !journal.isPress

def videoPlatform : Service := ⟨true, true, true, none⟩
def encyclopedia : Service := ⟨true, true, true, some .notForProfitEncyclopedia⟩
#guard videoPlatform.isOCSSP
#guard !encyclopedia.isOCSSP
#guard !hostingSafeHarbour videoPlatform true
#guard hostingSafeHarbour encyclopedia true

/-! ## Text and data mining (Arts. 3, 4, 7) -/

-- A university mines news sites that opted out by robots.txt: Art. 3 still applies.
def uniMining : TdmUse :=
  { miner := .researchOrganisation, lawfulAccess := true, scientificResearch := true,
    publiclyOnline := true, reservation := .machineReadable, contractExcludes := true }
#guard uniMining.art3
#guard !uniMining.art4
#guard uniMining.permitted

-- A commercial developer mining the same sites: reserved, not permitted.
def devMining : TdmUse := { uniMining with miner := .other, scientificResearch := false, contractExcludes := false }
#guard !devMining.permitted

-- Without reservation the developer may mine.
def devOpen : TdmUse := { devMining with reservation := .none }
#guard devOpen.permitted

-- A reservation only in a press release is not appropriate for online content (recital 18).
def devPressRelease : TdmUse := { devMining with reservation := .otherMeans }
#guard devPressRelease.permitted
-- Offline content: a unilateral declaration suffices.
def devOffline : TdmUse := { devPressRelease with publiclyOnline := false }
#guard !devOffline.permitted

-- The `contractExcludes` flag alone does not defeat Art. 4: a contract term is entered as
-- `Reservation.otherMeans` (see `devPressRelease` and `devOffline`).
def devContractOnline : TdmUse := { devOpen with contractExcludes := true }
#guard devContractOnline.permitted

-- Without lawful access neither exception applies.
def paywallBreach : TdmUse := { uniMining with lawfulAccess := false }
#guard !paywallBreach.permitted

#guard mayRetain true true true false
#guard !mayRetain true false true true
#guard !mayRetain false true true false
#guard contractTermEnforceable .tdmGeneral
#guard !contractTermEnforceable .tdmResearch
#guard !contractTermEnforceable .teaching
#guard Exception.tdmGeneral.rights.contains .sw4b
#guard !Exception.preservation.rights.contains .infoSoc3

/-! ## Teaching and preservation (Arts. 5, 6) -/

def onlineCourse : TeachingUse :=
  { illustrationForTeaching := true, nonCommercial := true,
    underEstablishmentResponsibility := true, venue := .secureEnvironment,
    sourceIndicated := true, establishmentIn := "IT" }
#guard onlineCourse.permitted
#guard onlineCourse.deemedLocation = some "IT"
def youtubeLecture : TeachingUse := { onlineCourse with venue := .openInternet }
#guard !youtubeLecture.permitted
def sheetMusic : TeachingUse := { onlineCourse with licenceCarveOut := true }
#guard !sheetMusic.permitted

#guard preservationPermitted nationalLibrary true true true
#guard !preservationPermitted nationalLibrary false true true
#guard !preservationPermitted privateLibrary true true true

/-! ## Out-of-commerce works (Arts. 8 to 10) -/

-- Portal notice on 1 March 2025; first making available on 1 September 2025.
def oocBooks : OutOfCommerce :=
  { institution := nationalLibrary, representativeCMO := true, equalTreatment := true,
    nonCommercial := true, permanentlyInCollection := true, outOfCommerce := true,
    portalNotice := some ⟨2025, 3, 1⟩, firstUse := ⟨2025, 9, 1⟩ }
#guard oocBooks.licenceRoute
#guard !oocBooks.exceptionRoute
-- One day too early.
def oocEarly : OutOfCommerce := { oocBooks with firstUse := ⟨2025, 8, 31⟩ }
#guard !oocEarly.licenceRoute
-- No representative CMO (for example for photographs): the exception route.
def oocPhotos : OutOfCommerce := { oocBooks with representativeCMO := false }
#guard oocPhotos.exceptionRoute
#guard oocPhotos.deemedLocation = some "FR"
-- Opt-out by the rightholder.
def oocOptOut : OutOfCommerce := { oocBooks with optedOut := true }
#guard !oocOptOut.licenceRoute
-- Predominantly third-country set, CMO not representative of those rightholders.
def oocForeign : OutOfCommerce := { oocBooks with predominantlyThirdCountry := true }
#guard !oocForeign.licenceRoute
def oocForeignRep : OutOfCommerce := { oocForeign with cmoRepresentsThirdCountry := true }
#guard oocForeignRep.licenceRoute
#guard !specificRequirementsValid false true

/-! ## Extended collective licensing and Art. 14 -/

def nordicEcl : ExtendedLicence := ⟨true, true, true, true, true, true, true, false⟩
#guard nordicEcl.valid
def mandatoryCable : ExtendedLicence := { nordicEcl with mandatoryManagement := true }
#guard !mandatoryCable.valid

-- A photograph of a painting by an artist who died in 1900: no new right in the photo.
#guard art14Bars (.endsIn 1970) ⟨2026, 12, 11⟩ false
#guard !art14Bars (.endsIn 1970) ⟨2026, 12, 11⟩ true
#guard !art14Bars (.endsIn 2050) ⟨2026, 12, 11⟩ false

/-! ## Press publishers (Art. 15) -/

-- Article published 15 March 2024: protected until 31 December 2026.
#guard (pressTerm ⟨2024, 3, 15⟩).lastDay = some ⟨2026, 12, 31⟩
#guard (pressTerm ⟨2024, 3, 15⟩).protectedOn ⟨2026, 12, 31⟩
#guard !(pressTerm ⟨2024, 3, 15⟩).protectedOn ⟨2027, 1, 1⟩
-- 31 December and 1 January publications differ by a whole year of protection.
#guard (pressTerm ⟨2020, 12, 31⟩).lastDay = some ⟨2022, 12, 31⟩
#guard (pressTerm ⟨2021, 1, 1⟩).lastDay = some ⟨2023, 12, 31⟩

def aggregator : PressUse :=
  { publication := newspaper, publisherIn := "FR", firstPublished := ⟨2024, 3, 15⟩,
    useDate := ⟨2025, 1, 10⟩, issProvider := true, extent := .substantial }
#guard aggregator.infringes
#guard !aggregator.infringes (authorised := true)
def snippet : PressUse := { aggregator with extent := .veryShortExtract }
#guard !snippet.infringes
def link : PressUse := { aggregator with hyperlink := true }
#guard !link.infringes
def oldArticle : PressUse := { aggregator with firstPublished := ⟨2019, 6, 5⟩ }
#guard !oldArticle.infringes
def cutOffDay : PressUse := { aggregator with firstPublished := ⟨2019, 6, 6⟩, useDate := ⟨2020, 1, 1⟩ }
#guard cutOffDay.infringes
def lateUse : PressUse := { aggregator with useDate := ⟨2027, 1, 1⟩ }
#guard !lateUse.infringes
def swissPublisher : PressUse := { aggregator with publisherIn := "CH" }
#guard !swissPublisher.infringes
def blogger : PressUse := { aggregator with privateIndividual := true }
#guard !blogger.infringes
def journalUse : PressUse := { aggregator with publication := journal }
#guard !journalUse.infringes
#guard invocableAgainst .serviceProvider
#guard !invocableAgainst .incorporatedRightholder
-- EUR 1 000 000 revenue, national share of 25 %.
#guard authorsShare 100000000 2500 = 25000000
#guard publisherCompensationShare true true

/-! ## Online content-sharing service providers (Art. 17) -/

-- A platform launched in the Union on 1 March 2025, EUR 2 million turnover.
def startup : Provider :=
  { service := videoPlatform, firstAvailable := ⟨2025, 3, 1⟩, turnoverCents := 200000000,
    monthlyVisitors := 1200000 }
#guard startup.tier ⟨2026, 12, 11⟩ = .newSmall
#guard startup.tier ⟨2028, 2, 29⟩ = .newSmall
#guard startup.tier ⟨2028, 3, 1⟩ = .full
def viralStartup : Provider := { startup with monthlyVisitors := 7000000 }
#guard viralStartup.tier ⟨2026, 12, 11⟩ = .newLarge
def richStartup : Provider := { startup with turnoverCents := 1000000000 }
#guard richStartup.tier ⟨2026, 12, 11⟩ = .full
def rebrand : Provider := { startup with successor := true }
#guard rebrand.tier ⟨2026, 12, 11⟩ = .full

def lightConduct : Conduct := ⟨false, true, false, true, false⟩
def diligent : Conduct := ⟨false, true, true, true, true⟩
def licensed : Conduct := ⟨true, false, false, false, false⟩
#guard !liable .newSmall lightConduct
#guard liable .newLarge lightConduct
#guard liable .full lightConduct
#guard !liable .full diligent
#guard !liable .full licensed

#guard authorisationCoversUser true false false
#guard authorisationCoversUser true true false
#guard !authorisationCoversUser true true true

#guard blockingRequired ⟨true, false, false⟩
#guard !blockingRequired ⟨true, true, false⟩
#guard !blockingRequired ⟨true, false, true⟩
#guard !blockingRequired ⟨false, false, false⟩

def goodSafeguards : Safeguards := ⟨true, true, true, true, true, true⟩
def botOnly : Safeguards := { goodSafeguards with humanReview := false }
#guard goodSafeguards.compliant
#guard !botOnly.compliant

/-! ## Authors and performers (Arts. 18 to 23, 27) -/

def recordDeal : Contract := { creator := .performer, concluded := ⟨2018, 5, 1⟩, exclusive := true }
def softwareDeal : Contract := { recordDeal with creator := .softwareAuthor }
def cmoDeal : Contract := { recordDeal with collectiveManagementEntity := true }
def sessionMusician : Contract := { recordDeal with insignificantContribution := true }

#guard remunerationPrincipleApplies recordDeal
#guard !remunerationPrincipleApplies softwareDeal
#guard transparencyApplies recordDeal ⟨2022, 6, 7⟩
#guard !transparencyApplies recordDeal ⟨2022, 6, 6⟩
#guard !transparencyApplies cmoDeal ⟨2023, 1, 1⟩
#guard !transparencyApplies sessionMusician ⟨2023, 1, 1⟩
#guard transparencyApplies sessionMusician ⟨2023, 1, 1⟩ (needsForAdjustment := true)

-- Statements on 1 June 2023 and 30 May 2024, checked on 1 March 2025.
#guard nextStatementDue ⟨2022, 6, 7⟩ = ⟨2023, 6, 7⟩
#guard statementsOnTime transparencyFrom [⟨2023, 6, 1⟩, ⟨2024, 5, 30⟩] ⟨2025, 3, 1⟩
#guard !statementsOnTime transparencyFrom [⟨2023, 6, 1⟩] ⟨2024, 6, 2⟩
#guard !statementsOnTime transparencyFrom [⟨2023, 7, 1⟩] ⟨2023, 8, 1⟩

#guard adjustmentClaim recordDeal true
#guard !adjustmentClaim cmoDeal true
#guard !adjustmentClaim recordDeal false
#guard adrAvailable 19 && adrAvailable 20 && !adrAvailable 22

def shelved : Revocation := ⟨true, true, some ⟨2025, 6, 30⟩, false⟩
#guard canRevoke recordDeal shelved ⟨2025, 7, 1⟩
#guard !canRevoke recordDeal shelved ⟨2025, 6, 30⟩
def shelvedOwnFault : Revocation := { shelved with remediableByCreator := true }
#guard !canRevoke recordDeal shelvedOwnFault ⟨2025, 7, 1⟩
def nonExclusive : Contract := { recordDeal with exclusive := false }
#guard !canRevoke nonExclusive shelved ⟨2025, 7, 1⟩
#guard !revocationDerogationEnforceable true false
#guard revocationDerogationEnforceable true true
#guard revocationDerogationEnforceable false false
#guard clauseUnenforceable 21 && !clauseUnenforceable 22

end EuLaw.Copyright.DigitalSingleMarketTests
