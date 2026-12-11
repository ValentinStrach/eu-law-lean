import EuLawLean.GDPR.EUDPR

/-!
# Concrete cases for Regulation (EU) 2018/1725 (EUDPR)

Checked at build time with `#guard`. Facts that the model takes as inputs (necessity, the
Union-law basis, risk levels, the EDPS's orders) are stated in each case. No public holidays are
passed (`[]`) unless stated.
-/

namespace EuLaw.GDPR.EUDPRTests

open EuLaw.Time EuLaw.GDPR EuLaw.GDPR.EUDPR

/-! ## Scope (Arts. 2 and 101) -/

-- Art. 101(1): in force on 11 December 2018, twenty days after publication.
#guard entryIntoForce == ⟨2018, 12, 11⟩

-- The Commission's staff records in 2026: general regime.
#guard regime { entity := .institution, date := ⟨2026, 3, 1⟩ } == .general
-- An institution has no operational data (Art. 3(2)): still the general regime.
#guard regime { entity := .institution, date := ⟨2026, 3, 1⟩, operational := true } == .general
-- Eurojust's case files: Chapter IX, but only from 12 December 2019 (Art. 101(2)).
#guard regime { entity := .eurojust, date := ⟨2026, 3, 1⟩, operational := true } == .chapterIX
#guard regime { entity := .eurojust, date := ⟨2019, 6, 1⟩, operational := true } == .outside
#guard regime { entity := .eurojust, date := ⟨2019, 6, 1⟩ } == .outside
#guard regime { entity := .body, date := ⟨2019, 6, 1⟩ } == .general
-- Europol's operational data after Regulation (EU) 2022/991 inserted Art. 27a into Regulation
-- (EU) 2016/794: Chapter IX. Before that adaptation: outside (Art. 2(3)).
#guard regime
  { entity := .europol, date := ⟨2026, 3, 1⟩, operational := true,
    art98Adapted := true } == .chapterIX
#guard regime { entity := .europol, date := ⟨2021, 3, 1⟩, operational := true } == .outside
-- The EPPO: its case files stay outside (Regulation (EU) 2017/1939); its staff data do not.
#guard regime { entity := .eppo, date := ⟨2026, 3, 1⟩, operational := true } == .outside
#guard regime { entity := .eppo, date := ⟨2026, 3, 1⟩ } == .general
-- A CSDP mission (Art. 2(4)), a paper file outside any filing system (Art. 2(5)), a national
-- ministry (Art. 3(9)): outside.
#guard regime { entity := .body, date := ⟨2026, 3, 1⟩, csdpMission := true } == .outside
#guard regime { entity := .body, date := ⟨2026, 3, 1⟩, automatedOrFiling := false } == .outside
#guard regime { entity := .notUnion, date := ⟨2026, 3, 1⟩ } == .outside

/-! ## Lawfulness (Arts. 5, 8, 10 and 11) -/

-- Staff appraisal under the Staff Regulations: Art. 5(1)(a), basis in Union law.
#guard lawful { time := 0, grounds := [.a_publicTask] }
-- Art. 5(2): the same without a Union-law basis is unlawful.
#guard !lawful { time := 0, grounds := [.a_publicTask], unionLawBasis := false }
-- An agency newsletter with consent given at time 10, processed at 20: lawful; after withdrawal
-- at 15: unlawful (Art. 7(3)).
#guard lawful { time := 20, consent := some { givenAt := 10 } }
#guard !lawful { time := 20, consent := some { givenAt := 10, withdrawnAt := some 15 } }
-- An agency relying only on its legitimate interest (for example a marketing analysis of
-- visitors): unlawful under Art. 5(1), while the same facts are lawful under GDPR Art. 6(1)(f).
#guard !lawful { time := 0, legitimateInterest := true }
#guard LawfulBasis.lawful { time := 0, grounds := [.f_legitimateInterests] }

-- Art. 8(1): an EU learning platform offered directly to a 14-year-old in Germany: the child's
-- consent suffices under the EUDPR (13), not under the German GDPR rule (16).
#guard lawful { time := 5, consent := some { givenAt := 1 }, childAge := some 14 }
#guard !LawfulBasis.lawful
  { time := 5, consent := some { givenAt := 1 }, child := some { age := 14, memberState := .DE } }
-- A 12-year-old: parental consent needed.
#guard !lawful { time := 5, consent := some { givenAt := 1 }, childAge := some 12 }
#guard lawful { time := 5, consent := some { givenAt := 1, parental := true }, childAge := some 12 }

-- Art. 10: a medical service processing staff health data for occupational medicine.
#guard lawful
  { time := 0, grounds := [.b_legalObligation], specialCategory := true,
    art10Grounds := [.h_healthCare] }
#guard !lawful { time := 0, grounds := [.b_legalObligation], specialCategory := true }
-- Art. 10(2)(a): explicit consent lifts the prohibition, plain consent does not.
#guard lawful
  { time := 3, consent := some { givenAt := 1, explicit := true },
    specialCategory := true }
#guard !lawful { time := 3, consent := some { givenAt := 1 }, specialCategory := true }
-- Art. 11: criminal records of applicants need official authority or Union law.
#guard !lawful { time := 0, grounds := [.a_publicTask], criminalData := true }
#guard lawful
  { time := 0, grounds := [.a_publicTask], criminalData := true,
    art11Authorised := true }

/-! ## Rights (Arts. 14 to 24) -/

-- Art. 14(3): request received Thursday 5 March 2026; one month ends Sunday 5 April, so Monday
-- 6 April (Regulation 1182/71), as under GDPR Art. 12(3).
#guard Date.ofDays (responseDeadline [] { right := .access, receipt := ⟨2026, 3, 5⟩ }) ==
  ⟨2026, 4, 6⟩
-- Extension notified on 20 March: three months, Friday 5 June 2026.
#guard Date.ofDays (responseDeadline []

  { right := .access, receipt := ⟨2026, 3, 5⟩, extensionNecessary := true,
    extensionNotice := some ⟨2026, 3, 20⟩ }) == ⟨2026, 6, 5⟩
-- Art. 14(5): an excessive request may be refused, never charged.
#guard allowedResponses
  { right := .access, receipt := ⟨2026, 3, 5⟩,
    manifestlyUnfoundedOrExcessive := true } == [.act, .refuse]
#guard Rights.allowedResponses
  { right := .access, receipt := ⟨2026, 3, 5⟩,
    manifestlyUnfoundedOrExcessive := true } == [.act, .actForFee, .refuse]
#guard Right.objection.article == 23
#guard Right.notification.toGDPR == none

-- Art. 19: erasure after withdrawal of consent, no exception.
#guard erasureDue [.b_consentWithdrawn] []
-- Art. 19(3)(b): a task in the public interest blocks erasure.
#guard !erasureDue [.a_noLongerNecessary] [.b_legalObligationOrPublicTask]

-- Art. 22: portability of data provided for an online registration based on consent.
#guard portabilityApplies { basis := .d_consent, automated := true }
#guard !portabilityApplies { basis := .a_publicTask, automated := true }
#guard !portabilityApplies { basis := .c_contract, automated := false }

-- Art. 23(1): objection to a public-task processing succeeds unless compelling grounds.
#guard objectionSucceeds { kind := .particularSituation, basis := .a_publicTask }
#guard !objectionSucceeds
  { kind := .particularSituation, basis := .a_publicTask,
    compellingGrounds := true }
-- No objection to processing based on consent or contract (withdraw consent instead).
#guard !objectionSucceeds { kind := .particularSituation, basis := .d_consent }
-- Art. 23(4): research objection, unless a public-interest task.
#guard objectionSucceeds { kind := .research, basis := .a_publicTask }
#guard !objectionSucceeds { kind := .research, basis := .a_publicTask, publicInterestTask := true }

-- Art. 24: an automated eligibility decision authorised by Union law.
#guard decisionPermitted
  { solelyAutomated := true, significantEffect := true,
    exceptions := [.b_law] }
#guard !decisionPermitted { solelyAutomated := true, significantEffect := true }

/-! ## Restrictions (Art. 25) -/

/-- Internal rules of an institution restricting access and information (Arts. 15 to 17) during
    administrative investigations, adopted by its highest management and published in the OJ. -/
def investigationRules : Restriction :=

  { instrument := .internalRule true, articles := [15, 16, 17, 35],
    objectives := [.b_criminalOffences, .g_monitoringFunction], respectsEssence := true,
    necessaryAndProportionate := true }
#guard restrictionValid investigationRules
-- Not published in the Official Journal: invalid (Art. 25(5)).
#guard !restrictionValid { investigationRules with instrument := .internalRule false }
-- Touching Art. 24 or Art. 34: invalid.
#guard !restrictionValid { investigationRules with articles := [17, 24] }
#guard !restrictionValid { investigationRules with articles := [34] }
-- No objective: invalid.
#guard !restrictionValid { investigationRules with objectives := [] }
-- Art. 25(3) and (4): Art. 21 may be derogated from for archiving, not for research.
#guard derogable .archiving 21
#guard !derogable .research 21

/-! ## DPO (Arts. 43 and 44) -/

#guard dpoRequired .eurojust
#guard !dpoRequired .notUnion
#guard dpoTermValid 5
#guard !dpoTermValid 2
#guard !dpoTermValid 6
#guard !DpoDismissal.lawful { noLongerFulfilsConditions := true, edpsConsent := false }
#guard DpoDismissal.lawful { noLongerFulfilsConditions := true, edpsConsent := true }

/-! ## Breaches (Arts. 34, 35 and 92) -/

/-- Friday 4 December 2026, 14:30: an agency learns that a misconfigured server exposed
    applicants' files (risk, not high). -/
def agencyLeak : Breach.Breach :=
  { risk := .risk, awareAt := Breach.minuteOf ⟨2026, 12, 4⟩ 14 30 }
-- The 72 hours end with 14:59 on Monday 7 December, as under the GDPR.
#guard edpsDeadline agencyLeak == Breach.minuteOf ⟨2026, 12, 7⟩ 15 0
#guard edpsDeadline agencyLeak == Breach.deadline agencyLeak
#guard operationalBreachDeadline agencyLeak == Breach.minuteOf ⟨2026, 12, 7⟩ 15 0
#guard (obligations agencyLeak).core.notifyAuthority
#guard !(obligations agencyLeak).core.communicateSubjects
#guard (obligations agencyLeak).informDPO
-- High risk, encrypted laptop: notified to the EDPS, no communication (Art. 35(3)(a)).
#guard (obligations { risk := .highRisk, awareAt := 0, exemptions := [.a_unintelligible] }).core
  ==
  { document := true, notifyAuthority := true, communicateSubjects := false,
    publicCommunication := false, processorNotifiesController := false }

/-! ## Prior consultation (Arts. 40(2) and 90(4)) -/

-- Art. 40(2): received Monday 5 January 2026, eight weeks: Monday 2 March 2026 (as GDPR).
#guard Date.ofDays (adviceDeadline [] { received := ⟨2026, 1, 5⟩ }) == ⟨2026, 3, 2⟩
#guard Date.ofDays (adviceDeadline []
  { received := ⟨2026, 1, 5⟩,
    extensionNotifiedOn := some ⟨2026, 1, 20⟩ }) == ⟨2026, 4, 13⟩
-- Art. 90(4): six weeks, Monday 16 February; extended by a month, Monday 16 March 2026.
#guard Date.ofDays (operationalAdviceDeadline [] { received := ⟨2026, 1, 5⟩ }) == ⟨2026, 2, 16⟩
#guard Date.ofDays (operationalAdviceDeadline []
  { received := ⟨2026, 1, 5⟩, extensionNotifiedOn := some ⟨2026, 1, 20⟩ }) == ⟨2026, 3, 16⟩
-- Extension notified after the month: no effect.
#guard Date.ofDays (operationalAdviceDeadline []
  { received := ⟨2026, 1, 5⟩, extensionNotifiedOn := some ⟨2026, 2, 9⟩ }) == ⟨2026, 2, 16⟩

/-! ## Transfers (Arts. 46 to 50) -/

-- The Commission sends staff data to a Japanese partner covered by the adequacy decision.
#guard transferLawful { destination := .japan, date := ⟨2026, 6, 1⟩ }
-- Not solely for the controller's tasks (Art. 47(1)): adequacy is no ground.
#guard !transferLawful { destination := .japan, date := ⟨2026, 6, 1⟩, solelyForTasks := false }
-- A cloud processor in a third country with no adequacy: Commission clauses and remedies.
#guard transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    safeguards := [.commissionSCCs], rightsAndRemedies := true }
-- Without enforceable rights and remedies (Art. 48(1)): not safeguarded.
#guard !transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    safeguards := [.commissionSCCs] }
-- Binding corporate rules: only for a processor that is not a Union body (Art. 48(2)(d)).
#guard transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    safeguards := [.bindingCorporateRules true], processorIsUnionBody := false,
    rightsAndRemedies := true }
#guard !transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    safeguards := [.bindingCorporateRules true], rightsAndRemedies := true }
-- Art. 48(3): ad hoc clauses need the EDPS's authorisation.
#guard !transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    safeguards := [.adHocClauses false], rightsAndRemedies := true }
-- Art. 50(2): explicit consent is no derogation in the exercise of public powers.
#guard !transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    derogations := [.explicitConsent true], publicPowers := true }
#guard transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    derogations := [.explicitConsent true] }
-- Art. 50(1)(d) and (3): public interest recognised in Union law.
#guard transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩,
    derogations := [.publicInterest true], publicPowers := true }
-- Art. 50(1)(g) and (4): an extract of a public register, yes; the entire register only if
-- Union law authorises it (GDPR Art. 49(2) has no such exception).
#guard transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩, derogations := [.publicRegister false] }
#guard !transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩, derogations := [.publicRegister true] }
#guard transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩, derogations := [.publicRegister true],
    wholeRegisterAuthorised := true }
#guard !Transfers.transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩, derogations := [.publicRegister true] }
-- The GDPR's compelling-legitimate-interests derogation has no EUDPR counterpart.
/-- GDPR Art. 49(1) second subparagraph: all conditions met. -/
def compellingMet : Transfers.CompellingInterests :=
  { notRepetitive := true, limitedNumberOfDataSubjects := true,
    compellingAndNotOverridden := true, assessedWithSuitableSafeguards := true,
    authorityInformed := true, dataSubjectInformed := true }
#guard Transfers.transferLawful
  { destination := .other "X", date := ⟨2026, 6, 1⟩, compelling := some compellingMet }
#guard !transferLawful { destination := .other "X", date := ⟨2026, 6, 1⟩ }

-- Art. 94: operational data to a third-country police authority under an Art. 218 agreement.
#guard operationalTransferLawful { necessary := true, internationalAgreement := true }
#guard !operationalTransferLawful { necessary := true }

/-! ## Fines (Art. 66) -/

-- Tiers: Art. 34 (breach notification) lower, Art. 5 and Art. 48 upper, Art. 9 none.
#guard tierOf 34 == some .lower
#guard tierOf 5 == some .upper
#guard tierOf 48 == some .upper
#guard tierOf 9 == none
#guard tierOf 41 == none

/-- A breach of Art. 34 with an EDPS order ignored, proposed at EUR 25 000. -/
def lateNotification : Infringement :=
  { article := 34, orderNotComplied := true, proposed := 2500000 }
/-- An unlawful transfer (Art. 46) with an EDPS suspension order ignored, proposed at
    EUR 80 000: reduced to EUR 50 000. -/
def ignoredSuspension : Infringement :=
  { article := 46, orderNotComplied := true, proposed := 8000000 }

#guard finesInYear [lateNotification, ignoredSuspension] ==
  [(some .lower, 2500000), (some .upper, 5000000)]
-- No order ignored: no fine (Art. 66(1)).
#guard finesInYear [{ lateNotification with orderNotComplied := false }] == [(none, 0)]
-- Eleven upper-tier fines at the cap: the eleventh gets nothing (EUR 500 000 per year).
#guard (finesInYear (List.replicate 11 ignoredSuspension)).getLast? == some (some .upper, 0)
#guard total (finesInYear (List.replicate 11 ignoredSuspension)) == 50000000
-- A partly used cap: after nine upper fines (EUR 450 000), a tenth proposed at EUR 80 000 gets
-- EUR 50 000 and an eleventh nothing.
#guard total (finesInYear (List.replicate 9 ignoredSuspension ++
  [ignoredSuspension, ignoredSuspension])) == 50000000
-- Both tiers full: EUR 750 000, more than EUR 500 000 (the other reading of the caps).
#guard total (finesInYear (List.replicate 12 lateNotification ++
  List.replicate 12 ignoredSuspension)) == 75000000

-- Art. 66(4): linked infringements of Arts. 34 and 35: EUR 25 000; with Art. 5: EUR 50 000.
#guard linkedCap [34, 35] == 2500000
#guard linkedCap [34, 35, 5] == 5000000
#guard linkedCap [9] == 0
-- Art. 64(3): the Court may raise a lower-tier fine to EUR 25 000, not beyond.
#guard courtMayFix .lower 2500000
#guard !courtMayFix .lower 2500001

/-! ## EDPS and remedies (Arts. 58, 63 and 65) -/

#guard CorrectivePower.j_suspendDataFlows.fineEnforceable
#guard !CorrectivePower.i_fine.fineEnforceable
-- Art. 63(3): complaint lodged Monday 5 January 2026; three months end Sunday 5 April, so
-- Monday 6 April. With no answer, deemed rejected from 7 April.
#guard Date.ofDays (complaintDeadline [] { lodged := ⟨2026, 1, 5⟩ }) == ⟨2026, 4, 6⟩
#guard !deemedNegative [] { lodged := ⟨2026, 1, 5⟩ } ⟨2026, 4, 6⟩
#guard deemedNegative [] { lodged := ⟨2026, 1, 5⟩ } ⟨2026, 4, 7⟩
#guard !deemedNegative [] { lodged := ⟨2026, 1, 5⟩, informedOn := some ⟨2026, 3, 1⟩ } ⟨2026, 9, 1⟩
-- Easter Monday 6 April 2026 as an EDPS holiday: the period ends on Tuesday 7 April.
#guard Date.ofDays (complaintDeadline [⟨2026, 4, 6⟩] { lodged := ⟨2026, 1, 5⟩ }) == ⟨2026, 4, 7⟩
#guard compensationDue true false true
#guard !compensationDue false true true

/-! ## Chapter IX -/

-- Eurojust processing case data for a joint investigation under its Regulation: lawful.
#guard operationalLawful { necessaryForTask := true, basedOnUnionLaw := true }
-- Consent of the suspect does not replace the Union-law basis.
#guard !operationalLawful { necessaryForTask := true, basedOnUnionLaw := false, consent := true }
-- Art. 76: genetic data only where strictly necessary, with safeguards.
#guard !operationalLawful
  { necessaryForTask := true, basedOnUnionLaw := true,
    specialCategory := true }
-- Art. 78(3): three months, Friday 5 June 2026, for a request of 5 March 2026.
#guard Date.ofDays (operationalRightsDeadline [] ⟨2026, 3, 5⟩) == ⟨2026, 6, 5⟩
-- Art. 88(2): a log created on 29 February 2024 is deleted after 28 February 2027.
#guard logDeletionDate ⟨2024, 2, 29⟩ == ⟨2027, 2, 28⟩

/-! ## Witnesses -/

/-- Non-vacuity of `lawful_has_basis` (Art. 5(1)): a lawful operation exists. -/
theorem lawful_witness : ∃ o, lawful o = true := ⟨{ time := 0, grounds := [.c_contract] }, rfl⟩

/-- Non-vacuity of `finesInYear_within_annual` (Art. 66(3)): the upper annual cap is reached. -/
theorem upper_cap_reached :
    tierTotal .upper (finesInYear (List.replicate 10 ignoredSuspension)) = Tier.upper.annual := by
  decide

end EuLaw.GDPR.EUDPRTests
