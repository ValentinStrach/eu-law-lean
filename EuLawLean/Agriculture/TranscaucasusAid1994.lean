import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 1999/94: free supply to Georgia, Armenia, Azerbaijan, Kyrgyzstan and Tajikistan

Source: Council Regulation (EC) No 1999/94 of 27 July 1994 on the supply of agricultural products
to the peoples of Georgia, Armenia, Azerbaijan, Kyrgyzstan and Tajikistan free of charge, OJ L 201,
4.8.1994, p. 1, <https://eur-lex.europa.eu/eli/reg/1994/1999/oj>, text of CELEX 31994R1999
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31994R1999>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: free supply of intervention products to the five recipient States.
* Art. 2(1) and (2): products unprocessed or processed, and exchange against products of the
  same group.
* Art. 2(3): supply costs by tender or, for urgency or transport difficulties, by direct
  agreement.
* Art. 2(4): no export refunds.
* Art. 2(5): transport costs borne by the Community insofar as the recipients do not take over
  the products in the Community.
* Art. 2(6): sale at a price not leading to market disturbance and allowing a counterpart fund;
  Art. 2(7): targeted free distribution under the usual emergency-aid procedures.
* Art. 3: expenditure limited to ECU 165 million.
* Art. 4 and Art. 5: Commission execution and monitoring, detailed rules, accounting value under
  Regulation 729/70.
* Art. 6: entry into force on the day following publication.

Assumptions and readings:
* The recipient list follows the operative Art. 1 spelling (Kyrgyzstan).
* "A price which does not lead to market disturbance" is read as a price at least equal to the
  market price.
-/

namespace EuLaw.Agriculture.TranscaucasusAid1994

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the recipients -/

/-- Art. 1: the five recipient States.
-/
def recipientCountries : List String :=
  ["Georgia", "Armenia", "Azerbaijan", "Kyrgyzstan", "Tajikistan"]

theorem recipientCountries_count : recipientCountries.length = 5 := rfl

theorem recipientCountries_distinct : recipientCountries.eraseDups.length = 5 := by decide

/-! ## Art. 3: the budget -/

/-- Art. 3: the expenditure limit, in ECU.
-/
def budgetEcu : Nat := 165000000

/-- Art. 3: an equal share per recipient would be ECU 33 million.
-/
theorem equal_share : budgetEcu / 5 = 33000000 := by decide

/-- Art. 3: the budget is positive.
-/
theorem budget_positive : 0 < budgetEcu := by decide

/-! ## Art. 2: the terms -/

/-- Art. 2(6): a price does not disturb the market when it is at least the market price.
-/
def priceDoesNotDisturb (price marketPrice : Nat) : Bool :=
  decide (marketPrice ≤ price)

theorem at_market_price_ok : priceDoesNotDisturb 100 100 = true := by decide

theorem below_market_price_disturbs : priceDoesNotDisturb 99 100 = false := by decide

/-- Art. 2(6): the counterpart fund exists once the products are sold.
-/
def counterpartFundSetUp (productsSold : Bool) : Bool :=
  productsSold

theorem fund_after_sale : counterpartFundSetUp true = true := rfl

/-- Art. 2(3): the supplier is chosen by tender, or by direct agreement in urgency or
transport difficulty.
-/
inductive SupplierChoice where
  | tendering
  | directAgreement
  deriving DecidableEq, Repr

/-- Art. 2(3): the choice depending on urgency or transport difficulty.
-/
def supplierChoice (urgencyOrTransportDifficulty : Bool) : SupplierChoice :=
  if urgencyOrTransportDifficulty then .directAgreement else .tendering

theorem normal_choice : supplierChoice false = .tendering := rfl

theorem exception_choice : supplierChoice true = .directAgreement := rfl

/-- Art. 2(5): transport is the Community's unless the recipients take over in the Community.
-/
def communityPaysTransport (recipientsTakeOverInCommunity : Bool) : Bool :=
  !recipientsTakeOverInCommunity

theorem community_pays_normally : communityPaysTransport false = true := rfl

theorem recipients_pay_when_taking_over : communityPaysTransport true = false := rfl

/-- Art. 2(4): no export refunds.
-/
def refundGranted (underThisRegulation : Bool) : Bool :=
  !underThisRegulation

theorem no_refund_under_this_regulation : refundGranted true = false := rfl

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 201, 04/08/1994"). -/
def publicationDate : Date := ⟨1994, 8, 4⟩

/-- Art. 6: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("27 July 1994"). -/
def adoptionDate : Date := ⟨1994, 7, 27⟩

theorem adoption_before_publication : adoptionDate.toDays < publicationDate.toDays := by
  decide

end EuLaw.Agriculture.TranscaucasusAid1994
