import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.Timber

/-!
# Regulation (EU) No 511/2014 on compliance measures for users from the Nagoya Protocol on
  Access to Genetic Resources and the Fair and Equitable Sharing of Benefits Arising from their
  Utilization in the Union

Source: original text 32014R0511 (CELLAR,
<http://publications.europa.eu/resource/celex/32014R0511>), ELI
<http://data.europa.eu/eli/reg/2014/511/oj>, OJ L 150, 20.5.2014, p. 59. CELLAR records no
amending act and no corrigendum, so the original text is the text in force. Commission
Implementing Regulation (EU) 2015/1866 (adopted under Arts. 5(5), 7(6) and 8(7)) was not read
and is not modelled: the "stage of final development" of Art. 7(2) is an input.

Pending proposals were not checked against their text; none is modelled.

Case law: Case C-408/15 P and C-409/15 P, Ackermann Saatzucht and Others v Parliament and
Council (24 November 2016), read on CELLAR in this run: the Court dismissed the appeals against
the General Court orders (T-559/14 and T-560/14) that had dismissed as inadmissible (no
individual concern under the fourth paragraph of Art. 263 TFEU) actions for annulment of this
Regulation brought by plant breeders. It concerns standing only and does not interpret the
Regulation's substantive rules, so nothing in this module depends on it.

Checked figures and rules:
* Art. 2(1): the Regulation covers genetic resources over which States exercise sovereign rights
  and traditional knowledge associated with genetic resources, accessed after the entry into force
  of the Nagoya Protocol for the Union; 2(2): genetic resources governed by specialised
  international instruments are excluded; 2(4): access and benefit-sharing legislation or
  regulatory requirements of a Party must be applicable.
* Art. 3(3), (4), (5), (8): access is acquisition in a Party; a user utilises; utilisation is
  research and development on the genetic or biochemical composition; illegally accessed means
  not accessed in accordance with the legislation of a provider country Party requiring prior
  informed consent.
* Art. 4(1) to (3): due diligence; transfer and utilisation in accordance with mutually agreed
  terms where required; seek, keep and transfer either the internationally recognised certificate
  of compliance with information on the content of the mutually agreed terms (4(3)(a)), or the six
  items of 4(3)(b)(i) to (vi), (v) and (vi) "where applicable".
* Art. 4(4): plant genetic resources for food and agriculture under a standard material transfer
  agreement: due diligence deemed exercised under paragraph 3.
* Art. 4(5): insufficient information or persisting uncertainty: obtain an access permit or its
  equivalent and establish mutually agreed terms, or discontinue utilisation.
* Art. 4(6): keep the information for 20 years after the end of the period of utilisation.
* Art. 4(7): a genetic resource obtained from a registered collection: due diligence deemed
  exercised only "as regards the seeking of information".
* Art. 4(8): pathogens of a public health emergency of international concern or of a serious
  cross-border threat: obligations of 4(3) or 4(5) fulfilled at the latest one month after the
  threat ends or three months after utilisation starts, whichever is earlier; otherwise
  utilisation is discontinued; on a request for market approval or placing on the market they
  apply entirely and without delay; no exclusive rights without timely prior informed consent and
  mutually agreed terms, until agreement with the provider country.
* Art. 5: register of collections; inclusion on request of the holder after verification by the
  Member State of the five criteria of 5(3) ((d) "where possible"); regular verification;
  evidence of a shortfall leads to remedial actions, a determination of non-compliance to
  removal by the Commission (5(4)).
* Art. 7(1): declarations of due diligence by recipients of research funding; 7(2): declaration
  at the stage of final development with (a) the relevant information from the certificate, or
  (b) the information of Art. 4(3)(b)(i) to (v) and 4(5), including information that mutually
  agreed terms were established, where applicable; evidence on request; 7(3): transmission to the
  ABS Clearing House, the Commission and, where appropriate, the national authorities of the
  provider.
* Art. 8: recognition of best practices (8(1), (2)), examination on repeated or significant
  non-compliance (8(4)), withdrawal (8(5)).
* Art. 9: checks on compliance with Arts. 4 and 7 under a risk-based plan or on relevant
  information including substantiated concerns (9(3)); what checks may examine (9(4)); duty of
  assistance (9(5)); notice of remedial action, and interim measures depending on the nature of
  the shortcomings (9(6)).
* Art. 10(1): records of checks kept for at least five years.
* Art. 11: penalties for infringements of Arts. 4 and 7; notification by 11 June 2015.
* Art. 16(1), (2): Member State reports by 11 June 2017 and every five years thereafter; the
  Commission report not later than one year after each time limit.
* Art. 17: entry into force on the twentieth day after publication (9 June 2014); application
  from the date of entry into force of the Nagoya Protocol for the Union; Arts. 4, 7 and 9 one
  year after that date.

Difference from the figures given with the task: none in the text. The date 12 October 2014
used for the entry into force of the Nagoya Protocol for the Union is not in the Regulation:
Art. 17(2) leaves it to a Commission notice in the Official Journal, which was not read in this
run; the date is the one given with the task (`npInForceUnion`).

Assumptions:
* Art. 2(1): "that are accessed after the entry into force" qualifies both genetic resources and
  traditional knowledge; access on the day of entry into force (12 October 2014) is in scope.
* Art. 2(2) excludes genetic resources only, as worded.
* Art. 4(3): the duty to transfer is vacuous when there is no subsequent user.
* Art. 4(6): the 20 years are counted under Art. 3 of Regulation 1182/71 from the last day of
  utilisation, without the working-day extension (it is a minimum keeping period); Art. 10(1)
  is counted the same way from the day of the check.
* Art. 4(8): "without delay" on a market approval request is read as the day of the request;
  the one-month and three-month limits are counted under Regulation 1182/71 with
  `Reg1182_71.periodEnd`.
* Art. 7(2)(a): holding a certificate is taken to supply its relevant information.
* Art. 9(1): a recognised best practice may reduce the risk of non-compliance in the plan but
  exempts from no check; it is not modelled as a risk score.
* Art. 16(2): the Commission report is due one year after each Member State time limit; the
  alternative interval of Art. 29 of the Protocol is not modelled.

Not modelled: Arts. 1, 6 (competent authorities, focal point), 12 to 15 (cooperation,
complementary measures, committee, consultation forum), 7(4) to (6), 16(3) and (4).
-/

namespace EuLaw.Environment.Nagoya

open EuLaw.Time

/-! ## Dates: Arts. 11(3), 16 and 17 -/

/-- Art. 17(1): publication in OJ L 150 of 20 May 2014. -/
def published : Date := ⟨2014, 5, 20⟩

/-- Art. 17(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 17(1): the twentieth day after 20 May 2014 is 9 June 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 6, 9⟩ := by decide

/-- Art. 17(2): date of entry into force of the Nagoya Protocol for the Union, published by
Commission notice (not read in this run; the date given with the task). The Regulation applies
from this date, and Art. 2(1) uses it for the temporal scope. -/
def npInForceUnion : Date := ⟨2014, 10, 12⟩

/-- Art. 17(3): Arts. 4, 7 and 9 apply one year after `npInForceUnion`. -/
def userObligationsFrom : Date := npInForceUnion.addMonths 12

/-- Art. 17(3): Arts. 4, 7 and 9 apply from 12 October 2015. -/
theorem userObligationsFrom_eq : userObligationsFrom = ⟨2015, 10, 12⟩ := by decide

/-- Art. 17(2) and (3): date from which an article applies. -/
def appliesFrom (art : Nat) : Date :=
  if art == 4 || art == 7 || art == 9 then userObligationsFrom else npInForceUnion

/-- Art. 11(3): Member States notify their rules on penalties by 11 June 2015. -/
def penaltiesNotificationDeadline : Date := ⟨2015, 6, 11⟩

/-- Art. 16(1): the `k`th Member State report (from 0) is due on 11 June of 2017 + 5k. -/
def msReportDue (k : Nat) : Date := ⟨2017 + 5 * k, 6, 11⟩

/-- Art. 16(2): the Commission report is due not later than one year after the time limit of
the `k`th Member State report (assumption: for each cycle). -/
def commissionReportDue (k : Nat) : Date := ⟨2018 + 5 * k, 6, 11⟩

/-- Arts. 11(3), 16(1) and 17: the dates follow each other. -/
theorem dates_in_order :
    entryIntoForce < npInForceUnion ∧ npInForceUnion < penaltiesNotificationDeadline ∧
      penaltiesNotificationDeadline < userObligationsFrom ∧
      userObligationsFrom < msReportDue 0 := by decide

/-- Art. 16(1) and (2): in every cycle the Commission report follows the Member State reports
and precedes the next ones (on the calendar key). -/
theorem report_cycle (k : Nat) :
    (msReportDue k).key < (commissionReportDue k).key ∧
      (commissionReportDue k).key < (msReportDue (k + 1)).key := by
  simp only [msReportDue, commissionReportDue, Date.key]
  omega

/-! ## Scope and definitions: Arts. 2 and 3 -/

/-- Art. 2(1): what the Regulation covers. -/
inductive Subject where
  /-- Art. 3(2): genetic material of actual or potential value. -/
  | geneticResource
  /-- Art. 3(7): traditional knowledge associated with genetic resources. -/
  | traditionalKnowledge
  deriving DecidableEq, Repr

/-- Art. 2: the facts that decide whether a resource is covered. -/
structure Resource where
  /-- Art. 2(1): genetic resource or associated traditional knowledge. -/
  subject : Subject
  /-- Art. 2(1): a State exercises sovereign rights over the genetic resource. -/
  sovereignRights : Bool
  /-- Art. 2(1): date of access. -/
  accessed : Date
  /-- Art. 3(3): acquired in a Party to the Nagoya Protocol. -/
  accessedInParty : Bool
  /-- Art. 2(4): access and benefit-sharing legislation or regulatory requirements of a Party
  apply. -/
  partyABSApplies : Bool
  /-- Art. 2(2): access and benefit-sharing governed by a specialised international instrument
  (for example the ITPGRFA multilateral system). -/
  specialisedInstrument : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1), (2) and (4) with Art. 3(3): the resource is within the scope. -/
def Resource.inScope (r : Resource) : Bool :=
  (r.subject == .traditionalKnowledge || r.sovereignRights) &&
    decide (npInForceUnion ≤ r.accessed) && r.accessedInParty && r.partyABSApplies &&
    !(r.subject == .geneticResource && r.specialisedInstrument)

/-- Art. 2(1): a covered resource was accessed on or after the entry into force of the Protocol
for the Union. -/
theorem inScope_accessed_after (r : Resource) (h : r.inScope = true) :
    npInForceUnion ≤ r.accessed := by
  simp only [Resource.inScope, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.2

/-- Art. 2(1): resources accessed before 12 October 2014 are outside the scope. -/
theorem accessed_before_out (r : Resource) (h : r.accessed < npInForceUnion) :
    r.inScope = false := by
  cases hs : r.inScope
  · rfl
  · have h2 : npInForceUnion.toDays ≤ r.accessed.toDays := inScope_accessed_after r hs
    have h1 : r.accessed.toDays < npInForceUnion.toDays := h
    omega

/-- Art. 2(2): genetic resources under a specialised instrument are excluded. -/
theorem specialised_out (r : Resource) (hg : r.subject = .geneticResource)
    (hs : r.specialisedInstrument = true) : r.inScope = false := by
  simp [Resource.inScope, hg, hs]

/-- Art. 2(4) with Art. 3(3): no access and benefit-sharing law of a Party, no coverage. -/
theorem noABS_out (r : Resource) (h : r.partyABSApplies = false) : r.inScope = false := by
  simp [Resource.inScope, h]

/-- Art. 3(8): facts about the provider country. -/
structure Provider where
  /-- Art. 3(8): the provider country is a Party to the Nagoya Protocol. -/
  party : Bool
  /-- Art. 3(8): its legislation requires prior informed consent. -/
  requiresPIC : Bool
  /-- Art. 3(8): access complied with its access and benefit-sharing legislation. -/
  accessCompliant : Bool
  deriving DecidableEq, Repr

/-- Art. 3(8): illegally accessed genetic resources. -/
def Provider.illegallyAccessed (p : Provider) : Bool :=
  p.party && p.requiresPIC && !p.accessCompliant

/-- Art. 3(8): where the provider requires no prior informed consent, nothing is illegally
accessed in the sense of the Regulation. -/
theorem noPIC_not_illegal (p : Provider) (h : p.requiresPIC = false) :
    p.illegallyAccessed = false := by
  simp [Provider.illegallyAccessed, h]

/-- Art. 3(5): utilisation is research and development on the genetic or biochemical
composition; Art. 3(4): a user is a person who utilises. -/
def isUser (researchOnComposition : Bool) : Bool := researchOnComposition

/-! ## Due diligence: Art. 4 -/

/-- Art. 4(3): the information a user holds. -/
structure DDInfo where
  /-- Art. 4(3)(a): an internationally recognised certificate of compliance is available. -/
  ircc : Bool
  /-- Art. 4(3)(a): information on the content of the mutually agreed terms relevant for
  subsequent users. -/
  irccMatContent : Bool
  /-- Art. 4(3)(b)(i): date and place of access. -/
  dateAndPlace : Bool
  /-- Art. 4(3)(b)(ii): description of the resource utilised. -/
  description : Bool
  /-- Art. 4(3)(b)(iii): direct source and subsequent users. -/
  sourceAndSubsequentUsers : Bool
  /-- Art. 4(3)(b)(iv): presence or absence of rights and obligations. -/
  rightsAndObligations : Bool
  /-- Art. 4(3)(b)(v): an access permit is applicable. -/
  permitApplicable : Bool
  /-- Art. 4(3)(b)(v): the access permit is held. -/
  permit : Bool
  /-- Art. 4(3)(b)(vi): mutually agreed terms are applicable. -/
  matApplicable : Bool
  /-- Art. 4(3)(b)(vi): the mutually agreed terms, with benefit-sharing arrangements, are held. -/
  mat : Bool
  /-- Art. 7(2)(b): information that mutually agreed terms were established. -/
  matEstablished : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3)(b)(i) to (iv): the four unconditional items. -/
def DDInfo.basic (i : DDInfo) : Bool :=
  i.dateAndPlace && i.description && i.sourceAndSubsequentUsers && i.rightsAndObligations

/-- Art. 4(3): the information to seek, keep and transfer is complete. -/
def DDInfo.art4_3 (i : DDInfo) : Bool :=
  if i.ircc then i.irccMatContent
  else i.basic && (!i.permitApplicable || i.permit) && (!i.matApplicable || i.mat)

/-- Art. 7(2): the information submitted with the declaration at the stage of final development
is complete ((a) certificate, or (b) Art. 4(3)(b)(i) to (v) and information that mutually
agreed terms were established, where applicable). -/
def DDInfo.art7_2 (i : DDInfo) : Bool :=
  if i.ircc then true
  else i.basic && (!i.permitApplicable || i.permit) && (!i.matApplicable || i.matEstablished)

/-- Art. 7(2)(a): a certificate suffices for the declaration. -/
theorem ircc_7_2 (i : DDInfo) (h : i.ircc = true) : i.art7_2 = true := by
  simp [DDInfo.art7_2, h]

/-- Arts. 4(3) and 7(2): complete due diligence information gives a complete declaration when
holding the terms implies knowing they were established. -/
theorem art4_3_implies_7_2 (i : DDInfo) (h : i.art4_3 = true)
    (hm : i.mat = true → i.matEstablished = true) : i.art7_2 = true := by
  cases hi : i.ircc
  · cases ha : i.matApplicable <;> cases hmat : i.mat <;>
      simp_all [DDInfo.art4_3, DDInfo.art7_2]
  · simp [DDInfo.art7_2, hi]

/-- Art. 4(3): where the user is supplied by a registered collection or under the PGRFA rule. -/
inductive Source where
  /-- Art. 4(7): a collection included in the register of Art. 5(1). -/
  | registeredCollection
  /-- Art. 4(4): PGRFA under the standard material transfer agreement. -/
  | pgrfaSMTA
  /-- Any other source. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(3): what the user did with the information. -/
structure Conduct where
  /-- Art. 4(3): the information held. -/
  info : DDInfo
  /-- Arts. 4(4) and 4(7): source. -/
  source : Source
  /-- Art. 4(3): the information is kept. -/
  kept : Bool
  /-- Art. 4(3): there is a subsequent user. -/
  hasSubsequentUser : Bool
  /-- Art. 4(3): the information is transferred to subsequent users. -/
  transferred : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3) and 4(7): the duty to seek information is fulfilled. -/
def Conduct.sought (c : Conduct) : Bool :=
  c.info.art4_3 || c.source == .registeredCollection

/-- Art. 4(1), (3), (4) and (7): due diligence exercised. -/
def Conduct.dueDiligence (c : Conduct) : Bool :=
  c.source == .pgrfaSMTA || (c.sought && c.kept && (!c.hasSubsequentUser || c.transferred))

/-- Art. 4(4): PGRFA under the standard material transfer agreement: due diligence deemed
exercised. -/
theorem pgrfa_deemed (c : Conduct) (h : c.source = .pgrfaSMTA) : c.dueDiligence = true := by
  simp [Conduct.dueDiligence, h]

/-- Art. 4(7): a registered collection relieves the user of seeking the information. -/
theorem collection_relieves_seeking (c : Conduct) (h : c.source = .registeredCollection)
    (hk : c.kept = true) (ht : c.transferred = true) : c.dueDiligence = true := by
  simp [Conduct.dueDiligence, Conduct.sought, h, hk, ht]

/-- Art. 4(7): but not of keeping it ("as regards the seeking of information" only). -/
theorem collection_still_keeps (c : Conduct) (hk : c.kept = false)
    (h : c.source = .registeredCollection) : c.dueDiligence = false := by
  simp [Conduct.dueDiligence, h, hk]

/-- Art. 4(2): transfer and utilisation in accordance with mutually agreed terms where these are
required. -/
def art4_2 (matRequired actsPerMAT : Bool) : Bool := !matRequired || actsPerMAT

/-- Art. 4(5): with insufficient information or persisting uncertainty, obtain a permit and
mutually agreed terms, or discontinue. -/
def art4_5 (insufficientOrUncertain obtainedPermitAndMAT discontinued : Bool) : Bool :=
  !insufficientOrUncertain || obtainedPermitAndMAT || discontinued

/-- Art. 4(5): continuing in uncertainty without permit and terms breaches the Article. -/
theorem uncertainty_continue_breach : art4_5 true false false = false := rfl

/-- Art. 4: a user situation. -/
structure User where
  /-- Art. 2: the resource utilised. -/
  resource : Resource
  /-- Art. 4(3): the conduct of the user. -/
  conduct : Conduct
  /-- Art. 4(2): mutually agreed terms are required by applicable law. -/
  matRequired : Bool
  /-- Art. 4(2): transfer and utilisation follow those terms. -/
  actsPerMAT : Bool
  /-- Art. 4(5): information insufficient or uncertainty persisting. -/
  insufficientOrUncertain : Bool
  /-- Art. 4(5): permit and mutually agreed terms obtained. -/
  obtainedPermitAndMAT : Bool
  /-- Art. 4(5): utilisation discontinued. -/
  discontinued : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) to (5): the user complies. -/
def User.art4Compliant (u : User) : Bool :=
  u.conduct.dueDiligence && art4_2 u.matRequired u.actsPerMAT &&
    art4_5 u.insufficientOrUncertain u.obtainedPermitAndMAT u.discontinued

/-- Arts. 2 and 17(3): Art. 4 binds the user on `today`. -/
def User.art4Applies (u : User) (today : Date) : Bool :=
  u.resource.inScope && decide (userObligationsFrom ≤ today)

/-- Arts. 4 and 11(1): an infringement of Art. 4 on `today`. -/
def User.infringesArt4 (u : User) (today : Date) : Bool :=
  u.art4Applies today && !u.art4Compliant

/-- Art. 17(3): no infringement of Art. 4 before 12 October 2015. -/
theorem no_infringement_before (u : User) (today : Date) (h : today < userObligationsFrom) :
    u.infringesArt4 today = false := by
  have h1 : today.toDays < userObligationsFrom.toDays := h
  have h2 : ¬ (userObligationsFrom ≤ today) := fun h3 => by
    have : userObligationsFrom.toDays ≤ today.toDays := h3
    omega
  simp [User.infringesArt4, User.art4Applies, h2]

/-- Art. 2: no infringement of Art. 4 for resources outside the scope. -/
theorem no_infringement_out_of_scope (u : User) (today : Date) (h : u.resource.inScope = false) :
    u.infringesArt4 today = false := by
  simp [User.infringesArt4, User.art4Applies, h]

/-- Art. 4(6): retention period in years. -/
def retentionYears : Nat := 20

/-- Art. 4(6): day number of the last day of retention, counted from the last day of
utilisation under Art. 3 of Regulation 1182/71. -/
def retentionLastDay (endOfUtilisation : Date) : Nat :=
  Reg1182_71.Period.lastDay endOfUtilisation (.years retentionYears)

/-- Art. 4(6): the information must still be kept on `now`. -/
def mustKeep (endOfUtilisation now : Date) : Bool :=
  decide (now.toDays ≤ retentionLastDay endOfUtilisation)

/-- Art. 4(6): the retention period ends after the end of utilisation. -/
theorem retention_after_end (e : Date) (h : e.Valid) : e.toDays ≤ retentionLastDay e :=
  Date.toDays_le_addMonths h _

/-- Art. 4(6): a later end of utilisation never shortens retention. -/
theorem retention_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    retentionLastDay a ≤ retentionLastDay b :=
  Reg1182_71.lastDay_mono ha hb h _

/-- Art. 4(8): a pathogen case. -/
structure PathogenCase where
  /-- Art. 4(8)(b): commencement of utilisation. -/
  start : Date
  /-- Art. 4(8)(a): termination of the threat, if it has ended. -/
  threatEnded : Option Date
  /-- Art. 4(8), third subparagraph: date of a request for market approval or of placing on the
  market, if any. -/
  marketRequest : Option Date
  deriving DecidableEq, Repr

/-- Art. 4(8)(a) and (b): day number by which 4(3) or 4(5) must be fulfilled, whichever limit is
earlier, counted under Regulation 1182/71. -/
def PathogenCase.baseDeadline (hol : List Date) (p : PathogenCase) : Nat :=
  match p.threatEnded with
  | none => Reg1182_71.periodEnd hol p.start (.months 3)
  | some e => min (Reg1182_71.periodEnd hol e (.months 1))
      (Reg1182_71.periodEnd hol p.start (.months 3))

/-- Art. 4(8), third subparagraph: a market approval request brings the deadline forward to the
day of the request (assumption). -/
def PathogenCase.deadline (hol : List Date) (p : PathogenCase) : Nat :=
  match p.marketRequest with
  | none => p.baseDeadline hol
  | some m => min m.toDays (p.baseDeadline hol)

/-- Art. 4(8): never later than three months after commencement. -/
theorem deadline_le_three_months (hol : List Date) (p : PathogenCase) :
    p.deadline hol ≤ Reg1182_71.periodEnd hol p.start (.months 3) := by
  have hb : p.baseDeadline hol ≤ Reg1182_71.periodEnd hol p.start (.months 3) := by
    unfold PathogenCase.baseDeadline
    split
    · exact Nat.le_refl _
    · exact Nat.min_le_right _ _
  unfold PathogenCase.deadline
  split
  · exact hb
  · exact Nat.le_trans (Nat.min_le_right _ _) hb

/-- Art. 4(8) with Art. 3(4) of Regulation 1182/71: the base deadline is a working day. -/
theorem baseDeadline_working (hol : List Date) (p : PathogenCase) :
    Reg1182_71.isWorkingDay hol (p.baseDeadline hol) = true := by
  unfold PathogenCase.baseDeadline
  split
  · exact Reg1182_71.periodEnd_isWorking _ _ _
  · rw [Nat.min_def]
    split
    · exact Reg1182_71.periodEnd_isWorking _ _ _
    · exact Reg1182_71.periodEnd_isWorking _ _ _

/-- Art. 4(8), second subparagraph: utilisation must be discontinued on `today` if the
obligations were not fulfilled by the deadline. -/
def PathogenCase.mustDiscontinue (hol : List Date) (p : PathogenCase) (fulfilled : Bool)
    (today : Date) : Bool :=
  !fulfilled && decide (p.deadline hol < today.toDays)

/-- Art. 4(8), fourth subparagraph: exclusive rights may be claimed only with timely prior
informed consent and mutually agreed terms, or once agreement with the provider is reached. -/
def mayClaimExclusiveRights (picTimely matEstablished agreementWithProvider : Bool) : Bool :=
  (picTimely && matEstablished) || agreementWithProvider

/-! ## Register of collections: Art. 5 -/

/-- Art. 5(3): capacities a collection must demonstrate. -/
structure Collection where
  /-- Art. 5(3)(a): standardised procedures for exchange and supply. -/
  standardisedProcedures : Bool
  /-- Art. 5(3)(b): supply only with documentation of legal access. -/
  documentedSupply : Bool
  /-- Art. 5(3)(c): records of all samples supplied. -/
  records : Bool
  /-- Art. 5(3)(d): unique identifiers used. -/
  uniqueIdentifiers : Bool
  /-- Art. 5(3)(d): unique identifiers are possible. -/
  identifiersPossible : Bool
  /-- Art. 5(3)(e): tracking and monitoring tools. -/
  tracking : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): the criteria are met ((d) only "where possible"). -/
def Collection.meetsCriteria (c : Collection) : Bool :=
  c.standardisedProcedures && c.documentedSupply && c.records &&
    (c.uniqueIdentifiers || !c.identifiersPossible) && c.tracking

/-- Art. 5(2): inclusion follows a request of the holder and verification by the Member State. -/
def includedOnRequest (requested : Bool) (c : Collection) : Bool := requested && c.meetsCriteria

/-- Art. 5(2): no inclusion without a request of the holder (the register is voluntary). -/
theorem no_request_no_inclusion (c : Collection) : includedOnRequest false c = false := rfl

/-- Art. 5(4): outcome of the regular verification by the Member State. -/
inductive Verification where
  /-- The criteria are met. -/
  | meets
  /-- Evidence that the criteria are not met: remedial actions in dialogue with the holder. -/
  | shortfallEvidence
  /-- Determination that the collection no longer complies: the Commission is informed. -/
  | noLongerComplies
  deriving DecidableEq, Repr

/-- Art. 5(4): remedial actions or measures are to be identified. -/
def Verification.remedialActions : Verification → Bool
  | .shortfallEvidence => true
  | _ => false

/-- Art. 5(4), third and fourth subparagraphs: listing after the verification. -/
def listedAfter (listed : Bool) (v : Verification) : Bool := listed && v != .noLongerComplies

/-- Art. 5(4): evidence of a shortfall alone does not remove a collection. -/
theorem shortfall_keeps_listing : listedAfter true .shortfallEvidence = true := rfl

/-- Art. 5(4): a determination of non-compliance removes it. -/
theorem noncompliance_removes (l : Bool) : listedAfter l .noLongerComplies = false := by
  cases l <;> rfl

/-! ## Monitoring user compliance: Art. 7 -/

/-- Art. 7: the two check-points. -/
inductive CheckPoint where
  /-- Art. 7(1): receipt of research funding. -/
  | researchFunding
  /-- Art. 7(2): stage of final development of a product. -/
  | finalDevelopment
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): a due diligence declaration is required at the check-point. -/
def declarationRequired (cp : CheckPoint) (fundingReceived finalStageReached utilisation : Bool) :
    Bool :=
  match cp with
  | .researchFunding => fundingReceived && utilisation
  | .finalDevelopment => finalStageReached && utilisation

/-- Art. 7(1) and (2): who declares to whom. -/
def CheckPoint.addressee : CheckPoint → String
  | .researchFunding => "the Member State or the Commission requesting the declaration"
  | .finalDevelopment => "the competent authority of Art. 6(1)"

/-- Art. 7(3): recipients of the information. -/
inductive Recipient where
  /-- The Access and Benefit-Sharing Clearing House (Art. 14(1) of the Protocol). -/
  | clearingHouse
  /-- The Commission. -/
  | commission
  /-- Competent national authorities under Art. 13(2) of the Protocol. -/
  | providerAuthority
  deriving DecidableEq, Repr

/-- Art. 7(3): the competent authority transmits to these recipients. -/
def recipients (providerAppropriate : Bool) : List Recipient :=
  [.clearingHouse, .commission] ++ (if providerAppropriate then [.providerAuthority] else [])

/-- Art. 7(3): the Clearing House and the Commission always receive the information. -/
theorem clearingHouse_always (b : Bool) :
    Recipient.clearingHouse ∈ recipients b ∧ Recipient.commission ∈ recipients b := by
  cases b <;> simp [recipients]

/-- Art. 7(2): a complete declaration at the stage of final development. -/
def finalDeclarationOk (declaredArt4 : Bool) (i : DDInfo) : Bool := declaredArt4 && i.art7_2

/-! ## Best practices: Art. 8 -/

/-- Art. 8(1) and (2): an application for recognition. -/
structure BestPracticeApplication where
  /-- Art. 8(1): by an association of users or another interested party. -/
  eligibleApplicant : Bool
  /-- Art. 8(1): supported by evidence and information. -/
  evidence : Bool
  /-- Art. 8(2): effectively implemented, it enables compliance with Art. 4. -/
  enablesArt4 : Bool
  /-- Art. 8(2): effectively implemented, it enables compliance with Art. 7. -/
  enablesArt7 : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2): the Commission grants recognition. -/
def BestPracticeApplication.recognised (a : BestPracticeApplication) : Bool :=
  a.eligibleApplicant && a.evidence && a.enablesArt4 && a.enablesArt7

/-- Art. 8(2): recognition requires enabling compliance with both Arts. 4 and 7. -/
theorem recognised_needs_both (a : BestPracticeApplication) (h : a.recognised = true) :
    a.enablesArt4 = true ∧ a.enablesArt7 = true := by
  simp only [BestPracticeApplication.recognised, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

/-- Art. 8(4): repeated or significant non-compliance triggers an examination. -/
def examinationDue (repeatedOrSignificant : Bool) : Bool := repeatedOrSignificant

/-- Art. 8(5): withdrawal of recognition. -/
def withdrawn (changesCompromise nonComplianceFromDeficiency : Bool) : Bool :=
  changesCompromise || nonComplianceFromDeficiency

/-! ## Checks, records and penalties: Arts. 9 to 11 -/

/-- Art. 9(3)(a) and (b): the grounds are those of Art. 10(2) of the Timber Regulation (a
risk-based plan, or relevant information including substantiated concerns). -/
abbrev CheckGround := EuLaw.Environment.Timber.CheckGround

/-- Art. 9(3): grounds present. -/
def checkGrounds (inPlan relevantInformation : Bool) : List CheckGround :=
  (if inPlan then [.plan] else []) ++ (if relevantInformation then [.substantiatedConcern] else [])

/-- Art. 9(4): what a check may examine. -/
inductive CheckScope where
  /-- Art. 9(4)(a): measures taken to exercise due diligence. -/
  | ddMeasures
  /-- Art. 9(4)(b): documentation and records. -/
  | documentation
  /-- Art. 9(4)(c): instances where Art. 7 declarations were due. -/
  | declarations
  /-- Art. 9(4), second subparagraph: on-the-spot checks. -/
  | onTheSpot
  deriving DecidableEq, Repr

/-- Art. 9(6): measures after a check. -/
inductive Measure where
  /-- Art. 9(6), first subparagraph: notice of remedial action or measures. -/
  | remedialNotice
  /-- Art. 9(6), second subparagraph: immediate interim measures. -/
  | interim
  deriving DecidableEq, Repr

/-- Art. 9(6): measures by whether shortcomings were detected and whether their nature calls for
interim measures (penalties under Art. 11 are not affected). -/
def measures (shortcomings interimByNature : Bool) : List Measure :=
  if !shortcomings then [] else if interimByNature then [.remedialNotice, .interim]
  else [.remedialNotice]

/-- Art. 9(6): a notice is mandatory once shortcomings are detected. -/
theorem notice_mandatory (i : Bool) : Measure.remedialNotice ∈ measures true i := by
  cases i <;> simp [measures]

/-- Art. 9(6): no measures without shortcomings. -/
theorem no_shortcomings_no_measures (i : Bool) : measures false i = [] := rfl

/-- Art. 10(1): day number of the last day of the minimum retention of check records. -/
def recordsLastDay (check : Date) : Nat := Reg1182_71.Period.lastDay check (.years 5)

/-- Art. 11(1): articles whose infringement must carry penalties. -/
def penalisable (art : Nat) : Bool := art == 4 || art == 7

/-- Art. 11(1): Arts. 5 (collections) and 9(5) (assistance) are not listed. -/
theorem art5_art9_not_listed : penalisable 5 = false ∧ penalisable 9 = false := by decide

/-! ## Non-vacuity witness -/

/-- Witness for Arts. 2 and 4: a plant extract accessed in 2016 under a certificate. -/
def witness : User where
  resource := ⟨.geneticResource, true, ⟨2016, 3, 1⟩, true, true, false⟩
  conduct := ⟨⟨true, true, false, false, false, false, false, false, true, true, true⟩,
    .other, true, true, true⟩
  matRequired := true
  actsPerMAT := true
  insufficientOrUncertain := false
  obtainedPermitAndMAT := false
  discontinued := false

/-- Witness for Arts. 2 and 4: in scope, compliant, no infringement in 2020. -/
theorem witness_ok : witness.resource.inScope = true ∧ witness.art4Compliant = true ∧
    witness.infringesArt4 ⟨2020, 1, 1⟩ = false := by decide

end EuLaw.Environment.Nagoya
