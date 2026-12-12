import EuLawLean.Regional.Funds2014
import EuLawLean.Regional.CPR2014
import EuLawLean.Regional.ESFPlus
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1304/2013 on the European Social Fund (2014-2020)

Sources (texts retrieved from CELLAR on 11 December 2026):

* Regulation (EU) No 1304/2013 of the European Parliament and of the Council of 17 December 2013
  on the European Social Fund and repealing Council Regulation (EC) No 1081/2006, OJ L 347,
  20.12.2013, p. 470, ELI <http://data.europa.eu/eli/reg/2013/1304/oj>, latest consolidated
  version 02013R1304-20180802 (<http://publications.europa.eu/resource/celex/02013R1304-20180802>).
* Amended twice; CELLAR lists exactly these amending acts (SPARQL query on
  `resource_legal_amends_resource_legal`, 11 December 2026):
  * M1: Regulation (EU) 2015/779 of 20 May 2015, OJ L 126, 21.5.2015, p. 1, in force on
    22 May 2015 (its Art. 2): Art. 22a, the additional initial pre-financing for the Youth
    Employment Initiative (YEI).
  * M2: Regulation (EU, Euratom) 2018/1046 (the Financial Regulation "Omnibus"), Art. 273,
    applicable from 2 August 2018 (its Art. 282(2)): a second subparagraph in Art. 13(2),
    Art. 14(-1) inserted and Art. 14(2) to (4) deleted, point 1 of Annex I replaced. Under its
    Art. 282(3)(a) the new point 1 of Annex I applies from 1 January 2014.

Context read alongside: the Common Provisions Regulation (EU) No 1303/2013 (`CPR2014`), the
ERDF, Cohesion Fund and ETC Regulations of the same period (`Funds2014`), and the ESF+
Regulation (EU) 2021/1057 (`ESFPlus`).

## Legal status on 11 December 2026

* In force since 21 December 2013 (Art. 29: day following publication on 20 December 2013).
  Never repealed: Art. 40 of Regulation (EU) 2021/1057 provides that Regulation 1304/2013 keeps
  governing 2014-2020 programmes and operations (`ESFPlus.sharedManagementRules`). The
  eligibility period ended on 31 December 2023 and the closure documents were due by
  15 February 2026 (CPR Arts. 65(2), 138), so on 11 December 2026 the Regulation governs closure,
  final balances, recoveries and durability.
* Spent: the empowerment of Art. 24 (ended 31 December 2020), the review of Art. 28 (same date),
  the YEI evaluations of Art. 19(6) (2015 and 2018) and the pre-financing of Art. 22a (2015, with
  the reimbursement test on 23 May 2016).
* No pending proposal concerns it: the Commission proposals of July 2025 for 2028-2034 concern
  the next period only.
* Art. 14(2) to (4) were deleted from 2 August 2018; the rules moved to Arts. 67(2a), 67(5)(aa)
  and 68b(1) of Regulation 1303/2013, with a transitional opt-out in its Art. 152(7). Both
  versions are modelled (`Version`).

## Provisions modelled

* Arts. 1, 2: subject matter, missions and the groups the ESF benefits.
* Art. 3: the 19 investment priorities and their thematic objectives (CPR Art. 9 points 8 to 11),
  the restriction of priority (d)(i), the secondary contributions of Art. 3(2).
* Art. 4: the 20 % for social inclusion in each Member State and the 80/70/60 % concentration on
  up to five investment priorities by category of region, excluding the axes of Art. 11(1) and
  the YEI (Art. 17).
* Art. 5: indicators, zero baselines, the 2023 target year, Annex I in both versions with the
  retroactive application of the new point 1, Annex II for the YEI.
* Art. 6: capacity building for social partners and NGOs in less developed and transition
  regions and Cohesion Fund Member States. Arts. 7, 8: the non-discrimination grounds.
* Arts. 9, 10, 11: social innovation, transnational cooperation with partners from at least two
  Member States and its derogation, the ten-point increase of the co-financing rate capped at
  100 % (compared with CPR Art. 120(3) and (5)).
* Art. 12: territorial tools. Art. 13: operations outside the programme area (with the 2018 pro
  rata rule), outside the Union (3 %), excluded purchases, contributions in kind.
* Art. 14: simplified cost options in both versions: the 40 % flat rate, the draft budget up to
  EUR 100 000, mandatory simplified costs up to EUR 50 000 (original) or EUR 100 000 with the
  12-month opt-out (after 2018). Art. 15: financial instruments.
* Arts. 16 to 23: the YEI: eligible regions (25 % or 20 % youth unemployment), target group
  (under 25, or under 30), sub-regions (10 %), programming forms, monitoring and evaluation
  dates, information duties, technical assistance, matching ESF support, the highest
  co-financing rate, the overall rate of a YEI axis, the additional pre-financing to 30 % with
  its reimbursement test, and the equal split of reimbursements between the ESF and the YEI.
* Art. 24: delegation dates and objection period. Art. 25: the ESF Committee (composition, term,
  majority). Arts. 26 to 29: transitional rules, repeal of 1081/2006, review, entry into force.

## Arithmetic and assumptions

* Amounts are natural numbers of euros; "at least p % of x" is `100 * a ≥ p * x`. Rates are whole
  percentages, the overall rate of a YEI axis is in basis points, rounded down.
* Art. 4: the allocations passed to the concentration tests exclude the priority axes of
  Art. 11(1) (Art. 4(4)) and the specific allocation for the YEI (Art. 17); the matching ESF
  support of the YEI is counted. The five priorities are chosen by the Member State and are an
  input; the test checks the share of the chosen ones.
* Art. 22(3), third subparagraph: the overall rate of a YEI axis is the Union contribution (ESF
  plus YEI) divided by the eligible expenditure (ESF, national co-financing of the ESF, YEI),
  national co-financing being implied by the ESF rate.
* Art. 22a(2): the amount deducted is the instalment of point (b) of Art. 134(1) of Regulation
  1303/2013 (the 2015 instalment) only, as written (`additionalPrefinancing`). Recital 3 of
  Regulation 2015/779 speaks of increasing "the initial prefinancing" to 30 %, which would also
  deduct the 2014 instalment of point (a); that reading is `additionalPrefinancingTotal`, and the
  two are compared.
* Art. 23: "equally" is read as half of each reimbursement, rounded down for the YEI, until the
  YEI is exhausted.
* Art. 16: youth unemployment rates are per mille; facts about regions and persons are inputs.
* Art. 14 after 2018: whether a managing authority used the opt-out of CPR Art. 152(7), and
  whether it extended it, are inputs.

Not modelled: the content of operational programmes beyond what the articles above require, the
indicator definitions themselves (only their lists and counts), the correlation table of
Annex III, CPR rules generally (`CPR2014`).
-/

namespace EuLaw.Regional.ESF2014

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Dates and versions (Art. 29, Regulations 2015/779 and 2018/1046) -/

/-- Art. 29: publication in OJ L 347 of 20 December 2013. -/
def publication : Date := ⟨2013, 12, 20⟩

/-- Art. 29: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 29: 21 December 2013, the same day as the ERDF, Cohesion Fund and ETC Regulations
    (`Funds2014.entryIntoForce`). -/
theorem inForce_eq : inForce = ⟨2013, 12, 21⟩ ∧ inForce = Funds2014.entryIntoForce := by decide

/-- Art. 2 of Regulation 2015/779: entry into force on the day following its publication on
    21 May 2015 (Art. 22a). -/
def yeiAmendmentInForce : Date := entryIntoForce ⟨2015, 5, 21⟩ (some .dayFollowing)

/-- Art. 282(2) of Regulation 2018/1046: Art. 273 (amending Arts. 13 and 14 and Annex I) applies
    from 2 August 2018. -/
def omnibusApplies : Date := ⟨2018, 8, 2⟩

/-- Art. 282(3)(a) of Regulation 2018/1046: point 1 of Annex I as replaced applies from
    1 January 2014. -/
def annexIPoint1Applies : Date := ⟨2014, 1, 1⟩

/-- The versions of the text (Arts. 13, 14, 22a). -/
inductive Version where
  /-- The text of 2013. -/
  | original
  /-- With Art. 22a (Regulation 2015/779). -/
  | yei2015
  /-- With the Omnibus amendments to Arts. 13 and 14 (Regulation 2018/1046). -/
  | omnibus2018
  deriving DecidableEq, Repr

/-- Art. 29 and the amending acts: the version applicable on a day. -/
def versionAt (d : Date) : Version :=
  if d < yeiAmendmentInForce then .original
  else if d < omnibusApplies then .yei2015
  else .omnibus2018

/-- Arts. 22a, 13, 14: the versions on their dates. -/
theorem versions_on_dates :
    yeiAmendmentInForce = ⟨2015, 5, 22⟩ ∧ versionAt ⟨2015, 5, 21⟩ = .original ∧
    versionAt ⟨2015, 5, 22⟩ = .yei2015 ∧ versionAt ⟨2018, 8, 1⟩ = .yei2015 ∧
    versionAt ⟨2018, 8, 2⟩ = .omnibus2018 ∧ versionAt ⟨2026, 12, 11⟩ = .omnibus2018 := by
  decide

/-! ## Subject matter and missions (Arts. 1 and 2) -/

/-- Art. 1: the Regulation covers the ESF, including the YEI (Chapter IV). -/
def coversYei : Bool := true

/-- Art. 2(3): people the ESF benefits, with the groups named there. -/
inductive Beneficiary where
  | longTermUnemployed
  | personWithDisability
  | migrant
  | ethnicMinority
  | marginalisedCommunity
  | personFacingPoverty
  | worker
  | enterprise
  | socialEconomyActor
  | entrepreneur
  | systemsAndStructures
  deriving DecidableEq, Repr

/-- Art. 2(3): the groups named as disadvantaged people. -/
def Beneficiary.disadvantaged : Beneficiary → Bool
  | .longTermUnemployed | .personWithDisability | .migrant | .ethnicMinority
  | .marginalisedCommunity | .personFacingPoverty => true
  | _ => false

/-! ## Investment priorities (Art. 3) -/

/-- Art. 3(1): the 19 investment priorities, named after their point. -/
inductive Priority where
  | a1 | a2 | a3 | a4 | a5 | a6 | a7
  | b1 | b2 | b3 | b4 | b5 | b6
  | c1 | c2 | c3 | c4
  | d1 | d2
  deriving DecidableEq, Repr

/-- Art. 3(1): all investment priorities, in the order of the text. -/
def allPriorities : List Priority :=
  [.a1, .a2, .a3, .a4, .a5, .a6, .a7, .b1, .b2, .b3, .b4, .b5, .b6, .c1, .c2, .c3, .c4, .d1, .d2]

/-- Art. 3(1): there are 19 investment priorities. -/
theorem nineteen_priorities : allPriorities.length = 19 := rfl

/-- Art. 3(1), first sentence: points (a) to (d) correspond to thematic objectives 8 to 11 of
    Art. 9 of Regulation 1303/2013. -/
def Priority.objective : Priority → Funds2014.TO
  | .a1 | .a2 | .a3 | .a4 | .a5 | .a6 | .a7 => .t8
  | .b1 | .b2 | .b3 | .b4 | .b5 | .b6 => .t9
  | .c1 | .c2 | .c3 | .c4 => .t10
  | .d1 | .d2 => .t11

/-- Art. 3(1)(d)(i), second subparagraph: institutional capacity of public administrations only in
    Cohesion Fund Member States or Member States with a less developed region (Art. 90(2)(a) of
    Regulation 1303/2013); the other priorities are always open. -/
def Priority.available (p : Priority) (cfMemberState hasLessDevelopedRegion : Bool) : Bool :=
  p != .d1 || cfMemberState || hasLessDevelopedRegion

/-- Art. 3(2): the other thematic objectives the ESF contributes to: low-carbon economy (4),
    ICT (2), research and innovation (1), SME competitiveness (3). -/
def secondaryObjectives : List Funds2014.TO := [.t4, .t2, .t1, .t3]

/-- Art. 3: every investment priority serves one of thematic objectives 8 to 11, none of the
    secondary ones. -/
theorem objective_8_to_11 (p : Priority) :
    p.objective ∈ [.t8, .t9, .t10, .t11] ∧ p.objective ∉ secondaryObjectives := by
  cases p <;> decide

/-! ## Thematic concentration (Arts. 4 and 17) -/

/-- An ESF allocation by investment priority, in euros, without the axes of Art. 11(1) and the
    YEI specific allocation (Arts. 4(4) and 17). -/
abbrev Alloc := Priority → Nat

/-- Art. 4(2), (3): total of an allocation. -/
def Alloc.total (a : Alloc) : Nat := (allPriorities.map a).sum

/-- Art. 4(3): sum over a list of priorities. -/
def Alloc.sumOn (a : Alloc) (l : List Priority) : Nat := (l.map a).sum

/-- Art. 4(2): the amount for thematic objective 9 (social inclusion). -/
def Alloc.socialInclusion (a : Alloc) : Nat :=
  a.sumOn (allPriorities.filter (fun p => p.objective == .t9))

/-- Art. 4(2): at least 20 % of the total ESF resources of each Member State go to social
    inclusion. -/
def socialInclusionOk (inclusion total : Nat) : Bool := decide (20 * total ≤ 100 * inclusion)

/-- Art. 4(3): the minimum share concentrated on up to five priorities, by category of region. -/
def concentrationPct : CPR2014.Category → Nat
  | .moreDeveloped => 80
  | .transition => 70
  | .lessDeveloped => 60

/-- Art. 4(3): the ESF allocation of a programme for one category of region meets thematic
    concentration with the priorities chosen: at most five, without repetition, holding at least
    the share of `concentrationPct`. -/
def concentrationOk (c : CPR2014.Category) (a : Alloc) (chosen : List Priority) : Bool :=
  decide (chosen.length ≤ 5) && decide chosen.Nodup &&
    decide (concentrationPct c * a.total ≤ 100 * a.sumOn chosen)

/-- Art. 4(3): the floors go down with the level of development: 60 % ≤ 70 % ≤ 80 %. -/
theorem concentration_floors_ordered :
    concentrationPct .lessDeveloped ≤ concentrationPct .transition ∧
    concentrationPct .transition ≤ concentrationPct .moreDeveloped := by decide

/-- Art. 4(3): a choice that meets the floor of a more developed region meets it in every
    category. -/
theorem concentration_more_developed_strongest (a : Alloc) (l : List Priority) (c : CPR2014.Category)
    (h : concentrationOk .moreDeveloped a l = true) : concentrationOk c a l = true := by
  simp only [concentrationOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have h3 := h.2
  generalize a.total = t at h3 ⊢
  cases c <;> simp only [concentrationPct] at h3 ⊢ <;> omega

/-- Art. 4(4) and Art. 17: an axis of Art. 11(1) or the YEI allocation is left out of the
    calculation; the amount counted. -/
def countedForConcentration (esf art11Axes yeiSpecific : Nat) : Nat :=
  esf - art11Axes - yeiSpecific

/-! ## Indicators (Art. 5, Annexes I and II) -/

/-- Art. 5(1), second subparagraph: target values are set for 2023, the same year as the other
    Funds (`Funds2014.indicatorTargetYear`). -/
def targetYear : Nat := 2023

/-- Art. 5(1): the target year of the ESF is that of the ERDF, Cohesion Fund and ETC. -/
theorem targetYear_aligned : targetYear = Funds2014.indicatorTargetYear := rfl

/-- Art. 5(1), second subparagraph: baselines of output indicators are zero. -/
def outputBaseline : Nat := 0

/-- Annex I, point 1, as replaced by Regulation 2018/1046: the common output indicators for
    participants (14), not counting the two sampled ones. -/
def participantIndicators : List String :=
  ["unemployed, including long-term unemployed", "long-term unemployed", "inactive",
   "inactive, not in education or training", "employed, including self-employed",
   "below 25 years of age", "above 54 years of age",
   "above 54 years of age who are unemployed, including long-term unemployed, or inactive not in education or training",
   "with primary (ISCED 1) or lower secondary education (ISCED 2)",
   "with upper secondary (ISCED 3) or post-secondary education (ISCED 4)",
   "with tertiary education (ISCED 5 to 8)",
   "migrants, participants with a foreign background, minorities (including marginalised communities such as the Roma)",
   "participants with disabilities", "other disadvantaged"]

/-- Annex I, point 1, original text: the three household indicators deleted in 2018. -/
def householdIndicators : List String :=
  ["participants who live in jobless households",
   "participants who live in jobless households with dependent children",
   "participants who live in a single adult household with dependent children"]

/-- Annex I, point 1: the participant indicators of each version (17 in the original text). -/
def participantIndicatorsOf : Version → List String
  | .omnibus2018 => participantIndicators
  | _ => participantIndicators.take 11 ++ householdIndicators ++ participantIndicators.drop 11

/-- Annex I, point 1, both versions: the indicators collected on a sample of participants. -/
def sampledIndicators : List String :=
  ["homeless or affected by housing exclusion", "from rural areas"]

/-- Art. 282(3)(a) of Regulation 2018/1046: the new point 1 applies from 1 January 2014, so for
    every reporting date of the 2014-2020 programmes the list is the 2018 one. -/
def participantIndicatorsApplicable (reportedFor : Date) : List String :=
  if annexIPoint1Applies ≤ reportedFor then participantIndicators
  else participantIndicatorsOf .original

/-- Annex I: 14 participant indicators after 2018, 17 before; 4 for entities (point 2), 5
    immediate (point 3) and 4 longer-term (point 4) result indicators. Annex II (YEI): 9
    immediate and 3 longer-term result indicators. -/
def indicatorCounts : List (String × Nat) :=
  [("participants (Annex I, point 1)", 14), ("entities (Annex I, point 2)", 4),
   ("immediate results (Annex I, point 3)", 5), ("longer-term results (Annex I, point 4)", 4),
   ("YEI immediate results (Annex II, point 1)", 9), ("YEI longer-term results (Annex II, point 2)", 3)]

set_option maxRecDepth 8000 in
/-- Annex I, point 1: the 2018 text removed exactly the three household indicators. -/
theorem household_indicators_removed :
    (participantIndicatorsOf .original).length = 17 ∧ participantIndicators.length = 14 ∧
    (participantIndicatorsOf .original).filter (· ∉ participantIndicators) = householdIndicators := by
  decide

/-- Art. 5(1) and Annex I: all data on participants are broken down by gender. -/
def brokenDownByGender : Bool := true

/-! ## Partners, equality, non-discrimination (Arts. 6, 7, 8) -/

/-- Art. 6(2), (3): in a less developed or transition region (Art. 90(2)(a), (b) of Regulation
    1303/2013) or a Cohesion Fund Member State, an appropriate amount goes to capacity building of
    the social partners and of non-governmental organisations. -/
def capacityBuildingRequired (c : CPR2014.Category) (cfMemberState : Bool) : Bool :=
  c != .moreDeveloped || cfMemberState

/-- Art. 6(1): partners may take part through global grants (Art. 123(7) of Regulation
    1303/2013), with an indicative allocation from each priority axis. -/
def globalGrantOk (identifiesPart indicativeAllocation : Bool) : Bool :=
  identifiesPart && indicativeAllocation

/-- Art. 8: the grounds of discrimination the ESF combats (those of Art. 10 TFEU). Art. 7 adds
    the mainstreaming of equality between men and women. -/
inductive Ground where
  | sex | racialOrEthnicOrigin | religionOrBelief | disability | age | sexualOrientation
  deriving DecidableEq, Repr

/-- Art. 8: the six grounds, in the order of the text. -/
def grounds : List Ground :=
  [.sex, .racialOrEthnicOrigin, .religionOrBelief, .disability, .age, .sexualOrientation]

/-! ## Social innovation and transnational cooperation (Arts. 9, 10, 11) -/

/-- Art. 10(1): transnational cooperation involves partners from at least two Member States. -/
def transnationalOk (partnerStates : List String) : Bool := 2 ≤ partnerStates.eraseDups.length

/-- Art. 10(2): a Member State with a single ESF or multi-fund programme may exceptionally not
    support transnational cooperation, in duly justified cases. -/
def mustSupportTransnational (singleProgramme justified : Bool) : Bool :=
  !(singleProgramme && justified)

/-- Art. 9(2): the Member State identifies the fields for social innovation in its programme or
    later during implementation. Art. 11(1): dedicated priority axes are allowed. -/
def socialInnovationFieldsIdentified (inProgramme laterDuringImplementation : Bool) : Bool :=
  inProgramme || laterDuringImplementation

/-- Art. 11(2): the maximum co-financing rate of Art. 120(3) of Regulation 1303/2013 for an ESF
    axis, increased by ten points (capped at 100 %) where the whole axis is dedicated to social
    innovation, transnational cooperation or both. -/
def axisMaxRate (a : CPR2014.Area) (dedicated : Bool) : Nat :=
  if dedicated then min 100 (CPR2014.maxRate .esf a + 10) else CPR2014.maxRate .esf a

/-- Art. 11(2): the increase never exceeds 95 %, so the 100 % cap of the text never binds under
    the Art. 120(3) rates; it matches the increase of CPR Art. 120(5). -/
theorem axisMaxRate_bounds (a : CPR2014.Area) :
    axisMaxRate a true ≤ 95 ∧ axisMaxRate a true = CPR2014.maxRateAxis .esf a true := by
  have h := CPR2014.maxRate_bounds .esf a
  simp only [axisMaxRate, ite_true, CPR2014.maxRateAxis]
  omega

/-! ## Territorial features (Art. 12) -/

/-- Art. 12: the territorial tools the ESF may support. -/
inductive TerritorialTool where
  /-- Art. 12(1), Arts. 32 to 34 of Regulation 1303/2013. -/
  | communityLedLocalDevelopment
  /-- Art. 12(1). -/
  | territorialPact
  /-- Art. 12(1). -/
  | localEmploymentInitiative
  /-- Art. 12(1), Art. 36 of Regulation 1303/2013. -/
  | integratedTerritorialInvestment
  /-- Art. 12(2), with Art. 7 of Regulation 1301/2013. -/
  | sustainableUrbanDevelopment
  deriving DecidableEq, Repr

/-- Art. 12(2): sustainable urban development is supported only as a complement to ERDF
    interventions under Art. 7 of Regulation 1301/2013. -/
def toolAllowed (t : TerritorialTool) (complementsErdf : Bool) : Bool :=
  t != .sustainableUrbanDevelopment || complementsErdf

/-! ## Eligibility of expenditure (Art. 13) -/

/-- Art. 13(2), first subparagraph: an operation outside the programme area but within the Union
    is eligible if it benefits the programme area and the management, control and audit
    obligations are met (by the programme authorities or by agreement). -/
def outsideAreaOk (benefitsProgrammeArea obligationsMet : Bool) : Bool :=
  benefitsProgrammeArea && obligationsMet

/-- Art. 13(2), second subparagraph (Regulation 2018/1046, from 2 August 2018): where the
    operation also benefits the area where it is implemented, the expenditure is shared pro
    rata on objective criteria; the share of the programme area (`homeWeight` against
    `otherWeight`), rounded down. Before that date the text says nothing: all of it. -/
def allocatedToProgramme (v : Version) (expenditure homeWeight otherWeight : Nat) : Nat :=
  if v == .omnibus2018 && otherWeight != 0 then expenditure * homeWeight / (homeWeight + otherWeight)
  else expenditure

/-- Art. 13(2): never more than the expenditure. -/
theorem allocated_le (v : Version) (e h o : Nat) : allocatedToProgramme v e h o ≤ e := by
  unfold allocatedToProgramme
  split
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm (h + o)]
    exact Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
  · exact Nat.le_refl _

/-- Art. 13(3): expenditure outside the Union, up to 3 % of the ESF budget of the programme, for
    thematic objectives 8 or 10 (Art. 3(1)(a), (c)), with the monitoring committee's agreement.
    `outsideTotal` includes the operation. -/
def outsideUnionOk (outsideTotal budget : Nat) (p : Priority) (committeeAgreed : Bool) : Bool :=
  decide (100 * outsideTotal ≤ 3 * budget) &&
    (p.objective == .t8 || p.objective == .t10) && committeeAgreed

/-- Art. 13(4): purchases excluded from ESF support in addition to Art. 69(3) of Regulation
    1303/2013. -/
inductive Purchase where
  | infrastructure | land | realEstate | equipment | other
  deriving DecidableEq, Repr

/-- Art. 13(4): infrastructure, land and real estate are never eligible. -/
def purchaseEligible : Purchase → Bool
  | .infrastructure | .land | .realEstate => false
  | _ => true

/-- Art. 13(4): ESF is stricter than CPR Art. 69(3)(b), which admits land up to 10 % of an
    operation (`CPR2014.landOk`): for the ESF land is never eligible. -/
theorem esf_no_land : purchaseEligible .land = false ∧ CPR2014.landOk 10 100 false = true := by
  decide

/-- Art. 13(5): allowances or salaries paid by a third party for participants are eligible in
    kind if incurred under national rules and not above the cost borne by the third party. -/
def inKindOk (amount costToThirdParty : Nat) (nationalRules : Bool) : Bool :=
  nationalRules && decide (amount ≤ costToThirdParty)

/-- Art. 13(1): financial resources contributed collectively by employers and workers may be
    eligible expenditure (Art. 120(2)(b) of Regulation 1303/2013). -/
def collectiveContributionsEligible : Bool := true

/-! ## Simplified cost options (Art. 14) and financial instruments (Art. 15) -/

/-- Art. 14(1): standard scales of unit costs and lump sums defined by the Commission (delegated
    acts under Art. 24) reimburse the Member State; audit only checks the conditions. -/
def commissionScoAuditScope (conditionsMet : Bool) : Bool := conditionsMet

/-- Art. 14(2) (original) and, from 2 August 2018, Art. 68b(1) of Regulation 1303/2013
    (Art. 14(-1)): the remaining costs at a flat rate of up to 40 % of direct staff costs. -/
def remainingFlatMax (v : Version) (directStaff : Nat) : Nat :=
  match v with
  | .omnibus2018 => CPR2014.remainingFlatMax directStaff
  | _ => directStaff * 40 / 100

/-- Art. 14(2) and Art. 14(-1): the 40 % flat rate survived the 2018 move unchanged. -/
theorem flat_rate_unchanged (v : Version) (s : Nat) :
    remainingFlatMax v s = CPR2014.remainingFlatMax s := by
  cases v <;> rfl

/-- Art. 14(3) (original) and Art. 67(5)(aa) of Regulation 1303/2013 (from 2 August 2018): a draft
    budget agreed ex ante, where the public support does not exceed EUR 100 000. -/
def draftBudgetAllowed (publicSupport : Nat) : Bool := decide (publicSupport ≤ 100000)

/-- Art. 14(4) (original) and Art. 67(2a) of Regulation 1303/2013: facts for the mandatory use
    of simplified costs. -/
structure ScoFacts where
  /-- Public support of the grant or repayable assistance, in euros. -/
  publicSupport : Nat
  /-- Art. 67(4) of Regulation 1303/2013: the operation is implemented exclusively through
      public procurement. -/
  fullyProcured : Bool
  /-- Art. 14(4) (original): the operation is supported within a State aid scheme. -/
  stateAidScheme : Bool
  /-- Art. 67(2a) of Regulation 1303/2013: the support is State aid that is not de minimis. -/
  nonDeMinimisAid : Bool
  /-- Art. 152(7) of Regulation 1303/2013: the managing authority decided not to apply
      Art. 67(2a) for 12 months from 2 August 2018. -/
  optedOut : Bool
  /-- Art. 152(7), second subparagraph: it extended that period. -/
  extendedOptOut : Bool
  deriving DecidableEq, Repr

/-- Art. 152(7) of Regulation 1303/2013: the opt-out of "a maximum period of 12 months starting
    from 2 August 2018" ends on 1 August 2019, its last day. -/
def optOutEnd : Date := ⟨2019, 8, 1⟩

/-- Art. 14(4) (original): simplified costs are mandatory up to EUR 50 000 of public support,
    except within a State aid scheme (and without prejudice to fully procured operations,
    Art. 67(4) of Regulation 1303/2013). From 2 August 2018, Art. 67(2a) of Regulation 1303/2013:
    up to EUR 100 000, except State aid that is not de minimis, unless the managing authority
    used the opt-out of its Art. 152(7). `d` is the day of the decision on the grant. -/
def scoMandatory (d : Date) (x : ScoFacts) : Bool :=
  match versionAt d with
  | .omnibus2018 =>
    let optOutActive := x.optedOut && (decide (d ≤ optOutEnd) || x.extendedOptOut)
    !optOutActive && CPR2014.scoMandatory x.publicSupport x.fullyProcured x.nonDeMinimisAid
  | _ => decide (x.publicSupport ≤ 50000) && !x.fullyProcured && !x.stateAidScheme

/-- Art. 152(7) of Regulation 1303/2013: the opt-out ran until 1 August 2019. -/
theorem optOutEnd_eq : optOutEnd.addDays 1 = omnibusApplies.addMonths 12 := by decide

/-- Art. 14(4) and CPR Art. 67(2a): a grant of EUR 75 000 outside State aid needed simplified
    costs after 2 August 2018 but not before. -/
theorem threshold_doubled :
    let x : ScoFacts := ⟨75000, false, false, false, false, false⟩
    scoMandatory ⟨2018, 8, 1⟩ x = false ∧ scoMandatory ⟨2018, 8, 2⟩ x = true := by decide

/-- Art. 14(4) and CPR Art. 67(2a): de minimis aid within a State aid scheme was exempt before
    2018 and is covered after. -/
theorem de_minimis_scheme_now_covered :
    let x : ScoFacts := ⟨40000, false, true, false, false, false⟩
    scoMandatory ⟨2017, 1, 1⟩ x = false ∧ scoMandatory ⟨2020, 1, 1⟩ x = true := by decide

/-- Art. 15: the ESF may support actions through financial instruments (Art. 37 of Regulation
    1303/2013), including micro-credits and guarantee funds. -/
def financialInstrumentsAllowed : Bool := true

/-! ## Youth Employment Initiative (Arts. 16 to 23) -/

/-- Art. 16, second subparagraph: a NUTS 2 region is eligible if its youth unemployment rate
    (15 to 24, per mille) exceeds 25 %, or 20 % in a Member State where the youth unemployment
    rate increased by more than 30 % in the reference year. -/
def yeiEligibleRegion (ratePermille : Nat) (msIncreaseOver30 : Bool) : Bool :=
  250 < ratePermille || (msIncreaseOver30 && 200 < ratePermille)

/-- Art. 16, second and third subparagraphs: the reference year of the data, 2012 for the
    allocations of 2014-2015, the latest available annual data for 2016 to 2020. -/
def referenceYear (allocationYear latestData : Nat) : Nat :=
  if allocationYear ≤ 2015 then 2012 else latestData

/-- Art. 16, first subparagraph: the target group: young persons not in employment, education or
    training, residing in an eligible region, inactive or unemployed, under 25, or under 30 where
    the Member State extends the group. -/
def yeiTarget (age : Nat) (neet residesInEligible msExtendsTo30 : Bool) : Bool :=
  neet && residesInEligible && (decide (age < 25) || (msExtendsTo30 && decide (age < 30)))

/-- Art. 16, fourth subparagraph: at most 10 % of the YEI funds for sub-regions with high youth
    unemployment outside the eligible regions, in agreement with the Commission. -/
def subRegionsOk (subRegions yeiFunds : Nat) (commissionAgrees : Bool) : Bool :=
  subRegions == 0 || (commissionAgrees && decide (10 * subRegions ≤ yeiFunds))

/-- Art. 16: a region at 22 % youth unemployment qualifies only through the 30 % increase rule. -/
theorem twenty_two_percent :
    yeiEligibleRegion 220 false = false ∧ yeiEligibleRegion 220 true = true := by decide

/-- Art. 16: the 20 % threshold widens eligibility, never narrows it. -/
theorem increase_rule_widens (r : Nat) (h : yeiEligibleRegion r false = true) (b : Bool) :
    yeiEligibleRegion r b = true := by
  simp only [yeiEligibleRegion, Bool.or_eq_true, decide_eq_true_eq, Bool.false_and,
    Bool.false_eq_true, or_false] at h
  simp [yeiEligibleRegion, h]

/-- Art. 18: the forms of programming of the YEI. -/
inductive YeiProgramming where
  /-- Art. 18(a). -/
  | dedicatedProgramme
  /-- Art. 18(b). -/
  | dedicatedAxis
  /-- Art. 18(c). -/
  | partOfAxes
  deriving DecidableEq, Repr

/-- Art. 18, last sentence: Arts. 9 and 10 (social innovation, transnational cooperation) also
    apply to the YEI. Art. 17: the YEI is outside thematic concentration. -/
def yeiCountsForConcentration : Bool := false

/-- Art. 19(6): the first evaluation of the YEI by 31 December 2015. -/
def firstEvaluation : Date := ⟨2015, 12, 31⟩
/-- Art. 19(6): the second evaluation by 31 December 2018. -/
def secondEvaluation : Date := ⟨2018, 12, 31⟩
/-- Art. 19(3) and Annex II: structured YEI data from April 2015 (year, month). -/
def firstYeiData : Nat × Nat := (2015, 4)
/-- Art. 19(4): the annual implementation report submitted by 31 May 2016 presents the main
    findings of the evaluations. -/
def report2016 : Date := ⟨2016, 5, 31⟩
/-- Art. 19(1): the monitoring committee examines the YEI at least once a year. -/
def committeeExaminationsPerYear : Nat := 1

/-- Art. 19: the first evaluation precedes the 2016 report, which precedes the second one. -/
theorem evaluation_dates_ordered : firstEvaluation < report2016 ∧ report2016 < secondEvaluation := by
  decide

/-- Art. 20(2): every document for the public or participants, certificates included, states the
    YEI support; Art. 20(1): participants are informed. -/
def informationOk (participantsInformed documentsMentionYei : Bool) : Bool :=
  participantsInformed && documentsMentionYei

/-- Art. 21: the YEI allocation may be counted when computing the technical assistance limit of
    the Member State. -/
def technicalAssistanceBase (funds yei : Nat) (countYei : Bool) : Nat :=
  funds + (if countYei then yei else 0)

/-- Art. 22(1): the matching ESF support at least equals the YEI support on each priority axis. -/
def matchingOk (esf yei : Nat) : Bool := decide (yei ≤ esf)

/-- Art. 22(3), first subparagraph: a YEI axis covering eligible regions of several categories
    applies the highest of their co-financing rates (`rates`, those of the programme) to the ESF
    allocation. -/
def yeiAxisEsfRate (rates : List Nat) : Nat := rates.foldl max 0

/-- Art. 22(3) with Art. 120(3) of Regulation 1303/2013: where the programme uses the maximum
    rates, a YEI axis over a less developed region (80 %) and a transition region (60 %) is
    co-financed at 80 % for its ESF part. -/
theorem yei_highest_rate_example :
    yeiAxisEsfRate [CPR2014.maxRate .esf { category := .lessDeveloped },
      CPR2014.maxRate .esf { category := .transition }] = 80 := by decide

/-- Art. 22(3), second subparagraph: the YEI specific allocation needs no national
    co-financing; the national co-financing of the ESF part at rate `rate` (percent), rounded
    down. -/
def nationalCofinancing (esf rate : Nat) : Nat := esf * (100 - rate) / rate

/-- Art. 22(3), third subparagraph: the overall co-financing rate of the axis in basis points:
    Union contribution (ESF and YEI) over eligible expenditure. -/
def overallRateBp (esf yei rate : Nat) : Nat :=
  (esf + yei) * 10000 / (esf + yei + nationalCofinancing esf rate)

/-- Art. 22: in a less developed region at 85 % with matching ESF equal to the YEI allocation,
    the axis is co-financed at 91,89 %; at 50 % (more developed), at 66,66 %. -/
theorem overall_examples :
    overallRateBp 85000000 85000000 85 = 9189 ∧ overallRateBp 50000000 50000000 50 = 6666 := by
  decide

/-- Art. 22a(1): the target, 30 % of the YEI specific allocation of the programme. -/
def prefinancingTarget (yei : Nat) : Nat := yei * 30 / 100

/-- Art. 22a(1), (2): the additional initial pre-financing paid in 2015, deducting the YEI
    pre-financing paid under Art. 134(1)(b) of Regulation 1303/2013 (the 2015 instalment), as
    written. -/
def additionalPrefinancing (yei paidPointB : Nat) : Nat := prefinancingTarget yei - paidPointB

/-- Recital 3 of Regulation 2015/779, the other reading: the total initial pre-financing (2014
    and 2015 instalments, Art. 134(1)(a) and (b)) is raised to 30 %. -/
def additionalPrefinancingTotal (yei paidPointA paidPointB : Nat) : Nat :=
  prefinancingTarget yei - (paidPointA + paidPointB)

/-- Art. 22a(2): the written reading never pays less than the other one. -/
theorem readings_ordered (y a b : Nat) :
    additionalPrefinancingTotal y a b ≤ additionalPrefinancing y b := by
  unfold additionalPrefinancingTotal additionalPrefinancing; omega

/-- Art. 22a with Art. 134(1)(a), (b) of Regulation 1303/2013 at 1 % each (`CPR2014.initialPct`):
    for EUR 100 million of YEI, EUR 29 million as written, EUR 28 million on the other reading. -/
theorem prefinancing_example :
    let a := CPR2014.atMilli 100000000 (CPR2014.initialPct 2014 false false)
    let b := CPR2014.atMilli 100000000 (CPR2014.initialPct 2015 false false)
    additionalPrefinancing 100000000 b = 29000000 ∧
    additionalPrefinancingTotal 100000000 a b = 28000000 := by decide

/-- Art. 22a(3): the reimbursement test date, 23 May 2016. -/
def reimbursementTestDate : Date := ⟨2016, 5, 23⟩

/-- Art. 22a(3): the whole additional amount is reimbursed if, by 23 May 2016, the YEI Union
    contribution in the interim payment applications submitted is below 50 % of it; the YEI
    allocation of the programme is unaffected. -/
def additionalReimbursed (yeiInApplications additional : Nat) : Nat :=
  if 2 * yeiInApplications < additional then additional else 0

/-- Art. 22a(3): all or nothing. -/
theorem reimbursed_all_or_nothing (a x : Nat) :
    additionalReimbursed a x = x ∨ additionalReimbursed a x = 0 := by
  unfold additionalReimbursed; split <;> simp

/-- Art. 23, first paragraph: a reimbursement on a YEI axis is split equally between the ESF and
    the YEI allocation until the YEI is exhausted, then goes to the ESF (ESF part, YEI part). -/
def splitReimbursement (amount yeiRemaining : Nat) : Nat × Nat :=
  let y := min (amount / 2) yeiRemaining
  (amount - y, y)

/-- Art. 23: nothing is lost, and the YEI part never exceeds the ESF part. -/
theorem split_sound (amount r : Nat) :
    (splitReimbursement amount r).1 + (splitReimbursement amount r).2 = amount ∧
    (splitReimbursement amount r).2 ≤ (splitReimbursement amount r).1 ∧
    (splitReimbursement amount r).2 ≤ r := by
  simp only [splitReimbursement]
  omega

/-- Art. 23: once the YEI is exhausted, everything goes to the ESF. -/
theorem split_exhausted (amount : Nat) : splitReimbursement amount 0 = (amount, 0) := by
  simp [splitReimbursement]

/-- Art. 23, second paragraph, with Art. 22(2): the ESF part is split between categories of
    region in the ratio fixed in the decision, each share rounded down. -/
def categorySplit (esf : Nat) (ratio : List Nat) : List Nat :=
  ratio.map fun w => w * esf / ratio.sum

/-- Art. 23: the category shares never exceed the ESF part (with `CPR2014.sum_map_div_le`). -/
theorem categorySplit_le (esf : Nat) (ratio : List Nat) : (categorySplit esf ratio).sum ≤ esf :=
  Nat.le_trans (CPR2014.sum_map_div_le ratio esf ratio.sum)
    (Nat.div_le_of_le_mul (Nat.le_refl _))

/-- CPR Art. 65(3) (`CPR2014.yeiStart`): YEI expenditure is eligible from 1 September 2013,
    before this Regulation entered into force. -/
theorem yei_eligible_before_inForce : CPR2014.yeiStart < inForce := by decide

/-! ## Delegation and committee (Arts. 24 and 25) -/

/-- Art. 24(2): the power to adopt delegated acts under Art. 14(1) ran from 21 December 2013
    to 31 December 2020, the same period as the ERDF, Cohesion Fund and ETC Regulations. -/
def delegationStart : Date := ⟨2013, 12, 21⟩
/-- Art. 24(2): end of the empowerment. -/
def delegationEnd : Date := ⟨2020, 12, 31⟩

/-- Art. 24(2): the same period as `Funds2014.delegationStart` and `Funds2014.delegationEnd`. -/
theorem delegation_aligned :
    delegationStart = Funds2014.delegationStart ∧ delegationEnd = Funds2014.delegationEnd :=
  ⟨rfl, rfl⟩

/-- Art. 24(5): objection period of two months, extended by two months. -/
def objectionMonths (extended : Bool) : Nat := Funds2014.objectionPeriodMonths extended

/-- Art. 24(5): a delegated act notified on `notified` enters into force at the earliest after the
    objection period, unless both institutions say earlier that they will not object. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (objectionMonths extended)

/-- Art. 25(3), (4): the ESF Committee: per Member State a government, a workers' and an
    employers' representative (alternates not counted), plus one representative of each Union
    level organisation of workers and employers. -/
def committeeMembers (memberStates unionOrganisations : Nat) : Nat :=
  3 * memberStates + unionOrganisations

/-- Art. 25(3): members and alternates are appointed for at most seven years. -/
def termOk (appointed termEnd : Date) : Bool := decide (termEnd ≤ appointed.addMonths 84)

/-- Art. 25(8): opinions by an absolute majority of the votes validly cast, the rule of the
    ESF+ Committee (Art. 39(6) of Regulation 2021/1057). -/
def opinionAdopted (inFavour cast : Nat) : Bool := ESFPlus.opinionAdopted inFavour cast

/-- Art. 25(8): a tie is not an absolute majority. -/
theorem tie_rejected (n : Nat) : opinionAdopted n (2 * n) = false := ESFPlus.tie_rejected n

/-- Art. 25(6): the matters on which the Committee must be consulted or must endorse:
    programme decisions, technical assistance, and the common themes of Art. 10(3). -/
inductive CommitteeTask where
  | consultedOnProgrammes
  | consultedOnTechnicalAssistance
  | endorsesTransnationalThemes
  deriving DecidableEq, Repr

/-! ## Transitional and final provisions (Arts. 26 to 29) -/

/-- Art. 26(1), Art. 27 and Art. 40 of Regulation 2021/1057: the act governing ESF assistance
    of each period. -/
def governingAct : Funds2014.Period → String
  | .p2007_2013 => "Regulation (EC) No 1081/2006"
  | .p2014_2020 => "Regulation (EU) No 1304/2013"
  | .p2021_2027 => "Regulation (EU) 2021/1057"

/-- Art. 26(2): applications made or approved under Regulation 1081/2006 before 1 January 2014
    remain valid. -/
def applicationValid (madeOrApproved : Date) (under1081 : Bool) : Bool :=
  !under1081 || decide (madeOrApproved < ⟨2014, 1, 1⟩)

/-- Art. 27: Regulation 1081/2006 is repealed with effect from 1 January 2014. -/
def repealOf1081 : Date := ⟨2014, 1, 1⟩

/-- Art. 28: review by the Parliament and the Council by 31 December 2020 (Art. 164 TFEU). -/
def reviewDeadline : Date := ⟨2020, 12, 31⟩

/-- Art. 28: the same date as the review of the other Fund Regulations. -/
theorem review_aligned : reviewDeadline = Funds2014.reviewDeadline := rfl

/-- Art. 26, Art. 27: the repeal of 1081/2006 takes effect after this Regulation enters into
    force, on the first day of the period (`CPR2014.periodStart`). -/
theorem repeal_after_inForce : inForce < repealOf1081 ∧ repealOf1081 = CPR2014.periodStart := by
  decide

end EuLaw.Regional.ESF2014
