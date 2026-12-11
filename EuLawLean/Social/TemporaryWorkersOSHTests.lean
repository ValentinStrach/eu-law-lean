import EuLawLean.Social.TemporaryWorkersOSH

/-!
# Tests: Directive 91/383/EEC, safety and health of fixed-duration and temporary workers

Concrete cases checked at build time. The workers, jobs, dates and national choices are invented
illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.TemporaryWorkersOSHTests

open EuLaw.Time
open EuLaw.Social.TemporaryWorkersOSH

/-! ## Art. 1: scope -/

-- A seasonal harvest worker hired directly until 30 September: Art. 1(1).
def seasonal : Relationship := { endCondition := some .specificDate }
-- A replacement contract ending on the return of the absent employee: Art. 1(1).
def replacement : Relationship := { endCondition := some .specificEvent }
-- A welder employed by an agency on a fixed-term contract and assigned to a shipyard: Art. 1(2).
def agencyWelder : Relationship :=
  { agencyEmployer := true, endCondition := some .specificTask, assignedUnderUserControl := true }
-- The same welder between assignments.
def idleWelder : Relationship := { agencyWelder with assignedUnderUserControl := false }
-- A permanent direct employee.
def permanent : Relationship := {}

#guard seasonal.category == some .fixedDuration
#guard replacement.inScope
#guard agencyWelder.category == some .temporaryEmployment
#guard agencyWelder.isTemporaryEmployment
#guard !seasonal.isTemporaryEmployment
#guard !idleWelder.inScope
#guard !permanent.inScope
#guard sectionIIIApplies agencyWelder
#guard !sectionIIIApplies seasonal

/-! ## Art. 2: object -/

#guard sameLevel 5 5
#guard sameLevel 6 5
#guard !sameLevel 4 5

-- Agency workers get cheaper safety boots than the user's staff, only because they are agency
-- workers: prohibited by Art. 2(2).
def cheaperBoots : Difference := { area := .personalProtectiveEquipment, lessFavourable := true }
-- Different hearing protection because the job is in a quieter area: other objective ground.
def quieterJob : Difference :=
  { area := .personalProtectiveEquipment, lessFavourable := true, otherObjectiveGround := true }
-- Lower pay: outside Art. 2(2) (see Directive 2008/104).
def lowerPay : Difference := { area := .notSafetyHealth, lessFavourable := true }
-- Shorter safety briefings for fixed-term staff.
def shorterBriefing : Difference := { area := .otherSafetyHealth, lessFavourable := true }

#guard cheaperBoots.prohibited
#guard shorterBriefing.prohibited
#guard !quieterJob.prohibited
#guard !lowerPay.prohibited

-- Art. 2(3): framework level 3, individual directive 5, this Directive 4: level 5 applies.
#guard applicableLevel 3 5 4 == 5
#guard applicableLevel 3 2 6 == 6

/-! ## Art. 3: information before taking up activity -/

-- A scaffolding job needing a certificate, under surveillance and with increased fall risk.
def scaffolding : Job :=
  { specialQualifications := true, specialSurveillance := true, increasedSpecificRisks := true }
def startDay : Date := ⟨2026, 3, 2⟩

def fullInfo : Information :=
  { givenOn := some ⟨2026, 2, 27⟩, qualifications := true, surveillance := true,
    increasedRisks := true }
def sameDayInfo : Information := { fullInfo with givenOn := some startDay }
def lateInfo : Information := { fullInfo with givenOn := some ⟨2026, 3, 3⟩ }
def agencyOnlyInfo : Information := { fullInfo with byUser := false }
def noRiskStatement : Information := { fullInfo with increasedRisks := false }
def plainInfo : Information := { givenOn := some ⟨2026, 3, 1⟩ }

#guard fullInfo.complies scaffolding startDay
#guard sameDayInfo.complies scaffolding startDay
#guard !lateInfo.complies scaffolding startDay
#guard !agencyOnlyInfo.complies scaffolding startDay
#guard !noRiskStatement.complies scaffolding startDay
#guard !plainInfo.complies scaffolding startDay
#guard plainInfo.complies {} startDay
#guard !({ givenOn := none } : Information).complies {} startDay

/-! ## Art. 4: training -/

def goodTraining : TrainingFacts :=
  { sufficient := true, appropriateToJob := true, accountsForExperience := true }
def genericTraining : TrainingFacts := { goodTraining with appropriateToJob := false }
def paidByWorker : TrainingFacts := { goodTraining with session := { costToTraineeCents := 5000 } }
def eveningTraining : TrainingFacts :=
  { goodTraining with session := { duringWorkingHours := false } }

#guard goodTraining.complies
#guard !genericTraining.complies
#guard !paidByWorker.complies
#guard !eveningTraining.complies

/-! ## Art. 5: dangerous work and special medical surveillance -/

def prohibiting : NationalChoices := { prohibitsDangerousWork := true }
def notProhibiting : NationalChoices := {}
def extending : NationalChoices := { surveillanceAfterEnd := some 365 }

-- Asbestos removal: listed as particularly dangerous and requiring surveillance.
def asbestos : Work := { listedDangerous := true, requiresSpecialSurveillance := true }
-- Night work with solvents: surveillance, not listed.
def solvents : Work := { requiresSpecialSurveillance := true }
-- Office work.
def office : Work := {}

#guard art5 prohibiting asbestos == .prohibited
#guard art5 notProhibiting asbestos == .surveillanceRequired
#guard art5 prohibiting solvents == .surveillanceRequired
#guard art5 prohibiting office == .noSpecialRule

def contractStart : Date := ⟨2026, 1, 5⟩
def contractEnd : Date := ⟨2026, 6, 30⟩

#guard surveillanceDue notProhibiting solvents contractStart contractEnd ⟨2026, 3, 1⟩
#guard !surveillanceDue notProhibiting solvents contractStart contractEnd ⟨2026, 7, 1⟩
#guard surveillanceDue extending solvents contractStart contractEnd ⟨2026, 7, 1⟩
#guard surveillanceDue extending solvents contractStart contractEnd ⟨2027, 6, 30⟩
#guard !surveillanceDue extending solvents contractStart contractEnd ⟨2027, 7, 1⟩
#guard !surveillanceDue prohibiting asbestos contractStart contractEnd ⟨2026, 3, 1⟩
#guard !surveillanceDue notProhibiting office contractStart contractEnd ⟨2026, 3, 1⟩
#guard windowEnd contractEnd (some 365) == ⟨2027, 6, 30⟩

/-! ## Art. 6: protection and prevention services -/

#guard art6Complies true true
#guard !art6Complies true false
#guard art6Complies false false

/-! ## Art. 7: information in temporary employment relationships -/

def supply : Supply :=
  { supplyDate := ⟨2026, 4, 13⟩, specifiedOn := some ⟨2026, 4, 8⟩,
    passedOnOn := some ⟨2026, 4, 10⟩ }
def lateSpec : Supply := { supply with specifiedOn := some ⟨2026, 4, 14⟩ }
def neverPassedOn : Supply := { supply with passedOnOn := none }
def noFeatures : Supply := { supply with featuresSpecified := false }
def withContract : Supply := { supply with inContractOfAssignment := true }
def contractState : NationalChoices := { contractOfAssignmentRequired := true }

#guard supply.complies {}
#guard !lateSpec.complies {}
#guard !neverPassedOn.complies {}
#guard !noFeatures.complies {}
#guard !supply.complies contractState
#guard withContract.complies contractState

/-! ## Art. 8: responsibility of the user -/

def shipyard : Assignment := ⟨⟨2026, 4, 13⟩, ⟨2026, 8, 31⟩⟩
-- National law making the agency also answerable for safety and for pay.
def agencyLaw (m : Matter) (_ : Date) : Bool := m == .safety || m == .pay

#guard userResponsible shipyard .safety ⟨2026, 5, 4⟩
#guard userResponsible shipyard .hygiene ⟨2026, 5, 4⟩
#guard !userResponsible shipyard .pay ⟨2026, 5, 4⟩
#guard !userResponsible shipyard .safety ⟨2026, 9, 1⟩
#guard !userResponsible shipyard .safety ⟨2026, 4, 12⟩
#guard responsibleParties agencyLaw shipyard .safety ⟨2026, 5, 4⟩ == [.user, .business]
#guard responsibleParties agencyLaw shipyard .health ⟨2026, 5, 4⟩ == [.user]
#guard responsibleParties agencyLaw shipyard .pay ⟨2026, 5, 4⟩ == [.business]
#guard responsibleParties agencyLaw shipyard .other ⟨2026, 5, 4⟩ == []

/-! ## Arts. 9 to 11 -/

#guard art9Permits 5 7
#guard !art9Permits 5 4
#guard nationalMeasureOk ⟨1992, 12, 31⟩ true true
#guard !nationalMeasureOk ⟨1993, 1, 1⟩ true true
#guard !nationalMeasureOk ⟨1992, 6, 1⟩ false true
#guard reportDeadline 0 == ⟨2013, 12, 31⟩
#guard reportDeadline 3 == ⟨2028, 12, 31⟩
#guard addressees == [.memberStates]

end EuLaw.Social.TemporaryWorkersOSHTests
