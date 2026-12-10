import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2016/679 (GDPR): transfers to third countries, Chapter V (Arts. 44 to 49)

Source: OJ L 119, 4.5.2016, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>, unamended as of
10 December 2026 (EUR-Lex lists only corrigenda; the Digital Omnibus proposal COM(2025) 837 is not
adopted and does not touch Chapter V).

* Art. 45(1): a transfer may take place where the Commission has decided that the third country, a
  territory or one or more specified sectors within it, or the international organisation ensures
  an adequate level of protection. No specific authorisation is needed.
* Art. 46(1): in the absence of an adequacy decision, a transfer may take place only if the
  controller or processor has provided appropriate safeguards, and on condition that enforceable
  data subject rights and effective legal remedies are available. Art. 46(2) lists the
  safeguards that need no authorisation: (a) a legally binding instrument between public bodies,
  (b) binding corporate rules (Art. 47), (c) standard data protection clauses adopted by the
  Commission (currently Implementing Decision (EU) 2021/914 of 4 June 2021), (d) standard clauses
  adopted by a supervisory authority and approved by the Commission, (e) an approved code of
  conduct, (f) an approved certification mechanism, (e) and (f) together with binding and
  enforceable commitments of the importer. Art. 46(3): (a) ad hoc contractual clauses and
  (b) administrative arrangements between public bodies, subject to authorisation by the
  competent supervisory authority.
* Art. 47(1): binding corporate rules are approved by the competent supervisory authority in
  accordance with the consistency mechanism.
* Art. 48: a judgment or administrative decision of a third country requiring a transfer may be
  recognised or enforced only if based on an international agreement (such as a mutual legal
  assistance treaty), without prejudice to the other grounds of Chapter V.
* Art. 49(1) first subparagraph: in the absence of an adequacy decision or of appropriate
  safeguards, a transfer may take place only on one of the conditions (a) to (g). Second
  subparagraph: if none of those applies, a transfer may take place only if it is not repetitive,
  concerns only a limited number of data subjects, is necessary for compelling legitimate interests
  of the controller not overridden by the interests or rights of the data subject, and the
  controller has assessed all the circumstances and provided suitable safeguards; the controller
  informs the supervisory authority and the data subject. Art. 49(2): a transfer from a register
  does not involve the entire register. Art. 49(3): points (a), (b), (c) and the second
  subparagraph do not apply to public authorities in the exercise of their public powers.
  Art. 49(4): the public interest of point (d) is recognised in Union or Member State law.

## Case law

* Schrems I, C-362/14, judgment of 6 October 2015, ECLI:EU:C:2015:650: Safe Harbour decision
  2000/520/EC invalid.
* Schrems II, C-311/18, judgment of 16 July 2020, ECLI:EU:C:2020:559: the Privacy Shield decision
  (EU) 2016/1250 invalid; the standard contractual clauses decision 2010/87/EU valid, but the
  exporter must verify, case by case, whether the law and practice of the third country ensure
  a level of protection essentially equivalent to that in the Union, if necessary with
  supplementary measures, and otherwise suspend or end the transfer (paras. 134, 135, 142). The
  EDPB Recommendations 01/2020 (version 2.0 of 18 June 2021) apply this "transfer impact
  assessment" to every Art. 46 tool. Here it is `Transfer.tia`.
* Latombe v Commission, T-553/23, General Court judgment of 3 September 2025: action for annulment of the EU-US Data Privacy Framework decision
  (EU) 2023/1795 dismissed. Appeal C-703/25 P, lodged 31 October 2025, pending before the Court
  of Justice as of 10 December 2026 (no judgment found). The decision stays in force meanwhile.

## Adequacy decisions in force (`adequacyDecisions`)

From the Commission's page "Adequacy decisions"
(<https://commission.europa.eu/law/law-topic/data-protection/international-dimension-data-protection/adequacy-decisions_en>,
consulted 10 December 2026), with decision numbers from EUR-Lex: Andorra, Argentina, Brazil,
Canada (commercial organisations), Faroe Islands, Guernsey, Israel, Isle of Man, Japan, Jersey,
New Zealand, Republic of Korea, Switzerland, United Kingdom, United States (organisations in the
Data Privacy Framework), Uruguay, and the European Patent Organisation (the first international
organisation). The eleven decisions adopted under Directive 95/46/EC remain in force under
Art. 45(9) (as amended by Implementing Decision (EU) 2016/2295) and were reviewed on
15 January 2024. Recent changes:

* European Patent Organisation: Implementing Decision (EU) 2025/1382 of 15 July 2025.
* United Kingdom: Implementing Decision (EU) 2021/1772 of 28 June 2021, extended by (EU) 2025/1226
  of 24 June 2025 to 27 December 2025, then renewed by (EU) 2025/2574 of 19 December 2025 until
  27 December 2031.
* Brazil: Implementing Decision (EU) 2026/179 of 26 January 2026 (OJ L 28.1.2026); mutual
  adequacy with ANPD Resolution CD/ANPD No. 32/2026.
* Republic of Korea: first periodic review concluded 23 July 2026, decision maintained.
* Kenya: joint statement of 16 November 2026 on a mutual adequacy arrangement; no decision is
  adopted, so Kenya is not listed.

Decisions are under the GDPR only: the separate decisions under the Law Enforcement Directive
(EU) 2016/680 (United Kingdom) are out of scope.

Assumptions:
* A decision applies from its adoption date (decisions take effect on notification to the
  Member States, which happens on adoption) and until its expiry date, if any, inclusive.
* Limited decisions are modelled by the importer's position: Canada covers recipients subject to
  PIPEDA; Japan covers business operators subject to the APPI with the Supplementary Rules; Korea
  covers processing subject to PIPA (excluding credit information processed by institutions
  supervised by the Financial Services Commission); the United States covers organisations
  certified under the EU-US Data Privacy Framework (`Importer.dpfCertified`). For the first three,
  `Importer.withinScope` says whether the importer falls within the decision.
* Whether the transfer impact assessment is positive, whether the importer is within a sector,
  whether a derogation's necessity test is met, are inputs.
* The exporter is a controller or processor subject to the GDPR and the destination is outside
  the EEA (Iceland, Liechtenstein and Norway apply the GDPR through the EEA Agreement and are not
  third countries).

Not modelled: onward transfers; Art. 46(5) (old authorisations and decisions under Directive
95/46/EC); the content of binding corporate rules (Art. 47(2)); the modules of the 2021 standard
contractual clauses and the Commission's view that they are not for importers already subject to
the GDPR under Art. 3(2); Art. 49(5) national limits; Art. 49(6) documentation; Art. 50
(international cooperation); the separate clauses for Art. 28 contracts (Implementing Decision
(EU) 2021/915).
-/

namespace EuLaw.GDPR.Transfers

open EuLaw.Time

/-! ## Destinations and adequacy decisions (Art. 45) -/

/-- A third country, territory or international organisation. -/
inductive Destination where
  | andorra | argentina | brazil | canada | faroeIslands | guernsey | israel | isleOfMan | japan
  | jersey | newZealand | korea | switzerland | unitedKingdom | unitedStates | uruguay
  | europeanPatentOrganisation
  /-- Any other third country or international organisation (no adequacy decision). -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- What part of the destination an adequacy decision covers. -/
inductive Scope where
  /-- The whole country, territory or organisation. -/
  | whole
  /-- A sector or a category of recipients only (Canada, Japan, Korea). -/
  | sectoral (description : String)
  /-- United States: organisations certified under the EU-US Data Privacy Framework. -/
  | dpfCertified
  deriving DecidableEq, Repr

/-- A Commission adequacy decision under Art. 45(3) (or Art. 25(6) of Directive 95/46/EC). -/
structure AdequacyDecision where
  destination : Destination
  /-- The act, by number. -/
  act : String
  /-- Date of adoption. -/
  adopted : Date
  scope : Scope := .whole
  /-- Last day of validity, if the decision has a sunset clause. -/
  expires : Option Date := none
  deriving DecidableEq, Repr

/-- The adequacy decisions in force on 10 December 2026 (sources in the module docstring). -/
def adequacyDecisions : List AdequacyDecision := [
  { destination := .andorra, act := "Commission Decision 2010/625/EU", adopted := ⟨2010, 10, 19⟩ },
  { destination := .argentina, act := "Commission Decision 2003/490/EC",
    adopted := ⟨2003, 6, 30⟩ },
  { destination := .brazil, act := "Commission Implementing Decision (EU) 2026/179",
    adopted := ⟨2026, 1, 26⟩ },
  { destination := .canada, act := "Commission Decision 2002/2/EC", adopted := ⟨2001, 12, 20⟩,
    scope := .sectoral "recipients subject to PIPEDA" },
  { destination := .faroeIslands, act := "Commission Decision 2010/146/EU",
    adopted := ⟨2010, 3, 5⟩ },
  { destination := .guernsey, act := "Commission Decision 2003/821/EC",
    adopted := ⟨2003, 11, 21⟩ },
  { destination := .israel, act := "Commission Decision 2011/61/EU", adopted := ⟨2011, 1, 31⟩ },
  { destination := .isleOfMan, act := "Commission Decision 2004/411/EC",
    adopted := ⟨2004, 4, 28⟩ },
  { destination := .japan, act := "Commission Implementing Decision (EU) 2019/419",
    adopted := ⟨2019, 1, 23⟩,
    scope := .sectoral "business operators subject to the APPI and the Supplementary Rules" },
  { destination := .jersey, act := "Commission Decision 2008/393/EC", adopted := ⟨2008, 5, 8⟩ },
  { destination := .newZealand, act := "Commission Implementing Decision 2013/65/EU",
    adopted := ⟨2012, 12, 19⟩ },
  { destination := .korea, act := "Commission Implementing Decision (EU) 2022/254",
    adopted := ⟨2021, 12, 17⟩, scope := .sectoral "processing subject to PIPA" },
  { destination := .switzerland, act := "Commission Decision 2000/518/EC",
    adopted := ⟨2000, 7, 26⟩ },
  { destination := .unitedKingdom,
    act := "Commission Implementing Decision (EU) 2021/1772, as amended by (EU) 2025/2574",
    adopted := ⟨2021, 6, 28⟩, expires := some ⟨2031, 12, 27⟩ },
  { destination := .unitedStates, act := "Commission Implementing Decision (EU) 2023/1795",
    adopted := ⟨2023, 7, 10⟩, scope := .dpfCertified },
  { destination := .uruguay, act := "Commission Implementing Decision 2012/484/EU",
    adopted := ⟨2012, 8, 21⟩ },
  { destination := .europeanPatentOrganisation,
    act := "Commission Implementing Decision (EU) 2025/1382", adopted := ⟨2025, 7, 15⟩ }
]

/-- A decision declared invalid by the Court of Justice: last day in force and judgment. -/
structure InvalidatedDecision where
  decision : AdequacyDecision
  lastDayInForce : Date
  judgment : String
  deriving Repr

/-- Earlier US decisions, invalid since the Schrems judgments (not used by `adequate`). -/
def invalidatedDecisions : List InvalidatedDecision := [
  { decision :=
      { destination := .unitedStates, act := "Commission Decision 2000/520/EC (Safe Harbour)",
        adopted := ⟨2000, 7, 26⟩, scope := .dpfCertified },
    lastDayInForce := ⟨2015, 10, 5⟩, judgment := "C-362/14 Schrems, ECLI:EU:C:2015:650" },
  { decision :=
      { destination := .unitedStates,
        act := "Commission Implementing Decision (EU) 2016/1250 (Privacy Shield)",
        adopted := ⟨2016, 7, 12⟩, scope := .dpfCertified },
    lastDayInForce := ⟨2020, 7, 15⟩,
    judgment := "C-311/18 Facebook Ireland and Schrems, ECLI:EU:C:2020:559" }
]

/-- The recipient of the data in the third country. -/
structure Importer where
  /-- Certified under the EU-US Data Privacy Framework (on the Department of Commerce list). -/
  dpfCertified : Bool := false
  /-- Within the sector or category covered by a sectoral decision. -/
  withinScope : Bool := true
  deriving DecidableEq, Repr

def Scope.covers (s : Scope) (i : Importer) : Bool :=
  match s with
  | .whole => true
  | .sectoral _ => i.withinScope
  | .dpfCertified => i.dpfCertified

def AdequacyDecision.inForce (d : AdequacyDecision) (date : Date) : Bool :=
  decide (d.adopted ≤ date) && match d.expires with
    | none => true
    | some e => decide (date ≤ e)

/-- The adequacy decision applying to a transfer, if any. -/
def adequacyFor (dest : Destination) (imp : Importer) (date : Date) : Option AdequacyDecision :=
  adequacyDecisions.find? fun d => d.destination == dest && d.inForce date && d.scope.covers imp

/-! ## Appropriate safeguards (Arts. 46 and 47) -/

/-- Art. 46(2) and (3): appropriate safeguards. -/
inductive Safeguard where
  /-- 46(2)(a) legally binding and enforceable instrument between public authorities or bodies. -/
  | publicBodiesInstrument
  /-- 46(2)(b) binding corporate rules, approved under Art. 47(1). -/
  | bindingCorporateRules (approved : Bool)
  /-- 46(2)(c) standard contractual clauses adopted by the Commission (Implementing Decision
      (EU) 2021/914). -/
  | commissionSCCs
  /-- 46(2)(d) standard clauses adopted by a supervisory authority, approved by the Commission. -/
  | authoritySCCs
  /-- 46(2)(e) approved code of conduct with binding and enforceable commitments of the importer. -/
  | codeOfConduct
  /-- 46(2)(f) approved certification with binding and enforceable commitments of the importer. -/
  | certification
  /-- 46(3)(a) ad hoc contractual clauses, with the authorisation of the supervisory authority. -/
  | adHocClauses (authorised : Bool)
  /-- 46(3)(b) administrative arrangements between public bodies, with authorisation. -/
  | administrativeArrangement (authorised : Bool)
  deriving DecidableEq, Repr

/-- The safeguard is available as such: BCRs approved, Art. 46(3) tools authorised. -/
def Safeguard.inPlace : Safeguard → Bool
  | .bindingCorporateRules approved => approved
  | .adHocClauses authorised | .administrativeArrangement authorised => authorised
  | _ => true

/-- Schrems II: outcome of the exporter's assessment of the law and practice of the destination. -/
inductive TIAOutcome where
  | notDone
  /-- Law and practice do not impinge on the safeguards: essentially equivalent protection. -/
  | essentiallyEquivalent
  /-- Essentially equivalent protection thanks to effective supplementary measures. -/
  | equivalentWithSupplementaryMeasures
  /-- Not essentially equivalent, even with supplementary measures: the transfer must stop. -/
  | notEquivalent
  deriving DecidableEq, Repr

/-- Art. 46(1) as read in Schrems II: enforceable rights and effective remedies are available. -/
def TIAOutcome.positive : TIAOutcome → Bool
  | .essentiallyEquivalent | .equivalentWithSupplementaryMeasures => true
  | _ => false

/-! ## Derogations (Art. 49) -/

/-- Art. 49(1) first subparagraph, points (a) to (g). -/
inductive Derogation where
  /-- (a) explicit consent after information on the risks of the transfer. -/
  | explicitConsent (informedOfRisks : Bool)
  /-- (b) necessary for a contract with the data subject or pre-contractual measures. -/
  | contractWithDataSubject
  /-- (c) necessary for a contract concluded in the interest of the data subject. -/
  | contractInInterestOfDataSubject
  /-- (d) important reasons of public interest, recognised in Union or Member State law
      (Art. 49(4)). -/
  | publicInterest (recognisedInLaw : Bool)
  /-- (e) establishment, exercise or defence of legal claims. -/
  | legalClaims
  /-- (f) vital interests, where the data subject is incapable of giving consent. -/
  | vitalInterests
  /-- (g) from a public register, under the conditions for consultation; never the entire
      register or entire categories of its data (Art. 49(2)). -/
  | publicRegister (entireRegister : Bool)
  deriving DecidableEq, Repr

/-- Art. 49(3): points (a), (b) and (c) are not for public authorities exercising public powers. -/
def Derogation.privateOnly : Derogation → Bool
  | .explicitConsent _ | .contractWithDataSubject | .contractInInterestOfDataSubject => true
  | _ => false

/-- The conditions attached to each point are met. -/
def Derogation.conditionsMet : Derogation → Bool
  | .explicitConsent informed => informed
  | .publicInterest recognised => recognised
  | .publicRegister entire => !entire
  | _ => true

/-- Art. 49(1) second subparagraph: the compelling legitimate interests derogation. -/
structure CompellingInterests where
  notRepetitive : Bool
  limitedNumberOfDataSubjects : Bool
  /-- Necessary for compelling legitimate interests not overridden by those of the data
      subject. -/
  compellingAndNotOverridden : Bool
  /-- All circumstances assessed and suitable safeguards provided. -/
  assessedWithSuitableSafeguards : Bool
  authorityInformed : Bool
  dataSubjectInformed : Bool
  deriving DecidableEq, Repr

def CompellingInterests.met (c : CompellingInterests) : Bool :=
  c.notRepetitive && c.limitedNumberOfDataSubjects && c.compellingAndNotOverridden &&
    c.assessedWithSuitableSafeguards && c.authorityInformed && c.dataSubjectInformed

/-! ## Foreign judgments (Art. 48) -/

/-- A judgment or administrative decision of a third country requiring a transfer. -/
structure ForeignOrder where
  /-- Based on an international agreement (such as an MLAT) in force between the third country
      and the Union or the Member State. -/
  internationalAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 48: the order may be recognised or enforced. -/
def ForeignOrder.recognised (o : ForeignOrder) : Bool := o.internationalAgreement

/-! ## Transfers -/

/-- A transfer, or a set of transfers, of personal data. -/
structure Transfer where
  destination : Destination
  importer : Importer := {}
  date : Date
  /-- Safeguards put in place by the exporter. -/
  safeguards : List Safeguard := []
  /-- Schrems II transfer impact assessment. -/
  tia : TIAOutcome := .notDone
  /-- Derogations of Art. 49(1) first subparagraph whose facts are present. -/
  derogations : List Derogation := []
  /-- The compelling legitimate interests derogation, if invoked. -/
  compelling : Option CompellingInterests := none
  /-- The exporter is a public authority acting in the exercise of its public powers. -/
  publicAuthorityPowers : Bool := false
  /-- The transfer is requested by a foreign judgment or decision (Art. 48). -/
  foreignOrder : Option ForeignOrder := none
  deriving Repr

/-- Art. 45: an adequacy decision covers the transfer. -/
def adequate (t : Transfer) : Bool := (adequacyFor t.destination t.importer t.date).isSome

/-- Art. 46, with Art. 47 and Schrems II: a safeguard is in place and the assessment is
    positive. -/
def safeguarded (t : Transfer) : Bool := t.safeguards.any Safeguard.inPlace && t.tia.positive

/-- A derogation of Art. 49(1) first subparagraph, applicable to this exporter. -/
def derogationApplies (t : Transfer) (d : Derogation) : Bool :=
  d.conditionsMet && !(t.publicAuthorityPowers && d.privateOnly)

/-- Art. 49(1) second subparagraph: only if no point (a) to (g) applies, and not for public
    authorities exercising public powers (Art. 49(3)). -/
def compellingApplies (t : Transfer) : Bool :=
  !t.derogations.any (derogationApplies t) && !t.publicAuthorityPowers &&
    match t.compelling with
    | some c => c.met
    | none => false

/-- Art. 49: available only in the absence of an adequacy decision and of appropriate
    safeguards. -/
def art49Available (t : Transfer) : Bool :=
  !adequate t && !safeguarded t && (t.derogations.any (derogationApplies t) || compellingApplies t)

/-- The ground of Chapter V on which a transfer rests. -/
inductive Ground where
  | adequacy (act : String)
  | safeguards
  | derogation (d : Derogation)
  | compellingInterests
  deriving DecidableEq, Repr

/-- Arts. 45, 46 and 49 in their order: the first ground that applies. -/
def ground (t : Transfer) : Option Ground :=
  match adequacyFor t.destination t.importer t.date with
  | some d => some (.adequacy d.act)
  | none =>
    if safeguarded t then some .safeguards
    else match t.derogations.find? (derogationApplies t) with
      | some d => some (.derogation d)
      | none => if compellingApplies t then some .compellingInterests else none

/-- Art. 44: the transfer complies with Chapter V. A foreign order is not a ground in itself
    (Art. 48): `foreignOrder` plays no role here. -/
def transferLawful (t : Transfer) : Bool := (ground t).isSome

/-! ## Theorems -/

theorem transferLawful_iff (t : Transfer) :
    transferLawful t = (adequate t || safeguarded t || art49Available t) := by
  unfold transferLawful ground art49Available adequate
  cases adequacyFor t.destination t.importer t.date with
  | some d => rfl
  | none =>
    simp only [Option.isSome_none, Bool.not_false, Bool.true_and, Bool.false_or]
    cases safeguarded t with
    | true => rfl
    | false =>
      simp only [Bool.not_false, Bool.true_and, Bool.false_or, Bool.false_eq_true, ite_false]
      cases hf : t.derogations.find? (derogationApplies t) with
      | some d =>
        have hd := List.find?_some hf
        have hm := List.mem_of_find?_eq_some hf
        have : t.derogations.any (derogationApplies t) = true := List.any_eq_true.mpr ⟨d, hm, hd⟩
        simp [this]
      | none =>
        have hany : t.derogations.any (derogationApplies t) = false := by
          simp only [List.any_eq_false]
          intro x hx
          simpa using List.find?_eq_none.mp hf x hx
        simp only [hany, Bool.false_or]
        cases compellingApplies t <;> rfl

/-- Order of precedence: Art. 49 is used only if there is no adequacy decision and no
    appropriate safeguard. -/
theorem art49_only_without_45_46 (t : Transfer) (h : art49Available t = true) :
    adequate t = false ∧ safeguarded t = false := by
  simp only [art49Available, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.1.1, h.1.2⟩

/-- The same for the ground chosen: a derogation is the ground only without adequacy and
    safeguards. -/
theorem ground_derogation (t : Transfer) {g : Ground} (h : ground t = some g)
    (hg : g = .compellingInterests ∨ ∃ d, g = .derogation d) :
    adequate t = false ∧ safeguarded t = false := by
  unfold ground at h
  unfold adequate
  cases ha : adequacyFor t.destination t.importer t.date with
  | some d =>
    rw [ha] at h; cases h
    rcases hg with hg | ⟨_, hg⟩ <;> cases hg
  | none =>
    simp only [ha] at h
    refine ⟨rfl, ?_⟩
    cases hs : safeguarded t
    · rfl
    · simp only [hs, ite_true] at h; cases h; rcases hg with hg | ⟨_, hg⟩ <;> cases hg

/-- An adequacy decision makes the transfer lawful without any safeguard or derogation. -/
theorem adequacy_needs_no_safeguards (t : Transfer) (h : adequate t = true) :
    transferLawful
      { t with
        safeguards := [], tia := .notDone, derogations := [], compelling := none } = true := by
  rw [transferLawful_iff]; simp only [adequate] at h ⊢; simp [h]

/-- Every adequacy decision in force covers some destination with any importer in scope. -/
theorem adequate_of_mem (t : Transfer) (d : AdequacyDecision) (hd : d ∈ adequacyDecisions)
    (hdest : d.destination = t.destination) (hf : d.inForce t.date = true)
    (hs : d.scope.covers t.importer = true) : adequate t = true := by
  unfold adequate adequacyFor
  rw [Option.isSome_iff_exists]
  cases h : adequacyDecisions.find? (fun d => d.destination == t.destination &&
      d.inForce t.date && d.scope.covers t.importer) with
  | some x => exact ⟨x, rfl⟩
  | none =>
    have := List.find?_eq_none.mp h d hd
    simp [hdest, hf, hs] at this

/-- The only adequacy decision for the United States requires DPF certification. -/
theorem us_adequacy_needs_dpf (imp : Importer) (date : Date) (h : imp.dpfCertified = false) :
    adequacyFor .unitedStates imp date = none := by
  unfold adequacyFor
  apply List.find?_eq_none.mpr
  intro d hd
  simp only [adequacyDecisions, List.mem_cons, List.mem_nil_iff, or_false] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl <;> simp [Scope.covers, h]

/-- A transfer to a US importer not certified under the DPF needs Art. 46 safeguards or an
    Art. 49 derogation. -/
theorem us_non_dpf_needs_46_or_49 (t : Transfer) (hd : t.destination = .unitedStates)
    (hc : t.importer.dpfCertified = false) (h : transferLawful t = true) :
    safeguarded t = true ∨ art49Available t = true := by
  have ha : adequate t = false := by
    simp [adequate, hd, us_adequacy_needs_dpf t.importer t.date hc]
  rw [transferLawful_iff, ha] at h
  simpa using h

/-- Without adequacy, standard contractual clauses alone are not enough: the transfer impact
    assessment must be positive (Schrems II). -/
theorem sccs_need_tia (t : Transfer) (h : t.tia.positive = false) : safeguarded t = false := by
  simp [safeguarded, h]

/-- Art. 49(3): a public authority exercising public powers cannot rely on explicit consent. -/
theorem public_authority_no_consent (t : Transfer) (h : t.publicAuthorityPowers = true)
    (b : Bool) : derogationApplies t (.explicitConsent b) = false := by
  simp [derogationApplies, h, Derogation.privateOnly]

/-- Art. 48: a foreign order never changes whether the transfer is lawful. -/
theorem foreignOrder_irrelevant (t : Transfer) (o : Option ForeignOrder) :
    transferLawful { t with foreignOrder := o } = transferLawful t := rfl

/-! ## Data checks -/

#guard adequacyDecisions.length == 17
#guard invalidatedDecisions.all fun i => decide (i.lastDayInForce < ⟨2023, 7, 10⟩)
-- Every decision was adopted before 10 December 2026 and is in force on that day.
#guard adequacyDecisions.all fun d => d.inForce ⟨2026, 12, 10⟩
-- The UK decision lapses after 27 December 2031 unless renewed.
#guard (adequacyFor .unitedKingdom {} ⟨2031, 12, 27⟩).isSome
#guard (adequacyFor .unitedKingdom {} ⟨2031, 12, 28⟩).isNone
-- Brazil only from 26 January 2026.
#guard (adequacyFor .brazil {} ⟨2026, 1, 25⟩).isNone
#guard (adequacyFor .brazil {} ⟨2026, 1, 26⟩).isSome

end EuLaw.GDPR.Transfers
