import EuLawLean.Migration.ReturnBorderProcedure

/-!
# Regulation (EU) 2024/1349 (return border procedure): tests

Invented but realistic cases after the date of application (12 June 2026), checked with
`#guard`: scope, the 12-week period computed under Art. 11, the crisis prolongation, the phase
under Arts. 4(2) and 4(4), the provisions of Directive 2008/115/EC that apply, voluntary
departure, detention and the dates. Crises, Council decisions and holidays are hypothetical
inputs, not facts.
-/

namespace EuLaw.Migration.ReturnBorderProcedure.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Migration.ReturnBorderProcedure

/-! ## Dates (Arts. 12 to 14) -/

#guard entryIntoForce == ⟨2024, 6, 11⟩
#guard !appliesOn ⟨2026, 6, 11⟩ && appliesOn ⟨2026, 6, 12⟩
#guard reportDue 0 == ⟨2028, 6, 13⟩ && reportDue 1 == ⟨2033, 6, 13⟩
#guard decide (applicationDate < implementationDeadline)

/-! ## States and scope (Arts. 1 to 4(1)) -/

#guard State.memberState.applies && State.schengenAssociate.applies
#guard !State.denmark.applies && !State.ireland.applies
#guard reference1348 true == .regulation && reference1348 false == .nationalEquivalent

-- A national of a third country whose application was rejected at the border, no appeal stay.
def rejected : Person := ⟨true, true, false⟩
-- The same person while allowed to remain pending an appeal.
def pendingAppeal : Person := ⟨true, true, true⟩
-- An applicant rejected in the regular procedure, inside the territory.
def regular : Person := ⟨true, false, false⟩

#guard rejected.subject && !rejected.entryMayBeAuthorised
#guard pendingAppeal.inScope && !pendingAppeal.subject
#guard !regular.inScope && regular.entryMayBeAuthorised

/-! ## Art. 4(2): place of residence -/

#guard locationLawful false .transitZone && locationLawful false .nearBorder
#guard !locationLawful false .elsewhere && locationLawful true .elsewhere
#guard Conditions.adequate ⟨true, true⟩ && !Conditions.adequate ⟨true, false⟩

/-! ## Art. 11: the 12 weeks -/

-- Right to remain ends on Friday 3 July 2026: the procedure ends on Friday 25 September 2026.
#guard Date.ofDays (procedureEnd [] ⟨2026, 7, 3⟩ noCrisis 0) == ⟨2026, 9, 25⟩
-- Ends on Saturday 4 July 2026: the raw last day is Saturday 26 September, moved to Monday 28.
#guard Date.ofDays (rawLastDay ⟨2026, 7, 4⟩ 12) == ⟨2026, 9, 26⟩
#guard Date.ofDays (procedureEnd [] ⟨2026, 7, 4⟩ noCrisis 0) == ⟨2026, 9, 28⟩
-- Regulation 1182/71 gives the same end in this case.
#guard periodEndDate [] ⟨2026, 7, 4⟩ (.weeks 12) == ⟨2026, 9, 28⟩
-- From Thursday 1 October 2026 the raw end is Thursday 24 December; with holidays on 24 and
-- 25 December the procedure ends on Monday 28 December 2026.
def xmas : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩]
#guard Date.ofDays (procedureEnd [] ⟨2026, 10, 1⟩ noCrisis 0) == ⟨2026, 12, 24⟩
#guard Date.ofDays (procedureEnd xmas ⟨2026, 10, 1⟩ noCrisis 0) == ⟨2026, 12, 28⟩

/-! ## Arts. 6 and 7: crisis prolongation -/

-- A hypothetical crisis: request made, Council decision allowing six weeks, rejection under
-- the crisis rules of Regulation 2024/1359.
def crisis : Crisis := ⟨true, true, 6, .underCrisisRules, false⟩
-- The Council decision allows only four weeks.
def crisis4 : Crisis := ⟨true, true, 4, .underCrisisRules, false⟩
-- A request but no Council decision yet.
def pending : Crisis := ⟨true, false, 6, .underCrisisRules, false⟩

#guard maxWeeks crisis 6 == 18 && maxWeeks crisis 10 == 18 && maxWeeks crisis 3 == 15
#guard maxWeeks crisis4 6 == 16
#guard maxWeeks pending 6 == 12 && maxWeeks noCrisis 6 == 12
#guard maxWeeks ⟨true, true, 6, .other, false⟩ 6 == 12
#guard maxWeeks ⟨true, true, 6, .beforeDecision, true⟩ 6 == 18
-- 18 weeks from Friday 3 July 2026: Friday 6 November 2026.
#guard Date.ofDays (procedureEnd [] ⟨2026, 7, 3⟩ crisis 6) == ⟨2026, 11, 6⟩
#guard AccessLimits.lawful ⟨true, true, false⟩ && !AccessLimits.lawful ⟨true, false, false⟩
#guard !AccessLimits.lawful ⟨true, true, true⟩ && AccessLimits.lawful ⟨false, false, false⟩
#guard CrisisInformation.compliant ⟨true, true, true⟩ && !CrisisInformation.compliant ⟨true, false, true⟩

/-! ## Arts. 4(2) and 4(4): phases -/

def start : Date := ⟨2026, 7, 3⟩
#guard phase [] start noCrisis 0 (Date.toDays ⟨2026, 7, 2⟩) == .asylum
#guard phase [] start noCrisis 0 start.toDays == .returnBorder
#guard phase [] start noCrisis 0 (Date.toDays ⟨2026, 9, 25⟩) == .returnBorder
#guard phase [] start noCrisis 0 (Date.toDays ⟨2026, 9, 26⟩) == .returnDirective
#guard phase [] start crisis 6 (Date.toDays ⟨2026, 9, 26⟩) == .returnBorder
#guard phase [] start crisis 6 (Date.toDays ⟨2026, 11, 7⟩) == .returnDirective
#guard directiveGoverns true ⟨2026, 12, 11⟩ && !directiveGoverns true ⟨2027, 10, 17⟩
#guard directiveGoverns false ⟨2027, 10, 17⟩

/-! ## Art. 4(3): provisions of Directive 2008/115/EC -/

#guard appliedProvisions.length == 22
#guard directiveApplies 3 1 && directiveApplies 5 1 && directiveApplies 9 2 && directiveApplies 18 1
#guard directiveApplies 4 1 && !directiveApplies 4 4 && !directiveApplies 6 6
#guard directiveApplies 14 1 && !directiveApplies 14 2 && !directiveApplies 19 1

/-! ## Art. 4(5): voluntary departure -/

def asks : DepartureFacts := ⟨false, false, false, true⟩
def absconder : DepartureFacts := ⟨true, false, false, true⟩
def silent : DepartureFacts := ⟨false, false, false, false⟩
def manifest : DepartureFacts := ⟨false, true, false, true⟩

#guard departureLawful asks (some 15) && !departureLawful asks (some 16) && !departureLawful asks none
#guard departureLawful asks (some 1) && !departureLawful asks (some 0)
#guard departureLawful absconder none && departureLawful manifest none
#guard departureLawful silent none && !departureLawful silent (some 10)
-- Granted on Thursday 1 October 2026 for 15 days: last day Friday 16 October 2026.
#guard Date.ofDays (departureLastDay [] ⟨2026, 10, 1⟩ 15) == ⟨2026, 10, 16⟩
-- Granted on Saturday 3 October 2026 for 15 days: Sunday 18 October, so Monday 19 October.
#guard Date.ofDays (departureLastDay [] ⟨2026, 10, 3⟩ 15) == ⟨2026, 10, 19⟩

/-! ## Art. 4(6): refusal of entry -/

#guard refusalProtections true true == [.directiveArt4_4, .residenceStandards, .detentionCap]
#guard refusalProtections true false == [] && refusalProtections false true == []

/-! ## Art. 5: detention -/

-- Detained during the asylum border procedure, kept to prepare removal.
def keptDetained : DetentionFacts := ⟨true, true, true, false, false, false, true, false, true, true⟩
-- At liberty during the procedure, then disappears from the assigned location.
def absconds : DetentionFacts := ⟨true, false, false, true, false, false, true, false, true, true⟩
-- At liberty, cooperating, no risk.
def cooperative : DetentionFacts := ⟨true, false, false, false, false, false, true, false, true, true⟩
-- No reasonable prospect of removal.
def noProspect : DetentionFacts := ⟨true, true, true, false, false, false, true, false, false, true⟩

#guard mayDetain [] start noCrisis 0 keptDetained (Date.toDays ⟨2026, 8, 1⟩)
#guard mayDetain [] start noCrisis 0 absconds (Date.toDays ⟨2026, 9, 25⟩)
#guard !mayDetain [] start noCrisis 0 absconds (Date.toDays ⟨2026, 9, 26⟩)
#guard mayDetain [] start crisis 6 absconds (Date.toDays ⟨2026, 10, 30⟩)
#guard !mayDetain [] start noCrisis 0 cooperative (Date.toDays ⟨2026, 8, 1⟩)
#guard !mayDetain [] start noCrisis 0 noProspect (Date.toDays ⟨2026, 8, 1⟩)
-- 84 days in border detention, then 100 days under the Directive: 184 days counted.
#guard EuLaw.Migration.Return.countedDays [borderSpell 84, ⟨.removal, 100⟩] == 184
-- Asylum detention before the right to remain ended does not count.
#guard EuLaw.Migration.Return.countedDays [⟨.asylum, 60⟩, borderSpell 84, ⟨.removal, 100⟩] == 184

/-! ## Art. 9: Regulation 2021/1148 -/

#guard solidarityShareLawful 10000 && !solidarityShareLawful 10001
#guard table3Codes.length == 5 && table1SolidarityCode == 30

end EuLaw.Migration.ReturnBorderProcedure.Tests
