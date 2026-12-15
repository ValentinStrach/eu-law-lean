import EuLawLean.Institutions.Remuneration2009

/-!
# Tests for Regulation (EC) No 1296/2009: remuneration and pensions adjustment 2009

Concrete cases: the tables of Arts. 2, 10, 15 and 17, the kilometric brackets of Art. 6,
the allowance figures and the effect dates.
-/

namespace EuLaw.Institutions.Remuneration2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

-- Art. 2: officials table, cells and bounds.
#guard officialsTable.length == 16
#guard (officialsTable.reverse.head?).map (·.2[0]?) == some (some 260421)
#guard (officialsTable.head?).map (·.2[0]?) == some (some 1660062)
#guard (officialsTable.head?).map (·.2.length) == some 3

-- Art. 6: the kilometric brackets.
#guard kmRateTenthousandths 0 == 0
#guard kmRateTenthousandths 500 == 3719
#guard kmRateTenthousandths 1000 == 3719
#guard kmRateTenthousandths 1001 == 6198
#guard kmRateTenthousandths 2000 == 6198
#guard kmRateTenthousandths 2001 == 3719
#guard kmRateTenthousandths 3000 == 3719
#guard kmRateTenthousandths 3001 == 1238
#guard kmRateTenthousandths 4000 == 1238
#guard kmRateTenthousandths 4001 == 597
#guard kmRateTenthousandths 10000 == 597
#guard kmRateTenthousandths 10001 == 0

-- Art. 10: the CEOS table.
#guard ceosTable.length == 18
#guard (ceosTable.head?).map (·.2.1) == some 18
#guard (ceosTable.head?).map (·.2.2[6]?) == some (some 647486)

-- Art. 15 and Art. 17: tables.
#guard annex13Table.length == 16
#guard agentsScale.length == 19
#guard agentsScale[0]? == some 164912
#guard (agentsScale.reverse.head?) == some 759473

-- Allowance figures.
#guard parentalAllowance false == 89457
#guard parentalAllowance true == 119276
#guard householdAllowance == 16731
#guard dependentChildAllowance == 36560
#guard dailySubsistence true == 3843
#guard dailySubsistence false == 3098
#guard installationLower true == 109401
#guard installationLower false == 65050
#guard unemployment28a.lower == 131202
#guard unemployment28a.upper == 262405
#guard unemployment28a.standard == 119276
#guard unemployment96.lower == 98402
#guard unemployment96.upper == 196804
#guard installationCeos true == 82288
#guard installationCeos false == 48786
#guard coefficientMillionths == 5412934
#guard fixedAllowance true == 12936
#guard fixedAllowance false == 19833

-- Effect dates and entry into force.
#guard effectDate == ⟨2009, 7, 1⟩
#guard kilometricsEffectDate == ⟨2010, 1, 1⟩
#guard midJulyEffectDate == ⟨2009, 7, 14⟩
#guard entryDate == ⟨2009, 12, 30⟩

end EuLaw.Institutions.Remuneration2009
