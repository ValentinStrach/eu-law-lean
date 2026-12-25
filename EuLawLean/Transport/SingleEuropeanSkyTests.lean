import EuLawLean.Transport.SingleEuropeanSky

/-!
# Tests: Regulation (EU) 2024/2803 on the Single European Sky (recast)

Worked cases for the dates (Arts. 58, 59), the NSA (Arts. 4, 5), the designation and selection
of providers (Arts. 8, 11), the scope of the performance and charging schemes (Arts. 21, 29),
the assessment of plans (Art. 24) and the charges (Arts. 30, 32, 34).
-/

namespace EuLaw.Transport.SingleEuropeanSkyTests

open EuLaw.Time EuLaw.Transport.SingleEuropeanSky

/-! ## Dates -/

-- Art. 59: in force on 1 December 2024, PRB from 1 June 2025.
#guard entryIntoForceDate == ⟨2024, 12, 1⟩
#guard prbApplication == ⟨2025, 6, 1⟩
-- Art. 59: Art. 53 (penalties) applies from 2 December 2026.
#guard applies .art53 ⟨2026, 12, 24⟩ == true
#guard applies .art53 ⟨2026, 6, 30⟩ == false
#guard applies .other ⟨2024, 11, 30⟩ == false
-- Art. 58(1): the old NSA independence rule on 1 December 2026, not on 2 December.
#guard oldRuleContinues ⟨2026, 12, 1⟩ == true
#guard oldRuleContinues ⟨2026, 12, 2⟩ == false
-- Art. 58(3): RP4 (2025 to 2029) under the repealed rules, RP5 under Arts. 21 to 34.
#guard regimeFor 4 == .repealedRegulations
#guard regimeFor 5 == .thisRegulation
-- Art. 58(4): Decision 2019/709, RP4 ending 31.12.2029, a new act applying from 1.1.2028.
#guard decision2019_709Applies ⟨2029, 12, 31⟩ (some ⟨2028, 1, 1⟩) ⟨2027, 12, 31⟩ == true
#guard decision2019_709Applies ⟨2029, 12, 31⟩ (some ⟨2028, 1, 1⟩) ⟨2028, 6, 1⟩ == false
#guard decision2019_709Applies ⟨2029, 12, 31⟩ none ⟨2030, 1, 1⟩ == false

/-! ## National supervisory authorities -/

/-- An NSA in the transport ministry, functionally distinct from the ANSP of the same ministry,
    with the Commission informed (Art. 4(3), (4)). -/
def ministryNsa : NsaSetup :=
  { orgIndependent := true, hierIndependent := true, decisionIndependent := true,
    legallyDistinct := false, functionallyDistinct := true, anspBudgetPower := false,
    commissionInformed := true, instructedByAnspHierarchy := false, joined := false,
    joinedDecisionsIndependent := false }

#guard nsaCompliant ministryNsa == true
-- Art. 4(4): taking instructions from the hierarchy over the ANSP breaches the Regulation.
#guard nsaCompliant { ministryNsa with instructedByAnspHierarchy := true } == false
-- Art. 4(5): joined with the competition authority, decisions taken independently.
#guard nsaCompliant { ministryNsa with joined := true, joinedDecisionsIndependent := true }
-- Art. 5(1): point (a) attributed to the national competent authority.
#guard taskHolder true false .annexVIIIPoint7 == .nca

/-! ## Providers -/

/-- A certified ATS provider seated in a Member State, 51 % State-owned. -/
def stateAnsp : Provider :=
  { certified := true, security := true, pbInMemberState := true, euOwnershipBp := 5100,
    effectiveControl := true, thirdCountryAgreement := false }

/-- A certified provider seated in a third country. -/
def foreignAnsp : Provider := { stateAnsp with pbInMemberState := false, euOwnershipBp := 0 }

#guard atsConditions stateAnsp == true
#guard atsConditions { stateAnsp with euOwnershipBp := 5000 } == false
-- Art. 8(2), second subparagraph: border sector only.
#guard atsDesignable foreignAnsp false == false
#guard atsDesignable foreignAnsp true == true
-- Art. 11(6): satellite provider certified in 2011, seated outside the Union.
#guard selectable foreignAnsp true (some ⟨2011, 3, 2⟩) == true
#guard selectable foreignAnsp true (some ⟨2025, 3, 2⟩) == false
#guard selectable foreignAnsp false (some ⟨2011, 3, 2⟩) == false
-- Art. 11(1), (2).
#guard atsMayProcure false .met == true
#guard airportMayProcure true .aerodromeControl == true
#guard performancePlanArticlesApply true == false

/-! ## Performance scheme -/

-- Art. 21(2): a regional airport with 45 000 IFR movements, and a hub with 450 000.
#guard terminalInSchemes 45000 false == false
#guard terminalInSchemes 45000 true == true
#guard terminalInSchemes 450000 false == true
#guard validReferencePeriod 5 && !validReferencePeriod 6 && !validReferencePeriod 2
-- Art. 21(4): principles for an RP starting 1.1.2030 adopted 1.1.2029 (in time) or 1.3.2029.
#guard principlesInTime ⟨2029, 1, 1⟩ ⟨2030, 1, 1⟩ == true
#guard principlesInTime ⟨2029, 3, 1⟩ ⟨2030, 1, 1⟩ == false
-- Art. 23(7): three Member States, one RP, two joint targets, cross-border.
#guard jointPlanValid 3 1 2 true == true
#guard jointPlanValid 1 1 2 true == false
-- Art. 24: doubts, then corrective decision, then sufficient measures.
#guard assess false false true == .approved .advisory
#guard assess false false false == .nonCompliance
#guard correctiveMeasuresRequired true false true == true
#guard nationalRevisionAllowed true false true true true == true

/-! ## Charging scheme -/

/-- A zone's costs in cents: 400 million euro staff, 150 operating, 60 depreciation, 30 capital,
    nothing exceptional, 5 million oversight, 20 million Eurocontrol, 1 million penalties. -/
def zoneCosts : Costs :=
  { staff := 40000000000, operating := 15000000000, depreciation := 6000000000,
    capital := 3000000000, exceptional := 0, oversight := 500000000,
    eurocontrol := 2000000000, penalties := 100000000 }

#guard determinedCosts zoneCosts true true == 66500000000
#guard determinedCosts zoneCosts false false == 64000000000
-- Art. 32(2): unit rate 72.50 euro, 3.40 service units: 246.50 euro.
#guard enRouteCharge 7250 340 == 24650
-- Art. 32(3): ten rotations at 180.00 euro per unit, 1.50 units each: 2 700 euro.
#guard terminalChargesForRotations 10 18000 150 == 270000
#guard crossSubsidyAllowed .terminal .terminal true true == true
#guard exemptionLawful true false == true
#guard revenueNeutral [500, -300, -200] == true
#guard revenueNeutral [500, -300] == false
-- Art. 34(2): investigation opened 15 January 2027, concluded by 15 May 2027.
#guard investigationDeadline ⟨2027, 1, 15⟩ == ⟨2027, 5, 15⟩

end EuLaw.Transport.SingleEuropeanSkyTests
