import EuLawLean.Transport.COSS

/-!
# Regulation (EC) No 2099/2002: concrete cases

The IMO amendments, their dates and the COSS votes are invented illustrations; the votes use the
2026 population figures. The Art. 2(2) list and the dates of Arts. 7a and 12 are those of the
text.
-/

namespace EuLaw.Transport.COSSTests

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.MemberState
open EuLaw.Transport.COSS

/-! ## Art. 2: international instruments and the list of acts -/

-- Art. 2(1): a MARPOL resolution of the IMO referred to in Directive 2005/35 is an
-- international instrument; an industry guideline is not; an ILO convention not referred to is not.
/-- Art. 2(1): an IMO resolution referred to in the maritime legislation. -/
def marpolAnnexVI : Instrument := { source := .imo, kind := .resolution, referredTo := true }
/-- Art. 2(1): a standard of a body not listed. -/
def industryGuideline : Instrument := { source := .other, kind := .standard, referredTo := true }
/-- Art. 2(1): an ILO convention to which no listed act refers. -/
def iloUnreferenced : Instrument := { source := .ilo, kind := .convention, referredTo := false }
/-- Art. 2(1): a provision adopted by the parties to a memorandum of understanding. -/
def parisMoU : Instrument := { source := .mouParties, kind := .provision, referredTo := true }
#guard marpolAnnexVI.isInternational
#guard !industryGuideline.isInternational
#guard !iloUnreferenced.isInternational
#guard parisMoU.isInternational

-- Art. 2(2): 25 acts, 6 Council acts, 18 of the Parliament and the Council, one Commission act.
#guard MaritimeAct.all.length == 25
#guard (MaritimeAct.all.filter (fun act => act.info.author == .council)).length == 6
#guard (MaritimeAct.all.filter (fun act => act.info.author == .parliamentAndCouncil)).length == 18
#guard (MaritimeAct.all.filter (fun act => act.info.author == .commission)).length == 1
-- Art. 2(2): no act appears twice (form, year and number are distinct).
#guard (MaritimeAct.all.map (fun act => (act.info.year, act.info.number))).eraseDups.length == 25
-- Art. 2(2)(e): Directive 1999/32 only for its Art. 4(d)(2).
#guard MaritimeAct.e.info.limitedTo == some "Art. 4(d)(2)"
-- Art. 2(2), footnotes: six acts of 23 April 2009, all in OJ L 131 of 28 May 2009.
#guard (MaritimeAct.all.filter (fun act => act.info.ojIssue == 131)).length == 6
#guard MaritimeAct.t.info.ojDate == ⟨2009, 5, 28⟩ && MaritimeAct.t.info.page == 11
-- Art. 2(2)(y): Directive 2014/90 on marine equipment, OJ L 257, 28.8.2014, p. 146.
#guard MaritimeAct.y.info == { form := .directive, author := .parliamentAndCouncil, year := 2014, number := 90, ojIssue := 257, ojDate := ⟨2014, 8, 28⟩, page := 146 }

/-! ## Art. 3: COSS votes under the examination procedure -/

/-- Votes: `no` vote against, `abst` abstain, all others in favour. -/
def votes (no abst : List MemberState) (s : MemberState) : Vote :=
  if s ∈ no then .against else if s ∈ abst then .abstain else .inFavour

-- Unanimous COSS: the Commission adopts the exclusion measure.
/-- Art. 3(2): every Member State votes in favour. -/
def unanimous : Ballot := ballot2026 (votes [] [])
#guard Comitology.finalOutcome committeeContext unanimous none == .mustAdopt
-- The five largest Member States abstain: no qualified majority either way, no opinion,
-- and under Art. 3(2) (Assumption 1) the Commission cannot adopt.
/-- Art. 3(2): the five most populous Member States abstain. -/
def bigAbstain : Ballot := ballot2026 (votes [] [germany, france, italy, spain, poland])
#guard Comitology.examinationOpinion true bigAbstain == .noOpinion
#guard Comitology.finalOutcome committeeContext bigAbstain none == .cannotAdopt
-- The same vote under an ordinary examination procedure would let the Commission adopt.
#guard Comitology.finalOutcome {} bigAbstain none == .mayAdopt
-- Referral to the appeal committee, which is unanimous: adoption.
#guard Comitology.finalOutcome committeeContext bigAbstain (some unanimous) == .mustAdopt

/-! ## Arts. 4 and 5(2): applicability and exclusion -/

-- Art. 4: a SOLAS amendment in force and not excluded applies; once excluded it does not.
#guard (AmendmentStatus.mk true false).applies
#guard !(AmendmentStatus.mk true true).applies
#guard !(AmendmentStatus.mk false false).applies

-- Art. 5(2): an IMO amendment manifestly lowering the safety standard of Directive 2009/45.
/-- Art. 5(2): a manifest risk of lowering the safety standard. -/
def lowersSafety : Evaluation :=
  { withinScope := true, manifest := true, lowersSafety := true,
    lowersPollutionPrevention := false, lowersLivingWorking := false, incompatible := false }
/-- Art. 5(2) second subparagraph: a field of the regulatory procedure. -/
def regField : Field := { regulatoryProcedure := true, withinImplementingPowers := true }
#guard mayExclude lowersSafety regField
-- Only a doubtful (non-manifest) risk: no exclusion.
/-- Art. 5(2): the same risk, not manifest. -/
def doubtful : Evaluation := { lowersSafety with manifest := false }
#guard !mayExclude doubtful regField
-- A field outside the regulatory procedure: no exclusion.
#guard !mayExclude lowersSafety { regField with regulatoryProcedure := false }
-- Incompatibility alone suffices.
/-- Art. 5(2): a manifest incompatibility only. -/
def incompatibleOnly : Evaluation := { lowersSafety with lowersSafety := false, incompatible := true }
#guard mayExclude incompatibleOnly regField
-- Art. 5(2) with Art. 3(2): unanimous COSS, manifest risk: the exclusion is adoptable;
-- no opinion in COSS: it is not.
#guard exclusionAdoptable lowersSafety regField unanimous none
#guard !exclusionAdoptable lowersSafety regField bigAbstain none
#guard !exclusionAdoptable doubtful regField unanimous none

/-! ## Art. 5(3): the time limit -/

-- An IMO amendment deemed accepted on 1 July 2027 unless objected to, entering into force on
-- 1 January 2028: the reference date is 1 July 2027.
/-- Art. 5(3): end of the tacit acceptance period of the invented amendment. -/
def tacit : Date := ⟨2027, 7, 1⟩
/-- Art. 5(3): envisaged entry into force of the invented amendment. -/
def envisaged : Date := ⟨2028, 1, 1⟩
#guard referenceDate (some tacit) (some envisaged) == some tacit
#guard referenceDate none (some envisaged) == some envisaged
-- Completion on 1 June 2027 is in time; on 2 June 2027 it is late.
#guard completedInTimeFor ⟨2027, 6, 1⟩ (some tacit) (some envisaged)
#guard !completedInTimeFor ⟨2027, 6, 2⟩ (some tacit) (some envisaged)
-- Without a tacit acceptance period, the envisaged entry into force governs.
#guard completedInTimeFor ⟨2027, 12, 1⟩ none (some envisaged)
#guard !completedInTimeFor ⟨2027, 12, 2⟩ none (some envisaged)
-- Month-end (Assumption 2): 31 January plus one month is 28 February 2027, so completion on
-- 31 January is in time for 28 February, although 28 days separate them.
#guard (Date.mk 2027 1 31).addMonths 1 == ⟨2027, 2, 28⟩
#guard completedInTime ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩
#guard (Date.mk 2027 2 28).toDays - (Date.mk 2027 1 31).toDays == 28

-- Art. 5(3) first subparagraph: the Commission initiates, also at a Member State's request.
#guard initiator .memberStateRequest == "Commission"

-- Art. 5(4): standstill during the procedure.
#guard !memberStateMayIntegrate true true
#guard memberStateMayIntegrate true false
#guard memberStateMayIntegrate false true

/-! ## Art. 6 -/

-- Art. 6: an integrated amendment is published for information; an excluded one is not.
#guard publishForInformation true (AmendmentStatus.mk true false)
#guard !publishForInformation true (AmendmentStatus.mk true true)

/-! ## Art. 7: adding acts to Art. 2(2) -/

-- An act conferring powers on COSS in force on 17 September 2014 (illustrative date) may be
-- added; an act in force before 5 November 2002 may not.
#guard mayAddByDelegatedAct true ⟨2014, 9, 17⟩
#guard !mayAddByDelegatedAct true ⟨1995, 1, 1⟩
#guard !mayAddByDelegatedAct false ⟨2014, 9, 17⟩
#guard !mayAddByDelegatedAct true adoption

/-! ## Art. 7a: the delegation -/

#guard periodEndDate 0 == ⟨2024, 7, 26⟩ && periodEndDate 1 == ⟨2029, 7, 26⟩
#guard delegationReportDue 1 == ⟨2028, 10, 26⟩ && oppositionDeadline 1 == ⟨2029, 4, 26⟩
-- Tacitly extended: the power exists on 11 December 2026.
/-- Art. 7a(2): no opposition and no revocation. -/
def noEvents : Delegation := { opposedAtEndOf := none, revocation := none }
#guard delegationActive noEvents ⟨2026, 12, 11⟩
#guard !delegationActive noEvents ⟨2019, 7, 25⟩
-- Had the Council opposed the extension at the end of the first period, no power after it.
/-- Art. 7a(2): extension opposed at the end of the first period. -/
def opposed : Delegation := { opposedAtEndOf := some 0, revocation := none }
#guard delegationActive opposed ⟨2024, 7, 25⟩
#guard !delegationActive opposed ⟨2024, 7, 26⟩
-- A revocation published on 1 March 2027 with no later date: effective 2 March 2027.
/-- Art. 7a(3): revocation published on 1 March 2027. -/
def revoked : Delegation := { opposedAtEndOf := none, revocation := some (⟨2027, 3, 1⟩, none) }
#guard delegationActive revoked ⟨2027, 3, 1⟩
#guard !delegationActive revoked ⟨2027, 3, 2⟩
-- A later date specified in the decision prevails.
#guard revocationEffective (⟨2027, 3, 1⟩, some ⟨2027, 6, 1⟩) == ⟨2027, 6, 1⟩
-- Art. 7a(6): a delegated act notified on 10 March 2026; two months end on Sunday
-- 10 May 2026, so the period ends on Monday 11 May (Reg 1182/71, Art. 3(4)).
#guard objectionPeriodEnd [] ⟨2026, 3, 10⟩ false == (Date.mk 2026 5 11).toDays
#guard objectionPeriodEnd [] ⟨2026, 3, 10⟩ true == (Date.mk 2026 7 10).toDays
#guard delegatedActInForce false true false
#guard !delegatedActInForce true true true
#guard delegatedActInForce false false true

/-! ## Arts. 8 to 12 -/

#guard AmendedRegulation.reg2978_94.periodMonths == 3
#guard AmendedRegulation.reg613_91.repealedBy == some .l
#guard AmendedRegulation.reg2978_94.repealedBy == none
-- Art. 12: published 29 November 2002, in force 19 December 2002.
#guard inForce == ⟨2002, 12, 19⟩

end EuLaw.Transport.COSSTests
