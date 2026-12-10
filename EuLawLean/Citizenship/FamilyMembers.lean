/-!
# Directive 2004/38/EC: beneficiaries and family members, Arts. 2, 3 and 7(4)

Source: consolidated version 02004L0038-20110616 (16 June 2011), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02004L0038-20110616>). This is the latest
consolidation on 10 December 2026. The only amendment (M1) is Regulation (EU) No 492/2011, which
repealed Arts. 10 and 11 of Regulation 1612/68 that Art. 38(1) of the Directive had already
partly repealed; Arts. 2 to 33 are unchanged since 2004 (corrigenda C1 to C4 of 2004 and 2005).
No proposal to amend the Directive was pending on 10 December 2026 (the Commission's labour
mobility package COM(2026) 985 of 15 September 2026 does not amend it). The Commission's
guidance on the Directive is Communication C(2023) 1392 of 2023, which replaced the 2009
guidance COM(2009) 313.

* Art. 2(2): "family member" means (a) the spouse; (b) the registered partner, if the
  legislation of the host Member State treats registered partnerships as equivalent to
  marriage, in accordance with its conditions; (c) the direct descendants who are under the age
  of 21 or are dependants, and those of the spouse or partner within (b); (d) the dependent
  direct relatives in the ascending line, and those of the spouse or partner within (b).
* Art. 3(1): the Directive applies to Union citizens who move to or reside in a Member State
  other than that of their nationality, and to their family members who accompany or join them.
* Art. 3(2): the host Member State facilitates entry and residence of (a) any other family
  members who, in the country from which they have come, are dependants or members of the
  household of the Union citizen, or where serious health grounds strictly require the personal
  care of the family member by the Union citizen; (b) the partner with whom the Union citizen
  has a durable relationship, duly attested. It undertakes an extensive examination of the
  personal circumstances and justifies any denial.
* Art. 7(4): for a student (Art. 7(1)(c)), only the spouse, the registered partner and the
  dependent children have a right of residence as family members; Art. 3(2) applies to the
  dependent ascendants.

## Case law

* Coman, C-673/16 (Grand Chamber, 5 June 2018): "spouse" in the Directive is gender-neutral;
  a same-sex spouse of a Union citizen, married lawfully in a Member State, has a derived right
  of residence (there in the citizen's own Member State, by analogy under Art. 21(1) TFEU).
* Wojewoda Mazowiecki (Cupriak-Trojan), C-713/23 (Grand Chamber, 25 November 2025): Arts. 20
  and 21(1) TFEU, read with Arts. 7 and 21(1) of the Charter, require a Member State to
  recognise a same-sex marriage concluded by two Union citizens in another Member State where
  they exercised free movement. So the sex of the spouses is irrelevant here.
* Banger, C-89/17 (5 September 2018): Art. 3(2) gives no right of residence, only a right to
  have the application facilitated, examined extensively, justified if refused, and reviewed by
  a court. The model returns `facilitated`, never `core`, for these persons.
* Rahman, C-83/11 (5 September 2012): Member States have a wide discretion in selecting the
  factors under Art. 3(2), but the dependence must exist in the country from which the person
  has come.
* Reyes, C-423/12 (16 January 2014): a descendant aged 21 or over who is materially supported
  by the citizen is a dependant; no proof of attempts to find work is required.

## Assumptions

* Whether a person is a dependant (a factual question, Reyes) is an input.
* "Under the age of 21" is assessed at the date given (an input age in whole years).
* A spouse whose marriage was a marriage of convenience (Art. 35) is out of scope.
-/

namespace EuLaw.Citizenship.FamilyMembers

/-- How a person is related to the Union citizen. "Partner" below means the citizen's spouse or
    a registered partner within Art. 2(2)(b). -/
inductive Relation where
  /-- Art. 2(2)(a), of either sex (Coman, C-713/23). -/
  | spouse
  /-- Art. 2(2)(b): a partnership registered under the law of a Member State. -/
  | registeredPartner
  /-- Art. 2(2)(c): a child, grandchild, ... of the citizen. -/
  | descendant
  /-- Art. 2(2)(c): a descendant of the citizen's spouse or registered partner. -/
  | partnerDescendant
  /-- Art. 2(2)(d): a parent, grandparent, ... of the citizen. -/
  | ascendant
  /-- Art. 2(2)(d): an ascendant of the citizen's spouse or registered partner. -/
  | partnerAscendant
  /-- Art. 3(2)(b): an unregistered partner in a durable relationship, duly attested. -/
  | durablePartner
  /-- Any other relative (sibling, cousin, aunt, ...): Art. 3(2)(a) at most. -/
  | otherRelative
  deriving DecidableEq, Repr

/-- The facts relevant to Arts. 2(2) and 3(2). -/
structure Person where
  relation : Relation
  /-- Age in whole years at the relevant date (Art. 2(2)(c)). -/
  age : Nat := 30
  /-- A dependant of the citizen (or of the spouse or partner), as a fact (Reyes). -/
  dependent : Bool := false
  /-- Art. 3(2)(a): member of the citizen's household in the country of origin. -/
  household : Bool := false
  /-- Art. 3(2)(a): serious health grounds strictly require the citizen's personal care. -/
  seriousHealthCare : Bool := false
  /-- Art. 2(2)(b): the host State treats registered partnerships as equivalent to marriage.
      Only relevant for registered partners and their relatives. -/
  hostEquatesPartnership : Bool := false
  /-- For descendants and ascendants "of the spouse or partner": that partner is a registered
      partner (not a spouse), so the host State's equivalence matters. -/
  viaRegisteredPartner : Bool := false
  deriving DecidableEq, Repr

/-- The legal position of a relative under the Directive. -/
inductive Status where
  /-- Art. 2(2): a family member, with a derived right of entry and residence. -/
  | core
  /-- Art. 3(2): entry and residence to be facilitated (Banger: no right as such). -/
  | facilitated
  /-- Outside Arts. 2(2) and 3(2). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(2)(b) condition, also used for the relatives of the partner in points (c), (d). -/
def partnerQualifies (p : Person) : Bool :=
  !p.viaRegisteredPartner || p.hostEquatesPartnership

/-- Art. 2(2): is the person a family member (core)? -/
def isFamilyMember (p : Person) : Bool :=
  match p.relation with
  | .spouse => true
  | .registeredPartner => p.hostEquatesPartnership
  | .descendant => p.age < 21 || p.dependent
  | .partnerDescendant => partnerQualifies p && (p.age < 21 || p.dependent)
  | .ascendant => p.dependent
  | .partnerAscendant => partnerQualifies p && p.dependent
  | .durablePartner | .otherRelative => false

/-- Art. 3(2)(a) condition: dependant, member of the household, or serious health grounds. -/
def art3_2a (p : Person) : Bool := p.dependent || p.household || p.seriousHealthCare

/-- Arts. 2(2) and 3(2): the status of a relative. A registered partner whom the host State does
    not equate with a spouse falls back, as a partner in a durable relationship, under
    Art. 3(2)(b) (the registration attests the relationship); other relatives who are not
    family members under Art. 2(2) fall under Art. 3(2)(a) when its conditions are met. -/
def status (p : Person) : Status :=
  if isFamilyMember p then .core
  else match p.relation with
    | .durablePartner | .registeredPartner => .facilitated
    | _ => if art3_2a p then .facilitated else .none

/-- Art. 7(4): the status of a relative of a student residing under Art. 7(1)(c). Only the
    spouse, the registered partner and dependent children keep the core status; the dependent
    ascendants are facilitated under Art. 3(2). Children under 21 who are not dependent are
    not covered by "dependent children" and fall to Art. 3(2)(a) if its conditions hold. -/
def statusForStudent (p : Person) : Status :=
  match status p with
  | .core =>
      match p.relation with
      | .spouse | .registeredPartner => .core
      | .descendant | .partnerDescendant => if p.dependent then .core else
          if art3_2a p then .facilitated else .none
      | _ => .facilitated
  | s => s

/-! ## Theorems -/

/-- Coman and C-713/23: every spouse is a family member, whatever the age, dependence or the
    host State's view of registered partnerships (the model has no field for the sex of the
    spouses, and the Court has held that it cannot matter). -/
theorem spouse_core (p : Person) (h : p.relation = .spouse) : status p = .core := by
  simp [status, isFamilyMember, h]

/-- Banger: a partner in a durable relationship is never a core family member, only
    facilitated. -/
theorem durablePartner_facilitated (p : Person) (h : p.relation = .durablePartner) :
    status p = .facilitated := by
  simp [status, isFamilyMember, h]

/-- Art. 2(2)(b): a registered partner is a core family member exactly when the host State
    equates registered partnerships with marriage. -/
theorem registeredPartner_core_iff (p : Person) (h : p.relation = .registeredPartner) :
    status p = .core ↔ p.hostEquatesPartnership = true := by
  cases hq : p.hostEquatesPartnership <;> simp [status, isFamilyMember, h, hq]

/-- Art. 2(2)(c): a child of the citizen under 21 is a family member without any proof of
    dependence. -/
theorem child_under21_core (p : Person) (h : p.relation = .descendant) (ha : p.age < 21) :
    status p = .core := by
  simp [status, isFamilyMember, h, ha]

/-- Art. 2(2)(d): an ascendant who is not dependent is never a core family member. -/
theorem ascendant_not_core_of_not_dependent (p : Person) (h : p.relation = .ascendant)
    (hd : p.dependent = false) : status p ≠ .core := by
  simp [status, isFamilyMember, h, hd]; split <;> simp

/-- The core status is exactly Art. 2(2). -/
theorem status_core_iff (p : Person) : status p = .core ↔ isFamilyMember p = true := by
  unfold status
  cases h : isFamilyMember p
  · simp only [Bool.false_eq_true, ite_false]
    cases p.relation <;> simp <;> split <;> simp
  · simp

/-- Dependence can only improve the status of a relative (monotonicity in the facts). -/
theorem dependent_core_of_core (p : Person) (h : status p = .core) :
    status { p with dependent := true } = .core := by
  rw [status_core_iff] at h ⊢
  revert h
  cases hr : p.relation <;> simp [isFamilyMember, partnerQualifies, hr] <;> intros <;> assumption

/-- Art. 7(4): the family of a student is never better placed than that of another citizen:
    whenever the student's relative is a core family member, so is the relative of a worker. -/
theorem student_core_le (p : Person) (h : statusForStudent p = .core) : status p = .core := by
  unfold statusForStudent at h
  cases hs : status p <;> simp_all

/-- Art. 7(4): a dependent parent of a student is only facilitated. -/
theorem student_ascendant_facilitated (p : Person) (h : p.relation = .ascendant)
    (hd : p.dependent = true) : statusForStudent p = .facilitated := by
  simp [statusForStudent, status, isFamilyMember, h, hd]

end EuLaw.Citizenship.FamilyMembers
