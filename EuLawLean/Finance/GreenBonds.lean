import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.SustainableFinance

/-!
# European Green Bonds Regulation (EU) 2023/2631 (partial)

Regulation (EU) 2023/2631 of the European Parliament and of the Council of 22 November 2023 on
European Green Bonds and optional disclosures for bonds marketed as environmentally sustainable
and for sustainability-linked bonds, OJ L, 2023/2631, 30.11.2023,
ELI http://data.europa.eu/eli/reg/2023/2631/oj.

## Version used

Consolidated version 02023R2631-20240109 (CELLAR), which incorporates Regulation (EU) 2023/2869
(European single access point, new Art. 15a). CELLAR records no amending act later than
2023/2869. The text as consolidated on 9 January 2024 is therefore the text applicable on
11 December 2026. Pending proposals were not checked against their text; none is modelled.

The taxonomy requirements (Art. 2(3), Art. 3 of Regulation (EU) 2020/852) reuse
`EuLaw.Finance.SustainableFinance.Taxonomy.Activity` and its `aligned` test; working days reuse
`EuLaw.Finance.SustainableFinance.addWorkingDays`; day, month and year periods use Regulation
1182/71 (`periodEnd`).

## Checked figures and rules

* Art. 3: the designation 'European Green Bond' or 'EuGB' only for bonds that comply with
  Title II.
* Art. 4(1): before maturity, the proceeds are allocated in full, in accordance with the taxonomy
  requirements, to (a) fixed assets that are not financial assets, (b) capital expenditure,
  (c) operating expenditure incurred no more than three years before issuance, (d) financial
  assets created no more than five years after issuance, (e) assets and expenditure of
  households; issuance costs may be deducted first. Art. 4(2): portfolio approach, the total value
  of the portfolio assets must exceed the total value of the outstanding European Green Bonds.
  Art. 4(3): sovereigns and third-country public issuers may also allocate to tax relief,
  subsidies, intermediate consumption, current transfers and other public expenditure.
* Art. 5(1): up to 15 % of the proceeds to activities meeting the taxonomy requirements except the
  technical screening criteria, where (a) no technical screening criteria were in force at issuance
  or (b) the activity is international support (climate finance, official development
  assistance); Art. 5(3): generic DNSH criteria for point (a).
* Art. 6(2): at most three subsequent financial assets in succession; the last one goes to
  Art. 4(1)(a), (b), (c) or (e), or to Art. 4(3); the final allocation must be reviewable.
* Art. 7: a CapEx plan when capital or operating expenditure relates to activities that will meet
  the taxonomy requirements; its deadline falls before maturity; external assessment within
  60 days of that deadline. The Regulation sets no five- or ten-year limit for the CapEx plan
  (that limit, if any, lies in Delegated Regulation (EU) 2021/2178, Annex I, referred to by
  Art. 2(13), which was not read in this run and is not modelled).
* Art. 8(1): criteria applicable at issuance; when they are amended after issuance, unallocated
  proceeds and CapEx-plan proceeds not yet aligned must meet the amended criteria no later than
  seven years after their date of application; Art. 8(2): portfolio assets aligned with criteria
  applicable at any point in the seven years before publication of the allocation report;
  Art. 8(3): a realignment plan published before the seven years expire.
* Art. 9: no approval of a prospectus referring to the Regulation by a listed non-cooperative
  tax jurisdiction or high-risk country, or by issuers established there.
* Art. 10: factsheet (Annex I) and pre-issuance review with a positive opinion before issuance.
* Art. 11: an allocation report for every 12-month period until full allocation and, where
  applicable, completion of the CapEx plan; the first period begins on issuance, or ends on the
  last day of the calendar or financial year of issuance; post-issuance review of the report
  after full allocation (11(4)), of amended reports (11(5)), of every portfolio report unless
  nothing changed (11(6)); publication within 270 days of the end of the period, with at least
  90 days for the external reviewer (11(7)).
* Art. 12: an impact report after full allocation and at least once during the lifetime;
  external review optional.
* Art. 13: a sovereign obtains post-issuance reviews from an external reviewer, or from an
  external reviewer and a State auditor (the State auditor reviews allocation, the external
  reviewer taxonomy alignment).
* Art. 14: prospectus under Regulation 2017/1129 with the designation throughout and the
  statement in the use-of-proceeds section; exemption for bonds of Art. 1(2)(b) and (d) of that
  Regulation; summary of the CapEx plan.
* Art. 15: documents on the website free of charge until at least 12 months after maturity;
  factsheet, pre-issuance review and prospectus link before issuance; languages (15(2), (3));
  notification to ESMA within 30 days of publication (15(5)). Art. 15a: submission to ESAP from
  10 January 2030.
* Arts. 16 to 19: securitisation bonds: issuer read as originator, proceeds from selling the
  exposures, pro rata duties of several originators; synthetic securitisation excluded; no fossil
  fuel exposures, except fossil power and heat generation that meets DNSH.
* Arts. 20 and 21: voluntary templates for bonds marketed as environmentally sustainable and
  sustainability-linked bonds, with their minimum elements; Commission guidelines and delegated
  act by 21 December 2024; Art. 44 supervision until maturity for issuers using the templates.
* Arts. 22 to 24: registration with ESMA before taking up activities; completeness within
  20 working days, decision within 45 working days of a complete application (plus 15 where
  outsourcing is intended), effect on the fifth working day after adoption; material changes,
  ESMA objection within 45 working days.
* Art. 33(2): no outsourcing of all assessment activities or of the compliance function.
* Art. 34: records kept until at least five years after maturity; five additional years after
  withdrawal of registration.
* Art. 35: shareholders with at least 10 % of capital or voting rights; no review with an
  actual unmanaged conflict; fees independent of the result.
* Art. 38: reviews available on the reviewer's website until at least maturity.
* Arts. 39, 42, 43: third-country reviewers: completeness 20 working days (30 for recognition),
  decision 45 working days (plus 15 for outsourcing, not for endorsement), effect on the fifth
  working day; Art. 41(2)(b): third-country authority informed at least 30 days before withdrawal.
* Art. 44: supervision by the prospectus authority (Art. 31 of 2017/1129), for originators the
  securitisation authority, none for bonds of Art. 1(2)(b) and (d) of 2017/1129.
* Art. 45(1)(h), (j), (m), (n): suspension for at most 10 consecutive working days; prohibition
  of issuing for at most one year; public statement after three months.
* Art. 49(4): national maximum fines at least twice the profits gained or losses avoided, for a
  legal person EUR 500 000 or 0,5 % of total annual turnover, for a natural person EUR 50 000;
  prohibition of issuing for at most one year.
* Art. 59(2)(a): withdrawal where the registration was not used within 36 months; Art. 59(4):
  public disclosure within 10 working days.
* Art. 60: ESMA fines from EUR 20 000 to EUR 200 000; at least the financial benefit; one fine,
  the highest, for a combination of infringements.
* Art. 61: periodic penalty payments of 3 % of average daily turnover (2 % of average daily
  income for natural persons) per day, for at most six months.
* Arts. 69 and 70: from 21 December 2024 until 21 June 2026, services only after notifying ESMA
  with the Art. 23(1) information; afterwards only after registration.
* Art. 71: Commission report by 21 December 2028 and every three years thereafter.
* Art. 72: entry into force on the twentieth day after publication (20 December 2023);
  application from 21 December 2024; Art. 72(3) provisions from 20 December 2023; Art. 40,
  Art. 42(1) to (8) and Art. 43 from 21 June 2026.

## Assumptions

* Art. 4(1)(c): "no more than three years before the issuance" is read as: the issuance date is
  at most 36 months after the expenditure (`issuance ≤ date.addMonths 36`); later expenditure
  qualifies.
* Art. 5(1): the 15 % is measured against the proceeds to be allocated, net of the issuance costs
  the issuer chose to deduct under Art. 4(1), second subparagraph.
* Art. 5(1) derogates from Art. 4(1); the model also lets a public issuer use the pocket for the
  Art. 4(3) uses (Art. 5(1)(b) refers to official development assistance). The pocket is not
  modelled for the portfolio approach.
* Art. 8(2): "applicable at any point during the seven years prior to" publication is read as:
  publication no later than 84 months after the last day on which those criteria applied.
* Art. 11(1): without the option of the third subparagraph, the k-th 12-month period is taken to
  end on the k-th anniversary of the issuance date (calendar months, `addMonths`).
* Art. 11(7): the latest handover to the external reviewer is 90 days before the end of the
  270-day period (after the Reg 1182/71 extension to a working day).
* Art. 34(3): the "five additional years" are added to the five years after maturity of
  Art. 34(2), i.e. ten years after maturity.
* Art. 49(4)(e): the text joins EUR 500 000 and 0,5 % of turnover with "or", without "whichever
  is higher"; the model accepts a national maximum that reaches either of them.
* Arts. 69 and 70: "until 21 June 2026" includes that day; registration is required from
  22 June 2026.
-/

namespace EuLaw.Finance.GreenBonds

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Finance.SustainableFinance (addWorkingDays addWorkingDays_mono)
open EuLaw.Finance.SustainableFinance.Taxonomy (Activity allObjectives)

/-- Amounts in euro cents (helper for Arts. 4, 5, 49 and 60). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 15a, 71 and 72) -/

/-- Art. 72(1): publication in the Official Journal, 30 November 2023. -/
def published : Date := ⟨2023, 11, 30⟩

/-- Art. 72(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 72(1): entry into force on 20 December 2023. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 12, 20⟩ := by decide

/-- Art. 72(2): general date of application, 21 December 2024. -/
def applicationDate : Date := ⟨2024, 12, 21⟩

/-- Art. 72(4): Art. 40, Art. 42(1) to (8) and Art. 43 apply from 21 June 2026, the date on which
    the transitional regime of Arts. 69 and 70 ends. -/
def thirdCountryDate : Date := ⟨2026, 6, 21⟩

/-- Art. 15a(1): submission to the European single access point from 10 January 2030. -/
def esapDate : Date := ⟨2030, 1, 10⟩

/-- Art. 15a(1): whether information made public on day `d` must also go to ESAP. -/
def esapSubmission (d : Date) : Bool := decide (esapDate ≤ d)

/-- Art. 71(1): the Commission report due by 21 December 2028. -/
def firstReview : Date := ⟨2028, 12, 21⟩

/-- Art. 71(1): the `n`-th report (`n = 0` the first), every three years. -/
def reviewReport (n : Nat) : Date := firstReview.addMonths (36 * n)

/-- Art. 72: groups of provisions with their own date of application. -/
inductive Provision where
  /-- Art. 72(3): Arts. 20, 21(4), 23(6) and (7), 24(2), 26(3), 27(2), 28(3), 29(4), 30(3), 31(4),
      33(7), 42(9), 46(6) and (7), 49(1) to (3), 63(10), 66(3), 68, 69 and 70. -/
  | early
  /-- Art. 72(2): every other provision. -/
  | general
  /-- Art. 72(4): Art. 40, Art. 42(1) to (8) and Art. 43. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 72(2) to (4): first day of application of each group. -/
def Provision.appliesFrom : Provision → Date
  | .early => entryIntoForce
  | .general => applicationDate
  | .thirdCountry => thirdCountryDate

/-- Art. 72: whether the provisions of group `p` apply on day `d`. -/
def applies (p : Provision) (d : Date) : Bool := decide (p.appliesFrom ≤ d)

/-- Art. 72(3): the early provisions apply from 20 December 2023. -/
theorem early_from : Provision.early.appliesFrom = ⟨2023, 12, 20⟩ := entryIntoForce_eq

/-- Art. 72: entry into force, general application and the third-country provisions in order. -/
theorem dates_ordered : entryIntoForce < applicationDate ∧ applicationDate < thirdCountryDate := by
  decide

/-- Art. 72: once a group of provisions applies, it keeps applying. -/
theorem applies_mono (p : Provision) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    (h1 : applies p d₁ = true) : applies p d₂ = true := by
  simp only [applies, decide_eq_true_eq] at *
  have a : p.appliesFrom.toDays ≤ d₁.toDays := h1
  have b : d₁.toDays ≤ d₂.toDays := h
  show p.appliesFrom.toDays ≤ d₂.toDays
  omega

/-! ## Use of proceeds (Arts. 4 to 6) -/

/-- Art. 2(2) and Art. 4(3): the kind of issuer. -/
inductive IssuerKind where
  /-- Any other issuer (companies, financial institutions, SSPEs). -/
  | corporate
  /-- Art. 2(2): an entity referred to in Art. 1(2)(b) of Regulation (EU) 2017/1129. -/
  | sovereign
  /-- Art. 4(3): a third-country State, a member of a federation, or a regional or municipal
      entity. -/
  | thirdCountryPublic
  deriving DecidableEq, Repr

/-- Art. 4(3): issuers that may also allocate proceeds to public expenditure. -/
def IssuerKind.isPublic : IssuerKind → Bool
  | .corporate => false
  | _ => true

/-- Art. 4(1)(a) to (e) and Art. 4(3): the categories of use of proceeds. -/
inductive Category where
  /-- Art. 4(1)(a): fixed assets that are not financial assets. -/
  | fixedAsset
  /-- Art. 4(1)(b): capital expenditure (point 1.1.2.2 of Annex I to Delegated Reg 2021/2178). -/
  | capex
  /-- Art. 4(1)(c): operating expenditure (point 1.1.3.2 of that Annex). -/
  | opex
  /-- Art. 4(1)(d): financial assets. -/
  | financialAsset
  /-- Art. 4(1)(e): assets and expenditure of households. -/
  | household
  /-- Art. 4(3): tax relief, subsidies, intermediate consumption, current transfers and other
      public expenditure. -/
  | publicExpenditure
  deriving DecidableEq, Repr

/-- Art. 7(1): capital or operating expenditure (the uses a CapEx plan may cover). -/
def Category.capexOrOpex : Category → Bool
  | .capex | .opex => true
  | _ => false

/-- Art. 5(1)(a) and (b): the grounds for the flexibility pocket. -/
inductive FlexGround where
  /-- Art. 5(1)(a): no technical screening criteria in force at issuance for the activity. -/
  | noCriteriaInForce
  /-- Art. 5(1)(b): international support (UNFCCC climate finance, official development
      assistance). -/
  | internationalSupport
  deriving DecidableEq, Repr

/-- Art. 4(1): one allocation of proceeds. -/
structure Item where
  /-- Art. 4(1) and (3): category of the use. -/
  category : Category
  /-- Amount allocated, in cents. -/
  amount : Nat
  /-- Art. 4(1): the economic activity financed, assessed under Art. 3 of Regulation 2020/852
      with the technical screening criteria required by Art. 8. -/
  activity : Activity
  /-- Art. 4(1)(c) and (d): day the operating expenditure was incurred or the financial asset
      created (ignored for other categories). -/
  date : Date
  /-- Art. 7(1): expenditure covered by a published CapEx plan for an activity that will meet
      the taxonomy requirements. -/
  capexPlan : Bool := false
  /-- Art. 5(1): the ground for the flexibility pocket, if any. -/
  flex : Option FlexGround := none

/-- Art. 4(1)(a) to (e) and Art. 4(3): whether the category and its date are admissible for an
    issuer of kind `kind` and a bond issued on `issuance`. -/
def categoryOk (kind : IssuerKind) (issuance : Date) (i : Item) : Bool :=
  match i.category with
  | .fixedAsset | .capex | .household => true
  | .opex => decide (issuance ≤ i.date.addMonths 36)
  | .financialAsset => decide (i.date ≤ issuance.addMonths 60)
  | .publicExpenditure => kind.isPublic

/-- Art. 4(1) and Art. 7(1): an allocation in accordance with the taxonomy requirements, or to
    capital or operating expenditure under a CapEx plan. -/
def alignedUse (kind : IssuerKind) (issuance : Date) (i : Item) : Bool :=
  categoryOk kind issuance i && (i.activity.aligned || (i.category.capexOrOpex && i.capexPlan))

/-- Art. 5(1): the taxonomy requirements "with the exception of the technical screening
    criteria" (Art. 3(a) to (c) of Regulation 2020/852). -/
def alignedExceptTSC (a : Activity) : Bool :=
  allObjectives.any a.contributes && allObjectives.all (fun o => !a.harms o) && a.minimumSafeguards

/-- Art. 5(1): full alignment is alignment except the criteria plus the criteria. -/
theorem aligned_eq (a : Activity) : a.aligned = (alignedExceptTSC a && a.screeningCriteria) := rfl

/-- Art. 5(1): every aligned activity would also qualify for the pocket. -/
theorem alignedExceptTSC_of_aligned (a : Activity) (h : a.aligned = true) :
    alignedExceptTSC a = true := by
  rw [aligned_eq, Bool.and_eq_true] at h
  exact h.1

/-- Art. 5(1): an allocation to the flexibility pocket. -/
def flexUse (kind : IssuerKind) (issuance : Date) (i : Item) : Bool :=
  categoryOk kind issuance i && i.flex.isSome && alignedExceptTSC i.activity

/-- A bond and the allocation of its proceeds (Arts. 4 to 8). -/
structure Bond where
  /-- Art. 4(3): the kind of issuer. -/
  kind : IssuerKind
  /-- Issuance date. -/
  issuance : Date
  /-- Maturity date. -/
  maturity : Date
  /-- Proceeds, in cents. -/
  proceeds : Nat
  /-- Art. 4(1), second subparagraph: issuance costs deducted (0 if the issuer does not deduct
      them). -/
  issuanceCosts : Nat := 0
  /-- Art. 4(1): the allocations made. -/
  items : List Item
  /-- Art. 7(2): the deadline of the CapEx plan, if one is published. -/
  capexPlanDeadline : Option Date := none

/-- Helper for Art. 4: the total of the allocations. -/
def sumAmounts (l : List Item) : Nat := (l.map (·.amount)).sum

/-- Art. 4(1), second subparagraph: the proceeds to be allocated. -/
def Bond.base (b : Bond) : Nat := b.proceeds - b.issuanceCosts

/-- Art. 4(1): the amount allocated in accordance with the taxonomy requirements. -/
def Bond.alignedAmount (b : Bond) : Nat :=
  sumAmounts (b.items.filter (alignedUse b.kind b.issuance))

/-- Art. 5(1): the rest, which must fit in the flexibility pocket. -/
def Bond.flexAmount (b : Bond) : Nat :=
  sumAmounts (b.items.filter (fun i => !alignedUse b.kind b.issuance i))

/-- Art. 4(1): the total allocated. -/
def Bond.allocated (b : Bond) : Nat := sumAmounts b.items

/-- Art. 7(1) and (2): a CapEx plan with a deadline before maturity whenever an allocation relies
    on one. -/
def Bond.planOk (b : Bond) : Bool :=
  if b.items.any (·.capexPlan) then
    match b.capexPlanDeadline with
    | some d => decide (d < b.maturity)
    | none => false
  else true

/-- Arts. 4(1), 5(1) and 7: full allocation of the proceeds under the gradual approach, each
    allocation aligned or in the flexibility pocket, the pocket at most 15 % of the proceeds,
    and a CapEx plan where needed. -/
def Bond.fullyAllocated (b : Bond) : Bool :=
  b.items.all (fun i => alignedUse b.kind b.issuance i || flexUse b.kind b.issuance i) &&
  b.allocated == b.base && decide (b.flexAmount * 100 ≤ 15 * b.base) && b.planOk

/-- Helper for Arts. 4 and 5: splitting a list of allocations by a test. -/
theorem sum_filter_add (l : List Item) (p : Item → Bool) :
    sumAmounts (l.filter p) + sumAmounts (l.filter (fun i => !p i)) = sumAmounts l := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    unfold sumAmounts at *
    cases hp : p x <;> simp [hp] <;> omega

/-- Arts. 4(1) and 5(1): a fully allocated European Green Bond has at least 85 % of its proceeds
    allocated in accordance with the taxonomy requirements. -/
theorem aligned_at_least_85 (b : Bond) (h : b.fullyAllocated = true) :
    85 * b.base ≤ 100 * b.alignedAmount := by
  simp only [Bond.fullyAllocated, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  obtain ⟨⟨⟨_, h1⟩, h2⟩, _⟩ := h
  have hs := sum_filter_add b.items (alignedUse b.kind b.issuance)
  simp only [Bond.alignedAmount, Bond.flexAmount, Bond.allocated] at *
  omega

/-- Art. 4(3): a corporate issuer cannot allocate proceeds to public expenditure. -/
theorem no_public_expenditure_for_corporates (iss : Date) (i : Item)
    (h : i.category = .publicExpenditure) : categoryOk .corporate iss i = false := by
  simp [categoryOk, h, IssuerKind.isPublic]

/-- Art. 4(2): portfolio approach, the portfolio assets must exceed the outstanding European
    Green Bonds. -/
def portfolioCovered (assetsValue outstanding : Nat) : Bool := decide (outstanding < assetsValue)

/-- Art. 4(2): equal values are not enough ("exceeds"). -/
theorem portfolio_equal_not_enough (v : Nat) : portfolioCovered v v = false := by
  simp [portfolioCovered]

/-- Art. 8(2): an asset may stay in the portfolio if its activity is aligned with criteria that
    applied at some point in the seven years before publication of the allocation report;
    `criteriaLastApplied` is the last day on which those criteria applied (the publication day
    if they still apply). -/
def portfolioAssetEligible (aligned : Bool) (criteriaLastApplied publication : Date) : Bool :=
  aligned && decide (publication ≤ criteriaLastApplied.addMonths 84)

/-- Art. 6(2)(b): the last use in a chain of financial assets. -/
def finalUseOk (kind : IssuerKind) : Category → Bool
  | .financialAsset => false
  | .publicExpenditure => kind.isPublic
  | _ => true

/-- Art. 6(2): proceeds of financial assets may pass through at most three subsequent financial
    assets, end in a use of Art. 4(1)(a), (b), (c) or (e) or Art. 4(3), and stay reviewable. -/
def chainOk (kind : IssuerKind) (subsequent : Nat) (finalUse : Category) (reviewable : Bool) :
    Bool :=
  decide (subsequent ≤ 3) && finalUseOk kind finalUse && reviewable

/-- Art. 6(2)(a): a fourth subsequent financial asset breaks the chain. -/
theorem chain_four_rejected (k : IssuerKind) (c : Category) (r : Bool) :
    chainOk k 4 c r = false := by
  simp [chainOk]

/-! ## CapEx plans and grandfathering (Arts. 7 and 8) -/

/-- Art. 7(1): a CapEx plan is required for capital or operating expenditure relating to
    activities that will (not yet) meet the taxonomy requirements. -/
def capexPlanRequired (c : Category) (willMeetLater : Bool) : Bool := c.capexOrOpex && willMeetLater

/-- Art. 7(3): day by which the external assessment of the CapEx plan must be obtained, 60 days
    after its deadline (Reg 1182/71). -/
def capexAssessmentDeadline (hol : List Date) (deadline : Date) : Nat :=
  periodEnd hol deadline (.days 60)

/-- Art. 7(3): the assessment deadline is at least 60 days after the plan deadline. -/
theorem capexAssessment_after (hol : List Date) (d : Date) :
    d.toDays + 60 ≤ capexAssessmentDeadline hol d :=
  days_le_periodEnd hol d 60

/-- Art. 8(1)(b): portions of the proceeds when technical screening criteria are amended after
    issuance. -/
inductive Portion where
  /-- Proceeds already allocated (and aligned): grandfathered. -/
  | allocated
  /-- Art. 8(1)(b)(i): proceeds not yet allocated. -/
  | unallocated
  /-- Art. 8(1)(b)(ii): proceeds under a CapEx plan that have not yet met the taxonomy
      requirements. -/
  | capexPlanPending
  deriving DecidableEq, Repr

/-- Art. 8(1)(a): portions kept on the criteria applicable at issuance. -/
def Portion.grandfathered : Portion → Bool
  | .allocated => true
  | _ => false

/-- Art. 8(1)(b): seven years after the date of application of the amended criteria. -/
def realignmentDeadline (hol : List Date) (amendedApply : Date) : Nat :=
  periodEnd hol amendedApply (.years 7)

/-- Art. 8(1)(b): whether, on day `d`, a portion must already meet the amended criteria. -/
def mustMeetAmended (hol : List Date) (p : Portion) (amendedApply d : Date) : Bool :=
  !p.grandfathered && decide (realignmentDeadline hol amendedApply < d.toDays)

/-- Art. 8(1)(a): allocated proceeds are never moved to the amended criteria. -/
theorem allocated_grandfathered (hol : List Date) (a d : Date) :
    mustMeetAmended hol .allocated a d = false := by
  simp [mustMeetAmended, Portion.grandfathered]

/-- Art. 8(1)(b): no realignment is required within seven years of the amended criteria. -/
theorem seven_years_grace (hol : List Date) (p : Portion) (a d : Date)
    (h : mustMeetAmended hol p a d = true) : (a.addMonths 84).toDays < d.toDays := by
  simp only [mustMeetAmended, Bool.and_eq_true, decide_eq_true_eq] at h
  have := lastDay_le_periodEnd hol a (.years 7)
  simp only [Period.lastDay, Nat.reduceMul] at this
  unfold realignmentDeadline at h
  omega

/-- Art. 8(1)(b): once realignment is due, it stays due. -/
theorem mustMeetAmended_mono (hol : List Date) (p : Portion) (a : Date) {d₁ d₂ : Date}
    (h : d₁ ≤ d₂) (h1 : mustMeetAmended hol p a d₁ = true) :
    mustMeetAmended hol p a d₂ = true := by
  simp only [mustMeetAmended, Bool.and_eq_true, decide_eq_true_eq] at *
  obtain ⟨h1a, h1b⟩ := h1
  have h' : d₁.toDays ≤ d₂.toDays := h
  exact ⟨h1a, by omega⟩

/-- Art. 8(3): the realignment plan must be published before the period of Art. 8(1)(b) expires. -/
def realignmentPlanInTime (hol : List Date) (amendedApply publication : Date) : Bool :=
  decide (publication.toDays ≤ realignmentDeadline hol amendedApply)

/-! ## Pre-issuance and reporting (Arts. 9 to 15a) -/

/-- Art. 10(1)(b): the opinion of the external reviewer. -/
inductive Opinion where
  | positive
  | negative
  deriving DecidableEq, Repr

/-- Art. 10(1): a completed factsheet and a pre-issuance review with a positive opinion. -/
def preIssuanceOk (factsheet : Bool) (review : Option Opinion) : Bool :=
  factsheet && review == some .positive

/-- Art. 9: a prospectus referring to the Regulation cannot be approved for a listed
    non-cooperative tax jurisdiction or high-risk country, or an issuer established there. -/
def prospectusApprovable (refersToEuGB listedJurisdiction : Bool) : Bool :=
  !(refersToEuGB && listedJurisdiction)

/-- Art. 14: the prospectus conditions. -/
structure Prospectus where
  /-- Art. 14(2): bond covered by Art. 1(2)(b) or (d) of Regulation (EU) 2017/1129. -/
  exempt : Bool
  /-- Art. 14(1): a prospectus published under Regulation 2017/1129. -/
  published : Bool
  /-- Art. 14(1)(a): designation used throughout. -/
  designatedThroughout : Bool
  /-- Art. 14(1)(b): statement in the use-of-proceeds section. -/
  statesCompliance : Bool
  /-- Art. 14(4): summary of the CapEx plan. -/
  capexSummary : Bool

/-- Art. 14(1), (2) and (4): the prospectus requirement. -/
def prospectusOk (hasCapexPlan : Bool) (p : Prospectus) : Bool :=
  p.exempt || (p.published && p.designatedThroughout && p.statesCompliance &&
    (!hasCapexPlan || p.capexSummary))

/-- Arts. 3, 10, 14, 15(1)(a) to (c), 17 and 72(2): conditions at issuance for the designation. -/
structure Issue where
  /-- The bond. -/
  bond : Bond
  /-- Art. 10(1)(a): completed factsheet (Annex I). -/
  factsheet : Bool
  /-- Art. 10(1)(b): pre-issuance review. -/
  preReview : Option Opinion
  /-- Art. 14: the prospectus. -/
  prospectus : Prospectus
  /-- Art. 15(1)(a) to (c): factsheet, review and prospectus link published before issuance. -/
  publishedBeforeIssuance : Bool
  /-- Art. 17: bond issued for the purpose of synthetic securitisation. -/
  synthetic : Bool := false

/-- Art. 3: the designation may be used at issuance only if the Title II conditions are met. -/
def mayUseDesignation (i : Issue) : Bool :=
  decide (applicationDate ≤ i.bond.issuance) && !i.synthetic &&
  preIssuanceOk i.factsheet i.preReview &&
  prospectusOk (i.bond.items.any (·.capexPlan)) i.prospectus && i.publishedBeforeIssuance

/-- Art. 10(1)(b) and Annex IV: a negative opinion bars the designation. -/
theorem negative_bars (i : Issue) (h : i.preReview = some .negative) :
    mayUseDesignation i = false := by
  simp [mayUseDesignation, preIssuanceOk, h]

/-- Art. 17: synthetic securitisation bars the designation. -/
theorem synthetic_bars (i : Issue) (h : i.synthetic = true) : mayUseDesignation i = false := by
  simp [mayUseDesignation, h]

/-- Art. 11(1), third subparagraph: last day of the calendar year of issuance. -/
def calendarYearEnd (d : Date) : Date := ⟨d.year, 12, 31⟩

/-- Art. 11(1), third subparagraph: a chosen end of the first period must be the end of the
    calendar or financial year of issuance, so on or after issuance and within twelve months. -/
def firstEndOk (issuance e : Date) : Bool :=
  decide (issuance ≤ e) && decide (e < issuance.addMonths 12)

/-- Art. 11(1): end of the `k`-th reporting period (`k = 0` the first), from the issuance date or
    from the chosen end of the first period. -/
def reportPeriodEnd (issuance : Date) (firstEnd : Option Date) (k : Nat) : Date :=
  match firstEnd with
  | none => issuance.addMonths (12 * (k + 1))
  | some e => e.addMonths (12 * k)

/-- Art. 11(1): an allocation report is due for period `k` until the period of full allocation
    and, where applicable, of completion of the CapEx plan. -/
def reportDue (k fullAllocationPeriod : Nat) (capexDonePeriod : Option Nat) : Bool :=
  decide (k ≤ max fullAllocationPeriod (capexDonePeriod.getD 0))

/-- Art. 11(7): day by which the report and any review are public, 270 days after the end of
    the period (Reg 1182/71). -/
def publicationDeadline (hol : List Date) (periodEnd' : Date) : Nat :=
  periodEnd hol periodEnd' (.days 270)

/-- Art. 11(7): latest day to hand the report to the external reviewer, leaving it 90 days. -/
def reviewerHandover (hol : List Date) (periodEnd' : Date) : Nat :=
  publicationDeadline hol periodEnd' - 90

/-- Art. 11(7): the reviewer keeps 90 days, and the issuer has at least 180 days to draft. -/
theorem handover_window (hol : List Date) (e : Date) :
    reviewerHandover hol e + 90 = publicationDeadline hol e ∧
      e.toDays + 180 ≤ reviewerHandover hol e := by
  have := days_le_periodEnd hol e 270
  unfold reviewerHandover publicationDeadline
  omega

/-- Art. 4(1) and (2): the gradual or the portfolio approach. -/
inductive Approach where
  | gradual
  | portfolio
  deriving DecidableEq, Repr

/-- Art. 11(4) to (6): facts about an allocation report. -/
structure Report where
  /-- Art. 11(4): the report drawn up after full allocation. -/
  afterFullAllocation : Bool
  /-- Art. 11(5): a report amended after a correction of the allocation. -/
  amended : Bool
  /-- Art. 11(6): any change in the portfolio or its allocation since the previous report. -/
  portfolioChanged : Bool

/-- Art. 11(4) to (6): whether a post-issuance review of the report is required. -/
def postReviewRequired (a : Approach) (r : Report) : Bool :=
  match a with
  | .gradual => r.afterFullAllocation || r.amended
  | .portfolio => r.portfolioChanged || r.amended

/-- Art. 11(6), second subparagraph: an unchanged portfolio report needs no review. -/
theorem unchanged_portfolio_no_review :
    postReviewRequired .portfolio ⟨true, false, false⟩ = false := rfl

/-- Art. 12(1): the impact report comes after full allocation and before maturity. -/
def impactReportOk (fullAllocation report maturity : Date) : Bool :=
  decide (fullAllocation ≤ report) && decide (report ≤ maturity)

/-- Art. 13: who reviews a sovereign European Green Bond after issuance. -/
structure PostReviewers where
  /-- Art. 13(1)(a): an external reviewer. -/
  external : Bool
  /-- Art. 13(1)(b): a State auditor as well. -/
  stateAuditor : Bool

/-- Arts. 11 and 13(1): an external reviewer is always needed. -/
def postReviewersOk (r : PostReviewers) : Bool := r.external

/-- Art. 13(2): the State auditor reviews the allocation (only for a sovereign with both
    reviewers); otherwise the external reviewer does. -/
def stateAuditorReviewsAllocation (kind : IssuerKind) (r : PostReviewers) : Bool :=
  kind == .sovereign && r.external && r.stateAuditor

/-- Art. 13(1)(b): a State auditor never takes the role for a corporate issuer. -/
theorem no_state_auditor_for_corporates (r : PostReviewers) :
    stateAuditorReviewsAllocation .corporate r = false := rfl

/-- Art. 15(1): documents stay on the website until at least 12 months after maturity. -/
def availableUntil (maturity : Date) : Date := maturity.addMonths 12

/-- Art. 15(5): day by which ESMA is notified, 30 days after publication (Reg 1182/71). -/
def esmaNotificationDeadline (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 30)

/-- Art. 15(2) and (3): the language of the factsheet, allocation and impact reports. With a
    prospectus, its language(s); otherwise a language customary in international finance or one
    accepted by the competent authority of each Member State of offer or admission. -/
def languageOk (withProspectus inProspectusLanguage international acceptedEverywhere : Bool) :
    Bool :=
  if withProspectus then inProspectusLanguage else international || acceptedEverywhere

/-! ## Securitisation bonds (Arts. 16 to 19) -/

/-- Art. 16(3)(a): an originator's pro rata share of the proceeds, by its share in the pool. -/
def proRata (amount exposure pool : Nat) : Nat := if pool = 0 then 0 else amount * exposure / pool

/-- Art. 16(3)(a): a share never exceeds the whole. -/
theorem proRata_le (amount e pool : Nat) (h : e ≤ pool) : proRata amount e pool ≤ amount := by
  unfold proRata
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    have := Nat.mul_le_mul_left amount h
    rw [Nat.mul_comm pool amount]
    exact this

/-- Art. 18: kinds of securitised exposures. -/
inductive Exposure where
  /-- Art. 18(1): exploration, mining, extraction, production, processing, storage, refining,
      distribution, transport or trade of fossil fuels. -/
  | fossilChain
  /-- Art. 18(2): electricity, co-generation or heat/cool from fossil fuels. -/
  | fossilPower
  /-- Any other exposure. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18(1) and (2): whether an exposure may be in the pool; fossil power only if it meets the
    DNSH criteria of Delegated Regulation 2021/2139. -/
def exposureAllowed (e : Exposure) (dnsh : Bool) : Bool :=
  match e with
  | .fossilChain => false
  | .fossilPower => dnsh
  | .other => true

/-- Art. 18(1): fossil fuel exposures are excluded whatever their DNSH status. -/
theorem fossil_chain_excluded (d : Bool) : exposureAllowed .fossilChain d = false := rfl

/-- Arts. 16(1)(a), 16(2), 44(1) and (2): who carries a duty for a securitisation bond. -/
inductive Duty where
  /-- Arts. 4 to 8, 10 to 13: use of proceeds and reports. -/
  | proceedsAndReports
  /-- Art. 14(1): the prospectus. -/
  | prospectus
  deriving DecidableEq, Repr

/-- Art. 16(1)(a) and (2): for a securitisation bond, `true` when the originator (rather than
    the SSPE) bears the duty. -/
def originatorBears : Duty → Bool
  | .proceedsAndReports => true
  | .prospectus => false

/-! ## Voluntary disclosures (Arts. 20 and 21) -/

/-- Art. 2(5) and (6): the bonds that may use the optional templates. -/
inductive VoluntaryKind where
  /-- Art. 2(5): a bond marketed as environmentally sustainable. -/
  | marketedGreen
  /-- Art. 2(6): a sustainability-linked bond. -/
  | sustainabilityLinked
  deriving DecidableEq, Repr

/-- Arts. 20(2) to (4) and 21(2) and (3): elements of the templates. -/
inductive Element where
  /-- Art. 20(2): whether an external reviewer will be used. -/
  | externalReviewerIntent
  /-- Art. 20(2): the common template for periodic disclosures. -/
  | periodicTemplate
  /-- Arts. 20(3)(a), 20(4)(b), 21(2)(a), 21(3)(b): contribution to transition plans. -/
  | transitionPlan
  /-- Arts. 20(3)(b), 20(4)(c), 21(2)(b), 21(3)(c): link to taxonomy-aligned turnover, CapEx and
      OpEx. -/
  | taxonomyKPIs
  /-- Arts. 20(3)(c) and 21(2)(c): minimum proportion of proceeds for sustainable activities. -/
  | minimumProportion
  /-- Arts. 20(4)(a) and 21(3)(a): rationale, ambition, materiality and method of the KPIs. -/
  | kpiRationale
  /-- Arts. 20(4)(d) and 21(3)(d): bond structure and coupon adjustment mechanism. -/
  | bondStructure
  deriving DecidableEq, Repr

/-- Art. 20(2) to (4): minimum elements of the pre-issuance templates. -/
def preIssuanceElements : VoluntaryKind → List Element
  | .marketedGreen =>
    [.externalReviewerIntent, .periodicTemplate, .transitionPlan, .taxonomyKPIs, .minimumProportion]
  | .sustainabilityLinked =>
    [.externalReviewerIntent, .periodicTemplate, .kpiRationale, .transitionPlan, .taxonomyKPIs,
      .bondStructure]

/-- Art. 21(2) and (3): minimum elements of the periodic templates. -/
def periodicElements : VoluntaryKind → List Element
  | .marketedGreen => [.transitionPlan, .taxonomyKPIs, .minimumProportion]
  | .sustainabilityLinked => [.kpiRationale, .transitionPlan, .taxonomyKPIs, .bondStructure]

/-- Arts. 20(3) and 21(2): only bonds marketed as sustainable report a minimum proportion. -/
theorem minimumProportion_only_green :
    Element.minimumProportion ∉ periodicElements .sustainabilityLinked := by decide

/-- Art. 20(1) and Art. 21(4): Commission guidelines and delegated act due by 21 December 2024. -/
def templatesDue : Date := ⟨2024, 12, 21⟩

/-- Art. 21(1), second subparagraph: an issuer using the periodic templates is supervised under
    Art. 44 until maturity. -/
def supervisedUnder44 (usesTemplates : Bool) (d maturity : Date) : Bool :=
  usesTemplates && decide (d ≤ maturity)

/-! ## External reviewers (Arts. 22 to 43, 69 and 70) -/

/-- Arts. 22, 69 and 70: the title an external reviewer needs on day `d`. -/
inductive ReviewerTitle where
  /-- Before 21 December 2024 (Art. 72(2)). -/
  | notYet
  /-- Arts. 69(1) and 70(1): notification to ESMA with the Art. 23(1) information. -/
  | notification
  /-- Arts. 22(1) and 69(3): registration under Art. 23 (third-country reviewers: Art. 39, 42
      or 43). -/
  | registration
  deriving DecidableEq, Repr

/-- Arts. 69 and 70: the regime on day `d`. -/
def reviewerTitle (d : Date) : ReviewerTitle :=
  if d < applicationDate then .notYet
  else if d ≤ thirdCountryDate then .notification
  else .registration

/-- Arts. 22, 69 and 70: the status of a reviewer. -/
structure Reviewer where
  /-- Art. 70: a third-country external reviewer. -/
  thirdCountry : Bool
  /-- Arts. 69(1) and 70(1): ESMA notified with the Art. 23(1) information. -/
  notified : Bool
  /-- Art. 70(2)(b): a legal representative established in the Union. -/
  legalRepresentative : Bool
  /-- Art. 23 registration (third-country: Art. 39 registration, Art. 42 recognition or Art. 43
      endorsement). -/
  registered : Bool

/-- Arts. 22(1), 69 and 70: whether the reviewer may provide reviews on day `d`. -/
def mayReview (r : Reviewer) (d : Date) : Bool :=
  match reviewerTitle d with
  | .notYet => false
  | .notification => r.notified
  | .registration => r.registered

/-- Art. 70(2)(b): the transitional duty of third-country reviewers to have a Union legal
    representative. -/
def transitionalRepresentativeOk (r : Reviewer) : Bool := !r.thirdCountry || r.legalRepresentative

/-- Art. 69(3): after 21 June 2026 registration is enough and necessary. -/
theorem registration_after (r : Reviewer) (d : Date) (h : thirdCountryDate < d) :
    mayReview r d = r.registered := by
  have hd : applicationDate.toDays < thirdCountryDate.toDays := by decide
  have h' : thirdCountryDate.toDays < d.toDays := h
  have h1 : ¬ d < applicationDate := by
    intro c; have c' : d.toDays < applicationDate.toDays := c; omega
  have h2 : ¬ d ≤ thirdCountryDate := by
    intro c; have c' : d.toDays ≤ thirdCountryDate.toDays := c; omega
  simp [mayReview, reviewerTitle, h1, h2]

/-- Art. 23(2): the registration conditions. -/
structure Applicant where
  /-- Art. 23(2)(a)(i): good repute of management and board. -/
  repute : Bool
  /-- Art. 23(2)(a)(ii) and (iii): skills and professional qualifications. -/
  skills : Bool
  /-- Art. 23(2)(a)(iv): relevant experience. -/
  experience : Bool
  /-- Art. 23(2)(b): sufficient analysts and staff. -/
  staff : Bool
  /-- Art. 23(2)(c): appropriate and effective internal arrangements for Title IV, Chapter 2. -/
  arrangements : Bool

/-- Art. 23(2): ESMA registers only where every condition is met (and Art. 22(2): at all times). -/
def Applicant.registrable (a : Applicant) : Bool :=
  a.repute && a.skills && a.experience && a.staff && a.arrangements

/-- Arts. 23, 39, 42 and 43: the ESMA procedures. -/
inductive Procedure where
  /-- Art. 23: registration of a Union external reviewer. -/
  | registration
  /-- Art. 39: registration of a third-country reviewer after an equivalence decision. -/
  | thirdCountryRegistration
  /-- Art. 42: recognition of a third-country reviewer. -/
  | recognition
  /-- Art. 43: endorsement of third-country services. -/
  | endorsement
  deriving DecidableEq, Repr

/-- Arts. 23(3), 39(6), 42(5), 43(3): working days for the completeness check. -/
def Procedure.completenessDays : Procedure → Nat
  | .recognition => 30
  | _ => 20

/-- Arts. 23(4), 39(7), 42(6): the 15 working days extension where activities will be
    outsourced; Art. 43(3) has none. -/
def Procedure.extensionAvailable : Procedure → Bool
  | .endorsement => false
  | _ => true

/-- Arts. 23(3), 39(6), 42(5), 43(3): last day of the completeness check. -/
def completenessDeadline (hol : List Date) (p : Procedure) (received : Date) : Nat :=
  addWorkingDays hol received.toDays p.completenessDays

/-- Arts. 23(4), 39(7), 42(6), 43(3): last day of the decision, 45 working days after a complete
    application, plus 15 where outsourcing is intended. -/
def decisionDeadline (hol : List Date) (p : Procedure) (complete : Date) (outsourcing : Bool) :
    Nat :=
  addWorkingDays hol complete.toDays (45 + if outsourcing && p.extensionAvailable then 15 else 0)

/-- Arts. 23(5), 39(8), 42(7), 43(3): the decision takes effect on the fifth working day after
    adoption. -/
def takesEffect (hol : List Date) (adoption : Date) : Nat := addWorkingDays hol adoption.toDays 5

/-- Arts. 23(4), 39(7), 42(6): outsourcing never shortens the decision period. -/
theorem outsourcing_longer (hol : List Date) (p : Procedure) (c : Date) :
    decisionDeadline hol p c false ≤ decisionDeadline hol p c true := by
  unfold decisionDeadline
  apply addWorkingDays_mono
  cases p <;> simp [Procedure.extensionAvailable]

/-- Art. 42(5): recognition has a longer completeness check than registration (Art. 23(3)). -/
theorem recognition_check_longer (hol : List Date) (r : Date) :
    completenessDeadline hol .registration r ≤ completenessDeadline hol .recognition r :=
  addWorkingDays_mono hol _ (by decide)

/-- Art. 24(1): last day for ESMA to object to a notified material change. -/
def objectionDeadline (hol : List Date) (notified : Date) : Nat :=
  addWorkingDays hol notified.toDays 45

/-- Art. 24(1): a change cannot be implemented if ESMA objects within 45 working days. -/
def changeBlocked (hol : List Date) (notified : Date) (objection : Option Date) : Bool :=
  match objection with
  | some o => decide (o.toDays ≤ objectionDeadline hol notified)
  | none => false

/-- Art. 33(2): outsourcing must not cover all assessment activities or the compliance
    function. -/
def outsourcingOk (allAssessment compliance : Bool) : Bool := !allAssessment && !compliance

/-- Art. 34(2) and (3): records kept until at least five years after maturity, five more years
    after a withdrawal of registration under Art. 59(1). -/
def recordsKeptUntil (maturity : Date) (withdrawn : Bool) : Date :=
  maturity.addMonths (if withdrawn then 120 else 60)

/-- Art. 35(1)(b): a shareholder with at least 10 % of capital or voting rights (basis points). -/
def significantShareholder (capitalBp votingBp : Nat) : Bool :=
  decide (1000 ≤ capitalBp) || decide (1000 ≤ votingBp)

/-- Art. 35(2), second subparagraph, and Art. 35(3): no review with an actual conflict that
    cannot be eliminated or managed, nor with fees depending on the result. -/
def mayIssueReview (actualConflict manageable contingentFee : Bool) : Bool :=
  (!actualConflict || manageable) && !contingentFee

/-- Art. 38(2): reviews stay on the reviewer's website until at least maturity. -/
def reviewAvailableUntil (maturity : Date) : Date := maturity

/-- Arts. 15(1) and 38(2): the issuer keeps documents online longer than the reviewer. -/
theorem issuer_longer_than_reviewer (m : Date) (hm : m.Valid) :
    reviewAvailableUntil m ≤ availableUntil m :=
  Date.toDays_le_addMonths hm 12

/-- Art. 41(2)(b): earliest withdrawal of a third-country reviewer's registration, 30 days after
    informing the third-country authority. -/
def earliestThirdCountryWithdrawal (informed : Date) : Date := informed.addDays 30

/-! ## Supervision and penalties (Arts. 44, 45, 49, 59 to 61) -/

/-- Art. 44: who supervises the issuer's obligations. -/
inductive Supervisor where
  /-- Art. 44(1): the competent authority designated under Art. 31 of Regulation 2017/1129. -/
  | prospectusAuthority
  /-- Art. 44(2): the authority designated under Art. 29(5) of Regulation 2017/2402. -/
  | securitisationAuthority
  /-- Art. 44(3): bonds of Art. 1(2)(b) and (d) of Regulation 2017/1129 are not supervised. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 44: the supervisor of an issuer or originator. -/
def supervisor (exempt originator : Bool) : Supervisor :=
  if exempt then .none else if originator then .securitisationAuthority else .prospectusAuthority

/-- Art. 45(1)(h) and (j): suspension for at most 10 consecutive working days. -/
def maxSuspensionWorkingDays : Nat := 10

/-- Art. 45(1)(h): last day of a suspension starting on day `start` (counting `start` as day 0). -/
def suspensionEnd (hol : List Date) (start : Date) : Nat :=
  addWorkingDays hol start.toDays maxSuspensionWorkingDays

/-- Art. 45(1)(m) and Art. 49(4)(c): prohibition of issuing for at most one year (months). -/
def maxIssuingBanMonths : Nat := 12

/-- Art. 45(1)(n): the authority may state non-compliance with Art. 3 three months after the
    Art. 45(1)(l) requirement. -/
def designationStatementFrom (requirement : Date) : Date := requirement.addMonths 3

/-- Art. 49(4)(d) to (f): whether a national maximum fine meets the minimum levels. For a legal
    person, EUR 500 000 or 0,5 % of turnover (see Assumptions); for a natural person,
    EUR 50 000; in both cases at least twice the profits or losses avoided where determinable. -/
def nationalMaxOk (legalPerson : Bool) (nationalMax turnover : Nat) (gain : Option Nat) : Bool :=
  (if legalPerson then decide (eur 500000 ≤ nationalMax) || decide (turnover * 50 / 10000 ≤ nationalMax)
   else decide (eur 50000 ≤ nationalMax)) &&
  (match gain with
   | some g => decide (2 * g ≤ nationalMax)
   | none => true)

/-- Art. 59(2)(a): ESMA withdraws a registration not used within 36 months. -/
def unusedRegistration (granted d : Date) (used : Bool) : Bool :=
  !used && decide (granted.addMonths 36 < d)

/-- Art. 59(4): public disclosure of an ESMA measure within 10 working days of the decision. -/
def disclosureDeadline (hol : List Date) (decision : Date) : Nat :=
  addWorkingDays hol decision.toDays 10

/-- Art. 60(2): minimum ESMA fine, EUR 20 000. -/
def fineMin : Nat := eur 20000

/-- Art. 60(2): maximum ESMA fine, EUR 200 000. -/
def fineMax : Nat := eur 200000

/-- Art. 60(2) and (3): the fine, `proposed` brought within EUR 20 000 to 200 000, then raised to
    at least the financial benefit. -/
def fine (proposed benefit : Nat) : Nat := max (min (max proposed fineMin) fineMax) benefit

/-- Art. 60(2): never below EUR 20 000. -/
theorem fineMin_le (p b : Nat) : fineMin ≤ fine p b := by
  unfold fine fineMin fineMax eur
  omega

/-- Art. 60(3): never below the financial benefit. -/
theorem benefit_le_fine (p b : Nat) : b ≤ fine p b := Nat.le_max_right _ _

/-- Art. 60(2): within the cap unless the benefit exceeds it. -/
theorem fine_le_max (p b : Nat) (h : b ≤ fineMax) : fine p b ≤ fineMax := by
  unfold fine at *
  unfold fineMax fineMin eur at *
  omega

/-- Art. 60(3): the benefit rule can take the fine above EUR 200 000 (counterexample to a general
    cap). -/
theorem benefit_above_cap : fineMax < fine 0 (eur 500000) := by decide

/-- Art. 60(4): a combination of infringements gives one fine, the highest applicable. -/
def singleFine (fines : List Nat) : Nat := fines.foldr max 0

/-- Art. 60(4): the single fine is at least each applicable fine. -/
theorem le_singleFine {x : Nat} {l : List Nat} (h : x ∈ l) : x ≤ singleFine l := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    show x ≤ max y (singleFine ys)
    rcases List.mem_cons.mp h with h' | h'
    · subst h'; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h') (Nat.le_max_right _ _)

/-- Art. 61(3): daily periodic penalty, 3 % of average daily turnover, or 2 % of average daily
    income for a natural person. -/
def dailyPenalty (natural : Bool) (avgDaily : Nat) : Nat :=
  if natural then avgDaily * 2 / 100 else avgDaily * 3 / 100

/-- Art. 61(4): last day on which periodic penalty payments may run, six months after
    notification of the decision. -/
def penaltyEnd (notification : Date) : Date := notification.addMonths 6

/-- Art. 61(2) to (4): total periodic penalty for `days` days of delay, capped at the six-month
    period. -/
def totalPenalty (natural : Bool) (avgDaily : Nat) (notification start stop : Date) : Nat :=
  let last := min stop.toDays (penaltyEnd notification).toDays
  dailyPenalty natural avgDaily * (last - start.toDays)

/-- Art. 61(3): the rate for natural persons is lower than for legal persons on the same base. -/
theorem natural_rate_lower (x : Nat) : dailyPenalty true x ≤ dailyPenalty false x := by
  show x * 2 / 100 ≤ x * 3 / 100
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x (by decide))

end EuLaw.Finance.GreenBonds
