import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1008/2008: common rules for the operation of air services

Source: Regulation (EC) No 1008/2008 of the European Parliament and of the Council of
24 September 2008 on common rules for the operation of air services in the Community (Recast),
OJ L 293, 31.10.2008, p. 3, ELI <http://data.europa.eu/eli/reg/2008/1008/oj>, CELEX 32008R1008.

Version used: the CELLAR consolidated version 02008R1008-20201218, retrieved on
11 December 2026, which incorporates Regulation (EU) 2018/1139 (M1, AOC in Art. 4(b), Arts. 6
and 12(1)), Regulation (EU) 2019/2 (M2, wet-lease agreements in Art. 13(3)(b)),
Regulation (EU) 2020/696 (M3, COVID-19 temporary rules: Arts. 9(1a) to 9(1d), 21a, 24a, 25a,
25b), and Commission Delegated Regulations (EU) 2020/2114 (M4, Art. 24a(2)) and 2020/2115 (M5,
Art. 9(1a)). It is the latest consolidated version listed on CELLAR, and a CELLAR SPARQL query of
11 December 2026 for acts amending 32008R1008 returns exactly these five acts (plus three
corrigenda), so no later amendment is missing. The delegated power of Arts. 9(1b), 21a(4) and
24a(3) ran for one year from 28 May 2020 (Art. 25a(2)), so the COVID-19 windows can no longer be
extended; they are modelled as spent, dated rules.

The air carrier notion of Reg. 261/2004 (`EuLaw.AirPassenger.Flight.euCarrier`) is the
"Community air carrier" of Art. 2(11) of this Regulation: an undertaking holding a valid
operating licence granted under Chapter II. This module does not import the passenger modules.

## Modelled

* Art. 3: the licence requirement and the Art. 3(3) exemptions.
* Art. 4: the conditions for granting a licence, with ownership by Member States or their
  nationals of more than 50 % and effective control (Art. 4(f)).
* Art. 5: financial conditions for first-time applicants: obligations for 24 months, fixed and
  operational costs for three months without income, a business plan for three years, the
  small-aircraft regime (EUR 100 000 net capital) and the authority's option for scheduled
  services or turnover above EUR 3 million.
* Art. 7(3): documents of good repute no older than three months. Art. 11: mail insurance.
* Art. 8: review after two years, resubmission after six months without operations, audited
  accounts within six months, notification of a 10 % shareholding change within 14 days, the
  decision on a revised business plan within three months, the small-carrier exemption.
* Art. 9: suspension and revocation (mandatory for Art. 9(1), (4) and (5), discretionary for
  Art. 9(3) and (6)), the temporary licence of at most 12 months, the COVID-19 deferral of
  Art. 9(1a), the three-month review of Art. 9(2) and the one-month delay of Art. 9(3).
* Art. 10(1): decision within three months.
* Art. 13: wet lease of aircraft registered in a third country: safety equivalence and one of
  the three grounds; exceptional needs give seven months renewable once; the M2 carve-out for
  international wet-lease agreements; refusal for lack of reciprocity.
* Art. 15: entitlement to operate intra-Community services and its loss under Art. 15(3).
* Arts. 16 to 18: imposition of a public service obligation, notice in the national journal
  below 10 000 passengers, entry into force not before the notice, exclusive access for four
  years (five for outermost regions), expiry after 12 months without service, the emergency
  carrier for at most seven months, not renewable; tender deadline of two months, publication
  six months before a restricted concession, the compensation cap, the one-month and two-month
  document requests and the six-month Commission decision.
* Art. 19(2): conditions for traffic distribution (90 minutes). Art. 20: environmental measures
  of at most three years, notified three months ahead. Art. 21: emergency measures of 14 days
  and prolongations of 14 days with Commission agreement. Art. 21a: the COVID-19 window.
* Art. 22: pricing freedom (C-487/12, C-290/16). Art. 23: the final price, itemisation
  (C-290/16), display at every showing (C-573/13), opt-in for optional supplements (C-487/12).
* Art. 24a: COVID-19 groundhandling derogations. Art. 25a(2): end of the delegation.
  Art. 27: repeal. Art. 28: entry into force.

Not modelled: definitions beyond those used (Art. 2), AOC cooperation (Art. 6), registration
(Art. 12), right to be heard (Art. 14), code share rules (Art. 15(4) and (5)), the qualitative
PSO assessment criteria (Art. 16(3)), selection among tenders (Art. 17(7)), penalties (Art. 24),
committee and urgency procedure (Arts. 25, 25b), cooperation (Art. 26), Annex I.

## Units

Amounts in euro cents, ownership in basis points (10 000 = 100 %), durations in whole months
or days, masses in kilograms.

## Assumptions

1. Art. 5(3): "less than 10 tonnes MTOM and/or less than 20 seats" is read disjunctively: an
   aircraft is small if either limit is met (`Aircraft.small`). The conjunctive reading is
   `Aircraft.smallBoth`; it is stricter (`smallBoth_imp_small`) and the tests show a 9 t
   aircraft with 30 seats on which the readings differ. The small regime applies when every
   aircraft of the intended fleet is small.
2. Art. 5(1)(a): "meet at any time its actual and potential obligations ... for 24 months" is
   read as a projected month-end cash position that is never negative over the first 24 months
   of the business plan. Art. 5(1)(b): the resources available without operating income cover
   the fixed and operational costs of the first three months.
3. Art. 5(3): an undertaking in the small regime that does not show EUR 100 000 of net capital
   qualifies only if the authority requires the information and the Art. 5(1) tests are met.
4. Art. 9(1a): the decision not to suspend is taken on an assessment carried out between
   1 March 2020 and 31 December 2021 (M5 dates); the window is closed today.
5. Art. 13(3)(b)(i): the approval periods are listed as the initial approval followed by its
   renewals; "renewed once" allows at most two periods. Seasonal leases (point (ii)) have no
   renewal limit; operational difficulties (point (iii)) are capped per period by the duration
   strictly necessary, an input.
6. Art. 16(11): "no scheduled air service ... during a period of 12 months" is met when 12 full
   months have passed without a service.
7. Art. 17(8): net costs are costs minus the revenue kept by the carrier; the cap is net costs
   plus a reasonable profit, which may be negative if revenue exceeds costs.
8. Art. 21(1): the first action is limited to 14 days, since prolongation is required where the
   problems "continue to exist for more than 14 days". There is no overall cap: each
   prolongation is of up to 14 days with the Commission's agreement (`emergency_no_overall_cap`).
9. Art. 23(1): the final price includes the fare and every tax, charge, surcharge or fee that is
   both unavoidable and foreseeable at the time of publication; the rule applies to services
   from an airport in a Member State.
10. Art. 25a(2): the one-year delegation from 28 May 2020 ends on 28 May 2021.
11. Deadlines (Arts. 8(4) to (6), 9(2), 9(3), 10(1), 17(10), 18, 19(3), 20(2)) are computed with
    Regulation (EEC, Euratom) No 1182/71 (`Reg1182_71.periodEndDate`): the day of the event does
    not count and a period ending on a Saturday, Sunday or listed public holiday ends on the next
    working day; the holidays are a parameter. Minimum intervals and backward periods (Arts. 7(3),
    8(2)(a), 8(3), 17(4), 20(1) and (2), 24a, 25a(2)) are plain calendar months
    (`Date.addMonths`), since Art. 3(4) of 1182/71 extends only periods expiring on a
    non-working day.
-/

namespace EuLaw.Aviation.AirServices

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the licence requirement -/

/-- Art. 3(3): categories of air services, as far as the licence requirement goes. -/
inductive ServiceCategory where
  /-- Any other air service. -/
  | ordinary
  /-- Art. 3(3)(a): non-power-driven or ultralight power-driven aircraft. -/
  | nonPowerOrUltralight
  /-- Art. 3(3)(b): local flights. -/
  | localFlight
  deriving DecidableEq, Repr

/-- Art. 3(1) and (3): an undertaking established in the Community that carries passengers,
    mail or cargo for remuneration or hire needs an operating licence, except for the
    categories of Art. 3(3). -/
def licenceRequired (establishedInEU remunerated : Bool) (c : ServiceCategory) : Bool :=
  establishedInEU && remunerated && c == .ordinary

/-! ## Art. 5: financial conditions -/

/-- Art. 5(3): an aircraft by maximum take-off mass (kg) and seats. -/
structure Aircraft where
  mtomKg : Nat
  seats : Nat
  deriving Repr, DecidableEq

/-- Art. 5(3): "less than 10 tonnes MTOM and/or less than 20 seats", disjunctive reading
    (Assumption 1). -/
def Aircraft.small (a : Aircraft) : Bool := a.mtomKg < 10000 || a.seats < 20

/-- Art. 5(3): the conjunctive reading of the size threshold (Assumption 1). -/
def Aircraft.smallBoth (a : Aircraft) : Bool := a.mtomKg < 10000 && a.seats < 20

/-- Art. 5(3): the conjunctive reading implies the disjunctive one. -/
theorem smallBoth_imp_small (a : Aircraft) (h : a.smallBoth = true) : a.small = true := by
  simp only [Aircraft.smallBoth, Aircraft.small, Bool.and_eq_true, Bool.or_eq_true] at *
  exact Or.inl h.1

/-- Art. 5: the financial file of a first-time applicant. -/
structure FinancialCase where
  /-- Art. 5(3): the aircraft the licence is intended to cover. -/
  fleet : List Aircraft
  /-- Art. 5(3), second subparagraph: the undertaking intends to operate scheduled services. -/
  scheduled : Bool
  /-- Art. 5(3), second subparagraph: annual turnover. -/
  turnover : Nat
  /-- Art. 5(3): net capital. -/
  netCapital : Nat
  /-- Art. 5(1)(a): projected month-end cash position from the start of operations, under
      realistic assumptions (Assumption 2). -/
  cashPlan : List Int
  /-- Art. 5(1)(b): fixed and operational costs of the first three months. -/
  threeMonthCosts : Nat
  /-- Art. 5(1)(b): resources available for them without income from operations. -/
  resourcesWithoutIncome : Nat
  /-- Art. 5(2): years covered by the business plan. -/
  businessPlanYears : Nat
  /-- Art. 5(3): the authority requires the information for the Art. 5(1) assessment. -/
  infoRequired : Bool
  /-- Art. 5(3), second subparagraph: the authority chooses to apply Art. 5(1) and (2). -/
  authorityAppliesFullTest : Bool
  deriving Repr

/-- Art. 5(1)(a): obligations met at any time during the first 24 months. -/
def FinancialCase.meets24Months (c : FinancialCase) : Bool :=
  decide (24 ≤ c.cashPlan.length) && (c.cashPlan.take 24).all (fun x => decide (0 ≤ x))

/-- Art. 5(1)(b): three months of fixed and operational costs without income. -/
def FinancialCase.meets3Months (c : FinancialCase) : Bool :=
  decide (c.threeMonthCosts ≤ c.resourcesWithoutIncome)

/-- Art. 5(1) and (2): the full test, with a business plan for at least three years. -/
def FinancialCase.fullTest (c : FinancialCase) : Bool :=
  c.meets24Months && c.meets3Months && decide (3 ≤ c.businessPlanYears)

/-- Art. 5(3): every aircraft of the intended fleet is below the size threshold. -/
def FinancialCase.smallOperations (c : FinancialCase) : Bool := c.fleet.all Aircraft.small

/-- Art. 5(3), second subparagraph: the authority may apply Art. 5(1) and (2) to a small
    operator that intends scheduled services or whose turnover exceeds EUR 3 million. -/
def FinancialCase.authorityMayApplyFullTest (c : FinancialCase) : Bool :=
  c.scheduled || decide (300000000 < c.turnover)

/-- Art. 5(3): net capital of at least EUR 100 000. -/
def netCapitalFloor : Nat := 10000000

/-- Art. 5(3): the small regime applies (small fleet and the authority has not validly opted
    for the full test). -/
def FinancialCase.smallRegime (c : FinancialCase) : Bool :=
  c.smallOperations && !(c.authorityAppliesFullTest && c.authorityMayApplyFullTest)

/-- Art. 5: the financial conditions of Art. 4(g) (Assumption 3 for the small regime). -/
def FinancialCase.meetsConditions (c : FinancialCase) : Bool :=
  if c.smallRegime then
    decide (netCapitalFloor ≤ c.netCapital) || (c.infoRequired && c.meets24Months && c.meets3Months)
  else c.fullTest

/-- Art. 5(1) and (3): outside the small regime the full test decides. -/
theorem meetsConditions_large (c : FinancialCase) (h : c.smallRegime = false) :
    c.meetsConditions = c.fullTest := by
  simp [FinancialCase.meetsConditions, h]

/-- Art. 5(3): the authority cannot opt for the full test for an unscheduled small operator
    with turnover of at most EUR 3 million. -/
theorem smallRegime_of_low_turnover (c : FinancialCase) (hs : c.smallOperations = true)
    (hsch : c.scheduled = false) (ht : c.turnover ≤ 300000000) : c.smallRegime = true := by
  have : c.authorityMayApplyFullTest = false := by
    simp only [FinancialCase.authorityMayApplyFullTest, hsch, Bool.false_or, decide_eq_false_iff_not]
    omega
  simp [FinancialCase.smallRegime, hs, this]

/-! ## Art. 4: conditions for granting an operating licence -/

/-- Art. 4: an applicant for an operating licence in a given Member State. -/
structure Applicant where
  /-- Art. 4(a): principal place of business (Art. 2(26)) in that Member State. -/
  principalPlaceInState : Bool
  /-- Art. 4(b): a valid AOC under Regulation (EU) 2018/1139. -/
  validAOC : Bool
  /-- Art. 4(c): aircraft at its disposal through ownership or dry lease. -/
  aircraftOwnedOrDryLeased : Bool
  /-- Art. 4(d): main occupation is operating air services. -/
  mainOccupationAirServices : Bool
  /-- Art. 4(e): company structure allows the authority to apply Chapter II. -/
  structureAllowsOversight : Bool
  /-- Art. 4(f): share owned by Member States and/or their nationals. -/
  euOwnership : Nat
  /-- Art. 4(f): effective control by Member States and/or their nationals. -/
  euEffectiveControl : Bool
  /-- Art. 4(f): an agreement with a third country to which the Union is party provides
      otherwise. -/
  thirdCountryAgreement : Bool
  /-- Art. 4(g): the financial file. -/
  financial : FinancialCase
  /-- Art. 4(h): insurance under Regulation (EC) No 785/2004. -/
  insured785 : Bool
  /-- Art. 11: insurance covering liability for accidents with respect to mail. -/
  insuredMail : Bool
  /-- Art. 4(i) and Art. 7: good repute. -/
  goodRepute : Bool
  deriving Repr

/-- Art. 4(f): more than 50 % owned and effectively controlled by Member States and/or their
    nationals, unless a third-country agreement provides otherwise. -/
def Applicant.ownershipAndControl (a : Applicant) : Bool :=
  (decide (5000 < a.euOwnership) && a.euEffectiveControl) || a.thirdCountryAgreement

/-- Art. 4(h) and Art. 11: insurance requirements. -/
def Applicant.insurance (a : Applicant) : Bool := a.insured785 && a.insuredMail

/-- Art. 4 and Art. 3(1), second subparagraph: an undertaking meeting all the conditions is
    entitled to an operating licence. -/
def Applicant.entitled (a : Applicant) : Bool :=
  a.principalPlaceInState && a.validAOC && a.aircraftOwnedOrDryLeased &&
  a.mainOccupationAirServices && a.structureAllowsOversight && a.ownershipAndControl &&
  a.financial.meetsConditions && a.insurance && a.goodRepute

/-- Art. 4(f): without a third-country agreement, a licence requires majority ownership
    (strictly more than 50 %) and effective control by Member States or their nationals. -/
theorem majority_ownership_required (a : Applicant) (h : a.entitled = true)
    (hno : a.thirdCountryAgreement = false) :
    5000 < a.euOwnership ∧ a.euEffectiveControl = true := by
  simp only [Applicant.entitled, Applicant.ownershipAndControl, hno, Bool.or_false,
    Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨by simp_all, by simp_all⟩

/-- Art. 4(f): exactly 50 % is not enough (counterexample to a "at least half" reading). -/
theorem fifty_percent_not_enough (a : Applicant) (h : a.euOwnership = 5000)
    (hno : a.thirdCountryAgreement = false) : a.entitled = false := by
  cases he : a.entitled
  · rfl
  · have := (majority_ownership_required a he hno).1
    omega

/-- Art. 4(a) and (b): no licence without a principal place of business in the State and a
    valid AOC. -/
theorem entitled_needs_place_and_aoc (a : Applicant) (h : a.entitled = true) :
    a.principalPlaceInState = true ∧ a.validAOC = true := by
  simp only [Applicant.entitled, Bool.and_eq_true] at h
  exact ⟨by simp_all, by simp_all⟩

/-- Art. 4: a witness applicant (an Airbus-type fleet, 51 % EU-owned) entitled to a licence. -/
def witnessApplicant : Applicant :=
  { principalPlaceInState := true, validAOC := true, aircraftOwnedOrDryLeased := true,
    mainOccupationAirServices := true, structureAllowsOversight := true, euOwnership := 5100,
    euEffectiveControl := true, thirdCountryAgreement := false,
    financial :=
      { fleet := [{ mtomKg := 78000, seats := 180 }], scheduled := true, turnover := 0,
        netCapital := 0, cashPlan := List.replicate 24 (100 : Int), threeMonthCosts := 900,
        resourcesWithoutIncome := 1000, businessPlanYears := 3, infoRequired := false,
        authorityAppliesFullTest := false },
    insured785 := true, insuredMail := true, goodRepute := true }

/-- Art. 4: non-vacuity of `majority_ownership_required`. -/
theorem witnessApplicant_entitled : witnessApplicant.entitled = true := by decide

/-! ## Arts. 7 and 8: good repute and validity -/

/-- Art. 7(3): the authority may require documents presented no more than three months after
    their date of issue. -/
def reputeDocumentFresh (issued presented : Date) : Bool := decide (presented ≤ issued.addMonths 3)

/-- Art. 8(2)(a): compliance is reviewed two years after a new licence is granted. -/
def firstReviewDate (granted : Date) : Date := granted.addMonths 24

/-- Art. 8(3)(a) and (b): the licence is resubmitted for approval if operations have not
    started within six months of the grant, or have ceased for more than six months.
    `ceasedSince` is the date operations ceased, if they did. -/
def mustResubmit (granted : Date) (started : Bool) (ceasedSince : Option Date) (today : Date) :
    Bool :=
  (!started && decide (granted.addMonths 6 < today)) ||
  (match ceasedSince with
   | some c => decide (c.addMonths 6 < today)
   | none => false)

/-- Art. 8(4): audited accounts within six months of the last day of the financial year. -/
def auditedAccountsDeadline (hol : List Date) (yearEnd : Date) : Date :=
  Reg1182_71.periodEndDate hol yearEnd (.months 6)

/-- Art. 8(5)(c): a change in a single shareholding of 10 % or more must be notified. -/
def shareholdingNotifiable (share : Nat) : Bool := decide (1000 ≤ share)

/-- Art. 8(5)(c): the notification is due within 14 days of the change. -/
def shareholdingNotificationDeadline (hol : List Date) (change : Date) : Date :=
  Reg1182_71.periodEndDate hol change (.days 14)

/-- Art. 8(6): decision on a revised business plan within three months of complete information. -/
def revisedPlanDecisionDeadline (hol : List Date) (complete : Date) : Date :=
  Reg1182_71.periodEndDate hol complete (.months 3)

/-- Art. 8(8): paragraphs 4 to 6 do not apply to carriers exclusively operating small aircraft,
    unless the authority applies them to scheduled operators or turnover above EUR 3 million. -/
def art8Para4to6Apply (fleet : List Aircraft) (scheduled : Bool) (turnover : Nat)
    (authorityOpts : Bool) : Bool :=
  !(fleet.all Aircraft.small) || (authorityOpts && (scheduled || decide (300000000 < turnover)))

/-! ## Art. 9: suspension and revocation -/

/-- Art. 9: the findings of an assessment of a licensed carrier. -/
structure Review where
  /-- Art. 9(1): it can meet its actual and potential obligations for 12 months. -/
  canMeet12Months : Bool
  /-- Art. 9(1) and (1a): safety is at risk. -/
  safetyAtRisk : Bool
  /-- Art. 9(1) and (1a): realistic prospect of financial reconstruction within 12 months. -/
  realisticReconstruction : Bool
  /-- Art. 9(5): the AOC is suspended or withdrawn. -/
  aocSuspendedOrWithdrawn : Bool
  /-- Art. 9(4): false information on an important point, knowingly or recklessly. -/
  falseInformation : Bool
  /-- Art. 9(3): audited accounts not communicated within one month of the request. -/
  accountsOverdue : Bool
  /-- Art. 9(6): good repute (Art. 7) no longer satisfied. -/
  goodReputeLost : Bool
  /-- Art. 9(1a): date of the assessment. -/
  assessedOn : Date
  deriving Repr

/-- Art. 9: the decisions open to the licensing authority. -/
inductive Decision where
  /-- Suspension or revocation of the operating licence. -/
  | suspendOrRevoke
  /-- Art. 9(1): a temporary licence of at most 12 months pending reorganisation. -/
  | temporaryLicence
  /-- Art. 9(1a): decision not to suspend or revoke (COVID-19). -/
  | covidDeferral
  /-- No action: the licence stays in force. -/
  | maintain
  deriving DecidableEq, Repr

/-- Art. 9(1): maximum duration of a temporary licence, in months. -/
def temporaryLicenceMaxMonths : Nat := 12

/-- Art. 9(1a) as amended by Delegated Regulation 2020/2115: assessments from 1 March 2020 to
    31 December 2021 (Assumption 4). -/
def inCovidAssessmentWindow (d : Date) : Bool :=
  decide (Date.mk 2020 3 1 ≤ d) && decide (d ≤ Date.mk 2021 12 31)

/-- Art. 9(1) and (1a): the conditions shared by the temporary licence and the COVID deferral. -/
def Review.reconstructionPossible (r : Review) : Bool := !r.safetyAtRisk && r.realisticReconstruction

/-- Art. 9(1), (1a), (3) to (6): whether a decision is permitted. -/
def permitted (r : Review) : Decision → Bool
  | .suspendOrRevoke =>
      r.aocSuspendedOrWithdrawn || r.falseInformation || !r.canMeet12Months ||
      r.accountsOverdue || r.goodReputeLost
  | .temporaryLicence =>
      !r.aocSuspendedOrWithdrawn && !r.falseInformation && !r.canMeet12Months &&
      r.reconstructionPossible
  | .covidDeferral =>
      !r.aocSuspendedOrWithdrawn && !r.falseInformation && !r.canMeet12Months &&
      r.reconstructionPossible && inCovidAssessmentWindow r.assessedOn
  | .maintain =>
      !r.aocSuspendedOrWithdrawn && !r.falseInformation && r.canMeet12Months

/-- Art. 9(5): when the AOC is suspended or withdrawn the licence must be suspended or revoked
    ("immediately"); no other decision is permitted. -/
theorem aoc_loss_forces_suspension (r : Review) (h : r.aocSuspendedOrWithdrawn = true)
    (d : Decision) (hp : permitted r d = true) : d = .suspendOrRevoke := by
  cases d <;> simp_all [permitted]

/-- Art. 9(4): false information forces suspension or revocation. -/
theorem false_information_forces_suspension (r : Review) (h : r.falseInformation = true)
    (d : Decision) (hp : permitted r d = true) : d = .suspendOrRevoke := by
  cases d <;> simp_all [permitted]

/-- Art. 9(1): a carrier unable to meet its obligations for 12 months cannot keep its licence
    unchanged. -/
theorem no_maintain_without_12_months (r : Review) (h : r.canMeet12Months = false) :
    permitted r .maintain = false := by
  simp [permitted, h]

/-- Art. 9(3) and (6): late accounts or lost repute permit, but do not force, suspension. -/
theorem discretionary_grounds (r : Review) (h : r.accountsOverdue = true ∨ r.goodReputeLost = true)
    (hok : r.aocSuspendedOrWithdrawn = false ∧ r.falseInformation = false ∧
      r.canMeet12Months = true) :
    permitted r .suspendOrRevoke = true ∧ permitted r .maintain = true := by
  rcases h with h | h <;> simp [permitted, h, hok.1, hok.2.1, hok.2.2]

/-- Art. 9(2): review of the licence within three months of clear indications of financial
    problems. -/
def financialReviewDeadline (hol : List Date) (indication : Date) : Date :=
  Reg1182_71.periodEndDate hol indication (.months 3)

/-- Art. 9(3): accounts not communicated within one month of the request. -/
def accountsRequestDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 1)

/-- Art. 10(1): decision on an application within three months of complete information. -/
def applicationDecisionDeadline (hol : List Date) (complete : Date) : Date :=
  Reg1182_71.periodEndDate hol complete (.months 3)

/-! ## Art. 13: leasing -/

/-- Art. 13(3)(b): the grounds for wet leasing an aircraft registered in a third country. -/
inductive WetLeaseGround where
  /-- Art. 13(3)(b)(i): exceptional needs. -/
  | exceptionalNeeds
  /-- Art. 13(3)(b)(ii): seasonal capacity needs. -/
  | seasonalCapacity
  /-- Art. 13(3)(b)(iii): operational difficulties. -/
  | operationalDifficulties
  deriving DecidableEq, Repr

/-- Art. 13: a wet-lease request by a Community air carrier as lessee. -/
structure WetLease where
  /-- Art. 13(3): the aircraft is registered in a third country. -/
  thirdCountryRegistered : Bool
  /-- Art. 13(3)(a): safety standards equivalent to Union or national law. -/
  safetyEquivalent : Bool
  /-- Art. 13(3)(b), as amended by 2019/2: an international wet-lease agreement of the Union,
      based on an Air Transport Agreement signed before 1 January 2008, provides otherwise. -/
  agreementException : Bool
  /-- Art. 13(3)(b): the ground relied on. -/
  ground : WetLeaseGround
  /-- Art. 13(3)(b)(ii) and (iii): leasing aircraft registered in the Union could reasonably
      meet the need. -/
  euAlternativeReasonable : Bool
  /-- Art. 13(3)(b): approval periods in months, the initial one then renewals (Assumption 5). -/
  periods : List Nat
  /-- Art. 13(3)(b)(iii): duration strictly necessary to overcome the difficulties, in months. -/
  strictlyNecessary : Nat
  /-- Art. 13(1): operating the aircraft would endanger safety. -/
  endangersSafety : Bool
  deriving Repr

/-- Art. 13(3)(b): the ground and its duration limits are satisfied. -/
def WetLease.groundSatisfied (w : WetLease) : Bool :=
  match w.ground with
  | .exceptionalNeeds => decide (w.periods.length ≤ 2) && w.periods.all (fun m => decide (m ≤ 7))
  | .seasonalCapacity => !w.euAlternativeReasonable
  | .operationalDifficulties =>
      !w.euAlternativeReasonable && w.periods.all (fun m => decide (m ≤ w.strictlyNecessary))

/-- Art. 13(1) and (3): the competent authority may approve the wet lease. For aircraft
    registered in the Union only the safety proviso of Art. 13(1) applies. -/
def WetLease.mayApprove (w : WetLease) : Bool :=
  if w.thirdCountryRegistered then
    w.safetyEquivalent && (w.agreementException || w.groundSatisfied)
  else !w.endangersSafety

/-- Helper for Art. 13(3)(b)(i): two periods of at most seven months sum to at most 14. -/
theorem sum_two_sevens (l : List Nat) (h1 : l.length ≤ 2)
    (h2 : l.all (fun m => decide (m ≤ 7)) = true) : l.sum ≤ 14 := by
  match l, h1, h2 with
  | [], _, _ => simp
  | [a], _, h => simp at h; simp; omega
  | [a, b], _, h => simp at h; simp; omega
  | _ :: _ :: _ :: _, h, _ => simp at h

/-- Art. 13(3)(b)(i): a wet lease of a third-country aircraft for exceptional needs, outside an
    international agreement, is approved for at most 7 + 7 = 14 months in total. -/
theorem exceptional_wet_lease_max_14 (w : WetLease) (h : w.mayApprove = true)
    (ht : w.thirdCountryRegistered = true) (hn : w.agreementException = false)
    (hg : w.ground = .exceptionalNeeds) : w.periods.sum ≤ 14 := by
  simp only [WetLease.mayApprove, ht, ite_true, hn, Bool.false_or, Bool.and_eq_true,
    WetLease.groundSatisfied, hg, decide_eq_true_eq] at h
  exact sum_two_sevens _ h.2.1 h.2.2

/-- Art. 13(3)(b)(i): a third approval period for exceptional needs is never allowed. -/
theorem exceptional_wet_lease_renewed_once (w : WetLease) (h : w.mayApprove = true)
    (ht : w.thirdCountryRegistered = true) (hn : w.agreementException = false)
    (hg : w.ground = .exceptionalNeeds) : w.periods.length ≤ 2 := by
  simp only [WetLease.mayApprove, ht, ite_true, hn, Bool.false_or, Bool.and_eq_true,
    WetLease.groundSatisfied, hg, decide_eq_true_eq] at h
  exact h.2.1

/-- Art. 13(3)(a): safety equivalence is cumulative with every ground. -/
theorem wet_lease_needs_safety (w : WetLease) (h : w.mayApprove = true)
    (ht : w.thirdCountryRegistered = true) : w.safetyEquivalent = true := by
  simp only [WetLease.mayApprove, ht, ite_true, Bool.and_eq_true] at h
  exact h.1

/-- Art. 13(3)(b)(ii): a seasonal lease (three seven-month periods) is approvable, so the
    14-month bound is specific to point (i). -/
def seasonalLease : WetLease :=
  { thirdCountryRegistered := true, safetyEquivalent := true, agreementException := false,
    ground := .seasonalCapacity, euAlternativeReasonable := false, periods := [7, 7, 7],
    strictlyNecessary := 0, endangersSafety := false }

/-- Art. 13(3)(b)(ii): counterexample to a general 14-month cap on wet leases. -/
theorem seasonal_no_cap : seasonalLease.mayApprove = true ∧ 14 < seasonalLease.periods.sum := by
  decide

/-- Art. 13(4): the authority may refuse approval if there is no reciprocity with the third
    country of registration. -/
def mayRefuseForReciprocity (reciprocity : Bool) : Bool := !reciprocity

/-! ## Art. 15: intra-Community services -/

/-- Art. 15(1) and (3): a Community air carrier may operate intra-Community services without any
    permit (Art. 15(2)) unless the deadline set by a Commission decision under Art. 15(3) has
    passed without the corrective measures being implemented. -/
def mayOperateIntraEU (validLicence correctiveDeadlinePassed measuresImplemented : Bool) : Bool :=
  validLicence && !(correctiveDeadlinePassed && !measuresImplemented)

/-- Art. 15(2): Member States may not subject intra-Community services to a permit. -/
def memberStateMayRequirePermit : Bool := false

/-! ## Arts. 16 to 18: public service obligations -/

/-- Art. 16(1): the kind of route. -/
inductive RouteKind where
  /-- A route to an airport serving a peripheral or development region. -/
  | peripheralOrDevelopment
  /-- A thin route to any airport on the territory. -/
  | thinRoute
  /-- Any other route. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 16: a route on which a public service obligation is envisaged. -/
structure PSORoute where
  kind : RouteKind
  /-- Art. 16(1): vital for the economic and social development of the region. -/
  vital : Bool
  /-- Art. 16(1): carriers would not provide the minimum service on commercial grounds alone. -/
  necessary : Bool
  /-- Art. 16(9): the route serves an airport in an outermost region (Art. 349 TFEU). -/
  outermostRegion : Bool
  /-- Art. 16(5): passengers expected per year. -/
  expectedPassengers : Nat
  deriving Repr

/-- Art. 16(1): a public service obligation may be imposed. -/
def PSORoute.mayImpose (r : PSORoute) : Bool := r.kind != .other && r.vital && r.necessary

/-- Art. 16(5): the information notice may be published in the national official journal
    instead of the Official Journal of the European Union. -/
def PSORoute.nationalNoticeAllowed (r : PSORoute) : Bool := decide (r.expectedPassengers < 10000)

/-- Art. 16(6): the PSO does not enter into force before the information notice. -/
def psoEntryIntoForceValid (notice entry : Date) : Bool := decide (notice ≤ entry)

/-- Art. 16(9): maximum period of exclusive access, in months: four years, five for routes to
    outermost regions. -/
def PSORoute.exclusiveAccessMaxMonths (r : PSORoute) : Nat := if r.outermostRegion then 60 else 48

/-- Art. 16(9): access may be limited to one carrier only if no carrier has commenced (or is
    about to commence) sustainable services, and for at most the maximum period. -/
def PSORoute.exclusiveAccessAllowed (r : PSORoute) (someCarrierOperates : Bool) (months : Nat) :
    Bool :=
  !someCarrierOperates && decide (months ≤ r.exclusiveAccessMaxMonths)

/-- Art. 16(9): exclusive access never exceeds five years. -/
theorem exclusive_access_le_five_years (r : PSORoute) (s : Bool) (m : Nat)
    (h : r.exclusiveAccessAllowed s m = true) : m ≤ 60 := by
  unfold PSORoute.exclusiveAccessAllowed PSORoute.exclusiveAccessMaxMonths at h
  cases hr : r.outermostRegion <;> simp [hr] at h <;> omega

/-- Art. 16(9): outside outermost regions exclusive access never exceeds four years. -/
theorem exclusive_access_le_four_years (r : PSORoute) (s : Bool) (m : Nat)
    (ho : r.outermostRegion = false) (h : r.exclusiveAccessAllowed s m = true) : m ≤ 48 := by
  simp only [PSORoute.exclusiveAccessAllowed, PSORoute.exclusiveAccessMaxMonths, ho,
    Bool.and_eq_true, decide_eq_true_eq] at h
  simpa using h.2

/-- Art. 16(9): no exclusive access while another carrier operates the route. -/
theorem no_exclusive_access_with_operator (r : PSORoute) (m : Nat) :
    r.exclusiveAccessAllowed true m = false := by
  simp [PSORoute.exclusiveAccessAllowed]

/-- Art. 16(11): the PSO expires after 12 months without scheduled service (Assumption 6). -/
def psoExpired (monthsWithoutService : Nat) : Bool := decide (12 ≤ monthsWithoutService)

/-- Art. 16(12): emergency selection after a sudden interruption: at most one period of at most
    seven months (not renewable). -/
def emergencyCarrierAllowed (periods : List Nat) : Bool :=
  decide (periods.length ≤ 1) && periods.all (fun m => decide (m ≤ 7))

/-- Art. 16(12): the emergency carrier operates for at most seven months in total. -/
theorem emergency_carrier_le_seven (l : List Nat) (h : emergencyCarrierAllowed l = true) :
    l.sum ≤ 7 := by
  simp only [emergencyCarrierAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  match l, h with
  | [], _ => simp
  | [a], h => simp at h; simp; omega
  | _ :: _ :: _, h => simp at h

/-- Art. 17(4): the deadline for tenders is not earlier than two months after the notice. -/
def tenderDeadlineValid (notice deadline : Date) : Bool := decide (notice.addMonths 2 ≤ deadline)

/-- Art. 17(4): for a route already restricted under Art. 16(9), the invitation is published at
    least six months before the new concession starts. -/
def renewalPublicationValid (publication start : Date) : Bool :=
  decide (publication.addMonths 6 ≤ start)

/-- Art. 17(8): compensation may not exceed net costs (costs minus revenue kept) plus a
    reasonable profit (Assumption 7). -/
def compensationAllowed (compensation costs revenue reasonableProfit : Nat) : Bool :=
  decide ((compensation : Int) ≤ (costs : Int) - revenue + reasonableProfit)

/-- Art. 17(8): more revenue kept by the carrier never raises the permitted compensation. -/
theorem compensation_antitone_revenue (c costs r₁ r₂ p : Nat) (hr : r₁ ≤ r₂)
    (h : compensationAllowed c costs r₂ p = true) : compensationAllowed c costs r₁ p = true := by
  simp only [compensationAllowed, decide_eq_true_eq] at *
  omega

/-- Art. 17(10): documents requested by the Commission are due within one month. -/
def tenderDocumentsDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 1)

/-- Art. 18(1): documents justifying a PSO are due within two months of the request. -/
def psoJustificationDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 2)

/-- Art. 18(2): the Commission decides within six months of the request. -/
def psoReviewDecisionDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.months 6)

/-! ## Arts. 19 to 21a: traffic rights -/

/-- Art. 19(2): airports between which traffic may be distributed. -/
structure AirportSystem where
  sameCityOrConurbation : Bool
  /-- Art. 19(2)(b): travel time to the airport via adequate infrastructure, in minutes. -/
  accessMinutes : Nat
  /-- Art. 19(2)(c): frequent, reliable and efficient public transport. -/
  publicTransport : Bool
  /-- Art. 19(2)(d): necessary services without undue prejudice to carriers. -/
  servicesOffered : Bool
  deriving Repr

/-- Art. 19(2): the conditions for regulating traffic distribution are satisfied. -/
def AirportSystem.distributionAllowed (s : AirportSystem) : Bool :=
  s.sameCityOrConurbation && decide (s.accessMinutes ≤ 90) && s.publicTransport && s.servicesOffered

/-- Art. 19(3): the Commission decides within six months of the information. -/
def distributionDecisionDeadline (hol : List Date) (info : Date) : Date :=
  Reg1182_71.periodEndDate hol info (.months 6)

/-- Art. 20(1): an environmental measure is valid for at most three years before review. -/
def environmentalMeasureMaxMonths : Nat := 36

/-- Art. 20(1) and (2): validity of at most three years, and information at least three months
    before entry into force. -/
def environmentalMeasureValid (informed entry : Date) (validityMonths : Nat) : Bool :=
  decide (validityMonths ≤ environmentalMeasureMaxMonths) && decide (informed.addMonths 3 ≤ entry)

/-- Art. 20(2): Member States may contest within one month of receipt of the information. -/
def environmentalContestDeadline (hol : List Date) (received : Date) : Date :=
  Reg1182_71.periodEndDate hol received (.months 1)

/-- Art. 21: an emergency measure: the first action and its prolongations, each with its length
    in days and whether the Commission agreed. -/
structure EmergencyMeasure where
  initialDays : Nat
  prolongations : List (Nat × Bool)
  deriving Repr

/-- Art. 21(1): first action of at most 14 days (Assumption 8); each prolongation of at most
    14 days, with the agreement of the Commission. -/
def EmergencyMeasure.lawful (m : EmergencyMeasure) : Bool :=
  decide (m.initialDays ≤ 14) && m.prolongations.all (fun p => decide (p.1 ≤ 14) && p.2)

/-- Art. 21(1): total duration in days. -/
def EmergencyMeasure.totalDays (m : EmergencyMeasure) : Nat :=
  m.initialDays + (m.prolongations.map Prod.fst).sum

/-- Helper for Art. 21(1): prolongations of at most 14 days each. -/
theorem prolongations_le (l : List (Nat × Bool))
    (h : l.all (fun p => decide (p.1 ≤ 14) && p.2) = true) :
    (l.map Prod.fst).sum ≤ 14 * l.length := by
  induction l with
  | nil => simp
  | cons p t ih =>
    simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at h
    have := ih h.2
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- Art. 21(1): every period is capped at 14 days, so `n` prolongations give at most
    `14 * (n + 1)` days. -/
theorem emergency_capped (m : EmergencyMeasure) (h : m.lawful = true) :
    m.totalDays ≤ 14 * (m.prolongations.length + 1) := by
  simp only [EmergencyMeasure.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have := prolongations_le _ h.2
  simp only [EmergencyMeasure.totalDays]
  omega

/-- Art. 21(1): every prolongation needs the Commission's agreement. -/
theorem prolongation_needs_commission (m : EmergencyMeasure) (h : m.lawful = true)
    (p : Nat × Bool) (hp : p ∈ m.prolongations) : p.2 = true := by
  simp only [EmergencyMeasure.lawful, Bool.and_eq_true, List.all_eq_true,
    decide_eq_true_eq] at h
  exact (h.2 p hp).2

/-- Art. 21(1): a lawful measure prolonged seven times (with agreement) lasts 112 days. -/
def longEmergency : EmergencyMeasure :=
  { initialDays := 14, prolongations := List.replicate 7 (14, true) }

/-- Art. 21(1): there is no overall cap (counterexample to a "three months" reading). -/
theorem emergency_no_overall_cap : longEmergency.lawful = true ∧ 92 < longEmergency.totalDays := by
  decide

/-- Art. 21a(1): from 1 March 2020 until 31 December 2020, COVID-19 measures needed no
    Commission agreement. -/
def inArt21aWindow (d : Date) : Bool :=
  decide (Date.mk 2020 3 1 ≤ d) && decide (d ≤ Date.mk 2020 12 31)

/-- Art. 21(1) and 21a(1): whether a prolongation on date `d` needs the Commission's agreement. -/
def commissionAgreementNeeded (covidMeasure : Bool) (d : Date) : Bool :=
  !(covidMeasure && inArt21aWindow d)

/-! ## Arts. 22 and 23: pricing -/

/-- Art. 22(1): national measures on air fares. -/
inductive NationalPriceMeasure where
  /-- Fixing or approving fares for intra-Community services. -/
  | fareControl
  /-- Requiring checked baggage to be carried for the ticket price without supplement
      (C-487/12). -/
  | freeCheckedBaggage
  /-- Invalidating unfair standard terms under Directive 93/13 (C-290/16, point 2). -/
  | unfairTermsReview
  /-- Pricing standards of a public service obligation (Art. 16(1)). -/
  | psoPricingStandard
  deriving DecidableEq, Repr

/-- Art. 22(1): whether pricing freedom precludes the measure (C-487/12; C-290/16). -/
def precludedByPricingFreedom : NationalPriceMeasure → Bool
  | .fareControl => true
  | .freeCheckedBaggage => true
  | .unfairTermsReview => false
  | .psoPricingStandard => false

/-- Art. 23(1)(b) to (d): the kinds of item added to the fare. -/
inductive ItemKind where
  | tax
  | airportCharge
  | otherCharge
  deriving DecidableEq, Repr

/-- Art. 23(1): a tax, charge, surcharge or fee. -/
structure PriceItem where
  kind : ItemKind
  amount : Nat
  unavoidable : Bool
  /-- Foreseeable at the time of publication. -/
  foreseeable : Bool
  deriving Repr

/-- Art. 23(1): an air service offered or shown to the public. -/
structure Offer where
  /-- Art. 23(1)(a): the air fare. -/
  fare : Nat
  items : List PriceItem
  /-- The fare as displayed (C-290/16: items (b) to (d) may not be folded into it). -/
  shownFare : Nat
  /-- The final price displayed, if any. -/
  shownFinal : Option Nat
  /-- Art. 23(1): taxes, airport charges and other items are specified. -/
  itemised : Bool
  deriving Repr

/-- Art. 23(1): an item counts in the final price if unavoidable and foreseeable. -/
def PriceItem.included (i : PriceItem) : Bool := i.unavoidable && i.foreseeable

/-- Art. 23(1): the final price is the fare plus every unavoidable and foreseeable item
    (Assumption 9). -/
def Offer.finalPrice (o : Offer) : Nat :=
  o.fare + ((o.items.filter PriceItem.included).map PriceItem.amount).sum

/-- Art. 23(1): the offer shows the final price, the separate fare and the items
    (C-573/13; C-290/16). -/
def Offer.compliant (o : Offer) : Bool :=
  o.shownFinal == some o.finalPrice && o.shownFare == o.fare && o.itemised

/-- Art. 23(1): an optional price supplement. -/
structure Supplement where
  amount : Nat
  /-- Communicated clearly at the start of the booking process. -/
  shownAtStart : Bool
  /-- Pre-selected (opt-out) rather than chosen by the customer. -/
  preselected : Bool
  deriving Repr

/-- Art. 23: a display of fares, e.g. a booking screen. -/
structure Display where
  /-- Art. 23(1): the services depart from an airport in a Member State. -/
  fromMemberState : Bool
  /-- C-573/13: every service whose fare is shown, from the first display on. -/
  offers : List Offer
  /-- Art. 23(1): optional supplements such as checked baggage (C-487/12). -/
  supplements : List Supplement
  /-- Art. 23(2): access to fares depends on nationality, residence or agent's establishment. -/
  discriminates : Bool
  deriving Repr

/-- Art. 23(1) and (2): the display complies. -/
def Display.compliant (d : Display) : Bool :=
  !d.fromMemberState ||
  (d.offers.all Offer.compliant && d.supplements.all (fun s => s.shownAtStart && !s.preselected) &&
   !d.discriminates)

/-- Art. 23(1): the final price equals the fare plus the unavoidable and foreseeable items. -/
theorem finalPrice_eq (o : Offer) :
    o.finalPrice = o.fare + ((o.items.filter PriceItem.included).map PriceItem.amount).sum := rfl

/-- Art. 23(1): an avoidable or unforeseeable item leaves the final price unchanged. -/
theorem finalPrice_ignores_excluded (o : Offer) (i : PriceItem) (h : i.included = false) :
    ({ o with items := i :: o.items } : Offer).finalPrice = o.finalPrice := by
  simp [Offer.finalPrice, h]

/-- Art. 23(1): an unavoidable and foreseeable item raises the final price by its amount. -/
theorem finalPrice_adds_included (o : Offer) (i : PriceItem) (h : i.included = true) :
    ({ o with items := i :: o.items } : Offer).finalPrice = o.finalPrice + i.amount := by
  simp [Offer.finalPrice, h]
  omega

/-- Art. 23(1): a compliant offer displays exactly that final price. -/
theorem compliant_shows_final (o : Offer) (h : o.compliant = true) :
    o.shownFinal = some (o.fare + ((o.items.filter PriceItem.included).map PriceItem.amount).sum) := by
  simp only [Offer.compliant, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1

/-- Art. 23(1): the final price is never below the fare. -/
theorem fare_le_finalPrice (o : Offer) : o.fare ≤ o.finalPrice := by
  simp only [Offer.finalPrice]; omega

/-- Art. 23(1) and C-573/13: a display from a Member State in which one offer shows no final
    price does not comply. -/
theorem missing_final_price (d : Display) (hd : d.fromMemberState = true) (o : Offer)
    (ho : o ∈ d.offers) (hn : o.shownFinal = none) : d.compliant = false := by
  cases hc : d.compliant
  · rfl
  · simp only [Display.compliant, hd, Bool.not_true, Bool.false_or, Bool.and_eq_true,
      List.all_eq_true] at hc
    have := hc.1.1 o ho
    simp [Offer.compliant, hn] at this

/-- Art. 23(1): a pre-selected optional supplement (opt-out) breaches the opt-in rule. -/
theorem preselected_supplement (d : Display) (hd : d.fromMemberState = true) (s : Supplement)
    (hs : s ∈ d.supplements) (hp : s.preselected = true) : d.compliant = false := by
  cases hc : d.compliant
  · rfl
  · simp only [Display.compliant, hd, Bool.not_true, Bool.false_or, Bool.and_eq_true,
      List.all_eq_true] at hc
    have := hc.1.2 s hs
    simp [hp] at this

/-! ## Art. 24a: COVID-19 groundhandling derogations -/

/-- Art. 24a(1): contracts expiring between 28 May 2020 and 31 December 2021 may be prolonged
    until 31 December 2022 at the latest. -/
def groundhandlingProlongationAllowed (expiry newEnd : Date) : Bool :=
  decide (Date.mk 2020 5 28 ≤ expiry) && decide (expiry ≤ Date.mk 2021 12 31) &&
  decide (newEnd ≤ Date.mk 2022 12 31)

/-- Art. 24a(2) as amended by 2020/2114: a direct choice after a supplier ceases activity
    between 1 March 2020 and 31 December 2021 lasts at most six months or until 31 December
    2021, whichever is longer; this gives the latest end date. -/
def directGroundhandlingEnd (start : Date) : Option Date :=
  if Date.mk 2020 3 1 ≤ start ∧ start ≤ Date.mk 2021 12 31 then
    let six := start.addMonths 6
    some (if Date.mk 2021 12 31 ≤ six then six else Date.mk 2021 12 31)
  else none

/-! ## Arts. 25a, 27 and 28: final provisions -/

/-- Art. 25a(2): the delegation of Arts. 9(1b), 21a(4) and 24a(3) ran for one year from
    28 May 2020 (Assumption 10). -/
def delegationEnd : Date := (Date.mk 2020 5 28).addMonths 12

/-- Art. 27: Regulations (EEC) No 2407/92, 2408/92 and 2409/92 are repealed. -/
def repealed : List String := ["31992R2407", "31992R2408", "31992R2409"]

/-- Art. 28: published in OJ L 293 of 31 October 2008. -/
def published : Date := ⟨2008, 10, 31⟩

/-- Art. 28: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

end EuLaw.Aviation.AirServices
