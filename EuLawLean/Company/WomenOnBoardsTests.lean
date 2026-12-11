import EuLawLean.Company.WomenOnBoards

/-!
# Directive (EU) 2022/2381: tests

Fictitious listed companies run through `EuLaw.Company.WomenOnBoards`: scope and the SME test,
the Annex target numbers, unitary and dual boards against the 40 % and 33 % objectives, the
selection priority, reporting, suspension under Art. 12 and the dates. National choices (the
objective, suspension, national reporting, national laws) are assumptions of the tests, not the
law of a particular Member State.
-/

namespace EuLaw.Company.WomenOnBoardsTests

open EuLaw.Time EuLaw.Company.WomenOnBoards

-- Dates (Arts. 5, 11 to 14)
#guard entryIntoForce == ⟨2022, 12, 27⟩
#guard inForce ⟨2022, 12, 26⟩ == false
#guard inForce ⟨2026, 12, 11⟩ == true
#guard inForce ⟨2038, 12, 31⟩ == true
#guard inForce ⟨2039, 1, 1⟩ == false
#guard objectiveDue ⟨2026, 6, 29⟩ == false
#guard objectiveDue ⟨2026, 6, 30⟩ == true
#guard memberStateReport 0 == ⟨2025, 12, 29⟩
#guard memberStateReport 1 == ⟨2027, 12, 29⟩
#guard commissionSuspensionReport 0 == ⟨2026, 12, 29⟩
#guard commissionReview 0 == ⟨2030, 12, 31⟩
#guard penaltiesNotificationDeadline == ⟨2024, 12, 28⟩

-- Scope (Arts. 2 to 4); figures in euro
def bigListed : Company := ⟨"FR", ["FR", "DE"], ⟨900000000, 2000000000, 12000⟩⟩
def smallListed : Company := ⟨"EE", ["EE"], ⟨20000000, 30000000, 120⟩⟩
def fewStaffBigTurnover : Company := ⟨"NL", ["NL"], ⟨40000000, 80000000, 200⟩⟩
def fewStaffBigBoth : Company := ⟨"NL", ["NL"], ⟨60000000, 80000000, 200⟩⟩
def unlisted : Company := ⟨"IT", [], ⟨900000000, 2000000000, 12000⟩⟩
def listedOnlyAbroad : Company := ⟨"IE", ["US"], ⟨900000000, 2000000000, 12000⟩⟩
def foreignListedInEU : Company := ⟨"NO", ["DE"], ⟨900000000, 2000000000, 12000⟩⟩
#guard inScope bigListed == true
#guard competentState bigListed == "FR"
#guard inScope smallListed == false
-- 200 staff, turnover above EUR 50 million, balance sheet within EUR 43 million: still an SME.
#guard inScope fewStaffBigTurnover == false
#guard inScope fewStaffBigBoth == true
#guard inScope unlisted == false
#guard inScope listedOnlyAbroad == false
#guard inScope foreignListedInEU == false
-- Exactly 250 employees is not "less than 250".
#guard isSME ⟨1000000, 1000000, 250⟩ == false
#guard isSME ⟨1000000, 1000000, 249⟩ == true
#guard isSME ⟨43000000, 50000001, 249⟩ == true
#guard isSME ⟨43000001, 50000001, 249⟩ == false

-- Annex (Art. 5(3))
#guard target .nonExecutive40 1 == 0
#guard target .nonExecutive40 2 == 0
#guard target .nonExecutive40 4 == 1
#guard target .nonExecutive40 7 == 3
#guard target .nonExecutive40 22 == 9
#guard target .allDirectors33 7 == 2
#guard target .allDirectors33 11 == 4
#guard target .allDirectors33 30 == 10
-- Beyond the Annex: 40 % of 31 is 12.4, so 12; 33 % of 40 is 13.2, so 13.
#guard target .nonExecutive40 31 == 12
#guard target .allDirectors33 40 == 13
-- The rounding tie at 50 positions (16.5): the higher number is taken (assumption).
#guard target .allDirectors33 50 == 17

-- A German-style dual board: supervisory board of 12 (4 women), management board of 4 men.
def dual : List Director :=
  List.replicate 4 { sex := .female, body := .supervisoryBoard } ++
  List.replicate 8 { sex := .male, body := .supervisoryBoard } ++
  List.replicate 4 { sex := .male, body := .managementBoard }
#guard nonExecutiveSeats dual == ⟨4, 8⟩
#guard allSeats dual == ⟨4, 12⟩
#guard (nonExecutiveSeats dual).underrepresented == some .female
#guard achieves .nonExecutive40 dual == false
#guard achieves .allDirectors33 dual == false
-- One more woman on the supervisory board in place of a man reaches 5 of 12.
def dual2 : List Director :=
  List.replicate 5 { sex := .female, body := .supervisoryBoard } ++
  List.replicate 7 { sex := .male, body := .supervisoryBoard } ++
  List.replicate 4 { sex := .male, body := .managementBoard }
#guard achieves .nonExecutive40 dual2 == true
#guard achieves .allDirectors33 dual2 == true
#guard onPublicList dual2 == true

-- A unitary board of 9, three executive, where men are underrepresented.
def unitary : List Director :=
  List.replicate 2 { sex := .female, body := .unitaryBoard, dailyManagement := true } ++
  [{ sex := .male, body := .unitaryBoard, dailyManagement := true }] ++
  List.replicate 4 { sex := .female, body := .unitaryBoard } ++
  List.replicate 2 { sex := .male, body := .unitaryBoard, employeeRepresentative := true }
#guard (allSeats unitary).underrepresented == some .male
#guard achieves .allDirectors33 unitary == true
#guard achieves .nonExecutive40 unitary == true

-- National choices and duties (Arts. 5(2), 6, 7, 12)
def msA : MSChoice := { objective := .nonExecutive40 }
def msB : MSChoice := { objective := .allDirectors33 }
def msSuspended : MSChoice := { objective := .nonExecutive40, art6Suspended := true }
def msSuspendedReporting : MSChoice :=
  { objective := .nonExecutive40, art6Suspended := true, nationalReporting := true }
#guard executiveObjectivesRequired msA == true
#guard executiveObjectivesRequired msB == false
#guard executiveObjectivesRequired msSuspended == false
#guard selectionDutyApplies msA dual == true
#guard selectionDutyApplies msA dual2 == false
#guard selectionDutyApplies msB dual == true
#guard selectionDutyApplies msSuspended dual == false
#guard reportContents msA dual2 true == [.composition, .measuresTaken]
def fullReport : List ReportItem :=
  [.composition, .measuresTaken, .reasonsForShortfall, .remedialMeasures]
#guard reportContents msA dual2 false == fullReport
#guard reportContents msB dual true == fullReport
#guard reportContents msSuspended dual false == [.composition, .measuresTaken]
#guard reportContents msSuspendedReporting dual false == []
#guard inGovernanceStatement msA true == true
#guard inGovernanceStatement msSuspendedReporting true == false

-- Selection (Art. 6)
def noOverride : Override := ⟨false, false, false⟩
def diversityOverride : Override := ⟨true, true, true⟩
def partialOverride : Override := ⟨true, false, true⟩
#guard select .female .male .female .equallyQualified noOverride == .female
#guard select .female .male .female .equallyQualified partialOverride == .female
#guard select .female .male .female .equallyQualified diversityOverride == .male
#guard select .female .male .female .firstBetter noOverride == .male
#guard select .male .male .female .equallyQualified noOverride == .male
#guard infoOnRequest true false == [.criteria, .comparativeAssessment]
#guard infoOnRequest true true == [.criteria, .comparativeAssessment, .tiltingConsiderations]
#guard infoOnRequest false true == []
#guard burdenOnCompany true true true == true
#guard burdenOnCompany true false true == false
def process : SelectionProcess := ⟨true, true, true, true, true, false⟩
#guard process.compliant == false
#guard { process with votersInformed := true }.compliant == true

-- Penalties and more favourable provisions (Arts. 8 and 9)
#guard penaltyAvailable .fine .art7 == true
#guard penaltyAvailable .annulment .art6 == true
#guard penaltyAvailable .annulment .art7 == false
#guard penaltyAvailable .fine .art5_1 == false
#guard liable true false == false
#guard moreFavourable .allDirectors33 40 == true
#guard moreFavourable .nonExecutive40 33 == false

-- Suspension (Art. 12)
#guard factualCondition ⟨310, 690⟩ ⟨0, 0⟩ == true
#guard factualCondition ⟨290, 710⟩ ⟨240, 760⟩ == false
#guard factualCondition ⟨290, 710⟩ ⟨260, 740⟩ == true
-- A national law requiring the number closest to 30 % of non-executive positions, capped at
-- 39 %, with enforcement and objectives for the others (assumed).
def law30 : NationalLaw := ⟨fun n => closestCapped 30 39 n, fun _ => 0, true, true⟩
-- The same law rounding down (30 % of 10 seats is 3, of 12 seats 3.6 gives 3, not 4).
def law30Down : NationalLaw := ⟨fun n => 30 * n / 100, fun _ => 0, true, true⟩
#guard legalCondition law30 20 == true
#guard legalCondition law30Down 20 == false
#guard legalCondition { law30 with effectiveEnforcement := false } 20 == false
#guard maySuspend ⟨2021, 1, 1⟩ true false == true
#guard maySuspend ⟨2022, 12, 27⟩ false true == true
#guard maySuspend ⟨2022, 12, 28⟩ true true == false
#guard maySuspend ⟨2020, 1, 1⟩ false false == false
#guard art6ResumesBy ⟨2027, 3, 15⟩ == ⟨2027, 9, 15⟩
#guard art6ResumesBy ⟨2027, 8, 31⟩ == ⟨2028, 2, 29⟩

end EuLaw.Company.WomenOnBoardsTests
