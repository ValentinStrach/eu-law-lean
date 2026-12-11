import EuLawLean.CriminalProcedure.InvestigationOrder

/-!
# Directive 2014/41/EU: tests

Worked cases for `InvestigationOrder.lean`. The cases are invented and typical of the practice of
the European Investigation Order (searches, bank information, hearings, interceptions). Dates are
in 2026; time points for Art. 31 are minutes.
-/

namespace EuLaw.CriminalProcedure.InvestigationOrderTests

open EuLaw.Time EuLaw.CriminalProcedure.InvestigationOrder

/-! ## Key dates (Arts. 36 and 38) -/

#guard entryIntoForce == ⟨2014, 5, 21⟩
#guard transpositionDeadline == ⟨2017, 5, 22⟩

/-! ## Arts. 2, 3, 4 and 6 -/

-- Art. 2(c): a police authority must have its EIO validated by a prosecutor or judge.
#guard IssuingAuthority.prosecutor.qualifies
#guard !(IssuingAuthority.other false).qualifies
#guard (IssuingAuthority.other true).qualifies
-- Art. 3: joint investigation teams are outside, save Art. 13(8) of the 2000 Convention.
#guard !inScope .jointInvestigationTeam false
#guard inScope .jointInvestigationTeam true
#guard inScope .coercive false
-- Art. 6(1): necessary, proportionate and available domestically.
#guard mayIssue .criminal true true
#guard !mayIssue .criminal false true
#guard !mayIssue .criminal true false
#guard mayIssue .administrative true true
#guard !mayIssue .otherProceedings true true

/-! ## Annex D -/

#guard annexD.length == 32
#guard annexD.contains .fraud
#guard annexD.contains .sabotage

/-! ## Art. 11: grounds for non-recognition -/

-- A house search for a swindle punishable by 5 years, a listed category: no ground.
def search : EIO :=
  { measure := .coercive, annexDCategory := some .swindling, maxSentenceMonths := 60,
    offenceInExecutingState := false }
#guard grounds search == []

-- The same search for an unlisted offence (insulting a head of State, 3 years): ground (g).
def unlisted : EIO := { search with annexDCategory := none, maxSentenceMonths := 36 }
#guard grounds unlisted == [.doubleCriminality]

-- Art. 11(2): the hearing of a witness is always available, so (g) and (h) are closed.
def hearingUnlisted : EIO := { unlisted with measure := .hearing, measureRestricted := true }
#guard grounds hearingUnlisted == []

-- Art. 11(1)(h): an interception restricted to offences punishable by 5 years or more.
def restrictedInterception : EIO :=
  { measure := .interception, measureRestricted := true }
#guard grounds restrictedInterception == [.offenceThreshold]

-- Art. 11(3): VAT fraud where the executing State has no tax of the same kind.
def vatFraud : EIO := { unlisted with taxKindOnly := true }
#guard grounds vatFraud == []

-- Art. 11(1)(c): administrative proceedings (Art. 4(b)), measure not authorised domestically.
def administrativeCase : EIO :=
  { measure := .coercive, proceedings := .administrative, authorisedDomestic := false }
#guard grounds administrativeCase == [.notAuthorisedNonCriminal]
#guard grounds { administrativeCase with proceedings := .criminal } == []

-- Art. 11(1)(e): conduct partly on the executing State's territory, not an offence there.
#guard grounds territorialCase == [.territoriality]

-- Several grounds at once; Art. 11(4) consultation for (a), (b), (d), (e), (f) only.
def multiple : EIO := { measure := .coercive, immunity := true, neBisInIdem := true }
#guard grounds multiple == [.immunity, .neBisInIdem]
#guard consultationRequired .immunity
#guard consultationRequired .fundamentalRights
#guard !consultationRequired .doubleCriminality
#guard !consultationRequired .notAuthorisedNonCriminal

/-! ## Art. 9: recognition -/

#guard decide9 (.other false) search none false == .returnToIssuingState
#guard decide9 .judge search none false == .recognise
#guard decide9 .judge search (some .doubleCriminality) false == .recognise
#guard decide9 .judge unlisted (some .doubleCriminality) false == .refuse
#guard decide9 .judge search none true == .postpone

/-! ## Art. 10: recourse to another measure -/

-- A search not available domestically, with an alternative: other measure.
#guard art10 .coercive true false true false == .otherMeasure
-- No alternative: the issuing authority is told it is impossible (Art. 10(5)).
#guard art10 .coercive false true false false == .notifyImpossible
-- Art. 10(2)(e): subscriber identification is always available.
#guard art10 .subscriberIdentification false false false false == .asIndicated
-- Art. 10(3): a less intrusive measure.
#guard art10 .coercive true true false true == .otherMeasure
#guard informBeforeOtherMeasure .otherMeasure

/-! ## Arts. 12 and 15: time limits -/

-- Received Monday 2 March 2026: decision by Wednesday 1 April 2026.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 3, 2⟩ false 0) == ⟨2026, 4, 1⟩
-- Received Thursday 5 March: the 30th day is Saturday 4 April, Easter Monday 6 April is a
-- holiday, so Tuesday 7 April.
#guard Date.ofDays (decisionDeadline [⟨2026, 4, 6⟩] ⟨2026, 3, 5⟩ false 0) == ⟨2026, 4, 7⟩
-- Art. 12(5): extension of 45 days requested is capped at 30: 60 days, Friday 1 May (a holiday),
-- so Monday 4 May.
#guard Date.ofDays (decisionDeadline [⟨2026, 5, 1⟩] ⟨2026, 3, 2⟩ true 45) == ⟨2026, 5, 4⟩
-- Without informing the issuing State, no extension.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 3, 2⟩ false 45) == ⟨2026, 4, 1⟩
-- Art. 12(4): decision on 1 April, execution by Tuesday 30 June 2026.
#guard (executionDeadline [] ⟨2026, 4, 1⟩ false false).map Date.ofDays == some ⟨2026, 6, 30⟩
#guard executionDeadline [] ⟨2026, 4, 1⟩ true false == none
#guard executionDeadline [] ⟨2026, 4, 1⟩ false true == none

def onTime : Timeline := { received := ⟨2026, 3, 2⟩, decided := ⟨2026, 3, 20⟩, executed := ⟨2026, 5, 15⟩ }
def lateDecision : Timeline := { onTime with decided := ⟨2026, 4, 10⟩ }
def extendedDecision : Timeline := { lateDecision with decisionDelayInformed := true, extension := 20 }
def lateExecution : Timeline := { onTime with executed := ⟨2026, 9, 1⟩ }
def lateExecutionInformed : Timeline := { lateExecution with executionDelayInformed := true }
#guard onTime.compliant []
-- Decided on 10 April without informing: late.
#guard !lateDecision.compliant []
-- Informed and extended by 20 days: in time.
#guard extendedDecision.compliant []
-- Executed in September: late unless the issuing State was informed (Art. 12(6)).
#guard !lateExecution.compliant []
#guard lateExecutionInformed.compliant []
-- Art. 12(2): the issuing authority asked for a search on 10 May; executed on 15 May.
def missedDate : Timeline := { onTime with specificDate := some ⟨2026, 5, 10⟩ }
def missedDateInformed : Timeline := { missedDate with specificDateDelayInformed := true }
def metDate : Timeline := { onTime with specificDate := some ⟨2026, 5, 15⟩ }
#guard !missedDate.compliant []
#guard missedDateInformed.compliant []
#guard metDate.compliant []

-- Art. 15.
#guard mayPostpone true false
#guard !mayPostpone false false
#guard mustResume true true

/-! ## Arts. 22 to 24: transfers and videoconference -/

def transfer : EIO := { measure := .transferToIssuing, consent := false, prolongsDetention := true }
#guard grounds transfer == [.noConsent, .prolongsDetention]
#guard grounds { transfer with measure := .transferToExecuting } == [.noConsent]
#guard remainingDetention 200 30 == 170
#guard !immunityCeased 10 true false
#guard immunityCeased 15 true false
#guard immunityCeased 20 false true
#guard !immunityCeased 20 false false
#guard costPayer .personTransfer == .issuingState
#guard costPayer .executionOnTerritory == .executingState
#guard costPayer .transcription == .issuingState

-- Art. 24(2): an accused person refusing; a witness refusing does not count.
#guard grounds { measure := .videoconference true, consent := false } == [.noConsent]
#guard grounds { measure := .videoconference false, consent := false } == []
def videoPrinciples : EIO := { measure := .videoconference false, contraryFundamentalPrinciples := true }
#guard grounds videoPrinciples == [.fundamentalPrinciples]

/-! ## Arts. 26 and 27: banking information -/

def owned : Account := { heldOrControlled := true, powerOfAttorney := false }
def attorney : Account := { heldOrControlled := false, powerOfAttorney := true }
#guard reportAccount false owned
#guard !reportAccount false attorney
#guard reportAccount true attorney
#guard !reportAccount true { attorney with inBankPossession := false }
#guard bankEIOComplete true true true
#guard !bankEIOComplete true true false
#guard bankEIOComplete false true false
-- Arts. 26(6) and 27(5): the extra ground only for non-bank institutions.
def nonBankAccounts : EIO := { measure := .accountInformation true, authorisedDomestic := false }
def bankAccounts : EIO := { measure := .accountInformation false, authorisedDomestic := false }
def nonBankOperations : EIO := { measure := .operationsInformation true, authorisedDomestic := false }
#guard grounds nonBankAccounts == [.notAuthorisedDomestic]
#guard grounds bankAccounts == []
#guard grounds nonBankOperations == [.notAuthorisedDomestic]

/-! ## Arts. 30 and 31: interception -/

#guard chooseInterceptionState [3, 7, 9] 7 == some 7
#guard chooseInterceptionState [3, 9] 7 == some 3
#guard interceptionEIOComplete true true true true
#guard !interceptionEIOComplete true false true true
#guard grounds { measure := .interception, authorisedDomestic := false } == [.notAuthorisedDomestic]
#guard notification false true == some .prior
#guard notification false false == some .onAwareness
#guard notification true true == none
-- Notification received at 10:00 (minute 600): objection possible until 10:59 four days later.
#guard objectionDeadline 600 == 6420
#guard objectionEffective false 600 6360
#guard objectionEffective false 600 6419
#guard !objectionEffective false 600 6420
#guard !objectionEffective true 600 700

end EuLaw.CriminalProcedure.InvestigationOrderTests
