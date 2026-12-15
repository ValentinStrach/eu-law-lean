import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Citizenship.ResidencePermitFormat

/-!
# Regulation (EC) No 2252/2004: security features and biometrics in passports

Council Regulation (EC) No 2252/2004 of 13 December 2004 on standards for security features
and biometrics in passports and travel documents issued by Member States, OJ L 385,
29.12.2004, p. 1, ELI <http://data.europa.eu/eli/reg/2004/2252/oj>, CELEX 32004R2252.

## Version used

Consolidated version 02004R2252-20090626 (CELLAR), which includes M1, Regulation (EC)
No 444/2009 of the European Parliament and of the Council (OJ L 142, 6.6.2009, p. 1). The
amendment markers of the consolidated text show M1 for Art. 1(1) to (2b) (individual
documents, report on children, fingerprints, exemptions, temporary impossibility), Art. 1a,
Art. 2, Art. 4(3), Art. 5a and the second and third paragraphs of Art. 6; Art. 1(3), Art. 3,
Arts. 4(1) and (2), Art. 5 and the Annex are original text. The consolidated header dates Regulation 444/2009 "28 May 2009";
the judgments below call it the Regulation "of 6 May 2009". The text of Regulation 444/2009
itself was not read in this run; its entry into force on 26 June 2009 is computed as the 20th
day after publication and matches the "26 June 2009" written into Art. 1(2a)(a) and
Art. 6. CELLAR records no later amending act. The adoption dates of the additional technical
specifications of Art. 2 (Commission decisions) were not read: they are parameters
(`SpecDates`). Pending proposals were not checked against their text; none is modelled.

Case law read on CELLAR in this run (operative parts and the paragraphs cited):

* C-291/12 Schwarz (17 October 2013): examination revealed nothing affecting the validity of
  Art. 1(2). Para. 165: a mismatch of fingerprints does not mean automatic refusal of entry
  (second subparagraph of Art. 4(3)); para. 189: fingerprints may be used only to verify the
  authenticity of the passport and the identity of its holder; para. 199: the Regulation is
  no legal basis for the centralised storage of the data or for their use for other purposes
  (citing recital 5 of Regulation 444/2009, not read here).
* C-446/12 Willems (16 April 2015): (1) the Regulation does not apply to identity cards issued
  by a Member State to its nationals, whatever their validity and whether they can be used to
  travel; (2) Art. 4(3) does not require Member States to guarantee in their legislation that
  the biometric data will not be used for other purposes, since that falls outside the
  Regulation.
* C-101/13 U (2 October 2014): the Annex requires the machine-readable personal data page to
  meet all compulsory specifications of ICAO Doc 9303, Part 1; where national law says a name
  is forenames and surname, a birth name may be entered in field 06, field 07 or a combined
  field 06/07 (with a caption stating clearly that it is the birth name), but not in the
  optional field 13.

## Checked figures and rules

* Art. 1(1): passports and travel documents comply with the minimum security standards of the
  Annex (an input); they are issued as individual documents (one person, one document); the
  Commission reports on children crossing the external borders by 26 June 2012.
* Art. 1(2): a highly secure storage medium with a facial image; Member States also include
  two fingerprints taken flat in interoperable formats; the data are secured.
* Art. 1(2a): exempt from giving fingerprints: (a) children under 12 (a provisional limit);
  Member States whose national law adopted before 26 June 2009 provides for a limit below 12
  may apply it in a transitional period until 4 years after 26 June 2009, never below 6 years;
  (b) persons for whom fingerprinting is physically impossible.
* Art. 1(2b): if the designated fingers are temporarily impossible, other fingers; if those
  are also temporarily impossible, a temporary passport valid 12 months or less may be issued.
* Art. 1(3): applies to passports and travel documents issued by Member States; not to
  identity cards issued to nationals nor to temporary passports and travel documents valid 12
  months or less.
* Art. 1a: biometric identifiers taken by qualified and duly authorised staff, with the
  safeguards of the ECHR and the UN Convention on the Rights of the Child, and procedures
  guaranteeing dignity (Boolean inputs).
* Art. 2: additional technical specifications (a) to (c) by the Art. 5(2) procedure.
* Art. 3(1): specifications may be declared secret and then made available only to the
  designated printing bodies and duly authorised persons. Art. 3(2): one printing body per
  Member State; one body may serve several Member States.
* Art. 4(1): right to verify the personal data and, where appropriate, ask for rectification
  or erasure. Art. 4(2): machine-readable information only if provided for by the Regulation or
  its Annex, or mentioned in the document under national law. Art. 4(3): biometric data
  collected and stored with a view to issuing the document; for the purpose of the Regulation
  used only to verify (a) authenticity and (b) identity by directly available comparable
  features where production of the document is required by law; a failed match does not in
  itself affect validity for crossing external borders.
* Art. 5: committee of Art. 6(2) of Regulation 1683/95; Arts. 5 and 7 of Decision 1999/468;
  the period of its Art. 5(6) is two months.
* Art. 5a: report on children's fingerprints by 26 June 2012.
* Art. 6: entry into force on the 20th day after publication (18 January 2005); application
  at the latest 18 months (facial image) and 36 months (fingerprints) after the adoption of the
  Art. 2 specifications; validity of documents already issued unaffected; the "individual
  documents" rule implemented at the latest on 26 June 2012, initial validity for the holder
  unaffected.

## Assumptions

* Art. 1(2a)(a): "until 4 years after 26 June 2009" is computed under Art. 3(2)(c) of
  Regulation 1182/71 (`Period.lastDay`, years): the transitional period includes 26 June 2013
  and ends with it. Ages are in completed years on the day of enrolment
  (`ResidencePermitFormat.ageOn`).
* Art. 1(2a)(a): a qualifying national limit below 6 is applied as 6 ("may not be below 6
  years of age"); a national limit of 12 or more is not a transitional limit. The option is
  applied only if the Member State uses it (`Option NationalLimit`, `none` if not).
* Art. 1(2a): an exempt person need give no fingerprints; whether a Member State may still
  store them is not settled here (a medium without fingerprints is compliant for them).
* Art. 1(3): "temporary" qualifies both passports and travel documents; a non-temporary
  document is in scope whatever its validity. Validity is counted in whole months.
* Art. 1(1) and Art. 6, third paragraph: documents issued on or after 26 June 2012 must be
  individual; documents issued earlier for several persons keep their initial validity for the
  holder until expiry. The validity of the entries of other persons is not modelled.
* Art. 4(3): the predicate is the use "for the purpose of this Regulation"; following
  C-446/12, point 2, it says nothing on uses under national law outside the Regulation.
* The model applies the consolidated text as it stands. It makes no claim for dates before
  26 June 2009 (the original Art. 1 was not read) or before a Member State had to apply the
  fingerprint rule under Art. 6(b); theorems stated for every date are about the consolidated
  text.
* Art. 6: periods after the adoption of the specifications are computed under Art. 3(2)(c) of
  Regulation 1182/71 without the extension for holidays (dates of application).

Not modelled: the content of the secret technical specifications; the Annex beyond the
machine-readable page rules of C-101/13 (the printing, copying and issuing techniques are an
input, `annexCompliant`).
-/

namespace EuLaw.Migration.Passports

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates (Art. 6; Regulation 444/2009) -/

/-- Art. 6, first paragraph: publication in OJ L 385, 29.12.2004. -/
def published : Date := ⟨2004, 12, 29⟩

/-- Art. 6, first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 6, first paragraph: the Regulation entered into force on 18 January 2005. -/
theorem inForce_eq : inForce = ⟨2005, 1, 18⟩ := by decide

/-- Art. 1(2a)(a) and Art. 6, third paragraph (inserted by Regulation 444/2009, M1):
    publication of the amending act in OJ L 142, 6.6.2009. -/
def reg444Published : Date := ⟨2009, 6, 6⟩

/-- Art. 1(2a)(a) (as inserted by Regulation 444/2009, M1): the 20th day following the
    publication of the amending act (its entry-into-force clause was not read). -/
def reg444InForce : Date := entryIntoForce reg444Published (some .twentiethDay)

/-- Art. 1(2a)(a), third subparagraph: the reference date "26 June 2009". -/
def referenceDate : Date := ⟨2009, 6, 26⟩

/-- Art. 1(2a)(a): the 20th day after the publication of Regulation 444/2009 is the
    26 June 2009 written into the text. -/
theorem reg444InForce_eq : reg444InForce = referenceDate := by decide

/-- Art. 1(1), third subparagraph, Art. 5a and Art. 6, third paragraph: 26 June 2012 (the two
    reports and the "individual documents" rule). -/
def date2012 : Date := ⟨2012, 6, 26⟩

/-- Art. 1(1), third subparagraph: deadline for the report on children crossing the external
    borders. -/
def childrenReportDeadline : Date := date2012

/-- Art. 5a: deadline for the report on the fingerprints of children under 12. -/
def fingerprintReportDeadline : Date := date2012

/-- Art. 6, third paragraph: the second subparagraph of Art. 1(1) is implemented at the latest
    on this date. -/
def individualDeadline : Date := date2012

/-! ## Art. 1(2a): exemptions from fingerprinting -/

/-- Art. 1(2a)(a), first subparagraph: the age limit of 12 years. -/
def generalAgeLimit : Nat := 12

/-- Art. 1(2a)(a), third subparagraph: the transitional limit may not be below 6 years. -/
def transitionalFloor : Nat := 6

/-- Art. 1(2a)(a), third subparagraph: day number of the last day of the transitional period
    "until 4 years after 26 June 2009". -/
def transitionLastDay : Nat := Period.lastDay referenceDate (.years 4)

/-- Art. 1(2a)(a): the transitional period ends with 26 June 2013. -/
theorem transitionLastDay_eq : transitionLastDay = (⟨2013, 6, 26⟩ : Date).toDays := by decide

/-- Art. 1(2a)(a), third subparagraph: day `d` falls in the transitional period. -/
def inTransition (d : Date) : Bool := decide (d.toDays ≤ transitionLastDay)

/-- Art. 1(2a)(a), third subparagraph: an age limit set by national law, as applied by the
    Member State. -/
structure NationalLimit where
  /-- Art. 1(2a)(a): the national age limit in years. -/
  age : Nat
  /-- Art. 1(2a)(a): the date of adoption of the national law. -/
  adopted : Date
  deriving DecidableEq, Repr

/-- Art. 1(2a)(a), third subparagraph: the national limit is below 12 years and was adopted
    before 26 June 2009. -/
def NationalLimit.qualifies (n : NationalLimit) : Bool :=
  decide (n.age < generalAgeLimit) && decide (n.adopted.toDays < referenceDate.toDays)

/-- Art. 1(2a)(a), third subparagraph: a national limit applied, never below 6 years. -/
def clampFloor (x : Nat) : Nat := if x < transitionalFloor then transitionalFloor else x

/-- Helper for Art. 1(2a)(a): the applied national limit is at least 6. -/
theorem clampFloor_ge (x : Nat) : 6 ≤ clampFloor x := by
  unfold clampFloor transitionalFloor
  split <;> omega

/-- Helper for Art. 1(2a)(a): a national limit below 12 stays below or at 12. -/
theorem clampFloor_le (x : Nat) (h : x < 12) : clampFloor x ≤ 12 := by
  unfold clampFloor transitionalFloor
  split <;> omega

/-- Art. 1(2a)(a): the age below which children are exempt on day `d`: 12, or during the
    transitional period a qualifying national limit, never below 6. -/
def ageLimit (nat : Option NationalLimit) (d : Date) : Nat :=
  match nat with
  | none => generalAgeLimit
  | some n => if n.qualifies && inTransition d then clampFloor n.age else generalAgeLimit

/-- Arts. 1(2a) and 1(2b): the facts of an applicant at enrolment. -/
structure Applicant where
  /-- Art. 1(2a)(a): age in completed years on the day of enrolment. -/
  ageYears : Nat
  /-- Art. 1(2a)(b): fingerprinting is physically impossible. -/
  physicallyImpossible : Bool := false
  /-- Art. 1(2b): fingerprinting of the designated fingers is temporarily impossible. -/
  designatedTemporarilyImpossible : Bool := false
  /-- Art. 1(2b): fingerprinting of any of the other fingers is also temporarily impossible. -/
  othersTemporarilyImpossible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2a)(a): the applicant born on `birth`, enrolled on `d`. -/
def Applicant.ofDates (birth d : Date) : Applicant :=
  ⟨EuLaw.Citizenship.ResidencePermitFormat.ageOn birth d, false, false, false⟩

/-- Art. 1(2a): the applicant is exempt from the requirement to give fingerprints. -/
def exempt (nat : Option NationalLimit) (d : Date) (a : Applicant) : Bool :=
  decide (a.ageYears < ageLimit nat d) || a.physicallyImpossible

/-- Art. 1(2): two fingerprints are required from the applicant. -/
def fingerprintsRequired (nat : Option NationalLimit) (d : Date) (a : Applicant) : Bool :=
  !exempt nat d a

/-- Helper for Art. 1(2a)(a): the age limit is never below 6. -/
theorem ageLimit_ge_six (nat : Option NationalLimit) (d : Date) : 6 ≤ ageLimit nat d := by
  cases nat with
  | none => exact (by decide : 6 ≤ generalAgeLimit)
  | some n =>
    by_cases h : (n.qualifies && inTransition d) = true
    · simp only [ageLimit, h, ite_true]
      exact clampFloor_ge n.age
    · simp only [ageLimit, h]
      exact (by decide : 6 ≤ generalAgeLimit)

/-- Helper for Art. 1(2a)(a): the age limit is never above 12. -/
theorem ageLimit_le_twelve (nat : Option NationalLimit) (d : Date) : ageLimit nat d ≤ 12 := by
  cases nat with
  | none => exact (by decide : generalAgeLimit ≤ 12)
  | some n =>
    by_cases h : (n.qualifies && inTransition d) = true
    · simp only [ageLimit, h, ite_true]
      simp only [NationalLimit.qualifies, Bool.and_eq_true, decide_eq_true_eq,
        generalAgeLimit] at h
      exact clampFloor_le n.age (of_decide_eq_true h.1.1)
    · simp only [ageLimit, h]
      exact (by decide : generalAgeLimit ≤ 12)

/-- Art. 1(2a)(a): outside the transitional period the limit is 12, whatever the national
    law. -/
theorem ageLimit_outside_transition (nat : Option NationalLimit) (d : Date)
    (hd : inTransition d = false) : ageLimit nat d = 12 := by
  cases nat with
  | none => rfl
  | some n => simp [ageLimit, hd, generalAgeLimit]

/-- Art. 1(2a)(a): after the transitional period (from 27 June 2013), a child under 12 never
    has to give fingerprints. -/
theorem child_under_twelve_exempt (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (hd : inTransition d = false) (ha : a.ageYears < 12) :
    fingerprintsRequired nat d a = false := by
  have h := ageLimit_outside_transition nat d hd
  simp [fingerprintsRequired, exempt, h, ha]

/-- Art. 1(2a)(a): where the Member State applies no transitional national limit, a child
    under 12 never has to give fingerprints under the consolidated text. -/
theorem child_under_twelve_exempt_no_national (d : Date) (a : Applicant)
    (ha : a.ageYears < 12) : fingerprintsRequired none d a = false := by
  have h : ageLimit none d = 12 := rfl
  simp [fingerprintsRequired, exempt, h, ha]

/-- Art. 1(2a)(a): a child under 6 never has to give fingerprints under the consolidated
    text, whatever the national law (the transitional floor). -/
theorem child_under_six_exempt (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (ha : a.ageYears < 6) : fingerprintsRequired nat d a = false := by
  have h6 := ageLimit_ge_six nat d
  have h : a.ageYears < ageLimit nat d := by omega
  simp [fingerprintsRequired, exempt, h]

/-- Art. 1(2a)(a): counterexample, during the transitional period an eight-year-old in a
    Member State with a national limit of 6 adopted in 2007 must give fingerprints, so the
    "under 12" exemption is not unconditional before 27 June 2013. -/
theorem transitional_counterexample :
    fingerprintsRequired (some ⟨6, ⟨2007, 1, 1⟩⟩) ⟨2012, 1, 10⟩ ⟨8, false, false, false⟩ = true := by
  decide

/-- Art. 1(2a)(a): a national limit adopted on or after 26 June 2009 does not qualify. -/
theorem late_national_law_ignored :
    fingerprintsRequired (some ⟨6, ⟨2009, 6, 26⟩⟩) ⟨2012, 1, 10⟩ ⟨8, false, false, false⟩ =
      false := by
  decide

/-- Art. 1(2a)(b): a person for whom fingerprinting is physically impossible is exempt. -/
theorem physically_impossible_exempt (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (h : a.physicallyImpossible = true) : fingerprintsRequired nat d a = false := by
  simp [fingerprintsRequired, exempt, h]

/-- Art. 1(2): non-vacuity, a twelve-year-old who can be fingerprinted must give fingerprints
    under the consolidated text, whatever the national law. -/
theorem twelve_required (nat : Option NationalLimit) (d : Date) :
    fingerprintsRequired nat d ⟨12, false, false, false⟩ = true := by
  have h := ageLimit_le_twelve nat d
  have h' : ¬ (12 < ageLimit nat d) := by omega
  simp [fingerprintsRequired, exempt, h']

/-- Art. 1(2a)(a): the requirement is monotone in age: once required, it stays required for
    an older applicant with the same facts. -/
theorem required_mono_age (nat : Option NationalLimit) (d : Date) (a : Applicant) (k : Nat)
    (h : fingerprintsRequired nat d a = true) :
    fingerprintsRequired nat d { a with ageYears := a.ageYears + k } = true := by
  simp only [fingerprintsRequired, exempt, Bool.not_eq_true', Bool.or_eq_false_iff,
    decide_eq_false_iff_not, Nat.not_lt] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Art. 1(2a) compared with Art. 4b of Regulation 1030/2002 (residence permits, compulsory
    from six): whoever must give fingerprints for a passport would also have to give them for
    a residence permit. -/
theorem required_imp_residencePermit (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (h : fingerprintsRequired nat d a = true) :
    EuLaw.Citizenship.ResidencePermitFormat.fingerprintsCompulsory
      ⟨a.ageYears, a.physicallyImpossible⟩ = true := by
  have h6 := ageLimit_ge_six nat d
  simp only [fingerprintsRequired, exempt, Bool.not_eq_true', Bool.or_eq_false_iff,
    decide_eq_false_iff_not, Nat.not_lt] at h
  simp only [EuLaw.Citizenship.ResidencePermitFormat.fingerprintsCompulsory, Bool.and_eq_true,
    decide_eq_true_eq, Bool.not_eq_true']
  exact ⟨by omega, h.2⟩

/-- Art. 1(2a) compared with Art. 4b of Regulation 1030/2002: the converse fails, an
    eight-year-old gives fingerprints for a residence permit but not for a passport. -/
theorem residencePermit_not_imp_passport :
    EuLaw.Citizenship.ResidencePermitFormat.fingerprintsCompulsory ⟨8, false⟩ = true ∧
      fingerprintsRequired none ⟨2026, 12, 11⟩ ⟨8, false, false, false⟩ = false := by
  decide

/-! ## Art. 1(2b): temporary impossibility -/

/-- Art. 1(2b): the outcome of the fingerprint enrolment. -/
inductive Enrolment where
  /-- Art. 1(2a): no fingerprints required. -/
  | notRequired
  /-- Art. 1(2): the designated fingers. -/
  | designatedFingers
  /-- Art. 1(2b), first sentence: the other fingers. -/
  | otherFingers
  /-- Art. 1(2b), second sentence: a temporary passport valid 12 months or less may be issued. -/
  | temporaryPassportOption
  deriving DecidableEq, Repr

/-- Arts. 1(2), 1(2a) and 1(2b): the enrolment outcome for the applicant. -/
def enrolment (nat : Option NationalLimit) (d : Date) (a : Applicant) : Enrolment :=
  if !fingerprintsRequired nat d a then .notRequired
  else if !a.designatedTemporarilyImpossible then .designatedFingers
  else if !a.othersTemporarilyImpossible then .otherFingers
  else .temporaryPassportOption

/-- Art. 1(2b): the temporary passport option arises only when fingerprints are required and
    no finger can be taken for the time being. -/
theorem temporaryOption_iff (nat : Option NationalLimit) (d : Date) (a : Applicant) :
    enrolment nat d a = .temporaryPassportOption ↔
      fingerprintsRequired nat d a = true ∧ a.designatedTemporarilyImpossible = true ∧
        a.othersTemporarilyImpossible = true := by
  unfold enrolment
  cases fingerprintsRequired nat d a <;> cases a.designatedTemporarilyImpossible <;>
    cases a.othersTemporarilyImpossible <;> decide

/-! ## Art. 1(1) and 1(3): scope and individual documents -/

/-- Art. 1(3): kinds of document. -/
inductive DocKind where
  /-- Art. 1(3): a passport. -/
  | passport
  /-- Art. 1(3): a travel document. -/
  | travelDocument
  /-- Art. 1(3): an identity card issued by a Member State to its nationals. -/
  | identityCard
  deriving DecidableEq, Repr

/-- Arts. 1(1), 1(3) and 6: a document. -/
structure Document where
  /-- Art. 1(3): kind of document. -/
  kind : DocKind
  /-- Art. 1(3): issued by a Member State. -/
  issuedByMemberState : Bool := true
  /-- Art. 1(3): a temporary passport or travel document. -/
  temporary : Bool := false
  /-- Art. 1(3): period of validity in whole months. -/
  validityMonths : Nat
  /-- Art. 6: date of issue. -/
  issued : Date
  /-- Art. 6: date of expiry. -/
  expiry : Date
  /-- Art. 1(1), second subparagraph: number of persons covered by the document. -/
  persons : Nat := 1
  deriving DecidableEq, Repr

/-- Art. 1(3): the Regulation applies to the document. -/
def inScope (doc : Document) : Bool :=
  doc.issuedByMemberState && doc.kind != .identityCard &&
    !(doc.temporary && decide (doc.validityMonths ≤ 12))

/-- Art. 1(3), C-446/12 Willems, point 1: identity cards are out of scope whatever their
    validity and use for travel. -/
theorem identityCard_out (doc : Document) (h : doc.kind = .identityCard) :
    inScope doc = false := by
  simp [inScope, h]

/-- Arts. 1(2b) and 1(3): the temporary passport issued under Art. 1(2b) is outside the
    Regulation's scope. -/
theorem temporaryPassport_out (doc : Document) (ht : doc.temporary = true)
    (hv : doc.validityMonths ≤ 12) : inScope doc = false := by
  simp [inScope, ht, hv]

/-- Art. 1(3): non-vacuity, an ordinary ten-year passport issued by a Member State is in
    scope. -/
theorem passport_in_scope :
    inScope ⟨.passport, true, false, 120, ⟨2026, 12, 11⟩, ⟨2036, 12, 10⟩, 1⟩ = true := by
  decide

/-- Art. 1(1), second subparagraph, and Art. 6, third paragraph: the document must be an
    individual document (issued on or after 26 June 2012). -/
def individualRequired (doc : Document) : Bool :=
  decide (individualDeadline.toDays ≤ doc.issued.toDays)

/-- Art. 1(1), second subparagraph: the document satisfies the "one person, one document"
    rule. -/
def individualOk (doc : Document) : Bool :=
  !individualRequired doc || doc.persons == 1

/-- Art. 6, second and third paragraphs: the initial validity for the holder is unaffected:
    the document is valid for the holder until its expiry. -/
def validForHolder (doc : Document) (d : Date) : Bool :=
  decide (doc.issued.toDays ≤ d.toDays) && decide (d.toDays ≤ doc.expiry.toDays)

/-- Art. 1(1): a document issued from 26 June 2012 covering more than one person breaches the
    rule. -/
theorem family_document_after_2012 (doc : Document) (hi : individualRequired doc = true)
    (hp : doc.persons ≠ 1) : individualOk doc = false := by
  simp [individualOk, hi, hp]

/-- Art. 6, third paragraph: a family passport issued before 26 June 2012 stays valid for the
    holder until its expiry (witness). -/
theorem old_family_passport :
    individualOk ⟨.passport, true, false, 120, ⟨2010, 3, 1⟩, ⟨2020, 2, 29⟩, 3⟩ = true ∧
      validForHolder ⟨.passport, true, false, 120, ⟨2010, 3, 1⟩, ⟨2020, 2, 29⟩, 3⟩
        ⟨2015, 1, 1⟩ = true := by
  decide

/-! ## Art. 1(2) and Art. 1a: the storage medium and enrolment -/

/-- Art. 1(2): the content of the storage medium. -/
structure StorageMedium where
  /-- Art. 1(2): a facial image is stored. -/
  facialImage : Bool
  /-- Art. 1(2): number of fingerprints stored. -/
  fingerprints : Nat
  /-- Art. 1(2): fingerprints taken flat. -/
  flat : Bool := true
  /-- Art. 1(2): interoperable formats. -/
  interoperable : Bool := true
  /-- Art. 1(2): data secured, with capacity for integrity, authenticity, confidentiality. -/
  secured : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(2) and (2a): the storage medium complies for the applicant: a facial image always,
    two flat fingerprints unless the applicant is exempt. -/
def mediumCompliant (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (m : StorageMedium) : Bool :=
  m.facialImage && m.interoperable && m.secured &&
    (!fingerprintsRequired nat d a || (m.fingerprints == 2 && m.flat))

/-- Art. 1(2): a medium without a facial image never complies. -/
theorem no_facial_image (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (m : StorageMedium) (h : m.facialImage = false) : mediumCompliant nat d a m = false := by
  simp [mediumCompliant, h]

/-- Art. 1(2a)(a): a child under 6 complies with a medium holding only the facial image. -/
theorem child_medium_facial_only (nat : Option NationalLimit) (d : Date) (a : Applicant)
    (ha : a.ageYears < 6) : mediumCompliant nat d a ⟨true, 0, true, true, true⟩ = true := by
  simp [mediumCompliant, child_under_six_exempt nat d a ha]

/-- Art. 1a: the enrolment safeguards (qualitative duties as inputs). -/
structure Safeguards where
  /-- Art. 1a(1): staff qualified and duly authorised, of the issuing authority. -/
  qualifiedAuthorisedStaff : Bool
  /-- Art. 1a(2): ECHR and UN Convention on the Rights of the Child safeguards respected. -/
  conventionSafeguards : Bool
  /-- Art. 1a(2): procedures guaranteeing dignity in case of enrolment difficulties. -/
  dignityProcedures : Bool
  deriving DecidableEq, Repr

/-- Art. 1a: the enrolment respects every safeguard. -/
def safeguardsOk (s : Safeguards) : Bool :=
  s.qualifiedAuthorisedStaff && s.conventionSafeguards && s.dignityProcedures

/-! ## Art. 4: rights of the holder and use of the data -/

/-- Art. 4(1): requests by the person to whom the document is issued. -/
inductive Request where
  /-- Art. 4(1): verify the personal data. -/
  | verify
  /-- Art. 4(1): ask for rectification. -/
  | rectification
  /-- Art. 4(1): ask for erasure. -/
  | erasure
  deriving DecidableEq, Repr

/-- Art. 4(1): verification is always open; rectification or erasure "where appropriate"
    (an input). -/
def requestAvailable (appropriate : Bool) : Request → Bool
  | .verify => true
  | .rectification | .erasure => appropriate

/-- Art. 4(2): the sources of machine-readable information. -/
inductive MRSource where
  /-- Art. 4(2): provided for in the Regulation or its Annex. -/
  | regulationOrAnnex
  /-- Art. 4(2): mentioned in the document by the issuing Member State under national law. -/
  | mentionedInDocument
  /-- Any other information. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(2): machine-readable information is allowed. -/
def mrAllowed : MRSource → Bool
  | .regulationOrAnnex | .mentionedInDocument => true
  | .other => false

/-- Art. 4(3): uses of the biometric features. -/
inductive BiometricUse where
  /-- Art. 4(3)(a): verifying the authenticity of the document. -/
  | authenticity
  /-- Art. 4(3)(b): verifying the identity of the holder. -/
  | identity
  /-- Any other use, for example searches in a central database. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 4(3): the use is allowed "for the purpose of this Regulation"; identity checks only
    by directly available comparable features where production of the document is required by
    law. Following C-446/12, point 2, this says nothing on uses under national law outside
    the Regulation. -/
def useUnderRegulation (productionRequiredByLaw directComparison : Bool) :
    BiometricUse → Bool
  | .authenticity => true
  | .identity => productionRequiredByLaw && directComparison
  | .other => false

/-- Art. 4(3) (C-291/12 Schwarz, paras. 189 and 199): the Regulation gives no basis for any
    other use. -/
theorem other_use_not_under_regulation (p c : Bool) : useUnderRegulation p c .other = false :=
  rfl

/-- Art. 4(3)(b): an identity check where production of the document is not required by law
    is not a use under the Regulation. -/
theorem identity_needs_legal_duty (c : Bool) : useUnderRegulation false c .identity = false := by
  simp [useUnderRegulation]

/-- Art. 4(3), second subparagraph: validity of the document for crossing external borders,
    which a failed match does not in itself affect. -/
def validForBorderCrossing (docValid _matchFailed : Bool) : Bool := docValid

/-- Art. 4(3), second subparagraph (C-291/12 Schwarz, para. 165): a failed match does not by
    itself affect validity. -/
theorem match_failure_irrelevant (v : Bool) :
    validForBorderCrossing v true = validForBorderCrossing v false := rfl

/-! ## Annex: machine-readable data page (C-101/13) -/

/-- Annex, point 2, with ICAO Doc 9303, Part 1 (C-101/13): fields of the machine-readable
    personal data page where a birth name might be entered. -/
inductive NameField where
  /-- Field 06 (primary identifier). -/
  | field06
  /-- Field 07 (secondary identifier). -/
  | field07
  /-- A single field composed of fields 06 and 07. -/
  | field06and07
  /-- Field 13 (optional personal data). -/
  | field13
  deriving DecidableEq, Repr

/-- Annex, point 2 (C-101/13, points 2 to 4): where national law says a name is forenames and
    surname, a birth name may be entered in field 06, 07 or 06/07 with a caption stating
    clearly that it is the birth name, never in field 13. -/
def birthNameEntryOk (captionStatesBirthName : Bool) : NameField → Bool
  | .field13 => false
  | .field06 | .field07 | .field06and07 => captionStatesBirthName

/-- Annex, point 2 (C-101/13, point 3): where national law says a name is forenames and
    surname, field 13 is never allowed for the birth name. -/
theorem field13_never (c : Bool) : birthNameEntryOk c .field13 = false := rfl

/-- Annex, point 2: the biographical data page (C-101/13, point 1: all compulsory ICAO Doc
    9303, Part 1 specifications), and the other minimum standards as one input. -/
structure AnnexFacts where
  /-- Annex, point 2: all compulsory specifications of ICAO Doc 9303, Part 1, are met. -/
  icaoPart1Compulsory : Bool
  /-- Annex, point 2: the portrait is integrated, not affixed. -/
  portraitIntegrated : Bool
  /-- Annex, point 2: biographical data on the page following the title page. -/
  dataAfterTitlePage : Bool
  /-- Annex, points 1 and 3 to 5: material, printing, copy protection and issuing technique. -/
  otherStandards : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1), first subparagraph, and Annex: the minimum security standards are met. -/
def annexCompliant (f : AnnexFacts) : Bool :=
  f.icaoPart1Compulsory && f.portraitIntegrated && f.dataAfterTitlePage && f.otherStandards

/-! ## Arts. 2, 3 and 5: specifications, printing bodies and committee -/

/-- Art. 2(a) to (c): matters of the additional technical specifications. -/
inductive SpecArea where
  /-- Art. 2(a): additional security features and requirements. -/
  | securityFeatures
  /-- Art. 2(b): the storage medium and its security. -/
  | storageMedium
  /-- Art. 2(c): quality and standards for facial image and fingerprints. -/
  | biometricQuality
  deriving DecidableEq, Repr

/-- Art. 3(1): who may have access to the specifications. -/
inductive Accessor where
  /-- Art. 3(1): a printing body designated by a Member State. -/
  | designatedPrintingBody
  /-- Art. 3(1): a person duly authorised by a Member State or the Commission. -/
  | authorisedPerson
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): access to specifications, which may be declared secret. -/
def specsAccessible (secret : Bool) (a : Accessor) : Bool :=
  !secret || a != .other

/-- Art. 3(2): designations as (Member State, printing body) pairs; each Member State has
    exactly one body. -/
def designationOk (ds : List (String × String)) (ms : String) : Bool :=
  (ds.filter (·.1 == ms)).length == 1

/-- Art. 3(2): the same body may be designated by two Member States (witness). -/
theorem shared_body_ok :
    designationOk [("BE", "Printer A"), ("LU", "Printer A")] "BE" = true ∧
      designationOk [("BE", "Printer A"), ("LU", "Printer A")] "LU" = true := by
  decide

/-- Art. 5(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468, two months
    from `start` (day number of the last day). -/
def councilPeriodLastDay (start : Date) : Nat := Period.lastDay start (.months 2)

/-- Art. 3(2): who is told of a designation or of a change of designated printing body: the
    Commission and the other Member States. -/
def designationRecipients : List String := ["Commission", "other Member States"]

/-- Art. 3(2): a Member State may change its designated body at any time, provided it
    informs the Commission and the other Member States. -/
def changeOk (informedCommission informedOthers : Bool) : Bool :=
  informedCommission && informedOthers

/-- Art. 5(1): the committee assisting the Commission is the one set up by Art. 6(2) of
    Regulation 1683/95 (uniform format for visas). -/
def committee : String := "Committee of Article 6(2) of Regulation (EC) No 1683/95"

/-- Art. 5(2): the procedure is that of Arts. 5 and 7 of Decision 1999/468 (regulatory
    procedure), with a two-month Council period. -/
def councilPeriodMonths : Nat := 2

/-- Art. 5(2): the two-month period ends no earlier than its start. -/
theorem councilPeriod_after (start : Date) (h : start.Valid) :
    start.toDays ≤ councilPeriodLastDay start :=
  Date.toDays_le_addMonths h 2

/-- Art. 5(3): the committee adopts its own rules of procedure. -/
def rulesOfProcedureBy : String := "the Committee"

/-! ## Art. 6: application dates -/

/-- Art. 6, second paragraph: adoption dates of the Art. 2 specifications (parameters). -/
structure SpecDates where
  /-- Art. 6(a): adoption of the specifications for the facial image. -/
  facialImage : Date
  /-- Art. 6(b): adoption of the specifications for fingerprints. -/
  fingerprints : Date
  deriving DecidableEq, Repr

/-- Art. 6(a): last day (day number) for applying the Regulation to the facial image,
    18 months after the adoption of the specifications. -/
def facialImageDeadline (s : SpecDates) : Nat := Period.lastDay s.facialImage (.months 18)

/-- Art. 6(b): last day (day number) for applying the Regulation to fingerprints, 36 months
    after the adoption of the specifications. -/
def fingerprintDeadline (s : SpecDates) : Nat := Period.lastDay s.fingerprints (.months 36)

/-- Art. 6(a): the deadline is not before the adoption. -/
theorem facialImageDeadline_after (s : SpecDates) (h : s.facialImage.Valid) :
    s.facialImage.toDays ≤ facialImageDeadline s :=
  Date.toDays_le_addMonths h 18

/-- Art. 6(b): the deadline is not before the adoption. -/
theorem fingerprintDeadline_after (s : SpecDates) (h : s.fingerprints.Valid) :
    s.fingerprints.toDays ≤ fingerprintDeadline s :=
  Date.toDays_le_addMonths h 36

/-- Art. 6(a): a later adoption never brings the facial image deadline forward. -/
theorem facialImageDeadline_mono (s t : SpecDates) (hs : s.facialImage.Valid)
    (ht : t.facialImage.Valid) (h : s.facialImage ≤ t.facialImage) :
    facialImageDeadline s ≤ facialImageDeadline t :=
  Date.addMonths_mono hs ht h 18

/-- Art. 6(b): a later adoption never brings the fingerprint deadline forward. -/
theorem fingerprintDeadline_mono (s t : SpecDates) (hs : s.fingerprints.Valid)
    (ht : t.fingerprints.Valid) (h : s.fingerprints ≤ t.fingerprints) :
    fingerprintDeadline s ≤ fingerprintDeadline t :=
  Date.addMonths_mono hs ht h 36

/-- Art. 6, second paragraph: the validity of documents already issued is not affected; a
    document issued before the deadline remains valid for the holder until expiry. -/
def stillValid (doc : Document) (d : Date) : Bool := validForHolder doc d

end EuLaw.Migration.Passports
