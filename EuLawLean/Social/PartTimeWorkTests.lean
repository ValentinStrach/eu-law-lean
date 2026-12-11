import EuLawLean.Social.PartTimeWork

/-!
# Tests: Directive 97/81/EC (part-time work)

Invented cases: a worker at half time, a casual worker under a national exclusion, an annualised
average, a pay supplement paid pro rata, a statutory benefit, service qualifications, dismissals
after a refusal to transfer, and the dates of Arts. 2 and 3.
-/

namespace EuLaw.Social.PartTimeWorkTests

open EuLaw.Time EuLaw.Social.PartTimeWork

/-! ## Scope and definitions (Clauses 2 and 3) -/

/-- Forty hours a week, in minutes. -/
def fullWeek : Nat := 2400

#guard halfTimer.isPartTime fullWeek
/- A worker at the full-time hours is not part-time. -/
#guard !({ hours := .weekly 2400 } : Worker).isPartTime fullWeek
/- No employment relationship under national law: outside the agreement. -/
#guard !({ hours := .weekly 1200, hasEmploymentRelationship := false } : Worker).isPartTime
  fullWeek
/- Clause 3(1): an average over 52 weeks is valid, over 53 is not. -/
#guard ({ hours := .average (List.replicate 52 1500) } : Worker).isPartTime fullWeek
#guard !({ hours := .average (List.replicate 53 1500) } : Worker).isPartTime fullWeek
#guard !({ hours := .average [] } : Worker).isPartTime fullWeek
/- An average of 40 and 20 hours: 30 hours, below 40. -/
#guard ({ hours := .average [2400, 1200] } : Worker).isPartTime fullWeek
#guard (HoursBasis.average [2400, 1200]).value == some 1800

/- Clause 2(2): casual exclusion. -/
def casualWorker : Worker := { hours := .weekly 600, casual := true }
def exclusion : Options :=
  { exclusion := some .wholly, objectiveReasons := true, consulted := true }

#guard casualWorker.inScope {} fullWeek
#guard !casualWorker.inScope exclusion fullWeek
/- Without consultation the exclusion is not valid. -/
#guard casualWorker.inScope { exclusion with consulted := false } fullWeek
/- Without objective reasons the exclusion is not valid. -/
#guard casualWorker.inScope { exclusion with objectiveReasons := false } fullWeek
/- A non-casual part-timer is not touched by the exclusion. -/
#guard halfTimer.inScope exclusion fullWeek
/- A partial exclusion leaves the worker in scope in this model. -/
#guard casualWorker.inScope { exclusion with exclusion := some .partly } fullWeek
/- Review of the exclusion. -/
#guard !exclusion.reviewOverdue
#guard { exclusion with reviewed := false }.reviewOverdue
#guard !({ exclusion with consulted := false, reviewed := false } : Options).reviewOverdue

/- Clause 3(2): comparator. -/
#guard comparator true true == .sameEstablishment
#guard comparator true false == .sameEstablishment
#guard comparator false true == .collectiveAgreement
#guard comparator false false == .nationalLaw

/-! ## Non-discrimination (Clause 4) -/

/- Pro rata pay: half hours, half pay. -/
#guard payHalf.entitlement == 50000
#guard payHalf.complies
/- Less than half the pay for half the hours breaches Clause 4(1). -/
#guard !({ payHalf with partTime := 49999 } : Condition).complies
/- Unless objectively justified. -/
#guard ({ payHalf with partTime := 40000, objectiveGrounds := true } : Condition).complies
/- Or the difference is not solely due to part-time work. -/
#guard ({ payHalf with partTime := 40000, solelyPartTime := false } : Condition).complies
/- Rounding down: a third of 100001 cents at 800 of 2400 minutes. -/
#guard ({ partTime := 33333, fullTime := 100001, proRata := true,
          partTimeMinutes := 800, fullTimeMinutes := 2400 } : Condition).entitlement == 33333
#guard ({ partTime := 33333, fullTime := 100001, proRata := true,
          partTimeMinutes := 800, fullTimeMinutes := 2400 } : Condition).complies
/- A condition not suited to pro rata (for example a uniform allowance): the full amount. -/
#guard !({ partTime := 5000, fullTime := 10000 } : Condition).complies
#guard ({ partTime := 10000, fullTime := 10000 } : Condition).complies
/- Statutory social security is outside the clause. -/
#guard ({ kind := .statutorySocialSecurity, partTime := 0, fullTime := 10000 } : Condition).complies
/- Occupational pension: inside. -/
#guard !({ kind := .occupationalPension, partTime := 0, fullTime := 10000 } : Condition).complies

/- Clause 4(4): service qualification of 12 months. -/
def service12 : Qualification :=
  { kind := .periodOfService, threshold := 12, objectiveReasons := true }

#guard !service12.met 11
#guard service12.met 12
/- With objective reasons, refusing at 11 months is lawful, granting also. -/
#guard service12.accessLawful 11 false
#guard service12.accessLawful 11 true
/- Without objective reasons, refusal below the threshold is unlawful. -/
#guard !({ service12 with objectiveReasons := false } : Qualification).accessLawful 11 false
/- Meeting the qualification: refusal is unlawful. -/
#guard !service12.accessLawful 12 false
#guard service12.accessLawful 12 true
/- Review. -/
#guard !service12.reviewOverdue
#guard ({ service12 with reviewed := false } : Qualification).reviewOverdue

/-! ## Opportunities (Clause 5) -/

def nat : Ground → Bool
  | .operationalRequirements => true
  | _ => false

/- Clause 5(2): refusal alone is no ground. -/
#guard !terminationPermitted nat [.refusalToTransfer]
#guard !terminationPermitted nat []
/- Operational requirements, even with a refusal. -/
#guard terminationPermitted nat [.operationalRequirements]
#guard terminationPermitted nat [.refusalToTransfer, .operationalRequirements]
/- Another reason that national law does not accept. -/
#guard !terminationPermitted nat [.refusalToTransfer, .other]
#guard terminationPermitted (fun _ => true) [.other]
/- Clause 5(3): means. -/
#guard considerationComplies true true
#guard !considerationComplies false true
#guard considerationComplies false false

/-! ## Implementation (Clause 6) -/

#guard changeComplies 10 12 .implementationOfAgreement
#guard !changeComplies 10 8 .implementationOfAgreement
#guard changeComplies 10 8 .other

/-! ## Dates (Arts. 2 and 3) -/

#guard published == ⟨1998, 1, 20⟩
#guard inForce == published
#guard transposition == ⟨2000, 1, 20⟩
#guard transpositionDeadline false false == ⟨2000, 1, 20⟩
#guard transpositionDeadline false true == ⟨2001, 1, 20⟩
#guard transpositionDeadline true false == ⟨2000, 4, 7⟩
#guard transpositionDeadline true true == ⟨2001, 4, 7⟩

end EuLaw.Social.PartTimeWorkTests
