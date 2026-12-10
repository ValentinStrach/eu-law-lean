import EuLawLean.Copyright.CollectiveManagement

/-!
# Concrete cases for Directive 2014/26/EU (collective rights management)

Checked at build time with `#guard`. Facts that the Directive leaves to assessment (objective
reasons, reasonableness of notice, conflicts of interest) are stated as inputs in each case.
-/

namespace EuLaw.Copyright.CollectiveManagementTests

open EuLaw.Time
open EuLaw.Copyright.CollectiveManagement

/-! ## Scope (Arts. 2 and 3) -/

/-- A traditional authors' society, member-owned and not-for-profit, licensing online music
    across Europe. -/
def society : Organisation :=
  { ownedOrControlledByMembers := true, ownedOrControlledByRightholders := true,
    multiTerritorialOnlineMusic := true }
#guard society.isCMO && !society.isIME
#guard appliesToCMO society { article := 27 }          -- Title III: invoicing
#guard appliesToCMO society { article := 34, paragraph := 2 }

/-- A national neighbouring-rights society without online multi-territorial licensing. -/
def national : Organisation := { society with multiTerritorialOnlineMusic := false }
#guard appliesToCMO national { article := 13 }
#guard !appliesToCMO national { article := 30 }        -- no Title III
#guard !appliesToCMO national { article := 38 }
#guard appliesToCMO national { article := 34, paragraph := 1 }

/-- A for-profit company owned by investors managing rights for many rightholders, such as the
    entity in C-10/22 LEA v Jamendo. -/
def investorOwned : Organisation := { forProfit := true }
#guard investorOwned.isIME && !investorOwned.isCMO
#guard appliesToIME investorOwned { article := 16, paragraph := 1 }
#guard !appliesToIME investorOwned { article := 16, paragraph := 2 }   -- tariffs: not for IMEs
#guard appliesToIME investorOwned { article := 21, paragraph := 1, point := 1 }
#guard !appliesToIME investorOwned { article := 21, paragraph := 1, point := 4 } -- (d) directors
#guard !appliesToIME investorOwned { article := 13 }
#guard !appliesToIME investorOwned { article := 30 }
#guard !nationalReservationCompatible true

-- A for-profit company owned by a group of rightholders is neither a CMO (not member-owned,
-- for-profit) nor an IME (owned by rightholders).
#guard let o : Organisation := { ownedOrControlledByRightholders := true, forProfit := true }
  !o.isCMO && !o.isIME

-- A publisher's in-house rights department (management not its main purpose).
#guard !({ soleOrMainPurpose := false } : Organisation).isCMO

-- Art. 2(3): a licensing hub subsidiary of the society.
#guard appliesToControlledEntity society true { article := 27 }
#guard !appliesToControlledEntity society false { article := 27 }

/-! ## Art. 5: authorisation and withdrawal -/

-- A Belgian composer asks a German CMO to manage her online rights.
#guard mustAcceptManagement { withinScopeOfActivity := true, rightholderState := 1, cmoState := 2 }
#guard !mustAcceptManagement { withinScopeOfActivity := false }
#guard !mustAcceptManagement { withinScopeOfActivity := true, objectivelyJustifiedRefusal := true }

/-- Notice served on 10 December 2026 with three months' notice: effect on 10 March 2027. -/
def w3 : Withdrawal := { served := ⟨2026, 12, 10⟩, noticeMonths := 3 }
#guard w3.lawful
#guard w3.effective 12 == ⟨2027, 3, 10⟩
-- If the CMO uses the end-of-financial-year option (calendar financial year): 31 December 2027.
#guard ({ w3 with endOfFinancialYear := true } : Withdrawal).effective 12 == ⟨2027, 12, 31⟩
-- With a financial year ending on 30 June: 30 June 2027.
#guard ({ w3 with endOfFinancialYear := true } : Withdrawal).effective 6 == ⟨2027, 6, 30⟩
-- A twelve-month notice period exceeds the six-month maximum.
#guard !({ w3 with noticeMonths := 12 } : Withdrawal).lawful
-- Requiring that the rights be moved to another CMO is unlawful (Art. 5(6)).
#guard !({ w3 with conditionedOnOtherCMO := true } : Withdrawal).lawful
-- Art. 5(5): uses in February 2027 remain the CMO's to distribute; April 2027 uses do not.
#guard w3.retainsRightsFor 12 ⟨2027, 2, 15⟩
#guard !w3.retainsRightsFor 12 ⟨2027, 4, 1⟩

-- Six months' notice from 31 August 2026: 28 February 2027 (no 31 February).
#guard ({ served := ⟨2026, 8, 31⟩, noticeMonths := 6 } : Withdrawal).effective 12 == ⟨2027, 2, 28⟩

/-! ## Art. 8: general assembly -/

#guard heldEachYear [⟨2024, 6, 20⟩, ⟨2025, 6, 18⟩, ⟨2026, 6, 24⟩] 2024 2026
#guard !heldEachYear [⟨2024, 6, 20⟩, ⟨2026, 6, 24⟩] 2024 2026
#guard delegableToSupervisory false .loans
#guard !delegableToSupervisory false .appointDismissDirectors
#guard delegableToSupervisory true .appointDismissDirectors
#guard !delegableToSupervisory true .auditor
/-- Voting rights only after two years of membership, allowed by national law. -/
def seniority : VotingRestriction :=
  { criteria := [.durationOfMembership], memberStateAllows := true,
    fairAndProportionate := true, inStatuteAndPublic := true }
#guard seniority.lawful
#guard !({ seniority with memberStateAllows := false } : VotingRestriction).lawful
#guard !({ seniority with criteria := [.amountsReceivedOrDue, .other] } : VotingRestriction).lawful
#guard ({ conflictOfInterest := false } : Proxy).valid
#guard !({ conflictOfInterest := false, assemblies := 2 } : Proxy).valid
#guard delegatesMayAct true 4 && !delegatesMayAct true 5


/-! ## Arts. 12 to 15: deductions and distribution -/

/-- EUR 100 000 collected, EUR 12 000 management fee against EUR 15 000 documented costs,
    EUR 5 000 for a cultural fund. -/
def rev : Revenue :=
  { amount := 10000000, managementFee := 1200000, otherDeductions := 500000,
    justifiedCosts := 1500000 }
#guard rev.deductionsLawful
#guard rev.distributable == 8300000
-- A fee above documented costs is unlawful.
#guard !({ rev with managementFee := 1600000 } : Revenue).deductionsLawful
-- The same cultural deduction on a sister society's repertoire needs its express consent.
#guard !({ rev with underRepresentationAgreement := true } : Revenue).deductionsLawful
#guard ({ rev with underRepresentationAgreement := true, otherCMOConsented := true } : Revenue).deductionsLawful
#guard nonDiscriminatory 1500 1500 && !nonDiscriminatory 1500 2000
#guard art30FeeLawful 100 120 && !art30FeeLawful 130 120

/-- Revenue collected in financial year 2025 (ending 31 December 2025). -/
def fy2025 : Date := ⟨2025, 12, 31⟩
#guard distributionDeadline fy2025 == ⟨2026, 9, 30⟩
#guard unidentifiedInfoDeadline fy2025 == ⟨2026, 12, 30⟩
#guard publicInfoDeadline fy2025 == ⟨2027, 12, 30⟩
#guard nonDistributableFrom fy2025 == ⟨2028, 12, 31⟩
#guard transparencyReportDeadline fy2025 == ⟨2026, 8, 31⟩
#guard transparencyReportAvailableUntil ⟨2026, 8, 31⟩ == ⟨2031, 8, 31⟩
-- Art. 15(3): a sister society paid on 30 September 2026 must pay its members by 30 March 2027.
#guard onwardDeadline ⟨2026, 9, 30⟩ == ⟨2027, 3, 30⟩

-- Paid on 15 September 2026: on time.
#guard ({ fyEnd := fy2025, paidOn := some ⟨2026, 9, 15⟩ } : Amount).status ⟨2026, 12, 10⟩ == .paidOnTime
-- Paid on 15 November 2026 without objective reasons: late.
#guard ({ fyEnd := fy2025, paidOn := some ⟨2026, 11, 15⟩ } : Amount).status ⟨2026, 12, 10⟩ == .paidLate
-- Late because users reported late: excused.
def excusedLate : Amount := { fyEnd := fy2025, paidOn := some ⟨2026, 11, 15⟩, objectiveReasons := true }
#guard excusedLate.status ⟨2026, 12, 10⟩ == .excused
-- Unpaid on 10 December 2026, rightholder unknown: held separately.
#guard ({ fyEnd := fy2025, rightholderUnidentified := true } : Amount).status ⟨2026, 12, 10⟩ == .heldSeparately
-- Still unidentified in 2029 after all measures: non-distributable.
def orphanShare : Amount := { fyEnd := fy2025, rightholderUnidentified := true, allMeasuresTaken := true }
#guard orphanShare.status ⟨2029, 1, 15⟩ == .nonDistributable
-- But not if the CMO skipped the Art. 13(3) measures.
#guard ({ fyEnd := fy2025, rightholderUnidentified := true } : Amount).status ⟨2029, 1, 15⟩ == .heldSeparately
-- Unpaid, rightholder known, no excuse: overdue.
#guard ({ fyEnd := fy2025 } : Amount).status ⟨2026, 12, 10⟩ == .overdue
#guard ({ fyEnd := fy2025 } : Amount).status ⟨2026, 9, 1⟩ == .pendingWithinDeadline

/-! ## Art. 16(2): new online services -/

-- A service launched on 1 March 2025 is still "new" on 10 December 2026.
#guard !mustUseAsPrecedent ⟨2025, 3, 1⟩ ⟨2026, 12, 10⟩
#guard mustUseAsPrecedent ⟨2023, 3, 1⟩ ⟨2026, 12, 10⟩

/-! ## Title III -/

/-- A licensing hub meeting the four Art. 24(2) conditions. -/
def hub : Capacity :=
  { identifyWorks := true, identifyRightsPerTerritory := true, uniqueIdentifiers := true,
    resolveInconsistencies := true }
#guard hub.sufficient
#guard !({ hub with uniqueIdentifiers := false } : Capacity).sufficient
#guard cmoMayRefuseReport true .proprietary && !cmoMayRefuseReport false .proprietary
#guard !ospMayRefuseInvoiceForFormat .industryStandard
#guard !representationAgreementLawful true
-- A small society that does not license online multi-territorially asks a hub that already
-- represents other societies: the hub must agree.
#guard ({ requestingLicensesItself := false, requestedLicensesOthers := true } : RepresentationRequest).mustAgree
-- A hub licensing only its own repertoire is not obliged.
#guard !({ requestingLicensesItself := false, requestedLicensesOthers := false } : RepresentationRequest).mustAgree
#guard mayWithdrawForMultiTerritorial false false ⟨2026, 12, 10⟩
#guard !mayWithdrawForMultiTerritorial false true ⟨2026, 12, 10⟩
#guard !mayWithdrawForMultiTerritorial false false ⟨2017, 4, 10⟩
-- Art. 32: a broadcaster's simulcast and catch-up licence, voluntarily aggregated.
#guard !titleIIIApplies { broadcasterPrograms := true, voluntaryAggregation := true }
#guard titleIIIApplies { broadcasterPrograms := true, voluntaryAggregation := false }

/-! ## Enforcement -/

#guard adrMandatory .onlineServiceProvider 27
#guard !adrMandatory .onlineServiceProvider 28
#guard adrMandatory .rightholder 31
#guard !adrMandatory .otherCMO 31
#guard authorityReplyDeadline ⟨2026, 11, 30⟩ == ⟨2027, 2, 28⟩

end EuLaw.Copyright.CollectiveManagementTests
