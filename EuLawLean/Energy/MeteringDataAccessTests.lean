import EuLawLean.Energy.MeteringDataAccess

/-! Tests for Implementing Regulation (EU) 2023/1162 on access to metering and consumption
data. Timestamps of permissions are day numbers (`Date.toDays`). -/

namespace EuLaw.Energy.MeteringDataAccessTests

open EuLaw.Time EuLaw.Energy.MeteringDataAccess

/-! ## Roles and procedures -/

-- Art. 1(2): a DSO acting as metered data administrator, metering point administrator and
-- data access provider at once.
/-- A DSO carrying out three roles (Art. 1(2)). -/
def dso : Participant :=
  ⟨10, [.meteredDataAdministrator, .meteringPointAdministrator, .dataAccessProvider]⟩

#guard dso.acts .meteredDataAdministrator
#guard dso.acts .dataAccessProvider
#guard !dso.acts .permissionAdministrator

-- Table II: role types.
#guard Role.meterOperator.type == .businessOrSystem
#guard Role.smartMeter.type == .system
#guard Role.permissionAdministrator.type == .business

-- Arts. 5(4), 7(3), 8(3) and 6: designated entities.
#guard obligationBearers .permissionAdministrator true ==
  [.role .permissionAdministrator, .designatedEntity]
#guard obligationBearers .permissionAdministrator false == [.role .permissionAdministrator]
#guard obligationBearers .meteringPointAdministrator true == [.role .meteringPointAdministrator]

-- Table III: an aggregator not yet on-boarded cannot start Procedure 2.
#guard !Procedure.p2.mayStart { finalCustomerOnboarded := true }
#guard Procedure.p2.mayStart { finalCustomerOnboarded := true, eligiblePartyOnboarded := true }
-- Procedure 6 only after Procedure 5.
#guard !Procedure.p6.mayStart { smartMeterInstalled := true }
#guard Procedure.p6.mayStart { procedure5Done := true }
#guard Procedure.p3.primaryActor == .eligibleParty
#guard Procedure.p6.primaryActor == .nearRealTimeSystem

-- Annex: step lookups.
#guard (step 2 19).map (·.name) == some "Transfer data"
#guard stepIs 6 2 .smartMeter .nearRealTimeSystem
#guard (step 4 14).isNone

-- Art. 10(1)(a): a national mapping of Procedure 1 that combines authentication and the
-- credential check (1.2 to 1.4) and both validations (1.7 to 1.10) is valid.
#guard (NationalMapping.mk .p1 [[1], [2, 3, 4], [5], [6], [7, 8, 9, 10], [11], [12]]).valid
-- Reordering is allowed: the request (1.6) before linking the metering point (1.5).
#guard (NationalMapping.mk .p1 [[1], [2], [3], [4], [6], [5], [7], [8], [9], [10], [11],
  [12]]).valid
-- Leaving out step 4.11 (informing the eligible party) is not allowed.
#guard !(NationalMapping.mk .p4 [[1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [12],
  [13]]).valid
-- Leaving out the optional step 2.16 is allowed.
#guard (NationalMapping.mk .p2 [[1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12],
  [13], [14], [15], [17], [18], [19]]).valid
-- A step counted twice is not allowed.
#guard !(NationalMapping.mk .p5 [[1], [2], [3], [3]]).valid
-- A step that does not exist in the procedure is not allowed.
#guard !(NationalMapping.mk .p5 [[1], [2], [3], [4]]).valid

/-! ## Permission lifecycle -/

/-- 1 March 2025 as a day number. -/
def mar1 : Nat := (⟨2025, 3, 1⟩ : Date).toDays

/-- Request of household customer 7 for supplier 42 on metering point 900: consumption data of
    2024 and of 2025 as they arrive, monthly schedule, for one year (object H). -/
def req : PermissionRequest :=
  { finalCustomer := 7, eligibleParty := 42, meteringPoint := 900,
    spec := ⟨(⟨2024, 1, 1⟩ : Date).toDays, (⟨2025, 12, 31⟩ : Date).toDays,
      .consumption⟩,
    purpose := some "dynamic tariff offer", transmissionSchedule := some 30,
    maxLifetime := (⟨2026, 2, 28⟩ : Date).toDays }

/-- Register after the grant on 1 March 2025. -/
def r1 : Register := ((({} : Register).grant req true mar1).map (·.1)).getD {}

#guard (({} : Register).grant req true mar1).map (·.2) == some 1
#guard r1.perms.length == 1
#guard r1.log.map (·.kind) == [.granted]
-- A second request gets identifier 2.
#guard ((r1.grant { req with eligibleParty := 43 } true mar1).map (·.2)) == some 2
-- Refusals: not entitled to the metering point; personal data without purpose.
#guard (({} : Register).grant req false mar1).isNone
#guard (({} : Register).grant { req with purpose := none } true mar1).isNone
-- Non-personal data need no purpose.
#guard (({} : Register).grant { req with purpose := none, personalData := false } true
  mar1).isSome

-- Art. 5(1)(d): the supplier may receive January 2025 data in June 2025.
/-- 1 January 2025. -/
def jan1 : Nat := (⟨2025, 1, 1⟩ : Date).toDays
/-- 31 January 2025. -/
def jan31 : Nat := (⟨2025, 1, 31⟩ : Date).toDays
/-- 1 June 2025. -/
def jun1 : Nat := (⟨2025, 6, 1⟩ : Date).toDays

#guard mayTransfer r1.perms 42 900 jan1 jan31 jun1 false
-- Not another eligible party, not another metering point.
#guard !mayTransfer r1.perms 43 900 jan1 jan31 jun1 false
#guard !mayTransfer r1.perms 42 901 jan1 jan31 jun1 false
-- Not data outside the specified interval (2023).
#guard !mayTransfer r1.perms 42 900 ((⟨2023, 1, 1⟩ : Date).toDays) jan31 jun1 false
-- Expiry: not after 28 February 2026.
#guard !mayTransfer r1.perms 42 900 jan1 jan31 ((⟨2026, 3, 1⟩ : Date).toDays) false
#guard mayTransfer r1.perms 42 900 jan1 jan31 ((⟨2026, 2, 28⟩ : Date).toDays) false

-- Procedure 4: the customer revokes on 1 June 2025.
/-- Register after revocation. -/
def r2 : Register := r1.revoke 7 1 jun1

#guard !mayTransfer r2.perms 42 900 jan1 jan31 jun1 false
#guard r2.log.map (·.kind) == [.granted, .revoked]
-- Not retroactive: on 31 May 2025 the permission was active.
#guard mayTransfer r2.perms 42 900 jan1 jan31 (jun1 - 1) false
-- Another customer cannot revoke it, and nothing is logged.
#guard (r1.revoke 8 1 jun1).perms == r1.perms
#guard (r1.revoke 8 1 jun1).log.length == 1
-- Object K: reason for the end.
#guard (r2.perms.map (·.endReason jun1)) == [some .revocationByCustomer]
#guard (r1.perms.map (·.endReason ((⟨2026, 3, 1⟩ : Date).toDays))) ==
  [some .endTimestampReached]
#guard (r1.perms.map (·.endReason jun1)) == [none]
-- Art. 8(1)(b): overview.
#guard ((r2.overview 7 jun1).1.length, (r2.overview 7 jun1).2.length) == (0, 1)
#guard ((r1.overview 7 jun1).1.length, (r1.overview 7 jun1).2.length) == (1, 0)

-- Procedure 3: the supplier terminates the service.
#guard !mayTransfer (r1.terminate 42 1 jun1).perms 42 900 jan1 jan31 jun1 false
#guard (r1.terminate 42 1 jun1).log.map (·.kind) == [.granted, .terminated]
-- Only the eligible party of the permission can terminate it.
#guard mayTransfer (r1.terminate 43 1 jun1).perms 42 900 jan1 jan31 jun1 false

-- Art. 6, steps 4.7 and 4.8: the customer moves out of metering point 900.
#guard !mayTransfer (r1.invalidate 900 jun1).perms 42 900 jan1 jan31 jun1 false
#guard mayTransfer (r1.invalidate 901 jun1).perms 42 900 jan1 jan31 jun1 false
#guard ((r1.invalidate 900 jun1).perms.map (·.endReason jun1)) == [some .entitlementChange]

-- Art. 5(1)(d): the DSO's own legal obligation survives the revocation.
#guard mayTransferPersonal r2.perms 10 900 jan1 jan31 jun1
  { time := jun1, grounds := [.c_legalObligation] }
#guard !mayTransferPersonal r2.perms 10 900 jan1 jan31 jun1 { time := jun1 }

-- Steps 2.17 and 2.18: on 1 March 2025 data up to that day are already available; the rest of
-- 2025 follows the transmission schedule.
#guard alreadyAvailableEnd req.spec mar1 == mar1
#guard hasFutureData req.spec mar1
#guard !hasFutureData req.spec ((⟨2026, 1, 15⟩ : Date).toDays)

/-! ## Near real-time data -/

#guard i7MappingRequired ⟨2021, 3, 1⟩
#guard !i7MappingRequired ⟨2019, 7, 4⟩
#guard !i7MappingRequired ⟨2018, 5, 1⟩
#guard interfaceClassAllowed .low .h1
#guard !interfaceClassAllowed .low .otherSpecified
#guard interfaceClassAllowed .medium .otherSpecified
#guard (Confirmation.mk true true false).complete true false
#guard !(Confirmation.mk true false true).complete true true

/-! ## National market information -/

/-- A national market with one DSO in three roles and a hub as permission administrator. -/
def market : MarketInfo := ⟨[10], [10], [(10, [900, 901])], [(20, [10])]⟩

#guard market.complete [900, 901]
#guard !market.complete [900, 901, 902]

/-! ## Dates -/

#guard entryIntoForceDate == ⟨2023, 7, 5⟩
#guard !art3Binding true ⟨2025, 1, 4⟩
#guard art3Binding true ⟨2025, 1, 5⟩
#guard !art3Binding false ⟨2026, 1, 5⟩
#guard reportingInTime ⟨2025, 7, 5⟩
#guard !reportingInTime ⟨2025, 7, 6⟩
-- Art. 10(5): a new hub live on 1 October 2024 covering 95 % by July 2026.
#guard reportingMayBeLimited (some ⟨2024, 10, 1⟩) 9500
-- Exactly 90 % is not "over 90 %".
#guard !reportingMayBeLimited (some ⟨2024, 10, 1⟩) 9000
-- Too late: live on 5 January 2025.
#guard !reportingMayBeLimited (some ⟨2025, 1, 5⟩) 9900
#guard !reportingMayBeLimited none 10000

end EuLaw.Energy.MeteringDataAccessTests
