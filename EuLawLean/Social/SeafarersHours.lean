import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Enforcement of seafarers' hours of work at EU ports: Directive 1999/95/EC

Source: Directive 1999/95/EC of the European Parliament and of the Council of
13 December 1999 concerning the enforcement of provisions in respect of seafarers' hours
of work on board ships calling at Community ports, OJ L 14, 20.1.2000, p. 29, ELI
<http://data.europa.eu/eli/dir/1999/95/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1(1): a mechanism for the verification and enforcement of compliance by ships
  calling at Member State ports with Directive 1999/63/EC (ILO Convention 180 on
  seafarers' hours of work and rest).
* Art. 1(2): ships not registered in the territory or not flying the flag of a Member
  State must comply with clauses 1 to 12 of the Agreement annexed to Directive 1999/63/EC.
* Art. 2(a): fishing vessels are excluded from the definition of ship.
* Art. 3: on a non-manifestly-unfounded complaint or evidence of non-conformity, a
  report is addressed to the government of the flag State.
* Art. 5: conditions clearly hazardous to seafarers' health or safety are rectified, with
  a possible prohibition on leaving the port until rectified or the seafarers rested;
  watchkeeping personnel unduly fatigued keep the ship in port.
* Art. 6: the follow-up to a prohibition informs the master, the owner or operator, the
  flag State, and the port State or the Commission.
* Art. 7: a right of appeal against the detention decision.
* Art. 8: administrative cooperation.
* Art. 9: the "no more favourable treatment" clause: a ship of a State that has not
  signed ILO Convention 180 is treated no more favourably than an EU ship.
* Art. 10: transposition not later than 30 June 2002.
* Art. 11: for ships of non-Member States, application only from the entry into force of
  ILO Convention 180 and of the Protocol to ILO Convention 147.
* Art. 12: entry into force on the day of publication (20 January 2000).
* Art. 13: addressees.

Assumptions: none. Not modelled: the detailed inspection procedure of Art. 4 beyond its
outcome.
-/

namespace EuLaw.Social.SeafarersHours

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Clauses and enforceability (Arts. 1 and 2) -/

/-- Art. 1(2): the number of clauses of the annexed Agreement enforced on all ships,
    clauses 1 to 12. -/
def enforcedClauses : Nat := 12

/-- Art. 1(2): whether a clause is among those enforced on non-EU ships. -/
def inEnforcedRange (clause : Nat) : Bool := decide (1 ≤ clause ∧ clause ≤ 12)

/-- Art. 1(2): clause 12 is enforced. -/
theorem clause_12 : inEnforcedRange 12 = true := by decide

/-- Art. 1(2): clause 13 is not. -/
theorem clause_13 : inEnforcedRange 13 = false := by decide

/-- Art. 1(2): clause 0 is not. -/
theorem clause_0 : inEnforcedRange 0 = false := by decide

/-- Art. 1: a requirement is enforceable on a ship: always for an EU-flag ship, only
    for the 1999/63 Agreement clauses otherwise. -/
def enforceable (requirementOfILO180 : Bool) (flagEU : Bool) : Bool :=
  flagEU || requirementOfILO180

/-- The EU-specific requirements of 1999/63 are enforced only on EU-flag ships. -/
theorem eu_only_requirement (f : Bool) : enforceable false f = f := by
  cases f <;> rfl

/-- The ILO 180 requirements are enforced on every ship. -/
theorem ilo_requirement_any (f : Bool) : enforceable true f = true := by
  cases f <;> rfl

/-- Art. 2(a): fishing vessels are excluded from the scope. -/
def covered (fishingVessel : Bool) : Bool := !fishingVessel

/-- Art. 2(a): a fishing vessel is not covered. -/
theorem not_fishing : covered true = false := rfl

/-- Art. 2(a): a merchant ship is covered. -/
theorem merchant_covered : covered false = true := rfl

/-! ## Detention (Art. 5) -/

/-- Art. 5: the ship may leave once the deficiencies are rectified or the seafarers rested. -/
def mayLeave (rectified rested : Bool) : Bool := rectified || rested

/-- Art. 5: rectification allows leaving. -/
theorem leave_on_rectification : mayLeave true false = true := rfl

/-- Art. 5: rest allows leaving. -/
theorem leave_on_rest : mayLeave false true = true := rfl

/-- Art. 5: neither means the ship stays. -/
theorem stay_without_both : mayLeave false false = false := rfl

/-- Art. 5(2): unduly fatigued watchkeeping keeps the ship in port. -/
def watchkeeperFatigue (undulyFatigued : Bool) : Bool := undulyFatigued

/-- Art. 5(2): fatigued watchkeepers prevent leaving. -/
theorem fatigue_holds_ship : watchkeeperFatigue true = true := rfl

/-- Art. 3: a report to the flag government is prepared on a non-manifestly-unfounded
    complaint or on evidence of non-conformity. -/
def reportPrepared (complaintNotUnfounded evidence : Bool) : Bool :=
  complaintNotUnfounded || evidence

/-- Art. 3: on evidence alone, the report is prepared. -/
theorem report_on_evidence : reportPrepared false true = true := rfl

/-- Art. 3: without either, no report. -/
theorem no_report_without_ground : reportPrepared false false = false := rfl

/-! ## Follow-up and appeal (Arts. 6 and 7) -/

/-- Art. 9: the no-more-favourable-treatment comparison, the foreign measure at least
    equal to the EU one. -/
def notWeaker (foreignMeasure euMeasure : Nat) : Bool := decide (euMeasure ≤ foreignMeasure)

/-- Art. 9: an equal treatment satisfies the clause. -/
theorem equal_treatment : notWeaker 3 3 = true := by decide

/-- Art. 9: a weaker measure for a non-signatory ship does not. -/
theorem weaker_not_allowed : notWeaker 2 3 = false := by decide

/-- Art. 6: the parties informed of a prohibition. -/
def informedOnProhibition : List String :=
  ["master", "owner or operator", "flag State", "port State or Commission"]

/-- Art. 6: four parties. -/
theorem informed_count : informedOnProhibition.length = 4 := rfl

/-- Art. 7: an appeal is available against a detention. -/
def appealAvailable (detained : Bool) : Bool := detained

/-- Art. 7: a detention may be appealed. -/
theorem appeal_on_detention : appealAvailable true = true := rfl

/-! ## Non-Member-State ships (Art. 11) -/

/-- Art. 11: application to non-EU ships requires both ILO Convention 180 and the
    Protocol to ILO Convention 147 to be in force. -/
def appliesToNonEU (ilo180InForce proto147InForce : Bool) : Bool :=
  ilo180InForce && proto147InForce

/-- Art. 11: a ship of a non-Member State is not covered while either instrument is
    missing. -/
theorem non_eu_needs_both (a : Bool) : appliesToNonEU a false = false := by
  cases a <;> rfl

/-- Art. 11: with both in force, covered. -/
theorem non_eu_covered : appliesToNonEU true true = true := rfl

/-! ## Transposition and entry into force (Arts. 10 and 12) -/

/-- Art. 10(1): transposition not later than 30 June 2002. -/
def transpositionDeadline : Date := ⟨2002, 6, 30⟩

/-- Art. 10(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 10(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨2002, 6, 30⟩ = true := by decide

/-- Art. 10(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨2002, 7, 1⟩ = false := by decide

/-- Art. 12: publication in the Official Journal on 20 January 2000. -/
def published : Date := ⟨2000, 1, 20⟩

/-- Art. 12: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 12: entry into force coincides with publication. -/
theorem entry_eq : entryDate = published := by decide

end EuLaw.Social.SeafarersHours
