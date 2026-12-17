import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EEC) No 2914/79: aid for the man-made fibres industry

Source: Council Regulation (EEC) No 2914/79 of 20 December 1979 on Community aid for industrial
restructuring and conversion operations in the man-made fibres industry, OJ L 326, 22.12.1979,
ELI <http://data.europa.eu/eli/reg/1979/2914/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31979R2914>) on 17 December 2026.

## Legal status on 17 December 2026

* A time-limited aid scheme: Art. 1(2) required the Commission's decisions before 31 December
  1979, and Art. 6 put the Regulation into force on the day of its publication, 22 December 1979.

## Provisions modelled

* Art. 1(1): the three aided investment kinds as data, counted and distinct.
* Arts. 1(2) and 6: the Commission decision cut-off of 31 December 1979 proved to come after the
  entry into force of 22 December 1979, and the Member State agreement condition.
* Art. 2: the investment premiums of 5.77 % and 9.75 %, the second for least-favoured or
  restructuring-affected regions, proved ordered, computed exactly in basis points, and proved
  never above the fixed investment.
* Art. 3: recovery when the project was not carried out or the conditions are not fulfilled,
  proved to be impossible only when both hold; the three objectives of the checks as data.
* Art. 5: the report due before 1 July 1980, proved after the decision cut-off.
* Art. 6: entry into force on the publication day itself, via the shared `entryIntoForce`.

## Assumptions and readings

* Investment amounts are in cents; the rates are basis points (5.77 % is 577), with integer
  division documented by its guards.
* Art. 4 (Arts. 92 to 94 of the Treaty, now Arts. 107 to 109 TFEU) is a reservation of State-aid
  law: cited here, not computable.

## Assumptions

* The regions of Art. 2(2) are a Boolean input.
-/

namespace EuLaw.Regional.ManMadeFibres

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the aided investments -/

/-- The three aided investment kinds, Art. 1(1). -/
inductive AidedInvestment where
  | newJobsElsewhere
  | conversion
  | restructuring
  deriving DecidableEq, Repr

/-- Art. 1(1), in the order of the text. -/
def aidedInvestments : List AidedInvestment :=
  [.newJobsElsewhere, .conversion, .restructuring]

theorem aidedInvestments_length : aidedInvestments.length = 3 := rfl

theorem aidedInvestments_nodup : aidedInvestments.Nodup := by decide

/-- Art. 1(2): the Commission decides only with the agreement of the Member State concerned. -/
def agreementRequired (memberStateAgreed : Bool) : Bool :=
  memberStateAgreed

theorem no_decision_without_agreement : agreementRequired false = false := rfl

theorem decision_with_agreement : agreementRequired true = true := rfl

/-! ## Arts. 1(2) and 6: the dates -/

/-- OJ L 326 of 22 December 1979. -/
def publication : Date := ⟨1979, 12, 22⟩

/-- Art. 6: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- With the publication-day rule, entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The Regulation entered into force on 22 December 1979. -/
theorem entryIntoForce_eq : entryOn publication = ⟨1979, 12, 22⟩ := rfl

/-- Art. 1(2): the Commission's decisions had to be taken before 31 December 1979. -/
def decisionCutOff : Date := ⟨1979, 12, 31⟩

/-- The decision cut-off comes after the entry into force, nine days later. -/
theorem entry_before_cutOff : entryOn publication < decisionCutOff := by decide

/-! ## Art. 2: the investment premiums -/

/-- Art. 2(2): the standard rate, 5.77 %, in basis points. -/
def standardRateBp : Nat := 577

/-- Art. 2(2): the raised rate for least-favoured or restructuring-affected regions,
    9.75 %. -/
def raisedRateBp : Nat := 975

/-- The raised rate is higher. -/
theorem raised_higher : standardRateBp < raisedRateBp := by decide

/-- Art. 2(2): the premium on a fixed investment, exact integer arithmetic. -/
def premium (fixedInvestmentCents : Nat) (leastFavoured : Bool) : Nat :=
  fixedInvestmentCents * (if leastFavoured then raisedRateBp else standardRateBp) / 10000

/-- A fixed investment of 1 000 000 cents (10 000 euro) gets a 57 700-cent premium in an
    ordinary region. -/
theorem ordinary_region : premium 1000000 false = 57700 := by decide

/-- And a 97 500-cent premium in a least-favoured region. -/
theorem least_favoured_region : premium 1000000 true = 97500 := by decide

/-- The premium is never above the fixed investment. -/
theorem premium_le_investment (f : Nat) (b : Bool) : premium f b ≤ f := by
  unfold premium
  have h : f * (if b then raisedRateBp else standardRateBp) ≤ f * 10000 :=
    Nat.mul_le_mul_left f (by cases b <;> decide)
  calc f * (if b then raisedRateBp else standardRateBp) / 10000
      ≤ f * 10000 / 10000 := Nat.div_le_div_right h
    _ = f := Nat.mul_div_left f (n := 10000) (by decide)

/-! ## Art. 3: recovery and checks -/

/-- Art. 3(1): aid may be recovered when the project was not carried out as planned or the
    conditions are not fulfilled. -/
def recoverable (carriedOutAsPlanned conditionsFulfilled : Bool) : Bool :=
  !carriedOutAsPlanned || !conditionsFulfilled

/-- Nothing to recover when the project was carried out and the conditions hold. -/
theorem nothing_to_recover : recoverable true true = false := rfl

/-- A project not carried out is recoverable. -/
theorem not_carried_out : recoverable false true = true := rfl

/-- A project whose conditions are unmet is recoverable. -/
theorem conditions_unmet : recoverable true false = true := rfl

/-- The three objectives of the on-the-spot checks, Art. 3(4)(a) to (c). -/
inductive CheckObjective where
  | documentaryEvidence
  | executionConditions
  | conformityOfWork
  deriving DecidableEq, Repr

/-- Art. 3(4), in the order of the text. -/
def checkObjectives : List CheckObjective :=
  [.documentaryEvidence, .executionConditions, .conformityOfWork]

theorem checkObjectives_length : checkObjectives.length = 3 := rfl

theorem checkObjectives_nodup : checkObjectives.Nodup := by decide

/-! ## Art. 5: the report -/

/-- Art. 5: the Commission reports before 1 July 1980. -/
def reportBy : Date := ⟨1980, 7, 1⟩

/-- The report comes after the decision cut-off. -/
theorem cutOff_before_report : decisionCutOff < reportBy := by decide

/-! ## Art. 4: the State aid rules -/

/-- Art. 4: the Regulation does not prejudice Arts. 92 to 94 of the Treaty (now Arts. 107
    to 109 TFEU); the aid must also not alter competition incompatibly with the regional-aid
    coordination principles. Compatible only if both hold. -/
def aidCompatible (treatyRulesRespected regionalPrinciplesRespected : Bool) : Bool :=
  treatyRulesRespected && regionalPrinciplesRespected

/-- Art. 4: the three Treaty articles left unaffected. -/
def treatyArticles : List Nat := [92, 93, 94]

theorem treatyArticles_count : treatyArticles.length = 3 := rfl

/-- Art. 4: aid breaching the regional-aid principles is not compatible. -/
theorem breach_incompatible : aidCompatible true false = false := rfl

end EuLaw.Regional.ManMadeFibres
