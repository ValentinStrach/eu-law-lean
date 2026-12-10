/-!
# Regulation (EU) 2016/679 (GDPR): lawfulness of processing, Arts. 6 to 9

Source: OJ L 119, 4.5.2016, p. 1,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32016R0679>, unamended as of
10 December 2026 (EUR-Lex lists only corrigenda). The Digital Omnibus proposal COM(2025) 837
would, among other things, add rules on processing for AI development and on terminal equipment
(new Arts. 88a, 88b); it is not adopted and not modelled.

* Art. 6(1): processing is lawful only if at least one of the bases (a) to (f) applies.
  Last subparagraph: point (f) does not apply to processing by public authorities in the
  performance of their tasks.
* Art. 7(3): consent can be withdrawn at any time; withdrawal does not affect the lawfulness of
  processing based on consent before its withdrawal.
* Art. 8(1): where point (a) of Art. 6(1) applies, for information society services offered
  directly to a child, the child's own consent suffices from 16; below that age, consent must be
  given or authorised by the holder of parental responsibility. Member States may lower the age,
  not below 13 (`digitalConsentAge`).
* Art. 9(1) and (2): processing of special categories of data is prohibited unless one of the
  conditions (a) to (j) of Art. 9(2) applies, in addition to an Art. 6(1) basis (recital 51:
  "In addition to the specific requirements for such processing, the general principles and
  other rules of this Regulation should apply, in particular as regards the conditions for
  lawful processing").

## National ages of digital consent (Art. 8(1))

From the country list of GDPR Local, "Digital Age of Consent under the GDPR" (updated
15 October 2026), <https://gdprlocal.com/digital-age-of-consent-under-the-gdpr/>, which cites the
national provision for each Member State, with one correction: that page still gives 16 for
Slovenia pending a new law, but Slovenia's Personal Data Protection Act ZVOP-2 (Uradni list RS
163/2022, in force 26 January 2023), Art. 8, sets 15 (see e.g.
<https://www.k-p.si/en/zvop-2-eng/>). The values agree with the Bird & Bird and White & Case
national guides. National law can change: re-check before relying on a value.

Assumptions:
* The facts that make a basis of Art. 6(1)(b) to (f) or a condition of Art. 9(2)(b) to (j) apply
  (necessity, the balancing test of point (f), the Union or Member State law required by points
  (c), (e) and Art. 9(2)(b), (g) to (j)) are inputs: `Processing.grounds` lists those that hold.
* Consent (Art. 6(1)(a)) is valid at a moment if it was given at or before it and not withdrawn
  at or before it. The conditions of Arts. 4(11) and 7(1), (2) and (4) (freely given, specific,
  informed, unambiguous) are assumed met when consent is recorded.
* Art. 9(2)(a) requires explicit consent that is also valid in the sense above. The exception
  where Union or Member State law says the prohibition may not be lifted by consent is a flag.
* Which Member State's age applies to a child (the controller's establishment or the child's
  residence) is not settled by the text; it is an input.
* Time is a natural number in any unit (for example `Date.toDays`).

Not modelled: Art. 6(2) to (4) (national specifications, legal basis in law, compatible further
processing); Art. 7(1), (2), (4); Art. 8(2) (verification) and 8(3) (contract law); Art. 9(3)
(professional secrecy for point (h)) and 9(4) (national conditions on genetic, biometric and
health data); Art. 10 (criminal convictions); the principles of Art. 5 and the other conditions
for lawful processing elsewhere in the Regulation.
-/

namespace EuLaw.GDPR.LawfulBasis

/-! ## Bases and conditions -/

/-- Art. 6(1): the lawful bases. -/
inductive Basis where
  /-- (a) consent to processing for one or more specific purposes. -/
  | a_consent
  /-- (b) necessary for the performance of a contract with the data subject, or pre-contract
      steps at their request. -/
  | b_contract
  /-- (c) necessary for compliance with a legal obligation of the controller. -/
  | c_legalObligation
  /-- (d) necessary to protect vital interests of the data subject or another natural person. -/
  | d_vitalInterests
  /-- (e) necessary for a task in the public interest or in the exercise of official authority. -/
  | e_publicTask
  /-- (f) necessary for legitimate interests not overridden by the data subject's interests. -/
  | f_legitimateInterests
  deriving DecidableEq, Repr

/-- All bases of Art. 6(1). -/
def Basis.all : List Basis :=
  [.a_consent, .b_contract, .c_legalObligation, .d_vitalInterests, .e_publicTask,
    .f_legitimateInterests]

theorem Basis.mem_all (b : Basis) : b ∈ Basis.all := by cases b <;> decide

/-- Art. 9(2): conditions lifting the prohibition of Art. 9(1). -/
inductive Art9Condition where
  /-- (a) explicit consent, unless law provides the prohibition may not be lifted. -/
  | a_explicitConsent
  /-- (b) obligations and rights in employment, social security and social protection law. -/
  | b_employment
  /-- (c) vital interests, where the data subject is incapable of giving consent. -/
  | c_vitalInterests
  /-- (d) legitimate activities of a not-for-profit body with a political, philosophical,
      religious or trade union aim, as regards its members. -/
  | d_notForProfit
  /-- (e) data manifestly made public by the data subject. -/
  | e_manifestlyPublic
  /-- (f) legal claims, or courts acting in their judicial capacity. -/
  | f_legalClaims
  /-- (g) substantial public interest on the basis of law. -/
  | g_substantialPublicInterest
  /-- (h) preventive or occupational medicine, medical diagnosis, health or social care. -/
  | h_healthCare
  /-- (i) public interest in the area of public health. -/
  | i_publicHealth
  /-- (j) archiving in the public interest, scientific or historical research, statistics. -/
  | j_archivingResearch
  deriving DecidableEq, Repr

/-- All conditions of Art. 9(2). -/
def Art9Condition.all : List Art9Condition :=
  [.a_explicitConsent, .b_employment, .c_vitalInterests, .d_notForProfit, .e_manifestlyPublic,
    .f_legalClaims, .g_substantialPublicInterest, .h_healthCare, .i_publicHealth,
    .j_archivingResearch]

theorem Art9Condition.mem_all (c : Art9Condition) : c ∈ Art9Condition.all := by
  cases c <;> decide

/-! ## Art. 8: the age of digital consent -/

/-- The 27 Member States. -/
inductive MemberState where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | GR | HU | IE
  | IT | LV | LT | LU | MT | NL | PL | PT | RO | SK | SI | ES | SE
  deriving DecidableEq, Repr

/-- All Member States. -/
def MemberState.all : List MemberState :=
  [.AT, .BE, .BG, .HR, .CY, .CZ, .DK, .EE, .FI, .FR, .DE, .GR, .HU, .IE,
    .IT, .LV, .LT, .LU, .MT, .NL, .PL, .PT, .RO, .SK, .SI, .ES, .SE]

/-- Art. 8(1): the age from which a child's own consent suffices, by Member State (source in
    the module docstring; national provision in brackets). -/
def digitalConsentAge : MemberState → Nat
  | .AT => 14  -- Datenschutzgesetz § 4(4)
  | .BE => 13  -- Act of 30 July 2018, Art. 7
  | .BG => 14  -- Personal Data Protection Act, Art. 25c
  | .HR => 16  -- Act on the Implementation of the GDPR, Art. 19
  | .CY => 14  -- Law 125(I)/2018, Art. 8(1)
  | .CZ => 15  -- Act No. 110/2019, § 7
  | .DK => 13  -- Act No. 502 of 23 May 2018, § 6(2)
  | .EE => 13  -- Personal Data Protection Act, § 8(1)
  | .FI => 13  -- Data Protection Act 1050/2018, § 5
  | .FR => 15  -- Loi n° 78-17, Art. 45
  | .DE => 16  -- no derogation: GDPR default
  | .GR => 15  -- Law 4624/2019, Art. 21
  | .HU => 16  -- no derogation: GDPR default
  | .IE => 16  -- Data Protection Act 2018, s. 31(1)
  | .IT => 14  -- Codice privacy, Art. 2-quinquies
  | .LV => 13  -- Personal Data Processing Law, s. 33
  | .LT => 14  -- Law on Legal Protection of Personal Data, Art. 6
  | .LU => 16  -- no derogation: GDPR default
  | .MT => 13  -- Data Protection Act (Cap. 586) and S.L. 586.11
  | .NL => 16  -- GDPR Implementation Act (UAVG), Art. 5
  | .PL => 16  -- no derogation: GDPR default
  | .PT => 13  -- Law 58/2019, Art. 16
  | .RO => 16  -- no derogation: GDPR default
  | .SK => 16  -- Act No. 18/2018, § 15
  | .SI => 15  -- ZVOP-2, Art. 8
  | .ES => 14  -- Organic Law 3/2018, Art. 7
  | .SE => 13  -- Act 2018:218, ch. 2 § 4

/-- Art. 8(1): every national age lies between 13 and 16. -/
theorem digitalConsentAge_bounds (ms : MemberState) :
    13 ≤ digitalConsentAge ms ∧ digitalConsentAge ms ≤ 16 := by
  cases ms <;> decide

/-! ## Processing -/

/-- Consent of the data subject (Arts. 6(1)(a), 7, 8, 9(2)(a)). -/
structure Consent where
  /-- When consent was given. -/
  givenAt : Nat
  /-- Art. 7(3): when it was withdrawn, if it was. -/
  withdrawnAt : Option Nat := none
  /-- Art. 9(2)(a): the consent is explicit. -/
  explicit : Bool := false
  /-- Art. 8(1): given or authorised by the holder of parental responsibility. -/
  parental : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1): the processing concerns an information society service offered directly to a
    child of the given age, under the law of the given Member State. -/
structure ChildContext where
  age : Nat
  memberState : MemberState
  deriving DecidableEq, Repr

/-- A processing operation. -/
structure Processing where
  /-- When the processing takes place. -/
  time : Nat
  /-- Consent recorded for this purpose, if any. -/
  consent : Option Consent := none
  /-- Bases of Art. 6(1)(b) to (f) whose conditions hold on the facts. -/
  grounds : List Basis := []
  /-- Art. 6(1) last subparagraph: a public authority acting in the performance of its tasks. -/
  publicAuthorityInTasks : Bool := false
  /-- Art. 8(1): an information society service offered directly to a child. -/
  child : Option ChildContext := none
  /-- Art. 9(1): special categories of personal data. -/
  specialCategory : Bool := false
  /-- Conditions of Art. 9(2)(b) to (j) that hold on the facts. -/
  art9Grounds : List Art9Condition := []
  /-- Art. 9(2)(a): Union or Member State law provides the prohibition may not be lifted by
      consent. -/
  consentCannotLift : Bool := false
  deriving Repr

/-- Art. 7(3): consent is in effect at time `t`: given, and not (yet) withdrawn. -/
def Consent.inEffect (c : Consent) (t : Nat) : Bool :=
  c.givenAt ≤ t && match c.withdrawnAt with
    | none => true
    | some w => t < w

/-- Art. 8(1): the consent covers the child (old enough, or parental consent). -/
def childOk (p : Processing) (c : Consent) : Bool :=
  match p.child with
  | none => true
  | some k => digitalConsentAge k.memberState ≤ k.age || c.parental

/-- Art. 6(1)(a), with Arts. 7(3) and 8(1): consent is a valid basis at the time of processing. -/
def consentValid (p : Processing) : Bool :=
  match p.consent with
  | none => false
  | some c => c.inEffect p.time && childOk p c

/-- Art. 6(1): whether a given basis applies. -/
def basisHolds (p : Processing) : Basis → Bool
  | .a_consent => consentValid p
  | .f_legitimateInterests => p.grounds.contains .f_legitimateInterests && !p.publicAuthorityInTasks
  | b => p.grounds.contains b

/-- The bases of Art. 6(1) that apply. -/
def bases (p : Processing) : List Basis := Basis.all.filter (basisHolds p)

/-- Art. 9(2): whether a condition applies. Point (a) needs valid, explicit consent. -/
def art9Holds (p : Processing) : Art9Condition → Bool
  | .a_explicitConsent =>
      !p.consentCannotLift && consentValid p && (p.consent.map (·.explicit)).getD false
  | c => p.art9Grounds.contains c

/-- Arts. 6(1) and 9: the processing is lawful. -/
def lawful (p : Processing) : Bool :=
  Basis.all.any (basisHolds p) && (!p.specialCategory || Art9Condition.all.any (art9Holds p))

/-! ## Theorems -/

/-- Art. 6(1): lawful processing has at least one basis. -/
theorem lawful_has_basis (p : Processing) (h : lawful p = true) : ∃ b, basisHolds p b = true := by
  simp only [lawful, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨⟨b, _, hb⟩, _⟩ := h
  exact ⟨b, hb⟩

/-- Art. 9: lawful processing of special categories meets a condition of Art. 9(2). -/
theorem lawful_special_has_art9 (p : Processing) (h : lawful p = true)
    (hs : p.specialCategory = true) : ∃ c, art9Holds p c = true := by
  simp only [lawful, hs, Bool.not_true, Bool.false_or, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨_, c, _, hc⟩ := h
  exact ⟨c, hc⟩

/-- Art. 6(1) last subparagraph: a public authority performing its tasks cannot rely on (f). -/
theorem publicAuthority_no_f (p : Processing) (h : p.publicAuthorityInTasks = true) :
    basisHolds p .f_legitimateInterests = false := by
  simp [basisHolds, h]

/-- Art. 6(1) last subparagraph: a public authority performing its tasks that has no basis other
    than (f) processes unlawfully. -/
theorem publicAuthority_not_solely_f (p : Processing) (h : p.publicAuthorityInTasks = true)
    (honly : ∀ b, basisHolds p b = true → b = .f_legitimateInterests) : lawful p = false := by
  cases hl : lawful p with
  | false => rfl
  | true =>
    obtain ⟨b, hb⟩ := lawful_has_basis p hl
    have := honly b hb
    subst this
    rw [publicAuthority_no_f p h] at hb
    cases hb

/-- `bases` lists exactly the bases that hold. -/
theorem mem_bases (p : Processing) (b : Basis) : b ∈ bases p ↔ basisHolds p b = true := by
  simp [bases, List.mem_filter, Basis.mem_all]

/-- Lawfulness depends on the consent only through its validity and whether it is explicit. -/
theorem lawful_consent_congr (p : Processing) (c₁ c₂ : Consent)
    (hv : consentValid { p with consent := some c₁ } = consentValid { p with consent := some c₂ })
    (he : c₁.explicit = c₂.explicit) :
    lawful { p with consent := some c₁ } = lawful { p with consent := some c₂ } := by
  have hb :
      basisHolds { p with consent := some c₁ } = basisHolds { p with consent := some c₂ } := by
    funext b; cases b <;> simp only [basisHolds, hv]
  have ha : art9Holds { p with consent := some c₁ } = art9Holds { p with consent := some c₂ } := by
    funext c; cases c <;> simp only [art9Holds, hv, Option.map_some, he]
  simp only [lawful, hb, ha]

/-- Art. 7(3): withdrawal does not affect the lawfulness of processing before the withdrawal:
    processing before it is lawful exactly when it would be had consent never been withdrawn. -/
theorem withdrawal_not_retroactive (p : Processing) (c : Consent) (w : Nat) (ht : p.time < w) :
    lawful { p with consent := some { c with withdrawnAt := some w } } =
      lawful { p with consent := some { c with withdrawnAt := none } } :=
  lawful_consent_congr p _ _ (by simp [consentValid, Consent.inEffect, childOk, ht]) rfl

/-- Art. 7(3): from withdrawal on, consent is no longer a basis. -/
theorem withdrawn_no_consent (p : Processing) (c : Consent) (w : Nat)
    (hc : p.consent = some c) (hw : c.withdrawnAt = some w) (ht : w ≤ p.time) :
    basisHolds p .a_consent = false := by
  simp [basisHolds, consentValid, hc, Consent.inEffect, hw]
  omega

/-- Art. 8(1): a child of 16 or more can consent alone in every Member State. -/
theorem sixteen_consents_alone (k : ChildContext) (hk : 16 ≤ k.age) (p : Processing)
    (hp : p.child = some k) (c : Consent) : childOk p c = true := by
  have := (digitalConsentAge_bounds k.memberState).2
  simp only [childOk, hp, Bool.or_eq_true, decide_eq_true_eq]
  exact Or.inl (by omega)

/-- Art. 8(1): below 13, parental consent is needed in every Member State. -/
theorem under_thirteen_needs_parent (k : ChildContext) (hk : k.age < 13) (p : Processing)
    (hp : p.child = some k) (c : Consent) (hpar : c.parental = false) : childOk p c = false := by
  have := (digitalConsentAge_bounds k.memberState).1
  simp only [childOk, hp, hpar, Bool.or_false, decide_eq_false_iff_not]
  omega

/-- Art. 9(2)(a): consent that is not explicit never lifts the prohibition by itself. -/
theorem nonExplicit_no_9_2_a (p : Processing) (c : Consent) (hc : p.consent = some c)
    (he : c.explicit = false) : art9Holds p .a_explicitConsent = false := by
  simp [art9Holds, hc, he]

/-! ## Tests -/

#guard MemberState.all.length == 27
#guard MemberState.all.all (fun ms => 13 ≤ digitalConsentAge ms && digitalConsentAge ms ≤ 16)
-- 8 Member States at 13, 6 at 14, 4 at 15, 9 at 16.
#guard (MemberState.all.filter (digitalConsentAge · == 13)).length == 8
#guard (MemberState.all.filter (digitalConsentAge · == 14)).length == 6
#guard (MemberState.all.filter (digitalConsentAge · == 15)).length == 4
#guard (MemberState.all.filter (digitalConsentAge · == 16)).length == 9

/-- A newsletter based on consent given on day 10. -/
def newsletter : Processing := { time := 20, consent := some { givenAt := 10 } }
#guard lawful newsletter
#guard bases newsletter == [.a_consent]
-- Before consent was given: no basis.
#guard !lawful { newsletter with time := 5 }

/-- Consent withdrawn on day 30 (Art. 7(3)). -/
def withdrawnNewsletter : Processing :=
  { newsletter with consent := some { givenAt := 10, withdrawnAt := some 30 } }
-- The sending on day 20 stays lawful; from day 30 it is not.
#guard lawful withdrawnNewsletter
#guard !lawful { withdrawnNewsletter with time := 30 }
-- An online shop keeps the invoice under its legal obligation (Art. 6(1)(c)) after withdrawal.
#guard lawful { withdrawnNewsletter with time := 40, grounds := [.c_legalObligation] }

/-- A social network relies on consent of a 14-year-old user (Art. 8). -/
def teenSignup (ms : MemberState) : Processing :=
  { time := 1, consent := some { givenAt := 0 }, child := some { age := 14, memberState := ms } }
#guard lawful (teenSignup .ES)    -- 14 in Spain
#guard lawful (teenSignup .BE)    -- 13 in Belgium
#guard !lawful (teenSignup .FR)   -- 15 in France
#guard !lawful (teenSignup .DE)   -- 16 in Germany
-- With parental authorisation it is lawful in Germany too.
#guard lawful { teenSignup .DE with consent := some { givenAt := 0, parental := true } }
-- Art. 8 concerns consent only: a contract basis does not depend on the age (Art. 8(3) leaves
-- the validity of the contract to national law, not modelled).
#guard lawful { teenSignup .DE with grounds := [.b_contract] }

/-- A tax office processing on the basis of legitimate interests only: unlawful (Art. 6(1)
    last subparagraph). -/
def taxOffice : Processing :=
  { time := 0, grounds := [.f_legitimateInterests], publicAuthorityInTasks := true }
#guard !lawful taxOffice
-- On its legal task (Art. 6(1)(e)), it is lawful.
#guard lawful { taxOffice with grounds := [.e_publicTask, .f_legitimateInterests] }
#guard bases { taxOffice with grounds := [.e_publicTask, .f_legitimateInterests] } ==
  [.e_publicTask]
-- A private company may rely on (f).
#guard lawful { taxOffice with publicAuthorityInTasks := false }

/-- A fitness app processing health data with ordinary (not explicit) consent: an Art. 6 basis
    but no Art. 9(2) condition. -/
def fitnessApp : Processing :=
  { time := 5, consent := some { givenAt := 1 }, specialCategory := true }
#guard !lawful fitnessApp
#guard lawful { fitnessApp with consent := some { givenAt := 1, explicit := true } }
-- National law that forbids lifting the prohibition by consent (Art. 9(2)(a)).
#guard !lawful
  { fitnessApp with consent := some { givenAt := 1, explicit := true }, consentCannotLift := true }

/-- A hospital: contract with the patient (Art. 6(1)(b)) and medical diagnosis (Art. 9(2)(h)). -/
def hospital : Processing :=
  { time := 0, grounds := [.b_contract], specialCategory := true, art9Grounds := [.h_healthCare] }
#guard lawful hospital
-- An Art. 9(2) condition alone is not enough: an Art. 6(1) basis is also needed.
#guard !lawful { hospital with grounds := [] }

end EuLaw.GDPR.LawfulBasis
