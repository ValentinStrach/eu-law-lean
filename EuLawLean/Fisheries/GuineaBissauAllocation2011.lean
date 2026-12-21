import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Guinea-Bissau Protocol: Regulation (EU) No 1385/2011

Source: Council Regulation (EU) No 1385/2011 of 14 November 2011 on the allocation of the
fishing opportunities under the Protocol agreed between the European Union and the
Republic of Guinea-Bissau setting out fishing opportunities and the financial
contribution provided for in the Fisheries Partnership Agreement between the two parties
currently in force, OJ L 344, 28.12.2011, p. 34, CELEX 32011R1385, ELI
<https://eur-lex.europa.eu/eli/reg/2011/1385/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32011R1385).

Checked figures and rules:
* Art. 1: the opportunities are allocated among the Member States:
  (a) shrimp fishing, in GRT: Spain 1421, Italy 1776, Greece 137, Portugal 1066,
  total 4400;
  (b) fin-fish and cephalopods, in GRT: Spain 3143, Italy 786, Greece 471, total 4400,
  proved exactly equal to the shrimp total;
  (c) tuna seiners and surface longliners: Spain 10 vessels, France 9, Portugal 4, total 23;
  (d) pole-and-line vessels: Spain 10 vessels, France 4, total 14.
  Per Member State: Spain 20 vessels, France 13, Portugal 4, 37 vessels in all.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008, and the deadline of Art. 10(1) is set at
  10 working days, modelled as two full working weeks, from a Monday proved to span
  fourteen calendar days.
* Art. 2: entry into force ON the day of its publication (28 December 2011), not the day
  after, and application with effect from 16 June 2011 (the expiry of the previous
  Protocol, recital 6), proved to precede publication by 195 days.

Assumptions:
* GRT and vessel counts are kept in separate tables so the units cannot be mixed.
* A Member State can be allocated in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure.
-/

namespace EuLaw.Fisheries.GuineaBissauAllocation2011

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the GRT categories -/

/-- The two GRT categories of Art. 1(1)(a) and (b). -/
inductive GrtCategory where
  | shrimp
  | finFish
  deriving DecidableEq, Repr

/-- One GRT line. -/
structure GrtRow where
  memberState : String
  category : GrtCategory
  grt : Nat
  deriving Repr

/-- Art. 1: the seven GRT lines. -/
def grtRows : List GrtRow :=
  [⟨"Spain", .shrimp, 1421⟩, ⟨"Italy", .shrimp, 1776⟩, ⟨"Greece", .shrimp, 137⟩,
    ⟨"Portugal", .shrimp, 1066⟩, ⟨"Spain", .finFish, 3143⟩, ⟨"Italy", .finFish, 786⟩,
    ⟨"Greece", .finFish, 471⟩]

/-- The GRT for a category. -/
def grtFor (cat : GrtCategory) : Nat :=
  ((grtRows.filter (fun r => r.category == cat)).map (·.grt)).foldl (· + ·) 0

/-- Art. 1(a): the shrimp lines total 4400 GRT (1421 + 1776 + 137 + 1066).
    -/
theorem shrimp_grt : grtFor .shrimp = 4400 := by decide

/-- Art. 1(b): the fin-fish and cephalopod lines total 4400 GRT (3143 + 786 + 471).
    -/
theorem finFish_grt : grtFor .finFish = 4400 := by decide

/-- Art. 1: the two GRT categories are exactly equal in total.
    -/
theorem grt_categories_equal : grtFor .shrimp = grtFor .finFish := by decide

/-- The GRT of one Member State in one category. -/
def allocatedGrt (cat : GrtCategory) (ms : String) : Nat :=
  ((grtRows.filter (fun r => r.category == cat && r.memberState == ms))
    |>.map (·.grt)).foldl (· + ·) 0

/-- Art. 1: Italy holds the largest shrimp allocation.
    -/
theorem italy_largest_shrimp :
    allocatedGrt .shrimp "Greece" < allocatedGrt .shrimp "Portugal" ∧
      allocatedGrt .shrimp "Portugal" < allocatedGrt .shrimp "Spain" ∧
      allocatedGrt .shrimp "Spain" < allocatedGrt .shrimp "Italy" := by
  decide

/-! ## Art. 1: the vessel categories -/

/-- The two vessel categories of Art. 1(1)(c) and (d). -/
inductive VesselCategory where
  | tunasAndLongliners
  | poleAndLine
  deriving DecidableEq, Repr

/-- One vessel line. -/
structure VesselRow where
  memberState : String
  category : VesselCategory
  vessels : Nat
  deriving Repr

/-- Art. 1: the five vessel lines. -/
def vesselRows : List VesselRow :=
  [⟨"Spain", .tunasAndLongliners, 10⟩, ⟨"France", .tunasAndLongliners, 9⟩,
    ⟨"Portugal", .tunasAndLongliners, 4⟩, ⟨"Spain", .poleAndLine, 10⟩,
    ⟨"France", .poleAndLine, 4⟩]

/-- The vessels for a category. -/
def vesselsFor (cat : VesselCategory) : Nat :=
  ((vesselRows.filter (fun r => r.category == cat)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1(c): the tuna seiner and longliner lines total 23 vessels (10 + 9 + 4).
    -/
theorem tuna_vessels : vesselsFor .tunasAndLongliners = 23 := by decide

/-- Art. 1(d): the pole-and-line lines total 14 vessels (10 + 4).
    -/
theorem pole_vessels : vesselsFor .poleAndLine = 14 := by decide

/-- Art. 1: 37 vessels in all.
    -/
theorem vessel_total : vesselsFor .tunasAndLongliners + vesselsFor .poleAndLine = 37 := by
  decide

/-- The total vessels for one Member State. -/
def stateVessels (ms : String) : Nat :=
  ((vesselRows.filter (fun r => r.memberState == ms)).map (·.vessels)).foldl (· + ·) 0

/-- Art. 1: Spain gets 20 vessels (10 + 10).
    -/
theorem spain_vessels : stateVessels "Spain" = 20 := by decide

/-- Art. 1: France gets 13 vessels (9 + 4).
    -/
theorem france_vessels : stateVessels "France" = 13 := by decide

/-- Art. 1: Portugal gets 4 vessels.
    -/
theorem portugal_vessels : stateVessels "Portugal" = 4 := by decide

/-- Art. 1: the three Member States' shares add up to the vessel total.
    -/
theorem vessels_add_up :
    stateVessels "Spain" + stateVessels "France" + stateVessels "Portugal" = 37 := by decide

/-! ## Art. 1(3): the deadline -/

/-- Art. 1(3): the deadline of Art. 10(1) of Regulation 1006/2008, in working days.
    -/
def authorisationDeadlineWorkingDays : Nat := 10

/-- Art. 1(3): 10 working days are two full working weeks.
    -/
theorem deadline_two_weeks : authorisationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(3): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Art. 1(3): other Member States may apply where the opportunities are not covered.
    -/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

/-- Art. 1(3): under-applied opportunities open the fallback.
    -/
theorem uncovered_allows : otherMemberStateMayApply false = true := rfl

/-- Art. 1(3): fully covered opportunities do not.
    -/
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 344, 28.12.2011, p. 34).
    -/
def published : Date := ⟨2011, 12, 28⟩

/-- Art. 2: entry into force on the day of publication (not the day after).
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself.
    -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 2: the Regulation entered into force on 28 December 2011.
    -/
theorem entered : entryOn published = published := entry_eq published

/-- Art. 2: the date of application, 16 June 2011.
    -/
def appliesFrom : Date := ⟨2011, 6, 16⟩

/-- Art. 2: application precedes publication: retroactive application.
    -/
theorem retroactive : appliesFrom < entryOn published := by decide

/-- Art. 2: 195 days between application and publication.
    -/
theorem days_between : published.toDays - appliesFrom.toDays = 195 := by decide

end EuLaw.Fisheries.GuineaBissauAllocation2011
