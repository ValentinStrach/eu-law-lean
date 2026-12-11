import EuLawLean.Regional.CPR2021

/-!
# Regulation (EU) 2021/1056: the Just Transition Fund (JTF)

Source: Regulation (EU) 2021/1056 of the European Parliament and of the Council of 24 June 2021
establishing the Just Transition Fund, OJ L 231, 30.6.2021, p. 1, ELI
<http://data.europa.eu/eli/reg/2021/1056/oj>, corrigendum OJ L 421, 26.11.2021, p. 74. Version
used: consolidated text 02021R1056-20250920 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02021R1056-20250920>).

## Legal status on 11 December 2026

* In force since 1 July 2021 (Art. 15: day following publication on 30 June 2021).
* CELLAR records two amending acts, both included in the consolidated text used:
  * M1: Regulation (EU) 2024/795 (STEP), OJ L, 29.2.2024: Art. 2 (STEP objectives), Art. 10(4)
    (30 % exceptional pre-financing from 1 March 2024, 100 % co-financing for dedicated STEP
    priorities).
  * M2: Regulation (EU) 2025/1914 (mid-term review), OJ L, 19.9.2025: Art. 8(2)(f), (i), (p),
    (q), third and fourth subparagraphs (large enterprises, Seal of Excellence and IPCEI),
    Art. 10(5), (6), Art. 11(2)(h), (i), Art. 12(2), Annexes II and III.
  No amending act is dated after the consolidated version.
* The dates of entry into force of the amending acts (day following publication) are taken from
  the ERDF module (`ERDF.Amendment.inForce`), which records the same two acts.
* Pending proposals were not checked against their text; none is modelled.
* No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

## Corrections to the task brief

* Art. 3(2): EUR 7 500 000 000 in 2018 prices (MFF), and Art. 4(1): EUR 10 000 000 000 in 2018
  prices (European Union Recovery Instrument, EURI), as stated in the brief.
* The allocation method is not in the operative text: Annex I only lists the national
  allocations (EUR million, 2018 prices) and the shares. The consolidated text has no recitals,
  so no methodology could be read; none is modelled.
* The transfer from ERDF and ESF+ is governed by Art. 27 CPR (not read in this run); the JTF
  Regulation itself sets the cap at three times the JTF support excluding EURI (Art. 10(2)).
* Art. 9 has four exclusions: nuclear power stations, tobacco, undertakings in difficulty (with
  exceptions) and fossil fuels (with no exception, unlike Art. 7(1)(h) of the ERDF Regulation).

## Checked figures and rules

* Art. 3(2): EUR 7 500 000 000 (2018 prices), equal to `CPR2021.jtfResources`.
* Art. 4(1), (2): EUR 10 000 000 000 (2018 prices), equal to `CPR2021.jtfNgeu`; tranches 2021
  EUR 2 billion, 2022 EUR 4 billion, 2023 EUR 4 billion; EUR 15 600 000 for administrative
  expenditure; Art. 4(4): CPR decommitment rules apply; Art. 4(5): payments posted first to
  EURI commitments.
* Art. 5: increase before 31 December 2024 by Annex I shares; after it, the Green Rewarding
  Mechanism: percentage = latest / 2018 emissions of the NUTS 3 regions identified in the plans,
  100 % without reduction; share divided by percentage; rescaled to 100 %.
* Art. 6: specific amounts for islands and outermost regions with a justification.
* Art. 7: 50 % of the annual allocations without a climate-neutrality commitment; the
  non-programmed commitments of a year are decommitted in their entirety in the year after the
  first 31 December (from 2022) without the commitment.
* Art. 8(2): seventeen activities (a) to (q); ETS Annex I activities (second subparagraph);
  enterprises other than SMEs (third); Seal of Excellence and IPCEI (fourth).
* Art. 9: exclusions (a) to (d).
* Art. 10(2): transfers at most three times the JTF support excluding EURI; Art. 10(3):
  co-financing 85 %, 70 %, 50 %; Art. 10(4): 30 % exceptional pre-financing from 1 March 2024,
  100 % for dedicated STEP priorities; Art. 10(5): ERDF Art. 7a extension carried over; Art.
  10(6): 10 % threshold excluding EURI, 1,5 % pre-financing in 2026, 31 December 2030, final
  accounting year 1 July 2030 to 30 June 2031, request by 31 December 2025.
* Art. 11: plan elements (a) to (k), (h) and (i) only where that support is given; gap analysis.
* Art. 12(2): output baselines zero, milestones 2024 and targets 2029 cumulative; Art. 12(3).
* Art. 13: financial correction below 65 % of an output target, unless external factors.
* Art. 14: review by 30 June 2025. Art. 15: entry into force on 1 July 2021.
* Annex I: the 27 rows, EU-27 totals 10 000, 7 500 and 17 500 (EUR million).

## Assumptions

* Art. 5(1) applies to increases "before 31 December 2024" and Art. 5(2) to increases "after
  31 December 2024": an increase on that very day falls under neither (`increaseRule` returns
  `none`). The date of the increase is an input.
* Art. 5(2)(a): the percentage is computed in parts per million, rounded down, and at least one
  part per million (the text does not address a reduction to zero emissions, which would make
  the division of point (b) undefined). Allocations are rounded down to the euro.
* Art. 7(1): "50 %" of an odd amount is rounded down to the euro.
* Art. 7(4): commitments for year `c` relating to non-programmed allocations are decommitted in
  year `c + 2` where the commitment is not made by 31 December of year `c + 1` (from 2022).
* Art. 10(4): "the JTF allocation" includes the EURI resources of Art. 4 (the exclusion of EURI
  is stated only in Art. 10(2) and 10(6)).
* Art. 10(6): "total support from the JTF to the programme" includes EURI resources (they are
  excluded only from the 10 % threshold); "the same date in the following year" is the same day
  and month one year later.
* Art. 8(2)(p) and (q) were inserted by Regulation 2025/1914 (amendment markers of the
  consolidated text) and are available from 20 September 2025. The other routes of Art. 8 are
  modelled in their current wording, without the earlier versions.
* Annex II (template) requires "substantially below" the benchmarks for ETS operations, while
  Art. 11(2)(i), as replaced by 2025/1914, says "below": the Article is followed.
* Art. 10(6): the 1,5 % pre-financing depends only on the 10 % threshold; unlike
  `ERDF.Programme.meetsThreshold`, it requires neither the approval of the amendment nor
  submission by 31 December 2025 (the text sets these conditions only for the extension and for
  counting as a 2025 payment).
* The entry into force of the amending acts (1 March 2024 and 20 September 2025) is taken from
  the ERDF module, not read in the amending acts; it is corroborated by "as from 1 March 2024" in
  Art. 10(4) and by the date of the consolidated version, 20 September 2025.
* Amounts are in whole euros, as in `CPR2021`; rates in basis points.

Not modelled: the annual breakdown by implementing act (Arts. 3(4), 4(3)), the qualitative
content of the plans (Art. 11 is modelled as a list of elements), the common indicators of
Annex III, the allocation methodology, the proportionality of financial corrections (Art. 13).
-/

namespace EuLaw.Regional.JustTransitionFund

open EuLaw.Time
open EuLaw.Institutions (MemberState allStates)
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates (Art. 15) and amending acts -/

/-- Publication of Regulation 2021/1056: OJ L 231, 30.6.2021, p. 1 (Art. 15). -/
def publication : Date := ⟨2021, 6, 30⟩

/-- Art. 15: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 15: in force on 1 July 2021, the same day as the CPR (Regulation 2021/1060). -/
theorem inForce_eq : inForce = ⟨2021, 7, 1⟩ ∧ inForce = CPR2021.inForce := by decide

/-- The amending acts recorded in the consolidated text 02021R1056-20250920 (Arts. 2, 8, 10,
    11, 12). -/
inductive Amendment where
  /-- M1: Regulation (EU) 2024/795 (STEP): Arts. 2, 10(4). -/
  | step
  /-- M2: Regulation (EU) 2025/1914 (mid-term review): Arts. 8(2), 10(5), (6), 11(2), 12(2). -/
  | midTerm
  deriving DecidableEq, Repr

/-- The same acts amend the ERDF Regulation 2021/1058 (Arts. 10(5), 10(6)). -/
def Amendment.toERDF : Amendment → ERDF.Amendment
  | .step => .step
  | .midTerm => .midTerm

/-- OJ publication date of each amending act (Arts. 2, 10(4), 10(5)). -/
def Amendment.published (a : Amendment) : Date := a.toERDF.published

/-- Entry into force of each amending act, the day following publication (Art. 10(4)). -/
def Amendment.inForce (a : Amendment) : Date := a.toERDF.inForce

/-- Art. 10(4), 10(6): STEP in force on 1 March 2024, the mid-term review on 20 September
    2025. -/
theorem amendment_dates :
    Amendment.step.inForce = ⟨2024, 3, 1⟩ ∧ Amendment.midTerm.inForce = ⟨2025, 9, 20⟩ := by
  decide

/-! ## Annex I: Member State allocations -/

/-- Annex I: one row, in EUR million in 2018 prices (EURI, MFF, total) and the share of the
    total in basis points (0,95 % = 95). -/
structure Allocation where
  /-- Allocation from the European Union Recovery Instrument (Art. 4). -/
  euri : Nat
  /-- Allocation from MFF resources (Art. 3). -/
  mff : Nat
  /-- Total allocation. -/
  total : Nat
  /-- Member State's share from the total, in basis points. -/
  shareBp : Nat
  deriving DecidableEq, Repr

/-- Annex I: the table of Member State allocations (EUR million, 2018 prices, before
    deductions for technical assistance and administrative expenditure). -/
def annexI : MemberState → Allocation
  | .belgium => ⟨95, 71, 166, 95⟩
  | .bulgaria => ⟨673, 505, 1178, 673⟩
  | .czechia => ⟨853, 640, 1493, 853⟩
  | .denmark => ⟨46, 35, 81, 46⟩
  | .germany => ⟨1288, 966, 2254, 1288⟩
  | .estonia => ⟨184, 138, 322, 184⟩
  | .ireland => ⟨44, 33, 77, 44⟩
  | .greece => ⟨431, 324, 755, 431⟩
  | .spain => ⟨452, 339, 790, 452⟩
  | .france => ⟨535, 402, 937, 535⟩
  | .croatia => ⟨97, 72, 169, 97⟩
  | .italy => ⟨535, 401, 937, 535⟩
  | .cyprus => ⟨53, 39, 92, 53⟩
  | .latvia => ⟨100, 75, 174, 100⟩
  | .lithuania => ⟨142, 107, 249, 142⟩
  | .luxembourg => ⟨5, 4, 8, 5⟩
  | .hungary => ⟨136, 102, 237, 136⟩
  | .malta => ⟨12, 9, 21, 12⟩
  | .netherlands => ⟨324, 243, 567, 324⟩
  | .austria => ⟨71, 53, 124, 71⟩
  | .poland => ⟨2000, 1500, 3500, 2000⟩
  | .portugal => ⟨116, 87, 204, 116⟩
  | .romania => ⟨1112, 834, 1947, 1112⟩
  | .slovenia => ⟨134, 101, 235, 134⟩
  | .slovakia => ⟨239, 179, 418, 239⟩
  | .finland => ⟨242, 182, 424, 242⟩
  | .sweden => ⟨81, 61, 142, 81⟩

/-- Helper for Annex I and Art. 5: sum of a quantity over a list of Member States. -/
def sumBy (f : MemberState → Nat) : List MemberState → Nat
  | [] => 0
  | m :: ms => f m + sumBy f ms

/-- Annex I: the columns sum to EUR 10 000 million (EURI) and 100 % (shares); the MFF and total
    columns sum to 7 502 and 17 501 instead of the stated 7 500 and 17 500 ("totals may not
    tally due to rounding up or down"). -/
theorem annexI_totals :
    sumBy (fun m => (annexI m).euri) allStates = 10000 ∧
    sumBy (fun m => (annexI m).mff) allStates = 7502 ∧
    sumBy (fun m => (annexI m).total) allStates = 17501 ∧
    sumBy (fun m => (annexI m).shareBp) allStates = 10000 := by decide

/-- Annex I: since the EURI column totals EUR 10 000 million, each EURI allocation in EUR
    million equals the share in basis points. -/
theorem annexI_euri_eq_share :
    allStates.all (fun m => (annexI m).euri == (annexI m).shareBp) = true := by decide

/-- Annex I: seven rows do not tally (EURI + MFF differs from the total by one), a rounding
    effect. -/
theorem annexI_untallied_rows :
    allStates.filter (fun m => (annexI m).euri + (annexI m).mff != (annexI m).total) =
      [.italy, .spain, .romania, .portugal, .hungary, .latvia, .luxembourg] := by decide

/-- Helper for Annex I: `|a - b| ≤ tol`. -/
def near (a b tol : Nat) : Bool := a - b ≤ tol && b - a ≤ tol

/-- Annex I: every row tallies within EUR 1 million, and the MFF allocation is within EUR 1
    million of 75 % of the share (EUR 7 500 million × share). -/
theorem annexI_rounding :
    allStates.all (fun m => near ((annexI m).euri + (annexI m).mff) (annexI m).total 1 &&
      near (4 * (annexI m).mff) (3 * (annexI m).shareBp) 4) = true := by decide

/-- Annex I: Poland has the largest allocation, 20 % of the total. -/
theorem poland_largest :
    allStates.all (fun m => (annexI m).total ≤ (annexI .poland).total) = true ∧
    (annexI .poland).shareBp = 2000 := by decide

/-! ## Resources (Arts. 3 and 4) -/

/-- Art. 3(2): EUR 7 500 000 000 in 2018 prices for 2021-2027 (Art. 110(1)(g) CPR). -/
def mffResources : Nat := 7500000000

/-- Art. 4(1): EUR 10 000 000 000 in 2018 prices from the EURI (Art. 109(1) CPR). -/
def euriResources : Nat := 10000000000

/-- Art. 3(2), 4(1): the figures match those of the CPR module and the Annex I totals. -/
theorem resources_match :
    mffResources = CPR2021.jtfResources ∧ euriResources = CPR2021.jtfNgeu ∧
    mffResources = 7500 * 1000000 ∧
    euriResources = sumBy (fun m => (annexI m).euri) allStates * 1000000 := by decide

/-- Arts. 3(2), 4(1): total JTF resources, EUR 17 500 000 000 in 2018 prices. -/
theorem total_resources : mffResources + euriResources = 17500000000 := by decide

/-- Art. 4(2): EURI resources available for commitment by year. -/
def euriTranche : Nat → Nat
  | 2021 => 2000000000
  | 2022 => 4000000000
  | 2023 => 4000000000
  | _ => 0

/-- Art. 4(2): the tranches add up to the EURI amount. -/
theorem euri_tranches_sum :
    euriTranche 2021 + euriTranche 2022 + euriTranche 2023 = euriResources := by decide

/-- Art. 4(2) second subparagraph: EUR 15 600 000 (2018 prices) for administrative
    expenditure. -/
def euriAdministrative : Nat := 15600000

/-- Art. 4(4): the CPR decommitment rules (Art. 105 CPR, n+3) apply to the EURI commitments. -/
def euriDecommitDeadline (y : Nat) : Option Date :=
  if euriTranche y = 0 then none else CPR2021.decommitDeadline y

/-- Art. 4(4): EURI commitments of 2021, 2022 and 2023 must be used by the end of 2024, 2025 and
    2026. -/
theorem euri_deadlines :
    euriDecommitDeadline 2021 = some ⟨2024, 12, 31⟩ ∧
    euriDecommitDeadline 2022 = some ⟨2025, 12, 31⟩ ∧
    euriDecommitDeadline 2023 = some ⟨2026, 12, 31⟩ ∧ euriDecommitDeadline 2024 = none := by
  decide

/-- Art. 4(5): a payment is posted first to the open EURI commitments until they are
    exhausted, then to the MFF commitments; returns (EURI part, MFF part). -/
def postPayment (euriOpen mffOpen payment : Nat) : Nat × Nat :=
  (min payment euriOpen, min (payment - min payment euriOpen) mffOpen)

/-- Art. 4(5): no MFF commitment is used while EURI commitments remain open. -/
theorem mff_only_after_euri (e m p : Nat) (h : 0 < (postPayment e m p).2) :
    (postPayment e m p).1 = e := by
  simp only [postPayment] at *
  omega

/-- Art. 4(5): the posted parts never exceed the payment. -/
theorem post_le (e m p : Nat) : (postPayment e m p).1 + (postPayment e m p).2 ≤ p := by
  simp only [postPayment]
  omega

/-! ## Proportional split (helper for Art. 5) -/

/-- Helper for Art. 5: sum of a list. -/
def listSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + listSum xs

/-- Helper for Art. 5: split `a` in proportion to the weights, rounding down each part. -/
def split (a total : Nat) : List Nat → List Nat
  | [] => []
  | w :: ws => a * w / total :: split a total ws

/-- Helper for Art. 5: the sum of floors is at most the floor of the sum. -/
theorem div_add_div_le (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with h | h
  · subst h; simp
  · rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a c) (Nat.div_mul_le_self b c)

/-- Helper for Art. 5: the parts of a split add up to at most `a × Σw / total`. -/
theorem listSum_split_le (a total : Nat) (ws : List Nat) :
    listSum (split a total ws) ≤ a * listSum ws / total := by
  induction ws with
  | nil => simp [split, listSum]
  | cons w ws ih =>
    simp only [split, listSum]
    calc a * w / total + listSum (split a total ws)
        ≤ a * w / total + a * listSum ws / total := Nat.add_le_add_left ih _
      _ ≤ (a * w + a * listSum ws) / total := div_add_div_le _ _ _
      _ = a * (w + listSum ws) / total := by rw [Nat.mul_add]

/-- Art. 5(2)(c): rescaled to 100 %, the parts never exceed the amount distributed. -/
theorem split_total_le (a : Nat) (ws : List Nat) : listSum (split a (listSum ws) ws) ≤ a := by
  have h := listSum_split_le a (listSum ws) ws
  rcases Nat.eq_zero_or_pos (listSum ws) with h0 | h0
  · have : a * listSum ws / listSum ws = 0 := by rw [h0]; simp
    omega
  · rw [Nat.mul_div_cancel a h0] at h; exact h

/-! ## Distribution of additional resources (Art. 5) -/

/-- Art. 5(1), (2): the two distribution rules for additional resources. -/
inductive IncreaseRule where
  /-- Art. 5(1): national shares of Annex I. -/
  | annexShares
  /-- Art. 5(2): Green Rewarding Mechanism. -/
  | greenReward
  deriving DecidableEq, Repr

/-- Art. 5(1), (2): the rule depends on whether the increase is before or after 31 December
    2024 (strictly, see the Assumptions). -/
def increaseRule (d : Date) : Option IncreaseRule :=
  if d < (⟨2024, 12, 31⟩ : Date) then some .annexShares
  else if (⟨2024, 12, 31⟩ : Date) < d then some .greenReward
  else none

/-- Art. 5(1), (2): counterexample, an increase on 31 December 2024 is neither before nor after
    that date. -/
theorem increaseRule_gap : increaseRule ⟨2024, 12, 31⟩ = none := by decide

/-- Art. 5(1): the part of each Member State, by its Annex I share (rounded down). -/
def annexSharePart (additional : Nat) (m : MemberState) : Nat :=
  additional * (annexI m).shareBp / 10000

/-- Helper for Art. 5(1): summing proportional parts over Member States is a split. -/
theorem sumBy_split (a W : Nat) (f : MemberState → Nat) (ms : List MemberState) :
    sumBy (fun m => a * f m / W) ms = listSum (split a W (ms.map f)) := by
  induction ms with
  | nil => rfl
  | cons m ms ih => simp only [sumBy, List.map_cons, split, listSum, ih]

/-- Art. 5(1): the Annex I shares sum to 100 % (10 000 basis points). -/
theorem shares_sum : listSum (allStates.map (fun m => (annexI m).shareBp)) = 10000 := by decide

/-- Art. 5(1): the parts of all Member States never exceed the additional resources. -/
theorem annexShare_total_le (a : Nat) : sumBy (annexSharePart a) allStates ≤ a := by
  have h := listSum_split_le a 10000 (allStates.map (fun m => (annexI m).shareBp))
  rw [shares_sum, Nat.mul_div_cancel a (by decide)] at h
  have e := sumBy_split a 10000 (fun m => (annexI m).shareBp) allStates
  have e2 : sumBy (annexSharePart a) allStates =
      sumBy (fun m => a * (annexI m).shareBp / 10000) allStates := rfl
  omega

/-- Art. 5(2): the emissions of one NUTS 3 region reported under Art. 7 of Regulation
    166/2006, in tonnes CO2 equivalent. -/
structure Nuts3Emissions where
  /-- Emissions of industrial facilities in 2018. -/
  e2018 : Nat
  /-- Emissions in the latest year for which data is available. -/
  latest : Nat
  /-- Identified in a territorial just transition plan under Art. 11(1). -/
  identified : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) first subparagraph: 2018 emissions aggregated over the identified regions only. -/
def aggregate2018 : List Nuts3Emissions → Nat
  | [] => 0
  | r :: rs => (if r.identified then r.e2018 else 0) + aggregate2018 rs

/-- Art. 5(2) first subparagraph: latest emissions aggregated over the identified regions. -/
def aggregateLatest : List Nuts3Emissions → Nat
  | [] => 0
  | r :: rs => (if r.identified then r.latest else 0) + aggregateLatest rs

/-- Art. 5(2)(a): latest emissions as a percentage of 2018, in parts per million (rounded down,
    at least 1); 100 % where no reduction was achieved. -/
def percentagePpm (e2018 latest : Nat) : Nat :=
  if latest < e2018 then max 1 (latest * 1000000 / e2018) else 1000000

/-- Art. 5(2)(a): the percentage is positive. -/
theorem percentagePpm_pos (e l : Nat) : 0 < percentagePpm e l := by
  unfold percentagePpm; split <;> omega

/-- Art. 5(2)(a): the percentage never exceeds 100 %. -/
theorem percentagePpm_le (e l : Nat) : percentagePpm e l ≤ 1000000 := by
  unfold percentagePpm
  split
  · have h1 : l * 1000000 ≤ e * 1000000 := Nat.mul_le_mul_right _ (by omega)
    have : l * 1000000 / e ≤ 1000000 := Nat.div_le_of_le_mul h1
    omega
  · omega

/-- Art. 5(2)(a): higher latest emissions give a higher (or equal) percentage. -/
theorem percentagePpm_mono (e : Nat) {l l' : Nat} (h : l ≤ l') :
    percentagePpm e l ≤ percentagePpm e l' := by
  unfold percentagePpm
  by_cases h1 : l < e <;> by_cases h2 : l' < e <;> simp only [h1, h2, ite_true, ite_false]
  · have : l * 1000000 / e ≤ l' * 1000000 / e :=
      Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
    omega
  · have := percentagePpm_le e l
    simp only [percentagePpm, h1, ite_true] at this
    exact this
  · omega
  · omega

/-- Art. 5(2)(b): the Annex I share (basis points) divided by the percentage, in units of
    10⁻⁶ basis point. -/
def rewardWeight (shareBp e2018 latest : Nat) : Nat :=
  shareBp * 1000000000000 / percentagePpm e2018 latest

/-- Art. 5(2)(a), (b): without a reduction, the weight is the Annex I share. -/
theorem rewardWeight_no_reduction (s e l : Nat) (h : e ≤ l) :
    rewardWeight s e l = s * 1000000 := by
  have : percentagePpm e l = 1000000 := by unfold percentagePpm; split <;> omega
  rw [rewardWeight, this]
  omega

/-- Art. 5(2)(b): a larger reduction (lower latest emissions) never lowers the weight. -/
theorem rewardWeight_antitone (s e : Nat) {l l' : Nat} (h : l ≤ l') :
    rewardWeight s e l' ≤ rewardWeight s e l :=
  Nat.div_le_div_left (percentagePpm_mono e h) (percentagePpm_pos e l)

/-- Art. 5(2)(b): a reduction never lowers the weight below the Annex I share. -/
theorem rewardWeight_ge_share (s e l : Nat) : s * 1000000 ≤ rewardWeight s e l := by
  have h1 := percentagePpm_le e l
  have h2 := percentagePpm_pos e l
  have : s * 1000000000000 / 1000000 ≤ s * 1000000000000 / percentagePpm e l :=
    Nat.div_le_div_left h1 h2
  unfold rewardWeight
  omega

/-- Art. 5(2): the data of one Member State. -/
structure RewardInput where
  /-- The Member State (its Annex I share is used). -/
  state : MemberState
  /-- Its NUTS 3 regions with emissions data. -/
  regions : List Nuts3Emissions
  deriving Repr

/-- Art. 5(2)(a), (b): the weight of one Member State. -/
def RewardInput.weight (r : RewardInput) : Nat :=
  rewardWeight (annexI r.state).shareBp (aggregate2018 r.regions) (aggregateLatest r.regions)

/-- Art. 5(2)(c): the additional resources distributed by the rescaled weights, in the order of
    the input (rounded down to the euro). -/
def greenReward (additional : Nat) (rs : List RewardInput) : List Nat :=
  split additional (listSum (rs.map RewardInput.weight)) (rs.map RewardInput.weight)

/-- Art. 5(2)(c): the rescaled parts never exceed the additional resources. -/
theorem greenReward_total_le (a : Nat) (rs : List RewardInput) :
    listSum (greenReward a rs) ≤ a :=
  split_total_le a _

/-- Art. 5(2) first subparagraph: regions not identified in a plan do not count. -/
theorem unidentified_ignored (rs : List Nuts3Emissions) (e l : Nat) :
    aggregate2018 (⟨e, l, false⟩ :: rs) = aggregate2018 rs ∧
    aggregateLatest (⟨e, l, false⟩ :: rs) = aggregateLatest rs := by
  simp [aggregate2018, aggregateLatest]

/-- Art. 5(3): the additional resources are included in the programmes by a programme amendment
    under Art. 24 CPR. -/
def amendmentRequired (additional : Nat) : Bool := 0 < additional

/-! ## Art. 6: islands and outermost regions -/

/-- Art. 6 second paragraph: where islands or outermost regions are included in a plan, the
    specific amount and its justification must be set out. -/
def islandsOk (included amountSet justified : Bool) : Bool := !included || (amountSet && justified)

/-! ## Art. 7: conditional access to resources -/

/-- Art. 7(1): the part of an annual allocation available for programming: all of it with a
    commitment to climate neutrality by 2050, otherwise 50 % (rounded down). -/
def programmable (annual : Nat) (committed : Bool) : Nat :=
  if committed then annual else annual / 2

/-- Art. 7(1): the part not included in the priorities. -/
def nonProgrammed (annual : Nat) (committed : Bool) : Nat :=
  annual - programmable annual committed

/-- Art. 7(1): the two parts add up to the annual allocation. -/
theorem programmable_add (a : Nat) (c : Bool) :
    programmable a c + nonProgrammed a c = a := by
  cases c <;> simp [programmable, nonProgrammed] <;> omega

/-- Art. 7(1): with the commitment nothing is withheld. -/
theorem committed_full (a : Nat) : nonProgrammed a true = 0 := by
  simp [nonProgrammed, programmable]

/-- Art. 7(4) second subparagraph: the non-programmed commitments for year `c` are decommitted
    where the Member State has not committed by 31 December of year `c + 1` (from 2022). -/
def nonProgrammedDecommitted (commitment : Option Date) (c : Nat) : Bool :=
  decide (2021 ≤ c) &&
    match commitment with
    | none => true
    | some d => decide ((⟨c + 1, 12, 31⟩ : Date) < d)

/-- Art. 7(4) second subparagraph: the year of the decommitment ("in the following year"). -/
def decommitmentYear (c : Nat) : Nat := c + 2

/-- Art. 7(3): non-programmed allocations that have not been decommitted can be included by a
    programme amendment once the commitment is made. -/
def reinstatable (commitment : Option Date) (c : Nat) : Bool :=
  commitment.isSome && !nonProgrammedDecommitted commitment c

/-- Art. 7(4): a later commitment never saves more commitments. -/
theorem decommitted_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) (c : Nat)
    (h1 : nonProgrammedDecommitted (some d₁) c = true) :
    nonProgrammedDecommitted (some d₂) c = true := by
  simp only [nonProgrammedDecommitted, Bool.and_eq_true, decide_eq_true_eq] at *
  refine ⟨h1.1, ?_⟩
  have h2 : (⟨c + 1, 12, 31⟩ : Date).toDays < d₁.toDays := h1.2
  have h3 : d₁.toDays ≤ d₂.toDays := h
  show (⟨c + 1, 12, 31⟩ : Date).toDays < d₂.toDays
  omega

/-- Art. 7(4): without any commitment, every non-programmed commitment from 2021 lapses. -/
theorem never_committed (c : Nat) (h : 2021 ≤ c) : nonProgrammedDecommitted none c = true := by
  simp [nonProgrammedDecommitted, h]

/-- Art. 7(4) and 7(1): the commitments not used for payments or for the pre-financing basis
    (Art. 90 CPR) are the non-programmed ones. -/
def preFinancingBasis (annual : Nat) (committed : Bool) : Nat := programmable annual committed

/-! ## Arts. 8 and 9: scope of support and exclusions -/

/-- Art. 8(2) first subparagraph: the activities (a) to (q). -/
inductive Activity where
  /-- (a) productive investments in SMEs. -/
  | smeProductive
  /-- (b) creation of new firms. -/
  | newFirms
  /-- (c) research and innovation. -/
  | research
  /-- (d) affordable clean energy technology, storage, emission reduction. -/
  | cleanEnergy
  /-- (e) renewable energy (Directive 2018/2001 criteria) and energy efficiency. -/
  | renewablesEfficiency
  /-- (f) smart and sustainable local mobility. -/
  | localMobility
  /-- (g) district heating; heat production only from renewable sources. -/
  | districtHeating
  /-- (h) digitalisation. -/
  | digital
  /-- (i) brownfield regeneration and decontamination. -/
  | brownfield
  /-- (j) circular economy. -/
  | circular
  /-- (k) upskilling and reskilling. -/
  | skills
  /-- (l) job-search assistance. -/
  | jobSearch
  /-- (m) active inclusion of jobseekers. -/
  | activeInclusion
  /-- (n) technical assistance. -/
  | technicalAssistance
  /-- (o) education and social inclusion. -/
  | educationSocial
  /-- (p) affordable and sustainable housing. -/
  | housing
  /-- (q) energy storage systems. -/
  | storage
  deriving DecidableEq, Repr

/-- Art. 8(2): all activities, in the order of the points. -/
def Activity.all : List Activity :=
  [.smeProductive, .newFirms, .research, .cleanEnergy, .renewablesEfficiency, .localMobility,
   .districtHeating, .digital, .brownfield, .circular, .skills, .jobSearch, .activeInclusion,
   .technicalAssistance, .educationSocial, .housing, .storage]

/-- Art. 8(2): seventeen points, (a) to (q). -/
theorem activity_count : Activity.all.length = 17 := by decide

/-- Art. 8(2)(p) and (q): inserted by Regulation 2025/1914. -/
def Activity.insertedByMidTerm : Activity → Bool
  | .housing | .storage => true
  | _ => false

/-- Art. 8(2): whether the point exists on a date. -/
def Activity.availableOn (a : Activity) (d : Date) : Bool :=
  !a.insertedByMidTerm || decide (Amendment.midTerm.inForce ≤ d)

/-- Art. 8(2): the routes to support. -/
inductive Route where
  /-- First subparagraph: a listed activity. -/
  | listed (a : Activity)
  /-- Second subparagraph: reduction of emissions of ETS Annex I activities. -/
  | etsReduction
  /-- Third subparagraph: productive investments in enterprises other than SMEs. -/
  | largeEnterprise
  deriving DecidableEq, Repr

/-- Arts. 8 and 9: the facts of an operation (defaults describe an unproblematic one). -/
structure Operation where
  /-- Art. 8(2): the route. -/
  route : Route
  /-- Art. 8(1): directly linked to the specific objective of Art. 2. -/
  directlyLinked : Bool := true
  /-- Art. 8(1): contributes to the implementation of the territorial just transition plan. -/
  contributesToPlan : Bool := true
  /-- Art. 8(2)(g): heat production installations supplied exclusively by renewables. -/
  heatFromRenewablesOnly : Bool := true
  /-- Art. 8(2)(e): renewables in accordance with Directive 2018/2001 and its criteria. -/
  renewablesMeetRed : Bool := true
  /-- Art. 8(2) second subparagraph: approved as part of the plan (Art. 11(2)(i)). -/
  approvedInPlan : Bool := false
  /-- Art. 8(2) second and third subparagraphs: necessary for implementing the plan. -/
  necessaryForPlan : Bool := false
  /-- Art. 8(2) third subparagraph: necessary for job creation in the territory. -/
  necessaryForJobCreation : Bool := false
  /-- Art. 8(2) third subparagraph: leads to relocation (Art. 2(27) CPR). -/
  leadsToRelocation : Bool := false
  /-- Art. 9(a): decommissioning or construction of nuclear power stations. -/
  nuclearStation : Bool := false
  /-- Art. 9(b): tobacco and tobacco products. -/
  tobacco : Bool := false
  /-- Art. 9(c): undertaking in difficulty (Art. 2(18) GBER). -/
  undertakingInDifficulty : Bool := false
  /-- Art. 9(c): authorised under temporary crisis State aid rules or energy-cost de minimis. -/
  crisisAidOrEnergyDeMinimis : Bool := false
  /-- Art. 9(d): production, processing, transport, distribution, storage or combustion of
      fossil fuels. -/
  fossilFuels : Bool := false
  deriving Repr

/-- Art. 8(2): the conditions specific to the route. -/
def Operation.inScope (o : Operation) : Bool :=
  match o.route with
  | .listed .districtHeating => o.heatFromRenewablesOnly
  | .listed .renewablesEfficiency => o.renewablesMeetRed
  | .listed _ => true
  | .etsReduction => o.approvedInPlan && o.necessaryForPlan
  | .largeEnterprise => o.necessaryForPlan && o.necessaryForJobCreation && !o.leadsToRelocation

/-- Art. 8(2): the route exists on the date. -/
def Operation.routeAvailable (o : Operation) (d : Date) : Bool :=
  match o.route with
  | .listed a => a.availableOn d
  | _ => true

/-- Art. 9: the operation falls under an exclusion. -/
def Operation.excluded (o : Operation) : Bool :=
  o.nuclearStation || o.tobacco || (o.undertakingInDifficulty && !o.crisisAidOrEnergyDeMinimis) ||
    o.fossilFuels

/-- Arts. 8 and 9: the JTF may support the operation on the date. -/
def Operation.eligible (o : Operation) (d : Date) : Bool :=
  o.directlyLinked && o.contributesToPlan && o.routeAvailable d && o.inScope && !o.excluded

/-- Art. 9: an excluded operation is never eligible, whatever its route. -/
theorem excluded_not_eligible (o : Operation) (d : Date) (h : o.excluded = true) :
    o.eligible d = false := by
  simp [Operation.eligible, h]

/-- Art. 9(d): fossil fuels are excluded without exception, even for energy storage
    (Art. 8(2)(q)). -/
theorem fossil_never (o : Operation) (d : Date) (h : o.fossilFuels = true) :
    o.eligible d = false := by
  apply excluded_not_eligible
  simp [Operation.excluded, h]

/-- Art. 9(d) compared with Art. 7(1)(h) of the ERDF Regulation: the ERDF admits three fossil
    fuel exceptions, the JTF none. -/
theorem fossil_stricter_than_erdf :
    ERDF.notExcluded (.fossil (some 2)) = true ∧
    (({ route := .listed .cleanEnergy, fossilFuels := true } : Operation).eligible
      ⟨2026, 1, 1⟩ = false) := by decide

/-- Art. 8(2) second subparagraph compared with Art. 7(1)(b) of the ERDF Regulation: the ERDF
    never supports the reduction of ETS emissions, the JTF may where approved in the plan. -/
theorem ets_contrast_erdf :
    ERDF.notExcluded .etsEmissions = false ∧
    (({ route := .etsReduction, approvedInPlan := true, necessaryForPlan := true } :
      Operation).eligible ⟨2026, 1, 1⟩ = true) := by decide

/-- Art. 8(2)(p): housing is supported only from 20 September 2025. -/
theorem housing_from_midTerm :
    ({ route := .listed .housing } : Operation).eligible ⟨2025, 9, 19⟩ = false ∧
    ({ route := .listed .housing } : Operation).eligible ⟨2025, 9, 20⟩ = true := by decide

/-- Art. 8(2) fourth subparagraph: direct award for Seal of Excellence operations and IPCEI
    projects contributing to the objective and the plan. -/
def directAward (sealOrIpcei contributesObjective contributesPlan : Bool) : Bool :=
  sealOrIpcei && contributesObjective && contributesPlan

/-! ## Art. 10: programming, transfers, co-financing, pre-financing -/

/-- Art. 10(1) second subparagraph: approval needs a duly justified identification of the
    territories and consistency with the national energy and climate plan; Art. 7(2): the
    programmed part must respect Art. 7(1). -/
def approvable (identificationJustified necpConsistent : Bool) (programmed annual : Nat)
    (committed : Bool) : Bool :=
  identificationJustified && necpConsistent && decide (programmed ≤ programmable annual committed)

/-- Art. 10(2): a JTF priority. -/
structure Priority where
  /-- Support from the JTF from the Art. 3 resources. -/
  jtfMff : Nat
  /-- Support from the JTF from the EURI resources (Art. 4(1)). -/
  jtfEuri : Nat
  /-- ERDF and ESF+ resources transferred under Art. 27 CPR. -/
  transferred : Nat
  deriving DecidableEq, Repr

/-- Art. 10(2): transfers at most three times the JTF support excluding the EURI resources. -/
def Priority.transferOk (p : Priority) : Bool := decide (p.transferred ≤ 3 * p.jtfMff)

/-- Art. 10(2): EURI support does not raise the transfer cap. -/
theorem euri_no_cap (p : Priority) (e : Nat) :
    ({ p with jtfEuri := e } : Priority).transferOk = p.transferOk := rfl

/-- Art. 10(2): the cap grows with the JTF support. -/
theorem transferOk_mono (p : Priority) (x : Nat) (h : p.transferOk = true) :
    ({ p with jtfMff := p.jtfMff + x } : Priority).transferOk = true := by
  simp only [Priority.transferOk, decide_eq_true_eq] at *
  omega

/-- Art. 10(3): the CPR category of the region where the territory is located. -/
def jtfCategory : ERDF.Category → CPR2021.JtfCategory
  | .lessDeveloped => .lessDeveloped
  | .transition => .transition
  | .moreDeveloped => .moreDeveloped

/-- Art. 10(3), 10(4) last subparagraph: maximum co-financing rate, 85 %, 70 % or 50 %, and
    100 % for dedicated STEP priorities. -/
def maxCoFinancingBp (c : ERDF.Category) (stepDedicated : Bool) : Nat :=
  if stepDedicated then 10000 else CPR2021.jtfMaxBp (jtfCategory c)

/-- Art. 10(3): the rates. -/
theorem coFinancing_rates :
    maxCoFinancingBp .lessDeveloped false = 8500 ∧ maxCoFinancingBp .transition false = 7000 ∧
    maxCoFinancingBp .moreDeveloped false = 5000 := by decide

/-- Art. 10(3), (4): never above 100 %. -/
theorem maxCoFinancing_le (c : ERDF.Category) (s : Bool) : maxCoFinancingBp c s ≤ 10000 := by
  cases c <;> cases s <;> decide

/-- Art. 10(3): poorer regions get a higher rate. -/
theorem coFinancing_order :
    maxCoFinancingBp .moreDeveloped false < maxCoFinancingBp .transition false ∧
    maxCoFinancingBp .transition false < maxCoFinancingBp .lessDeveloped false := by decide

/-- Art. 10(4): exceptional one-off pre-financing of 30 % of the JTF allocation including
    transfers under Art. 27 CPR (rounded down). -/
def exceptionalPreFinancing (allocation transferred : Nat) : Nat :=
  (allocation + transferred) * 30 / 100

/-- Art. 10(4): payable as from 1 March 2024. -/
def exceptionalPayableFrom : Date := ⟨2024, 3, 1⟩

/-- Art. 10(4): the first day of payment is the entry into force of the STEP Regulation. -/
theorem exceptional_from_step : exceptionalPayableFrom = Amendment.step.inForce := by decide

/-- Art. 10(4): whether the exceptional pre-financing may be paid on a date. -/
def exceptionalPayable (d : Date) : Bool := decide (exceptionalPayableFrom ≤ d)

/-- Art. 10(4) fifth subparagraph: the exceptional pre-financing counts for decommitment under
    Art. 105(1) CPR. -/
def decommittedWithExceptional (cs : List (Nat × Nat)) (y covered exceptional excepted : Nat) :
    Nat :=
  CPR2021.decommittedAt cs y (covered + exceptional) excepted

/-- Art. 10(4): the exceptional pre-financing never increases the decommitment. -/
theorem exceptional_reduces (cs : List (Nat × Nat)) (y c x e : Nat) :
    decommittedWithExceptional cs y c x e ≤ CPR2021.decommittedAt cs y c e :=
  CPR2021.decommittedAt_antitone cs y e (Nat.le_add_right c x)

/-- Art. 10(5): deadline for the complementary assessment and programme amendment requests. -/
def complementaryDeadline : Date := ⟨2025, 12, 31⟩

/-- Art. 10(5) third subparagraph: in a mixed programme, the ERDF Art. 7a extension also
    applies to the JTF resources. -/
def mixedEligibilityEnd (p : ERDF.Programme) : Date := p.eligibilityEnd

/-- Art. 10(5) second subparagraph: the additional pre-financing of ERDF Art. 7a(1). -/
def mixedAdditionalPreFinancingBp (p : ERDF.Programme) : Nat := p.additionalPreFinancingBp

/-- Art. 10(6): a dedicated JTF programme. -/
structure DedicatedProgramme where
  /-- Financial resources of the programme. -/
  resources : Nat
  /-- Of which EURI resources (Art. 4), not counted for the 10 % threshold. -/
  euri : Nat
  /-- Reallocated to dedicated STEP or housing priorities, including STEP priorities approved
      before the mid-term review. -/
  reallocated : Nat
  /-- Total support from the JTF to the programme. -/
  jtfSupport : Nat
  /-- Submission of the request for programme amendment. -/
  submitted : Date
  /-- The programme amendment is approved. -/
  approved : Bool
  deriving DecidableEq, Repr

/-- Art. 10(6) second subparagraph: at least 10 % of the resources, excluding EURI. -/
def DedicatedProgramme.meetsThreshold (p : DedicatedProgramme) : Bool :=
  decide (p.resources - p.euri ≤ 10 * p.reallocated)

/-- Art. 10(6) second subparagraph: 1,5 % of the total JTF support as exceptional pre-financing
    in 2026 (rounded down). -/
def DedicatedProgramme.extraPreFinancing (p : DedicatedProgramme) : Nat :=
  if p.meetsThreshold then p.jtfSupport * 15 / 1000 else 0

/-- Art. 10(6) third subparagraph: the pre-financing counts as a 2025 payment for decommitment
    if the request was submitted by 31 December 2025. -/
def DedicatedProgramme.countsAs2025Payment (p : DedicatedProgramme) : Bool :=
  p.meetsThreshold && decide (p.submitted ≤ complementaryDeadline)

/-- Art. 10(6) fourth subparagraph: extension only with approved amendments meeting the 10 %
    threshold. -/
def DedicatedProgramme.extended (p : DedicatedProgramme) : Bool := p.approved && p.meetsThreshold

/-- Art. 10(6) fourth subparagraph: final date of eligibility and decommitment, 31 December
    2030 instead of 31 December 2029 (Arts. 63(2), 105(2) CPR). -/
def DedicatedProgramme.eligibilityEnd (p : DedicatedProgramme) : Date :=
  if p.extended then ⟨2030, 12, 31⟩ else CPR2021.eligibilityEnd

/-- Art. 10(6) fifth subparagraph: the final accounting year, 1 July 2030 to 30 June 2031. -/
def DedicatedProgramme.finalAccountingYear (p : DedicatedProgramme) : Date × Date :=
  if p.extended then (⟨2030, 7, 1⟩, ⟨2031, 6, 30⟩) else CPR2021.finalAccountingYear

/-- Art. 10(6) fifth subparagraph: CPR final dates are read as the same date one year later. -/
def DedicatedProgramme.finalDate (p : DedicatedProgramme) (d : Date) : Date :=
  if p.extended then ⟨d.year + 1, d.month, d.day⟩ else d

/-- Art. 10(6): the extra pre-financing never exceeds 1,5 % of the JTF support. -/
theorem extraPreFinancing_le (p : DedicatedProgramme) :
    1000 * p.extraPreFinancing ≤ 15 * p.jtfSupport := by
  unfold DedicatedProgramme.extraPreFinancing
  split
  · have := Nat.div_mul_le_self (p.jtfSupport * 15) 1000
    omega
  · omega

/-- Art. 10(6): an extended programme ends one year after the CPR date, as an extended ERDF
    programme under Art. 7a(5) of Regulation 2021/1058. -/
theorem extended_like_erdf (p : DedicatedProgramme) (q : ERDF.Programme) (hp : p.extended = true)
    (hq : q.extended = true) :
    p.eligibilityEnd = q.eligibilityEnd ∧ p.finalAccountingYear = q.finalAccountingYear := by
  simp [DedicatedProgramme.eligibilityEnd, DedicatedProgramme.finalAccountingYear,
    ERDF.Programme.eligibilityEnd, ERDF.Programme.finalAccountingYear, hp, hq]

/-- Art. 10(6): without the extension the CPR dates apply. -/
theorem not_extended_cpr (p : DedicatedProgramme) (h : p.extended = false) :
    p.eligibilityEnd = CPR2021.eligibilityEnd ∧ p.finalDate CPR2021.finalReportDeadline =
      CPR2021.finalReportDeadline := by
  simp [DedicatedProgramme.eligibilityEnd, DedicatedProgramme.finalDate, h]

/-! ## Art. 11: territorial just transition plans -/

/-- Art. 11(2): the elements (a) to (k) of a plan. -/
inductive PlanElement where
  /-- (a) transition process at national level, timeline consistent with the NECP. -/
  | transitionProcess
  /-- (b) justification of the identified territories. -/
  | justification
  /-- (c) assessment of the transition challenges. -/
  | challenges
  /-- (d) expected contribution of the JTF. -/
  | contribution
  /-- (e) consistency with other strategies. -/
  | consistency
  /-- (f) governance mechanisms. -/
  | governance
  /-- (g) type of operations envisaged. -/
  | operations
  /-- (h) enterprises other than SMEs: indicative list and justification. -/
  | largeEnterprises
  /-- (i) ETS operations: list and justification. -/
  | etsOperations
  /-- (j) synergies with other Union programmes. -/
  | unionSynergies
  /-- (k) synergies with the other pillars of the Just Transition Mechanism. -/
  | pillarSynergies
  deriving DecidableEq, Repr

/-- Art. 11: a territorial just transition plan. -/
structure Plan where
  /-- Art. 11(2): the elements contained. -/
  elements : List PlanElement
  /-- Art. 11(1): the territories are NUTS 3 regions or parts thereof. -/
  nuts3Territories : Bool
  /-- Art. 11(1): prepared together with the local and regional authorities. -/
  withLocalAuthorities : Bool
  /-- Support to enterprises other than SMEs is provided (Art. 8(2) third subparagraph). -/
  largeEnterpriseSupport : Bool
  /-- Support to ETS emission reductions is provided (Art. 8(2) second subparagraph). -/
  etsSupport : Bool
  /-- Art. 11(5): support under the other pillars is intended. -/
  otherPillars : Bool
  /-- Art. 11(5): the sectors and thematic areas for the other pillars are set out. -/
  otherPillarSectors : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2): the required elements; (h) and (i) only where that support is provided. -/
def Plan.required (p : Plan) : List PlanElement :=
  [.transitionProcess, .justification, .challenges, .contribution, .consistency, .governance,
   .operations, .unionSynergies, .pillarSynergies] ++
  (if p.largeEnterpriseSupport then [.largeEnterprises] else []) ++
  (if p.etsSupport then [.etsOperations] else [])

/-- Art. 11(1), (2), (5): the plan contains everything required. -/
def Plan.complete (p : Plan) : Bool :=
  p.required.all (fun e => p.elements.contains e) && p.nuts3Territories && p.withLocalAuthorities &&
    (!p.otherPillars || p.otherPillarSectors)

/-- Art. 11(2): between 9 and 11 elements are required. -/
theorem required_length (p : Plan) : 9 ≤ p.required.length ∧ p.required.length ≤ 11 := by
  unfold Plan.required
  cases p.largeEnterpriseSupport <;> cases p.etsSupport <;> simp

/-- Art. 11(2)(h): the gap analysis shows that the expected job losses exceed the jobs created
    in the absence of the investment. -/
def gapAnalysisShowsNeed (expectedJobLosses jobsCreatedWithout : Nat) : Bool :=
  decide (jobsCreatedWithout < expectedJobLosses)

/-- Art. 11(2)(i): an ETS operation leads to emissions below the free allocation benchmark and
    protects a significant number of jobs. -/
def etsOperationJustified (projected benchmark : Nat) (protectsJobs : Bool) : Bool :=
  decide (projected < benchmark) && protectsJobs

/-- Art. 10(1) first subparagraph: JTF resources are programmed only on the basis of a plan. -/
def programmingOk (p : Plan) (approvedByCommission : Bool) : Bool :=
  p.complete && approvedByCommission

/-! ## Arts. 12 to 14: indicators, corrections, review -/

/-- Art. 12(2): output indicator baselines are zero. -/
def outputBaseline : Nat := 0

/-- Art. 12(2): milestone year 2024 and target year 2029. -/
def milestoneYear : Nat := 2024

/-- Art. 12(2): target year. -/
def targetYear : Nat := 2029

/-- Art. 12(2): cumulative value of an output indicator by year `y` from yearly achievements
    (year, value). -/
def cumulative : List (Nat × Nat) → Nat → Nat
  | [], _ => outputBaseline
  | (yr, v) :: rest, y => (if yr ≤ y then v else 0) + cumulative rest y

/-- Art. 12(2): cumulative values never decrease. -/
theorem cumulative_mono (xs : List (Nat × Nat)) {y z : Nat} (h : y ≤ z) :
    cumulative xs y ≤ cumulative xs z := by
  induction xs with
  | nil => simp [cumulative]
  | cons x xs ih =>
    obtain ⟨yr, v⟩ := x
    simp only [cumulative]
    split <;> split <;> omega

/-- Art. 12(2): hence the 2029 target value is at least the 2024 milestone value. -/
theorem milestone_le_target (xs : List (Nat × Nat)) :
    cumulative xs milestoneYear ≤ cumulative xs targetYear :=
  cumulative_mono xs (by decide)

/-- Art. 12(3): participant data for activities (k), (l), (m) are transmitted only where all
    the data of the participant are available. -/
def participantDataTransmitted (a : Activity) (allDataAvailable : Bool) : Bool :=
  match a with
  | .skills | .jobSearch | .activeInclusion => allDataAvailable
  | _ => true

/-- Art. 13: a financial correction is possible where less than 65 % of an output target is
    achieved, unless due to socio-economic or environmental factors, significant changes or
    force majeure. -/
def correctionPossible (achieved target : Nat) (externalFactors : Bool) : Bool :=
  decide (100 * achieved < 65 * target) && !externalFactors

/-- Art. 13: achieving 65 % of the target excludes a correction. -/
theorem sixtyFive_safe (a t : Nat) (e : Bool) (h : 65 * t ≤ 100 * a) :
    correctionPossible a t e = false := by
  simp [correctionPossible]
  omega

/-- Art. 13: more achievement never makes a correction possible. -/
theorem correction_antitone (t : Nat) (e : Bool) {a b : Nat} (h : a ≤ b)
    (hb : correctionPossible b t e = true) : correctionPossible a t e = true := by
  simp only [correctionPossible, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨by omega, hb.2⟩

/-- Art. 14: review of the implementation by 30 June 2025. -/
def reviewDeadline : Date := ⟨2025, 6, 30⟩

/-- Art. 14, 10(5): the review precedes the deadline for complementary assessments. -/
theorem review_before_complementary : reviewDeadline < complementaryDeadline := by decide

/-- Non-vacuity witness (Arts. 7, 8, 10, 11): a complete plan, an eligible SME operation and an
    approvable programme with the commitment. -/
theorem witness :
    Plan.complete ⟨[.transitionProcess, .justification, .challenges, .contribution, .consistency,
      .governance, .operations, .unionSynergies, .pillarSynergies], true, true, false, false,
      false, false⟩ = true ∧
    ({ route := .listed .smeProductive } : Operation).eligible ⟨2026, 1, 1⟩ = true ∧
    approvable true true 100 100 true = true := by decide

end EuLaw.Regional.JustTransitionFund
