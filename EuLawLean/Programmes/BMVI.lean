import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Programmes.CERV
import EuLawLean.Regional.CPR2021
import EuLawLean.Migration.ReturnBorderProcedure

/-!
# Border Management and Visa Instrument (BMVI): Regulation (EU) 2021/1148

Regulation (EU) 2021/1148 of the European Parliament and of the Council of 7 July 2021
establishing, as part of the Integrated Border Management Fund, the Instrument for Financial
Support for Border Management and Visa Policy, OJ L 251, 15.7.2021, p. 48,
ELI <http://data.europa.eu/eli/reg/2021/1148/oj>.

Version used: the consolidated text `02021R1148-20260612`, retrieved from CELLAR. CELLAR records
one amending act, Regulation (EU) 2024/1349 (return border procedure, OJ L, 2024/1349,
22.5.2024), whose Art. 9 inserts the "solidarity action" (Art. 2(11)), external assigned revenue
for solidarity actions (Art. 10(3)), the 100 % rate for them (Art. 12(7a)), the reporting item
(Art. 29(2)(aa)) and Annex II point 1(h); it applies from 12 June 2026 and is already in the
consolidated text. No later amending act and no corrigendum is recorded. Whether later acts
reallocate money to or from the Instrument without amending its text was not checked. Pending
proposals were not checked against their text; none is modelled. No judgment of the Court of
Justice is linked to the Regulation by CELLAR; none is cited.

Amounts are in euro cents, rates in basis points.

## Checked figures and rules

* Art. 1: the Instrument runs from 1 January 2021 to 31 December 2027, as part of the Integrated
  Border Management Fund (with Regulation (EU) 2021/1077).
* Art. 3(2): two specific objectives, (a) European integrated border management and (b) the
  common visa policy; Art. 3(1) is the policy objective (large-scale IT systems, Annex III
  point 3, Annex VII point (c)).
* Art. 5(4): actions at internal borders where controls have not been lifted (Annex III
  point 1(a) actions), actions on the temporary reintroduction of internal border control and
  actions primarily for customs control are ineligible, except in an emergency situation.
* Art. 7(1): envelope EUR 5 241 000 000 in current prices. Art. 7(2) and (4): an additional
  EUR 1 000 000 000 in constant 2018 prices (Art. 5 of Regulation 2020/2093), to the thematic
  facility. Art. 7(3): EUR 3 668 000 000 for the programmes, of which EUR 200 568 000 for the
  Special Transit Scheme, and EUR 1 573 000 000 for the thematic facility; the split adds up
  exactly (`budget_split`). Art. 7(5): technical assistance up to 0,52 % of the envelope
  (EUR 27 253 200). Art. 7(7): transfers of up to 5 % of a Member State's initial allocation
  from a fund under Regulation 2021/1060, used for that Member State.
* Art. 8(1) and (2): the thematic facility's three components; only emergency assistance is
  free of the Annex III list. Art. 8(4) and (5): no selection of projects put in doubt by a
  reasoned opinion under Art. 258 TFEU. Art. 8(7): financing decisions by examination procedure.
* Art. 10(1): EUR 3 057 000 000 under Annex I and EUR 611 000 000 for the mid-term adjustment;
  they add up to the programmes' amount (`programmes_split`). Art. 10(2): the unallocated part of
  the mid-term amount may go to the thematic facility.
* Art. 11(1): pre-financing instalments 4 % (2021), 3 % (2022) and 5 % (2023 to 2026), 27 % in
  total; Art. 11(2): for a programme adopted after 1 July 2021 the earlier instalments are paid in
  the year of adoption.
* Art. 12: maximum Union contribution 75 % (1); 90 % for specific actions (2) and Annex IV
  actions (3); 100 % for operating support including the Special Transit Scheme (4), for
  Art. 85(2) and (3) of Regulation 2018/1240 (5), emergency assistance (6), technical assistance
  at the initiative of Member States (7) and solidarity actions (7a, reused from
  `ReturnBorderProcedure`); the base is the total or the public contribution (9).
* Art. 13(2) and (3): at least 10 % of the Art. 10(1) resources to the visa objective unless a
  detailed explanation is given. Art. 13(14): equipment only eligible if the Frontex standards are
  met, large-scale equipment registered in the technical equipment pool, complementary use at
  most 30 % of the period of use.
* Art. 14(1): mid-term allocation in 2024, effective 1 January 2025, on the criteria of Annex I
  point 1(c) and points 2 to 10; Art. 14(2): exclusion of a Member State where at least 10 % of
  the initial allocation is not covered by payment applications.
* Art. 15: specific-action funding is earmarked and not used for other actions unless approved.
* Art. 16(1): operating support up to 33 % of the programme allocation; Art. 17(3): Lithuania
  may use the Special Transit Scheme amount for operating support in addition. Annex VII: eligible
  operating costs per objective.
* Art. 18(2) and (10): management verifications by the managing authority are not required for
  international organisations that submit the documents, unless one of the three exceptions
  applies; Art. 18(7): accounts by 15 October.
* Art. 20: eligible entities; natural persons excluded; third-country entities only in a
  consortium of at least two independent entities, one established in a Member State.
* Art. 22: technical assistance at the initiative of the Commission at 100 %.
* Art. 25(3): pre-financing for emergency assistance up to 95 %; Art. 25(5): expenditure before
  the application is covered, but not before 1 January 2021 (same rule as CERV Art. 7(10),
  reused); Art. 25(7): an urgent financing decision stays in force at most 18 months.
* Art. 26: cumulative financing and Seal of Excellence (same wording as CERV Art. 13, reused).
* Art. 27(3): output baselines zero, milestones for 2024, targets for 2029.
* Art. 28(1): mid-term evaluation by 31 December 2024.
* Art. 29(1) and (3): annual performance reports by 15 February from 2023 to 2031; observations
  within two months, otherwise the report is deemed accepted.
* Art. 31(2) and (6): delegation until 31 December 2027; two months for objections, extendable by
  two (reused from CERV).
* Art. 32(3): under the examination procedure, no opinion means no adoption.
* Art. 33(4): continuation of phased 2014-2020 projects; total cost above EUR 2 500 000.
* Art. 34: entry into force on the day of publication (15 July 2021), application from
  1 January 2021.
* Annex I: fixed amount EUR 8 000 000 per Member State, EUR 28 000 000 for Cyprus, Malta and
  Greece; EUR 200 568 000 for Lithuania's Special Transit Scheme; the rest 30 % land borders,
  35 % sea borders, 20 % airports, 15 % consular offices; land and sea 70 % weighted length and
  30 % workload (2); airports by workload (3); consular 50 % offices, 50 % visa applications (4);
  workload 70 % crossings, 30 % refusals (6); reference years 2017 to 2019, and 2021 to 2023 for
  the mid-term review (6, 10); weights 1, 3 and 5 by impact level (10).
* Annex IV: twelve actions eligible for the 90 % rate.

## Assumptions

1. Annex I point 1(c): the "remaining budgetary resources" of the initial allocation are the
   Art. 10(1)(a) amount minus the fixed amounts and the Special Transit Scheme amount. Which
   Member States take part (Protocols 19 and 22 to the Treaties) was not checked in this run;
   the list of participants is an input.
2. Annex I point 2(b): the workload for the land pot is the workload at land borders, and for the
   sea pot the workload at sea borders.
3. Art. 14(1): the mid-term amount is distributed entirely by the criteria (no fixed amounts),
   with totals taken over the eligible Member States.
4. Art. 14(2) is read literally: a Member State is excluded where 10 % or more of its initial
   allocation is not covered by payment applications. The reading "excluded where less than 10 %
   is covered" is given as `midTermEligibleMinCoverage`; the readings differ
   (`midterm_readings_differ`).
5. Arts. 16(1) and 17(3): for Lithuania the 33 % cap applies to the allocation without the
   Special Transit Scheme amount, which comes on top.
6. Art. 11(2): an instalment for a year before the year of adoption is paid in the year of
   adoption; an instalment for a later year is paid in its own year.
7. Art. 25(7): the 18 months run from adoption to the same day 18 months later (Reg 1182/71 month
   arithmetic, no working-day extension, since this is the duration of an act, not a time limit
   for an act to be done).
8. Divisions round down to the cent.

Not modelled: the qualitative duties of Arts. 4, 5(1) to (3), 6, 13(1) and (4) to (13), 23, 24,
27(1), (2), (4) to (6), 28(2) to (5) and 30; Art. 19 (management modes); Art. 21 beyond its forms;
Annexes II, III, V, VI and VIII (lists only cited).
-/

namespace EuLaw.Programmes.BMVI

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 1 and 34) -/

/-- Art. 34: publication in the Official Journal, OJ L 251, 15.7.2021. -/
def published : Date := ⟨2021, 7, 15⟩

/-- Art. 34, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 1 and Art. 34, second paragraph: the period of the Instrument starts, and the Regulation
    applies, from 1 January 2021. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: the period ends on 31 December 2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: whether a day is within the period of the Instrument. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 34: the Regulation applies retroactively, before its entry into force. -/
theorem applies_before_in_force : periodStart < entryIntoForce := by decide

/-- Art. 2(11), 10(3), 12(7a), 29(2)(aa) and Annex II point 1(h), inserted by Regulation
    2024/1349: the solidarity-action rules apply from 12 June 2026 (Art. 14(2) of that Regulation,
    reused). -/
def solidarityRulesApply (d : Date) : Bool := Migration.ReturnBorderProcedure.appliesOn d

/-! ## Objectives (Art. 3) -/

/-- Art. 3(2)(a) and (b), and Art. 3(1) for large-scale IT systems (Annex III point 3). -/
inductive Objective where
  /-- Art. 3(2)(a): European integrated border management. -/
  | borders
  /-- Art. 3(2)(b): the common visa policy. -/
  | visa
  /-- Art. 3(1): the policy objective, for large-scale IT systems. -/
  | itSystems
  deriving DecidableEq, Repr

/-! ## Eligibility of actions (Art. 5(4)) -/

/-- Art. 5(4): the facts of an action relevant to the exclusions. -/
structure ActionFacts where
  /-- Art. 5(4)(a): an Annex III point 1(a) action at an internal border where controls have not
      yet been lifted (Art. 2(6)). -/
  atInternalBorderNotLifted : Bool
  /-- Art. 5(4)(b): related to the temporary reintroduction of internal border control. -/
  temporaryInternalControl : Bool
  /-- Art. 5(4)(c): primary purpose is customs control. -/
  primarilyCustoms : Bool
  /-- Art. 5(4), second subparagraph: an emergency situation (Art. 2(7)) occurs. -/
  emergency : Bool
  deriving Repr

/-- Art. 5(4): an action is eligible unless it falls under (a), (b) or (c), and those actions may
    be eligible in an emergency situation. -/
def ActionFacts.eligible (a : ActionFacts) : Bool :=
  a.emergency || !(a.atInternalBorderNotLifted || a.temporaryInternalControl || a.primarilyCustoms)

/-- Art. 5(4)(c): outside an emergency, a customs-control action is never eligible. -/
theorem customs_ineligible (a : ActionFacts) (hc : a.primarilyCustoms = true)
    (he : a.emergency = false) : a.eligible = false := by
  simp [ActionFacts.eligible, hc, he]

/-! ## Budget (Arts. 7 and 10) -/

/-- Art. 7(1): financial envelope, EUR 5 241 000 000 in current prices. -/
def envelope : Nat := 524100000000

/-- Art. 7(2): additional allocation, EUR 1 000 000 000 in constant 2018 prices (Art. 5 and
    Annex II of Regulation 2020/2093); not converted to current prices here. -/
def additional2018Prices : Nat := 100000000000

/-- Art. 7(3)(a): amount for the Member States' programmes, EUR 3 668 000 000. -/
def programmesAmount : Nat := 366800000000

/-- Art. 7(3)(a) and Annex I point 1(b): Special Transit Scheme, EUR 200 568 000. -/
def stsAmount : Nat := 20056800000

/-- Art. 7(3)(b): amount for the thematic facility, EUR 1 573 000 000. -/
def thematicAmount : Nat := 157300000000

/-- Art. 7(3): the programmes and the thematic facility add up to the envelope. -/
theorem budget_split : programmesAmount + thematicAmount = envelope := by decide

/-- Art. 7(3)(a): the Special Transit Scheme is part of the programmes' amount. -/
theorem sts_within_programmes : stsAmount ≤ programmesAmount := by decide

/-- Art. 7(4): where the additional allocation goes. -/
inductive Destination where
  /-- Art. 7(3)(a): the Member States' programmes. -/
  | programmes
  /-- Art. 7(3)(b) and Art. 8: the thematic facility. -/
  | thematicFacility
  deriving DecidableEq, Repr

/-- Art. 7(4): the additional allocation of Art. 7(2) goes to the thematic facility. -/
def additionalDestination : Destination := .thematicFacility

/-- Art. 7(5): technical assistance at the initiative of the Commission, at most 0,52 %. -/
def technicalAssistanceBp : Nat := 52

/-- Art. 7(5): whether an amount of technical assistance stays within 0,52 % of the envelope. -/
def technicalAssistanceOk (amount : Nat) : Bool :=
  amount * 10000 ≤ envelope * technicalAssistanceBp

/-- Art. 7(5): the cap is EUR 27 253 200. -/
theorem technicalAssistance_cap :
    technicalAssistanceOk 2725320000 = true ∧ technicalAssistanceOk 2725320001 = false := by
  decide

/-- Art. 7(7): a transfer from a fund under Regulation 2021/1060 (reused `CPR2021.Fund`) of at
    most 5 % of the Member State's initial allocation from that fund. -/
def transferInOk (_source : Regional.CPR2021.Fund) (initial transferred : Nat) : Bool :=
  100 * transferred ≤ 5 * initial

/-- Art. 7(7), last sentence: transferred resources are used for the benefit of the Member
    State concerned. -/
def transferUseOk (fromState beneficiary : MemberState) : Bool := fromState == beneficiary

/-- Art. 7(7): the BMVI is itself one of the home affairs funds of Regulation 2021/1060. -/
theorem bmvi_homeAffairs : Regional.CPR2021.Fund.bmvi.homeAffairs = true := by decide

/-- Art. 10(1)(a): amount allocated in accordance with Annex I, EUR 3 057 000 000. -/
def annexIAmount : Nat := 305700000000

/-- Art. 10(1)(b): amount for the mid-term adjustment of Art. 14(1), EUR 611 000 000. -/
def midTermAmount : Nat := 61100000000

/-- Art. 10(1): the two parts add up to the programmes' amount of Art. 7(3)(a). -/
theorem programmes_split : annexIAmount + midTermAmount = programmesAmount := by decide

/-- Art. 10(2): the thematic facility after adding the unallocated part of the mid-term amount. -/
def thematicAfterMidTerm (allocatedMidTerm : Nat) : Nat :=
  thematicAmount + (midTermAmount - allocatedMidTerm)

/-- Art. 10(2): the thematic facility never shrinks and never exceeds what remains of the
    envelope after the Annex I amount. -/
theorem thematicAfterMidTerm_bounds (a : Nat) :
    thematicAmount ≤ thematicAfterMidTerm a ∧ thematicAfterMidTerm a ≤ envelope - annexIAmount := by
  unfold thematicAfterMidTerm thematicAmount midTermAmount envelope annexIAmount
  omega

/-! ## Thematic facility (Art. 8) -/

/-- Art. 8(1), second subparagraph: the components of the thematic facility. -/
inductive Component where
  /-- Art. 8(1)(a) and Art. 15: specific actions. -/
  | specificActions
  /-- Art. 8(1)(b) and Art. 21: Union actions. -/
  | unionActions
  /-- Art. 8(1)(c) and Art. 25: emergency assistance. -/
  | emergencyAssistance
  deriving DecidableEq, Repr

/-- Art. 8(2), second subparagraph: funding is limited to the Annex III actions, except for
    emergency assistance. -/
def Component.annexIIIOnly : Component → Bool
  | .emergencyAssistance => false
  | _ => true

/-- Art. 8(4) and (5): a project put in doubt by a reasoned opinion under Art. 258 TFEU is not
    selected. -/
def selectable (affectedByReasonedOpinion : Bool) : Bool := !affectedByReasonedOpinion

/-! ## Pre-financing (Art. 11) -/

/-- Art. 11(1): the yearly pre-financing instalment, in basis points of the support. -/
def prefinancingBp : Nat → Nat
  | 2021 => 400
  | 2022 => 300
  | 2023 => 500
  | 2024 => 500
  | 2025 => 500
  | 2026 => 500
  | _ => 0

/-- Art. 11(1): the six instalment years. -/
def prefinancingYears : List Nat := [2021, 2022, 2023, 2024, 2025, 2026]

/-- Art. 11(1): the instalments add up to 27 %. -/
theorem prefinancing_total : (prefinancingYears.map prefinancingBp).sum = 2700 := by decide

/-- Art. 11(2): the instalment for year `k` (rate `bp`) of a programme adopted in year `a`, if
    already paid by the end of year `y`: it is paid in year `k` or, if `k` is earlier than the
    year of adoption, in the year of adoption (Assumption 6). -/
def instalment (a k y bp : Nat) : Nat := if k ≤ y ∧ a ≤ y then bp else 0

/-- Helper for Art. 11: an instalment is at most its rate. -/
theorem instalment_le (a k y bp : Nat) : instalment a k y bp ≤ bp := by
  unfold instalment; split <;> omega

/-- Helper for Art. 11: once paid, an instalment stays paid. -/
theorem instalment_mono (a k bp : Nat) {y z : Nat} (h : y ≤ z) :
    instalment a k y bp ≤ instalment a k z bp := by
  unfold instalment
  by_cases h1 : k ≤ y ∧ a ≤ y
  · have h2 : k ≤ z ∧ a ≤ z := ⟨Nat.le_trans h1.1 h, Nat.le_trans h1.2 h⟩
    simp [h1, h2]
  · simp [h1]

/-- Art. 11: pre-financing paid by the end of year `y` for a programme adopted in year `a`, in
    basis points. -/
def cumulativePrefinancingBp (a y : Nat) : Nat :=
  instalment a 2021 y 400 + instalment a 2022 y 300 + instalment a 2023 y 500 +
  instalment a 2024 y 500 + instalment a 2025 y 500 + instalment a 2026 y 500

/-- Art. 11: pre-financing never exceeds 27 %. -/
theorem cumulativePrefinancing_le (a y : Nat) : cumulativePrefinancingBp a y ≤ 2700 := by
  unfold cumulativePrefinancingBp
  have := instalment_le a 2021 y 400
  have := instalment_le a 2022 y 300
  have := instalment_le a 2023 y 500
  have := instalment_le a 2024 y 500
  have := instalment_le a 2025 y 500
  have := instalment_le a 2026 y 500
  omega

/-- Art. 11: pre-financing paid grows over time. -/
theorem cumulativePrefinancing_mono (a : Nat) {y z : Nat} (h : y ≤ z) :
    cumulativePrefinancingBp a y ≤ cumulativePrefinancingBp a z := by
  unfold cumulativePrefinancingBp
  have := instalment_mono a 2021 400 h
  have := instalment_mono a 2022 300 h
  have := instalment_mono a 2023 500 h
  have := instalment_mono a 2024 500 h
  have := instalment_mono a 2025 500 h
  have := instalment_mono a 2026 500 h
  omega

/-- Art. 11(2): a late programme catches up in the year of adoption. -/
theorem late_programme_catches_up :
    cumulativePrefinancingBp 2022 2021 = 0 ∧ cumulativePrefinancingBp 2022 2022 = 700 ∧
    cumulativePrefinancingBp 2021 2026 = 2700 := by decide

/-! ## Co-financing (Art. 12) -/

/-- Art. 12(1) to (7a): types of action for the maximum Union contribution. -/
inductive ActionType where
  /-- Art. 12(1): any other project. -/
  | standard
  /-- Art. 12(2): projects under specific actions. -/
  | specificAction
  /-- Art. 12(3) and Annex IV. -/
  | annexIV
  /-- Art. 12(4): operating support. -/
  | operatingSupport
  /-- Art. 12(4) and Art. 17: the Special Transit Scheme. -/
  | specialTransitScheme
  /-- Art. 12(5): Art. 85(2) or (3) of Regulation 2018/1240 (ETIAS). -/
  | etias
  /-- Art. 12(6) and Art. 25: emergency assistance. -/
  | emergency
  /-- Art. 12(7): technical assistance at the initiative of Member States. -/
  | memberStateTA
  /-- Art. 12(7a): solidarity actions (Art. 2(11)). -/
  | solidarity
  deriving DecidableEq, Repr

/-- Art. 12(1) to (7a): maximum Union contribution, in basis points of eligible expenditure. -/
def maxRateBp : ActionType → Nat
  | .standard => 7500
  | .specificAction | .annexIV => 9000
  | .solidarity => Migration.ReturnBorderProcedure.solidarityMaxShareBp
  | _ => 10000

/-- Art. 12: every rate is at least the 75 % of Art. 12(1) and at most 100 %. -/
theorem maxRate_bounds (t : ActionType) : 7500 ≤ maxRateBp t ∧ maxRateBp t ≤ 10000 := by
  cases t <;> decide

/-- Art. 12(9): the base of the co-financing rate. -/
inductive RateBase where
  /-- Art. 12(9)(a): the total contribution, public and private. -/
  | total
  /-- Art. 12(9)(b): the public contribution only. -/
  | publicOnly
  deriving DecidableEq, Repr

/-- Art. 12(9): the expenditure to which the rate applies. -/
def RateBase.amount (b : RateBase) (publicPart privatePart : Nat) : Nat :=
  match b with
  | .total => publicPart + privatePart
  | .publicOnly => publicPart

/-- Art. 12: a Union contribution is lawful if it stays within the maximum rate of the base. -/
def contributionOk (t : ActionType) (b : RateBase) (publicPart privatePart contribution : Nat) :
    Bool :=
  contribution * 10000 ≤ b.amount publicPart privatePart * maxRateBp t

/-- Art. 12(1): an 80 % contribution to a standard project is unlawful; on an Annex IV action it
    is lawful (Art. 12(3)). -/
theorem standard_vs_annexIV :
    contributionOk .standard .total 100 0 80 = false ∧
    contributionOk .annexIV .total 100 0 80 = true := by decide

/-- Art. 12(9): a public-only base never allows more than a total base. -/
theorem publicOnly_le_total (t : ActionType) (p q c : Nat)
    (h : contributionOk t .publicOnly p q c = true) : contributionOk t .total p q c = true := by
  unfold contributionOk RateBase.amount at *
  apply decide_eq_true
  exact Nat.le_trans (of_decide_eq_true h) (Nat.mul_le_mul_right _ (Nat.le_add_right p q))

/-! ## Member States' programmes (Art. 13) -/

/-- Art. 13(2): minimum share for the visa objective, 10 %. -/
def visaMinimumBp : Nat := 1000

/-- Art. 13(2) and (3): at least 10 % of the Art. 10(1) resources to the objective of
    Art. 3(2)(b), unless the programme explains in detail why less does not jeopardise it. -/
def visaShareOk (resources visa : Nat) (detailedExplanation : Bool) : Bool :=
  detailedExplanation || decide (visa * 10000 ≥ resources * visaMinimumBp)

/-- Art. 13(14): equipment or ICT system purchased with support of the Instrument. -/
structure Equipment where
  /-- Art. 13(14)(a): standards of Arts. 16 and 64 of Regulation 2019/1896 met at purchase. -/
  standardsMet : Bool
  /-- Art. 13(14)(b): large-scale operating equipment (aerial, maritime). -/
  largeScale : Bool
  /-- Art. 13(14)(b): registered in the technical equipment pool of Frontex. -/
  registeredInPool : Bool
  /-- Art. 13(14), third subparagraph: total period of use (any unit). -/
  totalUse : Nat
  /-- Art. 13(14)(c): use in complementary areas (customs, multipurpose maritime, ISF, AMIF). -/
  complementaryUse : Nat
  deriving Repr

/-- Art. 13(14), second subparagraph: eligibility requires the standards of point (a). -/
def Equipment.eligible (e : Equipment) : Bool := e.standardsMet

/-- Art. 13(14): the equipment complies: standards met, large-scale equipment registered,
    complementary use at most 30 % of the total period of use. -/
def Equipment.compliant (e : Equipment) : Bool :=
  e.eligible && (!e.largeScale || e.registeredInPool) &&
    decide (100 * e.complementaryUse ≤ 30 * e.totalUse)

/-- Art. 13(14): complementary use above 30 % breaks compliance. -/
theorem complementary_cap (e : Equipment) (h : 30 * e.totalUse < 100 * e.complementaryUse) :
    e.compliant = false := by
  simp only [Equipment.compliant, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-! ## Mid-term review (Art. 14) -/

/-- Art. 14(1): the mid-term allocation is made in 2024. -/
def midTermYear : Nat := 2024

/-- Art. 14(1): the mid-term funding is effective as of 1 January 2025. -/
def midTermEffective : Date := ⟨2025, 1, 1⟩

/-- Annex I points 6 and 10: reference years of the data, for the initial allocation and the
    mid-term review. -/
def referenceYears (midTerm : Bool) : List Nat :=
  if midTerm then [2021, 2022, 2023] else [2017, 2018, 2019]

/-- Art. 14(2), literal reading: a Member State is eligible for the mid-term amount unless at
    least 10 % of its initial allocation is not covered by payment applications. -/
def midTermEligible (initial covered : Nat) : Bool :=
  decide (10 * (initial - covered) < initial)

/-- Art. 14(2), alternative reading (Assumption 4): eligible if payment applications cover at
    least 10 % of the initial allocation. -/
def midTermEligibleMinCoverage (initial covered : Nat) : Bool :=
  decide (initial ≤ 10 * covered)

/-- Art. 14(2): the literal reading is stricter than the alternative one. -/
theorem midTermEligible_stricter (i c : Nat) (h : midTermEligible i c = true) :
    midTermEligibleMinCoverage i c = true := by
  simp only [midTermEligible, midTermEligibleMinCoverage, decide_eq_true_eq] at *
  omega

/-- Art. 14(2): the two readings differ (50 % coverage). -/
theorem midterm_readings_differ :
    midTermEligible 100 50 = false ∧ midTermEligibleMinCoverage 100 50 = true := by decide

/-- Art. 14(2): full coverage always qualifies (non-vacuity). -/
theorem midTermEligible_full (i : Nat) (h : 0 < i) : midTermEligible i i = true := by
  simp only [midTermEligible, decide_eq_true_eq]; omega

/-! ## Specific actions (Art. 15) -/

/-- Art. 15(2): specific-action funding may be used for another action only in duly justified
    circumstances approved by the Commission through a programme amendment. -/
def specificFundingReuseOk (otherAction justifiedAndApproved : Bool) : Bool :=
  !otherAction || justifiedAndApproved

/-! ## Operating support (Arts. 16 and 17, Annex VII) -/

/-- Art. 16(1): operating support up to 33 % of the programme allocation. -/
def operatingSupportBp : Nat := 3300

/-- Art. 17 and Annex I point 1(b): the Special Transit Scheme amount of a Member State (only
    Lithuania). -/
def stsOf (m : MemberState) : Nat := if m = .lithuania then stsAmount else 0

/-- Arts. 16(1) and 17(3): operating support within the cap; for Lithuania the Special Transit
    Scheme amount comes on top (Assumption 5). -/
def operatingSupportOk (m : MemberState) (allocation operating : Nat) : Bool :=
  decide (operating * 10000 ≤ (allocation - stsOf m) * operatingSupportBp + stsOf m * 10000)

/-- Art. 16(1): for any Member State other than Lithuania, the plain 33 % cap. -/
theorem operatingSupport_other (m : MemberState) (h : m ≠ .lithuania) (a o : Nat) :
    operatingSupportOk m a o = decide (o * 10000 ≤ a * 3300) := by
  simp [operatingSupportOk, stsOf, h, operatingSupportBp]

/-- Art. 17(3): Lithuania may use more for operating support than another Member State with the
    same allocation (counterexample to a uniform 33 % cap). -/
theorem lithuania_more :
    operatingSupportOk .lithuania 30000000000 20000000000 = true ∧
    operatingSupportOk .latvia 30000000000 20000000000 = false := by decide

/-- Annex VII: categories of operating cost. -/
inductive OpCost where
  /-- Annex VII (a)(1), (b)(1), (c)(1): staff costs, including training. -/
  | staff
  /-- Annex VII (a)(2), (b)(3): maintenance or repair of equipment and infrastructure. -/
  | maintenance
  /-- Annex VII (a)(3), (b)(2): service costs. -/
  | services
  /-- Annex VII (a)(4): running costs for operations. -/
  | runningCosts
  /-- Annex VII (a)(5), (b)(4): real estate, including rental and depreciation. -/
  | realEstate
  /-- Annex VII (c)(2): operational management and maintenance of large-scale IT systems. -/
  | itManagement
  deriving DecidableEq, Repr

/-- Annex VII (a) to (c) and Art. 16(4): which costs operating support covers per objective. -/
def opCostEligible : Objective → OpCost → Bool
  | .borders, .itManagement => false
  | .borders, _ => true
  | .visa, .staff | .visa, .services | .visa, .maintenance | .visa, .realEstate => true
  | .visa, _ => false
  | .itSystems, .staff | .itSystems, .itManagement => true
  | .itSystems, _ => false

/-- Annex VII: running costs for operations are covered only for border management. -/
theorem runningCosts_borders_only (o : Objective) (h : opCostEligible o .runningCosts = true) :
    o = .borders := by
  cases o <;> simp_all [opCostEligible]

/-! ## International organisations (Art. 18) -/

/-- Art. 18(2) and (10): facts on an international organisation's project. -/
structure IOProject where
  /-- Art. 18(2) to (5) and (7): the documents were submitted. -/
  documentsSubmitted : Bool
  /-- Art. 18(10)(c): the documents are complete. -/
  documentsComplete : Bool
  /-- Art. 18(10)(a): specific risk of irregularity or indication of fraud. -/
  riskOrFraud : Bool
  deriving Repr

/-- Art. 18(2) and (10): the managing authority must carry out management verifications. -/
def IOProject.verificationsRequired (p : IOProject) : Bool :=
  p.riskOrFraud || !p.documentsSubmitted || !p.documentsComplete

/-- Art. 18(7): the beneficiary submits its accounts each year by 15 October. -/
def ioAccountsDeadline (y : Nat) : Date := ⟨y, 10, 15⟩

/-! ## Eligible entities (Art. 20) -/

/-- Art. 20(1) and (2): kinds of applicant. -/
inductive Entity where
  /-- Art. 20(1)(a)(i): established in a Member State or a linked OCT. -/
  | memberState
  /-- Art. 20(1)(a)(ii): established in a third country listed in the work programme. -/
  | listedThirdCountry
  /-- A third country not listed in the work programme. -/
  | otherThirdCountry
  /-- Art. 20(1)(b): created under Union law, or a relevant international organisation. -/
  | unionOrInternational
  /-- Art. 20(2): a natural person. -/
  | naturalPerson
  deriving DecidableEq, Repr

/-- Art. 20(3): a consortium: number of independent entities and number established in a Member
    State. -/
structure Consortium where
  independentEntities : Nat
  memberStateEntities : Nat
  deriving Repr

/-- Art. 20: eligibility of an entity, given the consortium it is part of (if any). -/
def entityEligible (e : Entity) (c : Option Consortium) : Bool :=
  match e with
  | .memberState | .unionOrInternational => true
  | .listedThirdCountry =>
    match c with
    | some k => decide (2 ≤ k.independentEntities ∧ 1 ≤ k.memberStateEntities)
    | none => false
  | .otherThirdCountry | .naturalPerson => false

/-- Art. 20(2): natural persons are never eligible. -/
theorem naturalPerson_ineligible (c : Option Consortium) :
    entityEligible .naturalPerson c = false := rfl

/-! ## Technical assistance and emergency assistance (Arts. 22 and 25) -/

/-- Art. 22: technical assistance at the initiative of the Commission at 100 %. -/
def commissionTARateBp : Nat := 10000

/-- Art. 25(3): pre-financing for emergency assistance up to 95 % of the Union contribution. -/
def emergencyPrefinancingBp : Nat := 9500

/-- Art. 25(5) and Art. 33(3): expenditure before the application is covered if not incurred
    before 1 January 2021. Only the date comparison is shared with CERV. -/
def emergencyCostEligibleInTime (incurred application : Date) : Bool :=
  CERV.costDateFloor incurred application

/-- Art. 25(7): last day in force of an immediately applicable emergency financing decision
    (18 months, Assumption 7). -/
def emergencyDecisionEnd (adopted : Date) : Date := adopted.addMonths 18

/-- Art. 25(7): whether an emergency financing decision is in force on a day. -/
def emergencyDecisionInForce (adopted d : Date) : Bool :=
  decide (adopted ≤ d) && decide (d ≤ emergencyDecisionEnd adopted)

/-! ## Cumulative financing (Art. 26) -/

/-- Art. 26(1): cumulative financing (same rule as CERV Art. 13(1), reused). -/
def cumulativeOk (eligibleCosts : Nat) (cs : List CERV.Contribution) : Bool :=
  CERV.cumulativeOk eligibleCosts cs

/-- Art. 26(2): Seal of Excellence, three cumulative conditions (CERV Art. 13(2), reused). -/
def sealOfExcellence (p : CERV.Proposal) : Bool := CERV.sealOfExcellence p

/-! ## Monitoring, evaluation and reporting (Arts. 27 to 29) -/

/-- Art. 27(3): the year of the milestones. -/
def milestoneYear : Nat := 2024

/-- Art. 27(3): the year of the targets. -/
def targetYear : Nat := 2029

/-- Art. 27(3): baseline of an output indicator. -/
def outputBaseline : Nat := 0

/-- Art. 28(1): mid-term evaluation by 31 December 2024. -/
def midTermEvaluationDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 29(1): an annual performance report is due in a year from 2023 to 2031. -/
def aprDue (y : Nat) : Bool := 2023 ≤ y && y ≤ 2031

/-- Art. 29(1): the deadline of the report of a year. -/
def aprDeadline (y : Nat) : Date := ⟨y, 2, 15⟩

/-- Art. 29(1): nine reports in all, the first in 2023 and the last in 2031. -/
theorem apr_count : ((List.range' 2015 25).filter aprDue).length = 9 ∧ aprDue 2022 = false ∧
    aprDue 2032 = false := by decide

/-- Art. 29(3): last day for the Commission's observations, two months after receipt (Reg
    1182/71, public holidays `hol`). -/
def observationsEnd (hol : List Date) (received : Date) : Nat :=
  Time.Reg1182_71.periodEnd hol received (.months 2)

/-- Art. 29(3): the report is deemed accepted if the Commission made no observations by the end
    of the period. -/
def deemedAccepted (hol : List Date) (received : Date) (observed : Option Date) : Bool :=
  match observed with
  | none => true
  | some o => decide (observationsEnd hol received < o.toDays)

/-! ## Delegated and implementing acts (Arts. 31 and 32) -/

/-- Art. 31(2): the delegation runs until 31 December 2027. -/
def delegationEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 31(6): the objection period, two months extendable by two (CERV Art. 18(6), reused). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  CERV.objectionEnd hol notified extended

/-- Art. 32: the committee procedures used by the Regulation. -/
inductive Procedure where
  /-- Art. 32(2): advisory procedure (Art. 29(5), template of the annual report). -/
  | advisory
  /-- Art. 32(3): examination procedure (Art. 8(7), financing decisions). -/
  | examination
  /-- Art. 32(4): immediately applicable acts (Art. 25(7), emergency). -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 32(3), second subparagraph: under the examination procedure, if the committee delivers
    no opinion, the Commission does not adopt the draft. For the other procedures, Arts. 4 and 8
    of Regulation 182/2011 let the Commission act. -/
def mayAdoptWithoutOpinion : Procedure → Bool
  | .examination => false
  | _ => true

/-! ## Transitional provisions (Art. 33) -/

/-- Art. 33(4): a phased project selected and started under Regulation 515/2014. -/
structure PhasedProject where
  /-- Art. 33(4)(a): two phases with separate audit trails. -/
  twoPhases : Bool
  /-- Art. 33(4)(b): total cost, in cents. -/
  totalCost : Nat
  /-- Art. 33(4)(c): payments split between the two Regulations. -/
  paymentsSplit : Bool
  /-- Art. 33(4)(d): second phase lawful and eligible. -/
  secondPhaseEligible : Bool
  /-- Art. 33(4)(e): commitment to complete and report by 15 February 2024. -/
  commitment : Bool
  /-- Art. 33(4), third subparagraph: selected under shared management under Reg 514/2014. -/
  sharedManagement : Bool
  deriving Repr

/-- Art. 33(4): all the conditions are met; the cost must exceed EUR 2 500 000. -/
def PhasedProject.mayContinue (p : PhasedProject) : Bool :=
  p.twoPhases && decide (250000000 < p.totalCost) && p.paymentsSplit && p.secondPhaseEligible &&
    p.commitment && p.sharedManagement

/-- Art. 33(4)(b): a project costing exactly EUR 2 500 000 does not qualify. -/
theorem phased_threshold_strict (p : PhasedProject) (h : p.totalCost = 250000000) :
    p.mayContinue = false := by
  simp [PhasedProject.mayContinue, h]

/-! ## Allocation key (Annex I) -/

/-- Annex I point 1(a): fixed amount, EUR 28 000 000 for Cyprus, Malta and Greece, EUR 8 000 000
    for every other Member State. -/
def fixedAmount : MemberState → Nat
  | .cyprus | .malta | .greece => 2800000000
  | _ => 800000000

/-- Annex I points 1(a) and (b): fixed amounts and the Special Transit Scheme of the
    participating Member States. -/
def fixedTotal (ps : List MemberState) : Nat := (ps.map (fun m => fixedAmount m + stsOf m)).sum

/-- Annex I point 1(c): the four criteria pots, in basis points: land 30 %, sea 35 %, airports
    20 %, consular offices 15 %. -/
def landBp : Nat := 3000
/-- Annex I point 1(c)(ii): external sea borders, 35 %. -/
def seaBp : Nat := 3500
/-- Annex I point 1(c)(iii): airports, 20 %. -/
def airportBp : Nat := 2000
/-- Annex I point 1(c)(iv): consular offices, 15 %. -/
def consularBp : Nat := 1500

/-- Annex I point 1(c): the four pots add up to 100 %. -/
theorem pots_sum : landBp + seaBp + airportBp + consularBp = 10000 := by decide

/-- Annex I point 10: impact level of an external border section (Art. 34 of Regulation
    2019/1896). -/
inductive Impact where
  | low | medium | high | critical
  deriving DecidableEq, Repr

/-- Annex I point 10: weighting factor 1 (low), 3 (medium), 5 (high and critical). -/
def Impact.weight : Impact → Nat
  | .low => 1
  | .medium => 3
  | .high | .critical => 5

/-- Annex I point 10: a border section, its length (any unit) and impact level. -/
structure Section where
  length : Nat
  impact : Impact
  deriving Repr

/-- Annex I point 2, second subparagraph: weighted length of a set of sections. -/
def weightedLength (ss : List Section) : Nat := (ss.map (fun s => s.length * s.impact.weight)).sum

/-- Annex I points 2 to 8: the data of a Member State (or totals). -/
structure Data where
  /-- Annex I point 2(a): weighted length of external land borders. -/
  landLength : Nat
  /-- Annex I point 2(a) and point 5: weighted length of external sea borders. -/
  seaLength : Nat
  /-- Annex I point 6(a)(i): crossings at land border crossing points. -/
  landCrossings : Nat
  /-- Annex I point 6(a)(ii): refusals of entry at land borders. -/
  landRefusals : Nat
  /-- Annex I point 6(a)(i): crossings at sea border crossing points. -/
  seaCrossings : Nat
  /-- Annex I point 6(a)(ii): refusals of entry at sea borders. -/
  seaRefusals : Nat
  /-- Annex I point 6(b)(i): crossings at airports. -/
  airCrossings : Nat
  /-- Annex I point 6(b)(ii): refusals of entry at airports. -/
  airRefusals : Nat
  /-- Annex I points 4(a) and 7: consular offices in Annex I countries of Reg 2018/1806. -/
  consulates : Nat
  /-- Annex I points 4(b) and 6(c): short-stay and airport transit visa applications. -/
  visaApplications : Nat
  deriving Repr

/-- Annex I: field-wise sum of data. -/
def Data.add (a b : Data) : Data :=
  ⟨a.landLength + b.landLength, a.seaLength + b.seaLength, a.landCrossings + b.landCrossings,
   a.landRefusals + b.landRefusals, a.seaCrossings + b.seaCrossings,
   a.seaRefusals + b.seaRefusals, a.airCrossings + b.airCrossings,
   a.airRefusals + b.airRefusals, a.consulates + b.consulates,
   a.visaApplications + b.visaApplications⟩

/-- Annex I: no data (zero figures, Annex I points 7 and 8, last sentence). -/
def Data.zero : Data := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

/-- Annex I: totals over the participating Member States. -/
def totalData (ds : List Data) : Data := ds.foldr Data.add Data.zero

/-- Helper for Annex I: a share in basis points, rounded down. -/
def share (x bp : Nat) : Nat := x * bp / 10000

/-- Helper for Annex I: a Member State's part of a pot in proportion to its figure. -/
def part (pot mine total : Nat) : Nat := if total = 0 then 0 else pot * mine / total

/-- Helper for Annex I: a part is at most the pot. -/
theorem part_le (pot mine total : Nat) (h : mine ≤ total) : part pot mine total ≤ pot := by
  unfold part
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm total pot]
    exact Nat.mul_le_mul (Nat.le_refl pot) h

/-- Helper for Annex I: a part grows with the Member State's figure. -/
theorem part_mono (pot total : Nat) {a b : Nat} (h : a ≤ b) :
    part pot a total ≤ part pot b total := by
  unfold part
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul (Nat.le_refl pot) h)

/-- Annex I point 6(a) and (b): workload, 70 % crossings and 30 % refusals. -/
def workloadPart (pot crossings refusals totCrossings totRefusals : Nat) : Nat :=
  part (share pot 7000) crossings totCrossings + part (share pot 3000) refusals totRefusals

/-- Annex I point 2: land or sea pot, 70 % weighted length and 30 % workload. -/
def borderPart (pot len totLen crossings refusals totCrossings totRefusals : Nat) : Nat :=
  part (share pot 7000) len totLen +
    workloadPart (share pot 3000) crossings refusals totCrossings totRefusals

/-- Annex I point 1(c) and points 2 to 4: allocation of the criteria amount `r` to a Member
    State with data `me`, given the totals `tot`. -/
def criteriaAllocation (r : Nat) (me tot : Data) : Nat :=
  borderPart (share r landBp) me.landLength tot.landLength me.landCrossings me.landRefusals
      tot.landCrossings tot.landRefusals +
    borderPart (share r seaBp) me.seaLength tot.seaLength me.seaCrossings me.seaRefusals
      tot.seaCrossings tot.seaRefusals +
    workloadPart (share r airportBp) me.airCrossings me.airRefusals tot.airCrossings
      tot.airRefusals +
    part (share (share r consularBp) 5000) me.consulates tot.consulates +
    part (share (share r consularBp) 5000) me.visaApplications tot.visaApplications

/-- Annex I: a Member State's figures are each at most the totals. -/
def Data.le (me tot : Data) : Prop :=
  me.landLength ≤ tot.landLength ∧ me.seaLength ≤ tot.seaLength ∧
  me.landCrossings ≤ tot.landCrossings ∧ me.landRefusals ≤ tot.landRefusals ∧
  me.seaCrossings ≤ tot.seaCrossings ∧ me.seaRefusals ≤ tot.seaRefusals ∧
  me.airCrossings ≤ tot.airCrossings ∧ me.airRefusals ≤ tot.airRefusals ∧
  me.consulates ≤ tot.consulates ∧ me.visaApplications ≤ tot.visaApplications

/-- Annex I point 1(c): no Member State receives more than the criteria amount. -/
theorem criteriaAllocation_le (r : Nat) (me tot : Data) (h : me.le tot) :
    criteriaAllocation r me tot ≤ r := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := h
  unfold criteriaAllocation borderPart workloadPart
  have a1 := part_le (share (share r landBp) 7000) _ _ h1
  have a2 := part_le (share (share (share r landBp) 3000) 7000) _ _ h3
  have a3 := part_le (share (share (share r landBp) 3000) 3000) _ _ h4
  have a4 := part_le (share (share r seaBp) 7000) _ _ h2
  have a5 := part_le (share (share (share r seaBp) 3000) 7000) _ _ h5
  have a6 := part_le (share (share (share r seaBp) 3000) 3000) _ _ h6
  have a7 := part_le (share (share r airportBp) 7000) _ _ h7
  have a8 := part_le (share (share r airportBp) 3000) _ _ h8
  have a9 := part_le (share (share r consularBp) 5000) _ _ h9
  have a10 := part_le (share (share r consularBp) 5000) _ _ h10
  have s1 : share (share r landBp) 7000 + share (share (share r landBp) 3000) 7000 +
      share (share (share r landBp) 3000) 3000 + share (share r seaBp) 7000 +
      share (share (share r seaBp) 3000) 7000 + share (share (share r seaBp) 3000) 3000 +
      share (share r airportBp) 7000 + share (share r airportBp) 3000 +
      share (share r consularBp) 5000 + share (share r consularBp) 5000 ≤ r := by
    unfold share landBp seaBp airportBp consularBp
    omega
  omega

/-- Annex I point 4(b): more visa applications never lower the allocation (totals fixed). -/
theorem criteriaAllocation_mono_visa (r : Nat) (me tot : Data) {v : Nat}
    (h : me.visaApplications ≤ v) :
    criteriaAllocation r me tot ≤ criteriaAllocation r { me with visaApplications := v } tot := by
  unfold criteriaAllocation
  have := part_mono (share (share r consularBp) 5000) tot.visaApplications h
  simp only
  omega

/-- Annex I point 1: initial allocation of a participating Member State: fixed amount, the
    Special Transit Scheme for Lithuania, and its criteria share of what remains of the
    Art. 10(1)(a) amount (Assumption 1). -/
def initialAllocation (ps : List (MemberState × Data)) (m : MemberState) (me : Data) : Nat :=
  fixedAmount m + stsOf m +
    criteriaAllocation (annexIAmount - fixedTotal (ps.map Prod.fst)) me
      (totalData (ps.map Prod.snd))

/-- Art. 14(1): mid-term allocation of an eligible Member State, by the criteria of Annex I
    point 1(c) and points 2 to 10 only (Assumption 3). -/
def midTermAllocation (eligible : List Data) (me : Data) : Nat :=
  criteriaAllocation midTermAmount me (totalData eligible)

/-- Annex I point 1(a): the fixed amount of Cyprus, Malta and Greece is 3,5 times the ordinary
    one. -/
theorem fixed_ratio : 2 * fixedAmount .cyprus = 7 * fixedAmount .austria := by decide

/-- Annex I point 1(b): the Special Transit Scheme goes to Lithuania only. -/
theorem sts_lithuania_only (m : MemberState) (h : stsOf m ≠ 0) : m = .lithuania := by
  unfold stsOf at h
  by_cases hm : m = .lithuania
  · exact hm
  · simp [hm] at h

/-- Annex I: with all 27 Member States the fixed amounts and the Special Transit Scheme take
    EUR 476 568 000 of the Art. 10(1)(a) amount (illustrative: the actual participants are an
    input, Assumption 1). -/
theorem fixedTotal_all27 : fixedTotal Institutions.allStates = 47656800000 := by
  simp [fixedTotal, Institutions.allStates, fixedAmount, stsOf, stsAmount]

end EuLaw.Programmes.BMVI
