import EuLawLean.CriminalProcedure.Confiscation

/-!
# Directive 2014/42/EU: tests

Worked cases for `Confiscation.lean`. The cases are invented and typical of the situations the
Directive addresses (a drug dealer who absconds, a corrupt official whose house is worth far more
than his salary, a villa given to a relative, a ransomware gang, civil forfeiture). Amounts are in
cents.
-/

namespace EuLaw.CriminalProcedure.ConfiscationTests

open EuLaw.Time EuLaw.CriminalProcedure.Confiscation
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and the switch to Directive 2024/1260 -/

-- Art. 15: published 29 April 2014, in force 19 May 2014.
#guard entryIntoForce == ⟨2014, 5, 19⟩
#guard transpositionDeadline == ⟨2016, 10, 4⟩
#guard reportDue == ⟨2019, 10, 4⟩
-- Directive 2024/1260: in force 22 May 2024, transposition 23 November 2026.
#guard replacingInForce == ⟨2024, 5, 22⟩
#guard replacementDate == ⟨2026, 11, 23⟩
#guard replacedProvisions.length == 3
-- Before entry into force nobody is bound.
#guard regime .otherMemberState ⟨2014, 5, 18⟩ == .notBound
#guard regime .otherMemberState ⟨2014, 5, 19⟩ == .dir2014_42
#guard regime .otherMemberState ⟨2026, 11, 22⟩ == .dir2014_42
#guard regime .otherMemberState ⟨2026, 11, 23⟩ == .dir2024_1260
-- Ireland keeps Directive 2014/42 (not bound by Directive 2024/1260), Denmark is never bound.
#guard regime .ireland ⟨2026, 12, 11⟩ == .dir2014_42
#guard regime .ireland ⟨2030, 1, 1⟩ == .dir2014_42
#guard regime .denmark ⟨2020, 1, 1⟩ == .notBound
#guard obligationApplies .ireland ⟨2026, 12, 11⟩ true
#guard !obligationApplies .ireland ⟨2026, 12, 11⟩ false
#guard !obligationApplies .otherMemberState ⟨2026, 12, 11⟩ true
#guard obligationApplies .otherMemberState ⟨2025, 6, 1⟩ true
#guard bound .ireland && !bound .denmark && !boundByReplacing .ireland

/-! ## Scope (Art. 3) and C-319/19 -/

#guard art3List.all Instrument.inScope
#guard Instrument.pifDirective.inScope
#guard !Instrument.notCovered.inScope
#guard (ofPif .vatFraud).inScope
-- C-319/19: civil forfeiture without a finding of an offence is outside the Directive.
#guard ProceedingsKind.criminal.directiveApplies
#guard !ProceedingsKind.civilWithoutOffence.directiveApplies

/-! ## Art. 2 -/

-- A van used to transport drugs is an instrumentality; the cash from sales is proceeds.
def van : Asset := ⟨2_500_000, true, false⟩
def cash : Asset := ⟨8_000_000, false, true⟩
#guard van.isInstrumentality && !van.isProceeds
#guard cash.isProceeds && !cash.isInstrumentality
#guard Measure.confiscation.final && !Measure.freezing.final
#guard Measure.confiscation.requiresCourt

/-! ## Art. 4: conviction-based and non-conviction-based confiscation -/

-- A dealer convicted in absentia: instrumentalities, proceeds and value equivalent.
def convictedInAbsentia : Case := ⟨drugOffence, true, true, false, false, .absconding⟩
#guard confiscationRequired convictedInAbsentia .instrumentality
#guard confiscationRequired convictedInAbsentia .proceeds
#guard confiscationRequired convictedInAbsentia .valueEquivalent
#guard !confiscationRequired convictedInAbsentia .otherProperty
-- The dealer absconds before trial: instrumentalities and proceeds only.
#guard confiscationRequired abscondedCase .instrumentality
#guard confiscationRequired abscondedCase .proceeds
#guard !confiscationRequired abscondedCase .valueEquivalent
-- A seriously ill suspect: same.
def illCase : Case := { abscondedCase with impediment := .illness }
#guard confiscationRequired illCase .proceeds
-- Proceedings that could not have led to a conviction: nothing.
def weakCase : Case := { abscondedCase with couldHaveLedToConviction := false }
#guard !confiscationRequired weakCase .proceeds
-- An offence not liable to give rise to economic benefit: nothing under Art. 4(2).
def noBenefitOffence : Offence := { drugOffence with liableToEconomicBenefit := false }
def noBenefitCase : Case := { abscondedCase with offence := noBenefitOffence }
#guard !confiscationRequired noBenefitCase .proceeds
-- Proceedings never initiated: nothing.
def notInitiated : Case := { abscondedCase with proceedingsInitiated := false }
#guard !confiscationRequired notInitiated .proceeds
-- An offence outside Art. 3: nothing, even after conviction.
def theftOffence : Offence := { drugOffence with instrument := .notCovered }
def theftCase : Case := { convictedInAbsentia with offence := theftOffence }
#guard !confiscationRequired theftCase .proceeds

/-! ## Art. 5: extended confiscation -/

-- C-845/19, point 1: a purely domestic drug offence is in scope.
#guard drugOffence.inScope && !drugOffence.crossBorder
-- A corrupt official owning a house worth EUR 900 000 on a salary of EUR 60 000.
def bribery : Offence := ⟨.corruptionConvention, 3, true, .corruption, true, false⟩
def official : ExtendedCase := ⟨bribery, true, true, true, 90_000_000, 6_000_000⟩
#guard official.disproportionate && official.required
-- Court not satisfied: no extended confiscation.
def officialDoubt : ExtendedCase := { official with courtSatisfied := false }
#guard !officialDoubt.required
-- Point (e): an offence punishable by three years outside (a) to (d) does not count; four does.
def fraud3 : Offence := ⟨.nonCashFraud, 3, true, .other, true, false⟩
def fraud4 : Offence := { fraud3 with maxCustodialYears := 4 }
#guard !fraud3.art5_2 && fraud4.art5_2
-- Point (b): organised crime only where it has led to economic benefit (below four years).
def gang : Offence := ⟨.organisedCrime, 2, true, .organisedCrime, false, false⟩
#guard !gang.art5_2
#guard ({ gang with ledToEconomicBenefit := true } : Offence).art5_2
-- Point (d): a ransomware attack on many systems with a tool.
def ransomware : Offence := ⟨.informationSystems, 3, true, .cyberAttackWithTool, true, true⟩
#guard ransomware.art5_2
-- No conviction: no extended confiscation.
#guard !({ official with convicted := false } : ExtendedCase).required

/-! ## Art. 6: third parties -/

-- A villa given to the dealer's brother, who knew the purpose.
def villaToBrother : Transfer := ⟨.proceeds, true, true, 0, true⟩
#guard villaToBrother.indicator && villaToBrother.required
-- A buyer at market price who did not know: bona fide, protected.
def marketBuyer : Transfer := ⟨.proceeds, true, false, 40_000_000, false⟩
#guard marketBuyer.bonaFide && !marketBuyer.required && !marketBuyer.indicator
-- The van sold to an accomplice: instrumentalities are outside Art. 6(1).
def vanSale : Transfer := ⟨.instrumentality, true, true, 100_000, true⟩
#guard !vanSale.required

/-! ## Art. 7: freezing -/

#guard (⟨true, true, false, false⟩ : FreezingOrder).covered
#guard (⟨true, true, true, true⟩ : FreezingOrder).covered
#guard !(⟨false, true, false, false⟩ : FreezingOrder).covered

/-! ## Art. 8: safeguards -/

#guard freezingCommunicationOk true true false
#guard freezingCommunicationOk false false true
#guard !freezingCommunicationOk true false false
#guard frozenOutcome false true == .remainsFrozen
#guard frozenOutcome false false == .returned
#guard frozenOutcome true false == .confiscated
def fair : ConfiscationProceedings := ⟨true, true, true, true, true, true, true, true, true, true⟩
#guard fair.compliant
-- C-845/19, point 3: the owner of a car used by the offender cannot appear as a party.
def ownerExcluded : ConfiscationProceedings := { fair with thirdPartyCanAppear := false }
#guard !ownerExcluded.compliant
def noLawyer : ConfiscationProceedings := { fair with lawyerAccess := false }
#guard !noLawyer.compliant

/-! ## Arts. 9 to 11 -/

#guard tracingAvailable .afterConviction && tracingAvailable .afterArt4_2
#guard executionRequired true
#guard managementCompliant true true false
#guard !managementCompliant true false true
def stats : Statistics := ⟨some 120, some 45, some 1_500_000_000, some 400_000_000, none, none, none⟩
#guard stats.complete false
#guard !stats.complete true
def fullStats : Statistics := { stats with freezingRequestsAbroad := some 4, confiscationRequestsAbroad := some 2, valueRecoveredAbroad := some 10_000_000 }
#guard fullStats.complete true

end EuLaw.CriminalProcedure.ConfiscationTests
