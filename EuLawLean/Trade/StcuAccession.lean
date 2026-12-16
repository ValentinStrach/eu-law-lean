import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Accession to the Science and Technology Centre in Ukraine: Council Regulation
(EC) No 1766/98

Source: Council Regulation (EC) No 1766/98 of 30 July 1998 concerning the accession by the
European Community and the European Atomic Energy Community, acting as one party, to the
Agreement to establish a science and technology centre in Ukraine, OJ L 225, 12.8.1998,
p. 2, ELI <http://data.europa.eu/eli/reg/1998/1766/oj>, original text (never consolidated),
retrieved from CELLAR. Cousin of Regulations 3955/92 and 500/94 (the Moscow centre).

Checked figures and rules:
* Art. 1: the accession of the European Community, acting together with Euratom as one
  party, to the Agreement of 25 October 1993 between Canada, Sweden, Ukraine and the
  United States, as modified by the Protocol of 7 July 1997, and the declaration relating
  to Art. I, are approved.
* Art. 2: the President of the Council signs the instrument of accession and notifies
  the Executive Director and the other parties.
* Art. 3(1): the Governing Board representation: the Presidency of the Council and the
  Commission, one Board member each.
* Art. 3(3): the two matter groups: the Presidency expresses the position for
  Art. III(vi), Art. V and Art. XIII; the Commission for Art. IVB(i) and (v) and
  Art. IVD.
* Art. 3(4): the Council acts by qualified majority on the position, and by simple
  majority otherwise.
* Art. 3(5): projects financed by the Communities follow Art. 8 of Regulation 1279/96 or
  its successor.
* Art. 4: the legal personality of the Centre, with three capacities.
* Art. 5: entry into force on the third day following publication (OJ of 12 August 1998,
  so 15 August 1998).

Assumptions: none. Not modelled: the attached Agreement and Protocol texts.
-/

namespace EuLaw.Trade.StcuAccession

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Parties and texts (Art. 1) -/

/-- Art. 1: the founding parties of the 1993 Agreement. -/
def foundingParties : List String := ["Canada", "Sweden", "Ukraine", "United States"]

/-- Art. 1: four founding parties. -/
theorem founding_count : foundingParties.length = 4 := rfl

/-- Art. 1: the European Communities accede, two Communities as one party. -/
def accedingCommunities : List String := ["European Community", "Euratom"]

/-- Art. 1: two Communities. -/
theorem acceding_count : accedingCommunities.length = 2 := rfl

/-- Art. 1: two approved instruments, the Agreement as modified and the declaration. -/
def approvedInstruments : List String := ["Agreement as modified by the 1997 Protocol",
                                          "Declaration on Art. I"]

/-- Art. 1: two instruments. -/
theorem approved_instruments_count : approvedInstruments.length = 2 := rfl

/-- Art. 2: the signature of the instrument of accession binds the Community. -/
def accessionBinds (instrumentSigned : Bool) : Bool := instrumentSigned

/-- Art. 2: signed, bound. -/
theorem binds_after_signature : accessionBinds true = true := rfl

/-! ## Representation (Art. 3) -/

/-- Art. 3(1): the Board members, the Presidency and the Commission, one each. -/
def boardAppointers : List String := ["Presidency of the Council", "Commission"]

/-- Art. 3(1): two members. -/
theorem board_members : boardAppointers.length = 2 := rfl

/-- Art. 3(3): who expresses the position. -/
inductive Expresser where
  | presidency
  | commission
  deriving DecidableEq, Repr

/-- Art. 3(3): the matter groups with their expresser. -/
def matterGroups : List (List String × Expresser) :=
  [(["III(vi)", "V", "XIII"], .presidency), (["IVB(i)", "IVB(v)", "IVD"], .commission)]

/-- Art. 3(3): two groups. -/
theorem group_count : matterGroups.length = 2 := rfl

/-- Art. 3(3): the expressers, in order. -/
theorem expressers : (matterGroups.map (·.2)) = [.presidency, .commission] := rfl

/-- Art. 3(4): the two majorities: qualified for the position, simple otherwise. -/
inductive Majority where
  | qualified
  | simple
  deriving DecidableEq, Repr

/-- Art. 3(4): the majority by the kind of decision, qualified for the Communities'
    position and simple otherwise. -/
def majorityFor (isPosition : Bool) : Majority :=
  if isPosition then .qualified else .simple

/-- Art. 3(4): the position is taken by qualified majority. -/
theorem position_qualified : majorityFor true = .qualified := rfl

/-- Art. 3(4): the other decisions by simple majority. -/
theorem other_simple : majorityFor false = .simple := rfl

/-- Art. 3(5): the projects procedure, Art. 8 of Regulation 1279/96. -/
def projectProcedure : String := "Art. 8 of Regulation (Euratom, EC) No 1279/96"

/-! ## The Centre and entry into force (Arts. 4 and 5) -/

/-- Art. 4: the three capacities of the Centre. -/
def centreCapacities : List String :=
  ["contract", "acquire or dispose of property", "be a party to legal proceedings"]

/-- Art. 4: three capacities. -/
theorem capacities_count : centreCapacities.length = 3 := rfl

/-- Art. 5: publication in the Official Journal on 12 August 1998. -/
def published : Date := ⟨1998, 8, 12⟩

/-- Art. 5: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 5: the Regulation entered into force on 15 August 1998. -/
theorem entry_eq : entryDate = ⟨1998, 8, 15⟩ := by decide

end EuLaw.Trade.StcuAccession
