import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# European High Performance Computing Joint Undertaking: Regulation (EU) 2021/1173

Council Regulation (EU) 2021/1173 of 13 July 2021 on establishing the European High Performance
Computing Joint Undertaking and repealing Regulation (EU) 2018/1488, OJ L 256, 19.7.2021, p. 3,
ELI <http://data.europa.eu/eli/reg/2021/1173/oj>.

Version used: the consolidated text `02021R1173-20260120` (version 002.001 of 20.1.2026) as
retrieved from CELLAR. It includes:

* M1, Council Regulation (EU) 2024/1732 of 17 June 2024 (OJ L, 2024/1732, 19.6.2024): the AI
  factories (Art. 2 points (3a) and (3b), Art. 3(2)(h), Art. 4(1)(h), Art. 9(5) second
  subparagraph, 9(5a), 9(6a), Art. 12a, Art. 16(1a) and (2a));
* M2, Council Regulation (EU) 2026/150 of 16 January 2026 (OJ L, 2026/150, 19.1.2026): the AI
  gigafactories (Art. 2 points (3c) to (3j), Art. 4(1)(i), Art. 12b, Statutes Arts. 6(5a), 6(5b),
  7(4a)), the quantum technologies pillar (Art. 4(1)(j), Art. 34(2), Statutes Art. 14a) and the
  new Union contribution of Art. 5(1);
* the corrigendum OJ L 116, 4.5.2023, p. 29 (Art. 7(6)).

CELLAR records no amending act after 2026/150, so the consolidated text is the text in force on
11 December 2026. The texts of 2024/1732 and 2026/150 themselves (in particular their
entry-into-force articles) were not read in this run; only their effect on the consolidated
text is modelled. No judgment of the Court of Justice is linked to this Regulation by CELLAR.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1): established until 31 December 2033; Art. 1(2): calls launched by 31 December 2027,
  or by 31 December 2028 in duly justified cases.
* Art. 5(1): Union contribution up to EUR 4 122 300 000 (including EUR 92 000 000 for
  administrative costs), indicatively EUR 1 660 000 000 from Horizon Europe (including
  EUR 160 000 000 for quantum research and innovation), EUR 2 142 300 000 from the Digital
  Europe Programme and EUR 320 000 000 from the Connecting Europe Facility; the split adds up
  exactly (`caps_sum`). The amount must be at least matched by the Participating States.
  Correction to the brief: "up to EUR 3 081 300 000" is not the text in force; since the
  amendment by Regulation 2026/150 the ceiling reads EUR 4 122 300 000. Earlier ceilings were
  not read in this run and are not modelled.
* Art. 5(1) second subparagraph, 5(3), 5(4), 5(4a), 5(5) and Art. 6: which funds count towards
  the ceiling; matching of additional funds; administration pillar excluded from other-programme
  funds; gigafactory pillar matching.
* Art. 7(2): Private Members contribute at least EUR 900 000 000; Art. 7(5): report by
  31 January of each year.
* Art. 9(1): five-year waiting period for a new call for high-end or mid-range supercomputers,
  two years for quantum; Art. 9(5): selection criteria, with the additional AI criteria and the
  industrial-grade variant of Art. 9(6)(c); Art. 9(5a): existing host becoming an AI factory.
* Art. 10(1) and (2)(k): hosting agreement before acquisition; annual audit report.
* Arts. 11(1)-(2), 12(1)-(2), 12a(1)-(2), 13(1)-(2), 14(1)-(2): ownership and Union share:
  up to 50 % of acquisition and 50 % of operating costs (high-end, quantum, AI-optimised), up to
  35 % of acquisition and 35 % of operating costs (mid-range), up to 35 % of acquisition costs
  only (industrial-grade); who covers the rest.
* Arts. 11(6), 12(7), 12a(7), 13(6), 14(6) and Statutes Art. 23(4): transfer, sale or
  decommissioning at the earliest five (high-end, AI-optimised) or four (quantum,
  industrial-grade) years after the acceptance test; mid-range: mandatory transfer after full
  depreciation; decommissioning costs shared equally or borne by the private consortium.
* Art. 12b: AI gigafactories: Union contribution up to 17 % of CAPEX (or equivalent guaranteed
  purchase of access time), matched by the Participating States, earlier AI factory support
  counted (12b(6)); multi-site rules (12b(2)); consortium eligibility (12b(3)); RRF deadline
  31 August 2026 (12b(8), (9)); EuroHPC AI and Compute Infrastructure Seal (12b(9)); access time
  given by Member States (12b(10), (11)); ownership for at least five years (12b(12));
  access proportional to CAPEX contributions (12b(13)); free access (12b(15)); prior approval
  by the public governance body (12b(18)).
* Art. 15(5) and (6): Union share of upgrades; 35 % of additional operating costs for petascale
  machines under Regulation 2018/1488.
* Art. 16(1a), (2a), (3) to (5): AI use; trustworthy and ethical AI only; users entitled to the
  Union's share by generation of machine.
* Art. 17(1) to (4), (6), (7), (9): Union access time proportional to the Union contribution,
  capped at 50 % or 35 % (`unionAccessBp_le_cap` proves the cap follows from the funding
  ceilings); remainder to the hosting Participating States; free access; open science; emergency
  access.
* Art. 18(1) and (3): commercial access pay-per-use, at most 20 % of the Union's access time.
* Art. 24(8): final evaluation within six months after winding-up, at the latest two years after
  the triggering of the winding-up procedure.
* Art. 34(2): quantum pillar actions up to TRL 5 funded at 100 %.
* Art. 38(1): repeal of Regulation 2018/1488, which continues to govern actions initiated under it.
* Art. 40: entry into force on the twentieth day after publication: 8 August 2021.
* Statutes Art. 2(1)(b): all 27 Member States are Participating States (with Iceland and
  Norway); Statutes Art. 6(2) to (6) and 7(3) to (7): Governing Board voting by task group;
  Statutes Art. 15(2): administrative costs at most EUR 92 000 000; Statutes Art. 23(1), (2):
  winding-up triggers.

## Assumptions

1. Amounts are euro cents, rates basis points. Union shares of access time are rounded down to
   whole basis points ("directly proportional", Art. 17(1) to (3), 12b(13)).
2. Art. 5(1): only the total ceiling is binding; the per-programme amounts are "distributed
   indicatively" and are checked separately (`withinIndicativeSplit`).
3. Art. 5(5): funds from associated third countries "complement" the paragraph 1 contribution
   and, like the other additional funds of Art. 5, are not counted towards the ceiling.
4. Art. 5(4a) and 7(1): "commensurate" is read as "at least equal", as in "at least matched" of
   Art. 5(1).
5. Periods in years (Arts. 9(1), 11(6), 12(7), 12a(7), 13(6), 12b(12)): under Art. 3(2)(c) of
   Regulation 1182/71 the period ends with the anniversary day, so the earliest day on which the
   act may take place is the day after the anniversary (`afterYears`).
6. Art. 9(1): the waiting period is counted from the selection following the previous call of the
   same category (high-end, mid-range, quantum); AI-optimised and industrial-grade calls have
   none.
7. Art. 10(1): concluding the hosting agreement on the same day as launching the acquisition is
   accepted (the order within a day is not modelled).
8. Art. 11(6) and the like: decommissioning costs "shared equally": the Joint Undertaking pays
   half rounded down, the other party the rest.
9. Art. 12b(6): Union support already given to the AI factory counts towards the 17 % ceiling and
   Participating State support towards their matching contribution.
10. Art. 12b(9): "at least equivalent to that of any of the established EuroHPC supercomputers" is
    read as "at least one" (the weakest suffices); the stricter "all" reading is `sealStrict`,
    and the readings differ (`seal_readings_differ`).
11. Art. 12b(13): the Union's access time share is its contribution divided by the CAPEX of the
    computing infrastructure, as in Art. 17(1).
12. Art. 17(6) and 12b(15): "users from the public sector" and "entities governed by public law"
    are the same users; the "where appropriate" for SMEs is taken as satisfied. Commercial use
    (Art. 18) takes priority over free access.
13. Statutes Art. 6(5) and 6(5b): the Union holds 50 % of the votes and the Participating States
    the other 50 % in proportion to their contributions; "75 % of all votes" counts absent members
    as not in favour.
14. Statutes Art. 6(4) and 6(5a): the qualified majority uses the population figures of Annex III
    to Decision 2009/937/EU in force (reused from `Institutions.Population2026`), without the
    blocking-minority clause of Art. 16(4) TEU, which the Statutes do not contain.

## Doubts noted for the maintainer

* Art. 10(2)(h), Statutes Arts. 7(4)(h) and 15(3)(b) refer to "Article 11(5)" for the transfer of
  ownership of high-end supercomputers; in the consolidated text that rule is Art. 11(6)
  (Art. 11(5) concerns supplier restrictions). Statutes Art. 6(5) refers to "Article 9(3)" for
  the transfer of ownership, which concerns entrusting the operation.
* Art. 9(2) lists the supercomputers of Arts. 11, 12 and 14 only; the AI-optimised machines of
  Art. 12a are covered by the second subparagraph of Art. 9(5), which is read as additional to
  the first.
-/

namespace EuLaw.Programmes.EuroHPC

open EuLaw.Time
open EuLaw.Institutions (MemberState Ballot)

/-! ## Dates (Arts. 1, 40) -/

/-- Art. 40 and title: adoption by the Council on 13 July 2021. -/
def adopted : Date := ⟨2021, 7, 13⟩

/-- Art. 40: publication in OJ L 256, 19.7.2021, p. 3. -/
def published : Date := ⟨2021, 7, 19⟩

/-- Art. 40: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 40: the Regulation entered into force on 8 August 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 8, 8⟩ := by decide

/-- Art. 1(1): the Joint Undertaking is established for a period until 31 December 2033. -/
def endOfPeriod : Date := ⟨2033, 12, 31⟩

/-- Art. 1(1) with Art. 40: whether the Joint Undertaking exists on day `d`. -/
def established (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d ≤ endOfPeriod)

/-- Art. 1(2): last day for launching calls for proposals and calls for tenders: 31 December 2027,
or 31 December 2028 in duly justified cases. -/
def callDeadline (dulyJustified : Bool) : Date :=
  if dulyJustified then ⟨2028, 12, 31⟩ else ⟨2027, 12, 31⟩

/-- Art. 1(2): whether a call launched on `d` is in time. -/
def callInTime (dulyJustified : Bool) (d : Date) : Bool := decide (d ≤ callDeadline dulyJustified)

/-- Art. 1(2): a duly justified case only extends the deadline. -/
theorem callDeadline_mono : callDeadline false ≤ callDeadline true := by decide

/-- Art. 1(1) and (2): every call deadline falls within the life of the Joint Undertaking. -/
theorem callDeadline_le_end (j : Bool) : callDeadline j ≤ endOfPeriod := by
  cases j <;> decide

/-- Art. 1(2): a call in time without justification is in time with one. -/
theorem callInTime_mono (d : Date) (h : callInTime false d = true) : callInTime true d = true := by
  simp only [callInTime, decide_eq_true_eq] at *
  exact Nat.le_trans h callDeadline_mono

/-- Helper for Arts. 9(1), 11(6), 12(7), 12a(7), 13(6), 12b(12): the first day after a period of
`n` years starting on `d` (Reg. 1182/71 Art. 3(2)(c); Assumption 5). -/
def afterYears (d : Date) (n : Nat) : Date := (d.addMonths (12 * n)).addDays 1

/-- Helper for Arts. 9(1), 11(6): the period always ends after its starting day. -/
theorem lt_afterYears {d : Date} (hd : d.Valid) (n : Nat) : d < afterYears d n := by
  show d.toDays < (Date.ofDays ((d.addMonths (12 * n)).toDays + 1)).toDays
  rw [(Date.ofDays_spec _).2]
  have := Date.toDays_le_addMonths hd (12 * n)
  omega

/-! ## Union contribution (Arts. 5, 6, 7; Statutes Art. 15) -/

/-- Art. 5(1)(a) to (c): the three programmes of the Union contribution. -/
inductive Programme where
  /-- Art. 5(1)(a): Horizon Europe, Regulation (EU) 2021/695. -/
  | horizonEurope
  /-- Art. 5(1)(b): Digital Europe Programme, Regulation (EU) 2021/694. -/
  | digitalEurope
  /-- Art. 5(1)(c): Connecting Europe Facility, Regulation (EU) 2021/1153. -/
  | cef
  deriving DecidableEq, Repr

/-- Art. 5(1)(a) to (c): indicative ceilings per programme, in euro cents. -/
def programmeCap : Programme → Nat
  | .horizonEurope => 166000000000
  | .digitalEurope => 214230000000
  | .cef => 32000000000

/-- Art. 5(1): the Union contribution is up to EUR 4 122 300 000, in euro cents. -/
def unionCap : Nat := 412230000000

/-- Art. 5(1) and Statutes Art. 15(2): administrative costs up to EUR 92 000 000, in cents. -/
def adminCap : Nat := 9200000000

/-- Art. 5(1)(a): EUR 160 000 000 of Horizon Europe for quantum research and innovation. -/
def quantumEarmark : Nat := 16000000000

/-- Art. 5(1): the indicative split adds up exactly to the ceiling. -/
theorem caps_sum :
    programmeCap .horizonEurope + programmeCap .digitalEurope + programmeCap .cef = unionCap := by
  decide

/-- Art. 5(1)(a): the quantum earmark is part of the Horizon Europe amount. -/
theorem quantum_le_horizon : quantumEarmark ≤ programmeCap .horizonEurope := by decide

/-- Art. 5(1): the administrative costs are part of the Union contribution. -/
theorem admin_le_cap : adminCap ≤ unionCap := by decide

/-- Art. 5(1): the Union contribution under the first subparagraph is within the ceiling and at
least matched by the contribution of the Participating States (also Art. 7(1)). -/
def art5Ok (unionContribution participatingStates : Nat) : Bool :=
  decide (unionContribution ≤ unionCap) && decide (unionContribution ≤ participatingStates)

/-- Art. 5(1) (Assumption 2): the amounts per programme stay within the indicative split. -/
def withinIndicativeSplit (amount : Programme → Nat) : Bool :=
  [Programme.horizonEurope, .digitalEurope, .cef].all fun p => decide (amount p ≤ programmeCap p)

/-- Art. 5(1): staying within the indicative split implies staying within the ceiling. -/
theorem withinIndicativeSplit_total (a : Programme → Nat) (h : withinIndicativeSplit a = true) :
    a .horizonEurope + a .digitalEurope + a .cef ≤ unionCap := by
  simp only [withinIndicativeSplit, List.all_cons, List.all_nil, Bool.and_true, Bool.and_eq_true,
    decide_eq_true_eq] at h
  obtain ⟨h1, h2, h3⟩ := h
  simp only [programmeCap] at h1 h2 h3
  simp only [unionCap]
  omega

/-- Arts. 5 and 6: sources of Union money reaching the Joint Undertaking. -/
inductive FundSource where
  /-- Art. 5(1) first subparagraph: the contribution from one of the three programmes. -/
  | main (p : Programme)
  /-- Art. 5(1) second subparagraph: additional funds from the same three programmes. -/
  | additionalSameProgrammes (p : Programme)
  /-- Art. 5(3) and (4): additional funds from any other Union programme. -/
  | otherUnionProgramme
  /-- Art. 5(5): funds from third countries associated to the three programmes. -/
  | associatedCountry
  /-- Art. 6: Union co-financing of a programme of a Participating State that is a Member State. -/
  | nationalCofinancing
  deriving DecidableEq, Repr

/-- Arts. 5(1), 5(3), 5(4), 5(5) and 6 (Assumption 3): whether a source counts towards the Union
maximum financial contribution. -/
def countsTowardsCap : FundSource → Bool
  | .main _ => true
  | _ => false

/-- Art. 5(1) second subparagraph: additional funds must be at least matched by members other
than the Union. -/
def additionalMatched (additional otherMembers : Nat) : Bool := decide (additional ≤ otherMembers)

/-- Art. 4(1): the pillars of activity. -/
inductive Pillar where
  /-- Art. 4(1)(a). -/
  | administration
  /-- Art. 4(1)(b). -/
  | infrastructure
  /-- Art. 4(1)(c). -/
  | federation
  /-- Art. 4(1)(d). -/
  | technology
  /-- Art. 4(1)(e). -/
  | application
  /-- Art. 4(1)(f). -/
  | wideningUsageSkills
  /-- Art. 4(1)(g). -/
  | international
  /-- Art. 4(1)(h): AI factories. -/
  | aiFactory
  /-- Art. 4(1)(i): AI gigafactories. -/
  | aiGigafactory
  /-- Art. 4(1)(j): quantum technologies. -/
  | quantum
  deriving DecidableEq, Repr

/-- Art. 5(3): funds from other Union programmes may support every pillar except administration. -/
def otherProgrammeFundsMaySupport : Pillar → Bool
  | .administration => false
  | _ => true

/-- Art. 5(4a) second sentence (Assumption 4): additional Union contributions to the AI gigafactory
pillar need at least equal additional contributions of members other than the Union. -/
def art5_4aOk (p : Pillar) (additionalUnion otherMembers : Nat) : Bool :=
  if p = .aiGigafactory then decide (additionalUnion ≤ otherMembers) else true

/-- Art. 7(2): Private Members contribute at least EUR 900 000 000, in euro cents. -/
def privateMembersMinimum : Nat := 90000000000

/-- Art. 7(2): whether the Private Members' contributions reach the minimum. -/
def privateMembersOk (contributions : Nat) : Bool := decide (privateMembersMinimum ≤ contributions)

/-- Arts. 7(5) and 10(2)(k): reports on financial year `fy` are due by 31 January of `fy + 1`. -/
def annualReportDeadline (fy : Nat) : Date := ⟨fy + 1, 1, 31⟩

/-! ## Supercomputers: ownership and Union share of costs (Arts. 11 to 14) -/

/-- Art. 2(9): the categories of EuroHPC supercomputer with their own acquisition rules. -/
inductive Kind where
  /-- Art. 11, Art. 2(11). -/
  | highEnd
  /-- Art. 12: quantum computers and quantum simulators. -/
  | quantum
  /-- Art. 12a, Art. 2(3a). -/
  | aiOptimised
  /-- Art. 13, Art. 2(15). -/
  | industrialGrade
  /-- Art. 14, Art. 2(18). -/
  | midRange
  deriving DecidableEq, Repr

/-- Arts. 11(1), 12(1), 12a(1), 13(1), 14(1): who owns the machine. -/
inductive Ownership where
  /-- Owned by the Joint Undertaking alone. -/
  | jointUndertaking
  /-- Owned by the Joint Undertaking or co-owned with a consortium of private partners. -/
  | jointUndertakingOrPrivateConsortium
  /-- Co-owned with the Participating States of the hosting entity or hosting consortium. -/
  | coOwnedWithParticipatingStates
  deriving DecidableEq, Repr

/-- Arts. 11(1), 12(1), 12a(1), 13(1), 14(1): ownership by category. -/
def ownership : Kind → Ownership
  | .highEnd | .quantum | .aiOptimised => .jointUndertaking
  | .industrialGrade => .jointUndertakingOrPrivateConsortium
  | .midRange => .coOwnedWithParticipatingStates

/-- Arts. 11(2), 12(2), 12a(2), 13(2), 14(2): maximum Union share of acquisition costs (bp). -/
def acquisitionCapBp : Kind → Nat
  | .highEnd | .quantum | .aiOptimised => 5000
  | .industrialGrade | .midRange => 3500

/-- Arts. 11(2), 12(2), 12a(2), 13(2), 14(2): maximum Union share of operating costs (bp);
Art. 13(2) gives none for industrial-grade machines. -/
def operatingCapBp : Kind → Nat
  | .highEnd | .quantum | .aiOptimised => 5000
  | .midRange => 3500
  | .industrialGrade => 0

/-- Arts. 11(2), 12(2), 12a(2), 13(2), 14(2): who covers the remaining total cost of ownership. -/
inductive Payer where
  /-- The Participating State of the hosting entity or those of the hosting consortium. -/
  | hostingParticipatingStates
  /-- The consortium of private partners. -/
  | privateConsortium
  deriving DecidableEq, Repr

/-- Arts. 11(2), 12(2), 12a(2), 13(2), 14(2): payer of the remaining total cost of ownership. -/
def remainderPayer : Kind → Payer
  | .industrialGrade => .privateConsortium
  | _ => .hostingParticipatingStates

/-- Art. 2(30): costs of a machine, in euro cents; the operating costs include the AI-oriented
supercomputing services (Art. 12a(2)). -/
structure Costs where
  /-- Acquisition costs. -/
  acquisition : Nat
  /-- Operating costs, including maintenance, until transfer, sale or decommissioning. -/
  operating : Nat
  deriving DecidableEq, Repr

/-- Art. 2(30): total cost of ownership is acquisition plus operating costs. -/
def Costs.tco (c : Costs) : Nat := c.acquisition + c.operating

/-- Arts. 11(2) to 14(2): the Union contribution to a machine, in euro cents. -/
structure UnionFunding where
  /-- Union contribution to the acquisition costs. -/
  acquisition : Nat
  /-- Union contribution to the operating costs. -/
  operating : Nat
  deriving DecidableEq, Repr

/-- Arts. 11(2), 12(2), 12a(2), 13(2), 14(2): the Union contribution respects both ceilings. -/
def fundingOk (k : Kind) (c : Costs) (u : UnionFunding) : Bool :=
  decide (10000 * u.acquisition ≤ acquisitionCapBp k * c.acquisition) &&
    decide (10000 * u.operating ≤ operatingCapBp k * c.operating)

/-- Arts. 11(2) to 14(2): the maximum Union contribution (rounded down to the cent). -/
def maxUnion (k : Kind) (c : Costs) : UnionFunding :=
  ⟨acquisitionCapBp k * c.acquisition / 10000, operatingCapBp k * c.operating / 10000⟩

/-- Arts. 11(2) to 14(2): the maximum contribution respects the ceilings (non-vacuity). -/
theorem maxUnion_ok (k : Kind) (c : Costs) : fundingOk k c (maxUnion k c) = true := by
  simp only [fundingOk, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.mul_div_le _ _, Nat.mul_div_le _ _⟩

/-- Arts. 11(2) to 14(2): the remaining total cost of ownership borne by `remainderPayer`. -/
def remainder (c : Costs) (u : UnionFunding) : Nat := c.tco - (u.acquisition + u.operating)

/-- Art. 11(2): the Union never pays more than half of the total cost of ownership of a high-end
machine (the same holds for Arts. 12(2) and 12a(2)). -/
theorem highEnd_half (c : Costs) (u : UnionFunding) (h : fundingOk .highEnd c u = true) :
    2 * (u.acquisition + u.operating) ≤ c.tco := by
  simp only [fundingOk, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [acquisitionCapBp, operatingCapBp] at h
  simp only [Costs.tco]
  omega

/-- Art. 13(2): the Union does not contribute to the operating costs of industrial-grade machines. -/
theorem industrial_no_operating (c : Costs) (u : UnionFunding)
    (h : fundingOk .industrialGrade c u = true) : u.operating = 0 := by
  simp only [fundingOk, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [acquisitionCapBp, operatingCapBp] at h
  omega

/-- Arts. 11(2) and 14(2): any funding allowed for a mid-range machine would be allowed for a
high-end machine with the same costs. -/
theorem midRange_le_highEnd (c : Costs) (u : UnionFunding) (h : fundingOk .midRange c u = true) :
    fundingOk .highEnd c u = true := by
  simp only [fundingOk, Bool.and_eq_true, decide_eq_true_eq] at *
  simp only [acquisitionCapBp, operatingCapBp] at *
  omega

/-! ## Union access time (Arts. 17, 18) -/

/-- Art. 17(1) to (3): the cost base for the Union's share of access time: total cost of
ownership (high-end, quantum, AI-optimised), acquisition and operating cost (mid-range),
acquisition cost (industrial-grade). -/
def accessBase (k : Kind) (c : Costs) : Nat :=
  match k with
  | .industrialGrade => c.acquisition
  | _ => c.tco

/-- Art. 17(1) to (3): the Union contribution that counts for access time. -/
def accessContribution (k : Kind) (u : UnionFunding) : Nat :=
  match k with
  | .industrialGrade => u.acquisition
  | _ => u.acquisition + u.operating

/-- Art. 17(1) to (3): ceiling of the Union's share of access time (bp). -/
def accessCapBp : Kind → Nat
  | .highEnd | .quantum | .aiOptimised => 5000
  | .midRange | .industrialGrade => 3500

/-- Art. 17(1) to (3) (Assumption 1): the Union's share of access time, in basis points, directly
proportional to its contribution. -/
def unionAccessBp (k : Kind) (c : Costs) (u : UnionFunding) : Nat :=
  10000 * accessContribution k u / accessBase k c

/-- Art. 17(4): the Participating State(s) of the hosting entity receive the remaining access time. -/
def hostAccessBp (k : Kind) (c : Costs) (u : UnionFunding) : Nat := 10000 - unionAccessBp k c u

/-- Art. 17(1) to (3): the access-time ceilings follow from the funding ceilings of Arts. 11 to 14
("and shall thus not exceed 50 %"). -/
theorem unionAccessBp_le_cap (k : Kind) (c : Costs) (u : UnionFunding)
    (h : fundingOk k c u = true) : unionAccessBp k c u ≤ accessCapBp k := by
  unfold unionAccessBp
  apply Nat.div_le_of_le_mul
  simp only [fundingOk, Bool.and_eq_true, decide_eq_true_eq] at h
  cases k <;>
    simp only [acquisitionCapBp, operatingCapBp, accessBase, accessContribution, accessCapBp,
      Costs.tco] at h ⊢ <;>
    omega

/-- Art. 17(4): the Union's and the hosts' shares together make up the whole access time. -/
theorem shares_total (k : Kind) (c : Costs) (u : UnionFunding) (h : fundingOk k c u = true) :
    unionAccessBp k c u + hostAccessBp k c u = 10000 := by
  have h1 := unionAccessBp_le_cap k c u h
  have h2 : accessCapBp k ≤ 10000 := by cases k <;> decide
  unfold hostAccessBp
  omega

/-- Art. 18(3): commercial access time is at most 20 % of the Union's access time. -/
def commercialOk (unionTime commercialTime : Nat) : Bool := decide (5 * commercialTime ≤ unionTime)

/-- Arts. 17(1) and 18(3): commercial use takes at most 10 % of the access time of a machine on
which the Union holds at most half. -/
theorem commercial_tenth (total unionTime commercialTime : Nat) (h1 : 2 * unionTime ≤ total)
    (h2 : commercialOk unionTime commercialTime = true) : 10 * commercialTime ≤ total := by
  simp only [commercialOk, decide_eq_true_eq] at h2
  omega

/-! ## Users and charging (Arts. 16, 17, 18) -/

/-- Arts. 16(3) to (5): where a user resides, is established or located. -/
structure Residence where
  /-- In a Member State. -/
  memberState : Bool
  /-- In a third country associated to Horizon 2020. -/
  assocHorizon2020 : Bool
  /-- In a third country associated to Horizon Europe. -/
  assocHorizonEurope : Bool
  /-- In a third country associated to the Digital Europe Programme. -/
  assocDigitalEurope : Bool
  deriving DecidableEq, Repr

/-- Art. 16(3) and (4): generation of the machine. -/
inductive Generation where
  /-- Art. 16(3): acquired by the Joint Undertaking established by Regulation (EU) 2018/1488. -/
  | reg2018
  /-- Art. 16(4): acquired after 2020. -/
  | after2020
  deriving DecidableEq, Repr

/-- Art. 16(3) to (5): entitlement to the Union's share of access time; other third-country
entities and international organisations need a Governing Board decision (Art. 16(5)). -/
def entitledToUnionShare (g : Generation) (r : Residence) (boardDecision : Bool) : Bool :=
  r.memberState ||
    (match g with
     | .reg2018 => r.assocHorizon2020
     | .after2020 => r.assocHorizonEurope || r.assocDigitalEurope) ||
    boardDecision

/-- Arts. 17(6), 18(1), 12b(15): a user of the Union's share of access time. -/
structure User where
  /-- From the public sector, or an entity governed by public law (Assumption 12). -/
  publicSector : Bool
  /-- An industrial user. -/
  industrial : Bool
  /-- Research and innovation activities funded by Horizon Europe. -/
  fundedHorizonEurope : Bool
  /-- Research and innovation activities funded by the Digital Europe Programme. -/
  fundedDigitalEurope : Bool
  /-- Research and innovation activities funded by the Connecting Europe Facility. -/
  fundedCef : Bool
  /-- Awarded a Seal of Excellence under Horizon Europe or the Digital Europe Programme. -/
  sealOfExcellence : Bool
  /-- An SME. -/
  sme : Bool
  /-- A scale-up. -/
  scaleUp : Bool
  /-- Private innovation activities. -/
  privateInnovation : Bool
  /-- Use for commercial purposes (Art. 18(1)). -/
  commercial : Bool
  deriving DecidableEq, Repr

/-- Art. 17(6): free access to the Union's share of access time to EuroHPC supercomputers. -/
def freeArt17 (u : User) : Bool :=
  u.publicSector ||
    (u.industrial && (u.fundedHorizonEurope || u.fundedDigitalEurope || u.sealOfExcellence)) ||
    (u.sme && u.privateInnovation)

/-- Art. 12b(15)(b): free access to the Union's access time to AI gigafactories. -/
def freeGigafactory (u : User) : Bool :=
  u.publicSector ||
    (u.industrial && (u.fundedHorizonEurope || u.fundedDigitalEurope || u.fundedCef ||
      u.sealOfExcellence)) ||
    ((u.sme || u.scaleUp) && u.privateInnovation)

/-- Arts. 17(6) and 12b(15): every user with free access to a EuroHPC supercomputer also has free
access to an AI gigafactory (the gigafactory list adds the CEF and scale-ups). -/
theorem free17_imp_gigafactory (u : User) (h : freeArt17 u = true) :
    freeGigafactory u = true := by
  rcases u with ⟨a, b, c, d, e, f, g, i, j, k⟩
  simp only [freeArt17, freeGigafactory] at *
  revert a b c d e f g i j k
  decide

/-- Arts. 17(6), 17(10), 18(1): how use of the Union's share of access time is charged. -/
inductive Charging where
  /-- Art. 17(6): free of charge. -/
  | freeOfCharge
  /-- Art. 18(1): pay-per-use at market prices. -/
  | payPerUse
  /-- Art. 17(10): conditions defined by the Governing Board. -/
  | boardConditions
  deriving DecidableEq, Repr

/-- Arts. 17(6), 17(10), 18(1) (Assumption 12): charging of a user. -/
def charging (u : User) : Charging :=
  if u.commercial then .payPerUse
  else if freeArt17 u then .freeOfCharge
  else .boardConditions

/-- Art. 17(7): users other than SMEs in private innovation must follow open science. -/
def openScienceRequired (u : User) : Bool := !(u.sme && u.privateInnovation)

/-- Art. 16(2a): only proposals for trustworthy and ethical AI in line with Union values are
eligible for access to AI-optimised or AI-upgraded machines. -/
def aiAccessEligible (trustworthyEthical : Bool) : Bool := trustworthyEthical

/-- Art. 17(9): direct access granted by the Executive Director upon request of the Union. -/
inductive DirectAccessGround where
  /-- Health-related, climate-related or other crucial emergency support services. -/
  | emergencySupportService
  /-- Emergency and crisis management situations. -/
  | crisisManagement
  /-- Cases essential for the Union's security and defence. -/
  | securityDefence
  deriving DecidableEq, Repr

/-- Art. 17(9): the Executive Director grants direct access whenever the Union so requests on one
of the grounds. -/
def directAccessGranted (unionRequest : Bool) (_ground : DirectAccessGround) : Bool := unionRequest

/-! ## Hosting entities and agreements (Arts. 9, 10) -/

/-- Art. 9(1): call categories with a waiting period. -/
inductive CallKind where
  /-- A new call for a high-end supercomputer. -/
  | highEnd
  /-- A new call for a mid-range supercomputer. -/
  | midRange
  /-- Acquisition of quantum computers or simulators, or upgrade with quantum accelerators. -/
  | quantum
  /-- Any other call (AI-optimised, industrial-grade). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(1): waiting period in years after a previous selection (Assumption 6). -/
def waitingYears : CallKind → Nat
  | .highEnd | .midRange => 5
  | .quantum => 2
  | .other => 0

/-- Art. 9(1): whether a Participating State selected on `previous` for the same category may take
part in a call launched on `call`. -/
def eligibleForCall (k : CallKind) (previous : Option Date) (call : Date) : Bool :=
  match previous with
  | none => true
  | some s => waitingYears k == 0 || decide (afterYears s (waitingYears k) ≤ call)

/-- Art. 9(5), 9(6)(c): selection criteria for hosting entities. -/
inductive Criterion where
  /-- Art. 9(5)(a): compliance with the general system specifications. -/
  | systemSpecifications
  /-- Art. 9(5)(b): total cost of ownership with an estimate of operating costs. -/
  | totalCostOfOwnership
  /-- Art. 9(5)(c): experience in installing and operating similar systems. -/
  | experience
  /-- Art. 9(5)(d): quality of the hosting facility, security and connectivity. -/
  | facilityQuality
  /-- Art. 9(5)(e): quality of service to users. -/
  | serviceQuality
  /-- Art. 9(5)(f): commitment of the Member State or hosting consortium to cover the rest. -/
  | stateCommitment
  /-- Art. 9(5) second subparagraph (a): proximity or connection to a data centre. -/
  | aiDataCentre
  /-- Art. 9(5) second subparagraph (b): plans for the AI start-up and research ecosystem. -/
  | aiVision
  /-- Art. 9(5) second subparagraph (c): experience of the AI service team. -/
  | aiTeam
  /-- Art. 9(5) second subparagraph (d): cooperation with other AI factories and initiatives. -/
  | aiCooperation
  /-- Art. 9(5) second subparagraph (e): contribution to the talent pool. -/
  | aiTalent
  /-- Art. 9(6)(c)(ii): commitment of the consortium of private partners to cover the rest. -/
  | consortiumCommitment
  deriving DecidableEq, Repr

/-- Art. 9(5) and 9(6)(c): the criteria applying to each category of machine. -/
def criteria : Kind → List Criterion
  | .industrialGrade =>
    [.systemSpecifications, .totalCostOfOwnership, .experience, .facilityQuality,
     .serviceQuality, .consortiumCommitment]
  | .aiOptimised =>
    [.systemSpecifications, .totalCostOfOwnership, .experience, .facilityQuality,
     .serviceQuality, .stateCommitment, .aiDataCentre, .aiVision, .aiTeam, .aiCooperation,
     .aiTalent]
  | _ =>
    [.systemSpecifications, .totalCostOfOwnership, .experience, .facilityQuality,
     .serviceQuality, .stateCommitment]

/-- Art. 9(5) and 9(6)(c): every category has its commitment criterion matching its payer. -/
theorem commitment_matches_payer (k : Kind) :
    (Criterion.consortiumCommitment ∈ criteria k ↔ remainderPayer k = .privateConsortium) := by
  cases k <;> decide

/-- Art. 9(5a): an existing hosting entity may become an AI factory if selected by the Governing
Board after a call and its supercomputer has enough resources for large general-purpose AI. -/
def becomesAiFactory (existingHost selectedByBoard enoughCompute : Bool) : Bool :=
  existingHost && selectedByBoard && enoughCompute

/-- Art. 10(1) (Assumption 7): the acquisition procedure may be launched only once the hosting
agreement has been concluded. -/
def acquisitionMayLaunch (agreement : Option Date) (launch : Date) : Bool :=
  match agreement with
  | none => false
  | some a => decide (a ≤ launch)

/-! ## Transfer, sale and decommissioning (Arts. 11(6), 12(7), 12a(7), 13(6), 14(6)) -/

/-- Arts. 11(6), 12(7), 12a(7), 13(6), 14(6): what may happen to a machine. -/
inductive Disposal where
  /-- Transfer of ownership to the hosting entity. -/
  | transferToHost
  /-- Transfer of ownership to the consortium of private partners. -/
  | transferToPrivateConsortium
  /-- Sale to another entity. -/
  | sale
  /-- Decommissioning. -/
  | decommissioning
  deriving DecidableEq, Repr

/-- Arts. 11(6), 12(7), 12a(7), 13(6), 14(6), Statutes Art. 23(4): permitted outcomes. -/
def disposalOptions : Kind → List Disposal
  | .industrialGrade => [.transferToPrivateConsortium, .sale, .decommissioning]
  | .midRange => [.transferToHost]
  | _ => [.transferToHost, .sale, .decommissioning]

/-- Arts. 11(6), 12(7), 12a(7), 13(6): minimum years after the acceptance test; none for
mid-range machines, which are transferred after full depreciation (Art. 14(6)). -/
def minYears : Kind → Option Nat
  | .highEnd | .aiOptimised => some 5
  | .quantum | .industrialGrade => some 4
  | .midRange => none

/-- Arts. 11(6), 12(7), 12a(7), 13(6), 14(6): a proposed disposal. -/
structure DisposalCase where
  /-- The category of machine. -/
  kind : Kind
  /-- The proposed outcome. -/
  disposal : Disposal
  /-- Date of the successful acceptance test. -/
  acceptance : Date
  /-- Date of the disposal. -/
  date : Date
  /-- Decision of the Governing Board. -/
  boardDecision : Bool
  /-- Mid-range: the machine is fully depreciated. -/
  fullyDepreciated : Bool
  /-- The Joint Undertaking is being wound up (Statutes Art. 23(4)). -/
  windingUp : Bool
  deriving DecidableEq, Repr

/-- Arts. 11(6), 12(7), 12a(7), 13(6), 14(6), Statutes Art. 23(4): whether the disposal is
allowed. On winding-up the waiting period does not apply ("without prejudice to the winding up"),
but a Governing Board decision is needed and every machine may be transferred, sold or
decommissioned. -/
def disposalAllowed (c : DisposalCase) : Bool :=
  if c.windingUp then
    c.boardDecision &&
      (c.disposal ∈ disposalOptions (if c.kind = .midRange then .highEnd else c.kind) : Bool)
  else
    (c.disposal ∈ disposalOptions c.kind : Bool) &&
      match minYears c.kind with
      | some n => c.boardDecision && decide (afterYears c.acceptance n ≤ c.date)
      | none => c.fullyDepreciated

/-- Art. 14(6): the Joint Undertaking's part of a mid-range machine must be transferred to the
hosting entity once fully depreciated. -/
def mustTransfer (k : Kind) (fullyDepreciated : Bool) : Bool := k == .midRange && fullyDepreciated

/-- Arts. 11(6), 12(7), 12a(7), 13(6): outside winding-up, no disposal before the waiting period
has elapsed. -/
theorem no_early_disposal (c : DisposalCase) (n : Nat) (hk : minYears c.kind = some n)
    (hw : c.windingUp = false) (hd : c.date < afterYears c.acceptance n) :
    disposalAllowed c = false := by
  unfold disposalAllowed
  simp only [hw, hk, Bool.false_eq_true, ite_false]
  have : decide (afterYears c.acceptance n ≤ c.date) = false := by
    simp only [decide_eq_false_iff_not]
    intro h
    exact absurd (Nat.lt_of_lt_of_le hd h) (Nat.lt_irrefl _)
  simp [this]

/-- Arts. 11(6), 12(7), 12a(7), 13(6): Joint Undertaking share of decommissioning costs: half
(Assumption 8), nothing for industrial-grade machines (borne by the private consortium);
`none` for mid-range machines, for which no decommissioning rule is laid down. -/
def decommissioningJuShare (k : Kind) (cost : Nat) : Option Nat :=
  match k with
  | .industrialGrade => some 0
  | .midRange => none
  | _ => some (cost / 2)

/-- Arts. 11(6), 12(7), 12a(7): the Joint Undertaking never bears more than half the costs. -/
theorem decommissioning_le_half (k : Kind) (cost s : Nat)
    (h : decommissioningJuShare k cost = some s) : 2 * s ≤ cost := by
  cases k <;> simp [decommissioningJuShare] at h <;> omega

/-- Arts. 11(6), 12(7), 12a(7), 13(6), 14(6): on a transfer of ownership the transferee
reimburses the residual value. -/
def reimbursement (d : Disposal) (residualValue : Nat) : Nat :=
  match d with
  | .transferToHost | .transferToPrivateConsortium => residualValue
  | _ => 0

/-! ## Upgrades (Art. 15) -/

/-- Art. 15(5): ceiling of the Union share of additional operating costs of an upgrade (bp): that
of the original machine, or 35 % for petascale machines acquired under Regulation 2018/1488. -/
def upgradeOperatingCapBp (k : Kind) (petascale2018 : Bool) : Nat :=
  if petascale2018 then 3500 else operatingCapBp k

/-- Art. 15(6): the Union's access time after an upgrade: its unchanged share of the original
capacity plus additional time proportional to its contribution to the upgrade. -/
def upgradedUnionTime (originalUnionTime additionalTime unionUpgrade upgradeCost : Nat) : Nat :=
  originalUnionTime + additionalTime * unionUpgrade / upgradeCost

/-- Art. 15(6): an upgrade never reduces the Union's access time. -/
theorem upgrade_keeps_union (o a u c : Nat) : o ≤ upgradedUnionTime o a u c := by
  unfold upgradedUnionTime
  exact Nat.le_add_right _ _

/-! ## AI gigafactories (Art. 12b) -/

/-- Art. 12b(5): ceiling of the Union contribution, 17 % of CAPEX (bp). -/
def gigafactoryCapBp : Nat := 1700

/-- Art. 12b(5): form of the Union contribution. -/
inductive GigaForm where
  /-- A share of the CAPEX of the computing infrastructure. -/
  | capexShare
  /-- A pre-agreed guaranteed purchase of access time of equivalent value. -/
  | guaranteedAccessPurchase
  deriving DecidableEq, Repr

/-- Art. 12b(5) and (6): financing of an AI gigafactory, in euro cents. -/
structure GigaFunding where
  /-- CAPEX of the overall computing infrastructure. -/
  capex : Nat
  /-- New Union contribution (CAPEX share or value of guaranteed access purchase). -/
  union : Nat
  /-- Union support already given to the AI factory that scales up (Art. 12b(6)). -/
  priorUnion : Nat
  /-- Contributions of the Participating States, including earlier AI factory support. -/
  participatingStates : Nat
  deriving DecidableEq, Repr

/-- Art. 12b(5) and (6) (Assumption 9): the Union contribution, counting earlier AI factory
support, is at most 17 % of CAPEX and at least matched by the Participating States. -/
def gigaFundingOk (g : GigaFunding) : Bool :=
  decide (10000 * (g.union + g.priorUnion) ≤ gigafactoryCapBp * g.capex) &&
    decide (g.union + g.priorUnion ≤ g.participatingStates)

/-- Art. 12b(5): the remaining investment is borne by the AI gigafactory Consortium. -/
def consortiumInvestment (g : GigaFunding) : Nat :=
  g.capex - (g.union + g.priorUnion + g.participatingStates)

/-- Art. 12b(13) (Assumption 11): Union access-time share (bp) proportional to its contribution. -/
def gigaUnionAccessBp (g : GigaFunding) : Nat := 10000 * (g.union + g.priorUnion) / g.capex

/-- Art. 12b(5) and (13): the Union's access time to an AI gigafactory is at most 17 %. -/
theorem gigaUnionAccess_le (g : GigaFunding) (h : gigaFundingOk g = true) :
    gigaUnionAccessBp g ≤ gigafactoryCapBp := by
  simp only [gigaFundingOk, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold gigaUnionAccessBp
  apply Nat.div_le_of_le_mul
  simp only [gigafactoryCapBp] at *
  omega

/-- Art. 12b(5) and (6): an AI factory that scales up cannot receive a fresh 17 % on top of its
earlier support. -/
theorem prior_support_counts (g : GigaFunding) (h : gigaFundingOk g = true) :
    10000 * g.union ≤ gigafactoryCapBp * g.capex := by
  simp only [gigaFundingOk, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 12b(2): a constituent site of a multi-site AI gigafactory. -/
structure Site where
  /-- The Member State of the site. -/
  memberState : MemberState
  /-- The site on its own meets the scale of an AI gigafactory. -/
  gigafactoryScale : Bool
  /-- The site is a hosting entity of the consortium. -/
  hostingEntity : Bool
  deriving DecidableEq, Repr

/-- Art. 12b(2): the sites are all in one Member State. -/
def singleCountry (sites : List Site) : Bool :=
  match sites with
  | [] => true
  | s :: rest => rest.all fun t => t.memberState == s.memberState

/-- Art. 12b(2): at least one site meets the scale of an AI gigafactory and, for a multi-country
gigafactory, each hosting Member State has at least one hosting entity. -/
def multiSiteOk (sites : List Site) : Bool :=
  sites.any (·.gigafactoryScale) &&
    (singleCountry sites ||
      sites.all fun s => sites.any fun t => t.memberState == s.memberState && t.hostingEntity)

/-- Art. 12b(3): origin of a legal entity in an AI gigafactory Consortium. -/
inductive Origin where
  /-- Established in a Participating State. -/
  | participatingState
  /-- In a third country with an AI gigafactory Cooperation Agreement or similar agreement. -/
  | cooperationAgreement
  /-- In an associated country specified in the call. -/
  | specifiedAssociated
  /-- In any other third country. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Art. 12b(3): eligibility of a consortium member; entities outside the Participating States
and cooperation-agreement countries are eligible only if the call admits them and they meet the
security requirements of the work programme. -/
def consortiumEligible (o : Origin) (callAdmits meetsSecurity : Bool) : Bool :=
  match o with
  | .participatingState | .cooperationAgreement => true
  | _ => callAdmits && meetsSecurity

/-- Art. 12b(8) and (9): deadline for the transfer of RRF allocations, 31 August 2026. -/
def rrfDeadline : Date := ⟨2026, 8, 31⟩

/-- Art. 12b(8) and (9): the Member State is deemed to have met the RRF deadline once the
contribution agreement is signed and the full and irrevocable transfer happened by 31 August 2026. -/
def rrfDeadlineMet (agreementSigned : Bool) (transfer : Option Date) : Bool :=
  agreementSigned &&
    match transfer with
    | none => false
    | some t => decide (t ≤ rrfDeadline)

/-- Art. 12b(9) (Assumption 10): the EuroHPC AI and Compute Infrastructure Seal is awarded on
request when performance is at least that of one established EuroHPC supercomputer. -/
def sealAwarded (requested : Bool) (performance : Nat) (established : List Nat) : Bool :=
  requested && established.any fun p => decide (p ≤ performance)

/-- Art. 12b(9), stricter reading: at least the performance of every established machine. -/
def sealStrict (requested : Bool) (performance : Nat) (established : List Nat) : Bool :=
  requested && established.all fun p => decide (p ≤ performance)

/-- Art. 12b(9): the two readings of "any of the established EuroHPC supercomputers" differ. -/
theorem seal_readings_differ :
    sealAwarded true 10 [5, 20] = true ∧ sealStrict true 10 [5, 20] = false := by decide

/-- Arts. 12b(9) last subparagraph, 12b(10), 12b(11): access time given by a Member State. -/
inductive MemberStateAccess where
  /-- Art. 12b(9): access time to infrastructures funded with RRF or other money. -/
  | fundedInfrastructure
  /-- Art. 12b(10): access time to EuroHPC supercomputers, AI factories or gigafactories. -/
  | administrativeArrangement
  /-- Art. 12b(11): additional access time for open-frontier AI model projects. -/
  | openFrontierModels
  deriving DecidableEq, Repr

/-- Arts. 12b(9) to (11): such access time becomes Union access time and never counts as an
in-kind contribution or towards Art. 5(1). -/
def countsAsContribution (_a : MemberStateAccess) : Bool := false

/-- Art. 12b(12): the Joint Undertaking keeps ownership (or the guaranteed access purchase) for
at least five years from the start of operations; first day on which it may end, unless a
substantial upgrade extends it (then `none`). -/
def gigaOwnershipEarliestEnd (startOfOperations : Date) (substantialUpgrade : Bool) :
    Option Date :=
  if substantialUpgrade then none else some (afterYears startOfOperations 5)

/-- Art. 12b(12): decommissioning costs are borne by the AI gigafactory Consortium. -/
def gigaDecommissioningJuShare (_cost : Nat) : Nat := 0

/-- Art. 12b(18): changes submitted to the public governance body. -/
inductive GigaChange where
  /-- (a): access agreements with third-country entities raising concerns. -/
  | thirdCountryAccessOfConcern
  /-- (b): change in ultimate ownership or control. -/
  | ownershipOrControl
  /-- (b): relocation of critical assets outside the Union. -/
  | relocationOutsideUnion
  /-- (b): major financial restructuring. -/
  | financialRestructuring
  /-- (c): significant change in strategic purpose. -/
  | strategicPurpose
  /-- Day-to-day management, within the consortium's autonomy. -/
  | ordinaryManagement
  deriving DecidableEq, Repr

/-- Art. 12b(18): which changes need explicit prior approval. -/
def needsPriorApproval : GigaChange → Bool
  | .ordinaryManagement => false
  | _ => true

/-! ## Governing Board (Statutes Arts. 6 and 7) -/

/-- Statutes Art. 7(4): points (a) to (i) of the acquisition and operation tasks. -/
inductive Art74 where
  | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- Statutes Art. 7(4a): points (a) to (g) of the AI gigafactory tasks. -/
inductive Art74a where
  | a | b | c | d | e | f | g
  deriving DecidableEq, Repr

/-- Statutes Art. 6(3) to (6): the voting rule that applies. -/
inductive Rule where
  /-- Art. 6(3): Union plus at least 50 % of all Participating States (equal votes). -/
  | general
  /-- Art. 6(4) and (5a): qualified majority of the Union and the Member States. -/
  | qmv
  /-- Art. 6(5) and (5b): 75 % of all votes, Participating States weighted by contribution. -/
  | weighted
  /-- Art. 6(6): two stages, Union plus 55 % of Participating States, then the qualified majority. -/
  | twoStage
  deriving DecidableEq, Repr

/-- Statutes Art. 7: the tasks of the Governing Board, by paragraph. -/
inductive Task where
  /-- Art. 7(3): general tasks. -/
  | general
  /-- Art. 7(4): acquisition and operation of EuroHPC supercomputers. -/
  | acquisition (p : Art74)
  /-- Art. 7(4a): AI gigafactories. -/
  | gigafactory (p : Art74a)
  /-- Art. 7(5) to (7): research and innovation, capability building, federation. -/
  | programme
  deriving DecidableEq, Repr

/-- Statutes Art. 6(3) to (6): the rule for each task. -/
def ruleFor : Task → Rule
  | .general => .general
  | .acquisition .f | .acquisition .g | .acquisition .h => .weighted
  | .acquisition _ => .qmv
  | .gigafactory .f => .weighted
  | .gigafactory _ => .qmv
  | .programme => .twoStage

/-- Statutes Art. 7(5a): quantum pillar activities follow Art. 7(5), except the acquisition and
operation of quantum computers, which follow Art. 7(4). -/
def quantumTask (acquisitionOrOperation : Bool) (p : Art74) : Task :=
  if acquisitionOrOperation then .acquisition p else .programme

/-- Statutes Art. 6: a vote of the Governing Board (absent members count as not in favour). -/
structure BoardVote where
  /-- Art. 6(2): the Union's indivisible vote (50 %). -/
  unionInFavour : Bool
  /-- Number of Participating States (equal votes, Art. 6(3) and 6(6) first stage). -/
  participatingStates : Nat
  /-- Participating States voting in favour. -/
  participatingYes : Nat
  /-- Ballot of the Participating States that are Member States, with populations (Art. 6(4)). -/
  memberStates : Ballot
  /-- Committed contributions of all Participating States to the machine or gigafactory. -/
  contributions : Nat
  /-- Contributions of the Participating States voting in favour. -/
  contributionsYes : Nat

/-- Statutes Art. 6(4) and (5a): the Union plus at least 55 % of the Member States comprising at
least 65 % of their population (Assumption 14). -/
def qmvOk (v : BoardVote) : Bool :=
  v.unionInFavour &&
    decide (100 * EuLaw.Institutions.yesCount v.memberStates ≥
      55 * EuLaw.Institutions.members v.memberStates) &&
    decide (100 * EuLaw.Institutions.yesPop v.memberStates ≥
      65 * EuLaw.Institutions.totalPop v.memberStates)

/-- Statutes Art. 6(5) and (5b) (Assumption 13): the Union holds as many votes as all
contributions together; 75 % of all votes are needed. -/
def weightedOk (v : BoardVote) : Bool :=
  decide (100 * ((if v.unionInFavour then v.contributions else 0) + v.contributionsYes) ≥
    75 * (2 * v.contributions))

/-- Statutes Art. 6(3) to (6): whether the Governing Board adopts a decision on a task. -/
def boardAdopts (t : Task) (v : BoardVote) : Bool :=
  match ruleFor t with
  | .general => v.unionInFavour && decide (100 * v.participatingYes ≥ 50 * v.participatingStates)
  | .qmv => qmvOk v
  | .weighted => weightedOk v
  | .twoStage =>
    (v.unionInFavour && decide (100 * v.participatingYes ≥ 55 * v.participatingStates)) &&
      qmvOk v

/-- Statutes Art. 6(2) to (6): no decision can be adopted against the Union (for the weighted
rule, provided there are contributions and the States in favour hold at most all of them). -/
theorem union_veto (t : Task) (v : BoardVote) (hu : v.unionInFavour = false)
    (hc : 0 < v.contributions) (hy : v.contributionsYes ≤ v.contributions) :
    boardAdopts t v = false := by
  unfold boardAdopts
  cases ruleFor t <;> simp [qmvOk, weightedOk, hu] <;> omega

/-- Statutes Art. 6(5) and (5b): with the Union in favour, the weighted rule requires
Participating States holding half of the contributions. -/
theorem weighted_iff (v : BoardVote) (hu : v.unionInFavour = true) :
    weightedOk v = true ↔ v.contributions ≤ 2 * v.contributionsYes := by
  simp only [weightedOk, hu, ite_true, decide_eq_true_eq]
  omega

/-- Statutes Art. 6(3) and (6): a decision passing the two-stage rule would pass the general
rule (55 % of the Participating States is more than 50 %). -/
theorem twoStage_imp_general (v : BoardVote) (h : boardAdopts .programme v = true) :
    boardAdopts .general v = true := by
  simp only [boardAdopts, ruleFor, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1.1, by omega⟩

/-- Statutes Art. 6(4) and (6): a decision passing the two-stage rule also passes the qualified
majority. -/
theorem twoStage_imp_qmv (v : BoardVote) (h : boardAdopts .programme v = true) :
    boardAdopts (.acquisition .a) v = true := by
  simp only [boardAdopts, ruleFor, Bool.and_eq_true] at *
  exact h.2

/-! ## Evaluation, winding-up, reimbursement rates, repeal -/

/-- Statutes Art. 23(1) and (2): the winding-up is triggered at the end of the period of Art. 1
or when the Union or all other members withdraw. -/
def windingUpTriggered (d : Date) (unionWithdrew allOthersWithdrew : Bool) : Bool :=
  decide (endOfPeriod < d) || unionWithdrew || allOthersWithdrew

/-- Art. 24(8): the final evaluation is due within six months after the winding-up, and at the
latest two years after the triggering of the winding-up procedure. -/
def finalEvaluationDeadline (trigger windingUp : Date) : Date :=
  let a := windingUp.addMonths 6
  let b := trigger.addMonths 24
  if a ≤ b then a else b

/-- Art. 24(8): the deadline is never later than two years after the triggering. -/
theorem finalEvaluation_le_two_years (t w : Date) :
    finalEvaluationDeadline t w ≤ t.addMonths 24 := by
  unfold finalEvaluationDeadline
  by_cases h : w.addMonths 6 ≤ t.addMonths 24
  · simp only [h, ite_true]
  · simp only [h, ite_false]
    exact Nat.le_refl _

/-- Art. 24(8): the deadline is never later than six months after the winding-up. -/
theorem finalEvaluation_le_six_months (t w : Date) :
    finalEvaluationDeadline t w ≤ w.addMonths 6 := by
  unfold finalEvaluationDeadline
  by_cases h : w.addMonths 6 ≤ t.addMonths 24
  · simp only [h, ite_true]
    exact Nat.le_refl _
  · simp only [h, ite_false]
    show (t.addMonths 24).toDays ≤ (w.addMonths 6).toDays
    have : ¬ (w.addMonths 6).toDays ≤ (t.addMonths 24).toDays := h
    omega

/-- Art. 34(2): actions of the quantum pillar funded under Horizon Europe up to TRL 5 are funded
at 100 % (bp); otherwise the rate is set in the work programme (Art. 34(1)). -/
def quantumRateBp (trl : Nat) : Option Nat := if trl ≤ 5 then some 10000 else none

/-- Art. 38(1): actions initiated under Regulation 2018/1488 (including those from its annual
implementation plans) remain governed by it until completion. -/
def governedBy2018 (initiatedUnder2018 : Bool) : Bool := initiatedUnder2018

end EuLaw.Programmes.EuroHPC
