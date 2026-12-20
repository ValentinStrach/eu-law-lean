import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 2793/92: food supply for the victims of the Yugoslav conflict

Source: Council Regulation (EEC) No 2793/92 of 21 September 1992 on urgent action for the supply
of foodstuffs for the victims of the conflict in what was formerly Yugoslavia, OJ L 282,
26.9.1992, p. 1, <https://eur-lex.europa.eu/eli/reg/1992/2793/oj>, text of CELEX 31992R2793
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31992R2793>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: a free supply of intervention foodstuffs, with market mobilisation on specific
  requests; purchases made by the Commission's partners since 16 October 1991 form part of the
  measure; expenditure limited to ECU 72,5 million, taking into account the ECU 35,0 million
  already provided by Regulation 2139/92.
* Art. 2(1): products unprocessed or processed; Art. 2(2): commercial exchange within the same
  group of products; Art. 2(3): supply costs by tender or direct agreement for urgency;
  Art. 2(4): reimbursement on proof of the delivery stage; Art. 2(5): distribution costs under
  the usual emergency aid procedures; Art. 2(6): no export refunds and no monetary compensatory
  amounts.
* Art. 3: the Commission executes the measure, with detailed rules under the cereal committee.
* Art. 4: supervision of the deliveries by the Commission.
* Art. 5: entry into force on the day of publication.

Assumptions and readings:
* Amounts are kept in tenths of a million ECU (72,5 million is 725), to keep the arithmetic on
  natural numbers.
* The purchase cutoff of 16 October 1991 is read inclusively.
-/

namespace EuLaw.Agriculture.AidYugoslavia1992

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the expenditure limit -/

/-- Art. 1: the expenditure limit, in tenths of a million ECU.
-/
def totalLimitTenths : Nat := 725

/-- Art. 1: the earlier amount of Regulation 2139/92, in tenths of a million ECU.
-/
def earlierAmountTenths : Nat := 350

/-- Art. 1: the remainder after the earlier amount.
-/
def remainingTenths : Nat :=
  totalLimitTenths - earlierAmountTenths

/-- Art. 1: the earlier amount plus the remainder is the total limit.
-/
theorem split : earlierAmountTenths + remainingTenths = totalLimitTenths := by decide

/-- Art. 1: the remainder is larger than the earlier amount.
-/
theorem remaining_larger : earlierAmountTenths < remainingTenths := by decide

/-- Art. 1: the cutoff for purchases already made, 16 October 1991.
-/
def purchaseCutoff : Date := ⟨1991, 10, 16⟩

/-- Art. 1: a purchase counts from the cutoff, inclusive.
-/
def purchaseCounts (purchased : Date) : Bool :=
  decide (purchaseCutoff.toDays ≤ purchased.toDays)

theorem day_before_cutoff_not_counted : purchaseCounts ⟨1991, 10, 15⟩ = false := by decide

theorem cutoff_day_counted : purchaseCounts ⟨1991, 10, 16⟩ = true := by decide

/-! ## Art. 2: the terms -/

/-- Art. 2(1): the two forms of the products.
-/
inductive ProductForm where
  | unprocessed
  | processed
  deriving DecidableEq, Repr

/-- Art. 2(1): both forms may be supplied.
-/
def maySupply : ProductForm → Bool
  | .unprocessed => true
  | .processed => true

theorem both_forms_supplied :
    maySupply .unprocessed = true ∧ maySupply .processed = true := by
  decide

/-- Art. 2(3): the supply costs are set by tender or by direct agreement in urgency.
-/
inductive CostProcedure where
  | tender
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(3): the procedure depending on urgency.
-/
def costProcedure (urgency : Bool) : CostProcedure :=
  if urgency then .directAgreement else .tender

theorem normal_procedure : costProcedure false = .tender := rfl

theorem urgency_procedure : costProcedure true = .directAgreement := rfl

/-- Art. 2(4): reimbursement requires proof and the delivery stage reached.
-/
def mayReimburse (proof deliveryStageReached : Bool) : Bool :=
  proof && deliveryStageReached

theorem reimburse_iff (a b : Bool) :
    mayReimburse a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> simp [mayReimburse]

theorem no_reimbursement_without_proof : mayReimburse false true = false := rfl

/-- Art. 2(6): no export refund and no monetary compensatory amount.
-/
def noRefundNoMca (exportRefund monetaryCompensatoryAmount : Bool) : Bool :=
  !exportRefund && !monetaryCompensatoryAmount

theorem no_refund_no_mca (r m : Bool) :
    noRefundNoMca r m = true ↔ r = false ∧ m = false := by
  cases r <;> cases m <;> simp [noRefundNoMca]

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ reference ("L 282, 26/09/1992"). -/
def publicationDate : Date := ⟨1992, 9, 26⟩

/-- Art. 5: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Adoption date, from the title ("21 September 1992"). -/
def adoptionDate : Date := ⟨1992, 9, 21⟩

theorem adoption_before_entry : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Agriculture.AidYugoslavia1992
