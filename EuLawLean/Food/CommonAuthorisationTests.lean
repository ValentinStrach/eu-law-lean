import EuLawLean.Food.CommonAuthorisation

/-!
# Tests for Regulation (EC) No 1331/2008 (common authorisation procedure)

Realistic cases for Arts. 1 to 12, 14 to 16: an application for a new food additive received in
January 2026, the Authority's request for additional information, the Commission's objection
in and out of time, the draft regulation, the committee procedures, confidentiality requests
and the dates of the sectoral food law on additives.
-/

namespace EuLaw.Food.CommonAuthorisationTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Food.CommonAuthorisation

-- Art. 1: a steviol glycoside sweetener and a food enzyme are in scope, a smoke flavouring not.
#guard inScope .additive && inScope .enzyme && inScope .sourceMaterial
#guard !inScope .smokeFlavouring && sectoralLaw .smokeFlavouring == none
#guard sectoralLaw .ingredientWithFlavouringProperties == some .flavourings1334

-- Art. 3(2): a new additive needs an opinion; lowering a maximum level with no health effect
-- does not, a removal for safety reasons does.
#guard opinionRequired .add false
#guard !opinionRequired .changeConditions false
#guard opinionRequired .remove true

-- Art. 3(4): discontinuing an application informs the applicant and the Member States.
#guard discontinuationAddressees (.application .interestedParty) == [.applicant, .memberStates]
#guard discontinuationAddressees .commissionInitiative == [.memberStates]

-- Art. 4: an application by a company for a new additive, and a Commission initiative to
-- change a specification with no health effect.
#guard initiationDuties (.application .interestedParty) (opinionRequired .add false) == ⟨true, true, true⟩
#guard initiationDuties .commissionInitiative (opinionRequired .changeConditions false) == ⟨false, false, true⟩

-- Art. 4(1)(a): received Thursday 15 January 2026, acknowledged by Wednesday 4 February 2026.
def receipt : Date := ⟨2026, 1, 15⟩
#guard Date.ofDays (acknowledgementDeadline [] receipt) == ⟨2026, 2, 4⟩

-- Art. 5(1): nine months, to Thursday 15 October 2026.
def plain : AssessmentFacts := { validReceipt := receipt }
#guard Date.ofDays (opinionDeadline [] plain) == ⟨2026, 10, 15⟩

-- Art. 5(1) with Reg 1182/71: a valid application on Saturday 17 January 2026 gives a period
-- ending on Saturday 17 October 2026, moved to Monday 19 October 2026.
#guard Date.ofDays (opinionDeadline [] { validReceipt := ⟨2026, 1, 17⟩ }) == ⟨2026, 10, 19⟩

-- Art. 5(2): the opinion goes to the Commission, the Member States and the applicant.
#guard opinionAddressees (.application .interestedParty) == [.commission, .memberStates, .applicant]

-- Art. 6(1): the Authority informs the Commission on Monday 2 March 2026 that it needs 90 more
-- days; the Commission may object until Thursday 12 March 2026.
def request : Art6Request :=
  { commissionInformed := ⟨2026, 3, 2⟩, additionalDays := 90, infoDeadline := ⟨2026, 5, 29⟩ }
#guard Date.ofDays (objectionDeadline [] request) == ⟨2026, 3, 12⟩

-- No objection: the period is extended to Wednesday 13 January 2027.
def extended : AssessmentFacts := { plain with requests := [request] }
#guard Date.ofDays (opinionDeadline [] extended) == ⟨2027, 1, 13⟩

-- Objection on 10 March 2026 (in time): no extension. On 16 March 2026 (late): extended.
def objected : AssessmentFacts := { plain with requests := [{ request with objection := some ⟨2026, 3, 10⟩ }] }
def lateObjection : AssessmentFacts := { plain with requests := [{ request with objection := some ⟨2026, 3, 16⟩ }] }
#guard Date.ofDays (opinionDeadline [] objected) == ⟨2026, 10, 15⟩
#guard Date.ofDays (opinionDeadline [] lateObjection) == ⟨2027, 1, 13⟩

-- Art. 10: a further 30 days in exceptional circumstances, to Friday 12 February 2027.
def exceptional : AssessmentFacts := { extended with art10Days := 30 }
#guard Date.ofDays (opinionDeadline [] exceptional) == ⟨2027, 2, 12⟩
#guard art10Available .authorityOpinion .authorityRequest true true
#guard !art10Available .commissionDraft .authorityRequest true true
#guard art10Available .commissionDraft .commissionOwnInitiative true true
#guard !art10Available .authorityOpinion .commissionOwnInitiative false true

-- Art. 6(2): information sent on 29 May 2026 counts, on 1 June 2026 not.
#guard additionalInfoCounts request.infoDeadline (some ⟨2026, 5, 29⟩)
#guard !additionalInfoCounts request.infoDeadline (some ⟨2026, 6, 1⟩)
#guard !additionalInfoCounts request.infoDeadline none

-- Art. 6(3): own-initiative information does not extend the period.
#guard mayExtendArt5 .authorityRequest && !mayExtendArt5 .ownInitiative

-- Art. 7(1): opinion adopted on 15 October 2026, draft due by Thursday 15 July 2027.
def afterOpinion : ManagementFacts := { validReceipt := receipt, opinion := some ⟨2026, 10, 15⟩ }
#guard Date.ofDays (draftDeadline [] afterOpinion) == ⟨2027, 7, 15⟩

-- Art. 7(1), second subparagraph: no opinion requested, nine months from the valid application.
def noOpinion : ManagementFacts := { validReceipt := receipt, opinion := none }
#guard Date.ofDays (draftDeadline [] noOpinion) == ⟨2026, 10, 15⟩

-- Art. 8(1): 60 days for risk-management information, to Monday 13 September 2027.
#guard Date.ofDays (draftDeadline [] { afterOpinion with art8Days := 60 }) == ⟨2027, 9, 13⟩

-- Art. 7(2), (3): a draft departing from the opinion must say why.
#guard reasonsSufficient true ⟨true, false⟩
#guard !reasonsSufficient false ⟨true, false⟩
#guard reasonsSufficient false ⟨true, true⟩

-- Art. 7(4) to (6): procedures by kind of update.
#guard updateProcedure .add false == .scrutinyShortened && updateProcedure .add true == .scrutinyShortened
#guard updateProcedure .remove false == .scrutiny && updateProcedure .remove true == .urgency
#guard updateProcedure .changeConditions true == .urgency

-- Art. 14(4): a draft transmitted on Tuesday 5 January 2027; two months to Friday 5 March 2027,
-- four months to Wednesday 5 May 2027.
#guard Date.ofDays (scrutinyLimitEnd [] ⟨2027, 1, 5⟩ .art5a3c) == ⟨2027, 3, 5⟩
#guard Date.ofDays (scrutinyLimitEnd [] ⟨2027, 1, 5⟩ .art5a4e) == ⟨2027, 5, 5⟩
#guard regulatoryCouncilMonths == 3

-- Art. 14(2): every Member State abstains on an Art. 9 measure; the Commission cannot adopt.
#guard EuLaw.Institutions.Comitology.examinationOutcome art9Context (EuLaw.Institutions.ballot2026 fun _ => .abstain) == .cannotAdopt

-- Art. 9 and Art. 15 for Regulation 1333/2008 (adopted 16 December 2008, in force
-- 20 January 2009).
#guard art9MeasuresDeadline ⟨2008, 12, 16⟩ == ⟨2010, 12, 16⟩
#guard art9ProposalDeadline ⟨2009, 1, 20⟩ == ⟨2009, 7, 20⟩
#guard art15Deadline ⟨2009, 1, 20⟩ == ⟨2009, 7, 20⟩

-- Art. 11: what the Authority publishes for a new additive.
#guard (mustPublish true).length == 6 && mustPublish false == []

-- Art. 12: confidentiality requests.
def batchReq : ConfRequest := ⟨.batchVariability, true, true, true, false, false⟩
#guard assessor true == .authority && assessor false == .commission
#guard confidential batchReq
#guard !confidential { batchReq with relevantToSafety := true }
#guard !confidential { batchReq with atSubmission := false }
#guard !confidential { batchReq with significantHarm := false }
#guard confidential { batchReq with item := .art39_2Item, art39Granted := true }
#guard !confidential { batchReq with item := .other }

-- Art. 16: in force 20 January 2009; Art. 9 from the same day; a sectoral law applies from the
-- date of application of its Art. 9(1) measures.
#guard inForce == ⟨2009, 1, 20⟩
#guard art9Application == inForce
#guard appliesFor ⟨2011, 4, 11⟩ ⟨2012, 1, 1⟩ && !appliesFor ⟨2011, 4, 11⟩ ⟨2010, 1, 1⟩

-- Counterexample: an Art. 6(1) request does not always extend the period (timely objection).
#guard opinionDeadline [] objected == opinionDeadline [] plain

end EuLaw.Food.CommonAuthorisationTests
