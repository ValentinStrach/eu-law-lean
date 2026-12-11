import EuLawLean.Sanctions.Thematic

/-!
# Thematic sanctions regimes and Directive (EU) 2024/1226: tests

Stylised cases. Persons and companies are fictional placeholders; amounts are in euro cents.
-/

namespace EuLaw.Sanctions.ThematicTests

open EuLaw.Time EuLaw.Sanctions.Thematic

/-! ## Duration -/

-- Chemical weapons: listings until 30 October 2027, Decision until 30 October 2031.
#guard subjectOn .chemical { listedOn := ⟨2018, 10, 15⟩ } ⟨2026, 12, 11⟩
#guard !subjectOn .chemical { listedOn := ⟨2018, 10, 15⟩ } ⟨2027, 10, 31⟩
-- Cyber: listings until 18 May 2027.
#guard subjectOn .cyber { listedOn := ⟨2020, 7, 30⟩ } ⟨2027, 5, 18⟩
#guard !subjectOn .cyber { listedOn := ⟨2020, 7, 30⟩ } ⟨2027, 5, 19⟩
-- A delisted person is no longer subject.
#guard !subjectOn .humanRights { listedOn := ⟨2021, 3, 22⟩, delistedOn := some ⟨2026, 12, 3⟩ }
  ⟨2026, 12, 11⟩

/-! ## Cyber-attacks (Reg. 2019/796 Art. 1 and 2) -/

/-- Ransomware run from outside the Union against hospitals of a Member State. -/
def ransomware : CyberIncident :=
  { actions := [.access, .dataInterference], factors := { disruption := true },
    externalOrigin := true, threatensMemberState := true }

#guard ransomware.inScope
-- Authorised by the hospital but not permitted by law: still a cyber-attack (Art. 1(3)).
#guard ({ ransomware with authorisedByOwner := true } : CyberIncident).isAttack
-- Authorised red-team exercise, permitted by law: outside.
#guard !({ ransomware with authorisedByOwner := true, permittedByLaw := true } :
  CyberIncident).inScope
-- No factor of significant effect: outside.
#guard !({ ransomware with factors := {} } : CyberIncident).inScope
-- Attack on a third State: only where the Council deems measures necessary (Art. 1(6)).
def thirdState : CyberIncident :=
  { actions := [.systemInterference], factors := { personsAffected := true },
    againstThirdState := true }
#guard !thirdState.inScope
#guard ({ thirdState with cfspNecessary := true } : CyberIncident).inScope

/-! ## Human rights (Reg. 2020/1998 Art. 2) -/

#guard covered .arbitraryDetention {}
#guard !covered .religion {}
#guard covered .religion { systematic := true }
#guard covered .sexualViolence { widespread := true }

/-! ## Derogations and exemptions -/

/-- A UN agency delivering food aid in a region controlled by a listed armed group. -/
def unFoodAid (r : Regime) : Request :=
  { regime := r, ground := .humanitarianExemption, listedOn := ⟨2023, 3, 7⟩,
    actor := .unitedNations }

#guard permitted (unFoodAid .humanRights)
#guard permitted (unFoodAid .cyber)
-- Chemical weapons: the UN agency must be a pillar-assessed humanitarian partner.
#guard !permitted (unFoodAid .chemical)
#guard permitted { unFoodAid .chemical with actor := .pillarAssessedPartner }
-- Human rights: an entry marked with an asterisk excludes the exemption (Art. 5(-1a)) ...
#guard !permitted { unFoodAid .humanRights with asterisk := true }
-- ... but the asterisk has no effect in the cyber regime.
#guard permitted { unFoodAid .cyber with asterisk := true }
-- ... and an authorisation remains possible (Art. 5(1)).
#guard permitted { unFoodAid .humanRights with
  asterisk := true, ground := .humanitarianAuthorisation, authorised := true }
-- The exemption does not release frozen funds.
#guard !permitted { unFoodAid .humanRights with releasesFrozenFunds := true }

/-- Legal fees of a listed person: needs an authorisation. -/
def fees : Request := { regime := .chemical, ground := .legalFees, listedOn := ⟨2019, 1, 21⟩ }
#guard !permitted fees
#guard permitted { fees with authorised := true }

-- Extraordinary expenses: notified 1 March 2026, authorised 10 March (too early) or 16 March.
def extra : Request :=
  { regime := .cyber, ground := .extraordinaryExpenses, listedOn := ⟨2020, 7, 30⟩,
    authorised := true, notifiedOn := some ⟨2026, 3, 1⟩, authorisedOn := some ⟨2026, 3, 10⟩ }
#guard !permitted extra
#guard permitted { extra with authorisedOn := some ⟨2026, 3, 16⟩ }

-- Arbitral award of 2017, before the 2018 listing: may be released; a 2019 award may not.
def award : Request :=
  { regime := .chemical, ground := .priorDecision, listedOn := ⟨2018, 10, 15⟩,
    authorised := true, decision := some ⟨.arbitral, ⟨2017, 6, 1⟩⟩ }
#guard permitted award
#guard !permitted { award with decision := some ⟨.arbitral, ⟨2019, 6, 1⟩⟩ }
-- A Union judgment after listing is fine.
#guard permitted { award with decision := some ⟨.judicialUnion, ⟨2024, 6, 1⟩⟩ }

-- Prior contract of 2020 for a person listed in 2021: payment may be authorised.
def priorContractPayment : Request :=
  { regime := .humanRights, ground := .priorContract, listedOn := ⟨2021, 3, 22⟩,
    authorised := true, contractOn := some ⟨2020, 5, 1⟩ }
#guard permitted priorContractPayment

-- Crediting of frozen accounts: exempt, additions frozen.
#guard permitted ({ regime := .cyber, ground := .crediting, listedOn := ⟨2020, 7, 30⟩ } : Request)

/-! ## Time limits -/

-- Humanitarian authorisation granted on Wednesday 2 December 2026: chemical regime
-- notification within two weeks (Wednesday 16 December), human rights within four weeks
-- (Wednesday 30 December), no holidays assumed.
#guard informDeadline [] .chemical .humanitarianAuthorisation ⟨2026, 12, 2⟩
  = (⟨2026, 12, 16⟩ : Date).toDays
#guard informDeadline [] .humanRights .humanitarianAuthorisation ⟨2026, 12, 2⟩
  = (⟨2026, 12, 30⟩ : Date).toDays
-- Request received Thursday 10 December 2026: deemed granted after the fifth working day
-- (Thursday 17 December); a reaction on 17 December prevents it, one on 18 December does not.
#guard !humanitarianDeemedGranted [] ⟨2026, 12, 10⟩ (some ⟨2026, 12, 17⟩)
#guard humanitarianDeemedGranted [] ⟨2026, 12, 10⟩ (some ⟨2026, 12, 18⟩)
#guard humanitarianDeemedGranted [] ⟨2026, 12, 10⟩ none

/-! ## No claims -/

#guard !({ affected := true, onBehalfOfListed := true, provedNotProhibited := true } :
  Claim).enforceable
#guard ({ affected := true, provedNotProhibited := true } : Claim).enforceable
#guard !({ affected := false } : Claim).enforceable

/-! ## Owned entities (Best Practices 2024, reuse of `Ownership`) -/

/-- A listed person (1) holds exactly 50 % of a joint venture (2): frozen under the "50 % or
    more" test. -/
def jv : Ownership.Network :=
  { listed := fun x => x == 1, holdings := [⟨1, 2, 5000⟩, ⟨3, 2, 5000⟩] }
#guard frozenEntity jv 2
#guard !frozenEntity jv 3

end EuLaw.Sanctions.ThematicTests

namespace EuLaw.Sanctions.Directive2024_1226Tests

open EuLaw.Sanctions.Directive2024_1226

/-- An intentional transfer of EUR 4 000 to a designated person. -/
def small : Case :=
  { act := { offence := .makingAvailable, value := 400_000, offender := 7 },
    mind := { intentional := true } }

#guard !mustCriminalise true small
#guard mustCriminalise false small
-- Three linked transfers of EUR 4 000 by the same offender: EUR 12 000, above the threshold.
def series : List Act :=
  [⟨.makingAvailable, 400_000, 7, true⟩, ⟨.makingAvailable, 400_000, 7, true⟩,
   ⟨.makingAvailable, 400_000, 7, true⟩]
#guard mustCriminalise true { small with series := series }
-- Transfers by another offender, or not linked, do not count.
#guard !mustCriminalise true { small with series :=
  [⟨.makingAvailable, 400_000, 8, true⟩, ⟨.makingAvailable, 400_000, 7, false⟩] }
-- Enabling entry: no threshold, value 0.
#guard mustCriminalise true
  { act := { offence := .enablingEntry, value := 0, offender := 1 }, mind := { intentional := true } }

-- Prison floors.
#guard minMaxPrison .failingToReportOwn 10_000_000 false = some 1
#guard minMaxPrison .failingToReportOwn 9_000_000 false = none
#guard minMaxPrison .concealment 25_000_000 false = some 5
#guard minMaxPrison .goods 100_000 true = some 5
#guard minMaxPrison .goods 100_000 false = none
#guard minMaxPrison .financialServices 10_000_000 false = some 5

-- Fines: a bank with EUR 3 billion turnover violating a financial-services ban:
-- 5 % = EUR 150 million, against a fixed EUR 40 million.
#guard maxFineFloor .turnover .financialServices 300_000_000_000 = 15_000_000_000
#guard maxFineFloor .fixed .financialServices 300_000_000_000 = 4_000_000_000
-- Failing to inform (tier (a)): 1 % = EUR 30 million, or EUR 8 million.
#guard maxFineFloor .turnover .failingToInform 300_000_000_000 = 3_000_000_000
#guard maxFineFloor .fixed .failingToInform 0 = 800_000_000

-- Aggravating circumstances: a forged-document scheme run by a lawyer; forgery is an element
-- of the national offence, so only the professional capacity aggravates.
#guard aggravating [.forgedDocuments, .professionalServiceProvider] [.forgedDocuments]
  = [.professionalServiceProvider]

-- Limitation: offence punishable by 5 years.
#guard prosecutionOk ⟨5, 5, false⟩ 5
#guard !prosecutionOk ⟨4, 5, false⟩ 5
#guard prosecutionOk ⟨4, 5, true⟩ 5
#guard prosecutionOk ⟨2, 5, false⟩ 3
-- Enforcement of an 18-month sentence needs 5 years (or 3 if interruptible).
#guard !enforcementOk ⟨5, 4, false⟩ 18 3
#guard enforcementOk ⟨5, 4, true⟩ 18 3
#guard enforcementOk ⟨5, 1, false⟩ 6 3

-- Jurisdiction.
#guard hasJurisdiction { national := true }
#guard hasJurisdiction { flag := true }

end EuLaw.Sanctions.Directive2024_1226Tests
