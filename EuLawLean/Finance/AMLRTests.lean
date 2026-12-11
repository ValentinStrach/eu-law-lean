import EuLawLean.Finance.AMLR

/-!
# Tests for the AMLR module (Regulation (EU) 2024/1624)

Realistic cases: who is an obliged entity and from when, the gambling, football and ancillary
activity exemptions, CDD triggers for a jeweller, a car dealer, a bank, a crypto exchange and a
casino, enhanced due diligence for high-risk countries, PEPs and very wealthy customers,
beneficial ownership through holding chains, reporting deadlines around Christmas 2027, high-value
goods reports, record retention, bearer shares and the cash payment limit.
-/

namespace EuLaw.Finance.AMLR.Tests

open EuLaw.Time EuLaw.Finance.AMLR

/-! ## Application (Arts. 3 and 90) -/

-- Published 19 June 2024, in force 9 July 2024, applicable from 10 July 2027.
#guard Institutions.OfficialJournal.entryIntoForce published none == ⟨2024, 7, 9⟩
-- A crypto exchange is caught from 10 July 2027, not on 9 July 2027.
#guard appliesTo ⟨2027, 7, 10⟩ (.financialInstitution .casp)
#guard !appliesTo ⟨2027, 7, 9⟩ (.financialInstitution .casp)
-- A Bundesliga club selling a player in August 2028: not yet; in August 2029: yes.
#guard !appliesTo ⟨2028, 8, 15⟩ (.footballClub .playerTransfer)
#guard appliesTo ⟨2029, 8, 15⟩ (.footballClub .playerTransfer)
-- Ticket sales of the club are not a listed transaction.
#guard !appliesTo ⟨2029, 8, 15⟩ (.footballClub .other)
-- A lawyer drafting a will (no listed transaction) is not caught; one handling a share deal is.
#guard !isObliged (.legalProfessional false)
#guard isObliged (.legalProfessional true)
-- Letting agent: a EUR 12 000 monthly rent is caught, EUR 8 000 is not.
#guard isObliged (.estateAgentLetting (eur 12000))
#guard !isObliged (.estateAgentLetting (eur 8000))
-- Art gallery: a painting sold for EUR 9 500 is outside, EUR 15 000 inside.
#guard !isObliged (.culturalGoodsTrader (eur 9500))
#guard isObliged (.culturalGoodsTrader (eur 15000))
-- Tied credit intermediary acting for one bank: not an obliged entity.
#guard !isObliged (.creditIntermediary true)

/-! ## Exemptions (Arts. 4 to 6) -/

-- Low-risk State-regulated online lottery: may be exempted; a casino or private sports book may not.
#guard gamblingExemptible ⟨false, true, true, true⟩
#guard !gamblingExemptible ⟨true, false, false, true⟩
#guard !gamblingExemptible ⟨false, true, false, true⟩
-- Top-division club with EUR 4,5 and 4,8 million turnover: may be exempted; with 5,0 million: no.
/-- Test fixture (Art. 5(1)): a small top-division club. -/
def smallClub : FootballClub := ⟨true, eur 4500000, eur 4800000, true⟩
/-- Test fixture (Art. 5(1)): a club reaching EUR 5 million in one year. -/
def biggerClub : FootballClub := ⟨true, eur 4900000, eur 5000000, true⟩
#guard footballClubExemptible smallClub
#guard !footballClubExemptible biggerClub
-- Lower-division club: turnover irrelevant, proven low risk suffices.
#guard footballClubExemptible ⟨false, eur 9000000, eur 9000000, true⟩
-- Hotel exchanging currency for guests: EUR 500 per transaction, 3 % of turnover: exemptible;
-- at 6 % of turnover or EUR 1 500 per transaction: not.
/-- Test fixture (Art. 6): a hotel bureau de change. -/
def hotel : AncillaryFinancialActivity :=
  ⟨false, true, eur 500, eur 30000, eur 1000000, true, false, true⟩
#guard financialExemptible hotel
#guard !financialExemptible { hotel with financialTurnover := eur 60000 }
#guard !financialExemptible { hotel with maxPerTransaction := eur 1500 }

/-! ## CDD triggers (Art. 19) -/

-- Jeweller, watch sold for EUR 9 000 in cash: identification only (Art. 19(4)).
#guard occasionalLevel .otherObliged none none false ⟨[eur 9000], true, false, false⟩ ==
  .identification
-- The same in a Member State with a EUR 1 000 cash limit: Art. 19(4) does not apply.
#guard occasionalLevel .otherObliged none (some (eur 1000)) false
  ⟨[eur 9000], true, false, false⟩ == .none
-- Car dealer, EUR 12 000 by bank transfer: full CDD (Art. 19(1)(b)).
#guard occasionalLevel .otherObliged none none false ⟨[eur 12000], false, false, false⟩ == .full
-- Three linked instalments of EUR 4 000: full CDD.
#guard occasionalLevel .otherObliged none none false
  ⟨[eur 4000, eur 4000, eur 4000], false, false, false⟩ == .full
-- Bank sending a EUR 1 000 transfer for a walk-in customer: full; EUR 999: none.
#guard occasionalLevel .creditOrFinancial none none false ⟨[eur 1000], false, true, false⟩ == .full
#guard occasionalLevel .creditOrFinancial none none false ⟨[eur 999], false, true, false⟩ == .none
-- Crypto exchange: EUR 999 needs identification, EUR 1 000 full CDD (Art. 19(3)).
#guard occasionalLevel .casp none none false ⟨[eur 999], false, false, false⟩ == .identification
#guard occasionalLevel .casp none none false ⟨[eur 1000], false, false, false⟩ == .full
-- Casino paying EUR 2 000 of winnings by card: full; EUR 1 999: none (Art. 19(5)).
#guard occasionalLevel .gamblingProvider none none false ⟨[eur 2000], false, false, true⟩ == .full
#guard occasionalLevel .gamblingProvider none none false ⟨[eur 1999], false, false, true⟩ == .none
-- RTS lowering the threshold to EUR 5 000 for a sector: EUR 6 000 triggers full CDD.
#guard occasionalLevel .otherObliged (some (eur 5000)) none false
  ⟨[eur 6000], false, false, false⟩ == .full
-- A new account always needs full CDD, whatever the amount.
#guard cddLevel .creditOrFinancial none none false { newRelationship := true } == .full
/-- Test fixture (Art. 19(1)(d)): a EUR 50 transaction with a suspicion. -/
def suspiciousSmall : Situation :=
  { suspicion := true, occasional := some ⟨[eur 50], false, false, false⟩ }
#guard cddLevel .otherObliged none none false suspiciousSmall == .full
#guard (measuresFor .full).length == 9
-- Prepaid gift card, not reloadable, EUR 100: exemptible; EUR 200: not (Art. 19(7)).
#guard eMoneyExemptible ⟨false, eur 100, true, false, false, true⟩
#guard !eMoneyExemptible ⟨false, eur 200, true, false, false, true⟩
-- Sanctioned owners with exactly half the company: no Art. 20(1)(d) link through shares.
#guard !sanctionedLink false 5000
-- Lawyer advising on litigation, unable to complete CDD: no duty to terminate (Art. 21(2)).
#guard !mustRefrainAndTerminate ⟨true, true, false⟩
#guard mustRefrainAndTerminate ⟨true, false, false⟩

/-! ## Monitoring and due diligence (Arts. 26, 33, 34, 45) -/

-- Last update 15 March 2028: higher risk by 15 March 2029, others by 15 March 2033.
#guard Date.ofDays (updateDue ⟨2028, 3, 15⟩ true) == ⟨2029, 3, 15⟩
#guard Date.ofDays (updateDue ⟨2028, 3, 15⟩ false) == ⟨2033, 3, 15⟩
-- Updated on 29 February 2028: next one by 28 February 2029.
#guard Date.ofDays (updateDue ⟨2028, 2, 29⟩ true) == ⟨2029, 2, 28⟩
-- Simplified due diligence: relationship on 1 September 2027, verify by 31 October 2027.
#guard Date.ofDays (sddVerificationDue ⟨2027, 9, 1⟩) == ⟨2027, 10, 31⟩
-- Customer from a listed high-risk country: EDD.
#guard eddRequired [.highRiskThirdCountry] false
#guard !eddRequired [] false
-- Private bank client: EUR 60 million incl. a EUR 2 million home, EUR 6 million managed: Art. 34(5).
#guard hnwiMeasures true true (eur 6000000) ⟨eur 50000000, eur 10000000, eur 2000000⟩
-- EUR 51 million, of which a EUR 3 million home: only 48 million count.
#guard !hnwiMeasures true true (eur 6000000) ⟨eur 45000000, eur 6000000, eur 3000000⟩
-- Same client at a car dealer (not a credit or financial institution or TCSP): no.
#guard !hnwiMeasures false true (eur 6000000) ⟨eur 50000000, eur 10000000, eur 2000000⟩
-- Minister leaving office on 31 January 2028: measures still due on 15 January 2029;
-- on 1 March 2029 only if the risk persists.
#guard formerPepMeasuresRequired ⟨2028, 1, 31⟩ ⟨2029, 1, 15⟩ false
#guard !formerPepMeasuresRequired ⟨2028, 1, 31⟩ ⟨2029, 3, 1⟩ false
#guard formerPepMeasuresRequired ⟨2028, 1, 31⟩ ⟨2029, 3, 1⟩ true
#guard !correspondentPermitted true false

/-! ## Beneficial ownership (Arts. 51 to 53) -/

-- Founder with 30 % directly: beneficial owner.
#guard ownershipInterest [[3000]]
-- Investor with 40 % of a holding that owns 70 % of the company: 28 %.
#guard ownershipInterest [[4000, 7000]]
-- 40 % of a holding that owns 60 %: 24 %, not enough alone...
#guard !ownershipInterest [[4000, 6000]]
-- ... but with a direct 2 % stake, 26 %.
#guard ownershipInterest [[4000, 6000], [200]]
-- Delegated act lowering the threshold to 15 % (Art. 52(2)): the 24 % holder is caught.
#guard ownershipReaches 1500 [[4000, 6000]]
#guard lowerThresholdValid 1500 false
#guard !lowerThresholdValid 2000 false
#guard lowerThresholdValid 2000 true
-- Holder of 10 % with the right to appoint the board: beneficial owner through control.
#guard isBeneficialOwner [[1000]] 10 100 { appointBoard := true }
#guard !isBeneficialOwner [[1000]] 10 100 {}

/-! ## Deadlines (Arts. 63, 69, 71) -/

/-- Test fixture: institution holidays 24 to 31 December 2027. -/
def xmas2027 : List Date :=
  [⟨2027, 12, 24⟩, ⟨2027, 12, 27⟩, ⟨2027, 12, 28⟩, ⟨2027, 12, 29⟩, ⟨2027, 12, 30⟩,
    ⟨2027, 12, 31⟩]

-- New shareholder on Monday 2 August 2027: register by Monday 30 August 2027.
#guard Date.ofDays (boChangeDeadline [] ⟨2027, 8, 2⟩) == ⟨2027, 8, 30⟩
-- Change on Saturday 27 November 2027: 28 days end on Saturday 25 December, moved to 3 January.
#guard Date.ofDays (boChangeDeadline xmas2027 ⟨2027, 11, 27⟩) == ⟨2028, 1, 3⟩
-- FIU request on Friday 17 December 2027: reply by Friday 24 December, or by Monday 3 January
-- 2028 if 24 to 31 December are holidays.
#guard Date.ofDays (fiuReplyDeadline [] ⟨2027, 12, 17⟩ none) == ⟨2027, 12, 24⟩
#guard Date.ofDays (fiuReplyDeadline xmas2027 ⟨2027, 12, 17⟩ none) == ⟨2028, 1, 3⟩
-- Suspicious transaction reported on Monday 20 December 2027: may go ahead on Friday 24, not
-- on Thursday 23; never if the FIU objected.
#guard mayProceed [] ⟨2027, 12, 20⟩ ⟨2027, 12, 24⟩ false
#guard !mayProceed [] ⟨2027, 12, 20⟩ ⟨2027, 12, 23⟩ false
#guard !mayProceed [] ⟨2027, 12, 20⟩ ⟨2027, 12, 24⟩ true

/-! ## High-value goods, retention, anonymity (Arts. 74, 77, 79) -/

-- Sports car for private use at EUR 250 000: reported; EUR 249 999: not.
#guard hvgReport .motorVehicle (eur 250000) true
#guard !hvgReport .motorVehicle (eur 249999) true
-- Yacht of EUR 8 million bought by a charter company (commercial): not reported.
#guard !hvgReport .watercraft (eur 8000000) false
#guard hvgReport .aircraft (eur 7500000) true
-- Relationship ended 30 September 2028: records kept until 30 September 2033.
#guard Date.ofDays (retentionEnd ⟨2028, 9, 30⟩) == ⟨2033, 9, 30⟩
#guard Date.ofDays (maxRetentionEnd ⟨2028, 9, 30⟩) == ⟨2038, 9, 30⟩
#guard accountProhibited { anonymityEnhancingCoins := true }
#guard !accountProhibited {}
-- Unconverted bearer shares of a private company.
#guard bearerStatus ⟨2029, 7, 10⟩ false none == .lawful
#guard bearerStatus ⟨2030, 1, 1⟩ false none == .rightsSuspended
#guard bearerStatus ⟨2030, 7, 10⟩ false none == .rightsSuspended
#guard bearerStatus ⟨2030, 7, 11⟩ false none == .cancelled
-- Converted late on 1 March 2030: suspended before, converted after.
#guard bearerStatus ⟨2030, 2, 1⟩ false (some ⟨2030, 3, 1⟩) == .rightsSuspended
#guard bearerStatus ⟨2030, 3, 2⟩ false (some ⟨2030, 3, 1⟩) == .converted
-- Listed company: bearer shares remain lawful.
#guard bearerStatus ⟨2031, 1, 1⟩ true none == .lawful

/-! ## Cash payments (Art. 80) -/

-- EUR 10 000 in cash for a car: allowed; EUR 10 001: refused.
#guard cashAllowed none false ⟨[eur 10000], false, false⟩
#guard !cashAllowed none false ⟨[eur 10001], false, false⟩
-- Two linked payments of EUR 6 000 and 5 000: refused.
#guard !cashAllowed none false ⟨[eur 6000, eur 5000], false, false⟩
-- Private sale of a used car between individuals for EUR 15 000: outside the limit.
#guard cashAllowed none false ⟨[eur 15000], true, false⟩
-- National limit of EUR 1 000: EUR 1 500 refused.
#guard !cashAllowed (some (eur 1000)) false ⟨[eur 1500], false, false⟩
-- Cash deposit of EUR 20 000 at a bank counter: allowed, reported to the FIU.
#guard cashAllowed none false ⟨[eur 20000], false, true⟩
#guard premisesReport none ⟨[eur 20000], false, true⟩
-- Force majeure suspension (Art. 80(7)).
#guard cashAllowed none true ⟨[eur 20000], false, false⟩

end EuLaw.Finance.AMLR.Tests
