import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Provisional application of the International Science and Technology Centre
Agreement: Council Regulation (EC) No 500/94

Source: Council Regulation (EC) No 500/94 of 21 February 1994 concerning the conclusion,
on behalf of the European Community, of the Protocol on the provisional application of the
Agreement establishing an International Science and Technology Center, OJ L 64, 8.3.1994,
p. 1, ELI <http://data.europa.eu/eli/reg/1994/500/oj>, original text (never consolidated),
retrieved from CELLAR. Sibling of Regulation 3955/92, which concluded the Agreement itself.

Checked figures and rules:
* Art. 1: the Protocol on the provisional application is approved; its text is attached.
* Art. 2: the President of the Council gives the notification provided for in Art. I of
  the Protocol (where the Agreement's own notification clause was Art. XVIII).
* Art. 3: Arts. 3 and 4 of Regulation 3955/92 apply, on the Governing Board
  representation (two members, the Presidency and the Commission) and on the legal
  personality of the Centre.
* Art. 4: entry into force on the third day following publication (OJ of 8 March 1994,
  so 11 March 1994).

Assumptions: none. Not modelled: the attached Protocol text.
-/

namespace EuLaw.Trade.IstcProvisional

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Provisional application (Art. 1) -/

/-- Art. 1: the Protocol applies provisionally what the Agreement provides, pending the
    latter's entry into force. -/
def provisionalApplies (agreementInForce : Bool) : Bool := !agreementInForce

/-- Art. 1: while the Agreement is not in force, the Protocol applies. -/
theorem provisional_before : provisionalApplies false = true := rfl

/-- Art. 1: once it is in force, the provisional application is over. -/
theorem provisional_after : provisionalApplies true = false := rfl

/-! ## Notification (Art. 2) -/

/-- Art. 2: the notification clause of the Protocol, Art. I. -/
def notificationClause : String := "Art. I of the Protocol"

/-- Art. 2: not the notification clause of the Agreement, Art. XVIII. -/
theorem distinct_from_agreement : notificationClause ≠ "Art. XVIII of the Agreement" := by
  decide

/-! ## Reused provisions (Art. 3) -/

/-- Art. 3: the articles of Regulation 3955/92 reapplied. -/
def reusedArticles : List String := ["Art. 3", "Art. 4"]

/-- Art. 3: two articles. -/
theorem reused_count : reusedArticles.length = 2 := rfl

/-- Art. 3: the Governing Board has two Community members, the Presidency and the
    Commission. -/
def boardMembers : Nat := 2

/-- Art. 3: as under Regulation 3955/92. -/
theorem same_board : boardMembers = 2 := rfl

/-- Art. 3: the Centre's legal personality gives it the three capacities. -/
def centreCapacities : List String :=
  ["contract", "acquire or dispose of property", "be a party to legal proceedings"]

/-- Art. 3: three capacities. -/
theorem capacities_count : centreCapacities.length = 3 := rfl

/-! ## Entry into force (Art. 4) -/

/-- Art. 4: publication in the Official Journal on 8 March 1994. -/
def published : Date := ⟨1994, 3, 8⟩

/-- Art. 4: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 4: the Regulation entered into force on 11 March 1994. -/
theorem entry_eq : entryDate = ⟨1994, 3, 11⟩ := by decide

/-- Art. 4: entry into force is three days after publication. -/
theorem three_days : entryDate.toDays = published.toDays + 3 := by decide

end EuLaw.Trade.IstcProvisional
