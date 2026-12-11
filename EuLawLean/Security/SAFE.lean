import EuLawLean.Time.Calendar

/-!
# Council Regulation (EU) 2025/1106: Security Action for Europe (SAFE)

Source: OJ L, 2025/1106, 28.5.2025, ELI <https://eur-lex.europa.eu/eli/reg/2025/1106/oj>, text
retrieved from CELLAR on 11 December 2026. Adopted under Art. 122 TFEU. The Regulation has never
been amended: the only consolidated version known to CELLAR is 02025R1106-20250528 (the original
text, in force from 29 May 2025 under Art. 23).

## Status (11 December 2026)

* Council implementing decisions under Art. 8(2), found in CELLAR on 11 December 2026: 2026/368
  (Romania), 369 (Portugal), 370 (Spain), 407 (Estonia), 408 (Greece), 409 (Finland), 410 (Italy,
  amended by 2026/2606 of 17 November 2026 after a reduced request), 411 (Latvia), 412 (Poland),
  413 (Lithuania), 414 (Slovakia), 417 (Croatia), 418 (Denmark), 435 (Bulgaria), 436 (Belgium),
  437 (Cyprus), 844 (France), 845 (Czechia) and 2026/2627 (Hungary, 19 November 2026). The
  amounts are reproduced in the tests, not in the model. No proposal to amend the Regulation is
  pending; the Art. 8(7) option of a new call (by 31 December 2026) is described by the model.

## Modelled

* Art. 1: the two categories of defence products; Art. 2(3) common procurement; Art. 4(3)
  single-State procurements signed by 30 May 2026.
* Arts. 5, 6, 10(2), 11, 13: loans only, EUR 150 billion ceiling, 45-year maximum duration,
  pre-financing up to 15 %, the three largest borrowers at most 60 % of the ceiling.
* Arts. 7(1), 8(6)-(8), 12: deadlines (requests by 30 November 2025, Council within four weeks
  as a rule, new call by 31 December 2026, decisions by 30 June 2027, availability until
  31 December 2030, payment requests twice a year, assessment within two months, observations
  within one month).
* Art. 16: eligibility of common procurements (establishment and control, the 15 % to 35 %
  subcontractor derogation, screening or guarantees, location of assets, equivalence under EDF,
  ASAP and EDIRPA, the 35 % ceiling on the cost of non-EU components (the "65 % rule"), the design
  authority for category two), with Art. 17 agreements as an input.
* Arts. 18 to 20: modification of framework agreements, deemed urgency, VAT exemption.

## Assumptions

* Amounts are in euro cents, shares in basis points; comparisons are exact (no rounding).
* Art. 16(4) "between 15 % and 35 %" is read inclusively at both ends; a non-associated
  subcontractor above 35 % makes the procurement ineligible (absent an Art. 17 agreement).
  Under Art. 16(12) a subcontractor allocated less than 15 % of the contract value is not a
  "subcontractor involved in the common procurement" and escapes Art. 16(3).
* Art. 16(10): the test compares the cost of components originating outside the Union, the EEA
  EFTA States and Ukraine with the estimated cost of all components of the end product, both
  inputs. Components from a country covered by an Art. 17 agreement count as provided by that
  agreement (an input share treated as associated).
* "Associated" means the Union, an EEA EFTA State (Iceland, Liechtenstein, Norway) or Ukraine.
* Art. 8(6) "as a rule, within four weeks": modelled as a target, not a validity condition.
-/

namespace EuLaw.Security.SAFE

open EuLaw.Time

/-! ## Products and procurement (Arts. 1, 2, 4) -/

/-- Art. 1, second subparagraph: the two categories. -/
inductive Category where
  /-- (a) ammunition and missiles, artillery, ground combat, small drones (NATO class 1) and
      anti-drone systems, critical infrastructure protection, cyber, military mobility. -/
  | one
  /-- (b) air and missile defence, maritime capabilities, larger drones (NATO class 2 and 3),
      strategic enablers, space assets protection, artificial intelligence and electronic warfare. -/
  | two
  deriving DecidableEq, Repr

/-- Art. 1: product families named in each category. -/
inductive Product where
  | ammunitionMissiles | artillery | groundCombat | smallDrones | criticalInfrastructureProtection
  | cyber | militaryMobility | airMissileDefence | maritime | largerDrones | strategicEnablers
  | spaceAssetsProtection | aiElectronicWarfare
  deriving DecidableEq, Repr

/-- Art. 1(a)-(b): category of each product family. -/
def Product.category : Product → Category
  | .ammunitionMissiles | .artillery | .groundCombat | .smallDrones
  | .criticalInfrastructureProtection | .cyber | .militaryMobility => .one
  | _ => .two

/-- A participant in a procurement (Art. 2(3)). -/
inductive Participant where
  /-- A Member State, receiving SAFE financial assistance or not. -/
  | memberState (receivesSafe : Bool)
  /-- An EEA EFTA State. -/
  | eeaEfta
  | ukraine
  /-- An acceding, candidate or potential candidate country. -/
  | candidate
  /-- A third country with a Security and Defence Partnership. -/
  | sdpPartner
  deriving DecidableEq, Repr

/-- Art. 2(3): counts towards the "one additional" participant. -/
def Participant.qualifyingPartner : Participant → Bool
  | .memberState _ | .eeaEfta | .ukraine => true
  | _ => false

/-- Number of SAFE-recipient Member States among the participants. -/
def recipients (ps : List Participant) : Nat :=
  (ps.filter (· == .memberState true)).length

/-- Number of Member States, EEA EFTA States and Ukraine among the participants. -/
def qualifying (ps : List Participant) : Nat := (ps.filter Participant.qualifyingPartner).length

/-- Art. 2(3): a common procurement involves at least one SAFE-recipient Member State and one
    additional Member State, EEA EFTA State or Ukraine (candidates and partners may join on top). -/
def isCommon (ps : List Participant) : Bool := 1 ≤ recipients ps && 2 ≤ qualifying ps

/-- Art. 4(3): last day for signing a single-State procurement contract. -/
def singleStateSignatureDeadline : Date := ⟨2026, 5, 30⟩

/-- Arts. 4(1) and 4(3): the procurement format is eligible. -/
def formatEligible (ps : List Participant) (signed : Date) : Bool :=
  isCommon ps || (1 ≤ recipients ps && signed.toDays ≤ singleStateSignatureDeadline.toDays)

/-- Art. 2(3): a recipient Member State with a candidate country alone is no common procurement. -/
theorem candidate_alone_not_common :
    isCommon [.memberState true, .candidate] = false := by decide

/-- Art. 2(3): a recipient Member State with Ukraine is a common procurement. -/
theorem with_ukraine_common : isCommon [.memberState true, .ukraine] = true := by decide

/-! ## Financial envelope (Arts. 5, 6, 10, 11, 13) -/

/-- Art. 6: maximum amount of loans, EUR 150 billion, in cents. -/
def maxAmount : Nat := 150_000_000_000 * 100

/-- Art. 13: concentration limit, in basis points of `maxAmount`. -/
def concentrationBp : Nat := 6000

/-- Art. 11(1): pre-financing ceiling, in basis points of the loan support. -/
def prefinancingBp : Nat := 1500

/-- Art. 10(2): maximum duration of a loan agreement, in years. -/
def maxDurationYears : Nat := 45

/-- Art. 11(1): whether a pre-financing amount is allowed for a loan. -/
def prefinancingAllowed (loan prefin : Nat) : Bool := prefin * 10000 ≤ loan * prefinancingBp

/-- Insert into a list sorted in decreasing order. -/
def insertDesc (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: insertDesc x ys

/-- Sort in decreasing order. -/
def sortDesc : List Nat → List Nat
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- Sum of a list. -/
def sum (l : List Nat) : Nat := l.foldr (· + ·) 0

/-- Art. 13: share of the three largest borrowers. -/
def topThree (loans : List Nat) : Nat := sum ((sortDesc loans).take 3)

/-- Arts. 6 and 13: the portfolio of loans respects the ceiling and the concentration limit. -/
def portfolioOk (loans : List Nat) : Bool :=
  sum loans ≤ maxAmount && topThree loans * 10000 ≤ maxAmount * concentrationBp

/-- Art. 13: the three largest borrowers may hold at most EUR 90 billion. -/
theorem concentration_cap : maxAmount * concentrationBp / 10000 = 90_000_000_000 * 100 := by decide

/-- The head of `insertDesc x l` is the larger of `x` and the head of `l`. -/
theorem insertDesc_head (x : Nat) (l : List Nat) :
    ∃ t, insertDesc x l = max x (l.headD 0) :: t := by
  cases l with
  | nil => exact ⟨[], by simp [insertDesc]⟩
  | cons y ys =>
    unfold insertDesc
    by_cases h : y ≤ x
    · exact ⟨y :: ys, by simp [h]⟩
    · exact ⟨insertDesc x ys, by simp [h, Nat.max_def]; omega⟩

/-- Every loan is at most the first element of the sorted list. -/
theorem le_sortDesc_head (l : List Nat) : ∀ x ∈ l, x ≤ (sortDesc l).headD 0 := by
  induction l with
  | nil => simp
  | cons y ys ih =>
    intro x hx
    obtain ⟨t, ht⟩ := insertDesc_head y (sortDesc ys)
    simp only [sortDesc, ht, List.headD_cons]
    rcases List.mem_cons.mp hx with h | h
    · subst h; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih x h) (Nat.le_max_right _ _)

/-- Any single loan counts within the three largest. -/
theorem le_topThree (x : Nat) (l : List Nat) (h : x ∈ l) : x ≤ topThree l := by
  have hx := le_sortDesc_head l x h
  unfold topThree
  cases hs : sortDesc l with
  | nil => simp [hs] at hx; omega
  | cons a t =>
    simp [hs] at hx
    cases t with
    | nil => simp [sum]; omega
    | cons b t => cases t <;> simp [sum] <;> omega

/-- Art. 13: a single borrower above EUR 90 billion breaks the portfolio rule. -/
theorem single_big_loan_fails (rest : List Nat) :
    portfolioOk ((90_000_000_000 * 100 + 1) :: rest) = false := by
  have h := le_topThree (90_000_000_000 * 100 + 1) ((90_000_000_000 * 100 + 1) :: rest)
    List.mem_cons_self
  simp only [portfolioOk, maxAmount, concentrationBp]
  have : ¬ (topThree ((90_000_000_000 * 100 + 1) :: rest) * 10000 ≤ 150_000_000_000 * 100 * 6000) := by
    omega
  simp [this]

/-! ## Deadlines (Arts. 7, 8, 12) -/

/-- Art. 7(1): requests and plans by this date. -/
def requestDeadline : Date := ⟨2025, 11, 30⟩

/-- Art. 8(7): a new call for expressions of interest may be published by this date. -/
def newCallDeadline : Date := ⟨2026, 12, 31⟩

/-- Art. 8(8): every implementing decision is adopted by this date. -/
def decisionDeadline : Date := ⟨2027, 6, 30⟩

/-- Art. 12(1): end of the availability period of the loans. -/
def availabilityEnd : Date := ⟨2030, 12, 31⟩

/-- Art. 8(6): the Council decides, as a rule, within four weeks of the Commission's proposal. -/
def councilTargetDays : Nat := 28

/-- Art. 8(6): the Council met the four-week target. -/
def councilOnTarget (proposal decision : Date) : Bool :=
  decision.toDays ≤ proposal.toDays + councilTargetDays

/-- Art. 8(8): an implementing decision is lawful only by 30 June 2027. -/
def decisionTimely (d : Date) : Bool := d.toDays ≤ decisionDeadline.toDays

/-- Art. 12(2): at most two payment requests per calendar year. -/
def paymentRequestsPerYear : Nat := 2

/-- Art. 12(2): number of requests a year is allowed. -/
def requestsAllowed (n : Nat) : Bool := n ≤ paymentRequestsPerYear

/-- Art. 12(3): the Commission assesses a payment request within two months. -/
def assessmentDeadline (received : Date) : Date := received.addMonths 2

/-- Art. 12(4): observations against a suspension within one month of the assessment. -/
def observationsDeadline (communicated : Date) : Date := communicated.addMonths 1

/-- Art. 12(1): a payment can be approved on day `d`. -/
def paymentPossible (d : Date) : Bool := d.toDays ≤ availabilityEnd.toDays

/-- The deadlines of the Regulation are in order. -/
theorem deadlines_ordered :
    requestDeadline.toDays < singleStateSignatureDeadline.toDays ∧
    singleStateSignatureDeadline.toDays < newCallDeadline.toDays ∧
    newCallDeadline.toDays < decisionDeadline.toDays ∧
    decisionDeadline.toDays < availabilityEnd.toDays := by decide

/-! ## Eligibility of common procurements (Arts. 16 and 17) -/

/-- Where an entity is established and has its executive management structures. -/
inductive Seat where
  /-- The Union, an EEA EFTA State or Ukraine. -/
  | associated
  /-- A third country with an Art. 17 agreement opening eligibility. -/
  | agreementCountry
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- A contractor or a subcontractor involved in the procurement. -/
structure Undertaking where
  seat : Seat
  /-- Art. 16(3): controlled by a third country or third-country entity other than associated
      ones (or Art. 17 countries). -/
  foreignControlled : Bool := false
  /-- Art. 16(5): established in the Union, screened under Regulation 2019/452 with mitigation
      where necessary, or guarantees verified by the Member State. -/
  screenedOrGuarantees : Bool := false
  /-- Art. 16(9): equivalent conditions fulfilled under EDIDP, EDF, ASAP or EDIRPA, with no later
      change. -/
  equivalentEarlierFunding : Bool := false
  /-- Art. 16(8): assets used are located in the Union, EEA EFTA States or Ukraine. -/
  assetsInside : Bool := true
  /-- Art. 16(8): no readily available alternative inside, and use outside does not contravene
      security and defence interests. -/
  assetsOutsideJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(3), (5), (9): establishment and control. Art. 16(5) only helps entities established
    in the Union (an associated seat is used as the proxy; EEA EFTA and Ukraine entities controlled
    from elsewhere are assumed to rely on Art. 16(9) or an Art. 17 agreement). -/
def Undertaking.establishmentOk (u : Undertaking) : Bool :=
  u.equivalentEarlierFunding ||
    (u.seat != .otherThirdCountry && (!u.foreignControlled || u.screenedOrGuarantees))

/-- Art. 16(8): location of infrastructure, facilities, assets and resources. -/
def Undertaking.assetsOk (u : Undertaking) : Bool := u.assetsInside || u.assetsOutsideJustified

/-- A subcontractor and its share of the contract value. -/
structure Subcontractor where
  undertaking : Undertaking
  /-- Share of the contract value, in basis points. -/
  shareBp : Nat
  /-- Art. 16(12): provides critical inputs with unique attributes essential for the product. -/
  criticalInputs : Bool := true
  /-- Art. 16(12): needs access to classified information. -/
  classifiedAccess : Bool := true
  /-- Art. 16(4)(a): direct contractual relationship before 29 May 2025. -/
  priorContract : Bool := false
  /-- Art. 16(4)(b): the contractor commits to a two-year feasibility study of replacement. -/
  replacementStudy : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(12) and (4): the 15 % threshold, in basis points. -/
def involvedThresholdBp : Nat := 1500

/-- Art. 16(4): the 35 % upper bound of the derogation, in basis points. -/
def derogationCapBp : Nat := 3500

/-- Art. 16(12): the subcontractor is "involved in the common procurement". -/
def Subcontractor.involved (s : Subcontractor) : Bool :=
  s.criticalInputs && s.classifiedAccess && involvedThresholdBp ≤ s.shareBp

/-- Art. 16(3), (4), (8): an involved subcontractor complies, directly or under the derogation. -/
def Subcontractor.ok (s : Subcontractor) : Bool :=
  !s.involved ||
    (s.undertaking.assetsOk &&
      (s.undertaking.establishmentOk ||
        (s.undertaking.seat == .otherThirdCountry && s.shareBp ≤ derogationCapBp &&
          (s.priorContract || s.replacementStudy))))

/-- A common procurement as presented for SAFE support. -/
structure Procurement where
  category : Category
  contractor : Undertaking
  subcontractors : List Subcontractor := []
  /-- Art. 16(10): cost of components originating outside the associated countries (cents). -/
  nonAssociatedComponentCost : Nat
  /-- Art. 16(10): estimated cost of all components of the end product (cents). -/
  totalComponentCost : Nat
  /-- Art. 16(10), second sentence: some component comes from a third country contravening the
      security and defence interests of the Union. -/
  hostileComponent : Bool := false
  /-- Art. 16(11): for category two, the contractor has design authority free of third-country
      restrictions (including the power to substitute restricted components). -/
  designAuthority : Bool := true
  deriving DecidableEq, Repr

/-- Art. 16(10): non-associated components cost at most 35 % of all components. -/
def componentCapBp : Nat := 3500

/-- Art. 16(10): the component rule. -/
def Procurement.componentsOk (p : Procurement) : Bool :=
  p.nonAssociatedComponentCost * 10000 ≤ p.totalComponentCost * componentCapBp && !p.hostileComponent

/-- Art. 16: eligibility of a common procurement of defence products. -/
def Procurement.eligible (p : Procurement) : Bool :=
  p.contractor.establishmentOk && p.contractor.assetsOk && p.subcontractors.all Subcontractor.ok &&
    p.componentsOk && (p.category == .one || p.designAuthority)

/-- Art. 16(10): the "65 % rule": eligibility implies that at least 65 % of the component cost
    originates in the Union, the EEA EFTA States or Ukraine. -/
theorem sixtyfive_percent (p : Procurement) (h : p.eligible = true)
    (hle : p.nonAssociatedComponentCost ≤ p.totalComponentCost) :
    (p.totalComponentCost - p.nonAssociatedComponentCost) * 10000 ≥ p.totalComponentCost * 6500 := by
  have hc : p.componentsOk = true := by
    cases hh : p.componentsOk <;> simp_all [Procurement.eligible]
  have hd : p.nonAssociatedComponentCost * 10000 ≤ p.totalComponentCost * 3500 := by
    simp [Procurement.componentsOk, componentCapBp] at hc; exact of_decide_eq_true hc.1
  clear h hc
  generalize p.nonAssociatedComponentCost = a at *
  generalize p.totalComponentCost = t at *
  -- omega overflows its recursion depth on these coefficients: scale down by 500 first
  have h1 : a * 20 * 500 ≤ t * 7 * 500 := by rw [Nat.mul_assoc, Nat.mul_assoc]; exact hd
  have h2 : a * 20 ≤ t * 7 := Nat.le_of_mul_le_mul_right h1 (by decide)
  have h3 : t * 13 ≤ (t - a) * 20 := by omega
  have h4 := Nat.mul_le_mul_right 500 h3
  rw [Nat.mul_assoc, Nat.mul_assoc] at h4
  exact h4

/-- Art. 16(11): the design-authority requirement applies only to category two. -/
theorem design_authority_category_one (p : Procurement) (h1 : p.category = .one) :
    ({ p with designAuthority := false } : Procurement).eligible = p.eligible := by
  simp [Procurement.eligible, Procurement.componentsOk, h1]

/-- Art. 16(4): a non-associated subcontractor above 35 % is never covered by the derogation. -/
theorem over_35_ineligible (s : Subcontractor) (hs : s.undertaking.seat = .otherThirdCountry)
    (hf : s.undertaking.equivalentEarlierFunding = false) (hi : s.involved = true)
    (h : derogationCapBp < s.shareBp) : s.ok = false := by
  simp [Subcontractor.ok, Undertaking.establishmentOk, hs, hf, hi]; intros; omega

/-- Art. 16(12): a non-associated supplier below 15 % is not an involved subcontractor. -/
theorem under_15_free (s : Subcontractor) (h : s.shareBp < involvedThresholdBp) : s.ok = true := by
  simp [Subcontractor.ok, Subcontractor.involved]; intros; omega

/-! ## Procedures (Arts. 18 to 20) -/

/-- Art. 18(2)-(3): a framework agreement or contract may be extended to new contracting
    authorities (and its quantities substantially amended where strictly necessary) only if the
    undertaking meets criteria equivalent to Art. 16(3)-(13) and agrees (Art. 18(1)). -/
def frameworkModificationAllowed (supportedBySafe undertakingEquivalent undertakingAgrees : Bool) :
    Bool := supportedBySafe && undertakingEquivalent && undertakingAgrees

/-- Art. 19: a procurement involving at least one SAFE-recipient Member State is deemed urgent
    for the negotiated procedure without publication (Directive 2009/81/EC Art. 28(1)(c)). -/
def deemedUrgent (ps : List Participant) : Bool := 1 ≤ recipients ps

/-- Art. 20(1): supplies, intra-Community acquisitions and imports under SAFE-supported contracts
    are exempt from VAT with deduction; Art. 20(2): proved by the stamped Annex certificate. -/
def vatExempt (underSafeContract stampedCertificate : Bool) : Bool :=
  underSafeContract && stampedCertificate

end EuLaw.Security.SAFE
