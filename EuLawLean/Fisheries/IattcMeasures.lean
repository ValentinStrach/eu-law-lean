import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# IATTC conservation and management measures: Regulation (EU) 2021/56

Source: Regulation (EU) 2021/56 of the European Parliament and of the Council of 20 January
2021 laying down management, conservation and control measures applicable in the
Inter-American Tropical Tuna Convention area and amending Council Regulation (EC) No 520/2007,
OJ L 24, 26.1.2021, p. 1, CELEX 32021R0056, ELI
<https://eur-lex.europa.eu/eli/reg/2021/56/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32021R0056).

Checked figures and rules:
* Art. 1 and Art. 2: the measures for the IATTC species in the Convention area and their
  application to Union fishing vessels.
* Art. 3: the definitions (IATTC species, purse seine, tropical tunas, data buoys, FAD,
  interaction, ...).
* Art. 4: the purse seine closure periods for tropical tunas, with the Member States'
  information by 15 June.
* Art. 5: no interaction with data buoys.
* Art. 6: FADs activated exclusively on board Union purse seine vessels.
* Art. 7: all transhipments of IATTC species in port.
* Arts. 8 to 14: the prohibitions to retain, tranship, land, store, sell or offer for sale the oceanic whitetip sharks, mobulid rays and silky sharks; the no-set rule with a live whale shark; the safe release of sharks; no shark lines for longliners; the data on silky and hammerhead sharks.
* Art. 15: seabird mitigation for longliners using hydraulic, mechanical or electrical systems, fishing north of 23°N and south of 30°S.
* Art. 16: the prompt release of sea turtles.
* Art. 17: dolphins only under a Dolphin Mortality Limit.
* Art. 18: scientific observers covering at least 5 % of the fishing effort of longline vessels.
* Art. 19 to Art. 24: observers' safety, the Regional Vessel Register, sealed wells, data, the bigeye tuna statistical document and the overlap area.
* Art. 25: the national report by 15 June each year for the preceding year.
* Art. 26 and Art. 27: alleged non-compliance and confidentiality.
* Arts. 28 and 29: delegated acts, with the two-month objection extended by two.
* Art. 30: deletion of parts of Regulation 520/2007.
* Art. 31: entry into force on the twentieth day following publication (OJ of 26 January
  2021, so 15 February 2021).

Assumptions:
- The species prohibitions are Booleans.
- Latitudes are whole degrees in a hemisphere.
- The percentages are in basis points.
- Dates are calendar days.

Not modelled: the details of the closure periods and the FAD management rules.
-/

namespace EuLaw.Fisheries.IattcMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 5 to 7: buoys, FADs and transhipment -/

/-- Art. 5(1): no interaction with data buoys. -/
def buoyInteractionAllowed : Bool := false

/-- No interaction is allowed. -/
theorem no_buoy_interaction : buoyInteractionAllowed = false := rfl

/-- Art. 6(1): FADs are activated only on board a purse seiner. -/
def fadActivated (onBoardPurseSeiner : Bool) : Bool := onBoardPurseSeiner

/-- Otherwise, not. -/
theorem fad_needs_vessel : fadActivated false = false := rfl

/-- Art. 7: transhipments take place in port. -/
def transhipmentAllowed (inPort : Bool) : Bool := inPort

/-- Not at sea. -/
theorem not_at_sea : transhipmentAllowed false = false := rfl

/-! ## Arts. 8 to 14: protected species -/

/-- The prohibited actions of Arts. 8 to 10 (retain, tranship, land, store, sell). -/
def prohibitedActions : List String := ["retain", "tranship", "land", "store", "sell"]

/-- Five prohibited actions. -/
theorem prohibited_count : prohibitedActions.length = 5 := rfl

/-- A protected species may not be retained. -/
def mayRetain (protectedSpecies : Bool) : Bool := !protectedSpecies

/-- The oceanic whitetip shark is protected. -/
theorem whitetip_not_retained : mayRetain true = false := rfl

/-- Art. 11: no purse seine set on a school associated with a live whale shark sighted beforehand. -/
def setAllowed (whaleSharkSighted : Bool) : Bool := !whaleSharkSighted

/-- The set is refused when the whale shark was sighted. -/
theorem no_set_with_whale_shark : setAllowed true = false := rfl

/-- Art. 13: longliners do not use shark lines. -/
def sharkLinesAllowed (longliner : Bool) : Bool := !longliner

/-- The longliner may not use them. -/
theorem longliner_no_shark_lines : sharkLinesAllowed true = false := rfl

/-- Art. 12: sharks are released unharmed. -/
def released (releasedPromptly : Bool) : Bool := releasedPromptly

/-! ## Art. 15: seabirds -/

/-- The hemisphere of a latitude. -/
inductive Hemisphere where
  | north
  | south
  deriving DecidableEq, Repr

/-- Art. 15(1): the seabird mitigation area is north of 23 degrees north and south of
    30 degrees south. -/
def inSeabirdArea : Hemisphere → Nat → Bool
  | .north, degrees => decide (23 ≤ degrees)
  | .south, degrees => decide (30 ≤ degrees)

/-- 23 degrees north is inside. -/
theorem north_23 : inSeabirdArea .north 23 = true := rfl

/-- 22 degrees north is outside. -/
theorem north_22 : inSeabirdArea .north 22 = false := rfl

/-- 30 degrees south is inside. -/
theorem south_30 : inSeabirdArea .south 30 = true := rfl

/-- 29 degrees south is outside. -/
theorem south_29 : inSeabirdArea .south 29 = false := rfl

/-! ## Arts. 16 to 18: turtles, dolphins, observers -/

/-- Art. 16(1): turtles are promptly released. -/
def turtleReleased (promptly : Bool) : Bool := promptly

/-- Art. 17(1): dolphins only with a Dolphin Mortality Limit. -/
def dolphinFishingAllowed (hasDml : Bool) : Bool := hasDml

/-- Without a DML, not. -/
theorem dolphins_need_dml : dolphinFishingAllowed false = false := rfl

/-- Art. 18(1): observers cover at least 5 % of the effort, in basis points. -/
def coverageOk (coverageBp : Nat) : Bool := decide (500 ≤ coverageBp)

/-- At 5 %, covered. -/
theorem coverage_500 : coverageOk 500 = true := rfl

/-- At 4,99 %, not. -/
theorem coverage_499 : coverageOk 499 = false := rfl

/-! ## Arts. 24 to 31: overlap, reports, delegation, entry into force -/

/-- Art. 24(1): a vessel listed exclusively in the IATTC register applies the IATTC measures
    in the overlap area. -/
def iattcMeasuresApply (exclusivelyIattc : Bool) : Bool := exclusivelyIattc

/-- Art. 25(1): the national report is due on 15 June. -/
def reportDeadline (year : Nat) : Date := ⟨year, 6, 15⟩

/-- Art. 26(1): a suspected non-compliance is investigated. -/
def investigated (suspected : Bool) : Bool := suspected

/-- Art. 27: confidentiality is ensured. -/
def confidential (ensured : Bool) : Bool := ensured

/-- Art. 29(4): the objection period is two months, extended by two. -/
def extendedObjection : Nat := 4

/-- The extended period is twice two months. -/
theorem doubled : extendedObjection = 2 * 2 := rfl

/-- Art. 31: entry into force on the twentieth day after publication. -/
def published : Date := ⟨2021, 1, 26⟩

/-- The date of entry into force. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Twenty days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Entry into force on 15 February 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 2, 15⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Fisheries.IattcMeasures
