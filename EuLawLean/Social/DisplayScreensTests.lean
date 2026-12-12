import EuLawLean.Social.DisplayScreens

/-!
# Tests: Directive 90/270/EEC, work with display screen equipment

Concrete cases checked at build time. The workers, offices and national parameters are invented
illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.DisplayScreensTests

open EuLaw.Time
open EuLaw.Social
open EuLaw.Social.DisplayScreens

/-! ## Scope (Arts. 1 and 2) -/

def office : OccupationalSafety.Activity := {}
def officePC : Equipment := {}
def busTicketScreen : Equipment := { onBoardMeansOfTransport := true }
def craneCab : Equipment := { cab := .vehicleOrMachinery }
def tvEditing : Equipment := { display := .filmRecordings, cab := .broadcastImageProcessing }
def kiosk : Equipment := { mainlyPublicUse := true }
def laptopOccasional : Equipment := { portable := true, prolongedUseAtWorkstation := false }
def laptopDocked : Equipment := { portable := true }
def till : Equipment := { smallDisplayForDirectUse := true }
def oldTypewriter : Equipment := { traditionalTypewriter := true }
def noScreen : Equipment := { display := .none }

-- Art. 2(a): an office computer is covered.
#guard officePC.covered
-- Art. 1(3)(a) to (f): each excluded category.
#guard craneCab.covered == false
#guard busTicketScreen.covered == false
#guard kiosk.covered == false
#guard laptopOccasional.covered == false
#guard till.covered == false
#guard oldTypewriter.covered == false
#guard till.exclusionsMet == [.smallDisplay]
-- Art. 1(3)(d): a laptop in prolonged use at a workstation is covered.
#guard laptopDocked.covered
-- C-11/99: film editing for television is covered.
#guard tvEditing.covered
-- Art. 2(a): no screen, no display screen equipment.
#guard noScreen.covered == false

def clerk : DSEUser := ⟨{ employed := true }, true⟩
def occasionalUser : DSEUser := ⟨{ employed := true }, false⟩
def nanny : DSEUser := ⟨{ employed := true, domesticServant := true }, true⟩
def apprentice : DSEUser := ⟨{ traineeOrApprentice := true }, true⟩

-- Art. 2(c).
#guard clerk.isWorker
#guard occasionalUser.isWorker == false
#guard nanny.isWorker == false
#guard apprentice.isWorker
#guard protectedWorker office officePC clerk
#guard protectedWorker office till clerk == false

-- Art. 2(c), C-74/95 para. 30: an invented national definition, 4 hours on 5 days.
def fourHours : NationalCriterion := ⟨240, 5⟩
#guard fourHours.meets 300 5
#guard fourHours.meets 239 5 == false
#guard fourHours.meets 480 4 == false

/-! ## Art. 3 and Art. 6(1), Art. 8 -/

def analysis2026 : Analysis := ⟨true, true, true, true, 2, 2, true⟩
#guard analysis2026.ok
#guard ({ analysis2026 with mentalStress := false }).ok == false
#guard ({ analysis2026 with risksRemedied := 1 }).ok == false
#guard ({ analysis2026 with combinedEffectsConsidered := false }).ok == false
def singleRisk : Analysis := ⟨true, true, true, true, 1, 1, false⟩
#guard singleRisk.ok
#guard (Participation.ok ⟨true, true, true⟩)
#guard (Participation.ok ⟨true, true, false⟩) == false

/-! ## Art. 6(2): training -/

def startDay : Date := ⟨2026, 1, 5⟩
def newSoftware : Date := ⟨2026, 6, 1⟩
#guard trainingOk startDay [] [⟨2026, 1, 2⟩]
#guard trainingOk startDay [] [⟨2026, 1, 6⟩] == false
#guard trainingOk startDay [newSoftware] [⟨2026, 1, 2⟩, ⟨2026, 5, 28⟩]
#guard trainingOk startDay [newSoftware] [⟨2026, 1, 2⟩, ⟨2026, 6, 15⟩] == false
#guard trainingOk startDay [newSoftware] [⟨2026, 1, 5⟩] == false

/-! ## Art. 7: daily work routine -/

-- An invented national rule: at most 2 hours of continuous screen work, interruptions of at
-- least 15 minutes.
def rule : BreakRule := ⟨120, 15⟩
def goodDay : List Segment :=
  [.screen 110, .pause 15, .screen 90, .otherActivity 30, .screen 120, .pause 60, .screen 100]
def badDay : List Segment := [.screen 110, .pause 5, .screen 90, .pause 60, .screen 120]
#guard routineOk rule goodDay
#guard screenTime goodDay == 420
-- A 5-minute pause does not interrupt: 200 minutes of continuous work.
#guard longestRun 15 0 badDay == 200
#guard routineOk rule badDay == false
#guard routineOk rule [.screen 480] == false
#guard routineOk rule []

/-! ## Arts. 4, 5 and the Annex -/

def oldDesk : Workstation := { putIntoService := ⟨1991, 3, 1⟩ }
def newDesk : Workstation := { putIntoService := ⟨2026, 3, 1⟩ }
def tablet : Workstation := { putIntoService := ⟨2026, 3, 1⟩, hasKeyboard := false }
def noTask : Requirement → Bool := fun _ => false

-- Art. 5: the 1991 workstation is due from 31 December 1996, not before.
#guard annexDeadline oldDesk.putIntoService == ⟨1996, 12, 31⟩
#guard annexDue oldDesk ⟨1996, 12, 30⟩ == false
#guard annexDue oldDesk ⟨1996, 12, 31⟩
-- Art. 4: the boundary days.
#guard annexDeadline ⟨1992, 12, 31⟩ == ⟨1996, 12, 31⟩
#guard annexDeadline ⟨1993, 1, 1⟩ == ⟨1993, 1, 1⟩
#guard annexDue newDesk ⟨2026, 3, 1⟩
#guard annexDue newDesk ⟨2026, 2, 28⟩ == false
-- C-74/95 ruling 2: an unused workstation is still due.
#guard annexDue { newDesk with usedByDSEWorker := false } ⟨2026, 3, 2⟩

-- Annex: a desk with everything except an adjustable seat back.
def allButSeatBack : Requirement → Bool := fun r => r != .seatBackAdjustable
#guard annexCompliant newDesk noTask allButSeatBack == false
#guard gaps newDesk noTask allButSeatBack == [.seatBackAdjustable]
#guard annexBreach newDesk ⟨2026, 4, 1⟩ noTask allButSeatBack
-- Annex, preliminary remark: no chair at a standing workstation, so no chair duty.
#guard annexCompliant { newDesk with hasChair := false } noTask allButSeatBack
-- Annex, preliminary remark: the task precludes the requirement.
#guard annexCompliant newDesk (· == .seatBackAdjustable) allButSeatBack
-- Annex: a tablet without keyboard and a matt-surface gap only.
def noMatt : Requirement → Bool := fun r => r != .keyboardMatt
#guard annexCompliant tablet noTask noMatt
#guard annexCompliant newDesk noTask noMatt == false
-- Annex 3(b): hidden monitoring software is a gap.
#guard gaps newDesk noTask (· != .noHiddenChecking) == [.noHiddenChecking]
-- Annex: the document holder is absent by default.
#guard (gaps newDesk noTask (· != .documentHolderStable)).isEmpty

/-! ## Art. 9: eyes and eyesight -/

def result1 : TestResult := ⟨.regular, true, true, false⟩
#guard ophthalmologicalEntitled result1
#guard specialAppliancesOwed result1
#guard specialAppliancesOwed { result1 with normalAppliancesUsable := true } == false

-- C-392/21: screen spectacles also worn at home are special; ordinary sunglasses are not.
#guard Appliance.isSpecial ⟨true, true, true⟩
#guard Appliance.isSpecial ⟨true, false, true⟩ == false
#guard (Provision.reimbursement 25000 25000).discharges
#guard (Provision.reimbursement 25000 10000).discharges == false
#guard (Provision.salarySupplement 100000).discharges == false
#guard Provision.direct.discharges

-- Art. 9(4) and (5): a co-payment of 20 euros breaches; a health system paying it all does not.
#guard (MeasureCost.ok ⟨6000, 4000, 0⟩) == false
#guard MeasureCost.ok ⟨6000, 4000, 2000⟩
#guard MeasureCost.ok ⟨6000, 0, 6000⟩

-- Art. 9(1): an invented national rule, a test every 24 months, within 30 days of difficulties.
def eyeRule : EyeRule := ⟨24, 30⟩
def record : EyeRecord := ⟨⟨2023, 3, 1⟩, [⟨2023, 2, 20⟩, ⟨2025, 2, 10⟩], []⟩
#guard eyeTestsOk eyeRule record ⟨2026, 12, 11⟩
#guard eyeTestsOk eyeRule record ⟨2027, 2, 11⟩ == false
#guard regularTestOverdue 24 record.tests ⟨2027, 2, 10⟩ == false
#guard regularTestOverdue 24 record.tests ⟨2027, 2, 11⟩
-- No test before starting.
def lateFirst : EyeRecord := { record with tests := [⟨2023, 3, 10⟩, ⟨2025, 2, 10⟩] }
#guard eyeTestsOk eyeRule lateFirst ⟨2026, 12, 11⟩ == false
-- Before the first day of screen work nothing is due yet.
#guard eyeTestsOk eyeRule ⟨⟨2027, 1, 4⟩, [], []⟩ ⟨2026, 12, 11⟩
-- Visual difficulties reported on 1 October 2026 with no test since.
def troubled : EyeRecord := { record with difficulties := [⟨2026, 10, 1⟩] }
#guard eyeTestsOk eyeRule troubled ⟨2026, 10, 20⟩
#guard eyeTestsOk eyeRule troubled ⟨2026, 12, 11⟩ == false
def checked : EyeRecord := { troubled with tests := troubled.tests ++ [⟨2026, 10, 15⟩] }
#guard eyeTestsOk eyeRule checked ⟨2026, 12, 11⟩

/-! ## Arts. 10a and 11 -/

#guard transpositionDeadline == cutoff
#guard delegationReportDue 1 == ⟨2028, 10, 26⟩
#guard revocationEffective ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard revocationEffective ⟨2026, 3, 10⟩ (some ⟨2026, 4, 1⟩) == ⟨2026, 4, 1⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩
#guard ordinaryEntry ⟨2026, 1, 15⟩ false false none == some ⟨2026, 3, 15⟩
#guard urgentApplies ⟨2026, 1, 15⟩ (some ⟨2026, 2, 1⟩) ⟨2026, 1, 20⟩
#guard urgentApplies ⟨2026, 1, 15⟩ (some ⟨2026, 2, 1⟩) ⟨2026, 2, 1⟩ == false

end EuLaw.Social.DisplayScreensTests
