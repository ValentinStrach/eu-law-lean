import EuLawLean.Competition.Antitrust
import EuLawLean.Institutions.Population2026
import EuLawLean.Time.Reg1182_71

/-!
# Competition in inland transport, Council Regulation (EC) No 169/2009

Source: <https://eur-lex.europa.eu/eli/reg/2009/169/oj>, OJ L 61, 5 March 2009, pp. 1-5.
Codified text 32009R0169, checked against EUR-Lex and the English CELLAR text on
12 December 2026. No subsequent consolidation or amending act was identified.
Art. 81 EC is now Art. 101 TFEU. As in `Competition.Antitrust`, an agreement includes
a decision by an association of undertakings or a concerted practice.

The scope test (Art. 1), the technical exception (Art. 2) and the group exemption
(Art. 3) answer different questions. Neither negative test establishes an infringement.
Objects, effects, operational links and the relevant transport market are findings of
fact. Evaluate one mode and one grouping at a time. Each member's entire capacity is
counted once, in whole kilograms, including capacity outside the joint service. We take
the grouping total to be their sum. The mode and the existence of an actual grouping
are inputs. The model does not allocate capacity across mixed fleets.
-/

namespace EuLaw.Transport.InlandCompetition

open EuLaw.Competition.Antitrust (Agreement Conduct Exemption)
open EuLaw.Institutions (MemberState)
open EuLaw.Time (Date)
open EuLaw.Time.Reg1182_71 (Period periodEnd)

/-- Art. 1 covers three fields of transport. Art. 3(1) singles out only two of them. -/
inductive Mode where
  | rail | road | inlandWaterway | other
  deriving DecidableEq, Repr

/-- Art. 3(1), first subparagraph (i), (ii) and second subparagraph.
Both ceilings refer to carrying capacity, irrespective of how much is actually carried. -/
structure Limits where
  totalKg : Nat
  memberKg : Nat
  deriving DecidableEq, Repr

/-- Art. 3(1). Convert the statutory metric tonnes to kg without rounding down loads.
The absence of a schedule (in particular for rail) rules out this exemption. -/
def limits : Mode → Option Limits
  | .road => some ⟨10_000 * 1000, 1_000 * 1000⟩
  | .inlandWaterway => some ⟨500_000 * 1000, 50_000 * 1000⟩
  | .rail | .other => none

/-- Art. 3(1). Both comparisons are inclusive. Equal capacities on the roster belong
to distinct undertakings and must be counted with multiplicity. -/
def Limits.fits (l : Limits) (kg : List Nat) : Bool :=
  decide (kg.sum ≤ l.totalKg) && kg.all (fun k => k ≤ l.memberKg)

/-- Art. 3(1). Checking the total and the average would miss an oversized member. -/
theorem Limits.fits_iff (l : Limits) (kg : List Nat) :
    l.fits kg = true ↔ kg.sum ≤ l.totalKg ∧ ∀ k ∈ kg, k ≤ l.memberKg := by
  simp [fits, List.all_eq_true]

/-- Art. 3(1). A new undertaking can join a group within the ceilings exactly up to
the smaller of the remaining collective capacity and the individual limit. -/
theorem Limits.admission (l : Limits) {kg : List Nat} (h : l.fits kg = true) (k : Nat) :
    l.fits (k :: kg) = true ↔ k ≤ min (l.totalKg - kg.sum) l.memberKg := by
  obtain ⟨ht, hm⟩ := (l.fits_iff kg).mp h
  rw [fits_iff, List.sum_cons, List.forall_mem_cons]
  constructor
  · rintro ⟨hs, hk, _⟩
    omega
  · intro hk
    exact ⟨by omega, by omega, hm⟩

/-- Art. 3(1). Reordering the same roster cannot change the capacity result. -/
theorem Limits.reorder (l : Limits) {xs ys : List Nat} (p : xs.Perm ys) :
    l.fits xs = true ↔ l.fits ys = true := by
  have hs : xs.sum = ys.sum := by
    induction p with
    | nil => rfl
    | cons _ _ ih => simp [ih]
    | swap => simp [Nat.add_left_comm]
    | trans _ _ h₁ h₂ => exact h₁.trans h₂
  simp only [fits_iff, hs, p.mem_iff]

/-- Art. 3(1)(a),(b). The first case covers formation and operation of a transport
group for carrying on transport activities. The second covers joint financing or
acquisition of transport equipment or supplies for such a group. -/
inductive Purpose where
  | runTransportGroup
  | jointEquipment (directlyRelated necessaryForJointOperations : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1)(b). A direct link to the transport service and operational necessity
are cumulative for the financing or acquisition route. -/
def Purpose.qualifies : Purpose → Bool
  | .runTransportGroup => true
  | .jointEquipment linked necessary => linked && necessary
  | .other => false

/-- Art. 3(1). One grouping of transport undertakings and the purpose of the agreement. -/
structure Grouping where
  mode : Mode
  membersKg : List Nat
  purpose : Purpose
  deriving Repr

/-- Art. 3(1). Substantive group conditions, also used to assess amendments under
Art. 5(2). An empty roster supplies no evidence of a grouping. -/
def Grouping.qualifies (g : Grouping) : Bool :=
  g.purpose.qualifies && !g.membersKg.isEmpty && (limits g.mode).any (·.fits g.membersKg)

/-- Art. 3(1). Only an agreement within Art. 81(1) EC needs this exemption. -/
def Grouping.exempt (g : Grouping) (a : Agreement) : Bool :=
  a.caught && g.qualifies

/-- Art. 3(1). Rail has no group exemption, even for arbitrarily small undertakings. -/
theorem rail_never_exempt (a : Agreement) (kg : List Nat) (p : Purpose) :
    (Grouping.mk .rail kg p).exempt a = false := by
  simp [Grouping.exempt, Grouping.qualifies, limits, Option.any]

/-- Art. 3(1) and recital 8. Register this block exemption without discarding any
independent basis for exemption already established under the Treaty. -/
def Grouping.applyExemption (g : Grouping) (a : Agreement) : Agreement :=
  { a with blockExempted := a.blockExempted || g.exempt a }

/-- Art. 3(1) and recital 8. Failure of either ceiling leaves the ordinary assessment
intact. In particular failure does not rule out an individual Art. 81(3) exemption. -/
theorem Grouping.prohibited_iff (g : Grouping) (a : Agreement) :
    (g.applyExemption a).prohibited = true ↔ a.prohibited = true ∧ g.qualifies = false := by
  simp only [applyExemption, exempt, Agreement.prohibited, Agreement.exempt, Agreement.caught]
  cases a.restriction <;> cases a.affectsTrade <;> cases g.qualifies <;> simp

/-- Art. 3(2). An order to end the incompatible effects is possible in the particular
case. The assessment concerns implementation. `none` means there is no such finding.
In a supplied assessment a false condition means an established failure. This test
neither makes the order compulsory nor withdraws the exemption automatically. -/
def Grouping.mayRequireCessation (g : Grouping) (a : Agreement)
    (effects : Option Exemption) : Bool :=
  g.exempt a && effects.any (fun e => !e.met)

/-- Art. 3(2). An intervention presupposes both the paragraph 1 exemption and
an identified incompatibility in implementation. -/
theorem Grouping.intervention_iff (g : Grouping) (a : Agreement) (effects : Option Exemption) :
    g.mayRequireCessation a effects = true ↔
      g.exempt a = true ∧ ∃ e, effects = some e ∧ e.met = false := by
  cases effects <;> simp [mayRequireCessation, Option.any]

/-! ## Art. 1. Scope -/

/-- Art. 1. Each object or effect of the coordination is assessed separately.
The last substantive category refers back to the grouping in Art. 3. -/
inductive Aim where
  | fixRatesOrConditions
  | limitOrControlSupply
  | shareMarkets
  | technicalImprovementOrCooperation
  | jointEquipment (membersKg : List Nat) (directlyRelated necessary : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 1, first sentence. For joint equipment we read the cross-reference as
requiring an Art. 3(1) grouping, including the capacity conditions. This does not
restrict the independent scope grounds, e.g. market sharing. -/
def Aim.covered (m : Mode) : Aim → Bool
  | .jointEquipment kg linked necessary =>
    (Grouping.mk m kg (.jointEquipment linked necessary)).qualifies
  | .other => false
  | _ => true

/-- Art. 1. Objects and effects of one agreement, decision, concerted practice or
ancillary operation. An independent commercial purpose is listed separately. -/
structure Features where
  objects : List Aim
  effects : List Aim
  deriving Repr

/-- Art. 1. Ancillary service providers face the same object-or-effect test.
For the unilateral limb we follow the English text on abuse in the transport market. -/
inductive Subject where
  | agreement (facts : Features)
  | ancillaryOperation (facts : Features)
  | unilateral (conduct : Conduct)
  deriving Repr

/-- Art. 1. Scope alone does not establish an effect on inter-State trade, a breach
of the Treaty or the availability of either special rule. -/
def inScope (m : Mode) (s : Subject) : Bool :=
  m != .other && match s with
    | .agreement f | .ancillaryOperation f =>
      f.objects.any (Aim.covered m) || f.effects.any (Aim.covered m)
    | .unilateral c => c.dominant && c.abuse

/-- Art. 1, second sentence. Ancillary operations inherit exactly the same scope
grounds as the corresponding agreements. -/
theorem ancillary_scope (m : Mode) (f : Features) :
    inScope m (.ancillaryOperation f) = inScope m (.agreement f) := rfl

/-! ## Art. 2. Technical agreements -/

/-- Art. 2(1)(c). Types of operations organised and carried out jointly. -/
inductive Operation where
  | successive | complementary | substitute | combined | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(c). Inclusive terms, including special competitive rates, must be
for the very operations concerned. For a through rate we apply the reading in
Case T-229/94 Deutsche Bahn v Commission, EU:T:1997:155, paras. 37-39, on the
predecessor provision mapped by Annex II. A whole-journey price can include common
competitive adjustments by the operators on that route, provided each retains
autonomy over its own tariffs. -/
inductive Pricing where
  | noRateAgreement
  | throughRate (wholeJourney onlyRouteOperators tariffAutonomy : Bool)
  | independentPriceFixing
  deriving DecidableEq, Repr

/-- Art. 2(1)(c). A separate price pact or an unrestricted joint tariff policy
is outside the technical exception (T-229/94, paras. 37-39). -/
def Pricing.permitted : Pricing → Bool
  | .noRateAgreement => true
  | .throughRate whole operators autonomy => whole && operators && autonomy
  | .independentPriceFixing => false

/-- Art. 2(1)(a)-(g). The facts of each technique used in the agreement.
Standardisation concerns equipment, transport supplies, vehicles or fixed installations.
Exchange or pooling concerns staff, equipment, vehicles or fixed installations. -/
inductive Technique where
  | standardisation
  | exchangeOrPooling (forTransportServices : Bool)
  | organiseAndRun (operation : Operation) (pricing : Pricing)
  | routing (singleMode mostRationalOperationally : Bool)
  | coordinateTimetables (connectingRoutes : Bool)
  | groupSingleConsignments
  | uniformTariffRules (setsRatesOrConditions : Bool)
  | other
  deriving Repr

/-- Art. 2(1)(a)-(g). Point (g) concerns tariff structure and application.
Its proviso does not remove point (c)'s permission for linked inclusive terms. -/
def Technique.listed : Technique → Bool
  | .standardisation | .groupSingleConsignments => true
  | .exchangeOrPooling forServices => forServices
  | .organiseAndRun operation pricing =>
    operation != .other && pricing.permitted
  | .routing single rational => single && rational
  | .coordinateTimetables connecting => connecting
  | .uniformTariffRules fixesTerms => !fixesTerms
  | .other => false

/-- Art. 2(1) and recital 7. A positive technical finding is required, with no
separate non-technical aim. The empty list proves nothing. -/
def solelyTechnical (aims : List Aim) : Bool :=
  !aims.isEmpty && aims.all (· == .technicalImprovementOrCooperation)

/-- Art. 2(1). Both object and effect must be solely technical. For an indivisible
arrangement we require all means relied on to fall within the list. Separability
of provisions is a factual input to the choice of agreement being tested. -/
def technicalException (m : Mode) (f : Features) (means : List Technique) : Bool :=
  m != .other && solelyTechnical f.objects && solelyTechnical f.effects &&
  !means.isEmpty && means.all Technique.listed

/-- Arts. 1 and 2(1). A successful technical exception always concerns an
agreement within scope, even without any independent market restriction. -/
theorem technical_in_scope (m : Mode) (f : Features) (means : List Technique)
    (h : technicalException m f means = true) : inScope m (.agreement f) = true := by
  simp only [technicalException, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨hm, ho⟩, _⟩, _⟩, _⟩ := h
  simp only [inScope, hm, Bool.true_and, Bool.or_eq_true]
  left
  cases hs : f.objects with
  | nil => simp [solelyTechnical, hs] at ho
  | cons a rest =>
    simp [solelyTechnical, hs] at ho
    simp [ho.1, Aim.covered]

/-- Art. 2(1)(g). Adding even one tariff rule that sets transport rates or
conditions defeats the exception for the whole indivisible arrangement. -/
theorem rate_setting_excluded (m : Mode) (f : Features) (means : List Technique)
    (h : Technique.uniformTariffRules true ∈ means) :
    technicalException m f means = false := by
  have bad : means.all Technique.listed = false :=
    List.all_eq_false.mpr ⟨_, h, by decide⟩
  simp [technicalException, bad]

/-- Art. 2(2). The possible directions of a Commission proposal to the Council. -/
inductive ListChange where
  | extension | reduction
  deriving DecidableEq, Repr

/-- Art. 2(2). Where appropriate the Commission must submit a proposal. Submission
does not by itself alter the list applied by `technicalException`. -/
def proposalDutyMet (appropriate : Bool) (submittedToCouncil : Option ListChange) : Bool :=
  !appropriate || submittedToCouncil.isSome

/-! ## Arts. 4 and 5. Codification and transitional provisions -/

/-- Art. 5(1). The twentieth day after publication (OJ L 61, 5 March 2009), with
no working-day adjustment for entry into force (Regulation 1182/71, Art. 4(1)). -/
def entryIntoForce : Date :=
  Date.ofDays (Period.lastDay ⟨2009, 3, 5⟩ (.days 20))

/-- Art. 5(1). The repeal and the new regulation take effect on 25 March 2009. -/
theorem entry_date : entryIntoForce = ⟨2009, 3, 25⟩ := by decide

/-- Art. 4, first paragraph and Annex I, Part A. Status of Regulation 1017/68 for
a given decision. The surviving provision is Art. 13(3) of that earlier regulation. -/
inductive LegacyStatus where
  | beforeRepeal | onlyArticle13_3 | repealed
  deriving DecidableEq, Repr

/-- Art. 4, first paragraph. The adoption cutoff is strict. The decision remains
valid through its specified expiry day (Regulation 1182/71, Art. 4(3)). -/
def legacyStatus (onDate : Date) (underOldArticle5 : Bool) (adopted expiry : Date) :
    LegacyStatus :=
  if onDate < entryIntoForce then .beforeRepeal
  else if underOldArticle5 && decide (adopted < (⟨2004, 5, 1⟩ : Date)) &&
      decide (onDate ≤ expiry) then .onlyArticle13_3
  else .repealed

/-- Art. 4, first paragraph. No decision adopted on or after the cutoff benefits
from the saving, even if its expiry falls after the repeal. -/
theorem no_late_saving (onDate adopted expiry : Date) (oldArt5 : Bool)
    (h : entryIntoForce ≤ onDate) (ha : (⟨2004, 5, 1⟩ : Date) ≤ adopted) :
    legacyStatus onDate oldArt5 adopted expiry = .repealed := by
  have hn : ¬ onDate < entryIntoForce := Nat.not_lt.mpr h
  have hc : ¬ adopted < (⟨2004, 5, 1⟩ : Date) := Nat.not_lt.mpr ha
  simp [legacyStatus, hn, hc]

/-- Art. 4, second paragraph and Annex II. Read a reference to Regulation 1017/68
as a reference to the corresponding provision here. After the paragraph number,
the numeric fields denote subparagraph, introductory phrase and indent in order.
Only rows with a successor are returned. Old Art. 31 has none, and the new Art. 4
and Annexes I and II have no predecessor. -/
def successor (oldReference : String) : Option String :=
  List.lookup oldReference
    [("1", "1"), ("3", "2"),
     ("4(1).1.1.1", "3(1)(a)"), ("4(1).1.1.2", "3(1)(b)"),
     ("4(1).1.2.1", "3(1)(i)"), ("4(1).1.2.2", "3(1)(ii)"),
     ("4(1).2", "3(1).2"), ("4(2)", "3(2)"),
     ("30(1)", "5(1)"), ("30(3).2", "5(2)")]

/-- Art. 5(2). Only the two listed accession cohorts can trigger the historical
rule. Dates from <https://commission.europa.eu/topics/enlargement/together-eu_en>. -/
def relevantAccession : MemberState → Option Date
  | .austria | .finland | .sweden => some ⟨1995, 1, 1⟩
  | .czechia | .estonia | .cyprus | .latvia | .lithuania | .hungary | .malta
  | .poland | .slovenia | .slovakia => some ⟨2004, 5, 1⟩
  | _ => none

/-- Art. 5(2). Facts at accession and the terms of the agreement after amendment.
The causal connection between accession and Art. 81(1) coverage is assessed externally. -/
structure ExistingAgreement where
  existedAtAccession : Bool
  caughtBecauseOfAccession : Bool
  alreadyUnderEEA53_1 : Bool
  amendedOn : Date
  asAmended : Grouping
  deriving Repr

/-- Art. 5(2). The six-month period excludes the event day and includes its final
working day under Art. 3 of Regulation 1182/71. Supply the applicable public holidays.
The amended arrangement must meet the Art. 3(1) conditions, including both ceilings. -/
def accessionException (state : MemberState) (holidays : List Date)
    (a : ExistingAgreement) : Bool :=
  (relevantAccession state).any fun d =>
    a.existedAtAccession && a.caughtBecauseOfAccession && !a.alreadyUnderEEA53_1 &&
    decide (d < a.amendedOn) && decide (a.amendedOn.toDays ≤ periodEnd holidays d (.months 6)) &&
    a.asAmended.qualifies

/-- Art. 5(2), second subparagraph. Prior EEA coverage bars the accession exception
independently of the timing of the amendment and the revised carrying capacity. -/
theorem eea_excluded (state : MemberState) (holidays : List Date) (a : ExistingAgreement)
    (h : a.alreadyUnderEEA53_1 = true) :
    accessionException state holidays a = false := by
  unfold accessionException
  cases relevantAccession state <;> simp [Option.any, h]

end EuLaw.Transport.InlandCompetition
