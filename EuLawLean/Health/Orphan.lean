import EuLawLean.Health.Protection
import EuLawLean.Institutions.DelegationClause
import EuLawLean.Institutions.RegulatoryProcedure1999
import EuLawLean.Health.OrphanMedicinalProducts

/-!
# Orphan market exclusivity

## Old law (orphan MA applications submitted before 24 December 2028, Reg 2026/2648 Art. 186(10))

Regulation (EC) No 141/2000, Art. 8 (consolidated 02000R0141-20190726):
* Art. 8(1): for 10 years after the orphan MA, the Union and the Member States shall not accept
  another application, grant an MA or accept an application to extend an MA, for the same
  therapeutic indication, in respect of a similar medicinal product.
* Art. 8(2): the period may be reduced to six years if, at the end of the fifth year, the
  designation criteria are no longer met (for example, the product is sufficiently profitable).
* Art. 8(3): derogations: (a) consent of the holder, (b) holder unable to supply sufficient
  quantities, (c) the second product is safer, more effective or otherwise clinically superior.
* Regulation (EC) No 1901/2006, Art. 37: with the results of an agreed paediatric investigation
  plan (PIP), the ten years become twelve. Art. 36(4): orphan products do not get the six-month
  SPC extension.

* The last part of the module covers the rest of Regulation 141/2000: purpose, definitions and
  designation criteria (Arts. 1 to 3), the Committee and the designation procedure (Arts. 4 and
  5), protocol assistance, authorisation and incentives (Arts. 6, 7, 9 and 10), the committee
  procedure, the delegation and the entry into force (Arts. 10a, 10b and 11).

## New law (Regulation (EU) 2026/2648, from 24 December 2028)

* Art. 73(1): no MA (or extension) for a similar product for the same therapeutic indication
  during market exclusivity.
* Art. 73(2): (a) nine years; (b) eleven years for breakthrough orphan products (Art. 72: no
  authorised product for the condition and a clinically relevant reduction of morbidity or
  mortality); (c) four years for products authorised on bibliographic data (well-established
  use, Dir 2026/2649 Art. 14).
* Art. 73(3): one holder with several orphan MAs for the same active substance gets a single
  period, from the first orphan MA.
* Art. 73(4): the three derogations of old Art. 8(3).
* Art. 73(5): the exclusivity of a similar product does not block generics or biosimilars of
  another reference product. Art. 73(6): applications for similar products (including generics
  and biosimilars) may be submitted, validated and assessed when less than two years of
  exclusivity remain; the MA may not take effect before the exclusivity expires.
* Art. 74(1): + 12 months for (a) and (b) products if, at least two years before the end of the
  exclusivity, the holder obtains an MA for a new therapeutic indication for a different orphan
  condition; at most twice. Art. 74(2): no Art. 84(2) market protection year in that case.
* No reduction to six years, and no two-year paediatric reward: Regulation 1901/2006 is
  repealed and Art. 37 has no counterpart (the PIP reward is the SPC extension of Dir 2026/2649
  Art. 88, which, unlike old Art. 36(4), does not exclude orphan products).

Precedence: the orphan exclusivity bars similar products even when their applicant has its own
full dossier, whereas data and market protection only bar applications relying on the
reference product's data. A generic of an orphan reference product needs both periods to have
expired.
-/

namespace EuLaw.Health.Orphan

open EuLaw.Time EuLaw.Health

/-- New law Art. 73(2) categories. -/
inductive Category where
  | standard | breakthrough | wellEstablishedUse
  deriving DecidableEq, Repr

/-- The facts of an orphan MA. -/
structure OrphanMA where
  /-- Date of the first orphan MA of the holder for the active substance (Art. 73(3)). -/
  firstOrphanMA : Date
  /-- Date the orphan MA application was submitted (decides the regime). -/
  submitted : Date
  category : Category := .standard
  /-- Old law Art. 8(2): reduction to six years decided at the end of the fifth year. -/
  reduced : Bool := false
  /-- Old law, Reg 1901/2006 Art. 37: results of an agreed PIP included. -/
  pipCompleted : Bool := false
  /-- New law Art. 74(1): dates of MAs for new indications for different orphan conditions. -/
  newOrphanIndications : List Date := []
  deriving Repr

/-- Art. 74(1): the extension counter. `endM` is the current length in months; an indication
    obtained at least two years before the current end adds 12 months, at most twice. -/
def extend (start : Date) (endM count : Nat) : List Date → Nat
  | [] => endM
  | d :: rest =>
    if count < 2 ∧ d.addMonths 24 ≤ start.addMonths endM then extend start (endM + 12) (count + 1) rest
    else extend start endM count rest

/-- Months of market exclusivity from the first orphan MA. -/
def exclusivityMonths (o : OrphanMA) : Nat :=
  match regimeOf o.submitted with
  | .old => if o.reduced then 72 else 120 + (if o.pipCompleted then 24 else 0)
  | .new =>
    match o.category with
    | .standard => extend o.firstOrphanMA 108 0 o.newOrphanIndications
    | .breakthrough => extend o.firstOrphanMA 132 0 o.newOrphanIndications
    | .wellEstablishedUse => 48

/-- End of market exclusivity. -/
def exclusivityEnd (o : OrphanMA) : Date := o.firstOrphanMA.addMonths (exclusivityMonths o)

/-- Derogations: old Art. 8(3), new Art. 73(4). -/
structure Derogation where
  consent : Bool := false
  supplyFailure : Bool := false
  clinicallySuperior : Bool := false
  deriving Repr

def Derogation.any (g : Derogation) : Bool := g.consent || g.supplyFailure || g.clinicallySuperior

/-- A similar product for the same therapeutic indication may be authorised (or the MA take
    effect) on `d`. -/
def similarMayBeAuthorised (o : OrphanMA) (g : Derogation) (d : Date) : Bool :=
  g.any || decide (exclusivityEnd o ≤ d)

/-- An application for a similar product may be submitted (accepted) on `d`: old law only after
    the exclusivity; new law (Art. 73(6)) when less than two years remain. -/
def similarMayApply (o : OrphanMA) (g : Derogation) (d : Date) : Bool :=
  g.any ||
  match regimeOf o.submitted with
  | .old => decide (exclusivityEnd o ≤ d)
  | .new => decide (exclusivityEnd o < d.addMonths 24)

/-- A generic of an orphan reference product: the later of the end of market protection and of
    market exclusivity (the generic is a similar product). -/
def genericEntry (r : Protection.Reference) (o : OrphanMA) : Date :=
  Date.later (Protection.marketEnd r) (exclusivityEnd o)

/-! ## Theorems -/

/-- The extension counter adds at most 12 months per remaining extension. -/
theorem extend_le (start : Date) :
    ∀ (l : List Date) (e c : Nat), c ≤ 2 → extend start e c l ≤ e + 12 * (2 - c)
  | [], e, c, _ => by simp [extend]
  | d :: rest, e, c, hc => by
    simp only [extend]
    split
    · rename_i h
      have := extend_le start rest (e + 12) (c + 1) (by omega)
      omega
    · exact extend_le start rest e c hc

/-- The extension counter never shortens the period. -/
theorem le_extend (start : Date) : ∀ (l : List Date) (e c : Nat), e ≤ extend start e c l
  | [], e, c => by simp [extend]
  | d :: rest, e, c => by
    simp only [extend]
    split
    · have := le_extend start rest (e + 12) (c + 1); omega
    · exact le_extend start rest e c

/-- Old law: at most 12 years (10 + 2 with a completed PIP); at least 6. -/
theorem old_bounds (o : OrphanMA) (h : regimeOf o.submitted = .old) :
    72 ≤ exclusivityMonths o ∧ exclusivityMonths o ≤ 144 := by
  simp only [exclusivityMonths, h]
  split <;> (try split) <;> omega

/-- New law: at most 13 years (breakthrough 11 + two extensions), at most 11 years for a
    standard orphan product, and at least 4 years. -/
theorem new_bounds (o : OrphanMA) (h : regimeOf o.submitted = .new) :
    48 ≤ exclusivityMonths o ∧ exclusivityMonths o ≤ 156 ∧
      (o.category = .standard → exclusivityMonths o ≤ 132) := by
  simp only [exclusivityMonths, h]
  have h1 := extend_le o.firstOrphanMA o.newOrphanIndications 108 0 (by omega)
  have h2 := extend_le o.firstOrphanMA o.newOrphanIndications 132 0 (by omega)
  have h3 := le_extend o.firstOrphanMA o.newOrphanIndications 108 0
  have h4 := le_extend o.firstOrphanMA o.newOrphanIndications 132 0
  cases hc : o.category <;> simp <;> omega

/-- Precedence of the exclusivity: during the period, without a derogation, no similar product
    may be authorised for the same indication, whatever its dossier. -/
theorem exclusivity_bars (o : OrphanMA) (g : Derogation) (hg : g.any = false) (d : Date)
    (hd : d < exclusivityEnd o) : similarMayBeAuthorised o g d = false := by
  simp [similarMayBeAuthorised, hg]; exact Nat.not_le.mpr hd

/-- Any of the three derogations lifts the bar at once. -/
theorem derogation_lifts (o : OrphanMA) (g : Derogation) (hg : g.any = true) (d : Date) :
    similarMayBeAuthorised o g d = true := by simp [similarMayBeAuthorised, hg]

/-- A generic of an orphan reference product needs both protections to have expired. -/
theorem genericEntry_after_both (r : Protection.Reference) (o : OrphanMA) :
    Protection.marketEnd r ≤ genericEntry r o ∧ exclusivityEnd o ≤ genericEntry r o :=
  ⟨Date.le_later_left _ _, Date.le_later_right _ _⟩

/-- Under the new law an application for a similar product can always be filed when the old
    law would allow it: Art. 73(6) only brings filing forward. -/
theorem new_filing_earlier (o : OrphanMA) (g : Derogation) (d : Date) (hd : d.Valid)
    (h : regimeOf o.submitted = .new) (hold : exclusivityEnd o ≤ d) :
    similarMayApply o g d = true := by
  simp only [similarMayApply, h]
  have hk : d.key < (d.addMonths 24).key := by
    obtain ⟨_, _, _, h4, h5⟩ := hd
    have := daysInMonth_le d.year d.month
    have := daysInMonth_pos ((d.year * 12 + (d.month - 1) + 24) / 12)
      ((d.year * 12 + (d.month - 1) + 24) % 12 + 1) (by omega) (by omega)
    simp only [Date.addMonths, Date.key]
    have := Nat.le_min.mpr (And.intro h4 this)
    omega
  have hlt := Date.toDays_lt_of_key_lt hd (Date.addMonths_valid hd 24) hk
  have : exclusivityEnd o < d.addMonths 24 := Nat.lt_of_le_of_lt hold hlt
  simp [this]

/-! ## Purpose, definitions and designation criteria (Arts. 1 to 3 of Regulation 141/2000) -/

/-- Regulation 141/2000, Art. 1: the two limbs of its purpose. -/
inductive Purpose where
  | designationProcedure
  | incentives
  deriving DecidableEq, Repr

/-- Regulation 141/2000, Art. 2: a product is "orphan" only by designation, on application of a
    sponsor established in the Community, for a medicinal product for human use. -/
def isOrphanProduct (humanUse sponsorEstablished designated : Bool) : Bool :=
  humanUse && sponsorEstablished && designated

/-- Regulation 141/2000, Art. 2(b): a rare-disease product without designation is not an orphan
    medicinal product. -/
theorem not_orphan_without_designation (h s : Bool) : isOrphanProduct h s false = false := by
  cases h <;> cases s <;> rfl

/-- Regulation 141/2000, Art. 3(1): the facts the sponsor has to establish. -/
structure DesignationCase where
  /-- Persons affected in the Community when the application is made. -/
  affected : Nat
  /-- Population of the Community. -/
  population : Nat
  lifeThreatening : Bool
  chronicallyDebilitating : Bool
  /-- Seriously debilitating, or serious and chronic (second route). -/
  seriousCondition : Bool
  /-- Without incentives, sales would not generate a sufficient return. -/
  insufficientReturn : Bool
  satisfactoryMethodAuthorised : Bool
  significantBenefit : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1)(a), first subparagraph: the prevalence route, reusing the count of Regulation
    847/2000. -/
def DesignationCase.prevalenceRoute (c : DesignationCase) : Bool :=
  (c.lifeThreatening || c.chronicallyDebilitating) &&
    OrphanMedicinalProducts.meetsPrevalence c.affected c.population

/-- Art. 3(1)(a), second subparagraph: the return-on-investment route. -/
def DesignationCase.returnRoute (c : DesignationCase) : Bool :=
  (c.lifeThreatening || c.seriousCondition) && c.insufficientReturn

/-- Art. 3(1)(b): no satisfactory authorised method, or a significant benefit. -/
def DesignationCase.unmetNeed (c : DesignationCase) : Bool :=
  !c.satisfactoryMethodAuthorised || c.significantBenefit

/-- Art. 3(1): one of the routes under (a), and (b). -/
def DesignationCase.meets (c : DesignationCase) : Bool :=
  (c.prevalenceRoute || c.returnRoute) && c.unmetNeed

/-- Art. 3(1)(b): with a satisfactory method and no significant benefit, rarity does not
    help. -/
theorem no_benefit_no_designation (c : DesignationCase) (hm : c.satisfactoryMethodAuthorised = true)
    (hb : c.significantBenefit = false) : c.meets = false := by
  simp [DesignationCase.meets, DesignationCase.unmetNeed, hm, hb]

/-- Art. 3(1)(a): a frequent condition can qualify, but only through the return route. -/
theorem frequent_condition_route :
    (DesignationCase.mk 6 10000 true false false true false false).meets = true ∧
      (DesignationCase.mk 6 10000 true false false false false false).meets = false := by decide

/-! ## The Committee and the procedure (Arts. 4 and 5 of Regulation 141/2000) -/

/-- Art. 4(3): one member per Member State, three for patients' organisations and three on a
    recommendation from the Agency. -/
def committeeSize (memberStates : Nat) : Nat := memberStates + 3 + 3

/-- Art. 4(3): thirty-three members with 27 Member States. -/
theorem committee_27 : committeeSize 27 = 33 := rfl

/-- Art. 4(3): the term of a member, in years; it is renewable without limit. -/
def memberTermYears : Nat := 3

/-- Art. 4(4): the chair is elected for three years, renewable once. -/
def chairMaxYears : Nat := 3 * 2

/-- Art. 4(7): professional secrecy goes on after the duties have ceased. -/
def secrecyApplies (_inOffice : Bool) : Bool := true

/-- Art. 5(1): the designation is applied for before the application for marketing
    authorisation is made. -/
def applicationInTime (applied : Date) (maApplication : Option Date) : Bool :=
  match maApplication with
  | some d => decide (applied < d)
  | none => true

/-- Art. 5(1): an application on the day of the marketing authorisation application is late. -/
theorem same_day_too_late (d : Date) : applicationInTime d (some d) = false := by
  have h : ¬ d < d := Nat.lt_irrefl d.toDays
  simp [applicationInTime, h]

/-- Art. 5(2): the particulars (a) to (d) of the application. -/
def applicationParticulars : List String :=
  ["name and permanent address of the sponsor", "active ingredients",
    "proposed therapeutic indication", "justification of the Art. 3(1) criteria"]

/-- Art. 5(5): the Committee gives its opinion within 90 days of a valid application. -/
def opinionDue (validApplication : Date) : Date := validApplication.addDays 90

/-- Art. 5(6): consensus, failing which a majority of two-thirds of the members. -/
def opinionAdopted (consensus : Bool) (members favour : Nat) : Bool :=
  consensus || decide (2 * members ≤ 3 * favour)

/-- Art. 5(6): with 33 members, 22 votes suffice and 21 do not. -/
theorem two_thirds_of_33 :
    opinionAdopted false 33 22 = true ∧ opinionAdopted false 33 21 = false := by decide

/-- Art. 5(7): detailed grounds for appeal within 90 days of receipt of the opinion. -/
def appealInTime (received filed : Date) : Bool := decide (filed ≤ received.addDays 90)

/-- Art. 5(8), as amended by Regulation (EC) No 596/2009: the decision within 30 days of
    receipt of the final opinion. -/
def decisionDue (opinionReceived : Date) : Date := opinionReceived.addDays 30

/-- Art. 5(5) and (8): 120 days in all when the final opinion is received on the last day. -/
theorem designation_calendar : decisionDue (opinionDue ⟨2024, 1, 1⟩) = ⟨2024, 4, 30⟩ := by decide

/-- Art. 5(9) and (12): the grounds of removal from the Community Register. -/
inductive Removal where
  | sponsorRequest
  | criteriaLostBeforeAuthorisation
  | endOfExclusivity
  deriving DecidableEq, Repr

/-- Art. 5(12): the ground of removal, if any. Criteria lost after the authorisation do not
    lead to removal under (b). -/
def removalGround (requested criteriaMet authorised exclusivityOver : Bool) : Option Removal :=
  if requested then some .sponsorRequest
  else if !criteriaMet && !authorised then some .criteriaLostBeforeAuthorisation
  else if exclusivityOver then some .endOfExclusivity
  else none

/-- Art. 5(12)(b): once the product is authorised, the loss of the criteria alone does not
    remove it from the Register. -/
theorem criteria_lost_after_authorisation : removalGround false false true false = none := rfl

/-- Art. 5(10): the annual reports due by a sponsor over a number of years. -/
def annualReports (years : Nat) : Nat := years

/-- Art. 5(11): a transfer needs a specific application by the holder of the designation. -/
def transferPossible (holderApplies : Bool) : Bool := holderApplies

/-! ## Assistance, authorisation and incentives (Arts. 6, 7 and 9 of Regulation 141/2000) -/

/-- Art. 6(1): protocol assistance is requested before the marketing authorisation
    application. -/
def protocolAssistanceAvailable (requested : Date) (maApplication : Option Date) : Bool :=
  applicationInTime requested maApplication

/-- Art. 7(1): the Community authorisation is open without showing that the product falls under
    Part B of the Annex to Regulation (EEC) No 2309/93. -/
def communityRouteOpen (designated partB : Bool) : Bool := designated || partB

/-- Art. 7(1): designation is enough. -/
theorem designation_opens_route (b : Bool) : communityRouteOpen true b = true := rfl

/-- Art. 7(2): the special contribution of the next year, after deducting the surplus carried
    forward. -/
def nextContribution (entitlement contribution feesWaived : Nat) : Nat :=
  entitlement - (contribution - feesWaived)

/-- Art. 7(2): without a surplus, nothing is deducted. -/
theorem no_surplus (e c : Nat) : nextContribution e c c = e := by simp [nextContribution]

/-- Art. 7(3): the orphan authorisation covers only the indications that meet Art. 3. -/
def orphanIndications (indications : List (String × Bool)) : List String :=
  (indications.filter (·.2)).map (·.1)

/-- Art. 7(3): another indication needs a separate authorisation. -/
theorem other_indication_excluded :
    orphanIndications [("rare", true), ("common", false)] = ["rare"] := by decide

/-- Art. 9(1): designated products are eligible for Community and national incentives. -/
def eligibleForIncentives (designated : Bool) : Bool := designated

/-- Arts. 9(2), 9(3) and 10: "before" 22 July 2000 for the national measures, 22 January 2001
    for the inventory and 22 January 2006 for the general report. -/
def reportingLimits : List Date := [⟨2000, 7, 22⟩, ⟨2001, 1, 22⟩, ⟨2006, 1, 22⟩]

/-- Arts. 9, 10 and 11: six, twelve and seventy-two months after entry into force. -/
theorem reporting_limits_from_entry :
    [6, 12, 72].map (Date.addMonths ⟨2000, 1, 22⟩) = reportingLimits := by decide

/-! ## Committee, delegation and entry into force (Arts. 10a, 10b and 11) -/

/-- Art. 10a(2): regulatory procedure with a period of three months (Art. 10a(3) was deleted by
    Regulation (EU) 2019/1243). -/
theorem art10a_period : EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed 3 = true := by
  decide

/-- Art. 10b: delegation to define "similar medicinal product" and "clinical superiority"
    (Art. 8(4)), five years from 26 July 2019. -/
def art10bDelegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2019, 7, 26⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 10b(2): the first period ends on 26 July 2024, the report being due by 26 October
    2023. -/
theorem art10b_dates :
    art10bDelegation.firstEnd = some ⟨2024, 7, 26⟩ ∧
      art10bDelegation.reportBy = some ⟨2023, 10, 26⟩ := by decide

/-- Art. 11: in force on the day of publication (22 January 2000), but applicable only from the
    adoption of the implementing Regulations of Arts. 3(2) and 8(4). -/
def applies (implementingAdopted : Option Date) (d : Date) : Bool :=
  match implementingAdopted with
  | some a => decide (a ≤ d)
  | none => false

/-- Art. 11: with Regulation (EC) No 847/2000 adopted on 27 April 2000, the Regulation was in
    force but not applicable on 26 April. -/
theorem applicability_boundary :
    applies (some ⟨2000, 4, 27⟩) ⟨2000, 4, 26⟩ = false ∧
      applies (some ⟨2000, 4, 27⟩) ⟨2000, 4, 27⟩ = true := by decide

end EuLaw.Health.Orphan
