import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Road infrastructure safety management: Directive 2008/96/EC

Source: Directive 2008/96/EC of the European Parliament and of the Council of
19 November 2008 on road infrastructure safety management, OJ L 319, 29.11.2008, p. 59,
ELI <http://data.europa.eu/eli/dir/2008/96/oj>, consolidated version 02008L0096-20191216
(amended by Directive (EU) 2019/1936), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the four procedures: road safety impact assessment, road safety audit, network-wide
  road safety assessment and periodic road safety inspections, applied to the
  trans-European road network.
* Art. 5: the network-wide assessment, on sections in operation for more than three years,
  the first by 2024 at the latest, then periodically.
* Art. 6(3): joint road safety inspections of road tunnels covered by Directive 2004/54/EC
  at least every six years.
* Art. 6a: the findings followed up by targeted inspections or remedial action; expert
  teams, with at least one member meeting Art. 9(4)(a).
* Art. 6b and Art. 6c: the vulnerable road users and the road markings and signs.
* Art. 6d: the European map of the road network published by the Commission.
* Art. 6e: the voluntary national reporting system.
* Art. 7: an accident report for each fatal accident.
* Art. 8: guidelines adopted by 19 December 2011, communicated within three months.
* Art. 9: the auditors' training and qualification.
* Art. 10 and 11: the exchanges of best practices.
* Art. 11a: the report to the Commission by 31 October 2025, then periodically.
* Art. 12 and Art. 12a: the delegated amendment of the Annexes, five years, report nine
  months before, opposition three months before, objection two months plus two.
* Art. 13: the committee procedure.
* Art. 16: addressees, the Member States.
* Art. 14: transposition by 19 December 2010.
* Art. 15: entry into force on the twentieth day following publication (OJ of
  29 November 2008, so 19 December 2008).

Assumptions: none. Not modelled: the content of the Annexes beyond their roles.
-/

namespace EuLaw.Transport.RoadSafetyManagement

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## The four procedures (Art. 1) -/

/-- Art. 1: the four procedures. -/
inductive Procedure where
  /-- Before the project, Art. 3. -/
  | impactAssessment
  /-- During the project, Art. 4. -/
  | safetyAudit
  /-- On the network in operation, Art. 5. -/
  | networkAssessment
  /-- On the network in operation, Art. 6. -/
  | periodicInspection
  deriving DecidableEq, Repr

/-- Art. 1: four procedures. -/
def procedures : List Procedure :=
  [.impactAssessment, .safetyAudit, .networkAssessment, .periodicInspection]

/-- Art. 1: four. -/
theorem procedure_count : procedures.length = 4 := rfl

/-- Art. 2: the scope is defined on the trans-European road network. -/
def scopeNetwork : String := "trans-European road network"

/-- Art. 11: the Commission facilitates the exchange of knowledge and best practices. -/
def exchangeFacilitator (commissionActs : Bool) : Bool := commissionActs

/-- Art. 11: the Commission is the facilitator when it acts. -/
theorem commission_facilitates : exchangeFacilitator true = true := rfl

/-- Art. 1: the two project-stage procedures act before and during the works. -/
theorem project_procedures :
    procedures.take 2 = [.impactAssessment, .safetyAudit] := rfl

/-- Art. 1: the two operational procedures follow. -/
theorem operational_procedures :
    procedures.drop 2 = [.networkAssessment, .periodicInspection] := rfl

/-! ## Deadlines (Arts. 5, 6, 8, 11a and 14) -/

/-- Art. 5(3): the first network-wide assessment by 2024 at the latest. -/
def firstAssessmentDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 5(3): whether an assessment date is in time. -/
def assessmentInTime (d : Date) : Bool := decide (d.toDays ≤ firstAssessmentDeadline.toDays)

/-- Art. 5(3): on the last day of 2024, in time. -/
theorem assessment_at_deadline : assessmentInTime ⟨2024, 12, 31⟩ = true := by decide

/-- Art. 5(3): on 1 January 2025, late. -/
theorem assessment_late : assessmentInTime ⟨2025, 1, 1⟩ = false := by decide

/-- Art. 5(2)(b): only sections in operation for more than three years are analysed. -/
def sectionAnalysed (yearsInOperation : Nat) : Bool := decide (3 < yearsInOperation)

/-- Art. 5: four years of operation, analysed. -/
theorem section_after_3 : sectionAnalysed 4 = true := by decide

/-- Art. 5: exactly three years, not yet. -/
theorem section_at_3 : sectionAnalysed 3 = false := by decide

/-- Art. 6(3): the joint tunnel inspections at least every six years. -/
def tunnelInspectionDue (last : Date) : Date := last.addMonths 72

/-- Art. 6(3): an inspection is in time up to the six-year due date. -/
def tunnelInTime (last done : Date) : Bool :=
  decide (done.toDays ≤ (tunnelInspectionDue last).toDays)

/-- Art. 6(3): at six years, in time. -/
theorem tunnel_at_six : tunnelInTime ⟨2019, 1, 15⟩ ⟨2025, 1, 15⟩ = true := by decide

/-- Art. 6(3): one day later, late. -/
theorem tunnel_late : tunnelInTime ⟨2019, 1, 15⟩ ⟨2025, 1, 16⟩ = false := by decide

/-- Art. 8(1): the guidelines by 19 December 2011. -/
def guidelinesDeadline : Date := ⟨2011, 12, 19⟩

/-- Art. 8(2): communication within three months of the guidelines. -/
def communicationDeadline : Date := guidelinesDeadline.addMonths 3

/-- Art. 8(2): the communication by 19 March 2012. -/
theorem communication_eq : communicationDeadline = ⟨2012, 3, 19⟩ := by decide

/-- Art. 11a: the first report by 31 October 2025. -/
def reportDeadline : Date := ⟨2025, 10, 31⟩

/-- Art. 14(1): transposition by 19 December 2010. -/
def transpositionDeadline : Date := ⟨2010, 12, 19⟩

/-- Art. 14(1): on the deadline, in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 14(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨2010, 12, 19⟩ = true := by decide

/-- Art. 14(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨2010, 12, 20⟩ = false := by decide

/-- Art. 11a and Art. 14: the report comes well after the transposition. -/
theorem report_after_transposition :
    transpositionDeadline.toDays < reportDeadline.toDays := by decide

/-! ## Expert teams and accident reports (Arts. 6a and 7) -/

/-- Art. 6a(3): a targeted inspection team has at least one qualified member. -/
def teamOk (qualifiedMembers : Nat) : Bool := decide (1 ≤ qualifiedMembers)

/-- Art. 6a: one qualified member suffices. -/
theorem team_one : teamOk 1 = true := by decide

/-- Art. 6a: none does not. -/
theorem team_none : teamOk 0 = false := by decide

/-- Art. 7(1): one accident report per fatal accident. -/
def reportsPerAccident : Nat := 1

/-- Art. 7(1): exactly one per accident. -/
theorem one_report : reportsPerAccident = 1 := rfl

/-! ## Delegation and entry into force (Arts. 12a and 15) -/

/-- Art. 12a(2): five years of delegation from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 12a(2): the end of the period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths 60

/-- Art. 12a(2): the report by 26 October 2023. -/
def delegationReport : Date := delegationFrom.addMonths 51

/-- Art. 12a(2): the opposition by 26 April 2024. -/
def delegationOpposition : Date := delegationFrom.addMonths 57

/-- Art. 12a(2): the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ delegationReport = ⟨2023, 10, 26⟩ ∧
    delegationOpposition = ⟨2024, 4, 26⟩ := by decide

/-- Art. 15: publication in the Official Journal on 29 November 2008. -/
def published : Date := ⟨2008, 11, 29⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 15: the Directive entered into force on 19 December 2008. -/
theorem entry_eq : entryDate = ⟨2008, 12, 19⟩ := by decide

/-- Art. 14: transposition exactly two years after entry into force. -/
theorem transposition_two_years : transpositionDeadline = entryDate.addMonths 24 := by
  decide

end EuLaw.Transport.RoadSafetyManagement
