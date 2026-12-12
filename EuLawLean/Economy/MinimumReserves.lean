import EuLawLean.Time.Reg1182_71
import EuLawLean.Economy.Euro
import EuLawLean.Institutions.OfficialJournal

/-!
# Minimum reserves: Council Regulation (EC) No 2531/98

Council Regulation (EC) No 2531/98 of 23 November 1998 concerning the application of minimum
reserves by the European Central Bank, OJ L 318, 27.11.1998, p. 1,
ELI <http://data.europa.eu/eli/reg/1998/2531/oj>.

Version used: consolidated text 01998R2531-20020126, retrieved from CELLAR on 11 December 2026.
It includes the only amending act recorded by CELLAR, Council Regulation (EC) No 134/2002 of
22 January 2002 (OJ L 24, 26.1.2002, p. 1, marked M1), whose text was also read in this run: its
Art. 1 deletes, in Art. 7(2), the reference to Art. 3(7) of Regulation (EC) No 2532/98; its
Art. 2 makes it enter into force on the day of publication (26 January 2002) and apply to review
requests made after that date, the date of receipt by the ECB being the relevant one. CELLAR
records no later amendment. Pending proposals were not checked against their text; none is
modelled.

The Regulation is adopted under Art. 19.2 of the Statute of the ESCB and of the ECB: the Council
defines the basis for minimum reserves, the maximum ratio and the sanctions; the ECB sets the
actual requirements by its own regulations (Art. 19.1 of the Statute, Art. 5 below). Those ECB
regulations (actual ratios, remuneration, maintenance periods, exemption criteria) are not part
of this act and are parameters here. In particular this Regulation contains no rule on the
remuneration of reserves: recital 6 only mentions "any remuneration of reserves" among the
matters left to the ECB.

Regulation (EC) No 2532/98 (ECB sanctions), to which Art. 7(2) and (3) refer, was read in this
run in its original text (OJ L 318, 27.11.1998, p. 4) only: the periods and limits quoted from
it below are those of that text, and its later amendments were not checked. This module does not
import any module on Regulation 2532/98.

## Units

Amounts are natural numbers of euro cents. Ratios and interest rates are in basis points:
10 % is `1000`, 100 % is `10000`. Divisions round down.

## Checked figures and rules

* Art. 1: participating Member State (adopted the euro), national central bank, institution
  (an entity in a participating Member State which the ECB may require to hold reserves under
  Art. 19.1 of the Statute), reserve ratio, sanctions (fines, periodic penalty payments, penalty
  interest, non-interest-bearing deposits).
* Art. 2: the ECB may exempt institutions, on a non-discriminatory basis, according to criteria
  it establishes.
* Art. 3(1): the basis includes (i) liabilities resulting from the acceptance of funds and
  (ii) liabilities resulting from off-balance-sheet items, but excludes (iii) fully or partly
  liabilities owed to other institutions, according to ECB modalities, and (iv) liabilities
  owed to the ECB or a national central bank.
* Art. 3(2): for negotiable debt instruments the ECB may instead have liabilities owed by one
  institution to another deducted, fully or partly, from the basis of the creditor institution.
* Art. 3(3): the ECB may allow the deduction of specific types of assets from categories of
  liabilities, on a non-discriminatory basis.
* Art. 4(1): reserve ratios shall not exceed 10 % of any relevant liabilities, but may be 0 %;
  Art. 4(2): differing ratios for specific categories of liabilities.
* Art. 5: the ECB adopts regulations or decisions for Arts. 2, 3 and 4.
* Art. 6(1): right to collect information, which is confidential; Art. 6(2): right to verify,
  with notification of the decision to verify or to collect compulsorily; Art. 6(3): four
  verification powers (a) to (d) and assistance by the Member State where the premises are
  located when the institution obstructs; Art. 6(4): delegation to national central banks.
* Art. 7(1): where an institution fails to hold all or part of its reserves, the ECB may impose
  either (a) a payment of up to 5 percentage points above the ESCB marginal lending rate or
  twice that rate, applied to the shortfall, or (b) a non-interest-bearing deposit of up to
  3 times the shortfall, with a maturity not exceeding the period of the shortfall.
* Art. 7(2): the principles and procedures of Regulation 2532/98 apply, except its Art. 2(1),
  2(3) and 3(1) to (4); the periods of its Art. 3(6) and (8) are reduced to fifteen days (the
  reduction of its Art. 3(7) was deleted by Regulation 134/2002).
* Art. 7(3): other failures are sanctioned under Regulation 2532/98, with its limits.
* Art. 8: entry into force on the day of publication, 27 November 1998; Art. 5 applies from
  then, the other Articles from 1 January 1999.

## Regulation 2532/98 as read (original text)

* Art. 2(1): fines up to EUR 500 000, periodic penalty payments up to EUR 10 000 per day, for at
  most six months; Art. 2(2): proportionality; Art. 2(3): circumstances to consider.
* Art. 3(3): no fewer than thirty days for the defence; Art. 3(6): review request to the
  Governing Council within thirty days of receipt of the notification of the decision;
  Art. 3(7): judicial review possible if the Governing Council has not decided within two months
  of the request; Art. 3(8): no enforcement before the decision is final, that is (a) the
  Art. 3(6) period elapsed without a request, or (b) the Governing Council notified its decision
  or the Art. 3(7) period elapsed without one.
* Art. 6(1): in a conflict, other Council Regulations enabling the ECB to impose sanctions
  prevail (recital 3 of Regulation 2531/98 says the same).

## Assumptions

* The basis consists only of the liabilities of Art. 3(1)(i) and (ii); every liability carries
  the ECB category used for Art. 4(2) as a number.
* The "modalities" of Art. 3(1)(iii) are one exclusion share for liabilities owed to other
  institutions; a share above 100 % counts as 100 %.
* Under Art. 3(2), when the ECB chooses the alternative, negotiable debt owed to other
  institutions stays in the debtor's basis and the creditor deducts its holdings, at one
  deduction share, from the category it names. Deductions under Art. 3(2) and 3(3) cannot make
  the basis of a category negative (truncated subtraction).
* Exemption criteria (Art. 2) are a function of the features of the institution: the
  non-discrimination requirement is then built in.
* Art. 7(1)(a) is read as an annual rate, applied to the shortfall over the days of the
  shortfall with an ECB day-count basis (a parameter, e.g. 360). The shortfall is the required
  amount minus the amount held as computed under the ECB rules (e.g. an average).
* Art. 7(2): the reduced periods are periods of days under Regulation 1182/71 (Art. 3(1), (4)),
  running from the receipt of the notification (Art. 3(6) of Regulation 2532/98) or of the
  review request (its Art. 3(7)). A late review request is treated as no request.
* The marginal lending rate is a natural number of basis points (it has never been negative).

## Case law

No judgment is linked to the act by CELLAR; none is cited.
-/

namespace EuLaw.Economy.MinimumReserves

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 8: dates -/

/-- Art. 8 and OJ L 318, 27.11.1998: date of publication. -/
def published : Date := ⟨1998, 11, 27⟩

/-- Art. 8, first paragraph: entry into force on the day of publication. -/
def inForce : Date := ⟨1998, 11, 27⟩

/-- Art. 8, second paragraph: the Articles other than Art. 5 apply from 1 January 1999. -/
def applicationDate : Date := ⟨1999, 1, 1⟩

/-- Art. 2 of Regulation 134/2002 (M1): entry into force on its publication, 26 January 2002. -/
def amend2002InForce : Date := ⟨2002, 1, 26⟩

/-- Art. 8, first paragraph, with Regulation 216/2013's rule "on the day of publication". -/
theorem inForce_eq :
    Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication) = inForce :=
  rfl

/-- Arts. 1 to 8 of the Regulation. -/
inductive Article where
  | art1 | art2 | art3 | art4 | art5 | art6 | art7 | art8
  deriving DecidableEq, Repr

/-- Art. 8, second paragraph: Art. 5 applies from entry into force, the others from
    1 January 1999. -/
def appliesFrom : Article → Date
  | .art5 => inForce
  | _ => applicationDate

/-- Art. 8 and recital 8: the regulatory power (Art. 5) applies before the reserve rules, so
    that the ECB could adopt its regulations during 1998. -/
theorem art5_first (a : Article) : appliesFrom .art5 ≤ appliesFrom a := by
  cases a <;> decide

/-! ## Art. 1: definitions -/

/-- Art. 1(1): a participating Member State is one that has adopted the euro, read with the
    adoption dates of Regulation 974/98 (`Euro.adoption`). -/
def participating (k : Euro.Country) (t : Date) : Bool := Euro.isEuroArea k t

/-- Art. 1(5): the four kinds of sanction. -/
inductive SanctionKind where
  | fine | periodicPenaltyPayment | penaltyInterest | nonInterestBearingDeposit
  deriving DecidableEq, Repr

/-- Art. 1(3): an entity, with the features (of type `F`) the ECB's exemption criteria look at.
    `location` is `none` outside the participating Member States; `art19Eligible` says whether
    the ECB may require it to hold reserves under Art. 19.1 of the Statute. -/
structure Institution (F : Type) where
  location : Option Euro.Country
  art19Eligible : Bool
  features : F

/-- Art. 2: exemption criteria established by the ECB, as a test on the features. -/
abbrev ExemptionCriteria (F : Type) := F → Bool

/-- Arts. 1(3), 2 and 8: the entity is subject to minimum reserves at date `t`: it is located in
    a Member State that has adopted the euro by `t`, the reserve rules apply (from 1 January
    1999), the ECB may require it to hold reserves, and it is not exempted. -/
def subject {F : Type} (crit : ExemptionCriteria F) (i : Institution F) (t : Date) : Bool :=
  match i.location with
  | none => false
  | some k => decide (Euro.adoption k ≤ t) && decide (applicationDate ≤ t) && i.art19Eligible &&
      !crit i.features

/-- Art. 1(1) and 1(3): an entity outside the participating Member States is never subject. -/
theorem not_subject_outside {F : Type} (crit : ExemptionCriteria F) (i : Institution F)
    (h : i.location = none) (t : Date) : subject crit i t = false := by
  unfold subject; rw [h]

/-- Art. 2: an exempted entity is not subject. -/
theorem not_subject_exempted {F : Type} (crit : ExemptionCriteria F) (i : Institution F)
    (h : crit i.features = true) (t : Date) : subject crit i t = false := by
  unfold subject
  cases i.location <;> simp [h]

/-- Art. 2: "on a non-discriminatory basis": entities alike in location, eligibility and
    features are treated alike. -/
theorem exemption_nondiscriminatory {F : Type} (crit : ExemptionCriteria F) (i j : Institution F)
    (hl : i.location = j.location) (he : i.art19Eligible = j.art19Eligible)
    (hf : i.features = j.features) (t : Date) : subject crit i t = subject crit j t := by
  unfold subject; rw [hl, he, hf]

/-- Arts. 1(1) and 8: once subject, an entity stays subject as long as its features and the
    criteria do not change (euro adoption is irrevocable). -/
theorem subject_persists {F : Type} (crit : ExemptionCriteria F) (i : Institution F)
    {t t' : Date} (h : subject crit i t = true) (htt : t ≤ t') : subject crit i t' = true := by
  have htt' : t.toDays ≤ t'.toDays := htt
  unfold subject at h ⊢
  cases hl : i.location with
  | none => rw [hl] at h; exact absurd h Bool.false_ne_true
  | some k =>
    rw [hl] at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    have h1 : (Euro.adoption k).toDays ≤ t.toDays := h.1.1.1
    have h2 : applicationDate.toDays ≤ t.toDays := h.1.1.2
    refine ⟨⟨⟨?_, ?_⟩, h.1.2⟩, h.2⟩
    · show (Euro.adoption k).toDays ≤ t'.toDays
      omega
    · show applicationDate.toDays ≤ t'.toDays
      omega

/-! ## Art. 3: the basis for minimum reserves -/

/-- Art. 3(1)(i) and (ii): where the liability comes from. -/
inductive Origin where
  | acceptanceOfFunds | offBalanceSheet
  deriving DecidableEq, Repr

/-- Art. 3(1)(iii) and (iv): to whom the liability is owed. -/
inductive Creditor where
  /-- Another institution within the meaning of Art. 1(3). -/
  | institution
  /-- The ECB or a national central bank. -/
  | centralBank
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): one liability of the institution, in cents, with its ECB category (Art. 4(2))
    and whether it takes the form of a negotiable debt instrument (Art. 3(2)). -/
structure Liability where
  origin : Origin
  creditor : Creditor
  negotiable : Bool
  category : Nat
  amount : Nat
  deriving DecidableEq, Repr

/-- Arts. 3 and 5: the choices the ECB makes on the basis. -/
structure BaseRules where
  /-- Art. 3(1)(iii): share, in basis points, of liabilities owed to other institutions that is
      excluded (10000 = fully). -/
  interbankExclusionBp : Nat
  /-- Art. 3(2): the alternative for negotiable debt instruments is chosen. -/
  holderDeduction : Bool
  /-- Art. 3(2): share, in basis points, of its holdings that the creditor deducts. -/
  holderDeductionBp : Nat
  /-- Art. 3(3): categories from which the deduction of specific assets is allowed. -/
  assetDeductionAllowed : Nat → Bool

/-- Art. 3(1)(iii) and 3(2): 10000 basis points, that is 100 %. -/
def fullBp : Nat := 10000

/-- Art. 3(1): the part of a liability that counts in the basis of the debtor institution. -/
def contribution (r : BaseRules) (l : Liability) : Nat :=
  match l.creditor with
  | .centralBank => 0
  | .institution =>
      if l.negotiable && r.holderDeduction then l.amount
      else l.amount - l.amount * min r.interbankExclusionBp fullBp / fullBp
  | .other => l.amount

/-- Art. 3(1)(iv): liabilities owed to the ECB or a national central bank never count. -/
theorem contribution_centralBank (r : BaseRules) (l : Liability) (h : l.creditor = .centralBank) :
    contribution r l = 0 := by
  unfold contribution; rw [h]

/-- Art. 3(1)(i), (ii): liabilities owed to non-institutions count in full, whatever their
    origin. -/
theorem contribution_other (r : BaseRules) (l : Liability) (h : l.creditor = .other) :
    contribution r l = l.amount := by
  unfold contribution; rw [h]

/-- Art. 3(1): a liability never counts for more than its amount. -/
theorem contribution_le_amount (r : BaseRules) (l : Liability) : contribution r l ≤ l.amount := by
  unfold contribution
  cases l.creditor with
  | centralBank => exact Nat.zero_le _
  | other => exact Nat.le_refl _
  | institution =>
    show (if l.negotiable && r.holderDeduction then l.amount
      else l.amount - l.amount * min r.interbankExclusionBp fullBp / fullBp) ≤ l.amount
    split
    · exact Nat.le_refl _
    · exact Nat.sub_le _ _

/-- Art. 3(1)(iii): "fully" excluded interbank liabilities do not count. -/
theorem contribution_fully_excluded (r : BaseRules) (l : Liability)
    (h : l.creditor = .institution) (hn : (l.negotiable && r.holderDeduction) = false)
    (hx : fullBp ≤ r.interbankExclusionBp) : contribution r l = 0 := by
  unfold contribution
  rw [h]
  simp only [hn, Bool.false_eq_true, ↓reduceIte]
  rw [Nat.min_eq_right hx, Nat.mul_div_cancel _ (by decide : 0 < fullBp)]
  exact Nat.sub_self _

/-- Art. 3(1)(iii): the larger the excluded share, the smaller the contribution. -/
theorem contribution_antitone (r s : BaseRules) (l : Liability)
    (h : r.interbankExclusionBp ≤ s.interbankExclusionBp)
    (hh : r.holderDeduction = s.holderDeduction) : contribution s l ≤ contribution r l := by
  unfold contribution
  rw [hh]
  cases l.creditor with
  | centralBank => exact Nat.le_refl _
  | other => exact Nat.le_refl _
  | institution =>
    show (if l.negotiable && s.holderDeduction then l.amount
      else l.amount - l.amount * min s.interbankExclusionBp fullBp / fullBp) ≤
      (if l.negotiable && s.holderDeduction then l.amount
      else l.amount - l.amount * min r.interbankExclusionBp fullBp / fullBp)
    split
    · exact Nat.le_refl _
    · have hm : min r.interbankExclusionBp fullBp ≤ min s.interbankExclusionBp fullBp := by
        omega
      have : l.amount * min r.interbankExclusionBp fullBp / fullBp ≤
          l.amount * min s.interbankExclusionBp fullBp / fullBp :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ hm)
      omega

/-- Arts. 3(2) and 3(3): the two kinds of deduction from the basis. -/
inductive DeductionKind where
  /-- Art. 3(2): holdings of negotiable debt instruments issued by other institutions. -/
  | holdingsOfNegotiableDebt
  /-- Art. 3(3): specific types of assets. -/
  | assets
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 3(3): one claimed deduction, in cents, from a category of liabilities. -/
structure Deduction where
  kind : DeductionKind
  category : Nat
  amount : Nat
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 3(3): the part of a claimed deduction the ECB rules allow. -/
def allowedDeduction (r : BaseRules) (d : Deduction) : Nat :=
  match d.kind with
  | .holdingsOfNegotiableDebt =>
      if r.holderDeduction then d.amount * min r.holderDeductionBp fullBp / fullBp else 0
  | .assets => if r.assetDeductionAllowed d.category then d.amount else 0

/-- Helper for Arts. 3 and 4: sum of `f` over a list of categories. -/
def sumOver (cs : List Nat) (f : Nat → Nat) : Nat := cs.foldr (fun c acc => f c + acc) 0

/-- Helper for Art. 4: pointwise smaller terms give a smaller sum. -/
theorem sumOver_le {f g : Nat → Nat} (h : ∀ c, f c ≤ g c) (cs : List Nat) :
    sumOver cs f ≤ sumOver cs g := by
  induction cs with
  | nil => exact Nat.le_refl _
  | cons c cs ih =>
    simp only [sumOver, List.foldr_cons] at ih ⊢
    have := h c
    omega

/-- Helper for Art. 4: a sum of zeros is zero. -/
theorem sumOver_zero (cs : List Nat) : sumOver cs (fun _ => 0) = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp only [sumOver, List.foldr_cons] at ih ⊢; omega

/-- Art. 3(1): the basis of one category, before deductions. -/
def categoryBase (r : BaseRules) (ls : List Liability) (c : Nat) : Nat :=
  (ls.filter (·.category == c)).foldr (fun l acc => contribution r l + acc) 0

/-- Arts. 3(2) and 3(3): the allowed deductions from one category. -/
def categoryDeductions (r : BaseRules) (ds : List Deduction) (c : Nat) : Nat :=
  (ds.filter (·.category == c)).foldr (fun d acc => allowedDeduction r d + acc) 0

/-- Art. 3: the basis of one category, after deductions (never negative). -/
def netBase (r : BaseRules) (ls : List Liability) (ds : List Deduction) (c : Nat) : Nat :=
  categoryBase r ls c - categoryDeductions r ds c

/-- Arts. 3 and 4(2): the categories in which the institution has liabilities. -/
def categories (ls : List Liability) : List Nat := (ls.map (·.category)).eraseDups

/-- Art. 3: the whole basis for minimum reserves. -/
def totalBase (r : BaseRules) (ls : List Liability) (ds : List Deduction) : Nat :=
  sumOver (categories ls) (netBase r ls ds)

/-- Art. 3(3): deductions only lower the basis. -/
theorem netBase_le (r : BaseRules) (ls : List Liability) (ds : List Deduction) (c : Nat) :
    netBase r ls ds c ≤ categoryBase r ls c := Nat.sub_le _ _

/-! ## Art. 4: reserve ratios -/

/-- Art. 4(1): the ceiling, 10 %, in basis points. -/
def maxRatioBp : Nat := 1000

/-- Art. 4(2): the reserve ratio of each category, in basis points, as set by the ECB. -/
abbrev Ratios := Nat → Nat

/-- Art. 4(1): every ratio used is at most 10 % (0 % is allowed). -/
def ratiosLawfulOn (cs : List Nat) (ρ : Ratios) : Bool := cs.all fun c => decide (ρ c ≤ maxRatioBp)

/-- Art. 4 with Art. 19.1 of the Statute: the reserve required for one category. -/
def categoryRequirement (r : BaseRules) (ρ : Ratios) (ls : List Liability) (ds : List Deduction)
    (c : Nat) : Nat :=
  netBase r ls ds c * ρ c / fullBp

/-- Art. 4: the minimum reserve required of the institution. -/
def requirement (r : BaseRules) (ρ : Ratios) (ls : List Liability) (ds : List Deduction) : Nat :=
  sumOver (categories ls) (categoryRequirement r ρ ls ds)

/-- Art. 4(1): with a lawful ratio, the reserve for a category is at most 10 % of its basis. -/
theorem categoryRequirement_le (r : BaseRules) (ρ : Ratios) (ls : List Liability)
    (ds : List Deduction) (c : Nat) (h : ρ c ≤ maxRatioBp) :
    categoryRequirement r ρ ls ds c ≤ netBase r ls ds c / 10 := by
  unfold categoryRequirement
  have h1 : netBase r ls ds c * ρ c / fullBp ≤ netBase r ls ds c * maxRatioBp / fullBp :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  have h2 : netBase r ls ds c * maxRatioBp / fullBp = netBase r ls ds c / 10 := by
    unfold maxRatioBp fullBp; omega
  omega

/-- Art. 4(1): with lawful ratios, the whole requirement is at most 10 % of each category's
    basis, summed. -/
theorem requirement_le_tenth (r : BaseRules) (ρ : Ratios) (ls : List Liability)
    (ds : List Deduction) (h : ∀ c, ρ c ≤ maxRatioBp) :
    requirement r ρ ls ds ≤ sumOver (categories ls) (fun c => netBase r ls ds c / 10) :=
  sumOver_le (fun c => categoryRequirement_le r ρ ls ds c (h c)) _

/-- Art. 4(1): ratios "may be 0 %": then nothing is required. -/
theorem requirement_zero (r : BaseRules) (ls : List Liability) (ds : List Deduction) :
    requirement r (fun _ => 0) ls ds = 0 := by
  unfold requirement
  have : categoryRequirement r (fun _ => 0) ls ds = fun _ => 0 := by
    funext c; simp [categoryRequirement]
  rw [this, sumOver_zero]

/-- Art. 4(2): higher ratios never lower the requirement. -/
theorem requirement_mono (r : BaseRules) (ρ σ : Ratios) (ls : List Liability) (ds : List Deduction)
    (h : ∀ c, ρ c ≤ σ c) : requirement r ρ ls ds ≤ requirement r σ ls ds :=
  sumOver_le (fun c => Nat.div_le_div_right (Nat.mul_le_mul_left _ (h c))) _

/-! ## Art. 5: regulatory power -/

/-- Art. 5: the matters on which the ECB adopts regulations or decisions (Arts. 2, 3 and 4). -/
def regulatoryPowerCovers : Article → Bool
  | .art2 | .art3 | .art4 => true
  | _ => false

/-! ## Art. 6: information and verification -/

/-- Art. 6(3)(a) to (d): the four verification powers. -/
inductive VerificationPower where
  | requireDocuments | examineBooks | takeCopies | obtainExplanations
  deriving DecidableEq, Repr

/-- Art. 6(3): the list of the verification powers. -/
def verificationPowers : List VerificationPower :=
  [.requireDocuments, .examineBooks, .takeCopies, .obtainExplanations]

/-- Art. 6(3): the list is complete. -/
theorem mem_verificationPowers (p : VerificationPower) : p ∈ verificationPowers := by
  cases p <;> decide

/-- Art. 6(4): who exercises the rights. -/
inductive Executor where
  | ecb | nationalCentralBank
  deriving DecidableEq, Repr

/-- Art. 6(2) and (4): a verification or compulsory collection of data. -/
structure Verification where
  executor : Executor
  /-- Art. 6(4): the ECB delegated the execution to the national central bank. -/
  delegated : Bool
  /-- Art. 6(2): the institution was notified of the decision to verify or collect. -/
  notified : Bool
  powers : List VerificationPower
  deriving DecidableEq, Repr

/-- Art. 6(2) and (4): the verification is lawfully carried out: the institution was notified,
    and a national central bank acts only under delegation. -/
def verificationLawful (v : Verification) : Bool :=
  v.notified && (v.executor == .ecb || v.delegated)

/-- Art. 6(2): no verification without notification. -/
theorem verification_needs_notice (v : Verification) (h : v.notified = false) :
    verificationLawful v = false := by
  simp [verificationLawful, h]

/-- Art. 6(1): information collected is confidential. -/
def informationConfidential : Bool := true

/-- Art. 6(3), second subparagraph: the Member State where the premises are located must assist
    exactly when the institution obstructs the collection or verification. -/
def memberStateMustAssist (obstructs : Bool) : Bool := obstructs

/-! ## Art. 7(1): sanctions for a reserve shortfall -/

/-- Art. 7(1): the amount of reserves the institution fails to hold. -/
def shortfall (required held : Nat) : Nat := required - held

/-- Art. 7(1): five percentage points, in basis points. -/
def fivePointsBp : Nat := 500

/-- Art. 7(1)(b): the deposit may reach three times the shortfall. -/
def depositMultiple : Nat := 3

/-- Art. 7(1)(a): the two ways of setting the penalty rate. -/
inductive PenaltyBasis where
  /-- Up to 5 percentage points above the marginal lending rate. -/
  | plusFivePoints
  /-- Up to twice the marginal lending rate. -/
  | twiceRate
  deriving DecidableEq, Repr

/-- Art. 7(1)(a): the highest penalty rate, in basis points, given the ESCB marginal lending rate
    `mlrBp`. -/
def penaltyRateCap (mlrBp : Nat) : PenaltyBasis → Nat
  | .plusFivePoints => mlrBp + fivePointsBp
  | .twiceRate => 2 * mlrBp

/-- Art. 7(1): a shortfall, in cents, and the number of days during which it lasted. -/
structure Shortfall where
  amount : Nat
  days : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1): the sanction imposed; it is one or the other ("either of the following"). -/
inductive ReserveSanction where
  /-- Art. 7(1)(a): penalty interest at `rateBp` per year, payment `payment` cents. -/
  | penaltyInterest (basis : PenaltyBasis) (rateBp : Nat) (payment : Nat)
  /-- Art. 7(1)(b): a non-interest-bearing deposit of `amount` cents for `maturityDays` days. -/
  | deposit (amount : Nat) (maturityDays : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(1)(a): the payment due at `rateBp` per year on the shortfall over its days, with the
    day-count basis `dayBasis`. -/
def penaltyPayment (s : Shortfall) (rateBp dayBasis : Nat) : Nat :=
  s.amount * rateBp * s.days / (fullBp * dayBasis)

/-- Art. 7(1): the sanction stays within the limits of point (a) or (b); there must be a
    shortfall. -/
def sanctionLawful (mlrBp dayBasis : Nat) (s : Shortfall) : ReserveSanction → Bool
  | .penaltyInterest b rate pay =>
      decide (0 < s.amount) && decide (rate ≤ penaltyRateCap mlrBp b) &&
        decide (pay ≤ penaltyPayment s rate dayBasis)
  | .deposit a m => decide (0 < s.amount) && decide (a ≤ depositMultiple * s.amount) &&
      decide (m ≤ s.days)

/-- Art. 7(1): no sanction under this Article without a shortfall. -/
theorem no_sanction_without_shortfall (mlrBp dayBasis : Nat) (s : Shortfall) (h : s.amount = 0)
    (x : ReserveSanction) : sanctionLawful mlrBp dayBasis s x = false := by
  cases x <;> simp [sanctionLawful, h]

/-- Art. 7(1)(a): twice the rate is the higher cap exactly when the marginal lending rate is at
    least 5 %. -/
theorem twice_ge_iff (mlrBp : Nat) :
    penaltyRateCap mlrBp .plusFivePoints ≤ penaltyRateCap mlrBp .twiceRate ↔ 500 ≤ mlrBp := by
  simp only [penaltyRateCap, fivePointsBp]; omega

/-- Art. 7(1)(a), counterexample: at a zero marginal lending rate the "twice" option allows no
    penalty at all, while the "plus five points" option still allows 5 %. -/
theorem twice_zero_at_zero_rate :
    penaltyRateCap 0 .twiceRate = 0 ∧ penaltyRateCap 0 .plusFivePoints = 500 := ⟨rfl, rfl⟩

/-- Art. 7(1)(a): the penalty payment grows with the rate. -/
theorem penaltyPayment_mono_rate (s : Shortfall) {a b : Nat} (h : a ≤ b) (dayBasis : Nat) :
    penaltyPayment s a dayBasis ≤ penaltyPayment s b dayBasis := by
  unfold penaltyPayment
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h))

/-- Art. 7(1)(b): a deposit within the cap stays within the cap for any larger shortfall. -/
theorem deposit_lawful_mono (mlrBp dayBasis a m : Nat) (s t : Shortfall)
    (hs : sanctionLawful mlrBp dayBasis s (.deposit a m) = true) (ha : s.amount ≤ t.amount)
    (hd : s.days ≤ t.days) : sanctionLawful mlrBp dayBasis t (.deposit a m) = true := by
  simp only [sanctionLawful, Bool.and_eq_true, decide_eq_true_eq] at hs ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := hs
  have h4 : depositMultiple * s.amount ≤ depositMultiple * t.amount := Nat.mul_le_mul_left _ ha
  exact ⟨⟨by omega, by omega⟩, by omega⟩

/-- Art. 7(1): non-vacuity: whenever there is a shortfall, the maximal deposit is lawful. -/
theorem deposit_witness (mlrBp dayBasis : Nat) (s : Shortfall) (h : 0 < s.amount) :
    sanctionLawful mlrBp dayBasis s (.deposit (depositMultiple * s.amount) s.days) = true := by
  simp [sanctionLawful, h]

/-! ## Art. 7(2): procedure under Regulation 2532/98 -/

/-- Art. 7(2): a paragraph of Art. 2 or Art. 3 of Regulation 2532/98. -/
inductive Ref2532 where
  | art2 (paragraph : Nat)
  | art3 (paragraph : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(2): the provisions of Regulation 2532/98 that do not apply to a reserve shortfall:
    Art. 2(1) and (3) and Art. 3(1) to (4). -/
def disapplied : Ref2532 → Bool
  | .art2 p => p == 1 || p == 3
  | .art3 p => 1 ≤ p && p ≤ 4

/-- Art. 7(2): the proportionality principle (Art. 2(2) of Regulation 2532/98) and the review
    by the Governing Council (its Art. 3(6)) still apply. -/
theorem proportionality_and_review_apply :
    disapplied (.art2 2) = false ∧ disapplied (.art3 6) = false := ⟨rfl, rfl⟩

/-- Art. 3(6) of Regulation 2532/98 (original text): thirty days to request a review. -/
def generalReviewDays : Nat := 30

/-- Art. 7(2): the periods of Art. 3(6) and (8) of Regulation 2532/98 are fifteen days. -/
def reservesReviewDays : Nat := 15

/-- Art. 7(2): the reserve procedure is faster than the general one. -/
theorem reserves_review_shorter : reservesReviewDays < generalReviewDays := by decide

/-- Art. 7(2) with Art. 3(6) of Regulation 2532/98 and Art. 3 of Regulation 1182/71: last day to
    request a review, counted from the receipt of the notification of the decision. -/
def reviewRequestDeadline (hol : List Date) (notified : Date) : Date :=
  periodEndDate hol notified (.days reservesReviewDays)

/-- Art. 7(2) as amended by Regulation 134/2002 (Art. 2 of that Regulation), with Art. 3(7) of
    Regulation 2532/98: the period for the Governing Council's decision. For review requests
    received by the ECB after 26 January 2002 it is the general two months; before, Art. 7(2)
    reduced it to fifteen days. -/
def governingCouncilPeriod (requestReceived : Date) : Period :=
  if amend2002InForce < requestReceived then .months 2 else .days reservesReviewDays

/-- Art. 7(2) with Art. 3(7) of Regulation 2532/98 and Regulation 1182/71: the end of the period
    for the Governing Council's decision. -/
def governingCouncilDeadline (hol : List Date) (requestReceived : Date) : Date :=
  periodEndDate hol requestReceived (governingCouncilPeriod requestReceived)

/-- Art. 7(2) with Art. 3(8) of Regulation 2532/98: the sanction may be enforced at date `t`:
    (a) the fifteen days have elapsed without a review request, or (b) the Governing Council
    notified its decision, or its period elapsed without a decision. -/
def enforceable (hol : List Date) (notified : Date) (review : Option Date)
    (gcDecision : Option Date) (t : Date) : Bool :=
  match review with
  | none => decide (reviewRequestDeadline hol notified < t)
  | some r =>
      if reviewRequestDeadline hol notified < r then
        decide (reviewRequestDeadline hol notified < t)
      else
        (match gcDecision with
          | some g => decide (g ≤ t)
          | none => false) || decide (governingCouncilDeadline hol r < t)

/-- Art. 7(2) with Art. 3(8)(a) of Regulation 2532/98: without a review request, no
    enforcement during the fifteen days following the notification. -/
theorem not_enforceable_early (hol : List Date) (notified t : Date) (g : Option Date)
    (ht : t.toDays ≤ notified.toDays + reservesReviewDays) :
    enforceable hol notified none g t = false := by
  have h1 := days_le_periodEnd hol notified reservesReviewDays
  have h2 := (Date.ofDays_spec (periodEnd hol notified (.days reservesReviewDays))).2
  show decide (reviewRequestDeadline hol notified < t) = false
  rw [decide_eq_false_iff_not]
  intro hlt
  have h3 : (reviewRequestDeadline hol notified).toDays < t.toDays := hlt
  unfold reviewRequestDeadline periodEndDate at h3
  omega

/-- Art. 7(2) with Art. 3(6) of Regulation 2532/98: a later notification never shortens the
    time to request a review. -/
theorem reviewRequestDeadline_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    reviewRequestDeadline hol a ≤ reviewRequestDeadline hol b := by
  have h1 := periodEnd_days_mono h hol reservesReviewDays
  have h2 := (Date.ofDays_spec (periodEnd hol a (.days reservesReviewDays))).2
  have h3 := (Date.ofDays_spec (periodEnd hol b (.days reservesReviewDays))).2
  show (reviewRequestDeadline hol a).toDays ≤ (reviewRequestDeadline hol b).toDays
  unfold reviewRequestDeadline periodEndDate
  omega

/-- Art. 2 of Regulation 134/2002: the boundary of the amendment. -/
theorem governingCouncilPeriod_boundary :
    governingCouncilPeriod ⟨2002, 1, 26⟩ = .days 15 ∧
    governingCouncilPeriod ⟨2002, 1, 27⟩ = .months 2 := by
  decide

/-! ## Art. 7(3): other failures -/

/-- Art. 7(1) and (3): the failure sanctioned. -/
inductive Failure where
  /-- Art. 7(1): failing to hold all or part of the minimum reserves. -/
  | reserveShortfall
  /-- Art. 7(3): any other obligation under this Regulation or the ECB acts (e.g. Art. 6). -/
  | otherObligation
  deriving DecidableEq, Repr

/-- Art. 7(3) with Art. 2(1) of Regulation 2532/98: the general limits, in cents. -/
structure GeneralLimits where
  fineCap : Nat
  periodicCapPerDay : Nat
  periodicMaxMonths : Nat
  deriving DecidableEq, Repr

/-- Art. 2(1) of Regulation 2532/98, original text: EUR 500 000, EUR 10 000 per day, six months.
    Later amendments of that Regulation were not checked. -/
def limits1998 : GeneralLimits := ⟨50000000, 1000000, 6⟩

/-- Art. 7(1) and (3): the sanction kinds available for each failure. -/
def availableSanctions : Failure → List SanctionKind
  | .reserveShortfall => [.penaltyInterest, .nonInterestBearingDeposit]
  | .otherObligation => [.fine, .periodicPenaltyPayment]

/-- Art. 7(3): a fine for another failure within the general limits. -/
def otherFineLawful (lim : GeneralLimits) (fine : Nat) : Bool := decide (fine ≤ lim.fineCap)

/-- Art. 7(3): periodic penalty payments within the general limits; `months` is the period after
    notification of the decision during which they run. -/
def periodicLawful (lim : GeneralLimits) (perDay months : Nat) : Bool :=
  decide (perDay ≤ lim.periodicCapPerDay) && decide (months ≤ lim.periodicMaxMonths)

/-- Arts. 7(1) and 7(2): since Art. 2(1) of Regulation 2532/98 is disapplied, a reserve sanction
    may exceed the EUR 500 000 cap of that Regulation: a EUR 1 billion shortfall over 30 days
    allows a EUR 3 billion deposit. -/
theorem reserve_sanction_above_general_cap :
    disapplied (.art2 1) = true ∧
    sanctionLawful 300 360 ⟨100000000000, 30⟩ (.deposit 300000000000 30) = true ∧
    otherFineLawful limits1998 300000000000 = false := by
  decide

/-- Art. 7(1) and (3): the two regimes are exclusive: no sanction kind is available for both. -/
theorem regimes_exclusive (k : SanctionKind) :
    ¬ (k ∈ availableSanctions .reserveShortfall ∧ k ∈ availableSanctions .otherObligation) := by
  cases k <;> decide

end EuLaw.Economy.MinimumReserves
