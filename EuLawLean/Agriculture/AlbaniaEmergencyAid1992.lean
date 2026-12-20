import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 3106/92: emergency supply to Albania

Source: Council Regulation (EEC) No 3106/92 of 26 October 1992 on emergency action for the
supply of agricultural products to the people of Albania, OJ L 312, 29.10.1992, p. 2,
<https://eur-lex.europa.eu/eli/reg/1992/3106/oj>, text of CELEX 31992R3106 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R3106>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: expenditure limited to ECU (budget) 40 million.
* Art. 2(1): intervention products transferred free of charge, market mobilisation on specific
  requests.
* Art. 2(2): the products are sold by agreement between the Commission and local authorities at
  prices that do not disturb the market and allow a counterpart fund for those most in need.
* Art. 2(3): supply costs met by the Community, suppliers chosen by tendering; transport borne
  by the Community unless the recipients take the products over in the Community.
* Art. 2(4): direct agreement for urgency.
* Art. 2(5): no export refund and no monetary compensatory amounts.
* Art. 3 and Art. 4: accounting value under Regulation 729/70, and monitoring by the Commission.
* Art. 5: the Commission implements the action.
* Art. 6: entry into force on the day following publication.

Assumptions and readings:
* The ECU budget is a natural number.
* "Prices such as not to disturb the market" is read as a price at least equal to the market
  price; the reading is stated and the boundary is proved.
-/

namespace EuLaw.Agriculture.AlbaniaEmergencyAid1992

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the budget -/

/-- Art. 1: the expenditure limit, in ECU. -/
def budgetEcu : Nat := 40000000

theorem budget_positive : 0 < budgetEcu := by decide

/-- Art. 1: the budget is 40 millions. -/
theorem budget_in_millions : budgetEcu / 1000000 = 40 := by decide

/-! ## Art. 2(2): sale and counterpart fund -/

/-- Art. 2(2): a price does not disturb the market when it is at least the market price.
-/
def priceDoesNotDisturb (price marketPrice : Nat) : Bool :=
  decide (marketPrice ≤ price)

theorem at_market_price_ok : priceDoesNotDisturb 100 100 = true := by decide

theorem below_market_price_disturbs : priceDoesNotDisturb 99 100 = false := by decide

/-- Art. 2(2): the counterpart fund exists once the products are sold.
-/
def counterpartFundSetUp (productsSold : Bool) : Bool :=
  productsSold

theorem fund_after_sale : counterpartFundSetUp true = true := rfl

theorem no_fund_without_sale : counterpartFundSetUp false = false := rfl

/-! ## Art. 2(3) and (4): the supplier and transport -/

/-- Art. 2(3) and (4): the supplier is chosen by tendering, or by direct agreement in
urgency.
-/
inductive SupplierChoice where
  | tendering
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2: the choice depending on urgency. -/
def supplierChoice (urgency : Bool) : SupplierChoice :=
  if urgency then .directAgreement else .tendering

theorem normal_choice : supplierChoice false = .tendering := rfl

theorem urgency_choice : supplierChoice true = .directAgreement := rfl

/-- Art. 2(3): transport is the Community's unless the recipients take over in the Community.
-/
def communityPaysTransport (recipientsTakeOverInCommunity : Bool) : Bool :=
  !recipientsTakeOverInCommunity

theorem community_pays_normally : communityPaysTransport false = true := rfl

theorem recipients_pay_when_taking_over : communityPaysTransport true = false := rfl

/-- Art. 2(5): no export refund and no monetary compensatory amount.
-/
def noRefundNoMca (exportRefund monetaryCompensatoryAmount : Bool) : Bool :=
  !exportRefund && !monetaryCompensatoryAmount

theorem no_refund_no_mca (r m : Bool) :
    noRefundNoMca r m = true ↔ r = false ∧ m = false := by
  cases r <;> cases m <;> simp [noRefundNoMca]

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 312, 29/10/1992"). -/
def publicationDate : Date := ⟨1992, 10, 29⟩

/-- Art. 6: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("26 October 1992"). -/
def adoptionDate : Date := ⟨1992, 10, 26⟩

theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

end EuLaw.Agriculture.AlbaniaEmergencyAid1992
