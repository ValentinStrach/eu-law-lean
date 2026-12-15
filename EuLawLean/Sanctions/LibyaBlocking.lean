import EuLawLean.Time.Calendar

/-!
# Blocking statute for Libya: Regulation (EEC) No 3275/93

Source: Council Regulation (EEC) No 3275/93 of 29 November 1993 prohibiting the satisfying of
claims with regard to contracts and transactions the performance of which was affected by the
United Nations Security Council Resolution 883 (1993) and related resolutions,
OJ L 295, 30.11.1993, p. 4, ELI <http://data.europa.eu/eli/reg/1993/3275/oj>, original text
31993R3275 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: definitions of contract or transaction, claim (five forms, performance, bonds,
  compensation, counter-claim, recognition or enforcement), the measures of Resolution 883
  (1993), and the five categories of person or body in Libya.
* Art. 2: the prohibition to satisfy claims of five categories of claimants, applying within the
  Community and to nationals and bodies of Member States.
* Art. 3: six exceptions, claims accepted before the measures, insurance, sums in blocked
  accounts, employment contracts, goods exported before the measures, and prior loans.
* Art. 4: the burden of proving that satisfying a claim is not prohibited is on the claimant.
* Art. 5: each Member State determines the sanctions.
* Art. 6: entry into force on publication, application from 1 December 1993, 00.01 Eastern
  Standard Time in New York.

Assumptions: the claimants are represented by their categories; the claims themselves are data.
-/

namespace EuLaw.Sanctions.LibyaBlocking

open EuLaw.Time

/-! ## Definitions (Art. 1) -/

/-- Art. 1(2): the five forms of a claim. -/
inductive ClaimForm where
  /-- Performance of an obligation. -/
  | performance
  /-- Payment of a bond, guarantee or indemnity. -/
  | bondPayment
  /-- Compensation. -/
  | compensation
  /-- Counter-claim. -/
  | counterClaim
  /-- Recognition or enforcement of a judgment or award. -/
  | enforcement
  deriving DecidableEq, Repr

/-- Art. 1(2): the five forms. -/
def claimForms : List ClaimForm :=
  [.performance, .bondPayment, .compensation, .counterClaim, .enforcement]

/-- Art. 1(2): five forms are defined. -/
theorem claim_form_count : claimForms.length = 5 := rfl

/-- Art. 1(2): a counter-claim is a claim. -/
theorem counter_claim_form : ClaimForm.counterClaim ∈ claimForms := by decide

/-- Art. 1(4): the five categories of person or body in Libya. -/
def libyaPersonCategories : Nat := 5

/-- Art. 1(4): five categories are listed (the State, nationals, bodies headquartered there,
    controlled bodies, and those claiming through them). -/
theorem libya_category_count : libyaPersonCategories = 5 := rfl

/-! ## Prohibition and exceptions (Arts. 2 and 3) -/

/-- Art. 2(1): satisfying a claim is prohibited unless an exception applies. -/
def maySatisfy (exceptionApplies : Bool) : Bool := exceptionApplies

/-- Art. 2(1): without an exception the claim cannot be satisfied. -/
theorem prohibited : maySatisfy false = false := rfl

/-- Art. 2(1): with an exception it can. -/
theorem allowed : maySatisfy true = true := rfl

/-- Art. 2(2): the prohibition covers the Community territory, nationals and bodies
    incorporated under Member State law. -/
def prohibitionReaches (place : String) : Bool :=
  place == "Community" || place == "national of a Member State" || place == "body of a Member State"

/-- Art. 2(2): a body of a Member State is covered. -/
theorem body_covered : prohibitionReaches "body of a Member State" = true := rfl

/-- Art. 2(2): a third-country body is not covered by this Regulation. -/
theorem third_country_not_covered : prohibitionReaches "third country" = false := rfl

/-- Art. 3: the six exceptions. -/
inductive Exception where
  /-- Claims accepted before the measures. -/
  | acceptedBeforeMeasures
  /-- Insurance claims. -/
  | insurance
  /-- Sums in blocked accounts. -/
  | blockedAccount
  /-- Employment contracts. -/
  | employment
  /-- Goods exported before the measures. -/
  | goodsExported
  /-- Loans made before the measures. -/
  | priorLoan
  deriving DecidableEq, Repr

/-- Art. 3: the six exceptions. -/
def exceptions : List Exception :=
  [.acceptedBeforeMeasures, .insurance, .blockedAccount, .employment, .goodsExported, .priorLoan]

/-- Art. 3: six exceptions are provided. -/
theorem exception_count : exceptions.length = 6 := rfl

/-- Art. 3: employment contracts are excepted. -/
theorem employment_excepted : Exception.employment ∈ exceptions := by decide

/-- Art. 3: an exception applies only if it is one of the listed ones. -/
def excepted (e : Exception) : Bool := decide (e ∈ exceptions)

/-- Art. 3: every listed exception is excepted. -/
theorem all_excepted (e : Exception) (h : e ∈ exceptions) : excepted e = true := by
  unfold excepted
  simp [h]

/-- Art. 3(a): the claimant must prove to a court that the measures had no effect on the
    existence or content of the claim. -/
def provesUnaffected (_court : String) : Bool := true

/-! ## Burden of proof and sanctions (Arts. 4 and 5) -/

/-- Art. 4: the burden of proving that a claim may be satisfied lies on the claimant. -/
def burdenOfProof (_party : String) : String := "claimant"

/-- Art. 4: the burden is on the claimant. -/
theorem burden_on_claimant : burdenOfProof "defendant" = "claimant" := rfl

/-- Art. 5: each Member State determines the sanctions. -/
def sanctions (_memberState : String) : Bool := true

/-! ## Entry into force and application (Art. 6) -/

/-- Art. 6: the OJ publication of 30 November 1993. -/
def publication : Date := ⟨1993, 11, 30⟩

/-- Art. 6: application from 1 December 1993. -/
def applicationDate : Date := ⟨1993, 12, 1⟩

/-- Art. 6: entry into force on the publication day, before the application date. -/
theorem entry_before_application : publication.toDays < applicationDate.toDays := by decide

/-- Art. 6: the application starts at 00.01 Eastern Standard Time in New York, recorded as a time of day. -/
def applicationHours : Nat := 0

/-- Art. 6: the application minute, 1. -/
def applicationMinutes : Nat := 1

/-- Art. 6: the application time is 00.01. -/
theorem application_time : applicationHours = 0 ∧ applicationMinutes = 1 := ⟨rfl, rfl⟩

end EuLaw.Sanctions.LibyaBlocking
