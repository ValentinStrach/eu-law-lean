import EuLawLean.Environment.PublicParticipation

/-! Tests for Directive 2003/35/EC (public participation), consolidated 02003L0035-20161231. -/

namespace EuLaw.Environment.PublicParticipation

open EuLaw.Time

-- Art. 1: objectives of the operative articles.
#guard Provision.art2.objective == .plansAndProgrammes
#guard Provision.art4.objective == .eiaAndIppc

-- Art. 2(1): the public.
#guard isThePublic [.naturalPerson]
#guard isThePublic [.legalPerson, .association true]
#guard !isThePublic [.association false]
#guard !isThePublic []

-- Annex I.
#guard annexI.length == 7
#guard AnnexI.nitrates.source == ("91/676/EEC", "Art. 5(1)")
#guard AnnexI.nationalEmissions.point == 'g'

-- Art. 2(2), (4), (5): scope.
private def wastePlan : Plan := { requiredUnder := some .waste }
private def defencePlan : Plan := { requiredUnder := some .hazardousWaste, defence := .sole }
private def emergencyPlan : Plan := { requiredUnder := some .ambientAir, civilEmergency := true }
private def mixedPlan : Plan := { requiredUnder := some .packaging, defence := .amongOthers }
private def seaPlan : Plan := { requiredUnder := some .waste, seaParticipation := true }
private def wfdPlan : Plan := { requiredUnder := some .nitrates, wfdParticipation := true }
private def otherPlan : Plan := { seaParticipation := false }
#guard wastePlan.applies
#guard !defencePlan.applies
#guard !emergencyPlan.applies
#guard mixedPlan.applies
#guard !seaPlan.applies
#guard !wfdPlan.applies
#guard !otherPlan.applies
#guard ({ requiredUnder := some .batteries, stage := .modification } : Plan).applies

-- Art. 2(2): a waste plan with a compliant procedure.
#guard exampleProcedure.informed
#guard exampleProcedure.allOptionsOpen
#guard exampleProcedure.decisionCommunicated
#guard compliant wastePlan exampleProcedure

-- Art. 2(2)(a): the notice omits the competent authority.
private def noAuthority : Procedure := { exampleProcedure with info := [.proposal, .relevantInformation, .rightToParticipate] }
#guard !noAuthority.informed
#guard !compliant wastePlan noAuthority
-- Art. 2(4): the same defect is irrelevant for a sole-purpose defence plan.
#guard compliant defencePlan noAuthority

-- Art. 2(2)(b): comments run until the day of the decision.
private def lateComments : Procedure := { exampleProcedure with commentsClose := ⟨2026, 6, 15⟩ }
#guard !lateComments.allOptionsOpen
-- Notice published after the comment period opened.
private def lateNotice : Procedure := { exampleProcedure with notice := ⟨2026, 3, 10⟩ }
#guard !lateNotice.allOptionsOpen
-- An option foreclosed on 5 May 2026, after the comments closed on 30 April: compliant.
private def foreclosedAfter : Procedure := { exampleProcedure with optionsForeclosed := some ⟨2026, 5, 5⟩ }
#guard foreclosedAfter.meetsArt2
-- An option foreclosed on 15 April 2026, during the comments: not compliant.
private def foreclosedDuring : Procedure := { exampleProcedure with optionsForeclosed := some ⟨2026, 4, 15⟩ }
#guard !foreclosedDuring.meetsArt2

-- Art. 2(2)(c): no due account.
private def noDueAccount : Procedure := { exampleProcedure with dueAccountTaken := false }
#guard !noDueAccount.meetsArt2

-- Art. 2(2)(d): reasons missing, unless reasonable efforts are shown.
private def noReasons : Procedure := { exampleProcedure with decisionInfo := [.decisions, .participationProcess] }
#guard !noReasons.decisionCommunicated
private def efforts : Procedure := { noReasons with reasonableEffortsShown := true }
#guard efforts.decisionCommunicated
-- Information published before the decision does not count.
private def earlyInfo : Procedure := { exampleProcedure with decisionInfoPublished := some ⟨2026, 6, 1⟩ }
#guard !earlyInfo.decisionCommunicated

-- Art. 2(3): unreasonable time-frames.
private def shortFrames : Procedure := { exampleProcedure with reasonableTimeFrames := false }
#guard !shortFrames.meetsArt2

-- Arts. 5 to 8.
#guard entryIntoForce == ⟨2003, 6, 25⟩
#guard transpositionDeadline == ⟨2005, 6, 25⟩
#guard reportDeadline == ⟨2009, 6, 25⟩
#guard addressees == [.memberStates]

end EuLaw.Environment.PublicParticipation
