import EuLawLean.Company.CommercialAgents

/-!
# Commercial Agents Directive 86/653/EEC: tests

Illustrative scenarios run through `EuLaw.Company.CommercialAgents` (Arts. 1 to 22). The
national options used here are assumptions of the tests, not the law of a particular Member
State. Amounts in euro cents.
-/

namespace EuLaw.Company.CommercialAgentsTests

open EuLaw.Time EuLaw.Company.CommercialAgents

/-- Arts. 2(2), 7(2), 13(2), 15(3) and 17: a Member State using no option except indemnity. -/
def plain : NationalOptions :=
  { excludeSecondary := false, areaRule := .exclusive, writingRequired := false,
    longerNotice := false, longerNoticeMandatory := false, scheme := .indemnity }

/-- Art. 15(3): a Member State with the longer periods, shorter agreements allowed down to
Art. 15(2). -/
def longer : NationalOptions := { plain with longerNotice := true }

/-- Art. 15(3): a Member State with mandatory longer periods. -/
def longerMandatory : NationalOptions :=
  { plain with longerNotice := true, longerNoticeMandatory := true }

/-- Art. 1(2): a self-employed sales agent for machinery. -/
def agent : Intermediary :=
  { selfEmployed := true, continuingAuthority := true, negotiatesGoods := true, role := .none,
    unpaid := false, commodityExchange := false, crownAgents := false, secondary := false }

-- Scope (Arts. 1 and 2)
#guard applies plain agent
#guard !applies plain { agent with role := .officer }
#guard !applies plain { agent with selfEmployed := false }
#guard !applies plain { agent with commodityExchange := true }
-- Art. 2(2): secondary activity excluded only where the Member State so provides.
#guard applies plain { agent with secondary := true }
#guard !applies { plain with excludeSecondary := true } { agent with secondary := true }
-- C-381/98 Ingmar: activity in a Member State, principal in California, Californian law chosen.
#guard indemnityRulesApply true true true

-- Duties (Arts. 3 to 5)
#guard agentComplied true (fun _ => true)
#guard !principalComplied true (fun d => d != .warnLowerVolume)
#guard !derogationFromDutiesValid true

-- Remuneration (Arts. 6 and 7)
#guard remunerationSource false true == .customary
#guard remunerationSource false false == .reasonable
#guard remunerationSource true false == .agreed
-- Art. 7(2): customer in an area entrusted but not exclusive.
#guard commissionDuring .entrusted ⟨true, false, false, true, true, false⟩
#guard !commissionDuring .exclusive ⟨true, false, false, true, true, false⟩

-- Arts. 8 and 9
#guard commissionAfter ⟨true, true, false, false⟩
#guard commissionAfter ⟨false, false, true, true⟩
#guard !commissionAfter ⟨true, false, false, true⟩
#guard successorEntitled true true true
#guard !successorEntitled true true false

-- Art. 10(1), (2): third party executed first; then only the Art. 10(2) day.
#guard dueDay ⟨some 120, some 110, some 100, 130⟩ == 100
#guard dueDay ⟨none, none, none, 130⟩ == 130
-- Art. 10(3) and Art. 12(1): quarter deadlines.
#guard paymentDeadline ⟨2026, 2, 15⟩ == ⟨2026, 4, 30⟩
#guard paymentDeadline ⟨2026, 6, 30⟩ == ⟨2026, 7, 31⟩
#guard paymentDeadline ⟨2026, 9, 1⟩ == ⟨2026, 10, 31⟩
#guard statementDeadline ⟨2026, 12, 5⟩ == ⟨2027, 1, 31⟩
#guard agreedPaymentDayValid 100 90
#guard !agreedPaymentDayValid 100 120

-- Art. 11
#guard refund true false 50000 == 50000
#guard refund true true 50000 == 0
-- Arts. 12(2) and 21
#guard mustDisclose true true false
#guard !mustDisclose true true true

-- Arts. 13 and 14
#guard writtenTermsDue true true
#guard !contractValid { plain with writingRequired := true } false
#guard termAfter (.fixed ⟨2025, 12, 31⟩) true == .indefinite
#guard termAfter (.fixed ⟨2025, 12, 31⟩) false == .fixed ⟨2025, 12, 31⟩

-- Art. 15(2), (3): notice by completed years.
#guard [0, 1, 2, 3, 10].map (statutoryNotice plain) == [1, 2, 3, 3, 3]
#guard [0, 1, 2, 3, 4, 5, 9].map (statutoryNotice longer) == [1, 2, 3, 4, 5, 6, 6]
#guard completedYears ⟨2020, 3, 15⟩ ⟨2026, 3, 14⟩ == 5
#guard completedYears ⟨2020, 3, 15⟩ ⟨2026, 3, 15⟩ == 6
-- Art. 15(6): a fixed term from 1 January 2023 converted; notice on 1 June 2026.
#guard statutoryNotice plain (completedYears ⟨2023, 1, 1⟩ ⟨2026, 6, 1⟩) == 3
#guard statutoryNotice longer (completedYears ⟨2023, 1, 1⟩ ⟨2026, 6, 1⟩) == 4
-- Agreed periods: one month in the third year is void; three months in the sixth year is
-- valid unless the longer periods are mandatory.
#guard effectiveNotice plain 2 (some 1) == 3
#guard effectiveNotice plain 2 (some 4) == 4
#guard effectiveNotice longer 5 (some 3) == 3
#guard effectiveNotice longerMandatory 5 (some 3) == 6
-- Art. 15(4): agent six months, principal four months: not allowed.
#guard !art15_4Compliant plain 2 6 4
#guard art15_4Compliant plain 2 4 6
-- Art. 15(5): end of the calendar month.
#guard noticeExpiry ⟨2026, 1, 31⟩ 1 false == ⟨2026, 2, 28⟩
#guard noticeExpiry ⟨2026, 3, 10⟩ 2 false == ⟨2026, 5, 31⟩
#guard noticeExpiry ⟨2026, 3, 10⟩ 2 true == ⟨2026, 5, 10⟩

-- Art. 16
#guard immediateTermination true true false
#guard !immediateTermination false true true

-- Art. 17(2)(b): seven years at EUR 5 000 a month: cap EUR 60 000.
#guard indemnityCap (List.replicate 84 500000) == 6000000
-- Only the last five years count: EUR 6 000 a month recently, EUR 1 000 before.
#guard indemnityCap (List.replicate 60 600000 ++ List.replicate 24 100000) == 7200000
-- Two years at EUR 3 000 a month: the average over the shorter period.
#guard indemnityCap (List.replicate 24 300000) == 3600000
#guard indemnityCap [] == 0
#guard indemnity ⟨true, true, true, 9000000, List.replicate 24 300000⟩ == 3600000
#guard indemnity ⟨true, true, true, 1000000, List.replicate 24 300000⟩ == 1000000
#guard indemnity ⟨true, false, true, 1000000, List.replicate 24 300000⟩ == 0
#guard compensationDeemed false true
#guard capUnderScheme plain (List.replicate 24 300000) == some 3600000
#guard capUnderScheme { plain with scheme := .compensation } (List.replicate 24 300000) == none
#guard commissionDuringIn plain ⟨true, false, false, true, false, true⟩
#guard !commissionDuringIn plain ⟨true, false, false, true, true, false⟩

-- Arts. 17(4), (5) and 18
#guard notifiedInTime ⟨2026, 3, 31⟩ ⟨2027, 3, 31⟩
#guard !notifiedInTime ⟨2026, 3, 31⟩ ⟨2027, 4, 1⟩
#guard notifiedInTime ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩
#guard claimSurvives .agentDeath ⟨2026, 3, 31⟩ ⟨2026, 9, 1⟩
#guard claimSurvives .agentJustifiedByPrincipal ⟨2026, 3, 31⟩ ⟨2026, 9, 1⟩
#guard !claimSurvives .agentOther ⟨2026, 3, 31⟩ ⟨2026, 9, 1⟩
#guard !claimSurvives .principalForAgentDefault ⟨2026, 3, 31⟩ ⟨2026, 9, 1⟩
#guard !claimSurvives .assignment ⟨2026, 3, 31⟩ ⟨2026, 9, 1⟩

-- Art. 19
#guard !art19DerogationValid true true
#guard art19DerogationValid false true

-- Art. 20
#guard restraintMonths ⟨true, true, 12⟩ == 12
#guard restraintMonths ⟨true, true, 36⟩ == 24
#guard restraintMonths ⟨false, true, 12⟩ == 0
#guard restraintMonths ⟨true, false, 12⟩ == 0

-- Art. 22
#guard transposedInTime .other false ⟨1989, 12, 31⟩
#guard !transposedInTime .other false ⟨1990, 1, 1⟩
#guard transposedInTime .italy true ⟨1992, 12, 31⟩
#guard !transposedInTime .italy false ⟨1992, 12, 31⟩
#guard transposedInTime .ireland false ⟨1993, 6, 1⟩
#guard nationalRulesGovern ⟨1989, 7, 1⟩ ⟨1985, 1, 1⟩ ⟨1994, 1, 1⟩
#guard !nationalRulesGovern ⟨1989, 7, 1⟩ ⟨1985, 1, 1⟩ ⟨1991, 1, 1⟩
#guard nationalRulesGovern ⟨1989, 7, 1⟩ ⟨1990, 1, 1⟩ ⟨1991, 1, 1⟩

end EuLaw.Company.CommercialAgentsTests
