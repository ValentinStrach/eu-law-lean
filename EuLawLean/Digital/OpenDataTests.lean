import EuLawLean.Digital.OpenData

/-!
# Tests for Directive (EU) 2019/1024 (open data)

Dates of the Directive are checked against the Official Journal (OJ L 172, 26.6.2019). Bodies,
amounts and the ECB rate are illustrative round figures. Holiday lists are empty unless stated
(weekends only); a Member State's own public holidays apply under Art. 4.
-/

namespace EuLaw.Digital.OpenDataTests

open EuLaw.Time EuLaw.Digital.OpenData

/-! ## Timeline (Arts. 15, 17, 18, 19, 20) -/

#guard entryIntoForce = ⟨2019, 7, 16⟩
#guard decide (entryIntoForce < transpositionDeadline)
#guard transpositionDeadline = repealOfDirective2003_98
-- Art. 15(2): first period ended on 16 July 2024, tacitly extended to 16 July 2029.
#guard delegationPeriodEnd 1 = ⟨2024, 7, 16⟩
#guard delegationPeriodEnd 2 = ⟨2029, 7, 16⟩
-- Art. 18(1): evaluation not before 17 July 2025.
#guard !evaluationAllowed ⟨2025, 7, 16⟩
#guard evaluationAllowed ⟨2025, 7, 17⟩
-- Art. 15(6): three months from notification, six if extended.
#guard objectionPeriodLastDay ⟨2025, 1, 10⟩ false = (Date.mk 2025 4 10).toDays
#guard objectionPeriodLastDay ⟨2025, 1, 10⟩ true = (Date.mk 2025 7 10).toDays

/-! ## Art. 2: bodies governed by public law and public undertakings -/

-- A statistics agency: general interest, legal personality, publicly financed.
#guard PublicLawBodyTest.qualifies ⟨true, true, true, false, false⟩
-- A commercial undertaking fails point (a).
#guard !PublicLawBodyTest.qualifies ⟨false, true, true, true, true⟩
-- C-575/24: three municipalities with 20 % each of a bus operator.
def busOperator : UndertakingFacts := ⟨some .publicTransportPSO, [2000, 2000, 2000], [], false, false⟩
#guard isPublicUndertaking busOperator
-- The same holdings in an undertaking outside the four sectors of Art. 1(1)(b).
#guard !isPublicUndertaking { busOperator with sector := none }
-- Exactly half is not a majority; a board-appointment right is enough.
#guard !presumedDominantInfluence ⟨some .utilities, [5000], [5000], false, false⟩
#guard presumedDominantInfluence ⟨some .utilities, [], [], true, false⟩
#guard presumedDominantInfluence ⟨some .airPSO, [4000], [5001], false, false⟩

/-! ## Art. 1: scope -/

-- A ministry's land register extract.
def ministryDoc : Document := { holder := .publicSectorBody }
#guard inScope ministryDoc
#guard reuseMandatory ministryDoc
-- C-336/23: an access request is outside the Directive.
#guard !governedByDirective .access
#guard governedByDirective .reuse
-- Art. 1(2)(a): supply outside the public task.
#guard exclusions { ministryDoc with outsideTask := true } = [.outsidePublicTask]
-- Art. 1(2)(c): third-party copyright.
#guard !inScope { ministryDoc with thirdPartyIP := true }
-- Art. 1(2)(d): statistical confidentiality; (e): critical infrastructure; (f): particular
-- interest; (h): personal data.
#guard exclusions { ministryDoc with access := .excluded .statisticalConfidentiality } = [.accessExcluded]
#guard exclusions { ministryDoc with access := .restricted .criticalInfrastructure } = [.criticalInfrastructure]
#guard exclusions { ministryDoc with access := .restricted .particularInterest } = [.accessRestricted]
#guard exclusions { ministryDoc with access := .excluded .personalData } = [.personalData]
#guard exclusions { ministryDoc with personalDataReuseIncompatible := true } = [.personalData]
-- Art. 1(2)(g): the coat of arms of a region.
#guard exclusions { ministryDoc with logoCrestInsignia := true } = [.logo]
-- Several exclusions are reported together (Art. 4(3)).
#guard exclusions { ministryDoc with thirdPartyIP := true, logoCrestInsignia := true } = [.thirdPartyIP, .logo]
-- Art. 1(2)(i), (j): a public broadcaster's archive and a state theatre are excluded.
#guard exclusions { holder := .publicServiceBroadcaster } = [.broadcaster]
#guard exclusions { holder := .otherCulturalEstablishment } = [.otherCultural]
-- A museum's catalogue is in scope; with the museum's own copyright re-use is optional (Art. 3(2)).
def museumDoc : Document := { holder := .libraryMuseumArchive }
#guard inScope museumDoc && reuseMandatory museumDoc
#guard inScope { museumDoc with holderOwnsIP := true }
#guard !reuseMandatory { museumDoc with holderOwnsIP := true }
-- A water utility's network data are in scope but re-use is optional (Art. 3(2)).
def utilityDoc : Document := { holder := .publicUndertaking .utilities }
#guard inScope utilityDoc && !reuseMandatory utilityDoc
-- Art. 1(2)(b)(ii): activity directly exposed to competition.
#guard exclusions { utilityDoc with exposedToCompetition := true } = [.exposedToCompetition]
#guard exclusions { utilityDoc with outsideTask := true } = [.outsideGeneralInterest]
-- Research data of a university: in scope only if publicly funded and in a repository.
def uniData : Document := { holder := .otherEducational, researchData := true, publiclyFunded := true, inRepository := true }
#guard inScope uniData && reuseMandatory uniData
#guard exclusions { uniData with inRepository := false } = [.education]
#guard exclusions { uniData with holder := .researchOrganisation, publiclyFunded := false } = [.researchOrganisation]
-- A university's course timetable is excluded by point (k).
#guard !inScope { holder := .otherEducational }
-- A secondary school's research data: excluded (point (k), first limb).
#guard !inScope { uniData with holder := .schoolSecondaryOrBelow }
-- A private laboratory's publicly funded data set in a repository (Art. 1(1)(c)).
#guard inScope { uniData with holder := .privateEntity }
-- Not an existing document (Art. 1(1), 5(3)).
#guard !inScope { ministryDoc with existing := false }

/-! ## Art. 4: requests -/

-- Request received on Monday 2 February 2026; no holidays.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 2, 2⟩ none false) = ⟨2026, 3, 2⟩
#guard Date.ofDays (decisionDeadline [] ⟨2026, 2, 2⟩ none true) = ⟨2026, 3, 30⟩
#guard Date.ofDays (extensionNoticeDeadline [] ⟨2026, 2, 2⟩) = ⟨2026, 2, 23⟩
-- Request received on Tuesday 1 December 2026; 25 December is a public holiday.
def xmas : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]
#guard Date.ofDays (decisionDeadline [] ⟨2026, 12, 1⟩ none false) = ⟨2026, 12, 29⟩
#guard Date.ofDays (decisionDeadline xmas ⟨2026, 12, 1⟩ none false) = ⟨2026, 12, 30⟩
#guard Date.ofDays (extensionNoticeDeadline xmas ⟨2026, 12, 1⟩) = ⟨2026, 12, 22⟩
-- A national limit of 15 working days replaces the default (Art. 4(1)).
#guard Date.ofDays (decisionDeadline [] ⟨2026, 2, 2⟩ (some 15) false) = ⟨2026, 2, 23⟩
-- Extension notified on 20 February, decision on 25 March: timely.
def complexRequest : Handling := ⟨⟨2026, 2, 2⟩, true, some ⟨2026, 2, 20⟩, ⟨2026, 3, 25⟩⟩
#guard extensionValid [] complexRequest
#guard timely [] none complexRequest
-- Notice sent on 24 February, after three weeks: no valid extension, so late.
#guard !timely [] none { complexRequest with extensionNotified := some ⟨2026, 2, 24⟩ }
-- A simple request cannot be extended.
#guard !timely [] none { complexRequest with extensiveOrComplex := false }
#guard timely [] none { complexRequest with extensiveOrComplex := false, decided := ⟨2026, 3, 2⟩ }
-- Art. 4(6): exempt holders.
#guard !art4Applies (.publicUndertaking .utilities)
#guard !art4Applies .otherEducational
#guard art4Applies .libraryMuseumArchive
-- Art. 4(3): a ministry refusing on third-party IP must name the rightsholder; a library need not.
#guard !decisionCompliant .publicSectorBody ⟨some .thirdPartyIP, true, false, true⟩
#guard decisionCompliant .publicSectorBody ⟨some .thirdPartyIP, true, true, true⟩
#guard decisionCompliant .libraryMuseumArchive ⟨some .thirdPartyIP, true, false, true⟩
-- Art. 4(4): no reference to redress.
#guard !decisionCompliant .publicSectorBody ⟨none, false, false, false⟩

/-! ## Art. 5: dynamic data and high-value datasets -/

-- Real-time traffic sensor data via API, immediately.
#guard dynamicCompliant ⟨true, false, false, 0, false, false⟩
-- A 15-minute delay for a small municipality lacking capacity, not unduly impairing.
#guard dynamicCompliant ⟨true, false, false, 15, true, false⟩
-- The same delay without disproportionate effort.
#guard !dynamicCompliant ⟨true, false, false, 15, false, false⟩
#guard hvdFormatCompliant true true false false
#guard !hvdFormatCompliant true false true true

/-! ## Art. 6: charging -/

-- Eligible costs of EUR 10 000 (Art. 6(4)), plus EUR 1 500 preservation and rights clearance.
def costs : Costs := ⟨50000, 400000, 200000, 100000, 100000, 150000, 30000, 20000, 100000, 50000⟩
#guard costs.base = 1000000
#guard costs.culturalBase = 1150000
-- Illustrative ECB fixed rate of 2.15 %: return cap 7.15 %.
#guard roiCapBp 215 = 715
#guard maxIncome .costRecovery costs 215 = 1077005
#guard maxIncome .costRecoveryCultural costs 215 = 1238556
#guard maxIncome .costRecovery costs 0 = 1052631
#guard maxIncome .marginal costs 215 = 50000
#guard maxIncome .free costs 215 = 0
-- Regimes.
#guard ceiling ⟨.publicSectorBody, .ordinary, false, false⟩ = .marginal
#guard ceiling ⟨.revenueGeneratingBody, .ordinary, false, false⟩ = .costRecovery
#guard ceiling ⟨.publicUndertaking .utilities, .ordinary, false, false⟩ = .costRecovery
#guard ceiling ⟨.libraryMuseumArchive, .ordinary, false, false⟩ = .costRecoveryCultural
#guard ceiling ⟨.revenueGeneratingBody, .highValue, false, false⟩ = .free
#guard ceiling ⟨.revenueGeneratingBody, .highValue, false, true⟩ = .costRecovery
#guard ceiling ⟨.publicUndertaking .utilities, .highValue, true, false⟩ = .costRecovery
#guard ceiling ⟨.publicUndertaking .utilities, .highValue, false, false⟩ = .free
#guard ceiling ⟨.libraryMuseumArchive, .research, false, false⟩ = .free
-- A cadastre agency required to generate revenue: EUR 10 770 lawful, EUR 10 771 not.
#guard incomeLawful ⟨.revenueGeneratingBody, .ordinary, false, false⟩ costs 215 1077005
#guard !incomeLawful ⟨.revenueGeneratingBody, .ordinary, false, false⟩ costs 215 1077006
-- The same agency's high-value dataset after the exemption: nothing may be charged.
#guard !incomeLawful ⟨.revenueGeneratingBody, .highValue, false, false⟩ costs 215 1

/-! ## Art. 11: non-discrimination -/

#guard nonDiscriminatory true 5000 5000
#guard !nonDiscriminatory true 0 5000

/-! ## Art. 12: exclusive arrangements -/

-- A public-interest exclusive right published two months before effect.
def exclusive : Arrangement :=
  { kind := .publicInterestService, established := ⟨2022, 3, 1⟩, publishedOnline := some ⟨2022, 1, 1⟩,
    takesEffect := ⟨2022, 3, 1⟩, lastReview := ⟨2022, 3, 1⟩,
    finalTermsOnlineOn := some ⟨2022, 3, 1⟩ }
#guard publishedInTime exclusive
#guard reviewDue exclusive = ⟨2025, 3, 1⟩
#guard arrangementLawful exclusive ⟨2025, 3, 1⟩
#guard !arrangementLawful exclusive ⟨2025, 3, 2⟩
#guard !publishedInTime { exclusive with publishedOnline := some ⟨2022, 1, 2⟩ }
#guard !arrangementLawful { exclusive with publishedOnline := none } ⟨2023, 1, 1⟩
-- Art. 12(2), (4): the draft is online in time, but the terms ultimately signed are
-- missing, still unpublished on the assessment day, or not transparent.
#guard !arrangementLawful { exclusive with finalTermsOnlineOn := none } ⟨2023, 1, 1⟩
private def restrictiveDeal : Arrangement :=
  { exclusive with
    kind := .restrictive
    finalTermsOnlineOn := some ⟨2023, 1, 2⟩ }
#guard !arrangementLawful restrictiveDeal ⟨2023, 1, 1⟩
#guard arrangementLawful restrictiveDeal ⟨2023, 1, 2⟩
-- Art. 12(4), recital 50: later online availability does not cure an undue delay.
#guard !arrangementLawful { restrictiveDeal with finalPublicationUndulyDelayed := true } ⟨2023, 1, 2⟩
#guard !arrangementLawful { exclusive with kind := .restrictive, transparent := false } ⟨2023, 1, 2⟩
-- An arrangement established before 16 July 2019 need not have been pre-published.
#guard arrangementLawful { exclusive with established := ⟨2018, 1, 1⟩, publishedOnline := none } ⟨2023, 1, 1⟩
#guard !arrangementLawful { exclusive with kind := .plainExclusive } ⟨2023, 1, 1⟩
-- Art. 12(3): a 15-year digitisation deal is reviewed in year 11 only; a 25-year deal in
-- years 11, 18 and 25.
#guard (List.range 30).filter (isDigitisationReviewYear 15) = [11]
#guard (List.range 30).filter (isDigitisationReviewYear 25) = [11, 18, 25]
#guard (List.range 30).filter (isDigitisationReviewYear 10) = []
#guard digitisationReviewWindow ⟨2020, 1, 1⟩ 0 = (⟨2030, 1, 1⟩, ⟨2031, 1, 1⟩)
#guard digitisationReviewWindow ⟨2020, 1, 1⟩ 1 = (⟨2037, 1, 1⟩, ⟨2038, 1, 1⟩)
def digitisation : Arrangement :=
  { exclusive with
    kind := .digitisation
    durationYears := 15
    digitisationReviewsHeld := false
    longerDigitisationPeriodJustified := true }
-- An arrangement effective 1 March 2022 has until the end of February 2033 for its
-- first review. On 1 March 2033 a review that did not take place in year 11 is overdue.
#guard arrangementLawful digitisation ⟨2030, 1, 1⟩
#guard arrangementLawful digitisation ⟨2033, 2, 28⟩
#guard !arrangementLawful digitisation ⟨2033, 3, 1⟩
private def museumDeal : Arrangement :=
  { digitisation with
    durationYears := 25
    publishedOnline := none
    finalTermsOnlineOn := none
    madePublicOfflineOn := some ⟨2022, 3, 1⟩
    digitisationReviewDates := some [⟨2032, 3, 1⟩, ⟨2040, 2, 29⟩] }
-- Art. 12(3) permits offline public access. The reviews fall in years 11 and 18.
#guard arrangementLawful museumDeal ⟨2040, 3, 1⟩
#guard !arrangementLawful { museumDeal with longerDigitisationPeriodJustified := false } ⟨2040, 3, 1⟩
#guard !arrangementLawful { museumDeal with madePublicOfflineOn := none } ⟨2040, 3, 1⟩
#guard !arrangementLawful { museumDeal with transparent := false } ⟨2040, 3, 1⟩
#guard !arrangementLawful { museumDeal with digitisationReviewDates := some [⟨2032, 3, 1⟩] }
  ⟨2040, 3, 1⟩
-- Review on the first day of year 12 cannot be counted as the year-11 review.
#guard !arrangementLawful { museumDeal with digitisationReviewDates := some [⟨2033, 3, 1⟩] }
  ⟨2033, 3, 1⟩
#guard arrangementLawful { digitisation with durationYears := 10 } ⟨2030, 1, 1⟩
#guard !arrangementLawful { digitisation with durationYears := 10, freeCopy := false } ⟨2030, 1, 1⟩
-- Art. 12(3): even one extra day beyond ten years requires a justified longer term.
-- Its one-day year-11 review window is 1 March 2032 (first day outside exclusivity is 2 March).
private def extraDay : Arrangement :=
  { museumDeal with
    digitisationEndExclusive := some ⟨2032, 3, 2⟩
    digitisationReviewDates := some [] }
#guard !arrangementLawful { extraDay with longerDigitisationPeriodJustified := false } ⟨2032, 3, 1⟩
#guard digitisationReviewsCurrent extraDay ⟨2032, 3, 1⟩
#guard !digitisationReviewsCurrent extraDay ⟨2032, 3, 2⟩
#guard digitisationReviewsCurrent { extraDay with digitisationReviewDates := some [⟨2032, 3, 1⟩] }
  ⟨2032, 3, 2⟩
-- A seventeen-year term plus one day reaches the second review window.
private def briefSecondWindow : Arrangement :=
  { museumDeal with
    digitisationEndExclusive := some ⟨2039, 3, 2⟩
    digitisationReviewDates := some [⟨2032, 3, 1⟩] }
#guard !digitisationReviewsCurrent briefSecondWindow ⟨2039, 3, 2⟩
#guard digitisationReviewsCurrent
  { briefSecondWindow with digitisationReviewDates := some [⟨2032, 3, 1⟩, ⟨2039, 3, 1⟩] }
  ⟨2039, 3, 2⟩
-- Art. 12(5): legacy arrangements.
#guard legacyExistedOn .publicSectorBody = ⟨2013, 7, 17⟩
#guard legacyTermination .publicSectorBody ⟨2050, 1, 1⟩ = ⟨2043, 7, 18⟩
#guard legacyTermination .publicUndertaking ⟨2050, 1, 1⟩ = ⟨2049, 7, 17⟩
#guard legacyTermination .publicUndertaking ⟨2030, 6, 30⟩ = ⟨2030, 6, 30⟩

/-! ## Arts. 13 and 14: high-value datasets -/

#guard annexI.length = 6
#guard annexI.contains .mobility
-- Illustrative entry into force of the implementing act on 9 February 2023.
#guard Date.ofDays (budgetExemptionLastDay ⟨2023, 2, 9⟩) = ⟨2025, 2, 9⟩
#guard budgetExemptionAvailable .revenueGeneratingBody true ⟨2023, 2, 9⟩ ⟨2025, 2, 9⟩
#guard !budgetExemptionAvailable .revenueGeneratingBody true ⟨2023, 2, 9⟩ ⟨2025, 2, 10⟩
#guard !budgetExemptionAvailable .revenueGeneratingBody false ⟨2023, 2, 9⟩ ⟨2024, 2, 9⟩
#guard !budgetExemptionAvailable .publicSectorBody true ⟨2023, 2, 9⟩ ⟨2024, 2, 9⟩

end EuLaw.Digital.OpenDataTests
