import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Authorisation of same biocidal products: Commission Implementing Regulation (EU) No 414/2013

Source: Commission Implementing Regulation (EU) No 414/2013 of 6 May 2013 specifying a
procedure for the authorisation of same biocidal products in accordance with Regulation (EU)
No 528/2012 of the European Parliament and of the Council, OJ L 125, 7.5.2013, p. 4, CELEX
32013R0414, ELI <https://eur-lex.europa.eu/eli/reg_impl/2013/414/oj>, consolidated version
02013R0414-20161101 (amended by Commission Implementing Regulation (EU) 2016/1802),
retrieved from CELLAR on 16 December 2026. The Biocidal Products Regulation 528/2012 is
modelled in `EuLawLean/Chemicals/Biocides.lean`.

Checked figures and rules:
* Art. 1: a same product is identical to the related reference product (a single biocidal
  product, a family or an individual product of a family, authorised or registered under
  Directive 98/8/EC or Regulation 528/2012, or the subject of a pending application), with
  regard to all the latest information submitted, except information that can be the subject
  of an administrative change under Implementing Regulation 354/2013.
* Art. 2: the application contains (a) the authorisation or application number of the
  reference product, (b) the proposed differences and the evidence of identity on all other
  aspects, (c) the letters of access where Art. 59(1) of Regulation 528/2012 requires them,
  and (d) a draft summary of the biocidal product characteristics.
* Art. 3: national applications go to the competent authority that granted (or is asked to
  grant) the reference product's national authorisation, or, for a Union-authorised
  reference product, to the authority of the Member State where the authorisation is sought;
  validation within 30 days of acceptance, checking the Art. 2 information and that the
  differences are merely administrative changes.
* Art. 4: Union applications go to the Agency; no confirmation of similar conditions of use
  across the Union and no evaluating competent authority; the Agency validates within 30
  days, with the same administrative-change check.
* Art. 4a: simplified-procedure applications go to the authority that granted the reference
  authorisation, and are accepted under Art. 26(2) of Regulation 528/2012.
* Art. 4b: the Agency draws up and updates guidelines after consulting the Member States,
  the Commission and interested parties.
* Art. 5: the national decision within 60 days from validation, or from the reference
  product's decision when that is later.
* Art. 6: the Agency's opinion within 30 days from validation, or from the reference
  product's opinion when that is later; a recommending opinion contains at least the Art. 19
  statement with the draft summary and, where relevant, the terms and conditions.
* Art. 6a: the simplified-procedure decision within 60 days from acceptance, or from the
  reference product's decision when later, with the same checks, and Art. 27 of Regulation
  528/2012 for the other Member States.
* Art. 7: the same product bears a different authorisation number, its authorisation content
  is identical to the reference product's except for the differing information, and the
  Register links them.
* Art. 8: entry into force on the twentieth day following publication (OJ of 7 May 2013,
  so 27 May 2013), application from 1 September 2013.

Assumptions:
* Which differences are administrative changes is decided by Regulation 354/2013, not
  modelled here: each `Difference` carries that fact as data.
* Days are natural numbers and deadlines are day counts from their starting event; the
  Regulation 1182/71 working-day rules are not applied (the act states plain day counts).
* Art. 4a(2) refers to Art. 26(2) of Regulation 528/2012, not repeated here: acceptance is
  modelled as requiring the Art. 2 information only.
* The guidelines of Art. 4b have no normative content in the act: only the consultation
  duty is modelled.

Not modelled: the procedure of Regulation 354/2013 (Art. 7(2)), the Register's technical
rules, and the substantive conditions of Arts. 19 and 25 of Regulation 528/2012.
-/

namespace EuLaw.Chemicals.SameBiocidalProducts

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the same product and the related reference product -/

/-- An aspect on which a same product may differ from its related reference product. -/
structure Difference where
  /-- Name of the aspect. -/
  aspect : String
  /-- Whether it can be the subject of an administrative change under Regulation 354/2013. -/
  administrative : Bool
  deriving Repr

/-- Art. 1: the relation between a same product and its related reference product. -/
structure SameProduct where
  /-- The reference product is authorised or registered under Directive 98/8/EC or
      Regulation 528/2012, or an application has been submitted. -/
  referenceAuthorisedOrApplied : Bool
  /-- The proposed differences, on the latest information submitted. -/
  differences : List Difference
  /-- The products are identical on all other aspects. -/
  identicalElsewhere : Bool
  deriving Repr

/-- Art. 1: a same product is identical to the reference product except for information that
    can be the subject of an administrative change under Regulation 354/2013. -/
def sameProductOk (p : SameProduct) : Bool :=
  p.referenceAuthorisedOrApplied && p.identicalElsewhere &&
    p.differences.all (fun d => d.administrative)

/-- Art. 1: the reference product is authorised, registered, or the subject of an
    application. -/
theorem same_product_needs_reference (p : SameProduct) (h : sameProductOk p = true) :
    p.referenceAuthorisedOrApplied = true := by
  have h' := h
  simp only [sameProductOk, Bool.and_eq_true] at h'
  exact h'.1.1

/-- Art. 1: the products are identical on all other aspects. -/
theorem same_product_needs_identity (p : SameProduct) (h : sameProductOk p = true) :
    p.identicalElsewhere = true := by
  have h' := h
  simp only [sameProductOk, Bool.and_eq_true] at h'
  exact h'.1.2

/-- Art. 1: every proposed difference is an administrative change. -/
theorem same_product_difference_administrative (p : SameProduct) (h : sameProductOk p = true)
    (d : Difference) (hd : d ∈ p.differences) : d.administrative = true := by
  have h' := h
  simp only [sameProductOk, Bool.and_eq_true] at h'
  exact List.all_eq_true.mp h'.2 d hd

/-- Art. 1: an administrative change keeps the product a same product. -/
theorem same_product_example :
    sameProductOk { referenceAuthorisedOrApplied := true, differences := [{ aspect := "label", administrative := true }], identicalElsewhere := true } = true :=
  rfl

/-- Art. 1: a difference that is not an administrative change breaks the same-product
    relation. -/
theorem same_product_non_admin_rejected :
    sameProductOk { referenceAuthorisedOrApplied := true, differences := [{ aspect := "active substance source", administrative := false }], identicalElsewhere := true } = false :=
  rfl

/-! ## Art. 2: content of applications -/

/-- Art. 2: what an application for a same product contains. -/
structure Application where
  /-- (a) the authorisation number, or the application number, of the reference product. -/
  referenceNumber : Bool
  /-- (b) the proposed differences are indicated. -/
  differencesIndicated : Bool
  /-- (b) evidence that the products are identical on all other aspects. -/
  identicalElsewhere : Bool
  /-- (c) letters of access are required (Art. 59(1) of Regulation 528/2012). -/
  lettersRequired : Bool
  /-- (c) letters of access to the data supporting the reference authorisation. -/
  lettersOfAccess : Bool
  /-- (d) a draft summary of the biocidal product characteristics. -/
  draftSummary : Bool
  /-- The proposed differences themselves. -/
  differences : List Difference
  deriving Repr

/-- Art. 2: the application is complete with the four elements, the letters of access being
    needed only where required. -/
def complete (a : Application) : Bool :=
  a.referenceNumber && a.differencesIndicated && a.identicalElsewhere &&
    (!a.lettersRequired || a.lettersOfAccess) && a.draftSummary

/-- Art. 2(a): the reference number is necessary. -/
theorem complete_needs_reference_number (a : Application) (h : complete a = true) :
    a.referenceNumber = true := by
  have h' := h
  simp only [complete, Bool.and_eq_true] at h'
  exact h'.1.1.1.1

/-- Art. 2(b): indicating the differences is necessary. -/
theorem complete_needs_differences_indicated (a : Application) (h : complete a = true) :
    a.differencesIndicated = true := by
  have h' := h
  simp only [complete, Bool.and_eq_true] at h'
  exact h'.1.1.1.2

/-- Art. 2(b): the evidence of identity on all other aspects is necessary. -/
theorem complete_needs_identity (a : Application) (h : complete a = true) :
    a.identicalElsewhere = true := by
  have h' := h
  simp only [complete, Bool.and_eq_true] at h'
  exact h'.1.1.2

/-- Art. 2(c): letters of access are required only where the data protection rules require
    them. -/
theorem letters_when_not_required (a : Application) (hr : a.lettersRequired = false) :
    (!a.lettersRequired || a.lettersOfAccess) = true := by
  simp [hr]

/-- Art. 2(c): where letters of access are required, completeness depends on having them. -/
theorem letters_when_required (a : Application) (hr : a.lettersRequired = true) :
    (!a.lettersRequired || a.lettersOfAccess) = a.lettersOfAccess := by
  simp [hr]

/-- Art. 2(c): where no letters are required, submitting them changes nothing. -/
theorem complete_without_letters (a : Application) (hr : a.lettersRequired = false) :
    complete { a with lettersOfAccess := false } = complete a := by
  simp [complete, hr]

/-- Art. 2(d): the draft summary is necessary. -/
theorem complete_needs_draft_summary (a : Application) (h : complete a = true) :
    a.draftSummary = true := by
  have h' := h
  simp only [complete, Bool.and_eq_true] at h'
  exact h'.2

/-! ## Arts. 3, 4, 4a and 6a: validation and acceptance -/

/-- Art. 3(2), 4(4) and 6a(2): validation checks the Art. 2 information and that the
    differences are merely administrative changes. -/
def validates (a : Application) : Bool :=
  complete a && a.differences.all (fun d => d.administrative)

/-- Arts. 3(2) and 4(4): validation presupposes a complete application. -/
theorem validates_needs_complete (a : Application) (h : validates a = true) :
    complete a = true := by
  have h' := h
  simp only [validates, Bool.and_eq_true] at h'
  exact h'.1

/-- Arts. 3(2), 4(5) and 6a(2): a validated difference is an administrative change. -/
theorem validates_difference_administrative (a : Application) (h : validates a = true)
    (d : Difference) (hd : d ∈ a.differences) : d.administrative = true := by
  have h' := h
  simp only [validates, Bool.and_eq_true] at h'
  exact List.all_eq_true.mp h'.2 d hd

/-- Art. 4a(2): acceptance under Art. 26(2) of Regulation 528/2012, of which only the Art. 2
    information is modelled here. -/
def accepted (a : Application) : Bool := complete a

/-- Art. 4a(2): an accepted application carries the Art. 2 information. -/
theorem accepted_needs_complete (a : Application) (h : accepted a = true) :
    complete a = true := h

/-! ## Art. 4b: guidelines -/

/-- Art. 4b: the consultation before the Agency's guidelines. -/
structure Guidelines where
  consultedMemberStates : Bool
  consultedCommission : Bool
  consultedInterestedParties : Bool
  deriving Repr

/-- Art. 4b(1): the guidelines are drawn up after consulting the three groups. -/
def guidelinesValid (g : Guidelines) : Bool :=
  g.consultedMemberStates && g.consultedCommission && g.consultedInterestedParties

/-- Art. 4b(1): every consultation is necessary. -/
theorem guidelines_need_all_three (g : Guidelines) (h : guidelinesValid g = true) :
    g.consultedMemberStates = true ∧ g.consultedCommission = true ∧
      g.consultedInterestedParties = true := by
  have h' := h
  simp only [guidelinesValid, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-- Art. 4b(1): all three consultations together are enough. -/
theorem guidelines_example :
    guidelinesValid { consultedMemberStates := true, consultedCommission := true, consultedInterestedParties := true } = true :=
  rfl

/-- Art. 4b(1): skipping the Commission's consultation is not allowed. -/
theorem guidelines_without_commission :
    guidelinesValid { consultedMemberStates := true, consultedCommission := false, consultedInterestedParties := true } = false :=
  rfl

/-! ## Arts. 3, 4, 5, 6 and 6a: authorities and time limits -/

/-- The authority receiving an application. -/
inductive Authority where
  /-- The competent authority that granted the reference authorisation. -/
  | grantingCA
  /-- The competent authority of the Member State where the national authorisation is
      sought. -/
  | soughtMemberStateCA
  /-- The European Chemicals Agency. -/
  | agency
  deriving DecidableEq, Repr

/-- The authorisation route of a product. -/
inductive Route where
  | national
  | unionAuthorisation
  | simplified
  deriving DecidableEq, Repr

/-- Arts. 3(1), 3(1a), 4(1) and 4a(1): where an application of a given route goes, for a
    reference product of a given route. `none`: the act does not provide that combination. -/
def receivingAuthority : Route → Route → Option Authority
  | .national, .national => some .grantingCA
  | .unionAuthorisation, .national => some .soughtMemberStateCA
  | .unionAuthorisation, .unionAuthorisation => some .agency
  | .simplified, .simplified => some .grantingCA
  | _, _ => none

/-- Art. 3(1): a national reference product's application goes to the granting authority. -/
theorem national_reference : receivingAuthority .national .national = some .grantingCA := rfl

/-- Art. 3(1a): a Union-authorised reference product with a national application goes to the
    authority of the Member State where the authorisation is sought. -/
theorem union_reference_national_application :
    receivingAuthority .unionAuthorisation .national = some .soughtMemberStateCA := rfl

/-- Art. 4(1): a Union application goes to the Agency. -/
theorem union_reference_union_application :
    receivingAuthority .unionAuthorisation .unionAuthorisation = some .agency := rfl

/-- Arts. 3(1a) and 4(1): for one Union-authorised reference product, the national and the
    Union route go to different fora. -/
theorem union_reference_two_fora :
    receivingAuthority .unionAuthorisation .national ≠
      receivingAuthority .unionAuthorisation .unionAuthorisation := by decide

/-- Art. 4a(1): the simplified procedure goes to the granting authority. -/
theorem simplified_reference :
    receivingAuthority .simplified .simplified = some .grantingCA := rfl

/-- Art. 3(1a) is for national applications only: a Union application for a nationally
    authorised reference product is not provided for. -/
theorem national_reference_union_application :
    receivingAuthority .national .unionAuthorisation = none := rfl

/-- Arts. 3(2) and 4(4): the validation time limit, in days from acceptance. -/
def validationDays : Nat := 30

/-- Art. 5: the time limit for the national decision, in days from validation. -/
def nationalDecisionDays : Nat := 60

/-- Art. 6(1): the time limit for the Agency's opinion, in days from validation. -/
def agencyOpinionDays : Nat := 30

/-- Art. 6a(1): the time limit for the simplified-procedure decision, in days from
    acceptance. -/
def simplifiedDecisionDays : Nat := 60

/-- Arts. 3(2) and 5: the national decision is due 60 days after validation, or after the
    reference product's decision when that comes later. -/
def decisionDeadline (validation referenceDecision : Nat) : Nat :=
  max validation referenceDecision + nationalDecisionDays

/-- Art. 5: the decision is never due before the reference product's decision. -/
theorem decision_not_before_reference (validation referenceDecision : Nat) :
    referenceDecision ≤ decisionDeadline validation referenceDecision :=
  Nat.le_trans (Nat.le_max_right validation referenceDecision) (Nat.le_add_right _ _)

/-- Arts. 3(2) and 5: the decision comes after validation. -/
theorem validation_before_decision : validationDays < nationalDecisionDays := by decide

/-- Arts. 4(4) and 6(1): the Agency's opinion is due earlier than the national decision.
    -/
theorem opinion_before_decision : agencyOpinionDays < nationalDecisionDays := by decide

/-- Art. 6a(1): the simplified-procedure decision keeps the 60-day limit. -/
theorem simplified_decision_days : simplifiedDecisionDays = nationalDecisionDays := rfl

/-- Art. 6(1): the opinion is due 30 days after validation, or after the reference product's
    opinion when that comes later. -/
def opinionDeadline (validation referenceOpinion : Nat) : Nat :=
  max validation referenceOpinion + agencyOpinionDays

/-- Art. 6(1): the opinion is never due before the reference product's opinion. -/
theorem opinion_not_before_reference (validation referenceOpinion : Nat) :
    referenceOpinion ≤ opinionDeadline validation referenceOpinion :=
  Nat.le_trans (Nat.le_max_right validation referenceOpinion) (Nat.le_add_right _ _)

/-! ## Art. 6(2): content of a recommending opinion -/

/-- Art. 6(2): the elements of the Agency's opinion. -/
structure Opinion where
  /-- The Agency recommends the authorisation. -/
  recommendsAuthorisation : Bool
  /-- (a) the statement on Art. 19 of Regulation 528/2012. -/
  art19Statement : Bool
  /-- (a) the draft summary of the biocidal product characteristics. -/
  draftSummary : Bool
  /-- (b) the terms and conditions, where relevant. -/
  conditions : List String
  deriving Repr

/-- Art. 6(2): a recommending opinion carries both elements of point (a). -/
def opinionComplete (o : Opinion) : Bool :=
  !o.recommendsAuthorisation || (o.art19Statement && o.draftSummary)

/-- Art. 6(2)(a): a recommending opinion states the Art. 19 position. -/
theorem recommendation_needs_statement (o : Opinion) (h : opinionComplete o = true)
    (hr : o.recommendsAuthorisation = true) : o.art19Statement = true := by
  have h' := h
  simp only [opinionComplete, hr, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h'
  exact h'.1

/-- Art. 6(2)(a): a recommending opinion carries the draft summary. -/
theorem recommendation_needs_summary (o : Opinion) (h : opinionComplete o = true)
    (hr : o.recommendsAuthorisation = true) : o.draftSummary = true := by
  have h' := h
  simp only [opinionComplete, hr, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h'
  exact h'.2

/-- Art. 6(2): a non-recommending opinion has no further required element. -/
theorem non_recommending_opinion :
    opinionComplete { recommendsAuthorisation := false, art19Statement := false, draftSummary := false, conditions := [] } = true :=
  rfl

/-! ## Art. 7: authorisations -/

/-- Art. 7(1): the same product's number differs from the reference product's. -/
def numberDiffers (same reference : Nat) : Bool := decide (same ≠ reference)

/-- Art. 7(1): a product does not differ from itself. -/
theorem number_differs_irrefl (n : Nat) : numberDiffers n n = false := by
  simp [numberDiffers]

/-- Art. 7(1): a differing number is a different number. -/
theorem number_differs_ne (same reference : Nat) (h : numberDiffers same reference = true) :
    same ≠ reference := of_decide_eq_true h

/-- Art. 7(1): an example of two different numbers. -/
theorem number_differs_example : numberDiffers 1001 1000 = true := by decide

/-- Art. 7(1): the authorisation of a same product against its reference. -/
structure SameAuthorisation where
  sameNumber : Nat
  referenceNumber : Nat
  /-- The content is identical except for the information on which the products differ. -/
  identicalExceptDifferences : Bool
  /-- The Register shows the link between the two products. -/
  registerLink : Bool
  deriving Repr

/-- Art. 7(1): the authorisation is well formed with a different number, identical content
    apart from the differences, and the Register link. -/
def sameAuthorisationOk (a : SameAuthorisation) : Bool :=
  numberDiffers a.sameNumber a.referenceNumber && a.identicalExceptDifferences &&
    a.registerLink

/-- Art. 7(1): a well formed same-product authorisation has a number different from the
    reference product's. -/
theorem same_authorisation_number_differs (a : SameAuthorisation)
    (h : sameAuthorisationOk a = true) : a.sameNumber ≠ a.referenceNumber := by
  have h' := h
  simp only [sameAuthorisationOk, Bool.and_eq_true] at h'
  exact number_differs_ne _ _ h'.1.1

/-- Art. 7(1): the same authorisation number is refused. -/
theorem same_number_rejected :
    sameAuthorisationOk { sameNumber := 1000, referenceNumber := 1000, identicalExceptDifferences := true, registerLink := true } = false :=
  rfl

/-! ## Art. 8: entry into force -/

/-- Publication in the Official Journal (OJ L 125, 7.5.2013, p. 4). -/
def published : Date := ⟨2013, 5, 7⟩

/-- Art. 8: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 8: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 8: the date of application. -/
def appliesFrom : Date := ⟨2013, 9, 1⟩

/-- Art. 8: the Regulation applies only after it entered into force. -/
theorem application_after_entry : inForce.toDays < appliesFrom.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Chemicals.SameBiocidalProducts
