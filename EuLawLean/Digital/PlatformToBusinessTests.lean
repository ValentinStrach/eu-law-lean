import EuLawLean.Digital.PlatformToBusiness

/-!
# Tests for Regulation (EU) 2019/1150 (platform-to-business)

Dates of the Regulation are checked against the Official Journal. Providers, users and amounts
are illustrative. Holiday lists are empty (weekends only) unless stated. 2 March 2026 is a
Monday, 6 March 2026 a Friday.
-/

namespace EuLaw.Digital.PlatformToBusinessTests

open EuLaw.Time EuLaw.Digital.PlatformToBusiness

/-! ## Timeline (Arts. 18, 19) -/

#guard entryIntoForce = ⟨2019, 7, 31⟩
#guard !applies ⟨2020, 7, 11⟩
#guard applies ⟨2020, 7, 12⟩
#guard evaluationDeadline 0 = ⟨2022, 1, 13⟩
#guard evaluationDeadline 1 = ⟨2025, 1, 13⟩
#guard evaluationDeadline 2 = ⟨2028, 1, 13⟩

/-! ## Scope (Arts. 1, 2) -/

-- An online marketplace run from outside the Union, used by a seller established in the Union.
def marketplace : Service :=
  { infoSocietyService := true, facilitatesDirectTransactions := true,
    contractWithBusinessUsers := true }

def euSeller : Situation :=
  { service := marketplace, userInUnion := true, offersToUnionConsumers := true,
    providerInUnion := false, thirdCountryLaw := true }

#guard marketplace.isIntermediation
#guard euSeller.inScope .intermediation
-- The same seller established in a third country is outside the scope.
def thirdCountrySeller : Situation := { euSeller with userInUnion := false }
#guard !thirdCountrySeller.inScope .intermediation
-- A seller who only targets consumers outside the Union.
def exportOnly : Situation := { euSeller with offersToUnionConsumers := false }
#guard !exportOnly.inScope .intermediation

-- An online advertising exchange with no direct transactions and no consumer contract.
def adExchange : Service :=
  { infoSocietyService := true, facilitatesDirectTransactions := false,
    contractWithBusinessUsers := true, advertising := true }
#guard adExchange.excluded
#guard !adExchange.isIntermediation
-- An advertising tool that does facilitate direct transactions is not excluded.
#guard !({ adExchange with facilitatesDirectTransactions := true } : Service).excluded
-- An online payment service is excluded as such.
#guard ({ marketplace with onlinePayment := true } : Service).excluded

-- A general search engine used by a corporate website user in the Union.
def searchEngine : Service :=
  { infoSocietyService := true, facilitatesDirectTransactions := false,
    contractWithBusinessUsers := false, searchesAllWebsites := true }
def website : Situation :=
  { service := searchEngine, userInUnion := true, offersToUnionConsumers := true }
#guard website.inScope .searchEngine
#guard !website.inScope .intermediation

-- DMA core platform service categories.
#guard ServiceKind.intermediation.dmaCategory = .onlineIntermediation
#guard ServiceKind.searchEngine.dmaCategory = .searchEngine

/-! ## Small enterprises (Arts. 11(5), 12(7)) -/

-- 45 persons, turnover EUR 12 million, balance sheet EUR 8 million: small (balance sheet test).
def startup : Figures := { staff := 45, turnover := eur 12000000, balanceSheet := eur 8000000 }
#guard startup.sizeClass = .small
#guard startup.smallCeilings
-- 5 persons and EUR 1 million: micro, hence within the exemption.
def micro : Figures := { staff := 5, turnover := eur 1000000, balanceSheet := eur 500000 }
#guard micro.sizeClass = .micro
#guard micro.sizeClass.microOrSmall
-- 60 persons: medium, not exempt.
def medium : Figures := { staff := 60, turnover := eur 9000000, balanceSheet := eur 5000000 }
#guard medium.sizeClass = .medium
#guard !medium.smallCeilings
-- 300 persons: large.
#guard ({ staff := 300, turnover := eur 900000000, balanceSheet := eur 500000000 } : Figures).sizeClass = .large
-- Boundary: exactly EUR 10 million turnover and 49 persons is still small.
#guard ({ staff := 49, turnover := eur 10000000, balanceSheet := eur 20000000 } : Figures).smallCeilings
#guard !({ staff := 49, turnover := eur 10000001, balanceSheet := eur 10000001 } : Figures).smallCeilings
-- Annex Art. 4(2): one year above the ceilings does not end the small status; two years do.
#guard smallStatus true true false
#guard !smallStatus true false false

/-! ## Changes of terms and conditions (Art. 3) -/

-- Notified on Monday 2 March 2026 with the minimum 15 days: the period ends Tuesday 17 March.
def change1 : Change := { notified := ⟨2026, 3, 2⟩, implemented := ⟨2026, 3, 18⟩ }
#guard change1.noticeDays = 15
#guard Date.ofDays (change1.noticeEnd []) = ⟨2026, 3, 17⟩
#guard change1.lawful []
-- Implemented on the last day of the period: null and void (Art. 3(3)).
def change1early : Change := { change1 with implemented := ⟨2026, 3, 17⟩ }
#guard change1early.void []

-- Notified on Friday 6 March 2026: day 15 is Saturday 21 March, extended to Monday 23 March.
def change2 : Change := { notified := ⟨2026, 3, 6⟩, implemented := ⟨2026, 3, 23⟩ }
#guard Date.ofDays (change2.noticeEnd []) = ⟨2026, 3, 23⟩
#guard !change2.lawful []
#guard ({ change2 with implemented := ⟨2026, 3, 24⟩ } : Change).lawful []

-- A 30-day period because of significant technical adjustments: uploading new products on day 3
-- is not a waiver, and implementation on day 10 is void.
def change3 : Change :=
  { notified := ⟨2026, 3, 2⟩, neededDays := 30, significantTechnicalAdjustments := true,
    newGoodsSubmitted := some ⟨2026, 3, 5⟩, implemented := ⟨2026, 3, 12⟩ }
#guard !change3.submissionWaives
#guard change3.void []
-- A minor change: the same upload waives the notice period.
def change4 : Change :=
  { notified := ⟨2026, 3, 2⟩, newGoodsSubmitted := some ⟨2026, 3, 5⟩,
    implemented := ⟨2026, 3, 12⟩ }
#guard change4.submissionWaives
#guard change4.lawful []
-- An express waiver works even where significant adjustments are needed.
#guard ({ change3 with explicitWaiver := some ⟨2026, 3, 4⟩ } : Change).lawful []
-- A waiver given after implementation does not save it.
#guard !({ change3 with explicitWaiver := some ⟨2026, 3, 20⟩ } : Change).lawful []

-- Art. 3(4)(b): an urgent anti-fraud change may be implemented at once, but must be notified on
-- a durable medium.
def fraudFix : Change :=
  { notified := ⟨2026, 3, 2⟩, exception := some .securityDanger, implemented := ⟨2026, 3, 2⟩ }
#guard fraudFix.lawful []
#guard !({ fraudFix with durableMedium := false } : Change).lawful []

-- Art. 3(2) third subparagraph: a business user with a 7-day contractual notice leaves by
-- Monday 9 March; otherwise within 15 days (Tuesday 17 March).
#guard Date.ofDays (change1.userTerminationLatest [] 7) = ⟨2026, 3, 9⟩
#guard Date.ofDays (change1.userTerminationLatest [] 90) = ⟨2026, 3, 17⟩

-- Art. 8(a).
#guard retroactiveChangeAllowed false true
#guard !retroactiveChangeAllowed false false

/-! ## Restriction, suspension and termination (Art. 4) -/

-- Termination notified on 1 June 2026 with effect on 1 July 2026: exactly 30 days, lawful.
def termination : Decision :=
  { measure := .termination, effective := ⟨2026, 7, 1⟩, informed := some ⟨2026, 6, 1⟩ }
#guard termination.lawful
-- Effect on 30 June 2026: 29 days, unlawful without exception.
#guard !({ termination with effective := ⟨2026, 6, 30⟩ } : Decision).lawful
-- No statement at all.
#guard !({ termination with informed := none } : Decision).lawful
-- Inadequate statement (no facts, no ground of Art. 3(1)(c)).
#guard !({ termination with statementAdequate := false } : Decision).lawful
-- Art. 4(4)(c) with Art. 4(5): repeated infringements, immediate termination without statement.
def repeatOffender : Decision :=
  { measure := .termination, effective := ⟨2026, 6, 1⟩, informed := none,
    exception := some .repeatedInfringement }
#guard repeatOffender.lawful
-- Art. 4(4)(a): legal obligation, immediate, but the statement is still due without undue delay.
def sanctioned : Decision :=
  { measure := .termination, effective := ⟨2026, 6, 1⟩, informed := some ⟨2026, 6, 1⟩,
    exception := some .legalObligation }
#guard sanctioned.lawful
#guard !({ sanctioned with informed := none } : Decision).lawful
#guard !({ sanctioned with withoutUndueDelay := false } : Decision).lawful
-- Art. 4(4)(b): imperative reason under national law.
#guard ({ sanctioned with exception := some .imperativeReason } : Decision).lawful

-- Art. 4(1): delisting of one product, notified the same day: lawful; notified a day late: not.
def delisting : Decision :=
  { measure := .restriction, effective := ⟨2026, 6, 1⟩, informed := some ⟨2026, 6, 1⟩ }
#guard delisting.lawful
#guard !({ delisting with informed := some ⟨2026, 6, 2⟩ } : Decision).lawful
-- Art. 4(5) second subparagraph: legal bar on reasons, the decision must still be notified.
#guard ({ delisting with statementAdequate := false, legalBar := true } : Decision).lawful

/-! ## Ranking and differentiated treatment (Arts. 5, 7) -/

def ranking : Ranking := { mainParameters := true, relativeImportance := true }
#guard ranking.compliant .intermediation
-- A search engine must also publish the description.
#guard !ranking.compliant .searchEngine
#guard ({ ranking with publicDescription := true } : Ranking).compliant .searchEngine
-- Paid placement must be described.
#guard !({ ranking with paidInfluence := true } : Ranking).compliant .intermediation
#guard ({ ranking with paidInfluence := true, paidInfluenceDescribed := true } : Ranking).compliant .intermediation

#guard ({ gives := false } : Differentiation).compliant .intermediation
#guard !({ gives := true, described := true } : Differentiation).compliant .intermediation

/-! ## Content of the terms (Arts. 3(1), 5 to 12) -/

def bigPlatform : Profile := { small := false, ancillaryOffered := true, differentiates := true }
def smallPlatform : Profile := { small := true }
#guard (requiredItems bigPlatform).length = 11
#guard (requiredItems smallPlatform).length = 7
#guard Item.mediators ∈ requiredItems bigPlatform
#guard Item.mediators ∉ requiredItems smallPlatform
def presentItems : List Item :=
  [.restrictionGrounds, .distributionChannels, .ipEffects, .rankingParameters,
    .terminationConditions, .postContractAccess]
#guard missingItems smallPlatform presentItems = [.dataAccess]

/-! ## Complaints (Art. 11) -/

def complaints : List Complaint :=
  [{ matter := .measures, lodged := ⟨2026, 1, 5⟩, closed := some ⟨2026, 1, 15⟩, upheld := true },
   { matter := .measures, lodged := ⟨2026, 2, 1⟩, closed := some ⟨2026, 2, 21⟩ },
   { matter := .technological, lodged := ⟨2026, 3, 1⟩ }]
def expectedInfo : PublicInfo :=
  { total := 3, nonCompliance := 0, technological := 1, measures := 2, averageDays := 15,
    upheld := 1 }
#guard publicInfo complaints = expectedInfo
#guard averageDays [] = 0
#guard nextVerification ⟨2026, 2, 28⟩ = ⟨2027, 2, 28⟩

def system : ComplaintSystem :=
  { accessible := true, freeOfCharge := false, timely := true, transparentAndEqual := true,
    dulyConsidered := true, individualisedOutcome := true }
-- A paying complaint system breaches Art. 11(1) unless the provider is small.
#guard !system.compliant false
#guard system.compliant true

/-! ## Mediation (Art. 12) -/

def goodMediator : Mediator :=
  { impartialIndependent := true, affordable := true, languageOfTerms := true,
    accessible := true, withoutUndueDelay := true, b2bUnderstanding := true }
def offshore : Mediator := { goodMediator with outsideUnion := true }
#guard mediationCompliant false [goodMediator, goodMediator]
#guard !mediationCompliant false [goodMediator]
-- A mediator outside the Union counts only if business users keep their safeguards.
#guard !mediationCompliant false [goodMediator, offshore]
#guard mediationCompliant false [goodMediator, { offshore with safeguardsKept := true }]
-- Art. 12(7): a small provider need not name any mediator.
#guard mediationCompliant true []

/-! ## Representative actions and enforcement (Arts. 14, 15) -/

def association : Association :=
  { properlyEstablished := true, collectiveInterest := true, nonProfit := true,
    independentFinancing := true, disclosure := true }
#guard association.hasStanding
#guard !({ association with nonProfit := false } : Association).hasStanding
#guard nextListUpdate ⟨2026, 1, 31⟩ = ⟨2026, 7, 31⟩
-- C-663/22.
#guard justifiedByRegulation .periodicEconomicReport = some false
-- C-662/22: registration duty precluded for a provider established in another Member State.
#guard precludedByECommerce .registration true = some true

end EuLaw.Digital.PlatformToBusinessTests
