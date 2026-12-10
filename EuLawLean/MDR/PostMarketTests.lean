import EuLawLean.MDR.PostMarket
import EuLawLean.MDR.Vigilance
import EuLawLean.MDR.UDI
import EuLawLean.MDR.PRRC
import EuLawLean.MDR.ClinicalInvestigation

/-!
# MDR post-market, vigilance, UDI, PRRC and clinical investigation: tests

Worked cases for `PostMarket.lean`, `Vigilance.lean`, `UDI.lean`, `PRRC.lean` and
`ClinicalInvestigation.lean`. Holidays are empty unless stated (as if no public holiday falls in
the period); weekdays were checked against the calendar.
-/

namespace EuLaw.MDR.PostMarketTests

open EuLaw.Time EuLaw.MDR

/-! ## Post-market surveillance -/

section PMS
open PostMarket

-- A knee brace manufacturer (class I, Rule 1): PMS system and plan, a PMS report updated when
-- necessary (Art. 85), no PSUR, no fixed frequency, made available to the authority on request.
def brace : Product := Product.ofDevice kneeBrace
#guard brace.cls == .I
#guard pmsSystemRequired brace
#guard planInTechnicalDocumentation brace
#guard reportKind brace.cls == .pmsReport
#guard psurIntervalMonths brace.cls == none
#guard nextUpdateDue brace.cls ⟨2026, 6, 1⟩ == none
#guard channel brace none ⟨2026, 12, 10⟩ == .onRequestToAuthority

-- The same brace made to measure for one patient (custom-made): the PMS plan is not part of
-- Annex II technical documentation (Art. 84).
#guard !planInTechnicalDocumentation (Product.ofDevice kneeBrace true)

-- A class IIa device (feeding pump, Rule 12): PSUR at least every two years, made available to
-- the notified body (Art. 86(3)).
def feedingPump : Product := Product.ofDevice { active := true, administersOrRemovesSubstances := true }
#guard feedingPump.cls == .IIa
#guard nextUpdateDue feedingPump.cls ⟨2026, 6, 1⟩ == some ⟨2028, 6, 1⟩
#guard channel feedingPump none ⟨2026, 12, 10⟩ == .availableToNotifiedBody

-- A hip implant (class III): PSUR at least annually, submitted to the notified body; as no
-- Eudamed notice exists yet, directly (MDCG 2022-21).
def hip : Product := Product.ofDevice hipImplant
#guard hip.cls == .III
#guard nextUpdateDue hip.cls ⟨2026, 6, 1⟩ == some ⟨2027, 6, 1⟩
#guard channel hip none ⟨2026, 12, 10⟩ == .directToNotifiedBody
-- With a hypothetical notice on 1 March 2027, the Eudamed channel applies from 1 September 2027.
#guard channel hip (some ⟨2027, 3, 1⟩) ⟨2027, 8, 31⟩ == .directToNotifiedBody
#guard channel hip (some ⟨2027, 3, 1⟩) ⟨2027, 9, 1⟩ == .eudamedToNotifiedBody

-- A dental filling: implantable class IIa, so submitted under Art. 86(2) despite class IIa.
#guard (Product.ofDevice { invasiveness := .implantable, placedInTeeth := true }).cls == .IIa
#guard submissionRequired (Product.ofDevice { invasiveness := .implantable, placedInTeeth := true })

end PMS

/-! ## Vigilance -/

section Vigilance
open Vigilance Reg1182_71

-- A class III hip implant incident with a patient death, the manufacturer aware on Thursday
-- 3 December 2026: 10 days end on Sunday 13 December, moved to Monday 14 December (Art. 3(4)).
def hipDeath : Incident := { awareness := ⟨2026, 12, 3⟩, deathOrDeterioration := true }
#guard mustReport hipDeath
#guard deadlineDays hipDeath == 10
#guard deadlineDate [] hipDeath == ⟨2026, 12, 14⟩
-- The 15-day limit alone would give Friday 18 December.
#guard deadlineDate [] { hipDeath with deathOrDeterioration := false } == ⟨2026, 12, 18⟩
-- An incomplete initial report on 10 December, completed on 20 December, meets the limit.
#guard onTime [] hipDeath [{ date := ⟨2026, 12, 10⟩, complete := false }, { date := ⟨2026, 12, 20⟩ }]
#guard !onTime [] hipDeath [{ date := ⟨2026, 12, 15⟩ }]

-- A serious public health threat known on Friday 11 December 2026: 2 days end on Sunday 13,
-- moved to Monday 14 (Art. 3(4)); the period (Saturday to Monday) has only one working day, so
-- Art. 3(5) extends it to Tuesday 15 December.
def threat : Incident :=
  { awareness := ⟨2026, 12, 11⟩, publicHealthThreat := true, deathOrDeterioration := true }
#guard deadlineDays threat == 2
#guard deadlineDate [] threat == ⟨2026, 12, 15⟩
-- Known on Wednesday 23 December 2026 with 25 and 26 December as holidays: 2 days end on
-- Friday 25 (holiday), moved to Monday 28; Thursday 24 and Monday 28 are two working days.
def christmas2026 : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]
#guard deadlineDate christmas2026 { threat with awareness := ⟨2026, 12, 23⟩ } == ⟨2026, 12, 28⟩

-- MDCG 2023-3 Rev.2, question 14: aware of reportability on 1 July 2022, 15 days. The guidance
-- says 16 July 2022, a Saturday; under the guidance's own Art. 3(4) rule the limit is Monday
-- 18 July. The death variant (aware 2 July 2022, 10 days): Tuesday 12 July, as in the guidance.
#guard deadlineDate [] { awareness := ⟨2022, 7, 1⟩ } == ⟨2022, 7, 18⟩
#guard deadlineDate [] { awareness := ⟨2022, 7, 2⟩, deathOrDeterioration := true } == ⟨2022, 7, 12⟩

-- An expected, documented and quantified side-effect is not reported individually (trend
-- reporting instead); an uncertain case is reported.
#guard !mustReport { awareness := ⟨2026, 12, 3⟩, documentedSideEffect := true }
#guard mustReport { awareness := ⟨2026, 12, 3⟩, serious := false, uncertain := true }

-- A recall planned for 15 January 2027, not urgent: report by 15 January 2027 at the latest.
#guard ({ start := ⟨2027, 1, 15⟩ } : FSCA).deadline == some ⟨2027, 1, 15⟩
#guard ({ start := ⟨2027, 1, 15⟩, urgent := true } : FSCA).deadline == none

-- Periodic summary reporting for a well-documented recurring incident, agreed with the
-- coordinating authority.
#guard periodicSummaryAllowed { similar := true, commonAndWellDocumented := true, agreed := true }
#guard !periodicSummaryAllowed { similar := true, rootCauseIdentified := true, agreed := false }

end Vigilance

/-! ## UDI -/

section UDI
open UDI

-- A class IIa device on 1 January 2024: UDI carrier on the label (from 26 May 2023); if reusable,
-- direct marking only from 26 May 2025.
def iiaReusable : Product := { cls := .IIa, reusable := true }
#guard labelDate iiaReusable == ⟨2023, 5, 26⟩
#guard labelRequired iiaReusable ⟨2024, 1, 1⟩
#guard !directMarkingRequired iiaReusable ⟨2024, 1, 1⟩
#guard directMarkingRequired iiaReusable ⟨2025, 5, 26⟩
-- Unless direct marking is not technologically feasible.
#guard !directMarkingRequired { iiaReusable with markingInfeasible := true } ⟨2025, 5, 26⟩
-- A class I device on 1 January 2024: not yet (26 May 2025); a reusable class I device needs
-- direct marking from 26 May 2027.
#guard !labelRequired { cls := .I } ⟨2024, 1, 1⟩
#guard labelRequired { cls := .I } ⟨2025, 5, 26⟩
#guard directMarkingDate { cls := .I, reusable := true } == ⟨2027, 5, 26⟩
-- A hip implant: from 26 May 2021. An implantable class IIa dental filling: also 2021.
#guard labelDate (Product.ofDevice hipImplant) == ⟨2021, 5, 26⟩
#guard labelDate (Product.ofDevice { invasiveness := .implantable, placedInTeeth := true }) == ⟨2021, 5, 26⟩
-- Custom-made devices: no UDI.
#guard !labelRequired { cls := .III, customMade := true } ⟨2026, 1, 1⟩

-- Eudamed registration (Art. 29, Art. 123(3)(d), (e)): a device first placed on the market in
-- 2024 and still sold: by 27 November 2026; a new device from 1 July 2026: before placing it.
#guard registrationDeadline { cls := .IIa } ⟨2024, 3, 1⟩ true == some ⟨2026, 11, 27⟩
#guard registrationDeadline { cls := .IIa } ⟨2024, 3, 1⟩ false == none
#guard registrationDeadline { cls := .IIa } ⟨2026, 7, 1⟩ true == some ⟨2026, 7, 1⟩

end UDI

/-! ## PRRC -/

section PRRC
open PRRC

-- A small manufacturer (20 persons, EUR 3 million turnover) with an external regulatory
-- consultant permanently and continuously at its disposal: engineering degree and 18 months of
-- regulatory experience.
def consultant : Person :=
  { qualification := { degree := true, regulatoryMonths := 18 }, arrangement := .permanentlyAtDisposal }
def smallMaker : Operator :=
  { role := .manufacturer false, enterpriseSize := size 20 3000 2500, prrcs := [consultant] }
#guard smallMaker.enterpriseSize == .small
#guard compliant smallMaker
-- The same arrangement in a medium-sized company (120 persons) is not enough.
#guard !compliant { smallMaker with enterpriseSize := size 120 30000 20000 }
-- A consultant only called in occasionally does not count, even for a micro enterprise.
#guard !compliant { smallMaker with prrcs := [{ consultant with arrangement := .occasional }] }
-- Without a degree, 18 months are not enough; 48 months are.
#guard !compliant { smallMaker with prrcs := [{ consultant with qualification := { regulatoryMonths := 18 } }] }
#guard compliant { smallMaker with prrcs := [{ consultant with qualification := { regulatoryMonths := 48 } }] }
-- A custom-made orthosis workshop: two years in orthopaedic manufacturing suffice.
#guard compliant { role := .manufacturer true, enterpriseSize := .micro,
                   prrcs := [{ qualification := { manufacturingMonths := 24 }, arrangement := .inOrganisation }] }
-- Two PRRCs need a written allocation of responsibilities (Art. 15(4)).
#guard !compliant { smallMaker with prrcs := [consultant, consultant] }
#guard compliant { smallMaker with prrcs := [consultant, consultant], writtenAllocation := true }
-- An authorised representative may use an external PRRC whatever its size.
#guard compliant { role := .authorisedRepresentative, enterpriseSize := .large, prrcs := [consultant] }

end PRRC

/-! ## Clinical investigations -/

section CI
open ClinicalInvestigation

-- A class IIb implant (Rule 8 default, for example a long-term bone fixation device).
def iibImplant : Device := { invasiveness := .implantable }
#guard classify iibImplant == .IIb

-- Application submitted on Monday 1 February 2027, validated by notification on Monday
-- 8 February; authorisation needed (Art. 70(7)(b)); the Member State decides within 45 days,
-- by Thursday 25 March 2027, or with experts within 65 days, by Wednesday 14 April.
def implantStudy : Investigation :=
  { device := iibImplant, application := { submitted := ⟨2027, 2, 1⟩, notified := some ⟨2027, 2, 8⟩ },
    authorisation := some ⟨2027, 3, 19⟩ }
#guard route implantStudy == .afterAuthorisation
#guard validationDate [] implantStudy.application == some ⟨2027, 2, 8⟩
#guard Date.ofDays (decisionDeadline [] ⟨2027, 2, 8⟩ false 0) == ⟨2027, 3, 25⟩
#guard Date.ofDays (decisionDeadline [] ⟨2027, 2, 8⟩ true 0) == ⟨2027, 4, 14⟩
#guard earliestStart [] implantStudy == some ⟨2027, 3, 19⟩
-- Not yet authorised: no start.
#guard earliestStart [] { implantStudy with authorisation := none } == none
-- The same application for a class I device (knee brace): from Tuesday 9 February.
#guard earliestStart [] { implantStudy with device := kneeBrace } == some ⟨2027, 2, 9⟩
-- Unless national law requires an authorisation.
#guard earliestStart [] { implantStudy with device := kneeBrace, nationalAuthorisation := true,
                                             authorisation := none } == none
-- Without notification, validation on the last day of the 10 days: Thursday 11 February.
#guard validationDate [] { submitted := ⟨2027, 2, 1⟩ } == some ⟨2027, 2, 11⟩
-- Incomplete dossier: told on 5 February, sponsor answers on 12 February, Member State silent:
-- validation 5 days later, Wednesday 17 February. An answer on 16 February (11 days) lapses.
def answered12 : Completion := { informed := ⟨2027, 2, 5⟩, received := some ⟨2027, 2, 12⟩ }
#guard validationDate [] { submitted := ⟨2027, 2, 1⟩, completion := some answered12 } == some ⟨2027, 2, 17⟩
def answered16 : Completion := { informed := ⟨2027, 2, 5⟩, received := some ⟨2027, 2, 16⟩ }
#guard validationDate [] { submitted := ⟨2027, 2, 1⟩, completion := some answered16 } == none

-- End on Tuesday 15 June 2027: notice by Wednesday 30 June, report by Thursday 15 June 2028;
-- after an early termination on the same day, report by Wednesday 15 September 2027.
#guard endNotice [] ⟨2027, 6, 15⟩ == ⟨2027, 6, 30⟩
#guard Date.ofDays (reportDeadline [] ⟨2027, 6, 15⟩ false) == ⟨2028, 6, 15⟩
#guard Date.ofDays (reportDeadline [] ⟨2027, 6, 15⟩ true) == ⟨2027, 9, 15⟩
#guard haltNotice [] ⟨2027, 6, 15⟩ true == .within24Hours

-- PMCF investigation notified on 1 March 2027: may start on 31 March, not on 30 March.
#guard pmcfNoticeOk ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩
#guard !pmcfNoticeOk ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩
-- Substantial modification notified on 1 March 2027: from 8 April (38 days), 15 April with
-- experts.
#guard modificationEarliest ⟨2027, 3, 1⟩ false false == some ⟨2027, 4, 8⟩
#guard modificationEarliest ⟨2027, 3, 1⟩ true false == some ⟨2027, 4, 15⟩

-- A serious adverse event with a reasonably possible causal link and imminent risk: 2 days
-- (MDCG 2020-10/1); otherwise 7.
#guard saeGuidanceDays { serious := true, causalOrPossible := true, imminentRisk := true } == 2
#guard ({ serious := true, causalOrPossible := false } : AdverseEvent).reportable == false

end CI

end EuLaw.MDR.PostMarketTests
