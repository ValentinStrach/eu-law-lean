import EuLawLean.Transport.FlagState

/-!
# Directive 2009/21/EC: concrete cases

Ships, dates and administrations are invented illustrations.
-/

namespace EuLaw.Transport.FlagStateTests

open EuLaw.Time EuLaw.Transport.FlagState
open EuLaw.Transport.PortStateControl (FlagList)

/-! ## Arts. 2 and 3: scope and personnel -/

/-- Art. 2: a Maltese bulk carrier on international voyages. -/
def bulkCarrier : Ship := {}
/-- Art. 2: a Greek ferry on domestic voyages only. -/
def domesticFerry : Ship := { internationalVoyages := false }
/-- Art. 3(a): a ship under a third-country flag. -/
def foreignFlag : Ship := { flagOfMemberState := false }

#guard bulkCarrier.inScope
#guard !domesticFerry.inScope
#guard domesticFerry.isShip
#guard !foreignFlag.inScope

/-- Art. 3(h): a civil servant of the maritime administration. -/
def civilServant : Person := { employment := .publicExclusive }
/-- Art. 3(i)(ii): a contractor authorised ad hoc. -/
def contractor : Person := { employment := .nonExclusive }
/-- Art. 3(j): a surveyor of a recognised organisation. -/
def roSurveyor : Person := { employment := .recognisedOrganisation }
/-- Art. 3(h) and (i): a civil servant lacking the Art. 8(1) qualification. -/
def unqualifiedServant : Person := { employment := .publicExclusive, qualified := false }

#guard civilServant.canBeSurveyor && civilServant.canBeInspector
#guard contractor.canBeInspector && !contractor.canBeSurveyor
#guard !roSurveyor.canBeInspector && roSurveyor.canAssistSurveys
-- Art. 3(h) asks only for independence; Art. 3(i) also for qualification.
#guard unqualifiedServant.canBeSurveyor && !unqualifiedServant.canBeInspector
#guard iiiCodeExcluded.contains "20.3"
#guard !iiiCodeExcluded.contains "20"

/-! ## Art. 4: registration -/

/-- Art. 4(1): a ship reflagged from a third State, checked by an authorised recognised
    organisation, previous flag consulted. -/
def reflagged : Registration :=
  { compliesWithRules := true, verifier := .recognisedOrganisation true,
    consultationNecessary := true, losingFlagConsulted := true }
/-- Art. 4(1): the same ship, deficiencies still open with the losing flag State. -/
def reflaggedOpen : Registration := { reflagged with outstandingUnresolved := true }
/-- Art. 4(1): a necessary consultation did not take place. -/
def notConsulted : Registration := { reflagged with losingFlagConsulted := false }
/-- Art. 4(1): a newbuilding checked by the Member State itself. -/
def newbuilding : Registration := { compliesWithRules := true }

#guard reflagged.mayOperate
#guard !reflaggedOpen.mayOperate
#guard !notConsulted.mayOperate
#guard newbuilding.mayOperate
#guard recordSource true = .shipInformationDatabase
#guard recordSource false = .ownDatabase
#guard mustProvideInformation true true

/-! ## Art. 4a: inspections every five years -/

#guard fiveYearRuleApplies .ownProcedures true
#guard fiveYearRuleApplies .riskBased false
#guard !fiveYearRuleApplies .riskBased true
#guard riskCriteria.length = 6
-- Art. 4a(2)(iv): a ratio of 12 % against a national threshold of 10 %.
#guard exceedsDeficiencyRatio 1200 1000
#guard !exceedsDeficiencyRatio 1000 1000

-- Last inspection 15 March 2025: next due 15 March 2030.
#guard nextInspectionDue ⟨2025, 3, 15⟩ = ⟨2030, 3, 15⟩
-- Leap day: 29 February 2028 plus five years is 28 February 2033.
#guard nextInspectionDue ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩

-- Registration 1 March 2025, inspections 2028 and 2032, checked in 2036: compliant.
#guard inspectionsOk ⟨2025, 3, 1⟩ [⟨2028, 6, 10⟩, ⟨2032, 9, 1⟩] ⟨2036, 1, 1⟩
-- A gap of 61 months (March 2025 to April 2030) breaks the five-year rule.
#guard !inspectionsOk ⟨2025, 3, 1⟩ [⟨2030, 4, 1⟩] ⟨2030, 4, 1⟩
-- The same gap meets a seven-year (84-month) interval.
#guard chainOk 84 ⟨2025, 3, 1⟩ [⟨2030, 4, 1⟩] ⟨2030, 4, 1⟩
-- No inspection since registration, checked after the due date.
#guard !inspectionsOk ⟨2025, 3, 1⟩ [] ⟨2030, 3, 2⟩
#guard inspectionsOk ⟨2025, 3, 1⟩ [] ⟨2030, 3, 1⟩
-- Dates out of order are rejected.
#guard !inspectionsOk ⟨2025, 3, 1⟩ [⟨2024, 1, 1⟩] ⟨2026, 1, 1⟩

-- Art. 4a(3): deficiency found 10 June 2026, 90 days to rectify (until 8 September 2026).
#guard rectificationDeadline ⟨2026, 6, 10⟩ 90 = ⟨2026, 9, 8⟩
#guard !rectificationBreach ⟨2026, 6, 10⟩ 90 (some ⟨2026, 9, 8⟩) ⟨2026, 12, 1⟩
#guard rectificationBreach ⟨2026, 6, 10⟩ 90 (some ⟨2026, 9, 9⟩) ⟨2026, 12, 1⟩
#guard rectificationBreach ⟨2026, 6, 10⟩ 90 none ⟨2026, 10, 1⟩
#guard !rectificationBreach ⟨2026, 6, 10⟩ 90 none ⟨2026, 8, 1⟩

/-! ## Arts. 4b to 8(1): the administration -/

/-- Arts. 4b to 8(1): an administration meeting every duty. -/
def goodAdmin : Administration := {}
/-- Art. 8(1): a certified system not yet covering the listed aspects. -/
def notYetCovering : Administration := { qmsCoversAspects := false }
/-- Art. 8(1): an uncertified quality management system. -/
def noIso : Administration := { qmsCertified := false }

#guard goodAdmin.compliant ⟨2028, 6, 1⟩
-- Art. 8(1): the aspects are only required from 6 January 2028.
#guard notYetCovering.qmsOk ⟨2027, 12, 31⟩
#guard !notYetCovering.qmsOk ⟨2028, 1, 6⟩
#guard !noIso.compliant ⟨2026, 1, 1⟩

-- Art. 5(1): a detention in Rotterdam reported to the flag administration.
#guard !({ informed := true, oversight := false } : Detention).followUpOk
#guard ({ informed := true, oversight := true } : Detention).followUpOk

/-! ## Arts. 6 and 6a -/

#guard !electronicInfoRequired ⟨2031, 1, 5⟩
#guard electronicInfoRequired ⟨2031, 1, 6⟩
-- A ship that left the register on 20 February 2030, checked on 6 January 2031.
#guard ceasedWithinPrevious12Months ⟨2030, 2, 20⟩ ⟨2031, 1, 6⟩
#guard !ceasedWithinPrevious12Months ⟨2029, 12, 1⟩ ⟨2031, 1, 6⟩
#guard certificateActions.length = 5
#guard !mayUseDatabase false .issue

/-! ## Art. 7: IMO audit -/

#guard auditIntervalMonths 84 ⟨2009, 6, 16⟩ = none
#guard auditIntervalMonths 84 ⟨2009, 6, 17⟩ = some 84
#guard auditIntervalMonths 84 ⟨2017, 6, 17⟩ = some 84
#guard auditIntervalMonths 84 ⟨2017, 6, 18⟩ = none
#guard auditIntervalMonths 96 ⟨2025, 1, 5⟩ = some 96
-- An audit in March 2018 and another in January 2025, checked in 2026, against an 84-month cycle.
#guard auditsOk 84 ⟨2018, 3, 1⟩ [⟨2025, 1, 10⟩] ⟨2026, 6, 1⟩
-- An audit in May 2018 and the next in October 2025: 89 months, too late.
#guard !auditsOk 84 ⟨2018, 5, 1⟩ [⟨2025, 10, 1⟩] ⟨2026, 6, 1⟩

/-! ## Art. 8(2): Paris MOU lists -/

#guard performanceReportRequired .low .high
#guard performanceReportRequired .medium .medium
#guard !performanceReportRequired .medium .high
#guard !performanceReportRequired .unlisted .low
-- Paris MOU annual report published 1 July 2026: report to the Commission by 1 November 2026.
#guard performanceReportDeadline ⟨2026, 7, 1⟩ = ⟨2026, 11, 1⟩

/-! ## Art. 9 and 9b -/

#guard reportDue 2 = ⟨2038, 1, 6⟩
/-- Art. 9b: three flag State inspections. -/
def inspections : List InspectionRecord :=
  [⟨9123456, ⟨2026, 3, 4⟩, "Valletta"⟩, ⟨9234567, ⟨2026, 11, 20⟩, "Piraeus"⟩,
   ⟨9345678, ⟨2027, 1, 15⟩, "Limassol"⟩]
#guard (yearlyReport 2026 inspections).length = 2

/-! ## Art. 11(3) -/

/-- Art. 11(3)(b): no ships in scope, register closed. -/
def landlocked : RegisterSituation := { shipsInScope := false, registerClosed := true }
/-- Art. 11(3)(a): no ships in scope, register open. -/
def openNoShips : RegisterSituation := { shipsInScope := false, registerClosed := false }
/-- Art. 11(3): ships in scope. -/
def maritime : RegisterSituation := { shipsInScope := true, registerClosed := false }

#guard availableDerogation landlocked = .wholeDirective
#guard availableDerogation openNoShips = .article6
#guard availableDerogation maritime = .none
#guard !mayFlagShipInScope true false
#guard mayFlagShipInScope true true

end EuLaw.Transport.FlagStateTests
