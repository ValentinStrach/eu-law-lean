import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2015/938: safeguard measures under the EEC-Norway Agreement

Source: Regulation (EU) 2015/938 of the European Parliament and of the Council of 9 June 2015 on
the safeguard measures provided for in the Agreement between the European Economic Community and
the Kingdom of Norway (codification), OJ L 160, 25.6.2015, p. 57, ELI
<http://data.europa.eu/eli/reg/2015/938/oj>, version 32015R0938 (unamended). Text retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32015R0938>) on 23 December 2026.

## Legal status on 23 December 2026

* In force, never amended; the version used is the original unamended text 32015R0938 (there is
  no consolidated version). The act codifies and repeals Regulation (EEC) No 1692/73, as amended
  by Regulation (EEC) No 641/90 and by point 3 of the Annex to Regulation (EU) No 37/2014
  (Annex I).
* The Agreement between the European Economic Community and the Kingdom of Norway was signed in
  Brussels on 14 May 1973. The Regulation was adopted on 9 June 2015 under Art. 207(2) TFEU.

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the Agreement articles for which the Commission may refer to the Joint Committee as
  data (22, 24, 24a and 26), with Arts. 23, 25 and 27 proved not among them; the examination
  procedure of Art. 6(2) and the duty to inform the Member States.
* Art. 2: the Art. 23 practice routes, distinguishing measures applied by the Union (decided
  after examination and adopted under the examination procedure of Art. 6(2)) from measures
  applied to the Union (recommendations), both after examination on the Commission's own
  initiative or at a Member State's request.
* Art. 3: the procedures of Council Regulation (EC) No 597/2009 and Council Regulation (EC)
  No 1225/2009 for an Art. 25 practice.
* Art. 4: precautionary measures under point (e) of Art. 27(3) of the Agreement for the
  situations in Arts. 24, 24a and 26 or export aids with a direct and immediate effect on trade,
  the examination procedure of Art. 6(2) or the urgency procedure of Art. 6(3), and the 5
  working day deadline to decide a Member State request.
* Art. 5: the Commission as the Union's notifying authority to the Joint Committee under
  Art. 27(2) of the Agreement.
* Art. 6: the Committee on Safeguards established by Art. 3(1) of Regulation (EU) 2015/478 as a
  committee within the meaning of Regulation (EU) No 182/2011, and the two procedures: Art. 5
  of Regulation (EU) No 182/2011 for Art. 6(2), Art. 8 in conjunction with Art. 5 for Art. 6(3).
* Art. 7: the Commission's annual report on trade defence measures to the European Parliament
  and the Council under Art. 22a of Regulation (EC) No 1225/2009.
* Art. 8: the repeal of Regulation (EEC) No 1692/73 and the correlation table of Annex II
  modelled as data, including the provisions of Art. 8 and Art. 9 with no predecessor.
* Art. 9: entry into force on the twentieth day following the 25 June 2015 publication, computed
  to 15 July 2015, and direct applicability in all Member States.

## Assumptions and readings

* The Agreement itself is not modelled; its articles are referenced as data strings.
* The 5 working day deadline of Art. 4(2) counts working days with `addWorkingDays`, holidays of
  the institution being a parameter (none in the worked tests).
* The correlation table is represented row by row; the row "Articles 1 to 4" expands to the same
  article numbers on both sides.
-/

namespace EuLaw.ExternalRelations.NorwaySafeguards2015

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal EuLaw.Institutions.AccessToDocuments

/-! ## Context dates -/

/-- Signature of the EEC-Norway Agreement on 14 May 1973 (recital 2). -/
def agreementSignatureDate : Date := ⟨1973, 5, 14⟩

/-- Adoption of Regulation 2015/938 on 9 June 2015. -/
def adoptionDate : Date := ⟨2015, 6, 9⟩

theorem agreement_before_adoption : agreementSignatureDate < adoptionDate := by decide

/-! ## Common procedure vocabulary (Art. 6) -/

/-- The two committee procedures used by the Regulation. -/
inductive Procedure where
  /-- Art. 6(2): the examination procedure, referring to Art. 5 of Regulation 182/2011. -/
  | examination
  /-- Art. 6(3): the urgency procedure, referring to Art. 8 of Regulation 182/2011 in
  conjunction with Art. 5 thereof. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 6(2): the article of Regulation 182/2011 applied by the examination procedure. -/
def examinationProcedureArticle : Nat := 5

/-- Art. 6(3): the article of Regulation 182/2011 applied in cases of urgency. -/
def urgencyProcedureArticle : Nat := 8

/-- The articles of Regulation 182/2011 to which each procedure refers. -/
def Procedure.referencedComitologyArticles : Procedure → List Nat
  | .examination => [examinationProcedureArticle]
  | .urgency => [urgencyProcedureArticle, examinationProcedureArticle]

theorem procedure_articles_distinct :
    examinationProcedureArticle ≠ urgencyProcedureArticle := by decide

theorem examination_references :
    Procedure.examination.referencedComitologyArticles = [5] := rfl

theorem urgency_references :
    Procedure.urgency.referencedComitologyArticles = [8, 5] := rfl

/-- Both procedures rest on Art. 5 of Regulation 182/2011; only urgency adds Art. 8. -/
theorem examination_core_shared :
    examinationProcedureArticle ∈ Procedure.examination.referencedComitologyArticles ∧
      examinationProcedureArticle ∈ Procedure.urgency.referencedComitologyArticles := by decide

theorem urgency_only_adds_eight :
    urgencyProcedureArticle ∈ Procedure.urgency.referencedComitologyArticles ∧
      urgencyProcedureArticle ∉ Procedure.examination.referencedComitologyArticles := by decide

/-! ## Art. 1: Joint Committee reference -/

/-- Art. 1: the Agreement articles for which the Commission may refer an issue to the Joint
Committee for the measures provided for therein. -/
def referenceArticles : List String := ["22", "24", "24a", "26"]

theorem referenceArticles_count : referenceArticles.length = 4 := rfl
theorem art22_referable : "22" ∈ referenceArticles := by decide
theorem art24_referable : "24" ∈ referenceArticles := by decide
theorem art24a_referable : "24a" ∈ referenceArticles := by decide
theorem art26_referable : "26" ∈ referenceArticles := by decide
theorem art23_not_referable : "23" ∉ referenceArticles := by decide
theorem art25_not_referable : "25" ∉ referenceArticles := by decide
theorem art27_not_referable : "27" ∉ referenceArticles := by decide

/-- Art. 1: the Commission makes the referral and informs the Member States when it decides to
refer an issue to the Joint Committee. -/
def referralAuthority : String := "the Commission"

def informsMemberStatesOnReferral : Bool := true

theorem referralAuthority_eq : referralAuthority = "the Commission" := rfl
theorem referral_informs_member_states : informsMemberStatesOnReferral = true := rfl

/-- Art. 1: where necessary, the Commission adopts the measures under the examination procedure
of Art. 6(2). -/
def art1Procedure : Procedure := .examination

theorem art1_uses_examination : art1Procedure = .examination := rfl

/-! ## Art. 2: practices under Art. 23 of the Agreement -/

/-- Art. 2(1) and (2): the two directions of the Art. 23 safeguard clause. -/
inductive Art2Direction where
  /-- Art. 2(1): a practice that may justify application by the Union of the measures. -/
  | unionMeasures
  /-- Art. 2(2): a practice that may cause safeguard measures to be applied to the Union. -/
  | measuresAgainstUnion
  deriving DecidableEq, Repr

/-- Art. 2(1): the two ways a case reaches the Commission: own initiative or a Member State
request. -/
inductive Art2Trigger where
  | ownInitiative
  | memberStateRequest
  deriving DecidableEq, Repr

def art2Triggers : List Art2Trigger := [.ownInitiative, .memberStateRequest]
theorem art2_triggers_count : art2Triggers.length = 2 := rfl
theorem art2_triggers_distinct :
    Art2Trigger.ownInitiative ≠ Art2Trigger.memberStateRequest := by decide
theorem art2_triggers_exhaustive (t : Art2Trigger) : t ∈ art2Triggers := by
  cases t <;> decide

/-- Art. 2: the Agreement article triggering both branches. -/
def art2AgreementArticle : String := "23"

theorem art2_article_not_referable : art2AgreementArticle ∉ referenceArticles := by decide

/-- Art. 2(1): after examining the case, the Commission decides compatibility with the Agreement
and, where necessary, adopts safeguard measures under the examination procedure of Art. 6(2). -/
def Art2Direction.tool : Art2Direction → String
  | .unionMeasures => "safeguard measures"
  | .measuresAgainstUnion => "appropriate recommendations"

/-- Art. 2(1) and (2): only the Union-measures branch uses the examination procedure. -/
def Art2Direction.procedure : Art2Direction → Option Procedure
  | .unionMeasures => some .examination
  | .measuresAgainstUnion => none

theorem art2_tools_distinct :
    Art2Direction.unionMeasures.tool ≠ Art2Direction.measuresAgainstUnion.tool := by decide

theorem art2_union_branch_examination :
    Art2Direction.unionMeasures.procedure = some .examination := rfl

theorem art2_against_union_branch_no_committee :
    Art2Direction.measuresAgainstUnion.procedure = none := rfl

theorem art2_branches_distinct :
    Art2Direction.unionMeasures ≠ Art2Direction.measuresAgainstUnion := by decide

/-! ## Art. 3: practices under Art. 25 of the Agreement -/

/-- Art. 3: the Agreement article whose practice follows the trade-defence Regulations. -/
def art3AgreementArticle : String := "25"

/-- Art. 3: the procedures of Council Regulation (EC) No 597/2009 and Council Regulation (EC)
No 1225/2009 apply. -/
def tradeDefenceRegulations : List String := ["597/2009", "1225/2009"]

theorem tradeDefenceRegulations_count : tradeDefenceRegulations.length = 2 := rfl
theorem tradeDefenceRegulations_distinct :
    tradeDefenceRegulations.eraseDups.length = 2 := by decide
theorem subsidy_regulation_listed : "597/2009" ∈ tradeDefenceRegulations := by decide
theorem dumping_regulation_listed : "1225/2009" ∈ tradeDefenceRegulations := by decide
theorem art3_article_not_referable : art3AgreementArticle ∉ referenceArticles := by decide

/-! ## Art. 4: precautionary measures and urgency -/

/-- Art. 4(1): the Agreement situations in which exceptional circumstances may require
immediate action: Art. 24, Art. 24a and Art. 26 (besides export aids with a direct and
immediate effect on trade). -/
def precautionaryArticles : List String := ["24", "24a", "26"]

theorem precautionaryArticles_count : precautionaryArticles.length = 3 := rfl
theorem precautionaryArticles_subset_reference :
    ∀ a ∈ precautionaryArticles, a ∈ referenceArticles := by decide
theorem art22_not_precautionary : "22" ∉ precautionaryArticles := by decide
theorem art23_not_precautionary : "23" ∉ precautionaryArticles := by decide
theorem art25_not_precautionary : "25" ∉ precautionaryArticles := by decide
theorem art24_precautionary : "24" ∈ precautionaryArticles := by decide
theorem art24a_precautionary : "24a" ∈ precautionaryArticles := by decide
theorem art26_precautionary : "26" ∈ precautionaryArticles := by decide

/-- Art. 4(1): the precautionary measures are those provided for in point (e) of Art. 27(3) of
the Agreement. -/
def precautionaryMeasureBasis : String := "point (e) of Article 27(3)"

/-- Art. 4(1): precautionary measures follow the examination procedure of Art. 6(2), or in
cases of urgency the procedure of Art. 6(3). -/
def art4Procedure (urgent : Bool) : Procedure :=
  if urgent then .urgency else .examination

theorem art4_ordinary_procedure : art4Procedure false = .examination := rfl
theorem art4_urgent_procedure : art4Procedure true = .urgency := rfl
theorem art4_procedures_distinct : art4Procedure false ≠ art4Procedure true := by decide

/-- Art. 4(2): where a Member State requests action, the Commission decides within a maximum
period of 5 working days of receipt (holidays are a parameter). -/
def art4DecisionDeadline (hol : List Date) (request : Date) : Nat :=
  addWorkingDays hol request.toDays 5

theorem art4_deadline_at_least_five_days (hol : List Date) (request : Date) :
    request.toDays + 5 ≤ art4DecisionDeadline hol request :=
  le_addWorkingDays hol request.toDays 5

theorem art4_deadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    art4DecisionDeadline hol a ≤ art4DecisionDeadline hol b :=
  addWorkingDays_mono_start hol h 5

theorem art4_deadline_is_working (hol : List Date) (request : Date) :
    isWorkingDay hol (art4DecisionDeadline hol request) = true :=
  addWorkingDays_isWorking hol request.toDays 4

/-! ## Art. 5: notification to the Joint Committee -/

/-- Art. 5: notification under Art. 27(2) of the Agreement is the Commission's responsibility. -/
def art5NotificationArticle : String := "27"

def art5NotificationParagraph : Nat := 2

def notifyingAuthority : String := "the Commission"

def carriesNotificationDuty (actor : String) : Bool :=
  actor == notifyingAuthority

theorem art5_notifier_is_commission : notifyingAuthority = "the Commission" := rfl
theorem art5_article_not_referable : art5NotificationArticle ∉ referenceArticles := by decide
theorem commission_notifies : carriesNotificationDuty "the Commission" = true := by decide
theorem member_state_does_not_notify :
    carriesNotificationDuty "a Member State" = false := by decide

/-! ## Art. 6: the Committee on Safeguards and the comitology procedures -/

/-- Art. 6(1): the Commission is assisted by the Committee on Safeguards established by
Art. 3(1) of Regulation (EU) 2015/478, a committee within the meaning of Regulation
(EU) No 182/2011. -/
def assistingCommittee : String := "Committee on Safeguards"

def establishingRegulation : String := "2015/478"

def establishingArticle : String := "3(1)"

def comitologyRegulation : String := "182/2011"

theorem committee_identity : assistingCommittee = "Committee on Safeguards" := rfl

theorem committee_established_by :
    establishingRegulation = "2015/478" ∧ establishingArticle = "3(1)" := ⟨rfl, rfl⟩

/-- Art. 6(2) and 6(3): the procedure corresponding to each paragraph number. -/
def art6Procedure (paragraph : Nat) : Option Procedure :=
  if paragraph = 2 then some .examination
  else if paragraph = 3 then some .urgency
  else none

theorem art6_2_examination : art6Procedure 2 = some .examination := rfl
theorem art6_3_urgency : art6Procedure 3 = some .urgency := rfl

theorem art6_other_paragraphs_none (n : Nat) (h2 : n ≠ 2) (h3 : n ≠ 3) :
    art6Procedure n = none := by
  simp [art6Procedure, h2, h3]

theorem art6_paragraphs_distinct : art6Procedure 2 ≠ art6Procedure 3 := by decide

/-! ## Art. 7: the annual report -/

/-- Art. 7: the Commission includes information on the implementation of the Regulation in its
annual report on trade defence measures, presented to the European Parliament and the Council
under Art. 22a of Regulation (EC) No 1225/2009. -/
def annualReportRecipients : List String := ["European Parliament", "Council"]

def annualReportRegulation : String := "1225/2009"

def annualReportProvision : String := "22a"

theorem annualReportRecipients_count : annualReportRecipients.length = 2 := rfl

theorem annualReportRecipients_both :
    "European Parliament" ∈ annualReportRecipients ∧
      "Council" ∈ annualReportRecipients := by decide

theorem annualReport_no_other_recipients :
    annualReportRecipients.eraseDups.length = 2 := by decide

theorem report_regulation_is_trade_defence :
    annualReportRegulation ∈ tradeDefenceRegulations := by decide

theorem report_provision_is_22a : annualReportProvision = "22a" := rfl

/-! ## Art. 8: repeal and correlation table -/

/-- Art. 8: Regulation (EEC) No 1692/73 is repealed. -/
def repealedRegulation : String := "1692/73"

/-- Art. 8: references to the repealed Regulation are read with the correlation table in
Annex II. -/
def correlationAnnex : String := "Annex II"

theorem correlationAnnex_eq : correlationAnnex = "Annex II" := rfl

/-- Annex I: the successive amendments to the repealed Regulation. -/
def annexIAmendments : List String := ["641/90", "37/2014"]

theorem annexIAmendments_count : annexIAmendments.length = 2 := rfl
theorem annexIAmendments_distinct : annexIAmendments.eraseDups.length = 2 := by decide

/-- A row of the Annex II correlation table: the old articles (none where the provision is new)
and the corresponding new provisions. -/
structure CorrelationRow where
  oldArticles : Option (List String)
  newProvisions : List String
  deriving DecidableEq, Repr

/-- Annex II: the correlation table of Art. 8. -/
def correlationTable : List CorrelationRow :=
  [ { oldArticles := some ["1", "2", "3", "4"], newProvisions := ["1", "2", "3", "4"] }
  , { oldArticles := some ["6"], newProvisions := ["5"] }
  , { oldArticles := some ["7"], newProvisions := ["6"] }
  , { oldArticles := some ["8"], newProvisions := ["7"] }
  , { oldArticles := none, newProvisions := ["8"] }
  , { oldArticles := none, newProvisions := ["9"] }
  , { oldArticles := none, newProvisions := ["Annex I"] }
  , { oldArticles := none, newProvisions := ["Annex II"] }
  ]

theorem correlationTable_count : correlationTable.length = 8 := rfl

def CorrelationRow.coversOld (r : CorrelationRow) (a : String) : Bool :=
  match r.oldArticles with
  | none => false
  | some l => l.contains a

def CorrelationRow.coversNew (r : CorrelationRow) (p : String) : Bool :=
  r.newProvisions.contains p

/-- Positional mapping within one row of the correlation table. -/
def correlateInRow (r : CorrelationRow) (a : String) : Option String :=
  match r.oldArticles with
  | none => none
  | some olds =>
    match (olds.zip r.newProvisions).find? (fun p => p.1 == a) with
    | some p => some p.2
    | none => none

/-- First new provision corresponding to an old article in the correlation table. -/
def correlateOld (a : String) : Option String :=
  match correlationTable.find? (fun r => r.coversOld a) with
  | none => none
  | some r => correlateInRow r a

/-- Whether a new provision appears in the correlation table. -/
def hasNewProvision (p : String) : Bool :=
  correlationTable.any (fun r => r.coversNew p)

/-- Whether a new provision has an old counterpart (as opposed to a provision introduced by
this Regulation). -/
def newProvisionHasOldPredecessor (p : String) : Bool :=
  correlationTable.any (fun r => r.coversNew p && r.oldArticles.isSome)

theorem correlate_old_1 : correlateOld "1" = some "1" := by decide
theorem correlate_old_2 : correlateOld "2" = some "2" := by decide
theorem correlate_old_3 : correlateOld "3" = some "3" := by decide
theorem correlate_old_4 : correlateOld "4" = some "4" := by decide
theorem correlate_old_6 : correlateOld "6" = some "5" := by decide
theorem correlate_old_7 : correlateOld "7" = some "6" := by decide
theorem correlate_old_8 : correlateOld "8" = some "7" := by decide
theorem correlate_old_5_absent : correlateOld "5" = none := by decide

theorem old_articles_map :
    correlateOld "1" = some "1" ∧ correlateOld "2" = some "2" ∧
      correlateOld "3" = some "3" ∧ correlateOld "4" = some "4" ∧
      correlateOld "6" = some "5" ∧ correlateOld "7" = some "6" ∧
      correlateOld "8" = some "7" := by decide

theorem new_article_8_has_no_predecessor :
    newProvisionHasOldPredecessor "8" = false := by decide

theorem new_article_9_has_no_predecessor :
    newProvisionHasOldPredecessor "9" = false := by decide

theorem new_article_7_has_predecessor :
    newProvisionHasOldPredecessor "7" = true := by decide

theorem annexes_have_no_predecessor :
    newProvisionHasOldPredecessor "Annex I" = false ∧
      newProvisionHasOldPredecessor "Annex II" = false := by decide

/-! ## Art. 9: publication and entry into force -/

/-- OJ L 160 of 25 June 2015, p. 57. -/
def publicationDate : Date := ⟨2015, 6, 25⟩

/-- The Official Journal citation of the Regulation. -/
def ojReference : OJRef := .issue .L .main 160 publicationDate 57

/-- Art. 9: entry into force on the twentieth day following publication. -/
def entryIntoForceRule : Option EntryIntoForceRule := some .twentiethDay

def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate entryIntoForceRule

theorem adoption_before_publication : adoptionDate < publicationDate := by decide

theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2015, 7, 15⟩ := by decide

theorem publication_before_entry : publicationDate < entryIntoForceDate := by decide

theorem entry_twenty_days_after_publication :
    entryIntoForceDate.toDays = publicationDate.toDays + 20 := by decide

/-- The entry into force as a Regulation 1182/71 period agrees with the twentieth day rule,
the date 15 July 2015 being a working day. -/
theorem entry_agrees_with_reg1182 :
    entryIntoForceDate = periodEndDate [] publicationDate (.days 20) := by decide

theorem entry_day_is_working :
    isWorkingDay [] entryIntoForceDate.toDays = true := by decide

theorem ojReference_wellFormed : ojReference.wellFormed = true := by decide

theorem ojReference_cite :
    ojReference.cite = "OJ L 160, 25.6.2015, p. 57" := by decide

/-- Art. 9: the Regulation is binding in its entirety and directly applicable in all Member
States. -/
def bindingScope : String :=
  "binding in its entirety and directly applicable in all Member States"

def directlyApplicableInAllMemberStates : Bool := true

theorem art9_direct_applicability : directlyApplicableInAllMemberStates = true := rfl

end EuLaw.ExternalRelations.NorwaySafeguards2015
