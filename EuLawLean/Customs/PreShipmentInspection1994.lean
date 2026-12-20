import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Council Regulation (EC) No 3287/94: pre-shipment inspections

Source: Council Regulation (EC) No 3287/94 of 22 December 1994 on pre-shipment inspections for
exports from the Community, OJ L 349, 31.12.1994, p. 79,
<https://eur-lex.europa.eu/eli/reg/1994/3287/oj>, text of CELEX 31994R3287 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31994R3287>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: scope, the pre-shipment inspection entities acting for third-country governments.
* Art. 2 and Art. 3: the prior notification, covering physical inspection and price verification.
* Art. 4(a): within five working days of receiving the final documents and completing the
  inspection, the entity issues a Clean Report of Findings or gives detailed reasons.
* Art. 4(c): five kinds of information the entity may not request from exporters.
* Art. 4(d): the grievance procedure.
* Art. 5(b): the price comparison basis has four elements (i) to (iv).
* Art. 6: recourse to other procedures, including Regulation 2641/84.
* Art. 7: disputes at the earliest two working days after the grievances; a three-member panel;
  decisions by majority vote; the decision within eight working days of the request for
  independent review, extendable by agreement.
* Art. 8 and Art. 9: national measures, an official per Member State, technical assistance, and
  information to the WTO Secretariat.
* Art. 10: entry into force on 1 January 1995.

Assumptions and readings:
* Working days are counted with `addWorkingDays`, without holidays.
* The panel majority is read as more votes for than against.
-/

namespace EuLaw.Customs.PreShipmentInspection1994

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 4: the five-working-day report and the excluded information -/

/-- Art. 4(a): the report deadline, five working days.
-/
def reportDeadline (received : Date) : Nat :=
  addWorkingDays [] received.toDays 5

/-- Art. 4(a): the deadline is never before five working days.
-/
theorem report_not_before_five_days (d : Date) : d.toDays + 5 ≤ reportDeadline d :=
  le_addWorkingDays [] d.toDays 5

/-- Art. 4(c): the five kinds of information not to be requested.
-/
inductive ExcludedInformation where
  | patentedProcesses
  | unpublishedTechnicalData
  | internalPricing
  | profitLevels
  | SupplierContracts
  deriving DecidableEq, Repr

/-- Art. 4(c)(i) to (v): the five kinds.
-/
def excludedInformation : List ExcludedInformation :=
  [.patentedProcesses, .unpublishedTechnicalData, .internalPricing, .profitLevels,
   .SupplierContracts]

theorem excludedInformation_count : excludedInformation.length = 5 := rfl

theorem excludedInformation_distinct : excludedInformation.eraseDups.length = 5 := by decide

/-! ## Art. 5: the price comparison basis -/

/-- Art. 5(b): the four elements of the comparison basis.
-/
def priceComparisonBasis : List Nat := [1, 2, 3, 4]

theorem priceComparisonBasis_count : priceComparisonBasis.length = 4 := rfl

/-! ## Art. 7: the panel -/

/-- Art. 7: the size of the panel.
-/
def panelSize : Nat := 3

/-- Art. 7(e): a decision is taken by majority, more votes for than against.
-/
def majority (votesFor votesAgainst : Nat) : Bool :=
  decide (votesAgainst < votesFor)

theorem majority_of_three : majority 2 1 = true := by decide

theorem minority_of_three : majority 1 2 = false := by decide

/-- A single independent expert decides alone, so one vote suffices.
-/
theorem single_expert : majority 1 0 = true := by decide

/-- Art. 7: the earliest start of the procedure, two working days after the grievances.
-/
def earliestStart (grievance : Date) : Nat :=
  addWorkingDays [] grievance.toDays 2

/-- Art. 7(e): the decision deadline, eight working days after the review request.
-/
def reviewDeadline (request : Date) : Nat :=
  addWorkingDays [] request.toDays 8

/-- For the same date, the earliest start is not later than the review deadline.
-/
theorem start_before_deadline (d : Date) : earliestStart d ≤ reviewDeadline d :=
  addWorkingDays_mono [] d.toDays (by decide)

/-- Art. 7(e): the deadline is never before eight working days.
-/
theorem review_not_before_eight_days (d : Date) : d.toDays + 8 ≤ reviewDeadline d :=
  le_addWorkingDays [] d.toDays 8

/-! ## Art. 10: entry into force -/

/-- Art. 10: entry into force, 1 January 1995.
-/
def entryDate : Date := ⟨1995, 1, 1⟩

/-- Adoption date, from the title ("22 December 1994").
-/
def adoptionDate : Date := ⟨1994, 12, 22⟩

/-- Art. 10: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Customs.PreShipmentInspection1994
