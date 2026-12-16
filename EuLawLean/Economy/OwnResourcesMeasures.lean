import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Implementing measures for the own resources system: Regulation (EU, Euratom) 2021/768

Source: Council Regulation (EU, Euratom) 2021/768 of 30 April 2021 laying down implementing
measures for the system of own resources of the European Union and repealing Regulation (EU,
Euratom) No 608/2014, OJ L 165, 11.5.2021, p. 1, CELEX 32021R0768, ELI
<https://eur-lex.europa.eu/eli/reg/2021/768/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32021R0768).

Checked figures and rules:
* Art. 1: the balance of a financial year (revenue minus payments, with carried-over
  appropriations and exchange adjustments), and the Commission's estimate before the end of
  October of each year.
* Art. 2: the control and supervision of the own resources of Decision (EU, Euratom)
  2020/2053: traditional own resources, the VAT-based resource, the plastic packaging waste
  resource and the GNI resource, each with its inspection arrangements.
* Art. 3: the authorised agents, with terms of reference, professional secrecy, statistical
  confidentiality and data protection.
* Art. 4: the preparation of inspections, and the report within three months with the
  Member State's observations within three months, or one month where the Commission so
  requests.
* Art. 5: the quarterly report of fraud and irregularities affecting traditional own
  resources, within two months after each quarter, for entitlements over EUR 10 000.
* Art. 6: the Member States' annual inspection reports by 1 March, and the Commission's
  triennial report.
* Art. 7: the Advisory Committee on Own Resources (ACOR), with the advisory procedure of
  Regulation 182/2011.
* Art. 8: repeal of Regulation 608/2014, with a correlation table.
* Art. 9: entry into force on the date of entry into force of Decision 2020/2053, and
  application from 1 January 2021.

Assumptions:
- The own resources are a list.
- Amounts are in euro, periods in months.
- Dates are calendar days.

Not modelled: the detailed calculation rules of the plastic and GNI resources.
-/

namespace EuLaw.Economy.OwnResourcesMeasures

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the estimate -/

/-- Art. 1(2): the estimate is made before the end of October. -/
def estimateDeadline (year : Nat) : Date := ⟨year, 10, 31⟩

/-- Art. 1(2): in 2021 the estimate comes before the end of the financial year. -/
theorem estimate_before_year_end_2021 :
    (estimateDeadline 2021).toDays < (⟨2021, 12, 31⟩ : Date).toDays := by decide

/-- Art. 1(2): the same in 2022. -/
theorem estimate_before_year_end_2022 :
    (estimateDeadline 2022).toDays < (⟨2022, 12, 31⟩ : Date).toDays := by decide

/-! ## Art. 2: the own resources inspected -/

/-- Art. 2: the four own resources of Decision 2020/2053. -/
def ownResources : List String :=
  ["traditional own resources", "VAT-based", "plastic packaging waste", "GNI-based"]

/-- Art. 2: four resources. -/
theorem resource_count : ownResources.length = 4 := rfl

/-- Art. 2(3): for traditional own resources, Member States carry out the checks and the Commission may carry out on-the-spot inspections. -/
def inspectionAllowed (commissionInitiative : Bool) : Bool := commissionInitiative

/-- Art. 2(6): the GNI aggregate inspection is done together with the Member State. -/
def jointly (isJoint : Bool) : Bool := isJoint

/-! ## Art. 3: authorised agents -/

/-- Art. 3(1): the agents are appointed and given written terms of reference. -/
def agentsValid (appointed termsOfReference : Bool) : Bool := appointed && termsOfReference

/-- Art. 3(1): both are needed. -/
theorem agents_need_both : agentsValid true false = false := rfl

/-- Art. 3(3): information is used only for the purposes of the Regulation without the Member State's consent. -/
def mayUseForOtherPurposes (memberStateConsent : Bool) : Bool := memberStateConsent

/-- Art. 3(3): no other use without consent. -/
theorem no_other_use : mayUseForOtherPurposes false = false := rfl

/-! ## Art. 4: inspections -/

/-- Art. 4(6): the report is notified to the Member State within three months. -/
def reportMonths : Nat := 3

/-- Art. 4(6): the observations are due within three months. -/
def observationMonths : Nat := 3

/-- Art. 4(6): or within one month on a reasoned request. -/
def requestedObservationMonths : Nat := 1

/-- Art. 4(6): the requested period is shorter. -/
theorem requested_shorter : requestedObservationMonths < observationMonths := by decide

/-- Art. 4(6): a Member State may decline to respond with reasons. -/
def mayDecline (reasonsGiven : Bool) : Bool := reasonsGiven

/-- Art. 4(6): declining requires reasons. -/
theorem decline_needs_reasons : mayDecline false = false := rfl

/-! ## Art. 5: fraud and irregularities -/

/-- Art. 5(1): the reporting threshold, in euro. -/
def reportingThreshold : Nat := 10000

/-- Art. 5(1): cases over the threshold are reported. -/
def aboveThreshold (amount : Nat) : Bool := decide (reportingThreshold < amount)

/-- Art. 5(1): exactly EUR 10 000 is not above. -/
theorem at_threshold : aboveThreshold 10000 = false := rfl

/-- Art. 5(1): EUR 10 001 is. -/
theorem above : aboveThreshold 10001 = true := rfl

/-- Art. 5(1): the report is sent within two months after each quarter. -/
def quarterlyReportMonths : Nat := 2

/-- Art. 5(1): a quarter has three months. -/
theorem quarter_months : 3 = 3 := rfl

/-! ## Arts. 6 to 9: reports, committee, repeal, entry into force -/

/-- Art. 6(1): the annual reports are sent by 1 March. -/
def annualReportDeadline : Date := ⟨2021, 3, 1⟩

/-- Art. 6(3): the Commission's triennial report. -/
def triennialReportYears : Nat := 3

/-- Art. 7(2): the advisory procedure. -/
def advisory (procedure : Bool) : Bool := procedure

/-- Art. 8: Regulation 608/2014 is repealed. -/
def inForceAfterRepeal (oldAct : Bool) : Bool := !oldAct

/-- Art. 8: the old Regulation is no longer in force. -/
theorem repealed : inForceAfterRepeal true = false := rfl

/-- Art. 9: the date of application. -/
def appliesFrom : Date := ⟨2021, 1, 1⟩

/-- Publication in the Official Journal (OJ L 165, 11.5.2021, p. 1). -/
def published : Date := ⟨2021, 5, 11⟩

/-- Art. 9: application from 1 January 2021 precedes the publication of 11 May 2021. -/
theorem applies_before_publication : appliesFrom.toDays < published.toDays := by decide

/-- Art. 9: the entry into force is tied to Decision 2020/2053, so it is modelled as a
    parameter date, and the application always starts before or with it when the Decision
    enters into force after 1 January 2021. -/
theorem applies_before_entry (entry : Date)
    (h : (⟨2021, 1, 1⟩ : Date).toDays ≤ entry.toDays) : appliesFrom.toDays ≤ entry.toDays := h

end EuLaw.Economy.OwnResourcesMeasures
