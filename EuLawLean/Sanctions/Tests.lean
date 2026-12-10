import EuLawLean.Sanctions.AssetFreeze

/-!
# Regulation (EU) No 269/2014: tests

Stylised corporate structures. Every name is fictional: the listed persons are the generic
placeholders "Listed Person A" and "Listed Person B", the companies are invented. Shares are in
basis points (10 000 = 100 %).
-/

namespace EuLaw.Sanctions.Tests

open EuLaw.Time EuLaw.Sanctions.Ownership EuLaw.Sanctions.Reg269

/-! ## Persons -/

/-- Placeholder for a person listed in Annex I. -/
def listedA : Nat := 1
/-- Placeholder for a second person listed in Annex I. -/
def listedB : Nat := 2
/-- An unlisted individual (fictional). -/
def investorC : Nat := 3
def alderTrading : Nat := 11
def birchHoldings : Nat := 12
def cedarLogistics : Nat := 13
def duneShipping : Nat := 14
def elmCapital : Nat := 15
def firProperties : Nat := 16
def groveMedia : Nat := 17
def heathPrinting : Nat := 18
def ivyEnergy : Nat := 19
def junoRetail : Nat := 20

def isListed (x : Nat) : Bool := x == listedA || x == listedB

/-- The structure:
* Alder Trading: Listed Person A 30 %, Listed Person B 25 %, Investor C 45 % (aggregation).
* Birch Holdings: A 60 %; Birch holds 60 % of Cedar Logistics (chain, look-through 36 %).
* Dune Shipping: A 40 %, Birch 10 %, C 50 % (aggregation through a frozen subsidiary).
* Elm Capital: A 49 %, C 51 %; Elm holds 100 % of Fir Properties (no ownership anywhere).
* Grove Media: A 10 %, but A may appoint the majority of its board (Art. 1(j)(i));
  Grove holds 60 % of Heath Printing.
* Ivy Energy: B 5 %, with a guarantee of its liabilities by B (Art. 1(j)(viii)) whose
  presumption of control has been rebutted.
* Juno Retail: A 30 %, B 1 999 basis points (49.99 % together). -/
def net : Network where
  listed := isListed
  holdings :=
    [ ⟨listedA, alderTrading, 3000⟩, ⟨listedB, alderTrading, 2500⟩,
      ⟨investorC, alderTrading, 4500⟩,
      ⟨listedA, birchHoldings, 6000⟩, ⟨birchHoldings, cedarLogistics, 6000⟩,
      ⟨listedA, duneShipping, 4000⟩, ⟨birchHoldings, duneShipping, 1000⟩,
      ⟨investorC, duneShipping, 5000⟩,
      ⟨listedA, elmCapital, 4900⟩, ⟨investorC, elmCapital, 5100⟩,
      ⟨elmCapital, firProperties, 10000⟩,
      ⟨listedA, groveMedia, 1000⟩, ⟨groveMedia, heathPrinting, 6000⟩,
      ⟨listedB, ivyEnergy, 500⟩,
      ⟨listedA, junoRetail, 3000⟩, ⟨listedB, junoRetail, 1999⟩ ]
  controls :=
    [ ⟨listedA, groveMedia, .appointRemoveMajority, false⟩,
      ⟨listedB, ivyEnergy, .liabilitySharing, true⟩ ]

-- Listed persons are frozen (Art. 2(1)).
#guard frozen net listedA
#guard !frozen net investorC
-- Aggregation: 30 % + 25 % = 55 %, although no single listed person reaches 50 %.
#guard frozen net alderTrading
#guard !singleOwner net alderTrading
-- 49.99 % together is not enough.
#guard !frozen net junoRetail
-- Chain: A owns Birch, Birch owns Cedar; A's look-through interest is 36 %.
#guard frozen net birchHoldings
#guard frozen net cedarLogistics
#guard 6000 * 6000 / 10000 = 3600
-- Aggregation through a frozen subsidiary: 40 % (A) + 10 % (Birch) = 50 %.
#guard frozen net duneShipping
-- No ownership at 49 %, and none downstream.
#guard !frozen net elmCapital
#guard !frozen net firProperties
-- Control by board appointment, then ownership by the controlled company.
#guard frozen net groveMedia
#guard frozen net heathPrinting
-- Rebutted presumption of control.
#guard !frozen net ivyEnergy

-- One more share of Juno Retail for B (1 basis point) reaches 50 % exactly.
#guard frozen { net with holdings := ⟨listedB, junoRetail, 1⟩ :: net.holdings } junoRetail

-- Listing Investor C freezes Elm Capital (C 51 %) and therefore Fir Properties.
#guard frozen { net with listed := fun x => x == investorC || isListed x } firProperties

-- Making available (Art. 2(2)).
#guard makingAvailableProhibited net listedA
#guard makingAvailableProhibited net cedarLogistics
#guard !makingAvailableProhibited net cedarLogistics (noBenefit := true)
#guard makingAvailableProhibited net listedB (noBenefit := true)
#guard !makingAvailableProhibited net elmCapital

/-- A long chain: A owns E1, E1 owns E2, ..., E4 owns E5; every link 100 %. -/
def chain : Network where
  listed := (· == listedA)
  holdings := [⟨104, 105, 10000⟩, ⟨103, 104, 10000⟩, ⟨102, 103, 10000⟩, ⟨101, 102, 10000⟩,
    ⟨listedA, 101, 10000⟩]

#guard frozen chain 105
#guard (List.range 5).all (fun i => reach chain (i + 1) (101 + i))
#guard !reach chain 4 105

/-! ## Listing criteria and duration -/

#guard eligible .responsible .natural true false
#guard !eligible .responsible .legal true false
#guard eligible .responsible .legal true true
#guard eligible .militaryIndustrial .legal true false
#guard !eligible .itSector .natural true false

/-- A fictional entry listed on 23 February 2022. -/
def entry : Listing := { listedOn := ⟨2022, 2, 23⟩ }

#guard entry.activeOn ⟨2026, 12, 10⟩
#guard entry.activeOn ⟨2029, 9, 22⟩
#guard !entry.activeOn ⟨2029, 9, 23⟩
-- Under the former six-month renewal, the entry would have lapsed after 15 September 2026.
#guard !entry.activeOn ⟨2026, 9, 16⟩ previousApplicationEnd
#guard !({ entry with delistedOn := some ⟨2026, 9, 22⟩ } : Listing).activeOn ⟨2026, 12, 10⟩
-- Art. 14(4): after the review of 22 September 2026, the next is due by 22 September 2027.
#guard nextReviewDue ⟨2026, 9, 22⟩ = ⟨2027, 9, 22⟩

/-! ## Derogations -/

def listing : Date := ⟨2026, 10, 12⟩

#guard permitted { ground := .basicNeeds, listedOn := listing, authorised := true }
#guard !permitted { ground := .basicNeeds, listedOn := listing }
#guard !permitted {
    ground := .legalFees, listedOn := listing, authorised := true,
    purposeShown := false }
-- Art. 7: crediting a frozen account needs no authorisation, if the credit is frozen.
#guard permitted { ground := .crediting, listedOn := listing }
#guard !permitted { ground := .crediting, listedOn := listing, proceedsFrozen := false }
-- Art. 5: arbitral award before listing, yes; after listing, no; Union judgment after, yes.
#guard permitted {
    ground := .priorDecision, listedOn := listing, authorised := true,
    decision := some ⟨.arbitral, ⟨2025, 6, 1⟩⟩ }
#guard !permitted {
    ground := .priorDecision, listedOn := listing, authorised := true,
    decision := some ⟨.arbitral, ⟨2026, 11, 1⟩⟩ }
#guard permitted {
    ground := .priorDecision, listedOn := listing, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2026, 11, 1⟩⟩ }
#guard !permitted {
    ground := .priorDecision, listedOn := listing, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2026, 11, 1⟩⟩, benefitsListed := true }
-- Art. 5c: costs of an arbitration initiated by the listed person, awarded after listing.
#guard permitted {
    ground := .arbitrationCosts, listedOn := listing, authorised := true,
    decision := some ⟨.arbitral, ⟨2026, 11, 1⟩⟩, initiatedByListed := true }
#guard !permitted {
    ground := .arbitrationCosts, listedOn := listing, authorised := true,
    decision := some ⟨.arbitral, ⟨2026, 11, 1⟩⟩, initiatedByListed := false }
-- Art. 6: contract of 1 March 2026, before listing; a contract of 12 October 2026 is too late.
#guard permitted {
    ground := .priorContract, listedOn := listing, authorised := true,
    contractOn := some ⟨2026, 3, 1⟩ }
#guard !permitted {
    ground := .priorContract, listedOn := listing, authorised := true,
    contractOn := some listing }
-- Art. 4(1)(d): notified 1 December 2026; authorised on 15 December (14 days) or 14 December.
#guard permitted {
    ground := .extraordinaryExpenses, listedOn := listing, authorised := true,
    notifiedOn := some ⟨2026, 12, 1⟩, authorisedOn := some ⟨2026, 12, 15⟩ }
#guard !permitted {
    ground := .extraordinaryExpenses, listedOn := listing, authorised := true,
    notifiedOn := some ⟨2026, 12, 1⟩, authorisedOn := some ⟨2026, 12, 14⟩ }

/-! ## Periods -/

/-- Fictional national holidays around the end of 2026. -/
def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

-- Art. 2a(3): request received Thursday 10 December 2026; 5 working days end Thursday
-- 17 December.
#guard silenceEnd holidays ⟨2026, 12, 10⟩ = (⟨2026, 12, 17⟩ : Date).toDays
#guard !deemedGranted holidays ⟨2026, 12, 10⟩ (some ⟨2026, 12, 17⟩)
#guard deemedGranted holidays ⟨2026, 12, 10⟩ (some ⟨2026, 12, 18⟩)
#guard deemedGranted holidays ⟨2026, 12, 10⟩ none
-- Over Christmas: received Monday 21 December; 22, 23, 24, 28, 29 December.
#guard silenceEnd holidays ⟨2026, 12, 21⟩ = (⟨2026, 12, 29⟩ : Date).toDays

-- Art. 8(1): information acquired 10 December 2026, report by Thursday 24 December.
#guard operatorReportDeadline holidays ⟨2026, 12, 10⟩ = (⟨2026, 12, 24⟩ : Date).toDays
-- Art. 9(2)(a): listed 12 October 2026: 6 weeks, Monday 23 November 2026.
#guard listedReportDeadline [] listing = (⟨2026, 11, 23⟩ : Date).toDays
-- Listed 24 February 2022: 6 weeks end 7 April 2022, but 31 August 2022 is later.
#guard listedReportDeadline [] ⟨2022, 2, 24⟩ = (⟨2022, 8, 31⟩ : Date).toDays
-- Art. 9(3): no report by 10 December 2026 after a listing on 12 October 2026.
#guard failureToReport [] listing none ⟨2026, 12, 10⟩
#guard !failureToReport [] listing (some ⟨2026, 11, 20⟩) ⟨2026, 12, 10⟩

/-! ## Circumvention, liability, scope -/

#guard circumvents { objectOrEffect := true, acceptsPossibility := true }
#guard !circumvents { objectOrEffect := true }
#guard !circumvents { objectOrEffect := false, intentional := true }
#guard liableForFreezing true true
#guard !liableForFreezing true false
#guard liableForAction false true
#guard applies { memberStateNational := true }
#guard applies { businessInUnion := true }

end EuLaw.Sanctions.Tests
