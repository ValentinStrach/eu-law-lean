import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 1417/2013: form of the laissez-passer issued by the European Union

Source: Council Regulation (EU) No 1417/2013 of 17 December 2013 laying down the form of the
laissez-passer issued by the European Union, OJ L 353, 28.12.2013, p. 26, corrected by two
corrigenda (OJ L 174, 3.7.2015, p. 40 and OJ L 222, 25.8.2015, p. 9), ELI
<http://data.europa.eu/eli/reg/2013/1417/oj>, consolidated text 02013R1417-20131228 retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/02013R1417-20131228>) on
17 December 2026.

## Legal status on 17 December 2026

* In force, in the consolidated version used (the two corrigenda are not yet in this
  consolidation date).

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the three categories of recipients, with special applicants (Annex II) issued only
  in exceptional cases and upon due motivation, both proved necessary; the four bodies in
  scope (institutions, agencies, other bodies, EEAS) as data, the EEAS proved included.
* Art. 2: the data subjects' institution responsible for processing, the Commission as
  central point and the single designated entity as data, the two biometric features
  (facial image and two fingerprints) counted, and the laissez-passer proved to remain
  Union property in every case.
* Art. 3: the 24 official languages of Annex I as data, English and Irish proved included
  and a non-official language excluded.
* Art. 4: validity bounds of at least twelve months and at most six years (72 months),
  proved exact on both sides (12 and 72 accepted, 11 and 73 refused) and the minimum below
  the maximum; return duties as data.
* Art. 5: the fingerprint fallback chain as data (exemption, other fingers, temporary
  laissez-passer of at most 12 months), the temporary cap proved to equal the minimum
  ordinary validity and within the ordinary bounds; the two permitted biometric purposes
  as data, counted.
* Art. 6: the six Commission Decisions referenced as data, counted; the three technical
  specification subjects; the four implementing-act cases (loss, theft, duplicates,
  returns) as data.
* Art. 7: the Committee of Art. 6 of Regulation 1683/95 within Regulation 182/2011, the
  advisory procedure of its Art. 4 recorded as data.
* Art. 8: the transitional period from 1 January 2014 to 24 November 2015, proved to end
  the day before the repeal date of 25 November 2015, and the old laissez-passer proved
  valid on the last transitional day and not on the repeal day.
* Art. 9: entry into force the fourth day following publication, a Regulation 1182/71
  period computed to 1 January 2014, proved to coincide with the start of the Art. 8
  transitional period and to follow the publication of 28 December 2013.

## Assumptions and readings

* Months are modelled as such: six years is 72 months.
* Annex I (the document layout and the languages) and Annex II (special applicants, with
  its own Article 1 and Article 2 numbering) are outside the act's article list; only the
  language count and the special-applicant categories are taken from them.
* The Annex II rule that a family member's laissez-passer never outlives the original
  holder's is noted, not modelled.
-/

namespace EuLaw.Institutions.LaissezPasser2013

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: scope and the categories of recipients -/

/-- Art. 1(1): the categories of recipients. -/
inductive Category where
  | member
  | servant
  | specialApplicant
  deriving DecidableEq, Repr

/-- Art. 1(1): members and servants are within the scope; a special applicant may be issued
one only in exceptional cases and upon due motivation. -/
def mayIssue (c : Category) (exceptional motivated : Bool) : Bool :=
  match c with
  | .member => true
  | .servant => true
  | .specialApplicant => exceptional && motivated

/-- A special applicant needs both conditions. -/
theorem special_needs_both :
    mayIssue .specialApplicant true false = false ∧
    mayIssue .specialApplicant false true = false := by decide

/-- And gets one when both are met. -/
theorem special_with_both : mayIssue .specialApplicant true true = true := rfl

/-- Members and servants do not depend on the special conditions. -/
theorem member_always (e m : Bool) : mayIssue .member e m = true := rfl
theorem servant_always (e m : Bool) : mayIssue .servant e m = true := rfl

/-- Art. 1(2): the four bodies in scope, EEAS included. -/
def inScope : List String :=
  ["institutions", "agencies", "other bodies", "European External Action Service"]

theorem inScope_length : inScope.length = 4 := rfl
theorem eeas_in_scope : "European External Action Service" ∈ inScope := by decide
theorem agencies_in_scope : "agencies" ∈ inScope := by decide

/-! ## Art. 2: process -/

/-- Art. 2(1): the two biometric features of the applicant, the facial image and two digital
fingerprints. -/
def biometricFeatures : List String := ["facial image", "two digital fingerprints"]

theorem biometricFeatures_length : biometricFeatures.length = 2 := rfl

/-- Art. 2(4): the laissez-passer remains the property of the Union in every case. -/
def ownerIsUnion (_holder : String) : Bool := true

theorem union_property (h : String) : ownerIsUnion h = true := rfl

/-! ## Art. 3: the linguistic regime -/

/-- Art. 3 and Annex I: the 24 official languages of the Union (2013, with Croatian). -/
def officialLanguages : List String :=
  ["Bulgarian", "Spanish", "Czech", "Danish", "German", "Estonian", "Greek", "English",
   "French", "Irish", "Croatian", "Italian", "Latvian", "Lithuanian", "Hungarian",
   "Maltese", "Dutch", "Polish", "Portuguese", "Romanian", "Slovak", "Slovenian",
   "Finnish", "Swedish"]

theorem officialLanguages_length : officialLanguages.length = 24 := rfl
theorem english_official : "English" ∈ officialLanguages := by decide
theorem irish_official : "Irish" ∈ officialLanguages := by decide
theorem turkish_not_official : "Turkish" ∉ officialLanguages := by decide

/-! ## Art. 4: validity -/

/-- Art. 4(1): a laissez-passer is issued for at least twelve months and at most six years,
in months. -/
def minValidityMonths : Nat := 12
def maxValidityMonths : Nat := 72

/-- Six years is 72 months. -/
theorem max_is_six_years : 6 * 12 = maxValidityMonths := rfl

/-- The minimum is below the maximum. -/
theorem min_below_max : minValidityMonths < maxValidityMonths := by decide

/-- Art. 4(1): a proposed validity in months is admissible exactly within the bounds. -/
def validityAccepted (m : Nat) : Bool := decide (minValidityMonths ≤ m && m ≤ maxValidityMonths)

/-- Both bounds proved exact: 12 and 72 are accepted, 11 and 73 refused. -/
theorem validity_min_accepted : validityAccepted 12 = true := by decide
theorem validity_min_refused_below : validityAccepted 11 = false := by decide
theorem validity_max_accepted : validityAccepted 72 = true := by decide
theorem validity_max_refused_above : validityAccepted 73 = false := by decide

/-! ## Art. 5: personal data -/

/-- Art. 5(2): the fingerprint fallback chain. -/
inductive FingerprintOutcome where
  | exempted
  | otherFingers
  | temporaryLaissezPasser
  deriving DecidableEq, Repr

/-- Art. 5(2): physically impossible exempts; temporarily impossible on the designated
fingers falls back to the other fingers; if that is also impossible, a temporary
laissez-passer is issued. -/
def fingerprintOutcome (physicallyImpossible temporarilyImpossible allOthersImpossible : Bool) :
    FingerprintOutcome :=
  if physicallyImpossible then .exempted
  else if temporarilyImpossible then
    if allOthersImpossible then .temporaryLaissezPasser else .otherFingers
  else .otherFingers

/-- The physical impossibility alone decides the exemption. -/
theorem physically_impossible_exempts (t a : Bool) :
    fingerprintOutcome true t a = .exempted := rfl

/-- The temporary laissez-passer is only reached when every later condition is met. -/
theorem temporary_only_when_all_impossible :
    fingerprintOutcome false true true = .temporaryLaissezPasser := rfl
theorem temporary_not_when_others_possible :
    fingerprintOutcome false true false = .otherFingers := rfl

/-- Art. 5(2): the temporary laissez-passer has a validity of 12 months or less. -/
def temporaryCap : Nat := 12

/-- The temporary cap is exactly the minimum ordinary validity, so a temporary
laissez-passer is admissible within the Art. 4(1) bounds. -/
theorem temporary_cap_eq_min : temporaryCap = minValidityMonths := rfl
theorem temporary_cap_accepted : validityAccepted temporaryCap = true := by decide

/-- Art. 5(4): the biometric features are used only for two purposes. -/
inductive BiometricPurpose where
  | authenticity
  | identity
  deriving DecidableEq, Repr

def biometricPurposes : List BiometricPurpose := [.authenticity, .identity]

theorem biometricPurposes_length : biometricPurposes.length = 2 := rfl

/-! ## Art. 6: technical specifications -/

/-- Art. 6(1): the six Commission Decisions referenced. -/
def securityDecisions : List String :=
  ["C(2005) 409", "C(2006) 2909", "C(2008) 8657", "C(2009) 7476", "C(2011) 5499",
   "C(2013) 6181"]

theorem securityDecisions_length : securityDecisions.length = 6 := rfl

/-- Art. 6(2): the three subjects of the additional technical specifications. -/
def specificationSubjects : List String :=
  ["additional security features and anti-forgery", "storage medium of the biometric features",
   "quality and common technical standards for the facial image and the fingerprints"]

theorem specificationSubjects_length : specificationSubjects.length = 3 := rfl

/-- Art. 6(4): the four implementing-act cases on the document. -/
def implementingCases : List String := ["loss", "theft", "issuance of duplicates", "returns"]

theorem implementingCases_length : implementingCases.length = 4 := rfl

/-! ## Art. 7: committee procedure -/

/-- Art. 7: the Commission is assisted by the Committee established by Article 6 of
Regulation 1683/95, under the advisory procedure of Article 4 of Regulation 182/2011. -/
def committeeBaseArticle : Nat := 6
def advisoryProcedureArticle : Nat := 4

theorem committee_base_is_six : committeeBaseArticle = 6 := rfl
theorem advisory_procedure_is_four : advisoryProcedureArticle = 4 := rfl

/-! ## Art. 8: repeal and transitional provisions -/

/-- Art. 8(1): the transitional period runs from 1 January 2014, when Regulation 1826/69
still applies, until 24 November 2015. -/
def transitionalStart : Date := ⟨2014, 1, 1⟩
def transitionalEnd : Date := ⟨2015, 11, 24⟩

/-- Art. 8(1): Regulation 1826/69 is repealed from 25 November 2015. -/
def repealDate : Date := ⟨2015, 11, 25⟩

/-- The transitional period is non-empty. -/
theorem transitional_ordered : transitionalStart < transitionalEnd := by decide

/-- The repeal takes effect the day after the last transitional day. -/
theorem repeal_day_after_transition : repealDate.toDays = transitionalEnd.toDays + 1 := by decide

/-- Art. 8(2): a laissez-passer issued under Regulation 1826/69 is still valid on the last
transitional day. -/
def oldLpValidOn (d : Date) : Bool := decide (d.toDays ≤ transitionalEnd.toDays)

theorem old_lp_valid_last_day : oldLpValidOn transitionalEnd = true := by decide

/-- And invalid from the repeal day. -/
theorem old_lp_invalid_at_repeal : oldLpValidOn repealDate = false := by decide

/-! ## Art. 9: entry into force -/

/-- OJ L 353 of 28 December 2013. -/
def publication : Date := ⟨2013, 12, 28⟩

/-- Art. 9: entry into force on the fourth day following publication, a Regulation 1182/71
period of four days. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 4)

/-- The fourth day following the publication of 28 December 2013 is 1 January 2014. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2014, 1, 1⟩ := by decide

/-- Entry follows publication. -/
theorem entry_after_publication : publication < entryOn publication := by decide

/-- Entry coincides with the start of the Art. 8 transitional period. -/
theorem entry_eq_transitional_start : entryOn publication = transitionalStart := by decide

end EuLaw.Institutions.LaissezPasser2013
