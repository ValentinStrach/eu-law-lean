import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 765/2008: accreditation and CE marking

Regulation (EC) No 765/2008 of the European Parliament and of the Council of 9 July 2008 setting
out the requirements for accreditation and market surveillance relating to the marketing of
products and repealing Regulation (EEC) No 339/93, OJ L 218, 13.8.2008, p. 30,
ELI <http://data.europa.eu/eli/reg/2008/765/oj>, CELEX 32008R0765. Version used: the
consolidated text 02008R0765-20210716, retrieved from CELLAR on 11 December 2026, which
includes the only amending act recorded by CELLAR, Regulation (EU) 2019/1020 on market
surveillance and compliance of products.

## What remains in force

Regulation (EU) 2019/1020 deleted, with effect from 16 July 2021, the market surveillance and
external border control parts of the Regulation. The gaps in the consolidated text are: Art. 1(2)
and (3); Art. 2 points 1, 2, 14, 15, 17, 18 and 19; the whole of Chapter III (Arts. 15 to 29);
Art. 32(1)(d) and (e). Market surveillance and border controls are now governed by Regulation
(EU) 2019/1020, which is not modelled here. What remains is the accreditation framework
(Chapter II), the general principles of the CE marking (Chapter IV, Annex II), Union financing
(Chapter V) and the final provisions.

The references to "Community" legislation and to Directive 98/34/EC (Art. 2(9), Arts. 13 and
32(2)) are read as references to Union legislation and to the codified Directive (EU) 2015/1535
(not checked in this run); this does not change the model. No pending proposal amending the
Regulation is modelled.

## Checked figures and rules

* Art. 2(3), (4), (7): manufacturer, authorised representative, economic operators.
* Art. 4(1), (2): one single national accreditation body per Member State, or recourse to the
  body of another Member State; at most one body (`appointed_unique`).
* Art. 4(5) to (8), (10): public authority activity, distinct responsibilities, not for profit,
  no conformity assessment, consultancy or interest in a conformity assessment body, membership
  of the body recognised under Art. 14.
* Art. 5(1), (4), (5): certificate on a finding of competence; restriction, suspension or
  withdrawal when no longer competent or on a serious breach; appeal also against the absence
  of a decision.
* Art. 6(3) and Art. 7: request to the home body or the recourse body; cross-border
  accreditation only in the three cases (a) to (c) of Art. 7(1); information of the home body
  only in cases (b) and (c) (Art. 7(2)); certificate issued by the requesting body when part of
  the assessment is subcontracted (Art. 7(3)).
* Art. 8: the eleven requirements on national accreditation bodies.
* Art. 9(1): corrective action when a body fails Art. 8.
* Art. 10(1), (3), (5): peer evaluation organised by the body recognised under Art. 14,
  regularly, against Art. 8.
* Art. 11: presumption of conformity with Art. 8 after successful peer evaluation, and mutual
  acceptance of certificates.
* Art. 14(1), (5), (6), Annex I: one recognised body at a time; the European cooperation for
  accreditation (EA) is the first one, provided it concluded the agreement.
* Art. 30(1) to (5): the CE marking is affixed only by the manufacturer or the authorised
  representative, only to products for which Union harmonisation legislation provides for it;
  the manufacturer takes responsibility; it is the only marking attesting conformity; misleading
  markings are prohibited and other markings may not impair it.
* Annex II(2), (3): proportions kept; at least 5 mm high unless specific legislation imposes
  specific dimensions.
* Arts. 32(2), 33, 35(1): Union financing of the activities of Art. 32(1).
* Art. 39: certificates issued before 1 January 2010 valid until expiry, no later than
  31 December 2014.
* Arts. 43, 44: repeal of Regulation 339/93 from 1 January 2010; entry into force on the
  twentieth day after publication (2 September 2008), application from 1 January 2010.
* Analisi G. Caracciolo (C-142/20, judgment of 6 May 2021, operative part point 1, read on
  CELLAR): Art. 4(1) and (5) and Art. 7(1) preclude accreditation by bodies other than the single
  national accreditation body, including bodies seated in a third State, even where they comply
  with international standards and show an equivalent qualification through mutual recognition
  arrangements.

Not modelled: the information duties (Art. 12), requests to the recognised body (Art. 13), the
resources duty (Art. 4(9)), stakeholder involvement (Art. 4(11)), the agreement with the
Commission (Art. 14(2) to (4)), the duty of Member States to ensure the correct implementation
of the CE marking regime and penalties (Arts. 30(6) and 41), the budgetary rules (Arts. 31, 34,
36, 37), guidelines (Art. 38), the report (Art. 40) and the spent amendment of Directive
2001/95/EC (Art. 42).

## Assumptions

* Qualitative findings (competence, serious breach, independence, misleading character of a
  marking) are Boolean inputs; the model checks how the Regulation combines them.
* Art. 7(1): the grounds (b) and (c) presuppose a body referred to in the first subparagraph
  (the home body or the recourse body); where there is none, only ground (a) applies.
* Art. 10(3): the Regulation says only that peer evaluation takes place "regularly"; it fixes no
  interval. The interval is a parameter (`peerEvaluationDue`). A four-year cycle is a matter of
  the recognised body's own rules, not of the Regulation, and is not checked in this run.
* Art. 5(4): only the duty to act is modelled; whether a body may restrict, suspend or withdraw
  for other reasons is left open (`measureLawful` accepts keeping the certificate only when no
  ground exists).
* Annex II(3): "specific dimensions" imposed by specific legislation are read as a minimum
  height in tenths of a millimetre, which replaces the 5 mm default.
* Art. 30(4): a marking that claims to attest conformity with the Union harmonisation legislation
  providing for the CE marking is incompatible with Art. 30(4).
* Art. 39: the certificate is valid up to and including the earlier of its expiry date and
  31 December 2014; an extension or renewal is governed by the Regulation.
-/

namespace EuLaw.InternalMarket.Accreditation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 39, 43, 44) -/

/-- Art. 44: publication in OJ L 218 of 13 August 2008. -/
def published : Date := ⟨2008, 8, 13⟩

/-- Art. 44, first paragraph: entry into force on the twentieth day after publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 44, second paragraph (and Art. 43 for the repeal of Regulation 339/93): application
    from 1 January 2010. -/
def applicationDate : Date := ⟨2010, 1, 1⟩

/-- Art. 39: latest end of validity of certificates issued before 1 January 2010. -/
def transitionalEnd : Date := ⟨2014, 12, 31⟩

/-- Deletion of Arts. 15 to 29 and the other market surveillance provisions by Regulation (EU)
    2019/1020, effective on 16 July 2021 (date of the consolidated version). -/
def marketSurveillanceDeleted : Date := ⟨2021, 7, 16⟩

/-- Art. 44: the Regulation entered into force on 2 September 2008. -/
theorem inForce_eq : inForce = ⟨2008, 9, 2⟩ := by decide

/-- Art. 44: entry into force precedes application. -/
theorem inForce_before_application : inForce < applicationDate := by decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(3) to (7): the roles in the supply chain, plus anyone else. -/
inductive Role where
  /-- Art. 2(3): manufactures or has the product designed or manufactured and markets it under
      its own name or trademark. -/
  | manufacturer
  /-- Art. 2(4): established in the Union, with a written mandate from the manufacturer. -/
  | authorisedRepresentative
  /-- Art. 2(5): places a product from a third country on the Union market. -/
  | importer
  /-- Art. 2(6): makes the product available, other than the manufacturer or importer. -/
  | distributor
  /-- Anyone else (for example a conformity assessment body or a retailer's customer). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(7): economic operators are the manufacturer, the authorised representative, the
    importer and the distributor. -/
def Role.isEconomicOperator : Role → Bool
  | .other => false
  | _ => true

/-- Art. 2(3): a person is a manufacturer when it manufactures the product or has it designed or
    manufactured, and markets it under its own name or trademark. -/
def isManufacturer (designsOrManufactures marketsUnderOwnName : Bool) : Bool :=
  designsOrManufactures && marketsUnderOwnName

/-! ## The single national accreditation body (Art. 4) -/

/-- Art. 4(5) to (8), (10): the features of a national accreditation body. -/
structure NationalBody where
  /-- Identifier of the body. -/
  id : Nat
  /-- Art. 4(5): accreditation operated as a public authority activity with formal recognition
      (or directly by the public authorities). -/
  publicAuthority : Bool := true
  /-- Art. 4(6): responsibilities clearly distinguished from other national authorities. -/
  distinctResponsibilities : Bool := true
  /-- Art. 4(7): not-for-profit basis. -/
  notForProfit : Bool := true
  /-- Art. 4(8): offers or provides activities or services that conformity assessment bodies
      provide. -/
  offersConformityAssessment : Bool := false
  /-- Art. 4(8): provides consultancy services. -/
  consultancy : Bool := false
  /-- Art. 4(8): owns shares in or has a financial or managerial interest in a conformity
      assessment body. -/
  interestInAssessmentBody : Bool := false
  /-- Art. 4(10): member of the body recognised under Art. 14. -/
  memberOfRecognisedBody : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(5) to (8), (10): the body meets the general principles. -/
def NationalBody.meetsArt4 (b : NationalBody) : Bool :=
  b.publicAuthority && b.distinctResponsibilities && b.notForProfit
    && !b.offersConformityAssessment && !b.consultancy && !b.interestInAssessmentBody
    && b.memberOfRecognisedBody

/-- Art. 4(1), (2): what a Member State has done about accreditation. -/
structure MemberStateSetup where
  /-- Art. 4(1): the bodies the Member State has appointed as national accreditation body. -/
  appointed : List NationalBody
  /-- Art. 4(2): recourse to the national accreditation body of another Member State. -/
  recourse : Bool := false
  deriving Repr

/-- Art. 4(1), (2): a Member State appoints a single national accreditation body, or none when
    it has recourse to another Member State's body (Art. 4(2)) or has decided not to establish
    one (contemplated by Art. 7(1)(a)). Two or more bodies are never allowed. -/
def MemberStateSetup.compliesArt4_1 (s : MemberStateSetup) : Bool :=
  s.appointed.length ≤ 1

/-- Art. 4(1), Art. 2(11): under a compliant setup any two appointed bodies are the same body
    (the "sole body"). -/
theorem appointed_unique (s : MemberStateSetup) (h : s.compliesArt4_1 = true)
    (a b : NationalBody) (ha : a ∈ s.appointed) (hb : b ∈ s.appointed) : a = b := by
  unfold MemberStateSetup.compliesArt4_1 at h
  match hs : s.appointed with
  | [] => rw [hs] at ha; cases ha
  | [x] =>
    rw [hs] at ha hb
    simp at ha hb
    rw [ha, hb]
  | _ :: _ :: _ => rw [hs] at h; simp at h

/-- Art. 4(1): two different appointed bodies breach the single body rule. -/
theorem two_bodies_breach (a b : NationalBody) :
    ({ appointed := [a, b] } : MemberStateSetup).compliesArt4_1 = false := by
  simp [MemberStateSetup.compliesArt4_1]

/-- Art. 4(8): a body that also offers testing or certification breaches Art. 4. -/
theorem offering_assessment_breach (b : NationalBody) (h : b.offersConformityAssessment = true) :
    b.meetsArt4 = false := by
  simp [NationalBody.meetsArt4, h]

/-- Art. 4(7): a profit-making body breaches Art. 4. -/
theorem for_profit_breach (b : NationalBody) (h : b.notForProfit = false) :
    b.meetsArt4 = false := by
  simp [NationalBody.meetsArt4, h]

/-! ## Accreditation process (Art. 5) -/

/-- Art. 5: the state of an accreditation certificate. -/
inductive CertificateStatus where
  /-- No certificate. -/
  | none
  /-- Art. 5(1): certificate issued. -/
  | issued
  /-- Art. 5(4): certificate restricted. -/
  | restricted
  /-- Art. 5(4): certificate suspended. -/
  | suspended
  /-- Art. 5(4): certificate withdrawn. -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 5(1): on request, the body evaluates competence and issues a certificate when the
    conformity assessment body is competent. -/
def evaluate (competent : Bool) : CertificateStatus :=
  if competent then .issued else .none

/-- Art. 5(4): the grounds for acting against a certificate: no longer competent, or a serious
    breach of obligations. -/
def measureRequired (noLongerCompetent seriousBreach : Bool) : Bool :=
  noLongerCompetent || seriousBreach

/-- Art. 5(4): when a ground exists, the outcome must be a restriction, suspension or withdrawal;
    keeping the certificate unchanged is lawful only when no ground exists. -/
def measureLawful (noLongerCompetent seriousBreach : Bool) (outcome : CertificateStatus) : Bool :=
  match outcome with
  | .restricted | .suspended | .withdrawn => true
  | .issued => !measureRequired noLongerCompetent seriousBreach
  | .none => false

/-- Art. 5(4): a body that keeps a certificate after a serious breach breaches Art. 5(4). -/
theorem keep_after_breach_unlawful (c : Bool) : measureLawful c true .issued = false := by
  cases c <;> rfl

/-- Art. 5(1): a certificate is issued exactly when competence is found. -/
theorem evaluate_issued_iff (c : Bool) : evaluate c = .issued ↔ c = true := by
  cases c <;> simp [evaluate]

/-- Art. 5(5): the decisions against which an appeal procedure must exist. -/
inductive Decision where
  /-- Grant of accreditation. -/
  | grant
  /-- Refusal of accreditation. -/
  | refuse
  /-- Restriction, suspension or withdrawal under Art. 5(4). -/
  | measure
  /-- Absence of a decision. -/
  | noDecision
  deriving DecidableEq, Repr

/-- Art. 5(5): appeal procedures cover accreditation decisions "or the absence thereof". -/
def appealable : Decision → Bool
  | _ => true

/-- Art. 5(5): even inaction by the national accreditation body can be appealed. -/
theorem inaction_appealable : appealable .noDecision = true := rfl

/-! ## Who may accredit (Arts. 6 and 7, C-142/20) -/

/-- Art. 7(1): the facts about the Member State in which the conformity assessment body is
    established, for the activity for which accreditation is sought. -/
structure HomeSituation where
  /-- Art. 4(1): the Member State has a national accreditation body. -/
  hasNationalBody : Bool := true
  /-- Art. 4(2): the Member State has had recourse to another Member State's body. -/
  recourse : Bool := false
  /-- Art. 7(1)(b): the first-subparagraph bodies perform accreditation for the activity. -/
  coversActivity : Bool := true
  /-- Art. 7(1)(c): those bodies have successfully undergone peer evaluation under Art. 10 for
      the activity. -/
  peerEvaluated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 7(1) first subparagraph: there is a body to which the request must normally go (the
    home body or the recourse body). -/
def HomeSituation.hasFirstBody (s : HomeSituation) : Bool :=
  s.hasNationalBody || s.recourse

/-- Art. 7(1) second subparagraph: the three cases of cross-border accreditation. -/
inductive CrossBorderGround where
  /-- Art. 7(1)(a): no national body and no recourse. -/
  | noNationalBody
  /-- Art. 7(1)(b): the activity is not covered. -/
  | activityNotCovered
  /-- Art. 7(1)(c): no successful peer evaluation for the activity. -/
  | noPeerEvaluation
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) to (c): the grounds available in a situation. -/
def grounds (s : HomeSituation) : List CrossBorderGround :=
  (if !s.hasNationalBody && !s.recourse then [.noNationalBody] else [])
    ++ (if s.hasFirstBody && !s.coversActivity then [.activityNotCovered] else [])
    ++ (if s.hasFirstBody && !s.peerEvaluated then [.noPeerEvaluation] else [])

/-- Arts. 4(1), 6(3), 7(1) and C-142/20: who a conformity assessment body asks for
    accreditation. -/
inductive Accreditor where
  /-- Art. 7(1): the national accreditation body of the Member State of establishment. -/
  | homeBody
  /-- Art. 7(1), Art. 4(2): the body to which that Member State has had recourse. -/
  | recourseBody
  /-- Art. 7(1) second subparagraph: the national accreditation body of another Member State. -/
  | otherNationalBody
  /-- C-142/20: a body seated in a third State, whatever its equivalence under mutual
      recognition arrangements. -/
  | thirdStateBody (equivalentUnderMRA : Bool)
  /-- C-142/20, Art. 4(1), (5): any other body that is not the single national accreditation
      body. -/
  | otherBody
  deriving DecidableEq, Repr

/-- Art. 7(1) and C-142/20, operative part point 1: whether a request for accreditation to that
    body is allowed. -/
def mayRequest (s : HomeSituation) : Accreditor → Bool
  | .homeBody => s.hasNationalBody
  | .recourseBody => s.recourse
  | .otherNationalBody => !(grounds s).isEmpty
  | .thirdStateBody _ => false
  | .otherBody => false

/-- Art. 7(1): cross-border accreditation by another Member State's body only in one of the
    listed cases. -/
theorem crossBorder_only_listed (s : HomeSituation)
    (h : mayRequest s .otherNationalBody = true) : ∃ g, g ∈ grounds s := by
  simp only [mayRequest] at h
  match hg : grounds s with
  | [] => rw [hg] at h; simp at h
  | g :: _ => exact ⟨g, by simp⟩

/-- Art. 7(1): where the home body exists, covers the activity and passed peer evaluation, no
    cross-border accreditation is available. -/
theorem no_crossBorder_when_home_complete (s : HomeSituation) (h1 : s.hasNationalBody = true)
    (h2 : s.coversActivity = true) (h3 : s.peerEvaluated = true) :
    mayRequest s .otherNationalBody = false := by
  simp [mayRequest, grounds, HomeSituation.hasFirstBody, h1, h2, h3]

/-- C-142/20, operative part point 1: a body seated in a third State may never accredit, even if
    equivalent under a mutual recognition arrangement. -/
theorem thirdState_never (s : HomeSituation) (e : Bool) :
    mayRequest s (.thirdStateBody e) = false := rfl

/-- Art. 7(2): the home body must be informed only in cases (b) and (c). -/
def mustInformHomeBody : CrossBorderGround → Bool
  | .noNationalBody => false
  | .activityNotCovered | .noPeerEvaluation => true

/-- Art. 7(2): counterexample to "every cross-border request is reported to the home body": in
    case (a) there is no home body to inform. -/
theorem noNationalBody_not_informed : mustInformHomeBody .noNationalBody = false := rfl

/-- Art. 7(3): when a body subcontracts part of the assessment to another national accreditation
    body, the certificate is issued by the requesting body. -/
def certificateIssuer (requestingBody _performingBody : Nat) : Nat := requestingBody

/-- Art. 7(3): the issuer does not depend on who performed part of the assessment. -/
theorem issuer_is_requesting (r p q : Nat) : certificateIssuer r p = certificateIssuer r q := rfl

/-- Art. 6(3): a national accreditation body may operate in another Member State only at the
    request of a conformity assessment body in the circumstances of Art. 7(1), or when asked by
    that State's national accreditation body under Art. 7(3). -/
def mayOperateAcrossBorder (s : HomeSituation) (askedUnderArt7_3 : Bool) : Bool :=
  mayRequest s .otherNationalBody || askedUnderArt7_3

/-! ## Requirements, compliance and peer evaluation (Arts. 8 to 11) -/

/-- Art. 8 points 1 to 11: the requirements on a national accreditation body. -/
structure Art8 where
  /-- Art. 8 point 1: independence and no conflicts of interest. -/
  independent : Bool := true
  /-- Art. 8 point 2: objectivity and impartiality. -/
  impartial : Bool := true
  /-- Art. 8 point 3: decisions by persons other than the assessors. -/
  separateDecision : Bool := true
  /-- Art. 8 point 4: confidentiality. -/
  confidentiality : Bool := true
  /-- Art. 8 point 5: activities for which it is competent identified. -/
  scopeIdentified : Bool := true
  /-- Art. 8 point 6: management procedures and internal controls. -/
  internalControls : Bool := true
  /-- Art. 8 point 7: sufficient competent personnel. -/
  sufficientPersonnel : Bool := true
  /-- Art. 8 point 8: duties of personnel documented. -/
  dutiesDocumented : Bool := true
  /-- Art. 8 point 9: monitoring of personnel performance and competence. -/
  personnelMonitored : Bool := true
  /-- Art. 8 point 10: proportionate conformity assessments. -/
  proportionate : Bool := true
  /-- Art. 8 point 11: audited annual accounts published. -/
  auditedAccounts : Bool := true
  deriving DecidableEq, Repr

/-- Art. 8: all eleven requirements are met. -/
def Art8.met (r : Art8) : Bool :=
  r.independent && r.impartial && r.separateDecision && r.confidentiality && r.scopeIdentified
    && r.internalControls && r.sufficientPersonnel && r.dutiesDocumented && r.personnelMonitored
    && r.proportionate && r.auditedAccounts

/-- Art. 9(1): the Member State must take corrective action when its body fails Art. 8. -/
def correctiveActionRequired (r : Art8) : Bool := !r.met

/-- Art. 10(3): next peer evaluation due date, for an interval set outside the Regulation (the
    Regulation says only "regularly"). -/
def peerEvaluationDue (last : Date) (intervalMonths : Nat) : Date := last.addMonths intervalMonths

/-- Art. 10(3): the next peer evaluation never falls before the last one. -/
theorem peerEvaluationDue_after {last : Date} (h : last.Valid) (n : Nat) :
    last ≤ peerEvaluationDue last n :=
  Date.toDays_le_addMonths h n

/-- Art. 11(1): a body that has successfully undergone peer evaluation against the harmonised
    standard whose reference is published in the Official Journal is presumed to meet Art. 8. -/
def presumedArt8 (peerEvaluated referencePublished : Bool) : Bool :=
  peerEvaluated && referencePublished

/-- Art. 11(2): national authorities accept the certificates of peer-evaluated bodies and the
    attestations of the bodies they accredited. -/
def mustAcceptCertificate (issuerPeerEvaluated : Bool) : Bool := issuerPeerEvaluated

/-- Art. 11(1): without peer evaluation there is no presumption. -/
theorem no_presumption_without_peer (p : Bool) : presumedArt8 false p = false := rfl

/-! ## The recognised European body (Art. 14, Annex I) -/

/-- Annex I: the requirements on the body to be recognised under Art. 14. -/
structure CandidateBody where
  /-- Name of the body. -/
  name : String
  /-- Annex I point 1: established in the Union. -/
  establishedInUnion : Bool := true
  /-- Annex I point 2: national accreditation bodies may be members. -/
  openToNationalBodies : Bool := true
  /-- Annex I point 3: consults stakeholders. -/
  consultsStakeholders : Bool := true
  /-- Annex I point 4: provides peer evaluation services meeting Arts. 10 and 11. -/
  providesPeerEvaluation : Bool := true
  /-- Annex I point 5: cooperates with the Commission. -/
  cooperatesWithCommission : Bool := true
  /-- Art. 14(2): has concluded the agreement with the Commission. -/
  agreementConcluded : Bool := true
  deriving DecidableEq, Repr

/-- Art. 14(1), (2), Annex I: the body may be recognised. -/
def CandidateBody.recognisable (b : CandidateBody) : Bool :=
  b.establishedInUnion && b.openToNationalBodies && b.consultsStakeholders
    && b.providesPeerEvaluation && b.cooperatesWithCommission && b.agreementConcluded

/-- Art. 14(6): the European cooperation for accreditation (EA). -/
def ea : CandidateBody := { name := "European cooperation for accreditation" }

/-- Art. 14(6): EA is the first recognised body provided that it has concluded the agreement. -/
def firstRecognised (eaAgreement : Bool) : Option String :=
  if eaAgreement then some ea.name else none

/-- Art. 14(5): the Commission may not recognise more than one body at a time. -/
def recognitionsValid (current : List CandidateBody) : Bool :=
  current.length ≤ 1 && current.all CandidateBody.recognisable

/-- Art. 14(5): at most one body is recognised at any time. -/
theorem recognised_at_most_one (l : List CandidateBody) (h : recognitionsValid l = true) :
    l.length ≤ 1 := by
  simp only [recognitionsValid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-! ## CE marking (Art. 30, Annex II) -/

/-- Art. 30, Annex II: the facts of an affixing of the CE marking. Heights in tenths of a
    millimetre. -/
structure CEAffixing where
  /-- Art. 30(1): who affixes the marking. -/
  affixedBy : Role := .manufacturer
  /-- Art. 30(2): specific Union harmonisation legislation provides for the CE marking on this
      product. -/
  legislationProvidesCE : Bool := true
  /-- Annex II(3): height of the marking in tenths of a millimetre. -/
  heightTenthMm : Nat := 50
  /-- Annex II(3): minimum dimensions imposed by specific legislation, if any (tenths of a mm). -/
  specificMinTenthMm : Option Nat := none
  /-- Annex II(2): the proportions of the graduated drawing are respected. -/
  proportionsRespected : Bool := true
  /-- Art. 30(5): another marking likely to mislead third parties about the meaning or form of
      the CE marking is affixed. -/
  misleadingMarking : Bool := false
  /-- Art. 30(5): another marking impairs the visibility, legibility or meaning of the CE
      marking. -/
  impairsCE : Bool := false
  /-- Art. 30(4): another marking claims to attest conformity with the legislation providing for
      the CE marking. -/
  rivalConformityMarking : Bool := false
  deriving DecidableEq, Repr

/-- Art. 30(1): only the manufacturer or the authorised representative may affix it. -/
def Role.mayAffixCE : Role → Bool
  | .manufacturer | .authorisedRepresentative => true
  | _ => false

/-- Annex II(3): 5 mm (50 tenths of a mm) unless specific legislation imposes dimensions. -/
def minHeight (a : CEAffixing) : Nat := a.specificMinTenthMm.getD 50

/-- Art. 30(1), (2), (4), (5), Annex II(2), (3): the affixing is lawful. -/
def CEAffixing.lawful (a : CEAffixing) : Bool :=
  a.affixedBy.mayAffixCE && a.legislationProvidesCE && decide (minHeight a ≤ a.heightTenthMm)
    && a.proportionsRespected && !a.misleadingMarking && !a.impairsCE && !a.rivalConformityMarking

/-- Art. 30(3): whoever affixes the marking, the manufacturer takes responsibility for the
    product's conformity ("by affixing or having affixed"). -/
def responsibleForConformity (_a : CEAffixing) : Role := .manufacturer

/-- Art. 30(2): the CE marking is lawful only on products for which harmonisation legislation
    provides for it. -/
theorem ce_only_where_provided (a : CEAffixing) (h : a.lawful = true) :
    a.legislationProvidesCE = true := by
  simp only [CEAffixing.lawful, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.2

/-- Art. 30(1): a lawful CE marking is affixed by the manufacturer or the authorised
    representative. -/
theorem ce_affixer (a : CEAffixing) (h : a.lawful = true) :
    a.affixedBy = .manufacturer ∨ a.affixedBy = .authorisedRepresentative := by
  simp only [CEAffixing.lawful, Bool.and_eq_true] at h
  have h1 := h.1.1.1.1.1.1
  cases hr : a.affixedBy <;> simp_all [Role.mayAffixCE]

/-- Annex II(3): absent specific dimensions, a lawful CE marking is at least 5 mm high. -/
theorem ce_min_5mm (a : CEAffixing) (h : a.lawful = true) (hs : a.specificMinTenthMm = none) :
    50 ≤ a.heightTenthMm := by
  simp only [CEAffixing.lawful, Bool.and_eq_true] at h
  have h2 := h.1.1.1.1.2
  simp only [minHeight, hs, Option.getD_none, decide_eq_true_eq] at h2
  exact h2

/-- Annex II(3) counterexample: "at least 5 mm" is not absolute; a 3 mm marking is lawful when
    specific legislation imposes smaller dimensions. -/
theorem ce_3mm_with_specific :
    ({ heightTenthMm := 30, specificMinTenthMm := some 30 } : CEAffixing).lawful = true := by
  decide

/-- Art. 30(1) counterexample: an importer may not affix the CE marking, even on a conforming
    product. -/
theorem importer_may_not_affix :
    ({ affixedBy := .importer } : CEAffixing).lawful = false := by decide

/-- Art. 30(3): responsibility stays with the manufacturer when the authorised representative
    affixes the marking. -/
theorem responsibility_manufacturer :
    responsibleForConformity { affixedBy := .authorisedRepresentative } = .manufacturer := rfl

/-- Non-vacuity witness for Art. 30 and Annex II: a 5 mm marking affixed by the manufacturer on
    a product covered by legislation providing for it is lawful. -/
theorem ce_witness : ({} : CEAffixing).lawful = true := by decide

/-! ## Union financing (Arts. 32, 33, 35) -/

/-- Art. 32(1): the activities still eligible (points (d) and (e) were deleted by Regulation
    (EU) 2019/1020). -/
inductive Activity where
  /-- Art. 32(1)(a): sectoral accreditation schemes under Art. 13(3). -/
  | a
  /-- Art. 32(1)(b): the secretariat of the body recognised under Art. 14. -/
  | b
  /-- Art. 32(1)(c): guidelines on accreditation, notification and conformity assessment. -/
  | c
  /-- Art. 32(1)(f): preliminary or ancillary work. -/
  | f
  /-- Art. 32(1)(g): technical assistance and international cooperation. -/
  | g
  deriving DecidableEq, Repr

/-- Arts. 32(2) and 33: whether a body may receive Union financing for an activity. Other bodies
    may not be financed for points (a) and (b); point (a) requires the prior consultation of the
    Committee. -/
def eligible (recognisedBody : Bool) (committeeConsulted : Bool) : Activity → Bool
  | .a => recognisedBody && committeeConsulted
  | .b => recognisedBody
  | _ => true

/-- Art. 35(1): financing to the recognised body is granted without a call for proposals; other
    bodies get grants after a call for proposals or through public procurement. -/
def callRequired (recognisedBody : Bool) : Bool := !recognisedBody

/-- Art. 33: no body other than the recognised one is financed for the secretariat. -/
theorem secretariat_only_recognised (c : Bool) : eligible false c .b = false := rfl

/-! ## Transitional certificates (Art. 39) -/

/-- Art. 39: a certificate issued before 1 January 2010 stays valid until its expiry, but no
    later than 31 December 2014; renewed or extended certificates fall under the Regulation. -/
def transitionalValid (issued expiry day : Date) : Bool :=
  decide (issued < applicationDate) && decide (day ≤ expiry) && decide (day ≤ transitionalEnd)

/-- Art. 39: no transitional certificate is valid after 31 December 2014. -/
theorem transitional_ends (i e d : Date) (h : transitionalEnd < d) :
    transitionalValid i e d = false := by
  simp only [transitionalValid, Bool.and_eq_false_iff]
  right
  simp only [decide_eq_false_iff_not]
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

end EuLaw.InternalMarket.Accreditation
