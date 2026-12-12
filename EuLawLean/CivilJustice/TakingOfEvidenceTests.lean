import EuLawLean.CivilJustice.TakingOfEvidence

/-!
# Taking of evidence, Regulation 2020/1783: tests

Requests between German and French courts, modelled on typical situations; persons are
fictitious. Periods use French public holidays of 2026 (Easter Monday, 1 May, 8 May, Ascension,
Whit Monday). The transmission tests use the published Art. 25 implementing act, 2022/422.
-/

namespace EuLaw.CivilJustice.TakingOfEvidence.Tests

open EuLaw.CivilJustice.TakingOfEvidence
open EuLaw.Time

-- French public holidays used for the periods
def frHol : List Date := [⟨2026, 4, 6⟩, ⟨2026, 5, 1⟩, ⟨2026, 5, 8⟩, ⟨2026, 5, 14⟩, ⟨2026, 5, 25⟩]

-- Entry into force of Regulation 2022/422 (Art. 2), used by recast Art. 35(3).
def impl : Date := implementingActInForce
#guard impl == ⟨2022, 4, 4⟩

-- Application in time (Arts. 34 and 35)
#guard entryIntoForce == ⟨2020, 12, 22⟩
#guard art7Date impl == ⟨2025, 5, 1⟩
#guard provisionApplies impl .art7 ⟨2025, 5, 1⟩
#guard !provisionApplies impl .art7 ⟨2025, 4, 30⟩
#guard provisionApplies impl .other ⟨2022, 7, 1⟩
#guard !provisionApplies impl .other ⟨2022, 6, 30⟩
#guard provisionApplies impl .art31_3 ⟨2022, 3, 23⟩
#guard reg1206Applies impl .art6 ⟨2025, 4, 30⟩
#guard !reg1206Applies impl .art6 ⟨2025, 5, 1⟩
#guard reg1206Applies impl .other ⟨2022, 6, 30⟩
#guard !reg1206Applies impl .other ⟨2022, 7, 1⟩

-- Transmission (Arts. 7 and 34(1))
#guard channel impl ⟨2026, 3, 2⟩ .none == .decentralisedIT
#guard channel impl ⟨2026, 3, 2⟩ .disruption == .alternativeMeans
#guard channel impl ⟨2026, 3, 2⟩ .natureOfEvidence == .alternativeMeans
#guard channel impl ⟨2024, 3, 4⟩ .none == .reg1206Art6

-- Scope (Art. 1): a Munich court asks a Lyon court to hear a witness in a sale dispute
def saleWitness : Request :=
  { civilOrCommercial := true, requestingIsCourt := true, requestingState := .DE,
    requestedState := .FR, use := .commenced, mode := .viaRequestedCourt }
#guard saleWitness.inScope
#guard ({ saleWitness with use := .contemplated } : Request).inScope
#guard !({ saleWitness with use := .notForJudicialProceedings } : Request).inScope
#guard !({ saleWitness with requestedState := .DK } : Request).inScope
#guard !({ saleWitness with requestedState := .DE } : Request).inScope
#guard !({ saleWitness with requestedState := .CH } : Request).inScope
#guard !({ saleWitness with civilOrCommercial := false } : Request).inScope
#guard !({ saleWitness with requestingIsCourt := false } : Request).inScope
-- Succession is outside Brussels Ia but civil here; customs is not
#guard civilOrCommercialOf .succession && !BrusselsIa.Matter.succession.inScope
#guard !civilOrCommercialOf .revenueCustomsAdministrative

-- Addressee and forms (Arts. 3, 5, 19, 20)
#guard addressee .viaRequestedCourt == .requestedCourt
#guard addressee .direct == .centralBodyOrAuthority
#guard requestForms .viaRequestedCourt false == [.A]
#guard requestForms .direct true == [.L, .N]

-- Content and language (Arts. 5 and 6)
def noQuestions : Contents := { examination := true, questions := false }
#guard !noQuestions.complete
#guard ({ examination := true, objects := false } : Contents).complete
#guard !({ objects := false } : Contents).complete
#guard languageAccepted "fr" ["fr"] ["en"]
#guard languageAccepted "en" ["fr"] ["en"]
#guard !languageAccepted "de" ["fr"] ["en"]

-- Receipt (Art. 9)
#guard ({ art6Compliant := false } : Receipt).noteRequired
#guard !({} : Receipt).noteRequired
#guard ({ competent := false } : Receipt).forward
#guard !({ competent := false, art6Compliant := false } : Receipt).forward
#guard ({ competent := false, art7Compliant := false } : Receipt).forward
-- Received on 1 May 2026: day 7 is 8 May (holiday), so the acknowledgement is due Monday 11 May
#guard ackDeadline frHol ⟨2026, 5, 1⟩ == Date.toDays ⟨2026, 5, 11⟩
#guard ackDeadline frHol ⟨2026, 4, 1⟩ == Date.toDays ⟨2026, 4, 8⟩

-- Incomplete request and deposit (Arts. 10 and 11)
#guard formDDeadline frHol ⟨2026, 3, 2⟩ == Date.toDays ⟨2026, 4, 1⟩
-- Deposit received Wednesday 1 April: day 10 is Saturday 11 April, so Monday 13 April
#guard depositAckDeadline frHol ⟨2026, 4, 1⟩ == Date.toDays ⟨2026, 4, 13⟩
#guard refusalNoticeDeadline frHol ⟨2026, 3, 2⟩ == Date.toDays ⟨2026, 5, 4⟩

-- Execution within 90 days (Art. 12(1)) and its start (Art. 11)
def clean : Case := { receipt := ⟨2026, 3, 2⟩ }
#guard clean.executionDeadline frHol == some (Date.toDays ⟨2026, 5, 31⟩ + 1)
#guard clean.executionDeadline frHol == some (Date.toDays ⟨2026, 6, 1⟩)

def missingQuestions : Case :=
  { receipt := ⟨2026, 3, 2⟩, contents := noQuestions, completionAskedOn := some ⟨2026, 3, 20⟩,
    completedOn := some ⟨2026, 4, 10⟩ }
#guard missingQuestions.incomplete
#guard missingQuestions.clockStart == some ⟨2026, 4, 10⟩
#guard missingQuestions.executionDeadline frHol == some (Date.toDays ⟨2026, 7, 9⟩)
-- Incomplete but never asked about (Art. 11(1)): the time limit runs from receipt
#guard ({ missingQuestions with completionAskedOn := none, completedOn := none } : Case).executionDeadline frHol == some (Date.toDays ⟨2026, 6, 1⟩)
-- Still awaited: no time limit runs
#guard ({ missingQuestions with completedOn := none } : Case).executionDeadline frHol == none

def expertDeposit : Case :=
  { receipt := ⟨2026, 3, 2⟩, expertOpinion := true, depositAskedOn := some ⟨2026, 3, 16⟩,
    depositMadeOn := some ⟨2026, 4, 1⟩ }
#guard expertDeposit.clockStart == some ⟨2026, 4, 1⟩
#guard expertDeposit.executionDeadline frHol == some (Date.toDays ⟨2026, 6, 30⟩)
-- Without an expert opinion a deposit cannot be asked (Art. 22(3)) and does not move the start
#guard ({ expertDeposit with expertOpinion := false } : Case).clockStart == some ⟨2026, 3, 2⟩

-- Delay (Art. 17)
#guard clean.delayNoticeRequired frHol ⟨2026, 6, 15⟩
#guard !clean.delayNoticeRequired frHol ⟨2026, 5, 20⟩

-- Refusal (Art. 16)
def witnessPrivilege : Case :=
  { receipt := ⟨2026, 3, 2⟩, examinationOfPerson := true, privilegeRequestingLaw := true }
#guard !witnessPrivilege.mustNotExecute
#guard ({ witnessPrivilege with privilegeSpecifiedOrConfirmed := true } : Case).mustNotExecute
#guard ({ witnessPrivilege with privilegeRequestedLaw := true } : Case).mustNotExecute
#guard !({ clean with otherCourtExclusive := true, noRightOfAction := true } : Case).mayRefuse frHol ⟨2026, 3, 10⟩
#guard ({ clean with notJudicialFunction := true } : Case).mayRefuse frHol ⟨2026, 3, 10⟩
-- Completion asked on 20 March: day 30 is Sunday 19 April, so the ground arises after 20 April
def neverCompleted : Case := { missingQuestions with completedOn := none }
#guard neverCompleted.optionalGrounds frHol ⟨2026, 4, 20⟩ == []
#guard neverCompleted.optionalGrounds frHol ⟨2026, 4, 21⟩ == [.notCompleted]
-- Completed late (on 22 April): the ground remains
#guard ({ neverCompleted with completedOn := some ⟨2026, 4, 22⟩ } : Case).optionalGrounds frHol ⟨2026, 4, 23⟩ == [.notCompleted]
-- Deposit never made
def depositUnpaid : Case := { expertDeposit with depositMadeOn := none }
#guard depositUnpaid.optionalGrounds frHol ⟨2026, 5, 15⟩ == []
#guard depositUnpaid.optionalGrounds frHol ⟨2026, 5, 18⟩ == [.depositNotMade]
#guard Outcome.refused.form == .K
#guard Outcome.delayed.form == .J

-- Special procedure and technology (Art. 12(3) and (4))
#guard requestedMeansUsed true false false
#guard formHRequired true false true
#guard !formHRequired false true true

-- Presence and coercion (Arts. 13 to 15)
#guard ({ requestingLawProvidesParties := true, requestingLawAllowsRepresentatives := false } : Presence).parties
#guard !({ requestingLawProvidesParties := true, requestingLawAllowsRepresentatives := false } : Presence).representatives
#guard coerciveMeasures true true
#guard !coerciveMeasures true false

-- Direct taking (Art. 19): a Munich court wants to hear a witness in Lyon by videoconference
def direct : DirectCase := { receivedOn := ⟨2026, 3, 2⟩, ackOn := ⟨2026, 3, 3⟩ }
#guard direct.answerDeadline frHol == Date.toDays ⟨2026, 4, 1⟩
#guard direct.status frHol ⟨2026, 4, 30⟩ == .pending
-- Reminder too early (day 30 after the acknowledgement is 2 April)
#guard !direct.reminderAllowed frHol ⟨2026, 4, 2⟩
#guard direct.reminderAllowed frHol ⟨2026, 4, 7⟩
def reminded : DirectCase := { direct with reminderOn := some ⟨2026, 4, 7⟩, reminderAckOn := some ⟨2026, 4, 8⟩ }
#guard reminded.deemedDay frHol == some (Date.toDays ⟨2026, 4, 23⟩)
#guard reminded.status frHol ⟨2026, 4, 23⟩ == .pending
#guard reminded.status frHol ⟨2026, 4, 24⟩ == .deemedAccepted
#guard reminded.mayProceed frHol ⟨2026, 4, 24⟩
#guard !({ reminded with voluntary := false } : DirectCase).mayProceed frHol ⟨2026, 4, 24⟩
-- An early reminder does not lead to deemed acceptance
#guard ({ direct with reminderOn := some ⟨2026, 4, 1⟩, reminderAckOn := some ⟨2026, 4, 2⟩ } : DirectCase).status frHol ⟨2026, 5, 29⟩ == .pending
-- Refusal received after deemed acceptance
def lateRefusal : DirectCase := { reminded with answer := some (⟨2026, 4, 28⟩, .refuse), contraryToFundamentalPrinciples := true }
#guard lateRefusal.status frHol ⟨2026, 4, 30⟩ == .deemedAccepted
#guard ({ lateRefusal with extraordinary := true } : DirectCase).status frHol ⟨2026, 4, 30⟩ == .refused
#guard ({ lateRefusal with extraordinary := true, takenOn := some ⟨2026, 4, 27⟩ } : DirectCase).status frHol ⟨2026, 4, 30⟩ == .deemedAccepted
#guard lateRefusal.refusalLawful
#guard !direct.refusalLawful
#guard ({ direct with answer := some (⟨2026, 3, 25⟩, .accept) } : DirectCase).status frHol ⟨2026, 3, 25⟩ == .accepted
#guard ({ direct with answer := some (⟨2026, 3, 25⟩, .refuse) } : DirectCase).status frHol ⟨2026, 3, 26⟩ == .refused

-- Videoconference (Art. 20(1))
#guard videoRequired true true true true
#guard !videoRequired true true true false

-- Consular officer (Art. 21): the French consulate in Munich hears a French national
def consul : ConsularHearing :=
  { nationalLawProvides := true, representedState := .FR, hostState := .DE,
    withinAccreditationArea := true, atPremises := true, exceptionalCircumstances := false,
    voluntary := true, coercion := false, nationalities := [.FR, .IT], pendingIn := some .FR }
#guard consul.permitted
#guard !({ consul with nationalities := [.IT] } : ConsularHearing).permitted
#guard !({ consul with pendingIn := none } : ConsularHearing).permitted
#guard !({ consul with atPremises := false } : ConsularHearing).permitted
#guard ({ consul with atPremises := false, exceptionalCircumstances := true } : ConsularHearing).permitted
#guard !({ consul with hostState := .DK } : ConsularHearing).permitted

-- Costs (Art. 22), in cents
def expertCosts : Costs := { expertFees := 150000, interpreterFees := 30000, taxes := 5000, other := 2000 }
#guard expertCosts.reimbursable true == 180000
#guard expertCosts.reimbursable false == 0
#guard expertCosts.total == 187000
#guard depositMayBeAsked true && !depositMayBeAsked false

-- Relationship with the Hague Conventions (Art. 29(1))
#guard prevailsOverConventions .DE .FR true
#guard !prevailsOverConventions .DE .DK true

end EuLaw.CivilJustice.TakingOfEvidence.Tests
