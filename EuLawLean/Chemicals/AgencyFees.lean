import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fees and charges payable to ECHA: Commission Regulation (EC) No 340/2008

Source: Commission Regulation (EC) No 340/2008 of 16 April 2008 on the fees and charges
payable to the European Chemicals Agency pursuant to Regulation (EC) No 1907/2006 of the
European Parliament and of the Council on the Registration, Evaluation, Authorisation and
Restriction of Chemicals (REACH), OJ L 107, 17.4.2008, p. 6, CELEX 32008R0340, ELI
<https://eur-lex.europa.eu/eli/reg/2008/340/oj>, consolidated version 02008R0340-20251105
(amended by Regulations 254/2013, 211/2014, 2015/864, 2018/895, 2021/876 and 2025/2221),
retrieved from CELLAR on 16 December 2026. The REACH Regulation itself is modelled in
`EuLawLean/Chemicals/Registration.lean` and the other REACH modules, which list the fees
under Title IX as not modelled.

Checked figures and rules:
* Art. 1: the Regulation sets the amounts, and rules for payment, of the fees and charges
  levied by the Agency as provided for in REACH.
* Art. 2: SME, medium, small and micro enterprise per Recommendation 2003/361/EC.
* Art. 3: registration fees under Arts. 6, 7 and 11 of REACH: no fee for a 1 to 10 tonne
  registration containing all Annex VII information (Art. 74(2) of REACH), a fee otherwise
  and for 10 tonnes or more (Annex I); reduced fee for joint submissions, individual fee
  where a registrant submits part of the information separately; SME fee per Table 2;
  payment within 14 calendar days of the invoice, 30 days for pre-registered substances
  submitted in the two months before the Art. 23 deadline; a second deadline and then
  rejection, without refund.
* Art. 4: the same for on-site and transported isolated intermediates (Annex II), with the
  fees of Art. 3 where Art. 10 of REACH applies; Art. 5: updates, with eleven fee-free cases
  (a) to (k), tonnage updates (Annex III Tables 1 and 2), other updates (Tables 3 and 4), per
  item for access changes and per study summary, joint and SME reductions, the SME test on
  the new entity for identity changes, 14 days of payment, a second deadline that can be
  extended on request before its expiry, and rejection without refund.
* Art. 6: per-item fees for Art. 10(a)(xi) requests (Annex IV), joint and lead-registrant
  reductions, the SME table, and the date of receipt as the date the fee is received.
* Art. 7: PPORD notifications and extension requests (Annex V Tables 1 and 2), with the SME
  reductions, payment within 7 days (fee) and 30 days (charge), then rejection.
* Art. 8: authorisation applications: base fee for one substance and one use (Annex VI), an
  additional fee per additional use or substance of a group, no additional fee for several
  applicants, the highest fee where the applicants differ in size, one invoice, and the
  medium, small and micro enterprise tables 2, 3 and 4.
* Art. 9: review reports under Art. 61 of REACH, with the same base and additional charges
  (Annex VII) and enterprise tables.
* Art. 10: appeal fees (Annex VIII), SME reduction, no refund if the appeal is inadmissible,
  refund on rectification or success, the appeal not received before the fee.
* Art. 11: other charges for administrative services (30 days, then a second deadline and
  rejection) and technical services (paid before the service), no charge for the Helpdesk and
  the support to Member States, and the Management Board's classification with a favourable
  Commission opinion.
* Art. 12: for an only representative, the SME test uses the represented non-Community
  manufacturer's headcount, turnover and balance sheet.
* Art. 13: the reduction or waiver must be claimed at submission, the Agency may require
  evidence at any time (certified translation), and an unjustified claim pays the full fee
  plus an administrative charge.
* Art. 14: the transfers to Member States for six tasks (a) to (f), split between rapporteur
  and co-rapporteur, with the amounts and maximum proportion fixed by the Management Board.
* Art. 15: the principles of economy, efficiency and effectiveness for experts' payments.
* Art. 16: payment in euro, after an invoice (except under Art. 10), by transfer.
* Art. 17: invoice number in the reference field (appellant identity for Art. 10), and an
  unidentifiable payment refunded after a deadline to state its purpose.
* Art. 18: the date of payment is the deposit of the full amount; the payment is in time if
  the transfer was ordered before the deadline with documentary evidence (SWIFT report).
* Art. 19: a deadline is observed only with the full amount, and under-payments may be
  attributed to any transaction of a grouped invoice.
* Art. 20: refund of amounts paid in excess, not below EUR 100 unless requested, and never
  counted towards future payments.
* Art. 21: a specific provisional estimate of fee income, separate from the subsidy.
* Art. 22: annual review by inflation (HICP, Regulation 2494/95), first by 1 June 2009, and
  the Commission's review by 31 January 2015.
* Art. 23: entry into force on the third day following publication (OJ of 17 April 2008, so
  20 April 2008).

Assumptions:
* The fee amounts of Annexes I to VIII are data not modelled here; the tables are referred to
  by number, and a fee is compared with the standard one as a parameter.
* The tonnage bands are read as in REACH Annex I: "1 to 10 tonnes" excludes 10, the next band
  starting there.
* Days are calendar days as the act states them, without Regulation 1182/71 working-day
  rules (the act says calendar days where it matters).
* The enterprise sizes are the four of Recommendation 2003/361/EC.

Not modelled: the Annexes (fee tables), and the detailed attribution criteria of Art. 19(2),
left to the Management Board.
-/

namespace EuLaw.Chemicals.AgencyFees

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 2 and 12: enterprise sizes -/

/-- Art. 2: the enterprise sizes of Recommendation 2003/361/EC. -/
inductive EnterpriseSize where
  | micro
  | small
  | medium
  | large
  deriving DecidableEq, Repr

/-- Size rank, smallest first. -/
def sizeRank : EnterpriseSize → Nat
  | .micro => 0
  | .small => 1
  | .medium => 2
  | .large => 3

/-- Art. 2(1): an SME is a micro, small or medium enterprise. -/
def isSme : EnterpriseSize → Bool
  | .micro => true
  | .small => true
  | .medium => true
  | .large => false

/-- Art. 2: a large enterprise is not an SME. -/
theorem large_not_sme : isSme .large = false := rfl

/-- Art. 2: a medium enterprise is an SME. -/
theorem medium_sme : isSme .medium = true := rfl

/-- Art. 2: the sizes are ordered micro, small, medium, large. -/
theorem sizes_ordered :
    sizeRank .micro < sizeRank .small ∧ sizeRank .small < sizeRank .medium ∧
      sizeRank .medium < sizeRank .large := by decide

/-- Art. 12: for an only representative, the SME reduction follows the represented
    manufacturer, not the representative. -/
def smeReductionOnlyRep (represented : EnterpriseSize) (_own : EnterpriseSize) : Bool :=
  isSme represented

/-- Art. 12: a micro representative of a large manufacturer gets no reduction. -/
theorem only_rep_no_reduction : smeReductionOnlyRep .large .micro = false := rfl

/-- Art. 12: a large representative of a micro manufacturer gets the reduction. -/
theorem only_rep_reduction : smeReductionOnlyRep .micro .large = true := rfl

/-! ## Arts. 3 and 4: registration fees and payment -/

/-- Art. 3(1): the 1 to 10 tonne band excludes 10 tonnes (REACH Annex I). -/
def oneToTenTonnes (tonnes : Nat) : Bool := decide (tonnes < 10)

/-- Art. 3(1) and (2): a fee is due except for a 1 to 10 tonne registration with all the
    Annex VII information. -/
def registrationFeeDue (tonnes : Nat) (annexVIIComplete : Bool) : Bool :=
  !(oneToTenTonnes tonnes && annexVIIComplete)

/-- Art. 3(1): no fee at 9 tonnes with complete information. -/
theorem no_fee_9_complete : registrationFeeDue 9 true = false := rfl

/-- Art. 3(2): a fee at 9 tonnes without the Annex VII information. -/
theorem fee_9_incomplete : registrationFeeDue 9 false = true := rfl

/-- Art. 3(2): a fee from 10 tonnes, even with the Annex VII information. -/
theorem fee_10_complete : registrationFeeDue 10 true = true := rfl

/-- Art. 3(2): a fee above the first bands. -/
theorem fee_high_tonnage : registrationFeeDue 1000 true = true := rfl

/-- Art. 3(3): the reduced fee of a joint submission, unless the registrant submits part of
    the information separately. -/
def jointFeeReduction (joint separateInfo : Bool) : Bool := joint && !separateInfo

/-- Art. 3(3): a joint submission without separate information pays the reduced fee. -/
theorem joint_reduced : jointFeeReduction true false = true := rfl

/-- Art. 3(3): separate information means the individual fee. -/
theorem separate_info_individual : jointFeeReduction true true = false := rfl

/-- Art. 3(3): a non-joint submission never gets the joint reduction. -/
theorem not_joint_no_reduction (s : Bool) : jointFeeReduction false s = false := rfl

/-- Art. 3(5): payment within 14 calendar days, or 30 for pre-registered substances in the
    two months before the Art. 23 deadline. -/
def invoiceDays (preRegisteredInWindow : Bool) : Nat :=
  if preRegisteredInWindow then 30 else 14

/-- Art. 3(5): 30 days for the pre-registered substances. -/
theorem preregistered_30 : invoiceDays true = 30 := rfl

/-- Art. 3(5): 14 days otherwise. -/
theorem ordinary_14 : invoiceDays false = 14 := rfl

/-- Art. 3(5): the pre-registration window is longer. -/
theorem preregistered_longer : invoiceDays false < invoiceDays true := by decide

/-- Art. 3(6): after the first deadline, the Agency sets a second one; unpaid after it, the
    registration is rejected. -/
def rejectedForNonPayment (paidFirst paidSecond : Bool) : Bool := !paidFirst && !paidSecond

/-- Art. 3(6): payment within the first deadline avoids rejection. -/
theorem first_payment_accepted (s : Bool) : rejectedForNonPayment true s = false := rfl

/-- Art. 3(6): payment within the second deadline avoids rejection. -/
theorem second_payment_accepted : rejectedForNonPayment false true = false := rfl

/-- Art. 3(6): no payment at either deadline means rejection. -/
theorem unpaid_rejected : rejectedForNonPayment false false = true := rfl

/-- Art. 3(7): fees paid before a rejection are not refunded. -/
def refundedOnRejection (rejected : Bool) : Bool := !rejected

/-- Art. 3(7): after a rejection nothing is refunded. -/
theorem no_refund_after_rejection : refundedOnRejection true = false := rfl

/-- Art. 3(4): the fee, reduced for an SME. -/
def feeCents (standard sme : Nat) (isSmeFiler : Bool) : Nat :=
  if isSmeFiler then sme else standard

/-- Art. 3(4): the SME fee is not above the standard one (Table 2 amounts are lower). -/
theorem sme_fee_le_standard (standard sme : Nat) (h : sme ≤ standard) (b : Bool) :
    feeCents standard sme b ≤ standard := by
  cases b
  · exact Nat.le_refl _
  · exact h

/-! ## Art. 5: updates of a registration -/

/-- The updates of a registration: the eleven fee-free ones of Art. 5(1) and two charged
    ones. -/
inductive UpdateKind where
  /-- (a) from a higher to a lower tonnage range. -/
  | lowerTonnage
  /-- (b) from a lower to a higher range already paid. -/
  | higherTonnageAlreadyPaid
  /-- (c) a change of status or identity without a change of legal personality. -/
  | registrantStatus
  /-- (d) a change in the composition. -/
  | composition
  /-- (e) new uses. -/
  | newUses
  /-- (f) new risks. -/
  | newRisks
  /-- (g) classification and labelling. -/
  | classification
  /-- (h) the chemical safety report. -/
  | chemicalSafetyReport
  /-- (i) guidance on safe use. -/
  | safeUseGuidance
  /-- (j) a test to be developed. -/
  | testToBeDeveloped
  /-- (k) access to previously confidential information. -/
  | accessRequest
  /-- A tonnage update not already paid. -/
  | tonnageUpdate
  /-- Any other charged update. -/
  | otherUpdate
  deriving DecidableEq, Repr

/-- Art. 5(1): the eleven fee-free updates. -/
def freeUpdates : List UpdateKind :=
  [.lowerTonnage, .higherTonnageAlreadyPaid, .registrantStatus, .composition, .newUses,
    .newRisks, .classification, .chemicalSafetyReport, .safeUseGuidance, .testToBeDeveloped,
    .accessRequest]

/-- Art. 5(1): eleven updates are free. -/
theorem free_update_count : freeUpdates.length = 11 := rfl

/-- Art. 5(1)(a): a lower tonnage range is free. -/
theorem lower_tonnage_free : UpdateKind.lowerTonnage ∈ freeUpdates := by decide

/-- Art. 5(2): a tonnage update is charged. -/
theorem tonnage_update_not_free : UpdateKind.tonnageUpdate ∉ freeUpdates := by decide

/-- Art. 5(4): after an identity change, the SME reduction follows the new entity. -/
def reductionAfterIdentityChange (newEntity : EnterpriseSize) : Bool := isSme newEntity

/-- Art. 5(4): a new large entity loses the reduction. -/
theorem identity_change_to_large : reductionAfterIdentityChange .large = false := rfl

/-- Art. 5(5): the payment deadline for updates, in days. -/
def updatePaymentDays : Nat := 14

/-- Art. 5(6): an extension of the second deadline is possible only if requested before it
    expires. -/
def extensionGranted (requestedBeforeExpiry : Bool) : Bool := requestedBeforeExpiry

/-- Art. 5(6): a late request gets no extension. -/
theorem late_extension_refused : extensionGranted false = false := rfl

/-! ## Arts. 6 to 10: requests, PPORD, authorisations, reviews and appeals -/

/-- Art. 6(2): a per-item fee, for example for two study summaries. -/
def perItemFee (items unit : Nat) : Nat := items * unit

/-- Art. 6(2): two items cost twice one. -/
theorem two_items (unit : Nat) : perItemFee 2 unit = 2 * perItemFee 1 unit := by
  simp [perItemFee]

/-- Art. 6(5): the request is received when its fee is. -/
def requestReceived (feeReceived : Bool) : Bool := feeReceived

/-- Art. 6(5): no fee, no receipt of the request. -/
theorem no_fee_no_receipt : requestReceived false = false := rfl

/-- Art. 7(3): the PPORD fee is paid within 7 days. -/
def ppordFeeDays : Nat := 7

/-- Art. 7(3): the extension charge is paid within 30 days. -/
def ppordChargeDays : Nat := 30

/-- Art. 7(3): the charge deadline is longer than the fee one. -/
theorem ppord_charge_longer : ppordFeeDays < ppordChargeDays := by decide

/-- Art. 8(2): the authorisation fee: a base fee for one substance and one use, plus one
    unit per additional use and per additional substance of a group, whatever the number of
    applicants. -/
def authorisationFee (_applicants : Nat) (base perUse perSubstance uses substances : Nat) :
    Nat :=
  base + perUse * (uses - 1) + perSubstance * (substances - 1)

/-- Art. 8(2): no additional fee for several applicants. -/
theorem applicants_irrelevant (a b base pu ps u s : Nat) :
    authorisationFee a base pu ps u s = authorisationFee b base pu ps u s := rfl

/-- Art. 8(2): one use of one substance pays the base fee. -/
theorem base_only : authorisationFee 1 1000 100 100 1 1 = 1000 := by decide

/-- Art. 8(2): an additional use costs one more unit. -/
theorem additional_use : authorisationFee 1 1000 100 100 2 1 = 1100 := by decide

/-- Art. 8(3): the reduced fee table of an enterprise size (`none`: the standard tables of
    Annex VI). -/
def reducedFeeTable : EnterpriseSize → Option Nat
  | .micro => some 4
  | .small => some 3
  | .medium => some 2
  | .large => none

/-- Art. 8(3): a large enterprise has no reduced table. -/
theorem large_no_reduced_table : reducedFeeTable .large = none := rfl

/-- Art. 8(3): the micro enterprises use Table 4. -/
theorem micro_table : reducedFeeTable .micro = some 4 := rfl

/-- Art. 8(3): the smaller the enterprise, the more reduced the table. -/
theorem smaller_more_reduced :
    (reducedFeeTable .medium).any (fun t => t > 3) = false ∧
      (reducedFeeTable .micro).any (fun t => t > 3) = true := by decide

/-- Art. 8(4): the application is received when its fee is. -/
def applicationReceived (feeReceived : Bool) : Bool := feeReceived

/-- Art. 8(4): no fee, no receipt. -/
theorem no_fee_no_application : applicationReceived false = false := rfl

/-- Art. 10(4): the appeal fee is refunded on rectification or if the appeal succeeds. -/
def appealFeeRefunded (rectified succeeded : Bool) : Bool := rectified || succeeded

/-- Art. 10(4): an unsuccessful appeal is not refunded. -/
theorem appeal_not_refunded : appealFeeRefunded false false = false := rfl

/-- Art. 10(4): a successful appeal is refunded. -/
theorem appeal_refunded : appealFeeRefunded false true = true := rfl

/-- Art. 10(5): the appeal is received when the fee is. -/
def appealReceived (feeReceived : Bool) : Bool := feeReceived

/-- Art. 10(5): an appeal without its fee is not received. -/
theorem appeal_without_fee_not_received : appealReceived false = false := rfl

/-! ## Art. 11: other charges -/

/-- Art. 11: the deadline for administrative charges, in days. -/
def administrativeChargeDays : Nat := 30

/-- Art. 11: administrative charges are paid within 30 days, technical ones before the
    service. -/
inductive ChargeKind where
  | administrative
  | technical
  deriving DecidableEq, Repr

/-- Art. 11: the payment deadline, in days after the invoice (0: before the service). -/
def chargeDeadline : ChargeKind → Nat
  | .administrative => 30
  | .technical => 0

/-- Art. 11(2): 30 days for administrative charges. -/
theorem admin_charge_30 : chargeDeadline .administrative = 30 := rfl

/-- Art. 11(4): technical charges are paid before the service. -/
theorem technical_before_service : chargeDeadline .technical = 0 := rfl

/-- Art. 11(3): a second deadline, then the request is rejected. -/
def requestRejected (paidFirst paidSecond : Bool) : Bool := !paidFirst && !paidSecond

/-- Art. 11(3): paying within the second deadline avoids the rejection. -/
theorem second_deadline_saves : requestRejected false true = false := rfl

/-- Art. 11(1): no charge for the Helpdesk and the support to Member States. -/
def chargeable (helpdesk memberStateSupport : Bool) : Bool := !helpdesk && !memberStateSupport

/-- Art. 11(1): the support to Member States is free. -/
theorem support_free : chargeable false true = false := rfl

/-- Art. 11(1): a service outside those two is chargeable. -/
theorem other_service_chargeable : chargeable false false = true := rfl

/-! ## Art. 13: reductions and fee waiver -/

/-- Art. 13(1): a reduction is granted only if claimed at submission and justified. -/
def reductionGranted (claimedAtSubmission entitled : Bool) : Bool :=
  claimedAtSubmission && entitled

/-- Art. 13(1): an entitled person who did not claim gets no reduction. -/
theorem unclaimed_no_reduction : reductionGranted false true = false := rfl

/-- Art. 13(4): an unjustified claim pays the full amount. -/
def amountOwed (full reduced : Nat) (entitled : Bool) : Nat :=
  if entitled then reduced else full

/-- Art. 13(4): without proof of entitlement the full fee is due. -/
theorem full_fee_without_proof (full reduced : Nat) : amountOwed full reduced false = full := rfl

/-! ## Arts. 14 and 15: transfers and remuneration -/

/-- Art. 14(1): the six tasks for which fees are transferred to Member States. -/
inductive TransferTask where
  | evaluationConcluded
  | riskRapporteurAuthorisation
  | socioRapporteurAuthorisation
  | riskRapporteurRestrictions
  | socioRapporteurRestrictions
  | otherTasks
  deriving DecidableEq, Repr

/-- Art. 14(1): the six tasks. -/
def transferTasks : List TransferTask :=
  [.evaluationConcluded, .riskRapporteurAuthorisation, .socioRapporteurAuthorisation,
    .riskRapporteurRestrictions, .socioRapporteurRestrictions, .otherTasks]

/-- Art. 14(1): six tasks. -/
theorem transfer_task_count : transferTasks.length = 6 := rfl

/-- Art. 14(1): the transfer is split between rapporteur and co-rapporteur. -/
def transferShares (coRapporteur : Bool) (total : Nat) : Nat × Nat :=
  if coRapporteur then (total / 2, total - total / 2) else (total, 0)

/-- Art. 14(1): the shares always add up to the total transferred. -/
theorem transfer_total (c : Bool) (t : Nat) :
    (transferShares c t).1 + (transferShares c t).2 = t := by
  cases c with
  | false => simp [transferShares]
  | true =>
      show t / 2 + (t - t / 2) = t
      exact Nat.add_sub_of_le (Nat.div_le_self t 2)

/-- Art. 15: the Management Board applies the budgetary principles of economy, efficiency
    and effectiveness. -/
def principled (economy efficiency effectiveness : Bool) : Bool :=
  economy && efficiency && effectiveness

/-- Art. 15: all three principles are needed. -/
theorem principles_needed (h e f : Bool) (hp : principled h e f = true) :
    h = true ∧ e = true ∧ f = true := by
  have h' := hp
  simp only [principled, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-! ## Arts. 16 to 19: payment -/

/-- Art. 17(2): a payment whose purpose is identified, or notified in time, is valid. -/
def paymentValid (purposeIdentifiable notifiedInTime : Bool) : Bool :=
  purposeIdentifiable || notifiedInTime

/-- Art. 17(2): an unidentifiable payment without a timely notification is invalid. -/
theorem invalid_payment : paymentValid false false = false := rfl

/-- Art. 17(2): an unidentifiable payment notified in time is valid. -/
theorem notified_payment : paymentValid false true = true := rfl

/-- Art. 18(2): a payment is in time if the transfer was ordered before the deadline and is
    evidenced. -/
def timely (orderedBeforeDeadline evidenced : Bool) : Bool :=
  orderedBeforeDeadline && evidenced

/-- Art. 18(2): an order without evidence is not enough. -/
theorem order_without_evidence : timely true false = false := rfl

/-- Art. 18(2): the evidenced order is in time. -/
theorem timely_with_evidence : timely true true = true := rfl

/-- Art. 19(1): a deadline is observed only with the full amount. -/
def deadlineObserved (paid due : Nat) : Bool := decide (due ≤ paid)

/-- Art. 19(1): an under-payment misses the deadline. -/
theorem underpayment_misses : deadlineObserved 99 100 = false := rfl

/-- Art. 19(1): the full amount meets it. -/
theorem full_payment_meets : deadlineObserved 100 100 = true := rfl

/-! ## Arts. 20 and 21: refunds and estimate -/

/-- Art. 20(1): an excess is refunded if requested or if at least EUR 100. -/
def excessRefunded (excessCents : Nat) (requested : Bool) : Bool :=
  requested || decide (10000 ≤ excessCents)

/-- Art. 20(1): below EUR 100 and not requested, no refund. -/
theorem small_excess_not_refunded : excessRefunded 9999 false = false := rfl

/-- Art. 20(1): below EUR 100 but requested, refunded. -/
theorem small_excess_on_request : excessRefunded 9999 true = true := rfl

/-- Art. 20(1): EUR 100 or more is refunded. -/
theorem large_excess_refunded : excessRefunded 10000 false = true := rfl

/-- Art. 21: the fee income is estimated separately from the subsidy. -/
def separateEstimate (fees subsidy : Nat) : Nat × Nat := (fees, subsidy)

/-- Art. 21: the fee estimate is the first component, whatever the subsidy. -/
theorem fee_estimate_separate (f s : Nat) : (separateEstimate f s).1 = f := rfl

/-- Art. 21: the total income is the sum of both. -/
theorem total_income (f s : Nat) : (separateEstimate f s).1 + (separateEstimate f s).2 = f + s :=
  rfl

/-! ## Art. 22: review -/

/-- Art. 22(1): the fee indexed by inflation, in basis points. -/
def indexedFee (fee inflationBp : Nat) : Nat := fee + fee * inflationBp / 10000

/-- Art. 22(1): a higher inflation rate never lowers the fee. -/
theorem indexedFee_mono (fee a b : Nat) (h : a ≤ b) : indexedFee fee a ≤ indexedFee fee b :=
  Nat.add_le_add_left (Nat.div_le_div_right (Nat.mul_le_mul_left fee h)) fee

/-- Art. 22(1): the first review date. -/
def firstReview : Date := ⟨2009, 6, 1⟩

/-- Art. 22(2): the Commission's review date. -/
def commissionReview : Date := ⟨2015, 1, 31⟩

/-- Art. 22: the first review precedes the Commission's review. -/
theorem first_before_commission_review : firstReview.toDays < commissionReview.toDays := by
  decide

/-! ## Art. 23: entry into force -/

/-- Publication in the Official Journal (OJ L 107, 17.4.2008, p. 6). -/
def published : Date := ⟨2008, 4, 17⟩

/-- Art. 23: entry into force on the third day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 23: entry into force is three days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 23: entry into force on 20 April 2008. -/
theorem inForce_day : inForce.toDays = (⟨2008, 4, 20⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Chemicals.AgencyFees
