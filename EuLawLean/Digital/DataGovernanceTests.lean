import EuLawLean.Digital.DataGovernance

/-!
# Tests for Regulation (EU) 2022/868 (Data Governance Act)

Dates of the Regulation are checked against the Official Journal (OJ L 152, 3.6.2022).
Weekdays: 1 January 2026 is a Thursday; Whit Monday 2026 is 25 May. Providers, entities,
requests and amounts are illustrative. Holiday lists are empty unless stated (weekends only).
-/

namespace EuLaw.Digital.DataGovernanceTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Digital.DataGovernance

/-! ## Timeline (Arts. 4(6), 35, 37, 38) -/

#guard entryIntoForce = ⟨2022, 6, 23⟩
#guard applicationDate = ⟨2023, 9, 24⟩
#guard decide (memberStateNotificationDeadline = applicationDate)
#guard decide (evaluationDeadline = legacyIntermediationDeadline)
-- Art. 37: a marketplace active on 23 June 2022 had until 24 September 2025.
#guard !chapterIIIBinds true ⟨2025, 9, 23⟩
#guard chapterIIIBinds true ⟨2025, 9, 24⟩
-- A provider that started in 2023 is bound from the application date.
#guard !chapterIIIBinds false ⟨2023, 9, 23⟩
#guard chapterIIIBinds false ⟨2023, 9, 24⟩
-- Art. 11(4): a new provider needs a prior notification from 24 September 2023.
#guard !mayOperate none false ⟨2024, 3, 1⟩
#guard mayOperate (some ⟨2024, 2, 1⟩) false ⟨2024, 3, 1⟩
#guard !mayOperate (some ⟨2024, 3, 2⟩) false ⟨2024, 3, 1⟩
-- A legacy provider could operate without notification until 23 September 2025.
#guard mayOperate none true ⟨2025, 9, 23⟩
#guard !mayOperate none true ⟨2025, 9, 24⟩

/-! ## Definitions (Art. 2) -/

-- A neutral data marketplace between many data holders and data users.
def marketplace : ServiceFacts := ⟨true, true, false, false, false, false⟩
#guard isIntermediationService marketplace
-- Art. 2(11)(a): a data broker enriching and licensing data without a holder-user relationship.
#guard !isIntermediationService { marketplace with valueAddingLicensing := true }
-- Art. 2(11)(b): a collecting-society style licensing platform for copyright content.
#guard !isIntermediationService { marketplace with copyrightContent := true }
-- Art. 2(11)(c): a car maker's closed supplier network for connected-vehicle data.
#guard !isIntermediationService { marketplace with singleHolderOrClosedGroup := true }
-- Art. 2(11)(d): a municipal open-data portal with no commercial aim.
#guard !isIntermediationService { marketplace with publicSectorBody := true, aimsCommercialRelationships := false }
-- A bilateral exchange between known parties: no undetermined number.
#guard !isIntermediationService { marketplace with undeterminedNumber := false }
-- Art. 15: a not-for-profit health data collector without commercial aim is outside Chapter III.
#guard !chapterIIIApplies { marketplace with aimsCommercialRelationships := false } true
#guard chapterIIIApplies marketplace true
-- Art. 2(19): a water company owned 60 % by a region and 0 % by others.
#guard isPublicUndertaking ⟨none, [6000], [6000], false, false⟩
-- Exactly half is not a majority.
#guard !isPublicUndertaking ⟨none, [5000], [5000], false, false⟩
-- Art. 2(18): a statistics institute with legal personality, publicly financed.
#guard isBodyGovernedByPublicLaw ⟨true, true, true, false, false⟩

/-! ## Chapter II scope (Art. 3) -/

-- Microdata of a ministry protected by statistical confidentiality.
def ministryMicrodata : DataHolding := { holder := .publicSectorBody, grounds := [.statisticalConfidentiality] }
#guard chapterIIApplies ministryMicrodata
#guard !chapterIIApplies { ministryMicrodata with holder := .publicServiceBroadcaster }
#guard !chapterIIApplies { ministryMicrodata with holder := .culturalEstablishment }
#guard !chapterIIApplies { ministryMicrodata with securityProtected := true }
#guard !chapterIIApplies { ministryMicrodata with outsidePublicTask := true }
-- Art. 3(1)(d): personal data already covered by Directive 2019/1024 are not in Chapter II.
#guard !chapterIIApplies { holder := .publicSectorBody, grounds := [.personalData], outsideOpenDataScope := false }
#guard chapterIIApplies { holder := .publicSectorBody, grounds := [.personalData] }

/-! ## Exclusive arrangements (Art. 4) -/

-- A 12-month exclusive right for a public-interest service, granted after application.
def exclusive2024 : ExclusiveArrangement :=
  { start := ⟨2024, 1, 1⟩, lastDay := ⟨2024, 12, 31⟩, concluded := ⟨2023, 12, 1⟩,
    necessaryForGeneralInterest := true, grantedTransparently := true }
#guard exclusiveLawfulOn exclusive2024 ⟨2024, 6, 15⟩
#guard !exclusiveLawfulOn exclusive2024 ⟨2025, 1, 1⟩
-- One day too long: 12 months exceeded.
#guard !durationOk { exclusive2024 with lastDay := ⟨2025, 1, 1⟩ }
#guard !exclusiveLawfulOn { exclusive2024 with lastDay := ⟨2025, 1, 1⟩ } ⟨2024, 6, 15⟩
-- Not published online (Art. 4(5)).
#guard !exclusiveLawfulOn { exclusive2024 with published := false } ⟨2024, 6, 15⟩
-- A plain exclusive licence concluded in 2020 for ten years: lawful until 24 December 2024.
def legacy2020 : ExclusiveArrangement :=
  { start := ⟨2020, 1, 1⟩, lastDay := ⟨2029, 12, 31⟩, concluded := ⟨2020, 1, 1⟩,
    necessaryForGeneralInterest := false, grantedTransparently := true }
#guard exclusiveLawfulOn legacy2020 ⟨2024, 12, 24⟩
#guard !exclusiveLawfulOn legacy2020 ⟨2024, 12, 25⟩
-- The same licence concluded in January 2023: unlawful from 24 September 2023.
#guard exclusiveLawfulOn { legacy2020 with concluded := ⟨2023, 1, 10⟩ } ⟨2023, 9, 23⟩
#guard !exclusiveLawfulOn { legacy2020 with concluded := ⟨2023, 1, 10⟩ } ⟨2023, 9, 24⟩

/-! ## Conditions, transfers and fees (Arts. 5 and 6) -/

def anonymisedRequest : ReuseRequest :=
  { personalData := true, commerciallyConfidential := false, anonymised := true, modality := .prepared }
#guard reuseAllowable anonymisedRequest
#guard !reuseAllowable { anonymisedRequest with anonymised := false }
#guard reuseAllowable { anonymisedRequest with anonymised := false, modality := .remoteSecureEnvironment }
#guard !reuseAllowable { anonymisedRequest with modality := .onPremises }
#guard reuseAllowable { anonymisedRequest with modality := .onPremises, remotePossible := false }
#guard !reuseAllowable { anonymisedRequest with confidentialityUndertaking := false }
#guard reuseAllowable { anonymisedRequest with confidentialityUndertaking := false, nationalSafeguards := true }
-- Art. 5(6): no GDPR basis for transmission (tax office relying on legitimate interests).
#guard assistanceDue { anonymisedRequest with anonymised := false } EuLaw.GDPR.LawfulBasis.taxOffice true
#guard !assistanceDue { anonymisedRequest with anonymised := false } { EuLaw.GDPR.LawfulBasis.taxOffice with grounds := [.e_publicTask] } true
#guard !assistanceDue { anonymisedRequest with anonymised := false } EuLaw.GDPR.LawfulBasis.taxOffice false
-- Art. 5(10): transfer of trade-secret data to a non-designated country.
def transferUS : ThirdCountryTransfer := { informedAtRequest := true }
#guard !transferAllowed transferUS
#guard transferAllowed { transferUS with committedToCompliance := true, acceptsJurisdiction := true }
#guard transferAllowed { transferUS with designatedCountry := true }
#guard !transferAllowed { transferUS with designatedCountry := true, highlySensitive := true }
#guard !transferAllowed { transferUS with designatedCountry := true, viaPermissionRoute := true }
-- Art. 6(5): EUR 120 reproduction, EUR 500 anonymisation, EUR 300 return on investment.
def costs : List Cost := [⟨.reproduction, 12000⟩, ⟨.anonymisation, 50000⟩, ⟨.other, 30000⟩]
#guard feeCap costs = 62000
#guard feeLawful costs 62000
#guard !feeLawful costs 62001
#guard feeLawful costs 0

/-! ## Decision deadline (Art. 9) -/

-- Received Friday 2 January 2026: two months end Monday 2 March 2026.
def req : RequestHandling := { received := ⟨2026, 1, 2⟩ }
#guard Date.ofDays (decisionDeadline [] req) = ⟨2026, 3, 2⟩
-- Exceptionally extensive and complex, notified, 30 days: Wednesday 1 April 2026.
#guard Date.ofDays (decisionDeadline [] { req with exceptional := true, extensionNotified := true, extensionDays := 30 }) = ⟨2026, 4, 1⟩
-- A 45-day extension is capped at 30 days.
#guard Date.ofDays (decisionDeadline [] { req with exceptional := true, extensionNotified := true, extensionDays := 45 }) = ⟨2026, 4, 1⟩
-- Without notice to the applicant the extension is not available.
#guard Date.ofDays (decisionDeadline [] { req with exceptional := true, extensionDays := 30 }) = ⟨2026, 3, 2⟩
-- A national limit of 20 days prevails: Thursday 22 January 2026.
#guard Date.ofDays (decisionDeadline [] { req with nationalDays := some 20 }) = ⟨2026, 1, 22⟩
-- A national limit longer than two months does not lengthen the Union limit.
#guard Date.ofDays (decisionDeadline [] { req with nationalDays := some 90 }) = ⟨2026, 3, 2⟩
-- Received Tuesday 30 June 2026: 30 August is a Sunday, the period ends Monday 31 August.
#guard Date.ofDays (decisionDeadline [] { received := ⟨2026, 6, 30⟩ }) = ⟨2026, 8, 31⟩
-- Received Saturday 25 October 2025: 25 and 26 December are holidays, then a weekend.
#guard Date.ofDays (decisionDeadline christmas2025 { received := ⟨2025, 10, 25⟩ }) = ⟨2025, 12, 29⟩

/-! ## Data intermediation services (Arts. 11, 12, 14) -/

-- Art. 11(2), (3): jurisdiction.
#guard jurisdiction ⟨some .DE, some .FR⟩ = some .DE
#guard jurisdiction ⟨none, some .IE⟩ = some .IE
#guard jurisdiction ⟨none, none⟩ = none
#guard suspendableForNoRepresentative ⟨none, none⟩
#guard !suspendableForNoRepresentative ⟨none, some .IE⟩
-- Art. 11(6): a notification announcing a later start must give the date.
#guard !Notification.complete { startsLater := true }
#guard Notification.complete { startsLater := true, startDate := some ⟨2026, 3, 1⟩ }
#guard !Notification.complete { description := [] }
-- Art. 11(8): complete notification and request on Monday 5 January 2026: Monday 12 January.
#guard Date.ofDays (declarationDeadline [] ⟨2026, 1, 5⟩ ⟨2026, 1, 5⟩) = ⟨2026, 1, 12⟩
-- Request made on Friday 9 January: Friday 16 January.
#guard Date.ofDays (declarationDeadline [] ⟨2026, 1, 5⟩ ⟨2026, 1, 9⟩) = ⟨2026, 1, 16⟩
-- Art. 11(12): change on Saturday 1 August 2026; 15 August is a Saturday: Monday 17 August.
#guard Date.ofDays (changeNoticeDeadline [] ⟨2026, 8, 1⟩) = ⟨2026, 8, 17⟩
-- Art. 11(13): cessation on Tuesday 30 June 2026: Wednesday 15 July.
#guard Date.ofDays (cessationNoticeDeadline [] ⟨2026, 6, 30⟩) = ⟨2026, 7, 15⟩
-- Art. 12: a compliant provider; tied pricing; legal separation missing.
#guard conditionsMet {}
#guard !conditionsMet { pricingTiedToOtherServices := true }
#guard !conditionsMet { separateLegalPerson := false }
#guard !conditionsMet { conversions := [.other], optOutOffered := true }
#guard conditionsMet { conversions := [.standards], optOutOffered := true }
#guard !conditionsMet { servesDataSubjects := true, bestInterest := false }
#guard !conditionsMet { consentTools := true, consentToolsCompliant := false }
-- Art. 11(9): label.
def provider : Provider := ⟨⟨some .NL, none⟩, some {}, {}⟩
#guard declarationDue provider
#guard mayUseLabel provider
#guard !mayUseLabel { provider with notification := none }
#guard declarationDue { provider with conditions := { logRecord := false } }
#guard !mayUseLabel { provider with conditions := { logRecord := false } }
-- Art. 14(3): findings received Monday 2 March 2026: views by Wednesday 1 April.
#guard Date.ofDays (viewsDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 4, 1⟩
#guard compliancePeriodValid 30
#guard !compliancePeriodValid 31
-- Art. 14(4)(c): cessation for repeated infringements left unremedied.
#guard measureAvailable ⟨false, true, true⟩ .cessation
#guard !measureAvailable ⟨true, false, false⟩ .cessation
#guard measureAvailable ⟨false, false, false⟩ .suspension
#guard removalRequested .cessation && !removalRequested .penalties

/-! ## Data altruism (Arts. 17 to 25) -/

#guard eligible rulebookInForce {} ⟨2026, 12, 11⟩
#guard !eligible rulebookInForce { notForProfit := false } ⟨2026, 12, 11⟩
#guard !eligible rulebookInForce { functionallySeparate := false } ⟨2026, 12, 11⟩
-- Hypothetical rulebook in force on 1 January 2027: compliance due from 1 July 2028.
#guard eligible (some ⟨2027, 1, 1⟩) {} ⟨2028, 6, 30⟩
#guard !eligible (some ⟨2027, 1, 1⟩) {} ⟨2028, 7, 1⟩
#guard eligible (some ⟨2027, 1, 1⟩) { compliesWithRulebook := true } ⟨2028, 7, 1⟩
-- Art. 19(3): a US research foundation with a legal representative in Austria applies there.
#guard jurisdiction ⟨none, some .AT⟩ = some .AT
-- Art. 19(4): statutes only where appropriate.
#guard Application.complete {}
#guard Application.complete { itemsProvided := [1, 2, 4, 5, 6, 7, 8, 9, 10], statutesAppropriate := false }
#guard !Application.complete { itemsProvided := [1, 2, 4, 5, 6, 7, 8, 9, 10] }
-- Art. 19(5): received Monday 2 March 2026: 12 weeks end Monday 25 May (Whit Monday).
#guard Date.ofDays (registrationDeadline [] ⟨2026, 3, 2⟩) = ⟨2026, 5, 25⟩
#guard Date.ofDays (registrationDeadline [⟨2026, 5, 25⟩] ⟨2026, 3, 2⟩) = ⟨2026, 5, 26⟩
-- Registered on the last day (25 May) is in time; not registered on 26 May is late.
#guard !registrationDue [] rulebookInForce {} {} ⟨2026, 3, 2⟩ ⟨2026, 5, 25⟩
#guard registrationDue [] rulebookInForce {} {} ⟨2026, 3, 2⟩ ⟨2026, 5, 26⟩
-- Arts. 17(2), 24(5): label.
#guard altruismLabel ⟨true, false, false⟩
#guard altruismLabel ⟨true, true, false⟩
#guard !altruismLabel ⟨true, true, true⟩
#guard removed ⟨true, true, true⟩
#guard !altruismLabel ⟨false, false, false⟩
-- Arts. 20, 21.
#guard AltruismDuties.met {}
#guard !AltruismDuties.met { annualReport := false }
-- Art. 25: consent form; no implementing act yet.
#guard consentFormAdopted.isNone
#guard ConsentForm.compliant ⟨true, true, true, true⟩ true
#guard !ConsentForm.compliant ⟨true, false, true, true⟩ true
#guard ConsentForm.compliant ⟨true, false, true, true⟩ false
#guard !ConsentForm.compliant ⟨true, true, true, false⟩ false
-- Consent given at time 10, withdrawn at time 20.
#guard altruisticProcessingCovered { givenAt := 10, withdrawnAt := some 20 } 15
#guard !altruisticProcessingCovered { givenAt := 10, withdrawnAt := some 20 } 20
#guard !altruisticProcessingCovered { givenAt := 10 } 5

/-! ## International access (Art. 31) -/

-- A third-country production order under a mutual legal assistance treaty.
#guard mayComply { internationalAgreement := true, conflictRisk := true }
-- No treaty, conflict with Union law, no judicial review of the objection.
#guard !mayComply { internationalAgreement := false, conflictRisk := true, reasonedAndSpecific := true, interestsWeighed := true }
#guard mayComply { internationalAgreement := false, conflictRisk := true, reasonedAndSpecific := true, objectionReviewable := true, interestsWeighed := true }
#guard mayComply { internationalAgreement := false, conflictRisk := false }
#guard mustInformHolderFirst { internationalAgreement := false, conflictRisk := false, administrative := true }
#guard !mustInformHolderFirst { internationalAgreement := false, conflictRisk := false, administrative := true, lawEnforcementSecrecy := true }
#guard responseProportionate 100 100
#guard !responseProportionate 101 100

end EuLaw.Digital.DataGovernanceTests
