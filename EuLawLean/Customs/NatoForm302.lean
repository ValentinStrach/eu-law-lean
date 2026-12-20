import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Methods of using form 302:
Council Regulation (EEC) No 3648/91

Source: Council Regulation (EEC) No 3648/91 of 11 December 1991 laying down the methods of
using form 302 and repealing Regulation (EEC) No 3690/86 concerning the abolition, within
the framework of the TIR Convention, of customs formalities on exit from a Member State at
a frontier between two Member States and Regulation (EEC) No 4283/88 on the abolition of
certain exit formalities at internal Community frontiers, OJ L 348, 17.12.1991, p. 1, ELI
<http://data.europa.eu/eli/reg/1991/3648/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: Regulation 3690/86 is repealed.
* Art. 2(1): for transport under form 302 (NATO Status of Forces Convention, London,
  19 June 1951) the Community forms a single territory.
* Art. 2(2): where the goods pass through a third country, the controls apply at the two
  points of temporary exit and re-entry.
* Art. 2(3) and (4): recovery of duties by the Member State where the offence was
  committed, or where it was noted when the place is unknown, with reimbursement once the
  real place is determined.
* Art. 3: Regulation 4283/88 is repealed, but continues for the Community movement carnet
  until Regulation 2726/90 applies.
* Art: 4: entry into force on the third day following publication (17 December 1991, so
  20 December 1991), application from 1 January 1992.

Assumptions: amounts in cents. Not modelled: the detailed customs procedure of form 302.
-/

namespace EuLaw.Customs.NatoForm302

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The single territory (Art. 2(1) and (2)) -/

/-- A transport within the Community does not leave the customs territory, so no exit
    formalities arise at internal frontiers. -/
def leavesTerritory (passesThirdCountry : Bool) : Bool :=
  passesThirdCountry

/-- Within the Community, no. -/
theorem internal_no_leave : leavesTerritory false = false := rfl

/-- Through a third country, yes. -/
theorem third_country_leave : leavesTerritory true = true := rfl

/-- The controls through a third country apply at both the exit and the re-entry points. -/
def controlPoints : Nat := 2

/-- Two points. -/
theorem two_points : controlPoints = 2 := rfl

/-! ## Recovery of duties (Art. 2(3) and (4)) -/

/-- Who recovers the duties. -/
inductive Recovery where
  | byStateWhereCommitted
  | byStateWhereNoted
  deriving DecidableEq, Repr

/-- The rule: the State where the offence was committed, or where it was noted if unknown. -/
def recoveryRule (placeKnown : Bool) : Recovery :=
  if placeKnown then .byStateWhereCommitted else .byStateWhereNoted

/-- The known case. -/
theorem known_case : recoveryRule true = .byStateWhereCommitted := rfl

/-- The unknown case. -/
theorem unknown_case : recoveryRule false = .byStateWhereNoted := rfl

/-- The difference later levied by the State where the offence actually occurred. -/
def difference (originallyLevied due : Nat) : Nat :=
  due - originallyLevied

/-- No difference when the amounts are equal. -/
theorem no_difference (x : Nat) : difference x x = 0 :=
  Nat.sub_self x

/-- The difference makes up the due amount. -/
theorem difference_completes {a b : Nat} (h : a ≤ b) : a + difference a b = b := by
  unfold difference
  omega

/-! ## Repeals (Arts. 1 and 3) -/

/-- The repealed acts and the surviving carnet rule. -/
inductive Provision where
  | communityMovementCarnet
  | other4283
  | reg3690

/-- Whether a provision applies, given that Regulation 2726/90 has not yet applied. -/
def provisionApplies : Provision → Bool → Bool
  | .communityMovementCarnet, reg2726Applies => !reg2726Applies
  | .other4283, _ => false
  | .reg3690, _ => false

/-- The carnet rule still applies before Regulation 2726/90. -/
theorem carnet_before : provisionApplies .communityMovementCarnet false = true := rfl

/-- Not after. -/
theorem carnet_after : provisionApplies .communityMovementCarnet true = false := rfl

/-- The rest of 4283/88 is repealed. -/
theorem other_repealed : provisionApplies .other4283 false = false := rfl

/-- And 3690/86 too. -/
theorem reg3690_repealed : provisionApplies .reg3690 false = false := rfl

/-! ## Entry into force (Art. 4) -/

/-- Published on 17 December 1991 (OJ L 348). -/
def publishedOn : Date := ⟨1991, 12, 17⟩

/-- Art. 4: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 20 December 1991. -/
theorem inForceOn_eq : inForceOn = ⟨1991, 12, 20⟩ := by decide

/-- Art. 4: application from 1 January 1992. -/
def appliesFrom : Date := ⟨1992, 1, 1⟩

/-- The application follows the entry into force, so no retroactive effect. -/
theorem entry_before_application : inForceOn.toDays < appliesFrom.toDays := by decide

/-- Twelve days after. -/
theorem twelve_days : appliesFrom.toDays - inForceOn.toDays = 12 := by decide

end EuLaw.Customs.NatoForm302
