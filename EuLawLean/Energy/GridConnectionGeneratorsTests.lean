import EuLawLean.Energy.GridConnectionGenerators

/-!
# Regulation (EU) 2016/631 (RfG): tests

Worked cases for `GridConnectionGenerators.lean`. The Continental Europe thresholds of 135 kW,
36 MW and 45 MW are an illustrative national choice below the Table 1 limits (Art. 5(2)).
-/

namespace EuLaw.Energy.GridConnectionGeneratorsTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Energy.GridConnectionGenerators

/-! ## Dates (Arts. 4(2)(b), 61(1), 68(1), 69(1), 72) -/

#guard entryIntoForceDate == ⟨2016, 5, 17⟩
#guard applicationDate == ⟨2019, 4, 27⟩
#guard contractDeadline == ⟨2018, 5, 17⟩
#guard contractNotificationDeadline == ⟨2018, 11, 17⟩
#guard criteriaDeadline == ⟨2017, 2, 17⟩
#guard emergingRequestDeadline == ⟨2016, 11, 17⟩
#guard emergingDecisionDeadline == ⟨2017, 5, 17⟩
#guard generalRequirementsDeadline == ⟨2018, 5, 17⟩
#guard appliesFrom (some .titleVI) == ⟨2016, 5, 17⟩

/-! ## Significance (Art. 5) -/

/-- Illustrative Continental Europe thresholds. -/
def ce : Thresholds := ⟨135000, 36000000, 45000000⟩

#guard ce.valid .continentalEurope
-- the same thresholds are too high for Ireland and Northern Ireland (limit B 0.1 MW)
#guard !ce.valid .irelandNorthernIreland
-- a type D threshold of 80 MW exceeds the 75 MW limit
#guard !(⟨135000, 36000000, 80000000⟩ : Thresholds).valid .continentalEurope
-- a 500 W balcony module at 230 V is not significant
#guard classify ce 230 500 == none
-- a 10 kW rooftop installation at 400 V is type A
#guard classify ce 400 10000 == some .A
-- exactly 0.8 kW is type A ("0,8 kW or more")
#guard classify ce 400 800 == some .A
-- a 2 MW wind turbine at 20 kV is type B
#guard classify ce 20000 2000000 == some .B
-- a 40 MW solar park at 30 kV is type C
#guard classify ce 30000 40000000 == some .C
-- a 50 MW plant at 30 kV is type D by capacity
#guard classify ce 30000 50000000 == some .D
-- a 1 MW module at 110 kV is type D by voltage
#guard classify ce 110000 1000000 == some .D
-- Nordic, thresholds at the limits: 20 MW is type C, 30 MW type D
#guard classify (Thresholds.atLimits .nordic) 20000 20000000 == some .C
#guard classify (Thresholds.atLimits .nordic) 20000 30000000 == some .D
-- Ireland and Northern Ireland at the limits: 6 MW is type C
#guard classify (Thresholds.atLimits .irelandNorthernIreland) 20000 6000000 == some .C
-- Art. 5(3): a new proposal 3 years after the previous one is allowed, one day earlier not
#guard thresholdChangeAllowed ⟨2018, 12, 18⟩ ⟨2021, 12, 18⟩
#guard !thresholdChangeAllowed ⟨2018, 12, 18⟩ ⟨2021, 12, 17⟩

/-! ## Scope and existing modules (Arts. 3, 4) -/

/-- A back-up diesel set running in parallel 3 minutes a month in Continental Europe. -/
def backupSet : ScopeFacts :=
  { area := some .continentalEurope, backUp := true, parallelMinutesPerMonth := 3,
    temporarySystemOperatorUnit := false, storage := false, pumpStorage := false }

#guard backupSet.excluded
#guard !({ backupSet with parallelMinutesPerMonth := 10 }).excluded
-- a battery is excluded, a pump-storage plant is not
#guard ({ backupSet with backUp := false, storage := true }).excluded
#guard !({ backupSet with backUp := false, storage := true, pumpStorage := true }).excluded
-- a non-synchronous island system is excluded
#guard ({ backupSet with backUp := false, area := none }).excluded

/-- A plant connected in 2015. -/
def old : HistoryFacts :=
  { connected := some ⟨2015, 6, 1⟩, contract := none, contractNotified := none,
    authorityDetermination := none }

#guard old.isExisting
/-- Contract for the main plant concluded on `c`, notified on `n`, connected in 2020. -/
def byContract (c n : Date) : HistoryFacts :=
  { connected := some ⟨2020, 1, 1⟩, contract := some c, contractNotified := some n,
    authorityDetermination := none }

-- contract on 1 March 2018 notified on 1 October 2018: existing
#guard (byContract ⟨2018, 3, 1⟩ ⟨2018, 10, 1⟩).isExisting
-- contract on 1 June 2018, after the two-year date: new
#guard !(byContract ⟨2018, 6, 1⟩ ⟨2018, 7, 1⟩).isExisting
-- contract in time but notified on 1 December 2018, after 30 months: new
#guard !(byContract ⟨2018, 3, 1⟩ ⟨2018, 12, 1⟩).isExisting
-- the regulatory authority's determination prevails where the Member State provides for it
#guard ({ byContract ⟨2018, 6, 1⟩ ⟨2018, 7, 1⟩ with authorityDetermination := some true }
  : HistoryFacts).isExisting

/-- A new 10 kW rooftop installation connected in 2020. -/
def rooftop : Module :=
  { scope := { backupSet with backUp := false },
    history := { old with connected := some ⟨2020, 3, 1⟩ },
    extension := ⟨false, false⟩, voltageV := 400, pmaxW := 10000,
    emergingTechnology := false }

#guard rooftop.requirementsApply ce ⟨2020, 3, 1⟩
#guard !rooftop.requirementsApply ce ⟨2019, 4, 26⟩
#guard !({ rooftop with emergingTechnology := true }).requirementsApply ce ⟨2020, 3, 1⟩
/-- An existing plant of capacity `p` (W) at voltage `v` (V), after a substantial
    modification decision under Art. 4(1)(a). -/
def modified (v p : Nat) : Module :=
  { rooftop with history := old, pmaxW := p, voltageV := v, extension := ⟨true, false⟩ }

-- an existing 40 MW type C plant after a substantial modification decision is caught
#guard (modified 30000 40000000).requirementsApply ce ⟨2022, 1, 1⟩
-- the same decision does not catch an existing type B module
#guard !(modified 20000 2000000).requirementsApply ce ⟨2022, 1, 1⟩
#guard mustRefuseConnection true false false
#guard !mustRefuseConnection true false true
-- Art. 6(4): a Nordic 20 kV CHP of type D can be exempt, a Continental one cannot
#guard chpActivePowerExempt .nordic .D 20000 true true
#guard !chpActivePowerExempt .continentalEurope .D 20000 true true

/-! ## Frequency ranges (Art. 13(1)(a), Table 2) -/

/-- TSO periods: 30 minutes at 47.5 to 48.5 Hz and at 48.5 to 49.0 Hz. -/
def ceP : TsoPeriods := ⟨1800, 1800, 0⟩

#guard ceP.valid .continentalEurope
#guard !(⟨1800, 1000, 0⟩ : TsoPeriods).valid .continentalEurope
#guard !(⟨0, 3600, 0⟩ : TsoPeriods).valid .greatBritain
#guard (⟨0, 5400, 0⟩ : TsoPeriods).valid .irelandNorthernIreland
#guard !(⟨1800, 1800, 900⟩ : TsoPeriods).valid .baltic
#guard withstand .continentalEurope ceP 50000 == .unlimited
#guard withstand .continentalEurope ceP 49000 == .unlimited
#guard withstand .continentalEurope ceP 51000 == .unlimited
#guard withstand .continentalEurope ceP 48700 == .forSeconds 1800
#guard withstand .continentalEurope ceP 48000 == .forSeconds 1800
#guard withstand .continentalEurope ceP 51200 == .forSeconds 1800
#guard withstand .continentalEurope ceP 47200 == .notRequired
#guard withstand .greatBritain ⟨0, 5400, 0⟩ 47200 == .forSeconds 20
#guard withstand .greatBritain ⟨0, 5400, 0⟩ 48000 == .forSeconds 5400
#guard withstand .greatBritain ⟨0, 5400, 0⟩ 51800 == .forSeconds 900
#guard withstand .irelandNorthernIreland ⟨0, 5400, 0⟩ 51200 == .forSeconds 5400
#guard withstand .nordic ceP 47600 == .forSeconds 1800
#guard withstand .baltic ⟨1800, 2400, 3600⟩ 51300 == .forSeconds 3600
#guard withstand .greatBritain ⟨0, 5400, 0⟩ 46900 == .notRequired

/-! ## Operational notification (Arts. 30 to 37) -/

#guard procedure .A == [.installationDocument]
#guard procedure .C == [.pgmd, .fon]
#guard procedure .D == [.eon, .ion, .fon]
#guard (⟨true, true, true, true, true, true, true, true⟩ : InstallationDocument).complete
#guard !(⟨true, true, true, true, true, true, true, false⟩ : InstallationDocument).complete
#guard fonForPgmd true true
#guard eonIssuable true true && !eonIssuable true false
#guard (DStatus.ion ⟨2022, 1, 15⟩).mayGenerate ⟨2021, 6, 1⟩
#guard !(DStatus.ion ⟨2022, 1, 15⟩).mayGenerate ⟨2022, 1, 16⟩
#guard DStatus.eon.mayEnergise ⟨2021, 6, 1⟩ && !DStatus.eon.mayGenerate ⟨2021, 6, 1⟩
#guard ionMaxEnd ⟨2020, 1, 15⟩ == ⟨2022, 1, 15⟩
-- an ION issued on 15 January 2020 for 12 months, extended to 15 January 2022 on progress
#guard ionPeriodLawful ⟨2020, 1, 15⟩ ⟨2022, 1, 15⟩ true true none false
#guard !ionPeriodLawful ⟨2020, 1, 15⟩ ⟨2022, 1, 15⟩ true false none false
-- beyond 24 months: only with a derogation requested before expiry and granted
#guard !ionPeriodLawful ⟨2020, 1, 15⟩ ⟨2022, 6, 1⟩ true true none false
#guard ionPeriodLawful ⟨2020, 1, 15⟩ ⟨2022, 6, 1⟩ true true (some ⟨2021, 12, 1⟩) true
#guard !ionPeriodLawful ⟨2020, 1, 15⟩ ⟨2022, 6, 1⟩ true true (some ⟨2022, 2, 1⟩) true
#guard fonIssuableD true true false && fonIssuableD false true true
#guard !fonIssuableD false true false
#guard fonReferralOpen ⟨2023, 1, 10⟩ ⟨2023, 7, 10⟩ false false
#guard !fonReferralOpen ⟨2023, 1, 10⟩ ⟨2023, 7, 9⟩ false false
-- a failure on 1 March 2021 expected to last until 1 July 2021 needs a LON
#guard lonRequired ⟨2021, 3, 1⟩ ⟨2021, 7, 1⟩
#guard !lonRequired ⟨2021, 3, 1⟩ ⟨2021, 6, 1⟩
#guard lonPeriodLawful ⟨2021, 3, 15⟩ ⟨2022, 3, 15⟩ ⟨2021, 9, 15⟩ true true none false
#guard !lonPeriodLawful ⟨2021, 3, 15⟩ ⟨2022, 6, 15⟩ ⟨2022, 3, 15⟩ true true none false
#guard lonPeriodLawful ⟨2021, 3, 15⟩ ⟨2022, 6, 15⟩ ⟨2022, 3, 15⟩ true true
  (some ⟨2022, 2, 1⟩) true
#guard lonReferralInTime ⟨2022, 4, 1⟩ ⟨2022, 10, 1⟩
#guard !lonReferralInTime ⟨2022, 4, 1⟩ ⟨2022, 10, 2⟩

/-! ## Derogations (Arts. 61 to 63) -/

#guard completenessDeadline ⟨2021, 3, 1⟩ == (⟨2021, 3, 15⟩ : Date).toDays
#guard !deemedWithdrawnArt62_3 ⟨2021, 3, 10⟩ (some ⟨2021, 4, 10⟩)
#guard deemedWithdrawnArt62_3 ⟨2021, 3, 10⟩ (some ⟨2021, 4, 11⟩)
#guard tsoAssessmentDeadline ⟨2021, 4, 1⟩ == (⟨2021, 6, 1⟩ : Date).toDays
#guard forwardDeadline ⟨2021, 3, 1⟩ false false == (⟨2021, 9, 1⟩ : Date).toDays
#guard forwardDeadline ⟨2021, 3, 1⟩ true true == (⟨2021, 12, 1⟩ : Date).toDays
#guard decisionDeadline ⟨2021, 12, 1⟩ none == (⟨2022, 6, 1⟩ : Date).toDays
#guard decisionDeadline ⟨2021, 12, 1⟩ (some ⟨2022, 5, 20⟩)
  == (⟨2022, 8, 20⟩ : Date).toDays
#guard deemedWithdrawnByAuthority ⟨2022, 2, 1⟩ none false false
#guard !deemedWithdrawnByAuthority ⟨2022, 2, 1⟩ none true false
#guard !deemedWithdrawnByAuthority ⟨2022, 2, 1⟩ (some ⟨2022, 3, 30⟩) false false
#guard art63DecisionStart ⟨2021, 3, 1⟩ true (some ⟨2021, 8, 1⟩) == ⟨2021, 8, 1⟩
#guard art63DecisionStart ⟨2021, 3, 1⟩ false (some ⟨2021, 8, 1⟩) == ⟨2021, 3, 1⟩
#guard art63TsoDeadline ⟨2021, 3, 1⟩ true == (⟨2021, 10, 1⟩ : Date).toDays
#guard askTsoDeadline ⟨2021, 3, 1⟩ == (⟨2021, 3, 15⟩ : Date).toDays
#guard (⟨true, true, true, true, true⟩ : OwnerRequest).complete
#guard criteriaReviewAllowed ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩
#guard !criteriaReviewAllowed ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩
#guard !newCriteriaApply ⟨2021, 5, 1⟩ ⟨2021, 4, 1⟩
#guard complianceSuspended true ⟨2021, 3, 1⟩ ⟨2021, 5, 1⟩ (some ⟨2021, 9, 1⟩)
#guard !complianceSuspended true ⟨2021, 3, 1⟩ ⟨2021, 9, 2⟩ (some ⟨2021, 9, 1⟩)

/-! ## Emerging technologies (Arts. 66 to 70) -/

-- an area with a 2014 maximum load of 400 GW: cap 400 MW
#guard areaCap 400000000000 == 400000000
-- accumulated sales of 100 MW are 25 % of the cap: eligible; 101 MW: not
#guard eligibleEmerging .A true 100000000 400000000
#guard !eligibleEmerging .A true 101000000 400000000
#guard !eligibleEmerging .B true 1000000 400000000
-- a Member State generating 20 % of the area's 2014 energy gets 80 MW
#guard memberStateCap 400000000 600 3000 == 80000000
#guard mustWithdraw 400000001 400000000 && !mustWithdraw 400000000 400000000
#guard existingAfterWithdrawal ⟨2018, 1, 1⟩ ⟨2019, 1, 1⟩

/-! ## Regulatory aspects (Arts. 4, 7, 71) -/

#guard mayAskRegulator ⟨2020, 1, 10⟩ ⟨2020, 7, 10⟩ false
#guard !mayAskRegulator ⟨2020, 1, 10⟩ ⟨2020, 7, 9⟩ false
#guard complaintDeadline ⟨2021, 1, 15⟩ true 0 == (⟨2021, 5, 15⟩ : Date).toDays
#guard extensionDecisionDeadline ⟨2021, 1, 15⟩ == (⟨2021, 7, 15⟩ : Date).toDays
#guard reassessmentAllowed ⟨2019, 6, 1⟩ ⟨2022, 6, 1⟩
#guard contractAmendmentDeadline ⟨2020, 9, 30⟩ == ⟨2023, 9, 30⟩

end EuLaw.Energy.GridConnectionGeneratorsTests
