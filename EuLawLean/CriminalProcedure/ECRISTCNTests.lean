import EuLawLean.CriminalProcedure.ECRISTCN

/-!
# Regulation (EU) 2019/816 (ECRIS-TCN): tests

Worked cases for `ECRISTCN.lean`. Member States are ISO codes (`String`). The cases are invented
and typical of the Regulation: a Moroccan national convicted in France, a German-Turkish dual
national convicted in Germany, a terrorism conviction flagged for ETIAS, and a third-country
request through Eurojust. The Commission dates of Art. 35 are hypothetical.
-/

namespace EuLaw.CriminalProcedure.ECRISTCNTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.CriminalProcedure.ECRISTCN

/-! ## Dates (Arts. 7(2), 35, 37, 41, 42) -/

-- Art. 42: published 22 May 2019, in force 11 June 2019; Art. 37(2) delegation from that day.
#guard entryIntoForce == ⟨2019, 6, 11⟩
#guard delegationFrom == entryIntoForce
-- Art. 35(1): all three conditions are needed.
#guard (EntryConditions.met ⟨true, true, true⟩)
#guard !(EntryConditions.met ⟨true, true, false⟩)

-- A hypothetical schedule: alphanumeric entry from 15 January 2025, fingerprints from
-- 1 March 2025, operations from 1 June 2025 and 1 September 2025.
def alphaT : Timeline := ⟨⟨2025, 1, 15⟩, ⟨2025, 6, 1⟩⟩
def fpT : Timeline := ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩⟩
def sched : Schedule := fun c => match c with
  | .alphanumeric => alphaT
  | .fingerprint => fpT

-- Art. 35(2): two months for entering the data.
#guard entryPeriodEnd alphaT == ⟨2025, 3, 15⟩
#guard alphaT.consistent && fpT.consistent
#guard !(Timeline.consistent ⟨⟨2025, 1, 15⟩, ⟨2025, 3, 1⟩⟩)
-- Art. 41(2): a 2018 conviction is due by 15 March 2025 (alphanumeric), 1 September 2027
-- (fingerprints); a conviction after the start of entry has no fixed date (Art. 5(4)).
#guard alphanumericDue sched ⟨2018, 4, 3⟩ == some ⟨2025, 3, 15⟩
#guard fingerprintsDue sched ⟨2018, 4, 3⟩ == some ⟨2027, 9, 1⟩
#guard alphanumericDue sched ⟨2025, 2, 1⟩ == none
-- Art. 35(7): a conviction between the two starts of entry is historic only for fingerprints.
#guard fingerprintsDue sched ⟨2025, 2, 1⟩ == some ⟨2027, 9, 1⟩
-- Art. 7(2): publication within 30 days of the notification.
#guard notificationPublicationDue ⟨2026, 12, 11⟩ == ⟨2027, 1, 10⟩

/-! ## Scope (Arts. 2, 3) -/

def moroccan : Person := ⟨false, true, false, false⟩
def germanTurkish : Person := ⟨true, true, false, false⟩
def french : Person := ⟨true, false, false, false⟩
def stateless : Person := ⟨false, false, true, false⟩
def finalConviction : Decision := ⟨true, true, true, true, true⟩
def appealPending : Decision := { finalConviction with final := false }

#guard inScope moroccan finalConviction
#guard inScope germanTurkish finalConviction
#guard inScope stateless finalConviction
#guard !inScope french finalConviction
-- Art. 3(1): a decision under appeal is not a conviction.
#guard !inScope moroccan appealPending
-- Art. 2: the minimum fingerprint rule does not apply to the dual national.
#guard moroccan.minimumFingerprintRule
#guard !germanTurkish.minimumFingerprintRule

/-! ## Data record (Art. 5) -/

-- Art. 5(1)(a): obligatory data unless unknown; parents' names only if in the criminal record.
#guard mustInclude .surname ⟨true, false, false⟩
#guard !mustInclude .placeOfBirth ⟨false, true, true⟩
#guard !mustInclude .parentsNames ⟨true, false, true⟩
#guard mustInclude .parentsNames ⟨false, true, false⟩
#guard mustInclude .pseudonyms ⟨false, false, true⟩
-- Art. 5(1a): storage.
#guard Item.store false .travelDocument == .cir
#guard Item.store false .otherIdentityDocument == .centralSystem
#guard Item.store true .convictingStateCode == .cirOrCentral
#guard Item.store false .facialImage == .cirOrCentral
-- Art. 5(1)(b): 4-month sentence for an offence punishable by 2 years: fingerprints required
-- for the Moroccan national, not for the dual national unless collected in the proceedings.
#guard fingerprintsRequired moroccan.minimumFingerprintRule false 4 24
#guard !fingerprintsRequired germanTurkish.minimumFingerprintRule false 4 24
#guard fingerprintsRequired germanTurkish.minimumFingerprintRule true 4 24
-- Below both thresholds (fine for an offence punishable by 6 months): not required.
#guard !fingerprintsRequired moroccan.minimumFingerprintRule false 0 6
#guard fingerprintsRequired moroccan.minimumFingerprintRule false 6 0
-- Art. 5(5): historic fingerprints only if collected in proceedings and clearly matched.
#guard !historicFingerprintsIncluded true false
-- Art. 5(4): a record cannot predate the entry in the criminal record.
#guard creationTimely ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true
#guard !creationTimely ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ true

/-! ## Flags (Arts. 5(1)(c), 5(7), 8(3)) -/

def terrorism2020 : FlagFacts := ⟨.terrorist, 120, ⟨2020, 3, 1⟩⟩
def drugs2020 : FlagFacts := ⟨.etiasListed, 60, ⟨2020, 3, 1⟩⟩
def theft2020 : FlagFacts := ⟨.etiasListed, 24, ⟨2020, 3, 1⟩⟩

-- Terrorism: 25 years; drug trafficking punishable by 5 years: 15 years; 2 years: no flag.
#guard flaggedAt terrorism2020 ⟨2044, 12, 31⟩
#guard !flaggedAt terrorism2020 ⟨2045, 3, 1⟩
#guard flaggedAt drugs2020 ⟨2035, 2, 28⟩
#guard !flaggedAt drugs2020 ⟨2035, 3, 1⟩
#guard !flaggedAt theft2020 ⟨2021, 1, 1⟩
-- Art. 8(3): flag created 1 March 2023 goes on 1 March 2038, or earlier on national erasure.
#guard flagErasure ⟨2023, 3, 1⟩ .etiasListed none == ⟨2038, 3, 1⟩
#guard flagErasure ⟨2023, 3, 1⟩ .etiasListed (some ⟨2030, 1, 1⟩) == ⟨2030, 1, 1⟩
#guard flagErasure ⟨2023, 3, 1⟩ .terrorist (some ⟨2050, 1, 1⟩) == ⟨2048, 3, 1⟩
-- Art. 5(7): who sees the flag.
#guard flagVisible .convictingCentralAuthority
#guard flagVisible .screeningAuthority
#guard !flagVisible .otherCentralAuthority
#guard !flagVisible .europol

/-! ## Use and searches (Arts. 6, 7, 14, 17, 18) -/

-- Art. 7(1): employment vetting provided for by national law, declined in a specific case.
#guard useRequired ⟨.employmentVetting, true, false, false⟩
#guard !useRequired ⟨.employmentVetting, true, false, true⟩
-- Not declinable for vetting under Art. 10(2) of Directive 2011/93/EU.
#guard useRequired ⟨.volunteerVetting, true, true, true⟩
-- Without a national-law basis, the listed purposes do not apply.
#guard !useRequired ⟨.migration, false, false, false⟩
-- Art. 7(2): a notified other purpose with a national-law basis.
#guard useAllowed ⟨.other true, true, false, false⟩
#guard !useRequired ⟨.other true, true, false, false⟩
-- Art. 7(3): agencies query only; the convicting central authority erases.
#guard mayPerform .eurojust .query
#guard !mayPerform .eppo .rectify
#guard !mayPerform .otherCentralAuthority .erase
#guard mayPerform .convictingCentralAuthority .erase
-- Art. 6: facial identification only after the delegated act.
#guard facialUseAllowed false .confirmIdentity
#guard !facialUseAllowed false .identify

def db : List DataRecord :=
  [⟨"FR", "FR-001", "AB-1985", false⟩, ⟨"BE", "BE-417", "AB-1985", true⟩,
   ⟨"IT", "IT-022", "CD-1990", false⟩]

-- Art. 7(7): two Member States hold information on AB-1985; Art. 7(8): none on XY-2000.
#guard search db "AB-1985" == .hit [("FR", "FR-001"), ("BE", "BE-417")]
#guard search db "XY-2000" == .noHit
-- Arts. 7a to 7c: the ETIAS Central Unit sees only the flagged Belgian record.
#guard searchAs .etiasCentralUnit db "AB-1985" == .hit [("BE", "BE-417")]
#guard searchAs .screeningAuthority db "CD-1990" == .noHit
#guard searchAs .otherCentralAuthority db "CD-1990" == .hit [("IT", "IT-022")]
#guard !ResultUse.lawful .other
-- Art. 14(2): Europol for point (c), not for point (f).
#guard agencyAccess .europol (.europolTask 'c')
#guard !agencyAccess .europol (.europolTask 'f')
#guard !agencyAccess .europol .eppoTasks
#guard agencyAccess .eurojust .eurojustArt17
-- Arts. 15 and 16(b).
#guard !staffMayProcess true false

-- Art. 17: a request from a third country; France consents, Belgium does not.
def consents (s : String) : Bool := s == "FR"
#guard art17Admissible true true
#guard art17Reply ["FR", "BE"] consents == .stateNames ["FR"]
#guard art17Reply ["BE"] consents == .procedureCompleted
#guard art17Reply [] consents == .procedureCompleted
-- Art. 18.
#guard !thirdPartyDisclosureAllowed false

/-! ## Art. 7c: opinion after a screening hit -/

-- Hit on Wednesday 9 December 2026: territory, Friday 11; border, Saturday 12 moves to Monday 14.
#guard Date.ofDays (opinionDeadline [] ⟨2026, 12, 9⟩ .territory) == ⟨2026, 12, 11⟩
#guard Date.ofDays (opinionDeadline [] ⟨2026, 12, 9⟩ .externalBorder) == ⟨2026, 12, 14⟩
-- Hit on Friday 11 December 2026: two working days are needed (Reg 1182/71 Art. 3(5)).
#guard Date.ofDays (opinionDeadline [] ⟨2026, 12, 11⟩ .territory) == ⟨2026, 12, 15⟩
#guard securityGrounds [] ⟨2026, 12, 9⟩ .territory (some (⟨2026, 12, 11⟩, true))
#guard !securityGrounds [] ⟨2026, 12, 9⟩ .territory (some (⟨2026, 12, 12⟩, true))
#guard !securityGrounds [] ⟨2026, 12, 9⟩ .territory none

/-! ## Retention and modification (Arts. 8, 9) -/

#guard erasureAction true true false == .removeFlag
#guard erasureAction true true true == .keep
#guard erasureAction false true true == .eraseRecord
-- Art. 8(2): one month after expiry, end of month clamped.
#guard erasureDeadline ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard art9Steps true true == [.launchCheck, .rectifyOrErase]
#guard art9Steps false false == [.contactConvictingState, .launchCheck, .informOtherState]

/-! ## Data protection (Arts. 25, 31) -/

-- Art. 25(2): request received Friday 11 December 2026, 10 working days.
#guard Date.ofDays (forwardingDeadline [] ⟨2026, 12, 11⟩) == ⟨2026, 12, 25⟩
#guard Date.ofDays (forwardingDeadline christmas2025 ⟨2025, 12, 12⟩) == ⟨2025, 12, 30⟩
#guard art25Outcome false == .reasonedRefusal
#guard requestRecordErasure ⟨2026, 12, 11⟩ == ⟨2029, 12, 11⟩
#guard LogEntry.complete ⟨true, true, true, true, true, true⟩
#guard !LogEntry.complete ⟨true, true, true, true, true, false⟩
#guard logErasure ⟨2026, 12, 11⟩ false == some ⟨2029, 12, 11⟩
#guard logErasure ⟨2026, 12, 11⟩ true == none

end EuLaw.CriminalProcedure.ECRISTCNTests
