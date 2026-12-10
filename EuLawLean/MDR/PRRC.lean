/-!
# Regulation (EU) 2017/745 (MDR): person responsible for regulatory compliance, Art. 15

Source: consolidated version 02017R0745-20261109 (9 November 2026), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02017R0745-20261109>). Art. 15 has not been
amended since 2017.

* Art. 15(1): manufacturers have available within their organisation at least one person
  responsible for regulatory compliance (PRRC) with the requisite expertise in the field of
  medical devices, demonstrated by either (a) a diploma, certificate or other evidence of formal
  qualification, on completion of a university degree or a course recognised as equivalent by
  the Member State, in law, medicine, pharmacy, engineering or another relevant scientific
  discipline, and at least one year of professional experience in regulatory affairs or quality
  management systems relating to medical devices; or (b) four years of such professional
  experience. Last subparagraph: without prejudice to national provisions on professional
  qualifications, manufacturers of custom-made devices may demonstrate the expertise by at least
  two years of professional experience within a relevant field of manufacturing.
* Art. 15(2): micro and small enterprises within the meaning of Commission Recommendation
  2003/361/EC need not have the PRRC within their organisation, but have such a person
  permanently and continuously at their disposal.
* Art. 15(3): the PRRC's tasks (release checks, technical documentation, post-market
  surveillance, vigilance reporting, statement for investigational devices).
* Art. 15(4): several persons jointly responsible: their areas of responsibility are stipulated
  in writing.
* Art. 15(6): authorised representatives have permanently and continuously at their disposal at
  least one PRRC with the requisite expertise regarding the regulatory requirements for medical
  devices in the Union, demonstrated by (a) or (b) above (no custom-made route).

Recommendation 2003/361/EC, Annex, Art. 2: a medium-sized enterprise employs fewer than 250
persons and has an annual turnover not exceeding EUR 50 million and/or an annual balance sheet
total not exceeding EUR 43 million; a small enterprise fewer than 50 persons and EUR 10 million
(turnover and/or balance sheet); a micro enterprise fewer than 10 persons and EUR 2 million.

Guidance: MDCG 2019-7, Guidance on Article 15 MDR and Article 15 IVDR regarding a PRRC
(June 2019): for micro and small enterprises, the external PRRC is made available through a
contractual arrangement; it is not otherwise used by the model.

## Pending proposal, not modelled

COM(2025) 1023 (targeted revision, not adopted on 10 December 2026) would delete the
qualification routes (a) and (b) and the custom-made route from Art. 15(1) and (6) (only
"requisite expertise" would remain), and require of micro and small enterprises only that the
PRRC be "at their disposal" (no longer "permanently and continuously"). If adopted,
`Qualification.qualifies` becomes an input and `availabilityOk` drops the continuity condition.

## Assumptions

* Experience is counted in whole months; "at least one year" is 12 months, "four years" 48,
  "two years" 24.
* The custom-made route is open only to manufacturers whose devices are all custom-made.
* The enterprise size is computed from the headcount (annual work units) and amounts in
  thousands of euros; the rules on partner and linked enterprises (Annex, Art. 3 to 6) and the
  two-period rule for changes of category (Art. 4(2)) are not modelled.
* A PRRC within the organisation is also "at the disposal" of the enterprise (Art. 15(2) is a
  relief, not a prohibition).

Not modelled: the PRRC's tasks (Art. 15(3)), protection from disadvantage (Art. 15(5)), national
rules on professional qualifications.
-/

namespace EuLaw.MDR.PRRC

/-! ## Enterprise size (Recommendation 2003/361/EC) -/

inductive Size where
  | micro | small | medium | large
  deriving DecidableEq, Repr

/-- Annex, Art. 2, with amounts in thousands of euros. -/
def size (staff turnoverK balanceK : Nat) : Size :=
  if staff < 10 && (turnoverK ≤ 2000 || balanceK ≤ 2000) then .micro
  else if staff < 50 && (turnoverK ≤ 10000 || balanceK ≤ 10000) then .small
  else if staff < 250 && (turnoverK ≤ 50000 || balanceK ≤ 43000) then .medium
  else .large

def Size.microOrSmall : Size → Bool
  | .micro | .small => true
  | _ => false

/-! ## Qualification -/

structure Qualification where
  /-- Art. 15(1)(a): degree or equivalent in law, medicine, pharmacy, engineering or another
      relevant scientific discipline. -/
  degree : Bool := false
  /-- Months of professional experience in regulatory affairs or quality management systems
      relating to medical devices. -/
  regulatoryMonths : Nat := 0
  /-- Months of professional experience within a relevant field of manufacturing. -/
  manufacturingMonths : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 15(1)(a) or (b), Art. 15(6)(a) or (b). -/
def Qualification.standard (q : Qualification) : Bool :=
  (q.degree && q.regulatoryMonths ≥ 12) || q.regulatoryMonths ≥ 48

/-- Art. 15(1), last subparagraph. -/
def Qualification.customMadeRoute (q : Qualification) : Bool := q.manufacturingMonths ≥ 24

/-! ## Operators and their PRRCs -/

inductive Role where
  /-- A manufacturer; `customMadeOnly` if all its devices are custom-made. -/
  | manufacturer (customMadeOnly : Bool)
  | authorisedRepresentative
  deriving DecidableEq, Repr

/-- How the person is available. -/
inductive Arrangement where
  /-- Within the organisation (employee). -/
  | inOrganisation
  /-- External, permanently and continuously at the disposal of the operator (by contract). -/
  | permanentlyAtDisposal
  /-- External, available only occasionally. -/
  | occasional
  deriving DecidableEq, Repr

structure Person where
  qualification : Qualification
  arrangement : Arrangement
  deriving DecidableEq, Repr

structure Operator where
  role : Role
  enterpriseSize : Size
  prrcs : List Person
  /-- Art. 15(4): areas of responsibility stipulated in writing. -/
  writtenAllocation : Bool := false
  deriving DecidableEq, Repr

/-- The person has the requisite expertise for the role. -/
def qualifies (r : Role) (q : Qualification) : Bool :=
  match r with
  | .manufacturer true => q.standard || q.customMadeRoute
  | _ => q.standard

/-- The arrangement is acceptable for the operator (Art. 15(1), (2), (6)). -/
def availabilityOk (o : Operator) (a : Arrangement) : Bool :=
  match o.role, a with
  | _, .inOrganisation => true
  | .authorisedRepresentative, .permanentlyAtDisposal => true
  | .manufacturer _, .permanentlyAtDisposal => o.enterpriseSize.microOrSmall
  | _, .occasional => false

/-- A PRRC that counts. -/
def validPRRC (o : Operator) (p : Person) : Bool :=
  qualifies o.role p.qualification && availabilityOk o p.arrangement

/-- Art. 15: at least one valid PRRC, and a written allocation if several persons share the
    responsibility. -/
def compliant (o : Operator) : Bool :=
  o.prrcs.any (validPRRC o) && (o.prrcs.length ≤ 1 || o.writtenAllocation)

/-! ## Theorems -/

/-- Four years of regulatory experience suffice without a degree. -/
theorem four_years_suffice (r : Role) (q : Qualification) (h : 48 ≤ q.regulatoryMonths) :
    qualifies r q = true := by
  have : q.standard = true := by simp [Qualification.standard]; omega
  cases r with
  | manufacturer c => cases c <;> simp [qualifies, this]
  | authorisedRepresentative => simp [qualifies, this]

/-- With a degree, one year suffices. -/
theorem degree_one_year (r : Role) (q : Qualification) (hd : q.degree = true)
    (h : 12 ≤ q.regulatoryMonths) : qualifies r q = true := by
  have : q.standard = true := by simp [Qualification.standard, hd]; omega
  cases r with
  | manufacturer c => cases c <;> simp [qualifies, this]
  | authorisedRepresentative => simp [qualifies, this]

/-- Qualification is monotone in experience. -/
theorem qualifies_mono (r : Role) (q q' : Qualification) (hd : q.degree = q'.degree)
    (hr : q.regulatoryMonths ≤ q'.regulatoryMonths)
    (hm : q.manufacturingMonths ≤ q'.manufacturingMonths) (h : qualifies r q = true) :
    qualifies r q' = true := by
  have hs : q.standard = true → q'.standard = true := by
    simp only [Qualification.standard, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
    rw [hd]
    rintro (⟨h1, h2⟩ | h1)
    · exact Or.inl ⟨h1, by omega⟩
    · exact Or.inr (by omega)
  have hc : q.customMadeRoute = true → q'.customMadeRoute = true := by
    simp only [Qualification.customMadeRoute, decide_eq_true_eq]; omega
  cases r with
  | manufacturer c =>
    cases c <;> simp only [qualifies, Bool.or_eq_true] at h ⊢
    · exact hs h
    · rcases h with h | h
      · exact Or.inl (hs h)
      · exact Or.inr (hc h)
  | authorisedRepresentative => exact hs h

/-- Without a degree and with less than four years of regulatory experience, only the
    custom-made route remains. -/
theorem no_degree_short (r : Role) (q : Qualification) (hd : q.degree = false)
    (h : q.regulatoryMonths < 48) (hq : qualifies r q = true) :
    r = .manufacturer true ∧ 24 ≤ q.manufacturingMonths := by
  have hs : q.standard = false := by simp [Qualification.standard, hd]; omega
  cases r with
  | manufacturer c =>
    cases c
    · simp [qualifies, hs] at hq
    · simp [qualifies, hs, Qualification.customMadeRoute] at hq; exact ⟨rfl, hq⟩
  | authorisedRepresentative => simp [qualifies, hs] at hq

/-- A medium-sized or large manufacturer needs its PRRC within the organisation. -/
theorem large_needs_internal (o : Operator) (c : Bool) (hr : o.role = .manufacturer c)
    (hs : o.enterpriseSize.microOrSmall = false) (p : Person) (hv : validPRRC o p = true) :
    p.arrangement = .inOrganisation := by
  cases ha : p.arrangement <;> simp_all [validPRRC, availabilityOk]

/-- Art. 15(2): a micro or small manufacturer may rely on an external PRRC permanently and
    continuously at its disposal. -/
theorem small_external_ok (o : Operator) (c : Bool) (hr : o.role = .manufacturer c)
    (hs : o.enterpriseSize.microOrSmall = true) :
    availabilityOk o .permanentlyAtDisposal = true := by
  simp [availabilityOk, hr, hs]

/-- An occasional consultant never counts. -/
theorem occasional_never (o : Operator) : availabilityOk o .occasional = false := by
  cases h : o.role <;> simp [availabilityOk]

/-- An authorised representative may always use an external PRRC at its disposal. -/
theorem ar_external_ok (o : Operator) (hr : o.role = .authorisedRepresentative) :
    availabilityOk o .permanentlyAtDisposal = true := by
  simp [availabilityOk, hr]

/-- Size thresholds: 9 persons and EUR 1.5 million is micro; 60 persons is at least medium. -/
theorem size_examples : size 9 1500 900 = .micro ∧ size 30 8000 12000 = .small ∧
    size 60 9000 9000 = .medium ∧ size 300 9000 9000 = .large := by decide

end EuLaw.MDR.PRRC
