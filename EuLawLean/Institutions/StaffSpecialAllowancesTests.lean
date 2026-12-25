import EuLawLean.Institutions.StaffSpecialAllowances

/-!
# Tests for Regulation (EC, Euratom) No 858/2004: allowances for particularly arduous work

Worked cases: points per hour (Art. 3(1)), no aggregation and highest allowance only (Art. 4),
monthly caps (Art. 5 with Art. 2 of Regulation 300/76), amounts in euro (Art. 2) and dates
(Arts. 2, 8, 9).
-/

namespace EuLaw.Institutions.StaffSpecialAllowancesTests

open EuLaw.Time EuLaw.Institutions.StaffSpecialAllowances

-- Art. 3(1): the table.
#guard allConditions.map (·.points) ==
  [10, 50, 34, 25, 20, 16, 10, 6, 2, 2, 2, 2, 2, 5, 2, 5]
#guard Condition.height.needsAppointingAuthorityDecision == true
#guard Condition.noisy.needsAppointingAuthorityDecision == false

-- Art. 3(2): the record and the dispensation.
#guard recordRequired true true == false
#guard recordRequired true false == true

-- Art. 4: a technician in a fire suit working 8 metres up with exceptional risks: 50 + 5.
#guard payablePerHour [.fireSuit, .height] == 55
-- Art. 4: complete respirator inside a glove-box line: highest of item I only.
#guard payablePerHour [.completeRespirator, .gloveBox] == 10
-- Art. 4: anti-dust respirator while handling Annex substances: I and III, highest only.
#guard payablePerHour [.antiDustRespirator, .annexSubstances] == 6
-- Art. 4: all three items at once: I + II (16 + 2) beats III alone (5).
#guard payablePerHour [.selfContainedBreathing, .confined, .explosivesExpert] == 18
-- Art. 4: the other reading of the first paragraph lets II and III be aggregated.
#guard payablePerHourAlt [.underground, .annexSubstances] == 4
#guard payablePerHour [.underground, .annexSubstances] == 2

-- Arts. 3 to 5: a month of a decommissioning technician at the JRC:
-- 12 hours in a fire suit, 20 hours with complete respirator in a confined space,
-- 40 hours of explosives work.
def jrcMonth : List WorkPeriod :=
  [⟨[.fireSuit], 12⟩, ⟨[.completeRespirator, .confined], 20⟩, ⟨[.explosivesExpert], 40⟩]

#guard rawMonthlyPoints jrcMonth == 600 + 240 + 200
#guard monthlyPoints false jrcMonth == 1040
-- Art. 5 with Art. 2 of Regulation 300/76: the same official also on shiftwork.
#guard monthlyPoints true jrcMonth == 600

-- Art. 5: a heavy month above the cap.
#guard monthlyPoints false [⟨[.fireSuit, .height], 40⟩] == 1500

-- Art. 2: amounts with the AST 1 step 1 salary of 1 July 2025 (EUR 3 754,39).
#guard pointsToCents 1 referenceSalaryCents == 120
#guard monthlyAllowanceCents false jrcMonth referenceSalaryCents 10000 == 124946
#guard monthlyAllowanceCents true jrcMonth referenceSalaryCents 10000 == 72084
-- Art. 2: with a correction coefficient of 110 %.
#guard monthlyAllowanceCents true jrcMonth referenceSalaryCents 11000 == 79292

-- Art. 2, footnote, and Arts. 8 and 9: dates.
#guard entry == ⟨2004, 5, 1⟩
#guard repealDate1799 == ⟨2004, 5, 1⟩
#guard transitionalReference ⟨2004, 4, 30⟩ == false
#guard transitionalReference ⟨2005, 7, 1⟩ == true
#guard transitionalReference ⟨2026, 7, 1⟩ == false

-- Art. 6 and Art. 7.
#guard applies .contract == true
#guard byAnalogy .official == false
#guard reportMonth == 4

-- Annex: listed and arduous.
#guard annexQualifies .toxic .handling true true == true
#guard annexQualifies .dirty .technicalProcess false true == false

end EuLaw.Institutions.StaffSpecialAllowancesTests
