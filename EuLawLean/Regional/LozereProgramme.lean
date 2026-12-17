import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1940/81: integrated development programme for Lozère

Source: Council Regulation (EEC) No 1940/81 of 30 June 1981 on the integrated development
programme for the Department of Lozère, consolidated version of 27 October 1987
(`01981R1940-19871027`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01981R1940-19871027>) on 17 December 2026.

## Legal status on 17 December 2026

* A common measure under Regulation 729/70, time-limited: Art. 6(1) as amended by Regulation
  797/85 gives at most seven years from the notification of the Commission's opinion. The
  consolidated text used here is the one in force on 27 October 1987.

## Provisions modelled

* Art. 3(1): the programme period, in principle at most five years, proved shorter than the
  seven years of Art. 6(1).
* Art. 6(1): the measure ends at most seven years after the notification, computed on a date,
  with the notification proved before the end.
* Art. 6(2): the progress report in the fourth year, the Council's extension decision before the
  end of the fifth, proved ordered and inside the measure's duration.
* Arts. 6(3) and 7(1), (2): the 8 million ECU estimated cost to the Fund, the 20 million ECU
  eligible cap with its 604 500 ECU preparation sub-ceiling, and the 40 % reimbursement, proved
  to give exactly the 8 million estimate at the cap, and monotone in the eligible expenditure.
* Art. 7(3): expenditure already aided under the listed instruments is outside the Regulation.
* Art. 9(1): applications for reimbursement before 1 July of the following year, proved after
  the end of the expenditure year.

## Assumptions and readings

* Amounts are in whole units of account (ECU), computed with exact natural arithmetic; the
  reimbursement keeps the integer division by 100, documented by its guard.
* "Not more than seven years" is a period in months under Regulation 1182/71: modelled as
  `addMonths (12 * 7)` on the notification date, holidays not intervening in a month period
  whose end is a date.
* Not modelled: Arts. 1, 2, 4, 5, 8 and 10 (framework, programme content, procedure, committee,
  reporting arrangements and final provisions).
-/

namespace EuLaw.Regional.LozereProgramme

open EuLaw.Time

/-! ## Arts. 3(1) and 6(1): durations -/

/-- Art. 3(1): the programme period should not in principle exceed five years. -/
def programmeMaxYears : Nat := 5

/-- Art. 6(1): the measure lasts not more than seven years from the notification of the
    opinion. -/
def measureMaxYears : Nat := 7

/-- The programme period is shorter than the measure. -/
theorem programme_within_measure : programmeMaxYears < measureMaxYears := by decide

/-- Art. 6(1): the end of the measure, seven years after the notification. -/
def measureEnd (notified : Date) : Date :=
  notified.addMonths (12 * measureMaxYears)

/-- A notification on 1 January 2026 ends the measure on 1 January 2033. -/
theorem measureEnd_example : measureEnd ⟨2026, 1, 1⟩ = ⟨2033, 1, 1⟩ := by decide

/-- The measure ends after the notification. -/
theorem notified_before_end : (⟨2026, 1, 1⟩ : Date) < measureEnd ⟨2026, 1, 1⟩ := by decide

/-! ## Art. 6(2): report and extension decision -/

/-- Art. 6(2): the progress report comes in the fourth year. -/
def progressReportYear : Nat := 4

/-- Art. 6(2): the Council decides on the extension before the end of the fifth year. -/
def extensionDecisionBeforeYear : Nat := 5

/-- The report precedes the decision. -/
theorem progress_before_decision : progressReportYear < extensionDecisionBeforeYear := by decide

/-- The decision falls within the measure's duration. -/
theorem decision_within_measure : extensionDecisionBeforeYear ≤ measureMaxYears := by decide

/-! ## Arts. 6(3) and 7: amounts and reimbursement -/

/-- Art. 6(3): the estimated cost of the measure to the Fund, 8 million ECU. -/
def estimatedFundCost : Nat := 8000000

/-- Art. 7(1): the maximum eligible expenditure, 20 million ECU. -/
def maxEligibleExpenditure : Nat := 20000000

/-- Art. 7(1): of which at most 604 500 ECU for drawing up the programme. -/
def maxPreparationCost : Nat := 604500

/-- Art. 7(2): the Fund reimburses 40 % of the eligible expenditure (integer division). -/
def reimbursement (eligible : Nat) : Nat :=
  eligible * 40 / 100

/-- The preparation ceiling is far below the total. -/
theorem preparation_below_total : maxPreparationCost < maxEligibleExpenditure := by decide

/-- Forty per cent of the maximum eligible expenditure is exactly the estimated cost to the
    Fund: the two figures of the text agree. -/
theorem reimbursement_max_eq_estimate :
    reimbursement maxEligibleExpenditure = estimatedFundCost := by decide

/-- A larger eligible expenditure never reimburses less. -/
theorem reimbursement_mono {a b : Nat} (h : a ≤ b) : reimbursement a ≤ reimbursement b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 40 h)

/-- Art. 7(1): eligible expenditure is capped at 20 million. -/
def eligibleForAid (expenditure : Nat) : Nat :=
  min expenditure maxEligibleExpenditure

/-- Below the cap, the expenditure is kept as it is. -/
theorem below_cap (e : Nat) (h : e ≤ maxEligibleExpenditure) :
    eligibleForAid e = e :=
  Nat.min_eq_left h

/-- Above it, the cap applies. -/
theorem above_cap (e : Nat) (h : maxEligibleExpenditure ≤ e) :
    eligibleForAid e = maxEligibleExpenditure :=
  Nat.min_eq_right h

/-- Art. 7(3): expenditure already aided under the listed instruments is outside the
    Regulation. -/
def inScope (alreadyAided : Bool) : Bool :=
  !alreadyAided

theorem already_aided_out : inScope true = false := rfl

theorem new_expenditure_in : inScope false = true := rfl

/-! ## Art. 9(1): applications for reimbursement -/

/-- Art. 9(1): applications relate to one calendar year's expenditure and are submitted before
    1 July of the following year. -/
def applicationDeadline (year : Nat) : Date :=
  ⟨year + 1, 7, 1⟩

/-- For the expenditure of 2026 the deadline is 1 July 2027, after the year ends. -/
theorem deadline_after_year : (⟨2026, 12, 31⟩ : Date) < applicationDeadline 2026 := by decide

/-! ## Art. 1: the common measure -/

/-- Art. 1(2): the Fund (EAGGF Guidance) co-finances the Title II agricultural measures of the
    programme, once the programme has a favourable Commission opinion under Art. 4(3). -/
def fundParticipates (agriculturalMeasure favourableOpinion : Bool) : Bool :=
  agriculturalMeasure && favourableOpinion

theorem no_opinion_no_fund : fundParticipates true false = false := rfl

theorem infrastructure_not_fund : fundParticipates false true = false := rfl

/-! ## Art. 2: the programme -/

/-- Art. 2: the programme reaches beyond agriculture. -/
def programmeFields : List String :=
  ["agriculture", "marketing and processing", "infrastructure", "tourism", "crafts and industry",
   "complementary activities"]

theorem programmeFields_count : programmeFields.length = 6 := rfl

/-! ## Art. 4: forwarding and opinion -/

/-- Art. 4: France forwards the programme, gives extra information on request, and the
    Commission issues an opinion on it and on any amendment. -/
inductive Step where
  | forwarded | infoOnRequest | opinion
  deriving DecidableEq, Repr

def steps : List Step := [.forwarded, .infoOnRequest, .opinion]

theorem opinion_last : steps.getLast? = some .opinion := rfl

/-! ## Art. 5: agricultural measures -/

/-- Art. 5(1): the six agricultural measures the Fund finances. -/
def fundedMeasures : List String :=
  ["land and pasture improvement", "reparcelling", "cattle and sheep farming structure",
   "chestnut plantation renovation", "winter isolation of farms", "forest clearings"]

theorem fundedMeasures_count : fundedMeasures.length = 6 := rfl

/-- Art. 5(1): premiums per unit of production are excluded from the livestock measure. -/
def livestockEligible (perUnitPremium : Bool) : Bool := !perUnitPremium

theorem headage_excluded : livestockEligible true = false := rfl

/-! ## Art. 8: monitoring -/

/-- Art. 8: the reporting arrangements are fixed in agreement with France, which designates the
    bodies for technical execution. -/
def monitoringAgreed (withFrance bodiesDesignated : Bool) : Bool := withFrance && bodiesDesignated

/-! ## Art. 10: entry into force -/

/-- OJ L 197 of 20 July 1981. -/
def publication : Date := ⟨1981, 7, 20⟩

/-- Art. 10: entry into force on the third day following publication. -/
def entryDate : Date := publication.addDays 3

theorem entry_eq : entryDate = ⟨1981, 7, 23⟩ := by decide

end EuLaw.Regional.LozereProgramme
