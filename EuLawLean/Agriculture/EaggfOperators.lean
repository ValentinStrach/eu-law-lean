import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Unreliable operators of EAGGF Guarantee operations: Regulation (EC) No 1469/95

Source: Council Regulation (EC) No 1469/95 of 22 June 1995 on the measures to be taken with
regard to certain beneficiaries of operations financed by the Guarantee Section of the
EAGGF, OJ L 145, 29.6.1995, p. 1, ELI <http://data.europa.eu/eli/reg/1995/1469/oj>,
original text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): a Community system to identify and make known rapidly, to the authorities
  and the Commission, the operators presenting a risk of non-reliability in tendering
  procedures, export refunds and intervention sales or products.
* Art. 1(2): two kinds of risky operators: (a) those with a final administrative or
  judicial decision for a deliberate or seriously negligent irregularity with an unjust
  financial advantage, or an attempt; (b) those covered by a preliminary report on
  established facts.
* Art. 2: identification on the initiative of the Member State where the risk is
  identified; the Commission ensures implementation where a State fails.
* Art. 3(1): three measures against the (a) operators: reinforced checking (a),
  suspension of payments and guarantee release (b), exclusion (c).
* Art. 3(2): for the (b) operators only measures (a) and (b) apply: exclusion is reserved
  to established irregularities.
* Art. 4(1): three principles: prior hearing and appeal for exclusion and, where
  appropriate, suspension; proportionality; non-discrimination; confidentiality and data
  protection in paragraph 2, criminal proceedings in paragraph 3.
* Art. 5: detailed rules per Art. 13 of Regulation 729/70: notifications, links between
  persons, security to avoid the suspension.
* Art. 6: supplementary to the CAP specific provisions.
* Art. 7: the Commission reports to the European Parliament and the Council by
  6 July 1997.
* Art. 8: entry into force on the seventh day following publication (OJ of 29 June 1995,
  so 6 July 1995).

Assumptions: none. Not modelled: the detailed rules of Art. 5, to be adopted.
-/

namespace EuLaw.Agriculture.EaggfOperators

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two kinds of risky operators (Art. 1) -/

/-- Art. 1(2): the two kinds of operators presenting a risk. -/
inductive OperatorKind where
  /-- (a) A final decision on an irregularity with a financial advantage. -/
  | establishedIrregularity
  /-- (b) A preliminary report on established facts. -/
  | preliminaryReport
  deriving DecidableEq, Repr

/-- Art. 1(2): two kinds. -/
def operatorKinds : List OperatorKind := [.establishedIrregularity, .preliminaryReport]

/-- Art. 1(2): two kinds. -/
theorem kind_count : operatorKinds.length = 2 := rfl

/-- Art. 2: who implements the identification. -/
def implementer (memberStateImplemented : Bool) : String :=
  if memberStateImplemented then "Member State" else "Commission"

/-- Art. 2: a Member State implementing keeps the initiative. -/
theorem state_implements : implementer true = "Member State" := rfl

/-- Art. 2: failing it, the Commission ensures implementation. -/
theorem commission_fallback : implementer false = "Commission" := rfl

/-! ## The measures (Art. 3) -/

/-- Art. 3(1): the three measures. -/
inductive Measure where
  /-- (a) Reinforced checking of all operations. -/
  | reinforcedChecking
  /-- (b) Suspension of payments and, where appropriate, of the guarantee release. -/
  | suspensionOfPayment
  /-- (c) Exclusion from operations for a period. -/
  | exclusion
  deriving DecidableEq, Repr

/-- Art. 3: the measures against each kind of operator, in the order of the text. -/
def measuresFor : OperatorKind → List Measure
  | .establishedIrregularity => [.reinforcedChecking, .suspensionOfPayment, .exclusion]
  | .preliminaryReport => [.reinforcedChecking, .suspensionOfPayment]

/-- Art. 3(1): three measures against an established irregularity. -/
theorem established_measures :
    (measuresFor .establishedIrregularity).length = 3 := rfl

/-- Art. 3(2): only two against a preliminary report. -/
theorem preliminary_measures :
    (measuresFor .preliminaryReport).length = 2 := rfl

/-- Art. 3(2): the exclusion is not among the measures against a preliminary report. -/
theorem exclusion_reserved :
    (measuresFor .preliminaryReport).contains .exclusion = false := rfl

/-- Art. 3(2): every measure against a preliminary report is also against an established
    irregularity. -/
theorem preliminary_subset :
    (measuresFor .preliminaryReport).all
      (fun m => (measuresFor .establishedIrregularity).contains m) = true := rfl

/-- Art. 3(1): the reinforced checking is common to both kinds. -/
theorem checking_always :
    (measuresFor .preliminaryReport).contains .reinforcedChecking = true ∧
    (measuresFor .establishedIrregularity).contains .reinforcedChecking = true := by
  decide

/-! ## Procedural guarantees (Art. 4) -/

/-- Art. 4(1): the prior hearing and the right of appeal, for the exclusion and, where
    appropriate, for the suspension. -/
def hearingRequired (m : Measure) (appropriate : Bool) : Bool :=
  match m with
  | .exclusion => true
  | .suspensionOfPayment => appropriate
  | .reinforcedChecking => false

/-- Art. 4(1): the exclusion always gives a hearing. -/
theorem hearing_on_exclusion (a : Bool) : hearingRequired .exclusion a = true := rfl

/-- Art. 4(1): the suspension gives one where appropriate. -/
theorem hearing_on_suspension :
    hearingRequired .suspensionOfPayment true = true ∧
    hearingRequired .suspensionOfPayment false = false := by decide

/-- Art. 4(1): the reinforced checking gives none. -/
theorem no_hearing_on_checking (a : Bool) : hearingRequired .reinforcedChecking a = false :=
  rfl

/-- Art. 4(1): the three principles of the measures. -/
def principles : List String :=
  ["prior hearing and appeal", "proportionality", "non-discrimination"]

/-- Art. 4(1): three principles. -/
theorem principles_count : principles.length = 3 := rfl

/-! ## Detailed rules and report (Arts. 5 and 7) -/

/-- Art. 5: the three matters the detailed rules concern. -/
def detailedRuleMatters : List String :=
  ["notifications by the Member States", "links between natural or legal persons",
   "security avoiding the suspension of payments"]

/-- Art. 5: three matters. -/
theorem detailed_matters_count : detailedRuleMatters.length = 3 := rfl

/-- Art. 7: the report is due by 6 July 1997. -/
def reportDeadline : Date := ⟨1997, 7, 6⟩

/-- Art. 8: publication in the Official Journal on 29 June 1995. -/
def published : Date := ⟨1995, 6, 29⟩

/-- Art. 8: entry into force on the seventh day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 8: the Regulation entered into force on 6 July 1995. -/
theorem entry_eq : entryDate = ⟨1995, 7, 6⟩ := by decide

/-- Art. 7 and Art. 8: the report deadline falls exactly two years (731 days, 1996 being
    a leap year) after entry into force. -/
theorem report_two_years_after : reportDeadline.toDays = entryDate.toDays + 731 := by decide

end EuLaw.Agriculture.EaggfOperators
