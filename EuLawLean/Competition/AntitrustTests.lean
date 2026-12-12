import EuLawLean.Competition.Antitrust
import EuLawLean.Competition.Fines

/-!
# Regulation 1/2003: tests with stylised cases

The cases are stylised on well-known cartel decisions (a trucks-like cartel with an immunity
applicant, three leniency applicants and settlement) but every figure is invented: values of
sales, turnovers, dates and percentages are not those of any real decision. Amounts in euros.
-/

namespace EuLaw.Competition.AntitrustTests

open EuLaw.Time EuLaw.Competition.Antitrust EuLaw.Competition.Antitrust.Fines

def million : Nat := 1000000

/-! ## Arts. 1 to 3 -/

def efficient : Exemption := ⟨true, true, true, true⟩
def noEfficiency : Exemption := ⟨false, true, true, true⟩

/-- A price-fixing agreement affecting trade, no efficiencies. -/
def priceFixing : Agreement := { restriction := true, affectsTrade := true, exemption := noEfficiency }
/-- A distribution agreement within a block exemption. -/
def distribution : Agreement :=
  { restriction := true, affectsTrade := true, exemption := noEfficiency, blockExempted := true }
/-- A specialisation agreement meeting Art. 101(3) individually. -/
def specialisation : Agreement :=
  { restriction := true, affectsTrade := true, exemption := efficient }
/-- A purely local agreement. -/
def localDeal : Agreement := { restriction := true, affectsTrade := false, exemption := noEfficiency }

#guard priceFixing.prohibited
#guard !distribution.prohibited
#guard !specialisation.prohibited
#guard !localDeal.prohibited
-- Art. 3(2): national competition law can prohibit the cartel and the local agreement, not the
-- block exempted or individually exempted agreements.
#guard nationalProhibitionAllowed .competition (.agreement priceFixing)
#guard nationalProhibitionAllowed .competition (.agreement localDeal)
#guard !nationalProhibitionAllowed .competition (.agreement distribution)
#guard !nationalProhibitionAllowed .competition (.agreement specialisation)
-- Art. 3(3): a law with a different objective is not constrained.
#guard nationalProhibitionAllowed .differentObjective (.agreement distribution)
#guard mustAlsoApply .competition (.agreement localDeal) == none
-- Art. 2: the undertaking proves Art. 101(3): no infringement; it fails: infringement.
#guard !(Proof.infringementEstablished ⟨true, true⟩)
#guard Proof.infringementEstablished ⟨true, false⟩
#guard !(Proof.infringementEstablished ⟨false, false⟩)
-- Art. 102: a justified refusal is not prohibited.
#guard !({ dominant := true, abuse := true, affectsTrade := true, justified := true } : Conduct).prohibited
#guard ({ dominant := true, abuse := true, affectsTrade := true } : Conduct).prohibited

/-! ## Arts. 7 to 11 -/

/-- Divestiture where an equally effective, lighter behavioural remedy exists. -/
def divestiture : Art7 :=
  { infringementFound := true, remedy := some .structural, equallyEffectiveBehavioural := true }
/-- The same where the behavioural remedy would be more burdensome. -/
def divestitureOk : Art7 := { divestiture with behaviouralMoreBurdensome := true }
def pastOnly : Art7 := { infringementFound := true, past := true }
def interim : Art8 := { urgency := true, primaFacieInfringement := true, periodDays := 180 }
/-- An undertaking offers commitments addressing the preliminary concerns, and the Commission
    considers the interests of affected third parties. -/
def commitments : Art9 :=
  { intendsArt7 := true, preliminaryAssessment := true, meetConcerns := true,
    lessOnerousAdequateOffer := false, thirdPartyInterestsConsidered := true }

#guard !divestiture.lawful
#guard divestitureOk.lawful
#guard !pastOnly.lawful
#guard interim.lawful
#guard commitments.lawful
#guard !({ commitments with fineIntended := true } : Art9).lawful
-- Art. 9(1): an adequate and less onerous alternative was actually offered.
#guard !({ commitments with lessOnerousAdequateOffer := true } : Art9).lawful
#guard !({ commitments with thirdPartyInterestsConsidered := false } : Art9).lawful
-- Art. 9(2)(c): an otherwise accurate submission omitted a fact material to the decision.
#guard mayReopen [.incompleteInformation true true]
#guard mayReopen [.incorrectInformation true true]
#guard mayReopen [.misleadingInformation true true]
#guard !mayReopen [.incompleteInformation false true]
#guard !mayReopen [.incompleteInformation true false]
#guard mayReopen [.incompleteInformation true false, .breachOfCommitments]
#guard mayReopen [.materialChange]
#guard !mayReopen []
-- Art. 11(4): decision adopted on 30 June 2026; informing on 31 May 2026 is in time, on
-- 1 June 2026 too late.
#guard informedInTime ⟨2026, 5, 31⟩ ⟨2026, 6, 30⟩
#guard !informedInTime ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩

/-! ## A trucks-like cartel

Four manufacturers fixed gross list prices for 14 years (168 months), with gravity 16 % and an
entry fee of 16 %. The point 24 multiplier is 28 half-years. -/

def cartel (vos months : Nat) : BasicInput :=
  { valueOfSales := vos, gravity := 16, months := months, entryFee := 16, hardcore := true }

/-- Immunity applicant. -/
def alpha : FineCase :=
  { addressee := .undertaking (40000 * million), basic := cartel (3000 * million) 168,
    leniency := .immunity, settled := true }
/-- First reduction applicant (40 %), settles. -/
def beta : FineCase :=
  { addressee := .undertaking (30000 * million), basic := cartel (2000 * million) 168,
    leniency := .reduction 1 40, settled := true }
/-- Second applicant (30 %), one prior infringement (+50 %), deterrence +10 %, 12 years and
    6 months (25 half-years). -/
def gamma : FineCase :=
  { addressee := .undertaking (50000 * million), basic := cartel (1500 * million) 150,
    adjustments := { aggravating := [.recidivism 50], deterrence := 110 },
    leniency := .reduction 2 30, settled := true }
/-- Third applicant (10 %), cooperation outside leniency (-10 %), 12 years and 7 months (counted
    as 13 years). -/
def delta : FineCase :=
  { addressee := .undertaking (20000 * million), basic := cartel (800 * million) 151,
    adjustments := { mitigating := [.cooperation 10] },
    leniency := .reduction 3 10, settled := true }

#guard [alpha, beta, gamma, delta].all (fun c => decide c.Valid)
#guard halfYears 168 == 28 ∧ halfYears 150 == 25 ∧ halfYears 151 == 26
#guard halfYears 1 == 1 ∧ halfYears 6 == 1 ∧ halfYears 7 == 2 ∧ halfYears 12 == 2

-- Alpha: basic 3 000m × (16 % × 14 + 16 %) = 7 200m; capped at 10 % of 40 000m; immunity.
#guard basicAmount alpha.basic == 7200 * million
#guard alpha.capped == 4000 * million
#guard alpha.fine == 0
-- Beta: basic 4 800m, capped at 3 000m, 40 % + 10 % settlement: 1 500m.
#guard basicAmount beta.basic == 4800 * million
#guard beta.capped == 3000 * million
#guard beta.fine == 1500 * million
-- Gamma: basic 1 500m × (16 % × 12.5 + 16 %) = 3 240m; × 150 % × 110 % = 5 346m; capped at
-- 5 000m; 30 % + 10 %: 3 000m.
#guard basicAmount gamma.basic == 3240 * million
#guard adjustedAmount (basicAmount gamma.basic) gamma.adjustments == 5346 * million
#guard gamma.capped == 5000 * million
#guard gamma.fine == 3000 * million
-- Delta: basic 800m × (16 % × 13 + 16 %) = 1 792m; -10 %: 1 612.8m (below the 2 000m cap);
-- 10 % + 10 %: 1 290.24m.
#guard basicAmount delta.basic == 1792 * million
#guard delta.capped == 16128 * million / 10
#guard delta.fine == 129024 * million / 100
-- Pro rata practice (151/12 years) gives about 1 738.7m instead of 1 792m.
#guard basicAmountProRata delta.basic == 1738666666

-- Leniency bands: a 45 % reduction for the second applicant is outside its band.
#guard !decide (Leniency.reduction 2 45).Valid
#guard decide (Leniency.reduction 5 15).Valid
#guard !decide (Leniency.reduction 1 25).Valid
-- Settlement: deterrence multiplier above 2 is not allowed.
#guard !decide ({ beta with adjustments := { deterrence := 250 } } : FineCase).Valid
-- A secret cartel cannot benefit from termination as a mitigating circumstance.
#guard !decide ({ delta with adjustments := { mitigating := [.termination 10] } } : FineCase).Valid
-- Recidivism above 100 % per prior infringement is not allowed.
#guard !decide ({ gamma with adjustments := { aggravating := [.recidivism 150] } } : FineCase).Valid
#guard decide ({ gamma with adjustments := { aggravating := [.recidivism 100, .recidivism 100] } }
  : FineCase).Valid

/-! ## An association of undertakings -/

def m1 : Member := ⟨400 * million, true, true, true, true, false⟩
def m2 : Member := ⟨300 * million, true, false, true, true, false⟩
def m3 : Member := ⟨1000 * million, false, false, true, true, false⟩
/-- Did not implement the decision and distanced itself in time. -/
def m4 : Member := ⟨200 * million, true, true, false, true, true⟩

def association : Addressee := .association (5 * million) true [m1, m2, m3, m4]

-- Art. 23(2): 10 % of the turnover of members active on the market (400 + 300 + 200 = 900m).
#guard legalMaximum .substantive association == 90 * million
-- Not relating to members' activities: 10 % of the association's own turnover.
#guard legalMaximum .substantive (.association (5 * million) false [m1, m2, m3, m4]) == 500000
-- Art. 23(1): procedural fines are based on the association's own turnover.
#guard legalMaximum .procedural association == 50000
-- Art. 23(4): who may be asked to pay.
#guard directPaymentAvailable true true false
#guard mayBeRequired .decisionBody m1 && !mayBeRequired .decisionBody m2
#guard mayBeRequired .market m2 && !mayBeRequired .market m3 && !mayBeRequired .market m4
/-- Art. 23(4): EUR 60m fine. Despite a call for contributions, the insolvent association
    has not received the required funds by the Commission's deadline. -/
def firstRecovery : Recovery :=
  { membersTurnoverUsed := true, insolvent := true, contributionDeadline := some ⟨2026, 3, 10⟩,
    contributionsPaidInTime := false, demandDate := ⟨2026, 3, 11⟩, fine := 60 * million }

#guard mustCallForContributions true true
#guard !mustCallForContributions false true
#guard demandLawful .decisionBody m1 (25 * million) firstRecovery
#guard !demandLawful .decisionBody m1 1 { firstRecovery with contributionDeadline := none }
#guard !demandLawful .decisionBody m1 1 { firstRecovery with demandDate := ⟨2026, 3, 10⟩ }
#guard !demandLawful .decisionBody m1 1 { firstRecovery with contributionsPaidInTime := true }
#guard !demandLawful .decisionBody m1 1 { firstRecovery with insolvent := false }
#guard !demandLawful .decisionBody m2 1 firstRecovery
-- An active member cannot be pursued on the market limb first.
#guard !demandLawful .market m2 1 { firstRecovery with necessaryForFullPayment := true }

/-- Art. 23(4), third subparagraph: m1 has paid EUR 25m. EUR 35m remains unpaid. -/
def marketRecovery : Recovery :=
  { firstRecovery with
    demandDate := ⟨2026, 4, 10⟩, priorDecisionBodyDemand := some ⟨2026, 3, 11⟩,
    necessaryForFullPayment := true, paid := 25 * million }

#guard !demandLawful .market m2 1 { marketRecovery with necessaryForFullPayment := false }
#guard !demandLawful .market m2 1 { marketRecovery with priorDecisionBodyDemand := some ⟨2026, 3, 10⟩ }
#guard !demandLawful .market m2 1 { marketRecovery with priorDecisionBodyDemand := some ⟨2026, 4, 11⟩ }
#guard !demandLawful .market m3 1 marketRecovery
#guard !demandLawful .market m4 1 marketRecovery
#guard demandLawful .market m2 (30 * million) marketRecovery
#guard !demandLawful .market m2 (30 * million + 1) marketRecovery
-- If m1 is pursued again on the market limb, only EUR 15m of its cap remains.
#guard demandLawful .market m1 (15 * million) { marketRecovery with priorMemberLiability := 25 * million }
#guard !demandLawful .market m1 (15 * million + 1)
  { marketRecovery with priorMemberLiability := 25 * million }
-- With EUR 55m already recovered from other sources, only EUR 5m can be demanded of m2.
#guard demandLawful .market m2 (5 * million) { marketRecovery with paid := 55 * million }
#guard !demandLawful .market m2 (5 * million + 1) { marketRecovery with paid := 55 * million }
#guard !demandLawful .market m2 1 { marketRecovery with paid := marketRecovery.fine }

/-! ## Art. 24 -/

-- 36 500m turnover over 365 days: average daily turnover 100m; cap 5m a day.
#guard dailyPenaltyCap (36500 * million) 365 == 5 * million
#guard periodicPenaltyCap (36500 * million) 365 30 == 150 * million

/-! ## Art. 25 -/

/-- Cartel ending on 18 January 2011, inspections notified that day, statement of objections
    notified on 20 November 2014. -/
def trucksLimitation : Limitation :=
  { kind := .substantive, start := ⟨2011, 1, 18⟩,
    interruptions := [⟨2011, 1, 18⟩, ⟨2014, 11, 20⟩] }

#guard Date.ofDays trucksLimitation.expiry == ⟨2019, 11, 20⟩
#guard !trucksLimitation.timeBarred ⟨2016, 7, 19⟩

/-- A request for information one day after the five years: no effect. -/
def lateRequest : Limitation :=
  { kind := .substantive, start := ⟨2010, 3, 1⟩, interruptions := [⟨2015, 3, 2⟩] }

#guard Date.ofDays lateRequest.expiry == ⟨2015, 3, 1⟩
#guard lateRequest.timeBarred ⟨2016, 1, 1⟩

/-- Interruptions every four years cannot go beyond ten years. -/
def chain : Limitation :=
  { kind := .substantive, start := ⟨2005, 6, 30⟩,
    interruptions := [⟨2009, 6, 1⟩, ⟨2013, 5, 1⟩, ⟨2016, 4, 1⟩] }

#guard Date.ofDays chain.expiry == ⟨2015, 6, 30⟩
#guard chain.timeBarred ⟨2016, 1, 1⟩
-- Art. 25(6): with 400 days of court proceedings, the limit moves to 3 August 2016.
#guard Date.ofDays ({ chain with suspensionDays := 400 } : Limitation).expiry == ⟨2016, 8, 3⟩
#guard !({ chain with suspensionDays := 400 } : Limitation).timeBarred ⟨2016, 1, 1⟩

/-- Breach of seals on 5 May 2020: three years. -/
def seals : Limitation := { kind := .procedural, start := ⟨2020, 5, 5⟩ }

#guard Date.ofDays seals.expiry == ⟨2023, 5, 5⟩
#guard seals.timeBarred ⟨2023, 5, 8⟩

-- Absolute limit for procedural infringements: six years.
#guard Date.ofDays ({ seals with interruptions := [⟨2023, 1, 1⟩, ⟨2025, 12, 1⟩] } : Limitation).expiry
  == ⟨2026, 5, 5⟩

end EuLaw.Competition.AntitrustTests
