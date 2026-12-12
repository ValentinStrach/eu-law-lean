import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Chemicals.Registration

/-!
# Directive 2004/10/EC: good laboratory practice (GLP) for tests on chemical substances

Directive 2004/10/EC of the European Parliament and of the Council of 11 February 2004 on the
harmonisation of laws, regulations and administrative provisions relating to the application of
the principles of good laboratory practice and the verification of their applications for tests
on chemical substances (codified version), OJ L 50, 20.2.2004, p. 44, ELI
<http://data.europa.eu/eli/dir/2004/10/oj>.

Source: consolidated version 02004L0010-20090420, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02004L0010-20090420>). The only amending act
recorded by CELLAR is M1 Regulation (EC) No 219/2009 (OJ L 87, 31.3.2009, p. 109), which
adapted the Directive to the regulatory procedure with scrutiny; the markers of the
consolidated text show that it inserted Art. 3a, replaced Art. 4 and added the third and fourth
subparagraphs of Art. 5(2). It is included in the version used. No later amending act is
recorded by CELLAR for this Directive (in particular not Regulation (EU) 2019/1243), the
coverage tooling uses this version, and the identifiers 02004L0010-20190726 and
02004L0010-20191026 return 404 (checked on 11 December 2026). Pending proposals were not
checked against their text; none is modelled.

## Corrections to the brief

* Art. 3 is about the **verification** of compliance (inspections and study checks, notification
  of the responsible authorities), not the recognition of data across Member States. The
  closest rule to mutual acceptance is the free-movement clause of Art. 5(1).
* Art. 5(2) is triggered where a chemical substance, although examined in accordance with the
  Directive, presents a danger to man and the environment; it is not a safeguard against a
  laboratory found non-compliant.
* Section II of Annex I has ten sections, including 4 (apparatus, material and reagents),
  5 (test systems) and 6 (test and reference items).

## Checked figures and rules

* Art. 1(1): Member States ensure that laboratories carrying out tests on chemical products in
  accordance with Directive 67/548/EEC comply with the GLP principles of Annex I. Art. 1(2): the
  same where other Community provisions provide for GLP in respect of tests on chemical products
  to evaluate their safety for man and/or the environment.
* Art. 2: when submitting results, those laboratories certify that the tests were carried out in
  conformity with the GLP principles.
* Art. 3(1): verification measures, in particular inspections and study checks in accordance
  with the OECD recommendations. Art. 3(2): notification of the responsible authorities to the
  Commission, which informs the other Member States.
* Art. 3a: the Commission may adapt Annex I to technical progress; regulatory procedure with
  scrutiny under Art. 4(2).
* Art. 4: the committee of Art. 29(1) of Directive 67/548/EEC; Art. 4(2) applies Art. 5a(1) to
  (4) and Art. 7 of Decision 1999/468/EC.
* Art. 5(1): where Community provisions require GLP for tests on chemical products, Member States
  may not, on GLP grounds, prohibit, restrict or impede the placing on the market of chemical
  products if the principles applied by the laboratories conform to Art. 1.
* Art. 5(2): on detailed evidence that a substance, although examined in accordance with the
  Directive, presents a danger, a Member State may provisionally prohibit, or make subject to
  special conditions, its marketing on its territory, informing the Commission and the other
  Member States immediately with grounds. The Commission consults the Member States concerned
  **within six weeks**, then gives its opinion and takes suitable measures without delay; it may
  adopt technical adaptations (regulatory procedure with scrutiny), and in that case the
  safeguard may be maintained until those adaptations enter into force.
* Art. 6: Directive 87/18/EEC repealed, without prejudice to the transposition time limits of
  Annex II Part B (87/18/EEC: 30 June 1988; 1999/11/EC: 30 September 1999); references read
  with the correlation table of Annex III.
* Art. 7: entry into force on the 20th day following publication (20 February 2004), that is
  11 March 2004. Art. 8: addressed to the Member States.
* Annex I, Section I: scope (point 1), definitions (points 2.1 to 2.4). Section II: test
  facility management duties 1.1.2(a) to (q), test site management without (g), (i), (j) and
  (o) (1.1.3); study director 1.2; principal investigator 1.3 and definition 2.2(7) (approval of
  the study plan, its amendments and the final report cannot be delegated); quality assurance
  2.1 and 2.2 (independence, three types of inspection, QA statement); facilities 3; apparatus 4;
  test systems 5; test and reference items 6 (sample retention except for short-term studies,
  6.2.6); SOPs 7 (five categories); study plan 8.1 and 8.2 (six headings), amendments and
  deviations 8.1.2, conduct 8.3 (raw data changes 8.3.4); final report 9.1 and 9.2 (seven
  headings, amendments 9.1.4, reformatting 9.1.5); archives 10.1 (seven categories, disposal),
  10.4 (transfer to the sponsor).

## Reuse

* REACH (Regulation (EC) No 1907/2006), Art. 13(4), read in the consolidated version
  02006R1907-20260622: "Ecotoxicological and toxicological tests and analyses shall be carried
  out in compliance with the principles of good laboratory practice provided for in Directive
  2004/10/EC or other international standards recognised as being equivalent by the Commission
  or the Agency". The endpoints of `EuLaw.Chemicals.REACH.Registration` are classified by
  section (7 physico-chemical, 8 toxicological, 9 ecotoxicological, the section titles of
  Annexes VII to X).
* CLP (Regulation (EC) No 1272/2008), read in 02008R1272-20260701: Art. 8(4) new
  ecotoxicological or toxicological tests comply with REACH Art. 13(4); Art. 8(5) new tests for
  physical hazards follow "a relevant recognised quality system" (not GLP as such); Art. 60
  repeals Directive 67/548/EEC with effect from 1 June 2015.
* Deadlines: `EuLaw.Time.Reg1182_71.periodEnd`; entry into force:
  `EuLaw.Institutions.OfficialJournal.entryIntoForce`.

## Case law

CELLAR links C-95/08 Commission v Luxembourg (4 November 2008) to this act. Its operative part
(read in this run) concerns Art. 3 of the sister Directive 2004/9/EC on inspection and
verification, not this Directive, and is not relied on here.

## Assumptions

* Art. 1(1) refers to tests "in accordance with Directive 67/548/EEC", repealed by CLP Art. 60
  from 1 June 2015. No clause converting references to 67/548 was read in this run. The model
  treats a test as carried out under 67/548 only before that date; CLP tests reach GLP through
  Art. 1(2) (CLP Art. 8(4) and REACH Art. 13(4)) anyway.
* Every endpoint in sections 8 and 9 of REACH Annexes VII to X is a toxicological or
  ecotoxicological test or analysis within REACH Art. 13(4).
* Art. 5(2) "a danger to man and the environment" is taken as a single finding of the Member
  State (`danger`); whether a danger to only one of them suffices is not decided.
* Art. 5(2) second subparagraph: the six weeks run from the day the Commission is informed, and
  are computed under Regulation 1182/71 (Art. 3(4) and (5) included).
* Art. 5(2): while the Commission has not responded, the safeguard, being provisional, may be
  maintained; once the Commission has taken measures other than technical adaptations, whether
  it may be maintained depends on those measures (the model returns `none`).
* Annex I 10.4 covers only a test facility that goes out of business without a legal successor;
  with a successor, the archive is taken to pass to the successor.
* Annex I 2.2(7): a principal investigator exists only in a multisite study.
* Annex I, Section II, 8.1.1 refers to verification "as specified in section II2(20)(b)"; read
  as Section II, 2.2(b) (QA verifies that the study plan contains the required information).
* Art. 1(2) bases (CLP, other Union provisions) are taken to apply from the entry into force of
  this Directive (Art. 7); a CLP basis presupposes that CLP applied on the test date. REACH
  Art. 13(4) tests are caught from 1 June 2008 (REACH Art. 141(2), `titleIIApplies`).
* Annex I: the experimental starting date is not before the study initiation date (8.1.1, the
  plan exists before the study is initiated) and the study completion date is not before the
  experimental completion date (9.2.3, the final report states both experimental dates).
* Qualitative duties of Annex I (facilities, apparatus, test systems, SOP content) are Boolean
  inputs.

## Not modelled

The content of Decision 1999/468/EC (Art. 5a scrutiny periods) and its later repeal by Regulation
(EU) No 182/2011 (only Art. 12 repeal is recorded in `Institutions/Comitology.lean`; its effect
on Art. 5a was not read); the OECD inspection recommendations referred to in Art. 3(1); the
preface of Annex I.
-/

namespace EuLaw.Chemicals.GLP

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 6 and 7, Annex II) -/

/-- Art. 7: publication in the Official Journal (OJ L 50, 20.2.2004). -/
def published : Date := ⟨2004, 2, 20⟩

/-- Art. 7: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 7: the Directive entered into force on 11 March 2004. -/
theorem inForce_eq : inForce = ⟨2004, 3, 11⟩ := by decide

/-- Art. 6: Directive 87/18/EEC is repealed; Art. 6 states no date, so the repeal takes effect on
    the entry into force (Art. 7). -/
def dir87_18Repealed : Date := inForce

/-- Art. 6 and Annex II Part B: the transposition deadlines preserved by Art. 6. -/
inductive OldDirective where
  /-- Council Directive 87/18/EEC. -/
  | dir87_18
  /-- Commission Directive 1999/11/EC. -/
  | dir1999_11
  deriving DecidableEq, Repr

/-- Annex II Part B: deadline for transposition into national law. -/
def transpositionDeadline : OldDirective → Date
  | .dir87_18 => ⟨1988, 6, 30⟩
  | .dir1999_11 => ⟨1999, 9, 30⟩

/-- Annex II Part B: both transposition deadlines precede the repeal of Art. 6. -/
theorem transposition_before_repeal (o : OldDirective) :
    transpositionDeadline o < dir87_18Repealed := by
  cases o <;> decide

/-- M1 Regulation (EC) No 219/2009: published 31 March 2009; the consolidated version used is
    dated 20 April 2009, the twentieth day following (Arts. 3a, 4 and 5(2) as amended). -/
def m1Published : Date := ⟨2009, 3, 31⟩

/-- Art. 3a (inserted by M1 Regulation (EC) No 219/2009, marker in the consolidated text): the date of the consolidated version
    used, 20 April 2009, is the twentieth day following the publication of M1. -/
theorem m1_inForce : entryIntoForce m1Published none = ⟨2009, 4, 20⟩ := by decide

/-- Art. 1(1): Directive 67/548/EEC, repealed by Regulation (EC) No 1272/2008, Art. 60, with
    effect from 1 June 2015. -/
def dir67_548Repealed : Date := ⟨2015, 6, 1⟩

/-! ## Annex III: correlation table (Art. 6) -/

/-- Art. 6 and Annex III: a provision of the repealed Directive 87/18/EEC. -/
inductive OldProvision where
  /-- An article of 87/18/EEC. -/
  | art (n : Nat)
  /-- The Annex of 87/18/EEC. -/
  | annex
  deriving DecidableEq, Repr

/-- Art. 6 and Annex III: a provision of this Directive. -/
inductive NewProvision where
  /-- An article of this Directive. -/
  | art (n : Nat)
  /-- Annex I. -/
  | annexI
  deriving DecidableEq, Repr

/-- Annex III: Arts. 1 to 5 correspond to Arts. 1 to 5, Art. 7 to Art. 8, the Annex to Annex I;
    Art. 6 of 87/18/EEC has no counterpart. -/
def correlation : OldProvision → Option NewProvision
  | .art n => if 1 ≤ n ∧ n ≤ 5 then some (.art n) else if n = 7 then some (.art 8) else none
  | .annex => some .annexI

/-- Annex III: Arts. 6 (repeal) and 7 (entry into force) of this Directive are new; no provision
    of 87/18/EEC corresponds to them. -/
theorem new_articles_have_no_antecedent (o : OldProvision) (k : Nat) (hk : k = 6 ∨ k = 7) :
    correlation o ≠ some (.art k) := by
  cases o with
  | annex => simp [correlation]
  | art n =>
    simp only [correlation]
    split
    · intro h; simp at h; omega
    · split
      · intro h; simp at h; omega
      · simp

/-! ## Art. 1: laboratories bound by the GLP principles -/

/-- REACH Annexes VII to X: the kind of a standard information requirement (section 7
    physico-chemical, 8 toxicological, 9 ecotoxicological), for Art. 1(2) with REACH
    Art. 13(4). -/
inductive InfoKind where
  /-- Section 7: physico-chemical properties. -/
  | physChem
  /-- Section 8: toxicological information. -/
  | toxicological
  /-- Section 9: ecotoxicological information. -/
  | ecotoxicological
  /-- Any other information. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2) with REACH Annexes VII to X: kind of an information requirement by its section
    number. -/
def infoKindOfSection (sec : String) : InfoKind :=
  if sec.startsWith "7." then .physChem
  else if sec.startsWith "8." then .toxicological
  else if sec.startsWith "9." then .ecotoxicological
  else .other

/-- Art. 1(2) with REACH Annexes VII to X: kind of a REACH endpoint. -/
def endpointKind (e : EuLaw.Chemicals.REACH.Registration.Endpoint) : InfoKind :=
  infoKindOfSection e.sec

/-- Art. 1(2) with REACH Art. 13(4): toxicological and ecotoxicological tests and analyses are
    carried out in compliance with GLP (or an equivalent recognised standard). -/
def reachRequiresGLP : InfoKind → Bool
  | .toxicological | .ecotoxicological => true
  | _ => false

/-- Art. 1: the legal basis on which a test on a chemical product is carried out. -/
inductive Basis where
  /-- Art. 1(1): a test in accordance with Directive 67/548/EEC. -/
  | dir67_548
  /-- Art. 1(2) with REACH Art. 13(4): a test for a REACH information requirement. -/
  | reach (k : InfoKind)
  /-- Art. 1(2) with CLP Art. 8(4): a new ecotoxicological or toxicological test. -/
  | clpToxEcotox
  /-- CLP Art. 8(5): a new test for physical hazards (recognised quality system). -/
  | clpPhysical
  /-- Art. 1(2): another Union provision requiring GLP; `safety` when the test evaluates safety
      for man and/or the environment. -/
  | otherUnionGLP (safety : Bool)
  /-- No Union provision requires GLP. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 1(1) and (2) with Art. 7: the laboratory carrying out the test on day `d` must comply
    with the principles of GLP of Annex I (only from the entry into force; REACH tests from
    1 June 2008, REACH Art. 141(2)). -/
def art1Applies (b : Basis) (d : Date) : Bool :=
  match b with
  | .dir67_548 => decide (d < dir67_548Repealed) && decide (inForce ≤ d)
  | .reach k => reachRequiresGLP k && decide (EuLaw.Chemicals.REACH.Registration.titleIIApplies ≤ d)
  | .clpToxEcotox => decide (inForce ≤ d)
  | .clpPhysical => false
  | .otherUnionGLP safety => safety && decide (inForce ≤ d)
  | .none => false

/-- Art. 1(2) with REACH Art. 13(4): physico-chemical tests are not caught. -/
theorem physChem_not_caught (d : Date) : art1Applies (.reach .physChem) d = false := rfl

/-- Art. 1(2) with CLP Art. 8(4) and (5): toxicological CLP tests are caught, physical hazard
    tests are not. -/
theorem clp_split {d : Date} (h : inForce ≤ d) :
    art1Applies .clpToxEcotox d = true ∧ art1Applies .clpPhysical d = false :=
  ⟨decide_eq_true h, rfl⟩

/-- Art. 7: before the entry into force, Art. 1 catches no test. -/
theorem not_before_inForce (b : Basis) {d : Date} (h : d < inForce) : art1Applies b d = false := by
  have hn : decide (inForce ≤ d) = false := by
    simp only [decide_eq_false_iff_not]
    intro hle
    have h1 : d.toDays < inForce.toDays := h
    have h2 : inForce.toDays ≤ d.toDays := hle
    omega
  have hr : decide (EuLaw.Chemicals.REACH.Registration.titleIIApplies ≤ d) = false := by
    simp only [decide_eq_false_iff_not]
    intro hle
    have h1 : inForce.toDays ≤ EuLaw.Chemicals.REACH.Registration.titleIIApplies.toDays := by
      rw [inForce_eq]; decide
    have h2 : d.toDays < inForce.toDays := h
    have h3 : EuLaw.Chemicals.REACH.Registration.titleIIApplies.toDays ≤ d.toDays := hle
    omega
  cases b <;> simp [art1Applies, hn, hr]

/-- Art. 1(1): after the repeal of Directive 67/548/EEC (CLP Art. 60), the Art. 1(1) limb no
    longer catches a test (see Assumptions). -/
theorem dir67_548_lapsed {d : Date} (h : dir67_548Repealed ≤ d) :
    art1Applies .dir67_548 d = false := by
  have hn : decide (d < dir67_548Repealed) = false := by
    simp only [decide_eq_false_iff_not]
    intro hlt
    exact absurd (Nat.lt_of_lt_of_le hlt h) (Nat.lt_irrefl _)
  simp only [art1Applies, hn, Bool.false_and]

/-- Art. 1(2): REACH Art. 13(4) is satisfied by GLP or by another international standard
    recognised as equivalent by the Commission or the Agency. -/
def reachArt13_4Met (glp equivalentStandard : Bool) : Bool := glp || equivalentStandard

/-! ## Art. 2: certification -/

/-- Art. 2: the results submitted by a laboratory. -/
structure Submission where
  /-- Art. 1: the basis of the test. -/
  basis : Basis
  /-- Art. 1: the day the test was carried out. -/
  testDate : Date
  /-- Art. 2: the laboratory certifies GLP conformity. -/
  certifiedGLP : Bool
  deriving Repr

/-- Art. 2: a laboratory referred to in Art. 1 certifies, when submitting results, that the
    tests were carried out in conformity with the GLP principles. -/
def art2Satisfied (s : Submission) : Bool :=
  !art1Applies s.basis s.testDate || s.certifiedGLP

/-- Art. 2: for a laboratory caught by Art. 1, the duty is met exactly when it certifies. -/
theorem art2_iff (s : Submission) (h : art1Applies s.basis s.testDate = true) :
    art2Satisfied s = s.certifiedGLP := by
  simp [art2Satisfied, h]

/-! ## Art. 3: verification of compliance -/

/-- Art. 3: the verification arrangements of a Member State. -/
structure Verification where
  /-- Art. 3(1): inspections of test facilities. -/
  inspections : Bool
  /-- Art. 3(1): study checks. -/
  studyChecks : Bool
  /-- Art. 3(1): carried out in accordance with the OECD recommendations. -/
  oecdRecommendations : Bool
  /-- Art. 3(2): the responsible authority or authorities notified to the Commission. -/
  authoritiesNotified : Bool
  deriving Repr

/-- Art. 3(1) and (2): the verification measures required of a Member State. -/
def art3Compliant (v : Verification) : Bool :=
  v.inspections && v.studyChecks && v.oecdRecommendations && v.authoritiesNotified

/-- Art. 3(2), second sentence: once a Member State has notified its authorities, the Commission
    informs the other Member States of them. -/
def commissionMustInformOthers (v : Verification) : Bool := v.authoritiesNotified

/-- Art. 3(2): the Commission's duty to inform follows the notification. -/
theorem inform_after_notification (v : Verification) (h : v.authoritiesNotified = true) :
    commissionMustInformOthers v = true := h

/-! ## Arts. 3a and 4: adaptation and committee -/

/-- Arts. 3a and 5(2) third subparagraph: the implementing measures the Commission may adopt. -/
inductive Measure where
  /-- Art. 3a: adaptation of Annex I to technical progress. -/
  | annexIAdaptation
  /-- Art. 5(2) third subparagraph: necessary technical adaptations of the Directive. -/
  | technicalAdaptation
  deriving DecidableEq, Repr

/-- Art. 4(2): the comitology procedures referred to in the Directive. -/
inductive Procedure where
  /-- Art. 4(2): Art. 5a(1) to (4) and Art. 7 of Decision 1999/468/EC (regulatory procedure with
      scrutiny). -/
  | regulatoryWithScrutiny
  deriving DecidableEq, Repr

/-- Arts. 3a and 5(2): both kinds of measure amend non-essential elements and follow the
    regulatory procedure with scrutiny of Art. 4(2). -/
def procedureFor : Measure → Procedure
  | .annexIAdaptation => .regulatoryWithScrutiny
  | .technicalAdaptation => .regulatoryWithScrutiny

/-- Art. 4(1): the committee assisting the Commission. -/
def committee : String := "Committee established by Article 29(1) of Council Directive 67/548/EEC"

/-- Art. 4(2): the provisions of Decision 1999/468/EC applied. -/
def decision1999_468Provisions : List String :=
  ["Article 5a(1) to (4)", "Article 7", "having regard to Article 8"]

/-! ## Art. 5: free movement and safeguard -/

/-- Art. 5(1): the facts on which the free-movement clause depends. -/
structure MarketCase where
  /-- Art. 5(1): Community provisions require the application of GLP for the tests. -/
  unionRequiresGLP : Bool
  /-- Art. 5(1): the principles applied by the laboratories conform to those of Art. 1. -/
  labsConform : Bool
  deriving Repr

/-- Art. 5(1): Member States may not restrict marketing on GLP grounds. -/
def art5_1Shield (c : MarketCase) : Bool := c.unionRequiresGLP && c.labsConform

/-- Art. 5(2) first subparagraph: the facts of a safeguard. -/
structure SafeguardCase where
  /-- Art. 5(2): the Member State relies on detailed evidence. -/
  detailedEvidence : Bool
  /-- Art. 5(2): the substance was examined in accordance with the Directive. -/
  examinedUnderDirective : Bool
  /-- Art. 5(2): the substance presents a danger to man and the environment. -/
  danger : Bool
  deriving Repr

/-- Art. 5(2) first subparagraph: the conditions of the safeguard clause are met. -/
def safeguardAvailable (s : SafeguardCase) : Bool :=
  s.detailedEvidence && s.examinedUnderDirective && s.danger

/-- Art. 5: a national measure affecting the marketing of a chemical product. -/
inductive NationalMeasure where
  /-- Art. 5(2): provisional prohibition on its territory. -/
  | provisionalProhibition
  /-- Art. 5(2): marketing made subject to special conditions. -/
  | specialConditions
  /-- Art. 5(1): a definitive prohibition. -/
  | definitiveProhibition
  /-- Art. 5(1): any other restriction or impediment. -/
  | otherImpediment
  deriving DecidableEq, Repr

/-- Art. 5(2): the measures a safeguard may take. -/
def safeguardPermits : NationalMeasure → Bool
  | .provisionalProhibition | .specialConditions => true
  | _ => false

/-- Art. 5(1) and (2): a measure taken on GLP grounds is not barred by Art. 5 (outside the
    Art. 5(1) shield, other rules of Union law may still bar it; not modelled). -/
def notBarredByArt5 (c : MarketCase) (s : SafeguardCase) (m : NationalMeasure) : Bool :=
  !art5_1Shield c || (safeguardAvailable s && safeguardPermits m)

/-- Art. 5(1): within the shield and without the safeguard conditions, no measure is lawful. -/
theorem shield_blocks (c : MarketCase) (s : SafeguardCase) (m : NationalMeasure)
    (hc : art5_1Shield c = true) (hs : safeguardAvailable s = false) :
    notBarredByArt5 c s m = false := by
  simp [notBarredByArt5, hc, hs]

/-- Art. 5(2): a definitive prohibition is never justified by the safeguard. -/
theorem definitive_prohibition_blocked (c : MarketCase) (s : SafeguardCase)
    (hc : art5_1Shield c = true) :
    notBarredByArt5 c s .definitiveProhibition = false := by
  simp [notBarredByArt5, hc, safeguardPermits]

/-- Art. 5(2): with its conditions met, a provisional prohibition is lawful. -/
theorem safeguard_allows (c : MarketCase) (s : SafeguardCase) (hs : safeguardAvailable s = true) :
    notBarredByArt5 c s .provisionalProhibition = true := by
  simp [notBarredByArt5, hs, safeguardPermits]

/-- Art. 5(2) first subparagraph: the information duty of the Member State (immediately, to the
    Commission and the other Member States, with grounds). -/
structure SafeguardNotice where
  /-- Art. 5(2): the day the Commission was informed. -/
  informed : Date
  /-- Art. 5(2): the other Member States were informed. -/
  otherMSInformed : Bool
  /-- Art. 5(2): the grounds of the decision were given. -/
  groundsGiven : Bool
  deriving Repr

/-- Art. 5(2) first subparagraph: the notice is complete. -/
def noticeComplete (n : SafeguardNotice) : Bool := n.otherMSInformed && n.groundsGiven

/-- Art. 5(2) second subparagraph: the day number by which the Commission consults the Member
    States concerned (six weeks, Regulation 1182/71). -/
def consultationDeadline (hol : List Date) (n : SafeguardNotice) : Nat :=
  periodEnd hol n.informed (.weeks 6)

/-- Art. 5(2): the consultation period is at least 42 days. -/
theorem consultation_at_least_42 (hol : List Date) (n : SafeguardNotice) :
    n.informed.toDays + 42 ≤ consultationDeadline hol n :=
  lastDay_le_periodEnd hol n.informed (.weeks 6)

/-- Art. 5(2): the deadline falls on a working day (Regulation 1182/71, Art. 3(4)). -/
theorem consultation_working (hol : List Date) (n : SafeguardNotice) :
    isWorkingDay hol (consultationDeadline hol n) = true :=
  periodEnd_isWorking hol n.informed (.weeks 6)

/-- Art. 5(2): a later notice never brings the deadline forward. -/
theorem consultation_mono (hol : List Date) {a b : SafeguardNotice} (ha : a.informed.Valid)
    (hb : b.informed.Valid) (h : a.informed ≤ b.informed) :
    consultationDeadline hol a ≤ consultationDeadline hol b :=
  periodEnd_mono ha hb h hol (.weeks 6)

/-- Art. 5(2) second to fourth subparagraphs: the Commission's response. -/
inductive CommissionResponse where
  /-- Art. 5(2): no response yet. -/
  | pending
  /-- Art. 5(2) third subparagraph: technical adaptations adopted, entering into force on the
      given date. -/
  | adaptations (entryIntoForce : Date)
  /-- Art. 5(2) second subparagraph: other suitable measures. -/
  | otherMeasures
  deriving DecidableEq, Repr

/-- Art. 5(2) fourth subparagraph: whether the safeguard may be maintained on day `d`
    (`none`: depends on the Commission's measures). -/
def maintainable (r : CommissionResponse) (d : Date) : Option Bool :=
  match r with
  | .pending => some true
  | .adaptations e => some (decide (d < e))
  | .otherMeasures => none

/-- Art. 5(2) fourth subparagraph: once the adaptations are in force, the safeguard lapses. -/
theorem lapses_with_adaptations {e d : Date} (h : e ≤ d) :
    maintainable (.adaptations e) d = some false := by
  simp only [maintainable, Option.some.injEq, decide_eq_false_iff_not]
  intro hlt
  exact absurd (Nat.lt_of_lt_of_le hlt h) (Nat.lt_irrefl _)

/-! ## Annex I, Section I: scope -/

/-- Annex I, Section I, point 1: the product areas whose test items are covered. -/
inductive ProductArea where
  /-- Annex I, Section I, point 1. -/
  | pharmaceutical
  /-- Annex I, Section I, point 1. -/
  | pesticide
  /-- Annex I, Section I, point 1. -/
  | cosmetic
  /-- Annex I, Section I, point 1. -/
  | veterinaryDrug
  /-- Annex I, Section I, point 1. -/
  | foodAdditive
  /-- Annex I, Section I, point 1. -/
  | feedAdditive
  /-- Annex I, Section I, point 1. -/
  | industrialChemical
  deriving DecidableEq, Repr

/-- Annex I, Section I, point 1: the principles apply to every non-clinical health and
    environmental safety study required by regulation, unless specifically exempted by national
    legislation. -/
def principlesApply (requiredByRegulation nationallyExempt : Bool) : Bool :=
  requiredByRegulation && !nationallyExempt

/-! ## Annex I, Section II: structure -/

/-- Annex I, Section II: the ten sections of the GLP principles. -/
inductive GLPSection where
  /-- Section II, 1. -/
  | organisationPersonnel
  /-- Section II, 2. -/
  | qualityAssurance
  /-- Section II, 3. -/
  | facilities
  /-- Section II, 4. -/
  | apparatus
  /-- Section II, 5. -/
  | testSystems
  /-- Section II, 6. -/
  | testReferenceItems
  /-- Section II, 7. -/
  | sops
  /-- Section II, 8. -/
  | performance
  /-- Section II, 9. -/
  | reporting
  /-- Section II, 10. -/
  | archiving
  deriving DecidableEq, Repr

/-- Annex I, Section II: the section number. -/
def GLPSection.number : GLPSection → Nat
  | .organisationPersonnel => 1 | .qualityAssurance => 2 | .facilities => 3
  | .apparatus => 4 | .testSystems => 5 | .testReferenceItems => 6 | .sops => 7
  | .performance => 8 | .reporting => 9 | .archiving => 10

/-- Annex I, Section II: the sections in order. -/
def glpSections : List GLPSection :=
  [.organisationPersonnel, .qualityAssurance, .facilities, .apparatus, .testSystems,
   .testReferenceItems, .sops, .performance, .reporting, .archiving]

/-- Annex I, Section II: ten sections, numbered 1 to 10. -/
theorem glpSections_numbers : glpSections.map GLPSection.number = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] :=
  rfl

/-- Annex I, Section II, 1.1.2: the duties of test facility management, points (a) to (q). -/
inductive MgmtDuty where
  | a | b | c | d | e | f | g | h | i | j | k | l | m | n | o | p | q
  deriving DecidableEq, Repr

/-- Annex I, Section II, 1.1.2: all seventeen duties. -/
def allMgmtDuties : List MgmtDuty :=
  [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q]

/-- Annex I, Section II, 1.1.3: duties a test site management does not have: designation of the
    study director (g), approval of the study plan (i), its availability to QA (j) and
    multisite communication lines (o). -/
def testSiteExcepted : MgmtDuty → Bool
  | .g | .i | .j | .o => true
  | _ => false

/-- Annex I, Section II, 1.1.3: the duties of test site management. -/
def testSiteDuties : List MgmtDuty := allMgmtDuties.filter (fun x => !testSiteExcepted x)

/-- Annex I, Section II, 1.1.2 and 1.1.3: seventeen duties for test facility management,
    thirteen for test site management. -/
theorem duty_counts : allMgmtDuties.length = 17 ∧ testSiteDuties.length = 13 := by decide

/-- Annex I, Section II, 1.2.2 and Section I, 2.2(7): tasks of the study director. -/
inductive SDTask where
  /-- 1.2.2(a): approval of the study plan. -/
  | approvePlan
  /-- 1.2.2(a): approval of amendments to the study plan. -/
  | approveAmendments
  /-- 1.2.2(h): approval (signature) of the final report. -/
  | approveFinalReport
  /-- Section I, 2.2(7): ensuring that all applicable GLP principles are followed. -/
  | ensureGLPFollowed
  /-- 1.3: supervision of a delegated phase of a multisite study. -/
  | superviseDelegatedPhase
  deriving DecidableEq, Repr

/-- Annex I, Section I, 2.2(7): the study director's responsibility for the overall conduct
    cannot be delegated to a principal investigator. -/
def delegableToPI : SDTask → Bool
  | .superviseDelegatedPhase => true
  | _ => false

/-- Annex I, Section II, 2.2(c): the three types of QA inspection. -/
inductive InspectionType where
  /-- 2.2(c), first indent. -/
  | studyBased
  /-- 2.2(c), second indent. -/
  | facilityBased
  /-- 2.2(c), third indent. -/
  | processBased
  deriving DecidableEq, Repr

/-- Annex I, Section II, 7.4: the five categories of standard operating procedures. -/
inductive SOPCategory where
  /-- 7.4(1). -/
  | testReferenceItems
  /-- 7.4(2). -/
  | apparatusMaterialsReagents
  /-- 7.4(3). -/
  | recordKeeping
  /-- 7.4(4). -/
  | testSystem
  /-- 7.4(5). -/
  | qualityAssurance
  deriving DecidableEq, Repr

/-- Annex I, Section II, 3: facility requirements, as Boolean inputs. -/
structure Facilities where
  /-- 3.1: suitable size, construction, location and separation of activities. -/
  general : Bool
  /-- 3.2: isolation of test systems and projects; storage separated from test systems. -/
  testSystemRooms : Bool
  /-- 3.3: separate rooms for receipt, storage and mixing of test and reference items. -/
  itemRooms : Bool
  /-- 3.4: archive facilities. -/
  archive : Bool
  /-- 3.5: waste disposal. -/
  waste : Bool
  deriving Repr

/-- Annex I, Section II, 3: all facility requirements are met. -/
def facilitiesAdequate (f : Facilities) : Bool :=
  f.general && f.testSystemRooms && f.itemRooms && f.archive && f.waste

/-! ## Annex I, Section II, 8 and 9: study plan, conduct and final report -/

/-- Annex I, Section II, 8.2: the headings of the study plan. -/
inductive PlanHeading where
  /-- 8.2(1). -/
  | identification
  /-- 8.2(2). -/
  | sponsorFacility
  /-- 8.2(3). -/
  | dates
  /-- 8.2(4). -/
  | testMethods
  /-- 8.2(5). -/
  | issues
  /-- 8.2(6). -/
  | records
  deriving DecidableEq, Repr

/-- Annex I, Section II, 8.2: all six headings. -/
def allPlanHeadings : List PlanHeading :=
  [.identification, .sponsorFacility, .dates, .testMethods, .issues, .records]

/-- Annex I, Section II, 9.2: the headings of the final report. -/
inductive ReportHeading where
  /-- 9.2(1). -/
  | identification
  /-- 9.2(2). -/
  | sponsorFacility
  /-- 9.2(3). -/
  | dates
  /-- 9.2(4): the quality assurance statement. -/
  | qaStatement
  /-- 9.2(5). -/
  | materialsMethods
  /-- 9.2(6). -/
  | results
  /-- 9.2(7). -/
  | storage
  deriving DecidableEq, Repr

/-- Annex I, Section II, 9.2: all seven headings. -/
def allReportHeadings : List ReportHeading :=
  [.identification, .sponsorFacility, .dates, .qaStatement, .materialsMethods, .results, .storage]

/-- Annex I, Section II, 8.2: the study plan contains every heading. -/
def planComplete (hs : List PlanHeading) : Bool := allPlanHeadings.all (fun h => hs.contains h)

/-- Annex I, Section II, 9.2: the final report contains every heading. -/
def reportComplete (hs : List ReportHeading) : Bool :=
  allReportHeadings.all (fun h => hs.contains h)

/-- Annex I, Section II, 9.2(4) and 2.2(f): a complete final report includes the QA statement. -/
theorem complete_report_has_qa (hs : List ReportHeading) (h : reportComplete hs = true) :
    hs.contains .qaStatement = true := by
  simp only [reportComplete, allReportHeadings, List.all_cons, Bool.and_eq_true] at h
  exact h.2.2.2.1

/-- Annex I, Section I, 2.3(4) and (5): a change to the study plan. -/
inductive ChangeKind where
  /-- 2.3(4): an intended change after the study initiation date. -/
  | amendment
  /-- 2.3(5): an unintended departure after the study initiation date. -/
  | deviation
  deriving DecidableEq, Repr

/-- Annex I, Section I, 2.3(4) and (5): classification of a change (`none` before initiation,
    when the plan is not yet signed). -/
def classifyChange (intended afterInitiation : Bool) : Option ChangeKind :=
  if !afterInitiation then none else if intended then some .amendment else some .deviation

/-- Annex I, Section II, 8.1.2: how a change is documented. -/
structure ChangeDoc where
  /-- 8.1.2(a): justified. -/
  justified : Bool := false
  /-- 8.1.2(b): described and explained. -/
  describedExplained : Bool := false
  /-- 8.1.2: dated. -/
  dated : Bool := false
  /-- 8.1.2: signed or acknowledged by the study director. -/
  bySD : Bool := false
  /-- 8.1.2(b): acknowledged by a principal investigator. -/
  byPI : Bool := false
  /-- 8.1.2(a): maintained with the study plan. -/
  withPlan : Bool := false
  /-- 8.1.2(b): maintained with the study raw data. -/
  withRawData : Bool := false
  deriving Repr

/-- Annex I, Section II, 8.1.2(a) and (b): a change is properly documented. -/
def changeDocumented : ChangeKind → ChangeDoc → Bool
  | .amendment, c => c.justified && c.dated && c.bySD && c.withPlan
  | .deviation, c => c.describedExplained && c.dated && (c.bySD || c.byPI) && c.withRawData

/-- Annex I, Section II, 8.1.2(a) and Section I, 2.2(7): a principal investigator cannot approve
    an amendment alone. -/
theorem amendment_needs_sd (c : ChangeDoc) (h : c.bySD = false) :
    changeDocumented .amendment c = false := by
  simp [changeDocumented, h]

/-- Annex I, Section II, 8.3.4: a change to raw data. -/
structure RawDataChange where
  /-- 8.3.4: the previous entry is not obscured. -/
  previousVisible : Bool
  /-- 8.3.4: the reason is indicated. -/
  reason : Bool
  /-- 8.3.4: dated. -/
  dated : Bool
  /-- 8.3.4: signed or initialled. -/
  signed : Bool
  deriving Repr

/-- Annex I, Section II, 8.3.4: the raw data change is compliant. -/
def rawDataChangeOk (r : RawDataChange) : Bool := r.previousVisible && r.reason && r.dated && r.signed

/-- Annex I, Section II, 9.1.4 and 9.1.5: a change to the final report. -/
inductive ReportChange where
  /-- 9.1.4. -/
  | correction
  /-- 9.1.4. -/
  | addition
  /-- 9.1.5: reformatting for a national authority. -/
  | reformatting
  deriving DecidableEq, Repr

/-- Annex I, Section II, 9.1.4 and 9.1.5: corrections and additions are amendments signed by the
    study director; reformatting is not. -/
def requiresAmendment : ReportChange → Bool
  | .reformatting => false
  | _ => true

/-! ## Annex I: a study -/

/-- Annex I: a non-clinical health and environmental safety study (persons as numbers). -/
structure Study where
  /-- 1.1.2(g): the study director. -/
  studyDirector : Nat
  /-- 1.1.2(g): designated before the study is initiated. -/
  sdDesignatedBeforeInitiation : Bool
  /-- 1.1.2(h): principal investigators. -/
  principalInvestigators : List Nat := []
  /-- 1.4: study personnel. -/
  personnel : List Nat
  /-- 2.1.2: quality assurance personnel. -/
  qaPersonnel : List Nat
  /-- Section I, 2.2(1): conducted at more than one site. -/
  multisite : Bool := false
  /-- Section I, 2.3(2): short-term study. -/
  shortTerm : Bool := false
  /-- Section I, 2.3(11): study initiation date (the study director signs the plan). -/
  initiation : Option Date
  /-- 2.2(b), 8.1.1: QA verified the plan for GLP compliance. -/
  qaVerifiedPlan : Bool
  /-- Section I, 2.3(9). -/
  experimentalStart : Date
  /-- Section I, 2.3(10). -/
  experimentalCompletion : Date
  /-- Section I, 2.3(12): study completion date (the study director signs the final report). -/
  completion : Option Date
  /-- 9.2: headings of the final report. -/
  reportHeadings : List ReportHeading
  /-- 6.2.6: a sample of each batch of test item retained. -/
  sampleRetained : Bool
  /-- 1.2.2(i): archived after completion. -/
  archived : Bool
  deriving Repr

/-- Annex I, Section II, 2.1.3: QA personnel are not involved in the conduct of the study. -/
def qaIndependent (s : Study) : Bool :=
  !s.qaPersonnel.isEmpty &&
    s.qaPersonnel.all (fun x => !s.personnel.contains x && x != s.studyDirector &&
      !s.principalInvestigators.contains x)

/-- Annex I, Section I, 2.3 and Section II, 8.1.1: initiation, experimental start, experimental
    completion and study completion are in order. -/
def datesInOrder (s : Study) : Bool :=
  match s.initiation, s.completion with
  | some i, some c =>
    decide (i.toDays ≤ s.experimentalStart.toDays) &&
      decide (s.experimentalStart.toDays ≤ s.experimentalCompletion.toDays) &&
      decide (s.experimentalCompletion.toDays ≤ c.toDays)
  | _, _ => false

/-- Annex I, Section II, 6.2.6: a sample of each batch is retained, except in short-term
    studies. -/
def sampleRuleMet (s : Study) : Bool := s.shortTerm || s.sampleRetained

/-- Annex I, Section I, 2.2(7): principal investigators only in multisite studies. -/
def piRuleMet (s : Study) : Bool := s.multisite || s.principalInvestigators.isEmpty

/-- Annex I, Section II: the structural GLP conditions of a study (1.1.2(g), 2.1.3, 2.2(b),
    6.2.6, 8.1.1, 9.1.3, 9.2, 1.2.2(i)). -/
def studyCompliant (s : Study) : Bool :=
  s.sdDesignatedBeforeInitiation && qaIndependent s && s.qaVerifiedPlan && datesInOrder s &&
    reportComplete s.reportHeadings && sampleRuleMet s && piRuleMet s && s.archived

/-- Annex I, Section I, 2.3(11) and (12): in a compliant study, initiation precedes
    completion. -/
theorem compliant_initiation_le_completion (s : Study) (h : studyCompliant s = true) :
    ∃ i c, s.initiation = some i ∧ s.completion = some c ∧ i.toDays ≤ c.toDays := by
  simp only [studyCompliant, Bool.and_eq_true] at h
  have hd := h.1.1.1.1.2
  unfold datesInOrder at hd
  split at hd
  · rename_i i c hi hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    exact ⟨i, c, hi, hc, by omega⟩
  · simp at hd

/-- Annex I, Section II, 2.1.3: in a compliant study, the study director is not QA. -/
theorem compliant_sd_not_qa (s : Study) (h : studyCompliant s = true) :
    s.qaPersonnel.contains s.studyDirector = false := by
  simp only [studyCompliant, Bool.and_eq_true] at h
  have hq := h.1.1.1.1.1.1.2
  simp only [qaIndependent, Bool.and_eq_true, List.all_eq_true] at hq
  cases hc : s.qaPersonnel.contains s.studyDirector
  · rfl
  · have hm : s.studyDirector ∈ s.qaPersonnel := by simpa using hc
    have := hq.2 _ hm
    simp at this

/-- Art. 1(1) and (2) with Annex I: a study on the given basis and date meets the Art. 1
    obligation when Art. 1 does not catch it or its structural GLP conditions are met. -/
def art1Satisfied (b : Basis) (d : Date) (s : Study) : Bool :=
  !art1Applies b d || studyCompliant s

/-! ## Annex I, Section II, 10: archives -/

/-- Annex I, Section II, 10.1(a) to (g): the materials retained in the archives. -/
inductive ArchiveItem where
  /-- 10.1(a): study plan, raw data, samples, specimens and final report. -/
  | studyRecords
  /-- 10.1(b): QA inspection records and master schedules. -/
  | qaRecords
  /-- 10.1(c): personnel qualifications, training, experience, job descriptions. -/
  | personnelRecords
  /-- 10.1(d): apparatus maintenance and calibration. -/
  | apparatusRecords
  /-- 10.1(e): validation of computerised systems. -/
  | validationRecords
  /-- 10.1(f): historical file of SOPs. -/
  | sopHistory
  /-- 10.1(g): environmental monitoring records. -/
  | environmentalMonitoring
  deriving DecidableEq, Repr

/-- Annex I, Section II, 10.1: all seven categories. -/
def allArchiveItems : List ArchiveItem :=
  [.studyRecords, .qaRecords, .personnelRecords, .apparatusRecords, .validationRecords,
   .sopHistory, .environmentalMonitoring]

/-- Annex I, Section II, 10.1 last subparagraph: disposal of samples and specimens on day `d`;
    `retentionEnd` is the period set by the authorities, if any. -/
def disposalCompliant (d : Date) (retentionEnd : Option Date)
    (justifiedDocumented dispositionDocumented : Bool) : Bool :=
  match retentionEnd with
  | none => dispositionDocumented
  | some e => if d < e then justifiedDocumented else true

/-- Annex I, Section II, 10.1: after the retention period, disposal needs no justification. -/
theorem disposal_after_period {d e : Date} (h : e ≤ d) (j x : Bool) :
    disposalCompliant d (some e) j x = true := by
  simp only [disposalCompliant]
  have : ¬ d < e := fun hlt => absurd (Nat.lt_of_lt_of_le hlt h) (Nat.lt_irrefl _)
  simp [this]

/-- Annex I, Section II, 10.4: who keeps the archive. -/
inductive Custodian where
  /-- 10.1: the test facility. -/
  | testFacility
  /-- 10.4 (see Assumptions): the legal successor. -/
  | legalSuccessor
  /-- 10.4: the sponsor(s) of the study. -/
  | sponsor
  deriving DecidableEq, Repr

/-- Annex I, Section II, 10.4: custody of the archive. -/
def custodian (outOfBusiness hasSuccessor : Bool) : Custodian :=
  if !outOfBusiness then .testFacility else if hasSuccessor then .legalSuccessor else .sponsor

/-- Annex I, Section II, 10.4: the archive goes to the sponsor exactly when the facility goes out
    of business without a legal successor. -/
theorem custodian_sponsor_iff (o s : Bool) :
    custodian o s = .sponsor ↔ (o = true ∧ s = false) := by
  cases o <;> cases s <;> simp [custodian]

/-! ## Art. 8 -/

/-- Art. 8: the Directive is addressed to the Member States. -/
def addressees : String := "the Member States"

end EuLaw.Chemicals.GLP
