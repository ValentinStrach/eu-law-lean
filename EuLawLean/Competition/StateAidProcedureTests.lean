import EuLawLean.Competition.StateAidProcedure

/-!
# State aid procedure: tests with realistic cases

The cases follow the structure of known cases but the figures and dates are illustrative unless
stated otherwise. Amounts in euros (recovery in cents), rates in basis points, days as
`Date.toDays`. Holidays: the Commission holidays 2026 and 2027 of `MergerProcedure`.
-/

namespace EuLaw.Competition.StateAidProcedureTests

open EuLaw.Time EuLaw.Competition.StateAidProcedure EuLaw.Competition.MergerProcedure

/-- Day number of a date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-- A selectivity profile for individual measures. -/
def individual : Selectivity := ⟨true, false, false⟩

/-! ## A tax ruling (structure of the Apple case, C-465/20 P) -/

/-- A ruling endorsing a profit allocation under which the branch pays EUR 50m instead of the
    EUR 1 300m due under the national arm's length reference system. -/
def taxRuling : Measure :=
  { stateResources := true, imputable := true, undertaking := true,
    advantage := .tax 50000000 1300000000, selectivity := individual,
    affectsTrade := true, distorts := true, deMinimis := false }

#guard taxRuling.isAid
-- The same ruling, if it reproduced the reference-system outcome, would not be aid.
#guard !{ taxRuling with advantage := .tax 1300000000 1300000000 }.isAid
-- Fiat and Amazon: with tax measured against the national reference system the Commission
-- failed to show any reduction; no advantage, no aid.
#guard !{ taxRuling with advantage := .tax 900000000 900000000 }.isAid
-- Never notified: new, notifiable aid, implemented without decision, hence unlawful.
#guard classify taxRuling none false == .notifiable
#guard unlawful commissionHolidays .notifiable ⟨⟨2007, 5, 23⟩, [], none⟩ (day 2007 5 23)

/-- Limitation: tax benefit of the 2004 tax year (award 1 January 2004), first Commission
    request for information 12 June 2013, opening 11 June 2014, decision 30 August 2016;
    proceedings before the Union courts from 9 November 2016 to 10 September 2024 (2 862 days of
    suspension). -/
def actions : List Nat := [day 2013 6 12, day 2014 6 11, day 2016 8 30]

-- Without action the power would have lapsed on 2 January 2014.
#guard Date.ofDays (expiry (day 2004 1 1)) == ⟨2014, 1, 1⟩
#guard expired (day 2004 1 1) [] 0 (day 2014 1 2)
-- The 2013 request came in time and each action restarted the period: on 10 December 2026
-- recovery is not time-barred (decision of 30 August 2016 + 10 years + suspension).
#guard lastStart (day 2004 1 1) actions == day 2016 8 30
#guard !expired (day 2004 1 1) actions 2862 (day 2026 12 10)
-- Without the suspension the power would have lapsed on 31 August 2026.
#guard expired (day 2004 1 1) actions 0 (day 2026 12 10)
-- An action after expiry does not revive it: the 1993 tax year is time-barred.
#guard expired (day 1993 1 1) actions 0 (day 2026 12 10)
#guard statusAfterLimitation .notifiable true == .existing .limitation

-- No absolute limit (unlike Art. 18(4)): actions every nine years keep the power alive 30 years
-- after the award.
#guard !expired (day 2000 1 1) [day 2009 1 1, day 2018 1 1, day 2027 1 1] 0 (day 2030 1 1)

-- Recovery: EUR 1m (100 000 000 cents) at 4 %, 3.5 %, 3 % for three full years, then 100 days
-- at 3 %: EUR 1 117 804.53.
#guard recoveryAmount 100000000 [400, 350, 300] 100 300 == 111780453
-- Interest compounded: the second year's interest is on EUR 1 040 000.
#guard [400, 350].foldl compoundYear 100000000 == 107640000
#guard recoveryOrdered true true false false
#guard !recoveryOrdered true true false true

/-! ## An airport-airline agreement (Aviation Guidelines 2014, Charleroi) -/

/-- Marketing support and discounted charges for a low-cost carrier at a regional airport owned
    by a region, with incremental revenues and costs over the contract. -/
def airportDeal (rev cost : Nat) : Measure :=
  { stateResources := true, imputable := true, undertaking := true,
    advantage := .airport rev cost, selectivity := individual,
    affectsTrade := true, distorts := true, deMinimis := false }

-- Expected incremental profit of EUR 2m: passes the MEO test, not aid.
#guard !(airportDeal 12000000 10000000).isAid
#guard classify (airportDeal 12000000 10000000) none false == .notAid
-- Expected incremental loss of EUR 2m: aid, to be notified.
#guard (airportDeal 8000000 10000000).isAid
#guard classify (airportDeal 8000000 10000000) none false == .notifiable

/-- Notification complete on Monday 2 March 2026. -/
def airportFile (decisions : List (Nat × Decision)) (notice : Option Nat) : Notified :=
  ⟨⟨2026, 3, 2⟩, decisions, notice⟩

-- Art. 4(5): two months end on Saturday 2 May 2026, moved to Monday 4 May 2026.
#guard Date.ofDays (prelimEnd commissionHolidays ⟨2026, 3, 2⟩) == ⟨2026, 5, 4⟩
-- Lorenz notice received Monday 11 May 2026: 15 working days (Ascension 14 and 15 May and Whit
-- Monday 25 May are Commission holidays) end on Thursday 4 June 2026.
#guard Date.ofDays (lorenzWindowEnd commissionHolidays (day 2026 5 11)) == ⟨2026, 6, 4⟩
#guard (airportFile [] (some (day 2026 5 11))).lorenzStart commissionHolidays ==
  some (day 2026 6 5)
#guard !mayImplement commissionHolidays .notifiable (airportFile [] (some (day 2026 5 11)))
  (day 2026 6 4)
#guard mayImplement commissionHolidays .notifiable (airportFile [] (some (day 2026 5 11)))
  (day 2026 6 5)
-- A notice sent on 30 April 2026, before the two months expired, has no effect.
#guard (airportFile [] (some (day 2026 4 30))).lorenzStart commissionHolidays == none
-- The Commission opens the formal investigation on 1 June 2026, within the 15 working days:
-- no Lorenz implementation.
#guard (airportFile [(day 2026 6 1, .openFormal)] (some (day 2026 5 11))).lorenzStart
  commissionHolidays == none
#guard !mayImplement commissionHolidays .notifiable
  (airportFile [(day 2026 6 1, .openFormal)] (some (day 2026 5 11))) (day 2026 12 1)
-- Conditional decision on 15 December 2026: implementation from that day.
#guard mayImplement commissionHolidays .notifiable
  (airportFile [(day 2026 6 1, .openFormal), (day 2026 12 15, .conditional)] none)
  (day 2026 12 15)

-- Art. 4(5), (6): the notifying State and the Commission agree on 20 April (in response
-- to a timely, reasoned written request) to extend this file through 30 June. The 11 May
-- notice in the ordinary file above now leaves the standstill in force on 5 June.
private def extension : PreliminaryChange :=
  ⟨day 2026 4 20, day 2026 6 30, .extension true true⟩
private def mayNotice := airportFile [] (some (day 2026 5 11))

#guard mayNotice.preliminaryEnd commissionHolidays [extension] == day 2026 6 30
#guard unlawful commissionHolidays .notifiable mayNotice (day 2026 6 5) [extension]
#guard !mayImplement commissionHolidays .notifiable mayNotice (day 2026 7 31) [extension]
#guard mayImplement commissionHolidays .notifiable mayNotice (day 2026 6 5)
    [{ extension with basis := .extension true false }]
#guard mayImplement commissionHolidays .notifiable mayNotice (day 2026 6 5)
    [{ extension with basis := .extension false true }]
-- While the period is running the Commission may still expressly approve the aid.
#guard mayImplement commissionHolidays .notifiable
    (airportFile [(day 2026 5 28, .compatible)] none) (day 2026 5 28) [extension]
-- Both parties may agree on the last day; the day after expiry is too late.
#guard mayNotice.preliminaryEnd commissionHolidays [{ extension with onDay := day 2026 5 4 }]
    == day 2026 6 30
#guard mayNotice.preliminaryEnd commissionHolidays [{ extension with onDay := day 2026 5 5 }]
    == day 2026 5 4
-- Notice on the final day is still premature. A fresh notice received 1 July releases
-- the standstill on 24 July: 21 July is a Commission holiday.
#guard (airportFile [] (some (day 2026 6 30))).lorenzStart commissionHolidays [extension] == none
private def julyNotice := airportFile [] (some (day 2026 7 1))
#guard !mayImplement commissionHolidays .notifiable julyNotice (day 2026 7 23) [extension]
#guard mayImplement commissionHolidays .notifiable julyNotice (day 2026 7 24) [extension]
#guard !mayImplement commissionHolidays .notifiable
    (airportFile [(day 2026 7 23, .openFormal)] (some (day 2026 7 1))) (day 2026 7 24) [extension]

-- Art. 4(5), last sentence: the Commission sets a shorter period ending 30 March.
-- A 31 March notice starts a valid 15-working-day window even before the ordinary 4 May end.
private def shortened : PreliminaryChange :=
  ⟨day 2026 3 12, day 2026 3 30, .shorterLimitFixedByCommission⟩
private def marchNotice := airportFile [] (some (day 2026 3 31))
#guard !mayImplement commissionHolidays .notifiable marchNotice (day 2026 4 25)
#guard !mayImplement commissionHolidays .notifiable marchNotice (day 2026 4 24) [shortened]
#guard mayImplement commissionHolidays .notifiable marchNotice (day 2026 4 25) [shortened]
-- A purported shortening cannot lengthen the period, terminate it before notification,
-- or backdate expiry to a day before the Commission fixed it.
#guard marchNotice.preliminaryEnd commissionHolidays [{ shortened with newLastDay := day 2026 6 1 }]
    == day 2026 5 4
#guard marchNotice.preliminaryEnd commissionHolidays
    [⟨day 2026 2 20, day 2026 3 2, .shorterLimitFixedByCommission⟩] == day 2026 5 4
#guard marchNotice.preliminaryEnd commissionHolidays [{ shortened with onDay := day 2026 3 31 }]
    == day 2026 5 4
-- A one-month period from 2 March ends on 7 April after the Commission's Easter holidays.
#guard marchNotice.preliminaryEnd commissionHolidays [{ shortened with newLastDay := day 2026 4 2 }]
    == day 2026 4 7
-- A second agreed extension after the ordinary deadline but before the extended deadline
-- remains effective, even if the two agreements are not listed in chronological order.
#guard mayNotice.preliminaryEnd commissionHolidays
    [⟨day 2026 6 12, day 2026 7 31, .extension true true⟩, extension] == day 2026 7 31

-- Art. 9(6): formal investigation opened on 16 June 2025, 18-month target 16 December 2026.
#guard Date.ofDays (formalTarget commissionHolidays ⟨2025, 6, 16⟩) == ⟨2026, 12, 16⟩
-- An Art. 9(7) request on 10 December 2026 is premature; one on 4 January 2027 is not.
#guard art9_7Deadline commissionHolidays ⟨2025, 6, 16⟩ ⟨2026, 12, 10⟩ == none
#guard (art9_7Deadline commissionHolidays ⟨2025, 6, 16⟩ ⟨2027, 1, 4⟩).map Date.ofDays ==
  some ⟨2027, 3, 4⟩
-- A complete notification received on 30 October 2026: two months end on 30 December 2026, a
-- Commission holiday; the period ends on Monday 4 January 2027.
#guard Date.ofDays (prelimEnd commissionHolidays ⟨2026, 10, 30⟩) == ⟨2027, 1, 4⟩

/-! ## A capital injection into a State-owned company (MEO test, EDF) -/

/-- A EUR 500m capital increase in a State-owned rail freight operator, with the expected return
    of the State's investment and the return a private investor would require. -/
def injection (expected required : Nat) (pariPassu : Bool) : Measure :=
  { stateResources := true, imputable := true, undertaking := true,
    advantage := .investor expected required pariPassu, selectivity := individual,
    affectsTrade := true, distorts := true, deMinimis := false }

-- Expected 9 % against a required 8 %: passes the MEO test, not aid.
#guard !(injection 900 800 false).isAid
-- Expected 3 %: aid.
#guard (injection 300 800 false).isAid
-- Same 3 % but a private investor takes 40 % on the same terms (pari passu): no advantage.
#guard !(injection 300 800 true).isAid
-- An injection decided by a public bank acting autonomously, not imputable to the State
-- (Stardust Marine): not aid.
#guard !{ injection 300 800 false with imputable := false }.isAid

/-! ## Other provisions -/

-- PreussenElektra: a feed-in obligation financed by private suppliers is not State resources.
#guard !{ injection 300 800 false with stateResources := false }.isAid
-- De minimis: a EUR 200 000 grant meeting Regulation 2023/2831 is not aid.
#guard !{ injection 0 800 false with deMinimis := true }.isAid
-- A general tax measure open to all undertakings: not selective.
#guard !{ taxRuling with selectivity := ⟨false, false, false⟩ }.isAid
-- A scheme derogating from the reference system without justification: selective.
#guard { taxRuling with selectivity := ⟨false, true, false⟩ }.isAid
-- The same derogation justified by the logic of the tax system: not selective.
#guard !{ taxRuling with selectivity := ⟨false, true, true⟩ }.isAid

-- GBER: EUR 8m SME investment aid granted 1 July 2026 meeting the conditions: exempted.
#guard (GberClaim.mk .smeInvestment false 8000000 true ⟨2026, 7, 1⟩).exempted none
-- EUR 9m: above the EUR 8.25m threshold, to be notified.
#guard !(GberClaim.mk .smeInvestment false 9000000 true ⟨2026, 7, 1⟩).exempted none
-- EUR 60m for a fundamental research Eureka project: below the doubled EUR 110m threshold.
#guard (GberClaim.mk .fundamentalResearch true 60000000 true ⟨2026, 7, 1⟩).exempted none
#guard !(GberClaim.mk .fundamentalResearch false 60000000 true ⟨2026, 7, 1⟩).exempted none
-- Granted on 15 January 2027: only under a successor GBER.
#guard !(GberClaim.mk .smeInvestment false 8000000 true ⟨2027, 1, 15⟩).exempted none
#guard (GberClaim.mk .smeInvestment false 8000000 true ⟨2027, 1, 15⟩).exempted
  (some ⟨2032, 12, 31⟩)
#guard classify (injection 300 800 false) none true == .exempted
#guard unlawful commissionHolidays .exempted ⟨⟨2026, 3, 2⟩, [], none⟩ (day 2026 3 3) == false

-- 794/2004 Art. 4(1): a 20 % budget increase is not an alteration; 25 % is.
#guard !isAlteration 100000000 20000000 false
#guard isAlteration 100000000 25000000 false

-- CELF: aid implemented on 1 March 2026 and authorised on 1 September 2026, 184 days of
-- illegality interest.
#guard illegalityPeriod (day 2026 3 1) (day 2026 9 1) == 184

end EuLaw.Competition.StateAidProcedureTests
