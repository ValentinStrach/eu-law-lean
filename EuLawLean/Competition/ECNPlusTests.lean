import EuLawLean.Competition.ECNPlus

/-!
# Directive (EU) 2019/1 (ECN+): tests

Stylised cases. National regimes are hypothetical unless stated; turnovers, dates and amounts
are invented. Amounts in euros, limitation periods in days.
-/

namespace EuLaw.Competition.ECNPlusTests

open EuLaw.Time EuLaw.Competition.ECNPlus
open EuLaw.Competition.Antitrust.Fines (Member Stage)

def million : Nat := 1000000

/-! ## Dates -/

#guard entryIntoForce == ⟨2019, 2, 3⟩
#guard transposedInTime ⟨2021, 2, 4⟩
#guard !transposedInTime ⟨2021, 2, 5⟩
-- Estonia: amendments in force on 6 July 2025 (reported), four years late.
#guard !transposedInTime ⟨2025, 7, 6⟩

/-! ## Scope and independence -/

#guard covered .parallelNational false
#guard !covered .standAloneNational false
#guard covered .standAloneNational true
-- National criminal cartel offences for individuals are not "national competition law".
#guard !isNationalCompetitionLaw true true
#guard (Instruction.permitted ⟨true, false⟩)
#guard !(Instruction.permitted ⟨true, true⟩)
#guard !(Instruction.permitted ⟨false, false⟩)
#guard dismissalLawful .seriousMisconduct true
#guard !dismissalLawful .other true
#guard rejectionLawful .notAPriority

def report2026 : Report :=
  { appointmentsAndDismissals := true, resources := 41 * million, previousResources := 43 * million,
    statesChange := true, publiclyAvailable := true }
#guard report2026.compliant
#guard report2026.change == -2000000

/-! ## Inspections -/

def dawnRaid : Inspection := { premises := .business, judicialAuthorisation := false }
def homeSearch : Inspection :=
  { premises := .other, judicialAuthorisation := true, reasonableSuspicion := true }
def homeNoWarrant : Inspection :=
  { premises := .other, judicialAuthorisation := false, reasonableSuspicion := true }
-- A Member State requiring a warrant for business premises too (Art. 6(3)).
def dawnRaidWarrantState : Inspection :=
  { premises := .business, judicialAuthorisation := false, nationalLawRequiresAuthorisation := true }

#guard dawnRaid.lawful
#guard homeSearch.lawful
#guard !homeNoWarrant.lawful
#guard !dawnRaidWarrantState.lawful
#guard !({ dawnRaid with expostReview := false } : Inspection).lawful
#guard powerRequired .business .seal && !powerRequired .other .seal

def rfi : RFI :=
  { toUndertaking := true, timeLimitDays := 15, reasonable := true, proportionate := true,
    compelsAdmission := false }
#guard rfi.lawful
#guard !({ rfi with timeLimitDays := 0 } : RFI).lawful
#guard !({ rfi with compelsAdmission := true } : RFI).lawful

/-! ## Decisions -/

def divest : Remedy := ⟨true, true, 9⟩
def supplyObligation : Remedy := ⟨false, true, 4⟩
def warning : Remedy := ⟨false, false, 1⟩
def candidates : List Remedy := [divest, supplyObligation, warning]

-- The behavioural remedy is equally effective and less burdensome: it must be chosen.
#guard remedyLawful candidates supplyObligation
#guard !remedyLawful candidates divest
#guard !remedyLawful candidates warning

def interim : InterimMeasure :=
  { primaFacieInfringement := true, urgency := true, proportionate := true, limitedInTime := true,
    ecnInformed := true }
#guard interim.lawful
#guard !({ interim with urgency := false } : InterimMeasure).lawful
#guard ({ interim with urgency := false, nationalExtension := true } : InterimMeasure).lawful
#guard (Commitments.lawful ⟨true, true, true⟩)
#guard !(Commitments.lawful ⟨true, false, true⟩)
#guard mayReopen [.breachOfCommitments]

/-! ## Fines -/

/-- A Member State with the Directive's minimum. -/
def tenPercent : FineRegime := { percent := 10 }
/-- A hypothetical Member State with a higher maximum, allowed by Art. 15. -/
def fifteen : FineRegime := { percent := 15 }
/-- A hypothetical regime keeping a fixed ceiling of EUR 5 million on top of 10 %. -/
def capped : FineRegime := { percent := 10, absoluteCap := some (5 * million) }
/-- A hypothetical regime with an 8 % maximum. -/
def eight : FineRegime := { percent := 8 }

#guard tenPercent.compliant && fifteen.compliant
#guard !capped.compliant && !eight.compliant
-- The fixed ceiling bites only above EUR 50 million of turnover.
#guard capped.compliantFor (40 * million)
#guard !capped.compliantFor (2000 * million)
#guard tenPercent.maximum (2000 * million) == 200 * million
#guard capped.maximum (2000 * million) == 5 * million

-- Gravity EUR 30 million a year, 30 months, EUR 6 million compensation paid to victims.
#guard fine tenPercent (2000 * million) (30 * million) 30 0 == 75 * million
#guard fine tenPercent (2000 * million) (30 * million) 30 (6 * million) == 69 * million
-- Small undertaking: the national maximum bites.
#guard fine tenPercent (400 * million) (30 * million) 30 0 == 40 * million

-- Art. 13(5): parent liability.
#guard (Entity.liableAsParent { shareholding := 100 })
#guard !(Entity.liableAsParent { shareholding := 100, rebutted := true })
#guard !(Entity.liableAsParent { shareholding := 60 })
#guard (Entity.liableAsParent { shareholding := 60, decisiveInfluenceShown := true })

/-! ## Associations (Arts. 14(3), (4) and 15(2)) -/

def boardMember : Member :=
  { turnover := 300 * million, activeOnMarket := true, onDecisionBody := true, implemented := true,
    aware := true, distancedBeforeInvestigation := false }
def marketMember : Member :=
  { boardMember with turnover := 100 * million, onDecisionBody := false }
def outsider : Member :=
  { turnover := 50 * million, activeOnMarket := true, onDecisionBody := false,
    implemented := false, aware := false, distancedBeforeInvestigation := false }
def notOnMarket : Member := { boardMember with turnover := 900 * million, activeOnMarket := false }

def members : List Member := [boardMember, marketMember, outsider, notOnMarket]

-- Members active on the market: 300 + 100 + 50 million.
#guard tenPercent.associationMaximum members == 45 * million
#guard fifteen.associationMaximum members == 67500000

/-- A trade association is insolvent. The NCA imposed EUR 40m for an Art. 101 infringement
    with reference to members' turnover and fixed 12 June as the last day for contributions.
    Only EUR 4m reached the association by then; all EUR 4m has been credited to the fine.
    The NCA is considering an additional demand on 15 June. -/
private def partialPayment : AssociationRecovery :=
  { ground := .substantive, membersTurnoverUsed := true, insolvent := true,
    contributionDeadline := some ⟨2026, 6, 12⟩, contributionsPaidInTime := false,
    demandDate := ⟨2026, 6, 15⟩, fine := 40 * million, paid := 4 * million }

-- Art. 14(3): the association must call even before a deadline has been set; the NCA can
-- use the direct-payment power only for this substantive, members'-turnover-based fine.
#guard partialPayment.mustCallForContributions
#guard { partialPayment with contributionDeadline := none }.mustCallForContributions
#guard !{ partialPayment with ground := .procedural .inspection }.mustCallForContributions
#guard !{ partialPayment with membersTurnoverUsed := false }.mustCallForContributions
#guard !{ partialPayment with insolvent := false }.mustCallForContributions
#guard !demandLawful fifteen .decisionBody boardMember 1
    { partialPayment with ground := .procedural .inspection }
#guard !demandLawful fifteen .decisionBody boardMember 1 { partialPayment with insolvent := false }
#guard !demandLawful fifteen .decisionBody boardMember 1
    { partialPayment with membersTurnoverUsed := false }

-- Art. 14(4): no deadline, its last day, and full contributions on time all block the demand.
-- Full contributions to the association block it even if not yet passed on to the NCA.
#guard !demandLawful tenPercent .decisionBody boardMember 1 { partialPayment with contributionDeadline := none }
#guard !demandLawful tenPercent .decisionBody boardMember 1
    { partialPayment with demandDate := ⟨2026, 6, 12⟩ }
#guard !demandLawful tenPercent .decisionBody boardMember 1
    { partialPayment with contributionsPaidInTime := true, paid := 0 }
#guard demandLawful tenPercent .decisionBody boardMember 1
    { partialPayment with demandDate := ⟨2026, 6, 13⟩ }

-- Arts. 14(4), 15(1), (2): EUR 30m is the board member's maximum under the 10% regime.
-- Under 15% the same demand can rise to the outstanding EUR 36m, below its EUR 45m cap.
#guard demandLawful tenPercent .decisionBody boardMember (30 * million) partialPayment
#guard !demandLawful tenPercent .decisionBody boardMember (30 * million + 1) partialPayment
#guard demandLawful fifteen .decisionBody boardMember (36 * million) partialPayment
#guard !EuLaw.Competition.Antitrust.Fines.demandLawful .decisionBody boardMember (36 * million)
    partialPayment.toRecovery
#guard !demandLawful fifteen .decisionBody boardMember (36 * million + 1) partialPayment
#guard !demandLawful fifteen .decisionBody boardMember 0 partialPayment
#guard !demandLawful fifteen .decisionBody boardMember 1 { partialPayment with paid := 40 * million }
#guard !demandLawful tenPercent .decisionBody marketMember 1 partialPayment
#guard demandLawful tenPercent .decisionBody notOnMarket 1 partialPayment

/-- A demand was made on a represented undertaking after the deadline on 15 June. The NCA
    considers recovery of the balance from active members necessary. -/
private def marketRecovery : AssociationRecovery :=
  { partialPayment with
    priorDecisionBodyDemand := some ⟨2026, 6, 15⟩
    necessaryForFullPayment := true }

-- The first demand may have already occurred on the same day. The association's call alone,
-- a premature or future board demand, and a lack of necessity each fail the market test.
#guard demandLawful tenPercent .market marketMember (10 * million) marketRecovery
#guard !demandLawful tenPercent .market marketMember 1 { marketRecovery with priorDecisionBodyDemand := none }
#guard !demandLawful tenPercent .market marketMember 1
    { marketRecovery with priorDecisionBodyDemand := some ⟨2026, 6, 12⟩ }
#guard !demandLawful tenPercent .market marketMember 1
    { marketRecovery with priorDecisionBodyDemand := some ⟨2026, 6, 16⟩ }
#guard !demandLawful tenPercent .market marketMember 1 { marketRecovery with necessaryForFullPayment := false }
#guard !demandLawful tenPercent .market notOnMarket 1 marketRecovery

-- The same undertaking is represented and active. EUR 30m in existing liability across both
-- stages leaves no headroom at 10%, and exactly EUR 15m at 15%, even if it has not yet paid.
private def existingBoardLiability : AssociationRecovery :=
  { marketRecovery with priorMemberLiability := 30 * million }
#guard !demandLawful tenPercent .market boardMember 1 existingBoardLiability
#guard demandLawful fifteen .market boardMember (15 * million) existingBoardLiability
#guard !demandLawful fifteen .market boardMember (15 * million + 1) existingBoardLiability

-- Non-implementation plus unawareness, or active distancing before the NCA's investigation,
-- exempts a member. Distancing alone cannot protect a member that implemented the decision.
#guard !demandLawful tenPercent .market outsider 1 marketRecovery
#guard !demandLawful fifteen .decisionBody
    { boardMember with implemented := false, distancedBeforeInvestigation := true } 1 partialPayment
#guard demandLawful fifteen .decisionBody
    { boardMember with distancedBeforeInvestigation := true } 1 partialPayment

/-! ## Periodic penalty payments -/

def fivePercent : PPPRegime := ⟨500⟩

#guard pppAvailable true .information && !pppAvailable false .interview
#guard !pppAvailable true .pastInfringement
-- Turnover EUR 730 million over 365 days: EUR 2 million a day, 5 % is EUR 100 000.
#guard fivePercent.daily (730 * million) 365 == 100000
#guard accrued fivePercent (730 * million) 365 ⟨2026, 3, 1⟩ ⟨2026, 3, 21⟩ == 2 * million

/-! ## Leniency -/

def fresh : FileState := ⟨false, false, false⟩
def afterRaid : FileState := ⟨true, false, false⟩

def first : Application :=
  { conditions := .full, disclosesParticipation := true, evidence := .inspectionEnabling }
def second : Application := { first with evidence := .addedValue }
def leader : Application := { first with coercer := true }
def leaky : Application :=
  { first with conditions := { GeneralConditions.full with disclosedOnlyToAuthorities := false } }

#guard outcome first true fresh == .immunity
-- After the raid, inspection-enabling evidence no longer earns immunity, only a reduction.
#guard outcome first true afterRaid == .reduction
#guard outcome { first with evidence := .infringementSufficient } true afterRaid == .immunity
#guard outcome second false afterRaid == .reduction
#guard outcome leader true fresh == .reduction
#guard outcome leaky true fresh == .rejected
#guard mlpBand 1 == (30, 50) && mlpBand 2 == (20, 30) && mlpBand 5 == (0, 20)
#guard applicantFine (12 * million) (3 * million) true == 12 * million
#guard applicantFine (12 * million) (3 * million) false == 15 * million

/-! ## Queue: marker, summary application, full application (times in hours) -/

-- A marker at hour 10, evidence completed at hour 200 within a period ending at hour 300.
def markerFiling : Filing := .marker 10 200 300
-- A summary application at hour 50, completed at 900 within the period (ending 1000).
def summaryFiling : Filing := .summary 50 900 1000 true
-- A full application at hour 20.
def fullFiling : Filing := .full 20
-- A summary application completed after the period: it keeps only its completion time.
def lateSummary : Filing := .summary 5 1200 1000 true

#guard markerFiling.effectiveTime == 10
#guard summaryFiling.effectiveTime == 50
#guard lateSummary.effectiveTime == 1200
#guard rank [fullFiling, summaryFiling, lateSummary] markerFiling == 1
#guard rank [markerFiling, summaryFiling, lateSummary] fullFiling == 2
#guard rank [markerFiling, fullFiling, lateSummary] summaryFiling == 3
#guard rank [markerFiling, fullFiling, summaryFiling] lateSummary == 4
-- Scope changed: the summary does not protect the earlier date.
#guard (Filing.summary 50 900 1000 false).effectiveTime == 900

#guard summaryAccepted true 4
#guard !summaryAccepted true 3
#guard !summaryAccepted false 10
#guard !mayRequestFull false false && mayRequestFull false true && mayRequestFull true false

/-! ## Individuals -/

def manager : Individual := ⟨true, true, true, true⟩
#guard manager.protectedNonCriminal
#guard manager.criminal false == .protected_
#guard manager.criminal true == .mitigationPossible
#guard ({ manager with cooperatesWithProsecutor := false } : Individual).criminal false == .mayProceed
#guard !({ manager with applicationFirst := false } : Individual).protectedNonCriminal

/-! ## Mutual assistance -/

def domesticNoAssets : EnforcementRequest :=
  { final := true, establishedInApplicantState := true, insufficientAssetsAfterEfforts := true,
    instrumentComplete := true, publicPolicy := false }
#guard domesticNoAssets.duty == .mustEnforce
#guard ({ domesticNoAssets with establishedInApplicantState := false } : EnforcementRequest).duty
  == .mayEnforce
#guard ({ domesticNoAssets with final := false } : EnforcementRequest).duty == .mayRefuse
#guard ({ domesticNoAssets with publicPolicy := true } : EnforcementRequest).duty == .mayRefuse
#guard settlement (2 * million) 30000 == (1970000, 0)
#guard settlement 0 30000 == (0, 30000)
-- EUR 1 million into a currency at 24.5 units per euro.
#guard convert (1 * million) 245 10 == 24500000
#guard forum .enforcementMeasures == .requestedState && forum .lawfulnessOfAct == .applicantState

/-! ## Limitation (Art. 29) -/

/-- Infringement ended on 1 March 2020; five-year period in days. -/
def ended : Nat := (⟨2020, 3, 1⟩ : Date).toDays
def fiveYears : Nat := 1826

def suspensionState : LimitationRegime := ⟨.suspension, fiveYears, none⟩
def interruptionState : LimitationRegime := ⟨.interruption, fiveYears, some (2 * fiveYears)⟩

/-- Commission proceedings on the same cartel: first inspection 1 June 2021, decision
    1 June 2024. -/
def commissionCase : Proceedings :=
  ⟨(⟨2021, 6, 1⟩ : Date).toDays, (⟨2024, 6, 1⟩ : Date).toDays⟩
/-- Proceedings starting after the period expired have no effect. -/
def lateCase : Proceedings := ⟨(⟨2026, 1, 1⟩ : Date).toDays, (⟨2026, 6, 1⟩ : Date).toDays⟩

-- Without other proceedings a fine in 2026 is time-barred.
#guard suspensionState.timeBarred ended [] (⟨2026, 1, 1⟩ : Date).toDays
-- Suspension adds the three years of Commission proceedings.
#guard !suspensionState.timeBarred ended [commissionCase] (⟨2026, 1, 1⟩ : Date).toDays
#guard suspensionState.expiry ended [commissionCase] == ended + fiveYears + 1096
-- Interruption: a new five-year period from 1 June 2024, capped by the ten-year absolute period.
#guard interruptionState.expiry ended [commissionCase] == commissionCase.end_ + fiveYears
#guard interruptionState.expiry ended [lateCase] == ended + fiveYears
#guard suspensionState.expiry ended [lateCase] == ended + fiveYears

/-! ## Use of information -/

#guard exchangeAllowed true false true
#guard exchangeAllowed false true false
#guard !exchangeAllowed false true true
#guard (UseOfStatement.lawful ⟨true, true, true⟩)
#guard !(UseOfStatement.lawful ⟨true, true, false⟩)
#guard !art31_5UseAllowed false

end EuLaw.Competition.ECNPlusTests
