import EuLawLean.Environment.AmbientExposure

/-! # Directive (EU) 2024/2881, Art. 13 and Annex I Sections 2 and 5 -/

namespace EuLaw.Environment.AmbientAir

#guard aot40 [(4, 17, ug 110), (5, 7, ug 95), (5, 8, ug 85), (6, 12, ug 80),
  (7, 19, ug 110), (7, 20, ug 99), (8, 8, ug 101)] == ug 35
#guard ozoneDays [⟨ug 960, 8⟩, ⟨ug 960 + 1, 8⟩] == some 1
#guard ozoneDays [] == none
#guard ozoneHealth 2029 [some 30, some 20, none] == some true
#guard ozoneHealth 2030 [some 30, some 20, none] == some false
#guard ozoneHealth 2030 [some 18, none, none] == some true
#guard ozoneHealth 2030 [some 19, some 18, some 18] == some false
#guard ozoneHealth 2030 [none, none, none] == none
#guard ozoneVegetation [some (ug 18000), none, some (ug 17000), none, none] == none
#guard ozoneVegetation [some (ug 19000), some (ug 18000), some (ug 17000),
  none, none] == some true
#guard ozoneVegetation [some (ug 19000 + 1), some (ug 18000), some (ug 17000),
  none, none] == some false
#guard ozoneObjectives (List.replicate 3 ⟨ug 101, 1⟩ ++ List.replicate 362 ⟨ug 100, 1⟩)
  (ug 6000 + 1) == some (true, false)
#guard ozoneObjectives (List.replicate 4 ⟨ug 101, 1⟩ ++ List.replicate 361 ⟨ug 98, 1⟩)
  (ug 6000) == some (false, true)

#guard indicatorYears 2030 true true == [2018, 2019]
#guard indicatorYears 2031 true true == [2019, 2021]
#guard indicatorYears 2032 true true == [2021, 2022]
#guard indicatorYears 2033 true true == [2021, 2022, 2023]
#guard indicatorYears 2031 true false == [2019, 2020, 2021]
#guard indicatorYears 2030 false true == [2028, 2029, 2030]
#guard reductionBand .pm25 ⟨ug 30 - 1, 3⟩ == (90, some (ng 8500))
#guard reductionBand .pm25 ⟨ug 30, 3⟩ == (85, some (ug 9))
#guard reductionBand .pm25 ⟨ug 36 - 1, 3⟩ == (85, some (ug 9))
#guard reductionBand .pm25 ⟨ug 36, 3⟩ == (75, none)
#guard reductionBand .no2 ⟨ug 60 - 1, 3⟩ == (85, some (ug 15))
#guard reductionBand .no2 ⟨ug 60, 3⟩ == (75, none)

-- The smaller of the percentage result and the absolute cap governs.
#guard reductionMet .pm25 ⟨ng 9900, 1⟩ ⟨ng 8500, 1⟩
#guard !reductionMet .pm25 ⟨ng 9900, 1⟩ ⟨ng 8500 + 1, 1⟩
#guard reductionMet .pm25 ⟨ug 9, 1⟩ ⟨ng 8100, 1⟩
#guard !reductionMet .pm25 ⟨ug 9, 1⟩ ⟨ng 8100 + 1, 1⟩
#guard !reductionMet .pm25 ⟨ug 11, 1⟩ ⟨ug 9 + 1, 1⟩
#guard reductionMet .pm25 ⟨ug 16, 1⟩ ⟨ug 12, 1⟩
#guard !reductionMet .no2 ⟨ug 19, 1⟩ ⟨ug 15 + 1, 1⟩
#guard reductionMet .no2 ⟨ug 24, 1⟩ ⟨ug 18, 1⟩
#guard !reductionMet .no2 ⟨ug 72, 3⟩ ⟨ug 54 + 1, 3⟩
#guard reductionMet .no2 ⟨ug 9, 1⟩ ⟨ug 10, 1⟩
#guard reductionMet .pm25 ⟨ug 4, 1⟩ ⟨ug 5, 1⟩

private def lowerIn2020 (year : Nat) : Option Nat :=
  some (if year == 2020 then ug 6 else ug 12)

#guard exposureCheck .pm25 2029 false lowerIn2020 (fun _ => some (ug 12)) == none
#guard exposureCheck .pm25 2030 true lowerIn2020 (fun _ => some (ug 9)) == some true
#guard exposureCheck .pm25 2030 false lowerIn2020 (fun _ => some (ug 9)) == some false
#guard exposureCheck .pm25 2030 true (fun _ => none) (fun _ => some (ug 9)) == none
#guard exposureCheck .pm25 2030 false (fun _ => none) (fun _ => some (ug 5)) == some true
#guard exposureCheck .pm25 2030 false lowerIn2020
  (fun y => if y == 2028 then none else some (ug 4)) == none

end EuLaw.Environment.AmbientAir
