import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EEC) No 598/91: urgent supply to the Soviet Union

Source: Council Regulation (EEC) No 598/91 of 5 March 1991 on urgent action for the supply of
agricultural products intended for the people of the Soviet Union, OJ L 67, 14.3.1991, p. 19,
<https://eur-lex.europa.eu/eli/reg/1991/598/oj>, text of CELEX 31991R0598 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31991R0598>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: expenditure limited to ECU (budget) 250 million.
* Art. 2(1): intervention products transferred free of charge; market mobilisation only on
  specific requests.
* Art. 2(2): supply costs met by the Community, suppliers chosen by tendering; transport costs
  borne by the Community unless the recipient takes over in the Community.
* Art. 2(3): direct agreement as an exception for urgency.
* Art. 2(4): no export refund and no monetary compensatory amounts.
* Art. 3: accounting value under Art. 13 of Regulation 729/70.
* Art. 4: on-the-spot verification by the Commission.
* Art. 5: the committee, with the chairman not voting and a two-month deferral of the measures
  where they do not accord with the committee's opinion.
* Art. 6: entry into force on the day following publication.

Assumptions and readings:
* The budget is kept in ECU as a natural number.
* The two-month deferral is a Regulation 1182/71 period.
-/

namespace EuLaw.Agriculture.UrgentSupplySovietUnion1991

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the budget -/

/-- Art. 1: the expenditure limit, in ECU. -/
def totalBudgetEcu : Nat := 250000000

/-- Art. 1: the budget is 250 million ECU. -/
theorem budget_is_250_millions : totalBudgetEcu / 1000000 = 250 := by decide

/-- Art. 1: the budget is positive. -/
theorem budget_positive : 0 < totalBudgetEcu := by decide

/-! ## Art. 2: the terms -/

/-- Art. 2(1): market mobilisation only on a specific request. -/
def mayMobiliseOnMarket (specificRequest : Bool) : Bool :=
  specificRequest

theorem market_only_on_request : mayMobiliseOnMarket false = false := rfl

/-- Art. 2(2) and (3): the supplier is chosen by tendering, or by direct agreement in urgency.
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

/-- Art. 2(2): transport is the Community's unless the recipient takes over in the Community.
-/
def communityPaysTransport (recipientTakesOverInCommunity : Bool) : Bool :=
  !recipientTakesOverInCommunity

theorem community_pays_normally : communityPaysTransport false = true := rfl

theorem recipient_pays_when_taking_over : communityPaysTransport true = false := rfl

/-- Art. 2(4): no export refund and no monetary compensatory amount.
-/
def noRefundNoMca (exportRefund monetaryCompensatoryAmount : Bool) : Bool :=
  !exportRefund && !monetaryCompensatoryAmount

theorem no_refund_no_mca (r m : Bool) :
    noRefundNoMca r m = true ↔ r = false ∧ m = false := by
  cases r <;> cases m <;> simp [noRefundNoMca]

/-! ## Art. 5: the committee -/

/-- Art. 5(2): the votes counted are those of the Member States, the chairman not voting.
-/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat :=
  memberStatesVotes

/-- Art. 5(2): the chairman's votes never count.
-/
theorem chairman_not_counted (m c : Nat) : voteCount m c = m := rfl

/-- Art. 5(2): the deferral of the measures, two months.
-/
def deferralMonths : Nat := 2

/-- Art. 5(2): the deferral period as a Reg 1182/71 period from the communication.
-/
def deferralEnd (communicated : Date) : Nat :=
  periodEnd [] communicated (.months deferralMonths)

/-- Art. 5(2): the deferral never ends before two months.
-/
theorem deferral_not_before_two_months (d : Date) :
    (d.addMonths 2).toDays ≤ deferralEnd d := by
  have h := lastDay_le_periodEnd [] d (.months 2)
  simpa [Period.lastDay, deferralMonths, deferralEnd] using h

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ reference ("L 067, 14/03/1991"). -/
def publicationDate : Date := ⟨1991, 3, 14⟩

/-- Art. 6: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("5 March 1991"). -/
def adoptionDate : Date := ⟨1991, 3, 5⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.Agriculture.UrgentSupplySovietUnion1991
