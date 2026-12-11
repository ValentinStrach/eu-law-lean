import EuLawLean.Finance.Prospectus

/-!
# Tests for the Prospectus Regulation module (Regulation (EU) 2017/1129, consolidated 5 June 2026)

Realistic cases: the transitional regime of Art. 48a, qualified investors, private placements
to fewer than 150 persons per Member State, wholesale bonds, a rights issue of a listed company
under the 30 % exemption, a seasoned issuer on an SME growth market, a crowdfunding-size offer
under the Union and national thresholds, a bank's retail bond programme, takeover and merger
exemptions, admission exemptions with conversion shares, summary lengths, the EU Follow-on and
EU Growth issuance prospectuses, approval and supplement deadlines around Christmas, the right of
withdrawal and the validity of a prospectus.
-/

namespace EuLaw.Finance.Prospectus.Tests

open EuLaw.Time EuLaw.Finance.Prospectus

/-- Helper for the tests: EUR million, in cents (Art. 3(2)). -/
def mio (n : Nat) : Nat := eur (n * 1000000)

/-! ## Transitional regime (Art. 48a) -/

-- A standard prospectus approved on 20 May 2026 stays under the version then in force.
#guard governingRegime .standard ⟨2026, 5, 20⟩ == .versionInForceOn ⟨2026, 5, 20⟩
-- Approved on 4 June 2026, the last day of the transition: still the former version.
#guard governingRegime .standard ⟨2026, 6, 4⟩ == .versionInForceOn ⟨2026, 6, 4⟩
-- Approved on 5 June 2026: the current version.
#guard governingRegime .followOn ⟨2026, 6, 5⟩ == .current
-- A prospectus under the former Art. 14 approved on 10 February 2026.
#guard governingRegime .formerArt14 ⟨2026, 2, 10⟩ == .formerArt14
-- A prospectus under the former Art. 15 approved on 4 March 2026 keeps that Article.
#guard governingRegime .formerArt15 ⟨2026, 3, 4⟩ == .formerArt15
-- After 4 March 2026 the former Art. 15 is no longer the governing rule.
#guard governingRegime .formerArt15 ⟨2026, 4, 1⟩ == .versionInForceOn ⟨2026, 4, 1⟩

/-! ## Qualified investors (Art. 2(e)) -/

/-- Test fixture (Art. 2(e)): a bank, per se professional and eligible counterparty. -/
def bank : Addressee := ⟨⟨true, false, false⟩, ⟨true, false, false, false⟩⟩
/-- Test fixture (Art. 2(e)): a retail investor. -/
def retail : Addressee := ⟨⟨false, false, false⟩, ⟨false, false, false, false⟩⟩
/-- Test fixture (Art. 2(e)): a large company that opted down to retail treatment. -/
def optedDown : Addressee := ⟨⟨true, true, false⟩, ⟨false, false, false, false⟩⟩
/-- Test fixture (Art. 2(e)): a wealthy individual treated as professional on request. -/
def optedUp : Addressee := ⟨⟨false, false, true⟩, ⟨false, false, false, false⟩⟩

#guard bank.qualified
#guard !retail.qualified
#guard !optedDown.qualified
#guard optedUp.qualified
-- A placement with 149 retail investors and one bank in Germany: 149 counted.
#guard nonQualifiedCount (List.replicate 149 retail ++ [bank]) == 149

/-! ## Exemptions for offers to the public (Art. 1(4)) -/

/-- Test fixture (Art. 1(4)(a)): EUR 300 million bond placed with institutional investors. -/
def institutionalBond : Offer := { claims := [.qualifiedOnly [bank, optedUp]], aggregate := mio 300 }
/-- Test fixture (Art. 1(4)(a)): the same book with an opted-down company. -/
def mixedBook : Offer := { claims := [.qualifiedOnly [bank, optedDown]], aggregate := mio 300 }
/-- Test fixture (Art. 1(4)(b)): 149 in Germany, 149 in France, 40 in Austria. -/
def privatePlacement : Offer := { claims := [.fewerThan150 [149, 149, 40]], aggregate := mio 30 }
/-- Test fixture (Art. 1(4)(b)): 150 retail investors in one Member State. -/
def widePlacement : Offer := { claims := [.fewerThan150 [150, 10]], aggregate := mio 30 }

-- Bond placement with institutional investors only.
#guard !offerProspectusRequired .union12m institutionalBond
-- An opted-down company in the book defeats point (a).
#guard offerProspectusRequired .union12m mixedBook
-- Private placement (point (b)).
#guard !offerProspectusRequired .union12m privatePlacement
-- 150 retail investors in one Member State: point (b) fails.
#guard offerProspectusRequired .union12m widePlacement
-- Wholesale bonds of EUR 100 000 per unit (point (c)); EUR 99 999 is not enough.
#guard (OfferExemption.denomination (eur 100000)).applies
#guard !(OfferExemption.denomination (eur 99999)).applies
-- Each investor pays at least EUR 100 000 (point (d)); one ticket of EUR 50 000 defeats it.
#guard (OfferExemption.consideration [eur 100000, eur 250000]).applies
#guard !(OfferExemption.consideration [eur 100000, eur 50000]).applies

/-- Test fixture (Art. 1(4)(da)): a compliant Annex IX document of nine sides. -/
def annexIX : AnnexIXDocument := ⟨true, true, 9⟩
/-- Test fixture (Art. 1(4)(da)): a listed company issues 25 million new shares, 100 million
    already admitted. -/
def rightsIssue : FungibleOffer := ⟨.regulated, true, 25000000, 100000000, false, annexIX⟩

#guard rightsIssue.ok
-- 30 million new shares: exactly 30 %, not "less than 30 %".
#guard !({ rightsIssue with newOver12Months := 30000000 }).ok
-- The issuer is in restructuring: no exemption.
#guard !({ rightsIssue with restructuringOrInsolvency := true }).ok
-- The Annex IX document runs to 12 sides: no exemption.
#guard !({ rightsIssue with document := ⟨true, true, 12⟩ }).ok
-- An MTF other than an SME growth market does not qualify.
#guard !({ rightsIssue with market := .otherMTF }).ok

/-- Test fixture (Art. 1(4)(db)): shares on an SME growth market for two years. -/
def seasonedSmeGm : SeasonedIssue := ⟨.smeGrowth, true, 24, false, false, annexIX⟩

#guard (OfferExemption.seasoned seasonedSmeGm).applies
-- 17 months of admission are not enough.
#guard !(OfferExemption.seasoned { seasonedSmeGm with monthsContinuouslyAdmitted := 17 }).applies
-- New shares issued for a merger: excluded from point (db).
#guard !(OfferExemption.seasoned { seasonedSmeGm with takeoverMergerDivision := true }).applies
-- For admission to a regulated market (Art. 1(5)(ba)) the seasoning must be on a regulated market.
#guard !seasonedSmeGm.ok true
#guard ({ seasonedSmeGm with market := .regulated }).ok true

-- Takeover by exchange offer of equity fungible with listed shares (Art. 1(6a)(a)).
#guard (OfferExemption.takeover ⟨true, true, true, false, false⟩).applies
-- Reverse acquisition, rescued only by prior approval of the takeover authority (Art. 1(6a)(b)).
#guard !(OfferExemption.takeover ⟨true, true, true, true, false⟩).applies
#guard (OfferExemption.takeover ⟨true, true, true, true, true⟩).applies
-- Bonds offered in exchange: the exemption is for equity securities only.
#guard !(OfferExemption.takeover ⟨true, false, true, false, true⟩).applies
-- Merger with a listed acquirer (Art. 1(6b)(a)); reverse acquisition excluded.
#guard (OfferExemption.merger ⟨true, true, false, true, false⟩).applies
#guard !(OfferExemption.merger ⟨true, true, true, true, false⟩).applies

/-! ## Small offers (Art. 3(2), (2a) and (2c)) -/

/-- Test fixture (Art. 3(2c)): offers of a start-up over the last 12 months. -/
def startUpPriors : List PriorOffer :=
  [ ⟨mio 3, true, false, false, true⟩,   -- EUR 3 million, Art. 3(2) offer: counted
    ⟨mio 20, true, true, false, false⟩,  -- EUR 20 million with a prospectus: not counted
    ⟨mio 2, true, false, true, false⟩,   -- EUR 2 million to qualified investors: not counted
    ⟨mio 6, false, false, false, true⟩ ] -- EUR 6 million 14 months ago: not counted

#guard art3Aggregate (mio 4) startUpPriors == mio 7
-- Under the Union threshold of EUR 12 million: no prospectus.
#guard !offerProspectusRequired .union12m { aggregate := art3Aggregate (mio 4) startUpPriors }
-- In a Member State that chose EUR 5 million: prospectus required.
#guard offerProspectusRequired .national5m { aggregate := art3Aggregate (mio 4) startUpPriors }
-- A passported offer (Art. 25 notification) cannot use Art. 3(2).
#guard offerProspectusRequired .union12m { notifiedArt25 := true, aggregate := mio 1 }
-- EUR 11 999 999.99 is below the threshold.
#guard !offerProspectusRequired .union12m { aggregate := mio 12 - 1 }
-- Art. 1(2)(b): government bonds are outside the Regulation.
#guard !offerProspectusRequired .union12m { excluded := some .publicNonEquity, aggregate := mio 500 }

/-! ## Credit institutions (Art. 1(4)(j)) -/

/-- Test fixture (Art. 1(4), third subparagraph): a bank's earlier retail bond issues. -/
def bankPriors : List PriorOffer :=
  [ ⟨mio 80, true, false, false, false⟩, ⟨mio 10, true, false, false, true⟩ ]

-- The Art. 3(2) offer of EUR 10 million is left out for point (j).
#guard narrowAggregate (mio 50) bankPriors == mio 130
#guard art3Aggregate (mio 50) bankPriors == mio 140
#guard (OfferExemption.creditInstitution ⟨true, narrowAggregate (mio 50) bankPriors, false, false⟩).applies
-- At EUR 150 million the exemption is lost; subordinated notes never qualify.
#guard !(OfferExemption.creditInstitution ⟨true, mio 150, false, false⟩).applies
#guard !(OfferExemption.creditInstitution ⟨true, mio 20, true, false⟩).applies

/-! ## Admission to a regulated market (Arts. 1(5), 1(6) and 3(3)) -/

-- 29 % fungible shares: exempt; 30 %: prospectus.
#guard !admissionProspectusRequired ⟨none, [.fungibleBelow30 29 100], 29, 100⟩
#guard admissionProspectusRequired ⟨none, [.fungibleBelow30 30 100], 30, 100⟩
-- Conversion of AT1 into CET1 on a trigger event, 60 %: the cap does not apply.
#guard !admissionProspectusRequired ⟨none, [.conversionShares 60 100 (some .cet1FromAT1Trigger)], 60, 100⟩
-- Convertible issued in March 2018 without a prospectus: 35 % is too much.
#guard admissionProspectusRequired ⟨none, [.conversionShares 35 100 (some (.issuedOn ⟨2018, 3, 1⟩))], 35, 100⟩
/-- Test fixture (Art. 1(6)): points (a) and (b) combined at exactly 30 %. -/
def combined30 : Admission :=
  { claims := [.fungibleBelow30 15 100, .conversionShares 15 100 none],
    combinedOver12Months := 30, sameClassAdmitted := 100 }
/-- Test fixture (Art. 1(6)): points (a) and (b) combined at 31 %. -/
def combined31 : Admission :=
  { claims := [.fungibleBelow30 16 100, .conversionShares 15 100 none],
    combinedOver12Months := 31, sameClassAdmitted := 100 }
/-- Test fixture (Art. 1(5)(c)): the same with a resolution conversion. -/
def combined31Resolution : Admission :=
  { combined31 with claims := combined31.claims ++ [.resolutionConversion] }

-- Combined at exactly 30 %: allowed (only "more than 30 %" is barred).
#guard !admissionProspectusRequired combined30
-- Combined at 31 %: barred, unless another ground applies (resolution conversion).
#guard admissionProspectusRequired combined31
#guard !admissionProspectusRequired combined31Resolution
-- The EUR 30 million private placement exempt under Art. 1(4) still needs a prospectus to list
-- on a regulated market.
#guard !offerProspectusRequired .union12m privatePlacement
#guard admissionProspectusRequired ⟨none, [], 0, 1000000⟩

/-! ## Summary (Art. 7) -/

#guard summaryMaxSides ⟨false, false, 0, 0⟩ == 7
-- Key information document substitution: ten sides.
#guard summaryMaxSides ⟨false, true, 0, 0⟩ == 10
-- One summary for three certificates (two additional) without a key information document: nine.
#guard summaryMaxSides ⟨false, false, 2, 0⟩ == 9
-- The same with a key information document: 7 + 3 + 3 x 2 = 16.
#guard summaryMaxSides ⟨false, true, 2, 0⟩ == 16
-- Two guarantors: two more sides.
#guard summaryMaxSides ⟨false, false, 0, 2⟩ == 9
-- EU Follow-on summary with one guarantor: eight sides.
#guard summaryMaxSides ⟨true, true, 2, 1⟩ == 8
-- Wholesale bonds admitted to a regulated market: no summary required (Art. 7(1)).
#guard !summaryRequired true false (eur 100000)
#guard summaryRequired true false (eur 1000)
#guard summaryRequired false true (eur 100000)

/-! ## EU Follow-on and EU Growth issuance prospectuses (Arts. 14a and 15a) -/

-- Listed issuer for two years making a rights offer: point (a).
#guard followOnBasis ⟨.issuer, .offer, 24, 0, false, false, false⟩ == some .a
-- SME growth market issuer for 20 months making an offer: point (b).
#guard followOnBasis ⟨.issuer, .offer, 0, 20, false, false, false⟩ == some .b
-- Moving from the SME growth market to a regulated market after 18 months: point (c).
#guard followOnBasis ⟨.issuer, .rmAdmission, 0, 18, true, false, true⟩ == some .c
-- Listed for only 12 months: not available.
#guard followOnBasis ⟨.issuer, .offer, 12, 0, false, false, false⟩ == none
-- A bond-only issuer seeking admission of shares to a regulated market: excluded.
#guard followOnBasis ⟨.issuer, .rmAdmission, 36, 0, false, true, true⟩ == none
-- An offeror selling a block of shares listed for three years: point (d).
#guard followOnBasis ⟨.offeror, .offer, 36, 0, false, false, false⟩ == some .d
-- Point (c) never has the seven-day time limit.
#guard !shortFollowOnOf (some .c) true
#guard shortFollowOnOf (some .a) true

/-- Test fixture (Art. 2(f)): 200 employees, EUR 50 million balance sheet, EUR 40 million
    turnover. -/
def midCap : CompanyFigures := ⟨200, mio 50, mio 40⟩

#guard midCap.smeCriteria == 2
#guard isSME midCap false
#guard !isSME ⟨300, mio 50, mio 40⟩ false
-- A non-SME raising EUR 40 million, not on an MTF, 450 employees: EU Growth issuance prospectus.
#guard growthEligible ⟨.issuer, false, false, false, mio 40, false, 450⟩
-- With 600 employees, or with shares on an MTF, it is not.
#guard !growthEligible ⟨.issuer, false, false, false, mio 40, false, 600⟩
#guard !growthEligible ⟨.issuer, false, false, false, mio 40, true, 450⟩
-- An SME with shares on a regulated market is excluded.
#guard !growthEligible ⟨.issuer, true, true, false, mio 5, false, 50⟩

/-! ## Approval, supplements and withdrawal (Arts. 20 and 23) -/

/-- Test fixture (Art. 20(2)): standard submission. -/
def standardSub : Submission := ⟨false, true, false, false⟩
/-- Test fixture (Art. 20(3)): IPO of a first-time issuer, initial submission. -/
def ipoSub : Submission := ⟨true, true, false, false⟩

#guard approvalWorkingDays standardSub == 10
#guard approvalWorkingDays ipoSub == 20
#guard approvalWorkingDays { ipoSub with initial := false } == 10
#guard approvalWorkingDays ⟨false, true, true, false⟩ == 5
#guard approvalWorkingDays ⟨false, true, false, true⟩ == 7

-- Draft submitted on Tuesday 1 September 2026: decision by Tuesday 15 September.
#guard Date.ofDays (approvalDeadline [] ⟨2026, 9, 1⟩ standardSub) == ⟨2026, 9, 15⟩
-- IPO draft submitted the same day: Tuesday 29 September.
#guard Date.ofDays (approvalDeadline [] ⟨2026, 9, 1⟩ ipoSub) == ⟨2026, 9, 29⟩
-- A supplement submitted that day: Tuesday 8 September.
#guard Date.ofDays (supplementDeadline [] ⟨2026, 9, 1⟩) == ⟨2026, 9, 8⟩

/-- Test fixture: public holidays of a competent authority at the end of 2026. -/
def yearEnd : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

-- Submitted on Friday 18 December 2026: decision by Thursday 7 January 2027.
#guard Date.ofDays (approvalDeadline yearEnd ⟨2026, 12, 18⟩ standardSub) == ⟨2027, 1, 7⟩
-- A supplement submitted the same day: Tuesday 29 December.
#guard Date.ofDays (supplementDeadline yearEnd ⟨2026, 12, 18⟩) == ⟨2026, 12, 29⟩
#guard supplementDeadline yearEnd ⟨2026, 12, 18⟩ ≤ approvalDeadline yearEnd ⟨2026, 12, 18⟩ ipoSub
-- Supplement published on Friday 9 October 2026: withdrawal until Wednesday 14 October,
-- intermediaries contact investors by Monday 12 October.
#guard Date.ofDays (withdrawalDeadline [] ⟨2026, 10, 9⟩ 0) == ⟨2026, 10, 14⟩
#guard Date.ofDays (intermediaryContactDeadline [] ⟨2026, 10, 9⟩) == ⟨2026, 10, 12⟩
-- Published on Tuesday 22 December 2026: withdrawal until Tuesday 29 December.
#guard Date.ofDays (withdrawalDeadline yearEnd ⟨2026, 12, 22⟩ 0) == ⟨2026, 12, 29⟩
-- ESMA is told of an approval notified on Friday 9 October by Monday 12 October.
#guard Date.ofDays (esmaNotificationDeadline [] ⟨2026, 10, 9⟩) == ⟨2026, 10, 12⟩
-- Frequent issuer: notice on 1 September allows submission on 8 September, not on 7 September.
#guard priorNoticeTimely [] ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩
#guard !priorNoticeTimely [] ⟨2026, 9, 1⟩ ⟨2026, 9, 7⟩
-- New factor on 2 October, offer closing on 9 October, trading from 14 October.
#guard supplementRequired ⟨2026, 9, 15⟩ ⟨2026, 10, 9⟩ ⟨2026, 10, 14⟩ ⟨2026, 10, 2⟩
#guard supplementRequired ⟨2026, 9, 15⟩ ⟨2026, 10, 9⟩ ⟨2026, 10, 14⟩ ⟨2026, 10, 12⟩
#guard !supplementRequired ⟨2026, 9, 15⟩ ⟨2026, 10, 9⟩ ⟨2026, 10, 14⟩ ⟨2026, 10, 15⟩
-- Withdrawal right: factor before closing and delivery.
#guard withdrawalRight true ⟨2026, 10, 2⟩ ⟨2026, 10, 9⟩ ⟨2026, 10, 14⟩
#guard !withdrawalRight true ⟨2026, 10, 12⟩ ⟨2026, 10, 9⟩ ⟨2026, 10, 14⟩

/-! ## Publication and validity (Arts. 12 and 21) -/

-- IPO prospectus published on Monday 5 October 2026: the offer may end on Thursday 8 October.
#guard ipoAvailabilityTimely [] ⟨2026, 10, 5⟩ ⟨2026, 10, 8⟩
#guard !ipoAvailabilityTimely [] ⟨2026, 10, 5⟩ ⟨2026, 10, 7⟩
#guard availableUntil ⟨2026, 7, 15⟩ == ⟨2036, 7, 15⟩
-- Approved on 15 July 2026: valid until 15 July 2027 inclusive.
#guard validityEnd ⟨2026, 7, 15⟩ == ⟨2027, 7, 15⟩
#guard prospectusValidOn ⟨2026, 7, 15⟩ ⟨2027, 7, 15⟩ true
#guard !prospectusValidOn ⟨2026, 7, 15⟩ ⟨2027, 7, 16⟩ true
#guard !prospectusValidOn ⟨2026, 7, 15⟩ ⟨2026, 11, 2⟩ false

end EuLaw.Finance.Prospectus.Tests
