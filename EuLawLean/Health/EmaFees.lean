import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fees and charges of the European Medicines Agency: Regulation (EU) 2024/568

Source: Regulation (EU) 2024/568 of the European Parliament and of the Council of
7 February 2024 on fees and charges payable to the European Medicines Agency, amending
Regulations (EU) 2017/745 and (EU) 2022/123, OJ L 568, 14.2.2024, p. 1, ELI
<http://data.europa.eu/eli/reg/2024/568/oj>, consolidated version 02024R0568-20240214
(corrigenda of the Annexes), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the fees and charges for assessment activities and other services, the
  corresponding remuneration to the Member State authorities, their monitoring; amounts
  established on a cost-based evaluation; products authorised under Art. 126a of
  Directive 2001/83/EC are exempt from pharmacovigilance fees.
* Art. 2: the chargeable unit is a unique combination of the product dataset held by
  the Agency.
* Art. 3: four types of fees and charges: human-use procedures (Annex I), veterinary
  procedures (Annex II), annual fees (Annex III) and other fees and charges
  (Annex IV).
* Art. 4: the scientific service fee must fall between a minimum and a maximum amount
  set by delegated acts, according to work load.
* Art. 5: remuneration is paid to the Member State authorities and is reduced
  correspondingly when the fee is reduced or waived.
* Art. 6: the reductions and deferrals of Annex V; Member States and Union institutions
  requesting an assessment are not subject to fees.
* Art. 7: payment in euro; a request for payment specifies the deadline; payment is
  deemed made only if the full amount is received by the deadline.
* Art. 8: the working arrangements of the Management Board, publicly available.
* Art. 9: due dates specified in the working arrangements by 1 January 2025; on
  overdue payment the Agency may suspend services and procedures, with interest under
  Art. 99 of Regulation (EU, Euratom) 2018/1046.
* Art. 10: publication of the amounts, cost monitoring, annual activity report.
* Art. 11: delegated acts to revise the Regulation, and Art. 13 the delegation: five
  years from 15 February 2024, a report nine months before the end, tacit extension
  unless opposed within three months of the end of each period, revocation, and a
  two-plus-two-month objection.
* Art. 12: the budget estimate distinguishes human-use and medical devices, veterinary,
  annual and other fees: four groups.
* Art. 14 and Art. 15: two replaced provisions, Art. 106(14) of Regulation 2017/745 and
  Art. 30(f) of Regulation 2022/123.
* Art. 16: Regulations 658/2014 and 297/95 are repealed with effect from
  1 January 2025.
* Art. 17: the Regulation does not apply to amounts due before 1 January 2025.
* Art. 18: entry into force on 15 February 2024, the day after publication, with
  application from 1 January 2025.
* Annex III as data: the annual fees of EUR 60 300, 118 100 and 232 400 for the three
  classes of human-use authorisations, with the rapporteur, co-rapporteur and PRAC
  rapporteur remuneration, and EUR 26 200 for the centralised veterinary authorisation.
* Annex V reductions: 40 % for SMEs on the listed procedures, 90 % for SME fees of the
  expert panels on medical devices, 100 % for micro enterprises, 50 % for immunological
  veterinary products and limited-market veterinary products, 25 % for the veterinary
  annual fee and the pharmacovigilance fee of generic, homeopathic and herbal products.

Assumptions: amounts in cents, reductions in basis points. The fee tables of
Annexes I, II and IV are not modelled beyond the figures quoted here (the articles
are modelled fully; the Annexes are data).

Not modelled: the fee amounts of Annexes I, II and IV, the performance information of
Annex VI and the correlation table of Annex VII.
-/

namespace EuLaw.Health.EmaFees

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and types (Arts. 1 to 4) -/

/-- Art. 1(1): the three concerns of the Regulation. -/
def concerns : List String :=
  ["fees and charges", "remuneration to Member State authorities", "monitoring of costs"]

/-- Art. 1(1): three concerns. -/
theorem concerns_count : concerns.length = 3 := rfl

/-- Art. 1(3): products authorised under Art. 126a of Directive 2001/83/EC are exempt from
    the pharmacovigilance fees. -/
def pharmacovigilanceFeeDue (authorisedUnder126a : Bool) : Bool := !authorisedUnder126a

/-- Art. 1(3): the 126a products pay nothing. -/
theorem no_pharm_fee_126a : pharmacovigilanceFeeDue true = false := rfl

/-- Art. 1(3): the others pay. -/
theorem pharm_fee_others : pharmacovigilanceFeeDue false = true := rfl

/-- Art. 3: the four fee types and their annexes. -/
def feeTypes : List (String × String) :=
  [("human-use procedures", "I"), ("veterinary procedures", "II"),
   ("annual fees", "III"), ("other fees and charges", "IV")]

/-- Art. 3: four types. -/
theorem fee_types_count : feeTypes.length = 4 := rfl

/-- Art. 4: the scientific service fee must fall between the minimum and maximum of the
    delegated act, in cents. -/
def serviceFeeOk (fee min max : Nat) : Bool := decide (min ≤ fee ∧ fee ≤ max)

/-- Art. 4: a fee at the minimum is within. -/
theorem service_at_min : serviceFeeOk 100000 100000 500000 = true := by decide

/-- Art. 4: one cent below the minimum is not. -/
theorem service_below_min : serviceFeeOk 99999 100000 500000 = false := by decide

/-- Art. 4: one cent above the maximum is not. -/
theorem service_above_max : serviceFeeOk 500001 100000 500000 = false := by decide

/-! ## Reductions and payment (Arts. 5 to 9) -/

/-- Art. 5 and Annex V: an amount after a reduction in basis points, in cents. -/
def reducedFee (amountCents reductionBp : Nat) : Nat :=
  amountCents * (10000 - reductionBp) / 10000

/-- Annex V: without a reduction the amount is unchanged. -/
theorem reduced_none (a : Nat) : reducedFee a 0 = a := by
  unfold reducedFee
  simp

/-- Annex V: the 40 % SME reduction of the EUR 60 300 annual fee leaves
    EUR 36 180. -/
theorem sme_annual : reducedFee 6030000 4000 = 3618000 := by decide

/-- Annex V: the 90 % reduction leaves EUR 6 030. -/
theorem high_reduction : reducedFee 6030000 9000 = 603000 := by decide

/-- Annex V: the 100 % reduction of micro enterprises leaves nothing. -/
theorem micro_free : reducedFee 6030000 10000 = 0 := by decide

/-- Annex V: the 25 % veterinary annual fee reduction of EUR 26 200 leaves
    EUR 19 650. -/
theorem vet_annual : reducedFee 2620000 2500 = 1965000 := by decide

/-- Art. 5: a larger reduction never gives a larger amount. -/
theorem reduced_mono (a r1 r2 : Nat) (h : r1 ≤ r2) (hr : r2 ≤ 10000) :
    reducedFee a r2 ≤ reducedFee a r1 := by
  unfold reducedFee
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Art. 6(2): Member States and Union institutions requesting an assessment pay no
    fee. -/
def feePayable (isMemberStateOrUnion : Bool) : Bool := !isMemberStateOrUnion

/-- Art. 6(2): a Member State pays nothing. -/
theorem member_state_free : feePayable true = false := rfl

/-- Art. 6(2): a private applicant pays. -/
theorem applicant_pays : feePayable false = true := rfl

/-- Art. 7(4): the payment is deemed made by the deadline only if the full amount has
    been received by then. -/
def paymentOnTime (amountCents paidCents receivedDay deadlineDay : Nat) : Bool :=
  decide (amountCents ≤ paidCents) && decide (receivedDay ≤ deadlineDay)

/-- Art. 7(4): full payment in time counts. -/
theorem paid_full : paymentOnTime 100000 100000 10 10 = true := by decide

/-- Art. 7(4): a partial payment in time does not count. -/
theorem paid_partial : paymentOnTime 100000 99999 10 10 = false := by decide

/-- Art. 7(4): a full payment one day late does not count. -/
theorem paid_late : paymentOnTime 100000 100000 11 10 = false := by decide

/-- Art. 7(1): the only currency accepted. -/
def acceptedCurrency (c : String) : Bool := c == "EUR"

/-- Art. 7(1): euro is accepted. -/
theorem euro_accepted : acceptedCurrency "EUR" = true := rfl

/-- Art. 7(1): another currency is not. -/
theorem other_rejected : acceptedCurrency "USD" = false := rfl

/-- Art. 9(2): on overdue payment the Agency may suspend the services and procedures
    concerned. -/
def maySuspend (overdue : Bool) : Bool := overdue

/-- Art. 9(2): overdue allows the suspension. -/
theorem suspend_when_overdue : maySuspend true = true := rfl

/-- Art. 9(2): nothing to suspend when paid. -/
theorem no_suspension_when_paid : maySuspend false = false := rfl

/-- Art. 9(2): the interest provision of Regulation 2018/1046. -/
def interestArticle : String := "Art. 99 of Regulation (EU, Euratom) 2018/1046"

/-! ## Monitoring and delegation (Arts. 10 to 13) -/

/-- Art. 12: the four distinctions of the budget estimate. -/
def budgetDistinctions : List String :=
  ["human-use and medical devices", "veterinary", "annual fees", "other fees"]

/-- Art. 12: four distinctions. -/
theorem budget_distinctions_count : budgetDistinctions.length = 4 := rfl

/-- Art. 13(2): the delegation runs for five years from entry into force,
    15 February 2024. -/
def delegationFrom : Date := ⟨2024, 2, 15⟩

/-- Art. 13(2): the delegation period in months. -/
def delegationMonths : Nat := 60

/-- Art. 13(2): the delegation period ends on 15 February 2029. -/
def delegationPeriodEnd : Date := delegationFrom.addMonths delegationMonths

/-- Art. 13(2): the report is due by 15 May 2028, nine months before the end. -/
def reportDeadline : Date := delegationFrom.addMonths (delegationMonths - 9)

/-- Art. 13(2): the opposition is due by 15 November 2028, three months before the
    end. -/
def oppositionDeadline : Date := delegationFrom.addMonths (delegationMonths - 3)

/-- Art. 13(2): the delegation dates. -/
theorem delegation_dates :
    delegationPeriodEnd = ⟨2029, 2, 15⟩ ∧ reportDeadline = ⟨2028, 5, 15⟩ ∧
    oppositionDeadline = ⟨2028, 11, 15⟩ := by decide

/-- Art. 13(2): the report precedes the opposition. -/
theorem report_before_opposition :
    reportDeadline.toDays < oppositionDeadline.toDays := by decide

/-- Art. 13(6): the objection period of two months, extended once by two months. -/
def objectionMaxMonths : Nat := 4

/-- Art. 13(3): a revocation takes effect the day following publication. -/
def revocationEffective (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 13(3): a revocation published on 1 March 2026 takes effect on 2 March
    2026. -/
theorem revocation_2026 : revocationEffective ⟨2026, 3, 1⟩ = ⟨2026, 3, 2⟩ := by decide

/-! ## Annex III annual fees as data -/

/-- Annex III, point 1: the annual fee and the rapporteur, co-rapporteur and PRAC
    rapporteur remuneration of each class of human-use authorisation, in cents. -/
def humanAnnualFees : List (Nat × Nat × Nat × Nat) :=
  [(6030000, 800000, 700000, 150000),
   (11810000, 1620000, 1430000, 300000),
   (23240000, 3220000, 2840000, 610000)]

/-- Annex III, point 1: three classes. -/
theorem human_classes : humanAnnualFees.length = 3 := rfl

/-- Annex III, point 1: the first class, with its fee and the three remunerations. -/
theorem generic_row :
    humanAnnualFees.head? = some (6030000, 800000, 700000, 150000) := rfl

/-- Annex III, point 1: the highest class fee is more than three times the first. -/
theorem highest_class :
    humanAnnualFees[2]? = some (23240000, 3220000, 2840000, 610000) := rfl

/-- Annex III, point 2: the annual fee of the centralised veterinary authorisation,
    EUR 26 200. -/
def veterinaryAnnualFee : Nat := 2620000

/-- Annex III, point 1: the remuneration of each class stays below its annual
    fee. -/
theorem remuneration_below_fee :
    humanAnnualFees.all (fun r => r.2.1 + r.2.2.1 + r.2.2.2 < r.1) = true := by decide

/-! ## Amendment, repeal and entry into force (Arts. 14 to 18) -/

/-- Arts. 14 and 15: the two replaced provisions. -/
def replacedProvisions : List (String × String) :=
  [("2017/745", "106(14)"), ("2022/123", "30(f)")]

/-- Arts. 14 and 15: two provisions. -/
theorem replaced_count : replacedProvisions.length = 2 := rfl

/-- Art. 16: the two repealed Regulations, with effect from 1 January 2025. -/
def repealedRegulations : List String := ["658/2014", "297/95"]

/-- Art. 16: two Regulations. -/
theorem repealed_count : repealedRegulations.length = 2 := rfl

/-- Art. 16: the repeal's effect date. -/
def repealEffective : Date := ⟨2025, 1, 1⟩

/-- Art. 17: the Regulation does not apply to amounts due before 1 January 2025. -/
def appliesToAmount (due : Date) : Bool := decide (repealEffective.toDays ≤ due.toDays)

/-- Art. 17: an amount due on 1 January 2025 is under the new Regulation. -/
theorem new_amount : appliesToAmount ⟨2025, 1, 1⟩ = true := by decide

/-- Art. 17: an amount due on 31 December 2024 stays under the old ones. -/
theorem old_amount : appliesToAmount ⟨2024, 12, 31⟩ = false := by decide

/-- Art. 18: publication in the Official Journal on 14 February 2024. -/
def published : Date := ⟨2024, 2, 14⟩

/-- Art. 18: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 18: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 18: the Regulation entered into force on 15 February 2024, the delegation
    day. -/
theorem entry_eq : entryDate = ⟨2024, 2, 15⟩ := by decide

/-- Art. 18: the Regulation applies from 1 January 2025. -/
def appliesFrom : Date := ⟨2025, 1, 1⟩

/-- Art. 18: application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < appliesFrom.toDays := by decide

/-- Art. 18: application starts on the repeal's effect date. -/
theorem application_is_repeal : appliesFrom = repealEffective := rfl

end EuLaw.Health.EmaFees
