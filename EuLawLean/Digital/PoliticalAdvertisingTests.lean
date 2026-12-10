import EuLawLean.Digital.PoliticalAdvertising

/-!
# Tests for Regulation (EU) 2024/900 (political advertising)

Dates of the Regulation and of its implementing acts are checked against the Official Journal
and CELLAR. The Swedish general election of 13 September 2026 (second Sunday of September,
Swedish Elections Act) is used as a real election; companies and amounts marked "illustrative"
are invented round figures. Holiday lists are empty unless stated (weekends only).
-/

namespace EuLaw.Digital.PoliticalAdvertisingTests

open EuLaw.Time EuLaw.Digital.PoliticalAdvertising

/-! ## Timeline (Art. 30, 28, implementing acts) -/

#guard entryIntoForce = ⟨2024, 4, 9⟩
#guard appliesFrom 3 0 = ⟨2024, 4, 9⟩
#guard appliesFrom 5 1 = ⟨2024, 4, 9⟩
#guard appliesFrom 5 2 = ⟨2025, 10, 10⟩
#guard appliesFrom 18 1 = ⟨2025, 10, 10⟩
-- The definitions already applied during the June 2024 European elections, Art. 18 did not.
#guard applies 3 0 ⟨2024, 6, 9⟩
#guard !applies 18 1 ⟨2024, 6, 9⟩
-- The day before and the day of application.
#guard !applies 11 1 ⟨2025, 10, 9⟩
#guard applies 11 1 ⟨2025, 10, 10⟩
-- Implementing acts adopted on time (2025/1410 and 2026/818).
#guard decide (labelsActAdopted ≤ labelsActDeadline)
#guard decide (repositoryActAdopted ≤ repositoryActDeadline)
-- Sanction rules had to be notified three months after the date of application.
#guard decide (applicationDate < sanctionsNotificationDeadline)
-- Delegation of power: 9 April 2028, report by 9 July 2027, opposition by 9 January 2028.
#guard delegationEnd = ⟨2028, 4, 9⟩
#guard delegationReportDeadline = ⟨2027, 7, 9⟩
#guard delegationOppositionDeadline = ⟨2028, 1, 9⟩
-- A delegated act notified on 15 March 2027 with extended scrutiny: 15 July 2027.
#guard Date.ofDays (scrutinyEnd [] ⟨2027, 3, 15⟩ true) = ⟨2027, 7, 15⟩
#guard Date.ofDays (scrutinyEnd [] ⟨2027, 3, 15⟩ false) = ⟨2027, 5, 17⟩

/-! ## Political actors and the definition (Arts. 1, 3) -/

#guard Actor.politicalParty.isPoliticalActor
#guard (Actor.institutionMember .commission).isPoliticalActor
#guard !(Actor.institutionMember .courtOfJustice).isPoliticalActor
#guard !(Actor.institutionMember .courtOfAuditors).isPoliticalActor
#guard (Actor.campaignOrganisation true).isPoliticalActor
#guard !(Actor.campaignOrganisation false).isPoliticalActor
-- A PR agency running a candidate's account and promoting the candidate.
#guard (Actor.representative .candidateOrOfficeHolder true).isPoliticalActor
-- The same agency acting for the candidate's private bakery business is not promoting
-- political objectives.
#guard !(Actor.representative .candidateOrOfficeHolder false).isPoliticalActor
#guard !Actor.other.isPoliticalActor
#guard identificationFactors.length = 7

/-- A message with every flag off. -/
def blank : Message :=
  { remunerated := false, inHouse := false, partOfCampaign := false, byPoliticalActor := false,
    purelyPrivateOrCommercial := false, liableAndDesigned := false,
    officialElectoralInformation := false, publicAuthorityCommunication := false,
    statutoryFreeCandidatePresentation := false, editorial := false,
    specificThirdPartyPayment := false, personalCapacity := false }

/-- A party's paid social media ad. -/
def partyAd : Message := { blank with remunerated := true, byPoliticalActor := true }
#guard partyAd.isPoliticalAdvertising

/-- A party's own organic post (no remuneration, not in-house production, no campaign). -/
def partyOrganicPost : Message := { blank with byPoliticalActor := true }
#guard !partyOrganicPost.isPoliticalAdvertising

/-- An MEP advertising the restaurant she owns: purely commercial, not designed to influence. -/
def mepRestaurant : Message :=
  { blank with remunerated := true, byPoliticalActor := true, purelyPrivateOrCommercial := true }
#guard !mepRestaurant.isPoliticalAdvertising

/-- An NGO's paid campaign on a pending climate law (issue ad, limb (b)). -/
def ngoIssueAd : Message := { blank with remunerated := true, liableAndDesigned := true }
#guard ngoIssueAd.isPoliticalAdvertising

/-- A ministry's paid vaccination campaign (official information, exclusion (ii)). -/
def vaccinationCampaign : Message :=
  { blank with remunerated := true, publicAuthorityCommunication := true }
#guard !vaccinationCampaign.isPoliticalAdvertising

/-- A government's paid campaign for a "yes" vote in a referendum: exclusion (ii) is lost. -/
def governmentYesCampaign : Message :=
  { vaccinationCampaign with byPoliticalActor := true, liableAndDesigned := true }
#guard governmentYesCampaign.isPoliticalAdvertising

/-- An electoral commission's paid ad on how to vote by post (exclusion (i)). -/
def howToVote : Message := { blank with remunerated := true, officialElectoralInformation := true }
#guard !howToVote.isPoliticalAdvertising

/-- Statutory free broadcasting time for candidates (exclusion (iii)). -/
def freeAirtime : Message :=
  { partyAd with statutoryFreeCandidatePresentation := true }
#guard !freeAirtime.isPoliticalAdvertising

/-- A newspaper editorial endorsing a candidate (Art. 1(2)). -/
def editorialEndorsement : Message :=
  { blank with inHouse := true, liableAndDesigned := true, editorial := true }
#guard !editorialEndorsement.isPoliticalAdvertising

/-- The same piece paid for by the candidate's campaign ("sponsored content"). -/
def paidEndorsement : Message := { editorialEndorsement with specificThirdPartyPayment := true }
#guard paidEndorsement.isPoliticalAdvertising

/-- An influencer paid by a party to praise its programme. -/
def influencerPost : Message := { blank with remunerated := true, byPoliticalActor := true }
#guard influencerPost.isPoliticalAdvertising

/-- A citizen's unpaid post in a personal capacity, even if designed to influence the vote. -/
def citizenPost : Message := { blank with liableAndDesigned := true, personalCapacity := true }
#guard !citizenPost.isPoliticalAdvertising

/-! ## Art. 5: platforms' withdrawal, non-discrimination, sponsors before elections -/

#guard !Restriction.blanketRefusal.infringesArt5_1
#guard Restriction.solelyResidenceOrEstablishment.infringesArt5_1
#guard Restriction.europeanPartyEstablishment.infringesArt5_1
#guard declarationRequired true false

/-- Swedish general election, 13 September 2026. -/
def sweden2026 : Date := ⟨2026, 9, 13⟩

#guard monthsBefore sweden2026 3 = ⟨2026, 6, 13⟩
#guard !inLastThreeMonths sweden2026 ⟨2026, 6, 12⟩
#guard inLastThreeMonths sweden2026 ⟨2026, 6, 13⟩
#guard inLastThreeMonths sweden2026 ⟨2026, 9, 12⟩
#guard !inLastThreeMonths sweden2026 sweden2026
#guard inLastMonth sweden2026 ⟨2026, 8, 13⟩
#guard !inLastMonth sweden2026 ⟨2026, 8, 12⟩
-- An end-of-month polling day: 31 May 2027 gives a window from 28 February 2027.
#guard monthsBefore ⟨2027, 5, 31⟩ 3 = ⟨2027, 2, 28⟩

-- A Swedish company owned by a US group (illustrative) on 1 July 2026.
#guard !mayProvide sweden2026 ⟨2026, 7, 1⟩ true (.unionLegalPerson .thirdCountryLegalPerson) false
-- The same company on 12 June 2026, one day before the window.
#guard mayProvide sweden2026 ⟨2026, 6, 12⟩ true (.unionLegalPerson .thirdCountryLegalPerson) false
-- During the window, an ad about a German Land election is not affected by the Swedish window.
#guard mayProvide sweden2026 ⟨2026, 7, 1⟩ false .thirdCountryLegalPerson false
-- A Norwegian permanently resident in Sweden for over three years votes in Swedish municipal
-- and regional elections (held the same day): eligible.
#guard mayProvide sweden2026 ⟨2026, 8, 1⟩ true (.thirdCountryNational true true) false
#guard !mayProvide sweden2026 ⟨2026, 8, 1⟩ true (.thirdCountryNational true false) false
#guard mayProvide sweden2026 ⟨2026, 8, 1⟩ true (.unionLegalPerson .residentVoter) false
#guard mayProvide sweden2026 ⟨2026, 8, 1⟩ true .unionCitizen false
#guard !mayProvide sweden2026 ⟨2026, 8, 1⟩ true .unionCitizen true

/-! ## Undertaking size (Directive 2013/34/EU, Art. 3) -/

/-- A local radio station (illustrative): 8 employees, EUR 700 000 turnover. -/
def localRadio : Figures := ⟨300000, 700000, 8⟩
#guard localRadio.size = .micro
-- Turnover and staff above the micro limits but balance sheet below: two limits exceeded.
#guard (⟨400000, 1000000, 12⟩ : Figures).size = .small
-- Exactly at the micro limits: not exceeded.
#guard (⟨450000, 900000, 10⟩ : Figures).size = .micro
/-- A regional newspaper group (illustrative). -/
def regionalPress : Figures := ⟨20000000, 40000000, 200⟩
#guard regionalPress.size = .medium
#guard (⟨30000000, 60000000, 260⟩ : Figures).size = .large
#guard (⟨30000000, 40000000, 240⟩ : Figures).size = .medium
#guard (⟨30000000, 40000000, 260⟩ : Figures).size = .large

/-! ## Record keeping, labels, notices, repository -/

-- Seven years from the last dissemination on 13 September 2026: 13 September 2033 (a Tuesday).
#guard Date.ofDays (retentionEnd [] sweden2026) = ⟨2033, 9, 13⟩
#guard !retentionDuty .micro true
#guard retentionDuty .micro false
#guard retentionDuty .medium true
#guard (requiredRecords true).length = 6
#guard (requiredRecords false).length = 5

/-- A targeted online ad linked to the Swedish election. -/
def swedishTargetedAd : AdFacts :=
  { linkedProcess := true, linkedElection := true, targeted := true, payerDiffers := false,
    online := true, previouslySuspended := false, reachMeasurable := true }

#guard requiredLabel swedishTargetedAd =
  [.politicalStatement, .sponsorIdentity, .linkedProcess, .targetingStatement, .noticeOrLink]
#guard requiredNotice swedishTargetedAd = [.a, .c, .d, .e, .f, .g, .h, .i, .j, .l, .m]
-- A full label and notice: may be published.
#guard mayMakeAvailable swedishTargetedAd (requiredLabel swedishTargetedAd)
  (requiredNotice swedishTargetedAd)
-- Notice without the targeting statement (point (l)): must not be published.
#guard !mayMakeAvailable swedishTargetedAd (requiredLabel swedishTargetedAd)
  [.a, .c, .d, .e, .f, .g, .h, .i, .j, .m]

/-- A print issue ad paid by a third party for the sponsor, not targeted. -/
def printAd : AdFacts :=
  { linkedProcess := true, linkedElection := false, targeted := false, payerDiffers := true,
    online := false, previouslySuspended := false, reachMeasurable := false }
#guard requiredNotice printAd = [.a, .b, .c, .d, .e, .f, .g, .j]
#guard repositoryDeadline .offline true 0 = none

-- An online ad first published on 1 October 2026 at 10:30.
#guard repositoryDeadline .otherOnline true (EuLaw.GDPR.Breach.minuteOf ⟨2026, 10, 1⟩ 10 30)
  = some (EuLaw.GDPR.Breach.minuteOf ⟨2026, 10, 4⟩ 11 0)
#guard repositoryDeadline .vlopOrVlose true 100 = some 100
-- Before the official deployment of the repository (pilot from 12 October 2026).
#guard repositoryDeadline .otherOnline false 100 = none

/-! ## Arts. 14 to 17 -/

#guard annualReportDuty .large
#guard !annualReportDuty .medium
#guard handling .vlopOrVlose .large true true = .within48Hours
#guard handling .otherOnline .small true true = .bestEfforts
#guard handling .vlopOrVlose .large false true = .withoutUndueDelay
#guard handling .otherOnline .large false true = .bestEfforts
-- Notification needing further investigation in the last month: general rule.
#guard handling .vlopOrVlose .large true false = .withoutUndueDelay

#guard answerLimit .large false = .workingDays 8
#guard answerLimit .medium false = .reasonableEffortsWorkingDays 12
#guard answerLimit .large true = .hours48
#guard answerLimit .small true = .beforeVoteIfPossible
-- Request received on Friday 4 December 2026: acknowledgement by Tuesday 8 December, answer
-- by Wednesday 16 December.
#guard Date.ofDays (acknowledgementDue [] ⟨2026, 12, 4⟩) = ⟨2026, 12, 8⟩
#guard Date.ofDays (answerDue [] ⟨2026, 12, 4⟩) = ⟨2026, 12, 16⟩

#guard entitled .journalist true
#guard !entitled .journalist false
#guard !entitled .other true
-- Request of 31 January 2026: 28 February is a Saturday, so Monday 2 March.
#guard Date.ofDays (interestedEntityDue [] ⟨2026, 1, 31⟩) = ⟨2026, 3, 2⟩
#guard feeLawful 0 0 false
#guard !feeLawful 50 100 false
#guard feeLawful 50 100 true
#guard !feeLawful 150 100 true

/-! ## Targeting (Art. 18) -/

/-- Lawful consent-based online targeting of an adult. -/
def lawful : Targeting :=
  { online := true, personalData := true, collectedFromSubject := true,
    explicitSeparateConsent := true, specialCategoryProfiling := false,
    knownAgeMonths := some (30 * 12), votingAge := 18, membersException := false }
#guard lawful.permitted
-- Inferred data bought from a data broker (not collected from the data subject).
#guard !{ lawful with collectedFromSubject := false }.permitted
-- Consent given to the platform's general terms only, not separately.
#guard !{ lawful with explicitSeparateConsent := false }.permitted
-- Lookalike audience built on inferred religious views.
#guard !{ lawful with specialCategoryProfiling := true }.permitted
-- A 17-year-old where the voting age is 18 is exactly one year under: prohibited.
#guard !{ lawful with knownAgeMonths := some (17 * 12) }.permitted
-- 17 and a half: less than one year under, Art. 18(2) does not apply.
#guard { lawful with knownAgeMonths := some (17 * 12 + 6) }.permitted
-- Austria (voting age 16): a 15-year-old is protected, a 15-and-a-half-year-old is not.
#guard !{ lawful with knownAgeMonths := some (15 * 12), votingAge := 16 }.permitted
#guard { lawful with knownAgeMonths := some (15 * 12 + 6), votingAge := 16 }.permitted
-- Unknown age: no duty to process more data.
#guard { lawful with knownAgeMonths := none }.permitted
-- A party newsletter to its members based solely on subscription data.
#guard { lawful with explicitSeparateConsent := false, membersException := true }.permitted
-- Offline (postal) targeting with personal data: Art. 18(1) does not apply, Art. 18(2) does.
#guard { lawful with online := false, explicitSeparateConsent := false }.permitted
#guard !{ lawful with online := false, knownAgeMonths := some (16 * 12) }.permitted
#guard !mayRequestConsent true false
#guard mayRequestConsent true true

/-! ## Representative, cooperation, sanctions (Arts. 21, 23, 25) -/

#guard needsRepresentative true false
#guard !needsRepresentative true true
-- Request of 2 November 2026: information by 16 November, assistance by 2 December.
#guard Date.ofDays (informationDue [] ⟨2026, 11, 2⟩ false) = ⟨2026, 11, 16⟩
#guard Date.ofDays (assistanceDue [] ⟨2026, 11, 2⟩) = ⟨2026, 12, 2⟩
-- Additional information received 20 November: assessment by Monday 21 December.
#guard Date.ofDays (assessmentDue [] ⟨2026, 11, 2⟩ (some ⟨2026, 11, 20⟩)) = ⟨2026, 12, 21⟩

#guard regime 5 = some .national
#guard regime 17 = some .national
#guard regime 18 = some .dataProtection
#guard regime 19 = some .dataProtection
#guard regime 20 = some .national
#guard regime 22 = none
-- A party (illustrative): annual income EUR 10 million, budget EUR 12 million.
#guard nationalMax (.incomeOrBudget 10000000 12000000) = 720000
-- A large platform (illustrative): EUR 150 billion worldwide turnover.
#guard nationalMax (.turnover 150000000000) = 9000000000
#guard dataProtectionMax (.undertaking 150000000000) = 6000000000
-- An unlabelled ad on 1 September 2026 aimed at Swedish voters: particularly serious.
#guard particularlySerious 11 sweden2026 ⟨2026, 9, 1⟩ true
#guard !particularlySerious 11 sweden2026 ⟨2026, 7, 1⟩ true
#guard !particularlySerious 9 sweden2026 ⟨2026, 9, 1⟩ true

end EuLaw.Digital.PoliticalAdvertisingTests
