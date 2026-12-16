import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Categories of staff covered by the Protocol on Privileges and Immunities:
Council Regulation (EEC, Euratom, ECSC) No 549/69

Source: Regulation (Euratom, ECSC, EEC) No 549/69 of the Council of 25 March 1969
determining the categories of officials and other servants of the European Communities to
whom the provisions of Article 12, the second paragraph of Article 13 and Article 14 of the
Protocol on the Privileges and Immunities of the Communities apply, OJ L 74, 27.3.1969,
p. 119, ELI <http://data.europa.eu/eli/reg/1969/549/oj>, consolidated version
01969R0549-20100101 (Regulation 371/2009), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Protocol Art. 12 applies to officials, with a reduced scope for officials on
  non-active status (only Art. 12(a), and (c) for allowances paid), local staff (only
  Art. 12(a)) and part-time auxiliary staff (Art. 12(a) and (b), and (c) for remuneration
  paid).
* Art. 1a: Art. 12(a) does not apply to Europol staff placed at the disposal of a joint
  investigation team.
* Art. 2: Protocol Art. 13(2) applies to staff, pensioners and compensation recipients,
  listed (a) onwards up to (r), local staff excepted.
* Art. 3: Protocol Art. 14 applies to officials and other staff, local staff excepted.
* Art. 4, Art. 4b and Art. 4c: the same conditions for the EIB, the EIF and the ECB
  staff and pensioners.
* Art. 5: repeals Regulations 8/63 and 127/63.

Assumptions: none. Not modelled: each beneficiary category of Art. 2 item by item.
-/

namespace EuLaw.Institutions.PrivilegesProtocol

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The three Protocol provisions -/

/-- The three Protocol provisions applied by this Regulation: Art. 12, Art. 13(2) and
    Art. 14.
    -/
def protocolProvisions : List String := ["Art. 12", "Art. 13(2)", "Art. 14"]

/-- Three provisions. -/
theorem provision_count : protocolProvisions.length = 3 := rfl

/-! ## The Art. 12 entitlement by staff status (Art. 1) -/

/-- The staff statuses with a reduced scope. -/
inductive Status where
  /-- Full entitlement. -/
  | activeOfficial
  /-- Only (a), and (c) for allowances paid. -/
  | nonActive
  /-- Only (a). -/
  | localStaff
  /-- (a) and (b), and (c) for remuneration paid. -/
  | partTimeAuxiliary
  deriving DecidableEq, Repr

/-- Art. 1: the Art. 12 letters available to each status. -/
def art12Letters : Status → List String
  | .activeOfficial => ["a", "b", "c"]
  | .nonActive => ["a", "c"]
  | .localStaff => ["a"]
  | .partTimeAuxiliary => ["a", "b", "c"]

/-- Art. 1: a local staff member has only letter (a). -/
theorem local_only_a : art12Letters .localStaff = ["a"] := rfl

/-- Art. 1: a non-active official keeps (a) and (c), not (b). -/
theorem non_active_letters :
    art12Letters .nonActive = ["a", "c"] ∧ !(["a", "c"].contains "b") := by decide

/-- Art. 1: every status's letters are a subset of the active official's. -/
theorem all_subsets (s : Status) :
    (art12Letters s).all (art12Letters .activeOfficial).contains = true := by
  cases s <;> decide

/-- Art. 1a: the Europol staff of a joint investigation team does not benefit from (a). -/
def art12a (europolJointTeam : Bool) : Bool := !europolJointTeam

/-- Art. 1a: for a Europol joint team, no (a). -/
theorem europol_no_a : art12a true = false := rfl

/-- Art. 1a: otherwise (a) applies. -/
theorem others_a : art12a false = true := rfl

/-! ## Local staff exclusions (Arts. 2 and 3) -/

/-- Art. 2: local staff are excluded from Art. 13(2), the others covered. -/
def art13Covered (localStaff : Bool) : Bool := !localStaff

/-- Art. 2: local staff excluded. -/
theorem art13_local : art13Covered true = false := rfl

/-- Art. 2: other staff covered. -/
theorem art13_staff : art13Covered false = true := rfl

/-- Art. 3: Art. 14 applies to staff except local staff. -/
def art14Covered (localStaff : Bool) : Bool := !localStaff

/-- Art. 3: local staff are not covered by Art. 14. -/
theorem art14_local : art14Covered true = false := rfl

/-- Art. 3: other staff are. -/
theorem art14_staff : art14Covered false = true := rfl

/-- Art. 2: the listed beneficiary categories run from (a) to (r), at least 4 and the last one (r). -/
def beneficiariesBounds : Nat × String := (4, "r")

/-- Art. 2: the bounds of the list. -/
theorem beneficiary_list : beneficiariesBounds = (4, "r") := rfl

/-! ## The satellite institutions (Arts. 4, 4b and 4c) -/

/-- The three institutions applying the same conditions: the EIB, the EIF and the ECB. -/
def sameConditionBodies : List String := ["European Investment Bank",
                                          "European Investment Fund", "European Central Bank"]

/-- Three. -/
theorem body_count : sameConditionBodies.length = 3 := rfl

/-- Each has both staff and pensioners covered. -/
def coveredGroups : List String := ["staff", "pensioners"]

/-- Two groups per institution. -/
theorem group_count : coveredGroups.length = 2 := rfl

/-- The total of institution-group pairs. -/
theorem body_group_count : sameConditionBodies.length * coveredGroups.length = 6 := by
  decide

end EuLaw.Institutions.PrivilegesProtocol
