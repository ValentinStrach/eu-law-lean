import EuLawLean.CivilJustice.ThirdCountryAgreementsFamily

/-!
# Regulation (EC) No 664/2009 (third-country agreements in family matters): tests

Invented but realistic cases checked with `#guard`: dates and expiry (Arts. 13 to 15), scope
(Arts. 1, 2), notification (Art. 3), assessment (Art. 4), time limits (Arts. 5, 6, 8, 9),
the clause (Art. 5(2)), participation (Art. 7), conclusion (Arts. 8, 9), information
(Arts. 10, 11) and transitional rules (Art. 12). Public holidays are those of
`EuLaw.Time.Reg1182_71.christmas2025` (25 and 26 December 2025, 1 January 2026).
-/

namespace EuLaw.CivilJustice.ThirdCountryAgreementsFamily.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.CivilJustice.ThirdCountryAgreementsFamily

/-! ## Dates and expiry (Arts. 13 to 15) -/

-- Published on 31 July 2009, in force on 20 August 2009.
#guard entryIntoForce == ⟨2009, 8, 20⟩
#guard !inForce none ⟨2009, 8, 19⟩ && inForce none ⟨2009, 8, 20⟩
-- No report submitted: still in force in December 2026.
#guard inForce none ⟨2026, 12, 11⟩

#guard !reportTimely ⟨2017, 7, 6⟩ && reportTimely ⟨2017, 7, 7⟩

-- A report reaching the Parliament on 20 November 2025 and the Council on 3 December 2025:
-- the three years run from 1 January 2026, so the Regulation expires on 1 January 2029.
#guard laterSubmission ⟨2025, 11, 20⟩ ⟨2025, 12, 3⟩ == ⟨2025, 12, 3⟩
#guard expiryPeriodStart ⟨2025, 11, 20⟩ ⟨2025, 12, 3⟩ == ⟨2026, 1, 1⟩
#guard expiryDate ⟨2025, 11, 20⟩ ⟨2025, 12, 3⟩ == ⟨2029, 1, 1⟩
-- The order of the institutions does not matter.
#guard expiryDate ⟨2025, 12, 3⟩ ⟨2025, 11, 20⟩ == ⟨2029, 1, 1⟩
#guard inForce (some (⟨2025, 11, 20⟩, ⟨2025, 12, 3⟩)) ⟨2028, 12, 31⟩
#guard !inForce (some (⟨2025, 11, 20⟩, ⟨2025, 12, 3⟩)) ⟨2029, 1, 1⟩
-- Negotiations ongoing on 1 January 2029 may still be completed (Art. 14(2)).
#guard procedureContinues (some (⟨2025, 11, 20⟩, ⟨2025, 12, 3⟩)) ⟨2029, 6, 1⟩ true
#guard !procedureContinues (some (⟨2025, 11, 20⟩, ⟨2025, 12, 3⟩)) ⟨2029, 6, 1⟩ false

/-! ## Scope (Arts. 1 and 2) -/

/-- A Member State wants to amend its bilateral agreement with a neighbouring third country on
    the recognition of divorce judgments and maintenance decisions (Arts. 1(2), 2(1)(a)). -/
def divorceTreaty : Envisaged :=
  { kind := .bilateral, purpose := .amendExisting, familyMatters := true,
    exclusiveCompetence := true, unionAgreementExists := false }

#guard divorceTreaty.inScope
-- Matters outside exclusive Community competence.
#guard !({ divorceTreaty with exclusiveCompetence := false }).inScope
-- The Union already has an agreement with that country on the same subject-matter (Art. 1(3)).
#guard !({ divorceTreaty with unionAgreementExists := true }).inScope
-- A regional agreement of the Nordic kind (Art. 2(1)(b)).
#guard ({ divorceTreaty with kind := .regional, purpose := .concludeNew }).inScope

/-! ## Notification (Art. 3) -/

/-- A written notification with the draft protocol, made before formal talks start. -/
def letter : Notification :=
  { inWriting := true, beforeFormalNegotiations := true, documents := true,
    subjectMatter := true, issues := true }

#guard letter.complete
-- Notified only after the first formal round.
#guard !({ letter with beforeFormalNegotiations := false }).complete
-- Announced orally at a meeting.
#guard !({ letter with inWriting := false }).complete

/-! ## Assessment (Art. 4) -/

/-- Strong family ties through a large diaspora, with no harm to Union law or policy. -/
def diaspora : Assessment :=
  { ties := [.social, .historical], specificInterest := true, unionLawIntact := true,
    externalPolicyIntact := true }

-- Notification received on 26 September 2025.
#guard diaspora.mayOpen ⟨2025, 9, 26⟩
-- A Union mandate with that country is planned for 1 March 2027, within 24 months: no.
#guard mandateEnvisagedSoon ⟨2025, 9, 26⟩ (some ⟨2027, 3, 1⟩)
#guard !({ diaspora with unionMandate := some ⟨2027, 3, 1⟩ }).mayOpen ⟨2025, 9, 26⟩
-- The 24 months end on 26 September 2027; a mandate planned for 1 October 2027 does not bar.
#guard (⟨2025, 9, 26⟩ : Date).addMonths 24 == ⟨2027, 9, 26⟩
#guard ({ diaspora with unionMandate := some ⟨2027, 10, 1⟩ }).mayOpen ⟨2025, 9, 26⟩
-- No ties shown.
#guard !({ diaspora with ties := [] }).mayOpen ⟨2025, 9, 26⟩
-- The draft would let the third country's courts override Union jurisdiction rules.
#guard !({ diaspora with unionLawIntact := false }).mayOpen ⟨2025, 9, 26⟩
#guard !({ diaspora with externalPolicyIntact := false }).mayOpen ⟨2025, 9, 26⟩

/-! ## Time limits (Arts. 5, 6, 8 and 9) -/

-- Received on 26 September 2025: day 90 is Thursday 25 December, a holiday, as is the 26th;
-- the limit runs to Monday 29 December 2025.
#guard asDate (firstLimit christmas2025 ⟨2025, 9, 26⟩) == ⟨2025, 12, 29⟩
-- Without holidays it would be 25 December.
#guard asDate (firstLimit [] ⟨2025, 9, 26⟩) == ⟨2025, 12, 25⟩
#guard decisionInTime christmas2025 ⟨2025, 9, 26⟩ true .noDiscussions ⟨2025, 12, 29⟩
#guard !decisionInTime christmas2025 ⟨2025, 9, 26⟩ true .noDiscussions ⟨2025, 12, 30⟩

-- Opinion received on 15 December 2025: discussions may be requested until 14 January 2026.
#guard asDate (discussionRequestLimit christmas2025 ⟨2025, 12, 15⟩) == ⟨2026, 1, 14⟩
#guard requestInTime christmas2025 ⟨2025, 12, 15⟩ ⟨2026, 1, 14⟩
#guard !requestInTime christmas2025 ⟨2025, 12, 15⟩ ⟨2026, 1, 15⟩

-- No request: the reasoned decision is due 130 days after receipt, on 3 February 2026.
#guard asDate (decisionLimitNoDiscussions christmas2025 ⟨2025, 9, 26⟩) == ⟨2026, 2, 3⟩
#guard decisionInTime christmas2025 ⟨2025, 9, 26⟩ false .noDiscussions ⟨2026, 2, 3⟩
#guard !decisionInTime christmas2025 ⟨2025, 9, 26⟩ false .noDiscussions ⟨2026, 2, 4⟩

-- Discussions closed on Friday 30 January 2026: day 30 is Sunday 1 March, so 2 March 2026.
#guard asDate (decisionLimitAfterDiscussions [] ⟨2026, 1, 30⟩) == ⟨2026, 3, 2⟩
#guard decisionInTime [] ⟨2025, 9, 26⟩ false (.discussionsClosed ⟨2026, 1, 30⟩)
  ⟨2026, 3, 2⟩
-- After discussions, the 130-day limit no longer governs.
#guard !decisionInTime [] ⟨2025, 9, 26⟩ false (.discussionsClosed ⟨2026, 1, 30⟩)
  ⟨2026, 3, 3⟩

-- Conclusion stage: text notified on 6 February 2026, decision due by 7 May 2026.
#guard asDate (firstLimit [] ⟨2026, 2, 6⟩) == ⟨2026, 5, 7⟩
-- A refusal decided on 2 March 2026 is notified to Parliament and Council by 1 April 2026.
#guard asDate (notifyInstitutionsLimit [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 1⟩

/-! ## The clause and participation (Arts. 5(2) and 7) -/

#guard hasClause (some .denunciation) && hasClause (some .replacement) && !hasClause none
#guard commissionInvolved true false && commissionInvolved false true
#guard !commissionInvolved false false

/-! ## Conclusion (Arts. 8 and 9) -/

/-- The negotiated amending protocol, with a replacement clause. -/
def protocol : Negotiated :=
  { notifiedBeforeSignature := true, unionLawIntact := true, newCircumstances := false,
    externalPolicyIntact := false, clause := some .replacement }

-- No new circumstances: external policy is not reassessed, so the protocol may be concluded.
#guard protocol.mayConclude
-- New sanctions against the third country since the opening (new and exceptional).
#guard !({ protocol with newCircumstances := true }).mayConclude
#guard ({ protocol with newCircumstances := true, externalPolicyIntact := true }).mayConclude
-- The clause was dropped in the final round.
#guard !({ protocol with clause := none }).mayConclude
#guard protocol.maySign true && !protocol.maySign false
#guard !({ protocol with notifiedBeforeSignature := false }).maySign true

#guard opinionAddressees .opening == [.memberState]
#guard opinionAddressees .conclusion == [.memberState, .parliament, .council]

/-! ## Information (Arts. 10 and 11) -/

#guard sentToMemberStates .notification true false
#guard sentToMemberStates .decision true false
-- The Member State asked that the draft not be shared with other Member States.
#guard !sentToMemberStates .notification false true
#guard !sentToMemberStates .documents true false && sentToMemberStates .documents true true

/-! ## Transitional provisions (Art. 12) -/

#guard provisionApplies .negotiating 3 none && provisionApplies .negotiating 11 none
#guard !provisionApplies .negotiating 12 none
#guard provisionApplies .completedNotConcluded 3 none
#guard provisionApplies .completedNotConcluded 9 (some 5)
#guard !provisionApplies .completedNotConcluded 8 (some 1)
#guard !provisionApplies .completedNotConcluded 5 none

end EuLaw.CivilJustice.ThirdCountryAgreementsFamily.Tests
