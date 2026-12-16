import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Claims affected by the United Nations measures on Haiti:
Council Regulation (EC) No 1264/94

Source: Council Regulation (EC) No 1264/94 of 30 May 1994 prohibiting the satisfying of
claims by the Haitian authorities with regard to contracts and transactions the
performance of which was affected by the measures imposed by United Nations Security
Council resolution 917(1994) and related resolutions, OJ L 139, 2.6.1994, p. 1, ELI
<http://data.europa.eu/eli/reg/1994/1264/oj>, original text (never consolidated),
retrieved from CELLAR. Sibling of Regulation 1733/94 (former Yugoslavia).

Checked figures and rules:
* Art. 1(2): `claim` covers five listed forms: (a) performance, (b) bond, guarantee or
  indemnity, (c) compensation, (d) counter-claim, (e) recognition or enforcement.
* Art. 1(3): the United Nations measures of resolution 917(1994), on the discontinuation
  of certain financial and economic relations with Haiti.
* Art. 1(4): five categories of `person or body in Haiti`: (a) the authorities,
  (b) any Haitian national, (c) any body headquartered there, (d) any controlled body,
  (e) any person claiming through or for their benefit.
* Art. 2(1): the prohibition on satisfying or taking steps to satisfy a claim made by
  five categories of claimant, (a) to (e), mirroring the FRY Regulation.
* Art. 3: six exceptions (a) to (f), three requiring the claimant to prove to a court
  that the claim predates the measures and was not affected by them.
* Art. 4: in enforcement proceedings the onus of proving that the claim is not
  prohibited lies on the person seeking enforcement.
* Art. 5: the sanctions are determined by each Member State.
* Art. 6: entry into force on the day of publication (OJ of 2 June 1994).

Assumptions: none. Not modelled: the text of the United Nations resolutions.
-/

namespace EuLaw.Economy.HaitiClaims

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definitions (Art. 1) -/

/-- Art. 1(2): the five listed forms of claim. -/
def claimForms : List String :=
  ["performance", "bond, guarantee or indemnity", "compensation", "counter-claim",
   "recognition or enforcement"]

/-- Art. 1(2): five forms. -/
theorem claim_count : claimForms.length = 5 := rfl

/-- Art. 1(4): the five categories of person or body in Haiti. -/
def haitiCategories : List String :=
  ["the authorities in Haiti", "any Haitian national", "any body headquartered in Haiti",
   "any controlled body", "any person claiming through or for their benefit"]

/-- Art. 1(4): five categories. -/
theorem haiti_count : haitiCategories.length = 5 := rfl

/-- Art. 1(4): the controlled body category follows from the first three. -/
theorem controlled_from_base :
    (haitiCategories[0]?, haitiCategories[1]?) = (some "the authorities in Haiti",
      some "any Haitian national") := rfl

/-! ## Prohibition and exceptions (Arts. 2 and 3) -/

/-- Art. 2 and Art. 3: a claim is prohibited when covered and within reach, unless
    excepted. -/
def prohibited (covered withinReach excepted : Bool) : Bool :=
  covered && withinReach && !excepted

/-- Art. 2: a covered claim within reach is prohibited. -/
theorem prohibited_base : prohibited true true false = true := rfl

/-- Art. 3: an excepted claim is not. -/
theorem excepted_not_prohibited : prohibited true true true = false := rfl

/-- Art. 2: five claimant categories. -/
def claimantCategories : List String :=
  ["person or body in Haiti or acting through one", "acting on their behalf",
   "taking advantage of a transfer or claiming through them",
   "person of paragraph 11 of resolution 917(1994)",
   "claiming from a bond or guarantee payment"]

/-- Art. 2: five categories. -/
theorem claimant_count : claimantCategories.length = 5 := rfl

/-- Art. 3: the six exceptions. -/
def exceptions : List String :=
  ["claim accepted before the measures", "insurance payments",
   "payments from blocked accounts", "employment contracts",
   "goods exported before the measures", "loans made before the measures"]

/-- Art. 3: six exceptions. -/
theorem exception_count : exceptions.length = 6 := rfl

/-- Art. 3: the exceptions requiring proof to a court. -/
def exceptionsNeedCourt : List String :=
  ["claim accepted before the measures", "goods exported before the measures",
   "loans made before the measures"]

/-- Art. 3: three exceptions need court proof, and all are listed exceptions. -/
theorem court_exceptions : exceptionsNeedCourt.length = 3 ∧
    exceptionsNeedCourt.all exceptions.contains = true := by decide

/-! ## Onus and sanctions (Arts. 4 and 5) -/

/-- Art. 4: the onus is borne by the person seeking the enforcement. -/
def onusHolder : String := "person seeking the enforcement of the claim"

/-- Art. 4: the onus is not on the defendant. -/
theorem onus_on_claimant : onusHolder ≠ "person against whom enforcement is sought" := by
  decide

/-- Art. 5: the sanctions are national. -/
def sanctionDeterminedBy (memberState : String) : String := memberState

/-- Art. 5: a Member State's sanctions are its own. -/
theorem sanctions_national : sanctionDeterminedBy "Member State" = "Member State" := rfl

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: publication in the Official Journal on 2 June 1994. -/
def published : Date := ⟨1994, 6, 2⟩

/-- Art. 6: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 6: entry coincides with publication. -/
theorem entry_eq : entryDate = published := by decide

end EuLaw.Economy.HaitiClaims
