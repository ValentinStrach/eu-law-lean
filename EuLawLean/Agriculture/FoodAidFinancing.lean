import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community financing of food-aid expenditure: Regulation (EEC) No 2681/74

Source: Council Regulation (EEC) No 2681/74 of 14 October 1974 on Community financing of
expenditure incurred in respect of the supply of agricultural products as food aid,
OJ L 288, 25.10.1974, p. 1, ELI <http://data.europa.eu/eli/reg/1974/2681/oj>, original
text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Community financing of all expenditure, other than administrative, incurred
  for the supply of food aid; it applies to Member State expenditure from 1 January 1975.
* Art. 2: the portion corresponding to export refunds is charged to the EAGGF Guarantee
  Section; the other expenditure is entered under Title 9 (Food-aid expenditure).
* Art. 3: Member States designate the paying departments and bodies, inform the
  Commission and forward annual reports; the Commission, after consulting the Committee
  of Art. 11 of Regulation 729/70, grants periodic advances on request and audits the
  accounts on the supporting documents.
* Art. 4: Arts. 8 and 9 of Regulation 729/70 apply.
* Art. 5: implementing rules per Art. 13 of Regulation 729/70.
* Art. 6: entry into force on the third day following publication (OJ of 25 October 1974,
  so 28 October 1974); the financing applies from 1 January 1975.

Assumptions: amounts in cents. Not modelled: the content of the EAGGF provisions
referred to.
-/

namespace EuLaw.Agriculture.FoodAidFinancing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and charging (Arts. 1 and 2) -/

/-- Art. 1: administrative expenditure is not financed. -/
def financed (administrative : Bool) : Bool := !administrative

/-- Art. 1: ordinary expenditure is financed. -/
theorem financed_ordinary : financed false = true := rfl

/-- Art. 1: administrative expenditure is not. -/
theorem not_financed_administrative : financed true = false := rfl

/-- Art. 1: the financing of Member State expenditure starts on 1 January 1975. -/
def memberStateExpenditureFrom : Date := ⟨1975, 1, 1⟩

/-- Art. 2: the two budget destinations. -/
inductive BudgetLine where
  /-- The EAGGF Guarantee Section, for the portion corresponding to export refunds. -/
  | eaggfGuarantee
  /-- Title 9, Food-aid expenditure, for the rest. -/
  | title9FoodAid
  deriving DecidableEq, Repr

/-- Art. 2: the destination of an expenditure item. -/
def chargedTo (exportRefund : Bool) : BudgetLine :=
  if exportRefund then .eaggfGuarantee else .title9FoodAid

/-- Art. 2: a refund portion goes to the EAGGF. -/
theorem refund_to_eaggf : chargedTo true = .eaggfGuarantee := rfl

/-- Art. 2: the rest goes to Title 9. -/
theorem rest_to_title9 : chargedTo false = .title9FoodAid := rfl

/-- Art. 2: the two destinations are distinct, so no expenditure item is charged
    twice. -/
theorem destinations_distinct : chargedTo true ≠ chargedTo false := by decide

/-! ## Member State departments and Commission control (Art. 3) -/

/-- Art. 3(1): the annual report obligation on the designated departments. -/
def annualReportRequired : Bool := true

/-- Art. 3(2): the Commission's two operations on the expenditure, advances and audit of
    the accounts. -/
inductive CommissionOperation where
  | grantAdvances
  | auditAccounts
  deriving DecidableEq, Repr

/-- Art. 3(2): two operations. -/
def commissionOperations : List CommissionOperation := [.grantAdvances, .auditAccounts]

/-- Art. 3(2): two. -/
theorem commission_operations_count : commissionOperations.length = 2 := rfl

/-- Art. 3(2): the advances are granted periodically and at the request of the State
    concerned. -/
def advancesGranted (requested : Bool) : Bool := requested

/-- Art. 3(2): no request, no advance. -/
theorem advances_need_request : advancesGranted false = false := rfl

/-- Art. 3(2): before acting, the Commission consults the Committee of Art. 11 of
    Regulation 729/70. -/
def committeeConsulted : String := "Committee of Art. 11 of Regulation (EEC) No 729/70"

/-! ## Entry into force and application (Art. 6) -/

/-- Art. 6: publication in the Official Journal on 25 October 1974. -/
def published : Date := ⟨1974, 10, 25⟩

/-- Art. 6: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 6: the Regulation entered into force on 28 October 1974. -/
theorem entry_eq : entryDate = ⟨1974, 10, 28⟩ := by decide

/-- Art. 1 and Art. 6: the financing of Member State expenditure starts after entry into
    force. -/
theorem application_after_entry : entryDate.toDays < memberStateExpenditureFrom.toDays := by
  decide

end EuLaw.Agriculture.FoodAidFinancing
