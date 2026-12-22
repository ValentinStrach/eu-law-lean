import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Regulation (EU) 2020/493: the False and Authentic Documents Online (FADO) system

Regulation (EU) 2020/493 of the European Parliament and of the Council of 30 March 2020 on the
False and Authentic Documents Online (FADO) system and repealing Council Joint Action
98/700/JHA, OJ L 107, 6.4.2020, p. 1, ELI <http://data.europa.eu/eli/reg/2020/493/oj>,
CELEX 32020R0493.

## Version used

The original OJ text: EUR-Lex lists the act as in force and gives no consolidated version, the
Regulation never having been amended. No pending proposal is modelled.

## Checked figures and rules

* Art. 1: the system holds information on authentic documents issued by Member States, the
  Union and third parties, and on false versions; its purposes are sharing between competent
  Member State authorities and sharing with other actors, including the general public.
* Art. 2(1): travel, identity, residence and civil status documents, driving licences and
  vehicle licences issued by Member States or the Union shall be included; the same documents
  issued by third parties, and related official documents (such as breeder documents) issued by
  Member States and, where applicable, third parties, may be included.
* Art. 2(2): the five mandatory information categories, points (a) to (e), and the optional
  further material of the second subparagraph.
* Art. 2(3): Member States and the Union shall transmit the mandatory information to the Agency
  without delay; Member States and third parties may transmit the optional information.
* Art. 3: the European Border and Coast Guard Agency runs the system (Art. 79 of Regulation
  (EU) 2019/1896), supports national authorities, and enters information in a timely and
  efficient manner, guaranteeing uniformity and quality.
* Art. 4: three tiers of access: secure need-to-know access for the Commission, the Agency and
  the competent Member State authorities designated by their State (Art. 4(2), (6)); limited
  access for other Union bodies, third parties and private entities such as carriers, granted
  only by a delegated act which may require an agreement with the Agency (Art. 4(4), (5));
  public access to specimens or pseudonymised authentic documents only (Art. 4(3)).
* Art. 5: personal data on authentic documents only from specimens or pseudonymised; on false
  documents only as far as necessary to illustrate the fraud characteristics or the method of
  falsification.
* Art. 6: four implementing acts, by the examination procedure (Arts. 6(1), 7(2)); the act
  fixing the date of effective implementation only after the three conditions of Art. 6(2).
* Art. 8(2): the delegation runs for an indeterminate period from 26 April 2020; Art. 8(6): an
  objection period of two months from notification, extendable by two months.
* Art. 9(1): Joint Action 98/700/JHA is repealed from the date of effective implementation
  fixed under Art. 6(1)(d); Art. 9(2), (3): the Council General Secretariat transfers the old
  FADO data, Member State owned data only with that State's agreement.
* Art. 10: entry into force on the twentieth day following publication (6 April 2020), that is
  26 April 2020, the same date as the start of the delegation in Art. 8(2).

## Assumptions

* The Regulation contains no monitoring, evaluation or review clause: there is nothing to
  model on that point.
* The date of effective implementation is set by a Commission implementing act which is outside
  this text; it is an input (`Option Date`, `none` while no act has fixed it).
* Need to know, designation by the Member State, the existence and content of a delegated act,
  an agreement with the Agency and the necessity of personal data are Boolean inputs.
* Related official documents issued by the Union are not listed in Art. 2(1), third
  subparagraph, and are read as outside the system.
* The Art. 8(6) objection period is counted in calendar months from notification with
  `Date.addMonths`; the act may enter into force on the day after the period ends, or earlier
  if both Parliament and Council say they will not object.

The last part of the module covers the Agency's support (Art. 3), designations (Art. 4(6)), data
protection measures (Art. 5(2)), the committee of Regulation (EC) No 1683/95 (Art. 7), the
delegation clause, with the shared `DelegationClause` (Art. 8), and the binding clause (Art. 10).
-/

namespace EuLaw.Migration.FADO

open EuLaw.Time

/-! ## Dates (Arts. 8(2) and 10) -/

/-- Art. 10: publication in OJ L 107 of 6 April 2020. -/
def published : Date := ⟨2020, 4, 6⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 8(2): the power to adopt delegated acts runs, without end date, from 26 April 2020. -/
def delegationStart : Date := ⟨2020, 4, 26⟩

/-- Arts. 8(2) and 10: the delegation starts on the day of entry into force. -/
theorem delegation_starts_at_entry_into_force : delegationStart = entryIntoForce := by decide

/-- Art. 8(2): on `d` the Commission holds the power to adopt delegated acts under Art. 4(5),
unless the delegation was revoked under Art. 8(3). -/
def delegationActive (revoked : Bool) (d : Date) : Bool :=
  !revoked && decide (delegationStart ≤ d)

/-! ## Content of the system (Arts. 1 and 2) -/

/-- Art. 1 and Art. 2(1): who issued the document. -/
inductive Issuer where
  /-- A Member State. -/
  | memberState
  /-- The Union. -/
  | union
  /-- Art. 1: a third party, such as a third country, a territorial entity, an international
  organisation or another entity subject to international law. -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 2(1): the types of document. -/
inductive DocType where
  /-- Art. 2(1): travel documents, such as passports. -/
  | travel
  /-- Art. 2(1): identity documents. -/
  | identity
  /-- Art. 2(1): residence documents, such as residence permits. -/
  | residence
  /-- Art. 2(1): civil status documents. -/
  | civilStatus
  /-- Art. 2(1): driving licences. -/
  | drivingLicence
  /-- Art. 2(1): vehicle licences. -/
  | vehicleLicence
  /-- Art. 2(1), third subparagraph: other related official documents, in particular those
  used in support of applications for official documents. -/
  | relatedOfficial
  deriving DecidableEq, Repr

/-- Art. 2(1): the place of a document in the system. -/
inductive Inclusion where
  /-- Art. 2(1), first subparagraph: the system shall contain it. -/
  | mandatory
  /-- Art. 2(1), second and third subparagraphs: the system may contain it. -/
  | optional
  /-- Not covered by Art. 2(1). -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 2(1): whether information on a document of type `t` issued by `i`, and on false
versions of it, is in the system. -/
def inclusion : Issuer → DocType → Inclusion
  | .memberState, .relatedOfficial => .optional
  | .thirdParty, .relatedOfficial => .optional
  | .union, .relatedOfficial => .outside
  | .thirdParty, _ => .optional
  | _, _ => .mandatory

/-- Art. 2(1): every document type except related official documents is mandatory for Member
States. -/
theorem memberState_core_mandatory (t : DocType) (h : t ≠ .relatedOfficial) :
    inclusion .memberState t = .mandatory := by
  cases t <;> simp_all [inclusion]

/-- Art. 2(1), second and third subparagraphs: nothing issued by a third party is mandatory. -/
theorem thirdParty_never_mandatory (t : DocType) : inclusion .thirdParty t ≠ .mandatory := by
  cases t <;> simp [inclusion]

/-- Art. 2(2): the information held on a document. -/
inductive InfoCategory where
  /-- Art. 2(2)(a): information and images on authentic documents, specimens and their
  security features. -/
  | authenticInfo
  /-- Art. 2(2)(b): information and images on false documents and their fraud
  characteristics. -/
  | falseInfo
  /-- Art. 2(2)(c): summaries of forgery techniques. -/
  | forgeryTechniques
  /-- Art. 2(2)(d): summaries of the security features of authentic documents. -/
  | securityFeatureSummaries
  /-- Art. 2(2)(e): statistics on detected false documents. -/
  | statistics
  /-- Art. 2(2), second subparagraph: handbooks. -/
  | handbooks
  /-- Art. 2(2), second subparagraph: contact lists. -/
  | contactLists
  /-- Art. 2(2), second subparagraph: valid travel documents and their recognition. -/
  | travelDocumentRecognition
  /-- Art. 2(2), second subparagraph: recommendations on detecting falsification methods. -/
  | detectionRecommendations
  /-- Art. 2(2), second subparagraph: other useful related information. -/
  | otherRelated
  deriving DecidableEq, Repr

/-- Art. 2(2): the category is required (first subparagraph, points (a) to (e)) rather than
optional (second subparagraph). -/
def InfoCategory.required : InfoCategory → Bool
  | .authenticInfo | .falseInfo | .forgeryTechniques | .securityFeatureSummaries
  | .statistics => true
  | _ => false

/-- Art. 2(2)(b): the kinds of false document. -/
inductive Falsity where
  /-- Art. 2(2)(b): a forged document (an authentic document altered). -/
  | forged
  /-- Art. 2(2)(b): a counterfeit document (a reproduction of an authentic document). -/
  | counterfeit
  /-- Art. 2(2)(b): a pseudo document (one imitating no authentic document). -/
  | pseudo
  deriving DecidableEq, Repr

/-! ## Transmission to the Agency (Art. 2(3)) -/

/-- Art. 2(3): who sends information to the Agency. -/
abbrev Sender := Issuer

/-- Art. 2(3): the legal position of a sender as regards a piece of information. -/
inductive Duty where
  /-- Art. 2(3), first subparagraph: shall transmit without delay. -/
  | mustTransmit
  /-- Art. 2(3), second and third subparagraphs: may transmit. -/
  | mayTransmit
  /-- Not provided for by Art. 2(3). -/
  | notProvided
  deriving DecidableEq, Repr

/-- Art. 2(3): the duty of sender `s` for information on a document with inclusion `inc`. -/
def duty : Sender → Inclusion → Duty
  | .memberState, .mandatory => .mustTransmit
  | .union, .mandatory => .mustTransmit
  | .memberState, .optional => .mayTransmit
  | .thirdParty, .optional => .mayTransmit
  | _, _ => .notProvided

/-- Art. 2(3): a Member State must transmit information on its own passports, identity cards,
residence permits and the like. -/
theorem memberState_must_transmit_own (t : DocType) (h : t ≠ .relatedOfficial) :
    duty .memberState (inclusion .memberState t) = .mustTransmit := by
  rw [memberState_core_mandatory t h]; rfl

/-- Art. 2(3): no third party is ever obliged to transmit. -/
theorem thirdParty_never_obliged (i : Inclusion) : duty .thirdParty i ≠ .mustTransmit := by
  cases i <;> simp [duty]

/-! ## The Agency (Art. 3) -/

/-- Art. 3: the responsibilities of the European Border and Coast Guard Agency. -/
inductive AgencyTask where
  /-- Art. 3(1): ensure the proper and reliable functioning of the system. -/
  | ensureFunctioning
  /-- Art. 3(1): support competent Member State authorities in detecting false documents. -/
  | supportDetection
  /-- Art. 3(2): enter the information obtained in a timely and efficient manner. -/
  | enterInformation
  /-- Art. 3(2): guarantee the uniformity and quality of the information. -/
  | guaranteeQuality
  deriving DecidableEq, Repr

/-- Art. 3: the list of the Agency's tasks. -/
def agencyTasks : List AgencyTask :=
  [.ensureFunctioning, .supportDetection, .enterInformation, .guaranteeQuality]

/-! ## Personal data (Art. 5) -/

/-- Art. 5(1): the kind of personal data shown on a record. -/
inductive PersonalData where
  /-- No personal data. -/
  | none
  /-- Art. 5(1), second subparagraph: data printed on an official specimen. -/
  | specimen
  /-- Arts. 4(3), 5(1) and 5(2): pseudonymised data. -/
  | pseudonymised
  /-- Data of a real, identifiable person. -/
  | real
  deriving DecidableEq, Repr

/-- A record in the system: one document image with its context. -/
structure Record where
  /-- Art. 2(1): the issuer of the (authentic or imitated) document. -/
  issuer : Issuer
  /-- Art. 2(1): the type of document. -/
  docType : DocType
  /-- Art. 2(2)(a), (b): the document is authentic (`true`) or false (`false`). -/
  authentic : Bool
  /-- Art. 5(1): the personal data the record shows. -/
  data : PersonalData
  /-- Art. 5(1), third subparagraph: for a false document, the personal data are necessary to
  describe or illustrate its fraud characteristics or method of falsification. -/
  dataNecessary : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1), second and third subparagraphs: the record may hold its personal data. -/
def Record.dataLawful (r : Record) : Bool :=
  match r.data with
  | .none => true
  | .specimen | .pseudonymised => r.authentic || r.dataNecessary
  | .real => !r.authentic && r.dataNecessary

/-- Art. 5(1), second subparagraph: an authentic document with real personal data may never be
stored. -/
theorem authentic_real_data_unlawful (r : Record) (ha : r.authentic = true)
    (hd : r.data = .real) : r.dataLawful = false := by
  simp [Record.dataLawful, ha, hd]

/-! ## Access (Art. 4) -/

/-- Art. 4: the users of the system. -/
inductive User where
  /-- Art. 4(2): the Commission. -/
  | commission
  /-- Art. 4(2): the Agency. -/
  | agency
  /-- Art. 4(2), (6): a Member State authority competent in document fraud, such as police or
  border guards, or another relevant national authority. -/
  | nationalAuthority
  /-- Art. 4(4)(a): another Union institution, body, office or agency. -/
  | otherUnionBody
  /-- Art. 4(4)(b): a third party, such as a third country or an international
  organisation. -/
  | thirdParty
  /-- Art. 4(4)(c): a private entity, such as an airline or other carrier. -/
  | privateEntity
  /-- Art. 4(3): the general public. -/
  | publicUser
  deriving DecidableEq, Repr

/-- Art. 4(1): the levels of access. -/
inductive Level where
  /-- Art. 4(2): secure access on a need-to-know basis. -/
  | secure
  /-- Art. 4(4), (5): limited access as set out in a delegated act. -/
  | limited
  /-- Art. 4(3): public access to specimens and pseudonymised authentic documents. -/
  | publicAccess
  deriving DecidableEq, Repr

/-- Art. 4: the level of access of each user. -/
def level : User → Level
  | .commission | .agency | .nationalAuthority => .secure
  | .otherUnionBody | .thirdParty | .privateEntity => .limited
  | .publicUser => .publicAccess

/-- The facts that condition access (Art. 4). -/
structure AccessFacts where
  /-- Art. 4(2): the user needs to know the information for its tasks. -/
  needToKnow : Bool := false
  /-- Art. 4(6): the Member State designated the national authority and notified it. -/
  designated : Bool := false
  /-- Art. 4(5): a delegated act grants the user access to the part of the system holding the
  record. -/
  delegatedActCovers : Bool := false
  /-- Art. 4(5): the delegated act requires an agreement with the Agency. -/
  agreementRequired : Bool := false
  /-- Art. 4(5): the agreement between the Agency and the third party or private entity has
  been concluded. -/
  agreementConcluded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(3): the record may be shown to the public. -/
def publicRecord (r : Record) : Bool :=
  r.authentic && (r.data == .specimen || r.data == .pseudonymised || r.data == .none)

/-- Art. 4(4)(b), (c) and (5): users for which a delegated act may require an agreement. -/
def agreementUser : User → Bool
  | .thirdParty | .privateEntity => true
  | _ => false

/-- Art. 4: user `u` may see record `r`, given the facts `f`. -/
def mayAccess (u : User) (f : AccessFacts) (r : Record) : Bool :=
  match level u with
  | .secure => f.needToKnow && (u != .nationalAuthority || f.designated)
  | .limited =>
      f.delegatedActCovers &&
        (!(agreementUser u && f.agreementRequired) || f.agreementConcluded)
  | .publicAccess => publicRecord r

/-- Art. 4(3): the public never sees a false document. -/
theorem public_never_sees_false (f : AccessFacts) (r : Record) (h : r.authentic = false) :
    mayAccess .publicUser f r = false := by
  simp [mayAccess, level, publicRecord, h]

/-- Art. 4(5): without a delegated act, carriers have no access at all. -/
theorem carrier_needs_delegated_act (f : AccessFacts) (r : Record)
    (h : f.delegatedActCovers = false) : mayAccess .privateEntity f r = false := by
  simp [mayAccess, level, h]

/-- Art. 4(6): a national authority not designated by its Member State has no access. -/
theorem undesignated_authority_no_access (f : AccessFacts) (r : Record)
    (h : f.designated = false) : mayAccess .nationalAuthority f r = false := by
  simp [mayAccess, level, h]

/-! ## Implementing and delegated acts (Arts. 6 to 8) -/

/-- Art. 6(1): the implementing acts. -/
inductive ImplementingAct where
  /-- Art. 6(1)(a): the technical architecture. -/
  | architecture
  /-- Art. 6(1)(b): technical specifications for entering and storing information. -/
  | specifications
  /-- Art. 6(1)(c): procedures for controlling and verifying information. -/
  | verification
  /-- Art. 6(1)(d): the date of effective implementation by the Agency. -/
  | implementationDate
  deriving DecidableEq, Repr

/-- Art. 7: committee procedures under Regulation (EU) No 182/2011. -/
inductive Procedure where
  /-- Art. 7(2): the examination procedure of Art. 5 of Regulation (EU) No 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 6(1), second subparagraph: every implementing act follows the examination
procedure. -/
def procedure (_ : ImplementingAct) : Procedure := .examination

/-- Art. 6(2): the conditions for the implementing act fixing the date of effective
implementation. -/
structure DateActConditions where
  /-- Art. 6(2)(a): the implementing acts under Art. 6(1)(a), (b) and (c) are adopted. -/
  otherActsAdopted : Bool
  /-- Art. 6(2)(b): the Agency notified successful implementation of the architecture. -/
  architectureNotified : Bool
  /-- Art. 6(2)(c): the Agency notified completion of the transfer from the Council General
  Secretariat. -/
  transferNotified : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): the Commission may adopt the act under Art. 6(1)(d). -/
def mayFixDate (c : DateActConditions) : Bool :=
  c.otherActsAdopted && c.architectureNotified && c.transferNotified

/-- Art. 6(2)(c): without the completed transfer of the old data, no date can be fixed. -/
theorem no_date_before_transfer (a b : Bool) :
    mayFixDate ⟨a, b, false⟩ = false := by
  simp [mayFixDate]

/-- Art. 8(6): the end of the objection period for a delegated act notified on `notified`,
two months, extended by two months on request of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 8(6): a delegated act notified on `notified` may enter into force on `d`. -/
def delegatedActMayEnterIntoForce (notified : Date) (extended objection bothNoObjection : Bool)
    (d : Date) : Bool :=
  !objection && (bothNoObjection || decide (objectionPeriodEnd notified extended < d))

/-- Art. 8(6): an objection blocks entry into force. -/
theorem objection_blocks (n d : Date) (e b : Bool) :
    delegatedActMayEnterIntoForce n e true b d = false := rfl

/-! ## Repeal and transition (Art. 9) -/

/-- Art. 9(1): Joint Action 98/700/JHA is repealed on `d`, given the date of effective
implementation fixed under Art. 6(1)(d), if any. -/
def jointActionRepealed (implementation : Option Date) (d : Date) : Bool :=
  match implementation with
  | none => false
  | some e => decide (e ≤ d)

/-- Art. 9(1): as long as no implementing act fixes the date, the old FADO stays in force. -/
theorem old_fado_stays_without_date (d : Date) : jointActionRepealed none d = false := rfl

/-- Art. 9(2), (3): the General Secretariat of the Council may transfer an old FADO item to
the Agency; information owned by a Member State needs that State's agreement. -/
def mayTransfer (ownedByMemberState memberStateAgreed : Bool) : Bool :=
  !ownedByMemberState || memberStateAgreed

/-! ## Remaining provisions: Agency support, designations, data protection measures (Arts. 3 to 5) -/

/-- Art. 3(1): the two duties the Agency owes to the competent national authorities, and
    Art. 3(2): the qualities of the information it enters. -/
def informationAccepted (timely efficient uniform goodQuality : Bool) : Bool :=
  timely && efficient && uniform && goodQuality

/-- Art. 4(6): the designation of a national authority with its level of access. -/
structure Designation where
  authority : String
  accessLevel : Level
  notifiedCommission : Bool
  notifiedAgency : Bool
  deriving DecidableEq, Repr

/-- Art. 4(6), first subparagraph: the designation is notified to the Commission and to the
    Agency. -/
def Designation.complete (d : Designation) : Bool := d.notifiedCommission && d.notifiedAgency

/-- Art. 4(6), second subparagraph: the Commission transmits the designations to the European
    Parliament, only on request. -/
def transmittedToParliament (requested : Bool) (ds : List Designation) : List Designation :=
  if requested then ds else []

/-- Art. 4(6): without a request nothing is transmitted. -/
theorem no_spontaneous_transmission (ds : List Designation) :
    transmittedToParliament false ds = [] := rfl

/-- Art. 5(2): the measures of the Agency, such as pseudonymisation: data limited to what is
    strictly necessary, and nobody identifiable without additional data. -/
def measuresAdequate (strictlyNecessary identifiableWithinSystem : Bool) : Bool :=
  strictlyNecessary && !identifiableWithinSystem

/-- Art. 5(2): a record of an authentic document held lawfully shows no real person's data, so it
    does not identify anybody within the system. -/
theorem authentic_records_do_not_identify (r : Record) (ha : r.authentic = true)
    (h : r.dataLawful = true) : r.data ≠ .real := by
  intro hr
  simp [authentic_real_data_unlawful r ha hr] at h

/-! ## Committee and delegation (Arts. 7 and 8) -/

/-- Art. 7(1): the committee is the one set up by Art. 6 of Regulation (EC) No 1683/95 (uniform
    format for visas); no new committee is created. -/
def committee : String := "Art. 6 of Regulation (EC) No 1683/95"

/-- Art. 7(2) and Art. 5 of Regulation (EU) No 182/2011: under the examination procedure a
    negative opinion bars the act; without an opinion the Commission may adopt it, except in the
    cases of Art. 5(4), second subparagraph, which the basic act does not add to. -/
def mayAdopt (opinion : Option Bool) (art54Bar : Bool) : Bool :=
  match opinion with
  | some b => b
  | none => !art54Bar

/-- Art. 7(2): a negative opinion always bars the draft. -/
theorem negative_opinion_bars (b : Bool) : mayAdopt (some false) b = false := rfl

/-- Art. 8(2) and (6): the terms of the delegation: from 26 April 2020 for an indeterminate
    period, with an objection period of two months extendable by two. -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  ⟨⟨2020, 4, 26⟩, none, 0, 0, 2, 2⟩

/-- Art. 8(2): the delegation starts on the entry into force and has no end, so no report on
    its renewal is due. -/
theorem delegation_terms :
    delegation.start = entryIntoForce ∧ delegation.firstEnd = none ∧
      delegation.reportBy = none := by decide

/-- Art. 8(3): a decision to revoke takes effect the day after its publication, or on the later
    date it specifies. -/
theorem revocation_next_day :
    EuLaw.Institutions.DelegationClause.revocationEffect ⟨2027, 3, 31⟩ none = ⟨2027, 4, 1⟩ ∧
      EuLaw.Institutions.DelegationClause.revocationEffect ⟨2027, 3, 31⟩ (some ⟨2027, 6, 1⟩)
        = ⟨2027, 6, 1⟩ := by decide

/-- Art. 8(6): the objection period computed by the shared clause is the one of this module. -/
theorem objection_period_agrees (n : Date) (e : Bool) :
    EuLaw.Institutions.DelegationClause.objectionEnd delegation n e = objectionPeriodEnd n e := by
  cases e <;> rfl

/-- Art. 8(4) and (5): the steps of a delegated act: experts of every Member State consulted
    before adoption, simultaneous notification after it. -/
def delegatedActRegular (statesConsulted memberStates : Nat) (toParliament toCouncil : Date) :
    Bool :=
  statesConsulted == memberStates &&
    EuLaw.Institutions.DelegationClause.notificationSimultaneous toParliament toCouncil

/-- Arts. 4(5) and 8(1): the delegation covers the access of the actors of Art. 4(4) only: the
    secure access of the authorities and the public access come from the Regulation itself. -/
def openedByDelegatedAct (u : User) : Bool := level u == .limited

/-- Art. 4(5): the actors depending on a delegated act. -/
theorem delegated_access_users :
    openedByDelegatedAct .otherUnionBody = true ∧ openedByDelegatedAct .privateEntity = true ∧
      openedByDelegatedAct .nationalAuthority = false ∧
      openedByDelegatedAct .publicUser = false := by decide

/-- Art. 10: the Regulation is binding and directly applicable in the Member States in
    accordance with the Treaties. -/
def directlyApplicable : Bool := true

end EuLaw.Migration.FADO
