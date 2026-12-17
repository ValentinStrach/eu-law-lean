import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Delegated Regulation (EU) 2015/1972: FEAD irregularity reporting

Source: Commission Delegated Regulation (EU) 2015/1972 of 8 July 2015 supplementing
Regulation (EU) No 223/2014 of the European Parliament and of the Council with specific
provisions on the reporting of irregularities concerning the Fund for European Aid to the Most
Deprived, OJ L 293, 10.11.2015, p. 11, ELI
<http://data.europa.eu/eli/reg_del/2015/1972/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32015R1972>) on 17 December 2026.

## Legal status on 17 December 2026

* In force. Never amended: CELLAR has no consolidated version (no `02015R1972-*` CELEX), the
  article list is the original six articles.
* Art. 6: entry into force on the day following publication, so 11 November 2015 for the OJ of
  10 November 2015 (the Regulation is dated 8 July 2015).
* Sibling act: Commission Implementing Regulation (EU) 2015/1976 on the frequency and format of
  the same reports (`EuLaw.Regional.FEADIrregularities`).

## Checked figures and rules

* Art. 1: the Regulation determines which irregularities are reported and which data are
  provided.
* Art. 2(a): a suspected fraud is an irregularity that led to administrative or judicial
  proceedings to establish intentional behaviour.
* Art. 2(b): a primary administrative or judicial finding is a first written assessment
  concluding, on specific facts, that an irregularity was committed; it may later be revised or
  withdrawn, which the follow-up reports of Art. 4 carry.
* Art. 3(1): an irregularity is reported only if it affects an amount that EXCEEDS EUR 10 000 in
  contribution from the fund (strict comparison, checked at exactly 10 000 and one cent above)
  AND was the subject of a primary finding (each condition proved necessary).
* Art. 3(2): the fifteen items (a) to (o) of the initial report as data, the four conditional
  ones being (f), (h), (m) and (o).
* Art. 3(3): irregularities of the second subparagraph of Art. 30(2) of Regulation 223/2014 are
  excluded; the exclusion is an input fact of that Regulation.
* Art. 4(1): a follow-up report is due when information is missing or must be rectified.
* Art. 5(1): the Commission may use the information for risk analysis. Art. 5(2): professional
  confidentiality. Art. 5(3): disclosure only to persons whose duties require access. Art. 5(4):
  no other use. Each of the last two is opened by the provider's express consent, checked both
  ways.
* Art. 6: entry into force one day after publication.

## Assumptions and readings

* "Exceeds EUR 10 000" is read strictly, as the words say: an affected amount of exactly
  EUR 10 000 is not reported. Amounts are in cents, so 10 000 euro is 1 000 000 cents.
* The last sentence of Art. 3(3) (report in cases preceding a bankruptcy or of suspected fraud)
  is read as removing grounds of exclusion, not as waiving the EUR 10 000 threshold and the
  primary finding of Art. 3(1). Both readings are visible in the code, where the exclusion is a
  separate parameter.
* Art. 4(2), (3) are only noted: the penalty indications (administrative or criminal nature,
  Union or national law, whether fraud was established) and the Commission's request concern the
  content of a follow-up report, not a rule that can be computed here.
* The definitions of Regulation 223/2014 (Art. 2, first sentence), the CCI codes and the
  identity of the persons concerned are inputs.
-/

namespace EuLaw.Regional.FEADIrregularitiesDelegated

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 6: entry into force -/

/-- OJ L 293 of 10 November 2015. -/
def publication : Date := ⟨2015, 11, 10⟩

/-- Art. 6: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 6 is a one-day offset from publication. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 11 November 2015. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2015, 11, 11⟩ := by decide

/-! ## Art. 2: definitions -/

/-- Art. 2(a): a suspected fraud is an irregularity plus the initiation of administrative or
    judicial proceedings to establish intentional behaviour. -/
def suspectedFraud (irregularity proceedingsInitiated : Bool) : Bool :=
  irregularity && proceedingsInitiated

/-- Proceedings alone do not make a suspected fraud: the underlying irregularity is needed. -/
theorem no_suspectedFraud_without_irregularity (p : Bool) :
    suspectedFraud false p = false := by
  cases p <;> rfl

/-- Without proceedings there is no suspected fraud, whatever was found. -/
theorem no_suspectedFraud_without_proceedings (i : Bool) :
    suspectedFraud i false = false := by
  cases i <;> rfl

/-- Art. 2(b): a first written assessment by a competent authority. -/
structure PrimaryFinding where
  /-- It is in writing. -/
  written : Bool
  /-- It concludes, on specific facts, that an irregularity was committed. -/
  concludesIrregularity : Bool
  deriving DecidableEq, Repr

/-- Art. 2(b): a primary finding needs the written form and the conclusion that an
    irregularity was committed. -/
def isPrimaryFinding (f : PrimaryFinding) : Bool :=
  f.written && f.concludesIrregularity

/-- A written assessment that concludes nothing is not a primary finding. -/
theorem no_finding_without_conclusion : isPrimaryFinding ⟨true, false⟩ = false := rfl

/-- An unwritten conclusion is not a primary finding. -/
theorem no_finding_without_writing : isPrimaryFinding ⟨false, true⟩ = false := rfl

/-! ## Art. 3(1): what is reported -/

/-- The threshold of Art. 3(1)(a), in cents: EUR 10 000. -/
def thresholdCents : Nat := 1000000

/-- Art. 3(1)(a): the amount must exceed the threshold. -/
def exceedsThreshold (amountCents : Nat) : Bool := decide (thresholdCents < amountCents)

/-- Art. 3(1): an irregularity is reported when the contribution affected exceeds EUR 10 000
    and there is a primary finding. -/
def reportable (fundContributionCents : Nat) (f : PrimaryFinding) : Bool :=
  exceedsThreshold fundContributionCents && isPrimaryFinding f

/-- Exactly EUR 10 000 does not exceed the threshold. -/
theorem exactly_threshold_not_exceeded : exceedsThreshold thresholdCents = false := by decide

/-- One cent above the threshold exceeds it. -/
theorem one_cent_above_exceeded : exceedsThreshold (thresholdCents + 1) = true := by decide

/-- Exactly EUR 10 000 with a finding is not reported (Art. 3(1)(a)). -/
theorem exactly_threshold_not_reportable : reportable thresholdCents ⟨true, true⟩ = false := by
  decide

/-- EUR 10 000.01 with a finding is reported. -/
theorem above_threshold_reportable : reportable (thresholdCents + 1) ⟨true, true⟩ = true := by
  decide

/-- Without a primary finding nothing is reported, whatever the amount (Art. 3(1)(b)). -/
theorem report_needs_finding (n : Nat) (c : Bool) : reportable n ⟨true, c⟩ = true →
    c = true := by
  intro h
  unfold reportable isPrimaryFinding at h
  rw [Bool.and_eq_true, Bool.and_eq_true] at h
  simpa using h.2

/-- A larger affected amount never makes a reportable irregularity unreportable. -/
theorem reportable_mono {a b : Nat} (h : a ≤ b) (f : PrimaryFinding)
    (ha : reportable a f = true) : reportable b f = true := by
  unfold reportable at *
  rw [Bool.and_eq_true] at ha ⊢
  refine ⟨?_, ha.2⟩
  unfold exceedsThreshold at *
  simp only [decide_eq_true_eq] at ha ⊢
  exact Nat.lt_of_lt_of_le ha.1 h

/-! ## Art. 3(2): the items of the initial report -/

/-- The fifteen items of the initial report, Art. 3(2)(a) to (o). -/
inductive ReportField where
  | programmeAndOperation
  | personsConcerned
  | provisionsInfringed
  | dateAndSourceOfInformation
  | practices
  | suspectedFraud
  | mannerDiscovered
  | statesAndThirdCountries
  | periodCommitted
  | findingDate
  | totalExpenditure
  | affectedAmount
  | undulyPaidAmount
  | natureOfExpenditure
  | suspensionAndRecovery
  deriving DecidableEq, Repr

/-- Art. 3(2)(a) to (o), in the order of the text. -/
def initialReportFields : List ReportField :=
  [.programmeAndOperation, .personsConcerned, .provisionsInfringed, .dateAndSourceOfInformation,
   .practices, .suspectedFraud, .mannerDiscovered, .statesAndThirdCountries, .periodCommitted,
   .findingDate, .totalExpenditure, .affectedAmount, .undulyPaidAmount, .natureOfExpenditure,
   .suspensionAndRecovery]

/-- The text lists fifteen items. -/
theorem initialReportFields_length : initialReportFields.length = 15 := rfl

/-- No item is listed twice. -/
theorem initialReportFields_nodup : initialReportFields.Nodup := by decide

/-- Items that are only due where appropriate, where applicable, or for a suspected fraud:
    (f), (h), (m) and (o). -/
def conditionalFields : List ReportField :=
  [.suspectedFraud, .statesAndThirdCountries, .undulyPaidAmount, .suspensionAndRecovery]

theorem conditionalFields_length : conditionalFields.length = 4 := rfl

/-- Every conditional item is one of the fifteen. -/
theorem conditionalFields_subset :
    ∀ f, f ∈ conditionalFields → f ∈ initialReportFields := by
  intro f hf
  simp [conditionalFields] at hf
  simp [initialReportFields]
  rcases hf with rfl | rfl | rfl | rfl <;> simp

/-- Eleven items are unconditional. -/
theorem unconditional_count :
    (initialReportFields.filter fun f => !conditionalFields.contains f).length = 11 := by
  decide

/-! ## Art. 3(3): exclusion -/

/-- Art. 3(3): a reportable irregularity is still not reported when it falls under the second
    subparagraph of Art. 30(2) of Regulation 223/2014 (an input fact of that Regulation). -/
def reported (fundContributionCents : Nat) (f : PrimaryFinding)
    (excludedBy223 : Bool) : Bool :=
  reportable fundContributionCents f && !excludedBy223

/-- An excluded irregularity is not reported even above the threshold with a finding. -/
theorem excluded_not_reported : reported (thresholdCents + 1) ⟨true, true⟩ true = false := by
  decide

/-- Without the exclusion the same irregularity is reported. -/
theorem included_reported : reported (thresholdCents + 1) ⟨true, true⟩ false = true := by
  decide

/-! ## Art. 4: follow-up reports -/

/-- Art. 4(1): a follow-up report is due when information is missing or must be rectified. -/
def followUpRequired (missing needsRectification : Bool) : Bool :=
  missing || needsRectification

/-- Nothing missing and nothing to rectify: no follow-up is required. -/
theorem no_followUp_without_gap : followUpRequired false false = false := rfl

/-- Missing information alone requires a follow-up. -/
theorem followUp_for_missing : followUpRequired true false = true := rfl

/-- Information to rectify alone requires a follow-up. -/
theorem followUp_for_rectification : followUpRequired false true = true := rfl

/-! ## Art. 5: use and disclosure of the information -/

/-- The uses of the information: the risk analysis of Art. 5(1) and any other purpose. -/
inductive Use where
  | riskAnalysis
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1) and 5(4): risk analysis is always allowed, any other use needs the provider's
    express consent. -/
def usePermitted (consent : Bool) : Use → Bool
  | .riskAnalysis => true
  | .other => consent

/-- Risk analysis needs no consent. -/
theorem riskAnalysis_permitted (c : Bool) : usePermitted c .riskAnalysis = true := by
  cases c <;> rfl

/-- Another purpose without consent is refused. -/
theorem otherUse_needs_consent : usePermitted false .other = false := rfl

/-- Another purpose with consent is allowed. -/
theorem otherUse_with_consent : usePermitted true .other = true := rfl

/-- Art. 5(3): disclosure to persons whose duties require access, or with the provider's
    express consent. -/
def mayDisclose (dutiesRequireAccess consent : Bool) : Bool :=
  dutiesRequireAccess || consent

/-- Without consent, disclosure requires a duty of access. -/
theorem disclose_needs_duty_or_consent : mayDisclose false false = false := rfl

/-- With consent, disclosure is allowed whatever the recipients' duties. -/
theorem disclose_with_consent (d : Bool) : mayDisclose d true = true := by
  cases d <;> rfl

end EuLaw.Regional.FEADIrregularitiesDelegated
