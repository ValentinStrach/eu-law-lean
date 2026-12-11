import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.Digital.CRA

/-!
# Regulation (EU) 2019/881 on ENISA and on ICT cybersecurity certification (Cybersecurity Act)

Source: OJ L 151, 7.6.2019, p. 15, ELI <http://data.europa.eu/eli/reg/2019/881/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32019R0881>. Version used: the
consolidated text `02019R0881-20250204` retrieved from CELLAR on 11 December 2026. It
incorporates the only amending act CELLAR records, Regulation (EU) 2025/37 of 19 December 2024
(M1, OJ L, 2025/37, 15.1.2025) on managed security services: Art. 2(14a), Art. 49a, Art. 51a and
the references to managed security services throughout Title III. No amending act is dated after
the consolidated version. No judgment of the Court of Justice is linked to the act by CELLAR and
none is cited. Pending proposals were not checked against their text; none is modelled.

Scope of the model: the certification framework of Title III (assurance levels, conformity
self-assessment, scheme content and preparation, who may issue a certificate at which level,
validity, national schemes, notification, complaints, remedies, penalties), the timeline, and
ENISA's mandate and objectives (Arts. 3 and 4) briefly. The organisation and tasks of ENISA
(Arts. 5 to 45) are not modelled.

## Corrections to the brief

* A certificate at level "high" is not issued only by the national cybersecurity certification
  authority (NCCA): under Art. 56(6) a conformity assessment body (CAB) may also issue it, with
  the NCCA's prior approval of each certificate (point (a)) or on the basis of a general
  delegation by the NCCA (point (b)).
* Conversely the NCCA may issue certificates at "basic" or "substantial" where the scheme, in
  duly justified cases, reserves issuance to a public body (Art. 56(5)(a)); a public body
  accredited as a CAB may then also issue them (Art. 56(5)(b)).
* Validity: the scheme sets the maximum period of validity (Art. 54(1)(r)); each certificate is
  issued for the period provided for in the scheme and may be renewed if the requirements
  continue to be met (Art. 56(9)).
* Art. 65 sets no amount: Member States lay down effective, proportionate and dissuasive
  penalties and notify them; the NCCA imposes them under national law (Art. 58(8)(f)).
* The evaluation activities of Art. 52(6) and (7) do not literally include the review of
  technical documentation required at "basic" (Art. 52(5)): the minimum lists are not nested
  (`high_not_basic_minimum`).

## Checked figures and rules

* Art. 1(1): ENISA and the certification framework for ICT products, services, processes and
  managed security services; Art. 2(12) to (14a): the four subjects of certification.
* Art. 3(1) to (4), Art. 4(1) to (7): ENISA's mandate and its seven objectives.
* Art. 47(5): first Union rolling work programme by 28 June 2020, updated at least every three
  years. Art. 48(1), (2): requests by the Commission or the ECCG.
* Art. 49(1), (2): ENISA shall prepare a candidate scheme at the Commission's request and may
  prepare one at the ECCG's request (refusal by the Management Board, with reasons); (3)
  consultation; (4) ad hoc working group; (5), (6) the ECCG opinion does not bind ENISA and its
  absence does not prevent transmission; (7) implementing act, examination procedure; (8)
  evaluation at least every five years.
* Art. 51 (ten objectives, points (a) to (j)) for ICT products, services and processes;
  Art. 51a (seven objectives, points (a) to (g)) for managed security services.
* Art. 52(1): levels "basic", "substantial", "high"; (2) certificates and statements refer to
  a level specified in the scheme; (5) basic: at least a review of technical documentation;
  (6) substantial: review for publicly known vulnerabilities and testing of the security
  functionalities; (7) high: the same review, testing at the state of the art and penetration
  testing; substitute activities with equivalent effect where an activity is not appropriate.
  Only (5) mentions the EU statement of conformity.
* Art. 53(1): self-assessment only if the scheme allows it and only for low risk corresponding
  to "basic"; (2) EU statement of conformity; (3) copy to the NCCA and to ENISA; (4) voluntary
  unless Union or Member State law provides otherwise; (5) recognised in all Member States.
* Art. 54(1): 22 elements (a) to (v), of which (d), (f), (h), (i), (k), (n) and (u) apply only
  where applicable; (3), (4): presumption of conformity under other Union or national law.
* Art. 55(1), (2): supplementary information for ICT products, services and processes (not
  managed security services), available at least until the certificate expires.
* Art. 56(1) presumption; (2) voluntary unless Union or Member State law provides otherwise;
  (3) Commission assessment by 31 December 2023 and at least every two years, managed security
  services from 4 February 2025, priority sectors at the latest two years after the first
  scheme; (4) CABs issue "basic" and "substantial"; (5) public body only; (6) "high"; (7), (8)
  information and vulnerabilities; (9) period and renewal; (10) recognition.
* Art. 57(1) to (3): national schemes cease from the date set in the implementing act; no new
  national scheme for covered products; existing national certificates valid until expiry.
* Art. 58(3), (4), (5): independence, separation, resources; (8)(e) withdrawal of certificates
  issued by NCCAs or by CABs under Art. 56(6).
* Art. 59(4): peer review by at least two NCCAs of other Member States and the Commission, at
  least once every five years.
* Art. 60(1): accreditation by national accreditation bodies under Regulation 765/2008;
  (2) NCCA certification body accredited; (3) authorisation; (4) at most five years.
* Art. 61(2): list published one year after the scheme enters into force; (3) amendments
  within two months of receipt; (4) removals within one month.
* Art. 62(2): an ECCG member represents at most two Member States.
* Art. 63(1): complaint to the issuer, or to the NCCA for a certificate issued by a CAB under
  Art. 56(6); (2) information on Art. 64. Art. 64(1): remedy against decisions and failure to
  act, notwithstanding non-judicial remedies; (2) courts of the body's Member State.
* Art. 65: penalties effective, proportionate, dissuasive, notified without delay.
* Art. 67(1), (4): evaluation by 28 June 2024 and every five years.
* Art. 68(1), (4): Regulation 526/2013 repealed and ENISA established as of 27 June 2019.
* Art. 69(1): entry into force on the twentieth day after publication (7 June 2019), i.e.
  27 June 2019; (2) Arts. 58, 60, 61, 63, 64 and 65 apply from 28 June 2021.

## Relation to other modules

The assurance levels are `EuLaw.Digital.CRA.Assurance`, already defined in the Cyber Resilience
Act module for its Art. 32 and Art. 8(1); `cra_requires_certificate` shows that the level the
CRA requires for critical products (at least "substantial", `CRA.requiredLevel`) can never be
met by an EU statement of conformity. Accreditation under Art. 60(1) is by a national
accreditation body meeting Art. 4 of Regulation 765/2008
(`InternalMarket.Accreditation.NationalBody.meetsArt4`). Entry into force uses
`Institutions.OfficialJournal.entryIntoForce`; Commission publication periods use
`Reg1182_71.periodEnd`. `Digital.NIS2` models no certification provision and is not reused.

## Assumptions

* Only certificates referring to an assurance level are modelled; a scheme without levels
  (Art. 54(1)(d) "where applicable") cannot issue any modelled certificate.
* Art. 56(5) and (6) are cumulative: in a public-body-only scheme at level "high", a CAB must be
  public and also hold the NCCA's prior approval or general delegation.
* A CAB acting under Art. 56(6) is a CAB issuing a "high" certificate.
* A scheme allowing self-assessment must specify level "basic" (Art. 53(1)), and a scheme with
  peer assessment (Art. 54(1)(u)) must specify level "high".
* Whether an evaluation activity is "not appropriate" and whether its substitute has
  "equivalent effect" are Boolean inputs (the list `substituted`).
* A certificate valid for `m` months is in force from its issue date and until the day before
  the same date `m` months later (`Date.addMonths`).
* "One year after the entry into force" of a scheme (Art. 61(2)) is the same date twelve months
  later, not a period under Regulation 1182/71.
* The entry into force of Regulation 2025/37 is taken as 4 February 2025, the date of the
  consolidated version and the date named in Art. 56(3); it is the twentieth day after its
  publication on 15 January 2025 (`amendment_twentieth_day`). Its own text was not read.
* Qualitative duties (independence, consultation, effective penalties) are Boolean inputs.
-/

namespace EuLaw.Digital.CybersecurityAct

open EuLaw.Time
open EuLaw.Digital.CRA (Assurance)

/-! ## Timeline (Arts. 68, 69; Regulation 2025/37) -/

/-- Art. 69(1): publication in the Official Journal (OJ L 151, 7.6.2019). -/
def published : Date := ⟨2019, 6, 7⟩

/-- Art. 69(1): entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 69(1): the Regulation entered into force on 27 June 2019. -/
theorem inForce_eq : inForce = ⟨2019, 6, 27⟩ := by decide

/-- Art. 68(1), (4): Regulation 526/2013 repealed, and ENISA established for an indefinite
    period, as of 27 June 2019. -/
def enisaEstablished : Date := ⟨2019, 6, 27⟩

/-- Art. 68(4), Art. 69(1): ENISA is established on the day of entry into force. -/
theorem enisa_from_inForce : enisaEstablished = inForce := by decide

/-- Art. 69(2): date of application of Arts. 58, 60, 61, 63, 64 and 65. -/
def enforcementProvisionsFrom : Date := ⟨2021, 6, 28⟩

/-- Art. 56(3): managed security services are covered from 4 February 2025, the entry into force
    of Regulation (EU) 2025/37 (date of the consolidated version). -/
def amendmentInForce : Date := ⟨2025, 2, 4⟩

/-- Helper for Art. 56(3): publication of Regulation (EU) 2025/37 (OJ L, 2025/37, 15.1.2025),
    as recorded in the consolidated text. -/
def amendmentPublished : Date := ⟨2025, 1, 15⟩

/-- Helper for Art. 56(3): 4 February 2025 is the twentieth day after 15 January 2025. -/
theorem amendment_twentieth_day :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amendmentPublished none = amendmentInForce := by
  decide

/-- Art. 69(2): the date from which an article applies; Arts. 49a and 51a, inserted by
    Regulation 2025/37, apply from its entry into force. -/
def appliesFrom (art : String) : Date :=
  if ["58", "60", "61", "63", "64", "65"].contains art then enforcementProvisionsFrom
  else if ["49a", "51a"].contains art then amendmentInForce
  else inForce

/-- Art. 69(2): whether an article applies on a given day. -/
def applies (art : String) (d : Date) : Bool := decide (appliesFrom art ≤ d)

/-- Art. 69: entry into force precedes the deferred application of Title III enforcement. -/
theorem inForce_before_enforcement : inForce < enforcementProvisionsFrom := by decide

/-! ## ENISA (Arts. 3, 4) -/

/-- Art. 4(1) to (7): the objectives of ENISA. -/
inductive Objective where
  /-- Art. 4(1): centre of expertise. -/
  | expertise
  /-- Art. 4(2): assist in developing and implementing Union cybersecurity policies. -/
  | policy
  /-- Art. 4(3): capacity-building and preparedness. -/
  | capacity
  /-- Art. 4(4): cooperation and information sharing. -/
  | cooperation
  /-- Art. 4(5): operational capabilities, in particular for cross-border incidents. -/
  | operational
  /-- Art. 4(6): promote European cybersecurity certification. -/
  | certification
  /-- Art. 4(7): awareness, cyber-hygiene and cyber-literacy. -/
  | awareness
  deriving DecidableEq, Repr

/-- Art. 4: the list of objectives, one per paragraph. -/
def objectives : List Objective :=
  [.expertise, .policy, .capacity, .cooperation, .operational, .certification, .awareness]

/-- Art. 4: seven objectives, each listed once. -/
theorem objectives_length : objectives.length = 7 ∧ objectives.Nodup := by decide

/-- Art. 3(1) to (4): how ENISA carries out its tasks. -/
structure Mandate where
  /-- Art. 3(1), (2): tasks under this Regulation and other Union cybersecurity acts. -/
  tasksAssigned : Bool
  /-- Art. 3(3): acts independently. -/
  independent : Bool
  /-- Art. 3(3): avoids duplicating Member State activities. -/
  avoidsDuplication : Bool
  deriving DecidableEq, Repr

/-- Art. 3: ENISA acts within its mandate. -/
def Mandate.respected (m : Mandate) : Bool := m.tasksAssigned && m.independent && m.avoidsDuplication

/-! ## Subjects of certification (Arts. 1, 2, 51, 51a, 55) -/

/-- Art. 2(12), (13), (14), (14a): what a scheme may certify. -/
inductive Subject where
  | product
  | service
  | process
  /-- Art. 2(14a), inserted by Regulation 2025/37. -/
  | managedSecurityService
  deriving DecidableEq, Repr

/-- Art. 2(12) to (14): ICT products, services and processes (not managed security services). -/
def Subject.isICT : Subject → Bool
  | .managedSecurityService => false
  | _ => true

/-- Art. 1(1)(b), Art. 56(3): the date from which a subject falls under the framework. -/
def Subject.coveredFrom (s : Subject) : Date := if s.isICT then inForce else amendmentInForce

/-- Art. 51, Art. 51a: the article listing the minimum security objectives. -/
def Subject.objectivesArticle (s : Subject) : String := if s.isICT then "51" else "51a"

/-- Art. 51 points (a) to (j), Art. 51a points (a) to (g): number of minimum objectives. -/
def Subject.minimumObjectives (s : Subject) : Nat := if s.isICT then 10 else 7

/-- Art. 55(1), (2): supplementary cybersecurity information is due for certified ICT products,
    services and processes, at least until the certificate or statement expires. -/
def supplementaryInfoDue (s : Subject) (expiry d : Date) : Bool := s.isICT && decide (d ≤ expiry)

/-- Art. 55: no supplementary information duty for managed security services. -/
theorem no_art55_for_mss (e d : Date) : supplementaryInfoDue .managedSecurityService e d = false :=
  rfl

/-! ## Assurance levels and evaluation (Art. 52) -/

/-- Art. 52(5) to (7): the risk each level is intended to minimise. -/
inductive Threat where
  /-- Art. 52(5): known basic risks of incidents and cyberattacks. -/
  | knownBasicRisks
  /-- Art. 52(6): known risks and attacks by actors with limited skills and resources. -/
  | limitedSkills
  /-- Art. 52(7): state-of-the-art attacks by actors with significant skills and resources. -/
  | significantSkills
  deriving DecidableEq, Repr

/-- Art. 52(5) to (7): the threat addressed at each level. -/
def threat : Assurance → Threat
  | .basic => .knownBasicRisks
  | .substantial => .limitedSkills
  | .high => .significantSkills

/-- Art. 52(5) to (7): evaluation activities. -/
inductive Activity where
  /-- Art. 52(5): review of technical documentation. -/
  | documentationReview
  /-- Art. 52(6), (7): review to demonstrate the absence of publicly known vulnerabilities. -/
  | vulnerabilityReview
  /-- Art. 52(6), (7): testing that the security functionalities are correctly implemented;
      `stateOfTheArt` for Art. 52(7). -/
  | functionalTesting (stateOfTheArt : Bool)
  /-- Art. 52(7): assessment of resistance to skilled attackers by penetration testing. -/
  | penetrationTesting
  deriving DecidableEq, Repr

/-- Art. 52(5) to (7): the minimum evaluation activities for each level. -/
def minimumActivities : Assurance → List Activity
  | .basic => [.documentationReview]
  | .substantial => [.vulnerabilityReview, .functionalTesting false]
  | .high => [.vulnerabilityReview, .functionalTesting true, .penetrationTesting]

/-- Art. 52(6), (7): an activity performed satisfies a required one; testing at the state of
    the art is also testing. -/
def Activity.satisfies : Activity → Activity → Bool
  | .functionalTesting a, .functionalTesting b => a || !b
  | d, r => d == r

/-- Art. 52(5) to (7): the evaluation actually carried out. -/
structure Evaluation where
  /-- Activities performed. -/
  performed : List Activity
  /-- Art. 52(5) to (7), last sentence: required activities not appropriate in the case and
      replaced by substitute activities with equivalent effect. -/
  substituted : List Activity := []
  deriving DecidableEq, Repr

/-- Art. 52(5) to (7): the evaluation includes at least the activities of the level. -/
def Evaluation.meets (e : Evaluation) (l : Assurance) : Bool :=
  (minimumActivities l).all fun r => e.performed.any (·.satisfies r) || e.substituted.contains r

/-- Art. 52(6), (7): an evaluation at level "high" meets the minimum of level "substantial". -/
theorem high_meets_substantial :
    Evaluation.meets ⟨minimumActivities .high, []⟩ .substantial = true := by decide

/-- Art. 52(5) to (7), counterexample: the minimum of "high" does not literally include the
    documentation review required at "basic". -/
theorem high_not_basic_minimum :
    Evaluation.meets ⟨minimumActivities .high, []⟩ .basic = false := by decide

/-- Art. 52(6), counterexample: the minimum of "substantial" does not meet "high". -/
theorem substantial_not_high :
    Evaluation.meets ⟨minimumActivities .substantial, []⟩ .high = false := by decide

/-- Art. 52(5) to (7): each level's own minimum meets that level (non-vacuity). -/
theorem minimum_meets (l : Assurance) : Evaluation.meets ⟨minimumActivities l, []⟩ l = true := by
  cases l <;> decide

/-- Art. 52(5) to (7): the number of minimum activities grows with the level. -/
theorem minimum_length_mono (l l' : Assurance) (h : l.rank ≤ l'.rank) :
    (minimumActivities l).length ≤ (minimumActivities l').length := by
  cases l <;> cases l' <;> simp_all [Assurance.rank, minimumActivities]

/-- Art. 52(5) to (7): performing more activities never loses the level. -/
theorem meets_append (p q s : List Activity) (l : Assurance)
    (h : Evaluation.meets ⟨p, s⟩ l = true) : Evaluation.meets ⟨p ++ q, s⟩ l = true := by
  unfold Evaluation.meets at *
  rw [List.all_eq_true] at *
  intro r hr
  have h1 := h r hr
  simp only [Bool.or_eq_true, List.any_append] at *
  rcases h1 with h2 | h2
  · exact Or.inl (Or.inl h2)
  · exact Or.inr h2

/-! ## Conformity self-assessment (Art. 53) -/

/-- Art. 53(1): self-assessment is permitted only if the scheme allows it and only at "basic". -/
def selfAssessmentPermitted (schemeAllows : Bool) (l : Assurance) : Bool :=
  schemeAllows && decide (l = .basic)

/-- Art. 53(1): self-assessment only for level "basic". -/
theorem selfAssessment_only_basic {b : Bool} {l : Assurance}
    (h : selfAssessmentPermitted b l = true) : l = .basic := by
  unfold selfAssessmentPermitted at h
  simp at h
  exact h.2

/-- Art. 53(1): a scheme allowing it permits self-assessment at "basic" (non-vacuity). -/
theorem selfAssessment_basic : selfAssessmentPermitted true .basic = true := rfl

/-- Art. 53(3): recipients of a copy of the EU statement of conformity. -/
inductive Recipient where
  /-- Art. 53(3), Art. 58: the national cybersecurity certification authority. -/
  | ncca
  /-- Art. 53(3): ENISA. -/
  | enisa
  /-- Art. 56(7), (8): the conformity assessment body that issued the certificate. -/
  | issuingCab
  deriving DecidableEq, Repr

/-- Art. 53(3): a copy of the statement goes to the NCCA and to ENISA. -/
def statementCopyTo : List Recipient := [.ncca, .enisa]

/-- Art. 53(4), Art. 56(2): statements and certification are voluntary unless Union or Member
    State law provides otherwise. -/
def mandatory (unionLaw memberStateLaw : Bool) : Bool := unionLaw || memberStateLaw

/-- Art. 56(2): without a provision of Union or national law, certification is voluntary. -/
theorem voluntary_by_default : mandatory false false = false := rfl

/-! ## Elements of a scheme (Art. 54) and the scheme -/

/-- Art. 54(1)(a) to (v): the elements of a European cybersecurity certification scheme. -/
inductive Element where
  /-- (a) -/ | subjectMatter
  /-- (b) -/ | purpose
  /-- (c) -/ | standards
  /-- (d), where applicable -/ | assuranceLevels
  /-- (e) -/ | selfAssessmentIndication
  /-- (f), where applicable -/ | cabRequirements
  /-- (g) -/ | evaluationCriteria
  /-- (h), where applicable -/ | applicantInformation
  /-- (i), where the scheme provides for marks or labels -/ | marksConditions
  /-- (j) -/ | monitoringRules
  /-- (k), where applicable -/ | issuanceConditions
  /-- (l) -/ | nonComplianceConsequences
  /-- (m) -/ | vulnerabilityHandling
  /-- (n), where applicable -/ | recordRetention
  /-- (o) -/ | overlappingSchemes
  /-- (p) -/ | certificateFormat
  /-- (q) -/ | availabilityPeriod
  /-- (r) -/ | maxValidity
  /-- (s) -/ | disclosurePolicy
  /-- (t) -/ | mutualRecognition
  /-- (u), where applicable -/ | peerAssessment
  /-- (v) -/ | supplementaryInfoFormat
  deriving DecidableEq, Repr

/-- Art. 54(1): the fifteen elements required in every scheme. -/
def unconditionalElements : List Element :=
  [.subjectMatter, .purpose, .standards, .selfAssessmentIndication, .evaluationCriteria,
   .monitoringRules, .nonComplianceConsequences, .vulnerabilityHandling, .overlappingSchemes,
   .certificateFormat, .availabilityPeriod, .maxValidity, .disclosurePolicy, .mutualRecognition,
   .supplementaryInfoFormat]

/-- Art. 54(1): fifteen unconditional elements, all distinct. -/
theorem unconditional_count : unconditionalElements.length = 15 ∧ unconditionalElements.Nodup := by
  decide

/-- Art. 52, 53, 54, 56(5), 60(3): a European cybersecurity certification scheme. -/
structure Scheme where
  /-- Art. 54(1)(a): the subjects covered. -/
  subjects : List Subject
  /-- Art. 52(1), 54(1)(d): the assurance levels specified. -/
  levels : List Assurance
  /-- Art. 53(1), 54(1)(e): conformity self-assessment allowed. -/
  selfAssessment : Bool := false
  /-- Art. 56(5): certificates issued only by a public body. -/
  publicBodyOnly : Bool := false
  /-- Art. 54(1)(f), 60(3): specific or additional requirements for CABs. -/
  specificCABRequirements : Bool := false
  /-- Art. 54(1)(i): the scheme provides for marks or labels. -/
  marks : Bool := false
  /-- Art. 54(1)(u): peer assessment of issuers at level "high". -/
  peerAssessmentHigh : Bool := false
  /-- Art. 54(1)(h), (k), (n): which of these "where applicable" elements apply. -/
  otherApplicable : List Element := []
  /-- Art. 54(1)(r): maximum period of validity of certificates, in months. -/
  maxValidityMonths : Nat
  /-- The elements the scheme actually contains. -/
  elements : List Element
  deriving DecidableEq, Repr

/-- Art. 54(1): the elements a given scheme must contain. -/
def requiredElements (s : Scheme) : List Element :=
  unconditionalElements
    ++ (if s.levels.isEmpty then [] else [.assuranceLevels])
    ++ (if s.specificCABRequirements then [.cabRequirements] else [])
    ++ (if s.marks then [.marksConditions] else [])
    ++ (if s.peerAssessmentHigh then [.peerAssessment] else [])
    ++ s.otherApplicable.filter
        (fun e => e == .applicantInformation || e == .issuanceConditions || e == .recordRetention)

/-- Art. 54(1): the scheme contains every required element. -/
def Scheme.art54Complete (s : Scheme) : Bool := (requiredElements s).all s.elements.contains

/-- Art. 52(1), 53(1), 54(1)(u): internal consistency (see Assumptions). -/
def Scheme.consistent (s : Scheme) : Bool :=
  !s.subjects.isEmpty
    && (!s.selfAssessment || s.levels.contains .basic)
    && (!s.peerAssessmentHigh || s.levels.contains .high)

/-- Art. 49(7): the scheme meets the requirements of Arts. 52, 53 and 54 modelled here. -/
def Scheme.adoptable (s : Scheme) : Bool := s.art54Complete && s.consistent

/-- Art. 54(1)(e): every scheme indicates whether self-assessment is permitted. -/
theorem selfAssessmentIndication_required (s : Scheme) :
    Element.selfAssessmentIndication ∈ requiredElements s := by
  simp [requiredElements, unconditionalElements]

/-- Art. 54(1)(r): every scheme sets a maximum period of validity. -/
theorem maxValidity_required (s : Scheme) : Element.maxValidity ∈ requiredElements s := by
  simp [requiredElements, unconditionalElements]

/-- Art. 54(1)(i): marks require conditions of use. -/
theorem marks_required (s : Scheme) (h : s.marks = true) :
    Element.marksConditions ∈ requiredElements s := by
  simp [requiredElements, h]

/-- Art. 54(3), (4): a certificate or statement creates a presumption of conformity with other
    law where a Union act so provides, or, absent harmonised Union law, where national law so
    provides. -/
def presumptionUnderOtherLaw (unionActProvides harmonisedUnionLaw nationalLawProvides : Bool) :
    Bool :=
  unionActProvides || (!harmonisedUnionLaw && nationalLawProvides)

/-! ## Who may issue a certificate (Arts. 56, 60) -/

/-- Art. 53, 56(4) to (6): who issues an attestation. -/
inductive Issuer where
  /-- Art. 56(5)(a), (6), Art. 58: national cybersecurity certification authority. -/
  | ncca
  /-- Art. 56(4), (5)(b), (6), Art. 60: conformity assessment body, public or private. -/
  | cab (isPublic : Bool)
  /-- Art. 53: manufacturer or provider (EU statement of conformity only). -/
  | manufacturerOrProvider
  deriving DecidableEq, Repr

/-- Art. 56(6), Art. 60: facts about the issuer. -/
structure IssuerFacts where
  /-- Art. 60(1): the CAB is accredited; Art. 60(2): the NCCA's certification body is. -/
  accredited : Bool := true
  /-- Art. 60(3): authorised by the NCCA, needed if the scheme sets specific requirements. -/
  authorised : Bool := false
  /-- Art. 56(6)(a): prior approval of this certificate by the NCCA. -/
  priorApproval : Bool := false
  /-- Art. 56(6)(b): general delegation by the NCCA. -/
  generalDelegation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 52(2), 56(4) to (6), 60(1) to (3): whether the issuer may issue a European
    cybersecurity certificate at level `l` under scheme `s`. -/
def mayIssueCertificate (s : Scheme) (l : Assurance) (i : Issuer) (f : IssuerFacts) : Bool :=
  s.levels.contains l && f.accredited &&
  match i with
  | .manufacturerOrProvider => false
  | .ncca => decide (l = .high) || s.publicBodyOnly
  | .cab pub =>
      (!s.specificCABRequirements || f.authorised) && (!s.publicBodyOnly || pub)
        && (!decide (l = .high) || f.priorApproval || f.generalDelegation)

/-- Art. 53, 56: a manufacturer or provider never issues a certificate. -/
theorem manufacturer_never_certifies (s : Scheme) (l : Assurance) (f : IssuerFacts) :
    mayIssueCertificate s l .manufacturerOrProvider f = false := by
  simp [mayIssueCertificate]

/-- Art. 52(2): a certificate refers to a level specified in the scheme. -/
theorem level_in_scheme {s : Scheme} {l : Assurance} {i : Issuer} {f : IssuerFacts}
    (h : mayIssueCertificate s l i f = true) : s.levels.contains l = true := by
  unfold mayIssueCertificate at h
  revert h
  cases s.levels.contains l <;> simp

/-- Art. 60(1), (2): the issuer is accredited. -/
theorem issuer_accredited {s : Scheme} {l : Assurance} {i : Issuer} {f : IssuerFacts}
    (h : mayIssueCertificate s l i f = true) : f.accredited = true := by
  unfold mayIssueCertificate at h
  revert h
  cases f.accredited <;> simp

/-- Art. 56(6): a CAB issues a "high" certificate only with the NCCA's prior approval or
    general delegation. -/
theorem cab_high_needs_ncca {s : Scheme} {p : Bool} {f : IssuerFacts}
    (h : mayIssueCertificate s .high (.cab p) f = true) :
    f.priorApproval = true ∨ f.generalDelegation = true := by
  unfold mayIssueCertificate at h
  cases hp : f.priorApproval <;> cases hg : f.generalDelegation <;> simp_all

/-- Art. 56(6): every "high" certificate involves the NCCA, as issuer or by approval or
    delegation. -/
theorem high_involves_ncca {s : Scheme} {i : Issuer} {f : IssuerFacts}
    (h : mayIssueCertificate s .high i f = true) :
    i = .ncca ∨ f.priorApproval = true ∨ f.generalDelegation = true := by
  cases i with
  | ncca => exact Or.inl rfl
  | cab p => exact Or.inr (cab_high_needs_ncca h)
  | manufacturerOrProvider => simp [manufacturer_never_certifies] at h

/-- Art. 56(4), (5)(a): the NCCA issues "basic" or "substantial" certificates only where the
    scheme reserves issuance to a public body. -/
theorem ncca_lower_needs_publicOnly {s : Scheme} {l : Assurance} {f : IssuerFacts}
    (hl : l ≠ .high) (h : mayIssueCertificate s l .ncca f = true) : s.publicBodyOnly = true := by
  unfold mayIssueCertificate at h
  cases hp : s.publicBodyOnly <;> simp_all

/-- Art. 56(5): in a public-body-only scheme a private CAB issues nothing. -/
theorem publicOnly_excludes_private {s : Scheme} (hs : s.publicBodyOnly = true) (l : Assurance)
    (f : IssuerFacts) : mayIssueCertificate s l (.cab false) f = false := by
  simp [mayIssueCertificate, hs]

/-- Art. 56(4), (6): a CAB that may issue at some level may issue at any lower level the scheme
    specifies (the conditions only get weaker). -/
theorem cab_downward {s : Scheme} {l l' : Assurance} {p : Bool} {f : IssuerFacts}
    (h : mayIssueCertificate s l (.cab p) f = true) (hl' : s.levels.contains l' = true)
    (hle : l'.rank ≤ l.rank) : mayIssueCertificate s l' (.cab p) f = true := by
  unfold mayIssueCertificate at *
  cases l <;> cases l' <;> simp_all [Assurance.rank]

/-! ## Attestations and required levels (Arts. 52, 53, 56; CRA Art. 8(1)) -/

/-- Art. 52(2), 53(2), 56: a European cybersecurity certificate or an EU statement of
    conformity. -/
inductive Attestation where
  /-- Art. 56: a certificate at a level, by an issuer. -/
  | certificate (l : Assurance) (i : Issuer)
  /-- Art. 53(2): an EU statement of conformity (level "basic", Art. 52(5)). -/
  | statement
  deriving DecidableEq, Repr

/-- Art. 52(2), (5): the level an attestation refers to. -/
def Attestation.level : Attestation → Assurance
  | .certificate l _ => l
  | .statement => .basic

/-- Art. 52, 53, 56: the attestation is lawfully issued under the scheme. -/
def Attestation.valid (s : Scheme) (f : IssuerFacts) : Attestation → Bool
  | .certificate l i => mayIssueCertificate s l i f
  | .statement => selfAssessmentPermitted s.selfAssessment .basic && s.levels.contains .basic

/-- Art. 52(1): the attestation reaches the level required (by a scheme user or by Union law). -/
def Attestation.reaches (a : Attestation) (required : Assurance) : Bool :=
  decide (required.rank ≤ a.level.rank)

/-- Art. 52(5), 53(1): an EU statement of conformity reaches only level "basic". -/
theorem statement_only_basic (r : Assurance) (h : Attestation.statement.reaches r = true) :
    r = .basic := by
  cases r <;> simp_all [Attestation.reaches, Attestation.level, Assurance.rank]

/-- CRA Art. 8(1) with Art. 52, 53: the level required for critical products under the Cyber
    Resilience Act (at least "substantial") is never reached by an EU statement of conformity. -/
theorem cra_requires_certificate (l : Assurance) :
    Attestation.statement.reaches (EuLaw.Digital.CRA.requiredLevel l) = false := by
  cases l <;> decide

/-! ## Validity, renewal and supervision (Arts. 56(9), 57, 58) -/

/-- Art. 56(9), 54(1)(r): the period of a certificate does not exceed the scheme maximum. -/
def validityLawful (s : Scheme) (months : Nat) : Bool := decide (months ≤ s.maxValidityMonths)

/-- Art. 56(9): first day on which the certificate is no longer valid (see Assumptions). -/
def certificateExpiry (issued : Date) (months : Nat) : Date := issued.addMonths months

/-- Art. 56(9), 58(8)(e): the certificate is in force on day `d`. -/
def certificateInForce (issued : Date) (months : Nat) (withdrawn : Bool) (d : Date) : Bool :=
  !withdrawn && decide (issued ≤ d) && decide (d < certificateExpiry issued months)

/-- Art. 56(9): the expiry is never before the issue date. -/
theorem issued_le_expiry {issued : Date} (h : issued.Valid) (m : Nat) :
    issued ≤ certificateExpiry issued m :=
  Date.toDays_le_addMonths h m

/-- Art. 56(9): renewal is possible only if the requirements continue to be met. -/
def mayRenew (requirementsStillMet : Bool) : Bool := requirementsStillMet

/-- Art. 56(7), (8): bodies that receive information on the certified item and on later
    vulnerabilities, in order: the issuing body, then the NCCA concerned. -/
def vulnerabilityChain : Issuer → List Recipient
  | .ncca => [.ncca]
  | .cab _ => [.issuingCab, .ncca]
  | .manufacturerOrProvider => []

/-- Art. 57(1): a national scheme produces effects on day `d`. -/
def nationalSchemeEffective (coveredByEuropean : Bool) (ceaseDate d : Date) : Bool :=
  !coveredByEuropean || decide (d < ceaseDate)

/-- Art. 57(2): a Member State may introduce a new national scheme only for items not covered
    by a European scheme in force. -/
def mayIntroduceNationalScheme (coveredByEuropeanInForce : Bool) : Bool := !coveredByEuropeanInForce

/-- Art. 57(3): an existing national certificate remains valid until its expiry date. -/
def nationalCertificateValid (expiry d : Date) : Bool := decide (d ≤ expiry)

/-- Art. 57(1), (3): a national certificate outlives its scheme. -/
theorem nationalCertificate_survives {cease expiry d : Date} (h1 : cease ≤ d) (h2 : d ≤ expiry) :
    nationalSchemeEffective true cease d = false ∧ nationalCertificateValid expiry d = true := by
  constructor
  · simp only [nationalSchemeEffective, Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
    show ¬ d.toDays < cease.toDays
    have : cease.toDays ≤ d.toDays := h1
    omega
  · simp only [nationalCertificateValid, decide_eq_true_eq]
    exact h2

/-- Art. 58(8)(e): the NCCA may withdraw certificates issued by an NCCA or by a CAB under
    Art. 56(6) (level "high"). -/
def nccaMayWithdraw : Issuer → Assurance → Bool
  | .ncca, _ => true
  | .cab _, l => decide (l = .high)
  | .manufacturerOrProvider, _ => false

/-- Art. 58(3) to (5): organisational requirements for an NCCA. -/
structure Authority where
  /-- Art. 58(3): independent in organisation, funding, legal structure and decision-making. -/
  independent : Bool
  /-- Art. 58(3), (4): it issues certificates under Art. 56(5)(a) or (6). -/
  issuesCertificates : Bool
  /-- Art. 58(4): issuance strictly separated from supervision. -/
  separated : Bool
  /-- Art. 58(5): adequate resources. -/
  adequateResources : Bool
  deriving DecidableEq, Repr

/-- Art. 58(3) to (5): the authority meets the requirements. -/
def Authority.compliant (a : Authority) : Bool :=
  a.independent && (!a.issuesCertificates || a.separated) && a.adequateResources

/-! ## Peer review, accreditation, notification (Arts. 59, 60, 61, 62) -/

/-- Art. 59(4): the peer review team. -/
structure PeerReview where
  /-- NCCAs of other Member States in the team. -/
  otherAuthorities : Nat
  /-- The Commission takes part. -/
  commission : Bool
  deriving DecidableEq, Repr

/-- Art. 59(4): at least two NCCAs of other Member States and the Commission. -/
def PeerReview.valid (p : PeerReview) : Bool := decide (2 ≤ p.otherAuthorities) && p.commission

/-- Art. 59(4): the next peer review is due at the latest five years after the last. -/
def nextPeerReviewDue (last : Date) : Date := last.addMonths 60

/-- Art. 60(4): maximum duration of an accreditation, in months (five years). -/
def maxAccreditationMonths : Nat := 60

/-- Art. 60(1), (4): an accreditation by a national accreditation body meeting Art. 4 of
    Regulation 765/2008, for at most five years. -/
def accreditationLawful (b : EuLaw.InternalMarket.Accreditation.NationalBody) (months : Nat) :
    Bool :=
  b.meetsArt4 && decide (months ≤ maxAccreditationMonths)

/-- Art. 60(4): an accreditation for longer than five years is unlawful. -/
theorem accreditation_capped (b : EuLaw.InternalMarket.Accreditation.NationalBody) (m : Nat)
    (h : 60 < m) : accreditationLawful b m = false := by
  unfold accreditationLawful maxAccreditationMonths
  have : ¬ m ≤ 60 := by omega
  simp [this]

/-- Art. 61(2): the list of notified CABs is published one year after the scheme enters into
    force (see Assumptions). -/
def listPublication (schemeInForce : Date) : Date := schemeInForce.addMonths 12

/-- Art. 61(3): late notifications are published within two months of receipt. -/
def amendmentPublicationDeadline (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.months 2)

/-- Art. 61(4): removals are published within one month of receipt of the request. -/
def removalPublicationDeadline (hol : List Date) (received : Date) : Nat :=
  Reg1182_71.periodEnd hol received (.months 1)

/-- Art. 61(3), Reg 1182/71 Art. 3(4): the deadline falls on a working day. -/
theorem amendmentDeadline_working (hol : List Date) (r : Date) :
    Reg1182_71.isWorkingDay hol (amendmentPublicationDeadline hol r) = true :=
  Reg1182_71.periodEnd_isWorking hol r _

/-- Art. 62(2): an ECCG member represents one or two Member States. -/
def eccgMemberValid (statesRepresented : Nat) : Bool :=
  decide (1 ≤ statesRepresented) && decide (statesRepresented ≤ 2)

/-! ## Preparation of schemes (Arts. 47, 48, 49) -/

/-- Art. 47(5): the first Union rolling work programme is due by 28 June 2020. -/
def firstWorkProgrammeBy : Date := ⟨2020, 6, 28⟩

/-- Art. 47(5): the programme is updated at least every three years. -/
def nextWorkProgrammeDue (last : Date) : Date := last.addMonths 36

/-- Art. 48(1), (2): who requests a candidate scheme. -/
inductive Requester where
  /-- Art. 48(1), (2): the Commission. -/
  | commission
  /-- Art. 48(2): the ECCG, in duly justified cases. -/
  | eccg
  deriving DecidableEq, Repr

/-- Art. 49(1), (2): ENISA must prepare a candidate scheme at the Commission's request; at the
    ECCG's request it may refuse, with reasons, by decision of the Management Board. -/
def enisaMustPrepare : Requester → Bool
  | .commission => true
  | .eccg => false

/-- Art. 49: a candidate scheme and its preparation. -/
structure Candidate where
  /-- Art. 48: the requester. -/
  requester : Requester
  /-- Art. 49(3): formal, open, transparent and inclusive consultation of stakeholders. -/
  consulted : Bool
  /-- Art. 49(4): an ad hoc working group was established. -/
  adHocGroup : Bool
  /-- Art. 49(5), (6): the ECCG opinion (`none`: no opinion; `some b`: favourable or not). -/
  eccgOpinion : Option Bool
  /-- The candidate scheme. -/
  scheme : Scheme
  deriving DecidableEq, Repr

/-- Art. 49(3) to (6): ENISA may transmit the candidate scheme to the Commission. -/
def Candidate.mayTransmit (c : Candidate) : Bool := c.consulted && c.adHocGroup

/-- Art. 49(6): the ECCG opinion does not bind ENISA, and its absence does not prevent
    transmission. -/
theorem opinion_not_binding (c : Candidate) (o : Option Bool) :
    ({ c with eccgOpinion := o } : Candidate).mayTransmit = c.mayTransmit := rfl

/-- Art. 49(7): the Commission may adopt the scheme by implementing act (examination
    procedure, Art. 66(2)). -/
def Candidate.mayAdopt (c : Candidate) (examinationPositive : Bool) : Bool :=
  c.mayTransmit && c.scheme.adoptable && examinationPositive

/-- Art. 49(8): ENISA evaluates each adopted scheme at least every five years. -/
def nextSchemeEvaluation (last : Date) : Date := last.addMonths 60

/-- Art. 56(3): the first Commission assessment of the schemes was due by 31 December 2023. -/
def firstAssessmentBy : Date := ⟨2023, 12, 31⟩

/-- Art. 56(3): later assessments at least every two years. -/
def nextAssessmentDue (last : Date) : Date := last.addMonths 24

/-- Art. 56(3), second subparagraph: the NIS sectors are assessed at the latest two years
    after the adoption of the first scheme. -/
def prioritySectorsAssessmentBy (firstSchemeAdopted : Date) : Date := firstSchemeAdopted.addMonths 24

/-- Art. 67(1), (4): the n-th evaluation of ENISA and Title III (n = 0 is due by
    28 June 2024, then every five years). -/
def evaluationDue (n : Nat) : Date := (⟨2024, 6, 28⟩ : Date).addMonths (60 * n)

/-! ## Complaints, remedies and penalties (Arts. 63, 64, 65) -/

/-- Art. 63(1), 58(7)(f): the body with which a complaint is lodged. -/
inductive ComplaintBody where
  /-- Art. 63(1): the issuer of the certificate. -/
  | issuer
  /-- Art. 63(1), 58(7)(f): the relevant national cybersecurity certification authority. -/
  | ncca
  deriving DecidableEq, Repr

/-- Art. 63(1): complaints go to the issuer, except for a certificate issued by a CAB under
    Art. 56(6), which go to the NCCA; Art. 58(7)(f): the NCCA handles complaints on EU
    statements of conformity. -/
def complaintBody : Attestation → ComplaintBody
  | .certificate .high (.cab _) => .ncca
  | .certificate _ _ => .issuer
  | .statement => .ncca

/-- Art. 63(1): a CAB's "basic" or "substantial" certificate is complained of to the CAB. -/
theorem cab_lower_complaint_to_issuer (l : Assurance) (p : Bool) (hl : l ≠ .high) :
    complaintBody (.certificate l (.cab p)) = .issuer := by
  cases l <;> simp_all [complaintBody]

/-- Art. 64(1): what a judicial remedy may be directed against. -/
inductive Grievance where
  /-- Art. 64(1)(a): a decision, including on improper issuing, failure to issue or recognition. -/
  | decision
  /-- Art. 64(1)(b): failure to act on a complaint. -/
  | failureToAct
  deriving DecidableEq, Repr

/-- Art. 64(1): a judicial remedy is available, notwithstanding any administrative or other
    non-judicial remedies (`otherRemedyPending` does not matter). -/
def judicialRemedy (_g : Grievance) (_otherRemedyPending : Bool) : Bool := true

/-- Art. 64(1): the remedy does not depend on exhausting other remedies. -/
theorem remedy_notwithstanding (g : Grievance) (b : Bool) : judicialRemedy g b = true := rfl

/-- Art. 64(2): proceedings are brought before the courts of the Member State where the
    authority or body is located. -/
def remedyCourts (bodyMemberState : String) : String := bodyMemberState

/-- Art. 65: national rules on penalties. -/
structure Penalties where
  /-- Effective, proportionate and dissuasive. -/
  effectiveProportionateDissuasive : Bool
  /-- Cover infringements of Title III and of the schemes. -/
  coversTitleIIIAndSchemes : Bool
  /-- Notified to the Commission without delay, with later amendments. -/
  notified : Bool
  deriving DecidableEq, Repr

/-- Art. 65: the Member State's penalty rules comply. -/
def Penalties.compliant (p : Penalties) : Bool :=
  p.effectiveProportionateDissuasive && p.coversTitleIIIAndSchemes && p.notified

end EuLaw.Digital.CybersecurityAct
