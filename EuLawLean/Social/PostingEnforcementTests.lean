import EuLawLean.Social.PostingEnforcement

/-!
# Tests: Directive 2014/67/EU, enforcement of the Posting of Workers Directive

Concrete cases checked at build time. The undertakings, workers, amounts, holidays and national
choices are invented illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.PostingEnforcementTests

open EuLaw.Time
open EuLaw.Social.PostingEnforcement
open EuLaw.Social.PostingOfWorkers (Situation HostPay Pay)

/-! ## Dates (Arts. 20, 23 to 25) -/

#guard inForce = ⟨2014, 6, 17⟩
#guard decide (inForce < transposition) && decide (transposition < reviewReport)

/-! ## Requests for information (Art. 6(6)) -/

-- Public holidays of the requested Member State (illustration).
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- A request received through IMI on Friday 11 December 2026.
def fri : Nat := (⟨2026, 12, 11⟩ : Date).toDays

def urgentVat : InfoRequest := { received := fri, urgentRegisterCheck := true, urgencyStated := true }
def routine : InfoRequest := { received := fri }
def unreasoned : InfoRequest := { received := fri, urgentRegisterCheck := true }
def agreedTen : InfoRequest := { received := fri, agreedLimit := some 10 }
def agreedForty : InfoRequest := { received := fri, agreedLimit := some 40 }

-- Urgent VAT register check: Monday 14 and Tuesday 15 December.
#guard replyDeadline hol urgentVat = (⟨2026, 12, 15⟩ : Date).toDays
-- 25 working days, skipping Christmas Day and New Year's Day: Tuesday 19 January 2027.
#guard replyDeadline hol routine = (⟨2027, 1, 19⟩ : Date).toDays
-- Without holidays: Friday 15 January 2027.
#guard replyDeadline [] routine = (⟨2027, 1, 15⟩ : Date).toDays
-- Urgency not stated: the standard limit.
#guard replyDeadline hol unreasoned = replyDeadline hol routine
-- An agreed limit of 10 working days: Monday 28 December 2026.
#guard replyDeadline hol agreedTen = (⟨2026, 12, 28⟩ : Date).toDays
-- An agreement cannot extend the 25 working days.
#guard agreedForty.limitDays = 25

-- An urgent request received on Thursday 24 December 2026: Monday 28 and Tuesday 29 December.
def christmasEve : InfoRequest := { urgentVat with received := (⟨2026, 12, 24⟩ : Date).toDays }
#guard replyDeadline hol christmasEve = (⟨2026, 12, 29⟩ : Date).toDays

/-! ## Genuine posting (Art. 4) -/

-- A newly established construction firm: every element except turnover (Art. 4(2)(e)).
def newFirm : EstablishmentElement → Bool := fun e => e != .contractsAndTurnover
-- A letterbox company: only a registered office.
def letterbox : EstablishmentElement → Bool := fun e => e == .registeredOffice
-- A worker replacing a colleague on the same post (Art. 4(3)(g)), all else temporary.
def replacement : TemporaryElement → Bool := fun e => e != .previousPeriods

#guard majority establishmentElements newFirm
#guard !allRequired establishmentElements newFirm
#guard !majority establishmentElements letterbox
#guard majority temporaryElements replacement

def bricklayer : Situation :=
  { measure := .serviceContract, normalState := .PL, host := .DE,
    start := ⟨2027, 3, 1⟩, lastDay := ⟨2027, 8, 31⟩, buildingWork := true }

def genuine : Findings :=
  assess (majority establishmentElements) (majority temporaryElements) newFirm replacement
def sham : Findings :=
  assess (majority establishmentElements) (majority temporaryElements) letterbox replacement

#guard (withFindings bricklayer genuine).inScope ⟨2027, 4, 1⟩
#guard !(withFindings bricklayer sham).inScope ⟨2027, 4, 1⟩

/-! ## Control measures (Art. 9) -/

def earlyDeclaration : Declaration := { submitted := ⟨2027, 2, 26⟩ }
def firstDayDeclaration : Declaration := { submitted := ⟨2027, 3, 1⟩ }
def lateDeclaration : Declaration := { submitted := ⟨2027, 3, 2⟩ }
def noAddress : Declaration := { submitted := ⟨2027, 2, 26⟩, workplace := false }

#guard earlyDeclaration.compliant bricklayer
#guard firstDayDeclaration.timely bricklayer
#guard !lateDeclaration.timely bricklayer
#guard !noAddress.compliant bricklayer

#guard documentsOnSite bricklayer ⟨2027, 5, 10⟩
#guard documentsOnRequest bricklayer ⟨2027, 9, 15⟩ && !documentsOnSite bricklayer ⟨2027, 9, 15⟩

#guard ControlMeasure.declaration.permitted ⟨true, false⟩
#guard !ControlMeasure.declaration.permitted ⟨false, false⟩
#guard !ControlMeasure.other.permitted ⟨true, false⟩
#guard ControlMeasure.other.permitted ⟨true, true⟩
#guard !ControlMeasure.clientPaymentFreeze.permitted ⟨true, true⟩

/-! ## Inspections (Art. 10) -/

def chainInspection : Inspection := { riskFactors := [.longSubcontractingChain] }
def randomCheck : Inspection := { random := true }
def targetedByNationality : Inspection := { random := true, nonDiscriminatory := false }

#guard chainInspection.lawful
#guard randomCheck.lawful
#guard !({} : Inspection).lawful
#guard !targetedByNationality.lawful

/-! ## Back-payments and subcontracting liability (Arts. 11 and 12) -/

-- Monthly pay in cents: host minimum rate EUR 2 800, mandatory remuneration EUR 3 000; the
-- worker was paid EUR 2 200.
def hostPay : HostPay := { minimumRate := 280000, remuneration := 300000 }
def paid : Pay := { base := 220000 }

#guard outstandingRemuneration {} bricklayer ⟨2027, 4, 1⟩ hostPay paid = 80000
#guard minimumPayShortfall hostPay paid = 60000

def claim : ChainClaim :=
  { minimumPayShortfall := minimumPayShortfall hostPay paid, funds := 5000, other := 20000 }

def cleaner : Situation := { bricklayer with buildingWork := false }
def directContractor : Contractor := {}
def mainContractor : Contractor := { distance := 2 }
def diligentContractor : Contractor := { dueDiligence := true }

#guard contractorLiable {} bricklayer directContractor
#guard !contractorLiable {} bricklayer mainContractor
#guard contractorLiable { wholeChain := true } bricklayer mainContractor
#guard !contractorLiable {} cleaner directContractor
#guard contractorLiable { allSectors := true } cleaner directContractor
#guard !contractorLiable { alternativeMeasures := true } bricklayer directContractor
#guard !contractorLiable { dueDiligenceDefence := true } bricklayer diligentContractor
#guard contractorLiable {} bricklayer diligentContractor

#guard contractorAmount {} bricklayer directContractor claim = 65000
#guard contractorAmount { fullScope := true } bricklayer directContractor claim = 85000
#guard contractorAmount {} cleaner directContractor claim = 0
#guard claim.employerAmount = 85000

/-! ## Cross-border enforcement of penalties (Arts. 13 to 19) -/

def fine300 : PenaltyRequest := { kind := .recovery, amount := 30000, received := ⟨2027, 1, 15⟩ }
def fine350 : PenaltyRequest := { fine300 with amount := 35000 }
def fine2000 : PenaltyRequest := { fine300 with amount := 200000 }
def contestedFine : PenaltyRequest := { fine2000 with contested := true }
def appealable : PenaltyRequest := { fine2000 with final := false }
def costly : PenaltyRequest := { fine2000 with disproportionateCost := true }
def framework : PenaltyRequest := { fine2000 with otherInstrument := true }
def notice100 : PenaltyRequest := { kind := .notification, amount := 10000, received := ⟨2027, 1, 15⟩ }
def incompleteNotice : PenaltyRequest := { notice100 with complete := false }

#guard fine300.mayRefuse && !fine300.mustExecute
#guard !fine350.mayRefuse && fine350.mustExecute
#guard fine2000.mustExecute
#guard !contestedFine.mustExecute
#guard !appealable.mustExecute
#guard costly.mayRefuse
#guard !framework.inScope
#guard notice100.mustExecute
#guard !incompleteNotice.mustExecute
-- Notification due one month after receipt on Friday 15 January 2027: Monday 15 February 2027.
#guard notice100.notifyBy hol = (⟨2027, 2, 15⟩ : Date).toDays

#guard Dispute.penaltyOrClaim.forum = .requesting
#guard Dispute.enforcementMeasure.forum = .requested
#guard accruesTo = .requested
-- EUR 350 at 4.25 zloty per euro: PLN 1 487.50.
#guard convert 35000 4250000 = 148750

/-! ## Penalties (Art. 20) -/

#guard !maksimovicScheme.compatible
#guard ({} : PenaltyScheme).compatible

end EuLaw.Social.PostingEnforcementTests
