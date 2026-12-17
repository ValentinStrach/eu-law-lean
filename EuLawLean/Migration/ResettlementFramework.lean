import EuLawLean.Time.Calendar

/-!
# Union Resettlement and Humanitarian Admission Framework: Regulation (EU) 2024/1350

Source: Regulation (EU) 2024/1350 of the European Parliament and of the Council of 14 May 2024
establishing a Union Resettlement and Humanitarian Admission Framework, and amending
Regulation (EU) 2021/1147, OJ L, 2024/1350, 22.5.2024, ELI
<http://data.europa.eu/eli/reg/2024/1350/oj>, consolidated version 02024R1350-20240522 (with the
Corrigendum of 25 November 2025), retrieved from CELLAR.

The Regulation creates a two-year Union Resettlement and Humanitarian Admission Plan, with
resettlement, humanitarian admission and emergency admission, and lays down eligibility,
refusal grounds, consent and the admission procedure.

Checked figures and rules:
* Art. 5: eligibility needs a protection need (refugee-like or serious harm) and at least one
  category; vulnerable persons, with seven groups (women and girls at risk, minors,
  survivors of violence or torture, protection needs, medical needs, disabilities, no
  foreseeable durable solution); family members under Art. 5(4).
* Art. 6: mandatory refusal grounds (a) to (f), optional grounds (a) to (d), applied without
  discrimination.
* Art. 7: the procedure applies to persons who consented and have not withdrawn; implicit
  withdrawal for failure to provide data or attend the interview, unless excused.
* Art. 8: a two-year Union Plan adopted by the Council in the year before implementation, with
  resettlement at not less than approximately 60 % of the total.
* Art. 15: Commission report by 12 June 2028, review within two years.
* Art. 16: entry into force on the twentieth day following publication (OJ, 22 May 2024, so
  11 June 2024); Art. 9(24) applies from 12 June 2026.

Assumptions:
* The protection need and the categories are Boolean inputs.
* The categories of vulnerable persons are an enumerated list.

Completed in the December 17 wave: Arts. 1 to 4 and 9 to 14 (no right to admission,
forms of admission, aims, referrers and preferences, contact points, High-Level Committee,
associated countries, AMIF funding and the lump sums of Art. 14); the qualitative findings are
Boolean inputs.
-/

namespace EuLaw.Migration.ResettlementFramework

open EuLaw.Time

/-! ## Eligibility (Art. 5) -/

/-- Art. 5: the protection need, from the refugee definition or serious harm. -/
inductive ProtectionNeed where
  | refugeeLike
  | seriousHarm
  deriving DecidableEq, Repr

/-- Art. 5(3)(a): the vulnerable groups. -/
inductive VulnerableGroup where
  | womenAndGirlsAtRisk
  | minors
  | violenceOrTortureSurvivors
  | protectionNeeds
  | medicalNeeds
  | disabilities
  | noDurableSolution
  deriving DecidableEq, Repr

/-- Art. 5(3)(a): the seven groups. -/
def vulnerableGroups : List VulnerableGroup :=
  [.womenAndGirlsAtRisk, .minors, .violenceOrTortureSurvivors, .protectionNeeds, .medicalNeeds,
   .disabilities, .noDurableSolution]

/-- Art. 5(3)(a): seven groups. -/
theorem vulnerableGroups_length : vulnerableGroups.length = 7 := rfl

/-- Art. 5(3): a category, vulnerable person or family member. -/
inductive Category where
  | vulnerable
  | familyMember
  deriving DecidableEq, Repr

/-- Art. 5: eligibility needs a protection need and at least one category. -/
def eligible (need : Bool) (category : Bool) : Bool :=
  need && category

/-- Art. 5(1) and (2): no eligibility without a protection need. -/
theorem no_need_not_eligible (c : Bool) : eligible false c = false := rfl

/-- Art. 5(3): no eligibility without a category. -/
theorem no_category_not_eligible (n : Bool) : eligible n false = false := by
  cases n <;> rfl

/-- Art. 5(4): family unity extends eligibility to the listed family members. -/
def familyEligible (familyMember : Bool) : Bool :=
  familyMember

/-- Art. 5(4): a listed family member is eligible. -/
theorem family_eligible : familyEligible true = true := rfl

/-! ## Refusal (Art. 6) -/

/-- Art. 6(1): the mandatory refusal grounds. -/
inductive MandatoryGround where
  /-- (a): treated as nationals of the country of residence. -/
  | hasRightsOfResidenceCountry
  /-- (b): crime against peace, war crime, crime against humanity, serious crime, acts
      contrary to the principles of the UN. -/
  | seriousCrime
  /-- (c): danger to the community, public policy, security or public health. -/
  | danger
  /-- (d): SIS or national alert refusing entry. -/
  | alert
  /-- (e): already granted international protection or humanitarian status. -/
  | alreadyProtected
  /-- (f): refused admission under (c) or (d) in the last three years. -/
  | refusedWithinThreeYears
  deriving DecidableEq, Repr

/-- Art. 6(2): the optional refusal grounds. -/
inductive OptionalGround where
  /-- (a): consent not given or withdrawn. -/
  | noConsent
  /-- (b): other crime punishable by at least one year. -/
  | otherCrime
  /-- (c): refusal of the pre-departure orientation programme. -/
  | refusedOrientation
  /-- (d): no adequate support for the vulnerability. -/
  | cannotSupport
  deriving DecidableEq, Repr

/-- Art. 6(1): a mandatory ground forces refusal. -/
def refusalMandatory (grounds : List MandatoryGround) : Bool :=
  !grounds.isEmpty

/-- Art. 6(1): a serious crime forces refusal. -/
theorem serious_crime_refused : refusalMandatory [.seriousCrime] = true := rfl

/-- Art. 6(1): no ground, no mandatory refusal. -/
theorem no_ground_no_refusal : refusalMandatory [] = false := rfl

/-- Art. 6(2): an optional ground allows refusal but does not force it. -/
def refusalOptional (grounds : List OptionalGround) : Bool :=
  !grounds.isEmpty

/-- Art. 6: admission is refused with a mandatory ground or an optional ground. -/
def refused (e : Bool) (mandatory optional : Bool) : Bool :=
  !e || mandatory || optional

/-- Art. 6(1): a mandatory ground always refuses admission. -/
theorem mandatory_refuses (e o : Bool) : refused e true o = true := by
  simp [refused]

/-- Art. 6: with no ground and eligibility, admission is not refused. -/
theorem admitted_without_ground (e o : Bool) (he : e = true) (ho : o = false) :
    refused e false o = false := by
  simp [refused, he, ho]

/-! ## Consent (Art. 7) -/

/-- Art. 7(2): implicit withdrawal of consent on failure, unless the person was not informed,
    complied later, or the failure was beyond control. -/
def implicitWithdrawal (failed informed complied beyondControl : Bool) : Bool :=
  failed && informed && !complied && !beyondControl

/-- Art. 7(1): the procedure applies to consenting persons who have not withdrawn. -/
def consentHolds (consented withdrawn : Bool) : Bool :=
  consented && !withdrawn

/-- Art. 7(1): no procedure without consent. -/
theorem no_procedure_without_consent (w : Bool) : consentHolds false w = false := rfl

/-- Art. 7(2): a person not informed is not deemed to have withdrawn. -/
theorem no_withdrawal_if_uninformed (c b : Bool) : implicitWithdrawal true false c b = false := by
  simp [implicitWithdrawal]

/-! ## Union Plan (Art. 8) -/

/-- Art. 8(3)(a): resettlement is at least approximately 60 % of the total admitted. -/
def resettlementAtLeast60 (total resettled : Nat) : Bool :=
  decide (total * 60 ≤ resettled * 100)

/-- Art. 8(3)(a): exactly 60 % meets the floor. -/
theorem sixty_percent_meets : resettlementAtLeast60 100 60 = true := by decide

/-- Art. 8(3)(a): 59 % does not. -/
theorem fifty_nine_percent_fails : resettlementAtLeast60 100 59 = false := by decide

/-! ## Report, review and entry into force (Arts. 15 and 16) -/

/-- Art. 15(1): Commission report by 12 June 2028. -/
def reportDate : Date := ⟨2028, 6, 12⟩

/-- Art. 15(3): review within two years of the report. -/
def reviewDate : Date := ⟨2030, 6, 12⟩

/-- Art. 15: the review comes after the report. -/
theorem report_before_review : reportDate < reviewDate := by decide

/-- OJ publication on 22 May 2024. -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 16(1): the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 16(1): 11 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 11⟩ := by decide

/-- Art. 16(2): Art. 9(24) applies from 12 June 2026. -/
def art9_24Date : Date := ⟨2026, 6, 12⟩

/-- Art. 16: the special application date comes after entry into force. -/
theorem entry_before_art9_24 : entryIntoForce < art9_24Date := by decide

/-! ## Completion: subject matter, definitions, aims, admission procedure, cooperation,
committee, association, funding (Arts. 1-4, 9-14) -/

/-- Art. 1(2) and (3): the Regulation gives no right to admission and imposes no obligation on a
Member State to admit a particular person. -/
def rightToAdmission : Bool := false

/-- Art. 1(3): admission remains the Member State's decision. -/
theorem no_right_to_admission : rightToAdmission = false := rfl

/-- Art. 1(4): Member State contributions to the Union Plan are voluntary. -/
def contributionVoluntary : Bool := true

/-- Art. 2: the three forms of admission defined. -/
inductive AdmissionForm where
  | resettlement
  | humanitarianAdmission
  | emergencyAdmission
  deriving DecidableEq, Repr

/-- Art. 2: emergency admission is a form of humanitarian admission for urgent cases. -/
def emergencyIsHumanitarian : AdmissionForm → Bool
  | .emergencyAdmission => true
  | .humanitarianAdmission => true
  | .resettlement => false

/-- Art. 3: the three aims (a) to (c). -/
inductive Aim where
  | legalSafeRoutes
  | durableSolutions
  | globalSolidarity
  deriving DecidableEq, Repr

/-- Art. 3: three aims. -/
def aims : List Aim := [.legalSafeRoutes, .durableSolutions, .globalSolidarity]

theorem aims_length : aims.length = 3 := rfl

/-- Art. 4: the three bases for admission, (a) resettlement, (b) humanitarian admission,
(c) emergency admission. -/
def admissionForms : List AdmissionForm :=
  [.resettlement, .humanitarianAdmission, .emergencyAdmission]

theorem admissionForms_length : admissionForms.length = 3 := rfl

/-- Art. 9(1): who refers a person: the UNHCR for resettlement; the Asylum Agency, the UNHCR
or another relevant body for humanitarian admission. -/
inductive Referrer where
  | unhcr
  | asylumAgency
  | otherRelevantBody
  deriving DecidableEq, Repr

/-- Art. 9(1): admissible referrer for each form. -/
def referrerAllowed : AdmissionForm → Referrer → Bool
  | .resettlement, .unhcr => true
  | .resettlement, _ => false
  | _, _ => true

theorem resettlement_needs_unhcr : referrerAllowed .resettlement .asylumAgency = false := rfl

/-- Art. 9(2): grounds on which a Member State may give preference: family links, social links
and vulnerabilities (inputs). -/
def preferenceGiven (familyLinks socialLinks vulnerability : Bool) : Bool :=
  familyLinks || socialLinks || vulnerability

/-- Art. 9: a person proceeds to a decision only after eligibility, consent and the absence of
a refusal ground (Arts. 5 to 7 combined). -/
def proceedsToDecision (eligibleP consent refusal : Bool) : Bool :=
  eligibleP && consent && !refusal

theorem refusal_stops (e c : Bool) : proceedsToDecision e c true = false := by
  cases e <;> cases c <;> rfl

/-- Art. 10: each Member State designates a national contact point; the Asylum Agency supports
on request (inputs). -/
def cooperationInPlace (contactPoint : Bool) : Bool := contactPoint

/-- Art. 11: the High-Level Resettlement and Humanitarian Admission Committee, chaired by the
Commission, meets at least once a year. -/
def committeeMinMeetingsPerYear : Nat := 1

/-- Art. 11: minutes published, subject to Art. 4 of Regulation 1049/2001. -/
def minutesPublished (exceptionApplies : Bool) : Bool := !exceptionApplies

/-- Art. 12: the associated countries that may be invited. -/
inductive Associated where
  | iceland
  | liechtenstein
  | norway
  | switzerland
  deriving DecidableEq, Repr

def associatedCountries : List Associated := [.iceland, .liechtenstein, .norway, .switzerland]

theorem associatedCountries_length : associatedCountries.length = 4 := rfl

/-- Art. 13: financial support comes from the Asylum, Migration and Integration Fund
(Regulation 2021/1147). -/
def fundedUnder : String := "Regulation (EU) 2021/1147"

/-- Art. 14 (amending Art. 19 of Regulation 2021/1147): lump sum in euros per person admitted.
Resettled persons EUR 10 000; humanitarian admission EUR 6 000, raised to EUR 8 000 for the
vulnerable groups listed in points (a) to (d). -/
def lumpSum (form : AdmissionForm) (vulnerableAD : Bool) : Nat :=
  match form with
  | .resettlement => 10000
  | _ => if vulnerableAD then 8000 else 6000

theorem lumpSum_resettlement (v : Bool) : lumpSum .resettlement v = 10000 := rfl
theorem lumpSum_humanitarian : lumpSum .humanitarianAdmission false = 6000 := rfl
theorem lumpSum_vulnerable : lumpSum .emergencyAdmission true = 8000 := rfl

end EuLaw.Migration.ResettlementFramework
