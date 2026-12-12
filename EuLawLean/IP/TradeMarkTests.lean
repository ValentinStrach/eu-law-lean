import EuLawLean.IP.TradeMark

/-!
# Concrete cases for the EU trade mark rules

Checked at build time with `#guard`. Assessments that the law leaves to the Office or the courts
(likelihood of confusion, reputation, genuine use, bad faith) are inputs of each case. Office
closing days are given explicitly (weekends are always closed).
-/

namespace EuLaw.IP.TradeMarkTests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.IP.TradeMark

/-- Day number of a date, to compare with computed deadlines. -/
def d (y m dd : Nat) : Nat := (Date.toDays ⟨y, m, dd⟩)

/-- EUIPO closing days used in the examples (New Year's Day 2027). -/
def closed : List Date := [⟨2027, 1, 1⟩]

/-! ## Fees (Annex I) -/

#guard applicationFee .individual true 1 = 85000     -- EUR 850
#guard applicationFee .individual true 2 = 90000     -- EUR 900
#guard applicationFee .individual true 3 = 105000    -- EUR 1 050
#guard applicationFee .individual false 1 = 100000   -- paper filing EUR 1 000
#guard applicationFee .collective true 3 = 170000    -- EUR 1 500 + 50 + 150
#guard applicationFee .certification false 1 = 180000
#guard madridIndividualFee .individual 3 = 102000    -- EUR 820 + 50 + 150
#guard searchFee 10 = 12000                          -- ten participating offices: EUR 120
#guard licenceFee 3 = 60000 && licenceFee 8 = 100000
#guard FixedFee.opposition.amount = 32000 && FixedFee.appeal.amount = 72000
/- Late renewal of a three-class mark: EUR 1 050 plus 25 % = EUR 262.50. -/
#guard renewalPayment .grace .individual true 3 = some 131250
#guard renewalPayment .inTime .individual true 3 = some 105000
#guard renewalPayment .late .individual true 3 = none
/- All 45 Nice classes: the surcharge is capped at EUR 1 500. -/
#guard lateRenewalSurcharge (renewalFee .individual true 45) = 150000
/- Paper renewal of a ten-class collective mark: 25 % of EUR 3 050, i.e. EUR 762.50. -/
#guard lateRenewalSurcharge (renewalFee .collective false 10) = 76250

/-! ## Absolute and relative grounds -/

/- A purely descriptive word mark ("BIO" for food) that became distinctive through use. -/
#guard !refusedOnAbsoluteGrounds { grounds := [.descriptive], acquiredDistinctiveness := true }
#guard refusedOnAbsoluteGrounds { grounds := [.descriptive] }
/- A three-headed shaver shape (C-299/99 Philips): use does not help. -/
#guard refusedOnAbsoluteGrounds { grounds := [.shapeTechnical], acquiredDistinctiveness := true }
/- A descriptive word in Maltese only: refused for the whole Union (Art. 7(2)). -/
#guard refusedForUnion [.malta]
/- Distinctiveness acquired after registration saves the mark in invalidity (Art. 59(2)). -/
#guard !invalidOnAbsoluteGrounds { groundsAtFiling := [.nonDistinctive], distinctiveAfterRegistration := true }
/- National law: distinctiveness acquired between application and registration counts only
    under the Art. 4(5) option. -/
#guard !nationalDistinctivenessCounts {} false .betweenApplicationAndRegistration
#guard nationalDistinctivenessCounts { distinctivenessUntilRegistration := true } false
  .betweenApplicationAndRegistration

/- Counterfeit: identical sign for identical goods. -/
#guard ({ signs := .identical, goods := .identical } : Conflict).conflicts
/- Similar signs, similar goods, no likelihood of confusion: no conflict. -/
#guard !({ signs := .similar, goods := .similar } : Conflict).conflicts
/- C-292/00 Davidoff, C-408/01 Adidas: a reputed mark against a similar sign for dissimilar
    goods, with detriment and no due cause. -/
#guard ({ signs := .similar, goods := .dissimilar, reputation := true, unfairAdvantageOrDetriment := true } : Conflict).conflicts
/- Same without reputation: no conflict, even with confusion asserted (C-39/97 Canon). -/
#guard !({ signs := .similar, goods := .dissimilar, likelihoodOfConfusion := true } : Conflict).conflicts

/-! ## Filing date, priority, seniority -/

#guard filingDate ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = ⟨2026, 3, 10⟩   -- fee paid within one month
#guard filingDate ⟨2026, 3, 10⟩ ⟨2026, 4, 15⟩ = ⟨2026, 4, 15⟩   -- late fee: new filing date

/-- US first filing on 15 January 2026; the EU application on 15 July 2026 is in time, on
    16 July it is late. -/
def usPriority : PriorityClaim := { firstFiling := ⟨2026, 1, 15⟩, documents := some ⟨2026, 9, 1⟩ }
#guard usPriority.valid [] ⟨2026, 7, 15⟩
#guard !usPriority.valid [] ⟨2026, 7, 16⟩
#guard applicationPrecedence [] ⟨2026, 7, 15⟩ (some usPriority) = d 2026 1 15
/- Six months from 18 January 2026 end on Saturday 18 July: extended to Monday 20 July. -/
#guard priorityEnd [] ⟨2026, 1, 18⟩ = d 2026 7 20
/- Documents filed more than three months after the EU filing: priority lost (Art. 41(6)). -/
#guard !({ usPriority with documents := some ⟨2026, 11, 1⟩ } : PriorityClaim).valid [] ⟨2026, 7, 15⟩

/- Art. 38(1),(3). A later exhibition cannot support an earlier EU application.
   The six-month period is also subject to any earlier filing-priority deadline. -/
#guard !exhibitionPriorityValid [] ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ none
#guard exhibitionPriorityValid [] ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ none
#guard exhibitionPriorityValid [] ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ none
#guard !exhibitionPriorityValid [] ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ none
#guard !exhibitionPriorityValid [] ⟨2026, 3, 10⟩ ⟨2026, 9, 10⟩ (some (d 2026 9 9))
#guard exhibitionPriorityValid [⟨2026, 9, 10⟩] ⟨2026, 3, 10⟩ ⟨2026, 9, 11⟩ none

/- Art. 39(2). A later claim cannot precede filing. At day precision the filing
   day includes the possibility of a separate claim later that same day. -/
#guard seniorityAdmissible [] true true true true ⟨2026, 3, 2⟩ .withApplication
#guard !seniorityAdmissible [] true true true true ⟨2026, 3, 2⟩ (.afterFiling ⟨2026, 2, 27⟩)
#guard seniorityAdmissible [] true true true true ⟨2026, 3, 2⟩ (.afterFiling ⟨2026, 3, 2⟩)
#guard seniorityAdmissible [] true true true true ⟨2026, 3, 2⟩ (.afterFiling ⟨2026, 3, 3⟩)
#guard seniorityAdmissible [] true true true true ⟨2026, 3, 2⟩ (.afterFiling ⟨2026, 5, 4⟩)
#guard !seniorityAdmissible [] true true true true ⟨2026, 3, 2⟩ (.afterFiling ⟨2026, 5, 5⟩)
#guard seniorityAdmissible [] true true true true ⟨2016, 3, 2⟩ .afterRegistration
/- Earlier national mark revoked with effect before the EU priority date: seniority lapses. -/
#guard seniorityLapses false (some ⟨2015, 1, 1⟩) (d 2016 3 2)
#guard !seniorityLapses false (some ⟨2020, 1, 1⟩) (d 2016 3 2)

/-! ## Opposition and remedies -/

/- Published on Wednesday 4 March 2026: the opposition period ends on Thursday 4 June 2026. -/
#guard oppositionEnd [] ⟨2026, 3, 4⟩ = d 2026 6 4
#guard oppositionAdmissible [] ⟨2026, 3, 4⟩ ⟨2026, 6, 4⟩ ⟨2026, 6, 4⟩
#guard !oppositionAdmissible [] ⟨2026, 3, 4⟩ ⟨2026, 6, 5⟩ ⟨2026, 6, 5⟩
/- Fee paid after the period: not duly entered (Art. 46(3)). -/
#guard !oppositionAdmissible [] ⟨2026, 3, 4⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩
#guard observationsInTime [] ⟨2026, 3, 4⟩ ⟨2026, 9, 1⟩ (some ⟨2026, 12, 1⟩)
#guard !TimeLimit.officeSpecified.continuationExcluded
#guard TimeLimit.priorityDocuments35.restitutioExcluded = false
/- Continuation for a missed Office period ending Friday 2 October 2026: two months, to
    Wednesday 2 December 2026. -/
#guard continuationEnd [] ⟨2026, 10, 2⟩ = d 2026 12 2

/-! ## Duration and renewal -/

/-- Filed 1 April 2016: expires 1 April 2026; renewal opens 1 October 2025; grace to
    1 October 2026. -/
def filed2016 : Date := ⟨2016, 4, 1⟩
#guard expiry filed2016 1 = ⟨2026, 4, 1⟩
#guard expiry filed2016 2 = ⟨2036, 4, 1⟩
#guard renewalStart (expiry filed2016 1) = d 2025 10 1
#guard renewalTiming [] (expiry filed2016 1) ⟨2025, 9, 30⟩ = .tooEarly
#guard renewalTiming [] (expiry filed2016 1) ⟨2025, 10, 1⟩ = .inTime
#guard renewalTiming [] (expiry filed2016 1) ⟨2026, 4, 1⟩ = .inTime
#guard renewalTiming [] (expiry filed2016 1) ⟨2026, 4, 2⟩ = .grace
#guard renewalTiming [] (expiry filed2016 1) ⟨2026, 10, 1⟩ = .grace
#guard renewalTiming [] (expiry filed2016 1) ⟨2026, 10, 2⟩ = .late
#guard renewalEffect (expiry filed2016 1) = ⟨2026, 4, 2⟩
/- Filed on 31 August 2016: grace period to 28 February 2027 (last day of the month), a
    Sunday, extended to Monday 1 March 2027. -/
#guard graceEnd [] (expiry ⟨2016, 8, 31⟩ 1) = d 2027 3 1
/- Restitutio for a missed renewal (expiry 1 April 2026): at the latest 1 April 2027. -/
#guard restitutioEnd [] ⟨2027, 3, 1⟩ ⟨2026, 10, 1⟩ true = d 2027 4 1
/- Obstacle removed on 2 November 2026: two months, to 2 January 2027 (Saturday), extended
    to Monday 4 January 2027. -/
#guard restitutioEnd [] ⟨2026, 11, 2⟩ ⟨2026, 10, 1⟩ true = d 2027 1 4

/-! ## Genuine use and revocation -/

/-- Registered on 1 June 2018; revocation application on 1 September 2025. Goods 1: shoes,
    goods 2: bags. -/
def reg2018 : Date := ⟨2018, 6, 1⟩
def app2025 : Date := ⟨2025, 9, 1⟩
def oldUse : List Use := [{ date := ⟨2019, 5, 1⟩, goods := 1 }]
/- Last use in May 2019, more than five years before: revocable. -/
#guard revocableForNonUse reg2018 app2025 oldUse 1 false
/- Proper reasons for non-use (e.g. regulatory approval pending): not revocable. -/
#guard !revocableForNonUse reg2018 app2025 oldUse 1 true
/- Use resumed in 2021: cured. -/
#guard !revocableForNonUse reg2018 app2025 (oldUse ++ [{ date := ⟨2021, 3, 1⟩, goods := 1 }]) 1 false
/-- Use resumed in July 2025, prepared after the proprietor learnt of the coming application:
    disregarded. -/
def lastMinute : Use := { date := ⟨2025, 7, 15⟩, goods := 1, preparedAfterAwareness := true }
#guard revocableForNonUse reg2018 app2025 (oldUse ++ [lastMinute]) 1 false
/- The same use prepared before awareness: counts. -/
#guard !revocableForNonUse reg2018 app2025 (oldUse ++ [{ lastMinute with preparedAfterAwareness := false }]) 1 false
/- Token use is not genuine (C-40/01 Ansul). -/
#guard revocableForNonUse reg2018 app2025 [{ date := ⟨2024, 1, 1⟩, goods := 1, genuine := false }] 1 false
/- Use only for shoes: the mark is revoked for bags only (Art. 58(2)). -/
#guard revokedGoods [1, 2] reg2018 app2025 [{ date := ⟨2024, 1, 1⟩, goods := 1 }] (fun _ => false) = [2]
/- Within the grace period: no revocation (registered 1 June 2021, application 1 May 2026). -/
#guard !revocableForNonUse ⟨2021, 6, 1⟩ ⟨2026, 5, 1⟩ [] 1 false

/- Opposition against a mark filed on 1 March 2026 by a mark registered in 2015 and used in
    2023: proof of use succeeds. A mark registered in 2022 need not prove use. -/
#guard oppositionUseShown ⟨2015, 1, 10⟩ ⟨2026, 3, 1⟩ [{ date := ⟨2023, 1, 1⟩, goods := 1 }] 1 false
#guard !oppositionUseShown ⟨2015, 1, 10⟩ ⟨2026, 3, 1⟩ [{ date := ⟨2019, 1, 1⟩, goods := 1 }] 1 false
#guard oppositionUseShown ⟨2022, 1, 10⟩ ⟨2026, 3, 1⟩ [] 1 false
/- Invalidity on 1 March 2026 against a mark filed on 1 March 2019: the earlier mark
    (registered 2010) used only in 2022 to 2025 fails, because it had not been used in the five
    years before 1 March 2019 (Art. 64(2), second sentence). -/
#guard !invalidityUseShown ⟨2010, 1, 10⟩ ⟨2019, 3, 1⟩ ⟨2026, 3, 1⟩ [{ date := ⟨2023, 1, 1⟩, goods := 1 }] 1 false
#guard invalidityUseShown ⟨2010, 1, 10⟩ ⟨2019, 3, 1⟩ ⟨2026, 3, 1⟩
  [{ date := ⟨2017, 1, 1⟩, goods := 1 }, { date := ⟨2023, 1, 1⟩, goods := 1 }] 1 false

/- National mark: registration completed 1 June 2020 but opposed after registration until a
    final decision on 1 March 2021 (TMD Art. 16(2)): grace period runs from 1 March 2021. -/
#guard nationalGraceStart ⟨2020, 6, 1⟩ true ⟨2021, 3, 1⟩ = ⟨2021, 3, 1⟩
#guard !graceOver (nationalGraceStart ⟨2020, 6, 1⟩ true ⟨2021, 3, 1⟩) ⟨2026, 2, 1⟩

/- Acquiescence: later mark registered in 2018, use known since 2019, invalidity applied for
    in 2025: barred; in 2023: not yet. -/
#guard acquiescenceBars ⟨2018, 2, 1⟩ ⟨2019, 6, 1⟩ ⟨2025, 1, 1⟩ false
#guard !acquiescenceBars ⟨2018, 2, 1⟩ ⟨2019, 6, 1⟩ ⟨2023, 1, 1⟩ false

#guard effectsCeaseFrom ⟨2015, 1, 1⟩ (.revoked ⟨2025, 9, 1⟩ (some ⟨2024, 1, 1⟩)) = d 2024 1 1
#guard effectsCeaseFrom ⟨2015, 1, 1⟩ .invalid = d 2015 1 1

/-! ## Infringement -/

/- Parallel import from outside the EEA: not exhausted, infringes. -/
#guard ({ conflict := { signs := .identical, goods := .identical } } : Infringement).infringes
/- Resale of goods first sold in the EEA by the proprietor: exhausted. -/
#guard !({ conflict := { signs := .identical, goods := .identical }, exhaustedInEEA := true } :
  Infringement).infringes
/- Repackaging that impairs the goods: legitimate reasons (Art. 15(2)). -/
#guard ({ conflict := { signs := .identical, goods := .identical }, exhaustedInEEA := true, legitimateReasons := true } : Infringement).infringes
/- Spare parts dealer referring to the mark honestly (Art. 14(1)(c), C-63/97 BMW v Deenik). -/
#guard !({ conflict := { signs := .identical, goods := .identical }, honestLimitation := true } :
  Infringement).infringes
#guard protectionPhase ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ ⟨2025, 3, 1⟩ = .reasonableCompensation
#guard protectionPhase ⟨2025, 1, 10⟩ ⟨2025, 6, 1⟩ ⟨2025, 7, 1⟩ = .fullRights

/-! ## Appeals and courts -/

/- Decision notified on Monday 12 October 2026: notice by 14 December (12 December is a
    Saturday), grounds by 12 February 2027. -/
#guard appealNoticeEnd [] ⟨2026, 10, 12⟩ = d 2026 12 14
#guard appealGroundsEnd [] ⟨2026, 10, 12⟩ = d 2027 2 12
/- Board decision notified 2 March 2026: two months plus ten days, 12 May 2026. -/
#guard generalCourtEnd [] ⟨2026, 3, 2⟩ = d 2026 5 12

/- A defendant domiciled in the United States without EU establishment, sued by a German
    company: German courts, for the whole Union; plus French courts for acts targeting French
    consumers (Art. 125(5), C-172/18 AMS Neve). -/
#guard competentCourts {} { domicile := some .germany } none none [.france] false =
  [(.germany, .wholeUnion), (.france, .ownTerritory)]
/- Declaration of non-infringement: no forum of the place of infringement. -/
#guard competentCourts {} { domicile := some .germany } none none [.france] true =
  [(.germany, .wholeUnion)]
/- A defendant entering an appearance in Italy (Art. 125(4)(b)). -/
#guard (competentCourts { domicile := some .austria } {} (some .ireland) (some .italy) [] false).head?
  = some (.italy, .wholeUnion)

/-! ## Conversion -/

/-- Refused because descriptive in French: no conversion for France, Belgium, Luxembourg. -/
def frenchRefusal : ConversionFacts := { languageGround := some .fr }
#guard frenchRefusal.excluded .france && frenchRefusal.excluded .belgium &&
  frenchRefusal.excluded .luxembourg && !frenchRefusal.excluded .italy
#guard frenchRefusal.states.length = 24
/- Revoked for non-use, used only in Poland: conversion only for Poland. -/
#guard ({ revokedForNonUse := true, usedIn := [.poland] } : ConversionFacts).states = [.poland]
/- Opposition upheld on an earlier EU mark: conversion excluded everywhere. -/
#guard ({ unionWide := true } : ConversionFacts).states = []
/- Non-renewal of a mark expiring 1 April 2026: grace to 1 October 2026, conversion by
    4 January 2027 (1 January closed, then the weekend). -/
#guard conversionEnd closed (.notRenewed ⟨2026, 4, 1⟩) = d 2027 1 4
#guard conversionEnd [] (.finalDecision ⟨2026, 5, 29⟩) = d 2026 8 31

/-! ## Directive and Observatory -/

#guard transpositionDeadline 45 = ⟨2023, 1, 14⟩
#guard transpositionDeadline 16 = ⟨2019, 1, 14⟩
#guard coolingOffCompliant 2 && !coolingOffCompliant 1
#guard !nationalCancellationStanding true false && nationalCancellationStanding false false
#guard ({ renewalWindowMonths := 4 } : NationalOptions).compliant = false
#guard meetingsCompliant 1 allStates true
#guard !meetingsCompliant 1 (allStates.erase .malta) true
#guard observatoryActivities.length = 15
#guard !officeMayTakePartInOperations

end EuLaw.IP.TradeMarkTests
