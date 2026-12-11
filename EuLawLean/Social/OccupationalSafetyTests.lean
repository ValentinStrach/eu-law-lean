import EuLawLean.Social.OccupationalSafety

/-!
# Tests: OSH Framework Directive 89/391/EEC

Invented situations: a bakery, a chemical plant, a municipal fire brigade, a police riot unit,
a small joinery workshop, a construction site, apprentices and a household help; the facts of
C-49/00, C-441/01 and C-5/00 as the Court describes the national rules. Amounts in euro cents.
-/

namespace EuLaw.Social.OccupationalSafetyTests

open EuLaw.Time EuLaw.Social.OccupationalSafety

/-! ## Art. 2: scope -/

/-- A private bakery. -/
def bakery : Activity := { sector := .commercial }

/-- A public hospital's primary care team (C-303/98 SIMAP). -/
def primaryCare : Activity := { sector := .service, isPublic := true }

/-- A police riot unit during a public order operation that inevitably conflicts with the
    Directive's requirements. -/
def riotUnit : Activity :=
  { sector := .administrative, isPublic := true, specific := .police,
    inevitablyConflicts := true }

/-- The same police force on routine office work. -/
def policeOffice : Activity :=
  { sector := .administrative, isPublic := true, specific := .police }

/-- A municipal fire brigade fighting a forest fire, an activity that inevitably conflicts. -/
def forestFire : Activity :=
  { sector := .service, isPublic := true, specific := .civilProtection,
    inevitablyConflicts := true }

#guard bakery.applies
#guard primaryCare.applies
#guard !riotUnit.applies && riotUnit.residualDuty
#guard policeOffice.applies
#guard !forestFire.applies
/- A private security firm is not a public service activity: covered even in a conflict. -/
#guard ({ specific := .otherPublicOrder, inevitablyConflicts := true } : Activity).applies

/-! ## Art. 3: workers -/

#guard ({ employed := true } : Person).isWorker
#guard ({ traineeOrApprentice := true } : Person).isWorker
#guard !({ employed := true, domesticServant := true } : Person).isWorker
#guard ({ employmentRelationship := true, responsibleForUndertaking := true } :
  EmployerFacts).isEmployer
#guard isSafetyRepresentative true true

/-! ## Art. 5: employer responsibility -/

/-- A fall from a scaffold assembled by an external contractor; the worker had removed a
    guard rail. -/
def scaffoldFall : Occurrence :=
  { externalServicesEnlisted := true, workersBreachedObligations := true }

/-- A plant damaged by an unforeseeable earthquake beyond anyone's control. -/
def earthquake : Occurrence := { unusualUnforeseeable := true, beyondControl := true }

#guard responsibility .exclusion scaffoldFall == .full
#guard responsibility .none earthquake == .full
#guard responsibility .limitation earthquake == .limited
#guard responsibility .exclusion earthquake == .excluded
/- Exceptional event, but the consequences could have been avoided with due care. -/
#guard responsibility .exclusion { exceptionalEvent := true } == .full

/-! ## Art. 6(2): principles of prevention -/

/- Solvent vapours in a paint shop: a water-based paint (substitution, at source) is available,
   as are local exhaust ventilation (collective) and respirators (individual). -/
def paintShop : Feasible := ⟨false, true, true, true⟩

#guard bestControl paintShop == some .atSource
#guard choiceCompliant paintShop .atSource
#guard !choiceCompliant paintShop .individual
#guard !respectsPointH paintShop .individual

/- Noise from a machine that cannot be changed or enclosed: hearing protection only. -/
#guard choiceCompliant ⟨false, false, false, true⟩ .individual
/- A risk that can be avoided: nothing else is compliant. -/
#guard !choiceCompliant ⟨true, true, true, true⟩ .atSource
#guard principles.length == 9
#guard principles[2]? == some .combatAtSource

/-! ## Art. 6(3) and (5): evaluation and cost -/

/-- A chemical plant with equipment, chemical, workplace and night-shift fatigue risks. -/
def plantRisks : List Risk := [.workEquipment, .chemical, .workplaceFitting, .other 1]

/- C-49/00: the Italian rule limited to the three examples does not suffice. -/
#guard !evaluationComplete plantRisks exampleRisks
#guard evaluationComplete plantRisks (exampleRisks ++ [.other 1])
#guard mayAccessDangerArea true true && !mayAccessDangerArea true false
#guard noCostToWorkers 0 && !noCostToWorkers 2500

/-! ## Art. 7: protective and preventive services -/

/-- C-49/00: insufficient internal capability, employer chooses not to enlist external help. -/
def italianCase : ServiceFacts := { competentPersonnelInside := false }

/-- C-441/01: competent staff available, but the employer relies on an external service only. -/
def dutchCase : ServiceFacts := { competentPersonnelInside := true, externalEnlisted := true }

/-- A chemical plant with two designated safety officers. -/
def plantService : ServiceFacts := { competentPersonnelInside := true, designatedWorkers := 2 }

/-- A small joinery without competent staff, using an accredited external service. -/
def joinery : ServiceFacts := { competentPersonnelInside := false, externalEnlisted := true }

#guard !italianCase.compliant
#guard !dutchCase.compliant
#guard plantService.compliant
#guard joinery.compliant
#guard !({ joinery with externalCompetent := false } : ServiceFacts).compliant
/- External services complementing designated workers are allowed. -/
#guard ({ plantService with externalEnlisted := true } : ServiceFacts).compliant
#guard designatedWorkerTimeOk 240 300 && !designatedWorkerTimeOk 240 120

/-! ## Art. 8: emergencies and serious and imminent danger -/

#guard EmergencyDesignation.adequate ⟨2, 2, 1⟩ ⟨1, 2, 1⟩
#guard !EmergencyDesignation.adequate ⟨0, 2, 1⟩ ⟨0, 2, 1⟩
#guard !mayAskToResume true false
#guard mayAskToResume true true && mayAskToResume false false

/-- A worker who flees a gas leak about to ignite. -/
def gasLeak : DangerConduct := { danger := ⟨true, true, true⟩, left := true }

/-- A worker who shuts off a valve when a pipe bursts and the foreman cannot be reached. -/
def valve : DangerConduct :=
  { danger := ⟨true, true, false⟩, tookSteps := true, superiorUnreachable := true }

#guard gasLeak.isProtected
#guard valve.isProtected
#guard !({ valve with negligent := true } : DangerConduct).isProtected
#guard !({ valve with superiorUnreachable := false } : DangerConduct).isProtected
/- Leaving for a danger that is only minor is not covered. -/
#guard !({ danger := ⟨false, true, true⟩, left := true } : DangerConduct).isProtected

/-! ## Art. 9: documentation -/

#guard !accidentListed 3
#guard accidentListed 4
/- C-5/00: the German rule (10 or fewer workers exempted). -/
#guard !(⟨11⟩ : DocumentationRule).compliant
#guard !(⟨11⟩ : DocumentationRule).requiresDocument 8
#guard (⟨0⟩ : DocumentationRule).compliant && (⟨0⟩ : DocumentationRule).requiresDocument 1

/-! ## Arts. 10 and 11: information and consultation -/

#guard entitled .workers .risksAndMeasures
#guard !entitled .workers .accidentRecords
#guard entitled .safetyFunction .accidentRecords
#guard entitled .outsideEmployer .emergencyMeasures
#guard ({ externalEnlistment := true } : EmployerDecision).consultationRequired
#guard !({} : EmployerDecision).consultationRequired
#guard representativeTimeOffOk 480 480 0
#guard !representativeTimeOffOk 480 480 12000

/-! ## Art. 12: training -/

#guard trainingRequired .recruitment && trainingRequired .newTechnology
#guard !trainingRequired .other
/- A forklift course charged 150 euros to the apprentice. -/
#guard !({ costToTraineeCents := 15000 } : Training).compliant
/- A worker's course on a Saturday off. -/
#guard !({ duringWorkingHours := false } : Training).compliant
/- A worker's course on a Saturday off, even if national practice would allow it. -/
#guard !({ duringWorkingHours := false, nationalPractice := true } : Training).compliant
/- A safety representative's evening course organised by a trade union under national
   practice. -/
#guard ({ forRepresentative := true, duringWorkingHours := false, nationalPractice := true } :
  Training).compliant

/-! ## Arts. 13 to 15 -/

#guard workerCompliant workerDuties
#guard !workerCompliant [.correctUseOfPPE]
#guard ({ availableOnRequest := true, regularIntervals := true, nationalHealthSystem := true } :
  Surveillance).compliant
#guard !({ availableOnRequest := true, regularIntervals := false } : Surveillance).compliant
#guard riskGroupsProtected true true && !riskGroupsProtected true false

/-! ## Art. 16 and the Annex -/

#guard annexAreas.length == 7
#guard individualDirectives.length == 20
#guard (individualDirectives.find? (·.ordinal == 10)).map (·.act) == some "92/85/EEC"
#guard (individualDirectives.find? (·.ordinal == 18)).map (·.inForce) == some false
#guard requiredLevel 2 5 == 5 && requiredLevel 3 1 == 3

/-! ## Arts. 17a and 18: dates -/

#guard transpositionDeadline == ⟨1992, 12, 31⟩
#guard periodStartYear 0 == 2007 && periodStartYear 1 == 2013 && periodStartYear 3 == 2023
#guard periodEnd 0 == ⟨2012, 12, 31⟩
#guard reportDeadline 0 == ⟨2013, 12, 31⟩
#guard evaluationDeadline 0 == ⟨2015, 12, 31⟩
/- The period 2023 to 2027 (k = 3): report by 31 December 2028, evaluation by end 2030. -/
#guard periodEnd 3 == ⟨2027, 12, 31⟩
#guard reportDeadline 3 == ⟨2028, 12, 31⟩
#guard evaluationDeadline 3 == ⟨2030, 12, 31⟩
/- The structure for 2023 to 2027 sent on 30 June 2027 is in time, on 1 July 2027 it is not. -/
#guard structureInTime 3 ⟨2027, 6, 30⟩
#guard !structureInTime 3 ⟨2027, 7, 1⟩

end EuLaw.Social.OccupationalSafetyTests
