import EuLawLean.Company.TakeoverBids

/-!
# Directive 2004/25/EC: tests

Fictitious bids run through `EuLaw.Company.TakeoverBids`: competence for companies listed at
home, abroad and simultaneously in two States; mandatory bids under different national control
thresholds; the equitable price and the increase for purchases during the offer; acceptance
periods; breakthrough and the optional arrangements; squeeze-out and sell-out. National choices
(thresholds, reference periods, options) are assumptions of the tests, not the law of a
particular Member State.
-/

namespace EuLaw.Company.TakeoverBidsTests

open EuLaw.Time EuLaw.Company.TakeoverBids

-- Dates (Arts. 4(2)(c), 16a, 20 to 22)
#guard entryIntoForce == ⟨2004, 5, 20⟩
#guard transitionalAgreementDeadline == ⟨2006, 6, 17⟩
#guard reviewDate == ⟨2011, 5, 20⟩
#guard esapRequired ⟨2029, 12, 31⟩ .offerDocument == false
#guard esapRequired ⟨2030, 1, 10⟩ .offerDocument == true
#guard EsapItem.priceAdjustment.submittedByCompany == false

-- Companies (Art. 1, Art. 4(2))
def italianSpa : Company :=
  { name := "Pneumatici SpA", registeredOffice := "IT", admissions := [("IT", ⟨1998, 3, 2⟩)] }
def dutchNv : Company :=
  { name := "Holding NV", registeredOffice := "NL",
    admissions := [("DE", ⟨2010, 5, 3⟩), ("FR", ⟨2015, 1, 9⟩)] }
def twinListed : Company :=
  { name := "Twin SE", registeredOffice := "LU",
    admissions := [("BE", ⟨2020, 6, 1⟩), ("FR", ⟨2020, 6, 1⟩)] }
def unlisted : Company := { name := "Private GmbH", registeredOffice := "DE", admissions := [] }
def fund : Company :=
  { name := "Open Fund SICAV", registeredOffice := "LU", admissions := [("LU", ⟨2012, 1, 2⟩)],
    collectiveInvestment := true }

-- Art. 1
#guard italianSpa.inScope
#guard !unlisted.inScope
#guard !fund.inScope

-- Art. 4(2)(a): listed at home
#guard competentState italianSpa none == some "IT"
-- Art. 4(2)(b): listed abroad only, in two States: first admission
#guard competentState dutchNv none == some "DE"
-- Art. 4(2)(e): price follows the authority, control threshold the registered office
#guard applicableState dutchNv none .consideration == some "DE"
#guard applicableState dutchNv none .companyLaw == some "NL"
#guard applicableState dutchNv none .employeeInformation == some "NL"
-- Art. 4(2)(c): simultaneous admission, the company chooses
#guard competence twinListed == some (.companyChooses ["BE", "FR"])
#guard competentState twinListed (some "FR") == some "FR"
#guard competentState twinListed (some "DE") == none
#guard competentState unlisted none == none

-- Art. 2(1)(g)
#guard isMultipleVote 10
#guard !isMultipleVote 1

-- Mandatory bid (Art. 5(1) to (3), Art. 4(5))
def stake : Holding := ⟨2600, 450, 10000⟩
-- 30.5 % reaches a 30 % threshold, not a 33 1/3 % one (3334 bp).
#guard mandatoryBidRequired 3000 ⟨2026, 12, 11⟩ ⟨stake, false, none⟩
#guard !mandatoryBidRequired 3334 ⟨2026, 12, 11⟩ ⟨stake, false, none⟩
-- Control after a voluntary bid for all holdings: no further bid.
#guard !mandatoryBidRequired 3000 ⟨2026, 12, 11⟩ ⟨stake, true, none⟩
-- Bail-in of a bank under the BRRD: no mandatory bid.
#guard !mandatoryBidRequired 3000 ⟨2026, 12, 11⟩ ⟨stake, false, some .brrd⟩
-- CCP resolution: only from 12 August 2022.
#guard mandatoryBidRequired 3000 ⟨2022, 8, 11⟩ ⟨stake, false, some .ccp⟩
#guard !mandatoryBidRequired 3000 ⟨2022, 8, 12⟩ ⟨stake, false, some .ccp⟩

-- Equitable price (Art. 5(4))
def purchases : List Purchase :=
  [ ⟨⟨2026, 2, 10⟩, 1980, 100, true⟩,   -- more than 6 months before the bid
    ⟨⟨2026, 7, 15⟩, 1850, 300, true⟩,
    ⟨⟨2026, 10, 2⟩, 1900, 200, true⟩,
    ⟨⟨2027, 1, 20⟩, 2010, 50, true⟩ ]   -- during the offer
def bidDay : Date := ⟨2026, 11, 2⟩
def closing : Date := ⟨2027, 1, 25⟩
#guard referencePeriodValid 6 && referencePeriodValid 12
#guard !referencePeriodValid 3 && !referencePeriodValid 18
-- Six months: 19.00; twelve months: 19.80.
#guard equitablePrice 6 bidDay purchases == some 1900
#guard equitablePrice 12 bidDay purchases == some 1980
#guard equitablePrice 6 bidDay [] == none
-- An offer at 19.00 must be raised to 20.10 after the purchase during the offer.
#guard !mandatoryPriceOk 6 bidDay closing purchases 1900
#guard mandatoryPriceOk 6 bidDay closing purchases 2010
-- Adjustment (Art. 5(4) second and third subparagraphs; C-206/16: upwards for collusion)
#guard finalEquitablePrice (some 1900) true (some ⟨2100, true, true⟩) == some 2100
#guard finalEquitablePrice (some 1900) false (some ⟨2100, true, true⟩) == some 1900
#guard finalEquitablePrice (some 1900) true (some ⟨2100, true, false⟩) == some 1900

-- Cash alternative (Art. 5(5))
#guard cashVotes 6 bidDay closing purchases == 550
-- 550 of 10 000 votes bought for cash: 5.5 %, cash alternative required.
#guard cashAlternativeRequired true 550 10000 false
#guard !cashAlternativeRequired true 450 10000 false
#guard cashAlternativeRequired false 0 10000 false
#guard !considerationOk .securities false true
#guard considerationOk .securities true true

-- Offer document (Art. 6(3))
#guard !offerDocumentComplete [.terms, .offerorIdentity]
#guard offerDocumentComplete offerItems

-- Acceptance period (Art. 7)
#guard acceptancePeriodValid {} 14 none
#guard !acceptancePeriodValid {} 13 none
#guard !acceptancePeriodValid {} 71 none
#guard !acceptancePeriodValid { extensionAllowed := true } 84 (some 10)
#guard acceptancePeriodValid { specificCaseDerogation := true } 5 none
#guard acceptanceEnd ⟨2026, 11, 16⟩ 70 == ⟨2027, 1, 25⟩

-- Board neutrality (Art. 9)
def info : Date := ⟨2026, 11, 2⟩
def result : Date := ⟨2027, 1, 28⟩
#guard inNeutralityPeriod info none result ⟨2026, 12, 1⟩
#guard !inNeutralityPeriod info none result ⟨2026, 10, 30⟩
#guard inNeutralityPeriod info (some ⟨2026, 10, 20⟩) result ⟨2026, 10, 30⟩
#guard !inNeutralityPeriod info none result result
#guard needsAuthorisation true true .issueShares
#guard !needsAuthorisation true true .seekAlternativeBids
#guard !needsAuthorisation false true .issueShares
#guard needsConfirmation true false false true
#guard !needsConfirmation true true false true
#guard shortNoticeOk ⟨2026, 11, 3⟩ ⟨2026, 11, 17⟩
#guard !shortNoticeOk ⟨2026, 11, 3⟩ ⟨2026, 11, 16⟩

-- Breakthrough (Art. 11)
def lockUp : Restriction := ⟨.contractBetweenHolders, .transfer, ⟨2003, 1, 10⟩, false⟩
def lockUpNew : Restriction := ⟨.contractBetweenHolders, .transfer, ⟨2018, 1, 10⟩, false⟩
def voteCap : Restriction := ⟨.articles, .voting, ⟨1990, 1, 1⟩, false⟩
def compensatedCap : Restriction := ⟨.articles, .voting, ⟨1990, 1, 1⟩, true⟩
def appointRight : Restriction := ⟨.articles, .boardAppointment, ⟨1990, 1, 1⟩, false⟩
def bt80 : Breakthrough := { art11Applies := true, offerorCapital := 80, totalCapital := 100 }
def bt70 : Breakthrough := { art11Applies := true, offerorCapital := 70, totalCapital := 100 }
def btOff : Breakthrough := { art11Applies := false, offerorCapital := 80, totalCapital := 100 }
-- A pre-2004 lock-up survives; a later one does not bind the offeror during acceptance.
#guard !suspended bt80 .acceptancePeriod lockUp
#guard suspended bt80 .acceptancePeriod lockUpNew
#guard suspended bt80 .defensiveMeeting voteCap
#guard !suspended bt80 .defensiveMeeting compensatedCap
#guard suspended bt80 .postBidMeeting appointRight
#guard !suspended bt70 .postBidMeeting appointRight
#guard !suspended btOff .defensiveMeeting voteCap
#guard votesAt bt80 .defensiveMeeting 10 == 1
#guard votesAt bt70 .postBidMeeting 10 == 10
#guard votesAt bt80 .postBidMeeting 10 == 1
#guard votesAt btOff .defensiveMeeting 10 == 10
#guard compensationDue bt80 .acceptancePeriod lockUpNew

-- Optional arrangements (Art. 12)
def optedOut : OptionalArrangements := { msOptOut9 := false, msOptOut11 := true }
def reciprocal : OptionalArrangements :=
  { msOptOut11 := true, companyOptIn11 := true, reciprocity := true,
    reciprocityAuthorisation := some ⟨2026, 5, 20⟩ }
#guard optedOut.applies9 && !optedOut.applies11
#guard reciprocal.applies11
-- The offeror (a company outside the breakthrough regime) triggers reciprocity.
#guard !reciprocal.effective11 false ⟨2026, 11, 2⟩
#guard reciprocal.effective11 true ⟨2026, 11, 2⟩
-- Authorisation older than 18 months: no reciprocity.
#guard reciprocal.effective11 false ⟨2027, 12, 1⟩

-- Conduct of bids (Art. 13)
#guard conductRules.length == 5

-- Squeeze-out and sell-out (Arts. 15, 16)
def rule95 : SqueezeOutRule := ⟨.holding, 9500⟩
def rule90b : SqueezeOutRule := ⟨.acceptance, 9000⟩
#guard rule95.valid && rule90b.valid
#guard !(SqueezeOutRule.valid ⟨.holding, 9600⟩)
#guard !(SqueezeOutRule.valid ⟨.acceptance, 9500⟩)
def after : Position := ⟨9420, 10000, 9420, 10000, 7700, 8200, 7700, 8200⟩
-- 94.2 %: not enough under 95 %, enough under 90 %; acceptances 93.9 % of the bid.
#guard !squeezeOutAvailable rule95 true after
#guard squeezeOutAvailable ⟨.holding, 9000⟩ true after
#guard squeezeOutAvailable rule90b true after
#guard !squeezeOutAvailable rule90b false after
#guard sellOutAvailable rule90b true after
#guard exerciseDeadline ⟨2027, 1, 25⟩ == ⟨2027, 4, 25⟩
#guard exerciseDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩
#guard exercisedInTime ⟨2027, 1, 25⟩ ⟨2027, 4, 25⟩
#guard !exercisedInTime ⟨2027, 1, 25⟩ ⟨2027, 4, 26⟩
#guard presumedFair .voluntary 7700 8200
#guard !presumedFair .voluntary 7300 8200
#guard presumedFair .mandatory 0 8200
#guard fairPriceFormOk .securities .cash false false
#guard !fairPriceFormOk .securities .securities false true
#guard fairPriceFormOk .securities .securities true true
#guard !fairPriceFormOk .cash .securities false false

end EuLaw.Company.TakeoverBidsTests
