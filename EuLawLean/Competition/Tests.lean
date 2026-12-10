import EuLawLean.Competition.MergerThresholds
import EuLawLean.Competition.Turnover
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Competition.DeMinimisNotice
import EuLawLean.Competition.StateAidDeMinimis

/-!
# Competition: tests with realistic deals

The deals are realistic in structure and order of magnitude but the figures are illustrative,
not the parties' reported turnover. Turnover in euros; `million` is EUR 1 000 000.
-/

namespace EuLaw.Competition.Tests

open EuLaw.Competition EuLaw.Competition.MergerProcedure EuLaw.Time

/-- Turnover only in the listed Member States. -/
def nat (l : List (MemberState × Nat)) : MemberState → Nat :=
  fun m => (l.find? (fun p => p.1 == m)).map (·.2) |>.getD 0

/-! ## Art. 1(2): two global industrial groups -/

/-- A global car-parts maker: EUR 40 000m worldwide, 12 000m in the Union. -/
def partsMaker : Undertaking :=
  ⟨40000 * million, 12000 * million,
    nat [(.DE, 4000 * million), (.FR, 3000 * million), (.IT, 2000 * million), (.ES, 1500 * million)]⟩

/-- A target with EUR 8 000m worldwide, 1 500m in the Union. -/
def sensorCo : Undertaking :=
  ⟨8000 * million, 1500 * million, nat [(.DE, 600 * million), (.NL, 400 * million), (.FR, 300 * million)]⟩

#guard partsMaker.Valid && sensorCo.Valid
#guard art1_2 [partsMaker, sensorCo]
#guard communityDimension [partsMaker, sensorCo]

/-! ## Two-thirds rule: a domestic grocery merger -/

/-- A German grocer: EUR 60 000m worldwide, 58 000m in the Union, 55 000m in Germany. -/
def grocerA : Undertaking := ⟨60000 * million, 58000 * million, nat [(.DE, 55000 * million), (.AT, 3000 * million)]⟩

/-- A smaller German supermarket chain: EUR 2 000m, 1 900m in Germany. -/
def grocerB : Undertaking := ⟨2000 * million, 2000 * million, nat [(.DE, 1900 * million), (.LU, 100 * million)]⟩

-- The Art. 1(2) thresholds are met, but both achieve more than two-thirds in Germany: the
-- deal goes to the Bundeskartellamt.
#guard art1_2Thresholds [grocerA, grocerB]
#guard twoThirdsRule [grocerA, grocerB]
#guard !communityDimension [grocerA, grocerB]

/-- If the smaller chain also had a large Austrian business (EUR 1 200m of 3 000m in Germany is
    40 %), the two-thirds rule would not apply and the deal would be reviewed in Brussels. -/
def grocerB' : Undertaking := ⟨3000 * million, 3000 * million, nat [(.DE, 1200 * million), (.AT, 1800 * million)]⟩

#guard communityDimension [grocerA, grocerB']

/-! ## Art. 1(3): mid-sized chemicals deal in three Member States -/

/-- Acquirer: EUR 2 700m worldwide, 1 200m in the Union. -/
def chemA : Undertaking :=
  ⟨2700 * million, 1200 * million, nat [(.DE, 400 * million), (.FR, 300 * million), (.IT, 200 * million)]⟩

/-- Target: EUR 300m worldwide, all in the Union. -/
def chemB : Undertaking :=
  ⟨300 * million, 300 * million, nat [(.DE, 50 * million), (.FR, 40 * million), (.IT, 30 * million), (.PL, 100 * million)]⟩

#guard chemA.Valid && chemB.Valid
-- Combined worldwide EUR 3 000m: below 5 000m, so not Art. 1(2) ...
#guard !art1_2 [chemA, chemB]
-- ... but Germany, France and Italy qualify under Art. 1(3)(b) and (c): Art. 1(3) applies.
#guard qualifyingStates [chemA, chemB] == 3
#guard art1_3 [chemA, chemB]
-- With the target's Italian turnover at EUR 20m (not above 25m), only two States qualify.
def chemB' : Undertaking :=
  ⟨300 * million, 300 * million, nat [(.DE, 50 * million), (.FR, 40 * million), (.IT, 20 * million), (.PL, 110 * million)]⟩
#guard qualifyingStates [chemA, chemB'] == 2
#guard !communityDimension [chemA, chemB']

/-! ## Art. 5(3): bank and insurer -/

/-- A bank's Union income items (Art. 5(3)(a)): EUR 3 000m interest, 400m securities, 900m
    commissions, 150m net profit on financial operations, 50m other. -/
def bankUnion : Nat := Turnover.bank ⟨3000 * million, 400 * million, 900 * million, 150 * million, 50 * million, 0⟩
#guard bankUnion == 4500 * million

/-- An insurer: EUR 7 000m gross premiums written worldwide, 2 000m from Union residents. -/
def insurer : Undertaking :=
  ⟨Turnover.insurance (7000 * million) 0, Turnover.insurance (2000 * million) 0,
    nat [(.IT, 1200 * million), (.ES, 500 * million), (.FR, 300 * million)]⟩

def bank : Undertaking :=
  ⟨6000 * million, bankUnion, nat [(.ES, 2500 * million), (.PT, 1000 * million), (.FR, 1000 * million)]⟩

#guard communityDimension [bank, insurer]

/-! ## Below-threshold deal: Illumina/Grail -/

/-- A diagnostics start-up with no Union turnover. -/
def startUp : Undertaking := ⟨0, 0, nat []⟩

/-- A sequencing group: EUR 4 000m worldwide, 900m in the Union. -/
def sequencer : Undertaking := ⟨4000 * million, 900 * million, nat [(.DE, 300 * million), (.FR, 200 * million)]⟩

#guard !communityDimension [sequencer, startUp]

/-- France's 2021 request: no French competence under national law. -/
def frenchRequest : Art22Request := ⟨false, false, true, true, 10⟩
#guard !frenchRequest.admissible

/-- A request by a Member State with a call-in power, made in time. -/
def callInRequest : Art22Request := ⟨false, true, true, true, 10⟩
#guard callInRequest.admissible
-- Too late: 16 working days after the deal was made known.
#guard !({ callInRequest with requestDay := 16 }).admissible

-- Art. 4(5): reviewable in four Member States, no objection: deemed Community dimension.
#guard Art4_5.referred ⟨false, 4, 0⟩
#guard !Art4_5.referred ⟨false, 4, 1⟩
#guard !Art4_5.referred ⟨false, 2, 0⟩

/-! ## Art. 10 deadlines with the Commission holidays -/

-- Notified (complete) on Thursday 12 November 2026: Phase I ends Thursday 17 December 2026.
#guard PhaseI.deadline commissionHolidays ⟨2026, 11, 12⟩ ⟨false, false⟩ == ⟨2026, 12, 17⟩
-- With Art. 6(2) commitments (35 working days), the end-of-year holidays (24 December 2026 to
-- 1 January 2027) push it to Monday 11 January 2027.
#guard PhaseI.deadline commissionHolidays ⟨2026, 11, 12⟩ ⟨false, true⟩ == ⟨2027, 1, 11⟩
-- Notified on Friday 20 March 2026: Easter (2, 3 and 6 April) moves Phase I from 24 April to
-- 29 April 2026.
#guard PhaseI.deadline [] ⟨2026, 3, 20⟩ ⟨false, false⟩ == ⟨2026, 4, 24⟩
#guard PhaseI.deadline commissionHolidays ⟨2026, 3, 20⟩ ⟨false, false⟩ == ⟨2026, 4, 29⟩
-- Phase II opened on 17 December 2026: 90 working days end on 22 April 2027 without holidays,
-- on Monday 10 May 2027 with the ten weekday Commission holidays in between.
#guard PhaseII.deadline [] ⟨2026, 12, 17⟩ ⟨none, none, 0⟩ == ⟨2027, 4, 22⟩
#guard PhaseII.deadline commissionHolidays ⟨2026, 12, 17⟩ ⟨none, none, 0⟩ == ⟨2027, 5, 10⟩
-- Longest Phase II: late commitments (day 60), parties' request on day 10 for 20 days and a
-- further 5 by the Commission (capped at 20 in total): 125 working days, to 29 June 2027.
#guard (PhaseII.mk (some 60) (some (10, 20)) 5).workingDays == 125
#guard PhaseII.deadline commissionHolidays ⟨2026, 12, 17⟩ ⟨some 60, some (10, 20), 5⟩ == ⟨2027, 6, 29⟩
-- Commitments on day 40: no extra 15 working days.
#guard (PhaseII.mk (some 40) none 0).workingDays == 90
-- Art. 22(3): Member States informed on Wednesday 1 July 2026: deemed decision after
-- 25 working days, on Thursday 6 August 2026 (21 July is a Commission holiday).
#guard art22DecisionDeadline commissionHolidays ⟨2026, 7, 1⟩ == ⟨2026, 8, 6⟩

/-! ## Simplified procedure -/

-- A joint venture with EUR 40m EEA turnover and 20m of assets: point 5(b).
#guard simplified ⟨false, true, 40000000, 20000000, [(3500, 400)], []⟩
-- A horizontal deal with 35 % combined and HHI delta 400: not simplified.
#guard !simplified ⟨false, false, 0, 0, [(3500, 400)], []⟩
-- 30 % + 1 %: combined 31 %, delta 2 * 30 * 1 = 60: point 5(d)(i)(bb).
#guard simplified ⟨false, false, 0, 0, [(3100, hhiDelta 30 1)], []⟩

/-! ## De minimis Notice and State aid de minimis -/

-- A distribution agreement between non-competitors with 8 % and 3 %: safe harbour.
#guard DeMinimisNotice.safeHarbour ⟨.nonCompetitors, false, false, [[[800, 300]]]⟩
-- The same agreement with resale price maintenance (hardcore under Reg. 2022/720): out.
#guard !DeMinimisNotice.safeHarbour ⟨.nonCompetitors, false, true, [[[800, 300]]]⟩

section StateAid
open StateAidDeMinimis

/-- A regional grant of EUR 200 000 on 1 March 2024 and a training grant of EUR 80 000 on
    1 June 2025, both by Germany. -/
def history : List Grant :=
  [⟨⟨2024, 3, 1⟩, 200000, .general, .DE⟩, ⟨⟨2025, 6, 1⟩, 80000, .general, .DE⟩]

-- A further EUR 20 000 in 2026 fits exactly (300 000).
#guard covered history ⟨⟨2026, 9, 1⟩, 20000, .general, .DE⟩
-- EUR 30 000 does not, and the whole grant is lost (Art. 3(7)).
#guard !covered history ⟨⟨2026, 9, 1⟩, 30000, .general, .DE⟩
-- The same EUR 30 000 granted by Austria counts against the Austrian ceiling only.
#guard covered history ⟨⟨2026, 9, 1⟩, 30000, .general, .AT⟩
-- On 1 March 2027 the 2024 grant drops out of the rolling window: EUR 200 000 fits again.
#guard !covered history ⟨⟨2027, 2, 28⟩, 200000, .general, .DE⟩
#guard covered history ⟨⟨2027, 3, 1⟩, 200000, .general, .DE⟩
-- SGEI aid of EUR 700 000 to the same undertaking: separate EUR 750 000 ceiling.
#guard covered history ⟨⟨2026, 9, 1⟩, 700000, .sgei, .DE⟩
#guard !covered history ⟨⟨2026, 9, 1⟩, 800000, .sgei, .DE⟩
-- A grant after the Regulation's grace period (30 June 2031) is not covered.
#guard !covered [] ⟨⟨2031, 7, 1⟩, 1000, .general, .DE⟩

end StateAid

end EuLaw.Competition.Tests
