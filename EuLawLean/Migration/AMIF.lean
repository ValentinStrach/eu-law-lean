import EuLawLean.Programmes.BMVI
import EuLawLean.Regional.CPR2021
import EuLawLean.Migration.AsylumMigrationManagement
import EuLawLean.Migration.TemporaryProtection

/-!
# Asylum, Migration and Integration Fund (AMIF): Regulation (EU) 2021/1147

Regulation (EU) 2021/1147 of the European Parliament and of the Council of 7 July 2021
establishing the Asylum, Migration and Integration Fund, OJ L 251, 15.7.2021, p. 1,
ELI <http://data.europa.eu/eli/reg/2021/1147/oj>, CELEX 32021R1147.

## Version used

Consolidated version 02021R1147-20260701 (CELLAR), which includes:

* M1, Regulation (EU) 2022/585 (OJ L 112, 11.4.2022): Art. 10(5), external assigned revenue from
  Member States and other public or private donors.
* M2, Regulation (EU) 2024/1350 (Union Resettlement and Humanitarian Admission Framework, OJ L,
  22.5.2024): Art. 2(5) and (8) and the amounts of Art. 19(1) to (3).
* M3, Regulation (EU) 2024/1351 (asylum and migration management, OJ L, 22.5.2024): the
  definitions of Art. 2 by reference to that Regulation, the "solidarity action" (Art. 2(15)),
  the relocation amounts of Art. 20, the 100 % rate for solidarity actions (Art. 15(6a)), the
  reporting item of Art. 35(2)(ha) and Annex II point 4(c).
* M4, Regulation (EU) 2024/1359 (crisis and force majeure, OJ L, 22.5.2024): the crisis case of
  Art. 31(1)(ba).

CELLAR records no amending act after the consolidated version. The amending acts themselves
were not read in this run, so the dates from which M2 to M4 apply to this Regulation are not
modelled: the module models the consolidated text as it stands on 1 July 2026. Whether later
acts reallocate money to or from the Fund without amending its text was not checked. Pending
proposals were not checked against their text; none is modelled. CELLAR links no judgment of the
Court of Justice to the Regulation; none is cited.

Amounts are in euro cents, rates in basis points.

## Checked figures and rules

* Art. 1: the Fund runs from 1 January 2021 to 31 December 2027.
* Art. 2: definitions by reference to Regulations 2024/1350 and 2024/1351 and Directive
  2008/115; Art. 2(15): solidarity actions (Art. 56(2)(b) of Regulation 2024/1351).
* Art. 3(2): four specific objectives: (a) asylum, (b) legal migration and integration,
  (c) irregular migration and return, (d) solidarity and responsibility sharing.
* Art. 5(3): actions in third countries must meet points (a) to (d) (inputs).
* Art. 7(2): association of a third country requires an agreement with the Union on the criteria
  for the State responsible for an asylum request; Art. 7(3)(a) to (g): minimum contents of the
  specific agreement (inputs).
* Art. 9(3), 11(1), 12(2) and 23: management modes.
* Art. 10(1): envelope EUR 9 882 000 000 in current prices. Art. 10(2): EUR 6 270 000 000 for the
  programmes and EUR 3 612 000 000 for the thematic facility; the split adds up exactly
  (`budget_split`). Art. 10(3): technical assistance at the initiative of the Commission up to
  0,42 % (EUR 41 504 400). Art. 10(4): transfers from funds under Regulation 2021/1060 of up to
  5 % of the initial allocation, used for the Member State concerned (reused from `BMVI`).
  Art. 10(5): external assigned revenue.
* Art. 11(1): six components of the thematic facility. Art. 11(2): only Annex III actions, except
  emergency assistance under Art. 31(1)(a) and (b). Art. 11(4): at least 20 % of the initial
  thematic allocation to objective (d) (EUR 722 400 000). Art. 11(5) and (6): no selection of
  actions put in doubt by a reasoned opinion under Art. 258 TFEU. Art. 11(9): at least 5 % for
  integration measures by local and regional authorities (EUR 180 600 000).
* Art. 13(1): EUR 5 225 000 000 under Annex I and EUR 1 045 000 000 for the mid-term adjustment,
  adding up to the programmes' amount (`programmes_split`); Art. 13(2): the unallocated part may
  go to the thematic facility.
* Art. 14: pre-financing 4 % (2021), 3 % (2022), 5 % (2023 to 2026), paid before 1 July, earlier
  instalments in the year of adoption for programmes adopted after 1 July 2021: the same schedule
  as Art. 11 of Regulation 2021/1148, reused from `BMVI` (27 % in total).
* Art. 15: 75 % (1); 90 % for specific actions (2) and Annex IV actions (3); 100 % for operating
  support (4), emergency assistance (5), technical assistance at the initiative of Member States
  (6) and solidarity actions (6a); total or public contribution as base (8, reused).
* Art. 16(2) and (3): at least 15 % to objective (a) and at least 15 % to objective (b), unless a
  detailed explanation is given for that objective. Art. 16(11): prior consultation of the
  Commission for a project with or in a third country.
* Art. 17(1): mid-term allocation in 2024, effective 1 January 2025, by Annex I point 1(b) and
  points 2 to 5. Art. 17(2): no additional allocation where at least 10 % of the initial
  allocation has not been covered by payment applications (same wording as Art. 14(2) of
  Regulation 2021/1148, reused with its two readings).
* Art. 18: specific-action funding earmarked, reused only if justified and approved.
* Art. 19: EUR 10 000 per person resettled under the Union Framework (1); EUR 6 000 per person
  admitted through humanitarian admission or under a national resettlement scheme (2), raised to
  EUR 8 000 for the vulnerable groups (a) to (d) (3); one amount per person (4); family members
  admitted for family unity (5); claimable only for persons effectively resettled or admitted (7).
* Art. 20(1): EUR 10 000 per relocated applicant or beneficiary of international protection,
  EUR 12 000 for an unaccompanied minor. Art. 20(2) and (3): EUR 500 for the Member State covering
  the cost of a transfer. Art. 20(4): only after effective transfer or registration.
* Art. 21(1): operating support up to 15 % of the programme allocation. Annex VII: staff costs and
  two kinds of service costs, under every specific objective.
* Art. 22(2) and (10): management verifications by the managing authority are not required for
  international organisations that submit the documents, unless one of the three exceptions
  applies (reused from `BMVI`); Art. 22(7): accounts by 15 October.
* Art. 24: eligible entities; associated third countries only if covered by the work programme;
  listed third countries only in a consortium of at least two independent entities, one
  established in a Member State; natural persons excluded.
* Art. 28: technical assistance at the initiative of the Commission at 100 %.
* Art. 31(1): the four emergency cases (a), (b), (ba) and (c); the mass influx of point (b)
  reuses the Council Decision of Directive 2001/55 (`TemporaryProtection`). Art. 31(3):
  pre-financing up to 95 %. Art. 31(5): expenditure before the application, but not before
  1 January 2021. Art. 31(6): urgent financing decision in force at most 18 months (reused).
* Art. 32: cumulative financing and Seal of Excellence (same wording as BMVI Art. 26, reused).
* Art. 33(3): output baselines zero, milestones for 2024, targets for 2029.
* Art. 34(1): mid-term evaluation by 31 December 2024.
* Art. 35(1): annual performance reports by 15 February from 2023 to 2031, each covering the last
  accounting year (Art. 2(29) of Regulation 2021/1060, reused from `CPR2021`), the first from
  1 January 2021; Art. 35(3): observations within two months, otherwise deemed accepted.
* Art. 37(2) and (6): delegation until 31 December 2027; two months for objections, extendable by
  two (reused).
* Art. 38(3): under the examination procedure, no opinion means no adoption (reused).
* Art. 39(4): continuation of phased 2014-2020 projects; total cost above EUR 500 000.
* Art. 40: entry into force on the day of publication (15 July 2021), application from
  1 January 2021.
* Annex I point 1(a): EUR 8 000 000 per Member State, EUR 28 000 000 for Cyprus, Malta and
  Greece (the same amounts as Annex I of Regulation 2021/1148, reused). Point 1(b): the rest
  35 % asylum, 30 % legal migration and integration, 35 % irregular migration and return.
  Point 2: 30 % beneficiaries of protection (temporary protection only if Directive 2001/55 is
  activated, footnote 8), 60 % applicants, 10 % resettled persons. Point 3: 50 % legally residing
  third-country nationals, 50 % first residence permits less the three excluded categories.
  Point 4: 70 % return decisions, 30 % actual departures. Point 5: reference years 2017 to 2019,
  and 2021 to 2023 for the mid-term review.
* Annex IV: four actions eligible for the 90 % rate.

## Corrections to the task brief

* The minimum shares of 15 % and 15 % are in Art. 16(2), not Art. 15; the co-financing rates are
  in Art. 15, not Art. 16.
* Art. 19 gives EUR 10 000 for Union resettlement and EUR 6 000 (not EUR 8 000) for humanitarian
  admission or national resettlement; EUR 8 000 is the increased amount of Art. 19(3) for the
  vulnerable groups.
* Art. 20 gives EUR 10 000 per relocated person, but EUR 12 000 for an unaccompanied minor, plus
  EUR 500 per transfer for the Member State covering its cost.

## Assumptions

1. Annex I point 1(b): the "remaining budgetary resources" of the initial allocation are the
   Art. 13(1)(a) amount minus the fixed amounts of the participating Member States. Which Member
   States take part (Protocols 21 and 22 to the Treaties) was not checked in this run; the list of
   participants is an input.
2. Art. 17(1): the mid-term amount is distributed entirely by the criteria (no fixed amounts),
   with totals taken over the eligible Member States.
3. Art. 17(2) is read literally, as `BMVI.midTermEligible`; the alternative reading is
   `BMVI.midTermEligibleMinCoverage`.
4. Art. 11(2), second subparagraph, exempts from the Annex III list only emergency assistance
   under Art. 31(1)(a) and (b): the crisis case (ba) inserted by Regulation 2024/1359 and the
   third-country case (c) are read as subject to it, as the text says.
5. Art. 19(1): the EUR 8 000 increase of Art. 19(3) applies only to the amount of Art. 19(2), so a
   vulnerable person resettled under the Union Framework still brings EUR 10 000.
6. Art. 19(5): a family member admitted to ensure family unity brings the amount of the route
   under which that family member is admitted (input), where the Commission accepts it.
7. Art. 35(1): the report submitted in year `y` covers the accounting year ending on 30 June of
   year `y - 1`; the first one, submitted in 2023, starts on 1 January 2021.
8. Divisions round down to the cent.

Not modelled: the qualitative duties of Arts. 4, 5(1), (2) and (4), 6, 8, 9(1) and (2), 11(3),
(7), (8), (10) and (11), 16(1) and (4) to (10), 21(2) and (3), 25, 26, 27, 29, 30, 33(1), (2),
(4) and (5), 34(2) to (4), 35(2), (4) and (5), 36 and 39(1) to (3); Annexes II, III, V, VI and
VIII (lists only cited).
-/

namespace EuLaw.Migration.AMIF

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 1 and 40) -/

/-- Art. 40: publication in the Official Journal, OJ L 251, 15.7.2021. -/
def published : Date := ⟨2021, 7, 15⟩

/-- Art. 40, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 1 and Art. 40, second paragraph: the Fund's period starts, and the Regulation applies,
    from 1 January 2021. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: the period ends on 31 December 2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: whether a day is within the period of the Fund. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 40: the Regulation applies retroactively, before its entry into force. -/
theorem applies_before_in_force : periodStart < entryIntoForce := by decide

/-- Art. 40: published in the same Official Journal issue as Regulation 2021/1148 (BMVI), with
    the same entry into force and the same period. -/
theorem same_dates_as_bmvi : entryIntoForce = Programmes.BMVI.entryIntoForce ∧
    periodStart = Programmes.BMVI.periodStart ∧ periodEnd = Programmes.BMVI.periodEnd := by
  decide

/-! ## Objectives and management (Arts. 3, 9, 11, 12 and 23) -/

/-- Art. 3(2): the four specific objectives of the Fund. -/
inductive Objective where
  /-- Art. 3(2)(a): the Common European Asylum System, including its external dimension. -/
  | asylum
  /-- Art. 3(2)(b): legal migration, integration and social inclusion. -/
  | legalMigration
  /-- Art. 3(2)(c): countering irregular migration, return, readmission and reintegration. -/
  | returnObjective
  /-- Art. 3(2)(d): solidarity and fair sharing of responsibility. -/
  | solidarity
  deriving DecidableEq, Repr

/-- Art. 3(2): the list of the specific objectives. -/
def Objective.all : List Objective := [.asylum, .legalMigration, .returnObjective, .solidarity]

/-- Art. 9(3): the management modes of the Financial Regulation, Art. 62(1)(a) to (c). -/
inductive Mode where
  /-- Art. 9(3): direct management, Art. 62(1)(a) of the Financial Regulation. -/
  | direct
  /-- Art. 9(3): shared management, Art. 62(1)(b) of the Financial Regulation. -/
  | shared
  /-- Art. 9(3): indirect management, Art. 62(1)(c) of the Financial Regulation. -/
  | indirect
  deriving DecidableEq, Repr

/-- Arts. 11(1), 12(2) and 23: which modes each part of the Fund uses: the programmes (Section 2)
    shared management, Section 3 direct or indirect, the thematic facility all three. -/
inductive Part where
  /-- Art. 12: the Member States' programmes. -/
  | programmes
  /-- Art. 23: support under direct or indirect management. -/
  | section3
  /-- Art. 11(1): the thematic facility. -/
  | thematicFacility
  deriving DecidableEq, Repr

/-- Arts. 11(1), 12(2) and 23: whether a part of the Fund may use a management mode. -/
def modeAllowed : Part → Mode → Bool
  | .programmes, m => m == .shared
  | .section3, m => m != .shared
  | .thematicFacility, _ => true

/-- Art. 23: Section 3 never uses shared management. -/
theorem section3_not_shared : modeAllowed .section3 .shared = false := rfl

/-- Art. 2(15) and Art. 15(6a): solidarity actions are the measures of Art. 56(2)(b) of
    Regulation 2024/1351 (financial contributions), reused from `AsylumMigrationManagement`. -/
def solidarityActionMeasure : AsylumMigrationManagement.SolidarityMeasure := .financial

/-! ## Actions in third countries and associated third countries (Arts. 5 and 7) -/

/-- Art. 5(3)(a) to (d): the conditions for actions in and in relation to third countries. -/
structure ThirdCountryAction where
  /-- Art. 5(3)(a): synergy and coherence with other Union instruments. -/
  coherentWithInstruments : Bool
  /-- Art. 5(3)(b): coherence with external policy and policy coherence for development. -/
  coherentWithExternalPolicy : Bool
  /-- Art. 5(3)(c): focused on measures that are not development-oriented. -/
  notDevelopmentOriented : Bool
  /-- Art. 5(3)(d): serving internal Union policies. -/
  servesInternalPolicy : Bool
  deriving Repr

/-- Art. 5(3): an action in a third country meets all four conditions. -/
def ThirdCountryAction.ok (a : ThirdCountryAction) : Bool :=
  a.coherentWithInstruments && a.coherentWithExternalPolicy && a.notDevelopmentOriented &&
    a.servesInternalPolicy

/-- Art. 7(3)(a) to (g): the minimum contents of the specific agreement with a third country. -/
structure Agreement where
  /-- Art. 7(3)(a): cooperation in the spirit of solidarity. -/
  cooperation : Bool
  /-- Art. 7(3)(b): non-refoulement, democracy, rule of law, human rights. -/
  principles : Bool
  /-- Art. 7(3)(c): fair balance of contributions and benefits. -/
  fairBalance : Bool
  /-- Art. 7(3)(d): conditions of participation and financial contributions. -/
  conditions : Bool
  /-- Art. 7(3)(e): the agreement confers decision-making power on the third country. -/
  confersDecisionPower : Bool
  /-- Art. 7(3)(f): sound financial management. -/
  financialManagement : Bool
  /-- Art. 7(3)(g) and Art. 8: rights of access for the authorising officer, OLAF and the Court
      of Auditors. -/
  auditAccess : Bool
  deriving Repr

/-- Art. 7(1) and (2): a third country may be associated if it has concluded with the Union an
    agreement on the State responsible for an asylum request and the specific agreement meets
    Art. 7(3). -/
def associable (responsibilityAgreement : Bool) (a : Agreement) : Bool :=
  responsibilityAgreement && a.cooperation && a.principles && a.fairBalance && a.conditions &&
    !a.confersDecisionPower && a.financialManagement && a.auditAccess

/-- Art. 7(2): without a responsibility agreement, no association. -/
theorem associable_needs_agreement (a : Agreement) : associable false a = false := rfl

/-! ## Budget (Arts. 10 and 13) -/

/-- Art. 10(1): financial envelope, EUR 9 882 000 000 in current prices. -/
def envelope : Nat := 988200000000

/-- Art. 10(2)(a): amount for the Member States' programmes, EUR 6 270 000 000. -/
def programmesAmount : Nat := 627000000000

/-- Art. 10(2)(b): amount for the thematic facility, EUR 3 612 000 000. -/
def thematicAmount : Nat := 361200000000

/-- Art. 10(2): the programmes and the thematic facility add up to the envelope. -/
theorem budget_split : programmesAmount + thematicAmount = envelope := by decide

/-- Art. 10(3): technical assistance at the initiative of the Commission, at most 0,42 %. -/
def technicalAssistanceBp : Nat := 42

/-- Art. 10(3): whether an amount of technical assistance stays within 0,42 % of the envelope. -/
def technicalAssistanceOk (amount : Nat) : Bool :=
  amount * 10000 ≤ envelope * technicalAssistanceBp

/-- Art. 10(3): the cap is EUR 41 504 400. -/
theorem technicalAssistance_cap :
    technicalAssistanceOk 4150440000 = true ∧ technicalAssistanceOk 4150440001 = false := by
  decide

/-- Art. 10(4): a transfer from a fund under Regulation 2021/1060 of at most 5 % of the Member
    State's initial allocation from that fund (same rule as BMVI Art. 7(7), reused). -/
def transferInOk (source : Regional.CPR2021.Fund) (initial transferred : Nat) : Bool :=
  Programmes.BMVI.transferInOk source initial transferred

/-- Art. 10(4), last sentence: transferred resources are used for the Member State concerned. -/
def transferUseOk (fromState beneficiary : MemberState) : Bool :=
  Programmes.BMVI.transferUseOk fromState beneficiary

/-- Art. 10(4): the Fund is itself one of the home affairs funds of Regulation 2021/1060. -/
theorem amif_homeAffairs : Regional.CPR2021.Fund.amif.homeAffairs = true := by decide

/-- Art. 10(5): sources of external assigned revenue (Art. 21(5) of the Financial Regulation). -/
inductive Donor where
  /-- Art. 10(5): a Member State. -/
  | memberState
  /-- Art. 10(5): another public donor. -/
  | otherPublic
  /-- Art. 10(5): a private donor. -/
  | privateDonor
  deriving DecidableEq, Repr

/-- Art. 10(5): every listed donor may contribute as external assigned revenue. -/
def mayContribute (_d : Donor) : Bool := true

/-- Art. 13(1)(a): amount allocated in accordance with Annex I, EUR 5 225 000 000. -/
def annexIAmount : Nat := 522500000000

/-- Art. 13(1)(b): amount for the mid-term adjustment of Art. 17(1), EUR 1 045 000 000. -/
def midTermAmount : Nat := 104500000000

/-- Art. 13(1): the two parts add up to the programmes' amount of Art. 10(2)(a). -/
theorem programmes_split : annexIAmount + midTermAmount = programmesAmount := by decide

/-- Art. 13(2): the thematic facility after adding the unallocated part of the mid-term amount. -/
def thematicAfterMidTerm (allocatedMidTerm : Nat) : Nat :=
  thematicAmount + (midTermAmount - allocatedMidTerm)

/-- Art. 13(2): the thematic facility never shrinks and never exceeds what remains of the
    envelope after the Annex I amount. -/
theorem thematicAfterMidTerm_bounds (a : Nat) :
    thematicAmount ≤ thematicAfterMidTerm a ∧ thematicAfterMidTerm a ≤ envelope - annexIAmount := by
  unfold thematicAfterMidTerm thematicAmount midTermAmount envelope annexIAmount
  omega

/-! ## Thematic facility (Art. 11) -/

/-- Art. 11(1), second subparagraph: the components of the thematic facility. -/
inductive Component where
  /-- Art. 11(1)(a) and Art. 18: specific actions. -/
  | specificActions
  /-- Art. 11(1)(b) and Art. 25: Union actions. -/
  | unionActions
  /-- Art. 11(1)(c) and Art. 31: emergency assistance. -/
  | emergencyAssistance
  /-- Art. 11(1)(d) and Art. 19: resettlement and humanitarian admission. -/
  | resettlement
  /-- Art. 11(1)(e) and Art. 20: transfers of applicants or beneficiaries of protection. -/
  | transfers
  /-- Art. 11(1)(f) and Art. 26: the European Migration Network. -/
  | emn
  deriving DecidableEq, Repr

/-- Art. 31(1): the emergency situations that may trigger emergency assistance. -/
inductive EmergencyCase where
  /-- Art. 31(1)(a): exceptional migratory situation in one or more Member States. -/
  | exceptionalInflux
  /-- Art. 31(1)(b): mass influx of displaced persons within the meaning of Directive 2001/55. -/
  | massInflux
  /-- Art. 31(1)(ba): situation of crisis, Art. 1(4)(a) of Regulation 2024/1359. -/
  | crisis
  /-- Art. 31(1)(c): exceptional migratory situation in a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 11(2), second subparagraph: funding is limited to the Annex III actions, except
    emergency assistance under Art. 31(1)(a) and (b) (Assumption 4). -/
def annexIIIOnly : Component → Option EmergencyCase → Bool
  | .emergencyAssistance, some .exceptionalInflux => false
  | .emergencyAssistance, some .massInflux => false
  | _, _ => true

/-- Art. 11(2): emergency assistance for a crisis under Art. 31(1)(ba) stays limited to Annex III
    (counterexample to "all emergency assistance is exempt"). -/
theorem crisis_not_exempt : annexIIIOnly .emergencyAssistance (some .crisis) = true ∧
    annexIIIOnly .emergencyAssistance (some .massInflux) = false := by decide

/-- Art. 11(4): at least 20 % of the initial thematic allocation to objective (d). -/
def solidarityMinimumBp : Nat := 2000

/-- Art. 11(9): at least 5 % of the initial thematic allocation for integration measures by
    local and regional authorities. -/
def localIntegrationMinimumBp : Nat := 500

/-- Art. 11(4) and (9): whether the thematic facility's allocations meet both minimums. -/
def thematicMinimaOk (solidarity localIntegration : Nat) : Bool :=
  decide (solidarity * 10000 ≥ thematicAmount * solidarityMinimumBp) &&
    decide (localIntegration * 10000 ≥ thematicAmount * localIntegrationMinimumBp)

/-- Art. 11(4) and (9): the minimums are EUR 722 400 000 and EUR 180 600 000. -/
theorem thematicMinima_values : thematicMinimaOk 72240000000 18060000000 = true ∧
    thematicMinimaOk 72239999999 18060000000 = false ∧
    thematicMinimaOk 72240000000 18059999999 = false := by decide

/-- Art. 11(5) and (6): an action put in doubt by a reasoned opinion under Art. 258 TFEU is not
    selected (same rule as BMVI Art. 8(4) and (5), reused). -/
def selectable (affectedByReasonedOpinion : Bool) : Bool :=
  Programmes.BMVI.selectable affectedByReasonedOpinion

/-! ## Pre-financing (Art. 14) -/

/-- Art. 14(1): the yearly pre-financing instalment, in basis points (the schedule of BMVI
    Art. 11(1), reused). -/
def prefinancingBp (y : Nat) : Nat := Programmes.BMVI.prefinancingBp y

/-- Art. 14(1): the instalments are 4 %, 3 % and four times 5 %. -/
theorem prefinancing_values : prefinancingBp 2021 = 400 ∧ prefinancingBp 2022 = 300 ∧
    prefinancingBp 2023 = 500 ∧ prefinancingBp 2026 = 500 ∧ prefinancingBp 2027 = 0 := by decide

/-- Art. 14(1) and (2): pre-financing paid by the end of year `y` for a programme adopted in year
    `a`, in basis points (reused from BMVI Art. 11). -/
def cumulativePrefinancingBp (a y : Nat) : Nat := Programmes.BMVI.cumulativePrefinancingBp a y

/-- Art. 14: pre-financing never exceeds 27 %. -/
theorem cumulativePrefinancing_le (a y : Nat) : cumulativePrefinancingBp a y ≤ 2700 :=
  Programmes.BMVI.cumulativePrefinancing_le a y

/-- Art. 14: pre-financing paid grows over time. -/
theorem cumulativePrefinancing_mono (a : Nat) {y z : Nat} (h : y ≤ z) :
    cumulativePrefinancingBp a y ≤ cumulativePrefinancingBp a z :=
  Programmes.BMVI.cumulativePrefinancing_mono a h

/-- Art. 14(1) and Art. 90(4) of Regulation 2021/1060: the AMIF does not follow the yearly
    0,5 % instalments of Art. 90(2) of that Regulation (reused `CPR2021`). -/
theorem cpr_instalments_excluded :
    Regional.CPR2021.regularPreFinancingApplies .amif false = false := by decide

/-! ## Co-financing (Art. 15) -/

/-- Art. 15(1) to (6a): types of action for the maximum Union contribution. -/
inductive ActionType where
  /-- Art. 15(1): any other project. -/
  | standard
  /-- Art. 15(2): projects under specific actions. -/
  | specificAction
  /-- Art. 15(3) and Annex IV. -/
  | annexIV
  /-- Art. 15(4): operating support. -/
  | operatingSupport
  /-- Art. 15(5) and Art. 31: emergency assistance. -/
  | emergency
  /-- Art. 15(6): technical assistance at the initiative of Member States. -/
  | memberStateTA
  /-- Art. 15(6a): solidarity actions (Art. 2(15)). -/
  | solidarity
  deriving DecidableEq, Repr

/-- Art. 15(1) to (6a): maximum Union contribution, in basis points of eligible expenditure. -/
def maxRateBp : ActionType → Nat
  | .standard => 7500
  | .specificAction | .annexIV => 9000
  | _ => 10000

/-- Art. 15: every rate is at least the 75 % of Art. 15(1) and at most 100 %. -/
theorem maxRate_bounds (t : ActionType) : 7500 ≤ maxRateBp t ∧ maxRateBp t ≤ 10000 := by
  cases t <;> decide

/-- Art. 15: the rates are those of the sister instrument BMVI (Art. 12 of Regulation
    2021/1148) for the matching action types. -/
theorem rates_match_bmvi :
    maxRateBp .standard = Programmes.BMVI.maxRateBp .standard ∧
    maxRateBp .annexIV = Programmes.BMVI.maxRateBp .annexIV ∧
    maxRateBp .operatingSupport = Programmes.BMVI.maxRateBp .operatingSupport ∧
    maxRateBp .solidarity = Programmes.BMVI.maxRateBp .solidarity := by decide

/-- Art. 15(1) to (8): a Union contribution is lawful if it stays within the maximum rate of the
    base (`BMVI.RateBase`, Art. 15(8)). -/
def contributionOk (t : ActionType) (b : Programmes.BMVI.RateBase)
    (publicPart privatePart contribution : Nat) : Bool :=
  contribution * 10000 ≤ b.amount publicPart privatePart * maxRateBp t

/-- Art. 15(1) and (3): an 80 % contribution to a standard project is unlawful; on an Annex IV
    action it is lawful. -/
theorem standard_vs_annexIV :
    contributionOk .standard .total 100 0 80 = false ∧
    contributionOk .annexIV .total 100 0 80 = true := by decide

/-- Art. 15(8): a public-only base never allows more than a total base. -/
theorem publicOnly_le_total (t : ActionType) (p q c : Nat)
    (h : contributionOk t .publicOnly p q c = true) : contributionOk t .total p q c = true := by
  unfold contributionOk Programmes.BMVI.RateBase.amount at *
  apply decide_eq_true
  exact Nat.le_trans (of_decide_eq_true h) (Nat.mul_le_mul_right _ (Nat.le_add_right p q))

/-- Annex IV: actions eligible for the 90 % rate of Art. 15(3). -/
inductive AnnexIVAction where
  /-- Annex IV, first indent: integration by local and regional authorities and civil society. -/
  | localIntegration
  /-- Annex IV, second indent: alternatives to detention. -/
  | alternativesToDetention
  /-- Annex IV, third indent: assisted voluntary return and reintegration. -/
  | voluntaryReturn
  /-- Annex IV, fourth indent: vulnerable persons and applicants with special needs, minors. -/
  | vulnerablePersons
  deriving DecidableEq, Repr

/-- Annex IV and Art. 15(3): every Annex IV action may receive 90 %. -/
def AnnexIVAction.rateBp (_a : AnnexIVAction) : Nat := maxRateBp .annexIV

/-! ## Member States' programmes (Art. 16) -/

/-- Art. 16(2): minimum share for objectives (a) and (b), 15 % each. -/
def objectiveMinimumBp : Nat := 1500

/-- Art. 16(2) and (3): at least 15 % of the Art. 13(1) resources to objective (a) and at least
    15 % to objective (b), unless the programme explains in detail, for that objective, why less
    does not jeopardise it. -/
def minimumSharesOk (resources asylum legal : Nat) (explainAsylum explainLegal : Bool) : Bool :=
  (explainAsylum || decide (asylum * 10000 ≥ resources * objectiveMinimumBp)) &&
    (explainLegal || decide (legal * 10000 ≥ resources * objectiveMinimumBp))

/-- Art. 16(2): the two minimums leave 70 % of the resources free (non-vacuity: 15 % each with
    no explanation passes). -/
theorem minimumShares_witness : minimumSharesOk 1000 150 150 false false = true ∧
    minimumSharesOk 1000 149 150 false false = false ∧
    minimumSharesOk 1000 149 150 true false = true := by decide

/-- Art. 16(2): more resources for objective (a) never make the programme non-compliant. -/
theorem minimumShares_mono_asylum (r a a' l : Nat) (ea el : Bool) (h : a ≤ a')
    (hok : minimumSharesOk r a l ea el = true) : minimumSharesOk r a' l ea el = true := by
  unfold minimumSharesOk at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  refine ⟨?_, hok.2⟩
  rcases hok.1 with h1 | h1
  · exact Or.inl h1
  · exact Or.inr (Nat.le_trans h1 (Nat.mul_le_mul_right _ h))

/-- Art. 16(11): a project with or in a third country needs prior consultation of the
    Commission before its approval. -/
def thirdCountryProjectApprovable (withThirdCountry commissionConsulted : Bool) : Bool :=
  !withThirdCountry || commissionConsulted

/-! ## Mid-term review (Art. 17) -/

/-- Art. 17(1): the mid-term allocation is made in 2024. -/
def midTermYear : Nat := 2024

/-- Art. 17(1): the mid-term funding is effective as of 1 January 2025. -/
def midTermEffective : Date := ⟨2025, 1, 1⟩

/-- Annex I point 5: reference years of the data, 2017 to 2019 for the initial allocation and
    2021 to 2023 for the mid-term review (the same years as BMVI, reused). -/
def referenceYears (midTerm : Bool) : List Nat := Programmes.BMVI.referenceYears midTerm

/-- Art. 17(2), literal reading (Assumption 3): eligible for the additional allocation unless at
    least 10 % of the initial allocation is not covered by payment applications. -/
def midTermEligible (initial covered : Nat) : Bool := Programmes.BMVI.midTermEligible initial covered

/-- Art. 17(2): the literal reading excludes a Member State with only half its allocation
    covered. -/
theorem midTerm_half_excluded : midTermEligible 100 50 = false ∧ midTermEligible 100 91 = true ∧
    midTermEligible 100 90 = false := by decide

/-! ## Specific actions (Art. 18) -/

/-- Art. 18(2): specific-action funding may be used for another action only in duly justified
    circumstances approved by the Commission (same rule as BMVI Art. 15(2), reused). -/
def specificFundingReuseOk (otherAction justifiedAndApproved : Bool) : Bool :=
  Programmes.BMVI.specificFundingReuseOk otherAction justifiedAndApproved

/-! ## Resettlement and humanitarian admission (Art. 19) -/

/-- Art. 19(1) and (2): how a person was admitted. -/
inductive Route where
  /-- Art. 19(1): resettlement under the Union Framework of Regulation 2024/1350. -/
  | unionResettlement
  /-- Art. 19(2): humanitarian admission under the Union Framework of Regulation 2024/1350. -/
  | humanitarianAdmission
  /-- Art. 19(2): admission under a national resettlement scheme. -/
  | nationalResettlement
  deriving DecidableEq, Repr

/-- Art. 19(3)(a) to (d): the vulnerable groups that raise the amount. -/
inductive VulnerableGroup where
  /-- Art. 19(3)(a): women and children at risk. -/
  | womenChildrenAtRisk
  /-- Art. 19(3)(b): unaccompanied minors. -/
  | unaccompaniedMinor
  /-- Art. 19(3)(c): medical needs that only humanitarian admission can address. -/
  | medicalNeeds
  /-- Art. 19(3)(d): legal or physical protection needs, including victims of violence or
      torture. -/
  | protectionNeeds
  deriving DecidableEq, Repr

/-- Art. 19: a person admitted, with the vulnerable groups the person belongs to. -/
structure Admission where
  /-- Art. 19(1) and (2): the route of admission. -/
  route : Route
  /-- Art. 19(3): the vulnerable groups (empty if none). -/
  groups : List VulnerableGroup
  /-- Art. 19(5): a family member admitted to ensure family unity. -/
  familyMember : Bool := false
  /-- Art. 19(7): the person was effectively resettled or admitted. -/
  effective : Bool := true
  deriving Repr

/-- Art. 19(1): EUR 10 000 per person resettled under the Union Framework. -/
def resettlementAmount : Nat := 1000000

/-- Art. 19(2): EUR 6 000 per person admitted through humanitarian admission or a national
    resettlement scheme. -/
def humanitarianAmount : Nat := 600000

/-- Art. 19(3): EUR 8 000 for a person of Art. 19(2) in a vulnerable group. -/
def vulnerableAmount : Nat := 800000

/-- Art. 19(1) to (4): the amount for one person, paid once whatever the number of groups
    (Art. 19(4)); the increase of Art. 19(3) applies only to Art. 19(2) (Assumption 5). -/
def Admission.amount (a : Admission) : Nat :=
  match a.route with
  | .unionResettlement => resettlementAmount
  | _ => if a.groups.isEmpty then humanitarianAmount else vulnerableAmount

/-- Art. 19(7): the amount may be included in payment applications only for a person
    effectively resettled or admitted; Art. 19(5): for a family member, only where the
    Commission accepts it ("where appropriate", Assumption 6). -/
def Admission.claimable (a : Admission) (familyAccepted : Bool) : Nat :=
  if a.effective && (!a.familyMember || familyAccepted) then a.amount else 0

/-- Art. 19: the total for a list of persons (each listed once, Art. 19(4)). -/
def resettlementTotal (familyAccepted : Bool) : List Admission → Nat
  | [] => 0
  | a :: as => a.claimable familyAccepted + resettlementTotal familyAccepted as

/-- Art. 19: no person brings more than EUR 10 000. -/
theorem amount_le (a : Admission) : a.amount ≤ resettlementAmount := by
  unfold Admission.amount
  split
  · exact Nat.le_refl _
  · split <;> decide

/-- Art. 19(3): belonging to a vulnerable group never lowers the amount. -/
theorem vulnerable_mono (r : Route) (g : VulnerableGroup) (gs : List VulnerableGroup) :
    ({ route := r, groups := [] } : Admission).amount ≤
      ({ route := r, groups := g :: gs } : Admission).amount := by
  cases r <;> simp [Admission.amount, resettlementAmount, humanitarianAmount, vulnerableAmount]

/-- Art. 19(4): a person in several groups brings the amount once. -/
theorem amount_once (r : Route) (g h : VulnerableGroup) :
    ({ route := r, groups := [g, h] } : Admission).amount =
      ({ route := r, groups := [g] } : Admission).amount := by
  cases r <;> rfl

/-- Art. 19(1) and (3), Assumption 5: a vulnerable person resettled under the Union Framework
    brings EUR 10 000, not EUR 8 000. -/
theorem union_vulnerable : ({ route := .unionResettlement, groups := [.medicalNeeds] } :
    Admission).amount = 1000000 := rfl

/-- Art. 19(7): a person not effectively admitted brings nothing. -/
theorem not_effective_zero (a : Admission) (b : Bool) (h : a.effective = false) :
    a.claimable b = 0 := by
  simp [Admission.claimable, h]

/-- Art. 19: the total grows when a person is added. -/
theorem resettlementTotal_cons_ge (b : Bool) (a : Admission) (as : List Admission) :
    resettlementTotal b as ≤ resettlementTotal b (a :: as) := by
  simp only [resettlementTotal]; omega

/-! ## Transfers and relocation (Art. 20) -/

/-- Art. 20(1)(a) and (b): the status of a relocated person. -/
inductive Relocated where
  /-- Art. 20(1)(a): an applicant for international protection. -/
  | applicant
  /-- Art. 20(1)(b): a beneficiary of international protection. -/
  | beneficiary
  deriving DecidableEq, Repr

/-- Art. 20(1), first subparagraph: EUR 10 000 per relocated person. -/
def relocationAmount : Nat := 1000000

/-- Art. 20(1), second subparagraph: EUR 12 000 for an unaccompanied minor. -/
def relocationMinorAmount : Nat := 1200000

/-- Art. 20(1): the amount for the Member State of relocation (Arts. 67 and 68 of Regulation
    2024/1351), whatever the status. -/
def relocationFor (_s : Relocated) (unaccompaniedMinor : Bool) : Nat :=
  if unaccompaniedMinor then relocationMinorAmount else relocationAmount

/-- Art. 20(2) and (3): EUR 500 for the Member State covering the cost of the transfer. -/
def transferCostAmount : Nat := 50000

/-- Art. 20(3): the Dublin-type transfers of Art. 36(1)(a), (b) or (c) of Regulation 2024/1351
    carried out under Art. 46 of that Regulation. -/
def dublinTransferContribution (underArt36_1abc carriedOutUnderArt46 : Bool) : Nat :=
  if underArt36_1abc && carriedOutUnderArt46 then transferCostAmount else 0

/-- Art. 20(4): the amounts are allocated only if the person was effectively transferred, or
    registered as an applicant in the Member State responsible. -/
def relocationAllocated (s : Relocated) (minor effective : Bool) : Nat :=
  if effective then relocationFor s minor else 0

/-- Art. 20(1): the minor's amount is higher, and the status does not matter. -/
theorem relocation_minor_more (s t : Relocated) :
    relocationFor s false < relocationFor t true ∧ relocationFor s false = relocationFor t false := by
  cases s <;> cases t <;> decide

/-- Art. 20(1), (2): a relocation of an unaccompanied minor brings EUR 12 000 to the receiving
    State and EUR 500 to the State covering the transfer. -/
theorem relocation_example :
    relocationAllocated .applicant true true + transferCostAmount = 1250000 := by decide

/-- Art. 20(3): a transfer not carried out under Art. 46 of Regulation 2024/1351 brings
    nothing. -/
theorem dublin_needs_art46 : dublinTransferContribution true false = 0 := rfl

/-! ## Operating support (Art. 21, Annex VII) -/

/-- Art. 21(1): operating support up to 15 % of the programme allocation. -/
def operatingSupportBp : Nat := 1500

/-- Art. 21(1): whether operating support stays within the cap. -/
def operatingSupportOk (allocation operating : Nat) : Bool :=
  decide (operating * 10000 ≤ allocation * operatingSupportBp)

/-- Art. 21(1): the cap is lower than the 33 % of BMVI Art. 16(1). -/
theorem operatingSupport_lower_than_bmvi :
    operatingSupportBp < Programmes.BMVI.operatingSupportBp := by decide

/-- Annex VII: categories of operating cost. -/
inductive OpCost where
  /-- Annex VII, first indent: staff costs. -/
  | staff
  /-- Annex VII, second indent: maintenance or replacement of equipment, including ICT. -/
  | equipmentServices
  /-- Annex VII, third indent: maintenance and repair of infrastructure. -/
  | infrastructureServices
  /-- Costs not listed in Annex VII (for instance rent or running costs). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 21(4) and Annex VII: the listed costs are covered under every specific objective. -/
def opCostEligible (_o : Objective) : OpCost → Bool
  | .other => false
  | _ => true

/-! ## International organisations (Art. 22) -/

/-- Art. 22(2) and (10): the managing authority must carry out management verifications (same
    rule as BMVI Art. 18, reused). -/
def verificationsRequired (p : Programmes.BMVI.IOProject) : Bool := p.verificationsRequired

/-- Art. 22(7): the beneficiary submits its accounts each year by 15 October. -/
def ioAccountsDeadline (y : Nat) : Date := ⟨y, 10, 15⟩

/-! ## Eligible entities (Art. 24) -/

/-- Art. 24(1) and (2): kinds of applicant. -/
inductive Entity where
  /-- Art. 24(1)(a)(i): established in a Member State or a linked overseas country or
      territory. -/
  | memberState
  /-- Art. 24(1)(a)(ii): established in a third country associated under Art. 7. -/
  | associatedThirdCountry
  /-- Art. 24(1)(a)(iii): established in a third country listed in the work programme. -/
  | listedThirdCountry
  /-- A third country neither associated nor listed. -/
  | otherThirdCountry
  /-- Art. 24(1)(b): created under Union law, or a relevant international organisation. -/
  | unionOrInternational
  /-- Art. 24(2): a natural person. -/
  | naturalPerson
  deriving DecidableEq, Repr

/-- Art. 24: eligibility of an entity, given whether the work programme covers its country
    (Art. 24(1)(a)(ii)) and the consortium it is part of (Art. 24(3), reused
    `BMVI.Consortium`). -/
def entityEligible (e : Entity) (coveredByWorkProgramme : Bool)
    (c : Option Programmes.BMVI.Consortium) : Bool :=
  match e with
  | .memberState | .unionOrInternational => true
  | .associatedThirdCountry => coveredByWorkProgramme
  | .listedThirdCountry =>
    match c with
    | some k => decide (2 ≤ k.independentEntities ∧ 1 ≤ k.memberStateEntities)
    | none => false
  | .otherThirdCountry | .naturalPerson => false

/-- Art. 24(2): natural persons are never eligible. -/
theorem naturalPerson_ineligible (w : Bool) (c : Option Programmes.BMVI.Consortium) :
    entityEligible .naturalPerson w c = false := rfl

/-- Art. 24(3): a listed third-country entity alone is not eligible. -/
theorem listed_needs_consortium (w : Bool) : entityEligible .listedThirdCountry w none = false :=
  rfl

/-! ## Technical and emergency assistance (Arts. 28 and 31) -/

/-- Art. 28: technical assistance at the initiative of the Commission at 100 %. -/
def commissionTARateBp : Nat := 10000

/-- Art. 31(1)(b): a mass influx is established by a valid Council Decision under Art. 5 of
    Directive 2001/55 (reused `TemporaryProtection`). -/
def massInfluxEstablished (d : Option TemporaryProtection.CouncilDecision) : Bool :=
  match d with
  | some c => c.valid
  | none => false

/-- Art. 31(1): the facts on which emergency assistance may be granted. -/
structure Emergency where
  /-- Art. 31(1): the case invoked. -/
  case : EmergencyCase
  /-- Art. 31(1)(b): the Council Decision under Directive 2001/55, if any. -/
  councilDecision : Option TemporaryProtection.CouncilDecision := none
  /-- Art. 31(1): the emergency is duly justified and the needs urgent and specific. -/
  dulyJustified : Bool
  deriving Repr

/-- Art. 31(1): emergency assistance may be decided (within available resources); for the mass
    influx of point (b), a Council Decision must exist. -/
def Emergency.qualifies (e : Emergency) : Bool :=
  e.dulyJustified && (e.case != .massInflux || massInfluxEstablished e.councilDecision)

/-- Art. 31(3): pre-financing for emergency assistance up to 95 % of the Union contribution. -/
def emergencyPrefinancingBp : Nat := Programmes.BMVI.emergencyPrefinancingBp

/-- Art. 31(5): expenditure before the application is covered if not incurred before 1 January
    2021 (same rule as BMVI Art. 25(5), reused). -/
def emergencyCostEligibleInTime (incurred application : Date) : Bool :=
  Programmes.BMVI.emergencyCostEligibleInTime incurred application

/-- Art. 31(6): last day in force of an immediately applicable emergency financing decision
    (18 months, as BMVI Art. 25(7), reused). -/
def emergencyDecisionEnd (adopted : Date) : Date := Programmes.BMVI.emergencyDecisionEnd adopted

/-- Art. 31(6): whether an emergency financing decision is in force on a day. -/
def emergencyDecisionInForce (adopted d : Date) : Bool :=
  Programmes.BMVI.emergencyDecisionInForce adopted d

/-! ## Cumulative financing (Art. 32) -/

/-- Art. 32(1): cumulative financing (same rule as BMVI Art. 26(1), reused). -/
def cumulativeOk (eligibleCosts : Nat) (cs : List Programmes.CERV.Contribution) : Bool :=
  Programmes.BMVI.cumulativeOk eligibleCosts cs

/-- Art. 32(2): Seal of Excellence, three cumulative conditions (reused). -/
def sealOfExcellence (p : Programmes.CERV.Proposal) : Bool := Programmes.BMVI.sealOfExcellence p

/-! ## Monitoring, evaluation and reporting (Arts. 33 to 35) -/

/-- Art. 33(3): the year of the milestones. -/
def milestoneYear : Nat := 2024

/-- Art. 33(3): the year of the targets. -/
def targetYear : Nat := 2029

/-- Art. 33(3): baseline of an output indicator. -/
def outputBaseline : Nat := 0

/-- Art. 34(1): mid-term evaluation by 31 December 2024. -/
def midTermEvaluationDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 35(1): an annual performance report is due in a year from 2023 to 2031. -/
def aprDue (y : Nat) : Bool := Programmes.BMVI.aprDue y

/-- Art. 35(1): the deadline of the report of a year, 15 February. -/
def aprDeadline (y : Nat) : Date := ⟨y, 2, 15⟩

/-- Art. 35(1), second subparagraph: the period covered by the report submitted in year `y`, the
    last accounting year before that year (Art. 2(29) of Regulation 2021/1060, reused), the first
    one from 1 January 2021 (Assumption 7). -/
def aprPeriod (y : Nat) : Date × Date := Regional.CPR2021.accountingYear periodStart (y - 1)

/-- Art. 35(1): the first report covers 1 January 2021 to 30 June 2022, the last one the
    accounting year ending on 30 June 2030. -/
theorem aprPeriod_ends : aprPeriod 2023 = (⟨2021, 1, 1⟩, ⟨2022, 6, 30⟩) ∧
    aprPeriod 2031 = Regional.CPR2021.finalAccountingYear := by decide

/-- Art. 35(1): nine reports in all, the first in 2023 and the last in 2031. -/
theorem apr_count : ((List.range' 2015 25).filter aprDue).length = 9 ∧ aprDue 2022 = false ∧
    aprDue 2032 = false := by decide

/-- Art. 35(3): last day for the Commission's observations, two months after receipt (reused). -/
def observationsEnd (hol : List Date) (received : Date) : Nat :=
  Programmes.BMVI.observationsEnd hol received

/-- Art. 35(3): the report is deemed accepted if the Commission made no observations by the end
    of the period (reused). -/
def deemedAccepted (hol : List Date) (received : Date) (observed : Option Date) : Bool :=
  Programmes.BMVI.deemedAccepted hol received observed

/-! ## Delegated and implementing acts (Arts. 37 and 38) -/

/-- Art. 37(2): the delegation runs until 31 December 2027. -/
def delegationEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 37(2): the delegation ends with the period of the Fund. -/
theorem delegation_ends_with_period : delegationEnd = periodEnd := rfl

/-- Art. 37(6): the objection period, two months extendable by two (reused). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Programmes.BMVI.objectionEnd hol notified extended

/-- Art. 38(2) to (4): the procedure used by each implementing act of the Regulation: advisory
    for the report template (Art. 35(5)), examination for financing decisions (Art. 11(8)),
    urgency for emergency decisions (Art. 31(6)); reused `BMVI.Procedure`. -/
def procedureOf : Nat → Programmes.BMVI.Procedure
  | 35 => .advisory
  | 31 => .urgency
  | _ => .examination

/-- Art. 38(3), second subparagraph: a financing decision of Art. 11(8) cannot be adopted
    without an opinion. -/
theorem financing_needs_opinion :
    Programmes.BMVI.mayAdoptWithoutOpinion (procedureOf 11) = false := rfl

/-! ## Transitional provisions (Art. 39) -/

/-- Art. 39(4)(b): threshold of total cost, EUR 500 000. -/
def phasedThreshold : Nat := 50000000

/-- Art. 39(4): a phased project selected under Regulation 516/2014 may continue if all the
    conditions (a) to (e) are met, it was selected under shared management, and its cost exceeds
    EUR 500 000 (same structure as BMVI Art. 33(4), reused, with the AMIF threshold). -/
def phasedMayContinue (p : Programmes.BMVI.PhasedProject) : Bool :=
  p.twoPhases && decide (phasedThreshold < p.totalCost) && p.paymentsSplit &&
    p.secondPhaseEligible && p.commitment && p.sharedManagement

/-- Art. 39(4)(b): a project costing exactly EUR 500 000 does not qualify. -/
theorem phased_threshold_strict (p : Programmes.BMVI.PhasedProject)
    (h : p.totalCost = phasedThreshold) : phasedMayContinue p = false := by
  simp [phasedMayContinue, h]

/-! ## Allocation key (Annex I) -/

/-- Annex I point 1(a): fixed amount, EUR 28 000 000 for Cyprus, Malta and Greece, EUR 8 000 000
    for every other Member State (the same amounts as BMVI Annex I, reused). -/
def fixedAmount (m : MemberState) : Nat := Programmes.BMVI.fixedAmount m

/-- Annex I point 1(a): the fixed amounts of the participating Member States. -/
def fixedTotal (ps : List MemberState) : Nat := (ps.map fixedAmount).sum

/-- Annex I point 1(b): asylum, 35 %. -/
def asylumBp : Nat := 3500
/-- Annex I point 1(b): legal migration and integration, 30 %. -/
def legalBp : Nat := 3000
/-- Annex I point 1(b): countering irregular migration including returns, 35 %. -/
def returnBp : Nat := 3500

/-- Annex I point 1(b): the three pots add up to 100 %. -/
theorem pots_sum : asylumBp + legalBp + returnBp = 10000 := by decide

/-- Annex I point 3(b): first residence permits counted, less the three excluded categories
    (work permits under 12 months, students and similar, researchers). -/
def countedFirstPermits (all workUnder12Months studies research : Nat) : Nat :=
  all - workUnder12Months - studies - research

/-- Annex I points 2 to 4: the data of a Member State (or totals), averaged over the reference
    years of point 5. -/
structure Data where
  /-- Annex I point 2(a), first and second indents: refugees and subsidiary protection. -/
  protectedPersons : Nat
  /-- Annex I point 2(a), third indent: temporary protection (footnote 8). -/
  temporaryProtection : Nat
  /-- Annex I point 2(b): applicants for international protection. -/
  applicants : Nat
  /-- Annex I point 2(c): persons being or having been resettled. -/
  resettled : Nat
  /-- Annex I point 3(a): legally residing third-country nationals. -/
  legallyResiding : Nat
  /-- Annex I point 3(b): first residence permits counted (`countedFirstPermits`). -/
  firstPermits : Nat
  /-- Annex I point 4(a): third-country nationals subject to a return decision. -/
  returnDecisions : Nat
  /-- Annex I point 4(b): third-country nationals who actually left after an order to leave. -/
  departures : Nat
  deriving Repr

/-- Annex I: field-wise sum of data. -/
def Data.add (a b : Data) : Data :=
  ⟨a.protectedPersons + b.protectedPersons, a.temporaryProtection + b.temporaryProtection,
   a.applicants + b.applicants, a.resettled + b.resettled, a.legallyResiding + b.legallyResiding,
   a.firstPermits + b.firstPermits, a.returnDecisions + b.returnDecisions,
   a.departures + b.departures⟩

/-- Annex I: no data. -/
def Data.zero : Data := ⟨0, 0, 0, 0, 0, 0, 0, 0⟩

/-- Annex I: totals over the participating Member States. -/
def totalData (ds : List Data) : Data := ds.foldr Data.add Data.zero

/-- Annex I point 2(a) and footnote 8: persons counted for the 30 % criterion; temporary
    protection only when Directive 2001/55 has been activated. -/
def Data.protectedCount (d : Data) (tpActivated : Bool) : Nat :=
  d.protectedPersons + (if tpActivated then d.temporaryProtection else 0)

/-- Helper for Annex I: a share in basis points, rounded down (reused). -/
def share (x bp : Nat) : Nat := Programmes.BMVI.share x bp

/-- Helper for Annex I: a Member State's part of a pot in proportion to its figure (reused). -/
def part (pot mine total : Nat) : Nat := Programmes.BMVI.part pot mine total

/-- Annex I point 2: the asylum pot, 30 % protected persons, 60 % applicants, 10 % resettled. -/
def asylumPart (pot : Nat) (me tot : Data) (tp : Bool) : Nat :=
  part (share pot 3000) (me.protectedCount tp) (tot.protectedCount tp) +
    part (share pot 6000) me.applicants tot.applicants +
    part (share pot 1000) me.resettled tot.resettled

/-- Annex I point 3: the legal migration pot, 50 % legally residing, 50 % first permits. -/
def legalPart (pot : Nat) (me tot : Data) : Nat :=
  part (share pot 5000) me.legallyResiding tot.legallyResiding +
    part (share pot 5000) me.firstPermits tot.firstPermits

/-- Annex I point 4: the return pot, 70 % return decisions, 30 % actual departures. -/
def returnPart (pot : Nat) (me tot : Data) : Nat :=
  part (share pot 7000) me.returnDecisions tot.returnDecisions +
    part (share pot 3000) me.departures tot.departures

/-- Annex I point 1(b) and points 2 to 4: allocation of the criteria amount `r` to a Member State
    with data `me`, given the totals `tot` and whether temporary protection counts (`tp`). -/
def criteriaAllocation (r : Nat) (me tot : Data) (tp : Bool) : Nat :=
  asylumPart (share r asylumBp) me tot tp + legalPart (share r legalBp) me tot +
    returnPart (share r returnBp) me tot

/-- Annex I: a Member State's figures are each at most the totals. -/
def Data.le (me tot : Data) : Prop :=
  me.protectedPersons ≤ tot.protectedPersons ∧ me.temporaryProtection ≤ tot.temporaryProtection ∧
  me.applicants ≤ tot.applicants ∧ me.resettled ≤ tot.resettled ∧
  me.legallyResiding ≤ tot.legallyResiding ∧ me.firstPermits ≤ tot.firstPermits ∧
  me.returnDecisions ≤ tot.returnDecisions ∧ me.departures ≤ tot.departures

/-- Helper for Annex I: the protected count respects the totals. -/
theorem protectedCount_le (me tot : Data) (tp : Bool) (h1 : me.protectedPersons ≤ tot.protectedPersons)
    (h2 : me.temporaryProtection ≤ tot.temporaryProtection) :
    me.protectedCount tp ≤ tot.protectedCount tp := by
  unfold Data.protectedCount
  cases tp <;> simp <;> omega

/-- Annex I point 1(b): no Member State receives more than the criteria amount. -/
theorem criteriaAllocation_le (r : Nat) (me tot : Data) (tp : Bool) (h : me.le tot) :
    criteriaAllocation r me tot tp ≤ r := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  unfold criteriaAllocation asylumPart legalPart returnPart part
  have a1 := Programmes.BMVI.part_le (share (share r asylumBp) 3000) _ _
    (protectedCount_le me tot tp h1 h2)
  have a2 := Programmes.BMVI.part_le (share (share r asylumBp) 6000) _ _ h3
  have a3 := Programmes.BMVI.part_le (share (share r asylumBp) 1000) _ _ h4
  have a4 := Programmes.BMVI.part_le (share (share r legalBp) 5000) _ _ h5
  have a5 := Programmes.BMVI.part_le (share (share r legalBp) 5000) _ _ h6
  have a6 := Programmes.BMVI.part_le (share (share r returnBp) 7000) _ _ h7
  have a7 := Programmes.BMVI.part_le (share (share r returnBp) 3000) _ _ h8
  have s1 : share (share r asylumBp) 3000 + share (share r asylumBp) 6000 +
      share (share r asylumBp) 1000 + share (share r legalBp) 5000 +
      share (share r legalBp) 5000 + share (share r returnBp) 7000 +
      share (share r returnBp) 3000 ≤ r := by
    unfold share Programmes.BMVI.share asylumBp legalBp returnBp
    omega
  omega

/-- Annex I point 2(b): more applicants never lower the allocation (totals fixed). -/
theorem criteriaAllocation_mono_applicants (r : Nat) (me tot : Data) (tp : Bool) {n : Nat}
    (h : me.applicants ≤ n) :
    criteriaAllocation r me tot tp ≤ criteriaAllocation r { me with applicants := n } tot tp := by
  unfold criteriaAllocation asylumPart legalPart returnPart part
  have := Programmes.BMVI.part_mono (share (share r asylumBp) 6000) tot.applicants h
  dsimp only [Data.protectedCount]
  omega

/-- Annex I footnote 8: temporary protection counts only when Directive 2001/55 is activated
    (counterexample: a Member State hosting only temporary protection beneficiaries gets nothing
    from the 30 % criterion otherwise). -/
theorem temporaryProtection_counts_only_if_activated :
    asylumPart 1000 ⟨0, 10, 0, 0, 0, 0, 0, 0⟩ ⟨10, 10, 10, 10, 0, 0, 0, 0⟩ false = 0 ∧
    asylumPart 1000 ⟨0, 10, 0, 0, 0, 0, 0, 0⟩ ⟨10, 10, 10, 10, 0, 0, 0, 0⟩ true = 150 := by decide

/-- Annex I point 2(a) and footnote 8: activation follows a valid Council Decision establishing a
    mass influx (Directive 2001/55, Art. 5, reused). -/
def tpActivated (d : Option TemporaryProtection.CouncilDecision) : Bool := massInfluxEstablished d

/-- Annex I point 1: initial allocation of a participating Member State: its fixed amount and its
    criteria share of what remains of the Art. 13(1)(a) amount (Assumption 1). -/
def initialAllocation (ps : List (MemberState × Data)) (m : MemberState) (me : Data) (tp : Bool) :
    Nat :=
  fixedAmount m +
    criteriaAllocation (annexIAmount - fixedTotal (ps.map Prod.fst)) me (totalData (ps.map Prod.snd)) tp

/-- Art. 17(1): mid-term allocation of an eligible Member State, by the criteria of Annex I
    point 1(b) and points 2 to 5 only (Assumption 2). -/
def midTermAllocation (eligible : List Data) (me : Data) (tp : Bool) : Nat :=
  criteriaAllocation midTermAmount me (totalData eligible) tp

/-- Annex I point 1(a): the fixed amount of Cyprus, Malta and Greece is 3,5 times the ordinary
    one. -/
theorem fixed_ratio : 2 * fixedAmount .cyprus = 7 * fixedAmount .austria := by decide

/-- Annex I point 1(a): with all 27 Member States the fixed amounts take EUR 276 000 000 of the
    Art. 13(1)(a) amount (illustrative: the actual participants are an input, Assumption 1). -/
theorem fixedTotal_all27 : fixedTotal Institutions.allStates = 27600000000 := by
  simp [fixedTotal, Institutions.allStates, fixedAmount, Programmes.BMVI.fixedAmount]

/-- Annex I point 1: the fixed amounts of all 27 Member States fit in the Annex I amount. -/
theorem fixed_within_annexI : fixedTotal Institutions.allStates ≤ annexIAmount := by
  rw [fixedTotal_all27]; decide

end EuLaw.Migration.AMIF
