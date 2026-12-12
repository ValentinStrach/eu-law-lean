import EuLawLean.Climate.ActivityLevels

/-!
# Regulation (EU) 2019/1842, Arts. 4 to 6a and Annex I
Regression cases including Commission Guidance Document 7 (23 January 2026), Annex 2.
-/

namespace EuLaw.Climate.ActivityLevels.Tests

-- Art. 4(2), Art. 5(5). Calendar years of a new entrant.
#guard basis 2025 2024 == none
#guard basis 2025 2025 == some .current
#guard basis 2025 2026 == some .current
#guard basis 2025 2027 == some .historical
#guard average 2025 2027 ⟨80, 90⟩ == none
#guard average 2025 2028 ⟨90, 79⟩ == some (169 / 2)

private def productYear (year : Nat) (applied : Rat) (w : Window) : Option Rat :=
  (review year 100000 applied w .product [] fun v => nearest v.level).map Values.level

-- Art. 5(1)-(3), GD7 example 1. In 2026 the previous period's basis is discarded.
#guard productYear 2026 81500 ⟨80000, 90000⟩ == some 100000
#guard productYear 2027 100000 ⟨90000, 79000⟩ == some 84500
#guard productYear 2028 84500 ⟨79000, 110000⟩ == some 100000
#guard productYear 2029 100000 ⟨110000, 110000⟩ == some 100000
#guard productYear 2030 100000 ⟨110000, 124000⟩ == some 117000
#guard productYear 2025 100000 ⟨110000, 124000⟩ == none
#guard productYear 2031 100000 ⟨110000, 124000⟩ == none

-- Art. 5(2). A half unit can change the interval. Keep the unrounded basis.
#guard productYear 2028 117000 ⟨120000, 120000⟩ == some 117000
#guard productYear 2028 117000 ⟨120000, 120001⟩ == some (240001 / 2)
#guard productYear 2028 83000 ⟨80000, 80000⟩ == some 83000
#guard productYear 2028 83000 ⟨80000, 79999⟩ == some (159999 / 2)
#guard productYear 2028 83000 ⟨117000, 117000⟩ == some 117000
#guard productYear 2028 121000 ⟨118000, 118000⟩ == some 118000
#guard productYear 2028 83000 ⟨85000, 85000⟩ == some 100000

-- Art. 5(1a), Annex I. GD7 example 9, ceramics. Large actual drops in fuel
-- and process emissions, only a 5% drop in production. Neither HAL changes.
private def fuel := expected [⟨600, 10000, ⟨9000, 10000⟩, .fuelOrProcess⟩] ⟨0, 0⟩
private def process := expected [⟨1500, 10000, ⟨9000, 10000⟩, .fuelOrProcess⟩] ⟨0, 0⟩
#guard fuel.map Window.mean == some 570
#guard process.map Window.mean == some 1425
#guard activityProposal 600 600 ⟨400, 400⟩ (.fallback fuel) == some 600
#guard activityProposal 1500 1500 ⟨300, 300⟩ (.fallback process) == some 1500

-- GD7 example 10. Separate attributions distinguish fuel from process emissions.
private def splitProducts (first second : Rat) :=
  expected [⟨first, 10000, ⟨8000, 8000⟩, .fuelOrProcess⟩, ⟨second, 8500, ⟨7600, 7600⟩, .fuelOrProcess⟩] ⟨0, 0⟩
#guard activityProposal 600 600 ⟨495, 495⟩ (.fallback (splitProducts 200 400)) == some 600
#guard activityProposal 1500 1500 ⟨290, 290⟩ (.fallback (splitProducts 1200 300)) ==
  some (960 + 300 * 7600 / 8500)
#guard (expected [⟨20, 3, ⟨2, 4⟩, .fuelOrProcess⟩] ⟨10, 4⟩).map Window.mean == some 27
#guard (expected [⟨20, 0, ⟨2, 4⟩, .fuelOrProcess⟩] ⟨10, 4⟩).isNone
#guard activityProposal 100 100 ⟨85, 85⟩ (.fallback none) == some 100
#guard activityProposal 100 100 ⟨84, 85⟩ (.fallback none) == none
#guard activityProposal 0 0 ⟨10, 10⟩ .product == none

-- GD7 example 13. Product-specific eligibility, plus 20 TJ of exported heat.
-- Keep fractions exact. The guidance displays the resulting total as 368 TJ.
private def heat := expected
  [⟨600, 10000, ⟨9500, 9500⟩, .heat (some ⟨300, 200⟩) (some ⟨300, 200⟩)⟩,
   ⟨10, 400, ⟨300, 300⟩, .heat (some ⟨7, 2⟩) (some ⟨7, 2⟩)⟩] ⟨20, 20⟩
#guard heat.map Window.mean == some (342 + 35 / 6 + 20)
#guard heat.map (fun x => nearest x.mean) == some 368
#guard activityProposal 630 630 ⟨327, 327⟩ (.fallback heat) == some (342 + 35 / 6 + 20)
#guard (expected [⟨500, 100, ⟨100, 100⟩, .heat (some ⟨300, 200⟩) (some ⟨500, 0⟩)⟩]
  ⟨0, 0⟩).map Window.mean == some 400
#guard (expected [⟨500, 100, ⟨100, 100⟩, .heat none (some ⟨500, 0⟩)⟩] ⟨0, 0⟩).isNone
#guard eligiblePart 20 ⟨0, 0⟩ == none
#guard eligiblePart 0 ⟨0, 0⟩ == some 0

-- Art. 6(4), Art. 6a. Illustrative deduction parameter and current-year formula.
-- The activity increase adds 1000, the deduction takes away 701 or 700.
private def withDeduction (newAmount : Rat) : Option Values :=
  review 2027 5000 5000 ⟨6000, 6000⟩ .product
    [⟨2000, 2000, ⟨newAmount, newAmount⟩⟩] fun v =>
      nearest (v.level - v.parameters.headD 0)

#guard withDeduction 2701 == some ⟨5000, [2000]⟩
#guard withDeduction 2700 == some ⟨6000, [2700]⟩
#guard withDeduction 3300 == some ⟨6000, [3300]⟩
#guard withDeduction 2300 == some ⟨6000, [2000]⟩
#guard preliminary 2026 1000 true 1000 == 975
#guard preliminary 2030 300 true 1000 == 155
#guard preliminary 2030 300 false 1000 == 300
#guard review 2026 1500 1500 ⟨1800, 1800⟩ .product []
    (fun v => preliminary 2026 1000 true v.level) == some ⟨1500, []⟩
#guard review 2026 1500 1500 ⟨1800, 1800⟩ .product []
    (fun v => preliminary 2026 1000 false v.level) == some ⟨1800, []⟩

-- Art. 5(4), (6). The Art. 6a floor does not shield small amounts at cessation.
#guard cessation 2027 ⟨2028, 2, 29⟩ 366 == 366
#guard cessation 2028 ⟨2028, 2, 29⟩ 366 == 60
#guard cessation 2028 ⟨2028, 12, 31⟩ 366 == 366
#guard cessation 2026 ⟨2026, 1, 1⟩ 365 == 1
#guard cessation 2029 ⟨2028, 12, 31⟩ 150 == 0
#guard installation [100, 5000, 60, 0] == 5160

end EuLaw.Climate.ActivityLevels.Tests
