import EuLawLean.Institutions.OfficialJournal

/-!
# Council regulations concluding international agreements

Each regulation supplies its own instrument type, commencement rule and presidential
mandate. Dates refer to the regulation itself. Entry into force of the international
instrument depends on separate conditions in that instrument.
-/

namespace EuLaw.Trade.Conclusion

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Legal force of a step assigned to the Council President by an approval regulation. -/
inductive Mandate where
  | required | authorised
  deriving DecidableEq, Repr

/-- The approved instrument and the Council President's role in binding the Community.
    The instrument and action types are specific to the regulation. -/
structure Regulation (Instrument Action : Type) where
  publication : Date
  commencement : Option EntryIntoForceRule
  approved : Instrument
  action : Action
  mandate : Mandate

namespace Regulation

variable {Instrument Action : Type} (r : Regulation Instrument Action)

/-- Use the stated commencement clause or the general publication rule. -/
def effective : Date := entryIntoForce r.publication r.commencement

/-- Art. 1 of the respective regulation: approval takes effect for the specified instrument. -/
def approves [DecidableEq Instrument] (target : Instrument) (day : Date) : Bool :=
  decide (r.approved = target) && decide (r.effective ≤ day)

/-- Art. 2 of the respective regulation: the Council President may rely on the mandate
    only for the specified act on behalf of the Community. -/
def presidentialMandate [DecidableEq Instrument] [DecidableEq Action]
    (target : Instrument) (day : Date) (action : Action) : Option Mandate :=
  if r.approves target day && decide (r.action = action) then some r.mandate else none

/-- Arts. 1 and 2: the Council President cannot rely on the regulation before it takes effect. -/
theorem no_early_mandate [DecidableEq Instrument] [DecidableEq Action] (i : Instrument)
    (day : Date) (h : day < r.effective) (a : Action) :
    r.presidentialMandate i day a = none := by
  have hn : ¬ r.effective ≤ day := Nat.not_le_of_lt h
  simp [presidentialMandate, approves, hn]

/-- Arts. 1 and 2: approval of one instrument cannot confer a mandate for another. -/
theorem no_cross_mandate [DecidableEq Instrument] [DecidableEq Action] (i : Instrument)
    (h : r.approved ≠ i) (day : Date) (a : Action) :
    r.presidentialMandate i day a = none := by
  simp [presidentialMandate, approves, h]

end Regulation
end EuLaw.Trade.Conclusion
