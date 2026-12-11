import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Population2026
import EuLawLean.Finance.AMLD

/-!
# AMLA Regulation (EU) 2024/1620 (partial)

Regulation (EU) 2024/1620 of the European Parliament and of the Council of 31 May 2024
establishing the Authority for Anti-Money Laundering and Countering the Financing of Terrorism
and amending Regulations (EU) No 1093/2010, (EU) No 1094/2010 and (EU) No 1095/2010,
OJ L, 2024/1620, 19.6.2024, ELI http://data.europa.eu/eli/reg/2024/1620/oj.

## Version used

Consolidated version 02024R1620-20251110 (CELLAR), which incorporates M1 Regulation (EU)
2025/2088 of 8 October 2025 (OJ L, 2025/2088, 21.10.2025). M1 inserts Art. 5(1)(k) (review of
reporting requirements), two subparagraphs in Art. 55(1) (opinions on legislative acts in
force), Art. 88(3a) and the new Art. 92a (exchange of information with other authorities); it
does not touch the provisions modelled here. CELLAR records no amending act later than the
consolidated version. The text as consolidated on 10 November 2025 is the text applicable on
11 December 2026. No judgment of the Court of Justice is linked to the act by CELLAR, and none
is cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1): the Authority is established; Art. 4: its seat is in Frankfurt am Main, Germany.
* Art. 2(1)(1) and (2): selected and non-selected obliged entities are exclusive.
* Art. 12(1): periodic assessment of credit and financial institutions and groups operating in
  at least six Member States, home Member State included, through establishments or under the
  freedom to provide services; Art. 12(3): inherent and residual risk profiles classified as
  low, medium, substantial or high; Art. 12(4): eleven categories of obliged entities;
  Art. 12(7): draft regulatory technical standards by 1 January 2026; Art. 12(8): review at least
  every three years.
* Art. 13(1): an assessed entity whose residual risk profile is high qualifies as selected.
  Art. 13(2): where more than 40 qualify, the Authority may limit the selection to a number
  greater than 40; then those operating in the highest number of Member States are selected,
  ties at the margin broken by the highest ratio of transactions with third countries to total
  transactions in the last financial year. Art. 13(3): additional selection in a Member State
  where no selected entity is established, authorised, registered or has a subsidiary.
  Art. 13(4): the first selection commences by 1 July 2027 and is concluded within six months;
  selections every three years after the commencement of the first; direct supervision starts
  six months after publication of the list. Art. 13(6): a selected entity stays under direct
  supervision until supervision under the next list starts.
* Art. 14(4): a financial supervisor's request is assessed within two months or within a
  timeframe allowing the transfer by the proposed date, whichever is longer; at least one of
  conditions (a) to (c).
* Art. 21(1) to (3): grounds and the administrative measures (a) to (g).
* Art. 22(3): basic amounts: (a) EUR 500 000 to the higher of EUR 2 000 000 and 1 % of annual
  turnover; (b) EUR 100 000 to the higher of EUR 1 000 000 and 0,5 %; (c) EUR 100 000 to
  EUR 2 000 000; (d) and (e) EUR 100 000 to EUR 1 000 000. Art. 22(4) and (5) with Annex I:
  aggravating coefficients 1,1 per repetition, 1,5 (more than six months), 2,2 (systemic
  weaknesses), 3 (intent), 1,7 (no remedial action), 1,5 (no cooperation); mitigating 0,7, 0,4,
  0,6; the differences to the basic amount are added or subtracted one by one; benefit or losses
  are added after the coefficients. Art. 22(6): for (a) and (b) at most 10 % of total annual
  turnover in the preceding business year; Art. 22(7): for (c) and (d) at most EUR 10 000 000.
  Annex II: the requirements of Regulations (EU) 2024/1624 and 2023/1113 in each category.
* Art. 23(1): periodic penalty payments for measures under Art. 21(2)(b), (d), (e) and (f) and
  Art. 21(3); Art. 23(3): at most 3 % of average daily turnover (legal persons) or 2 % of average
  daily income (natural persons); Art. 23(4): at most six months from notification, plus at most
  six more months; Art. 23(5): retroactive up to the date of application of the measure.
* Art. 25(1) and (4): publication of sanctions, payments and measures (c) to (g) on breach cases,
  kept on the website for five years; Art. 25(3)(c): no publication only if (a) and (b) are
  insufficient.
* Art. 30(1): assessment cycles of at most seven years; a two-thirds majority of the General
  Board may require a new plan, as in Art. 35(7).
* Art. 32(4): reply within 10 working days; Art. 32(6)(c) and (9): transfer of at most three
  years, one extension of at most three years requested at least two months before expiry;
  Art. 32(7): Commission decision within one month; Art. 32(8): the entity is deemed selected on
  the tenth working day after notification of the decision.
* Art. 34(5) to (7): recommendation within six months of the start of the investigation, reply
  within 10 working days, compliance within one month, formal opinion within three months of
  the recommendation, extendable by one month, reply within 10 working days.
* Arts. 35(6) and 48(6): follow-up report two years after publication of the peer review report;
  Arts. 35(7) and 48(7): work plan every two years; Art. 48(7) with Art. 106(4): FIUs must take
  part, except in the first two peer review processes.
* Art. 40(3) to (5): FIUs invited within five days, joint analysis launched within 20 days,
  refusals reasoned within five days.
* Art. 51(1): objection to a regulatory technical standard within three months, extended by
  three months.
* Art. 57(2) and (3), Art. 61: General Board of the Chair and one vote per Member State, simple
  majority of its members with the Chair's casting vote; qualified majority under Art. 16(4) TEU
  for acts under Arts. 49, 53, 54 and 55, the Chair not voting; Art. 62(2): at least two ordinary
  meetings, more at the request of one third of the members.
* Art. 63(1), (5), (8) and Art. 66: Executive Board of the Chair and five full-time members,
  simple majority, Chair's casting vote, the Commission votes on Art. 64(4)(a) to (l); terms of
  four years, assessment in the last 12 months, one extension; 18 months of cooling-off.
* Art. 64(4)(a) and (c): single programming document by 30 November, sent by 31 January;
  annual report by 1 July. Art. 9(1): thematic review plans by 1 December.
* Art. 68(3): Chair's term four years, one extension; Art. 70(5): Executive Director five years,
  assessment in the last nine months, one extension.
* Art. 72(2) and (3): Administrative Board of Review of five, deciding by at least three.
  Art. 74(2) to (4): review requested within one month, opinion within two months, a request for
  suspension not decided within 14 days is deemed rejected.
* Art. 77(6)(e): fee of a non-selected entity at most 20 % of that of a selected entity with the
  same turnover.
* Art. 102(1): report by 31 December 2030 and every five years.
* Art. 106(1): until 27 June 2028 Art. 11 applies only to the financial sector; Art. 106(2): in
  the first selection, at most the 40 entities operating in the most Member States; Art. 106(3):
  no additional selection in the first selection.
* Art. 108: entry into force on the seventh day following publication (19 June 2024), so
  26 June 2024; application from 1 July 2025; Arts. 1, 4, 49, 53 to 55, 57 to 66, 68 to 71, 100,
  101 and 107 from 26 June 2024; Art. 103 from 31 December 2025.

## Differences from the figures given in the request

The text prevails over the figures in the request: the pecuniary sanctions are in Art. 22 and the
periodic penalty payments in Art. 23 (Art. 21 lists administrative measures); there is no test
of high risk in four Member States (Art. 13(1) requires a high residual risk profile of an
entity operating in at least six Member States); the cap of 40 is binding only in the first
selection (Art. 106(2)), later limits must be above 40 (Art. 13(2)); EUR 10 000 000 is the
ceiling after coefficients for points (c) and (d), not a floor; the application dates are in
Art. 108; the Regulation provides assessments (Art. 30) and peer reviews (Arts. 35 and 48), not
mutual evaluations; no provision fixes 2028 for direct supervision, which follows from
Art. 13(4).

## Assumptions

* Art. 13(2) and Art. 106(2): exact ties in both the number of Member States and the ratio are
  not resolved by the text; the model keeps the order of the input list (stable sort).
* Art. 13(2): a limit that is not above 40, or set when 40 or fewer qualify, has no effect.
* Art. 13(3): the candidates are entities established or registered in the Member State whose
  residual risk profile is high, without the six-Member-State condition of Art. 12(1), since the
  additional process is "in that Member State" on the basis of the Art. 12(7)(b) methodology.
* Art. 13(4): "six months after publication" is a start date, computed with plain month
  addition; "within six months" is a time limit, computed under Regulation 1182/71.
* Art. 14(4): the timeframe allowing transfer by the proposed date ends on that date.
* Art. 22(3) and Annex II: a breach of group-wide policies (Annex II point 2) identified in one
  Member State, or of internal policies (point 4) identified in two or more, falls under no
  point of Art. 22(3); the model returns no category.
* Art. 22(4) and Annex I: each repetition adds one coefficient of 1,1; the coefficients are kept
  in tenths; an amount reduced below zero by the mitigating coefficients is zero.
* Art. 22(6) and (7): the ceiling applies to the total, after adding the benefit or losses;
  point (e) has no ceiling after coefficients, since paragraphs 6 and 7 do not mention it.
* Art. 23(3): the average daily turnover is the turnover of the preceding business year divided
  by its number of days, given as an input.
* Arts. 61 and 66: "simple majority of its members" counts the voting members; the casting vote
  applies only when all of them vote and split equally. Art. 61(2): the population figures are
  those used for the Council (an input).
* Art. 92a, inserted by Regulation 2025/2088, has no application date in Art. 108; the model
  gives it none.
-/

namespace EuLaw.Finance.AMLA

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState Vote Qmv ballotOf allStates)

/-- Helper for Art. 22: EUR amounts in cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Establishment, seat and dates (Arts. 1, 4, 106, 108) -/

/-- Art. 4: seat of the Authority. -/
def seatCity : String := "Frankfurt am Main"

/-- Art. 4: the seat is in Germany. -/
def seatMemberState : MemberState := .germany

/-- Art. 108: publication in the Official Journal, 19 June 2024. -/
def published : Date := ⟨2024, 6, 19⟩

/-- Art. 108, first paragraph: entry into force on the seventh day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 108: entry into force on 26 June 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 6, 26⟩ := by decide

/-- Art. 108, second paragraph: general date of application. -/
def generalApplication : Date := ⟨2025, 7, 1⟩

/-- Art. 108, third paragraph: date of application of Art. 103 (amendments to Regulation
    1093/2010). -/
def art103Application : Date := ⟨2025, 12, 31⟩

/-- Art. 108, third paragraph: articles applying from 26 June 2024 (Arts. 1, 4, 49, 53 to 55,
    57 to 66, 68 to 71, 100, 101 and 107). -/
def earlyArticles : List Nat :=
  [1, 4, 49, 53, 54, 55, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 68, 69, 70, 71, 100, 101, 107]

/-- Art. 108: date from which a numbered article applies (Art. 92a excluded, see Assumptions). -/
def appliesFrom (art : Nat) : Date :=
  if earlyArticles.contains art then ⟨2024, 6, 26⟩
  else if art == 103 then art103Application
  else generalApplication

/-- Art. 108: no article applies before entry into force. -/
theorem entryIntoForce_le_appliesFrom (art : Nat) : entryIntoForce ≤ appliesFrom art := by
  unfold appliesFrom
  split
  · decide
  · split <;> decide

/-- Art. 108: every numbered article applies by 31 December 2025. -/
theorem appliesFrom_le (art : Nat) : appliesFrom art ≤ art103Application := by
  unfold appliesFrom
  split
  · decide
  · split <;> decide

/-- Art. 106(1): until 27 June 2028, Art. 11 applies only to the financial sector. -/
def art11FullDate : Date := ⟨2028, 6, 27⟩

/-- Art. 106(1): whether the duties of Art. 11 (central database) bind a supervisor or entity on
    day `d`; non-financial supervisors may comply voluntarily before that date. -/
def art11Applies (financialSector : Bool) (d : Date) : Bool :=
  financialSector || decide (art11FullDate ≤ d)

/-- Art. 106(1): from 27 June 2028 Art. 11 applies to every sector. -/
theorem art11_all_sectors (fs : Bool) {d : Date} (h : art11FullDate ≤ d) :
    art11Applies fs d = true := by
  simp [art11Applies, h]

/-! ## Assessment for direct supervision (Art. 12) -/

/-- Art. 12(3): classification of inherent and residual risk profiles. -/
inductive RiskLevel where
  | low
  | medium
  | substantial
  | high
  deriving DecidableEq, Repr

/-- Art. 12(3): rank of a risk level, from 0 (low) to 3 (high). -/
def RiskLevel.rank : RiskLevel → Nat
  | .low => 0
  | .medium => 1
  | .substantial => 2
  | .high => 3

/-- Art. 12(3): high is the top of the scale. -/
theorem rank_le_high (r : RiskLevel) : r.rank ≤ RiskLevel.high.rank := by
  cases r <;> decide

/-- Art. 12(4): categories of obliged entities with a separate methodology. -/
inductive Category where
  | creditInstitution
  | bureauDeChange
  | collectiveInvestment
  | creditProvider
  | eMoneyInstitution
  | investmentFirm
  | paymentInstitution
  | lifeInsurer
  | lifeInsuranceIntermediary
  | cryptoAssetServiceProvider
  | otherFinancialInstitution
  deriving DecidableEq, Repr

/-- Art. 12(4): the eleven categories. -/
def categories : List Category :=
  [.creditInstitution, .bureauDeChange, .collectiveInvestment, .creditProvider,
   .eMoneyInstitution, .investmentFirm, .paymentInstitution, .lifeInsurer,
   .lifeInsuranceIntermediary, .cryptoAssetServiceProvider, .otherFinancialInstitution]

/-- Art. 12(4): there are eleven categories. -/
theorem categories_length : categories.length = 11 := rfl

/-- Arts. 12 and 13: a credit or financial institution, or a group at the highest level of
    consolidation in the Union (Art. 2(1)(1)). -/
structure Entity where
  /-- Identifier. -/
  id : Nat
  /-- Art. 12(1): number of Member States where it operates, home Member State included,
      through establishments or under the freedom to provide services. -/
  memberStates : Nat
  /-- Art. 12(3) and 13(1): residual risk profile (group-wide for a group). -/
  residualRisk : RiskLevel
  /-- Art. 13(2): volume of transactions with third countries in the last financial year. -/
  thirdCountryVolume : Nat
  /-- Art. 13(2): total volume of transactions in the last financial year. -/
  totalVolume : Nat
  /-- Art. 13(3), first subparagraph: Member States where it is established, authorised or
      registered, or has a subsidiary. -/
  presentIn : List MemberState
  /-- Art. 13(3), second subparagraph: Member States where it is established or registered. -/
  establishedIn : List MemberState
  deriving DecidableEq, Repr

/-- Art. 12(1): minimum number of Member States for the periodic assessment. -/
def minMemberStates : Nat := 6

/-- Art. 12(1): the entity is subject to the periodic assessment. -/
def inScope (e : Entity) : Bool := decide (minMemberStates ≤ e.memberStates)

/-- Art. 12(7): deadline for the draft regulatory technical standards. -/
def rtsDeadline : Date := ⟨2026, 1, 1⟩

/-- Art. 12(8): maximum interval in years between reviews of the benchmarks and methodology. -/
def methodologyReviewYears : Nat := 3

/-! ## Selection (Art. 13 and Art. 106(2) and (3)) -/

/-- Art. 13(1): an assessed entity with a high residual risk profile qualifies. -/
def qualifies (e : Entity) : Bool := inScope e && e.residualRisk == .high

/-- Art. 13(1): qualifying entities of a pool. -/
def qualifying (pool : List Entity) : List Entity := pool.filter qualifies

/-- Art. 13(2), third and fourth subparagraphs, and Art. 106(2): `a` ranks ahead of `b` when it
    operates in more Member States or, with as many, has a higher ratio of transactions with
    third countries (cross-multiplied). -/
def ranksAhead (a b : Entity) : Bool :=
  decide (a.memberStates > b.memberStates) ||
  (a.memberStates == b.memberStates &&
    decide (a.thirdCountryVolume * b.totalVolume > b.thirdCountryVolume * a.totalVolume))

/-- Helper for Art. 13(2): no entity ranks ahead of itself. -/
theorem ranksAhead_irrefl (a : Entity) : ranksAhead a a = false := by
  simp [ranksAhead]

/-- Art. 13(2) and Art. 106(2): order by rank (stable, so exact ties keep the input order). -/
def sortByRank (l : List Entity) : List Entity := l.mergeSort (fun a b => !ranksAhead b a)

/-- Art. 13(2), first subparagraph: an agreed limit is valid only if more than 40 qualify and the
    limit is greater than 40. -/
def limitValid (qualifyingCount agreed : Nat) : Bool :=
  decide (40 < qualifyingCount) && decide (40 < agreed)

/-- Art. 13(2) and Art. 106(2): the maximum number of selected entities, if any. In the first
    selection, 40 when more than 40 qualify; later, a valid agreed limit. -/
def selectionCap (first : Bool) (qualifyingCount : Nat) (agreed : Option Nat) : Option Nat :=
  if first then (if 40 < qualifyingCount then some 40 else none)
  else match agreed with
    | some n => if limitValid qualifyingCount n then some n else none
    | none => none

/-- Art. 106(2): in the first selection the cap is 40. -/
theorem first_cap_eq {q n : Nat} {a : Option Nat} (h : selectionCap true q a = some n) :
    n = 40 := by
  by_cases hq : 40 < q
  · simp [selectionCap, hq] at h; omega
  · simp [selectionCap, hq] at h

/-- Art. 13(2): in later selections a cap is always greater than 40. -/
theorem later_cap_gt {q n : Nat} {a : Option Nat} (h : selectionCap false q a = some n) :
    40 < n := by
  cases a with
  | none => simp [selectionCap] at h
  | some m =>
    by_cases hv : limitValid q m = true
    · simp [selectionCap, hv] at h
      subst h
      simp [limitValid] at hv
      omega
    · simp [selectionCap, hv] at h

/-- Art. 13(1) and (2), Art. 106(2): the entities selected under a cap. -/
def mainSelection (cap : Option Nat) (pool : List Entity) : List Entity :=
  match cap with
  | none => qualifying pool
  | some n => (sortByRank (qualifying pool)).take n

/-- Art. 13(2) and Art. 106(2): never more selected entities than the cap. -/
theorem mainSelection_length_le (n : Nat) (pool : List Entity) :
    (mainSelection (some n) pool).length ≤ n := by
  simp only [mainSelection, List.length_take]
  exact Nat.min_le_left _ _

/-- Art. 13(1): every selected entity is in the pool and qualifies. -/
theorem mem_mainSelection {cap : Option Nat} {pool : List Entity} {e : Entity}
    (h : e ∈ mainSelection cap pool) : e ∈ pool ∧ qualifies e = true := by
  cases cap with
  | none => simpa [mainSelection, qualifying, List.mem_filter] using h
  | some n =>
    have h1 := List.mem_of_mem_take h
    simp only [sortByRank, List.mem_mergeSort] at h1
    simpa [qualifying, List.mem_filter] using h1

/-- Art. 13(1) and (2): when no more entities qualify than the cap, all of them are selected. -/
theorem all_selected_of_le {n : Nat} {pool : List Entity} (h : (qualifying pool).length ≤ n)
    {e : Entity} (he : e ∈ qualifying pool) : e ∈ mainSelection (some n) pool := by
  simp only [mainSelection]
  rw [List.take_of_length_le (by simpa [sortByRank] using h)]
  simpa [sortByRank] using he

/-- Art. 12(1) and 13(1): a selected entity operates in at least six Member States and has a
    high residual risk profile. -/
theorem selected_six_high {cap : Option Nat} {pool : List Entity} {e : Entity}
    (h : e ∈ mainSelection cap pool) : 6 ≤ e.memberStates ∧ e.residualRisk = .high := by
  have h2 := (mem_mainSelection h).2
  simp [qualifies, inScope, minMemberStates] at h2
  exact ⟨of_decide_eq_true h2.1, h2.2⟩

/-- Art. 13(3), first subparagraph: a Member State where some selected entity is established,
    authorised, registered or has a subsidiary. -/
def stateCovered (sel : List Entity) (m : MemberState) : Bool :=
  sel.any (fun e => e.presentIn.contains m)

/-- Art. 13(3), second subparagraph: candidates of the additional selection in Member State `m`. -/
def additionalCandidates (pool : List Entity) (m : MemberState) : List Entity :=
  pool.filter (fun e => e.establishedIn.contains m && e.residualRisk == .high)

/-- Art. 13(3), third subparagraph: the candidate operating in the most Member States, then with
    the highest third-country ratio. -/
def additionalPick (pool : List Entity) (m : MemberState) : Option Entity :=
  (sortByRank (additionalCandidates pool m)).head?

/-- Art. 13(1) to (3) and Art. 106(2) and (3): the full list; the additional selection of
    Art. 13(3) is not run in the first selection. -/
def fullSelection (first : Bool) (cap : Option Nat) (pool : List Entity)
    (states : List MemberState) : List Entity :=
  let main := mainSelection cap pool
  if first then main
  else main ++ states.filterMap
    (fun m => if stateCovered main m then none else additionalPick pool m)

/-- Art. 106(3): no additional selection in the first selection. -/
theorem first_no_additional (cap : Option Nat) (pool : List Entity) (states : List MemberState) :
    fullSelection true cap pool states = mainSelection cap pool := by
  simp [fullSelection]

/-- Art. 13(3): an additionally selected entity has a high risk profile and is established or
    registered in the Member State concerned. -/
theorem additionalPick_spec {pool : List Entity} {m : MemberState} {e : Entity}
    (h : additionalPick pool m = some e) :
    e.establishedIn.contains m = true ∧ e.residualRisk = .high := by
  have h1 : e ∈ sortByRank (additionalCandidates pool m) := List.mem_of_head? h
  simp only [sortByRank, List.mem_mergeSort, additionalCandidates, List.mem_filter,
    Bool.and_eq_true, beq_iff_eq] at h1
  exact h1.2

/-- Art. 13(4): the first selection commences by 1 July 2027. -/
def firstSelectionDeadline : Date := ⟨2027, 7, 1⟩

/-- Art. 13(4): each selection is concluded within six months of its commencement (day number). -/
def selectionConclusionDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months 6)

/-- Art. 13(4): the `k`-th later selection starts `3k` years after the commencement of the first. -/
def selectionStart (first : Date) (k : Nat) : Date := first.addMonths (36 * k)

/-- Art. 13(4): direct supervision commences six months after publication of the list. -/
def directSupervisionStart (publication : Date) : Date := publication.addMonths 6

/-- Art. 13(4): a later publication never brings direct supervision forward. -/
theorem directSupervisionStart_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    directSupervisionStart a ≤ directSupervisionStart b :=
  Date.addMonths_mono ha hb h 6

/-- Art. 13(4): supervision never starts before publication. -/
theorem publication_le_supervision {p : Date} (hp : p.Valid) : p ≤ directSupervisionStart p :=
  Date.toDays_le_addMonths hp 6

/-- Art. 13(4): if the first list is published by Monday 3 January 2028 (six months from
    1 July 2027, moved off the weekend), direct supervision starts by 3 July 2028. -/
theorem first_supervision_by {pub : Date} (hv : pub.Valid) (h : pub ≤ ⟨2028, 1, 3⟩) :
    directSupervisionStart pub ≤ ⟨2028, 7, 3⟩ := by
  have h2 := Date.addMonths_mono hv (by decide) h 6
  have h3 : (⟨2028, 1, 3⟩ : Date).addMonths 6 = ⟨2028, 7, 3⟩ := by decide
  unfold directSupervisionStart
  rw [h3] at h2
  exact h2

/-- Art. 13(4), read with Regulation (EU) 2024/1624: the first selection is due before the AMLR
    applies (10 July 2027, as in the AMLD module). -/
theorem firstSelection_before_amlr :
    firstSelectionDeadline < EuLaw.Finance.AMLD.amlrApplication := by decide

/-- Art. 108: the Authority's general application date precedes the repeal of Directive
    2015/849 (AMLD module). -/
theorem application_before_amld_repeal :
    generalApplication < EuLaw.Finance.AMLD.repealDate := by decide

/-- Art. 13(6): an entity on the current list stays under direct supervision until supervision
    under the next list starts, and beyond if it is on that list too. -/
def remainsSupervised (onCurrent onNext : Bool) (nextStart d : Date) : Bool :=
  onCurrent && (decide (d < nextStart) || onNext)

/-- Art. 2(1)(1) and (2): an entity is selected or non-selected, never both. -/
def nonSelected (sel : List Entity) (e : Entity) : Bool := !sel.contains e

/-- Art. 2(1)(2): exclusivity of selected and non-selected entities. -/
theorem selected_xor_nonSelected (sel : List Entity) (e : Entity) :
    (sel.contains e && nonSelected sel e) = false := by
  simp [nonSelected]

/-! ## Transfer on request (Art. 14) and requests to act (Art. 32) -/

/-- Art. 14(4): conditions for agreeing to the transfer (at least one). -/
structure Art14Conditions where
  /-- Art. 14(4)(a): inefficacy of the supervisor's measures for serious, repeated or systematic
      breaches. -/
  inefficacy : Bool
  /-- Art. 14(4)(b): several entities of a group affected and supervisors agree on Union action. -/
  groupWide : Bool
  /-- Art. 14(4)(c): temporary, objective and demonstrable lack of capacity. -/
  lackOfCapacity : Bool

/-- Art. 14(4): the Authority may agree only if one of the conditions is met. -/
def art14MayAgree (c : Art14Conditions) : Bool := c.inefficacy || c.groupWide || c.lackOfCapacity

/-- Art. 14(4): assessment deadline (day number): two months, or until the proposed transfer
    date, whichever is longer. -/
def art14AssessmentDeadline (hol : List Date) (request proposedTransfer : Date) : Nat :=
  max (periodEnd hol request (.months 2)) proposedTransfer.toDays

/-- Art. 14(4): the assessment period is never shorter than two months. -/
theorem art14_two_months (hol : List Date) (r p : Date) :
    periodEnd hol r (.months 2) ≤ art14AssessmentDeadline hol r p :=
  Nat.le_max_left _ _

/-- Art. 32(4): reply of the financial supervisor within 10 working days of notification. -/
def art32ReplyDeadline (hol : List Date) (notified : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol notified.toDays 10

/-- Art. 32(4): the reply deadline falls on a working day. -/
theorem art32ReplyDeadline_isWorking (hol : List Date) (n : Date) :
    isWorkingDay hol (art32ReplyDeadline hol n) = true :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_isWorking hol _ 9

/-- Art. 32(4): ten working days take at least ten calendar days. -/
theorem art32ReplyDeadline_ge (hol : List Date) (n : Date) :
    n.toDays + 10 ≤ art32ReplyDeadline hol n :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 10

/-- Art. 32(7): Commission decision within one month of receipt of the request. -/
def art32CommissionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 32(8): the entity is deemed selected on the tenth working day after notification of
    the decision to the Authority (day number). -/
def art32DeemedSelected (hol : List Date) (decisionNotified : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol decisionNotified.toDays 10

/-- Art. 32(6)(c) and (9)(c): maximum length of a transfer or of its extension, in months. -/
def art32MaxMonths : Nat := 36

/-- Art. 32(6)(c): a proposed length is valid if it is at most three years. -/
def art32LengthValid (months : Nat) : Bool := decide (months ≤ art32MaxMonths)

/-- Art. 32(9): an extension request is timely if made at least two months before expiry, and
    only one extension may be granted. -/
def art32ExtensionAdmissible (request expiry : Date) (alreadyExtended : Bool) : Bool :=
  decide (request.addMonths 2 ≤ expiry) && !alreadyExtended

/-- Art. 32(6)(c) and (9): a transfer lasts at most six years in total. -/
theorem art32_total_le (a b : Nat) (ha : art32LengthValid a = true)
    (hb : art32LengthValid b = true) : a + b ≤ 72 := by
  unfold art32LengthValid art32MaxMonths at ha hb
  have h1 := of_decide_eq_true ha
  have h2 := of_decide_eq_true hb
  omega

/-! ## Administrative measures (Art. 21) -/

/-- Art. 21(1): grounds for applying administrative measures. -/
structure Grounds where
  /-- Art. 21(1)(a): breach found. -/
  breach : Bool
  /-- Art. 21(1)(b): sufficient and demonstrable indications of a likely breach. -/
  likelyBreach : Bool
  /-- Art. 21(1)(c): internal policies, procedures and controls not commensurate to the risks. -/
  inadequateControls : Bool

/-- Art. 21(1): measures may be applied on any of the three grounds. -/
def measuresAvailable (g : Grounds) : Bool := g.breach || g.likelyBreach || g.inadequateControls

/-- Art. 21(2): administrative measures. -/
inductive Measure where
  /-- Art. 21(2)(a). -/
  | recommendation
  /-- Art. 21(2)(b). -/
  | orderToComply
  /-- Art. 21(2)(c). -/
  | publicStatement
  /-- Art. 21(2)(d). -/
  | ceaseAndDesist
  /-- Art. 21(2)(e). -/
  | restrictBusiness
  /-- Art. 21(2)(f). -/
  | governanceChange
  /-- Art. 21(2)(g). -/
  | proposeWithdrawal
  deriving DecidableEq, Repr

/-- Art. 23(1)(a): periodic penalty payments may compel compliance with measures (b), (d), (e)
    and (f) of Art. 21(2) (and with the measures of Art. 21(3)). -/
def ppEnforceable : Measure → Bool
  | .orderToComply | .ceaseAndDesist | .restrictBusiness | .governanceChange => true
  | _ => false

/-- Art. 25(1): measures (c) to (g) of Art. 21(2) are published when adopted on a case of
    Art. 21(1)(a). -/
def publishable : Measure → Bool
  | .recommendation | .orderToComply => false
  | _ => true

/-- Art. 25(1): publication duty for a measure. -/
def mustPublishMeasure (m : Measure) (g : Grounds) : Bool := publishable m && g.breach

/-- Art. 25(1): a recommendation is never published under Art. 25. -/
theorem recommendation_not_published (g : Grounds) :
    mustPublishMeasure .recommendation g = false := rfl

/-- Art. 25(4): publications stay on the website for five years. -/
def publicationUntil (published : Date) : Date := published.addMonths 60

/-- Art. 25(3)(c): no publication only where delay (a) and anonymity (b) are insufficient. -/
def nonPublicationAllowed (delaySufficient anonymitySufficient : Bool) : Bool :=
  !delaySufficient && !anonymitySufficient

/-! ## Pecuniary sanctions (Art. 22, Annexes I and II) -/

/-- Art. 22(3): the points (a) to (e). -/
inductive BreachCategory where
  /-- Art. 22(3)(a): CDD, group-wide policies or reporting, two or more Member States. -/
  | a
  /-- Art. 22(3)(b): CDD, internal policies or reporting, one Member State. -/
  | b
  /-- Art. 22(3)(c): other requirements, two or more Member States. -/
  | c
  /-- Art. 22(3)(d): other requirements, one Member State. -/
  | d
  /-- Art. 22(3)(e): decisions of the Authority under Art. 6(1). -/
  | e
  deriving DecidableEq, Repr

/-- Annex II: source act of a requirement. -/
inductive SourceAct where
  /-- Regulation (EU) 2024/1624 (AMLR). -/
  | amlr
  /-- Regulation (EU) 2023/1113 (transfers of funds and crypto-assets). -/
  | tfr
  deriving DecidableEq, Repr

/-- Annex II: kind of requirement. -/
inductive ReqKind where
  /-- Annex II point 1. -/
  | cdd
  /-- Annex II point 2. -/
  | groupWide
  /-- Annex II point 3. -/
  | reporting
  /-- Annex II point 4. -/
  | internalControls
  /-- Annex II point 5. -/
  | other
  deriving DecidableEq, Repr

/-- Annex II point 1: customer due diligence articles of the AMLR. -/
def annexCdd : List Nat := [19, 20, 21, 22, 23, 25, 26, 33, 34, 36, 39, 42, 44, 46, 47]

/-- Annex II point 2: group-wide policies of the AMLR. -/
def annexGroup : List Nat := [16, 17]

/-- Annex II point 3: reporting, AMLR articles. -/
def annexReportingAmlr : List Nat := [69, 70, 71]

/-- Annex II point 3: reporting, Regulation 2023/1113 articles. -/
def annexReportingTfr : List Nat := [9, 13, 18]

/-- Annex II point 4: internal policies, AMLR articles. -/
def annexInternalAmlr : List Nat := [9, 10, 11, 18, 48, 49]

/-- Annex II point 4: internal policies, Regulation 2023/1113 article. -/
def annexInternalTfr : List Nat := [23]

/-- Annex II point 5: other requirements, AMLR articles. -/
def annexOtherAmlr : List Nat := [73, 77, 78, 79]

/-- Annex II point 5: other requirements, Regulation 2023/1113 articles. -/
def annexOtherTfr : List Nat := [7, 8, 10, 11, 12, 14, 16, 17, 19, 21, 24, 26]

/-- Annex II: the kind of a requirement, if listed. -/
def annexIIKind : SourceAct → Nat → Option ReqKind
  | .amlr, n =>
    if annexCdd.contains n then some .cdd
    else if annexGroup.contains n then some .groupWide
    else if annexReportingAmlr.contains n then some .reporting
    else if annexInternalAmlr.contains n then some .internalControls
    else if annexOtherAmlr.contains n then some .other
    else none
  | .tfr, n =>
    if annexReportingTfr.contains n then some .reporting
    else if annexInternalTfr.contains n then some .internalControls
    else if annexOtherTfr.contains n then some .other
    else none

/-- Annex II: the AMLR lists of points 1 to 5 are pairwise disjoint (checked as: the total
    length equals the number of distinct articles). -/
theorem annexII_amlr_disjoint :
    (annexCdd ++ annexGroup ++ annexReportingAmlr ++ annexInternalAmlr ++ annexOtherAmlr).length
      = (annexCdd ++ annexGroup ++ annexReportingAmlr ++ annexInternalAmlr
          ++ annexOtherAmlr).eraseDups.length := by decide

/-- Art. 22(3)(a) to (d): category of a breach by kind and by the number of Member States where
    it was identified (`multi` for two or more); `none` for the gaps (see Assumptions). -/
def category : ReqKind → Bool → Option BreachCategory
  | .cdd, true | .groupWide, true | .reporting, true => some .a
  | .cdd, false | .internalControls, false | .reporting, false => some .b
  | .other, true => some .c
  | .other, false => some .d
  | .groupWide, false | .internalControls, true => none

/-- Art. 22(3) and Annex II: counterexample, a group-wide policy breach found in one Member State
    falls under no point. -/
theorem groupWide_one_state_gap : category .groupWide false = none := rfl

/-- Art. 22(3): minimum basic amount, in cents. -/
def minBasic : BreachCategory → Nat
  | .a => eur 500000
  | _ => eur 100000

/-- Art. 22(3): maximum basic amount, in cents, given the annual turnover (in cents). -/
def maxBasic (annualTurnover : Nat) : BreachCategory → Nat
  | .a => max (eur 2000000) (annualTurnover / 100)
  | .b => max (eur 1000000) (annualTurnover * 5 / 1000)
  | .c => eur 2000000
  | .d | .e => eur 1000000

/-- Art. 22(3): the range of basic amounts is never empty. -/
theorem minBasic_le_maxBasic (t : Nat) (k : BreachCategory) : minBasic k ≤ maxBasic t k := by
  cases k
  · exact Nat.le_trans (by decide) (Nat.le_max_left _ _)
  · exact Nat.le_trans (by decide) (Nat.le_max_left _ _)
  all_goals simp [minBasic, maxBasic, eur]

/-- Art. 22(3): the maximum basic amount does not decrease with turnover. -/
theorem maxBasic_mono {t t' : Nat} (h : t ≤ t') (k : BreachCategory) :
    maxBasic t k ≤ maxBasic t' k := by
  cases k <;> simp only [maxBasic]
  · exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,
      Nat.le_trans (Nat.div_le_div_right h) (Nat.le_max_right _ _)⟩
  · exact Nat.max_le.mpr ⟨Nat.le_max_left _ _,
      Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_right _ h)) (Nat.le_max_right _ _)⟩
  all_goals exact Nat.le_refl _

/-- Art. 22(3): the basic amount is within the limits. -/
def basicInRange (annualTurnover : Nat) (k : BreachCategory) (basic : Nat) : Bool :=
  decide (minBasic k ≤ basic) && decide (basic ≤ maxBasic annualTurnover k)

/-- Art. 22(4) and (5), Annex I: aggravating and mitigating factors. -/
structure Factors where
  /-- Annex I, I.1: number of repetitions (1,1 each). -/
  repetitions : Nat
  /-- Annex I, I.2: committed for more than six months (1,5). -/
  overSixMonths : Bool
  /-- Annex I, I.3: systemic weaknesses revealed (2,2). -/
  systemic : Bool
  /-- Annex I, I.4: committed intentionally (3). -/
  intentional : Bool
  /-- Annex I, I.5: no remedial action since identification (1,7). -/
  noRemedial : Bool
  /-- Annex I, I.6: senior management did not cooperate (1,5). -/
  nonCooperation : Bool
  /-- Annex I, II.1: all necessary measures to prevent the breach (0,7). -/
  preventiveMeasures : Bool
  /-- Annex I, II.2: breach quickly and effectively brought to the Authority's attention (0,4). -/
  selfReported : Bool
  /-- Annex I, II.3: voluntary measures against recurrence (0,6). -/
  voluntaryMeasures : Bool

/-- Art. 22(4) and Annex I: sum of (coefficient - 1) over aggravating factors, in tenths. -/
def aggravatingTenths (f : Factors) : Nat :=
  f.repetitions + (if f.overSixMonths then 5 else 0) + (if f.systemic then 12 else 0) +
  (if f.intentional then 20 else 0) + (if f.noRemedial then 7 else 0) +
  (if f.nonCooperation then 5 else 0)

/-- Art. 22(5) and Annex I: sum of (1 - coefficient) over mitigating factors, in tenths. -/
def mitigatingTenths (f : Factors) : Nat :=
  (if f.preventiveMeasures then 3 else 0) + (if f.selfReported then 6 else 0) +
  (if f.voluntaryMeasures then 4 else 0)

/-- Art. 22(4) and (5): basic amount adjusted by the coefficients (floored at zero). -/
def adjustedAmount (basic : Nat) (f : Factors) : Nat :=
  basic * (10 + aggravatingTenths f - mitigatingTenths f) / 10

/-- Art. 22(4): no factors, no adjustment. -/
def noFactors : Factors := ⟨0, false, false, false, false, false, false, false, false⟩

/-- Art. 22(4) and (5): without factors the amount is the basic amount. -/
theorem adjusted_noFactors (b : Nat) : adjustedAmount b noFactors = b := by
  simp [adjustedAmount, aggravatingTenths, mitigatingTenths, noFactors]

/-- Art. 22(4) and (5): a higher basic amount never gives a lower adjusted amount. -/
theorem adjusted_mono_basic {b b' : Nat} (h : b ≤ b') (f : Factors) :
    adjustedAmount b f ≤ adjustedAmount b' f :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 22(4) and (5): a higher net coefficient never gives a lower amount. -/
theorem adjusted_mono_factors (b : Nat) {f g : Factors}
    (h : 10 + aggravatingTenths f - mitigatingTenths f ≤
      10 + aggravatingTenths g - mitigatingTenths g) :
    adjustedAmount b f ≤ adjustedAmount b g :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 22(5) and Annex I: the three mitigating factors and no aggravating one. -/
def allMitigating : Factors := ⟨0, false, false, false, false, false, true, true, true⟩

/-- Art. 22(5) and Annex I: counterexample, the three mitigating coefficients alone remove
    130 % of the basic amount, so the amount falls to zero. -/
theorem all_mitigating_zero (b : Nat) : adjustedAmount b allMitigating = 0 := by
  simp [adjustedAmount, aggravatingTenths, mitigatingTenths, allMitigating]

/-- Art. 22(6) and (7): ceiling after coefficients, given total annual turnover in the
    preceding business year (Art. 22(8): consolidated for a group); none for point (e). -/
def capAfter (turnoverPrev : Nat) : BreachCategory → Option Nat
  | .a | .b => some (turnoverPrev / 10)
  | .c | .d => some (eur 10000000)
  | .e => none

/-- Art. 22(4) to (7): amount of the pecuniary sanction, benefit or losses added after the
    coefficients, then capped. -/
def sanction (turnoverPrev : Nat) (k : BreachCategory) (basic : Nat) (f : Factors)
    (benefit : Nat) : Nat :=
  match capAfter turnoverPrev k with
  | some m => min (adjustedAmount basic f + benefit) m
  | none => adjustedAmount basic f + benefit

/-- Art. 22(6) and (7): the sanction never exceeds the ceiling. -/
theorem sanction_le_cap {t m : Nat} {k : BreachCategory} (h : capAfter t k = some m)
    (b : Nat) (f : Factors) (x : Nat) : sanction t k b f x ≤ m := by
  unfold sanction
  rw [h]
  exact Nat.min_le_right _ _

/-- Art. 22(6): for points (a) and (b), at most 10 % of turnover. -/
theorem sanction_ab_le (t b x : Nat) (f : Factors) :
    sanction t .a b f x ≤ t / 10 ∧ sanction t .b b f x ≤ t / 10 :=
  ⟨sanction_le_cap rfl b f x, sanction_le_cap rfl b f x⟩

/-- Art. 22(7): for points (c) and (d), at most EUR 10 000 000. -/
theorem sanction_cd_le (t b x : Nat) (f : Factors) :
    sanction t .c b f x ≤ eur 10000000 ∧ sanction t .d b f x ≤ eur 10000000 :=
  ⟨sanction_le_cap rfl b f x, sanction_le_cap rfl b f x⟩

/-- Art. 22(6): counterexample, with a turnover of EUR 3 000 000 the ceiling of point (a)
    (EUR 300 000) is below its minimum basic amount (EUR 500 000). -/
theorem cap_below_minimum : capAfter (eur 3000000) .a = some (eur 300000) ∧
    eur 300000 < minBasic .a := by decide

/-- Art. 22(6) and (7): counterexample, point (e) has no ceiling, so 100 repetitions bring a
    EUR 1 000 000 basic amount to EUR 11 000 000, above the EUR 10 000 000 of points (c), (d). -/
theorem point_e_uncapped :
    sanction 0 .e (eur 1000000) ⟨100, false, false, false, false, false, false, false, false⟩ 0
      = eur 11000000 := by
  decide

/-- Art. 22(2): the Executive Board shall impose a sanction for a serious, repeated or systematic
    breach of directly applicable requirements committed intentionally or negligently. -/
def sanctionMandatory (seriousRepeatedOrSystematic intentOrNegligence : Bool) : Bool :=
  seriousRepeatedOrSystematic && intentOrNegligence

/-! ## Periodic penalty payments (Art. 23) -/

/-- Art. 23(3): daily maximum in cents: 3 % of average daily turnover (legal person) or 2 % of
    average daily income (natural person) over the `days` of the preceding year. -/
def ppDailyCap (legalPerson : Bool) (annual days : Nat) : Nat :=
  annual * (if legalPerson then 3 else 2) / (100 * days)

/-- Art. 23(3): the cap for a natural person never exceeds that for a legal person with the same
    figure. -/
theorem ppDailyCap_natural_le (annual days : Nat) :
    ppDailyCap false annual days ≤ ppDailyCap true annual days := by
  simp only [ppDailyCap]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))

/-- Art. 23(3): the cap does not decrease with turnover or income. -/
theorem ppDailyCap_mono (lp : Bool) {a a' : Nat} (h : a ≤ a') (days : Nat) :
    ppDailyCap lp a days ≤ ppDailyCap lp a' days :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 23(4): last date of periodic penalty payments, six months after notification, plus at
    most six more months from the expiry of that period when extended. -/
def ppEnd (notified : Date) (extended : Bool) : Date :=
  if extended then (notified.addMonths 6).addMonths 6 else notified.addMonths 6

/-- Art. 23(4): the additional period never shortens the payments. -/
theorem ppEnd_extended_ge {n : Date} (hn : n.Valid) : ppEnd n false ≤ ppEnd n true :=
  Date.toDays_le_addMonths (Date.addMonths_valid hn 6) 6

/-- Art. 23(5): payments may run retroactively from the date of application of the measure;
    total maximum (cents) between that start and the end date. -/
def ppTotalCap (daily : Nat) (start finish : Date) : Nat := daily * (finish.toDays - start.toDays)

/-! ## Review (Arts. 72 and 74) -/

/-- Art. 72(2): members of the Administrative Board of Review. -/
def aborMembers : Nat := 5

/-- Art. 72(3): the Administrative Board of Review decides by at least three of five. -/
def aborDecides (yes : Nat) : Bool := decide (3 ≤ yes)

/-- Art. 72(3): three is a majority of five. -/
theorem abor_majority : 2 * 3 > aborMembers := by decide

/-- Art. 74(2): request for review within one month of notification (day number). -/
def reviewRequestDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 1)

/-- Art. 74(3): opinion within two months of receipt of the request (day number). -/
def reviewOpinionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 2)

/-- Art. 74(4): a request for suspension not decided within 14 days is deemed rejected; the day
    number from which it is deemed rejected. -/
def suspensionDeemedRejected (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 14) + 1

/-! ## Oversight of supervisors and FIUs (Arts. 30, 34, 35, 40, 48, 51) -/

/-- Art. 30(1): an assessment cycle lasts at most seven years. -/
def cycleLengthValid (years : Nat) : Bool := decide (years ≤ 7)

/-- Arts. 30(1) and 35(7): two-thirds majority of the members of the General Board. -/
def twoThirds (yes members : Nat) : Bool := decide (2 * members ≤ 3 * yes)

/-- Art. 34(5): recommendation within six months of the start of the investigation. -/
def art34RecommendationDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.months 6)

/-- Art. 34(5) and (7): the supervisor informs within 10 working days of receipt. -/
def art34ReplyDeadline (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 10

/-- Art. 34(6): compliance within one month of receipt of the recommendation; afterwards the
    Commission may issue a formal opinion. -/
def art34ComplianceDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 34(6): formal opinion within three months of adoption of the recommendation, extendable
    by one month. -/
def art34OpinionDeadline (hol : List Date) (adopted : Date) (extended : Bool) : Nat :=
  periodEnd hol adopted (.months (if extended then 4 else 3))

/-- Arts. 35(6) and 48(6): follow-up report two years after publication of the peer review. -/
def followUpDue (published : Date) : Date := published.addMonths 24

/-- Arts. 35(7) and 48(7): years between peer review work plans. -/
def workPlanYears : Nat := 2

/-- Art. 48(7) and Art. 106(4): participation of an FIU in the `k`-th peer review process
    (counted from 1) is mandatory, except in the first two. -/
def fiuParticipationMandatory (k : Nat) : Bool := decide (3 ≤ k)

/-- Art. 40(3): FIUs in relevant Member States are invited within five days of notification. -/
def jointAnalysisInviteDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.days 5)

/-- Art. 40(4): the joint analysis is launched within 20 days of the initial assessment. -/
def jointAnalysisLaunchDeadline (hol : List Date) (assessed : Date) : Nat :=
  periodEnd hol assessed (.days 20)

/-- Art. 40(5): an FIU declining gives reasons within five days of the invitation. -/
def jointAnalysisRefusalDeadline (hol : List Date) (invited : Date) : Nat :=
  periodEnd hol invited (.days 5)

/-- Art. 51(1): objection period for a regulatory technical standard, three months, extended by
    three months at the initiative of Parliament or Council. -/
def rtsObjectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 6 else 3))

/-! ## Governance (Arts. 57 to 72, 77, 102) -/

/-- Art. 57(2)(a), (b) and (3)(a), (b): voting members of the General Board, the Chair and one
    per Member State (one shared vote per Member State in supervisory composition). -/
def generalBoardVoting (nStates : Nat) : Nat := nStates + 1

/-- Art. 57: with 27 Member States, 28 voting members. -/
theorem generalBoard_28 : generalBoardVoting 27 = 28 := rfl

/-- Arts. 61(1) and 66(1): simple majority of the members, the Chair having a casting vote in a
    tied vote. -/
def adopted (members yes no : Nat) (chairInFavour : Bool) : Bool :=
  decide (members < 2 * yes) ||
  (decide (2 * yes = members) && decide (2 * no = members) && chairInFavour)

/-- Arts. 61(1) and 66(1): adoption requires at least half of the members in favour. -/
theorem adopted_half {m y n : Nat} {c : Bool} (h : adopted m y n c = true) : m ≤ 2 * y := by
  simp [adopted] at h
  omega

/-- Art. 66(1) and (2): with an odd number of voting members there is never a casting vote. -/
theorem adopted_odd {m y n : Nat} (c : Bool) (hm : m % 2 = 1) :
    adopted m y n c = decide (m < 2 * y) := by
  have : ¬ (2 * y = m) := by omega
  simp [adopted, this]

/-- Art. 61(2): qualified majority under Art. 16(4) TEU for acts under Arts. 49, 53, 54 and 55,
    among the 27 Member State members (the Chair does not vote), with population figures `pop`. -/
def generalBoardQmv (pop : MemberState → Nat) (v : MemberState → Vote) : Prop :=
  Qmv (ballotOf pop allStates v)

instance (pop : MemberState → Nat) (v : MemberState → Vote) :
    Decidable (generalBoardQmv pop v) := inferInstanceAs (Decidable (Qmv _))

/-- Art. 61(2): acts of the General Board that need a qualified majority. -/
def qmvArticles : List Nat := [49, 53, 54, 55]

/-- Art. 62(2): minimum number of ordinary meetings per year. -/
def ordinaryMeetings : Nat := 2

/-- Art. 62(2): one third of the members may request a meeting. -/
def canRequestMeeting (requesters members : Nat) : Bool := decide (members ≤ 3 * requesters)

/-- Art. 63(1) and Art. 66(2): voting members of the Executive Board: the Chair and five
    full-time members, plus the Commission on matters of Art. 64(4)(a) to (l). -/
def executiveBoardVoting (art64_4_aToL : Bool) : Nat := if art64_4_aToL then 7 else 6

/-- Art. 66(2): on Art. 64(4)(a) to (l) matters the Executive Board has no tie when all vote. -/
theorem executiveBoard_no_tie (y n : Nat) (c : Bool) :
    adopted (executiveBoardVoting true) y n c = decide (7 < 2 * y) :=
  adopted_odd c rfl

/-- Arts. 63(5) and 68(3): terms of four years of the Chair and of the full-time members. -/
def termEnd (start : Date) : Date := start.addMonths 48

/-- Art. 70(5): term of five years of the Executive Director. -/
def edTermEnd (start : Date) : Date := start.addMonths 60

/-- Arts. 63(5), 68(3) and 70(5): the assessment takes place in the `months` (12, or 9 for the
    Executive Director) preceding the end of the term. -/
def inAssessmentWindow (months : Nat) (d termEnd : Date) : Bool :=
  decide (d < termEnd) && decide (termEnd ≤ d.addMonths months)

/-- Arts. 63(5), 68(3) and 70(5): a term may be extended only once. -/
def mayExtend (alreadyExtended : Bool) : Bool := !alreadyExtended

/-- Art. 63(8): former Executive Board members may not work for a selected entity for 18 months. -/
def coolingOffEnd (leftOffice : Date) : Date := leftOffice.addMonths 18

/-- Art. 63(8): whether work with a selected obliged entity is allowed on day `d`. -/
def mayJoinSelectedEntity (leftOffice d : Date) : Bool := decide (coolingOffEnd leftOffice ≤ d)

/-- Art. 64(4)(a): the single programming document is adopted by 30 November. -/
def programmingAdoption (y : Nat) : Date := ⟨y, 11, 30⟩

/-- Art. 64(4)(a): and transmitted by 31 January of the following year. -/
def programmingTransmission (y : Nat) : Date := ⟨y + 1, 1, 31⟩

/-- Art. 64(4)(c): the annual report is transmitted by 1 July. -/
def annualReportDue (y : Nat) : Date := ⟨y, 7, 1⟩

/-- Art. 9(1): thematic review plans are sent by 1 December. -/
def thematicPlansDue (y : Nat) : Date := ⟨y, 12, 1⟩

/-- Art. 77(6)(e): the fee of a non-selected entity is at most 20 % of that of a selected entity
    with the same income or turnover. -/
def feeRatioOk (nonSelectedFee selectedFee : Nat) : Bool :=
  decide (5 * nonSelectedFee ≤ selectedFee)

/-- Art. 102(1): the `k`-th evaluation report is due by 31 December 2030 + 5k. -/
def evaluationDue (k : Nat) : Date := ⟨2030 + 5 * k, 12, 31⟩

end EuLaw.Finance.AMLA
