import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Specific tasks of the European Central Bank concerning the ESRB: Council Regulation
(EU) No 1096/2010

Source: Council Regulation (EU) No 1096/2010 of 17 November 2010 conferring specific tasks
upon the European Central Bank concerning the functioning of the European Systemic Risk
Board, OJ L 331, 15.12.2010, p. 162, ELI <http://data.europa.eu/eli/reg/2010/1096/oj>,
original text (never consolidated), retrieved from CELLAR. Adopted under Art. 127(6) TFEU
(then Art. 105(6) TEC). Sibling of Regulation (EU) No 1092/2010 establishing the European
Systemic Risk Board, modelled in `Finance/Markets.lean`.

Checked figures and rules:
* Art. 1: the President and Vice-President of the ECB are members of the General Board of
  the ESRB.
* Art. 2: the ECB ensures the ESRB Secretariat with analytical, statistical, logistical
  and administrative support, whose mission covers five points: (a) preparation of the
  ESRB meetings; (b) collection and processing of information; (c) preparation of the
  analyses, with the technical advice of national central banks and supervisors;
  (d) support to international cooperation at administrative level; (e) support to the
  work of the four ESRB bodies.
* Art. 3: the ECB provides sufficient human and financial resources; the head of the
  Secretariat is appointed by the ECB in consultation with the General Board.
* Art. 4: the Chair and the Steering Committee of the ESRB give directions to the head;
  the head or a representative attends the meetings of the four bodies: the General
  Board, the Steering Committee, the Advisory Technical Committee and the Advisory
  Scientific Committee.
* Art. 5: the Secretariat collects the information determined by the ESRB on a regular
  and ad hoc basis and makes the risk information available to the European Supervisory
  Authorities.
* Art. 6: confidential information received by the Secretariat may not be divulged
  outside the ESRB except in summary or aggregate form such that individual financial
  institutions cannot be identified.
* Art. 7: public access follows ECB Decision ECB/2004/3; the practical arrangements were
  due by 17 June 2011.
* Art. 8: by 17 December 2013 the Council is to examine the Regulation on a report of the
  Commission, with the opinions of the ECB and the ESAs.
* Art. 9: entry into force on the day following publication (OJ of 15 December 2010, so
  16 December 2010); application from the same day.

Assumptions: none. Not modelled: the content of ECB Decision ECB/2004/3 and of Regulation
1092/2010, only referred to.
-/

namespace EuLaw.Finance.EcbEsrbTasks

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Membership and the Secretariat (Arts. 1 and 2) -/

/-- Art. 1: the ECB office-holders who are members of the General Board. -/
def ecbMembersOnBoard : List String := ["President", "Vice-President"]

/-- Art. 1: two members. -/
theorem ecb_members_count : ecbMembersOnBoard.length = 2 := rfl

/-- Art. 2: the four kinds of support the ECB provides through the Secretariat. -/
def supportKinds : List String :=
  ["analytical", "statistical", "logistical", "administrative"]

/-- Art. 2: four kinds. -/
theorem support_kinds_count : supportKinds.length = 4 := rfl

/-- Art. 2: the five mission points of the Secretariat. -/
def missionPoints : List String :=
  ["preparation of the ESRB meetings",
   "collection and processing of information",
   "preparation of the analyses with national central banks and supervisors",
   "support to international cooperation",
   "support to the work of the bodies"]

/-- Art. 2: five mission points. -/
theorem mission_points_count : missionPoints.length = 5 := rfl

/-! ## Organisation and management (Arts. 3 and 4) -/

/-- Art. 3(1): resources are sufficient only when both the human and the financial sides
    are covered. -/
def resourcesSufficient (human financial : Bool) : Bool := human && financial

/-- Art. 3(1): both sides needed. -/
theorem resources_need_both (h : Bool) : resourcesSufficient h false = false := by
  cases h <;> rfl

/-- Art. 3(2): the appointment of the head of the Secretariat: by the ECB, in
    consultation with the General Board. -/
def headAppointed (byECB consultationWithGeneralBoard : Bool) : Bool :=
  byECB && consultationWithGeneralBoard

/-- Art. 3(2): an appointment without the consultation is not lawful. -/
theorem consultation_needed (b : Bool) : headAppointed b false = false := by
  cases b <;> rfl

/-- Art. 3(2): by the ECB with the consultation, the head is appointed. -/
theorem appointed : headAppointed true true = true := rfl

/-- Arts. 2 and 4: the four bodies of the ESRB. -/
def esrbBodies : List String :=
  ["General Board", "Steering Committee", "Advisory Technical Committee",
   "Advisory Scientific Committee"]

/-- Arts. 2 and 4: four bodies. -/
theorem esrb_bodies_count : esrbBodies.length = 4 := rfl

/-! ## Information and confidentiality (Arts. 5 and 6) -/

/-- Art. 5(1): the two bases on which the Secretariat collects information. -/
def collectionBases : List String := ["regular", "ad hoc"]

/-- Art. 5(1): two bases. -/
theorem collection_bases_count : collectionBases.length = 2 := rfl

/-- Art. 6(1): confidential information may leave the ESRB only in summary or aggregate
    form, such that individual financial institutions cannot be identified. -/
def mayDivulge (identifiesIndividuals : Bool) : Bool := !identifiesIndividuals

/-- Art. 6(1): an aggregate summary that identifies nobody may be divulged. -/
theorem aggregate_ok : mayDivulge false = true := rfl

/-- Art. 6(1): information identifying an institution may not. -/
theorem identified_not_ok : mayDivulge true = false := rfl

/-! ## Access to documents and review (Arts. 7 and 8) -/

/-- Art. 7(1): the access decision that applies. -/
def accessDecision : String := "ECB/2004/3"

/-- Art. 7(2): the practical arrangements were due by 17 June 2011. -/
def arrangementsDeadline : Date := ⟨2011, 6, 17⟩

/-- Art. 7(2): arrangements on the deadline are in time. -/
def adoptedBy (d : Date) : Bool := decide (d.toDays ≤ arrangementsDeadline.toDays)

/-- Art. 7(2): 17 June 2011 is in time. -/
theorem june_2011_in_time : adoptedBy ⟨2011, 6, 17⟩ = true := by decide

/-- Art. 7(2): 18 June 2011 is late. -/
theorem june_18_late : adoptedBy ⟨2011, 6, 18⟩ = false := by decide

/-- Art. 8: the Council's examination was due by 17 December 2013. -/
def reviewDeadline : Date := ⟨2013, 12, 17⟩

/-- Art. 8: two opinions feed the examination: the ECB's and the ESAs'. -/
def reviewOpinions : List String := ["ECB", "European Supervisory Authorities"]

/-- Art. 8: two opinions. -/
theorem review_opinions_count : reviewOpinions.length = 2 := rfl

/-- Arts. 7 and 8: the arrangements deadline precedes the review deadline. -/
theorem arrangements_before_review :
    arrangementsDeadline.toDays < reviewDeadline.toDays := by decide

/-! ## Entry into force and application (Art. 9) -/

/-- Art. 9: publication in the Official Journal on 15 December 2010. -/
def published : Date := ⟨2010, 12, 15⟩

/-- Art. 9: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 9: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 9: the Regulation entered into force on 16 December 2010. -/
theorem entry_eq : entryDate = ⟨2010, 12, 16⟩ := by decide

/-- Art. 9: the Regulation applies from 16 December 2010. -/
def appliesFrom : Date := ⟨2010, 12, 16⟩

/-- Art. 9: the application date coincides with entry into force. -/
theorem entry_is_application : entryDate = appliesFrom := by decide

end EuLaw.Finance.EcbEsrbTasks
