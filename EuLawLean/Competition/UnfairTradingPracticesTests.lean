import EuLawLean.Competition.UnfairTradingPractices

/-!
# Unfair trading practices: tests with realistic cases

Directive (EU) 2019/633 and Regulation (EU) 2026/697. The operators and figures are
illustrative unless stated otherwise; C-311/24 follows the facts of the judgment of
29 January 2026. Amounts in euros, days as `Date.toDays`.
-/

namespace EuLaw.Competition.UnfairTradingPracticesTests

open EuLaw.Time EuLaw.Competition.UnfairTradingPractices
open EuLaw.Competition.UnfairTradingPractices.Cooperation

/-- Day number of a date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-! ## Art. 1(2): who is protected -/

-- Band (a): a farmer with EUR 400 000 turnover selling to a regional wholesaler (EUR 5m).
#guard bandCovers 400000 5000000
-- Band (a) boundary: EUR 2m exactly is still band (a); the buyer must exceed EUR 2m.
#guard bandCovers 2000000 2000001
#guard !bandCovers 2000000 2000000
-- Band (b): a dairy cooperative (EUR 8m) selling to a national retailer (EUR 4bn).
#guard supplierBand 8000000 == some .b
#guard bandCovers 8000000 4000000000
-- Band (c): a EUR 12m processor selling to a EUR 40m buyer is not protected (buyer must
-- exceed EUR 50m), although the buyer is more than three times larger.
#guard !bandCovers 12000000 40000000
-- Band (e): a EUR 300m processor selling to a EUR 20bn retail group.
#guard bandCovers 300000000 20000000000
-- A EUR 400m supplier is never protected.
#guard supplierBand 400000000 == none
#guard !bandCovers 400000000 100000000000
-- The literal five-clause reading agrees on these cases.
#guard [(400000, 5000000), (12000000, 40000000), (300000000, 20000000000), (2000000, 2000000)].all
  fun (s, b) => bandCovers s b == literalBands s b

/-- A EUR 300m meat processor supplying a municipal school canteen service (public authority,
    small budget). -/
def canteen : Sale :=
  { supplierTurnover := 300000000, buyerTurnover := 3000000, buyerIsPublicAuthority := true }
#guard canteen.inScope
-- The same sale to a private caterer of the same size is outside the bands.
#guard !{ canteen with buyerIsPublicAuthority := false }.inScope
-- A Swiss supplier selling to a German retailer is covered (buyer in the Union) ...
#guard ({ supplierTurnover := 5000000, buyerTurnover := 900000000, supplierInUnion := false } : Sale).inScope
-- ... but not a sale between two operators established outside the Union.
def offshore : Sale :=
  { supplierTurnover := 5000000, buyerTurnover := 900000000, supplierInUnion := false,
    buyerInUnion := false }
#guard !offshore.inScope
-- Sales to consumers are excluded.
#guard !({ supplierTurnover := 50000, buyerTurnover := 0, buyerIsConsumer := true } : Sale).inScope

/-! ### Turnover under Recommendation 2003/361 -/

/-- A fruit producer with EUR 1.5m own turnover, a 40 % partner holding in a packing station
    (EUR 2m) and a 10 % holding in a cooperative bank (EUR 50m). -/
def orchard : Enterprise := { own := 1500000, holdings := [(2000000, 40), (50000000, 10)] }
#guard orchard.turnover == 2300000
-- Aggregation moves it from band (a) to band (b): a EUR 8m buyer no longer qualifies.
#guard bandCovers 1500000 8000000
#guard !bandCovers orchard.turnover 8000000
-- A linked enterprise (60 %) counts in full.
#guard ({ own := 1000000, holdings := [(5000000, 60)] } : Enterprise).turnover == 6000000
-- 25 % is the partner threshold; 50 % is still partner, above 50 % linked.
#guard holdingContribution (1000000, 25) == 250000
#guard holdingContribution (1000000, 50) == 500000
#guard holdingContribution (1000000, 51) == 1000000
#guard holdingContribution (1000000, 24) == 0

/-! ## Application in time -/

#guard directiveEntryIntoForce == ⟨2019, 4, 30⟩
/-- A Member State that published on 15 December 2021 and applied from 1 January 2022
    (illustrative of the many late transpositions). -/
def lateMS : Transposition := { publication := ⟨2021, 12, 15⟩, application := ⟨2022, 1, 1⟩ }
#guard !lateMS.timely
#guard lateMS.legacyDeadline == ⟨2022, 12, 15⟩
-- An agreement of 2020: bound only from 15 December 2022.
#guard !lateMS.binds ⟨2020, 6, 1⟩ ⟨2022, 12, 14⟩
#guard lateMS.binds ⟨2020, 6, 1⟩ ⟨2022, 12, 15⟩
-- An agreement of 20 December 2021 falls in the textual gap.
#guard !lateMS.binds ⟨2021, 12, 20⟩ ⟨2026, 12, 10⟩
-- An agreement of 2 January 2022 is covered at once.
#guard lateMS.binds ⟨2022, 1, 2⟩ ⟨2022, 1, 2⟩

/-! ## Art. 3(1)(a): payment periods -/

/-- Strawberries delivered on 3 June 2026, price set on 5 June 2026. -/
def strawberries : PaymentCase :=
  { product := .perishable, delivery := .single ⟨2026, 6, 3⟩, amountSet := ⟨2026, 6, 5⟩ }
#guard strawberries.deadline == day 2026 7 5
#guard !latePayment strawberries none ⟨2026, 7, 5⟩
#guard latePayment strawberries none ⟨2026, 7, 6⟩
-- If the buyer sets the price, the period runs from delivery: deadline 3 July.
#guard ({ strawberries with buyerSetsAmount := true } : PaymentCase).deadline == day 2026 7 3
-- Flour (not perishable): 60 days.
#guard ({ strawberries with product := .other } : PaymentCase).deadline == day 2026 8 4
-- School scheme payments are exempt.
#guard !latePayment strawberries (some .schoolScheme) ⟨2026, 9, 1⟩
-- Wine: exempt only if all three conditions hold.
#guard !latePayment strawberries (some (.wine true true true)) ⟨2026, 9, 1⟩
#guard latePayment strawberries (some (.wine true false true)) ⟨2026, 9, 1⟩

/-- Milk collected daily under a quarterly delivery period (1 January to 31 March 2026), price
    set by the dairy (the buyer) on 10 April 2026. The delivery period is deemed to end on
    31 January 2026; milk is perishable: payment due by 2 March 2026. -/
def milk : PaymentCase :=
  { product := .perishable, delivery := .regular ⟨2026, 1, 1⟩ ⟨2026, 3, 31⟩,
    amountSet := ⟨2026, 4, 10⟩, buyerSetsAmount := true }
#guard milk.delivery.anchor == day 2026 1 31
#guard milk.deadline == day 2026 3 2
#guard latePayment milk none ⟨2026, 4, 30⟩
-- Monthly period agreed (February 2026), price set by an independent index on 5 March 2026:
-- the period runs from the later date.
#guard ({ product := .perishable, delivery := .regular ⟨2026, 2, 1⟩ ⟨2026, 2, 28⟩,
          amountSet := ⟨2026, 3, 5⟩ } : PaymentCase).deadline == day 2026 4 4

/-! ## Art. 3(1)(b): cancellations -/

def lettuce : Cancellation := { perishable := true, noticeDays := 10, alternativeReasonable := true }
#guard lettuce.prohibited none
-- 40 days' notice, alternatives available: not short notice.
#guard !{ lettuce with noticeDays := 40 }.prohibited none
-- 40 days' notice but no realistic alternative outlet (crop grown to the buyer's specification).
#guard { lettuce with noticeDays := 40, alternativeReasonable := false }.prohibited none
-- A Member State sector rule of 15 days (hypothetical): 20 days' notice with alternatives is
-- then not always short.
#guard !{ lettuce with noticeDays := 20 }.prohibited (some 15)
#guard { lettuce with noticeDays := 20 }.prohibited none
-- Canned goods: point (b) does not apply.
#guard !{ lettuce with perishable := false }.prohibited none

/-! ## Black and grey lists -/

-- Listing fees without prior clear agreement: prohibited; with it: allowed.
#guard (Practice.grey .listingFees).prohibited {}
#guard !(Practice.grey .listingFees).prohibited { agreedClearly := true }
-- Retaliation for complaining: prohibited even if "agreed".
#guard (Practice.black .retaliation).prohibited { agreedClearly := true }
-- Charging for losses on the buyer's premises: prohibited unless the supplier was at fault.
#guard (Practice.black .lossAfterTransfer).prohibited {}
#guard !(Practice.black .lossAfterTransfer).prohibited { supplierAtFault := true }
-- Cooperative member: no written confirmation needed where the statutes have similar effect.
#guard !(Practice.black .refuseWrittenConfirmation).prohibited { memberOfPOWithSimilarStatutes := true }
-- Promotion initiated by the retailer, agreed, period and quantity specified: allowed.
#guard !(Practice.grey .promotionDiscount).prohibited
  { agreedClearly := true, promotionByBuyer := true, promotionSpecified := true }
-- Estimates on request (Art. 3(3)).
#guard estimatesOwed .listingFees true == (true, true)
#guard estimatesOwed .promotionDiscount true == (true, false)
#guard estimatesOwed .returnUnsold true == (false, false)
#guard estimatesOwed .marketing false == (false, false)
-- A stricter national regime black-listing listing fees.
#guard stricterRegime (.grey .listingFees) { agreedClearly := true }

/-! ## Complaints and penalties -/

-- A Spanish grower complaining about a German retailer may go to the Spanish or the German
-- authority, not the French one.
#guard competentForComplaint "ES" "DE" "ES" && competentForComplaint "ES" "DE" "DE"
#guard !competentForComplaint "ES" "DE" "FR"
#guard (Complainant.supplierOrganisation true).hasStanding
#guard !(Complainant.otherOrganisation true true false).hasStanding
#guard mayAbstainFromDecision true true && !mayAbstainFromDecision true false

/-- C-311/24: a retailer asked many suppliers on the same day, with a single intent, for
    payments unrelated to sales (Art. 3(1)(d)). Austrian law treats this as one infringement with
    a capped fine; the Austrian authority reports a cap of EUR 500 000 under the FWBG. Fines per
    request (EUR 100 000 for 20 suppliers) are illustrative. -/
def austria : FineRule := { groupsSingleIntent := true, cap := 500000, discretion := true }
#guard austria.compatible
#guard austria.fine 20 100000 == 500000
#guard ({ austria with groupsSingleIntent := false } : FineRule).fine 20 100000 == 2000000
-- Without discretion within the cap, the rule would not meet Art. 6(1).
#guard !({ austria with discretion := false } : FineRule).compatible

/-! ## Reporting and evaluation -/

#guard annualReportDeadline 2026 == ⟨2027, 3, 15⟩
#guard evaluationAdopted.toDays - evaluationDeadline.toDays == 30

/-! ## Regulation 2026/697 -/

#guard entryIntoForceDate == ⟨2026, 4, 9⟩
#guard !applies ⟨2026, 12, 10⟩
#guard applies ⟨2027, 9, 10⟩
-- Delegation as printed (from 9 March 2026) and as likely intended (from entry into force).
#guard delegationEnd delegationStartAsPrinted == ⟨2031, 3, 9⟩
#guard delegationReportDue delegationStartAsPrinted == ⟨2030, 6, 9⟩
#guard extensionObjectionLimit delegationStartAsPrinted == ⟨2030, 12, 9⟩
#guard delegationEnd entryIntoForceDate == ⟨2031, 4, 9⟩
#guard objectionPeriodEnd ⟨2028, 1, 15⟩ true == ⟨2028, 5, 15⟩
-- The Commission report (11 September 2031) falls four years and a day after application.
#guard commissionReportDeadline == (applicationDate.addMonths 48).addDays 1

/-! ### Cross-border dimension -/

def esFr : Relation := ⟨some "ES", some "FR"⟩
def itFr : Relation := ⟨some "IT", some "FR"⟩
#guard esFr.crossBorder
#guard !(Relation.mk (some "FR") (some "FR")).crossBorder
-- A French retail alliance imposing the same fees on Spanish and Italian suppliers: three
-- Member States, widespread.
#guard widespread [esFr, itFr]
#guard !widespread [esFr, ⟨some "ES", some "FR"⟩]
#guard mustLaunchCoordinatedAction true [esFr, itFr]
#guard coordinator none "FR" == "FR"
#guard coordinator (some "ES") "FR" == "ES"

/-! ### Mutual assistance -/

-- A request for information sent on Friday 1 October 2027: 90 days end on Thursday
-- 30 December 2027; with the agreed extension, 120 days end on Saturday 29 January 2028,
-- carried over to Monday 31 January 2028 (Reg. 1182/71 Art. 3(4)).
#guard informationDeadline [] ⟨2027, 10, 1⟩ false == day 2027 12 30
#guard informationDeadline [] ⟨2027, 10, 1⟩ true == day 2028 1 31
-- With 30 December 2027 a public holiday of the requested authority, the period ends on
-- Friday 31 December 2027.
#guard informationDeadline [⟨2027, 12, 30⟩] ⟨2027, 10, 1⟩ false == day 2027 12 31
-- Art. 11: a decision adopted on 15 November 2027 must be notified by 15 December 2027.
#guard notificationDeadline [] ⟨2027, 11, 15⟩ == day 2027 12 15
-- Art. 9: only final decisions, only if assets at home are insufficient.
#guard enforcementRequestAdmissible true true
#guard !enforcementRequestAdmissible false true
#guard !enforcementRequestAdmissible true false
-- Art. 13 refusals.
#guard mayRefuse .investigation [.confidentialityNotEnsured] true
#guard !mayRefuse .investigation [.confidentialityNotEnsured] false
#guard mayRefuse .enforcement [.notEnforceableNationally] true
#guard !mayRefuse .information [.administrativeInRequestedMS] true
#guard mayRefuse .information [.judicialInApplicantMS] false
#guard mayRefuse .voluntaryInvest [] false && !reasonsRequired .voluntaryInvest
-- Art. 16: equal 14-day sector periods in both Member States (hypothetical).
#guard art16ShortNoticeAvailable (some 14) (some 14)
#guard !art16ShortNoticeAvailable (some 14) (some 21)
#guard !art16ShortNoticeAvailable (some 30) (some 30)
-- Art. 10 costs: EUR 12 000 of costs, EUR 10 000 of fines collected.
#guard art9CostSplit 12000 10000 true == (10000, 2000)
#guard art9CostSplit 12000 10000 false == (10000, 0)
#guard art9CostSplit 8000 10000 true == (8000, 0)
#guard additionalCostsClaimable .information 3000 true == 3000
#guard supplierFee == 0
-- Languages.
#guard requestLanguage none "pl" == "pl" && replyLanguage none "pt" == "pt"
#guard requestLanguage (some "en") "pl" == "en"

/-! ### Coordinated action and third-country operators -/

#guard mayRefuseParticipation [.notOccurredInMS]
#guard !mayRefuseParticipation []
#guard actionCeases ["FR", "ES", "IT"] (fun _ => true) false
#guard !actionCeases ["FR", "ES", "IT"] (fun m => m != "IT") false
#guard actionCeases ["FR", "ES", "IT"] (fun _ => false) true
-- A buyer established in Switzerland sourcing from Spain, Italy and Poland.
#guard thirdCountryAlertAvailable [⟨some "ES", none⟩, ⟨some "IT", none⟩, ⟨some "PL", none⟩]
#guard !thirdCountryAlertAvailable [⟨some "ES", none⟩, ⟨some "IT", none⟩]
#guard mayRequireContactPerson true true true
#guard !mayRequireContactPerson false true true
#guard mustAlertMissingContact true false

end EuLaw.Competition.UnfairTradingPracticesTests
