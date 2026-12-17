import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Regulation (EC) No 336/2006: implementation of the ISM Code

Source: Regulation (EC) No 336/2006 of the European Parliament and of the Council of
15 February 2006 on the implementation of the International Safety Management Code within the
Community and repealing Council Regulation (EC) No 3051/95, consolidated version of
26 July 2019 (`02006R0336-20190726`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02006R0336-20190726>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here). It repeals Regulation 3051/95 with
  effect from 24 March 2006 (Art. 13) and applies fully to ships not already covered from
  24 March 2008 (Art. 14).

## Provisions modelled

* Art. 8(1): the five-year validity of the Document of Compliance and of the Safety Management
  Certificate, the boundary proved (last valid day accepted, the next refused).
* Art. 10: the two-year reporting cycle and the six-month consolidated report period, proved
  shorter than the cycle.
* Art. 13: the repeal effective 24 March 2006, and certificates issued before that date valid
  until their expiry or next endorsement, both stops proved.
* Art. 14: entry into force on the twentieth day following publication, proved as an offset for
  any publication date (the OJ date is not stated in the consolidated text and is not assumed),
  and the application date of 24 March 2008 for ships not already covered, proved to be exactly
  two years after the repeal date.

## Assumptions and readings

* Dates are compared as day numbers; certificate validity is computed with `addMonths`.
* The ISM Code itself (Annex I) and the ship-type scope of Art. 3 are documented, not modelled:
  the Code's Parts A and B are an international standard reproduced in the Annex.
* Arts. 1 to 7, 9, 11, 11a and 12 are completed in the last section (objective, definitions,
  scope, requirements, certification, derogation, penalties, delegated amendments of Annex II as
  inserted by Regulation 2019/1243, committee). The content of Parts A and B of the Code stays
  outside the model.
-/

namespace EuLaw.Transport.ISMCode

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 8(1): certificate validity -/

/-- Five years of validity, in months. -/
def validityMonths : Nat := 60

/-- The last day of validity of a certificate issued on a date. -/
def lastValidDay (issued : Date) : Date :=
  issued.addMonths validityMonths

/-- A certificate issued on 1 January 2026 is valid on 1 January 2031. -/
theorem valid_on_last_day :
    decide (⟨2031, 1, 1⟩ ≤ lastValidDay ⟨2026, 1, 1⟩) = true := by decide

/-- It is not valid the day after. -/
theorem invalid_after :
    decide (⟨2031, 1, 2⟩ ≤ lastValidDay ⟨2026, 1, 1⟩) = false := by decide

/-- An earlier check is valid. -/
theorem valid_earlier :
    decide (⟨2029, 6, 30⟩ ≤ lastValidDay ⟨2026, 1, 1⟩) = true := by decide

/-! ## Art. 10: reporting -/

/-- Art. 10(1): Member States report every two years. -/
def reportingCycleMonths : Nat := 24

/-- Art. 10(3): the Commission's consolidated report comes within six months. -/
def consolidatedReportMonths : Nat := 6

/-- The consolidated report period is shorter than the reporting cycle. -/
theorem consolidated_shorter : consolidatedReportMonths < reportingCycleMonths := by decide

/-- Four consolidated reports fit in one cycle exactly, the fifth does not. -/
theorem four_in_one_cycle : 4 * consolidatedReportMonths ≤ reportingCycleMonths := by decide
theorem five_over_one_cycle : reportingCycleMonths < 5 * consolidatedReportMonths := by decide

/-! ## Art. 13: repeal and old certificates -/

/-- Art. 13(1): the repeal is effective on 24 March 2006. -/
def repealDate : Date := ⟨2006, 3, 24⟩

/-- Art. 13(2): an old certificate is valid until it expires or is endorsed. -/
def stillValid (expired endorsed : Bool) : Bool :=
  !expired && !endorsed

/-- An unexpired, unendorsed certificate remains valid. -/
theorem remains_valid : stillValid false false = true := rfl

/-- Expiry ends it. -/
theorem expiry_ends : stillValid true false = false := rfl

/-- An endorsement ends it (the next validity starts from the endorsement). -/
theorem endorsement_ends : stillValid false true = false := rfl

/-! ## Art. 14: entry into force and application -/

/-- Art. 14: entry into force on the twentieth day following publication. -/
def entryOn (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- The offset lemma, for any publication date. -/
theorem entryOn_offset (publication : Date) : (entryOn publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 14: cargo and passenger ships not already covered apply from 24 March 2008. -/
def applicationDate : Date := ⟨2008, 3, 24⟩

/-- The application date is exactly two years after the repeal date. -/
theorem two_years_after_repeal : applicationDate = repealDate.addMonths 24 := by decide

/-- The repeal precedes the application date. -/
theorem repeal_before_application : repealDate < applicationDate := by decide

/-! ## Completion: Arts. 1 to 7, 9, 11, 11a and 12 -/

/-- Art. 1: compliance ensured through safety management systems (a) and their control by flag
and port States (b). -/
inductive Means where
  | safetyManagementSystems
  | flagAndPortStateControl
  deriving DecidableEq, Repr

/-- Art. 2(4), (7): a passenger ship carries more than 12 passengers (or is a passenger
submersible); any other ship is a cargo ship. -/
inductive ShipKind where
  | passenger
  | cargo
  | mobileOffshoreDrillingUnit
  deriving DecidableEq, Repr

def classify (passengers : Nat) (submersible : Bool) : ShipKind :=
  if 12 < passengers || submersible then .passenger else .cargo

theorem twelve_is_cargo : classify 12 false = .cargo := by decide
theorem thirteen_is_passenger : classify 13 false = .passenger := by decide

/-- Art. 2(5): crew and children under one year are not passengers. -/
def countsAsPassenger (crewOrEmployed : Bool) (ageMonths : Nat) : Bool :=
  !crewOrEmployed && decide (12 ≤ ageMonths)

/-- Art. 2(10): a regular service follows a published timetable or is recognisably systematic. -/
def isRegularService (timetable systematic : Bool) : Bool := timetable || systematic

/-- Art. 3(1), (2): the ship facts relevant to scope. -/
structure Ship where
  kind : ShipKind
  memberStateFlag : Bool
  internationalVoyages : Bool
  exclusivelyDomestic : Bool
  regularServiceToEUPort : Bool
  underMemberStateAuthority : Bool
  governmentNonCommercial : Bool
  nonMechanicalPrimitiveOrPleasure : Bool
  commerciallyCrewedOver12 : Bool
  fishing : Bool
  grossTonnage : Nat
  roroFerry : Bool
  classCOrDSeaArea : Bool
  deriving Repr

/-- Art. 3(1): the four in-scope situations. -/
def Ship.covered (s : Ship) : Bool :=
  match s.kind with
  | .mobileOffshoreDrillingUnit => s.underMemberStateAuthority
  | _ => (s.memberStateFlag && s.internationalVoyages) || s.exclusivelyDomestic ||
      s.regularServiceToEUPort

/-- Art. 3(2): the five exclusions. -/
def Ship.excluded (s : Ship) : Bool :=
  s.governmentNonCommercial ||
  (s.nonMechanicalPrimitiveOrPleasure && !s.commerciallyCrewedOver12) ||
  s.fishing ||
  ((s.kind == .cargo || s.kind == .mobileOffshoreDrillingUnit) && decide (s.grossTonnage < 500)) ||
  (s.kind == .passenger && !s.roroFerry && s.classCOrDSeaArea)

def Ship.inScope (s : Ship) : Bool := s.covered && !s.excluded

def smallCargo : Ship :=
  { kind := .cargo, memberStateFlag := true, internationalVoyages := true,
    exclusivelyDomestic := false, regularServiceToEUPort := false,
    underMemberStateAuthority := false, governmentNonCommercial := false,
    nonMechanicalPrimitiveOrPleasure := false, commerciallyCrewedOver12 := false,
    fishing := false, grossTonnage := 499, roroFerry := false, classCOrDSeaArea := false }

theorem gt499_out : smallCargo.inScope = false := by decide
theorem gt500_in : { smallCargo with grossTonnage := 500 }.inScope = true := by decide

/-- Art. 4, 5, 6: companies comply with Part A; States certify and verify under Part B. -/
inductive CodePart where
  | partA
  | partB
  deriving DecidableEq, Repr

def partFor (forStateCertification : Bool) : CodePart :=
  if forStateCertification then .partB else .partA

/-- Art. 7(1): derogation only from paragraphs 6, 7, 9, 11 and 12 of Part A, for ships exclusively
on domestic voyages, with equivalent measures. -/
def derogablePartAParagraphs : List Nat := [6, 7, 9, 11, 12]

def derogationPossible (exclusivelyDomestic equivalentMeasures : Bool) (para : Nat) : Bool :=
  exclusivelyDomestic && equivalentMeasures && derogablePartAParagraphs.contains para

theorem para8_not_derogable : derogationPossible true true 8 = false := by decide

/-- Art. 7(3)(b): the derogation may be rejected within six months of notification. -/
def rejectionWindowMonths : Nat := 6

def rejectionTimely (notified decided : Date) : Bool :=
  decide (decided ≤ notified.addMonths rejectionWindowMonths)

/-- Art. 9: penalties effective, proportionate and dissuasive. -/
structure Penalties where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  deriving Repr

def Penalties.compliant (p : Penalties) : Bool := p.effective && p.proportionate && p.dissuasive

/-- Art. 11(1): amendments to the ISM Code may be excluded under Art. 5 of Regulation 2099/2002;
Arts. 11(2) and 11a, as amended by Regulation 2019/1243: delegation to amend Annex II, five years
from 26 July 2019, report nine and opposition three months before the end, objection two months
extendable by two (checked against the amending text). -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2019, 7, 26⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

theorem delegation_end : delegation.firstEnd = some ⟨2024, 7, 26⟩ := by decide

/-- Art. 12(1): the Committee on Safe Seas and the Prevention of Pollution from Ships. -/
def committee : String := "COSS"

end EuLaw.Transport.ISMCode
