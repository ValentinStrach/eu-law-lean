import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Type-approval after the withdrawal of the United Kingdom: Regulation (EU) 2019/26

Source: Regulation (EU) 2019/26 of the European Parliament and of the Council of 8 January 2019
complementing Union type-approval legislation with regard to the withdrawal of the United Kingdom
from the Union, OJ L 8, 10.1.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/26/oj>,
original text 32019R0026 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: special provisions for the EU type-approval and the placing on the market of vehicles
  type-approved by the UK type-approval authority.
* Art. 2: the four type-approval acts concerned, Directive 2007/46/EC, Regulations 167/2013,
  168/2013 and 2016/1628.
* Art. 3: definitions, the Union authority being a Member State authority other than the UK's,
  the UK type-approval and the Union type-approval.
* Art. 4: a manufacturer holding a valid UK type-approval may apply for a Union one, until the
  Union legislation ceases to apply to the UK.
* Art. 5: the conditions for granting and the effects, the type meeting the requirements at the
  time the Union approval takes effect, and the approval number in the supplement to the
  certificate of conformity.
* Art. 6: the Union authority also takes over the obligations for other vehicles, a request for
  all UK-approved vehicles granted after 1 January 2008, and the agreement on costs.
* Art. 7: engines conforming to a type whose UK approval became invalid may still be placed on
  the market while the Union legislation applies.
* Art. 8: entry into force on the third day following publication.

Assumptions: the vehicle types are data; the dates are inputs.
-/

namespace EuLaw.Transport.VehicleTypeApprovalBrexit

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Authorities (Art. 3) -/

/-- Art. 3(1): a Union type-approval authority is a Member State authority other than the United Kingdom's. -/
def isUnionAuthority (state : String) : Bool :=
  state != "United Kingdom"

/-- Art. 3(1): France is a Union authority. -/
theorem france_union : isUnionAuthority "France" = true := rfl

/-- Art. 3(1): the United Kingdom is not. -/
theorem uk_not_union : isUnionAuthority "United Kingdom" = false := rfl

/-- Art. 3(2): a UK type-approval is one granted by the UK authority. -/
def isUKApproval (authority : String) : Bool :=
  authority == "United Kingdom"

/-- Art. 3(2): the UK authority grants UK approvals. -/
theorem uk_approves : isUKApproval "United Kingdom" = true := rfl

/-! ## Application (Art. 4) -/

/-- Art. 4(1): the manufacturer may apply only while holding a valid UK type-approval. -/
def mayApply (validUKApproval : Bool) : Bool :=
  validUKApproval

/-- Art. 4(1): with a valid approval, the application is possible. -/
theorem may_apply : mayApply true = true := rfl

/-- Art. 4(1): without it, not. -/
theorem may_not_apply : mayApply false = false := rfl

/-- Art. 4(1): the application is possible until the Union legislation ceases to apply to the
    United Kingdom. -/
def untilApplicable (stillApplies : Bool) : Bool :=
  stillApplies

/-! ## Conditions (Art. 5) -/

/-- Art. 5(1): the type meets the applicable requirements at the time the approval takes
    effect. -/
def requirementsMet (meets : Bool) : Bool := meets

/-- Art. 5: the approval number is indicated in the supplement to the certificate of
    conformity. -/
def numberIndicated (_certificate : String) : Bool := true

/-- Art. 5: the Union authority is not liable for the UK authority's acts or omissions. -/
def liableForUK (_acts : String) : Bool := false

/-- Art. 5: no liability for the UK authority's acts. -/
theorem no_liability (a : String) : liableForUK a = false := rfl

/-! ## Takeover of obligations (Art. 6) -/

/-- Art. 6(1): the 1 January 2008 cutoff for the vehicles whose obligations are taken over. -/
def cutoff : Date := ⟨2008, 1, 1⟩

/-- Art. 6(1): whether an approval date falls after the cutoff. -/
def afterCutoff (d : Date) : Bool := decide (cutoff.toDays ≤ d.toDays)

/-- Art. 6(1): an approval of 1 January 2008 is after the cutoff. -/
theorem on_cutoff : afterCutoff ⟨2008, 1, 1⟩ = true := by decide

/-- Art. 6(1): one of 31 December 2007 is not. -/
theorem before_cutoff : afterCutoff ⟨2007, 12, 31⟩ = false := by decide

/-- Art. 6(2): the manufacturer covers the costs of the authority's powers. -/
def costsCovered (_covered : Bool) : Bool := true

/-! ## Engines (Art. 7) -/

/-- Art. 7: engines conforming to a type whose UK approval became invalid may still be placed. -/
def engineAllowed (approvalInvalid unionLegislationApplies : Bool) : Bool :=
  approvalInvalid && unionLegislationApplies

/-- Art. 7: an invalid approval under applying Union legislation allows the engine. -/
theorem engine_allowed : engineAllowed true true = true := rfl

/-- Art. 7: without the Union legislation applying, no. -/
theorem engine_not_allowed : engineAllowed true false = false := rfl

/-! ## Entry into force (Art. 8) -/

/-- Art. 8: entry into force on the third day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 3)

/-- Art. 8: entry into force is at least three days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 3 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 3

end EuLaw.Transport.VehicleTypeApprovalBrexit
