import EuLawLean.Tax.RecoveryAssistance

/-!
# Tests: Directive 2010/24/EU (mutual assistance for the recovery of tax claims)

Realistic scenarios checked with `#guard`. Amounts in cents; dates in 2018 to 2027.
-/

namespace EuLaw.Tax.RecoveryAssistance.Tests

open EuLaw.Time EuLaw.Tax.RecoveryAssistance

-- Arts. 28 to 30: dates and regime.
#guard entryIntoForce == ⟨2010, 4, 20⟩
#guard regime ⟨2011, 12, 31⟩ == .dir2008_55
#guard regime ⟨2012, 1, 1⟩ == .dir2010_24
#guard reportingDeadline 2027 == ⟨2027, 3, 31⟩

-- Art. 2: scope.
#guard ClaimKind.taxOrDuty.inScope
#guard ClaimKind.agriculturalFund.inScope && ClaimKind.sugarLevy.inScope
#guard (ClaimKind.adminPenalty true true).inScope
-- A fine of a non-tax authority on a tax claim is outside (Art. 2(2)(a)).
#guard !(ClaimKind.adminPenalty true false).inScope
#guard (ClaimKind.interestOrCosts true).inScope && !(ClaimKind.interestOrCosts false).inScope
#guard !ClaimKind.socialSecurity.inScope && !ClaimKind.contractualDue.inScope
#guard !ClaimKind.criminalPenalty.inScope && !ClaimKind.otherFee.inScope

-- Art. 23: uses of information.
#guard InfoUse.socialSecurity.permitted && !(InfoUse.other false).permitted
#guard (InfoUse.other true).permitted
-- Art. 23(4): communication received Friday 4 December 2026; ten working days without
-- holidays end on Friday 18 December 2026.
#guard oppositionDeadline [] ⟨2026, 12, 4⟩ == (⟨2026, 12, 18⟩ : Date).toDays

-- Art. 5: information requests.
def bankInfo : InfoRequest :=
  { foreseeablyRelevant := true, obtainableDomestically := true, disclosesSecret := false,
    prejudicesPublicPolicy := false, heldByBankOrFiduciary := true }
def tradeSecret : InfoRequest := { bankInfo with disclosesSecret := true }
#guard bankInfo.conditionsMet
#guard !tradeSecret.conditionsMet

-- Art. 6: spontaneous exchange only for non-VAT refunds.
#guard maySpontaneouslyInform false true
#guard !maySpontaneouslyInform true true

-- Art. 7: presence of foreign officials.
def visit : Presence := { agreed := true, writtenAuthority := true }
#guard visit.allows .inOffices && visit.allows .assistInCourt
#guard !visit.allows .interviewAndExamine
#guard ({ visit with interviewsAgreed := true, requestedLawPermits := true } : Presence).allows .interviewAndExamine
#guard !({ visit with writtenAuthority := false } : Presence).allows .inEnquiries

-- Art. 8: notification request.
def notif : NotificationRequest :=
  { unableUnderOwnRules := true, disproportionate := false, addresseeData := true,
    purposeAndPeriod := true, documentDescribed := true, contactOffices := true }
#guard notif.conditionsMet
#guard !({ notif with unableUnderOwnRules := false } : NotificationRequest).conditionsMet
#guard !({ notif with contactOffices := false } : NotificationRequest).conditionsMet

-- Art. 9: means of notification.
#guard NotificationMeans.registeredMail.available false
#guard !NotificationMeans.otherApplicantForm.available false
#guard NotificationMeans.viaRequestedAuthority.madeBy == .requestedState

-- Arts. 10 to 12: recovery request.
def vatRecovery : RecoveryRequest :=
  { enforcementInstrument := true, domesticProceduresApplied := true, uniformInstrument := true }
def skipDomestic : RecoveryRequest :=
  { enforcementInstrument := true, domesticProceduresApplied := false, uniformInstrument := true,
    insufficientAssetsAtHome := true, assetsInRequestedState := true }
def contestedClaim : RecoveryRequest := { vatRecovery with contested := true }
#guard vatRecovery.admissible && vatRecovery.conditionsMet
#guard skipDomestic.admissible
#guard !({ skipDomestic with assetsInRequestedState := false } : RecoveryRequest).admissible
#guard !contestedClaim.admissible
#guard ({ contestedClaim with contestedRecoveryRequested := true } : RecoveryRequest).admissible
-- C-34/17 Donnellan: fine never properly notified.
#guard !({ vatRecovery with notifiedBeforeRequest := false } : RecoveryRequest).conditionsMet

-- Art. 16: precautionary measures.
def freeze : PrecautionaryRequest :=
  { contestedOrNoInstrument := true, requestedLawAllows := true, possibleInApplicantState := true,
    requestedCourtView := false }
#guard freeze.conditionsMet
#guard !({ freeze with contestedOrNoInstrument := false } : PrecautionaryRequest).conditionsMet

-- Art. 14: forum and suspension.
#guard DisputeSubject.claim.forum == .applicantState
#guard DisputeSubject.enforcementMeasure.forum == .requestedState
#guard DisputeSubject.insolvencyRestitution.forum == .requestedState
def partlyContested : ContestState := { totalCents := 1000000, contestedCents := 400000 }
#guard partlyContested.enforceableCents == 600000
#guard ({ partlyContested with recoverContested := true } : ContestState).enforceableCents == 1000000
#guard ({ partlyContested with mapPending := true } : ContestState).enforceableCents == 0
#guard ({ partlyContested with mapPending := true, urgency := true } : ContestState).enforceableCents == 600000

-- Arts. 13(5) and 20: proceeds and costs.
def proceeds : Proceeds := { claimCents := 500000, interestCents := 12000, costsCents := 3000 }
#guard proceeds.remitted == 512000 && proceeds.retained == 3000
#guard !({} : CostCase).reimbursementDue
#guard ({ organisedCrime := true, arrangementAgreed := true } : CostCase).reimbursementDue
#guard ({ unfoundedAction := true } : CostCase).reimbursementDue

-- Art. 19(2).
#guard stepEffectInApplicant true true true false
#guard stepEffectInApplicant false false false true

-- Art. 18(2): age of claims.
def taxDue2019 : Claim := { kind := .taxOrDuty, amountCents := 500000, dueDate := ⟨2019, 3, 15⟩ }
-- Five years end on 15 March 2024: a request that day is in time, the next day it is not.
#guard !taxDue2019.tooOld ⟨2024, 3, 15⟩
#guard taxDue2019.tooOld ⟨2024, 3, 16⟩
-- Contested until 1 June 2022: the five years restart and run to 1 June 2027.
def contested2019 : Claim := { taxDue2019 with contestFinal := some ⟨2022, 6, 1⟩ }
#guard !contested2019.tooOld ⟨2026, 12, 1⟩
#guard contested2019.tooOld ⟨2027, 6, 2⟩
-- Contest still pending: only the 10-year cap runs (to 15 March 2029).
def pending2019 : Claim := { taxDue2019 with contestPending := true }
#guard !pending2019.tooOld ⟨2026, 12, 1⟩
#guard !pending2019.tooOld ⟨2029, 3, 15⟩
#guard pending2019.tooOld ⟨2029, 3, 16⟩
-- Instalment plan ending 31 December 2027: still capped at 10 years from the due date.
def plan2016 : Claim :=
  { kind := .taxOrDuty, amountCents := 500000, dueDate := ⟨2016, 6, 30⟩,
    planEnd := some ⟨2027, 12, 31⟩ }
#guard !plan2016.tooOld ⟨2026, 6, 30⟩
#guard plan2016.tooOld ⟨2026, 7, 1⟩

-- Art. 18: obligations.
def recoveryReq : Request :=
  { assistance := .recovery, initialDate := ⟨2026, 12, 1⟩, claims := [taxDue2019, contested2019] }
-- The 2019 claim is too old, the contested one is still covered.
#guard recoveryReq.obligedClaims true == [contested2019]
#guard recoveryReq.obliged true
#guard recoveryReq.grounds true == [.tooOld]
-- Art. 18(1): hardship removes recovery but not information.
#guard !({ recoveryReq with hardship := true } : Request).obliged true
#guard ({ recoveryReq with hardship := true, assistance := .information } : Request).obliged true
-- Art. 18(3): EUR 1 499.99 of tax plus a EUR 50 000 social security contribution: below.
def smallClaims : Request :=
  { assistance := .information, initialDate := ⟨2026, 12, 1⟩,
    claims := [{ kind := .taxOrDuty, amountCents := 149999, dueDate := ⟨2026, 1, 31⟩ },
               { kind := .socialSecurity, amountCents := 5000000, dueDate := ⟨2026, 1, 31⟩ }] }
#guard coveredTotal smallClaims.claims == 149999
#guard !smallClaims.obliged true
#guard smallClaims.grounds true == [.belowThreshold]
-- Exactly EUR 1 500: obliged.
#guard exactlyThreshold.obliged true
#guard exactlyThreshold.grounds true == []
#guard exactlyThreshold.grounds false == [.conditionsNotMet]

end EuLaw.Tax.RecoveryAssistance.Tests
