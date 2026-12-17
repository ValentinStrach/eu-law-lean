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

/-! ## Arts. 8 to 10, 14, 20 to 23 and 28 -/

/-- Protected species with a full retention ban (Arts. 8(1), 9(1)) and the purse-seine silky shark ban (Art. 10(1)). -/
inductive Species where
  | oceanicWhitetip
  | mobulidRay
  | silkyShark
  | hammerhead
  | other
  deriving DecidableEq, Repr

inductive Gear where
  | purseSeine
  | longline
  | other
  deriving DecidableEq, Repr

/-- Arts. 8(1), 9(1), 10(1): retention, transhipment, landing, storage and sale prohibited. -/
def retentionProhibited : Species → Gear → Bool
  | .oceanicWhitetip, _ => true
  | .mobulidRay, _ => true
  | .silkyShark, .purseSeine => true
  | _, _ => false

theorem silky_longline_retainable : retentionProhibited .silkyShark .longline = false := rfl

/-- Arts. 9(2), 10(2): a frozen unintended catch is surrendered whole and never sold; it may be
donated for domestic human consumption. -/
def maySell (surrendered : Bool) : Bool := !surrendered

/-- Arts. 8(3), 9(4), 14(2): observers record numbers and status. -/
inductive Status where
  | dead
  | alive
  deriving DecidableEq, Repr

/-- Art. 10(3): longline silky shark bycatch at most 20 % of the trip's catch by weight
(cross-multiplied). -/
def silkyBycatchOk (silkyKg totalKg : Nat) : Bool := decide (silkyKg * 100 ≤ 20 * totalKg)

theorem twenty_percent_boundary : silkyBycatchOk 20 100 = true ∧ silkyBycatchOk 21 100 = false := by
  decide

/-- Art. 10(4): no fishing in IATTC-identified pupping areas. -/
def mayFishIn (puppingArea : Bool) : Bool := !puppingArea

/-- Art. 14(1): silky and hammerhead catch data to the Commission by 31 March each year. -/
def sharkDataDeadline (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 20(1): the sixteen items for the Regional Vessel Register, points (a) to (p). -/
def registerItemCount : Nat := 16

/-- Art. 20(3)(b): grounds for deletion from the record. -/
inductive Deletion where
  | relinquishedOrNotRenewed
  | authorisationWithdrawn
  | flagLost
  | scrappedDecommissionedLost
  | other
  deriving DecidableEq, Repr

/-- Art. 20(4): active vessels of the previous year notified by 30 May. -/
def activeVesselsDeadline (year : Nat) : Date := ⟨year, 5, 30⟩

/-- Art. 21: a sealed well is tamper-proof, isolated, inspected, needs an AIDCP observer and is
opened only in emergency with the observer present. -/
def mayOpenSealedWell (emergency observerPresent atSea : Bool) : Bool :=
  emergency && (!atSea || observerPresent)

theorem no_open_without_emergency (o a : Bool) : mayOpenSealedWell false o a = false := rfl

/-- Art. 22(3): aggregated data by 31 May of the following year, forwarded by 30 June. -/
def aggregatedDataDeadline (dataYear : Nat) : Date := ⟨dataYear + 1, 5, 31⟩

def forwardDeadline (dataYear : Nat) : Date := ⟨dataYear + 1, 6, 30⟩

theorem forward_after_submission : aggregatedDataDeadline 2025 < forwardDeadline 2025 := by
  decide

/-- Art. 23(1): imported bigeye tuna needs the statistical document, except purse-seine and
bait-boat catches destined principally for canneries. -/
def needsStatisticalDocument (purseSeineOrBaitBoat forCanneries : Bool) : Bool :=
  !(purseSeineOrBaitBoat && forCanneries)

/-- Art. 23(3): trade data for July to December by 1 April, for January to June by 1 October. -/
def tradeDataDeadline (secondHalfOfPreviousYear : Bool) (year : Nat) : Date :=
  if secondHalfOfPreviousYear then ⟨year, 4, 1⟩ else ⟨year, 10, 1⟩

/-- Art. 23(7): transhipped tunas, tuna-like species and sharks carry the declaration until first sale. -/
def declarationRequired (transhipped firstSaleDone : Bool) : Bool := transhipped && !firstSaleDone

/-- Art. 28(1): fifteen subjects, points (a) to (o), open to delegated amendment, strictly
limited to implementing IATTC measures (Art. 28(2)). -/
def delegatedSubjects : Nat := 15

end EuLaw.Fisheries.IattcMeasures
