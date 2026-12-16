import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Minimum action in third countries over anti-money-laundering restrictions:
Commission Delegated Regulation (EU) 2019/758

Source: Commission Delegated Regulation (EU) 2019/758 of 31 January 2019 supplementing
Directive (EU) 2015/849 with regard to regulatory technical standards for the minimum
action and the type of additional measures credit and financial institutions must take
in certain third countries, OJ L 125, 14.5.2019, p. 4, ELI
<http://data.europa.eu/eli/reg_del/2019/758/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the additional measures, including minimum action, where a third country's law
  does not permit the implementation of the Directive's policies and procedures in
  branches or majority-owned subsidiaries.
* Art. 2: four general obligations per third country: (a) assess and record the group
  risk, (b) reflect it in the policies, (c) senior management approval, (d) targeted
  training.
* Art. 3: individual risk assessments where customer due diligence is restricted.
* Art. 4: where customer data sharing or processing is restricted, inform the home
  competent authority without undue delay and at the latest 28 days after identifying
  the restriction.
* Art. 5: disclosure of suspicious-transaction information restricted: minimum action.
* Art. 6: transfer of customer data to the Member States restricted: minimum action.
* Art. 7: record-keeping restricted: inform the authority and keep the records.
* Art. 8: where the measures cannot effectively manage the risk: the branch or
  subsidiary terminates the business relationship (a), does not carry out the occasional
  transaction (b), or closes some or all operations (c); the extent is risk-based.
* Art. 9: entry into force on the twentieth day following publication (OJ of
  14 May 2019, so 3 June 2019); application from 3 September 2019, three months later.

Assumptions: none. Not modelled: the detailed content of the Annexes-free articles 5 to 7
beyond their subject.
-/

namespace EuLaw.Finance.AmlThirdCountries

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Restricted areas (Arts. 3 to 7) -/

/-- The five areas of the Directive's requirements which a third country's law may
    restrict: customer due diligence (Art. 3), group data sharing (Art. 4), suspicious
    transaction disclosure (Art. 5), data transfer to Member States (Art. 6) and
    record-keeping (Art. 7). -/
def restrictedAreas : List String :=
  ["customer due diligence", "group data sharing", "suspicious transaction disclosure",
   "data transfer to Member States", "record-keeping"]

/-- Five restricted areas, each with its article. -/
theorem area_count : restrictedAreas.length = 5 := rfl

/-! ## General obligations (Art. 2) -/

/-- Art. 2: the four general obligations per third country. -/
def generalObligations : List String :=
  ["assess and record the group risk", "reflect the risk in the policies",
   "senior management approval", "targeted training"]

/-- Art. 2: four obligations. -/
theorem obligation_count : generalObligations.length = 4 := rfl

/-- Art. 2(c): senior management approval, needed for the assessment and the
    policies. -/
def approvalOk (forAssessment forPolicies : Bool) : Bool := forAssessment && forPolicies

/-- Art. 2(c): both approvals are required. -/
theorem approval_both (b : Bool) : approvalOk b false = false := by
  cases b <;> rfl

/-- Art. 2(c): with both, the approval is complete. -/
theorem approval_complete : approvalOk true true = true := rfl

/-! ## Notification deadline (Art. 4) -/

/-- Art. 4(1)(a): the notification is due at the latest 28 days after the restriction is identified. -/
def notificationDeadline (identified : Date) : Date := identified.addDays 28

/-- Art. 4: whether a notification is in time. -/
def notifiedInTime (identified notified : Date) : Bool :=
  decide (notified.toDays ≤ (notificationDeadline identified).toDays)

/-- Art. 4: on the 28th day, in time. -/
theorem notified_at_deadline :
    notifiedInTime ⟨2024, 1, 1⟩ ⟨2024, 1, 29⟩ = true := by decide

/-- Art. 4: on the 29th day, late. -/
theorem notified_late : notifiedInTime ⟨2024, 1, 1⟩ ⟨2024, 1, 30⟩ = false := by decide

/-- Art. 4: across a leap February, the deadline still counts 28 days. -/
theorem leap_deadline :
    notificationDeadline ⟨2024, 2, 10⟩ = ⟨2024, 3, 9⟩ := by decide

/-! ## Closure measures (Art. 8) -/

/-- Art. 8(2): the measures where the risk cannot be managed otherwise. -/
inductive Closure where
  /-- Terminate the business relationship. -/
  | terminateRelationship
  /-- Do not carry out the occasional transaction. -/
  | noOccasionalTransaction
  /-- Close some or all of the operations. -/
  | closeOperations
  deriving DecidableEq, Repr

/-- Art. 8(2): three closure measures. -/
def closures : List Closure :=
  [.terminateRelationship, .noOccasionalTransaction, .closeOperations]

/-- Art. 8(2): three. -/
theorem closure_count : closures.length = 3 := rfl

/-- Art. 8(2): the operations may be closed only in part, hence `some or all`. -/
def closeScope (all : Bool) : String := if all then "all operations" else "some operations"

/-- Art. 8(2): closing all operations. -/
theorem close_all : closeScope true = "all operations" := rfl

/-- Art. 8(2): closing some. -/
theorem close_some : closeScope false = "some operations" := rfl

/-- Art. 8(3): the extent of the measures is risk-sensitive: with a higher risk the
    measures needed are at least those of a lower risk. -/
def measuresNeeded (riskLevel : Nat) : Nat := riskLevel

/-- Art. 8(3): the measure scale is monotone in the risk. -/
theorem measures_monotone (a b : Nat) (h : a ≤ b) : measuresNeeded a ≤ measuresNeeded b := h

/-! ## Entry into force and application (Art. 9) -/

/-- Art. 9: publication in the Official Journal on 14 May 2019. -/
def published : Date := ⟨2019, 5, 14⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 9: the Regulation entered into force on 3 June 2019. -/
theorem entry_eq : entryDate = ⟨2019, 6, 3⟩ := by decide

/-- Art. 9: application from 3 September 2019. -/
def appliesFrom : Date := ⟨2019, 9, 3⟩

/-- Art. 9: the three-month deferral of application, as the recitals explain. -/
theorem three_months : appliesFrom = entryDate.addMonths 3 := by decide

/-- Art. 9: application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < appliesFrom.toDays := by decide

end EuLaw.Finance.AmlThirdCountries
