import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Programmes.CERV

/-!
# Connecting Europe Facility 2021-2027: Regulation (EU) 2021/1153

Regulation (EU) 2021/1153 of the European Parliament and of the Council of 7 July 2021
establishing the Connecting Europe Facility and repealing Regulations (EU) No 1316/2013 and
(EU) No 283/2014, OJ L 249, 14.7.2021, p. 38, ELI <http://data.europa.eu/eli/reg/2021/1153/oj>.

Version used: the consolidated text `02021R1153-20251224` retrieved from CELLAR. It includes all
three amending acts recorded by CELLAR:

* M1: Regulation (EU) 2024/1679 (TEN-T guidelines), OJ L 28.6.2024: new titles of Annex Part III
  and its point 1, and deletions in the lists of pre-identified links; Annex Part III is not
  modelled.
* M2: Regulation (EU) 2025/2653, OJ L 22.12.2025: Art. 3(1), Art. 3(2)(c) and Art. 8(4)(f)
  (cloud, AI, AI factories and AI Gigafactories), Art. 9(2) second subparagraph (counter-mobility
  and dual-use fuel infrastructure), Art. 9(4)(d) and (f), Art. 15(2)(ba) (military mobility
  after the mid-term review).
* M3: Regulation (EU) 2025/2005, OJ L 23.12.2025: Art. 29(5) (CEF Debt Instrument guarantee and
  InvestEU combinations).

Art. 4 carries no amendment marker: the budget below has a single version. The text still cites
Regulations (EU) No 1315/2013 and No 347/2013; they are modelled as cited. Pending proposals were
not checked against their text; none is modelled. CELLAR links no judgment of the Court of
Justice to this Regulation and none is cited.

Amounts are in euro cents; rates in basis points (10000 = 100 %).

## Checked figures and rules

* Art. 1: the CEF covers the MFF 2021-2027.
* Art. 3(2): the five specific objectives and their sectors.
* Art. 4(1): EUR 33 710 000 000 in current prices; 60 % climate contribution.
* Art. 4(2): transport EUR 25 807 000 000 (EUR 12 830 000 000 Heading 1, EUR 11 286 000 000
  transferred from the Cohesion Fund, EUR 1 691 000 000 Heading 5 for military mobility),
  energy EUR 5 838 000 000 (15 % for cross-border renewable projects, raised up to 20 % once
  15 % is reached, subject to market uptake), digital EUR 2 065 000 000. Both splits add up
  exactly (`split_sum`, `transport_split_sum`).
* Art. 4(3): no departure from the Cohesion Fund amount.
* Art. 4(4): technical and administrative assistance up to 1 % (EUR 337 100 000).
* Art. 4(8): 30 % of the Cohesion Fund amount on a competitive basis; national allocations for
  70 % until 31 December 2023; from 1 January 2024 uncommitted resources open to all Cohesion
  Member States.
* Art. 4(9): 70 % of 70 % (49 %) guaranteed until 31 December 2024 for Member States with GNI per
  capita (PPS, 2015-2017) below 60 % of the EU-27 average.
* Art. 4(10): until 31 December 2025, at most 170 % of a Member State's share of the transfer.
* Art. 4(12): the Cohesion Fund amount does not finance cross-sectoral work programmes or
  blending operations.
* Art. 4(14): digital transfers from shared management up to 100 % of eligible cost.
* Art. 5: third countries associated to the CEF; the five conditions of a specific agreement
  (Art. 5(1)(d)(i) to (v), including reciprocity); Art. 5(2) indispensability.
* Art. 6(2): grants, procurement, blending; the transport blending contribution is at most 10 %
  of Art. 4(2)(a)(i) and only for the actions of Art. 9(2)(b).
* Art. 7 and Annex Part IV: cross-border renewable energy projects: the three general criteria
  (Part IV point 2), the seven cost-benefit items (point 3), the works conditions (Art. 7(4)),
  the cap on the works grant (Art. 7(5)(b) and (c)), the use of unused funds (Art. 7(7)), the
  selection group (point 4(b)), yearly calls and two-year review (point 4(a), (c) and (g)),
  withdrawal (point 4(j)); delegated acts due by 31 December 2021 (Art. 7(2)).
* Art. 8(2): the two criteria of a digital connectivity PCI.
* Art. 9: the closed lists of eligible actions per sector; Art. 9(2)(c) and Art. 12(1)(e):
  dual-use actions only from the military mobility envelope.
* Art. 10: synergy actions; synergetic elements at most 20 % of total eligible cost.
* Art. 11: eligible entities, natural persons excluded, the digital security restriction of
  Art. 11(4), non-associated third countries when indispensable (Art. 11(5)), submission by or
  with the agreement of the Member States (Art. 11(6)).
* Art. 12(1): dual-use eligibility; cost eligible only up to the dual-use level; military-only
  infrastructure excluded.
* Art. 14(1): the twelve award criteria (a) to (l), and the sector-specific additions of
  Art. 14(4) to (6).
* Art. 15: co-financing rates: studies 50 % (Cohesion Fund 85 %); transport works 30 %, 50 % for
  the six categories of Art. 15(2)(a), military mobility 50 % or 85 % with an Art. 4(13)
  transfer and 10 points more under Art. 15(2)(ba), Cohesion Fund 85 %, the EUR 1 559 800 000
  railway earmark 85 %, the cross-border integration condition and the 5 % joint-venture
  increase of Art. 15(2)(e); energy 50 % or 75 %; digital 30 %, 50 %, 75 % and 100 % for local
  wireless low value grants; synergy actions (Art. 15(5)); outermost regions 70 % (Art. 15(6));
  pre-financing of at least 20 % under Art. 15(2)(ba)(ii).
* Art. 16: expenditure in Member States, land only for Cohesion Fund transport money, no VAT.
* Art. 18(1)(a) and (b): late start, one year for studies and two years for works.
* Art. 19: cumulative funding and the Seal of Excellence (reusing `CERV`).
* Art. 20(2) and (4): first multiannual work programmes by 15 October 2021; interconnection
  targets 10 % (2020) and 15 % (2030).
* Art. 23(2) and (3): evaluation deadlines.
* Art. 26(2) and (6): delegation until 31 December 2028; objection period of two months,
  extendable by two.
* Art. 29: repeal of Regulations 1316/2013 and 283/2014; actions under 1316/2013 continue under it.
* Art. 30: entry into force on publication, 14 July 2021; application from 1 January 2021.
* Annex Part II: indicative distribution 60/40 of Art. 4(2)(a)(i), 85/15 of Art. 4(2)(a)(ii),
  85/15 core and comprehensive network, and the EUR 1 559 800 000 railway earmark.

## Assumptions

1. Art. 15(2)(e), first sentence: a cross-border link that does not show a high degree of
   integration loses the increased rates of points (a), (c) and (d) and falls back to the 30 %
   base rate of point (a), even under the Cohesion Fund amount. The lenient reading (the 85 % of
   point (c) is not an "increase") is `cohesionRateLenient`; the readings differ
   (`cohesion_readings_differ`).
2. Art. 15(2)(e), second sentence, and Art. 15(5): "increased by 5 %" and "by 10 %" are
   percentage points (Art. 15(2)(ba)(i) says "10 percentage points" in the same Article). The
   joint-venture increase applies only to integrated cross-border links under points (a), (c)
   and (d). The relative reading for synergy actions is `synergyRateRelative`
   (`synergy_readings_differ`).
3. Art. 15(2)(ba)(i): (ba) presupposes a transfer under Art. 4(13), so "the co-financing rate
   referred to in point (b)" is the increased 85 %, giving 95 %. The other reading (50 % plus
   10 points, 60 %) is `militaryRateAlt` (`military_readings_differ`).
4. Art. 15(6): the 70 % "specific maximum" for works in outermost regions applies where it is more
   favourable; it does not lower a higher rate (the 85 % of the Cohesion Fund amount or the
   100 % of local wireless). The literal replacing reading is `outermostLiteral`
   (`outermost_readings_differ`).
5. Art. 15(1): studies under the military mobility envelope follow the 50 % study rate.
6. Art. 7(5)(c) and Art. 15(3)(b): cross-border renewable projects are not projects of common
   interest under Regulation 347/2013, so their works rate is 50 %.
7. Art. 4(10): "170 % of the share" compares the amount allocated to a Member State with the
   amount that Member State transferred (its share of the total transfer).
8. Arts. 18(1) and 26(6): periods are computed under Regulation 1182/71 (Art. 3), with the
   public holidays supplied by the caller. Art. 23(2) and (3): the evaluation deadlines are the
   last day of the four-year period under Art. 3(2)(c) of Regulation 1182/71, without the
   Art. 3(4) extension (they bind the Commission, not a party); the start of implementation is
   taken to be 1 January 2021 (the date of application), unless supplied.
9. Art. 4(2)(b): whether the 15 % threshold has been reached, and market uptake, are inputs; the
   Commission may raise the threshold "up to" 20 %, so 20 % is a ceiling.
10. Art. 11(4), second sentence: under the security restriction, entities in associated third
    countries, overseas countries and territories and non-associated third countries, and
    international organisations, are excluded; bodies created under Union law are treated as
    deemed established in the Member States.
11. Art. 12(1)(e) and Art. 15(2)(b) and (ba): resources transferred under Art. 4(13) to finance
    dual-use actions are treated as part of the military mobility envelope of Art. 4(2)(a)(iii);
    the input `transfer413` records them.
12. Qualitative conditions (decarbonisation contribution, Union added value, indispensability,
    market uptake, high degree of integration, proportionality of Art. 7(5)(a)) are Boolean
    inputs.

Not modelled: definitions (Art. 2), Art. 4(5) to (7), (11) and (13) (instalments, eligibility of
costs from 1 January 2021, implementation of the transfer, support to Cohesion Member States,
transfers from shared management, except as the input of Art. 15(2)(b)), forms of implementation
beyond blending (Art. 6(1), (3), (4)), Art. 12(2) and (3) (implementing act, transfer of
uncommitted military mobility money), Art. 29(3) and (5) (transition assistance, CEF Debt
Instrument guarantee), the digital PCI priorities of Art. 8(4) beyond their listing in Art. 14(6), grants under the
Financial Regulation (Art. 13), combination with other financing (Art. 17), the review ground of
Art. 18(1)(c) and the procedure of Art. 18(2) to (4), granting decisions (Art. 21), monitoring
(Art. 22), committee and delegated powers (Arts. 24 and 25), communication (Art. 27), OLAF
access (Art. 28), the indicators (Annex Part I), the transport corridors and link lists (Annex
Part III) and the digital project lists (Annex Part V).
-/

namespace EuLaw.Programmes.CEF

open EuLaw.Time

/-! ## Dates (Arts. 1, 29 and 30) -/

/-- Art. 30: the Regulation was published in OJ L 249 of 14 July 2021. -/
def published : Date := ⟨2021, 7, 14⟩

/-- Art. 30, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 30, second paragraph: the Regulation applies from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 4(1): the last day of the period 2021-2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 1 and 4(1): whether a date falls within the programme period. -/
def inPeriod (d : Date) : Bool :=
  decide (applicationDate.toDays ≤ d.toDays) && decide (d.toDays ≤ periodEnd.toDays)

/-- Art. 30: entry into force on 14 July 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 7, 14⟩ := by decide

/-- Art. 30: the Regulation applies retroactively, before its entry into force. -/
theorem applies_before_in_force : applicationDate.toDays < entryIntoForce.toDays := by decide

/-- Art. 29(1): the acts repealed by the Regulation. -/
inductive RepealedAct where
  /-- Regulation (EU) No 1316/2013 (CEF 2014-2020). -/
  | reg1316_2013
  /-- Regulation (EU) No 283/2014 (telecommunications networks guidelines). -/
  | reg283_2014
  deriving DecidableEq, Repr

/-- Art. 29(1): the list of repealed acts. -/
def repealed : List RepealedAct := [.reg1316_2013, .reg283_2014]

/-- Art. 29(2): which Regulation governs an action. Actions initiated under Regulation 1316/2013
    continue to be governed by it until their closure. -/
def governedBy1316 (initiatedUnder1316 : Bool) : Bool := initiatedUnder1316

/-- Art. 29(4): appropriations may be entered beyond 2027 to manage actions not completed by
    31 December 2027. -/
def appropriationsBeyond2027Allowed (actionCompleted : Date) : Bool :=
  decide (periodEnd.toDays < actionCompleted.toDays)

/-! ## Sectors and specific objectives (Art. 3) -/

/-- Art. 3(1): the three sectors of the CEF. -/
inductive Sector where
  | transport
  | energy
  | digital
  deriving DecidableEq, Repr

/-- Art. 3(2): the specific objectives. -/
inductive Objective where
  /-- Art. 3(2)(a)(i): transport projects of common interest. -/
  | transportNetworks
  /-- Art. 3(2)(a)(ii): dual civilian and military use of the TEN-T. -/
  | militaryMobility
  /-- Art. 3(2)(b)(i): energy projects of common interest. -/
  | energyNetworks
  /-- Art. 3(2)(b)(ii): cross-border cooperation in energy, including renewable energy. -/
  | crossBorderEnergy
  /-- Art. 3(2)(c): digital connectivity and digital capacities (as amended by 2025/2653). -/
  | digital
  deriving DecidableEq, Repr

/-- Art. 3(2): the sector of each specific objective. -/
def Objective.sector : Objective → Sector
  | .transportNetworks | .militaryMobility => .transport
  | .energyNetworks | .crossBorderEnergy => .energy
  | .digital => .digital

/-! ## Budget (Art. 4 and Annex Part II) -/

/-- Helper for Art. 4: an amount in euro, as euro cents. -/
def eur (n : Nat) : Nat := n * 100

/-- Helper for Art. 4: `bp` basis points of `x`, rounded down. -/
def share (x bp : Nat) : Nat := x * bp / 10000

/-- Art. 4(1): the financial envelope 2021-2027, EUR 33 710 000 000 in current prices. -/
def envelope : Nat := eur 33710000000

/-- Art. 4(2)(a): the parts of the transport amount. -/
inductive TransportSource where
  /-- Art. 4(2)(a)(i): MFF Heading 1(2), European Strategic Investment. -/
  | heading1
  /-- Art. 4(2)(a)(ii): transferred from the Cohesion Fund. -/
  | cohesionFund
  /-- Art. 4(2)(a)(iii): MFF Heading 5(13), for military mobility (Art. 3(2)(a)(ii)). -/
  | heading5
  deriving DecidableEq, Repr

/-- Art. 4(2)(a)(i) to (iii): the amount of each transport part. -/
def transportAmount : TransportSource → Nat
  | .heading1 => eur 12830000000
  | .cohesionFund => eur 11286000000
  | .heading5 => eur 1691000000

/-- Art. 4(2): the amount of each sector. -/
def sectorAmount : Sector → Nat
  | .transport => eur 25807000000
  | .energy => eur 5838000000
  | .digital => eur 2065000000

/-- Art. 4(2): the sector amounts add up to the envelope of Art. 4(1). -/
theorem split_sum :
    sectorAmount .transport + sectorAmount .energy + sectorAmount .digital = envelope := by
  decide

/-- Art. 4(2)(a): the three transport parts add up to the transport amount. -/
theorem transport_split_sum :
    transportAmount .heading1 + transportAmount .cohesionFund + transportAmount .heading5 =
      sectorAmount .transport := by decide

/-- Art. 4(1), second subparagraph: 60 % of the envelope contributes to climate objectives. -/
def climateTarget : Nat := share envelope 6000

/-- Art. 4(1): the climate contribution is EUR 20 226 000 000. -/
theorem climateTarget_eq : climateTarget = eur 20226000000 := by decide

/-- Art. 4(2)(b): the share of the energy amount for cross-border renewable energy projects:
    15 %, raised by the Commission up to 20 % once 15 % is reached (subject to market uptake). -/
def renewableShareBp (thresholdReached : Bool) : Nat := if thresholdReached then 2000 else 1500

/-- Art. 4(2)(b) and Art. 7(7): the reference amount for cross-border renewable projects. -/
def renewableReference (thresholdReached : Bool) : Nat :=
  share (sectorAmount .energy) (renewableShareBp thresholdReached)

/-- Art. 4(2)(b): 15 % of the energy amount is EUR 875 700 000 and 20 % is EUR 1 167 600 000. -/
theorem renewableReference_values :
    renewableReference false = eur 875700000 ∧ renewableReference true = eur 1167600000 := by
  decide

/-- Art. 4(3): the Commission may not depart from the Cohesion Fund amount; a proposed amount for
    Art. 4(2)(a)(ii) is acceptable only if it is that amount. -/
def cohesionAmountKept (proposed : Nat) : Bool := proposed == transportAmount .cohesionFund

/-- Art. 4(4): technical and administrative assistance is capped at 1 % of the envelope. -/
def technicalAssistanceCap : Nat := share envelope 100

/-- Art. 4(4): the cap is EUR 337 100 000. -/
theorem technicalAssistanceCap_eq : technicalAssistanceCap = eur 337100000 := by decide

/-- Art. 4(4): whether an amount of technical assistance is within the cap. -/
def technicalAssistanceOk (x : Nat) : Bool := 100 * x ≤ envelope

/-- Art. 4(8): 30 % of the Cohesion Fund amount is open immediately on a competitive basis to all
    Cohesion Member States. -/
def cohesionCompetitive : Nat := share (transportAmount .cohesionFund) 3000

/-- Art. 4(8): the competitive part is EUR 3 385 800 000. -/
theorem cohesionCompetitive_eq : cohesionCompetitive = eur 3385800000 := by decide

/-- Art. 4(8): the last day on which national Cohesion Fund allocations bind the selection for
    70 % of the transfer (31 December 2023). -/
def nationalAllocationsEnd : Date := ⟨2023, 12, 31⟩

/-- Art. 4(8): the day from which uncommitted transferred resources are open to all Cohesion
    Member States (1 January 2024). -/
def openToAllFrom : Date := ⟨2024, 1, 1⟩

/-- Art. 4(8): whether national allocations bind on a day. -/
def nationalPhase (d : Date) : Bool := decide (d.toDays ≤ nationalAllocationsEnd.toDays)

/-- Art. 4(8): whether uncommitted resources are open to all Cohesion Member States on a day. -/
def openPhase (d : Date) : Bool := decide (openToAllFrom.toDays ≤ d.toDays)

/-- Art. 4(8): the two phases are consecutive and exclusive: every day is in exactly one. -/
theorem phases_exclusive (d : Date) : nationalPhase d = !openPhase d := by
  have h : openToAllFrom.toDays = nationalAllocationsEnd.toDays + 1 := by decide
  unfold nationalPhase openPhase
  by_cases h1 : d.toDays ≤ nationalAllocationsEnd.toDays
  · have h2 : ¬ openToAllFrom.toDays ≤ d.toDays := by omega
    simp [h1, h2]
  · have h2 : openToAllFrom.toDays ≤ d.toDays := by omega
    simp [h1, h2]

/-- Art. 4(9): the last day of the guarantee for low-income Member States (31 December 2024). -/
def guaranteeEnd : Date := ⟨2024, 12, 31⟩

/-- Art. 4(9): 70 % of 70 %, that is 49 %, of the amount transferred by a Member State whose GNI
    per capita in PPS (2015-2017) is below 60 % of the EU-27 average is guaranteed until
    31 December 2024. -/
def guaranteed (lowGni : Bool) (d : Date) (transferred : Nat) : Nat :=
  if lowGni && decide (d.toDays ≤ guaranteeEnd.toDays) then share (share transferred 7000) 7000
  else 0

/-- Art. 4(9): 70 % of 70 % is 49 %. -/
theorem seventy_of_seventy : 7000 * 7000 = 4900 * 10000 := by decide

/-- Art. 4(9): nothing is guaranteed after 31 December 2024. -/
theorem guaranteed_after (lowGni : Bool) (d : Date) (x : Nat)
    (h : guaranteeEnd.toDays < d.toDays) : guaranteed lowGni d x = 0 := by
  have h' : ¬ d.toDays ≤ guaranteeEnd.toDays := by omega
  simp [guaranteed, h']

/-- Art. 4(10): the last day of the 170 % cap (31 December 2025). -/
def capEnd : Date := ⟨2025, 12, 31⟩

/-- Art. 4(10): until 31 December 2025 the amount allocated from the Cohesion Fund transfer to
    actions in a Cohesion Member State may not exceed 170 % of that Member State's share of the
    transfer (Assumption 7). -/
def withinCohesionCap (d : Date) (memberStateShare allocated : Nat) : Bool :=
  !decide (d.toDays ≤ capEnd.toDays) || decide (100 * allocated ≤ 170 * memberStateShare)

/-- Art. 4(10): from 1 January 2026 the cap no longer applies. -/
theorem cap_lapses (d : Date) (s a : Nat) (h : capEnd.toDays < d.toDays) :
    withinCohesionCap d s a = true := by
  have h' : ¬ d.toDays ≤ capEnd.toDays := by omega
  simp [withinCohesionCap, h']

/-- Art. 4(12): the uses excluded for the Cohesion Fund amount. -/
inductive CohesionUse where
  | transportAction
  | crossSectoralWorkProgramme
  | blendingOperation
  deriving DecidableEq, Repr

/-- Art. 4(12): the Cohesion Fund amount does not finance cross-sectoral work programmes or
    blending operations. -/
def cohesionUseAllowed : CohesionUse → Bool
  | .transportAction => true
  | .crossSectoralWorkProgramme | .blendingOperation => false

/-- Art. 4(14): digital resources transferred from shared management may cover up to 100 % of
    the total eligible cost of Art. 9(4) actions. -/
def digitalTransferCeilingBp : Nat := 10000

/-- Annex Part II: the EUR 1 559 800 000 of Art. 4(2)(a)(i) allocated in priority to missing
    major cross-border railway links between Cohesion Member States (EUR 1 384 000 000 in 2018
    prices). -/
def railLinksEarmark : Nat := eur 1559800000

/-- Annex Part II: the indicative distribution of each transport part between the actions of
    Art. 9(2)(a) (networks) and Art. 9(2)(b) (smart and sustainable mobility), in basis points.
    The military mobility part is not distributed by Part II. -/
def partIINetworksBp : TransportSource → Option Nat
  | .heading1 => some 6000
  | .cohesionFund => some 8500
  | .heading5 => none

/-- Annex Part II, last paragraph: of the Art. 9(2)(a) resources, 85 % to the core network and
    15 % to the comprehensive network. -/
def coreNetworkBp : Nat := 8500

/-- Annex Part II: the railway earmark fits in the 60 % of Art. 4(2)(a)(i) for Art. 9(2)(a). -/
theorem railLinks_within_networks :
    10000 * railLinksEarmark ≤ 6000 * transportAmount .heading1 := by decide

/-! ## Third countries (Art. 5) -/

/-- Art. 5(1)(d)(i) to (v): the content of a specific agreement with another third country.
    Unlike CERV, the CEF adds reciprocity (point (v)). -/
structure Agreement where
  /-- (i) fair balance of contributions and benefits. -/
  fairBalance : Bool
  /-- (ii) conditions of participation, including financial contributions. -/
  conditions : Bool
  /-- (iii) no decision-making power for the third country. -/
  noDecisionPower : Bool
  /-- (iv) sound financial management and protection of the Union's financial interests. -/
  protectsFinancialInterests : Bool
  /-- (v) reciprocity in accessing similar programmes in the third country. -/
  reciprocity : Bool
  deriving Repr

/-- Art. 5(1)(d): all five conditions. -/
def Agreement.valid (a : Agreement) : Bool :=
  a.fairBalance && a.conditions && a.noDecisionPower && a.protectsFinancialInterests &&
    a.reciprocity

/-- Art. 5(1): a third country and the state of its participation arrangements (kinds reused
    from `CERV`, whose Art. 8 lists the same four categories). -/
structure Country where
  kind : EuLaw.Programmes.CERV.CountryKind
  /-- Art. 5(1)(a) to (c): EEA Agreement, or framework agreement, Association Council decision
      or similar agreement with specific conditions, in force. -/
  arrangementInForce : Bool
  /-- Art. 5(1)(d): the specific agreement, if any. -/
  agreement : Option Agreement
  deriving Repr

/-- Art. 5(1): whether a third country is associated to the CEF. -/
def associated (c : Country) : Bool :=
  match c.kind with
  | .memberState => false
  | .eeaEfta | .candidate | .neighbourhood => c.arrangementInForce
  | .other => match c.agreement with
    | some a => a.valid
    | none => false

/-- Art. 5(1)(d)(v): without reciprocity another third country is never associated. -/
theorem no_reciprocity_no_association (c : Country) (a : Agreement) (hk : c.kind = .other)
    (ha : c.agreement = some a) (hr : a.reciprocity = false) : associated c = false := by
  simp [associated, hk, ha, Agreement.valid, hr]

/-- Art. 5(2): an associated third country or its entities receive financial assistance only
    where indispensable to a project of common interest or an Art. 7(1) project, and under the
    conditions of the work programmes. -/
def thirdCountryAssistance (indispensable underWorkProgramme : Bool) : Bool :=
  indispensable && underWorkProgramme

/-! ## Forms of funding (Art. 6) -/

/-- Art. 6(2): the cap on the Union contribution to blending operations in transport, 10 % of
    Art. 4(2)(a)(i). -/
def transportBlendingCap : Nat := share (transportAmount .heading1) 1000

/-- Art. 6(2): the transport blending cap is EUR 1 283 000 000. -/
theorem transportBlendingCap_eq : transportBlendingCap = eur 1283000000 := by decide

/-! ## Eligible actions (Arts. 9 and 12) -/

/-- Art. 9(2): eligible transport actions. -/
inductive TransportAction where
  /-- Art. 9(2)(a)(i): core network, cross-border and missing links, nodes and ports. -/
  | coreNetwork
  /-- Art. 9(2)(a)(ii): cross-border links and ports of the comprehensive network. -/
  | comprehensiveCrossBorder
  /-- Art. 9(2)(a)(iii): re-establishing abandoned regional cross-border rail connections. -/
  | regionalRailReconnection
  /-- Art. 9(2)(a)(iv): comprehensive network in outermost regions. -/
  | outermostComprehensive
  /-- Art. 9(2)(a)(v): connections with neighbouring countries. -/
  | neighbouringCountries
  /-- Art. 9(2)(b)(i): motorways of the sea. -/
  | motorwaysOfTheSea
  /-- Art. 9(2)(b)(ii): telematic applications (ERTMS, RIS, ITS, VTMIS, SESAR). -/
  | telematics
  /-- Art. 9(2)(b)(iii): sustainable freight services and rail freight noise. -/
  | freightServices
  /-- Art. 9(2)(b)(iv): new technologies, innovation and alternative fuels infrastructure. -/
  | newTechnologies
  /-- Art. 9(2)(b)(v): barriers to interoperability. -/
  | interoperability
  /-- Art. 9(2)(b)(vi): interoperability in urban nodes. -/
  | urbanNodes
  /-- Art. 9(2)(b)(vii): safe and secure infrastructure, including road safety. -/
  | safety
  /-- Art. 9(2)(b)(viii): resilience to climate change, disasters and cyber threats. -/
  | resilience
  /-- Art. 9(2)(b)(ix): accessibility, including for persons with reduced mobility. -/
  | accessibility
  /-- Art. 9(2)(b)(x): security, civil protection and external border checks. -/
  | securityAndBorders
  /-- Art. 9(2)(c): dual-use adaptation of the TEN-T (Art. 12). -/
  | dualUse
  deriving DecidableEq, Repr

/-- Art. 9(2): the point (a), (b) or (c) of each transport action. -/
def TransportAction.point : TransportAction → Char
  | .coreNetwork | .comprehensiveCrossBorder | .regionalRailReconnection
  | .outermostComprehensive | .neighbouringCountries => 'a'
  | .dualUse => 'c'
  | _ => 'b'

/-- Art. 9(3): eligible energy actions. -/
inductive EnergyAction where
  /-- Art. 9(3)(a): projects of common interest (Art. 14 of Regulation 347/2013). -/
  | pci
  /-- Art. 9(3)(b): cross-border renewable energy projects, subject to Art. 7. -/
  | crossBorderRenewable
  deriving DecidableEq, Repr

/-- Art. 9(4): eligible digital actions. -/
inductive DigitalAction where
  /-- Art. 9(4)(a): very high capacity networks for socioeconomic drivers. -/
  | vhcn
  /-- Art. 9(4)(b): free local wireless connectivity in local communities. -/
  | localWireless
  /-- Art. 9(4)(c): uninterrupted 5G coverage of major transport paths. -/
  | corridors5G
  /-- Art. 9(4)(d): backbone networks, including submarine cables (as amended by 2025/2653). -/
  | backbone
  /-- Art. 9(4)(e): digital connectivity for transport or energy projects and platforms. -/
  | transportEnergyDigital
  /-- Art. 9(4)(f): cloud, AI, AI factories and AI Gigafactories (added by 2025/2653). -/
  | digitalCapacities
  deriving DecidableEq, Repr

/-- Art. 9: an eligible action, in one of the three closed lists. -/
inductive EligibleAction where
  | transport (a : TransportAction)
  | energy (a : EnergyAction)
  | digital (a : DigitalAction)
  deriving DecidableEq, Repr

/-- Art. 9(2) to (4): the sector of an eligible action. -/
def EligibleAction.sector : EligibleAction → Sector
  | .transport _ => .transport
  | .energy _ => .energy
  | .digital _ => .digital

/-- Art. 4(2) and Art. 15: the envelope from which an action is financed. -/
inductive Envelope where
  /-- Art. 4(2)(a)(i). -/
  | transportGeneral
  /-- Art. 4(2)(a)(ii). -/
  | transportCohesion
  /-- Art. 4(2)(a)(iii). -/
  | militaryMobility
  /-- Art. 4(2)(b). -/
  | energy
  /-- Art. 4(2)(c). -/
  | digital
  deriving DecidableEq, Repr

/-- Art. 4(2): the sector of an envelope. -/
def Envelope.sector : Envelope → Sector
  | .transportGeneral | .transportCohesion | .militaryMobility => .transport
  | .energy => .energy
  | .digital => .digital

/-- Arts. 4(2), 9(2)(c) and 12(1)(e): whether an envelope may finance an action. Dual-use actions
    are financed only from the military mobility envelope, and that envelope only finances them;
    otherwise the sectors must match. -/
def envelopeFits (e : Envelope) (a : EligibleAction) : Bool :=
  match e, a with
  | .militaryMobility, .transport .dualUse => true
  | .militaryMobility, _ => false
  | _, .transport .dualUse => false
  | e, a => e.sector == a.sector

/-- Art. 12(1)(e): a dual-use action is never financed from another envelope. -/
theorem dualUse_only_military (e : Envelope) (h : envelopeFits e (.transport .dualUse) = true) :
    e = .militaryMobility := by
  cases e <;> simp_all [envelopeFits]

/-- Art. 6(2), last sentence: in transport, blending operations may be used only for the actions
    of Art. 9(2)(b); Art. 4(12): never with the Cohesion Fund amount. -/
def blendingAllowed (e : Envelope) (a : EligibleAction) : Bool :=
  match a with
  | .transport t => e != .transportCohesion && t.point == 'b'
  | _ => e != .transportCohesion

/-- Art. 9(1): a study is eligible only if it relates to a project eligible under the CEF, and an
    action only if it contributes to the objectives of Art. 3. -/
def actionEligible (contributesToObjectives : Bool) (isStudy relatesToEligibleProject : Bool) :
    Bool :=
  contributesToObjectives && (!isStudy || relatesToEligibleProject)

/-- Art. 12(1): a proposal for a dual-use action. -/
structure DualUseProposal where
  /-- Art. 12(1)(a): submitted by one or more Member States. -/
  byMemberStates : Bool
  /-- Art. 12(1)(a): submitted by a legal entity established in a Member State. -/
  byEntityInMemberState : Bool
  /-- Art. 12(1)(a): agreement of the Member States concerned. -/
  memberStateAgreement : Bool
  /-- Art. 12(1)(b): sections or nodes in the Military Requirements (20 November 2018) or a
      later list, or the indicative priority list of the Military Mobility Action Plan. -/
  onMilitaryList : Bool
  /-- Art. 12(1)(d): infrastructure used only for military purposes. -/
  militaryOnly : Bool
  /-- Total cost of the action. -/
  cost : Nat
  /-- Art. 12(1)(d): cost of the level of requirements necessary for dual use. -/
  dualUseLevelCost : Nat
  deriving Repr

/-- Art. 12(1)(a), (b) and (d): eligibility of a dual-use action. -/
def DualUseProposal.eligible (p : DualUseProposal) : Bool :=
  (p.byMemberStates || (p.byEntityInMemberState && p.memberStateAgreement)) &&
    p.onMilitaryList && !p.militaryOnly

/-- Art. 12(1)(d): the cost is eligible only up to the level necessary for dual use. -/
def DualUseProposal.eligibleCost (p : DualUseProposal) : Nat :=
  if p.eligible then min p.cost p.dualUseLevelCost else 0

/-- Art. 12(1)(d): the eligible cost never exceeds the dual-use level nor the cost. -/
theorem dualUse_cost_bound (p : DualUseProposal) :
    p.eligibleCost ≤ p.dualUseLevelCost ∧ p.eligibleCost ≤ p.cost := by
  unfold DualUseProposal.eligibleCost
  split <;> omega

/-- Art. 12(1)(d): infrastructure used only for military purposes is never eligible. -/
theorem militaryOnly_excluded (p : DualUseProposal) (h : p.militaryOnly = true) :
    p.eligible = false := by
  simp [DualUseProposal.eligible, h]

/-! ## Synergies (Art. 10) -/

/-- Art. 10(1): an action contributing to objectives of at least two sectors is a synergy
    action. -/
def isSynergyAction (sectors : List Sector) : Bool := sectors.eraseDups.length ≥ 2

/-- Art. 10(2): synergetic elements of another sector within a sector action. -/
structure SynergeticElements where
  /-- Cost of the synergetic elements. -/
  cost : Nat
  /-- Total eligible costs of the action. -/
  totalEligible : Nat
  /-- Art. 10(2)(b): they relate to the transport, energy or digital sector. -/
  relateToSector : Bool
  /-- Art. 10(2)(c): they significantly improve socioeconomic, climate or environmental
      benefits. -/
  significantImprovement : Bool
  deriving Repr

/-- Art. 10(2)(a) to (c): all three requirements; (a) caps the cost at 20 % of the total
    eligible costs. -/
def SynergeticElements.ok (s : SynergeticElements) : Bool :=
  decide (5 * s.cost ≤ s.totalEligible) && s.relateToSector && s.significantImprovement

/-- Art. 10(2)(a): admissible synergetic elements are at most a fifth of the eligible cost. -/
theorem synergetic_fifth (s : SynergeticElements) (h : s.ok = true) :
    5 * s.cost ≤ s.totalEligible := by
  simp only [SynergeticElements.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-! ## Eligible entities (Art. 11) -/

/-- Art. 11(2) to (5): kinds of applicant. -/
inductive EntityKind where
  /-- Art. 11(2)(a)(i): legal entity established in a Member State, including joint ventures. -/
  | memberStateEntity
  /-- Art. 11(2)(a)(ii): legal entity established in a third country associated to the CEF. -/
  | associatedThirdCountry
  /-- Art. 11(2)(a)(iii): legal entity established in an overseas country or territory. -/
  | overseasCountryTerritory
  /-- Art. 11(2)(b): legal entity created under Union law. -/
  | unionBody
  /-- Art. 11(2)(b): international organisation, if the work programme so provides. -/
  | internationalOrganisation
  /-- Art. 11(5): legal entity established in a non-associated third country. -/
  | nonAssociatedThirdCountry
  /-- Art. 11(3): natural person. -/
  | naturalPerson
  deriving DecidableEq, Repr

/-- Art. 11: an applicant. -/
structure Entity where
  kind : EntityKind
  /-- Art. 11(4): directly or indirectly controlled by third countries, their nationals or
      entities established there. -/
  thirdCountryControlled : Bool
  deriving Repr

/-- Art. 11(2)(b) and (4): the options a work programme may set. -/
structure WorkProgrammeRules where
  /-- Art. 11(2)(b): international organisations admitted. -/
  admitsInternationalOrganisations : Bool
  /-- Art. 11(4): restriction for duly justified security reasons (digital only). -/
  securityRestriction : Bool
  deriving Repr

/-- Art. 11(2) to (5): whether an entity is eligible in a sector under a work programme.
    `indispensable` is the condition of Art. 11(5). Under the security restriction of Art. 11(4)
    only entities established, or deemed established, in Member States and not controlled from
    third countries remain (Assumption 10). -/
def entityEligible (e : Entity) (s : Sector) (wp : WorkProgrammeRules) (indispensable : Bool) :
    Bool :=
  let restricted := match s with
    | .digital => wp.securityRestriction
    | _ => false
  match e.kind with
  | .naturalPerson => false
  | .memberStateEntity => !(restricted && e.thirdCountryControlled)
  | .associatedThirdCountry | .overseasCountryTerritory => !restricted
  | .unionBody => true
  | .internationalOrganisation => wp.admitsInternationalOrganisations && !restricted
  | .nonAssociatedThirdCountry => indispensable && !restricted

/-- Art. 11(3): natural persons are never eligible. -/
theorem naturalPerson_ineligible (b : Bool) (s : Sector) (wp : WorkProgrammeRules) (i : Bool) :
    entityEligible ⟨.naturalPerson, b⟩ s wp i = false := rfl

/-- Art. 11(4): the security restriction affects only the digital sector. -/
theorem restriction_digital_only (e : Entity) (s : Sector) (hs : s ≠ .digital) (i : Bool) :
    entityEligible e s ⟨true, true⟩ i = entityEligible e s ⟨true, false⟩ i := by
  cases s <;> simp_all [entityEligible]

/-- Art. 11(6): whether a proposal is validly submitted: by Member States, or by others with the
    agreement of the Member States concerned, or without it where the Member State so decided
    for the work programme or category of application. -/
def submissionOk (byMemberStates memberStateAgreed agreementWaived : Bool) : Bool :=
  byMemberStates || memberStateAgreed || agreementWaived

/-! ## Cross-border renewable energy projects (Art. 7 and Annex Part IV) -/

/-- Annex Part IV, point 2: a candidate cross-border renewable energy project. -/
structure RenewableProject where
  /-- Point 2(a): included in a cooperation agreement or arrangement under Arts. 8, 9, 11 or 13
      of Directive 2018/2001. -/
  inCooperationArrangement : Bool
  /-- Point 2(b): cost savings in renewable deployment or benefits for system integration,
      security of supply or innovation, compared with a single Member State project. -/
  savingsOrBenefits : Bool
  /-- Point 2(c): overall benefits of cooperation, per the cost-benefit analysis (cents). -/
  benefits : Nat
  /-- Point 2(c): overall costs of cooperation (cents). -/
  costs : Nat
  deriving Repr

/-- Annex Part IV, point 2: all three general criteria; the benefits must outweigh the costs. -/
def RenewableProject.qualifies (p : RenewableProject) : Bool :=
  p.inCooperationArrangement && p.savingsOrBenefits && decide (p.costs < p.benefits)

/-- Annex Part IV, point 3: the items of the cost-benefit analysis. -/
inductive CbaItem where
  | generationCosts
  | systemIntegrationCosts
  | supportCosts
  | greenhouseGasEmissions
  | securityOfSupply
  | localPollution
  | innovation
  deriving DecidableEq, Repr

/-- Annex Part IV, point 3: the seven items, (a) to (g). -/
def cbaItems : List CbaItem :=
  [.generationCosts, .systemIntegrationCosts, .supportCosts, .greenhouseGasEmissions,
    .securityOfSupply, .localPollution, .innovation]

/-- Annex Part IV, point 3: the list is complete and has seven items. -/
theorem cbaItems_complete (i : CbaItem) : i ∈ cbaItems ∧ cbaItems.length = 7 := by
  cases i <;> decide

/-- Art. 7(4) and (5): an application for a works grant for a cross-border renewable project. -/
structure RenewableWorks where
  project : RenewableProject
  /-- Art. 7(4)(a): project-specific cost-benefit analysis performed transparently and
      completely, taking support scheme revenues into account. -/
  cbaPerformed : Bool
  /-- Art. 7(4)(a): evidence of significant cost savings or benefits. -/
  significantSavingsEvidence : Bool
  /-- Art. 7(4)(b): the project would not materialise, or not be commercially viable, without
      the grant. -/
  needsGrant : Bool
  /-- Art. 7(5)(b): amount required for the project to materialise or become viable (cents). -/
  fundingGap : Nat
  /-- Total eligible cost of the works (cents). -/
  eligibleCost : Nat
  deriving Repr

/-- Art. 7(4): eligibility of a cross-border renewable project for works funding. -/
def RenewableWorks.eligible (w : RenewableWorks) : Bool :=
  w.project.qualifies && w.cbaPerformed && w.significantSavingsEvidence && w.needsGrant

/-- Art. 7(5)(b) and (c) with Art. 15(3)(a): the maximum works grant, the lower of the funding
    gap and 50 % of the eligible cost (Assumption 6). -/
def RenewableWorks.maxGrant (w : RenewableWorks) : Nat :=
  if w.eligible then min w.fundingGap (share w.eligibleCost 5000) else 0

/-- Art. 7(5)(b): the grant never exceeds the amount needed for viability. -/
theorem renewable_grant_le_gap (w : RenewableWorks) : w.maxGrant ≤ w.fundingGap := by
  unfold RenewableWorks.maxGrant
  split <;> omega

/-- Art. 7(4)(b): a project viable without the grant gets no works grant. -/
theorem renewable_viable_no_grant (w : RenewableWorks) (h : w.needsGrant = false) :
    w.maxGrant = 0 := by
  simp [RenewableWorks.maxGrant, RenewableWorks.eligible, h]

/-- Art. 7(2): the deadline for the delegated acts on selection criteria (31 December 2021). -/
def renewableDelegatedDeadline : Date := ⟨2021, 12, 31⟩

/-- Art. 7(7): the uses of the renewable reference amount left unused for lack of market
    uptake. -/
inductive UnusedRenewableUse where
  /-- Energy projects of common interest (Art. 3(2)(b)(i), Art. 9(3)(a)). -/
  | energyPci
  /-- From 2024: co-funding the Union renewable energy financing mechanism. -/
  | financingMechanism
  deriving DecidableEq, Repr

/-- Art. 7(7): the uses available in a year. -/
def unusedRenewableUses (year : Nat) : List UnusedRenewableUse :=
  if year ≥ 2024 then [.energyPci, .financingMechanism] else [.energyPci]

/-- Annex Part IV, point 4(b): the selection group has one representative of each Member State
    and one of the Commission. -/
def selectionGroupSize (memberStates : Nat) : Nat := memberStates + 1

/-- Annex Part IV, point 4(g): the final list is reviewed at least every two years. -/
def listReviewDue (lastReview : Date) : Date := lastReview.addMonths 24

/-- Annex Part IV, point 4(j): a project loses or never gets the status if information that was
    a determining factor was incorrect, or if it does not comply with Union law. -/
def keepsStatus (determiningInfoIncorrect compliesWithUnionLaw : Bool) : Bool :=
  !determiningInfoIncorrect && compliesWithUnionLaw

/-! ## Digital projects of common interest (Art. 8) -/

/-- Art. 8(2)(a) and (b): the two criteria of a digital connectivity project of common
    interest. -/
def digitalPci (contributesToObjective bestSuitedTechnology : Bool) : Bool :=
  contributesToObjective && bestSuitedTechnology

/-! ## Award criteria (Art. 14) -/

/-- Art. 14(1): the only elements the award criteria may take into account. -/
inductive AwardCriterion where
  /-- (a) economic, social, environmental and climate impact. -/
  | impact
  /-- (b) innovation, digitalisation, safety, interoperability and accessibility. -/
  | innovation
  /-- (c) cross-border dimension, network integration, territorial accessibility. -/
  | crossBorder
  /-- (d) Union added value. -/
  | unionAddedValue
  /-- (e) synergies between sectors. -/
  | synergies
  /-- (f) maturity. -/
  | maturity
  /-- (g) maintenance strategy. -/
  | maintenance
  /-- (h) implementation plan. -/
  | implementationPlan
  /-- (i) catalytic effect. -/
  | catalyticEffect
  /-- (j) need to overcome financial obstacles. -/
  | financialObstacles
  /-- (k) dual-use potential for military mobility. -/
  | dualUse
  /-- (l) consistency with energy and climate plans, energy efficiency first. -/
  | energyClimatePlans
  deriving DecidableEq, Repr

/-- Art. 14(1): the twelve criteria, points (a) to (l). -/
def awardCriteria : List AwardCriterion :=
  [.impact, .innovation, .crossBorder, .unionAddedValue, .synergies, .maturity, .maintenance,
    .implementationPlan, .catalyticEffect, .financialObstacles, .dualUse, .energyClimatePlans]

/-- Art. 14(1): the list is complete and has twelve elements. -/
theorem awardCriteria_complete (c : AwardCriterion) :
    c ∈ awardCriteria ∧ awardCriteria.length = 12 := by
  cases c <;> decide

/-- Art. 14(4) to (6): the additional sector-specific matters of the assessment. -/
inductive SectorAssessment where
  /-- Art. 14(4): consistency with corridor work plans, the European Coordinator's opinion,
      and disruption of freight and passenger flows. -/
  | corridorConsistency
  /-- Art. 14(5): the conditions of Art. 7(4). -/
  | renewableConditions
  /-- Art. 14(6): the priorities of Art. 8(4). -/
  | digitalPriorities
  deriving DecidableEq, Repr

/-- Art. 14(4) to (6): the sector-specific matters for an action. -/
def sectorAssessment : EligibleAction → List SectorAssessment
  | .transport _ => [.corridorConsistency]
  | .energy .crossBorderRenewable => [.renewableConditions]
  | .energy .pci => []
  | .digital _ => [.digitalPriorities]

/-! ## Co-financing rates (Art. 15) -/

/-- Art. 15(1) and (2) to (4): study or works. -/
inductive Kind where
  | study
  | works
  deriving DecidableEq, Repr

/-- Art. 15(2)(a)(i) to (vi): the transport works categories that may get 50 %. -/
inductive TransportCategory where
  /-- (i) cross-border links, under the conditions of point (e). -/
  | crossBorderLink
  /-- (ii) telematic applications systems. -/
  | telematics
  /-- (iii) inland waterways or railway interoperability. -/
  | waterwayOrRailInteroperability
  /-- (iv) new technologies and innovation. -/
  | newTechnologies
  /-- (v) improvements in infrastructure for safety. -/
  | safety
  /-- (vi) adaptation for Union external border checks. -/
  | externalBorderChecks
  /-- Any other transport works. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(4): the digital works tiers. -/
inductive DigitalTier where
  /-- First subparagraph: 30 %. -/
  | base
  /-- Second subparagraph (a): strong cross-border dimension, 50 %. -/
  | crossBorder
  /-- Second subparagraph (b): Gigabit connectivity of socioeconomic drivers, 75 %. -/
  | gigabitDrivers
  /-- Third subparagraph: local wireless connectivity via low value grants, 100 %. -/
  | localWirelessLowValue
  deriving DecidableEq, Repr

/-- Art. 15: the facts that determine the maximum co-financing rate of an action. -/
structure Action where
  envelope : Envelope
  kind : Kind
  /-- Art. 15(2)(a): transport works category. -/
  category : TransportCategory := .other
  /-- Art. 15(2)(e): high degree of integration in planning and implementation. -/
  highIntegration : Bool := false
  /-- Art. 15(2)(e): carried out by an integrated management structure (joint venture). -/
  integratedManagement : Bool := false
  /-- Art. 15(2)(d): financed from the EUR 1 559 800 000 railway earmark of Annex Part II. -/
  railEarmark : Bool := false
  /-- Art. 15(2)(b): resources transferred to the CEF under Art. 4(13). -/
  transfer413 : Bool := false
  /-- Art. 15(2)(ba): transfer in the context of the mid-term review, location on an EU Priority
      Military Mobility Corridor, and compliance with Implementing Regulation 2021/1328. -/
  midTermReviewConditions : Bool := false
  /-- Art. 15(3)(b): PCI with high security of supply, solidarity or highly innovative. -/
  energyHighImpact : Bool := false
  /-- Art. 15(4): digital tier. -/
  digitalTier : DigitalTier := .base
  /-- Art. 15(6): works undertaken in an outermost region. -/
  outermost : Bool := false
  deriving Repr

/-- Art. 15(2)(a) and (e): the rate for works under Art. 4(2)(a)(i). -/
def transportGeneralRate (c : TransportCategory) (integrated : Bool) : Nat :=
  match c with
  | .other => 3000
  | .crossBorderLink => if integrated then 5000 else 3000
  | _ => 5000

/-- Art. 15(2)(c), (d) and (e): the 85 % rate, which a cross-border link gets only with a high
    degree of integration (Assumption 1: otherwise the 30 % of point (a)). -/
def cohesionRate (c : TransportCategory) (integrated : Bool) : Nat :=
  if c == .crossBorderLink && !integrated then 3000 else 8500

/-- Art. 15(2)(c): the lenient reading of Assumption 1 (85 % in every case). -/
def cohesionRateLenient (_c : TransportCategory) (_integrated : Bool) : Nat := 8500

/-- Art. 15(2)(b) and (ba): military mobility works, 50 %, 85 % with an Art. 4(13) transfer, and
    10 points above that under point (ba) (Assumption 3). -/
def militaryRate (transfer413 midTerm : Bool) : Nat :=
  if transfer413 && midTerm then 9500 else if transfer413 then 8500 else 5000

/-- Art. 15(2)(ba)(i): the other reading of Assumption 3 (50 % plus 10 points). -/
def militaryRateAlt (transfer413 midTerm : Bool) : Nat :=
  if transfer413 && midTerm then 6000 else if transfer413 then 8500 else 5000

/-- Art. 15(3): energy works, 50 % or 75 %. -/
def energyRate (highImpact : Bool) : Nat := if highImpact then 7500 else 5000

/-- Art. 15(4): digital works by tier. -/
def digitalRate : DigitalTier → Nat
  | .base => 3000
  | .crossBorder => 5000
  | .gigabitDrivers => 7500
  | .localWirelessLowValue => 10000

/-- Art. 15(2)(e), second sentence: 5 points more for an integrated cross-border link carried
    out by an integrated management structure, under points (a), (c) and (d) (Assumption 2). -/
def jointVentureBonus (a : Action) : Nat :=
  if (a.envelope == .transportGeneral || a.envelope == .transportCohesion) &&
      a.category == .crossBorderLink && a.highIntegration && a.integratedManagement then 500
  else 0

/-- Art. 15(2) to (4): the sector rate for works, before Art. 15(6). -/
def sectorWorksRate (a : Action) : Nat :=
  let base := match a.envelope with
    | .transportGeneral =>
      if a.railEarmark then cohesionRate a.category a.highIntegration
      else transportGeneralRate a.category a.highIntegration
    | .transportCohesion => cohesionRate a.category a.highIntegration
    | .militaryMobility => militaryRate a.transfer413 a.midTermReviewConditions
    | .energy => energyRate a.energyHighImpact
    | .digital => digitalRate a.digitalTier
  base + jointVentureBonus a

/-- Art. 15(6): outermost regions get at least 70 % for works (Assumption 4). -/
def outermostAdjust (outermost : Bool) (r : Nat) : Nat := if outermost then max r 7000 else r

/-- Art. 15(6): the literal reading of Assumption 4 (70 % replaces every other rate). -/
def outermostLiteral (outermost : Bool) (r : Nat) : Nat := if outermost then 7000 else r

/-- Art. 15(1): studies, 50 %, or the Cohesion Fund rate of Art. 15(2)(c) for studies financed
    from the Cohesion Fund amount. -/
def studyRate (e : Envelope) : Nat := if e == .transportCohesion then 8500 else 5000

/-- Art. 15: the maximum co-financing rate of an action, in basis points, capped at 100 %. -/
def maxRate (a : Action) : Nat :=
  match a.kind with
  | .study => studyRate a.envelope
  | .works => min 10000 (outermostAdjust a.outermost (sectorWorksRate a))

/-- Art. 15(5): the rate for a synergy action of Art. 10(1): the highest rate of the sectors
    concerned plus 10 points (Assumption 2), capped at 100 %. -/
def synergyRate (rates : List Nat) : Nat := min 10000 (rates.foldr max 0 + 1000)

/-- Art. 15(5): the relative reading of Assumption 2 (the highest rate increased by 10 %). -/
def synergyRateRelative (rates : List Nat) : Nat := min 10000 (rates.foldr max 0 * 11 / 10)

/-- Art. 15: the maximum Union grant for an eligible cost at a rate, rounded down. -/
def maxGrant (eligibleCost rate : Nat) : Nat := share eligibleCost rate

/-- Art. 15(2)(ba)(ii): pre-financing of at least 20 % of the amount allocated. -/
def prefinancingOk (allocated prefinancing : Nat) : Bool := 5 * prefinancing ≥ allocated

/-- Art. 15: no rate exceeds 100 %. -/
theorem maxRate_le_full (a : Action) : maxRate a ≤ 10000 := by
  unfold maxRate studyRate
  split
  · split <;> omega
  · exact Nat.min_le_left _ _

/-- Art. 15(6): works in an outermost region get at least 70 %. -/
theorem outermost_floor (a : Action) (hk : a.kind = .works) (ho : a.outermost = true) :
    7000 ≤ maxRate a := by
  simp only [maxRate, hk, outermostAdjust, ho, ↓reduceIte]
  omega

/-- Helper for Art. 15(2)(a) and (e): integration never lowers the general transport rate. -/
theorem transportGeneralRate_mono (c : TransportCategory) :
    transportGeneralRate c false ≤ transportGeneralRate c true := by
  cases c <;> decide

/-- Helper for Art. 15(2)(b) and (ba): meeting the point (ba) conditions never lowers the rate. -/
theorem militaryRate_mono (t : Bool) : militaryRate t false ≤ militaryRate t true := by
  cases t <;> decide

/-- Helper for Art. 15(4): the digital tiers are ordered. -/
theorem digitalRate_ordered :
    digitalRate .base < digitalRate .crossBorder ∧
    digitalRate .crossBorder < digitalRate .gigabitDrivers ∧
    digitalRate .gigabitDrivers < digitalRate .localWirelessLowValue := by decide

/-- Art. 15: the maximum grant never exceeds the eligible cost. -/
theorem maxGrant_le_cost (c r : Nat) (h : r ≤ 10000) : maxGrant c r ≤ c := by
  unfold maxGrant share
  apply Nat.div_le_of_le_mul
  have := Nat.mul_le_mul_left c h
  rw [Nat.mul_comm 10000 c]
  exact this

/-- Art. 15: a higher rate never gives a lower maximum grant. -/
theorem maxGrant_mono_rate (c : Nat) {r s : Nat} (h : r ≤ s) : maxGrant c r ≤ maxGrant c s := by
  unfold maxGrant share
  exact Nat.div_le_div_right (Nat.mul_le_mul_left c h)

/-- Art. 15: the maximum grant of an action never exceeds its eligible cost. -/
theorem action_grant_le_cost (a : Action) (c : Nat) : maxGrant c (maxRate a) ≤ c :=
  maxGrant_le_cost c _ (maxRate_le_full a)

/-! ### Witnesses and counterexamples (Art. 15) -/

/-- Art. 15(2)(c) and (e): a non-integrated cross-border link under the Cohesion Fund amount. -/
def cohesionLinkLoose : Action :=
  { envelope := .transportCohesion, kind := .works, category := .crossBorderLink }

/-- Art. 15(2)(c): an ordinary works action under the Cohesion Fund amount. -/
def cohesionOther : Action := { envelope := .transportCohesion, kind := .works }

/-- Art. 15(2)(e): being a cross-border link does not always help: a non-integrated cross-border
    link gets less than an ordinary Cohesion Fund action (Assumption 1). -/
theorem crossBorder_not_monotone : maxRate cohesionLinkLoose < maxRate cohesionOther := by decide

/-- Assumption 1: the two readings of Art. 15(2)(e) differ. -/
theorem cohesion_readings_differ :
    cohesionRate .crossBorderLink false ≠ cohesionRateLenient .crossBorderLink false := by decide

/-- Art. 15(2)(ba): a military mobility action meeting every condition (non-vacuity). -/
def militaryFull : Action :=
  { envelope := .militaryMobility, kind := .works, transfer413 := true,
    midTermReviewConditions := true }

/-- Art. 15(2)(ba): the full military mobility rate is 95 % (Assumption 3). -/
theorem militaryFull_rate : maxRate militaryFull = 9500 := by decide

/-- Assumption 3: the two readings of Art. 15(2)(ba)(i) differ. -/
theorem military_readings_differ : militaryRate true true ≠ militaryRateAlt true true := by decide

/-- Art. 15(2)(c) and (e): an integrated cross-border link run by a joint venture. -/
def cohesionJointVenture : Action :=
  { envelope := .transportCohesion, kind := .works, category := .crossBorderLink,
    highIntegration := true, integratedManagement := true }

/-- Art. 15(2)(e): the joint-venture increase gives 90 % under the Cohesion Fund amount. -/
theorem cohesionJointVenture_rate : maxRate cohesionJointVenture = 9000 := by decide

/-- Assumption 4: the two readings of Art. 15(6) differ for Cohesion Fund works. -/
theorem outermost_readings_differ :
    outermostAdjust true (cohesionRate .other false) ≠
      outermostLiteral true (cohesionRate .other false) := by decide

/-- Assumption 2: the two readings of Art. 15(5) differ. -/
theorem synergy_readings_differ : synergyRate [5000, 3000] ≠ synergyRateRelative [5000, 3000] := by
  decide

/-! ## Eligible costs (Art. 16) -/

/-- Art. 16: a cost item. -/
structure CostItem where
  amount : Nat
  /-- Art. 16(a): incurred in a Member State. -/
  inMemberState : Bool
  /-- Art. 16(a): the project involves a third country or international waters and the action
      is indispensable to it. -/
  thirdCountryIndispensable : Bool
  /-- Art. 16(c): purchase of land. -/
  land : Bool
  /-- Art. 16(d): value added tax. -/
  vat : Bool
  deriving Repr

/-- Art. 16(a), (c) and (d): whether a cost item is eligible under an envelope. Land is eligible
    only for the Cohesion Fund amount in transport (Art. 64 of Regulation 2021/1060). -/
def costEligible (e : Envelope) (c : CostItem) : Bool :=
  (c.inMemberState || c.thirdCountryIndispensable) &&
    (!c.land || e == .transportCohesion) && !c.vat

/-- Art. 16: the total eligible cost of a list of items. -/
def eligibleTotal (e : Envelope) (items : List CostItem) : Nat :=
  ((items.filter (costEligible e)).map (·.amount)).sum

/-- Art. 16(d): VAT is never eligible. -/
theorem vat_never (e : Envelope) (c : CostItem) (h : c.vat = true) : costEligible e c = false := by
  simp [costEligible, h]

/-! ## Reduction of grants (Art. 18) -/

/-- Art. 18(1)(a) and (b): the last day to start an action: one year after the starting date for
    studies, two years for works (Reg. 1182/71 Art. 3, public holidays `hol`). -/
def startDeadline (hol : List Date) (k : Kind) (start : Date) : Nat :=
  Reg1182_71.periodEnd hol start (.years (match k with | .study => 1 | .works => 2))

/-- Art. 18(1)(a) and (b): whether late start is a ground for reducing the grant on `asOf`. -/
def lateStart (hol : List Date) (k : Kind) (start : Date) (actualStart : Option Date)
    (asOf : Date) : Bool :=
  match actualStart with
  | some s => decide (startDeadline hol k start < s.toDays)
  | none => decide (startDeadline hol k start < asOf.toDays)

/-- Art. 18(1): an action started by the deadline never has the late start ground. -/
theorem onTime_not_late (hol : List Date) (k : Kind) (start s asOf : Date)
    (h : s.toDays ≤ startDeadline hol k start) : lateStart hol k start (some s) asOf = false := by
  simp only [lateStart, decide_eq_false_iff_not]
  omega

/-! ## Cumulative funding and Seal of Excellence (Art. 19) -/

/-- Art. 19(1): cumulative funding is allowed if the contributions do not cover the same costs
    and do not exceed the total eligible costs (the rule of CERV Art. 13(1), reused). -/
def cumulativeOk (eligibleCosts : Nat) (cs : List EuLaw.Programmes.CERV.Contribution) : Bool :=
  EuLaw.Programmes.CERV.cumulativeOk eligibleCosts cs

/-- Art. 19(2): the Seal of Excellence, for support from the ERDF (Art. 67(5) of Regulation
    2021/1060) or the Cohesion Fund: assessed in a CEF call, meeting the minimum quality, not
    financed for budgetary reasons. -/
def sealOfExcellence (p : EuLaw.Programmes.CERV.Proposal) : Bool :=
  EuLaw.Programmes.CERV.sealOfExcellence p

/-! ## Work programmes, evaluation and delegation (Arts. 20, 23 and 26) -/

/-- Art. 20(2): the first multiannual work programmes are due by 15 October 2021. -/
def firstWorkProgrammesDeadline : Date := ⟨2021, 10, 15⟩

/-- Art. 20(4): the electricity interconnection targets, in basis points: 10 % by 2020 and 15 % by
    2030. -/
def interconnectionTargetBp (year : Nat) : Option Nat :=
  if year ≤ 2020 then some 1000 else if year ≤ 2030 then some 1500 else none

/-- Art. 20(5): a two-stage selection: a simplified dossier, then a complete dossier for those
    short-listed. -/
def secondStageOpen (twoStage shortListed : Bool) : Bool := !twoStage || shortListed

/-- Art. 23(2): the interim evaluation is due no later than four years after the start of
    implementation (Assumption 8). -/
def interimDeadline (start : Date := applicationDate) : Date :=
  Date.ofDays ((Reg1182_71.Period.years 4).lastDay start)

/-- Art. 23(3): the final evaluation is due no later than four years after the end of the period
    of Art. 1. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 26(2): the power to adopt delegated acts runs until 31 December 2028. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

/-- Art. 26(2): whether the Commission may adopt a delegated act on a day. -/
def mayAdoptDelegated (d : Date) : Bool := decide (d.toDays ≤ delegationEnd.toDays)

/-- Art. 26(6): the last day of the objection period, two months after notification, four if the
    Parliament or the Council extends it (Reg. 1182/71, public holidays `hol`). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 26(6): a delegated act enters into force if no objection was expressed and either the
    period has expired or both institutions said they would not object. -/
def delegatedInForce (hol : List Date) (notified : Date)
    (extended objection bothNoObjection : Bool) (d : Date) : Bool :=
  !objection && (bothNoObjection || decide (objectionEnd hol notified extended < d.toDays))

/-- Art. 26(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (d : Date) :
    delegatedInForce hol n e true b d = false := by
  simp [delegatedInForce]

/-- Art. 7(2) and Art. 26(2): the renewable delegated acts were due within the delegation. -/
theorem renewable_deadline_in_delegation :
    renewableDelegatedDeadline.toDays ≤ delegationEnd.toDays := by decide

end EuLaw.Programmes.CEF
