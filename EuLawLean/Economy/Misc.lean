import EuLawLean.Time.Calendar

/-!
# Miscellaneous economic acts: the EEPR (Regulation (EC) No 663/2009) and the euro-cash transport
extension (Council Regulation (EU) No 55/2013)

## Regulation (EC) No 663/2009: European Energy Programme for Recovery (EEPR)

Source: Regulation (EC) No 663/2009 of the European Parliament and of the Council of 13 July 2009
establishing a programme to aid economic recovery by granting Community financial assistance to
projects in the field of energy, OJ L 200, 31.7.2009, p. 31,
<http://publications.europa.eu/resource/celex/32009R0663>; consolidated text 02009R0663-20181224
retrieved from CELLAR on 10 December 2026.

### Legal status on 10 December 2026

* In force (CELLAR: in force, no end of validity; entry into force 1 August 2009, Art. 29).
* Amended by Regulation (EU) No 1233/2010 (M1: Chapter IIa and Annex II, the financial facility
  that became the European Energy Efficiency Fund, EEEF; deletion of Art. 22; new Art. 3(2), (3),
  23(2), (2a), 27(1a)) and by Regulation (EU) 2018/1999, Art. 49 (M2: Art. 27(1) and (3) and
  Art. 28 deleted). No amendment since 2018 and no pending proposal.
* The grant sub-programmes of Chapter II are spent: individual legal commitments had to be made
  by 31 December 2010 (Art. 3(2)). The act is not spent as a whole: Union money allocated by the
  facility may remain invested until 31 March 2034 and the Union keeps its return rights for the
  lifetime of the facility (Art. 3(3)). So it is not flagged as repealed or spent.

### Provisions modelled

* Art. 1: the three sub-programmes and the facility.
* Art. 3(1): envelope EUR 3 980 000 000 and its split (2 365 / 565 / 1 050 million).
* Art. 3(2), (3): commitment deadlines, allocation deadline 31 March 2014 (unallocated funding
  returned), investment horizon 31 March 2034.
* Arts. 7, 13, 18: eligibility (Annex project, Annex cap, applicant type, no natural persons;
  CCS: 80 % capture, 250 MW for power installations, knowledge-sharing declaration).
* Art. 17(3): at most one CCS proposal selected per Member State.
* Arts. 9(2), 15(2), 20(2): maximum aid rates 50 %, 50 %, 80 % of eligible costs.
* Art. 21a: facility contribution EUR 146 344 644,50, Union exposure capped at it.
* Art. 23(2), (2a), (3): expenditure eligible from 13 July 2009 (Chapter II) and 1 January 2011
  (Chapter IIa); VAT eligible only if non-refundable.
* Art. 27(1a): mid-term evaluation of the facility by 30 June 2013.
* Annex I: every project amount, with the totals of each part checked against Art. 3(1).
* Annex II: 15 % cap on technical assistance, beneficiaries, three access conditions for public
  authorities (point C.3).

Assumptions: amounts in whole euros, except the facility contribution (in cents, since it is
EUR 146 344 644,50). Percentage caps are checked without division (`100 * aid ≤ rate * costs`).
The award criteria (Arts. 8, 14, 19(2)) are a qualitative ranking and are not modelled.

## Council Regulation (EU) No 55/2013: euro-cash transport for Member States joining the euro

Source: Council Regulation (EU) No 55/2013 of 17 December 2012 concerning the extension of the
scope of Regulation (EU) No 1214/2011 on the professional cross-border transport of euro cash by
road between euro area Member States, OJ L 21, 24.1.2013, p. 1,
<http://publications.europa.eu/resource/celex/32013R0055>, retrieved from CELLAR on
10 December 2026.

### Legal status on 10 December 2026

* In force, never amended (no consolidated version). Art. 2: entry into force 12 months after
  publication; CELLAR gives 24 January 2014. Adopted under Art. 352 TFEU.
* Art. 1: Regulation (EU) No 1214/2011 applies to the territory of a Member State that has not
  yet adopted the euro from the date of the Council decision abrogating its derogation under
  Art. 140(2) TFEU. Once the Member State adopts the euro, Regulation 1214/2011 applies to it in
  its own right, so 55/2013 only governs the window between the decision and the changeover.
* Windows so far (Council decisions, CELLAR): Latvia 2013/387/EU of 9 July 2013 (euro
  1 January 2014), Lithuania 2014/509/EU of 23 July 2014 (1 January 2015), Croatia (EU) 2022/1211
  of 12 July 2022 (1 January 2023), Bulgaria (EU) 2025/1407 of 8 July 2025 (1 January 2026).
  Latvia's window closed before 55/2013 entered into force, so it never applied to Latvia.
* On 10 December 2026 no abrogation decision is pending: the Regulation is dormant, not spent; it
  will apply again to the next Member State joining the euro.

Regulation 1214/2011 itself (licensing, transport modes, escorts) is not modelled here.
-/

namespace EuLaw.Economy.Misc

open EuLaw.Time

/-! ## EEPR (Regulation (EC) No 663/2009) -/

namespace EEPR

/-- Art. 1: the three sub-programmes of Chapter II. -/
inductive SubProgramme where
  | gasElectricity
  | offshoreWind
  | ccs
  deriving DecidableEq, Repr

/-- All sub-programmes. -/
def subProgrammes : List SubProgramme := [.gasElectricity, .offshoreWind, .ccs]

/-- Art. 3(1): the financial envelope for 2009 and 2010, in euros. -/
def envelope : Nat := 3980000000

/-- Art. 3(1)(a) to (c): allocation of the envelope, in euros. -/
def allocation : SubProgramme → Nat
  | .gasElectricity => 2365000000
  | .offshoreWind => 565000000
  | .ccs => 1050000000

/-- Art. 3(1): the three allocations add up exactly to the envelope. -/
theorem allocation_sum : (subProgrammes.map allocation).sum = envelope := by decide

/-- Art. 3(1): gas and electricity infrastructure receives the largest allocation, more than half
    of the envelope. -/
theorem gasElectricity_majority :
    2 * allocation .gasElectricity > envelope ∧
    ∀ s, allocation s ≤ allocation .gasElectricity := by
  refine ⟨by decide, ?_⟩
  intro s; cases s <;> decide

/-! ### Annex I: eligible projects (amounts in EUR million) -/

/-- An Annex I entry: project name and envisaged Community contribution in EUR million. -/
structure Project where
  name : String
  amountM : Nat
  deriving Repr

/-- Sum of the amounts of a project list, in EUR million. -/
def total (ps : List Project) : Nat := (ps.map (·.amountM)).sum

/-- Annex I, Part A.1: gas interconnectors. -/
def gasInterconnectors : List Project := [
  ⟨"Nabucco", 200⟩, ⟨"ITGI - Poseidon", 100⟩, ⟨"Skanled/Baltic pipe", 150⟩,
  ⟨"LNG terminal Swinoujscie", 80⟩, ⟨"Slovakia-Hungary interconnector", 30⟩,
  ⟨"Slovenia gas transmission (Austrian border - Ljubljana)", 40⟩,
  ⟨"Bulgaria-Greece interconnection", 45⟩, ⟨"Romania-Hungary interconnector", 30⟩,
  ⟨"Czech hub gas storage expansion", 35⟩, ⟨"Reverse gas flow infrastructure", 80⟩,
  ⟨"Slovakia-Poland interconnection", 20⟩, ⟨"Hungary-Croatia interconnection", 20⟩,
  ⟨"Bulgaria-Romania interconnection", 10⟩, ⟨"FR network Africa-Spain-France axis", 200⟩,
  ⟨"GALSI", 120⟩, ⟨"Western Axis Larrau branch", 45⟩,
  ⟨"Germany-Belgium-United Kingdom pipeline", 35⟩, ⟨"France-Belgium connection", 200⟩]

/-- Annex I, Part A.2: electricity interconnectors. -/
def electricityInterconnectors : List Project := [
  ⟨"Estlink-2", 100⟩, ⟨"Sweden-Baltic States interconnection", 175⟩,
  ⟨"Halle/Saale - Schweinfurt", 100⟩, ⟨"Wien-Gyor", 20⟩,
  ⟨"Portugal-Spain reinforcement", 50⟩, ⟨"France-Spain (Baixas - Sta Llogaia)", 225⟩,
  ⟨"Sicily - continental Italy cable", 110⟩, ⟨"Ireland/Wales interconnector", 110⟩,
  ⟨"Malta-Italy interconnection", 20⟩]

/-- Annex I, Part A.3: small island projects. -/
def smallIslands : List Project := [⟨"Cyprus", 10⟩, ⟨"Malta", 5⟩]

/-- Annex I, Part B: offshore wind projects. -/
def offshoreWind : List Project := [
  ⟨"Kriegers Flak I, II, III", 150⟩, ⟨"North Sea grid", 165⟩,
  ⟨"Borkum West II - Bard 1 - Nordsee Ost - Global Tech I", 200⟩,
  ⟨"Aberdeen offshore wind farm", 40⟩, ⟨"Thornton Bank", 10⟩]

/-- Annex I, Part C: carbon capture and storage, listed by Member State (the Annex gives one
    amount per Member State, shared by the candidate plants listed under it). -/
def ccs : List Project := [
  ⟨"Germany (Huerth, Jaenschwalde)", 180⟩,
  ⟨"Netherlands (Eemshaven, Rotterdam)", 180⟩, ⟨"Poland (Belchatow)", 180⟩,
  ⟨"Spain (Compostilla)", 180⟩,
  ⟨"United Kingdom (Kingsnorth, Longannet, Tilbury, Hatfield)", 180⟩,
  ⟨"Italy (Porto Tolle)", 100⟩, ⟨"France (Florange)", 50⟩]

/-- Annex I, Part A: the stated part totals (1 440, 910 and 15) are correct. -/
theorem partA_totals :
    total gasInterconnectors = 1440 ∧ total electricityInterconnectors = 910 ∧
    total smallIslands = 15 := by decide

/-- Annex I matches Art. 3(1): each part's total equals its sub-programme allocation. -/
theorem annex_matches_allocation :
    (total gasInterconnectors + total electricityInterconnectors + total smallIslands) * 1000000
      = allocation .gasElectricity ∧
    total offshoreWind * 1000000 = allocation .offshoreWind ∧
    total ccs * 1000000 = allocation .ccs := by decide

/-- Art. 17(3) and Annex I, Part C: no Member State has more than EUR 180 million for CCS. -/
theorem ccs_cap_per_state : ∀ p ∈ ccs, p.amountM ≤ 180 := by decide

/-! ### Eligibility and aid ceilings (Arts. 7, 9, 13, 15, 18, 20) -/

/-- Types of applicant named in Arts. 7(2), 13(2) and 18(2). -/
inductive Applicant where
  | memberStates
  | undertakings
  | internationalOrganisations
  | jointUndertaking
  | naturalPerson
  deriving DecidableEq, Repr

/-- A proposal under Chapter II. Amounts in euros. -/
structure Proposal where
  sub : SubProgramme
  /-- The Annex I cap of the project it implements (`none`: not an Annex I project). -/
  annexCapM : Option Nat
  applicant : Applicant
  /-- Art. 7(2)(b): all Member States directly concerned agree (gas and electricity). -/
  allStatesAgree : Bool := false
  /-- Art. 13(1): led by a commercial undertaking (offshore wind). -/
  ledByCommercial : Bool := false
  /-- Art. 18(1)(a): demonstrated capture rate, in % (CCS). -/
  capturePct : Nat := 0
  /-- Art. 18(1)(b): power installation, and its electrical output in MW (CCS). -/
  powerInstallation : Bool := false
  outputMW : Nat := 0
  /-- Art. 18(1)(c): binding knowledge-sharing declaration (CCS). -/
  knowledgeDeclaration : Bool := false
  requested : Nat
  eligibleCosts : Nat
  deriving Repr

/-- Arts. 9(2), 15(2), 20(2): maximum aid rate, in % of eligible costs. -/
def maxRatePct : SubProgramme → Nat
  | .gasElectricity => 50
  | .offshoreWind => 50
  | .ccs => 80

/-- The aid rate ceiling, without division. -/
def withinRate (p : Proposal) : Bool := 100 * p.requested ≤ maxRatePct p.sub * p.eligibleCosts

/-- Arts. 7(2), 13(2), 18(2), (3): who may submit. Natural persons never; gas and electricity
    proposals by non-State applicants need the agreement of all Member States concerned. -/
def applicantOk (p : Proposal) : Bool :=
  match p.sub, p.applicant with
  | _, .naturalPerson => false
  | .gasElectricity, .memberStates => true
  | .gasElectricity, .undertakings => p.allStatesAgree
  | .gasElectricity, .internationalOrganisations => p.allStatesAgree
  | .gasElectricity, .jointUndertaking => p.allStatesAgree
  | .offshoreWind, .undertakings => p.ledByCommercial
  | .ccs, .undertakings => true
  | _, _ => false

/-- Art. 18(1)(a) to (c): the CCS technical conditions. -/
def ccsConditions (p : Proposal) : Bool :=
  decide (80 ≤ p.capturePct) && (!p.powerInstallation || decide (250 ≤ p.outputMW)) &&
    p.knowledgeDeclaration

/-- Arts. 7(1), 13(1), 18(1): eligibility (selection and award criteria aside). -/
def eligible (p : Proposal) : Bool :=
  match p.annexCapM with
  | none => false
  | some cap =>
    decide (p.requested ≤ cap * 1000000) && applicantOk p && withinRate p &&
      (p.sub != .ccs || ccsConditions p)

/-- Arts. 7(1), 13(1), 18(1): a project not listed in Annex I is never eligible. -/
theorem not_annex_ineligible (p : Proposal) (h : p.annexCapM = none) : eligible p = false := by
  simp [eligible, h]

/-- Arts. 7(3), 13(2), 18(3): proposals by natural persons are never eligible. -/
theorem naturalPerson_ineligible (p : Proposal) (h : p.applicant = .naturalPerson) :
    eligible p = false := by
  unfold eligible applicantOk
  cases p.annexCapM <;> cases p.sub <;> simp [h]

/-- The aid granted to an eligible proposal never exceeds 80 % of eligible costs (the highest
    rate, CCS), nor its Annex I cap. -/
theorem eligible_bounds (p : Proposal) (h : eligible p = true) :
    100 * p.requested ≤ 80 * p.eligibleCosts ∧
    ∃ cap, p.annexCapM = some cap ∧ p.requested ≤ cap * 1000000 := by
  unfold eligible at h
  cases hc : p.annexCapM with
  | none => simp [hc] at h
  | some cap =>
    simp [hc, withinRate] at h
    obtain ⟨⟨⟨h1, -⟩, h2⟩, -⟩ := h
    refine ⟨?_, cap, rfl, h1⟩
    have : maxRatePct p.sub ≤ 80 := by cases p.sub <;> decide
    exact Nat.le_trans h2 (Nat.mul_le_mul_right _ this)

/-- Art. 18(1)(b): a CCS power plant below 250 MW is ineligible whatever else it offers. -/
theorem ccs_small_power_ineligible (p : Proposal) (hs : p.sub = .ccs)
    (hp : p.powerInstallation = true) (hmw : p.outputMW < 250) : eligible p = false := by
  unfold eligible
  have : ccsConditions p = false := by
    simp [ccsConditions, hp]; omega
  cases p.annexCapM <;> simp [hs, this]

/-- Art. 17(3): in a CCS selection (list of Member State codes of the selected proposals), at
    most one proposal per Member State. -/
def ccsSelectionOk (states : List String) : Bool := states.Nodup

/-! ### Dates (Arts. 3, 23, 27) -/

/-- Art. 29: entry into force on the day after publication (OJ of 31 July 2009). -/
def entryIntoForce : Date := ⟨2009, 8, 1⟩

/-- Art. 23(2): expenditure under Chapter II is eligible from 13 July 2009 (date of adoption,
    before entry into force: retroactive eligibility). -/
def chapterIIEligibleFrom : Date := ⟨2009, 7, 13⟩

/-- Art. 23(2a): expenditure under the facility (Chapter IIa) is eligible from 1 January 2011. -/
def facilityEligibleFrom : Date := ⟨2011, 1, 1⟩

/-- Art. 3(2): last day for individual legal commitments under Chapter II. -/
def chapterIICommitmentEnd : Date := ⟨2010, 12, 31⟩

/-- Art. 3(2): last day for individual legal commitments under Chapter IIa. -/
def facilityCommitmentEnd : Date := ⟨2011, 3, 31⟩

/-- Art. 3(3): last day for allocating the Union contribution to projects. -/
def allocationEnd : Date := ⟨2014, 3, 31⟩

/-- Art. 3(3): allocated Union funding may stay invested at the latest until this day. -/
def investmentEnd : Date := ⟨2034, 3, 31⟩

/-- Art. 27(1a): mid-term evaluation of the facility due by this day. -/
def midTermEvaluation : Date := ⟨2013, 6, 30⟩

/-- Art. 23(2): Chapter II expenditure is eligible when incurred on or after 13 July 2009. -/
def chapterIIExpenditureEligible (d : Date) : Bool := decide (chapterIIEligibleFrom ≤ d)

/-- Art. 3(2): a Chapter II legal commitment is valid if made by 31 December 2010. -/
def chapterIICommitmentOk (d : Date) : Bool := decide (d ≤ chapterIICommitmentEnd)

/-- Art. 3(3): an allocation by a financial intermediary is allowed only up to 31 March 2014;
    funding not allocated by then returns to the Union budget. -/
def allocationAllowed (d : Date) : Bool := decide (d ≤ allocationEnd)

/-- Art. 3(3): an investment of Union funding may run until the given end date only if it ends
    by 31 March 2034. -/
def investmentTermOk (endDate : Date) : Bool := decide (endDate ≤ investmentEnd)

/-- The deadlines follow one another: Chapter II commitments, then facility commitments, then
    the evaluation, then allocation, then the investment horizon. -/
theorem deadlines_ordered :
    chapterIIEligibleFrom < entryIntoForce ∧ entryIntoForce < chapterIICommitmentEnd ∧
    chapterIICommitmentEnd < facilityEligibleFrom ∧
    facilityEligibleFrom < facilityCommitmentEnd ∧
    facilityCommitmentEnd < midTermEvaluation ∧ midTermEvaluation < allocationEnd ∧
    allocationEnd < investmentEnd := by decide

/-- Legal phase of the act at a date. -/
inductive Phase where
  /-- Grants and facility commitments may still be made. -/
  | commitments
  /-- Intermediaries may allocate the facility's Union contribution. -/
  | allocation
  /-- Only existing investments run; the Union keeps its return rights (Art. 3(3)). -/
  | investmentsRunning
  /-- After 31 March 2034: no Union funding may remain invested. -/
  | spent
  deriving DecidableEq, Repr

/-- The phase of the EEPR at a date (from entry into force). -/
def phase (d : Date) : Phase :=
  if d ≤ facilityCommitmentEnd then .commitments
  else if d ≤ allocationEnd then .allocation
  else if d ≤ investmentEnd then .investmentsRunning
  else .spent

/-- On 10 December 2026 the EEPR is not spent: facility investments are still running. -/
theorem status_2026 : phase ⟨2026, 12, 10⟩ = .investmentsRunning := by decide

/-- After the allocation deadline no new allocation is ever allowed. -/
theorem no_allocation_after (d : Date) (h : allocationEnd < d) : allocationAllowed d = false := by
  simp only [allocationAllowed, decide_eq_false_iff_not]
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

/-! ### The financial facility (Art. 21a, Annex II) -/

/-- Art. 21a(1): Union contribution to the facility, in euro cents (EUR 146 344 644,50). -/
def facilityContributionCents : Nat := 14634464450

/-- Annex II, A.1: at most 15 % of the Art. 21a funding for technical assistance. -/
def technicalAssistanceOk (taCents : Nat) : Bool := 100 * taCents ≤ 15 * facilityContributionCents

/-- Annex II, A.1: the technical-assistance ceiling, rounded down to the cent
    (EUR 21 951 696,67; the exact value is EUR 21 951 696,675). -/
def technicalAssistanceMaxCents : Nat := 15 * facilityContributionCents / 100

/-- The ceiling is the largest amount that satisfies the 15 % rule. -/
theorem technicalAssistanceMax_spec :
    technicalAssistanceOk technicalAssistanceMaxCents = true ∧
    technicalAssistanceOk (technicalAssistanceMaxCents + 1) = false ∧
    technicalAssistanceMaxCents = 2195169667 := by decide

/-- Art. 21a(3): the Union's exposure, including fees and costs, is capped at its contribution;
    there is no further liability on the Union budget. -/
def unionExposure (claimedCents : Nat) : Nat := min claimedCents facilityContributionCents

/-- Art. 21a(3): whatever is claimed, the Union never pays more than its contribution. -/
theorem exposure_capped (c : Nat) : unionExposure c ≤ facilityContributionCents :=
  Nat.min_le_right _ _

/-- Art. 21a(1): the facility is funded from the Chapter II money that could not be committed;
    it is less than 4 % of the envelope (in cents). -/
theorem facility_small_share : 100 * facilityContributionCents < 4 * (envelope * 100) := by decide

/-- Annex II, A.3: beneficiaries of the facility. -/
inductive Beneficiary where
  | localAuthority
  | regionalAuthority
  | nationalAuthority
  | entityActingForAuthority
  | privateCompany
  deriving DecidableEq, Repr

/-- Annex II, A.3: public authorities (preferably local and regional) and entities acting on
    their behalf. National authorities only "in duly justified cases" (A.1). -/
def beneficiaryOk (b : Beneficiary) (dulyJustified : Bool := false) : Bool :=
  match b with
  | .localAuthority | .regionalAuthority | .entityActingForAuthority => true
  | .nationalAuthority => dulyJustified
  | .privateCompany => false

/-- Annex II, C.3: conditions for a public authority's access to financing. -/
structure AuthorityConditions where
  /-- (a) political commitment to mitigate climate change (made or in progress). -/
  climateCommitment : Bool
  /-- (b) developing or participating in a multi-annual climate strategy. -/
  multiAnnualStrategy : Bool
  /-- (c) agrees to be publicly accountable for progress. -/
  publicAccountability : Bool
  deriving Repr

/-- Annex II, C.3: all three conditions are cumulative. -/
def AuthorityConditions.ok (c : AuthorityConditions) : Bool :=
  c.climateCommitment && c.multiAnnualStrategy && c.publicAccountability

/-- Annex II, C.3: missing any one condition bars access. -/
theorem conditions_cumulative (c : AuthorityConditions) (h : c.ok = true) :
    c.climateCommitment = true ∧ c.multiAnnualStrategy = true ∧
    c.publicAccountability = true := by
  simp [AuthorityConditions.ok] at h; exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 23(3): VAT is an eligible cost only when non-refundable. -/
def vatEligible (refundable : Bool) : Bool := !refundable

end EEPR

/-! ## Council Regulation (EU) No 55/2013 -/

namespace EuroCashExt

/-- Art. 2: entry into force 12 months after publication in OJ L 21 of 24 January 2013
    (date given by CELLAR). -/
def entryIntoForce : Date := ⟨2014, 1, 24⟩

/-- A Member State joining the euro: date of the Council decision abrogating its derogation
    (Art. 140(2) TFEU) and date of euro adoption. -/
structure Changeover where
  state : String
  decision : Date
  euroAdoption : Date
  deriving Repr

/-- Art. 1: Regulation 1214/2011 applies to the Member State's territory by virtue of 55/2013 on
    day `d`: 55/2013 is in force, the abrogation decision has been taken, and the euro is not yet
    adopted (from then on 1214/2011 applies to it as a euro-area Member State). -/
def appliesVia55 (c : Changeover) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) && decide (c.decision ≤ d) && decide (d < c.euroAdoption)

/-- Regulation 1214/2011 applies to the Member State's territory on day `d`, either through
    55/2013 or because it is a euro-area Member State. -/
def applies1214 (c : Changeover) (d : Date) : Bool :=
  appliesVia55 c d || decide (c.euroAdoption ≤ d)

/-- Council Decision 2013/387/EU: Latvia. -/
def latvia : Changeover := ⟨"LV", ⟨2013, 7, 9⟩, ⟨2014, 1, 1⟩⟩
/-- Council Decision 2014/509/EU: Lithuania. -/
def lithuania : Changeover := ⟨"LT", ⟨2014, 7, 23⟩, ⟨2015, 1, 1⟩⟩
/-- Council Decision (EU) 2022/1211: Croatia. -/
def croatia : Changeover := ⟨"HR", ⟨2022, 7, 12⟩, ⟨2023, 1, 1⟩⟩
/-- Council Decision (EU) 2025/1407: Bulgaria. -/
def bulgaria : Changeover := ⟨"BG", ⟨2025, 7, 8⟩, ⟨2026, 1, 1⟩⟩

/-- The changeovers since 55/2013 was adopted. -/
def changeovers : List Changeover := [latvia, lithuania, croatia, bulgaria]

/-- Latvia adopted the euro before 55/2013 entered into force: the Regulation never applied to
    it, even on the day of the decision or the eve of the changeover. -/
theorem latvia_never (d : Date) : appliesVia55 latvia d = false := by
  simp only [appliesVia55, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  by_cases h : entryIntoForce ≤ d
  · right; intro h'
    have : entryIntoForce.toDays ≤ d.toDays := h
    have h'' : d.toDays < latvia.euroAdoption.toDays := h'
    have : latvia.euroAdoption.toDays < entryIntoForce.toDays := by decide
    omega
  · left; left; exact h

/-- Bulgaria: covered from the decision of 8 July 2025 to 31 December 2025, then in its own
    right. -/
theorem bulgaria_window :
    appliesVia55 bulgaria ⟨2025, 7, 8⟩ = true ∧ appliesVia55 bulgaria ⟨2025, 12, 31⟩ = true ∧
    appliesVia55 bulgaria ⟨2025, 7, 7⟩ = false ∧ appliesVia55 bulgaria ⟨2026, 1, 1⟩ = false ∧
    applies1214 bulgaria ⟨2026, 1, 1⟩ = true := by decide

/-- On 10 December 2026 the Regulation applies to no Member State: it is dormant. -/
theorem dormant_2026 : ∀ c ∈ changeovers, appliesVia55 c ⟨2026, 12, 10⟩ = false := by decide

/-- Once the decision is taken (and 55/2013 is in force), Regulation 1214/2011 applies to the
    Member State on every later day: there is no gap at the changeover. -/
theorem no_gap (c : Changeover) (d e : Date) (hd : appliesVia55 c d = true) (hde : d ≤ e) :
    applies1214 c e = true := by
  simp only [appliesVia55, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨h1, h2⟩, _⟩ := hd
  have h1' : entryIntoForce.toDays ≤ d.toDays := h1
  have h2' : c.decision.toDays ≤ d.toDays := h2
  have hde' : d.toDays ≤ e.toDays := hde
  simp only [applies1214, appliesVia55, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq]
  by_cases h : e < c.euroAdoption
  · left; exact ⟨⟨Nat.le_trans h1' hde', Nat.le_trans h2' hde'⟩, h⟩
  · right; exact Nat.le_of_not_lt h

/-- Before the abrogation decision, 55/2013 never applies, however close the changeover. -/
theorem not_before_decision (c : Changeover) (d : Date) (h : d < c.decision) :
    appliesVia55 c d = false := by
  simp only [appliesVia55, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; right; intro h'
  exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

end EuroCashExt

end EuLaw.Economy.Misc
