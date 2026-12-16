import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The International Science and Technology Centre: Council Regulation (EEC)
No 3955/92

Source: Council Regulation (EEC) No 3955/92 of 21 December 1992 concerning the conclusion
on behalf of the European Economic Community of an Agreement establishing an International
Science and Technology Centre, OJ L 409, 31.12.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/3955/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the Agreement between the United States of America, Japan and the Russian
  Federation and, acting as one Party, the European Atomic Energy Community and the
  European Economic Community, with the Community Declaration relating to Art. I, is
  approved. Four Board-level parties, the European one made of two Communities.
* Art. 2: the President of the Council gives the notification provided for in Art. XVIII
  of the Agreement.
* Art. 3(1): the Community is represented on the Governing Board by the Presidency of the
  Council and by the Commission, each appointing one Board member: two members.
* Art. 3(3): two groups of matters. The Council determines the position and the Presidency
  expresses it for Art. III(v), Art. V and Art. XIII (three provisions); the Council
  determines and the Commission expresses it for Art. IV B(i) and (v) and Art. IV E (two
  provisions).
* Art. 3(4): the Council acts by qualified majority.
* Art. 4: the Centre has legal personality with three listed capacities: contracting,
  owning property, being a party to proceedings.
* Art. 5: entry into force on the third day following publication (OJ of
  31 December 1992, so 3 January 1993).

Assumptions: none. Not modelled: the attached Agreement and Declaration texts.
-/

namespace EuLaw.Trade.IstcAgreement

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Parties (Art. 1) -/

/-- Art. 1: the parties at the Board: the United States, Japan, Russia and the European one. -/
def parties : List String := ["United States", "Japan", "Russian Federation", "European Party"]

/-- Art. 1: four parties. -/
theorem party_count : parties.length = 4 := rfl

/-- Art. 1: the European Party acting as one comprises two Communities, Euratom and the
    EEC. -/
def europeanPartyMembers : List String := ["Euratom", "EEC"]

/-- Art. 1: two Communities in one party. -/
theorem european_members : europeanPartyMembers.length = 2 := rfl

/-- Art. 1: the approved texts: the Agreement and the Declaration.
    -/
def approvedTexts : List String := ["Agreement", "Community Declaration on Art. I"]

/-- Art. 1: two texts. -/
theorem approved_count : approvedTexts.length = 2 := rfl

/-! ## Representation (Art. 3) -/

/-- Art. 3(1): the Board members appointed by the Presidency and the Commission. -/
def boardAppointers : List String := ["Presidency of the Council", "Commission"]

/-- Art. 3(1): two appointers, one member each. -/
theorem board_members : boardAppointers.length = 2 := rfl

/-- Art. 3(3): who expresses the Communities' position, by group of matters. -/
inductive Expresser where
  /-- The Presidency, as a general rule. -/
  | presidency
  /-- The Commission, as a general rule. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 3(3): the provision groups and their expresser. -/
def matterGroups : List (List String × Expresser) :=
  [(["III(v)", "V", "XIII"], .presidency), (["IV B(i)", "IV B(v)", "IV E"], .commission)]

/-- Art. 3(3): two groups of matters. -/
theorem group_count : matterGroups.length = 2 := rfl

/-- Art. 3(3): the first group, three provisions expressed by the Presidency. -/
theorem presidency_group : matterGroups[0]? = some (["III(v)", "V", "XIII"], .presidency) := by
  decide

/-- Art. 3(3): the second group, expressed by the Commission. -/
theorem commission_group : (matterGroups[1]?).map (·.2) = some .commission := by decide

/-- Art. 3(4): the Council determines the position by qualified majority. -/
def councilMajority : String := "qualified majority"

/-! ## The Centre (Art. 4) -/

/-- Art. 4: the three listed capacities of the Centre. -/
def capacities : List String :=
  ["contract", "acquire or dispose of property", "be a party to legal proceedings"]

/-- Art. 4: three capacities. -/
theorem capacity_count : capacities.length = 3 := rfl

/-- Art. 4: the legal personality allows contracting. -/
theorem may_contract : capacities.contains "contract" = true := by decide

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: publication in the Official Journal on 31 December 1992. -/
def published : Date := ⟨1992, 12, 31⟩

/-- Art. 5: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 5: the Regulation entered into force on 3 January 1993, the first days of the new year. -/
theorem entry_eq : entryDate = ⟨1993, 1, 3⟩ := by decide

end EuLaw.Trade.IstcAgreement
