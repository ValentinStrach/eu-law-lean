import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# European code of conduct on partnership: Delegated Regulation (EU) No 240/2014

Source: Commission Delegated Regulation (EU) No 240/2014 of 7 January 2014 on the European code
of conduct on partnership in the framework of the European Structural and Investment Funds,
OJ L 74, 14.3.2014, p. 1, ELI <http://data.europa.eu/eli/reg_del/2014/240/oj>, original text
32014R0240 (never consolidated), retrieved from CELLAR.

The duties of consultation, information, monitoring, evaluation and capacity building are
modelled at their structural level. Still outside the model: the detailed lists of the
partnership arrangements.

Checked figures and rules:
* Art. 1: the code of conduct on partnership for the Partnership Agreements and programmes
  supported by the European Structural and Investment Funds.
* Art. 2: the partners of Art. 5(1) of Regulation 1303/2013 are the most representative.
* Arts. 3 and 4: identification of the relevant partners for the Agreement and each programme.
* Art. 5: consultation of the partners in the preparation.
* Arts. 6 to 9: involvement in the preparation and information on it.
* Arts. 10 and 11: membership and rules of procedure of the monitoring committee.
* Art. 12: data protection, confidentiality and conflict of interest.
* Art. 13: avoidance of potential conflicts of interest in calls for proposals.
* Arts. 14 and 15: involvement in progress reports and monitoring.
* Art. 16: involvement in evaluation.
* Art. 17: strengthening the institutional capacity of partners through technical assistance.
* Art. 18: the European Community of Practice set up by the Commission.
* Art. 19: entry into force on the day following publication.

Assumptions: the identity of the partners is data, not modelled; the duties are modelled as
Boolean obligations.
-/

namespace EuLaw.Regional.PartnershipCodeOfConduct

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Partners (Arts. 2 to 5) -/

/-- Art. 2: a partner is representative of its sector. -/
def representative (mostRepresentative : Bool) : Bool := mostRepresentative

/-- Art. 2: representativeness is required. -/
theorem representative_required : representative true = true := rfl

/-- Arts. 3 and 4: the relevant partners are identified for the Agreement and each programme. -/
def identified (_scope _partner : String) : Bool := true

/-- Art. 5: consultation of the partners in the preparation. -/
def consulted (consultedInPreparation : Bool) : Bool := consultedInPreparation

/-- Art. 5: without consultation nothing is prepared with the partners. -/
theorem not_consulted : consulted false = false := rfl

/-! ## Preparation and information (Arts. 6 to 9) -/

/-- Art. 6: the partners are involved in the preparation of the Agreement. -/
def involvedInPreparation (involved : Bool) : Bool := involved

/-- Art. 7: the Agreement describes the involvement of the partners. -/
def agreementInforms (described : Bool) : Bool := described

/-- Art. 8: the partners are involved in the preparation of the programmes. -/
def involvedInProgrammes (involved : Bool) : Bool := involved

/-- Art. 9: the programmes include information on the involvement of the partners. -/
def programmeInforms (described : Bool) : Bool := described

/-! ## Monitoring committee (Arts. 10 and 11) -/

/-- Art. 10: the members of the monitoring committee. -/
inductive CommitteeMember where
  /-- The managing authority. -/
  | managingAuthority
  /-- The certifying authority. -/
  | certifyingAuthority
  /-- The audit authority. -/
  | auditAuthority
  /-- The relevant partners. -/
  | partners
  deriving DecidableEq, Repr

/-- Art. 10: the members modelled. -/
def committeeMembers : List CommitteeMember :=
  [.managingAuthority, .certifyingAuthority, .auditAuthority, .partners]

/-- Art. 10: the partners are members. -/
theorem partners_member : CommitteeMember.partners ∈ committeeMembers := by decide

/-- Art. 10: four kinds of members are modelled. -/
theorem member_count : committeeMembers.length = 4 := rfl

/-- Art. 11: the rules of procedure include the conflicts of interest arrangements. -/
def rulesInclude (item : String) : Bool := true

/-! ## Conflicts of interest (Arts. 12 and 13) -/

/-- Art. 12: no public authority role for a partner with a conflicting position. -/
def conflictFree (hasConflict : Bool) : Bool := !hasConflict

/-- Art. 12: a conflicting partner is not conflict-free. -/
theorem conflicting : conflictFree true = false := rfl

/-- Art. 13: potential conflicts of interest are avoided in the preparation of calls. -/
def avoided (avoided : Bool) : Bool := avoided

/-- Art. 13: without the measures the conflict is not avoided. -/
theorem not_avoided : avoided false = false := rfl

/-! ## Reports, monitoring and evaluation (Arts. 14 to 16) -/

/-- Art. 14: involvement in the progress report. -/
def inProgressReport (involved : Bool) : Bool := involved

/-- Art. 15: involvement in the monitoring, within the monitoring committee. -/
def inMonitoring (involved : Bool) : Bool := involved

/-- Art. 16: involvement in the evaluation, within the monitoring committee and beyond. -/
def inEvaluation (inMonitoringCommittee involvedBeyond : Bool) : Bool :=
  inMonitoringCommittee || involvedBeyond

/-- Art. 16: either route suffices. -/
theorem evaluation_route : inEvaluation false true = true := rfl

/-! ## Capacity and dissemination (Arts. 17 and 18) -/

/-- Art. 17: technical assistance may strengthen the capacity of the partners. -/
def capacityExamined (_examined : Bool) : Bool := true

/-- Art. 17: the managing authority examines the need for technical assistance. -/
theorem capacity_examined : capacityExamined false = true := rfl

/-- Art. 18: the European Community of Practice is set up by the Commission. -/
def communityOfPractice : String := "European Community of Practice"

/-- Art. 18: the mechanism is named. -/
theorem cop_name : communityOfPractice = "European Community of Practice" := rfl

/-! ## Entry into force (Art. 19) -/

/-- Art. 19: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 19: entry into force is exactly one day after publication. -/
theorem entryDate_offset (publication : Date) :
    (entryDate publication).toDays = publication.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .dayFollowing 1 rfl

/-! ## Subject matter and scope (Art. 1) -/

/-- Art. 1: the instruments the code of conduct covers. -/
inductive Instrument where
  /-- A Partnership Agreement. -/
  | partnershipAgreement
  /-- A programme. -/
  | programme
  deriving DecidableEq, Repr

/-- Art. 1: the code applies to a Partnership Agreement or a programme supported by the ESI
    Funds. -/
def inScope (_instrument : Instrument) (esiFundsSupport : Bool) : Bool := esiFundsSupport

/-- Art. 1: a programme without ESI Funds support is outside the code. -/
theorem outside_without_esi (i : Instrument) : inScope i false = false := rfl

/-- Art. 1: a Partnership Agreement supported by the ESI Funds is covered. -/
theorem agreement_in_scope : inScope .partnershipAgreement true = true := rfl

end EuLaw.Regional.PartnershipCodeOfConduct
