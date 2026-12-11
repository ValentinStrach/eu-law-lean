import EuLawLean.Health.MedicinePricing

/-!
# Tests: Transparency Directive 89/105/EEC

Illustrative applications in 2027 (1 January 2027 is a Friday). Holidays are given as lists.
-/

namespace EuLaw.Health.MedicinePricing.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Health.MedicinePricing

-- Art. 1(1): a reimbursement list restricts coverage; a veterinary price rule is out of scope
#guard inScope ⟨true, false, true⟩
#guard inScope ⟨true, true, false⟩
#guard !inScope ⟨false, true, true⟩
#guard !inScope ⟨true, false, false⟩
-- Art. 1(3): tacit approval never replaces a marketing authorisation
#guard mayMarket true true
#guard !mayMarket false true

-- Art. 2(1): price application received Monday 4 January 2027, adequate information
def priceApp : File := { received := ⟨2027, 1, 4⟩ }
-- 90 days end on Sunday 4 April 2027, so the period ends on Monday 5 April 2027
#guard deadlineDate [] .price priceApp = ⟨2027, 4, 5⟩
-- with a (hypothetical) holiday on 5 April, it ends on 6 April
#guard deadlineDate [⟨2027, 4, 5⟩] .price priceApp = ⟨2027, 4, 6⟩
#guard timely [] .price priceApp ⟨2027, 4, 5⟩
#guard !timely [] .price priceApp ⟨2027, 4, 6⟩

-- Art. 2(1), last sentence: no decision; on 6 April the product may be marketed at the price proposed
#guard silenceEffectOn [] .price priceApp none ⟨2027, 4, 6⟩ = .marketAtProposedPrice
#guard silenceEffectOn [] .price priceApp none ⟨2027, 4, 5⟩ = .noTacitEffect
#guard silenceEffectOn [] .price priceApp (some ⟨2027, 3, 30⟩) ⟨2027, 6, 1⟩ = .noTacitEffect
-- a decision sent after the period does not remove the entitlement
#guard silenceEffectOn [] .price priceApp (some ⟨2027, 4, 20⟩) ⟨2027, 6, 1⟩ = .marketAtProposedPrice

-- Art. 2(1): information inadequate, notice 1 February, additional information received 1 March 2027:
-- a new 90-day period from 1 March ends on Sunday 30 May, hence Monday 31 May 2027
def priceAppInfo : File := { received := ⟨2027, 1, 4⟩, info := some (⟨2027, 2, 1⟩, ⟨2027, 3, 1⟩) }
#guard deadlineDate [] .price priceAppInfo = ⟨2027, 5, 31⟩

-- Art. 6(1): the same history for an inclusion application: the 28 days of suspension are added,
-- 4 January + 118 days = Sunday 2 May, hence Monday 3 May 2027
#guard deadlineDate [] .inclusion priceAppInfo = ⟨2027, 5, 3⟩
-- Art. 6(1): adequate information, stand-alone inclusion: same as the price period
#guard deadlineDate [] .inclusion priceApp = ⟨2027, 4, 5⟩
-- Art. 6(1), second sentence: combined procedure, 180 days end on Saturday 3 July, hence Monday 5 July
#guard deadlineDate [] .inclusionCombined priceApp = ⟨2027, 7, 5⟩
-- with the suspension: 180 + 28 days from 4 January = Saturday 31 July, hence Monday 2 August 2027
#guard deadlineDate [] .inclusionCombined priceAppInfo = ⟨2027, 8, 2⟩
-- the combined period is never shorter than either one
#guard deadline [] .inclusion priceAppInfo ≤ deadline [] .inclusionCombined priceAppInfo
#guard deadline [] .price priceAppInfo ≤ deadline [] .inclusionCombined priceAppInfo
-- Art. 6(1), C-245/03: no automatic inclusion after the time limit
#guard silenceEffectOn [] .inclusion priceApp none ⟨2028, 1, 1⟩ = .noTacitEffect

-- counterexample: a notice of inadequacy sent late (1 June, after the first 90 days) makes the restarted
-- price period (11 June + 90 = 9 September) end after the suspended combined period (4 January + 190 = 13 July)
def lateNotice : File := { received := ⟨2027, 1, 4⟩, info := some (⟨2027, 6, 1⟩, ⟨2027, 6, 11⟩) }
#guard deadlineDate [] .price lateNotice = ⟨2027, 9, 9⟩
#guard deadlineDate [] .inclusionCombined lateNotice = ⟨2027, 7, 13⟩
#guard deadline [] .inclusionCombined lateNotice < deadline [] .price lateNotice

-- Art. 3(1): increase applied for on Monday 1 February 2027: 90 days end Sunday 2 May, hence 3 May
def increaseApp : File := { received := ⟨2027, 2, 1⟩ }
#guard deadlineDate [] .increase increaseApp = ⟨2027, 5, 3⟩
-- extension of 60 days notified on 20 April: the period ends on Thursday 1 July 2027
def increaseExt : File := { received := ⟨2027, 2, 1⟩, extensionNotice := some ⟨2027, 4, 20⟩ }
#guard deadlineDate [] .increase increaseExt = ⟨2027, 7, 1⟩
-- notified on the last day (3 May): still valid
#guard deadlineDate [] .increase { increaseExt with extensionNotice := some ⟨2027, 5, 3⟩ } = ⟨2027, 7, 1⟩
-- notified on 4 May, after the expiry: no extension
def increaseLate : File := { received := ⟨2027, 2, 1⟩, extensionNotice := some ⟨2027, 5, 4⟩ }
#guard deadlineDate [] .increase increaseLate = ⟨2027, 5, 3⟩
-- Art. 2(1) knows no extension: the notice has no effect on a price application
#guard deadlineDate [] .price increaseExt = ⟨2027, 5, 3⟩
-- Art. 3(1), third subparagraph: no decision, the increase may be applied in full
#guard silenceEffectOn [] .increase increaseApp none ⟨2027, 5, 4⟩ = .applyIncreaseInFull
-- Art. 4(2): derogation, extended in time; no tacit effect
#guard deadlineDate [] .derogation increaseExt = ⟨2027, 7, 1⟩
#guard silenceEffectOn [] .derogation increaseApp none ⟨2027, 9, 1⟩ = .noTacitEffect

-- Art. 6(1), second subparagraph: price from 4 January to 2 April (88 days), inclusion applied for on
-- 15 April and decided on 10 July (86 days): 174 days, within 180
def seqOk : Sequential := ⟨priceApp, ⟨2027, 4, 2⟩, { received := ⟨2027, 4, 15⟩ }, ⟨2027, 7, 10⟩⟩
#guard overallCompliant seqOk
-- inclusion decided on 30 July (106 days): 194 days, too long
def seqLate : Sequential := ⟨priceApp, ⟨2027, 4, 2⟩, { received := ⟨2027, 4, 15⟩ }, ⟨2027, 7, 30⟩⟩
#guard !overallCompliant seqLate
-- the same, with a 21-day suspension of the inclusion procedure: 194 days within 201
def seqSusp : Sequential :=
  ⟨priceApp, ⟨2027, 4, 2⟩, { received := ⟨2027, 4, 15⟩, info := some (⟨2027, 5, 3⟩, ⟨2027, 5, 24⟩) }, ⟨2027, 7, 30⟩⟩
#guard overallAllowance seqSusp = 201
#guard overallCompliant seqSusp

-- C-296/03: new decision after annulment on Monday 1 March 2027, within 90 days (ends Sunday 30 May, hence 31 May)
#guard readoptionPermitted [] false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ true true
#guard !readoptionPermitted [] false ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ true true
#guard !readoptionPermitted [] false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false true

-- Art. 4(1), C-20/22: individual price controls are not a freeze
#guard art4Applies .all
#guard art4Applies .categories
#guard !art4Applies .individual
#guard !derogationAvailable .individual
-- Art. 4(1): freeze from 1 March 2026, reviews on 15 February 2027 and 10 February 2028
#guard reviewsOnTime ⟨2026, 3, 1⟩ [⟨2027, 2, 15⟩, ⟨2028, 2, 10⟩] ⟨2029, 1, 1⟩
-- first review on 2 March 2027: more than a year after the freeze
#guard !reviewsOnTime ⟨2026, 3, 1⟩ [⟨2027, 3, 2⟩] ⟨2027, 6, 1⟩
-- no review at all by 2 March 2027
#guard !reviewsOnTime ⟨2026, 3, 1⟩ [] ⟨2027, 3, 2⟩
#guard reviewsOnTime ⟨2026, 3, 1⟩ [] ⟨2027, 3, 1⟩
-- announcement within 90 days of a review started on 15 February 2027: Sunday 16 May, hence 17 May
#guard Date.ofDays (announcementDeadline [] ⟨2027, 2, 15⟩) = ⟨2027, 5, 17⟩

-- Art. 5: complete information updated on 1 June 2026
def profitInfo : ProfitControlInfo := ⟨true, true, true, true, ⟨2026, 6, 1⟩, false⟩
#guard art5Compliant profitInfo ⟨2027, 6, 1⟩
#guard !art5Compliant profitInfo ⟨2027, 6, 2⟩
#guard !art5Compliant { profitInfo with changedSince := true } ⟨2026, 9, 1⟩
#guard !art5Compliant { profitInfo with maxRetention := false } ⟨2026, 9, 1⟩
#guard arts2to4Apply .separatePriceControl
#guard !arts2to4Apply .fixedByProfitScheme

-- Arts. 2(2) to 7(3): formal duties
def fullNotice : Notice := ⟨true, true, true, true, true, false⟩
def noRemedies : Notice := ⟨true, false, false, true, false, false⟩
#guard complies .nonInclusion fullNotice
#guard !complies .nonInclusion noRemedies
-- Art. 4(2): a refused derogation needs no remedies information
#guard complies (.derogation false) noRemedies
-- Art. 4(2): a granted derogation must be published
#guard !complies (.derogation true) noRemedies
#guard complies (.derogation true) { noRemedies with published := true }
-- Art. 6(5): expert opinions relied on but not communicated
#guard !complies .exclusion ⟨true, true, false, true, true, false⟩
-- Art. 7(1): a category exclusion only needs reasons and publication
#guard complies .negativeCategory ⟨true, false, false, false, false, true⟩
#guard !complies .negativeCategory ⟨true, false, false, false, false, false⟩
-- C-691/13 and C-271/14: restricted reinstatement and reduced coverage are covered
#guard classify .includeRestricted = some .nonInclusion
#guard classify .restrictCoverage = some .exclusion
#guard classify .includeAsRequested = none

-- Arts. 2(3), 3(3), 6(4), 7(4): publication intervals
#guard Publication.firstDue .positiveList = some ⟨1990, 12, 31⟩
#guard upToDate .positiveList ⟨2026, 1, 15⟩ ⟨2026, 12, 31⟩
#guard !upToDate .negativeList ⟨2026, 1, 15⟩ ⟨2026, 12, 31⟩
#guard upToDate .negativeList ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩
-- Arts. 6(3), 7(2), 8 and 11(2): communications before 31 December 1989
#guard communicatedInTime .inclusionCriteria ⟨1989, 12, 30⟩
#guard !communicatedInTime .transferPricing ⟨1989, 12, 31⟩

end EuLaw.Health.MedicinePricing.Tests
