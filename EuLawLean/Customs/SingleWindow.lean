import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2022/2399: the EU Single Window Environment for Customs

Regulation (EU) 2022/2399 of the European Parliament and of the Council of 23 November 2022
establishing the European Union Single Window Environment for Customs and amending Regulation
(EU) No 952/2013 (OJ L 317, 9.12.2022, p. 1), ELI <http://data.europa.eu/eli/reg/2022/2399/oj>.
Version used: consolidated text `02022R2399-20241017`, retrieved from CELLAR on
11 December 2026. CELLAR records one amending act, Commission Delegated Regulation (EU)
2024/2514 of 3 July 2024 (OJ L, 2024/2514, 27.9.2024), which replaced the Annex; it predates the
consolidated version and is included in it. No later amending act is recorded.

The consolidated text does not reproduce the recitals, so none is relied on here. No judgment of
the Court of Justice is linked to the act on CELLAR. Pending proposals were not checked against
their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter, an integrated set of interoperable electronic services connecting the
  national single window environments for customs with the Union non-customs systems in the
  Annex.
* Art. 2: definitions, points (9) national single window, (10) partner competent authority,
  (11) Union non-customs formality, (12) supporting document, (13) quantity management, (14)
  Union non-customs system (the other points refer to Regulation 952/2013 and 2015/2446).
* Art. 3(1): the environment comprises (a) EU CSW-CERTEX, (b) the national single windows, (c) the
  Part A systems, whose use is mandatory, and (d) the Part B systems, whose use is voluntary.
* Art. 4: EU CSW-CERTEX connects the national single windows with the Annex systems.
* Art. 5(2)(a): the Commission connects every Annex system by the date in the Annex. Art. 5(4):
  the Member States must connect for Part A by the Annex date. Art. 5(5): for Part B they may.
  Art. 5(6), (7): delegated acts may amend Part A, and Part B only for formalities whose
  legislation provides for EU CSW-CERTEX, or under Regulations 2021/821, 2173/2005 and 338/97.
* Art. 6(1) to (3): personal data in EU CSW-CERTEX only for exchange and necessary
  transformation; four categories of data subjects; name, address, country code and
  identification number of persons in declarations and supporting documents, name and signature
  of staff. Art. 6(4): nothing stored except technical logs. Art. 6(5): transformation on
  infrastructure in the Union.
* Art. 7(1): joint controllership, the Commission under Art. 28(1) of Regulation 2018/1725, the
  customs and partner competent authorities under Art. 26(1) of Regulation 2016/679.
* Art. 8(1), (2): each Member State establishes a national single window. Art. 8(3): for Part A,
  (a) a single communication channel (subject to Art. 12, and applying from 13 December 2031 under
  Art. 24), (b) quantity management where applicable, (c) automatic verification of compliance.
  Art. 8(4): for Part B, the same functionalities once connected under Art. 5(5).
* Art. 9: national processing separate from EU CSW-CERTEX processing, national controllers, and
  notification to the Commission of breaches concerning data exchanged with EU CSW-CERTEX.
* Art. 10(1): four purposes of the exchange. Art. 10(2)(b): format transformation without
  changing the content. Art. 10(3), (4): delegated and implementing acts.
* Art. 11(1): for Part A, submission of information and feedback to operators. Art. 11(2): for
  Part B optional, but all or nothing.
* Art. 12: additional cooperation only for formalities the Commission has determined, by
  implementing act, to meet the four criteria (a) to (d).
* Art. 13: common data set, "<acronym> partner competent authority data set", integrated data set.
* Art. 14: the integrated data set, possibly lodged before presentation of the goods, is deemed
  to be both the customs (or re-export) declaration and the submission to the partner authorities.
* Art. 15(1), (2): exchange of the data sets and of feedback; the EORI number is used where the
  operator is registered.
* Art. 16: partner competent authorities have access to the EORI system to validate data.
* Art. 17: each Member State designates a national coordinator with three tasks.
* Art. 18: EU CSW-CERTEX costs on the Union budget, national costs on the Member State.
* Art. 19: work programme, reviewed at least once every three years.
* Art. 20(3): annual report by 31 December 2027 and every year thereafter; by 31 December 2027
  and every three years thereafter it includes monitoring and evaluation.
* Art. 21: delegation for an indeterminate period from 12 December 2022; revocation from the day
  after publication or a later date; objection period of two months, extendable by two months.
* Art. 22: the Customs Code Committee, examination procedure (Art. 5 of Regulation 182/2011),
  modelled with `EuLaw.Institutions.Comitology.examinationOutcome`.
* Art. 23: adds the Regulation to "customs legislation" in Art. 5(2) of Regulation 952/2013, and
  a subparagraph to its Art. 163(1): supporting documents are deemed held when customs can obtain
  the data through EU CSW-CERTEX under Art. 10(1)(a) and (c).
* Art. 24: entry into force on the third day following publication (9 December 2022), that is
  12 December 2022; Art. 8(3)(a), Art. 11, Art. 13(1) to (3), Art. 14 and Art. 15(1) and (2)
  apply from 13 December 2031.
* Annex (as replaced by Delegated Regulation 2024/2514): Part A has eleven formalities (CHED-A,
  CHED-P, CHED-D, CHED-PP, COI, ODS, F-gas from 3 March 2025; ICG-L, ICG-S, ICG-D from
  28 June 2025; CBAM from 1 January 2026); Part B has five (FLEGT, DuES, NOA by 3 March 2025;
  CITES by 1 October 2025; ICSMS by 16 December 2025).

## Assumptions

* Quantity management (Art. 2(13), Art. 10(1)(b)) is read as a running balance: the authorised
  quantity minus the quantities of goods declared and released by customs. The Regulation fixes
  the data flow, not the arithmetic.
* For a Part A formality, the Art. 8(3)(b) and (c) functionalities are due from the Annex date (the
  connection date of Art. 5(4)); for Part B, from the voluntary connection (Art. 8(4)).
* Art. 8(4) refers to "all of the functionalities" of Art. 8(3), including point (a); point (a)
  is still read as subject to Art. 12 and Art. 24, as Art. 12(1) says for all formalities.
* A delegated act may enter into force once the objection period has ended, the end being the
  notification date plus two (or four) calendar months by `Date.addMonths`.
* The work programme review of Art. 19 is due 36 calendar months after the last one.
-/

namespace EuLaw.Customs.SingleWindow

open EuLaw.Time
open EuLaw.Institutions

/-! ## Dates (Art. 21(2), Art. 24) -/

/-- Date of adoption of Regulation 2022/2399, as cited in the footnote to Art. 23(1). -/
def adopted : Date := ⟨2022, 11, 23⟩

/-- Date of publication, OJ L 317, 9.12.2022 (Art. 24, first paragraph). -/
def published : Date := ⟨2022, 12, 9⟩

/-- Art. 24, first paragraph: entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 24: the Regulation entered into force on 12 December 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 12, 12⟩ := by decide

/-- Art. 21(2): the delegation runs from 12 December 2022. -/
def delegationFrom : Date := ⟨2022, 12, 12⟩

/-- Art. 21(2) and Art. 24: the delegation starts on the day of entry into force. -/
theorem delegationFrom_eq_entryIntoForce : delegationFrom = entryIntoForce := by decide

/-- Art. 24, second paragraph: the deferred date of application, 13 December 2031. -/
def deferredApplication : Date := ⟨2031, 12, 13⟩

/-- Art. 24: the provisions whose application is deferred, and all the others. -/
inductive Provision where
  /-- Art. 8(3)(a): the single communication channel. -/
  | art8_3a
  /-- Art. 11: streamlined fulfilment of formalities. -/
  | art11
  /-- Art. 13(1) to (3): common, partner and integrated data sets. -/
  | art13_1to3
  /-- Art. 14: submission of the integrated data set. -/
  | art14
  /-- Art. 15(1) and (2): additional exchange and use of the EORI number. -/
  | art15_1_2
  /-- Every other provision (Art. 24, first paragraph). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 24, second paragraph: whether a provision is deferred to 13 December 2031. -/
def Provision.deferred : Provision → Bool
  | .other => false
  | _ => true

/-- Art. 24: date from which a provision applies. -/
def applicationDate (p : Provision) : Date :=
  if p.deferred then deferredApplication else entryIntoForce

/-- Art. 24: whether a provision applies on a given date. -/
def applies (p : Provision) (d : Date) : Bool := decide (applicationDate p ≤ d)

/-- Art. 24: every provision applies on or after entry into force. -/
theorem entryIntoForce_le_application (p : Provision) : entryIntoForce ≤ applicationDate p := by
  cases p <;> decide

/-- Art. 24: once a provision applies it keeps applying. -/
theorem applies_mono (p : Provision) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h1 : applies p d₁ = true) : applies p d₂ = true := by
  unfold applies at *
  simp only [decide_eq_true_eq] at h1 ⊢
  exact Nat.le_trans h1 h

/-! ## The Annex: Union non-customs formalities and systems -/

/-- Annex: Part A (mandatory systems, Art. 3(1)(c)) or Part B (voluntary systems, Art. 3(1)(d)). -/
inductive Part where
  | A
  | B
  deriving DecidableEq, Repr

/-- Annex, column "Union non-customs system" (Art. 2(14)). -/
inductive System where
  /-- TRACES. -/
  | traces
  /-- ODS 2 Licensing System. -/
  | ods2Licensing
  /-- F-gas Portal. -/
  | fgasPortal
  /-- CBAM Registry. -/
  | cbamRegistry
  /-- eLicensing System. -/
  | eLicensing
  /-- Information and Communication System for Market Surveillance. -/
  | icsms
  deriving DecidableEq, Repr

/-- Annex, column "Union non-customs formality" (Art. 2(11)). -/
inductive Formality where
  /-- Common health entry document for animals. -/
  | chedA
  /-- Common health entry document for products. -/
  | chedP
  /-- Common health entry document for feed and food of non-animal origin. -/
  | chedD
  /-- Common health entry document for plants and plant products. -/
  | chedPP
  /-- Certificate of inspection (organic products). -/
  | coi
  /-- Licences for the import or export of ozone depleting substances. -/
  | ods
  /-- Fluorinated greenhouse gases. -/
  | fgas
  /-- Import licence for cultural goods. -/
  | icgL
  /-- Importer statement for cultural goods. -/
  | icgS
  /-- General description for cultural goods. -/
  | icgD
  /-- Carbon Border Adjustment Mechanism authorisations. -/
  | cbam
  /-- FLEGT import licence. -/
  | flegt
  /-- Dual-use export control regime. -/
  | dues
  /-- CITES certificates. -/
  | cites
  /-- ICSMS (market surveillance). -/
  | icsms
  /-- Notification of arrival. -/
  | noa
  deriving DecidableEq, Repr

/-- Annex: the part in which each formality is listed. -/
def Formality.part : Formality → Part
  | .chedA | .chedP | .chedD | .chedPP | .coi | .ods | .fgas | .icgL | .icgS | .icgD | .cbam => .A
  | .flegt | .dues | .cites | .icsms | .noa => .B

/-- Annex, column "Acronym" (used by Art. 13(2)). -/
def Formality.acronym : Formality → String
  | .chedA => "CHED-A"
  | .chedP => "CHED-P"
  | .chedD => "CHED-D"
  | .chedPP => "CHED-PP"
  | .coi => "COI"
  | .ods => "ODS"
  | .fgas => "F-gas"
  | .icgL => "ICG-L"
  | .icgS => "ICG-S"
  | .icgD => "ICG-D"
  | .cbam => "CBAM"
  | .flegt => "FLEGT"
  | .dues => "DuES"
  | .cites => "CITES"
  | .icsms => "ICSMS"
  | .noa => "NOA"

/-- Annex, column "Union non-customs system". -/
def Formality.system : Formality → System
  | .ods => .ods2Licensing
  | .fgas => .fgasPortal
  | .cbam => .cbamRegistry
  | .dues => .eLicensing
  | .icsms => .icsms
  | _ => .traces

/-- Annex, column "Relevant Union legislation". -/
def Formality.legislation : Formality → String
  | .chedA | .chedP | .chedD | .chedPP => "Regulation (EU) 2017/625"
  | .coi => "Regulation (EU) 2018/848"
  | .ods => "Regulation (EU) 2024/590"
  | .fgas => "Regulation (EU) 2024/573"
  | .icgL | .icgS | .icgD => "Regulation (EU) 2019/880"
  | .cbam => "Regulation (EU) 2023/956"
  | .flegt => "Council Regulation (EC) No 2173/2005"
  | .dues => "Regulation (EU) 2021/821"
  | .cites => "Council Regulation (EC) No 338/97"
  | .icsms => "Regulation (EU) 2019/1020"
  | .noa => "Commission Delegated Regulation (EU) 2024/2104"

/-- Annex, column "Date of application" (Part A) or "Connection by" (Part B); the connection
    dates of Art. 5(2)(a) and 5(4). -/
def Formality.date : Formality → Date
  | .chedA | .chedP | .chedD | .chedPP | .coi | .ods | .fgas => ⟨2025, 3, 3⟩
  | .icgL | .icgS | .icgD => ⟨2025, 6, 28⟩
  | .cbam => ⟨2026, 1, 1⟩
  | .flegt | .dues | .noa => ⟨2025, 3, 3⟩
  | .cites => ⟨2025, 10, 1⟩
  | .icsms => ⟨2025, 12, 16⟩

/-- Annex: every listed formality, in the order of the Annex. -/
def annex : List Formality :=
  [.chedA, .chedP, .chedD, .chedPP, .coi, .ods, .fgas, .icgL, .icgS, .icgD, .cbam,
   .flegt, .dues, .cites, .icsms, .noa]

/-- Annex: the list is complete. -/
theorem mem_annex (f : Formality) : f ∈ annex := by cases f <;> decide

/-- Annex: Part A lists eleven formalities and Part B five. -/
theorem annex_parts :
    (annex.filter (fun f => f.part == .A)).length = 11 ∧
    (annex.filter (fun f => f.part == .B)).length = 5 := by decide

/-- Annex: no connection date is before 3 March 2025. -/
theorem annex_from_march_2025 (f : Formality) : (⟨2025, 3, 3⟩ : Date) ≤ f.date := by
  cases f <;> decide

/-- Annex: every connection date is on or before 1 January 2026 (CBAM, the last). -/
theorem annex_by_2026 (f : Formality) : f.date ≤ (⟨2026, 1, 1⟩ : Date) := by
  cases f <;> decide

/-- Annex: CBAM is the only formality with a 2026 date. -/
theorem only_cbam_in_2026 (f : Formality) (h : f.date.year = 2026) : f = .cbam := by
  cases f <;> first | rfl | exact absurd h (by decide)

/-- Art. 3(1)(c), (d): TRACES serves both Part A and Part B formalities, so whether use of a system
    is mandatory depends on the formality, not on the system. -/
theorem traces_in_both_parts :
    ∃ f g : Formality, f.system = .traces ∧ g.system = .traces ∧ f.part = .A ∧ g.part = .B :=
  ⟨.chedA, .flegt, rfl, rfl, rfl, rfl⟩

/-- Art. 3(1)(c), (d): use of the system is mandatory under Union law for Part A only. -/
def Formality.systemUseMandatory (f : Formality) : Bool := f.part == .A

/-! ## Architecture (Arts. 3 and 4) -/

/-- Art. 3(1): the nodes of the EU Single Window Environment for Customs, plus economic operators
    (Art. 2(9)). -/
inductive Node where
  /-- Art. 3(1)(a): EU CSW-CERTEX. -/
  | certex
  /-- Art. 3(1)(b): the national single window of a Member State (by number). -/
  | nationalSW (ms : Nat)
  /-- Art. 3(1)(c), (d): a Union non-customs system of the Annex. -/
  | system (s : System)
  /-- Art. 2(3): an economic operator. -/
  | operator
  deriving DecidableEq, Repr

/-- Art. 4: EU CSW-CERTEX connects national single windows with the Annex systems; Art. 2(9):
    operators reach the environment through their national single window. -/
def link : Node → Node → Bool
  | .certex, .nationalSW _ | .nationalSW _, .certex => true
  | .certex, .system _ | .system _, .certex => true
  | .operator, .nationalSW _ | .nationalSW _, .operator => true
  | _, _ => false

/-- Art. 4 and Art. 2(9): economic operators are not connected directly to EU CSW-CERTEX. -/
theorem operator_not_linked_to_certex : link .operator .certex = false := rfl

/-- Art. 4: national single windows do not exchange with Annex systems except through
    EU CSW-CERTEX. -/
theorem nsw_not_linked_to_system (m : Nat) (s : System) :
    link (.nationalSW m) (.system s) = false := rfl

/-! ## Connections (Art. 5) -/

/-- Art. 5(2) and (4): the Commission or a Member State. -/
inductive Actor where
  | commission
  | memberState
  deriving DecidableEq, Repr

/-- Art. 5(2)(a), (4), (5): the Commission must connect every Annex system; a Member State must
    connect its national single window for Part A, and may for Part B. -/
def mustConnect : Actor → Formality → Bool
  | .commission, _ => true
  | .memberState, f => f.part == .A

/-- Art. 5(2)(a) and (4): connection deadline, if any. -/
def connectionDeadline (a : Actor) (f : Formality) : Option Date :=
  if mustConnect a f then some f.date else none

/-- Art. 5(2)(a) and (4): whether an actor is late on `today`, given the date it connected. -/
def connectionLate (a : Actor) (f : Formality) (connectedOn : Option Date) (today : Date) : Bool :=
  mustConnect a f &&
    match connectedOn with
    | some c => decide (f.date < c)
    | none => decide (f.date < today)

/-- Art. 5(5): a Member State is never late for a Part B formality. -/
theorem partB_never_late (f : Formality) (h : f.part = .B) (c : Option Date) (t : Date) :
    connectionLate .memberState f c t = false := by
  simp [connectionLate, mustConnect, h]

/-- Art. 5(7): a delegated act may amend Part B only (a) for formalities whose legislation provides
    for the use of EU CSW-CERTEX, or (b) under Regulations 2021/821, 2173/2005 and 338/97. -/
def partBAmendmentAllowed (legislationProvidesCertex listedRegime : Bool) : Bool :=
  legislationProvidesCertex || listedRegime

/-! ## Personal data in EU CSW-CERTEX (Arts. 6 and 7) -/

/-- Art. 6(1): purposes of processing. -/
inductive Purpose where
  /-- Art. 6(1)(a): exchange between national single windows and Annex systems. -/
  | exchange
  /-- Art. 6(1)(b): business and technical transformation under Art. 10(2). -/
  | transformation
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(2): categories of data subjects. -/
inductive DataSubject where
  /-- Art. 6(2)(a): natural persons in the customs or re-export declaration. -/
  | inDeclaration
  /-- Art. 6(2)(b): natural persons in supporting documents or other evidence. -/
  | inSupportingDocument
  /-- Art. 6(2)(c): authorised staff of customs or partner authorities. -/
  | authorityStaff
  /-- Art. 6(2)(d): Commission staff and third-party providers. -/
  | commissionStaff
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(3): categories of personal data. -/
inductive DataCategory where
  | name
  | address
  | countryCode
  | idNumber
  | signature
  | other
  deriving DecidableEq, Repr

/-- Art. 6(2)(a), (b): persons named in declarations or supporting documents. -/
def DataSubject.inDocuments : DataSubject → Bool
  | .inDeclaration | .inSupportingDocument => true
  | _ => false

/-- Art. 6(2)(c), (d): staff. -/
def DataSubject.isStaff : DataSubject → Bool
  | .authorityStaff | .commissionStaff => true
  | _ => false

/-- Art. 6(3)(a): name, address, country code and identification number. -/
def DataCategory.identifying : DataCategory → Bool
  | .name | .address | .countryCode | .idNumber => true
  | _ => false

/-- Art. 6(3)(b): name and signature. -/
def DataCategory.staffData : DataCategory → Bool
  | .name | .signature => true
  | _ => false

/-- Art. 6(3): the allowed pairs of data subject and data category. -/
def categoryAllowed (s : DataSubject) (c : DataCategory) : Bool :=
  (s.inDocuments && c.identifying) || (s.isStaff && c.staffData)

/-- Art. 6: one processing operation in EU CSW-CERTEX. -/
structure Processing where
  /-- Art. 6(1). -/
  purpose : Purpose
  /-- Art. 6(2). -/
  subject : DataSubject
  /-- Art. 6(3). -/
  category : DataCategory
  /-- Art. 6(3)(a): the data are required by customs or non-customs Union legislation. -/
  requiredByLaw : Bool
  /-- Art. 6(1)(b): the transformation is necessary for the exchange. -/
  transformationNecessary : Bool
  /-- Art. 6(5): the infrastructure used is located in the Union. -/
  inUnion : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1), (2), (3) and (5): whether a processing operation is permitted. -/
def Processing.permitted (p : Processing) : Bool :=
  categoryAllowed p.subject p.category &&
    (!p.subject.inDocuments || p.requiredByLaw) &&
    (match p.purpose with
     | .exchange => true
     | .transformation => p.transformationNecessary && p.inUnion
     | .other => false)

/-- Art. 6(1): no processing for any other purpose. -/
theorem other_purpose_forbidden (p : Processing) (h : p.purpose = .other) :
    p.permitted = false := by
  simp [Processing.permitted, h]

/-- Art. 6(2): no processing of data of persons outside the four categories. -/
theorem other_subject_forbidden (p : Processing) (h : p.subject = .other) :
    p.permitted = false := by
  simp [Processing.permitted, categoryAllowed, DataSubject.inDocuments, DataSubject.isStaff, h]

/-- Art. 6(5): transformation outside the Union is not permitted. -/
theorem transformation_outside_union (p : Processing) (h1 : p.purpose = .transformation)
    (h2 : p.inUnion = false) : p.permitted = false := by
  simp [Processing.permitted, h1, h2]

/-- Art. 6(4): what EU CSW-CERTEX could keep. -/
inductive Stored where
  /-- Technical logs of the supporting documents exchanged and of the flow. -/
  | technicalLog
  /-- The information exchanged itself. -/
  | exchangedInformation
  deriving DecidableEq, Repr

/-- Art. 6(4): only technical logs may be stored. The Regulation sets no retention period. -/
def mayStore : Stored → Bool
  | .technicalLog => true
  | .exchangedInformation => false

/-- Art. 7(1): the joint controllers of EU CSW-CERTEX. -/
inductive Controller where
  | commission
  | customsAuthority
  | partnerAuthority
  deriving DecidableEq, Repr

/-- Art. 7(1): the data protection regime of each joint controller. -/
inductive DataLaw where
  /-- Regulation (EU) 2018/1725, Art. 28(1). -/
  | euiRegulation2018_1725
  /-- Regulation (EU) 2016/679, Art. 26(1). -/
  | gdpr
  deriving DecidableEq, Repr

/-- Art. 7(1): the Commission is joint controller under Regulation 2018/1725, national authorities
    under the GDPR. -/
def controllerLaw : Controller → DataLaw
  | .commission => .euiRegulation2018_1725
  | _ => .gdpr

/-- Art. 7(3): the four duties of the joint controllers (recorded, not computed). -/
inductive JointDuty where
  /-- Art. 7(3)(a): process data subjects' requests in a timely manner. -/
  | requests
  /-- Art. 7(3)(b): assist each other on data breaches. -/
  | breaches
  /-- Art. 7(3)(c): exchange information needed to inform data subjects. -/
  | information
  /-- Art. 7(3)(d): ensure security, integrity, availability and confidentiality. -/
  | security
  deriving DecidableEq, Repr

/-! ## National single windows (Arts. 8 and 9) -/

/-- Art. 8(3): the functionalities of a national single window. -/
inductive Functionality where
  /-- Art. 8(3)(a): single communication channel. -/
  | singleChannel
  /-- Art. 8(3)(b): quantity management, where applicable. -/
  | quantityManagement
  /-- Art. 8(3)(c): automatic verification of compliance. -/
  | automaticVerification
  deriving DecidableEq, Repr

/-- Art. 8(3), (4) and Art. 12: the facts about a formality in a Member State. -/
structure NSWContext where
  /-- Art. 5(5): the Member State has connected for this Part B formality. -/
  connectedB : Bool
  /-- Art. 12(2): the Commission has determined the formality fulfils the criteria. -/
  determined : Bool
  /-- Art. 8(3)(b): quantity management is applicable to the formality. -/
  quantityApplicable : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3), (4): whether the national single window must provide functionalities for the
    formality (Part A from the Annex date; Part B once connected). -/
def active (f : Formality) (c : NSWContext) (d : Date) : Bool :=
  match f.part with
  | .A => decide (f.date ≤ d)
  | .B => c.connectedB

/-- Art. 8(3), (4), Art. 12(1) and Art. 24: whether a functionality is due on a date. -/
def Functionality.due (x : Functionality) (f : Formality) (c : NSWContext) (d : Date) : Bool :=
  active f c d &&
    match x with
    | .singleChannel => c.determined && applies .art8_3a d
    | .quantityManagement => c.quantityApplicable
    | .automaticVerification => true

/-- Helper for Art. 8(3): activity is monotone in time. -/
theorem active_mono {f : Formality} {c : NSWContext} {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h1 : active f c d₁ = true) : active f c d₂ = true := by
  unfold active at *
  cases hp : f.part
  · simp only [hp, decide_eq_true_eq] at h1 ⊢
    exact Nat.le_trans h1 h
  · simp only [hp] at h1 ⊢
    exact h1

/-- Art. 8(3) and Art. 24: once due, a functionality stays due. -/
theorem due_mono (x : Functionality) {f : Formality} {c : NSWContext} {d₁ d₂ : Date}
    (h : d₁ ≤ d₂) (h1 : x.due f c d₁ = true) : x.due f c d₂ = true := by
  cases x
  · simp only [Functionality.due, Bool.and_eq_true] at h1 ⊢
    exact ⟨active_mono h h1.1, h1.2.1, applies_mono _ h h1.2.2⟩
  · simp only [Functionality.due, Bool.and_eq_true] at h1 ⊢
    exact ⟨active_mono h h1.1, h1.2⟩
  · simp only [Functionality.due, Bool.and_true] at h1 ⊢
    exact active_mono h h1

/-- Art. 8(3)(a), Art. 12(1) and Art. 24: the single channel is never due before
    13 December 2031, nor for an undetermined formality. -/
theorem singleChannel_due (f : Formality) (c : NSWContext) (d : Date)
    (h : Functionality.singleChannel.due f c d = true) :
    c.determined = true ∧ deferredApplication ≤ d := by
  simp only [Functionality.due, applies, applicationDate, Provision.deferred, Bool.and_eq_true,
    decide_eq_true_eq] at h
  exact ⟨h.2.1, h.2.2⟩

/-- Art. 8(4): nothing is due for a Part B formality without a connection. -/
theorem partB_unconnected (x : Functionality) (f : Formality) (c : NSWContext) (d : Date)
    (hp : f.part = .B) (hc : c.connectedB = false) : x.due f c d = false := by
  simp [Functionality.due, active, hp, hc]

/-- Art. 9(3): a personal data breach in a national single window. -/
structure Breach where
  /-- The breach concerns data exchanged with EU CSW-CERTEX. -/
  concernsCertexData : Bool
  /-- It compromises security, confidentiality, availability or integrity. -/
  compromises : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): the Member State notifies the Commission, except for breaches not concerning data
    exchanged with EU CSW-CERTEX. -/
def mustNotifyCommission (b : Breach) : Bool := b.compromises && b.concernsCertexData

/-! ## Exchange and quantity management (Art. 10) -/

/-- Art. 10(1): the purposes of the exchange through EU CSW-CERTEX. -/
inductive ExchangePurpose where
  /-- Art. 10(1)(a): automated verification by customs. -/
  | verification
  /-- Art. 10(1)(b): quantity management by partner competent authorities. -/
  | quantityManagement
  /-- Art. 10(1)(c): integration of procedures and coordination of controls. -/
  | integration
  /-- Art. 10(1)(d): other automated transfers required by non-customs legislation. -/
  | otherTransfer
  deriving DecidableEq, Repr

/-- Art. 10(2)(b): the formats between which EU CSW-CERTEX transforms data. -/
inductive Format where
  | customsDeclaration
  | supportingDocument
  deriving DecidableEq, Repr

/-- Art. 10(2)(b): a message, as data elements (identifier, value) in a format. -/
structure Message where
  format : Format
  content : List (Nat × Nat)
  deriving DecidableEq, Repr

/-- Art. 10(2)(b): transformation of the format "without changing the content of the data". -/
def transform (m : Message) (target : Format) : Message := { m with format := target }

/-- Art. 10(2)(b): the transformation preserves the content. -/
theorem transform_content (m : Message) (t : Format) : (transform m t).content = m.content := rfl

/-- Art. 10(2)(b): transforming "and vice versa" returns the original message. -/
theorem transform_roundtrip (m : Message) (t : Format) :
    transform (transform m t) m.format = m := rfl

/-- Art. 10(1)(b): a goods item declared to customs. -/
structure Release where
  /-- Quantity declared. -/
  qty : Nat
  /-- Released by the customs authorities. -/
  released : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1)(b): only goods declared and released count against the authorisation. -/
def Release.counted (r : Release) : Nat := if r.released then r.qty else 0

/-- Art. 2(13) and Art. 10(1)(b): quantity used, from the information provided by customs. -/
def consumed : List Release → Nat
  | [] => 0
  | r :: rs => r.counted + consumed rs

/-- Art. 2(13): remaining balance of the quantity authorised by the partner authority. -/
def balance (authorised : Nat) (rs : List Release) : Nat := authorised - consumed rs

/-- Art. 2(13) and Art. 8(3)(b): whether a further quantity is covered by the authorisation. -/
def covers (authorised : Nat) (rs : List Release) (q : Nat) : Bool := decide (q ≤ balance authorised rs)

/-- Helper for Art. 2(13): consumption adds up. -/
theorem consumed_append (xs ys : List Release) : consumed (xs ++ ys) = consumed xs + consumed ys := by
  induction xs with
  | nil => simp [consumed]
  | cons x xs ih => simp only [List.cons_append, consumed, ih]; omega

/-- Art. 2(13): the balance never increases as goods are released. -/
theorem balance_antitone (a : Nat) (xs ys : List Release) : balance a (xs ++ ys) ≤ balance a xs := by
  unfold balance
  rw [consumed_append]
  omega

/-- Art. 10(1)(b): goods not released do not consume the authorisation. -/
theorem unreleased_free (xs : List Release) (q : Nat) :
    consumed (xs ++ [⟨q, false⟩]) = consumed xs := by
  rw [consumed_append]
  simp [consumed, Release.counted]

/-- Art. 2(13): releasing only covered quantities keeps use within the authorisation. -/
theorem covered_within (a : Nat) (xs : List Release) (q : Nat) (hx : consumed xs ≤ a)
    (h : covers a xs q = true) : consumed (xs ++ [⟨q, true⟩]) ≤ a := by
  have hq : q ≤ a - consumed xs := of_decide_eq_true h
  have h1 : consumed [⟨q, true⟩] = q := by simp [consumed, Release.counted]
  rw [consumed_append, h1]
  omega

/-! ## Additional digital cooperation (Arts. 11 to 15) -/

/-- Art. 11(1): the two streamlining functionalities. -/
inductive Streamline where
  /-- Art. 11(1)(a): submission of information by operators. -/
  | submission
  /-- Art. 11(1)(b): electronic feedback to operators. -/
  | feedback
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): Part A requires both functionalities; Part B allows none or both. -/
def art11Compliant (f : Formality) (provided : List Streamline) : Bool :=
  let both := provided.contains .submission && provided.contains .feedback
  match f.part with
  | .A => both
  | .B => provided.isEmpty || both

/-- Art. 11, Art. 12(1) and Art. 24: Art. 11 binds only for determined formalities, from
    13 December 2031. -/
def art11Binding (determined : Bool) (d : Date) : Bool := determined && applies .art11 d

/-- Art. 11 to 12: compliance on a date. -/
def art11Ok (f : Formality) (determined : Bool) (d : Date) (provided : List Streamline) : Bool :=
  !art11Binding determined d || art11Compliant f provided

/-- Art. 12(2): the four criteria for additional digital cooperation. -/
structure Criteria where
  /-- Art. 12(2)(a): overlap between declaration data and supporting document data. -/
  overlap : Bool
  /-- Art. 12(2)(b): the number of supporting documents is not negligible. -/
  notNegligible : Bool
  /-- Art. 12(2)(c): the system identifies operators by EORI number. -/
  eoriIdentification : Bool
  /-- Art. 12(2)(d): the non-customs legislation allows fulfilment through the single window. -/
  legislationAllows : Bool
  deriving DecidableEq, Repr

/-- Art. 12(2): the Commission may determine a formality only if all four criteria are met. -/
def Criteria.met (c : Criteria) : Bool :=
  c.overlap && c.notNegligible && c.eoriIdentification && c.legislationAllows

/-- Art. 12(2)(c): without EORI identification the criteria are not met. -/
theorem no_eori_not_met (c : Criteria) (h : c.eoriIdentification = false) : c.met = false := by
  simp [Criteria.met, h]

/-- Art. 13(1) to (3): the data sets, as lists of data element identifiers. -/
structure DataSets where
  /-- Art. 13(1): common data set. -/
  common : List Nat
  /-- Art. 13(2): additional data elements of the partner authority. -/
  partner : List Nat
  /-- Art. 13(3): data set for the customs procedure or re-export. -/
  procedure : List Nat
  deriving DecidableEq, Repr

/-- Art. 13(3): the integrated data set. -/
def DataSets.integrated (s : DataSets) : List Nat := s.common ++ s.partner ++ s.procedure

/-- Art. 13(3): the integrated data set contains "all data needed" by both sides. -/
theorem integrated_complete (s : DataSets) (x : Nat)
    (h : x ∈ s.common ∨ x ∈ s.partner ∨ x ∈ s.procedure) : x ∈ s.integrated := by
  simp only [DataSets.integrated, List.mem_append]
  rcases h with h | h | h
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr h)
  · exact Or.inr h

/-- Art. 13(2): the name of the additional data elements of a formality. -/
def partnerDataSetName (f : Formality) : String :=
  f.acronym ++ " partner competent authority data set"

/-- Art. 14: the declaration the integrated data set replaces. -/
inductive DeclarationKind where
  | customs
  | reExport
  deriving DecidableEq, Repr

/-- Art. 14(1): an integrated data set submitted through a national single window. -/
structure IntegratedSubmission where
  /-- The formality concerned. -/
  formality : Formality
  /-- Customs or re-export declaration. -/
  kind : DeclarationKind
  /-- Art. 14(1): the national single window enables integrated submission ("may enable"). -/
  enabled : Bool
  /-- Art. 12(1): the formality has been determined. -/
  determined : Bool
  /-- Art. 14(1): lodged before presentation of the goods (Art. 171 of Regulation 952/2013). -/
  beforePresentation : Bool
  /-- Date of submission. -/
  date : Date
  deriving DecidableEq, Repr

/-- Art. 14(2), Art. 12(1) and Art. 24: the submission has the deeming effect. -/
def IntegratedSubmission.deemed (s : IntegratedSubmission) : Bool :=
  s.enabled && s.determined && applies .art14 s.date

/-- Art. 14(2): number of separate submissions the operator makes: one when the integrated data
    set is deemed to be both the declaration and the partner submission, otherwise two. -/
def IntegratedSubmission.submissions (s : IntegratedSubmission) : Nat :=
  if s.deemed then 1 else 2

/-- Art. 14(2) and Art. 24: no deeming effect before 13 December 2031. -/
theorem not_deemed_before_2031 (s : IntegratedSubmission) (h : s.date < deferredApplication) :
    s.deemed = false := by
  simp only [IntegratedSubmission.deemed, applies, applicationDate, Provision.deferred, ite_true]
  have : ¬ deferredApplication ≤ s.date := fun h' => absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [this]

/-- Art. 14(2): the integrated submission never increases the number of submissions. -/
theorem submissions_le_two (s : IntegratedSubmission) : s.submissions ≤ 2 := by
  unfold IntegratedSubmission.submissions
  split <;> omega

/-- Art. 15(2): the identifier used in the exchange. -/
inductive OperatorId where
  /-- The EORI number. -/
  | eori (n : String)
  /-- Any other identifier, for operators not registered under Art. 9 of Regulation 952/2013. -/
  | other (n : String)
  deriving DecidableEq, Repr

/-- Art. 15(2): the EORI number is used where the operator is registered. -/
def exchangeId (eori : Option String) (otherId : String) : OperatorId :=
  match eori with
  | some n => .eori n
  | none => .other otherId

/-- Art. 16: uses of the EORI system by partner competent authorities. -/
inductive EoriUse where
  /-- Validation of data on economic operators stored in the EORI system. -/
  | validation
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 16: partner competent authorities have access for validation. -/
def partnerEoriAccess : EoriUse → Bool
  | .validation => true
  | .other => false

/-! ## Coordinators, costs, work programme, reports (Arts. 17 to 20) -/

/-- Art. 17: the tasks of the national coordinator. -/
inductive CoordinatorTask where
  /-- Art. 17(a): national contact point for the Commission. -/
  | contactPoint
  /-- Art. 17(b): promote cooperation between customs and partner authorities. -/
  | cooperation
  /-- Art. 17(c): coordinate connection and the information of Art. 20(4). -/
  | connection
  deriving DecidableEq, Repr

/-- Art. 18: cost items. -/
inductive CostItem where
  /-- Art. 18(1): EU CSW-CERTEX. -/
  | certex
  /-- Art. 18(1): interfaces of EU CSW-CERTEX with the Union non-customs systems. -/
  | certexInterfaces
  /-- Art. 18(2): the national single window. -/
  | nationalSW
  /-- Art. 18(2): its connection to EU CSW-CERTEX. -/
  | nationalConnection
  deriving DecidableEq, Repr

/-- Art. 18: who pays. -/
inductive Payer where
  | unionBudget
  | memberState
  deriving DecidableEq, Repr

/-- Art. 18(1), (2): the Union budget bears EU CSW-CERTEX and its interfaces, the Member State its
    own single window and its connection. -/
def payer : CostItem → Payer
  | .certex | .certexInterfaces => .unionBudget
  | .nationalSW | .nationalConnection => .memberState

/-- Art. 19, second paragraph: the latest date for the next review of the work programme. -/
def nextReviewDue (lastReview : Date) : Date := lastReview.addMonths 36

/-- Art. 19: whether a review is overdue on a date. -/
def reviewOverdue (lastReview d : Date) : Bool := decide (nextReviewDue lastReview < d)

/-- Art. 20(3), first subparagraph: deadline of the `n`th annual report (`n = 0` for 2027). -/
def reportDeadline (n : Nat) : Date := ⟨2027 + n, 12, 31⟩

/-- Art. 20(3), second subparagraph: the report includes monitoring and evaluation in 2027 and
    every three years thereafter. -/
def includesEvaluation (n : Nat) : Bool := n % 3 == 0

/-- Art. 20(3): every run of three consecutive annual reports contains an evaluation. -/
theorem evaluation_every_three_years (n : Nat) :
    ∃ j, j < 3 ∧ includesEvaluation (n + j) = true := by
  refine ⟨(3 - n % 3) % 3, by omega, ?_⟩
  simp only [includesEvaluation, beq_iff_eq]
  omega

/-! ## Delegated and implementing acts (Arts. 21 and 22) -/

/-- Art. 21(2): the provisions conferring the power to adopt delegated acts. -/
inductive DelegatedPower where
  /-- Art. 5(6): Part A of the Annex. -/
  | annexA
  /-- Art. 5(7): Part B of the Annex. -/
  | annexB
  /-- Art. 10(3): data elements exchanged. -/
  | dataElements
  /-- Art. 13(4): common and partner data sets. -/
  | dataSets
  deriving DecidableEq, Repr

/-- Art. 21(2), (3): whether the delegation is in force on a date, given a possible revocation
    taking effect on `revokedFrom`. -/
def delegationActive (revokedFrom : Option Date) (d : Date) : Bool :=
  decide (delegationFrom ≤ d) &&
    match revokedFrom with
    | some r => decide (d < r)
    | none => true

/-- Art. 21(3): a revocation takes effect the day following publication, or a later date
    specified. -/
def revocationEffective (pub : Date) (later : Option Date) : Date :=
  match later with
  | some l => if pub.addDays 1 ≤ l then l else pub.addDays 1
  | none => pub.addDays 1

/-- Art. 21(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (pub : Date) (later : Option Date) :
    pub < revocationEffective pub later := by
  have h1 : (pub.addDays 1).toDays = pub.toDays + 1 := (Date.ofDays_spec _).2
  cases later with
  | none => show pub.toDays < (pub.addDays 1).toDays; omega
  | some l =>
    dsimp only [revocationEffective]
    split
    · rename_i hl
      have : (pub.addDays 1).toDays ≤ l.toDays := hl
      show pub.toDays < l.toDays
      omega
    · show pub.toDays < (pub.addDays 1).toDays
      omega

/-- Art. 21(6): end of the objection period, two months, or four if extended. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 21(6): a delegated act after notification. -/
structure DelegatedAct where
  /-- Date of notification to the Parliament and the Council. -/
  notified : Date
  /-- The period was extended at the initiative of one of them. -/
  extended : Bool
  /-- An objection was expressed within the period. -/
  objection : Bool
  /-- Date on which both informed the Commission they will not object, if they did. -/
  bothNoObjection : Option Date
  deriving DecidableEq, Repr

/-- Art. 21(6): whether the delegated act may have entered into force by a date. -/
def DelegatedAct.mayEnterIntoForce (a : DelegatedAct) (d : Date) : Bool :=
  !a.objection &&
    (decide (objectionPeriodEnd a.notified a.extended < d) ||
      match a.bothNoObjection with
      | some e => decide (e ≤ d)
      | none => false)

/-- Art. 21(6): an objection blocks entry into force. -/
theorem objection_blocks (a : DelegatedAct) (h : a.objection = true) (d : Date) :
    a.mayEnterIntoForce d = false := by
  simp [DelegatedAct.mayEnterIntoForce, h]

/-- Art. 7(2), 10(4), 12(2), 15(3), 19 and 22(2): the implementing powers, all under the
    examination procedure. -/
inductive ImplementingPower where
  /-- Art. 7(2): responsibilities of joint controllers. -/
  | jointControllers
  /-- Art. 10(4): rules for the information exchange. -/
  | exchangeRules
  /-- Art. 12(2): determination of formalities. -/
  | determination
  /-- Art. 15(3): procedural arrangements. -/
  | procedures
  /-- Art. 19: work programme. -/
  | workProgramme
  deriving DecidableEq, Repr

/-- Art. 22(1), (2): implementing acts are adopted with the Customs Code Committee under the
    examination procedure of Art. 5 of Regulation 182/2011. -/
def implementingOutcome (_p : ImplementingPower) (ctx : Comitology.Context) (b : Ballot) :
    Comitology.Outcome :=
  Comitology.examinationOutcome ctx b

/-! ## Amendments to the Union Customs Code (Art. 23) -/

/-- Art. 23(2), new subparagraph of Art. 163(1) of Regulation 952/2013: facts at lodging. -/
structure LodgingContext where
  /-- The formality is listed in the Annex. -/
  formalityInAnnex : Bool
  /-- Customs can obtain the data from the Union non-customs system through EU CSW-CERTEX under
      Art. 10(1)(a) and (c). -/
  dataObtainable : Bool
  deriving DecidableEq, Repr

/-- Art. 23(2): supporting documents are deemed in the possession of the declarant and at the
    disposal of customs when the declaration is lodged. -/
def supportingDocumentsDeemedHeld (c : LodgingContext) : Bool :=
  c.formalityInAnnex && c.dataObtainable

/-- Art. 23(1): Regulation 2022/2399 is customs legislation (Art. 5(2)(e) of Regulation 952/2013),
    from its entry into force. -/
def isCustomsLegislation (d : Date) : Bool := decide (entryIntoForce ≤ d)

end EuLaw.Customs.SingleWindow
