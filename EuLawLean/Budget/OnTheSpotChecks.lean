import EuLawLean.Budget.FinancialInterests

/-!
# Regulation (Euratom, EC) No 2185/96: on-the-spot checks and inspections by the Commission

## Sources

* Council Regulation (Euratom, EC) No 2185/96 of 11 November 1996 concerning on-the-spot checks
  and inspections carried out by the Commission in order to protect the European Communities'
  financial interests against fraud and other irregularities, OJ L 292, 15.11.1996, p. 2,
  CELEX 31996R2185, ELI <http://data.europa.eu/eli/reg/1996/2185/oj>.
* Version used: the original text 31996R2185, retrieved from CELLAR on 11 December 2026.
  CELLAR records no amending act and no corrigendum, so the original text is the text in
  force. Regulation (EU, Euratom) No 883/2013 (`EuLaw.Budget.OLAF`) lets OLAF carry out the
  checks of this Regulation (its Art. 3); that act is modelled separately.
* The checks are the "additional general provisions" announced by Art. 10 of Regulation
  (EC, Euratom) No 2988/95 (`EuLaw.Budget.FinancialInterests`), whose irregularity (Art. 1(2))
  and persons concerned (Art. 7) are reused here.

No judgment of the Court of Justice is cited.

## Checked figures and rules

* Art. 1: scope; additional general provisions under Art. 10 of Regulation 2988/95, without
  prejudice to the sectoral rules, no effect on criminal prosecution or mutual assistance in
  criminal matters.
* Art. 2: three grounds: serious or transnational irregularities or irregularities that may
  involve operators acting in several Member States; the situation in a Member State requires
  strengthened checks in a particular case; the request of the Member State concerned.
* Art. 3: no check while similar sectoral checks on the same facts and the same operators are
  carried out; account taken of national inspections on the same facts.
* Art. 4: preparation and conduct in close cooperation with the Member State, notified in good
  time of the object, purpose and legal basis; national officials may participate; joint check
  if the Member State so wishes.
* Art. 5: checks on operators within Art. 7 of Regulation 2988/95 where there are reasons to
  think that irregularities have been committed; duty to grant access to premises, land, means
  of transport or other business areas; other operators concerned only where strictly
  necessary to establish whether an irregularity exists.
* Art. 6: Commission inspectors with a written authorisation and a document on subject-matter
  and purpose; national procedural rules; observers from other Member States and outside
  bodies only with the agreement of the Member State concerned.
* Art. 7: access under the same conditions as national administrative inspectors to the
  information and documentation required; the eight listed objects; precautionary measures at
  the Commission's request.
* Art. 8: professional secrecy, need-to-know recipients, purpose limitation, observer
  information used for other purposes only with the agreement of the Member State of origin;
  reporting of facts and of the result; reports admissible like national reports when they
  respect national procedure and annex the material; countersignature of joint reports; data
  protection; checks outside Community territory.
* Art. 9: national assistance when an Art. 5 operator resists.
* Art. 10: entry into force on the third day after publication (18 November 1996); applies
  from 1 January 1997.

## Assumptions

* Art. 2: the three indents are alternatives; at least one must hold. The first indent is
  read as three alternatives (serious, transnational, operators in several Member States).
* Art. 4: "in good time" is not quantified; the model requires a notice dated before the day
  of the check, plus a Boolean judgement that it left enough time to provide help.
* Art. 5: the first and third paragraphs are alternatives for the target of a check; the
  second operator category needs a link to the facts subject to a check of a suspected
  operator, modelled as a Boolean.
* Art. 7(1): the access of Commission inspectors is modelled as the conjunction of what
  national administrative inspectors may access and what the check requires; national law is
  an input (`nationalAccess`).
* Art. 8(1): "persons whose functions require them to know it" is a Boolean input. The
  purpose limitation, which the text addresses to the Community institutions, is applied to
  every recipient except observer information used with the agreement of the Member State
  of origin.
* Art. 8(3): admissibility depends on the national procedure and the annexed material; the
  countersignature of joint reports is a separate duty, not a condition of admissibility.
* Art. 1, second paragraph, and Art. 3: a sectoral rule on the same facts and operators bars a
  parallel check under this Regulation; other interplay with sectoral rules is not modelled.

## Not modelled

The content of national procedural rules (Art. 6(1)), the substance of national
precautionary measures (Art. 7(2)) and of national secrecy rules (Art. 8(1)); Directive 95/46
(Art. 8(4)) is a Boolean input.
-/

namespace EuLaw.Budget.OnTheSpotChecks

open EuLaw.Time
open EuLaw.Budget.FinancialInterests (Operator Conduct)

/-! ## Art. 10: dates -/

/-- Art. 10: publication in OJ L 292 of 15 November 1996. -/
def published : Date := ⟨1996, 11, 15⟩

/-- Art. 10, first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 10, first paragraph: the Regulation entered into force on 18 November 1996. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1996, 11, 18⟩ := by decide

/-- Art. 10, second paragraph: it applies from 1 January 1997 (the date recorded in
    `FinancialInterests.onTheSpotRulesApply`). -/
def applicationDate : Date := FinancialInterests.onTheSpotRulesApply

/-- Art. 10: adopted on 11 November 1996, as recorded under Art. 10 of Regulation 2988/95. -/
theorem adoption_consistent :
    FinancialInterests.onTheSpotRulesAdopted < published ∧ published < entryIntoForce ∧
      entryIntoForce < applicationDate := by decide

/-! ## Art. 1: scope -/

/-- Art. 1, first paragraph: the checks protect against irregularities as defined in
    Art. 1(2) of Regulation 2988/95. -/
def targetsIrregularity (c : Conduct) : Bool := c.isIrregularity

/-- Art. 1, third paragraph: the Regulation does not affect national powers of criminal
    prosecution nor mutual assistance in criminal matters. -/
def affectsCriminalProsecution : Bool := false

/-! ## Art. 2: grounds -/

/-- Art. 2: the facts relevant to the grounds for a check under this Regulation. -/
structure Grounds where
  /-- First indent: the irregularity is serious. -/
  serious : Bool := false
  /-- First indent: the irregularity is transnational. -/
  transnational : Bool := false
  /-- First indent: it may involve economic operators acting in several Member States. -/
  operatorsInSeveralStates : Bool := false
  /-- Second indent: the situation in a Member State requires strengthened checks in a
      particular case, to ensure an equivalent level of protection. -/
  strengtheningRequired : Bool := false
  /-- Third indent: the Member State concerned has requested the check. -/
  requestedByMemberState : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2, first indent. -/
def Grounds.firstIndent (g : Grounds) : Bool :=
  g.serious || g.transnational || g.operatorsInSeveralStates

/-- Art. 2: at least one of the three indents applies. -/
def Grounds.any (g : Grounds) : Bool :=
  g.firstIndent || g.strengtheningRequired || g.requestedByMemberState

/-- Art. 2, third indent: a request of the Member State concerned is a ground on its own. -/
theorem request_is_ground (g : Grounds) (h : g.requestedByMemberState = true) :
    g.any = true := by
  simp [Grounds.any, h]

/-- Art. 2: a purely domestic, non-serious case without a request or a need to strengthen
    checks has no ground. -/
theorem no_ground_default : ({} : Grounds).any = false := rfl

/-! ## Art. 5: economic operators subject to checks -/

/-- Art. 5: the operator on whom the check is carried out. -/
inductive Target where
  /-- First paragraph: an operator within Art. 7 of Regulation 2988/95, with reasons to think
      that irregularities have been committed. -/
  | suspected (o : Operator) (reasonsToThink : Bool)
  /-- Third paragraph: another economic operator concerned, holding pertinent information on
      the facts subject to the check. -/
  | otherConcerned (strictlyNecessary holdsPertinentInformation : Bool)
  deriving Repr

/-- Art. 5: the target may be checked. -/
def Target.permitted : Target → Bool
  | .suspected o r => o.withinArt7 && r
  | .otherConcerned n p => n && p

/-- Art. 9: the operators "referred to in Article 5" are the suspected operators within
    Art. 7 of Regulation 2988/95 (first paragraph) and the other operators concerned (third
    paragraph). -/
def Target.isArt5Operator (t : Target) : Bool := t.permitted

/-- Art. 5, first paragraph: no check on an operator without reasons to think that
    irregularities have been committed. -/
theorem suspected_needs_reasons (o : Operator) :
    (Target.suspected o false).permitted = false := by
  simp [Target.permitted]

/-- Art. 5, first paragraph, with Art. 7 of Regulation 2988/95: an unconnected person is not a
    suspected operator. -/
theorem unconnected_not_target (o : Operator) (r : Bool) (h : o.role = .unconnected) :
    (Target.suspected o r).permitted = false := by
  simp [Target.permitted, Operator.withinArt7, h]

/-- Art. 5, third paragraph: another operator only where strictly necessary. -/
theorem other_needs_necessity (p : Bool) :
    (Target.otherConcerned false p).permitted = false := rfl

/-- Art. 5, second paragraph: the business areas to which operators must grant access. -/
inductive Place where
  /-- Premises. -/
  | premises
  /-- Land. -/
  | land
  /-- Means of transport. -/
  | meansOfTransport
  /-- Other areas. -/
  | otherArea
  deriving DecidableEq, Repr

/-- Art. 5, second paragraph: access is owed to an area used for business purposes. -/
def accessOwed (_ : Place) (usedForBusiness : Bool) : Bool := usedForBusiness

/-- Art. 5, second paragraph: private areas not used for business are outside the duty. -/
theorem private_area_not_owed (p : Place) : accessOwed p false = false := rfl

/-! ## Art. 4: notice and cooperation -/

/-- Art. 4: the notice given to the competent authorities of the Member State concerned. -/
structure Notice where
  /-- The day of notification. -/
  day : Date
  /-- It states the object of the check. -/
  object : Bool
  /-- It states the purpose. -/
  purpose : Bool
  /-- It states the legal basis. -/
  legalBasis : Bool
  /-- Assessment that it left the authorities time to provide the requisite help. -/
  enoughTimeForHelp : Bool
  deriving DecidableEq, Repr

/-- Art. 4, first paragraph: notified in good time of object, purpose and legal basis.
    Assumption: the notice precedes the day of the check. -/
def Notice.inGoodTime (n : Notice) (checkDay : Date) : Bool :=
  n.object && n.purpose && n.legalBasis && n.enoughTimeForHelp && decide (n.day < checkDay)

/-- Art. 4, second paragraph: a joint check when the Member State so wishes. -/
def joint (memberStateWishes : Bool) : Bool := memberStateWishes

/-! ## Art. 6: inspectors -/

/-- Art. 6(1): the documents produced by the Commission inspectors. -/
structure Credentials where
  /-- Second subparagraph: a written authorisation showing identity and position. -/
  writtenAuthorisation : Bool
  /-- Second subparagraph: a document indicating the subject-matter and purpose. -/
  subjectMatterDocument : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): the inspectors may exercise their powers. -/
def Credentials.valid (c : Credentials) : Bool := c.writtenAuthorisation && c.subjectMatterDocument

/-- Art. 6(2): observers from other Member States or outside technical bodies. -/
def assistanceAllowed (agreementOfMemberState guarantees : Bool) : Bool :=
  agreementOfMemberState && guarantees

/-! ## Art. 3: relation to sectoral and national checks -/

/-- Art. 3: checks on the same facts and the same operators. -/
structure Concurrent where
  /-- First paragraph: a similar check under Community sectoral regulations is carried out at
      the same time on the same facts and operators. -/
  sectoralSameTime : Bool := false
  /-- Second paragraph: national inspections on the same facts, in progress or done. -/
  nationalInspections : Bool := false
  /-- Second paragraph: the Commission has taken them into account. -/
  nationalTakenIntoAccount : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3: the check does not duplicate a sectoral check and takes account of national
    inspections. -/
def Concurrent.ok (c : Concurrent) : Bool :=
  !c.sectoralSameTime && (!c.nationalInspections || c.nationalTakenIntoAccount)

/-! ## The check as a whole -/

/-- Arts. 2 to 6: a check or inspection the Commission proposes to carry out. -/
structure Check where
  /-- The day of the check. -/
  day : Date
  /-- Art. 2: the facts for the grounds. -/
  grounds : Grounds
  /-- Art. 5: the operator checked. -/
  target : Target
  /-- Art. 3: concurrent checks. -/
  concurrent : Concurrent := {}
  /-- Art. 4: the notice, if any. -/
  notice : Option Notice
  /-- Art. 6(1): the inspectors' documents. -/
  credentials : Credentials
  deriving Repr

/-- Art. 4: the Member State was notified in good time. -/
def Check.notified (c : Check) : Bool :=
  match c.notice with
  | none => false
  | some n => n.inGoodTime c.day

/-- Arts. 2 to 6 and 10: the check is lawful under this Regulation. -/
def Check.lawful (c : Check) : Bool :=
  decide (applicationDate ≤ c.day) && c.grounds.any && c.target.permitted && c.concurrent.ok &&
    c.notified && c.credentials.valid

/-- Art. 2: no check without a ground in Art. 2. -/
theorem no_check_without_ground (c : Check) (h : c.grounds.any = false) :
    c.lawful = false := by
  simp [Check.lawful, h]

/-- Art. 10: no check under this Regulation before 1 January 1997. -/
theorem no_check_before_application (c : Check) (h : c.day < applicationDate) :
    c.lawful = false := by
  have : ¬ applicationDate ≤ c.day := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [Check.lawful, this]

/-- Art. 4: no check without notice to the Member State. -/
theorem no_check_without_notice (c : Check) (h : c.notice = none) : c.lawful = false := by
  simp [Check.lawful, Check.notified, h]

/-- Art. 3, first paragraph: no check in parallel with a sectoral check on the same facts. -/
theorem no_parallel_sectoral (c : Check) (h : c.concurrent.sectoralSameTime = true) :
    c.lawful = false := by
  simp [Check.lawful, Concurrent.ok, h]

/-- Art. 6(1): no check without a written authorisation. -/
theorem no_check_without_authorisation (c : Check)
    (h : c.credentials.writtenAuthorisation = false) : c.lawful = false := by
  simp [Check.lawful, Credentials.valid, h]

/-- Arts. 2 and 5: a lawful check has a ground and a permitted target. -/
theorem lawful_ground_and_target (c : Check) (h : c.lawful = true) :
    c.grounds.any = true ∧ c.target.permitted = true := by
  simp only [Check.lawful, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.2, h.1.1.1.2⟩

/-! ## Art. 7: access to information -/

/-- Art. 7(1), second subparagraph: what the checks may concern in particular. -/
inductive Item where
  /-- Professional books and documents, including invoices, pay slips and bank statements. -/
  | professionalBooks
  /-- Computer data. -/
  | computerData
  /-- Production, packaging and dispatching systems and methods. -/
  | productionSystems
  /-- Physical checks of the nature and quantity of goods or completed operations. -/
  | physicalChecks
  /-- Taking and checking of samples. -/
  | samples
  /-- Progress of financed works and investments and use of completed investments. -/
  | progressOfWorks
  /-- Budgetary and accounting documents. -/
  | budgetaryDocuments
  /-- Financial and technical implementation of subsidised projects. -/
  | implementationOfProjects
  deriving DecidableEq, Repr

/-- Art. 7(1): the eight listed objects. -/
def Item.all : List Item :=
  [.professionalBooks, .computerData, .productionSystems, .physicalChecks, .samples,
   .progressOfWorks, .budgetaryDocuments, .implementationOfProjects]

/-- Art. 7(1): the list is complete for the type. -/
theorem Item.mem_all (i : Item) : i ∈ Item.all := by cases i <;> decide

/-- Art. 7(1), first subparagraph: Commission inspectors have access to an item when national
    administrative inspectors would, under national legislation, and the item is required for
    the proper conduct of the check. -/
def commissionAccess (nationalAccess required : Item → Bool) (i : Item) : Bool :=
  nationalAccess i && required i

/-- Art. 7(1): access is never broader than that of national administrative inspectors. -/
theorem access_le_national (nationalAccess required : Item → Bool) (i : Item)
    (h : commissionAccess nationalAccess required i = true) : nationalAccess i = true := by
  simp only [commissionAccess, Bool.and_eq_true] at h
  exact h.1

/-- Art. 7(1): access only to what the check requires. -/
theorem access_le_required (nationalAccess required : Item → Bool) (i : Item)
    (h : commissionAccess nationalAccess required i = true) : required i = true := by
  simp only [commissionAccess, Bool.and_eq_true] at h
  exact h.2

/-- Art. 7(1): wider national powers never reduce Commission access (monotonicity). -/
theorem access_mono (n₁ n₂ required : Item → Bool) (hn : ∀ i, n₁ i = true → n₂ i = true)
    (i : Item) (h : commissionAccess n₁ required i = true) :
    commissionAccess n₂ required i = true := by
  simp only [commissionAccess, Bool.and_eq_true] at *
  exact ⟨hn i h.1, h.2⟩

/-- Counterexample to "the Commission may always see what the check requires": where
    national law denies national inspectors access to bank statements, the Commission has no
    access to them under Art. 7(1) either, although the check requires them. -/
theorem required_not_enough :
    commissionAccess (fun i => i != .professionalBooks) (fun _ => true) .professionalBooks
      = false := rfl

/-- Art. 7(2): precautionary measures by the Member State at the Commission's request, where
    necessary. -/
def precautionaryMeasuresDue (necessary requested : Bool) : Bool := necessary && requested

/-! ## Art. 8: confidentiality, reports, data protection -/

/-- Art. 8(1): a proposed communication or use of information obtained under the
    Regulation. -/
structure Disclosure where
  /-- Recipient within the institutions or the Member States. -/
  recipientInInstitutionsOrStates : Bool
  /-- The recipient's functions require knowing it. -/
  needToKnow : Bool
  /-- Used to protect the Communities' financial interests. -/
  forProtection : Bool
  /-- Information obtained by observers under Art. 6(2), used by their Member State. -/
  observerInformation : Bool := false
  /-- Agreement of the Member State where it was obtained. -/
  agreementOfOrigin : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1), second subparagraph: the communication or use is permitted. Use for another
    purpose is possible only for observer information with the agreement of the Member State
    where it was obtained. -/
def Disclosure.permitted (d : Disclosure) : Bool :=
  d.recipientInInstitutionsOrStates && d.needToKnow &&
    (d.forProtection || (d.observerInformation && d.agreementOfOrigin))

/-- Art. 8(1): no communication to a person without need to know. -/
theorem no_disclosure_without_need (d : Disclosure) (h : d.needToKnow = false) :
    d.permitted = false := by
  simp [Disclosure.permitted, h]

/-- Art. 8(2): what the Commission must report to the Member State where the check took
    place: any fact or suspicion of an irregularity as soon as possible, and in any event the
    result. -/
def mustReport (factOrSuspicion : Bool) : List String :=
  (if factOrSuspicion then ["fact or suspicion of irregularity"] else []) ++ ["result"]

/-- Art. 8(2): the result is always reported. -/
theorem result_always_reported (b : Bool) : "result" ∈ mustReport b := by
  cases b <;> simp [mustReport]

/-- Art. 8(3) and (5): the inspectors' report. -/
structure Report where
  /-- Art. 8(3): account taken of national procedural requirements (for a check outside the
      Community, Art. 8(5): conditions enabling admissibility). -/
  followsNationalProcedure : Bool
  /-- Art. 8(3): the material and supporting documents of Art. 7 are annexed. -/
  materialAnnexed : Bool
  /-- Art. 8(3): the check was joint under Art. 4, second paragraph. -/
  joint : Bool := false
  /-- Art. 8(3): the national inspectors who took part were asked to countersign. -/
  countersignatureSought : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(3): the report "thus prepared" (national procedure respected, material annexed) is
    admissible evidence like a national administrative report. -/
def Report.admissible (r : Report) : Bool :=
  r.followsNationalProcedure && r.materialAnnexed

/-- Art. 8(3), last sentence: for a joint check the national inspectors are asked to
    countersign. The text does not make admissibility depend on it. -/
def Report.countersignatureInOrder (r : Report) : Bool := !r.joint || r.countersignatureSought

/-- Art. 8(3): a joint report not offered for countersignature breaches the last sentence. -/
theorem joint_needs_countersignature (r : Report) (hj : r.joint = true)
    (hc : r.countersignatureSought = false) : r.countersignatureInOrder = false := by
  simp [Report.countersignatureInOrder, hj, hc]

/-- Art. 8(4): inspectors comply with data protection rules (Directive 95/46 and national
    provisions); a Boolean input. -/
def dataProtectionComplied (complied : Bool) : Bool := complied

/-! ## Art. 9: resistance -/

/-- Art. 9: the Member State must assist the inspectors when an Art. 5 operator resists. -/
def nationalAssistanceDue (t : Target) (resists : Bool) : Bool := t.isArt5Operator && resists

/-- Art. 9: no assistance duty without resistance. -/
theorem no_assistance_without_resistance (t : Target) :
    nationalAssistanceDue t false = false := by
  simp [nationalAssistanceDue]

/-! ## Counterexample and witness -/

/-- Art. 5, first paragraph: an operator who committed an irregularity. -/
def suspect : Operator := { legalCapacity := true, role := .committed }

/-- Arts. 2 to 6, non-vacuity witness: a lawful check on a suspected operator at the request of a Member
    State, notified a week ahead. -/
def witness : Check :=
  { day := ⟨2027, 3, 15⟩,
    grounds := { requestedByMemberState := true },
    target := .suspected suspect true,
    notice := some { day := ⟨2027, 3, 8⟩, object := true, purpose := true, legalBasis := true,
                     enoughTimeForHelp := true },
    credentials := { writtenAuthorisation := true, subjectMatterDocument := true } }

/-- Arts. 2 to 6: the witness is lawful, so `Check.lawful` is not vacuous. -/
theorem witness_lawful : witness.lawful = true := by decide

/-- Counterexample to "a Member State request suffices": with a ground in Art. 2 but no
    reasons to think that the operator committed an irregularity (Art. 5), the check is not
    lawful. -/
theorem request_not_sufficient :
    ({ witness with target := .suspected suspect false } : Check).lawful = false := by decide

end EuLaw.Budget.OnTheSpotChecks
