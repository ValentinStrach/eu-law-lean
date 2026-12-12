import EuLawLean.Agriculture.FarmAnimals

/-!
# Tests for the protection of animals kept for farming purposes, Directive 98/58/EC

Realistic cases for scope (Arts. 1 and 2), the owner's duty (Art. 3), the Annex conditions
(Art. 4: inspections, records, housing, equipment, feeding, breeding) and the deadlines
(Arts. 5, 6, 10 and 11).
-/

namespace EuLaw.Agriculture.FarmAnimals.Tests

open EuLaw.Time
open EuLaw.Agriculture.FarmAnimals

/-! ## Scope -/

-- A dairy cow, a farmed salmon, a mink kept for fur, a farmed snail, a show jumping horse,
-- a laboratory pig, a wild deer, and a pet rabbit.
def dairyCow : Animal := ⟨.mammal, .food, false, false, false⟩
def salmon : Animal := ⟨.fish, .food, false, false, false⟩
def mink : Animal := ⟨.mammal, .fur, false, false, false⟩
def snail : Animal := ⟨.invertebrate, .food, false, false, false⟩
def showHorse : Animal := ⟨.mammal, .otherFarming, false, true, false⟩
def labPig : Animal := ⟨.mammal, .food, false, false, true⟩
def wildDeer : Animal := ⟨.mammal, .food, true, false, false⟩
def petRabbit : Animal := ⟨.mammal, .nonFarming, false, false, false⟩
def farmedCrocodile : Animal := ⟨.reptile, .skin, false, false, false⟩

#guard dairyCow.inScope && dairyCow.annexApplies
#guard mink.annexApplies
-- Art. 2(1) and Art. 4: fish and reptiles are animals in scope, but the Annex does not apply.
#guard salmon.inScope && !salmon.annexApplies
#guard farmedCrocodile.inScope && !farmedCrocodile.annexApplies
-- Art. 1(2)(a) to (d).
#guard !snail.inScope
#guard !showHorse.inScope
#guard !labPig.inScope
#guard !wildDeer.inScope
-- Art. 2(1): not kept for farming purposes.
#guard !petRabbit.inScope

-- Art. 2(2): a contractor in charge of the herd for two weeks is a keeper.
#guard Person.isOwnerOrKeeper ⟨false, true, true⟩
#guard !Person.isOwnerOrKeeper ⟨false, false, false⟩

-- Art. 1(3): pigs are governed by Directive 91/630/EEC and by this Directive.
#guard applicableRules ⟨.mammal, .food, false, false, false⟩ [.pigs] == [.general, .pigs]
#guard applicableRules snail [] == []

/-! ## Art. 3 -/

#guard Care.compliant ⟨true, false⟩
#guard !Care.compliant ⟨true, true⟩
#guard !Care.compliant ⟨false, false⟩

/-! ## Annex 2 and 13: inspections in the first week of March 2027 -/

def mar1 : Date := ⟨2027, 3, 1⟩
def mar7 : Date := ⟨2027, 3, 7⟩
def fullWeek : List Date := [⟨2027, 3, 1⟩, ⟨2027, 3, 2⟩, ⟨2027, 3, 3⟩, ⟨2027, 3, 4⟩, ⟨2027, 3, 5⟩, ⟨2027, 3, 6⟩, ⟨2027, 3, 7⟩]
-- The farmer skipped Thursday 4 March.
def missedDay : List Date := [⟨2027, 3, 1⟩, ⟨2027, 3, 2⟩, ⟨2027, 3, 3⟩, ⟨2027, 3, 5⟩, ⟨2027, 3, 6⟩, ⟨2027, 3, 7⟩]

def broilerLog : InspectionLog := ⟨.frequentAttention, fullWeek, mar1, mar7, false⟩
def gappyLog : InspectionLog := ⟨.frequentAttention, missedDay, mar1, mar7, false⟩
-- Extensive sheep on hill grazing, checked twice that week: intervals judged sufficient.
def hillSheepLog : InspectionLog := ⟨.other, [⟨2027, 3, 2⟩, ⟨2027, 3, 6⟩], mar1, mar7, true⟩

#guard broilerLog.compliant
#guard !gappyLog.compliant
#guard hillSheepLog.compliant
-- Annex 2: the same sparse log fails for a system needing frequent attention.
#guard !InspectionLog.compliant { hillSheepLog with system := .frequentAttention }

-- Annex 13: a mechanically ventilated pig house, inspected daily, with backup and tested alarm.
def ventilation : Equipment := ⟨fullWeek, mar1, mar7, false, false, false, true, true, true, true⟩
def noAlarm : Equipment := ⟨fullWeek, mar1, mar7, false, false, false, true, true, false, false⟩
-- A broken drinker line found on 3 March: animals given water by hand while awaiting a part.
def drinkerFault : Equipment := ⟨fullWeek, mar1, mar7, true, false, true, false, false, false, false⟩
def drinkerIgnored : Equipment := ⟨fullWeek, mar1, mar7, true, false, false, false, false, false, false⟩
def feederUnchecked : Equipment := ⟨missedDay, mar1, mar7, false, false, false, false, false, false, false⟩

#guard ventilation.compliant
#guard !noAlarm.compliant
#guard drinkerFault.compliant
#guard !drinkerIgnored.compliant
#guard !feederUnchecked.compliant

/-! ## Annex 5 and 6: records -/

-- A medicine record made on 15 March 2027 is kept until 14 March 2030 inclusive.
#guard retentionEnd ⟨2027, 3, 15⟩ == ⟨2030, 3, 15⟩
#guard mustRetain ⟨2027, 3, 15⟩ ⟨2030, 3, 14⟩
#guard !mustRetain ⟨2027, 3, 15⟩ ⟨2030, 3, 15⟩
-- Leap day entry: three years on lands in 2027 (the calendar API clamps the day).
#guard retentionEnd ⟨2024, 2, 29⟩ == ⟨2027, 2, 28⟩
#guard mustRetain ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩

#guard Records.compliant ⟨true, true, false, true⟩
-- Mortalities not recorded, and no equivalent register.
#guard !Records.compliant ⟨true, false, false, true⟩
-- Annex 5: the veterinary medicines register required by other rules suffices.
#guard Records.compliant ⟨false, false, true, true⟩
-- Annex 6: records refused to the inspector.
#guard !Records.compliant ⟨true, true, false, false⟩

/-! ## Annex 7 to 12: housing -/

def cowShed : Housing := ⟨true, false, false, true, true, true, true, false, true, true, true, false⟩
-- A windowless shed with lights on round the clock.
def noDarkPeriod : Housing := { cowShed with restFromArtificialLight := false }
-- A tethered cow without appropriate space.
def crampedTether : Housing := { cowShed with tetheredOrConfined := true }
-- Outdoor pigs with huts against the weather; the same without protection.
def outdoorPigs : Housing := ⟨true, false, false, false, false, false, false, false, false, false, false, true⟩
def exposedPigs : Housing := { outdoorPigs with outdoorProtection := false }

#guard cowShed.compliant
#guard !noDarkPeriod.compliant
#guard !crampedTether.compliant
#guard outdoorPigs.compliant
#guard !exposedPigs.compliant

/-! ## Annex 14 to 18: feeding -/

def goodFeeding : Feeding := ⟨true, true, true, true, true, [(.therapeutic, false), (.prophylactic, false)]⟩
-- An unproven growth additive administered for another purpose.
def unprovenAdditive : Feeding := ⟨true, true, true, true, true, [(.other, false)]⟩
def provenAdditive : Feeding := ⟨true, true, true, true, true, [(.other, true)]⟩
def noWater : Feeding := { goodFeeding with water := false }

#guard goodFeeding.compliant
#guard !unprovenAdditive.compliant
#guard provenAdditive.compliant
#guard !noWater.compliant

/-! ## Annex 19 to 21 -/

#guard mutilationLaw true == .pigsDirective
#guard mutilationLaw false == .national
-- Artificial insemination: momentary discomfort, allowed nationally.
#guard BreedingProcedure.permitted ⟨true, true, true⟩
#guard !BreedingProcedure.permitted ⟨true, true, false⟩
#guard !BreedingProcedure.permitted ⟨true, false, true⟩
#guard BreedingProcedure.permitted ⟨false, false, false⟩

/-! ## Whole holding (non-vacuity) -/

def goodRecords : Records := ⟨true, true, false, true⟩
def dairyFarm : Conditions := ⟨true, broilerLog, true, true, goodRecords, cowShed, [ventilation], goodFeeding, [⟨true, true, true⟩], true⟩
def badGenetics : Conditions := ⟨true, broilerLog, true, true, goodRecords, cowShed, [ventilation], goodFeeding, [], false⟩
def understaffed : Conditions := ⟨false, broilerLog, true, true, goodRecords, cowShed, [ventilation], goodFeeding, [], true⟩

#guard dairyFarm.annexCompliant
#guard !badGenetics.annexCompliant
#guard !understaffed.annexCompliant
#guard compliant dairyCow ⟨true, false⟩ dairyFarm
#guard !compliant dairyCow ⟨true, false⟩ understaffed
#guard !compliant dairyCow ⟨true, true⟩ dairyFarm
-- Art. 4: the salmon farm is checked against Art. 3 only.
#guard compliant salmon ⟨true, false⟩ understaffed
#guard !compliant salmon ⟨false, false⟩ dairyFarm
-- Art. 1(2): the laboratory pig is outside the Directive.
#guard compliant labPig ⟨false, true⟩ understaffed

/-! ## Deadlines -/

#guard inForce == ⟨1998, 8, 8⟩
#guard transposedInTime ⟨1999, 12, 31⟩
#guard !transposedInTime ⟨2000, 1, 1⟩
#guard mayApplyStricter ⟨2000, 1, 1⟩
#guard !mayApplyStricter ⟨1999, 12, 31⟩
#guard commissionReportDue 3 == ⟨2013, 8, 8⟩
-- Art. 6(2): the report on 2026 inspections is due by 31 August 2027.
#guard annualReportDue 2026 == ⟨2027, 8, 31⟩
#guard AnnualReport.compliant ⟨true, true, true, ⟨2027, 8, 31⟩⟩ 2026
#guard !AnnualReport.compliant ⟨true, true, true, ⟨2027, 9, 1⟩⟩ 2026
#guard !AnnualReport.compliant ⟨true, true, false, ⟨2027, 6, 30⟩⟩ 2026

end EuLaw.Agriculture.FarmAnimals.Tests
