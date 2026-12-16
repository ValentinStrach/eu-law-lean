import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Claims affected by the United Nations measures on the former Yugoslavia:
Council Regulation (EC) No 1733/94

Source: Council Regulation (EC) No 1733/94 of 11 July 1994 prohibiting the satisfying of
claims with regard to contracts and transactions the performance of which was affected by
United Nations Security Council Resolution 757(1992) and related resolutions, OJ L 182,
16.7.1994, p. 1, ELI <http://data.europa.eu/eli/reg/1994/1733/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(2): `claim` covers five listed forms: (a) performance, (b) bond, guarantee or
  indemnity, (c) compensation, (d) counterclaim, (e) recognition or enforcement of a
  judgment, award or equivalent decision.
* Art. 1(3) and (4): the United Nations measures of Resolution 757(1992), and the persons
  or bodies in the Federal Republic of Yugoslavia (Serbia and Montenegro), the State, any
  person resident there, any body headquartered there and any controlled body.
* Art. 2(1): the prohibition on satisfying or taking steps to satisfy a claim made by
  five categories of claimant: (a) a person or body in the FRY, (b) one acting on their
  behalf, (c) one taking advantage of a transfer or claiming through them, (d) any other
  person of paragraph 9 of Resolution 757(1992), (e) one claiming from a bond or
  guarantee payment.
* Art. 2(2): the prohibition applies within the Community, to its nationals and to bodies
  incorporated under Member State law.
* Art. 3: six exceptions, (a) to (f), some requiring the claimant to prove to a court
  that the claim predates the measures and was not affected by them.
* Art. 4: in enforcement proceedings, the onus of proving that the claim is not
  prohibited lies on the person seeking enforcement.
* Art. 5: the sanctions are determined by each Member State.
* Art. 6: entry into force on the day of publication (OJ of 16 July 1994).

Assumptions: none. Not modelled: the text of the United Nations resolutions.
-/

namespace EuLaw.Economy.ClaimsBlocking94

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Claim and claimant categories (Arts. 1 and 2) -/

/-- Art. 1(2): the five listed forms of claim. -/
def claimForms : List String :=
  ["performance", "bond, guarantee or indemnity", "compensation", "counterclaim",
   "recognition or enforcement"]

/-- Art. 1(2): five forms.
    Art. 2(1): five categories of claimant.
    -/
theorem claim_count : claimForms.length = 5 := rfl

/-- Art. 2(1): the five categories of claimant whose claims may not be satisfied. -/
def claimantCategories : List String :=
  ["person or body in the FRY", "acting on their behalf", "claiming through them",
   "person of paragraph 9 of Resolution 757(1992)", "claiming from a bond or guarantee"]

/-- Art. 2(1): five categories. -/
theorem claimant_count : claimantCategories.length = 5 := rfl

/-- Art. 2(2): the reach of the prohibition: inside the Community, the nationals and the
    bodies of Member State law, three subjects. -/
def reachSubjects : List String := ["within the Community", "nationals of a Member State",
                                    "bodies incorporated under Member State law"]

/-- Art. 2(2): three subjects. -/
theorem reach_count : reachSubjects.length = 3 := rfl

/-! ## The prohibition and its exceptions (Arts. 2 and 3) -/

/-- Art. 2 and Art. 3: a claim is prohibited when it is of a covered kind and within the
    reach, unless one of the exceptions applies. -/
def prohibited (covered withinReach excepted : Bool) : Bool :=
  covered && withinReach && !excepted

/-- Art. 2: a covered claim within the reach is prohibited. -/
theorem prohibited_base : prohibited true true false = true := rfl

/-- Art. 3: an excepted claim is not prohibited. -/
theorem excepted_not_prohibited : prohibited true true true = false := rfl

/-- Art. 2(2): outside the reach, no prohibition. -/
theorem outside_reach : prohibited true false false = false := rfl

/-- Art. 3: the six exceptions, (a) to (f). -/
def exceptions : List String :=
  ["claim accepted before the measures", "insurance payments",
   "payments from blocked accounts", "employment contracts",
   "goods exported before the measures", "loans made before the measures"]

/-- Art. 3: six exceptions.
    -/
theorem exception_count : exceptions.length = 6 := rfl

/-- Art. 3: some exceptions require proof to a court, (a), (e) and (f). -/
def exceptionsNeedCourt : List String :=
  ["claim accepted before the measures", "goods exported before the measures",
   "loans made before the measures"]

/-- Art. 3: three of the six require court proof, and they are exceptions. -/
theorem court_exceptions : exceptionsNeedCourt.length = 3 ∧
    exceptionsNeedCourt.all exceptions.contains = true := by decide

/-- Art. 3(d): a claim under a Member State employment contract is excepted. -/
theorem employment_excepted :
    (exceptions[3]? == some "employment contracts") = true := rfl

/-! ## Onus and sanctions (Arts. 4 and 5) -/

/-- Art. 4: the person seeking enforcement bears the onus of proving that the claim is
    not prohibited. -/
def onusHolder : String := "person seeking the enforcement of the claim"

/-- Art. 4: the onus is on the claimant, not on the defendant. -/
theorem onus_on_claimant : onusHolder ≠ "person against whom enforcement is sought" := by
  decide

/-- Art. 5: the sanctions are for each Member State to determine. -/
def sanctionDeterminedBy (memberState : String) : String := memberState

/-- Art. 5: a Member State's sanctions are its own. -/
theorem sanctions_national : sanctionDeterminedBy "Member State" = "Member State" := rfl

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: publication in the Official Journal on 16 July 1994. -/
def published : Date := ⟨1994, 7, 16⟩

/-- Art. 6: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 6: entry into force coincides with the publication. -/
theorem entry_eq : entryDate = published := by decide

end EuLaw.Economy.ClaimsBlocking94
