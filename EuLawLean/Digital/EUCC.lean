import EuLawLean.Digital.CybersecurityAct
import EuLawLean.Institutions.AccessToDocuments

/-!
# Implementing Regulation (EU) 2024/482: the EUCC certification scheme

Commission Implementing Regulation (EU) 2024/482 of 31 January 2024 laying down rules for the
application of Regulation (EU) 2019/881 as regards the adoption of the European Common
Criteria-based cybersecurity certification scheme (EUCC), C/2024/560, OJ L, 2024/482, 7.2.2024,
ELI <http://data.europa.eu/eli/reg_impl/2024/482/oj>, CELEX 32024R0482.

## Version used

The consolidated text `02024R0482-20251229` (ELI
<http://data.europa.eu/eli/reg_impl/2024/482/2025-12-29>), read on EUR-Lex on 25 December 2026;
EUR-Lex marks the act "In force" and names this as the current consolidated version. It
incorporates M1, Implementing Regulation (EU) 2024/3144 of 18 December 2024 (OJ L, 2024/3144,
19.12.2024: CC:2022 and CEM:2022 as the standards, the transition of Art. 3(2) to (4), Art. 20a,
deletion of Arts. 17(1), 23 and 24, Art. 49(4)) and M2, Implementing Regulation (EU) 2025/2462
of 8 December 2025 (OJ L, 2025/2462, 9.12.2025: product series, minor and major changes, the
unique certificate identification of Art. 11(3)(b), publication of security targets, Art. 48(4),
new Annexes I to III and IX). Deleted provisions are not modelled.

## Checked figures and rules

* Art. 1: scope, ICT products and protection profiles submitted for certification.
* Art. 3(1): Common Criteria and Common Evaluation Methodology (CC:2022, CEM:2022); (2) until
  31 December 2027 also CC 3.1 revision 5 (ISO/IEC 15408:2008/2009, 18045:2008); (3) until the
  same date a CC:2022 certificate may claim a protection profile evaluated under CC 3.1 r5;
  (4) a CC:2022 certificate may claim a protection profile evaluated under CC 3.1 revisions 1
  to 4 only where its use is required by Implementing Regulation 2016/799, Regulation 910/2014
  or Implementing Decision 2016/650.
* Art. 4(1): only "substantial" or "high"; (2) "substantial" is AVA_VAN 1 or 2; (3) "high" is
  AVA_VAN 3, 4 or 5.
* Art. 5(1): security target defined by the applicant or claiming conformance to a certified
  protection profile covering the product category; (3) product series if the body allows it.
* Art. 6: no conformity self-assessment (Art. 53 of Regulation 2019/881).
* Art. 7(2), (4): no certificate pending the NCCA decision on an exception; (3) AVA_VAN 4 or 5
  only for a technical domain of Annex I, a protection profile of Annex II, or an exceptional
  case approved by the NCCA where inclusion in those Annexes is unlikely.
* Art. 8(7): documentation kept 5 years after expiry. Arts. 40(2), 41(2): records kept at least
  5 years after withdrawal.
* Art. 9(1)(a) to (e): conditions of issuance; (2)(a) to (f): six commitments of the applicant.
* Art. 11: mark and label; (2) placement; (3) assurance level, AVA_VAN level and the unique
  identification (scheme name, body number, year of the initial certificate, body's number);
  (4) QR code. Annex IX point 3: at least 5 mm high where physically present.
* Art. 12(2): validity at most 5 years; (3) longer only with the NCCA's prior approval.
* Art. 13(2): confirm, withdraw, withdraw and reissue with identical scope and extended
  validity, or withdraw and reissue with a different scope; (3) suspension pending remedy.
* Art. 14(1): withdrawal by the issuing body (without prejudice to Art. 58(8)(e) of Regulation
  2019/881); (2) notification of the NCCA and ENISA; (3) the holder may request it.
* Art. 17(4): a protection profile is certified only by an NCCA or public accredited body, or by
  a certification body with the NCCA's prior approval of that profile. Art. 18(2): validity up
  to the lifetime of the profile. Art. 20(2): withdrawal by the approving NCCA.
* Arts. 21 and 22: authorisation for "high" after structured interviews and at least one pilot;
  valid no longer than the accreditation; renewal without pilot; withdrawal.
* Art. 25(3): the NCCA samples annually at least 4 % of EUCC certificates.
* Art. 28(3), 29(1): remedial period set by the body, at most 30 days; Art. 28(6), 29(2):
  suspension or withdrawal if no appropriate remedy; Art. 29(3): withdrawal for continued or
  recurring infringement; Art. 28(7): vulnerabilities go to Chapter VI.
* Art. 30(1): suspension of at most 42 days from the day following the decision, without effect
  on validity; (6) extension by the NCCA, total at most 1 year.
* Arts. 33 to 36: vulnerability handling; Art. 35(5) remediable and not residual: Art. 36
  remediation and review; (6) not remediable and not residual: withdrawal; (7) residual:
  monitoring. Art. 37(2): no exploitation details to the NCCA. Art. 39: disclosure on
  withdrawal. The act sets no deadline in days for vulnerability handling: the report is sent
  "without undue delay" (Art. 35(4)) and the analysis in an appropriate timeframe (Art. 34(1)).
* Art. 42(1)(b): status in force, suspended, withdrawn or expired.
* Art. 44(3), (4): conditions of mutual recognition agreements, stricter for "high".
* Art. 45(1): peer assessment of bodies issuing "high" at least every 5 years; (3)(a) reused
  results not older than 5 years. Annex VI: types 1 to 3; team of at least two experts from
  bodies of different Member States, each with at least two years of experience.
* Art. 49(1): national schemes covered cease 12 months after entry into force; (2) processes
  initiated within 12 months may be finalised up to 24 months after entry into force; (4)
  review within two years of the initial certificate may apply the Art. 3(2) standards.
* Art. 50: entry into force on the twentieth day after publication (7 February 2024), i.e.
  27 February 2024; application from 27 February 2025; Chapter IV and Annex V from entry into
  force.
* Annex IV.1(2)(a): review request when the certificate expires within nine months; IV.2(4):
  outcome of a re-assessment; IV.3(4) to (7): minor change (no new certificate, maintenance
  report) or major change (re-evaluation); IV.4(2), (6): patch cases and steps within 5 working
  days.

## Relation to other modules

The assurance levels are `EuLaw.Digital.CRA.Assurance` as used by
`EuLaw.Digital.CybersecurityAct`; the EUCC is expressed as a `CybersecurityAct.Scheme`
(`eucc`) and checked against Art. 54 of Regulation 2019/881 (`eucc_adoptable`), which shows that
no EU statement of conformity and no "basic" certificate exist under it. Entry into force uses
`Institutions.OfficialJournal.entryIntoForce`; working days use
`Institutions.AccessToDocuments.addWorkingDays`.

## Assumptions

* The Common Criteria and the Common Evaluation Methodology are applied in matching versions,
  so a version of the standards is one value (`Standards`). A certificate applying the Art. 3(2)
  standards may claim a protection profile under CC:2022 or CC 3.1 r5, but not one under
  revisions 1 to 4 (Art. 3(4) is limited to certificates applying paragraph 1).
* "Until 31 December 2027" includes that day.
* A suspension of `k` days begins the day after the decision and ends on day `k` (Art. 30(1));
  "1 year" of total suspension is read as ending no later than the same date twelve months
  after the start (`Date.addMonths`).
* "Within 12 months from the entry into force" (Art. 49(2)) is before 27 February 2025; "not
  later than 24 months" is on or before 27 February 2026; "12 months after the entry into force"
  (Art. 49(1)) is 27 February 2025.
* "Due to expire within nine months" (Annex IV.1(2)(a)) means the expiry date is after the
  request and no later than the same date nine months later.
* A certificate valid for `m` months is in force from its issue and until the day before the
  same date `m` months later (`CybersecurityAct.certificateExpiry`).
* The entry into force of the amending acts (8 January 2025 and 29 December 2025) is taken as the
  twentieth day after publication, matching the dates of the consolidated versions; their own
  texts were not read separately.
* Qualitative findings (justified cases, consistency of reports, appropriateness of a remedy,
  likely impact of a vulnerability) are Boolean inputs.

Not modelled: the definitions of Art. 2 beyond those used, the evidence of Art. 8(2) to (6),
Art. 10 and Annexes V and VII beyond the required fields, monitoring by bodies and holders
(Arts. 26, 27) except as inputs, Art. 31 in detail, Arts. 37 and 38 cooperation, Art. 42
publication details, Art. 43, peer assessment phases and reports (Arts. 46, 47), Art. 48(1) to
(3), the lists of state-of-the-art documents and protection profiles (Annexes I to III) beyond
the two technical domains, Annex V.2 and Annex VIII in detail.
-/

namespace EuLaw.Digital.EUCC

open EuLaw.Time
open EuLaw.Digital.CRA (Assurance)
open EuLaw.Digital.CybersecurityAct (Scheme Subject Element Attestation Issuer IssuerFacts)

/-! ## Timeline (Arts. 49, 50) -/

/-- Art. 50: publication in the Official Journal (OJ L, 2024/482, 7.2.2024). -/
def published : Date := ⟨2024, 2, 7⟩

/-- Art. 50, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 50: the Regulation entered into force on 27 February 2024. -/
theorem inForce_eq : inForce = ⟨2024, 2, 27⟩ := by decide

/-- Art. 50, second paragraph: the Regulation applies from 27 February 2025. -/
def applicationDate : Date := ⟨2025, 2, 27⟩

/-- Art. 50, second paragraph: application starts twelve months after entry into force. -/
theorem application_twelve_months : applicationDate = inForce.addMonths 12 := by
  rw [inForce_eq]; decide

/-- Art. 50, third paragraph: Chapter IV (Arts. 20a to 22) and Annex V apply from entry into
    force; every other provision from 27 February 2025. -/
def appliesFrom (provision : String) : Date :=
  if provision ∈ ["20a", "21", "22", "Annex V"] then inForce else applicationDate

/-- Art. 50: whether `provision` applies on day `d`. -/
def applies (provision : String) (d : Date) : Bool := decide (appliesFrom provision ≤ d)

/-- Art. 50: the authorisation rules of Chapter IV applied a year before the rest. -/
theorem chapterIV_first : appliesFrom "21" < appliesFrom "4" := by decide

/-- M1, Implementing Regulation 2024/3144: publication (OJ L, 2024/3144, 19.12.2024). -/
def m1Published : Date := ⟨2024, 12, 19⟩

/-- M2, Implementing Regulation 2025/2462: publication (OJ L, 2025/2462, 9.12.2025). -/
def m2Published : Date := ⟨2025, 12, 9⟩

/-- Entry into force of M1 (see Assumptions): the date of consolidated version
    02024R0482-20250108. -/
def m1InForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce m1Published none

/-- Entry into force of M2 (see Assumptions): the date of the version used, 29 December 2025. -/
def m2InForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce m2Published none

/-- The twentieth-day rule gives exactly the dates of the two later consolidated versions. -/
theorem amendments_in_force : m1InForce = ⟨2025, 1, 8⟩ ∧ m2InForce = ⟨2025, 12, 29⟩ := by
  decide

/-- Art. 49(1): national schemes covered by the EUCC cease to produce effects 12 months after
    the entry into force. -/
def nationalSchemesCease : Date := inForce.addMonths 12

/-- Art. 49(1), 50: national schemes cease on the day the EUCC starts to apply. -/
theorem nationalSchemes_cease_at_application : nationalSchemesCease = applicationDate := by
  unfold nationalSchemesCease; rw [inForce_eq]; decide

/-- Art. 49(1): a covered national scheme still produces effects on day `d`. -/
def nationalSchemeEffective (covered : Bool) (d : Date) : Bool :=
  !covered || decide (d < nationalSchemesCease)

/-- Art. 49(2): a national certification process initiated within 12 months of entry into
    force and finalised at the latest 24 months after it may still lead to a national
    certificate. -/
def nationalProcessAllowed (initiated finalised : Date) : Bool :=
  decide (initiated < inForce.addMonths 12) && decide (finalised ≤ inForce.addMonths 24)
    && decide (initiated ≤ finalised)

/-- Art. 49(2): the last day for finalising such a process is 27 February 2026. -/
theorem nationalProcess_last_day : inForce.addMonths 24 = ⟨2026, 2, 27⟩ := by
  rw [inForce_eq]; decide

/-! ## Evaluation standards (Arts. 3, 49(4)) -/

/-- Art. 3: the versions of the Common Criteria and Common Evaluation Methodology. -/
inductive Standards where
  /-- Art. 3(1), Art. 2(1), (2): CC:2022 and CEM:2022 (ISO/IEC 15408:2022, 18045:2022). -/
  | cc2022
  /-- Art. 3(2): CC and CEM version 3.1 revision 5 (ISO/IEC 15408:2008/2009, 18045:2008). -/
  | cc31r5
  /-- Art. 3(4): CC and CEM version 3.1 revisions 1 to 4 (protection profiles only). -/
  | cc31r1to4
  deriving DecidableEq, Repr

/-- Art. 3(2), (3): last day of the transition to CC:2022, 31 December 2027. -/
def transitionEnd : Date := ⟨2027, 12, 31⟩

/-- Facts on the standards used for a certificate. -/
structure StandardsUse where
  /-- Art. 3(1), (2): standards applied to the evaluation of the product. -/
  product : Standards
  /-- Art. 3(3), (4): standards of the protection profile claimed, if any. -/
  profile : Option Standards := none
  /-- Art. 3(4): use of that profile is required by Implementing Regulation 2016/799,
      Regulation 910/2014 or Implementing Decision 2016/650. -/
  profileRequiredByUnionLaw : Bool := false
  /-- Art. 49(4): review of a national certificate within two years of the initial one. -/
  nationalReviewWithinTwoYears : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) to (4), 49(4): the certificate may be issued on day `issue` with these
    standards (see Assumptions). -/
def standardsAllowed (u : StandardsUse) (issue : Date) : Bool :=
  let transition := decide (issue ≤ transitionEnd) || u.nationalReviewWithinTwoYears
  match u.product, u.profile with
  | .cc2022, none => true
  | .cc2022, some .cc2022 => true
  | .cc2022, some .cc31r5 => transition
  | .cc2022, some .cc31r1to4 => u.profileRequiredByUnionLaw
  | .cc31r5, none => transition
  | .cc31r5, some .cc2022 => transition
  | .cc31r5, some .cc31r5 => transition
  | .cc31r5, some .cc31r1to4 => false
  | .cc31r1to4, _ => false

/-- Art. 3(1): a CC:2022 evaluation without a protection profile is always allowed. -/
theorem cc2022_always (d : Date) :
    standardsAllowed ⟨.cc2022, none, false, false⟩ d = true := rfl

/-- Art. 3(2): after 31 December 2027, CC 3.1 r5 is no longer allowed for a product, unless
    Art. 49(4) applies. -/
theorem cc31r5_ends {u : StandardsUse} {d : Date} (hp : u.product = .cc31r5)
    (hd : transitionEnd < d) (hn : u.nationalReviewWithinTwoYears = false) :
    standardsAllowed u d = false := by
  have h : decide (d ≤ transitionEnd) = false := by
    simp only [decide_eq_false_iff_not]
    exact fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h')
  unfold standardsAllowed
  rw [hp]
  cases hpr : u.profile with
  | none => simp [h, hn]
  | some s => cases s <;> simp [h, hn]

/-- Art. 3(4): a profile under CC 3.1 revisions 1 to 4 is accepted only where Union law
    requires its use. -/
theorem old_profile_needs_union_law {u : StandardsUse} {d : Date}
    (hp : u.profile = some .cc31r1to4) (h : standardsAllowed u d = true) :
    u.profileRequiredByUnionLaw = true := by
  unfold standardsAllowed at h
  rw [hp] at h
  cases hq : u.product <;> simp_all

/-- Art. 3: CC 3.1 revisions 1 to 4 never serve to evaluate a product. -/
theorem old_revisions_no_product (u : StandardsUse) (d : Date) (hp : u.product = .cc31r1to4) :
    standardsAllowed u d = false := by
  unfold standardsAllowed
  rw [hp]

/-! ## Assurance levels and AVA_VAN (Art. 4) -/

/-- Art. 2(8), 4(2), (3): the AVA_VAN levels 1 to 5 of the Common Criteria. -/
inductive AvaVan where
  /-- AVA_VAN.1. -/ | v1
  /-- AVA_VAN.2. -/ | v2
  /-- AVA_VAN.3. -/ | v3
  /-- AVA_VAN.4. -/ | v4
  /-- AVA_VAN.5. -/ | v5
  deriving DecidableEq, Repr

/-- Art. 2(8): the number of the level. -/
def AvaVan.toNat : AvaVan → Nat
  | .v1 => 1 | .v2 => 2 | .v3 => 3 | .v4 => 4 | .v5 => 5

/-- Art. 4(2), (3): AVA_VAN 1 or 2 is "substantial"; AVA_VAN 3, 4 or 5 is "high". -/
def AvaVan.assurance (v : AvaVan) : Assurance :=
  if v.toNat ≤ 2 then .substantial else .high

/-- Art. 4(1): no EUCC certificate is at level "basic". -/
theorem never_basic (v : AvaVan) : v.assurance ≠ .basic := by
  cases v <;> decide

/-- Art. 4(2), (3): the level grows with the AVA_VAN level. -/
theorem assurance_mono (v w : AvaVan) (h : v.toNat ≤ w.toNat) :
    v.assurance.rank ≤ w.assurance.rank := by
  cases v <;> cases w <;> simp_all [AvaVan.toNat, AvaVan.assurance, Assurance.rank]

/-- Art. 4(3): level "high" means AVA_VAN 3 or more. -/
theorem high_iff (v : AvaVan) : v.assurance = .high ↔ 3 ≤ v.toNat := by
  cases v <;> decide

/-- Art. 4(1): the assurance levels of the EUCC. -/
def levels : List Assurance := [.substantial, .high]

/-- Art. 4(1) to (3): a certificate states level `l` and AVA_VAN `v` consistently. -/
def levelConsistent (l : Assurance) (v : AvaVan) : Bool := decide (v.assurance = l)

/-! ## The EUCC as a scheme under Regulation 2019/881 (Arts. 1, 4, 6, 11, 12, 21, 45) -/

/-- Art. 1, 4, 6, 11, 12(2), 21, 22, 45: the EUCC as a European cybersecurity certification
    scheme. Protection profiles are ICT processes (Art. 2(5)). The 60-month maximum is the
    Art. 12(2) cap, subject to the NCCA derogation of Art. 12(3). -/
def eucc : Scheme where
  subjects := [.product, .process]
  levels := levels
  selfAssessment := false
  specificCABRequirements := true
  marks := true
  peerAssessmentHigh := true
  otherApplicable := [.applicantInformation, .issuanceConditions, .recordRetention]
  maxValidityMonths := 60
  elements :=
    [.subjectMatter, .purpose, .standards, .assuranceLevels, .selfAssessmentIndication,
     .cabRequirements, .evaluationCriteria, .applicantInformation, .marksConditions,
     .monitoringRules, .issuanceConditions, .nonComplianceConsequences, .vulnerabilityHandling,
     .recordRetention, .overlappingSchemes, .certificateFormat, .availabilityPeriod,
     .maxValidity, .disclosurePolicy, .mutualRecognition, .peerAssessment,
     .supplementaryInfoFormat]

/-- Regulation 2019/881 Art. 49(7), 54: the EUCC contains every element Art. 54 requires and is
    internally consistent. -/
theorem eucc_adoptable : eucc.adoptable = true := by decide

/-- Art. 6: under the EUCC, no EU statement of conformity can be issued. -/
theorem no_statement (f : IssuerFacts) : Attestation.statement.valid eucc f = false := by
  simp [Attestation.valid, eucc, CybersecurityAct.selfAssessmentPermitted]

/-- Art. 4(1): nobody issues a "basic" certificate under the EUCC. -/
theorem no_basic_certificate (i : Issuer) (f : IssuerFacts) :
    CybersecurityAct.mayIssueCertificate eucc .basic i f = false := by
  simp [CybersecurityAct.mayIssueCertificate, eucc, levels]

/-! ## Evaluation of products at AVA_VAN 4 or 5 (Art. 7) -/

/-- Annex I point 1: technical domains supporting AVA_VAN 4 or 5. -/
inductive TechnicalDomain where
  /-- Annex I point 1(a): smart cards and similar devices. -/
  | smartCards
  /-- Annex I point 1(b): hardware devices with security boxes. -/
  | hardwareSecurityBoxes
  deriving DecidableEq, Repr

/-- Art. 7(2) to (4): facts on the evaluation route of a product. -/
structure EvaluationRoute where
  /-- Art. 7(3)(a): the technical domain of Annex I covering the product, if any. -/
  domain : Option TechnicalDomain := none
  /-- Art. 7(3)(b): covered by a certified Annex II profile including AVA_VAN 4 or 5. -/
  annexIIProfile : Bool := false
  /-- Art. 7(3)(c): inclusion in Annex I or II is unlikely in the foreseeable future. -/
  inclusionUnlikely : Bool := false
  /-- Art. 7(4): the NCCA approved the exceptional certification and its methodology. -/
  nccaApprovedException : Bool := false
  /-- Art. 7(2), (4): an exception request is pending before the NCCA. -/
  pendingNccaDecision : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(3), (4): certification at AVA_VAN `v` is possible on this route. -/
def avaVanPermitted (v : AvaVan) (r : EvaluationRoute) : Bool :=
  decide (v.toNat ≤ 3) || r.domain.isSome || r.annexIIProfile
    || (r.inclusionUnlikely && r.nccaApprovedException)

/-- Art. 7(3)(c), (4): outside the Annexes, AVA_VAN 4 or 5 needs the NCCA's approval. -/
theorem high_van_needs_basis {v : AvaVan} {r : EvaluationRoute} (hv : 4 ≤ v.toNat)
    (hd : r.domain = none) (hp : r.annexIIProfile = false) (h : avaVanPermitted v r = true) :
    r.nccaApprovedException = true := by
  have : decide (v.toNat ≤ 3) = false := by simp; omega
  unfold avaVanPermitted at h
  rw [this, hd, hp] at h
  cases hu : r.inclusionUnlikely <;> cases ha : r.nccaApprovedException <;> simp_all

/-- Art. 7(3): up to AVA_VAN 3 no special route is needed. -/
theorem low_van_free (v : AvaVan) (hv : v.toNat ≤ 3) (r : EvaluationRoute) :
    avaVanPermitted v r = true := by
  simp [avaVanPermitted, hv]

/-! ## Issuance of a certificate for an ICT product (Arts. 5, 9, 21, 22) -/

/-- Art. 9(2)(a) to (f): the commitments of the applicant. -/
inductive Commitment where
  /-- (a) complete and correct information, including an English security target. -/
  | information
  /-- (b) no promotion as certified before issuance. -/
  | noEarlyPromotion
  /-- (c) promotion only within the certified scope. -/
  | scopeOnly
  /-- (d) stop promotion on suspension, withdrawal or expiry. -/
  | stopPromotion
  /-- (e) products sold are identical to the certified product. -/
  | identicalProducts
  /-- (f) rules of use of the mark and label (Art. 11). -/
  | markRules
  deriving DecidableEq, Repr

/-- Art. 9(2): the six commitments. -/
def commitments : List Commitment :=
  [.information, .noEarlyPromotion, .scopeOnly, .stopPromotion, .identicalProducts, .markRules]

/-- Art. 9(2): six distinct commitments. -/
theorem commitments_count : commitments.length = 6 ∧ commitments.Nodup := by decide

/-- Art. 5(1): the security target against which a product is certified. -/
inductive Basis where
  /-- Art. 5(1)(a): security target defined by the applicant. -/
  | applicantTarget
  /-- Art. 5(1)(b): conformance to a protection profile; `certified` and whether the product
      falls in the category the profile covers. -/
  | profile (certified inCategory : Bool)
  deriving DecidableEq, Repr

/-- Art. 5(1)(b), 5(2): the basis is admissible. -/
def Basis.admissible : Basis → Bool
  | .applicantTarget => true
  | .profile c k => c && k

/-- Arts. 5, 7, 9, 21, 22: facts on an application for a product certificate. -/
structure Application where
  /-- Art. 5(1): basis of certification. -/
  basis : Basis := .applicantTarget
  /-- Art. 5(3): the application covers a product series. -/
  productSeries : Bool := false
  /-- Art. 5(3): the certification body allows product series certification. -/
  seriesAllowed : Bool := false
  /-- Art. 4: AVA_VAN level evaluated. -/
  avaVan : AvaVan
  /-- Art. 7(2) to (4): the evaluation route. -/
  route : EvaluationRoute := {}
  /-- Art. 3: the standards used. -/
  standards : StandardsUse := ⟨.cc2022, none, false, false⟩
  /-- Art. 9(1)(a): product category within the accreditation of the body and the ITSEF. -/
  withinAccreditation : Bool
  /-- Art. 9(1)(b): signed statement covering the commitments listed. -/
  committed : List Commitment
  /-- Art. 9(1)(c): the ITSEF concluded the evaluation without objection. -/
  evaluationPassed : Bool
  /-- Art. 9(1)(d): the body concluded its review of the results without objection. -/
  reviewPassed : Bool
  /-- Art. 9(1)(e): reports consistent with the evidence and methods correctly applied. -/
  reportsConsistent : Bool
  /-- Art. 21(1): the certification body is authorised for "high" for this category. -/
  bodyAuthorisedHigh : Bool := false
  /-- Art. 22(1): the ITSEF is authorised for "high" for this category. -/
  itsefAuthorisedHigh : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1)(a) (authorisation where applicable), 21(1), 22(1): authorisations needed at the
    level of AVA_VAN `v`. -/
def authorised (a : Application) : Bool :=
  a.avaVan.assurance != .high || (a.bodyAuthorisedHigh && a.itsefAuthorisedHigh)

/-- Arts. 3, 5, 7, 9(1), 21, 22: the certification body shall issue the certificate on `d`. -/
def mayIssue (a : Application) (d : Date) : Bool :=
  applies "9" d && a.basis.admissible && (!a.productSeries || a.seriesAllowed)
    && avaVanPermitted a.avaVan a.route && !a.route.pendingNccaDecision
    && standardsAllowed a.standards d
    && a.withinAccreditation && commitments.all a.committed.contains
    && a.evaluationPassed && a.reviewPassed && a.reportsConsistent && authorised a

/-- Art. 9(1)(b), (2): a certificate requires every commitment. -/
theorem issue_needs_commitments {a : Application} {d : Date} (h : mayIssue a d = true) :
    commitments.all a.committed.contains = true := by
  unfold mayIssue at h
  revert h
  cases commitments.all a.committed.contains <;> simp

/-- Art. 21(1), 22(1): a "high" certificate requires an authorised body and an authorised
    ITSEF. -/
theorem high_needs_authorisation {a : Application} {d : Date} (h : mayIssue a d = true)
    (hh : a.avaVan.assurance = .high) :
    a.bodyAuthorisedHigh = true ∧ a.itsefAuthorisedHigh = true := by
  have ha : authorised a = true := by
    unfold mayIssue at h
    revert h
    cases authorised a <;> simp
  unfold authorised at ha
  rw [hh] at ha
  cases hb : a.bodyAuthorisedHigh <;> cases hi : a.itsefAuthorisedHigh <;> simp_all

/-- Art. 7(2), (4): no certificate while an exception is pending before the NCCA. -/
theorem pending_blocks {a : Application} {d : Date} (hp : a.route.pendingNccaDecision = true) :
    mayIssue a d = false := by
  simp [mayIssue, hp]

/-- Art. 50: no EUCC certificate before 27 February 2025. -/
theorem none_before_application {a : Application} {d : Date} (hd : d < applicationDate) :
    mayIssue a d = false := by
  have : applies "9" d = false := by
    have h9 : appliesFrom "9" = applicationDate := by decide
    simp only [applies, h9, decide_eq_false_iff_not]
    exact fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hd h)
  simp [mayIssue, this]

/-- Art. 4, 9: the level of an issued product certificate, from its AVA_VAN level. -/
def Application.level (a : Application) : Assurance := a.avaVan.assurance

/-! ## Validity (Arts. 12, 18) and status (Arts. 30, 42) -/

/-- Art. 12(2): maximum validity of a product certificate, 5 years. -/
def maxValidityMonths : Nat := 60

/-- Art. 12(2), (3): the validity set by the body is lawful (beyond 5 years only with the
    NCCA's prior approval). -/
def validityLawful (months : Nat) (nccaApproval : Bool) : Bool :=
  decide (months ≤ maxValidityMonths) || nccaApproval

/-- Art. 12(2): the scheme cap equals the cap given to Regulation 2019/881 Art. 54(1)(r). -/
theorem cap_matches_scheme : eucc.maxValidityMonths = maxValidityMonths := rfl

/-- Art. 12(2), (3): without approval, more than 5 years is unlawful. -/
theorem over_five_years_needs_approval {m : Nat} (hm : 60 < m) :
    validityLawful m false = false := by
  simp only [validityLawful, maxValidityMonths, Bool.or_false]
  exact decide_eq_false (by omega)

/-- Art. 18(2): a protection profile certificate may run up to the profile's lifetime. -/
def profileValidityLawful (expiry lifetimeEnd : Date) : Bool := decide (expiry ≤ lifetimeEnd)

/-- Art. 12, 30(1), 42(1)(b): the status of a certificate. -/
inductive Status where
  /-- In force. -/ | inForce
  /-- Suspended (Art. 30). -/ | suspended
  /-- Withdrawn (Arts. 14, 20). -/ | withdrawn
  /-- Expired (Art. 12). -/ | expired
  deriving DecidableEq, Repr

/-- Art. 30(1): first day of a suspension decided on `decision`. -/
def suspensionStart (decision : Date) : Date := decision.addDays 1

/-- Art. 30(1): last day of a suspension of `days` days decided on `decision`. -/
def suspensionLastDay (decision : Date) (days : Nat) : Date := decision.addDays days

/-- Art. 30(1), (6): a suspension of `days` days is lawful: at most 42 days, or with an NCCA
    extension in duly justified cases a total of at most 1 year. -/
def suspensionLawful (decision : Date) (days : Nat) (nccaExtension : Bool) : Bool :=
  decide (1 ≤ days) &&
  (decide (days ≤ 42) ||
    (nccaExtension &&
      decide (suspensionLastDay decision days < (suspensionStart decision).addMonths 12)))

/-- Art. 30(1): without extension, more than 42 days is unlawful. -/
theorem suspension_cap {d : Date} {k : Nat} (hk : 42 < k) : suspensionLawful d k false = false := by
  simp [suspensionLawful]; omega

/-- Facts on the life of a certificate. -/
structure Certificate where
  /-- Art. 10, Annex VII point (c)(10): date of issuance. -/
  issued : Date
  /-- Art. 12(1), Annex VII point (c)(11): validity in months. -/
  months : Nat
  /-- Art. 30(1): suspension decision date and length in days, if any. -/
  suspension : Option (Date × Nat) := none
  /-- Arts. 14, 20: withdrawal date, if any. -/
  withdrawn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 12: first day on which the certificate is no longer valid. -/
def Certificate.expiry (c : Certificate) : Date :=
  CybersecurityAct.certificateExpiry c.issued c.months

/-- Art. 30(1): the certificate is suspended on `d`. -/
def Certificate.suspendedOn (c : Certificate) (d : Date) : Bool :=
  match c.suspension with
  | none => false
  | some (dec, k) => decide (suspensionStart dec ≤ d) && decide (d ≤ suspensionLastDay dec k)

/-- Arts. 12, 14, 30, 42(1)(b): status on day `d` (on or after issuance). Withdrawal prevails,
    then expiry, then suspension: a suspension does not affect validity (Art. 30(1)). -/
def Certificate.status (c : Certificate) (d : Date) : Status :=
  match c.withdrawn with
  | some w => if w ≤ d then .withdrawn else
      if c.expiry ≤ d then .expired else if c.suspendedOn d then .suspended else .inForce
  | none => if c.expiry ≤ d then .expired else if c.suspendedOn d then .suspended else .inForce

/-- Art. 30(1): a suspension never changes the expiry date. -/
theorem suspension_keeps_expiry (c : Certificate) (s : Option (Date × Nat)) :
    ({ c with suspension := s } : Certificate).expiry = c.expiry := rfl

/-- Art. 9(2)(b) to (d): the product may be promoted as certified on `d` only while the
    certificate is in force. -/
def mayPromote (c : Certificate) (d : Date) : Bool :=
  decide (c.issued ≤ d) && c.status d == .inForce

/-- Art. 9(2)(d): no promotion during a suspension. -/
theorem no_promotion_suspended {c : Certificate} {d : Date} (h : c.status d = .suspended) :
    mayPromote c d = false := by
  simp [mayPromote, h]

/-! ## Review, re-assessment and changes (Art. 13, 19, Annex IV) -/

/-- Art. 13(2), 19(2): outcome of a review. -/
inductive ReviewOutcome where
  /-- (a) confirm the certificate. -/
  | confirm
  /-- (b) withdraw the certificate. -/
  | withdraw
  /-- (c) withdraw and issue a new certificate, identical scope, extended validity. -/
  | reissueExtended
  /-- (d) withdraw and issue a new certificate with a different scope. -/
  | reissueNewScope
  deriving DecidableEq, Repr

/-- Art. 13(2)(b) to (d): the existing certificate is withdrawn. -/
def ReviewOutcome.withdrawsOld : ReviewOutcome → Bool
  | .confirm => false
  | _ => true

/-- Art. 13(2): a certificate covers the product after the review. -/
def ReviewOutcome.coverRemains : ReviewOutcome → Bool
  | .withdraw => false
  | _ => true

/-- Annex IV.2(4): outcomes allowed after a re-assessment, by success. -/
def reassessmentOutcomes (successful : Bool) : List ReviewOutcome :=
  if successful then [.confirm, .reissueExtended] else [.withdraw, .reissueNewScope]

/-- Annex IV.2(4): a successful re-assessment keeps the scope and never ends coverage. -/
theorem successful_keeps_cover (o : ReviewOutcome) (h : o ∈ reassessmentOutcomes true) :
    o.coverRemains = true := by
  simp [reassessmentOutcomes] at h
  rcases h with rfl | rfl <;> rfl

/-- Annex IV.2(4): an unsuccessful re-assessment always withdraws the certificate. -/
theorem failed_withdraws (o : ReviewOutcome) (h : o ∈ reassessmentOutcomes false) :
    o.withdrawsOld = true := by
  simp [reassessmentOutcomes] at h
  rcases h with rfl | rfl <;> rfl

/-- Annex IV.1(2)(a): the holder may request a review because the certificate expires within
    nine months (see Assumptions). -/
def renewalReviewOpen (c : Certificate) (d : Date) : Bool :=
  decide (d < c.expiry) && decide (c.expiry ≤ d.addMonths 9)

/-- Annex IV.3(4): scale of a change (Art. 2(17), (18)). -/
inductive ChangeScale where
  /-- Art. 2(17): no adverse impact on the assurance. -/ | minor
  /-- Art. 2(18): may adversely impact the assurance. -/ | major
  deriving DecidableEq, Repr

/-- Annex IV.3(5), (7), (8): a minor change keeps the certificate with a maintenance report; a
    major change needs a re-evaluation and, where applicable, a new certificate. -/
def ChangeScale.needsReevaluation : ChangeScale → Bool
  | .minor => false
  | .major => true

/-- Annex IV.3(5): the review outcome for a minor change is confirmation. -/
def ChangeScale.minorOutcome : ReviewOutcome := .confirm

/-- Annex IV.4(2): the cases in which a patch mechanism may be part of the certification. -/
inductive PatchCase where
  /-- (a) affected functionalities outside the target of evaluation. -/
  | outsideTarget
  /-- (b) a predetermined minor change. -/
  | predeterminedMinor
  /-- (c) a confirmed vulnerability with critical effects. -/
  | criticalVulnerability
  deriving DecidableEq, Repr

/-- Annex IV.4(6): working days within which the holder acts after applying the patch. -/
def patchStepWorkingDays : Nat := 5

/-- Annex IV.4(6): day number by which the holder reports or submits a patch applied on
    `applied`, `hol` being the public holidays. -/
def patchStepDeadline (hol : List Date) (applied : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol applied.toDays patchStepWorkingDays

/-- Annex IV.4(6): five working days are at least five calendar days. -/
theorem patchStep_at_least_five (hol : List Date) (a : Date) :
    a.toDays + 5 ≤ patchStepDeadline hol a :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ _

/-- Annex IV.4(6)(a) to (c): to whom the patch goes. -/
def PatchCase.recipient : PatchCase → String
  | .outsideTarget => "certification body (report)"
  | .predeterminedMinor => "ITSEF (review)"
  | .criticalVulnerability => "ITSEF (re-evaluation)"

/-- Annex IV.4(6)(a): a patch outside the target of evaluation does not change the
    certificate; (b) a minor patch leads to a new version of the certificate; (c) a critical
    patch is re-evaluated. -/
def PatchCase.certificateChanges : PatchCase → Bool
  | .outsideTarget => false
  | _ => true

/-! ## Withdrawal (Arts. 14, 20) and protection profiles (Art. 17) -/

/-- Art. 17(4): who certifies a protection profile. -/
inductive ProfileCertifier where
  /-- (a) an NCCA or another public body accredited as certification body. -/
  | publicBody
  /-- (b) a certification body; `approved` by the NCCA for this profile. -/
  | body (approved : Bool)
  deriving DecidableEq, Repr

/-- Art. 17(4): the profile may be certified. -/
def ProfileCertifier.may : ProfileCertifier → Bool
  | .publicBody => true
  | .body a => a

/-- Who withdraws a certificate. -/
inductive Withdrawer where
  /-- Art. 14(1), 20(1): the issuing certification body. -/ | issuingBody
  /-- Art. 20(2): the NCCA that approved the profile certificate. -/ | approvingNcca
  deriving DecidableEq, Repr

/-- Art. 14(1), 20(1), (2): who withdraws, for a product (`none`) or a profile certified by
    `c`. Art. 58(8)(e) of Regulation 2019/881 is reserved. -/
def withdrawer : Option ProfileCertifier → Withdrawer
  | some (.body true) => .approvingNcca
  | _ => .issuingBody

/-- Art. 14(2): who is notified of a withdrawal by the certification body. -/
def withdrawalNotified : List String := ["NCCA", "ENISA"]

/-! ## Mark and label (Art. 11, Annex IX) -/

/-- Art. 11(2): where the mark and label appear. -/
inductive Placement where
  /-- On the product. -/ | product
  /-- On its data plate. -/ | dataPlate
  /-- On the packaging and accompanying documents. -/ | packagingAndDocuments
  /-- In the accompanying documentation of software. -/ | softwareDocumentation
  /-- On a website giving easy and direct access to that documentation. -/ | website
  deriving DecidableEq, Repr

/-- Art. 11(2): the placement is lawful given the nature of the product. -/
def placementLawful (software productPossible : Bool) : Placement → Bool
  | .product | .dataPlate => !software && productPossible
  | .packagingAndDocuments => !software && !productPossible
  | .softwareDocumentation | .website => software

/-- Art. 11(3), (4), Annex IX: the content of a mark and label. -/
structure Label where
  /-- Art. 11(3)(a): assurance level shown. -/
  level : Assurance
  /-- Art. 11(3)(a): AVA_VAN level shown. -/
  avaVan : AvaVan
  /-- Art. 11(3)(b)(1): name of the scheme. -/
  scheme : String
  /-- Art. 11(3)(b)(2): body number under Art. 3 of Implementing Regulation 2024/3143. -/
  bodyNumber : Nat
  /-- Art. 11(3)(b)(3): year of issuance of the initial certificate. -/
  initialYear : Nat
  /-- Art. 11(3)(b)(4): identification number assigned by the body. -/
  certificateNumber : Nat
  /-- Art. 11(4): accompanied by a QR code linking to the required website. -/
  qrCode : Bool
  /-- Annex IX point 3: height in tenths of a millimetre, if physically present. -/
  heightTenthsMm : Option Nat
  deriving DecidableEq, Repr

/-- Art. 11(3), (4), Annex IX point 3: the label is lawful for a certificate at AVA_VAN `v`
    first issued in `year`. -/
def Label.lawful (l : Label) (v : AvaVan) (year : Nat) : Bool :=
  l.avaVan == v && levelConsistent l.level v && l.scheme == "EUCC" && l.initialYear == year
    && l.qrCode && (match l.heightTenthsMm with | none => true | some h => decide (50 ≤ h))

/-- Art. 4, 11(3)(a): a lawful label never shows level "high" for AVA_VAN 1 or 2. -/
theorem label_level {l : Label} {v : AvaVan} {y : Nat} (h : l.lawful v y = true)
    (hv : v.toNat ≤ 2) : l.level = .substantial := by
  unfold Label.lawful levelConsistent at h
  have hl : v.assurance = l.level := by
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1.1.1.1.2
  rw [← hl]
  simp [AvaVan.assurance, hv]

/-! ## Non-conformity, non-compliance and suspension (Arts. 28 to 30) -/

/-- Art. 28(3), 29(1): maximum remedial period, 30 days. -/
def maxRemedyDays : Nat := 30

/-- Art. 28(3), 29(1): the period set by the certification body is lawful. -/
def remedyPeriodLawful (days : Nat) : Bool := decide (days ≤ maxRemedyDays)

/-- Art. 28(3), 29(1): last day of the remedial period set on `notified`. -/
def remedyDeadline (notified : Date) (days : Nat) : Date := notified.addDays days

/-- Art. 28(3): a lawful deadline is never more than 30 days after the notification. -/
theorem remedyDeadline_le (n : Date) {k : Nat} (h : remedyPeriodLawful k = true) :
    remedyDeadline n k ≤ n.addDays 30 :=
  Date.addDays_mono n (by simpa [remedyPeriodLawful, maxRemedyDays] using (of_decide_eq_true h))

/-- Arts. 28 to 30: the possible measures. -/
inductive Measure where
  /-- Review under Arts. 13, 19 of the remedy (Art. 28(5)). -/ | review
  /-- Suspension (Art. 30). -/ | suspend
  /-- Withdrawal (Arts. 14, 20). -/ | withdraw
  deriving DecidableEq, Repr

/-- Art. 28(5), (6), 29(2), (3): measures open to the certification body once the remedial
    period has run. -/
def measuresAfterPeriod (appropriateRemedy recurring : Bool) : List Measure :=
  if recurring then [.withdraw]
  else if appropriateRemedy then [.review] else [.suspend, .withdraw]

/-- Art. 29(3): continued or recurring infringement always leads to withdrawal. -/
theorem recurring_withdraw (r : Bool) : measuresAfterPeriod r true = [.withdraw] := by
  cases r <;> rfl

/-- Art. 28(6), 29(2): without an appropriate remedy the certificate does not survive
    unaltered. -/
theorem no_remedy_sanction (rec : Bool) : Measure.review ∉ measuresAfterPeriod false rec := by
  cases rec <;> decide

/-- Art. 28(7): non-conformity procedure or Chapter VI. -/
def handledUnderChapterVI (isVulnerability : Bool) : Bool := isVulnerability

/-! ## Vulnerability management (Arts. 33 to 36, 39) -/

/-- Art. 35(5) to (7): result of the vulnerability impact analysis. -/
structure VulnerabilityFinding where
  /-- Art. 35(1): likely impact on the conformity of the product with its certificate. -/
  likelyImpact : Bool
  /-- Art. 35(5), (6): residual within the meaning of the Common Criteria. -/
  residual : Bool
  /-- Art. 35(2)(c): the vulnerability may be remedied. -/
  remediable : Bool
  deriving DecidableEq, Repr

/-- Arts. 35, 36: what follows from the analysis. -/
inductive VulnerabilityPath where
  /-- No report needed (Art. 35(1) a contrario). -/ | noReport
  /-- Art. 35(7): monitor the residual vulnerability. -/ | monitorResidual
  /-- Art. 35(5), 36: remediation proposal and review under Art. 13. -/ | remediate
  /-- Art. 35(6): withdrawal under Art. 14. -/ | withdraw
  deriving DecidableEq, Repr

/-- Art. 35(1), (5) to (7): the path. -/
def VulnerabilityFinding.path (f : VulnerabilityFinding) : VulnerabilityPath :=
  if !f.likelyImpact then .noReport
  else if f.residual then .monitorResidual
  else if f.remediable then .remediate else .withdraw

/-- Art. 35(1), (4): a report goes to the certification body or the NCCA "without undue
    delay" whenever the impact is likely. -/
def VulnerabilityFinding.reportRequired (f : VulnerabilityFinding) : Bool := f.likelyImpact

/-- Art. 35(6): only a non-residual, irremediable vulnerability with likely impact forces
    withdrawal. -/
theorem withdraw_iff (f : VulnerabilityFinding) :
    f.path = .withdraw ↔
      f.likelyImpact = true ∧ f.residual = false ∧ f.remediable = false := by
  cases h1 : f.likelyImpact <;> cases h2 : f.residual <;> cases h3 : f.remediable <;>
    simp [VulnerabilityFinding.path, h1, h2, h3]

/-- Art. 37(2): information sent to the NCCA by the body omits the means of exploitation. -/
def nccaInformationLawful (containsExploitDetails : Bool) : Bool := !containsExploitDetails

/-- Art. 39: on withdrawal the holder registers publicly known and remediated vulnerabilities
    in the European vulnerability database or another Art. 55(1)(d) repository. -/
def mustRegister (withdrawn publiclyKnown remediated : Bool) : Bool :=
  withdrawn && publiclyKnown && remediated

/-! ## Retention (Arts. 8(7), 40, 41) -/

/-- Art. 8(7): documentation kept until 5 years after expiry. -/
def documentationUntil (c : Certificate) : Date := c.expiry.addMonths 60

/-- Art. 40(2), 41(2): records kept at least until 5 years after withdrawal. -/
def recordsUntil (withdrawal : Date) : Date := withdrawal.addMonths 60

/-! ## Conformity assessment bodies (Arts. 21, 22) and supervision (Arts. 25, 45) -/

/-- Art. 21(2), 22(2): the NCCA assessment for "high". -/
structure AuthorisationAssessment where
  /-- Structured interviews held. -/
  interviews : Bool
  /-- Number of pilot certifications or evaluations reviewed. -/
  pilots : Nat
  /-- Art. 21(1), 22(1): the substantive conditions are met. -/
  requirementsMet : Bool
  /-- Art. 21(4), 22(5): renewal of an existing authorisation. -/
  renewal : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21(2), (4), 22(2), (5): the NCCA may authorise (renewals need no pilot). -/
def AuthorisationAssessment.grants (a : AuthorisationAssessment) : Bool :=
  a.requirementsMet && (a.renewal || (a.interviews && decide (1 ≤ a.pilots)))

/-- Art. 21(4), 22(5): authorisation valid no longer than the accreditation. -/
def authorisationEndLawful (authorisationEnd accreditationEnd : Date) : Bool :=
  decide (authorisationEnd ≤ accreditationEnd)

/-- Art. 25(3): the yearly sample covers at least 4 % of the EUCC certificates. -/
def samplingSufficient (sampled total : Nat) : Bool := decide (4 * total ≤ 100 * sampled)

/-- Art. 25(3): with 250 certificates, 10 must be sampled and 9 are not enough. -/
theorem sampling_250 : samplingSufficient 10 250 = true ∧ samplingSufficient 9 250 = false := by
  decide

/-- Art. 45(1): next peer assessment of a body issuing "high" due at the latest 5 years after
    the last one. -/
def nextPeerAssessmentDue (last : Date) : Date := last.addMonths 60

/-- Art. 45(3)(a): earlier results may be reused if not older than 5 years. -/
def resultsReusable (resultsDate assessment : Date) : Bool :=
  decide (assessment ≤ resultsDate.addMonths 60)

/-- Annex VI.1(1): types of peer assessment. -/
inductive PeerType where
  /-- Type 1: certification at AVA_VAN.3. -/ | type1
  /-- Type 2: a technical domain of Annex I. -/ | type2
  /-- Type 3: above AVA_VAN.3 using an Annex II or III profile. -/ | type3
  deriving DecidableEq, Repr

/-- Annex VI.2: a peer assessment team member. -/
structure Expert where
  /-- Member State of the expert's certification body. -/
  memberState : String
  /-- Years of certification experience in a certification body (VI.2(4)). -/
  years : Nat
  deriving DecidableEq, Repr

/-- Annex VI.2(1), (4): at least two experts, from bodies of different Member States, each with
    at least two years of experience. -/
def teamValid (team : List Expert) : Bool :=
  decide (2 ≤ team.length) && team.all (fun e => decide (2 ≤ e.years))
    && (team.map Expert.memberState).any (fun s => (team.map Expert.memberState).any (· != s))

/-! ## Mutual recognition (Art. 44) -/

/-- Art. 44(3), (4): conditions on a third country. -/
structure ThirdCountry where
  /-- Art. 44(3)(a): independent public authority with powers, penalties and cooperation. -/
  authority : Bool
  /-- Art. 44(3)(b): independent accreditation body. -/
  accreditation : Bool
  /-- Art. 44(3)(c): professional evaluation and certification. -/
  professional : Bool
  /-- Art. 44(3)(d): vulnerability management and disclosure. -/
  vulnerabilityHandling : Bool
  /-- Art. 44(3)(e): complaints and effective legal remedy. -/
  complaints : Bool
  /-- Art. 44(3)(f): cooperation mechanism. -/
  cooperation : Bool
  /-- Art. 44(4)(a): independent public certification authority for "high". -/
  publicHighAuthority : Bool := false
  /-- Art. 44(4)(b): joint mechanism equivalent to peer assessment. -/
  jointPeerMechanism : Bool := false
  deriving DecidableEq, Repr

/-- Art. 44(3), (4): an agreement may cover level `l`. -/
def ThirdCountry.mayCover (t : ThirdCountry) (l : Assurance) : Bool :=
  levels.contains l && t.authority && t.accreditation && t.professional
    && t.vulnerabilityHandling && t.complaints && t.cooperation
    && (l != .high || (t.publicHighAuthority && t.jointPeerMechanism))

/-- Art. 44(4): an agreement covering "high" also covers "substantial". -/
theorem high_covers_substantial {t : ThirdCountry} (h : t.mayCover .high = true) :
    t.mayCover .substantial = true := by
  simp_all [ThirdCountry.mayCover, levels]

end EuLaw.Digital.EUCC
