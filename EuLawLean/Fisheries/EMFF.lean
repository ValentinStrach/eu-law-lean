import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Regional.CPR2014
import EuLawLean.Regional.Funds2014
import EuLawLean.Fisheries.EMFAF
import EuLawLean.Fisheries.Baltic

/-!
# Regulation (EU) No 508/2014: European Maritime and Fisheries Fund (EMFF)

Regulation (EU) No 508/2014 of the European Parliament and of the Council of 15 May 2014 on the
European Maritime and Fisheries Fund and repealing Council Regulations (EC) No 2328/2003, (EC)
No 861/2006, (EC) No 1198/2006 and (EC) No 791/2007 and Regulation (EU) No 1255/2011 of the
European Parliament and of the Council (OJ L 149, 20.5.2014, p. 1), ELI
<http://data.europa.eu/eli/reg/2014/508/oj>.

Source: consolidated version 02014R0508-20220723 (23 July 2022), retrieved from CELLAR on
11 December 2026. It includes M1 (Delegated Regulation (EU) 2017/1787, Annex III), M2
(Regulation (EU) 2019/1022, Art. 34), M3 (Regulation (EU) 2020/460), M4 (Regulation (EU)
2020/560, the COVID-19 measures: Arts. 13(6), 33(1)(d), 33(3a), 44(4a), 67 and others), M5
(Regulation (EU) 2020/1781, Art. 34 for the Baltic), M6 (Regulation (EU) 2022/1278, the measures
for Russia's war of aggression against Ukraine: Arts. 13(7), 33(1)(d), 67, 68(3)) and the
corrigendum C1 (OJ L 88, 31.3.2017, p. 22). CELLAR records no amending act after 2022/1278.
CELLAR also records Regulation (EU) 2019/497 as amending this Regulation; it is not among the
amending acts listed in the consolidated version, its text was not checked and it is not
modelled. The Regulation was succeeded for 2021-2027 by Regulation (EU) 2021/1139 (EMFAF,
`EuLaw.Fisheries.EMFAF`), whose Art. 65 keeps 2014-2020 programmes under this Regulation.
Pending proposals were not checked against their text; none is modelled.

Units: amounts in euro cents (`eur n` is EUR n); rates and aid intensities in basis points
(75 % is `7500`); vessel lengths in centimetres; engine power in kW; days of activity as whole
days. Percentages of amounts are compared exactly by cross multiplication where the text sets a
ceiling, and rounded down where the model computes an amount.

Reuse: the eligibility period of Art. 65(2) of Regulation 1303/2013 (`Regional.CPR2014`,
`Regional.Funds2014`), its special starting dates (`CPR2014.specialStart`) and its Art. 65(6)
selection bar (`CPR2014.maySelect`); the vessel, person, age and five-year helpers of the
successor fund (`Fisheries.EMFAF.Vessel`, `EMFAF.Person`, `EMFAF.ageAt`, `EMFAF.fiveYearEnd`,
`EMFAF.recoveryRequired`); the Baltic stocks of Regulation 2016/1139 (`Fisheries.Baltic.Stock`);
periods of years under Regulation 1182/71 (`Time.Reg1182_71`); entry into force with
`Institutions.OfficialJournal.entryIntoForce`.

## Checked figures and rules

* Art. 3(2)(14): small-scale coastal fishing is fishing by vessels under 12 metres not using
  towed gear (the same test as `EMFAF.Vessel.smallScaleCoastal`).
* Art. 6: the six Union priorities.
* Art. 10(1): an application is inadmissible for an identified period where the operator
  (a) committed a serious infringement under Art. 42 of Regulation 1005/2008 or Art. 90(1) of
  Regulation 1224/2009, (b) was involved with IUU-listed vessels or vessels of non-cooperating
  third countries, (c) committed a serious infringement of the CFP identified in other legislation,
  or (d) committed an offence of Arts. 3 and 4 of Directive 2008/99/EC, for support under
  Chapter II of Title V (aquaculture) only. Art. 10(2): continued compliance during the operation
  and five years after the final payment. Art. 10(3): fraud under the EFF or the EMFF.
  Art. 10(4)(a): the period is at least one year.
* Art. 11: ineligible operations: (a) increasing fishing capacity or the ability to find fish,
  (b) construction or importation of fishing vessels, (c) temporary or permanent cessation unless
  otherwise provided for, (d) exploratory fishing, (e) transfer of ownership of a business,
  (f) direct restocking unless a Union conservation measure or experimental restocking.
* Art. 13(1): shared management resources EUR 5 749 331 600 for 2014-2020 (Annex II, seven
  annual amounts that add up to it). Art. 13(2): EUR 580 000 000 for control (Art. 76);
  Art. 13(3): EUR 520 000 000 for data collection (Art. 77); Art. 13(4): EUR 192 500 000 for
  outermost regions, per year at most EUR 6 450 000 (Azores and Madeira), EUR 8 700 000 (Canary
  Islands) and EUR 12 350 000 (French outermost regions), which is exactly seven years of those
  ceilings. Art. 13(5): control and data resources are interchangeable. Art. 13(6): 10 % of them
  may go to COVID-19 measures. Art. 13(7): they may be reallocated to Art. 33(1)(d), 44(4a), 67
  and 68(3) for the consequences of Russia's war of aggression.
* Art. 14(1): direct management resources EUR 647 275 400; with Art. 13(1) the total is
  EUR 6 396 607 000. Art. 14(2) and Annex III (as replaced by M1): indicative distribution, 52 %
  for the Art. 82 objectives and 48 % for the Art. 85 objectives, applied to the Art. 14 amount
  excluding the Art. 92 allocation (footnote 25).
* Art. 25(1): no transfer of a supported vessel outside the Union for five years after payment;
  recovery in proportion to the period of non-compliance. Art. 25(3): total support for
  Art. 33(1)(a) to (c), Art. 34 and engine replacement under Art. 41 at most the higher of
  EUR 6 000 000 and 15 % of the Union support for priorities 1, 2 and 5. Art. 25(4): Art. 29(4)
  support at most 5 % of the Union support. Art. 25(5): Art. 33 support to vessel owners is
  deducted from Art. 34 support for the same vessel.
* Art. 29(3), (4): trainees under 30, unemployed, at most two years on a small-scale coastal
  vessel of a fisherman of at least 50; at most EUR 40 000 per beneficiary.
* Art. 30(4): diversification support at most 50 % of the business plan budget and EUR 75 000.
* Art. 31: start-up support for a young fisherman (natural person, first acquisition, under 40 at
  the application, five years as fisherman or equivalent training); vessel under 24 metres,
  equipped for sea fishing, 5 to 30 years old, in a balanced fleet segment; at most 25 % of the
  acquisition cost and EUR 75 000. Art. 44(2): for inland fishing the conditions of
  Art. 31(2)(b) and (d) do not apply.
* Art. 33(1): temporary cessation (a) for Commission, emergency or conservation measures,
  (b) for non-renewal of a sustainable fisheries partnership agreement, (c) under a management
  or multiannual plan, (d) between 1 February and 31 December 2020 because of COVID-19, or on or
  after 24 February 2022 because of Russia's war of aggression; point (d) expenditure is eligible
  from 1 February 2020 or 24 February 2022. Art. 33(2): six months per vessel at most during the
  eligibility period for points (a) to (c), no maximum for point (d). Art. 33(3): owners of active
  vessels or fishermen with at least 120 days at sea in the last two calendar years.
  Art. 33(3a): for point (d) a pro rata of 120 days for vessels or fishermen of less than two
  years, and fishermen on foot. Art. 33(4): all fishing activities suspended. Art. 44(4a): inland
  cessation under point (d).
* Art. 34(1): permanent cessation only by scrapping, in the operational programme and as a tool
  of an Art. 22(4) CFP action plan showing imbalance. Art. 34(2): owners or fishermen with at
  least 90 days per year at sea in the last two calendar years; for Eastern Baltic cod the years
  2017 and 2018. Art. 34(3): pro rata refund if the fisherman returns to fishing less than two
  years after the application. Art. 34(4): granted until 31 December 2017 unless for the plans of
  Regulation 2019/1022 (western Mediterranean) or 2016/1139 (Eastern Baltic cod, Western Baltic
  cod, Western Baltic herring, Art. 8a); Art. 34(4a): expenditure eligible from 16 July 2019 and
  1 December 2020 respectively. Art. 34(5): payment after removal of the capacity and withdrawal
  of licences; no new vessel registered within five years of receipt. Art. 34(6): without
  scrapping for retrofit to activities other than commercial fishing (not for the Baltic) or
  for traditional wooden vessels with a land-based heritage function.
* Art. 41(2): engine replacement or modernisation only for vessels up to 12 m (no more power),
  12 to 18 m (at least 20 % less) and 18 to 24 m (at least 30 % less). Art. 41(3): balanced
  segment. Art. 41(4), (5): certified or verified engine power, payment after removal of the kW.
  Art. 41(6): the reduction may be achieved by a group of vessels of the same category.
  Art. 41(7): at most the higher of EUR 1 500 000 and 3 % of the Union support for priorities
  1, 2 and 5. Art. 41(8): small-scale coastal priority up to 60 % of the engine support.
  Art. 41(9): owners only, once per type of investment and vessel.
* Art. 42(2): on-board quality investments only with selective gear and at least 60 days at sea
  in the two preceding calendar years.
* Art. 66(3): production and marketing plan support at most 12 % of the average annual value of
  production of the preceding three calendar years. Art. 66(4): advance of 50 % to 100 %.
* Art. 67: storage aid for COVID-19 or the war of aggression: at most the technical and
  financial costs, at most 25 % of the annual quantities put up for sale, at most 20 % of the
  average annual value of production 2017-2019; ends 31 December 2020 except for the war;
  eligible from 1 February 2020 or 24 February 2022; paid once the products are released for
  human consumption.
* Art. 94(2): EMFF contribution rate between 20 % and 75 % of eligible public expenditure.
  Art. 94(3): 100 % for Arts. 67 and 70; 50 % for Art. 33(1)(a) to (c), Art. 34 and Art. 41(2);
  70 % for Art. 76(2)(e); 90 % for Art. 76(2)(a) to (d) and (f) to (l); 80 % for Art. 77.
  Art. 94(4): plus ten percentage points where the whole of priority 4 is delivered through
  community-led local development.
* Art. 95(1): maximum aid intensity 50 %. Art. 95(2): 100 % for public law bodies and SGEI
  operators, Arts. 67, 70, 77, 33, 34, 54, 55, 56, 68(3), 69(3) and 80. Art. 95(3): 50 % to 100 %
  for collective operations. Art. 95(4) and Annex I: plus 30 points (small-scale coastal),
  35 (remote Greek islands and Dugi Otok, Vis, Mljet, Lastovo), 35 (outermost regions),
  10 (organisations of fishermen or collective beneficiaries outside Chapter III of Title V),
  25 (producer and interbranch organisations), 30 (Art. 76), 40 (Art. 76 for small-scale coastal
  fisheries); minus 20 (Art. 41(2) engines) and minus 20 (enterprises other than SMEs).
* Art. 130: entry into force on the day following publication (21 May 2014), application from
  1 January 2014.

## Case law

* C-386/18, Coöperatieve Producentenorganisatie en Beheersgroep Texel (19 December 2019, operative
  part read on CELLAR): Art. 66(1) precludes a Member State from refusing to act on a producer
  organisation's application because its national law does not yet provide for processing it
  (point 1), but does not by itself give producer organisations a right to the support (point 2);
  Art. 65(6) of Regulation 1303/2013 does not preclude a grant for a production and marketing
  plan applied for after its preparation and implementation (point 3), because the plan is a
  continuous action over the programming period.

## Assumptions

* Art. 13(5): "interchangeably" is read as a single ceiling for the sum of the control and data
  collection allocations of a Member State.
* Art. 31(2)(c): "between 5 and 30 years old" includes both bounds, with the age of the vessel an
  input in completed years. "Equivalent vocational training" is the `qualified` flag of
  `EMFAF.Person`.
* Art. 33(1)(d): a COVID-19 cessation must lie wholly within 1 February to 31 December 2020; a
  cessation for the war must start on or after 24 February 2022; every cessation must end within
  the eligibility period (31 December 2023).
* Art. 33(2): six months are counted as 183 days, summed over all cessations of the vessel under
  points (a) to (c). The text gives no conversion.
* Art. 33(3a): "the proportion of 120 days" is 120 days times the days of registration (or work)
  within the two calendar years over the days of those two years, compared exactly.
* Art. 34(2): "90 days per year during the last two calendar years" requires 90 days in each of
  the two years.
* Art. 34(6): the derogation replaces only the scrapping requirement; conditions (a) and (b) of
  Art. 34(1) still apply. The exclusion of the Baltic applies only to the retrofit derogation of
  the first subparagraph.
* Art. 41(2): a vessel of exactly 12 m is in point (a), of exactly 18 m in point (b), of exactly
  24 m in point (c); vessels over 24 m are excluded.
* Art. 94: a cessation under Art. 33(1)(d) falls under priority 1 at the rate of Art. 94(2).
* Art. 95(5) leaves the combination of several Annex I conditions to an implementing act that
  was not read in this run. The model applies the largest increase and every reduction, then caps
  the result at 100 %. Art. 95(3) and the 100 % cases of Art. 95(2) are maxima to which Annex I is
  not added.
* Art. 67(1)(c): the 20 % ceiling is compared with the aid of one year.

Not modelled: programming and operational programmes (Arts. 17 to 24), the other measures of
Title V (Arts. 26 to 28, 32, 35 to 40, 43, 45 to 65, 68 to 80), direct management (Title VI),
technical assistance, monitoring, evaluation, financial control and corrections (Arts. 97 to
125), delegation and committee rules (Arts. 126 and 127).
-/

namespace EuLaw.Fisheries.EMFF

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-- Helper for Arts. 13, 14, 25, 29 to 31 and 41: EUR `n` in cents (all amounts of the
    Regulation are whole euros). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Art. 130) and link with the CPR and the EMFAF -/

/-- Art. 130: publication in the OJ (OJ L 149, 20.5.2014). -/
def publication : Date := ⟨2014, 5, 20⟩

/-- Art. 130, first paragraph: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 130: the Regulation entered into force on 21 May 2014. -/
theorem inForce_eq : inForce = ⟨2014, 5, 21⟩ := by decide

/-- Art. 130, second paragraph: the Regulation applies from 1 January 2014. -/
def appliesFrom : Date := ⟨2014, 1, 1⟩

/-- Art. 130: application starts with the CPR programming period (Art. 65(2) of Reg. 1303/2013). -/
theorem appliesFrom_cpr : appliesFrom = EuLaw.Regional.CPR2014.periodStart := rfl

/-- Art. 130: the Regulation applies retroactively, before its entry into force. -/
theorem retroactive : appliesFrom < inForce := by decide

/-- Arts. 33(2), 34(4a) and 67(2): the eligibility period of Art. 65(2) of Regulation 1303/2013
    ends on 31 December 2023. -/
def eligibilityEnd : Date := EuLaw.Regional.CPR2014.eligibilityEnd

/-- Helper for Art. 33(2): the CPR and the Fund Regulations 2014 use the same end of
    eligibility. -/
theorem eligibilityEnd_funds : eligibilityEnd = EuLaw.Regional.Funds2014.eligibilityEnd := rfl

/-- Art. 65(1) of Regulation 2021/1139: 2014-2020 programmes remain under this Regulation. -/
def regime : EuLaw.Fisheries.EMFAF.Regime := .emff

/-- Art. 65(1) of Regulation 2021/1139: a programme not from 2021 is an EMFF programme. -/
theorem regime_2014_programmes : EuLaw.Fisheries.EMFAF.regimeFor false = regime := rfl

/-! ## Union priorities (Art. 6) and small-scale coastal fishing (Art. 3(2)(14)) -/

/-- Art. 6: the six Union priorities. -/
inductive Priority where
  /-- Art. 6(1): sustainable fisheries. -/
  | fisheries
  /-- Art. 6(2): sustainable aquaculture. -/
  | aquaculture
  /-- Art. 6(3): implementation of the CFP (data, control). -/
  | cfp
  /-- Art. 6(4): employment and territorial cohesion. -/
  | cohesion
  /-- Art. 6(5): marketing and processing. -/
  | marketing
  /-- Art. 6(6): Integrated Maritime Policy. -/
  | imp
  deriving DecidableEq, Repr

/-- Arts. 25(3) and 41(7): the priorities whose allocation sets the fleet ceilings (Art. 6(1),
    (2) and (5)). -/
def Priority.fleetBase : Priority → Bool
  | .fisheries | .aquaculture | .marketing => true
  | _ => false

/-- Art. 3(2)(14): small-scale coastal fishing vessel, under 12 metres and without towed gear. -/
def smallScaleCoastal (v : EuLaw.Fisheries.EMFAF.Vessel) : Bool := v.smallScaleCoastal

/-- Art. 3(2)(14): the EMFF and the EMFAF use the same small-scale coastal test. -/
theorem smallScaleCoastal_iff (v : EuLaw.Fisheries.EMFAF.Vessel) :
    smallScaleCoastal v = (decide (v.lengthCm < 1200) && !v.towedGear) := rfl

/-! ## Admissibility of applications (Art. 10) -/

/-- Art. 10(1) and (3): grounds of inadmissibility. -/
inductive Ground where
  /-- Art. 10(1)(a): serious infringement under Art. 42 of Reg. 1005/2008 or Art. 90(1) of Reg.
      1224/2009. -/
  | seriousInfringement
  /-- Art. 10(1)(b): involvement with IUU-listed vessels or vessels of non-cooperating third
      countries. -/
  | iuuVessel
  /-- Art. 10(1)(c): other serious infringement of the CFP rules. -/
  | otherCfpInfringement
  /-- Art. 10(1)(d): offence under Arts. 3 and 4 of Directive 2008/99/EC. -/
  | environmentalOffence
  /-- Art. 10(3): fraud in the context of the EFF or the EMFF. -/
  | fraud
  deriving DecidableEq, Repr

/-- Art. 10(1), (3) and (4): a determination by the competent authority and its period. -/
structure Exclusion where
  /-- The ground found. -/
  ground : Ground
  /-- Art. 10(4)(b): first day of the period. -/
  start : Date
  /-- Art. 10(4)(a): length of the period in months. -/
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 10(4)(a): the period lasts at least one year. -/
def Exclusion.durationOk (e : Exclusion) : Bool := 12 ≤ e.months

/-- Art. 10(1) and (3): the exclusion bars an application made on `applied`; point (d) only for
    support under Chapter II of Title V (`aquaculture`). -/
def Exclusion.covers (e : Exclusion) (aquaculture : Bool) (applied : Date) : Bool :=
  (e.ground != .environmentalOffence || aquaculture) && decide (e.start ≤ applied) &&
    decide (applied < e.start.addMonths e.months)

/-- Art. 10(1) and (3): the application is inadmissible. -/
def inadmissible (exs : List Exclusion) (aquaculture : Bool) (applied : Date) : Bool :=
  exs.any (·.covers aquaculture applied)

/-- Art. 10(1)(d): an environmental offence does not bar an application outside aquaculture. -/
theorem environmental_only_aquaculture (s : Date) (m : Nat) (d : Date) :
    inadmissible [⟨.environmentalOffence, s, m⟩] false d = false := by
  simp [inadmissible, Exclusion.covers]

/-- Art. 10(1): further determinations never make an inadmissible application admissible. -/
theorem inadmissible_append (xs ys : List Exclusion) (aq : Bool) (d : Date)
    (h : inadmissible xs aq d = true) : inadmissible (xs ++ ys) aq d = true := by
  simp only [inadmissible] at h ⊢
  simp [List.any_append, h]

/-- Art. 10(2): a breach between the application and five years after the final payment is a
    breach of the continued compliance duty (the same window as Art. 11(2) of Regulation
    2021/1139, `EMFAF.recoveryRequired`). -/
def complianceBreach (applied finalPayment occurred : Date) : Bool :=
  EuLaw.Fisheries.EMFAF.recoveryRequired applied finalPayment occurred

/-! ## Ineligible operations (Art. 11) -/

/-- Art. 11: the grounds of ineligibility. -/
inductive Ineligible where
  /-- Art. 11(a): increasing fishing capacity or the ability to find fish. -/
  | capacity
  /-- Art. 11(b): construction or importation of fishing vessels. -/
  | newOrImportedVessel
  /-- Art. 11(c): temporary or permanent cessation not otherwise provided for. -/
  | cessation
  /-- Art. 11(d): exploratory fishing. -/
  | exploratory
  /-- Art. 11(e): transfer of ownership of a business. -/
  | ownershipTransfer
  /-- Art. 11(f): direct restocking. -/
  | restocking
  deriving DecidableEq, Repr

/-- Art. 11: the features of an operation relevant to ineligibility. -/
structure Operation where
  /-- Art. 11(a): increases the fishing capacity of a vessel. -/
  increasesCapacity : Bool := false
  /-- Art. 11(a): equipment increasing the ability to find fish. -/
  fishFinding : Bool := false
  /-- Art. 11(b): construction of a new fishing vessel. -/
  newVessel : Bool := false
  /-- Art. 11(b): importation of a fishing vessel. -/
  importsVessel : Bool := false
  /-- Art. 11(c): temporary or permanent cessation of fishing activities. -/
  cessation : Bool := false
  /-- Art. 11(c): the cessation is provided for in the Regulation (Arts. 33, 34, 44(4a)). -/
  cessationProvidedFor : Bool := false
  /-- Art. 11(d): exploratory fishing. -/
  exploratory : Bool := false
  /-- Art. 11(e): transfer of ownership of a business. -/
  transfersBusiness : Bool := false
  /-- Art. 11(f): direct restocking. -/
  directRestocking : Bool := false
  /-- Art. 11(f): restocking explicitly provided as a conservation measure by a Union act. -/
  restockingConservation : Bool := false
  /-- Art. 11(f): experimental restocking. -/
  experimentalRestocking : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11: the grounds that make the operation ineligible. -/
def Operation.grounds (o : Operation) : List Ineligible :=
  (if o.increasesCapacity || o.fishFinding then [.capacity] else []) ++
  (if o.newVessel || o.importsVessel then [.newOrImportedVessel] else []) ++
  (if o.cessation && !o.cessationProvidedFor then [.cessation] else []) ++
  (if o.exploratory then [.exploratory] else []) ++
  (if o.transfersBusiness then [.ownershipTransfer] else []) ++
  (if o.directRestocking && !(o.restockingConservation || o.experimentalRestocking)
    then [.restocking] else [])

/-- Art. 11: the operation is not excluded. -/
def Operation.eligible (o : Operation) : Bool := o.grounds.isEmpty

/-- Art. 11(c): a cessation provided for in Art. 33 or 34 is not excluded by Art. 11. -/
theorem provided_cessation_eligible :
    ({ cessation := true, cessationProvidedFor := true } : Operation).eligible = true := by decide

/-- Art. 11(a) and (c): a provided-for cessation that also increases capacity is still excluded
    (counterexample to "Arts. 33 and 34 always prevail"). -/
theorem provided_cessation_with_capacity :
    ({ cessation := true, cessationProvidedFor := true, increasesCapacity := true } :
      Operation).eligible = false := by decide

/-- Art. 11(f): experimental restocking is not excluded. -/
theorem experimental_restocking_eligible :
    ({ directRestocking := true, experimentalRestocking := true } : Operation).eligible = true := by
  decide

/-! ## Budget (Arts. 13 and 14, Annexes II and III) -/

/-- Art. 13(1): resources for commitments under shared management, 2014-2020. -/
def sharedResources : Nat := eur 5749331600

/-- Art. 13(2): resources for control and enforcement (Art. 76). -/
def controlResources : Nat := eur 580000000

/-- Art. 13(3): resources for data collection (Art. 77). -/
def dataResources : Nat := eur 520000000

/-- Art. 13(4): resources for the compensation of outermost regions (Chapter V of Title V). -/
def outermostResources : Nat := eur 192500000

/-- Annex II: annual breakdown of the shared management commitments, 2014 to 2020. -/
def annexII : List Nat :=
  [788060689, 798128031, 805423852, 818478098, 837523233, 843250018, 858467679].map eur

/-- Annex II: the annual amounts add up to the Art. 13(1) total. -/
theorem annexII_total : annexII.sum = sharedResources := by decide

/-- Art. 13(2) to (4): the earmarked amounts fit within the Art. 13(1) total. -/
theorem earmarked_le_shared :
    controlResources + dataResources + outermostResources ≤ sharedResources := by decide

/-- Art. 13(4): the three groups of outermost regions. -/
inductive OutermostGroup where
  /-- Art. 13(4)(a): Azores and Madeira. -/
  | azoresMadeira
  /-- Art. 13(4)(b): Canary Islands. -/
  | canaryIslands
  /-- Art. 13(4)(c): French outermost regions (Art. 349 TFEU). -/
  | frenchOutermost
  deriving DecidableEq, Repr

/-- Art. 13(4): yearly ceiling of the compensation. -/
def OutermostGroup.annualCap : OutermostGroup → Nat
  | .azoresMadeira => eur 6450000
  | .canaryIslands => eur 8700000
  | .frenchOutermost => eur 12350000

/-- Art. 13(4): the yearly compensation of a group stays within its ceiling. -/
def outermostCompensationOk (g : OutermostGroup) (yearly : Nat) : Bool := yearly ≤ g.annualCap

/-- Art. 13(4): the EUR 192 500 000 are exactly seven years of the three yearly ceilings. -/
theorem outermost_seven_years :
    7 * (OutermostGroup.azoresMadeira.annualCap + OutermostGroup.canaryIslands.annualCap +
      OutermostGroup.frenchOutermost.annualCap) = outermostResources := by decide

/-- Art. 13(2), (3) and (5): a Member State's control and data collection spending, used
    interchangeably, stays within the sum of the two allocations (see Assumptions). -/
def controlDataOk (allocControl allocData spentControl spentData : Nat) : Bool :=
  spentControl + spentData ≤ allocControl + allocData

/-- Art. 13(5): control spending may exceed the control allocation if data spending is lower. -/
theorem interchangeable_example : controlDataOk 100 100 150 50 = true := by decide

/-- Art. 13(6): ceiling of the control and data resources usable for COVID-19 measures (10 %). -/
def covidCap (control data : Nat) : Nat := (control + data) / 10

/-- Art. 13(6): at Union level, EUR 110 000 000 of the control and data resources. -/
theorem covidCap_union : covidCap controlResources dataResources = eur 110000000 := by decide

/-- Art. 13(7): measures to which control and data resources may be reallocated because of
    Russia's war of aggression against Ukraine. -/
inductive WarMeasure where
  /-- Art. 33(1)(d): temporary cessation. -/
  | cessation
  /-- Art. 44(4a): inland temporary cessation. -/
  | inlandCessation
  /-- Art. 67: storage aid. -/
  | storageAid
  /-- Art. 68(3): compensation for market disruption. -/
  | marketCompensation
  deriving DecidableEq, Repr

/-- Art. 13(7): the four reallocation targets. -/
def warMeasures : List WarMeasure := [.cessation, .inlandCessation, .storageAid, .marketCompensation]

/-- Art. 14(1): resources for commitments under direct management, 2014-2020. -/
def directResources : Nat := eur 647275400

/-- Arts. 13(1) and 14(1): total EMFF resources for 2014-2020. -/
def totalResources : Nat := sharedResources + directResources

/-- Arts. 13(1) and 14(1): the total is EUR 6 396 607 000. -/
theorem totalResources_eq : totalResources = eur 6396607000 := by decide

/-- Art. 14(2) and Annex III: indicative percentages for the objectives of Art. 82 (IMP). -/
def annexIIIArt82 : List Nat := [6, 24, 17, 5]

/-- Art. 14(2) and Annex III: indicative percentages for the objectives of Art. 85 (CFP and
    Law of the Sea). -/
def annexIIIArt85 : List Nat := [11, 11, 13, 7, 6]

/-- Annex III: the indicative percentages add up to 100 % (52 % and 48 %). -/
theorem annexIII_total :
    annexIIIArt82.sum = 52 ∧ annexIIIArt85.sum = 48 ∧ annexIIIArt82.sum + annexIIIArt85.sum = 100 :=
  by decide

/-- Annex III, footnote 25: indicative amount of an objective, a percentage of the Art. 14 amount
    excluding the allocation under Art. 92 (rounded down). -/
def annexIIIAmount (art92 pct : Nat) : Nat := (directResources - art92) * pct / 100

/-! ## General conditions (Art. 25) -/

/-- Art. 25(1): amount recovered when a supported vessel is transferred outside the Union within
    five years of the payment, in proportion to the remaining period (rounded down). -/
def transferRecovery (paid : Nat) (payment transfer : Date) : Nat :=
  if payment.toDays ≤ transfer.toDays ∧ transfer.toDays ≤ EuLaw.Fisheries.EMFAF.fiveYearEnd payment
  then paid * (EuLaw.Fisheries.EMFAF.fiveYearEnd payment - transfer.toDays) /
    (EuLaw.Fisheries.EMFAF.fiveYearEnd payment - payment.toDays)
  else 0

/-- Art. 25(1): the recovery never exceeds the support paid. -/
theorem transferRecovery_le (paid : Nat) (p t : Date) : transferRecovery paid p t ≤ paid := by
  unfold transferRecovery
  split
  · rename_i h
    apply Nat.div_le_of_le_mul
    have hle : EuLaw.Fisheries.EMFAF.fiveYearEnd p - t.toDays ≤
        EuLaw.Fisheries.EMFAF.fiveYearEnd p - p.toDays := by omega
    calc paid * (EuLaw.Fisheries.EMFAF.fiveYearEnd p - t.toDays)
        ≤ paid * (EuLaw.Fisheries.EMFAF.fiveYearEnd p - p.toDays) := Nat.mul_le_mul_left _ hle
      _ = (EuLaw.Fisheries.EMFAF.fiveYearEnd p - p.toDays) * paid := Nat.mul_comm _ _
  · exact Nat.zero_le _

/-- Art. 25(1): nothing is recovered for a transfer after the five years. -/
theorem transferRecovery_late (paid : Nat) (p t : Date)
    (h : EuLaw.Fisheries.EMFAF.fiveYearEnd p < t.toDays) : transferRecovery paid p t = 0 := by
  unfold transferRecovery
  split
  · exfalso; omega
  · rfl

/-- Art. 25(3): ceiling of the support for Art. 33(1)(a) to (c), Art. 34 and engine replacement,
    the higher of EUR 6 000 000 and 15 % of the Union support for priorities 1, 2 and 5. -/
def fleetCeiling (allocatedP125 : Nat) : Nat := max (eur 6000000) (allocatedP125 * 15 / 100)

/-- Art. 25(3): the fleet support stays within the ceiling. -/
def fleetSupportOk (allocatedP125 fleetSupport : Nat) : Bool :=
  fleetSupport ≤ fleetCeiling allocatedP125

/-- Art. 25(3): the ceiling grows with the allocation. -/
theorem fleetCeiling_mono {a b : Nat} (h : a ≤ b) : fleetCeiling a ≤ fleetCeiling b := by
  unfold fleetCeiling
  have : a * 15 / 100 ≤ b * 15 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Art. 25(4): support under Art. 29(4) at most 5 % of the Union support of the Member State. -/
def traineeTotalOk (allocated total : Nat) : Bool := total * 100 ≤ allocated * 5

/-- Art. 25(5): permanent cessation support to a vessel owner after deducting the temporary
    cessation support received for the same vessel. -/
def permanentAfterDeduction (art34 art33Received : Nat) : Nat := art34 - art33Received

/-- Art. 25(5): the deduction never increases the support. -/
theorem permanentAfterDeduction_le (a b : Nat) : permanentAfterDeduction a b ≤ a := Nat.sub_le a b

/-! ## Human capital and diversification (Arts. 29 and 30) -/

/-- Art. 29(3): a traineeship on board. -/
structure Traineeship where
  /-- Age of the trainee. -/
  traineeAge : Nat
  /-- Recognised as unemployed by the Member State. -/
  unemployed : Bool
  /-- Duration in months. -/
  months : Nat
  /-- Vessel of the training. -/
  vessel : EuLaw.Fisheries.EMFAF.Vessel
  /-- Age of the professional fisherman owning the vessel and accompanying the trainee. -/
  ownerAge : Nat
  /-- Contract recognised by the Member State, including the sustainable fishing courses. -/
  recognisedContract : Bool
  deriving DecidableEq, Repr

/-- Art. 29(3): the traineeship qualifies (trainee under 30, at most two years, small-scale
    coastal vessel, fisherman of at least 50). -/
def Traineeship.ok (t : Traineeship) : Bool :=
  t.traineeAge < 30 && t.unemployed && t.months ≤ 24 && smallScaleCoastal t.vessel &&
    50 ≤ t.ownerAge && t.recognisedContract

/-- Art. 29(4): at most EUR 40 000 per beneficiary during the programming period. -/
def traineeSupportOk (totalForBeneficiary : Nat) : Bool := totalForBeneficiary ≤ eur 40000

/-- Art. 30(4): ceiling of diversification support, 50 % of the business plan budget and
    EUR 75 000 per beneficiary. -/
def diversificationCap (planBudget : Nat) : Nat := min (planBudget * 50 / 100) (eur 75000)

/-! ## Start-up support for young fishermen (Arts. 31 and 44(2)) -/

/-- Art. 31(3): a young fisherman: natural person acquiring a fishing vessel for the first time,
    under 40 at the application, with five years as fisherman or equivalent vocational
    training. -/
def youngFisherman (p : EuLaw.Fisheries.EMFAF.Person) (firstAcquisition : Bool)
    (applied : Date) : Bool :=
  firstAcquisition && decide (EuLaw.Fisheries.EMFAF.ageAt p.birth applied < 40) &&
    (5 ≤ p.yearsAsFisher || p.qualified)

/-- Art. 31(2), with Art. 44(2) for inland vessels: the vessel is under 24 metres, 5 to 30 years
    old, and (sea vessels only) equipped for sea fishing and in a balanced segment. -/
def startUpVesselOk (v : EuLaw.Fisheries.EMFAF.Vessel) (ageYears : Nat) : Bool :=
  decide (v.lengthCm < 2400) && 5 ≤ ageYears && ageYears ≤ 30 &&
    (v.inland || (v.equipped && v.segmentBalanced))

/-- Art. 31(4): ceiling of the support, 25 % of the acquisition cost and EUR 75 000. -/
def startUpCap (acquisitionCost : Nat) : Nat := min (acquisitionCost * 25 / 100) (eur 75000)

/-- Art. 31: the start-up support may be granted for this amount. -/
def startUpSupportOk (p : EuLaw.Fisheries.EMFAF.Person) (firstAcquisition : Bool)
    (applied : Date) (v : EuLaw.Fisheries.EMFAF.Vessel) (ageYears acquisitionCost support : Nat) :
    Bool :=
  youngFisherman p firstAcquisition applied && startUpVesselOk v ageYears &&
    support ≤ startUpCap acquisitionCost

/-- Art. 31(4): the support never exceeds EUR 75 000. -/
theorem startUpCap_le_75000 (c : Nat) : startUpCap c ≤ eur 75000 := Nat.min_le_right _ _

/-- Art. 31(4): the support never exceeds 25 % of the acquisition cost. -/
theorem startUpCap_le_quarter (c : Nat) : startUpCap c ≤ c * 25 / 100 := Nat.min_le_left _ _

/-- Art. 31(4): the ceiling grows with the acquisition cost. -/
theorem startUpCap_mono {a b : Nat} (h : a ≤ b) : startUpCap a ≤ startUpCap b := by
  unfold startUpCap
  have : a * 25 / 100 ≤ b * 25 / 100 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Art. 31(3) compared with Art. 17(2) of Regulation 2021/1139: a fisherman aged exactly 40
    qualifies under the EMFAF ("no more than 40") but not under the EMFF ("under 40"). -/
theorem forty_emfaf_not_emff :
    EuLaw.Fisheries.EMFAF.Person.qualifies ⟨⟨1980, 1, 1⟩, 10, false⟩ ⟨2020, 6, 1⟩ = true ∧
      youngFisherman ⟨⟨1980, 1, 1⟩, 10, false⟩ true ⟨2020, 6, 1⟩ = false := by decide

/-! ## Temporary cessation (Arts. 33 and 44(4a)) -/

/-- Art. 33(1): the cases of temporary cessation. -/
inductive CessationCase where
  /-- Art. 33(1)(a): Commission or emergency measures (Arts. 12, 13 CFP) or conservation
      measures (Art. 7 CFP), including biological recovery periods. -/
  | conservation
  /-- Art. 33(1)(b): non-renewal of a sustainable fisheries partnership agreement or protocol. -/
  | sfpaNonRenewal
  /-- Art. 33(1)(c): management plan (Reg. 1967/2006) or multiannual plan (Arts. 9, 10 CFP). -/
  | plan
  /-- Art. 33(1)(d): COVID-19 outbreak, 1 February to 31 December 2020. -/
  | covid
  /-- Art. 33(1)(d): Russia's war of aggression against Ukraine, from 24 February 2022. -/
  | russiaWar
  deriving DecidableEq, Repr

/-- Art. 33(1)(d): the case is under point (d). -/
def CessationCase.pointD : CessationCase → Bool
  | .covid | .russiaWar => true
  | _ => false

/-- Art. 33(1)(d): first day of the COVID-19 window and of eligibility of its expenditure. -/
def covidStart : Date := ⟨2020, 2, 1⟩

/-- Art. 33(1)(d): last day of the COVID-19 window. -/
def covidEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 33(1)(d): first day of the war window and of eligibility of its expenditure. -/
def warStart : Date := ⟨2022, 2, 24⟩

/-- Art. 33(1), second subparagraph: the special starting dates are those of Art. 65(10) of
    Regulation 1303/2013 as modelled in `CPR2014.specialStart`. -/
theorem starts_match_cpr :
    EuLaw.Regional.CPR2014.specialStart .covidCrisis = some covidStart ∧
      EuLaw.Regional.CPR2014.specialStart .ukraineMigration = some warStart := ⟨rfl, rfl⟩

/-- Art. 33(1), second subparagraph: first day of eligibility of point (d) expenditure. -/
def CessationCase.eligibleFrom : CessationCase → Option Date
  | .covid => some covidStart
  | .russiaWar => some warStart
  | _ => none

/-- Art. 33(1) and (2): a cessation period of a vessel (both days included). -/
structure Cessation where
  /-- Art. 33(1): the case. -/
  case : CessationCase
  /-- First day. -/
  start : Date
  /-- Last day. -/
  finish : Date
  deriving DecidableEq, Repr

/-- Art. 33(2): number of days of the cessation, both days included. -/
def Cessation.days (c : Cessation) : Nat := c.finish.toDays + 1 - c.start.toDays

/-- Art. 33(1)(d) and 33(2): the period lies within its window and within the eligibility period
    (see Assumptions). -/
def Cessation.windowOk (c : Cessation) : Bool :=
  decide (appliesFrom ≤ c.start) && decide (c.start ≤ c.finish) &&
    decide (c.finish ≤ eligibilityEnd) &&
    match c.case with
    | .covid => decide (covidStart ≤ c.start) && decide (c.finish ≤ covidEnd)
    | .russiaWar => decide (warStart ≤ c.start)
    | _ => true

/-- Art. 33(2): six months, counted as 183 days (see Assumptions). -/
def sixMonthsDays : Nat := 183

/-- Art. 33(2): days counted towards the six-month maximum, those under points (a) to (c). -/
def cappedDays (cs : List Cessation) : Nat :=
  ((cs.filter (fun c => !c.case.pointD)).map Cessation.days).sum

/-- Art. 33(2): the vessel's cessations under points (a) to (c) stay within six months. -/
def durationOk (cs : List Cessation) : Bool := cappedDays cs ≤ sixMonthsDays

/-- Art. 33(2), second sentence: a point (d) cessation does not count towards the maximum. -/
theorem pointD_uncapped (cs : List Cessation) (c : Cessation) (h : c.case.pointD = true) :
    cappedDays (cs ++ [c]) = cappedDays cs := by
  simp [cappedDays, List.filter_append, h]

/-- Art. 33(3) and (3a)(c): who claims the support. -/
inductive Claimant where
  /-- Art. 33(3)(a): owner of a Union fishing vessel. -/
  | owner
  /-- Art. 33(3)(b): fisherman on board. -/
  | fisherman
  /-- Art. 33(3a)(c): fisherman on foot (point (d) only). -/
  | onFoot
  deriving DecidableEq, Repr

/-- Art. 33(3) and (3a): the activity record of the claimant over the last two calendar years
    preceding the application. -/
structure Activity where
  /-- The claimant. -/
  claimant : Claimant
  /-- Art. 33(3)(a): the vessel is registered as active. -/
  activeRegistered : Bool
  /-- Days of fishing activity at sea (or of work) in the two calendar years. -/
  daysActive : Nat
  /-- Art. 33(3a): registered (or working) for less than two years at the application. -/
  newcomer : Bool
  /-- Art. 33(3a): days of registration (or work) within the two calendar years. -/
  daysPresent : Nat
  /-- Days of the two calendar years (730 or 731). -/
  twoYearDays : Nat
  /-- Art. 33(3a): the Member State uses the pro rata option. -/
  proRata : Bool
  deriving DecidableEq, Repr

/-- Art. 33(3) and (3a)(a) to (c): the 120 days are met, or for point (d) their pro rata. -/
def meets120 (a : Activity) (pointD : Bool) : Bool :=
  if pointD && a.newcomer && a.proRata then decide (120 * a.daysPresent ≤ a.daysActive * a.twoYearDays)
  else decide (120 ≤ a.daysActive)

/-- Art. 33(3) and (3a)(c): the claimant may receive temporary cessation support. -/
def claimantOk (c : CessationCase) (a : Activity) : Bool :=
  match a.claimant with
  | .owner => a.activeRegistered && meets120 a c.pointD
  | .fisherman => meets120 a c.pointD
  | .onFoot => c.pointD && meets120 a c.pointD

/-- Art. 33(3a): the pro rata never asks more than 120 days when the days present do not exceed
    the two years. -/
theorem proRata_relaxes (a : Activity) (h1 : 120 ≤ a.daysActive) (h2 : a.daysPresent ≤ a.twoYearDays) :
    120 * a.daysPresent ≤ a.daysActive * a.twoYearDays := Nat.mul_le_mul h1 h2

/-- Art. 33(3a)(c): fishermen on foot are excluded outside point (d). -/
theorem onFoot_only_pointD (c : CessationCase) (a : Activity) (h : a.claimant = .onFoot)
    (hc : c.pointD = false) : claimantOk c a = false := by
  simp [claimantOk, h, hc]

/-- Art. 33: the cessation `c` of a vessel with earlier cessations `history` may be supported
    for the claimant, all fishing activities being suspended (Art. 33(4)). -/
def temporaryCessationOk (c : Cessation) (history : List Cessation) (a : Activity)
    (suspended : Bool) : Bool :=
  c.windowOk && durationOk (history ++ [c]) && claimantOk c.case a && suspended

/-- Art. 44(4a): inland temporary cessation is available only under Art. 33(1)(d). -/
def inlandCessationAvailable (c : CessationCase) : Bool := c.pointD

/-! ## Permanent cessation (Art. 34) -/

/-- Art. 34(1) and (6): how the capacity leaves the fleet. -/
inductive Route where
  /-- Art. 34(1): scrapping. -/
  | scrapping
  /-- Art. 34(6), first subparagraph: retrofit for activities other than commercial fishing. -/
  | retrofit
  /-- Art. 34(6), second subparagraph: traditional wooden vessel with a land-based heritage
      function. -/
  | heritageWooden
  deriving DecidableEq, Repr

/-- Art. 34(4): the legal basis after 31 December 2017. -/
inductive PlanBasis where
  /-- Art. 34(4), first part: no multiannual plan (support until 31 December 2017). -/
  | general
  /-- Art. 34(4)(a): western Mediterranean plan, Regulation 2019/1022. -/
  | westernMed
  /-- Art. 34(4)(b): Baltic plan, Regulation 2016/1139, vessels that targeted the stock. -/
  | baltic (s : EuLaw.Fisheries.Baltic.Stock)
  deriving DecidableEq, Repr

/-- Art. 34(4a): first day of eligibility for the western Mediterranean. -/
def westernMedFrom : Date := ⟨2019, 7, 16⟩

/-- Art. 34(4a): first day of eligibility for the Baltic. -/
def balticFrom : Date := ⟨2020, 12, 1⟩

/-- Art. 34(4): last day on which general permanent cessation support may be granted. -/
def generalUntil : Date := ⟨2017, 12, 31⟩

/-- Art. 34(4) and (4a): timing of the support, by the date of the grant and of the
    expenditure. -/
def PlanBasis.timingOk (b : PlanBasis) (granted expenditure : Date) : Bool :=
  decide (expenditure ≤ eligibilityEnd) &&
    match b with
    | .general => decide (granted ≤ generalUntil)
    | .westernMed => decide (westernMedFrom ≤ expenditure)
    | .baltic s => s.capacityStock && decide (balticFrom ≤ expenditure)

/-- Art. 34(2): the two calendar years of reference; for Eastern Baltic cod, 2017 and 2018. -/
def referenceYears (b : PlanBasis) (applicationYear : Nat) : List Nat :=
  match b with
  | .baltic .easternCod => [2017, 2018]
  | _ => [applicationYear - 2, applicationYear - 1]

/-- Helper for Art. 34(2): days at sea recorded for a year (0 if none). -/
def daysIn (log : List (Nat × Nat)) (y : Nat) : Nat :=
  ((log.find? (·.1 == y)).map (·.2)).getD 0

/-- Art. 34(2): at least 90 days at sea in each reference year (see Assumptions); for an owner,
    the vessel is registered as active. -/
def permanentClaimantOk (b : PlanBasis) (applicationYear : Nat) (owner activeRegistered : Bool)
    (log : List (Nat × Nat)) : Bool :=
  (!owner || activeRegistered) && (referenceYears b applicationYear).all (fun y => 90 ≤ daysIn log y)

/-- Art. 34: a permanent cessation measure. -/
structure PermanentCessation where
  /-- Art. 34(1) and (6): the route. -/
  route : Route
  /-- Art. 34(1)(a): scrapping (or the measure) is in the operational programme. -/
  inProgramme : Bool
  /-- Art. 34(1)(b): tool of an Art. 22(4) CFP action plan showing imbalance. -/
  actionPlanImbalance : Bool
  /-- Art. 34(4): the legal basis. -/
  basis : PlanBasis
  /-- Date the support is granted. -/
  granted : Date
  /-- Date the expenditure is incurred. -/
  expenditure : Date
  deriving DecidableEq, Repr

/-- Art. 34(6): retrofit is not available under Art. 34(4)(b). -/
def PermanentCessation.routeOk (m : PermanentCessation) : Bool :=
  match m.route, m.basis with
  | .retrofit, .baltic _ => false
  | _, _ => true

/-- Art. 34(1), (4), (4a) and (6): the measure may be supported. -/
def PermanentCessation.ok (m : PermanentCessation) : Bool :=
  m.inProgramme && m.actionPlanImbalance && m.routeOk && m.basis.timingOk m.granted m.expenditure

/-- Art. 34(4): after 2017 only the two multiannual plans can be a basis. -/
theorem general_closed_2018 (m : PermanentCessation) (h : m.basis = .general)
    (hg : generalUntil < m.granted) : m.ok = false := by
  have : ¬ (m.granted ≤ generalUntil) := fun h' => absurd (Nat.lt_of_lt_of_le hg h') (Nat.lt_irrefl _)
  simp [PermanentCessation.ok, PlanBasis.timingOk, h, this]

/-- Art. 34(4)(b): a Baltic stock other than the three of Art. 8a of Regulation 2016/1139 is no
    basis. -/
theorem baltic_sprat_excluded (m : PermanentCessation) (h : m.basis = .baltic .sprat) :
    m.ok = false := by
  simp [PermanentCessation.ok, PlanBasis.timingOk, h, EuLaw.Fisheries.Baltic.Stock.capacityStock]

/-- Art. 34(5): payment only after the capacity is removed from the register and the licences
    and authorisations are withdrawn. -/
def paymentAllowed (capacityRemoved licencesWithdrawn : Bool) : Bool :=
  capacityRemoved && licencesWithdrawn

/-- Art. 34(5): the beneficiary may register a new fishing vessel only after five years
    following receipt of the support. -/
def newVesselAllowed (receipt registration : Date) : Bool :=
  decide (EuLaw.Fisheries.EMFAF.fiveYearEnd receipt < registration.toDays)

/-- Art. 34(3): last day (day number) of the two years after the application. -/
def twoYearEnd (applied : Date) : Nat := (Reg1182_71.Period.years 2).lastDay applied

/-- Art. 34(3): refund, pro rata temporis, if the fisherman returns to fishing less than two
    years after the application (rounded down). -/
def returnRefund (paid : Nat) (applied returned : Date) : Nat :=
  if applied.toDays ≤ returned.toDays ∧ returned.toDays < twoYearEnd applied
  then paid * (twoYearEnd applied - returned.toDays) / (twoYearEnd applied - applied.toDays)
  else 0

/-- Art. 34(3): the refund never exceeds the support paid. -/
theorem returnRefund_le (paid : Nat) (a r : Date) : returnRefund paid a r ≤ paid := by
  unfold returnRefund
  split
  · rename_i h
    apply Nat.div_le_of_le_mul
    have hle : twoYearEnd a - r.toDays ≤ twoYearEnd a - a.toDays := by omega
    calc paid * (twoYearEnd a - r.toDays) ≤ paid * (twoYearEnd a - a.toDays) :=
          Nat.mul_le_mul_left _ hle
      _ = (twoYearEnd a - a.toDays) * paid := Nat.mul_comm _ _
  · exact Nat.zero_le _

/-! ## Engine replacement (Art. 41) -/

/-- Art. 41(2): the length bands (see Assumptions). -/
inductive LengthBand where
  /-- Art. 41(2)(a): up to 12 metres. -/
  | upTo12
  /-- Art. 41(2)(b): over 12 and up to 18 metres. -/
  | to18
  /-- Art. 41(2)(c): over 18 and up to 24 metres. -/
  | to24
  /-- Over 24 metres: no support. -/
  | over24
  deriving DecidableEq, Repr

/-- Art. 41(2): length band of a vessel of `lengthCm` centimetres. -/
def lengthBand (lengthCm : Nat) : LengthBand :=
  if lengthCm ≤ 1200 then .upTo12
  else if lengthCm ≤ 1800 then .to18
  else if lengthCm ≤ 2400 then .to24
  else .over24

/-- Art. 41(2): required reduction of power in basis points, none above 24 metres. -/
def LengthBand.reductionBp : LengthBand → Option Nat
  | .upTo12 => some 0
  | .to18 => some 2000
  | .to24 => some 3000
  | .over24 => none

/-- Art. 41(2): the power of the new or modernised engine meets the band's condition. -/
def engineOk (lengthCm currentKw newKw : Nat) : Bool :=
  match (lengthBand lengthCm).reductionBp with
  | none => false
  | some r => decide (newKw * 10000 ≤ currentKw * (10000 - r))

/-- Art. 41(2) with Art. 11(a): an eligible engine replacement never increases the power. -/
theorem engineOk_no_increase {l c n : Nat} (h : engineOk l c n = true) : n ≤ c := by
  unfold engineOk at h
  cases hb : lengthBand l <;> simp [hb, LengthBand.reductionBp] at h <;> omega

/-- Art. 41(2): no engine support above 24 metres. -/
theorem engine_over24 {l : Nat} (h : 2400 < l) (c n : Nat) : engineOk l c n = false := by
  have h1 : ¬ l ≤ 1200 := by omega
  have h2 : ¬ l ≤ 1800 := by omega
  have h3 : ¬ l ≤ 2400 := by omega
  have hb : lengthBand l = .over24 := by simp [lengthBand, h1, h2, h3]
  simp [engineOk, hb, LengthBand.reductionBp]

/-- Art. 41(6): the reduction achieved by a group of vessels of one band: the sum of the new
    powers against the sum of the current powers. -/
def groupEngineOk (band : LengthBand) (pairs : List (Nat × Nat)) : Bool :=
  match band.reductionBp with
  | none => false
  | some r => decide ((pairs.map (·.2)).sum * 10000 ≤ (pairs.map (·.1)).sum * (10000 - r))

/-- Art. 41: the engine replacement may be supported (Art. 41(2) power, (3) balanced segment,
    (4) and (5) certified or verified power, (9) owner and first time). -/
def engineSupportOk (v : EuLaw.Fisheries.EMFAF.Vessel) (currentKw newKw : Nat)
    (certifiedOrVerified owner firstTime : Bool) : Bool :=
  engineOk v.lengthCm currentKw newKw && v.segmentBalanced && certifiedOrVerified && owner &&
    firstTime

/-- Art. 41(7): ceiling of engine support, the higher of EUR 1 500 000 and 3 % of the Union
    support for priorities 1, 2 and 5. -/
def engineCeiling (allocatedP125 : Nat) : Nat := max (eur 1500000) (allocatedP125 * 3 / 100)

/-- Arts. 25(3) and 41(7): the engine ceiling is below the fleet ceiling. -/
theorem engineCeiling_le_fleet (a : Nat) : engineCeiling a ≤ fleetCeiling a := by
  unfold engineCeiling fleetCeiling eur
  have : a * 3 / 100 ≤ a * 15 / 100 := Nat.div_le_div_right (by omega)
  omega

/-- Art. 41(8): amount of engine support for which small-scale coastal applications have
    priority (60 % of the total, rounded down). -/
def smallScalePriorityAmount (totalEngine : Nat) : Nat := totalEngine * 60 / 100

/-- Art. 42(2): on-board quality investments need selective gear and 60 days at sea in the two
    preceding calendar years. -/
def qualityInvestmentOk (selectiveGear : Bool) (daysAtSea : Nat) : Bool :=
  selectiveGear && 60 ≤ daysAtSea

/-! ## Production and marketing plans (Art. 66) and C-386/18 -/

/-- Art. 66(3): ceiling of the yearly support per producer organisation, 12 % of the average
    annual value of production of the preceding three calendar years (rounded down). -/
def pmpCap (avgValue : Nat) : Nat := avgValue * 12 / 100

/-- Art. 66(4): an advance of 50 % to 100 % of the support. -/
def advanceOk (support advance : Nat) : Bool := support * 50 ≤ advance * 100 && advance ≤ support

/-- C-386/18, point 1: grounds on which a Member State refuses to act on an application. -/
inductive RefusalGround where
  /-- The national legal order does not yet provide for processing the application. -/
  | noNationalProcedure
  /-- Any other ground (not assessed by the Court). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 66(1) as interpreted in C-386/18, point 1: the missing national procedure is not a
    ground for refusing to act. -/
def refusalPermitted : RefusalGround → Bool
  | .noNationalProcedure => false
  | .other => true

/-- Art. 65(6) of Regulation 1303/2013 as interpreted in C-386/18, point 3: a production and
    marketing plan is a continuous action, never "fully implemented" before the end of the
    period, so the selection bar of `CPR2014.maySelect` does not apply to it. -/
def pmpSelectable (started : Date) : Bool := EuLaw.Regional.CPR2014.maySelect .ordinary started false

/-- C-386/18, point 3: a plan applied for after its preparation and implementation can still be
    selected. -/
theorem pmp_always_selectable (d : Date) : pmpSelectable d = true := by
  simp [pmpSelectable, EuLaw.Regional.CPR2014.maySelect]

/-! ## Storage aid (Art. 67) -/

/-- Art. 67(1): the cause of the storage aid. -/
inductive StorageCause where
  /-- COVID-19 outbreak. -/
  | covid
  /-- Market disruption caused by Russia's war of aggression against Ukraine. -/
  | russiaWar
  deriving DecidableEq, Repr

/-- Art. 67: a yearly storage aid claim of a producer organisation. -/
structure StorageClaim where
  /-- The cause. -/
  cause : StorageCause
  /-- Aid claimed for the year. -/
  aid : Nat
  /-- Art. 67(1)(a) and (4): technical and financial costs. -/
  costs : Nat
  /-- Art. 67(1)(b): quantities stored. -/
  stored : Nat
  /-- Art. 67(1)(b): annual quantities put up for sale. -/
  forSale : Nat
  /-- Art. 67(1)(c): average annual value of production 2017-2019 (or first three years). -/
  avgValue : Nat
  /-- Date of the expenditure. -/
  expenditure : Date
  /-- Art. 67(3): products released for human consumption. -/
  released : Bool
  deriving DecidableEq, Repr

/-- Art. 67(2): the expenditure date is within the window of the cause. -/
def StorageClaim.dateOk (s : StorageClaim) : Bool :=
  match s.cause with
  | .covid => decide (covidStart ≤ s.expenditure) && decide (s.expenditure ≤ covidEnd)
  | .russiaWar => decide (warStart ≤ s.expenditure) && decide (s.expenditure ≤ eligibilityEnd)

/-- Art. 67(1) to (3): the storage aid may be granted. -/
def StorageClaim.ok (s : StorageClaim) : Bool :=
  s.aid ≤ s.costs && s.stored * 100 ≤ s.forSale * 25 && s.aid * 100 ≤ s.avgValue * 20 &&
    s.released && s.dateOk

/-! ## Co-financing rates (Art. 94) -/

/-- Art. 94(2) and (3): the support for which the rate is set. -/
inductive Support where
  /-- Art. 94(2): ordinary support under a priority. -/
  | general (p : Priority)
  /-- Art. 94(3)(a): storage aid, Art. 67. -/
  | storageAid
  /-- Art. 94(3)(b): compensation regime of outermost regions, Art. 70. -/
  | compensationRegime
  /-- Art. 94(3)(c): Art. 33(1)(a) to (c), Art. 34 and Art. 41(2). -/
  | fleetAdjustment
  /-- Art. 94(3)(d): Art. 76(2)(e). -/
  | control76e
  /-- Art. 94(3)(e): Art. 76(2)(a) to (d) and (f) to (l). -/
  | controlOther
  /-- Art. 94(3)(f): data collection, Art. 77. -/
  | dataCollection
  deriving DecidableEq, Repr

/-- Art. 94(2) to (4): maximum EMFF contribution rate in basis points; `clldP4` is true where
    the whole of priority 4 is delivered through community-led local development. -/
def maxRateBp (s : Support) (clldP4 : Bool) : Nat :=
  match s with
  | .general p => 7500 + (if p = .cohesion && clldP4 then 1000 else 0)
  | .storageAid | .compensationRegime => 10000
  | .fleetAdjustment => 5000
  | .control76e => 7000
  | .controlOther => 9000
  | .dataCollection => 8000

/-- Art. 94(2) and (3): the programme rate is within 20 % and the maximum for ordinary support,
    and equal to the fixed rate for the derogations of para. 3. -/
def rateOk (s : Support) (clldP4 : Bool) (rateBp : Nat) : Bool :=
  match s with
  | .general _ => 2000 ≤ rateBp && rateBp ≤ maxRateBp s clldP4
  | _ => rateBp == maxRateBp s clldP4

/-- Art. 94(2): the EMFF contribution on the eligible public expenditure (rounded down). -/
def contribution (publicExpenditure rateBp : Nat) : Nat := publicExpenditure * rateBp / 10000

/-- Art. 94: no rate exceeds 100 %. -/
theorem maxRateBp_le (s : Support) (b : Bool) : maxRateBp s b ≤ 10000 := by
  cases s with
  | general p => cases p <;> cases b <;> decide
  | _ => cases b <;> decide

/-- Art. 94(3)(c) and (2): the support of a temporary cessation case; point (d) is ordinary
    priority 1 support (see Assumptions). -/
def CessationCase.support (c : CessationCase) : Support :=
  if c.pointD then .general .fisheries else .fleetAdjustment

/-- Art. 94(3)(c): cessation under Art. 33(1)(a) to (c) is co-financed at exactly 50 %, while a
    COVID-19 cessation may be co-financed at up to 75 %. -/
theorem covid_vs_conservation_rate :
    rateOk CessationCase.conservation.support false 7500 = false ∧
      rateOk CessationCase.covid.support false 7500 = true := by decide

/-- Art. 94(4): only priority 4 gets the ten extra points. -/
theorem clld_only_p4 (p : Priority) (h : p ≠ .cohesion) :
    maxRateBp (.general p) true = 7500 := by
  simp [maxRateBp, h]

/-! ## Aid intensity (Art. 95 and Annex I) -/

/-- Art. 95(2): operations for which 100 % intensity may be applied. -/
inductive Full where
  /-- Art. 95(2)(a): public law body or SGEI operator. -/
  | publicBody
  /-- Art. 95(2)(b): storage aid (Art. 67). -/
  | storageAid
  /-- Art. 95(2)(c): compensation regime (Art. 70). -/
  | compensationRegime
  /-- Art. 95(2)(d): data collection (Art. 77). -/
  | dataCollection
  /-- Art. 95(2)(e): Arts. 33, 34, 54, 55, 56, 68(3), 69(3). -/
  | cessationOrCompensation
  /-- Art. 95(2)(f): IMP measures (Art. 80). -/
  | imp
  deriving DecidableEq, Repr

/-- Annex I: the specific aid intensity conditions. -/
inductive AnnexI where
  /-- Small-scale coastal fisheries, plus 30 points. -/
  | smallScale
  /-- Remote Greek islands and Dugi Otok, Vis, Mljet and Lastovo, plus 35 points. -/
  | remoteIslands
  /-- Outermost regions, plus 35 points. -/
  | outermost
  /-- Organisations of fishermen or other collective beneficiaries outside Chapter III of
      Title V, plus 10 points. -/
  | collective
  /-- Producer organisations, their associations or interbranch organisations, plus 25 points. -/
  | producerOrg
  /-- Art. 76 control and enforcement, plus 30 points. -/
  | control
  /-- Art. 76 control and enforcement related to small-scale coastal fisheries, plus 40 points. -/
  | controlSmallScale
  /-- Art. 41(2) engine replacement or modernisation, minus 20 points. -/
  | engine
  /-- Enterprises outside the SME definition, minus 20 points. -/
  | nonSme
  deriving DecidableEq, Repr

/-- Annex I: percentage points in basis points. -/
def AnnexI.points : AnnexI → Nat
  | .smallScale => 3000
  | .remoteIslands => 3500
  | .outermost => 3500
  | .collective => 1000
  | .producerOrg => 2500
  | .control => 3000
  | .controlSmallScale => 4000
  | .engine => 2000
  | .nonSme => 2000

/-- Annex I: the two reductions. -/
def AnnexI.isReduction : AnnexI → Bool
  | .engine | .nonSme => true
  | _ => false

/-- Art. 95(4) and (5): the largest applicable increase (see Assumptions). -/
def maxIncrease (cs : List AnnexI) : Nat :=
  ((cs.filter (fun c => !c.isReduction)).map AnnexI.points).foldl max 0

/-- Art. 95(4): the sum of the applicable reductions. -/
def reductions (cs : List AnnexI) : Nat :=
  ((cs.filter AnnexI.isReduction).map AnnexI.points).sum

/-- Art. 95: maximum intensity of public aid in basis points: 100 % in the cases of para. 2 and
    para. 3 (`full`, `collective`), otherwise 50 % adjusted by Annex I, at most 100 %. -/
def maxIntensityBp (full : Option Full) (collective : Bool) (cs : List AnnexI) : Nat :=
  if full.isSome || collective then 10000
  else min 10000 (5000 + maxIncrease cs - reductions cs)

/-- Art. 95: the intensity never exceeds 100 %. -/
theorem maxIntensity_le (f : Option Full) (c : Bool) (cs : List AnnexI) :
    maxIntensityBp f c cs ≤ 10000 := by
  unfold maxIntensityBp
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

/-- Art. 95(1): without Annex I conditions the ordinary maximum is 50 %. -/
theorem base_fifty : maxIntensityBp none false [] = 5000 := by decide

/-- Art. 95(4) and Annex I: an engine replacement by an SME is at most 30 %. -/
theorem engine_thirty : maxIntensityBp none false [.engine] = 3000 := by decide

/-- Art. 95(4) and Annex I: a small-scale coastal engine replacement is at most 60 %. -/
theorem engine_smallScale_sixty : maxIntensityBp none false [.smallScale, .engine] = 6000 := by
  decide

/-- Art. 95(2)(e): temporary and permanent cessation may be aided at 100 %. -/
theorem cessation_full : maxIntensityBp (some .cessationOrCompensation) false [.engine] = 10000 := by
  decide

end EuLaw.Fisheries.EMFF
