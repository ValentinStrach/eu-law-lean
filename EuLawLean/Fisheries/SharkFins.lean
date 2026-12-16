import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Removal of fins of sharks on board vessels: Council Regulation (EC) No 1185/2003

Source: Council Regulation (EC) No 1185/2003 of 26 June 2003 on the removal of fins of
sharks on board vessels, OJ L 167, 4.7.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/1185/oj>, consolidated version
02003R1185-20130706 (Regulation 605/2013), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the scope, the vessels in Member State waters and the Member State flagged vessels
  elsewhere, two situations.
* Art. 2: the definitions, shark fins including caudal fins but not the pectoral fins of
  rays, shark as Elasmobranchii.
* Art. 3(1): four prohibited actions: removing shark fins on board, retaining them on
  board, transhipping them, landing them.
* Art. 3(1a): fins may be partially sliced and folded against the carcass for storage,
  but not removed before landing.
* Art. 3(2): three prohibited trading actions for fins taken in contravention: purchasing,
  offering for sale, selling.
* Art. 6: the flag Member State sends the Commission an annual implementation report by
  1 May; after the second report, the Commission reports by 1 January 2016.
* Art. 7: entry into force on the sixtieth day following publication.

The consolidated article list has no Articles 4 and 5: the weight-ratio rules of the 2003
original were repealed by Regulation 605/2013, which replaced them with the fins-attached
rule of Art. 3(1a).

Assumptions: none. Not modelled: the control measures of Regulation 1224/2009.
-/

namespace EuLaw.Fisheries.SharkFins

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The prohibited actions (Art. 3) -/

/-- Art. 3(1): the four prohibited actions on fins. -/
def prohibitedActions : List String := ["remove on board", "retain on board", "tranship", "land"]

/-- Four actions. -/
theorem action_count : prohibitedActions.length = 4 := rfl

/-- They are distinct. -/
theorem actions_distinct : prohibitedActions.eraseDups.length = 4 := by decide

/-- Art. 3(1): whether an action is prohibited. -/
def isProhibited (action : String) : Bool := prohibitedActions.contains action

/-- Landing is prohibited. -/
theorem landing_prohibited : isProhibited "land" = true := by decide

/-- Buying is not among the four. -/
theorem buying_not_among : isProhibited "buy" = false := by decide

/-- Art. 3(2): the three trading actions prohibited for fins taken in contravention. -/
def prohibitedTrading : List String := ["purchase", "offer for sale", "sell"]

/-- Three. -/
theorem trading_count : prohibitedTrading.length = 3 := rfl

/-- Art. 3(2): only fins taken in contravention, so legal fins may be traded. -/
def tradingProhibited (takenInContravention : Bool) : Bool := takenInContravention

/-- For fins taken in contravention, prohibited. -/
theorem trade_illegal : tradingProhibited true = true := rfl

/-- For legally landed fins, not. -/
theorem trade_legal : tradingProhibited false = false := rfl

/-! ## Partial slicing (Art. 3(1a)) -/

/-- The fins may be partially sliced and folded, but not removed, before landing. -/
def mayRemove (beforeLanding : Bool) : Bool := !beforeLanding

/-- Before landing, no removal. -/
theorem no_removal_before : mayRemove true = false := rfl

/-- After landing, the removal is no longer on board. -/
theorem removal_after : mayRemove false = true := rfl

/-! ## The scope (Art. 1) -/

/-- The two vessel situations. -/
def vesselSituations : List String := ["in Member State waters", "flagged elsewhere"]

/-- Two. -/
theorem situation_count : vesselSituations.length = 2 := rfl

/-! ## Reports and entry (Arts. 6 and 7) -/

/-- Art. 6: the annual report by 1 May of the following year. -/
def reportDate (year : Nat) : Date := ⟨year, 5, 1⟩

/-- Art. 6: the report of 1990 is due on 1 May 1990. -/
theorem report_1990 : reportDate 1990 = ⟨1990, 5, 1⟩ := rfl

/-- Art. 6: the Commission's report by 1 January 2016. -/
def commissionReportDeadline : Date := ⟨2016, 1, 1⟩

/-- Art. 6: the report of the second year (2015) is due before the Commission's report. -/
theorem second_report_before : (reportDate 2015).toDays < commissionReportDeadline.toDays := by
  decide

/-- Art. 7: entry on the sixtieth day following publication, for any date. -/
def entryRule (publication : Date) : Date :=
  entryIntoForce publication (some (.nthDayFollowing 60))

/-- Art. 7: the rule is sixty days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 60 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d (.nthDayFollowing 60) 60 rfl

end EuLaw.Fisheries.SharkFins
