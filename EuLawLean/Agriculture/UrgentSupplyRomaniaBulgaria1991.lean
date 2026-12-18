import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 597/91: urgent supply to Romania and Bulgaria

Source: Council Regulation (EEC) No 597/91 of 5 March 1991 on urgent action for the supply of
agricultural and medical products intended for the people of Romania and Bulgaria, OJ L 67,
14.3.1991, p. 17, <https://eur-lex.europa.eu/eli/reg/1991/597/oj>, text of CELEX 31991R0597
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31991R0597>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: expenditure limited to ECU (budget) 100 million, of which ECU 20 million for aid in
  the form of medical products.
* Art. 2(1): intervention products transferred free of charge; products not available from
  intervention may be mobilised on the Community market in response to specific requests.
* Art. 2(2): supply costs met by the Community, suppliers chosen by tendering; transport costs
  borne by the Community unless the recipient country takes the products over in the Community.
* Art. 2(3): as an exception, for urgency, the Commission may choose the supplier by direct
  agreement.
* Art. 2(4): no export refund and no monetary compensatory amounts.
* Art. 3: the accounting value determined under Art. 13 of Regulation 729/70.
* Art. 4: the Commission verifies on the spot the delivery operations and the aid distribution
  criteria.
* Art. 5: the Commission implements the action, detailed rules by management committee (except
  for emergency medical aid).
* Art. 6: entry into force on the day following publication.

Assumptions and readings:
* The budget amounts are kept in ECU as natural numbers.
* The two beneficiary countries are modelled as a list.
-/

namespace EuLaw.Agriculture.UrgentSupplyRomaniaBulgaria1991

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the budget -/

/-- Art. 1: the total expenditure limit, in ECU. -/
def totalBudgetEcu : Nat := 100000000

/-- Art. 1: the medical products part, in ECU. -/
def medicalBudgetEcu : Nat := 20000000

/-- Art. 1: the agricultural part is the remainder. -/
def agriculturalBudgetEcu : Nat :=
  totalBudgetEcu - medicalBudgetEcu

/-- Art. 1: the two parts exactly make the total. -/
theorem budgets_sum : agriculturalBudgetEcu + medicalBudgetEcu = totalBudgetEcu := by
  decide

/-- Art. 1: the total is five times the medical part. -/
theorem medical_is_fifth : totalBudgetEcu = 5 * medicalBudgetEcu := by
  decide

/-- Art. 1: the medical part is 20 % of the total, in basis points. -/
theorem medical_share : medicalBudgetEcu * 10000 / totalBudgetEcu = 2000 := by
  decide

/-- Art. 1: the agricultural part is the larger one. -/
theorem agricultural_larger : medicalBudgetEcu < agriculturalBudgetEcu := by
  decide

/-- Art. 1: the two recipient countries. -/
def recipientCountries : List String := ["Romania", "Bulgaria"]

theorem recipients_count : recipientCountries.length = 2 := rfl

theorem recipients_distinct : recipientCountries.eraseDups.length = 2 := by decide

/-! ## Art. 2: the terms -/

/-- Art. 2(1): the source of the products. -/
inductive ProductSource where
  | interventionStock
  | communityMarket
  deriving DecidableEq, Repr

/-- Art. 2(1): market mobilisation only on a specific request. -/
def mayMobiliseOnMarket (specificRequest : Bool) : Bool :=
  specificRequest

theorem market_only_on_request : mayMobiliseOnMarket false = false := rfl

theorem market_on_request : mayMobiliseOnMarket true = true := rfl

/-- Art. 2(2) and (3): the supplier is chosen by tendering, or by direct agreement in urgency.
-/
inductive SupplierChoice where
  | tendering
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(2) and (3): the choice depending on urgency. -/
def supplierChoice (urgency : Bool) : SupplierChoice :=
  if urgency then .directAgreement else .tendering

theorem normal_choice : supplierChoice false = .tendering := rfl

theorem urgency_choice : supplierChoice true = .directAgreement := rfl

/-- Art. 2(2): transport costs are the Community's unless the recipient takes over in the
Community.
-/
def communityPaysTransport (recipientTakesOverInCommunity : Bool) : Bool :=
  !recipientTakesOverInCommunity

theorem community_pays_normally : communityPaysTransport false = true := rfl

theorem recipient_pays_when_taking_over : communityPaysTransport true = false := rfl

/-- Art. 2(4): no export refund and no monetary compensatory amount.
-/
def noRefundNoMca (exportRefund monetaryCompensatoryAmount : Bool) : Bool :=
  !exportRefund && !monetaryCompensatoryAmount

/-- Art. 2(4): neither is allowed. -/
theorem no_refund_no_mca (r m : Bool) :
    noRefundNoMca r m = true ↔ r = false ∧ m = false := by
  cases r <;> cases m <;> simp [noRefundNoMca]

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 067, 14/03/1991"). -/
def publicationDate : Date := ⟨1991, 3, 14⟩

/-- Art. 6: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

/-- Art. 6: entry into force is exactly one day after publication. -/
theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("5 March 1991"). -/
def adoptionDate : Date := ⟨1991, 3, 5⟩

/-- Art. 6: entry into force comes after adoption. -/
theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Agriculture.UrgentSupplyRomaniaBulgaria1991
