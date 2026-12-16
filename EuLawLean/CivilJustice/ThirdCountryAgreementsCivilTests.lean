import EuLawLean.CivilJustice.ThirdCountryAgreementsCivil

/-!
# Regulation 662/2009 (agreements with third countries on the applicable law): tests

Invented but realistic cases checked with `#guard`. Poland wants a bilateral agreement with
Ukraine on the law applicable to cross-border road traffic accidents (a Rome II matter); Finland
and Sweden consider a regional agreement with Norway on contracts of reindeer herders in the
border area. Periods use a selection of Commission public holidays of 2026 (Holy Thursday, Good
Friday, Easter Monday, 1 May, Ascension and the day after, Whit Monday, the end-of-year break).
-/

namespace EuLaw.CivilJustice.ThirdCountryAgreementsCivil.Tests

open EuLaw.Time EuLaw.CivilJustice.ThirdCountryAgreementsCivil

/-- A selection of Commission public holidays, 2026 to 1 January 2027. -/
def comHol : List Date := [⟨2026, 4, 2⟩, ⟨2026, 4, 3⟩, ⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩,
  ⟨2026, 5, 14⟩, ⟨2026, 5, 15⟩, ⟨2026, 5, 25⟩, ⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩,
  ⟨2026, 12, 28⟩, ⟨2026, 12, 29⟩, ⟨2026, 12, 30⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

/-! ## Dates (Arts. 13 to 15) -/

#guard entryIntoForce == ⟨2009, 8, 20⟩
#guard reportTimely ⟨2017, 7, 13⟩ && !reportTimely ⟨2017, 7, 12⟩
-- Report sent to Parliament on 10 March 2027 and to the Council on 31 March 2027: the three
-- years run from 1 April 2027.
#guard expiryPeriodStart ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ == ⟨2027, 4, 1⟩
#guard expiry ⟨2027, 3, 10⟩ ⟨2027, 3, 31⟩ == ⟨2030, 4, 1⟩
-- The Council receives it first: the later submission, to Parliament on 1 April, counts.
#guard expiry ⟨2027, 4, 1⟩ ⟨2027, 3, 31⟩ == ⟨2030, 5, 1⟩
-- No report submitted: the Regulation applies today.
#guard appliesOn none false ⟨2026, 12, 11⟩
#guard !appliesOn none false ⟨2009, 8, 19⟩
#guard appliesOn (some (⟨2027, 3, 10⟩, ⟨2027, 3, 31⟩)) false ⟨2030, 3, 31⟩
#guard !appliesOn (some (⟨2027, 3, 10⟩, ⟨2027, 3, 31⟩)) false ⟨2030, 4, 1⟩
-- A negotiation opened in 2029 and still ongoing at expiry continues (Art. 14(2)).
#guard appliesOn (some (⟨2027, 3, 10⟩, ⟨2027, 3, 31⟩)) true ⟨2031, 6, 1⟩

/-! ## Scope (Arts. 1 and 2) -/

/-- Poland and Ukraine: road traffic accidents (Rome II). -/
def polandUkraine : Envisaged := {}

#guard polandUkraine.inScope
-- Once the Community has an agreement with Ukraine on the same subject matter.
#guard !({ polandUkraine with communityAgreementExists := true } : Envisaged).inScope
-- An agreement on the recognition of judgments only falls outside Rome I and Rome II.
#guard !({ polandUkraine with romeMatters := false } : Envisaged).inScope
-- Amending an existing bilateral agreement is covered too.
#guard ({ polandUkraine with project := .amendExisting } : Envisaged).inScope

/-- Finland, Sweden and Norway: reindeer herding contracts in the border area. -/
def nordic : Envisaged := { kind := .regional }

#guard nordic.inScope
#guard !({ nordic with openForAccession := true } : Envisaged).inScope
#guard !({ nordic with localSituations := false } : Envisaged).inScope
#guard !({ nordic with neighbouring := false } : Envisaged).inScope
-- A bilateral agreement need not be local or between neighbours.
#guard ({ polandUkraine with neighbouring := false, localSituations := false } : Envisaged).inScope

/-! ## Notification (Art. 3) -/

/-- Poland's notification, received on Friday 13 February 2026, for talks from June. -/
def plNotice : Notification :=
  { received := ⟨2026, 2, 13⟩, envisagedOpening := ⟨2026, 6, 1⟩ }

#guard plNotice.valid
#guard !({ plNotice with inWriting := false } : Notification).valid
#guard !({ plNotice with specifiesIssues := false } : Notification).valid
-- Notified only after the talks had opened.
#guard !({ plNotice with received := ⟨2026, 6, 2⟩ } : Notification).valid

/-! ## Assessment (Art. 4) -/

/-- Poland shows geographic and economic ties with Ukraine. -/
def plAssessment : Assessment := { ties := [.geographic, .economic] }

#guard mayAuthoriseOpening ⟨2026, 3, 2⟩ plAssessment
#guard openingRefusals ⟨2026, 3, 2⟩ plAssessment == []
-- A Community mandate for negotiations with Ukraine is envisaged for January 2028.
#guard openingRefusals ⟨2026, 3, 2⟩
  { plAssessment with mandateEnvisaged := some ⟨2028, 1, 15⟩ } == [.communityMandate]
-- A mandate envisaged only for June 2028 is beyond 24 months.
#guard mayAuthoriseOpening ⟨2026, 3, 2⟩
  { plAssessment with mandateEnvisaged := some ⟨2028, 6, 1⟩ }
-- The boundary: exactly 24 months ahead is still within the period.
#guard !mayAuthoriseOpening ⟨2026, 3, 2⟩
  { plAssessment with mandateEnvisaged := some ⟨2028, 3, 2⟩ }
-- No ties shown and a risk to Community law: two reasons.
#guard openingRefusals ⟨2026, 3, 2⟩ { underminesCommunityLaw := true }
  == [.noSpecificInterest, .communityLaw]
#guard openingRefusals ⟨2026, 3, 2⟩ { plAssessment with underminesExternalPolicy := true }
  == [.externalPolicy]

/-! ## Time limits (Arts. 5 and 6) -/

-- 90 days from 13 February end on Ascension Thursday 14 May; 15 May is a holiday too, then the
-- weekend: Monday 18 May.
#guard firstResponseDeadline comHol ⟨2026, 2, 13⟩ == ⟨2026, 5, 18⟩
-- Without holidays it would be 14 May.
#guard firstResponseDeadline [] ⟨2026, 2, 13⟩ == ⟨2026, 5, 14⟩
#guard decisionDeadlineNoDiscussions comHol ⟨2026, 2, 13⟩ == ⟨2026, 6, 23⟩
-- Opinion received Friday 8 May: 30 days end on Sunday 7 June, so Monday 8 June.
#guard discussionRequestDeadline comHol ⟨2026, 5, 8⟩ == ⟨2026, 6, 8⟩
-- Poland asks for discussions on 5 June; they close on 1 December: decision by 31 December,
-- a holiday, so Monday 4 January 2027.
#guard refusalDecisionDeadline comHol ⟨2026, 2, 13⟩ ⟨2026, 5, 8⟩ (some ⟨2026, 6, 5⟩)
  (some ⟨2026, 12, 1⟩) == some ⟨2027, 1, 4⟩
-- Discussions still running: no deadline yet.
#guard refusalDecisionDeadline comHol ⟨2026, 2, 13⟩ ⟨2026, 5, 8⟩
  (some ⟨2026, 6, 5⟩) none == none
-- A request on 9 June is late: the 130-day limit applies.
#guard refusalDecisionDeadline comHol ⟨2026, 2, 13⟩ ⟨2026, 5, 8⟩ (some ⟨2026, 6, 9⟩)
  (some ⟨2026, 12, 1⟩) == some ⟨2026, 6, 23⟩
#guard refusalDecisionDeadline comHol ⟨2026, 2, 13⟩ ⟨2026, 5, 8⟩ none none
  == some ⟨2026, 6, 23⟩

/-! ## Commission participation (Art. 7) -/

#guard mustBeKeptInformed false && !mustBeKeptInformed true

/-! ## Conclusion (Arts. 8 and 9) -/

/-- The text agreed in Kyiv, with the denunciation clause. -/
def kyivText : NegotiatedAgreement := {}

#guard maySign kyivText && mayAuthoriseConclusion kyivText
#guard !maySign { kyivText with notifiedWithText := false }
#guard conclusionRefusals { kyivText with clause := none } == [.missingClause]
#guard mayAuthoriseConclusion { kyivText with clause := some .directReplacement }
-- The external policy concern is not reopened without new and exceptional circumstances.
#guard mayAuthoriseConclusion { kyivText with underminesExternalPolicy := true }
#guard conclusionRefusals
  { kyivText with underminesExternalPolicy := true, newExceptionalCircumstances := true }
  == [.externalPolicy]
#guard conclusionRefusals { kyivText with underminesCommunityLaw := true } == [.communityLaw]
-- Text notified on Friday 25 September 2026: 90 days end on 24 December; the end-of-year
-- break and the weekend push the limit to Monday 4 January 2027.
#guard firstResponseDeadline comHol ⟨2026, 9, 25⟩ == ⟨2027, 1, 4⟩
#guard decisionDeadlineNoDiscussions comHol ⟨2026, 9, 25⟩ == ⟨2027, 2, 2⟩
#guard opinionAddressees .conclusion == [.memberState, .parliament, .council]
#guard opinionAddressees .opening == [.memberState]
#guard decisionNotifiedToInstitutions .conclusion && !decisionNotifiedToInstitutions .opening
-- A refusal decided on Tuesday 2 February 2027 is notified by Thursday 4 March 2027.
#guard notifyInstitutionsDeadline comHol ⟨2027, 2, 2⟩ == ⟨2027, 3, 4⟩

/-! ## Information (Arts. 10 and 11) -/

#guard forwardedToMemberStates false false
#guard !forwardedToMemberStates true false
#guard forwardedToMemberStates true true

/-! ## Transitional provisions (Art. 12) -/

#guard provisionApplies .negotiating 4 2 && provisionApplies .negotiating 11 0
#guard !provisionApplies .negotiating 12 1
#guard provisionApplies .completedNotConcluded 3 1 && provisionApplies .completedNotConcluded 9 3
#guard provisionApplies .completedNotConcluded 8 3 && !provisionApplies .completedNotConcluded 8 1
#guard !provisionApplies .completedNotConcluded 5 1

end EuLaw.CivilJustice.ThirdCountryAgreementsCivil.Tests
