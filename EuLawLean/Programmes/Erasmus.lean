import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Erasmus+ 2021-2027: Regulation (EU) 2021/817

Source, retrieved from CELLAR on 10 December 2026: Regulation (EU) 2021/817 of the European
Parliament and of the Council of 20 May 2021 establishing Erasmus+: the Union Programme for
education and training, youth and sport and repealing Regulation (EU) No 1288/2013,
OJ L 189, 28.5.2021, p. 1, <http://publications.europa.eu/resource/celex/32021R0817>.

## Status on 10 December 2026

In force (CELLAR: in force, end of validity 9999-12-31) and never amended: the only
consolidated version is 02021R0817-20210528, the original text, and CELLAR records no amending
act. Art. 37: entry into force on publication (28 May 2021), application from 1 January 2021.
Art. 35 repeals Regulation 1288/2013 (the 2014-2020 Programme) from 1 January 2021, but
Art. 36(1) keeps it applicable to actions initiated under it until their closure.

The Programme runs for the 2021-2027 MFF; it is not spent on 10 December 2026: calls for 2027
are still to be funded, and Art. 36(4) lets appropriations be entered beyond 2027 for actions
not completed by 31 December 2027.

Pending, not modelled: Commission proposal COM(2025) 549 of 16 July 2025 (procedure
2025/0222(COD)) for an Erasmus+ programme 2028-2034 that would merge Erasmus+ and the European
Solidarity Corps and repeal Regulations 2021/817 and 2021/888; the Council recorded a partial
general approach (doc. 8265/26) in 2026.

Associated third countries (Art. 19) on 10 December 2026, per the Erasmus+ Programme Guide:
Iceland, Liechtenstein and Norway (EEA EFTA, Art. 19(1)(a)), North Macedonia, Serbia and
Türkiye (candidate countries, Art. 19(1)(b)). Switzerland (EU Programmes Agreement signed
10 November 2025) and the United Kingdom (association announced 15 April 2026, for projects
funded in 2027) are modelled as associated from 1 January 2027; that date is an assumption
taken from the announcements, not from a published association decision.

## Corrections to the brief

* The five headings of Art. 17(3) are education and training, youth, sport, the operational
  costs of the national agencies (point (d)) and Programme support (point (e)); there is no
  "operating grants" heading (operating grants appear only in Art. 36(3)).
* The EUR 1.7 billion of Art. 17(2) is in constant 2018 prices (MFF Regulation 2020/2093,
  Art. 5 and Annex II), whereas the EUR 24 574 million of Art. 17(1) is in current prices: the
  two are not in the same unit. `headlineTotal` adds them only as the commonly quoted figure.
* The indicative percentages are in Art. 17(3), not a separate article; Art. 19 is about
  associated third countries, Art. 20 about non-associated ones.

## Modelling

Amounts are natural numbers of euros. Percentages are kept as per-mille (tenths of a percent),
which is exact for every figure of Art. 17(3) (83 %, 10,3 %, 1,9 %, 3,3 %, 1,5 %, and 34,6 %,
21,5 %, 15,2 %, 5,8 %, 1,8 %, 17 %, 4,1 %): each stated amount is exactly the stated share of
its base, so no rounding is needed (theorems `Heading.amount_exact`, `ETLine.amount_exact`).
Dates use `EuLaw.Time.Date`; month periods counted from an event use Regulation 1182/71
(`Reg1182_71.periodEndDate`).
-/

namespace EuLaw.Programmes.Erasmus

open EuLaw.Time

/-! ## Programme period (Arts. 1, 35 to 37) -/

/-- Art. 37: entry into force on the day of publication, OJ L 189 of 28 May 2021. -/
def entryIntoForce : Date := ⟨2021, 5, 28⟩

/-- Art. 37 second paragraph: the Regulation applies from 1 January 2021 (also Art. 35, repeal
    of Regulation 1288/2013 with effect from that date). -/
def applicationStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: the Programme covers the period of the 2021-2027 MFF; its last day. -/
def programmeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: whether a date lies within the programme period 2021-2027. -/
def inProgrammePeriod (d : Date) : Bool :=
  decide (applicationStart ≤ d) && decide (d ≤ programmeEnd)

/-- The regime governing an action, by the date on which it was initiated (Arts. 35 and 36(1)):
    actions initiated under Regulation 1288/2013 stay under it until closure. -/
inductive Regime where
  /-- Regulation (EU) No 1288/2013, the 2014-2020 Programme (Art. 36(1)). -/
  | reg1288_2013
  /-- This Regulation. -/
  | reg2021_817
  deriving DecidableEq, Repr

/-- Art. 36(1): an action keeps the regime under which it was initiated. An action initiated
    before 1 January 2021 continues under Regulation 1288/2013, whatever its later
    modification. -/
def regimeOf (initiated : Date) : Regime :=
  if initiated < applicationStart then .reg1288_2013 else .reg2021_817

/-- Art. 36(3): costs incurred in 2021 may, in duly justified cases specified in the financing
    decision, be eligible from 1 January 2021 even if incurred before the grant application
    (derogation from Art. 193(4) of the Financial Regulation, under which costs before the
    application are not eligible). -/
def costEligibleInTime (cost application : Date) (justifiedInFinancingDecision : Bool) : Bool :=
  decide (application ≤ cost) ||
    (justifiedInFinancingDecision && cost.year == 2021 && decide (applicationStart ≤ cost))

/-- Art. 36(3) second sentence: a 2021 operating grant agreement may be signed within six
    months of the start of the beneficiary's financial year. -/
def operatingGrant2021SignedInTime (financialYearStart signature : Date) : Bool :=
  decide (signature ≤ financialYearStart.addMonths 6)

/-- Art. 36(4): appropriations may be entered beyond 2027 only for the technical and
    administrative assistance of Art. 17(7), to manage actions not completed by
    31 December 2027. -/
def appropriationAllowed (budgetYear : Nat) (forArt17_7Assistance : Bool) : Bool :=
  budgetYear ≤ 2027 || forArt17_7Assistance

/-! ## Financial envelope (Art. 17(1), (2)) -/

/-- Art. 17(1): EUR 24 574 000 000 in current prices for 2021 to 2027. -/
def envelope : Nat := 24_574_000_000

/-- Art. 17(2): additional allocation of EUR 1 700 000 000 in constant 2018 prices, from the
    programme-specific adjustment of Art. 5 and Annex II of MFF Regulation 2020/2093. -/
def additionalAllocation : Nat := 1_700_000_000

/-- The commonly quoted "over EUR 26 billion": the sum of two figures in different price bases
    (current prices plus constant 2018 prices). Not a legal amount. -/
def headlineTotal : Nat := envelope + additionalAllocation

/-- The headline figure is EUR 26 274 million. -/
theorem headlineTotal_eq : headlineTotal = 26_274_000_000 := by decide

/-! ## Indicative distribution (Art. 17(3)) -/

/-- The five headings of Art. 17(3). -/
inductive Heading where
  /-- Point (a): education and training, Arts. 5 to 8. -/
  | educationTraining
  /-- Point (b): youth, Arts. 9 to 11. -/
  | youth
  /-- Point (c): sport, Arts. 12 to 14. -/
  | sport
  /-- Point (d): contribution to the operational costs of the national agencies. -/
  | nationalAgencies
  /-- Point (e): Programme support. -/
  | programmeSupport
  deriving DecidableEq, Repr

namespace Heading

/-- All headings, in the order of Art. 17(3). -/
def all : List Heading := [educationTraining, youth, sport, nationalAgencies, programmeSupport]

/-- The share of the envelope, in per-mille: 83 %, 10,3 %, 1,9 %, 3,3 % and 1,5 %. -/
def permille : Heading → Nat
  | educationTraining => 830
  | youth => 103
  | sport => 19
  | nationalAgencies => 33
  | programmeSupport => 15

/-- The amount stated in Art. 17(3), in euros. -/
def amount : Heading → Nat
  | educationTraining => 20_396_420_000
  | youth => 2_531_122_000
  | sport => 466_906_000
  | nationalAgencies => 810_942_000
  | programmeSupport => 368_610_000

/-- Point (d) is a minimum ("at least"); the other headings are indicative amounts. -/
def isFloor : Heading → Bool
  | nationalAgencies => true
  | _ => false

/-- The shares of Art. 17(3) add up to 100 %. -/
theorem permille_sum : (all.map permille).sum = 1000 := by decide

/-- Every stated amount is exactly its stated percentage of the EUR 24 574 million envelope:
    the text needs no rounding. -/
theorem amount_exact (h : Heading) : h.amount * 1000 = envelope * h.permille := by
  cases h <;> decide

/-- The five amounts of Art. 17(3) exhaust the envelope of Art. 17(1). -/
theorem amounts_sum : (all.map amount).sum = envelope := by decide

/-- Education and training receives more than all other headings together, and more than
    eight times youth. -/
theorem educationTraining_dominant :
    educationTraining.amount > youth.amount + sport.amount + nationalAgencies.amount
      + programmeSupport.amount ∧ educationTraining.amount > 8 * youth.amount := by decide

end Heading

/-! ## Education and training sub-allocation (Art. 17(3)(a)(i) to (vii)) -/

/-- The seven lines of Art. 17(3)(a). -/
inductive ETLine where
  /-- (i) higher education: Art. 5(1)(a) and Art. 6(a) in higher education. -/
  | higherEducation
  /-- (ii) vocational education and training. -/
  | vet
  /-- (iii) school education. -/
  | school
  /-- (iv) adult education. -/
  | adult
  /-- (v) Jean Monnet actions, Art. 8. -/
  | jeanMonnet
  /-- (vi) actions primarily directly managed and horizontal activities: Art. 5(2),
      Art. 6(b), (c), (d) and Art. 7. -/
  | directlyManaged
  /-- (vii) margin of flexibility usable for any action of Chapter II. -/
  | flexibility
  deriving DecidableEq, Repr

namespace ETLine

/-- All lines, in the order of the text. -/
def all : List ETLine :=
  [higherEducation, vet, school, adult, jeanMonnet, directlyManaged, flexibility]

/-- Share of the education and training amount, in per-mille: 34,6 %, 21,5 %, 15,2 %, 5,8 %,
    1,8 %, 17 % and 4,1 %. -/
def permille : ETLine → Nat
  | higherEducation => 346
  | vet => 215
  | school => 152
  | adult => 58
  | jeanMonnet => 18
  | directlyManaged => 170
  | flexibility => 41

/-- The amount stated in Art. 17(3)(a), in euros. -/
def amount : ETLine → Nat
  | higherEducation => 7_057_161_320
  | vet => 4_385_230_300
  | school => 3_100_255_840
  | adult => 1_182_992_360
  | jeanMonnet => 367_135_560
  | directlyManaged => 3_467_391_400
  | flexibility => 836_253_220

/-- Lines (i) to (vi) are minima ("at least"); line (vii), the margin, is not. -/
def isFloor : ETLine → Bool
  | flexibility => false
  | _ => true

/-- The shares of Art. 17(3)(a) add up to 100 %. -/
theorem permille_sum : (all.map permille).sum = 1000 := by decide

/-- Every stated amount is exactly its percentage of EUR 20 396 420 000. -/
theorem amount_exact (l : ETLine) :
    l.amount * 1000 = Heading.educationTraining.amount * l.permille := by
  cases l <;> decide

/-- The seven lines exhaust the education and training heading. -/
theorem amounts_sum : (all.map amount).sum = Heading.educationTraining.amount := by decide

/-- The six minima leave exactly the margin of flexibility: floors plus margin equal the
    heading. -/
theorem floors_add_margin :
    higherEducation.amount + vet.amount + school.amount + adult.amount + jeanMonnet.amount
      + directlyManaged.amount + flexibility.amount = Heading.educationTraining.amount := by
  decide

end ETLine

/-- A distribution of the education and training heading over the seven lines (for instance in
    a work programme, Art. 22). -/
structure ETAllocation where
  amt : ETLine → Nat

namespace ETAllocation

/-- Total allocated over the seven lines. -/
def total (a : ETAllocation) : Nat :=
  a.amt .higherEducation + a.amt .vet + a.amt .school + a.amt .adult + a.amt .jeanMonnet
    + a.amt .directlyManaged + a.amt .flexibility

/-- Art. 17(3)(a)(i) to (vi): every "at least" line reaches its minimum. -/
def RespectsFloors (a : ETAllocation) : Prop :=
  ETLine.higherEducation.amount ≤ a.amt .higherEducation ∧ ETLine.vet.amount ≤ a.amt .vet ∧
  ETLine.school.amount ≤ a.amt .school ∧ ETLine.adult.amount ≤ a.amt .adult ∧
  ETLine.jeanMonnet.amount ≤ a.amt .jeanMonnet ∧
  ETLine.directlyManaged.amount ≤ a.amt .directlyManaged

instance (a : ETAllocation) : Decidable a.RespectsFloors := by
  unfold RespectsFloors; infer_instance

/-- The indicative distribution of the text itself. -/
def indicative : ETAllocation := ⟨ETLine.amount⟩

/-- The indicative distribution respects its own minima. -/
theorem indicative_respectsFloors : indicative.RespectsFloors := by decide

/-- Flexibility is bounded by the margin: within the heading total, no floor line can receive
    more than its minimum plus the EUR 836 253 220 margin of point (vii). -/
theorem excess_le_margin (a : ETAllocation) (hf : a.RespectsFloors)
    (ht : a.total = Heading.educationTraining.amount) (l : ETLine) (hl : l.isFloor = true) :
    a.amt l ≤ l.amount + ETLine.flexibility.amount := by
  unfold RespectsFloors at hf
  unfold total at ht
  cases l <;> simp [ETLine.isFloor] at hl <;> simp only [ETLine.amount, Heading.amount] at hf ht ⊢ <;> omega

/-- And the margin line itself never exceeds its indicative EUR 836 253 220. -/
theorem flexibility_le_margin (a : ETAllocation) (hf : a.RespectsFloors)
    (ht : a.total = Heading.educationTraining.amount) :
    a.amt .flexibility ≤ ETLine.flexibility.amount := by
  unfold RespectsFloors at hf
  unfold total at ht
  simp only [ETLine.amount, Heading.amount] at hf ht ⊢
  omega

end ETAllocation

/-! ## Additional allocation, pro rata (Art. 17(4)) -/

/-- Art. 17(4): the additional allocation of Art. 17(2) follows the indicative distribution of
    Art. 17(3) pro rata (amounts in constant 2018 prices). -/
def additionalShare (h : Heading) : Nat := additionalAllocation * h.permille / 1000

/-- Art. 17(4) applied within the education and training heading. -/
def additionalETShare (l : ETLine) : Nat :=
  additionalShare .educationTraining * l.permille / 1000

/-- The pro rata split of the EUR 1 700 million is exact: no euro is lost to rounding. -/
theorem additionalShare_exact (h : Heading) :
    additionalShare h * 1000 = additionalAllocation * h.permille := by
  cases h <;> decide

/-- The pro rata shares exhaust the additional allocation. -/
theorem additionalShare_sum : (Heading.all.map additionalShare).sum = additionalAllocation := by
  decide

/-- Education and training gets EUR 1 411 million of the additional allocation, split exactly
    over its seven lines. -/
theorem additionalET_sum :
    additionalShare .educationTraining = 1_411_000_000 ∧
    (ETLine.all.map additionalETShare).sum = additionalShare .educationTraining := by decide

/-! ## Cumulative and alternative financing (Art. 32) -/

/-- Art. 32(2): an action funded by Erasmus+ may also receive another Union contribution,
    provided the contributions do not cover the same costs and their sum does not exceed the
    total eligible costs of the action. -/
def cumulativeFinancingOk (eligibleCosts : Nat) (contributions : List Nat)
    (sameCostsCovered : Bool) : Bool :=
  !sameCostsCovered && decide (contributions.sum ≤ eligibleCosts)

/-- Withdrawing one contribution never breaks the Art. 32(2) cap. -/
theorem cumulative_drop (e c : Nat) (cs : List Nat) (s : Bool)
    (h : cumulativeFinancingOk e (c :: cs) s = true) : cumulativeFinancingOk e cs s = true := by
  simp only [cumulativeFinancingOk, Bool.and_eq_true, decide_eq_true_eq, List.sum_cons] at h ⊢
  obtain ⟨h1, h2⟩ := h
  exact ⟨h1, by have := of_decide_eq_true h2; omega⟩

/-- Art. 32(3): the cumulative conditions for a Seal of Excellence (opening ERDF or ESF+
    support under Art. 73(4) of the Common Provisions Regulation). -/
structure SealConditions where
  /-- (a) assessed in a call for proposals under the Programme. -/
  assessedInCall : Bool
  /-- (b) meets the minimum quality requirements of that call. -/
  meetsMinimumQuality : Bool
  /-- (c) cannot be financed under that call because of budgetary constraints. -/
  notFundedForBudget : Bool
  deriving DecidableEq, Repr

/-- Art. 32(3): all three conditions are required. -/
def sealOfExcellence (c : SealConditions) : Bool :=
  c.assessedInCall && c.meetsMinimumQuality && c.notFundedForBudget

/-- A proposal funded under the call (not blocked by the budget) never gets the Seal. -/
theorem no_seal_if_funded (c : SealConditions) (h : c.notFundedForBudget = false) :
    sealOfExcellence c = false := by
  simp [sealOfExcellence, h]

/-! ## Participating countries (Arts. 19 and 20) -/

/-- The 27 Member States, ISO 3166-1 alpha-2 (Greece as `GR`). -/
def memberStates : List String :=
  ["AT", "BE", "BG", "HR", "CY", "CZ", "DK", "EE", "FI", "FR", "DE", "GR", "HU", "IE", "IT",
   "LV", "LT", "LU", "MT", "NL", "PL", "PT", "RO", "SK", "SI", "ES", "SE"]

/-- The categories of third countries that may be associated (Art. 19(1)). -/
inductive ThirdCountryCategory where
  /-- (a) EFTA members of the EEA. -/
  | eeaEfta
  /-- (b) acceding, candidate and potential candidate countries. -/
  | enlargement
  /-- (c) European Neighbourhood Policy countries. -/
  | neighbourhood
  /-- (d) any other third country, with a specific agreement. -/
  | other
  deriving DecidableEq, Repr

/-- The four conditions that Art. 19(1)(d) requires of the specific agreement. -/
structure AgreementTerms where
  /-- (i) a fair balance of contributions and benefits. -/
  fairBalance : Bool
  /-- (ii) conditions of participation, including the financial contribution. -/
  conditionsLaidDown : Bool
  /-- (iii) no decision-making power for the third country. -/
  noDecisionPower : Bool
  /-- (iv) the Union's rights to protect its financial interests. -/
  protectsFinancialInterests : Bool
  deriving DecidableEq, Repr

/-- A candidate association of a third country. -/
structure AssociationCase where
  category : ThirdCountryCategory
  /-- The agreement or decision under which the country takes part is in force. -/
  agreementInForce : Bool
  terms : AgreementTerms
  /-- Art. 19(2): participation in the Programme in its entirety. -/
  entireProgramme : Bool
  /-- Art. 19(2): the country fulfils all obligations imposed on Member States. -/
  fulfilsMemberStateObligations : Bool
  deriving DecidableEq, Repr

/-- Art. 19: whether a third country is associated. Categories (a) to (c) follow their own
    framework agreements; category (d) also needs the four guarantees of point (d). Art. 19(2)
    applies to every category. -/
def isAssociated (c : AssociationCase) : Bool :=
  c.agreementInForce && c.entireProgramme && c.fulfilsMemberStateObligations &&
    (c.category != .other ||
      (c.terms.fairBalance && c.terms.conditionsLaidDown && c.terms.noDecisionPower &&
        c.terms.protectsFinancialInterests))

/-- Art. 19(2): no partial association, whatever the category. -/
theorem no_partial_association (c : AssociationCase) (h : c.entireProgramme = false) :
    isAssociated c = false := by
  simp [isAssociated, h]

/-- Art. 19(1)(d)(iii): an agreement giving the third country decision-making power cannot
    associate it under point (d). -/
theorem no_decision_power (c : AssociationCase) (hc : c.category = .other)
    (h : c.terms.noDecisionPower = false) : isAssociated c = false := by
  simp [isAssociated, hc, h]

/-- Third countries associated on 10 December 2026 (Erasmus+ Programme Guide): IS, LI, NO
    (Art. 19(1)(a)) and MK, RS, TR (Art. 19(1)(b)). -/
def associated2026 : List String := ["IS", "LI", "NO", "MK", "RS", "TR"]

/-- Announced associations from 2027 (assumption: from 1 January 2027): Switzerland and the
    United Kingdom. -/
def associatedFrom2027 : List String := ["CH", "GB"]

/-- The country's status in the Programme on a date (2021 to 2027). -/
inductive Status where
  | memberState
  | associated
  | nonAssociated
  deriving DecidableEq, Repr

/-- Status of a country on a date. Association is modelled from the start of the Programme for
    the 2026 list; the six countries were associated in the course of 2021 and 2022 with effect
    for the whole Programme. -/
def statusOn (d : Date) (iso : String) : Status :=
  if memberStates.contains iso then .memberState
  else if associated2026.contains iso then .associated
  else if associatedFrom2027.contains iso && decide (⟨2027, 1, 1⟩ ≤ d) then .associated
  else .nonAssociated

/-- Art. 2(26) and (27): Member States and associated countries have national authorities and
    agencies; non-associated countries do not. -/
def hasNationalAgency (d : Date) (iso : String) : Bool := statusOn d iso != .nonAssociated

/-! ## Actions and who may take part (Arts. 3, 5 to 14, 20, 21) -/

/-- The three fields of the Programme (Chapters II, III, IV). -/
inductive Field where
  | educationTraining
  | youth
  | sport
  deriving DecidableEq, Repr

/-- The actions of the Programme. -/
inductive Action where
  /-- Key action 1, learning mobility (Arts. 5, 9, 12). -/
  | ka1 (f : Field)
  /-- Key action 2, cooperation among organisations (Arts. 6, 10, 13). -/
  | ka2 (f : Field)
  /-- Key action 3, policy development (Arts. 7, 11, 14). -/
  | ka3 (f : Field)
  /-- Art. 8(a): Jean Monnet in higher education. -/
  | jeanMonnetHigherEducation
  /-- Art. 8(b): Jean Monnet in other fields of education and training. -/
  | jeanMonnetOther
  /-- Art. 8(c): support to the six designated institutions. -/
  | jeanMonnetInstitutions
  deriving DecidableEq, Repr

/-- Art. 8(c): the institutions pursuing an aim of European interest. -/
def designatedInstitutions : List String :=
  ["European University Institute, Florence (incl. School of Transnational Governance)",
   "College of Europe (Bruges and Natolin)",
   "European Institute of Public Administration, Maastricht",
   "Academy of European Law, Trier",
   "European Agency for Special Needs and Inclusive Education, Odense",
   "International Centre for European Training, Nice"]

/-- Art. 17(3): the heading that finances an action (key actions are financed by the heading of
    their field; Jean Monnet by education and training, line (v)). -/
def Action.heading : Action → Heading
  | .ka1 .educationTraining | .ka2 .educationTraining | .ka3 .educationTraining => .educationTraining
  | .ka1 .youth | .ka2 .youth | .ka3 .youth => .youth
  | .ka1 .sport | .ka2 .sport | .ka3 .sport => .sport
  | .jeanMonnetHigherEducation | .jeanMonnetOther | .jeanMonnetInstitutions => .educationTraining

/-- Art. 20: the actions that may be opened to legal entities from non-associated third
    countries: Arts. 5 to 7, Art. 8(a) and (b), Arts. 9 to 14. Only Art. 8(c) is left out. -/
def Action.openableToNonAssociated : Action → Bool
  | .jeanMonnetInstitutions => false
  | _ => true

/-- Arts. 20 and 21(1): whether a legal entity established in `iso` may take part in an action
    on date `d`. Entities must be active in education and training, youth or sport
    (Art. 21(1)); entities from non-associated countries only in duly justified cases in the
    Union's interest and only for openable actions (Art. 20). -/
def entityMayParticipate (d : Date) (iso : String) (a : Action) (activeInFields : Bool)
    (justifiedInUnionInterest : Bool) : Bool :=
  activeInFields &&
    match statusOn d iso with
    | .memberState | .associated => true
    | .nonAssociated => justifiedInUnionInterest && a.openableToNonAssociated

/-- Art. 20 is an exception: without a justification in the Union's interest, entities from
    non-associated countries never take part. -/
theorem nonAssociated_needs_justification (d : Date) (iso : String) (a : Action) (act : Bool)
    (h : statusOn d iso = .nonAssociated) :
    entityMayParticipate d iso a act false = false := by
  simp [entityMayParticipate, h]

/-- Support to the Art. 8(c) institutions is never open to non-associated countries. -/
theorem institutions_closed (d : Date) (iso : String) (act j : Bool)
    (h : statusOn d iso = .nonAssociated) :
    entityMayParticipate d iso .jeanMonnetInstitutions act j = false := by
  simp [entityMayParticipate, h, Action.openableToNonAssociated]

/-- Art. 2(20) and (17): an action is transnational if it involves at least two distinct
    countries that are Member States or associated countries, and international if it involves
    at least one non-associated third country. -/
def programmeCountries (d : Date) (countries : List String) : List String :=
  (countries.eraseDups).filter (fun c => statusOn d c != .nonAssociated)

/-- Art. 2(20): transnational. -/
def transnational (d : Date) (countries : List String) : Bool :=
  (programmeCountries d countries).length ≥ 2

/-- Art. 2(17): international. -/
def international (d : Date) (countries : List String) : Bool :=
  countries.any (fun c => statusOn d c == .nonAssociated)

/-- A single-country action is never transnational. -/
theorem single_not_transnational (d : Date) (c : String) : transnational d [c] = false := by
  unfold transnational programmeCountries
  have h1 : [c].eraseDups = [c] := by simp [List.eraseDups_cons, List.eraseDups_nil]
  have h2 := List.length_filter_le (fun x => statusOn d x != .nonAssociated) [c]
  rw [h1]
  simp only [List.length_singleton] at h2
  exact decide_eq_false (by omega)

/-! ## Definitions with a threshold (Art. 2(6)) and capacity (Art. 21(3)) -/

/-- Art. 2(6): "young people" are individuals aged between 13 and 30, read inclusively (an age
    in completed years from 13 to 30). -/
def isYoungPerson (age : Nat) : Bool := 13 ≤ age && age ≤ 30

/-- Revenue of one year. -/
structure YearRevenue where
  fromPublicSources : Nat
  total : Nat
  deriving DecidableEq, Repr

/-- Over 50 % of the year's revenue comes from public sources (strictly more than half). -/
def YearRevenue.mostlyPublic (r : YearRevenue) : Bool := 2 * r.fromPublicSources > r.total

/-- Art. 21(3): public legal entities, and organisations that received over 50 % of their
    annual revenue from public sources over the last two years, are deemed to have the
    financial, professional and administrative capacity, without further documentation.
    Reading adopted: "annual revenue ... over the last two years" means each of the two years.
    -/
def presumedCapable (publicLegalEntity : Bool) (lastYear yearBefore : YearRevenue) : Bool :=
  publicLegalEntity || (lastYear.mostlyPublic && yearBefore.mostlyPublic)

/-- The alternative reading: over 50 % of the two years' revenue taken together. -/
def presumedCapableAggregate (publicLegalEntity : Bool) (y1 y2 : YearRevenue) : Bool :=
  publicLegalEntity ||
    2 * (y1.fromPublicSources + y2.fromPublicSources) > y1.total + y2.total

/-- The per-year reading is the stricter one: it implies the aggregate reading. -/
theorem presumedCapable_aggregate (p : Bool) (y1 y2 : YearRevenue)
    (h : presumedCapable p y1 y2 = true) : presumedCapableAggregate p y1 y2 = true := by
  simp only [presumedCapable, presumedCapableAggregate, YearRevenue.mostlyPublic,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  rcases h with h | ⟨h1, h2⟩
  · exact Or.inl h
  · exact Or.inr (by omega)

/-- The converse fails: an organisation 90 % publicly funded last year and 40 % the year
    before passes the aggregate reading only. -/
theorem readings_differ :
    presumedCapableAggregate false ⟨90, 100⟩ ⟨40, 100⟩ = true ∧
    presumedCapable false ⟨90, 100⟩ ⟨40, 100⟩ = false := by decide

/-- Art. 16(3): grounds for rejecting an application. -/
inductive RejectionGround where
  /-- Ineligibility, exclusion or insufficient quality under the call. -/
  | callCriteria
  /-- The costs of measures to facilitate or support inclusion. -/
  | inclusionCosts
  deriving DecidableEq, Repr

/-- Art. 16(3): inclusion costs shall not justify the rejection of an application. -/
def RejectionGround.valid : RejectionGround → Bool
  | .callCriteria => true
  | .inclusionCosts => false

/-! ## Dates and time limits (Arts. 15, 24, 26, 28, 33) -/

/-- Art. 26(1): Member States notify their national authority by 29 June 2021. -/
def nationalAuthorityDeadline : Date := ⟨2021, 6, 29⟩

/-- Art. 26(3): the national authority designates the national agency by 29 August 2021. -/
def nationalAgencyDeadline : Date := ⟨2021, 8, 29⟩

/-- Art. 15: the Commission develops the framework of inclusion measures by
    29 November 2021. -/
def inclusionFrameworkDeadline : Date := ⟨2021, 11, 29⟩

/-- Art. 24(3): Member States report on implementation and impact by 31 May 2024. -/
def memberStateReportDeadline : Date := ⟨2024, 5, 31⟩

/-- Art. 24(2): interim evaluation, with the final evaluation of the 2014-2020 Programme, no
    later than 31 December 2024. -/
def interimEvaluationDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 24(5): final evaluation of the Programme no later than 31 December 2031. -/
def finalEvaluationDeadline : Date := ⟨2031, 12, 31⟩

/-- The deadlines follow one another in the order the text implies: authority, agency,
    inclusion framework, national reports (which feed the interim evaluation), interim
    evaluation, end of programme, final evaluation; all after entry into force. -/
theorem deadlines_ordered :
    entryIntoForce < nationalAuthorityDeadline ∧
    nationalAuthorityDeadline < nationalAgencyDeadline ∧
    nationalAgencyDeadline < inclusionFrameworkDeadline ∧
    inclusionFrameworkDeadline < memberStateReportDeadline ∧
    memberStateReportDeadline < interimEvaluationDeadline ∧
    interimEvaluationDeadline < programmeEnd ∧
    programmeEnd < finalEvaluationDeadline := by decide

/-- The interim evaluation falls inside the programme period; the final evaluation four years
    after its end. -/
theorem evaluations_placement :
    inProgrammePeriod interimEvaluationDeadline = true ∧
    inProgrammePeriod finalEvaluationDeadline = false ∧
    finalEvaluationDeadline.year = programmeEnd.year + 4 := by decide

/-- Art. 28(2): the Commission accepts, conditionally accepts or rejects the designation of a
    national agency within two months of receiving the ex ante compliance assessment (period
    computed under Regulation 1182/71, `hol` being the Commission's public holidays). -/
def designationDecisionDeadline (hol : List Date) (receipt : Date) : Date :=
  Reg1182_71.periodEndDate hol receipt (.months 2)

/-- Art. 26(12): revocation of a national agency's mandate for a reason other than those of
    Art. 26(11) must be notified at least six months before the envisaged termination. -/
def revocationNoticeInTime (notice termination : Date) : Bool :=
  decide (notice.addMonths 6 ≤ termination)

/-- Art. 33(6): end of the objection period for a delegated act (Arts. 3 and 23): two months
    from notification, extended by two months at the initiative of Parliament or Council. -/
def objectionPeriodEnd (hol : List Date) (notification : Date) (extended : Bool) : Date :=
  Reg1182_71.periodEndDate hol notification (.months (if extended then 4 else 2))

/-- Art. 33(6): whether a delegated act enters into force: no objection within the period, or
    both institutions declare before its expiry that they will not object. The result is the
    earliest date of entry into force, if any. -/
def delegatedActEntry (hol : List Date) (notification : Date) (extended : Bool)
    (objection : Bool) (bothDeclaredNoObjection : Option Date) : Option Date :=
  if objection then none
  else match bothDeclaredNoObjection with
    | some d => if d ≤ objectionPeriodEnd hol notification extended then some d
                else some (objectionPeriodEnd hol notification extended)
    | none => some (objectionPeriodEnd hol notification extended)

/-- An objection blocks the delegated act. -/
theorem objection_blocks (hol : List Date) (n : Date) (e : Bool) (b : Option Date) :
    delegatedActEntry hol n e true b = none := by
  simp [delegatedActEntry]

end EuLaw.Programmes.Erasmus
