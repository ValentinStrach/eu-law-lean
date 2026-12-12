import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2021/692: the Citizens, Equality, Rights and Values Programme (CERV)

Source: Regulation (EU) 2021/692 of the European Parliament and of the Council of 28 April 2021
establishing the Citizens, Equality, Rights and Values Programme and repealing Regulation (EU)
No 1381/2013 and Council Regulation (EU) No 390/2014, OJ L 156, 5.5.2021, p. 1,
<http://publications.europa.eu/resource/celex/32021R0692>, text retrieved from CELLAR on
10 December 2026.

## Legal status on 10 December 2026

* In force and applicable. CELLAR lists a single consolidated version, 02021R0692-20210505 (the
  original text): the Regulation has never been amended.
* Its programme period is 1 January 2021 to 31 December 2027 (Art. 1, Art. 7(1)), with
  possible management assistance for actions unfinished at the end of 2027 (Art. 24(3)).
  The evaluation duties run until 31 December 2031 (Art. 17(3)).
* The programme-specific adjustment that Art. 7(2) refers to, Art. 5 of and Annex II to the MFF
  Regulation (EU, Euratom) 2020/2093, was amended by Council Regulation (EU, Euratom) 2024/765
  (MFF mid-term revision). In the consolidated MFF text 02020R2093-20260424, "Rights and Values"
  keeps a total additional allocation of EUR 800 million in 2018 prices, with a distribution key
  of 7,27 % for 2022 to 2024 and 8,36 % for 2025 to 2027 (out of a total of EUR 10 155 million).
  So Art. 7(2) is unaffected in amount.
* Pending, not modelled: the Commission proposal COM(2025) 550 of 16 July 2025 (procedure
  2025/0550(COD)) for an "AgoraEU" programme 2028 to 2034, which would merge Creative Europe and
  CERV (as the "CERV+" strand) and repeal Regulations (EU) 2021/692 and 2021/818. It was still in
  Council and Parliament negotiation in 2026.
* Financial Regulation: [Regulation 2018/1046](https://eur-lex.europa.eu/eli/reg/2018/1046/oj/eng)
  was recast by [Regulation 2024/2509](https://eur-lex.europa.eu/eli/reg/2024/2509/oj/eng).
  Under Art. 279 and Annex II, the provisions on co-financing, no-profit and non-retroactivity
  now correspond to Arts. 193, 195 and 196 respectively. The timing rules were checked against
  both texts and [CERV](https://eur-lex.europa.eu/eli/reg/2021/692/oj/eng) on 12 December 2026.

## Correction to the task brief

The Regulation itself sets no co-financing rate: there is no "up to 90 %" provision in its text.
Rates are set by the work programmes (Art. 15) and the calls, under the co-financing principle of
the Financial Regulation. The 2026-2027 CERV work programme (Commission annex of December 2025)
mostly uses lump sums computed on the estimated budget at a funding rate of 90 % in several calls;
other calls use other rates (one call at 94 %). This was read in secondary summaries and call
fiches, not checked in the annex itself, so the rate is a parameter here, with 90 % as the usual
example.

## Provisions modelled

* Art. 2(2): the four specific objectives and strands (Union values; equality, rights and gender
  equality; citizens' engagement and participation; Daphne).
* Art. 7(1): financial envelope EUR 641 705 000 in current prices, for 1 January 2021 to
  31 December 2027.
* Art. 7(2): additional allocation of EUR 800 000 000 in 2018 prices (MFF programme-specific
  adjustment). Different price bases: the two amounts are never added here.
* Art. 7(3): indicative split of the envelope: (a) EUR 297 366 097, 46,34 %; (b) (b) and (d)
  objectives EUR 169 410 120, 26,4 %; (c) EUR 174 928 783, 27,26 %. Checked: the three amounts
  sum exactly to the envelope and each is exactly its percentage of it.
* Art. 7(4): split of the additional allocation: (a) 43,00 %, up to EUR 344 000 000; (b) 23,07 %,
  up to EUR 184 560 000; (c) 23,93 %, up to EUR 191 440 000; (d) 10,00 %, up to EUR 80 000 000 for
  any objective. Checked: they sum to EUR 800 000 000 and 100 %.
* Art. 7(5): within 7(3)(a), (b) and 7(4)(a), (b), at least 50 % for activities of civil society
  organisations, of which at least 40 % for local and regional ones.
* Art. 7(6): within 7(3)(b) and 7(4)(b), at least 40 % for gender-based violence and at least
  15 % for women's rights and gender equality.
* Art. 7(7): within 7(3)(c) and 7(4)(c), at least 65 % for democratic participation and 15 % for
  remembrance.
* Art. 7(8): the Commission may not depart from the percentages of Art. 7(6) and 7(7) by more
  than ten percentage points (not those of Art. 7(5)).
* Art. 7(10): limited start-up derogation for costs incurred before submission from 1 January
  2021. The beginning of the programme alone does not establish eligibility.
* Art. 7(11): resources transferred from shared management are used for the benefit of the
  Member State concerned.
* Art. 8: third countries that may be associated; the four conditions of a specific agreement
  for "other third countries".
* Art. 13(1): cumulative funding: no double funding of the same costs, total not above the
  eligible costs. Art. 13(2): Seal of Excellence (three cumulative conditions).
* Art. 14: eligible entities; entities of associated third countries are excluded from the
  Union values strand; Art. 14(3): operating grant to Equinet without a call, only under the
  7(3)(b) and 7(4)(b) amounts.
* Art. 17: interim evaluation no later than four years after the start of implementation; final
  evaluation no later than four years after the end of the period of Art. 1.
* Art. 18: delegation until 31 December 2027; objection period of two months, extendable by two.
* Arts. 23 to 25: repeal of Regulations 1381/2013 and 390/2014 from 1 January 2021, old rules
  continue for actions initiated under them; entry into force on publication (5 May 2021), applies
  retroactively from 1 January 2021; appropriations beyond 2027 for actions not completed.

## Arithmetic and assumptions

* Amounts are natural numbers of euros. Percentages of the Regulation have at most two decimals,
  so they are written in basis points (1 % = 100 bp). A share `bp` of `x` is `x * bp / 10000`,
  rounded down; every Art. 7(3) and 7(4) amount is exact, without rounding (theorems below).
* Minimum shares are checked without division: "at least p % of x" is `100 * a ≥ p * x`.
* Art. 7(7) reads "at least 65 % ... and 15 % to remembrance activities". The "at least" is read
  as governing both figures, so 15 % is a floor too. The other reading (15 % as a target from
  which Art. 7(8) allows a departure of ten points either way, so 5 % to 25 %) is
  `remembranceTargetReading`; both are modelled and compared.
* Art. 7(8) is read as lowering each floor of Art. 7(6) and 7(7) by ten percentage points
  (40 to 30, 15 to 5, 65 to 55, 15 to 5): "depart" from a minimum can only mean falling below it.
* Art. 7(5) "of which at least 40 %" is read as 40 % of the civil society amount.
* Art. 17(2): the start of implementation is taken as 1 January 2021 (the date of application,
  Art. 25), and "four years after" is computed with Reg. 1182/71 Art. 3(2)(c), without the
  Art. 3(4) extension (it is a deadline for the Commission's own act, not a period for a party).
  Art. 17(3) runs from 31 December 2027.
* Whether a country has concluded an association agreement, or an entity is established in a
  given place, is an input.

Not modelled: the content of the activities of Annex I and of the indicators of Annex II (only
named), the Civil Dialogue Group (Art. 11), the committee procedure (Art. 22), visibility
(Art. 20), contact points (Art. 21), the award criteria of Title VIII of the Financial Regulation.
-/

namespace EuLaw.Programmes.CERV

open EuLaw.Time

/-! ## Strands and objectives (Art. 2(2)) -/

/-- Art. 2(2): the four specific objectives, each corresponding to a strand. -/
inductive Strand where
  /-- Art. 2(2)(a), Art. 3: Union values. -/
  | unionValues
  /-- Art. 2(2)(b), Art. 4: equality, rights and gender equality. -/
  | equalityRights
  /-- Art. 2(2)(c), Art. 5: citizens' engagement and participation. -/
  | citizens
  /-- Art. 2(2)(d), Art. 6: Daphne (fighting violence, including gender-based violence). -/
  | daphne
  deriving DecidableEq, Repr

/-- The budget lines of Art. 7(3) and 7(4): point (a) for Union values, point (b) for the
    objectives in points (b) and (d) of Art. 2(2) together, point (c) for citizens, and (only in
    Art. 7(4)) point (d) for any objective. -/
inductive Line where
  | a
  | b
  | c
  | d
  deriving DecidableEq, Repr

/-- The line of Art. 7(3) or 7(4)(a) to (c) that finances a strand: equality and Daphne share
    line (b). -/
def Strand.line : Strand → Line
  | .unionValues => .a
  | .equalityRights => .b
  | .daphne => .b
  | .citizens => .c

/-- Art. 7(4)(d): the line that may finance a strand: its own line or, for the additional
    allocation, line (d) for any objective. -/
def mayFinance (additional : Bool) (s : Strand) (l : Line) : Bool :=
  l == s.line || (additional && l == .d)

/-! ## Programme period, entry into force and application (Arts. 1, 7(1), 25) -/

/-- Art. 7(1): first day of the programme period. -/
def periodStart : Date := ⟨2021, 1, 1⟩
/-- Art. 7(1): last day of the programme period. -/
def periodEnd : Date := ⟨2027, 12, 31⟩
/-- Art. 25: entry into force on the day of publication in the OJ (OJ L 156, 5.5.2021). -/
def entryIntoForce : Date := ⟨2021, 5, 5⟩
/-- Art. 25: applies from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 7(1): whether a day falls in the programme period. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-! ## Budget (Art. 7(1) to 7(4)) -/

/-- Art. 7(1): the financial envelope, in euros, current prices. -/
def envelope : Nat := 641705000

/-- Art. 7(2): the additional allocation, in euros, 2018 prices (MFF Annex II, "Rights and
    Values", unchanged by Regulation 2024/765). -/
def additional : Nat := 800000000

/-- A share of an amount, in basis points, rounded down. -/
def share (x bp : Nat) : Nat := x * bp / 10000

/-- Art. 7(3): indicative amounts within the envelope, in euros. -/
def envelopeAmount : Line → Nat
  | .a => 297366097
  | .b => 169410120
  | .c => 174928783
  | .d => 0

/-- Art. 7(3): the percentages stated, in basis points (46,34 %, 26,4 %, 27,26 %). -/
def envelopeBp : Line → Nat
  | .a => 4634
  | .b => 2640
  | .c => 2726
  | .d => 0

/-- Art. 7(4): maximum amounts within the additional allocation, in euros. -/
def additionalAmount : Line → Nat
  | .a => 344000000
  | .b => 184560000
  | .c => 191440000
  | .d => 80000000

/-- Art. 7(4): the percentages stated, in basis points (43 %, 23,07 %, 23,93 %, 10 %). -/
def additionalBp : Line → Nat
  | .a => 4300
  | .b => 2307
  | .c => 2393
  | .d => 1000

/-- The lines, for sums. -/
def lines : List Line := [.a, .b, .c, .d]

/-- Art. 7(3): the three indicative amounts add up exactly to the envelope of Art. 7(1). -/
theorem envelope_split_sum : (lines.map envelopeAmount).sum = envelope := by decide

/-- Art. 7(3): the stated percentages add up to 100 %. -/
theorem envelope_bp_sum : (lines.map envelopeBp).sum = 10000 := by decide

/-- Art. 7(3): each amount is exactly its stated percentage of the envelope (no rounding). -/
theorem envelope_amount_exact (l : Line) :
    envelopeAmount l = share envelope (envelopeBp l) ∧
    envelopeAmount l * 10000 = envelope * envelopeBp l := by
  cases l <;> decide

/-- Art. 7(4): the four amounts add up to the additional allocation of Art. 7(2). -/
theorem additional_split_sum : (lines.map additionalAmount).sum = additional := by decide

/-- Art. 7(4): the stated percentages add up to 100 %. -/
theorem additional_bp_sum : (lines.map additionalBp).sum = 10000 := by decide

/-- Art. 7(4): each amount is exactly its stated percentage of EUR 800 million. -/
theorem additional_amount_exact (l : Line) :
    additionalAmount l = share additional (additionalBp l) ∧
    additionalAmount l * 10000 = additional * additionalBp l := by
  cases l <;> decide

/-- Art. 7(3) and 7(4): the Union values line (a) is the largest in both. -/
theorem line_a_largest (l : Line) :
    envelopeAmount l ≤ envelopeAmount .a ∧ additionalAmount l ≤ additionalAmount .a := by
  cases l <;> decide

/-- Art. 7(4): the additional allocation is "up to" the amounts; a planned use of the additional
    allocation respects it when no line exceeds its maximum. -/
def withinAdditional (use : Line → Nat) : Bool :=
  lines.all (fun l => use l ≤ additionalAmount l)

/-- A plan within the Art. 7(4) maxima never uses more than the additional allocation. -/
theorem withinAdditional_total (use : Line → Nat) (h : withinAdditional use = true) :
    (lines.map use).sum ≤ additional := by
  simp [withinAdditional, lines] at h
  simp [lines, additional, additionalAmount] at *
  omega

/-! ## Minimum shares (Art. 7(5) to 7(8)) -/

/-- Art. 7(5): use of an amount under line (a) or (b): total, the part for activities of civil
    society organisations, and within it the part for local and regional ones. -/
structure CsoUse where
  total : Nat
  cso : Nat
  localRegional : Nat
  deriving Repr

/-- Art. 7(5): at least 50 % to civil society organisations, of which at least 40 % to local and
    regional ones. No tolerance: Art. 7(8) concerns only paragraphs 6 and 7. -/
def CsoUse.complies (u : CsoUse) : Bool :=
  u.cso ≤ u.total && u.localRegional ≤ u.cso &&
  100 * u.cso ≥ 50 * u.total && 100 * u.localRegional ≥ 40 * u.cso

/-- Art. 7(5): a compliant use gives at least 20 % of the line to local and regional civil
    society organisations (40 % of at least 50 %). -/
theorem cso_localRegional_floor (u : CsoUse) (h : u.complies = true) :
    100 * u.localRegional ≥ 20 * u.total := by
  simp [CsoUse.complies] at h
  omega

/-- Art. 7(8): the tolerance in percentage points. -/
def tolerance : Nat := 10

/-- Art. 7(6) and 7(7), with Art. 7(8): a floor of `p` % may be undershot by at most ten points;
    the effective floor is `p - 10`. -/
def effectiveFloor (p : Nat) : Nat := p - tolerance

/-- At least `p` % of `x` (exact, no division). -/
def atLeastPct (a x p : Nat) : Bool := 100 * a ≥ p * x

/-- Art. 7(6): use of the line (b) amount (equality and Daphne): part for gender-based violence
    and part for women's rights and gender equality. -/
structure EqualityUse where
  total : Nat
  genderViolence : Nat
  womensRights : Nat
  deriving Repr

/-- Art. 7(6) as such: at least 40 % and at least 15 %. -/
def EqualityUse.meetsNominal (u : EqualityUse) : Bool :=
  u.genderViolence + u.womensRights ≤ u.total &&
  atLeastPct u.genderViolence u.total 40 && atLeastPct u.womensRights u.total 15

/-- Art. 7(6) with Art. 7(8): at least 30 % and at least 5 %. -/
def EqualityUse.complies (u : EqualityUse) : Bool :=
  u.genderViolence + u.womensRights ≤ u.total &&
  atLeastPct u.genderViolence u.total (effectiveFloor 40) &&
  atLeastPct u.womensRights u.total (effectiveFloor 15)

/-- Art. 7(7): use of the line (c) amount: democratic participation and remembrance. -/
structure CitizensUse where
  total : Nat
  democratic : Nat
  remembrance : Nat
  deriving Repr

/-- Art. 7(7) as such (floor reading): at least 65 % and at least 15 %. -/
def CitizensUse.meetsNominal (u : CitizensUse) : Bool :=
  u.democratic + u.remembrance ≤ u.total &&
  atLeastPct u.democratic u.total 65 && atLeastPct u.remembrance u.total 15

/-- Art. 7(7) with Art. 7(8) (floor reading): at least 55 % and at least 5 %. -/
def CitizensUse.complies (u : CitizensUse) : Bool :=
  u.democratic + u.remembrance ≤ u.total &&
  atLeastPct u.democratic u.total (effectiveFloor 65) &&
  atLeastPct u.remembrance u.total (effectiveFloor 15)

/-- Art. 7(7) with Art. 7(8), other reading: 15 % is a target for remembrance, from which the
    Commission may depart by ten points either way (5 % to 25 %). -/
def CitizensUse.remembranceTargetReading (u : CitizensUse) : Bool :=
  u.democratic + u.remembrance ≤ u.total &&
  atLeastPct u.democratic u.total (effectiveFloor 65) &&
  atLeastPct u.remembrance u.total (15 - tolerance) &&
  100 * u.remembrance ≤ (15 + tolerance) * u.total

/-- Art. 7(8): the nominal shares of Art. 7(6) satisfy the relaxed ones. -/
theorem equality_nominal_complies (u : EqualityUse) (h : u.meetsNominal = true) :
    u.complies = true := by
  simp [EqualityUse.meetsNominal, EqualityUse.complies, atLeastPct, effectiveFloor,
    tolerance] at *
  omega

/-- Art. 7(8): the nominal shares of Art. 7(7) satisfy the relaxed ones. -/
theorem citizens_nominal_complies (u : CitizensUse) (h : u.meetsNominal = true) :
    u.complies = true := by
  simp [CitizensUse.meetsNominal, CitizensUse.complies, atLeastPct, effectiveFloor,
    tolerance] at *
  omega

/-- Art. 7(6) and 7(8): a compliant use of line (b) gives at least 30 % to gender-based
    violence and at least 35 % in total to the two earmarked purposes. -/
theorem equality_floor (u : EqualityUse) (h : u.complies = true) :
    100 * u.genderViolence ≥ 30 * u.total ∧
    100 * (u.genderViolence + u.womensRights) ≥ 35 * u.total := by
  simp [EqualityUse.complies, atLeastPct, effectiveFloor, tolerance] at h
  omega

/-- Art. 7(7) and 7(8): the two readings agree up to 25 %; the target reading additionally caps
    remembrance at 25 %. -/
theorem target_reading_stricter (u : CitizensUse) (h : u.remembranceTargetReading = true) :
    u.complies = true := by
  simp [CitizensUse.remembranceTargetReading, CitizensUse.complies, atLeastPct,
    effectiveFloor, tolerance] at *
  omega

/-- The floors of Art. 7(6) and 7(7) leave room for other activities: their sum is below 100 %,
    both nominally (55 % and 80 %) and after Art. 7(8) (35 % and 60 %). -/
theorem floors_feasible :
    40 + 15 < 100 ∧ 65 + 15 < 100 ∧
    effectiveFloor 40 + effectiveFloor 15 = 35 ∧ effectiveFloor 65 + effectiveFloor 15 = 60 := by
  decide

/-- Art. 7(5) has no tolerance: 45 % to civil society fails Art. 7(5), while a 45 % departure of
    the same size under Art. 7(6) (35 % to gender-based violence) is allowed. -/
theorem cso_no_tolerance :
    (CsoUse.complies ⟨100, 45, 45⟩ = false) ∧
    (EqualityUse.complies ⟨100, 35, 10⟩ = true) := by decide

/-! ## Grants, co-financing and cumulative funding (Arts. 12, 13; Financial Regulation) -/

/-- Financial Regulation (2024/2509) Art. 193 and the work programme: the Union grant for an
    action, as a rate in percent of the eligible costs, rounded down. The rate (typically 90 %
    in CERV calls) is fixed by the work programme, not by Regulation 2021/692. -/
def grant (eligibleCosts rate : Nat) : Nat := eligibleCosts * rate / 100

/-- Co-financing: with a rate of at most 100 %, the grant never exceeds the eligible costs. -/
theorem grant_le_costs (c r : Nat) (hr : r ≤ 100) : grant c r ≤ c := by
  unfold grant
  have : c * r ≤ c * 100 := Nat.mul_le_mul_left c hr
  have h2 : c * r / 100 ≤ c * 100 / 100 := Nat.div_le_div_right this
  simpa using h2

/-- A higher rate never gives a smaller grant. -/
theorem grant_mono_rate (c : Nat) {r s : Nat} (h : r ≤ s) : grant c r ≤ grant c s :=
  Nat.div_le_div_right (Nat.mul_le_mul_left c h)

/-- Larger eligible costs never give a smaller grant. -/
theorem grant_mono_costs {c d : Nat} (r : Nat) (h : c ≤ d) : grant c r ≤ grant d r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right r h)

/-- At 90 %, the beneficiary's own share is at least 10 % of the eligible costs. -/
theorem own_share_90 (c : Nat) : 10 * c ≤ 100 * (c - grant c 90) := by
  unfold grant
  omega

/-- Art. 13(1): a contribution to an action from a Union programme, with the identifiers of the
    costs it covers. -/
structure Contribution where
  programme : String
  amount : Nat
  costs : List Nat
  deriving Repr

/-- No two contributions cover the same cost item. -/
def disjointCosts : List Contribution → Bool
  | [] => true
  | c :: cs => cs.all (fun d => c.costs.all (fun k => !d.costs.contains k)) && disjointCosts cs

/-- Art. 13(1): cumulative funding is allowed if the contributions do not cover the same costs
    and their total does not exceed the total eligible costs. -/
def cumulativeOk (eligibleCosts : Nat) (cs : List Contribution) : Bool :=
  disjointCosts cs && (cs.map (·.amount)).sum ≤ eligibleCosts

/-- An element of a list of natural numbers is at most its sum. -/
theorem le_sum_of_mem {l : List Nat} {x : Nat} (h : x ∈ l) : x ≤ l.sum := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    simp only [List.sum_cons]
    cases h with
    | head => omega
    | tail _ h' => have := ih h'; omega

/-- Art. 13(1): under allowed cumulative funding, no single contribution exceeds the eligible
    costs. -/
theorem cumulative_each_le (e : Nat) (cs : List Contribution) (h : cumulativeOk e cs = true)
    (c : Contribution) (hc : c ∈ cs) : c.amount ≤ e := by
  simp only [cumulativeOk, Bool.and_eq_true, decide_eq_true_eq] at h
  have : c.amount ≤ (cs.map (·.amount)).sum :=
    le_sum_of_mem (List.mem_map_of_mem hc)
  omega

/-- Art. 13(2): an action evaluated under the Programme. -/
structure Proposal where
  assessedInCall : Bool
  meetsMinimumQuality : Bool
  notFundedForBudget : Bool
  deriving Repr

/-- Art. 13(2): Seal of Excellence: the three cumulative conditions for support from the ERDF or
    the ESF+ (Art. 73(4) of the Common Provisions Regulation). -/
def sealOfExcellence (p : Proposal) : Bool :=
  p.assessedInCall && p.meetsMinimumQuality && p.notFundedForBudget

/-- Art. 13(2): a proposal below the minimum quality never gets the seal. -/
theorem seal_requires_quality (p : Proposal) (h : p.meetsMinimumQuality = false) :
    sealOfExcellence p = false := by
  simp [sealOfExcellence, h]

/-- Art. 7(10): the date comparison alone. It is also used for emergency assistance under a
    separate instrument. It does not establish a right to use the CERV derogation. -/
def costDateFloor (incurred application : Date) : Bool :=
  decide (application ≤ incurred) || decide (periodStart ≤ incurred)

/-- Art. 7(10), recital 27 and Financial Regulation Art. 196(2) to (4) (formerly Art. 193).
    The action's status is assessed at award. For ongoing actions, the applicant must have
    demonstrated the need to begin before signature. The limited continuity exception requires
    a duly justified case at programme start. Its end date is not fixed by Art. 7(10). -/
inductive GrantTiming where
  | prospectiveAction
  | ongoingAction (earlyStartNecessary continuityExceptionApplies : Bool)
  | completedAction
  | operatingGrant (financialYearStart : Date)
  deriving Repr

/-- Art. 7(10) and Financial Regulation Art. 196(2)(a), (3) and (4): timing screen for a cost
    of an otherwise supported CERV action or operating grant. Only an ongoing action can use
    the limited continuity exception. The separate extreme-urgency exception in Art. 196(2)(b),
    grant signature and payment deadlines and other grant conditions are outside this test. -/
def costEligibleInTime (incurred application : Date) (timing : GrantTiming) : Bool :=
  match timing with
  | .prospectiveAction => decide (application ≤ incurred)
  | .ongoingAction necessary exception =>
    necessary && costDateFloor incurred application && (decide (application ≤ incurred) || exception)
  | .completedAction => false
  | .operatingGrant start => decide (application ≤ incurred ∧ start ≤ incurred)

/-- Art. 7(10), recital 27: for a cost before submission the CERV exception requires an
    unfinished action, demonstrated need, a justified start-up case and the date floor. -/
theorem pre_application_iff (incurred application : Date) (timing : GrantTiming)
    (early : incurred < application) :
    costEligibleInTime incurred application timing = true ↔
      timing = .ongoingAction true true ∧ periodStart ≤ incurred := by
  have h : ¬ (application ≤ incurred) := Nat.not_le.mpr early
  cases timing with
  | ongoingAction need limited =>
    cases need <;> cases limited <;> simp [costEligibleInTime, costDateFloor, h]
  | _ => simp [costEligibleInTime, h]

/-- Art. 7(10): no pre-application cost may use the exception before 1 January 2021. -/
theorem no_cost_before_2021 (incurred application : Date) (timing : GrantTiming)
    (h1 : incurred < periodStart) (h2 : incurred < application) :
    costEligibleInTime incurred application timing = false := by
  have h : ¬ (periodStart ≤ incurred) := Nat.not_le.mpr h1
  apply Bool.eq_false_iff.mpr
  intro accepted
  exact h ((pre_application_iff incurred application timing h2).mp accepted).2

/-! ## Association of third countries (Art. 8) -/

/-- Art. 8: kinds of country. -/
inductive CountryKind where
  | memberState
  /-- Art. 8(a): EFTA members which are members of the EEA. -/
  | eeaEfta
  /-- Art. 8(b): acceding countries, candidate countries and potential candidates. -/
  | candidate
  /-- Art. 8(c): European Neighbourhood Policy countries. -/
  | neighbourhood
  /-- Art. 8(d): other third countries. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(d)(i) to (iv): the content of a specific agreement with another third country. -/
structure Agreement where
  /-- (i) fair balance of contributions and benefits. -/
  fairBalance : Bool
  /-- (ii) conditions of participation, including financial contributions. -/
  conditions : Bool
  /-- (iii) no decision-making power for the third country. -/
  noDecisionPower : Bool
  /-- (iv) the Union's rights to sound financial management and protection of its financial
      interests (see also Art. 19: access for OLAF and the Court of Auditors). -/
  protectsFinancialInterests : Bool
  deriving Repr

/-- Art. 8(d): all four conditions. -/
def Agreement.valid (a : Agreement) : Bool :=
  a.fairBalance && a.conditions && a.noDecisionPower && a.protectsFinancialInterests

/-- A third country and the state of its participation arrangements. -/
structure Country where
  kind : CountryKind
  /-- For (a): participation under the EEA Agreement; for (b) and (c): an agreement or
      Association Council decision with the specific conditions in force. -/
  arrangementInForce : Bool
  /-- For (d): the specific agreement, if any. -/
  agreement : Option Agreement
  deriving Repr

/-- Art. 8: whether a third country is associated to the Programme. -/
def associated (c : Country) : Bool :=
  match c.kind with
  | .memberState => false
  | .eeaEfta | .candidate | .neighbourhood => c.arrangementInForce
  | .other => match c.agreement with
    | some a => a.valid
    | none => false

/-- Art. 8(d)(iii): an agreement giving the third country decision-making power never
    associates it. -/
theorem decisionPower_excludes (c : Country) (a : Agreement) (hk : c.kind = .other)
    (ha : c.agreement = some a) (hd : a.noDecisionPower = false) : associated c = false := by
  simp [associated, hk, ha, Agreement.valid, hd]

/-! ## Eligible entities (Art. 14) -/

/-- Art. 14(2): where, or how, a legal entity is established. -/
inductive Establishment where
  | memberState
  /-- An overseas country or territory linked to a Member State. -/
  | oct
  /-- A third country associated to the Programme (Art. 8). -/
  | associatedThirdCountry
  /-- A third country not associated. -/
  | otherThirdCountry
  /-- Art. 14(2)(b): created under Union law. -/
  | unionLaw
  /-- Art. 14(2)(b): an international organisation. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- Art. 14(2): eligibility of a legal entity for funding under a strand (in addition to
    Art. 197 of the Financial Regulation, not modelled). -/
def eligible (e : Establishment) (s : Strand) : Bool :=
  match e with
  | .memberState | .oct | .unionLaw | .internationalOrganisation => true
  | .associatedThirdCountry => s != .unionValues
  | .otherThirdCountry => false

/-- Art. 14(2)(a)(ii): entities of associated third countries are excluded from the Union
    values strand only. -/
theorem associated_excluded_iff (s : Strand) :
    eligible .associatedThirdCountry s = false ↔ s = .unionValues := by
  cases s <;> decide

/-- Art. 14(2): Union values grants go only to entities in Member States or OCTs, Union-law
    entities and international organisations. -/
theorem unionValues_eligible (e : Establishment) :
    eligible e .unionValues = true ↔
      e = .memberState ∨ e = .oct ∨ e = .unionLaw ∨ e = .internationalOrganisation := by
  cases e <;> decide

/-- Art. 14(3): an operating grant to Equinet may be awarded without a call for proposals, only
    from line (b) of Art. 7(3) or 7(4). Other grants need a call (as a rule under the Financial
    Regulation; its exceptions are not modelled). -/
def withoutCallAllowed (isEquinet operating : Bool) (l : Line) : Bool :=
  isEquinet && operating && l == .b

theorem equinet_only_line_b (l : Line) (h : withoutCallAllowed true true l = true) : l = .b := by
  cases l <;> simp_all [withoutCallAllowed]

/-! ## Shared management transfers (Art. 7(11)) -/

/-- Art. 7(11): resources transferred from a Member State's shared management allocation are
    used for the benefit of that Member State. -/
def transferUseOk (fromState beneficiaryState : String) : Bool := fromState == beneficiaryState

/-! ## Evaluation and delegated acts (Arts. 17 and 18) -/

/-- Art. 17(2): the interim evaluation is due no later than four years after the start of
    implementation (1 January 2021 assumed): Reg. 1182/71 Art. 3(2)(c) gives 1 January 2025. -/
def interimDeadline (start : Date := periodStart) : Date :=
  Date.ofDays ((Reg1182_71.Period.years 4).lastDay start)

/-- Art. 17(3): the final evaluation is due no later than four years after the end of the period
    of Art. 1: 31 December 2031. -/
def finalDeadline : Date := Date.ofDays ((Reg1182_71.Period.years 4).lastDay periodEnd)

/-- Art. 18(2): the power to adopt delegated acts expires on 31 December 2027. -/
def delegationEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 18(2): whether the Commission may adopt a delegated act on a day. -/
def mayAdoptDelegated (d : Date) : Bool := decide (d ≤ delegationEnd)

/-- Art. 18(6): last day of the objection period, two months after notification, four if the
    Parliament or the Council extends it (Reg. 1182/71, with public holidays `hol`). -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 18(6): a delegated act enters into force on a day if no objection was expressed and
    either the objection period has expired, or both institutions said they would not object. -/
def delegatedInForce (hol : List Date) (notified : Date) (extended objection bothNoObjection :
    Bool) (d : Date) : Bool :=
  !objection && (bothNoObjection || decide (objectionEnd hol notified extended < d.toDays))

/-- Art. 18(6): an objection always prevents entry into force. -/
theorem objection_blocks (hol : List Date) (n : Date) (e b : Bool) (d : Date) :
    delegatedInForce hol n e true b d = false := by
  simp [delegatedInForce]

/-! ## Repeal and transition (Arts. 23 and 24) -/

/-- The legal basis under which an action was initiated. -/
inductive Basis where
  /-- Regulation (EU) No 1381/2013 (Rights, Equality and Citizenship Programme 2014-2020). -/
  | rec1381
  /-- Council Regulation (EU) No 390/2014 ("Europe for Citizens" 2014-2020). -/
  | efc390
  /-- This Regulation. -/
  | cerv
  deriving DecidableEq, Repr

/-- Arts. 23 and 24(1): the rules governing an action: the repealed Regulations continue to
    apply to actions initiated under them until closure; new actions follow this Regulation. -/
def governingRules (b : Basis) : Basis := b

/-- Art. 23: the predecessor Regulations are repealed from 1 January 2021; no new action may be
    initiated under them from that day. -/
def mayInitiate (b : Basis) (d : Date) : Bool :=
  match b with
  | .cerv => inPeriod d
  | .rec1381 | .efc390 => decide (d < periodStart)

/-- Art. 24(3): appropriations after 2027 may cover only the technical and administrative
    assistance expenses of Art. 7(9), for managing actions not completed by 31 December 2027. -/
def post2027AppropriationOk (assistanceExpense actionCompletedBy2027 : Bool) : Bool :=
  assistanceExpense && !actionCompletedBy2027

/-- Art. 23 and Art. 7(1): on no day may an action be initiated both under a predecessor
    programme and under CERV. -/
theorem initiate_exclusive (d : Date) (b : Basis) (hb : b ≠ .cerv)
    (h : mayInitiate b d = true) : mayInitiate .cerv d = false := by
  have hlt : d < periodStart := by
    cases b with
    | cerv => exact absurd rfl hb
    | rec1381 | efc390 => exact of_decide_eq_true h
  have : ¬ (periodStart ≤ d) := fun h' => absurd h' (Nat.not_le.mpr hlt)
  simp [mayInitiate, inPeriod, this]

/-- Art. 25: the Regulation applies retroactively: its date of application precedes its entry
    into force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

end EuLaw.Programmes.CERV
