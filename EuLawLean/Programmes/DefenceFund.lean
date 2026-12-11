import EuLawLean.Programmes.HorizonEurope
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# European Defence Fund: Regulation (EU) 2021/697

Regulation (EU) 2021/697 of the European Parliament and of the Council of 29 April 2021
establishing the European Defence Fund and repealing Regulation (EU) 2018/1092, OJ L 170,
12.5.2021, p. 149, ELI <http://data.europa.eu/eli/reg/2021/697/oj>.

## Version used and amendments checked

Consolidated text 02021R0697-20251223, retrieved from CELLAR, with the later amending act applied
by hand. Four versions are modelled (`Version`), each from the entry into force of its act:

* the original text (in force on its publication, 12 May 2021, Art. 37; applies from
  1 January 2021);
* M1, Regulation (EU) 2024/795 (STEP), OJ L 29.2.2024, in force the day after publication,
  1 March 2024 (its Art. 18 read in this run): Art. 4(1) and (2)(a), (b) replaced, Art. 4(5)
  added;
* M2, Regulation (EU) 2025/2653, OJ L 22.12.2025, in force the day after publication,
  23 December 2025 (its Art. 3 read in this run): Arts. 5 and 6 replaced (Ukraine becomes an
  associated country), Art. 8a inserted;
* Regulation (EU) 2026/2382, OJ L 3.11.2026, in force on the twentieth day after publication,
  23 November 2026 (its Arts. 5 and 6 read in this run). It is not in the consolidated text and
  was applied by hand: Art. 2(6a), (17), (18a); Art. 4(6); Art. 6; Art. 8(2); Art. 9(6) third
  subparagraph (applicable from 1 January 2025); Art. 11(1) second subparagraph; Art. 12;
  Art. 13(2) and (3)(a), (b); Art. 14(1); Art. 17(2)(b); Art. 22 deleted; Art. 23(3), (4) and
  (6); Art. 24(1).

No judgment of the Court of Justice is cited (CELLAR links none to this act). Pending proposals
were not checked against their text; none is modelled. No module models the multiannual
financial framework, and the Financial Regulation module does not model its Art. 190 (to which
Art. 13(1) refers), so neither is reused here. Reused: `HorizonEurope` (the defence envelope of
its Art. 12(1), the flat rate of indirect costs, the mutual insurance mechanism of its Art. 37,
the EUR 500 000 capacity threshold), `OfficialJournal.entryIntoForce` and the examination
procedure of `Comitology`.

## Checked figures and rules

* Art. 1: period 1 January 2021 to 31 December 2027.
* Art. 2(15): mid-cap, not an SME, at most 3 000 persons; Art. 2(24): non-associated
  third-country entity; Art. 2(6a) (2026/2382): cross-border SMEs.
* Art. 4(1), (2): EUR 7 953 000 000 = 2 651 000 000 (research) + 5 302 000 000 (development) in
  the original; EUR 9 453 000 000 = 3 151 000 000 + 6 302 000 000 since STEP (the STEP increase
  is exactly the EUR 1 500 000 000 of Art. 4(5)); reallocation of up to 20 %.
* Art. 4(4): at least 4 % and at most 8 % of the envelope for disruptive technologies
  (EUR 378 120 000 to 756 240 000 since STEP).
* Art. 4(5): EUR 1 500 000 000 for STEP objectives; Art. 4(6): annual instalments.
* Art. 5: associated countries: the EEA EFTA States; Ukraine since 23 December 2025.
* Art. 8(2): indirect management; Art. 8a(3), (4): transferred shared-management resources,
  up to 100 % for points (e) to (h) of Art. 10(3), transfer back after 30 September 2027.
* Art. 9(1) to (4): establishment, assets and executive management in the Union or an
  associated country, no control by a non-associated third country or entity unless guarantees
  are approved; Art. 9(5), (6): costs outside not eligible, with the Ukraine testing exception
  of 2026/2382 from 1 January 2025; Art. 9(8): subcontractors involved (10 %).
* Art. 10(3): nine activities; Art. 10(4): at least three eligible entities in at least three
  different Member States or associated countries, and at least three of them, in at least two
  different countries, independent of each other; Art. 10(5): exemptions; Art. 10(6).
* Art. 12 (original and as replaced by 2026/2382) and former Art. 22: award criteria.
* Art. 13(1), (2): up to 100 %; 20 % for system prototypes; 80 % for testing, qualification and
  certification until 22 November 2026, 100 % since. Art. 13(3): for development actions,
  +10 points for PESCO (and SEAP since 2026/2382); for SMEs, if at least 10 % of costs go to
  SMEs, + the percentage going to SMEs in countries of non-SME recipients, capped at 5 points
  (10 points since 2026/2382), + twice the percentage going to cross-border SMEs; +10 points for
  at least 15 % to mid-caps; overall increase at most 35 points and support at most 100 %.
* Art. 14: financial capacity of the coordinator only, from EUR 500 000 requested, all
  applicants below it if there are doubts; since 2026/2382 the coordinator only, without a
  threshold; never where viability is guaranteed by a Member State; the guarantor's capacity.
* Art. 15: indirect costs at 25 % or actual indirect costs; Art. 16: lump sums only where the
  Union grant co-finances less than 50 %; Art. 18: mutual insurance mechanism.
* Art. 21: additional eligibility for development actions (two Member States or associated
  countries).
* Art. 23(4): notification of transfers of ownership of development results; since 2026/2382
  only within three years of the final payment.
* Art. 29: interim evaluation by 31 December 2024, final by 31 December 2031.
* Art. 33(2), (6): delegation from 12 May 2021, two months plus two for objections.
* Art. 34(2): no opinion, no implementing act.
* Arts. 35 to 37: repeal of Regulation 2018/1092 from 1 January 2021, transition, application.

## Assumptions

* Amounts are in euro cents, rates in basis points. Shares of eligible costs are compared with
  the 10 % and 15 % thresholds by cross-multiplication; the SME bonus is the share in basis
  points, rounded down.
* Art. 4(2): the 20 % reallocation is measured on the amount allocated to the line from which
  the money is moved.
* Art. 10(4): control is modelled by a control group: two entities with the same group are
  controlled by the same entity or control each other.
* Art. 10(5): an action is exempt as "relating to" studies when all its activities are studies
  of point (c).
* Art. 13: the increases of para. 3 are added to the rate of para. 1 or 2 of the activity
  (2026/2382 says so for prototypes); research actions get no increase. The SME cost classes
  are inputs: under 2026/2382, SMEs established in a country whose only non-SME recipients are
  mid-caps are neither "domestic" (point (b), second subparagraph) nor "cross-border"
  (Art. 2(6a)); they count only for the 10 % threshold (`smeOther`).
* Art. 14(1), original: above EUR 500 000 only the coordinator is verified even if there are
  doubts on another applicant, because the doubt rule is stated only "where the requested
  funding ... is below EUR 500 000". The other reading (doubts trigger verification of all
  applicants at any amount), which `HorizonEurope.financialCapacityVerified` adopts for the
  similar Art. 27 of Regulation 2021/695, is not modelled.
* Art. 5: association follows from the wording of Art. 5 alone; the "conditions laid down in"
  the EEA Agreement and the EU-Ukraine Association Agreement (for example a decision of the EEA
  Joint Committee for each EEA EFTA State) were not read and are not modelled.
* Dates: the interim evaluation of Art. 29(2) is due the day before the fourth anniversary of
  1 January 2021 (Reg. 1182/71, Art. 3(2)(c)); the months of Art. 33(6) and the three years of
  Art. 23(4) are counted with `Date.addMonths` (36 months), without the Art. 3(4) extension.
* Art. 8a(4): resources may be transferred back once 30 September 2027 has passed without a
  legal commitment.
* Art. 9(6): the Ukraine testing exception is relied on from the entry into force of
  2026/2382, for costs incurred from 1 January 2025.
* Art. 23(4), as amended: a transfer before the final payment is "within three years" of it.
* Art. 36(3) refers to "the expenses provided for in Article 4(4)" (disruptive technologies);
  Art. 4(3) (technical and administrative assistance) may have been meant. It is modelled as
  written, as a rule on appropriations after 2027.
* The version applicable to a fact is the one in force on the date of that fact.
-/

namespace EuLaw.Programmes.DefenceFund

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates and versions (Arts. 1, 35 to 37; amending acts) -/

/-- Art. 37: publication in the OJ, 12 May 2021. -/
def published : Date := ⟨2021, 5, 12⟩

/-- Art. 37: entry into force on the day of publication. -/
def entryIntoForce : Date := ⟨2021, 5, 12⟩

/-- Art. 37: the rule "on the day of its publication" gives 12 May 2021. -/
theorem entryIntoForce_eq :
    Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication) =
      entryIntoForce := by decide

/-- Arts. 1 and 37: application and start of the programme period, 1 January 2021. -/
def implementationStart : Date := ⟨2021, 1, 1⟩

/-- Art. 1: end of the programme period, 31 December 2027. -/
def programmeEnd : Date := ⟨2027, 12, 31⟩

/-- Art. 1: whether a date falls within the period 2021 to 2027. -/
def inPeriod (d : Date) : Bool := implementationStart ≤ d && d ≤ programmeEnd

/-- Art. 37: the Regulation applies before it entered into force. -/
theorem applies_retroactively : implementationStart < entryIntoForce := by decide

/-- Art. 4 as amended by Regulation 2024/795 (STEP), OJ 29.2.2024: in force on 1 March 2024. -/
def stepInForce : Date := ⟨2024, 3, 1⟩

/-- Art. 4 as amended: Regulation 2024/795 enters into force "the day following that of its
    publication". -/
theorem stepInForce_eq :
    Institutions.OfficialJournal.entryIntoForce ⟨2024, 2, 29⟩ (some .dayFollowing) =
      stepInForce := by decide

/-- Arts. 5, 6 and 8a as amended by Regulation 2025/2653, OJ 22.12.2025: in force on
    23 December 2025. -/
def ukraineInForce : Date := ⟨2025, 12, 23⟩

/-- Art. 5 as amended: Regulation 2025/2653 enters into force "the day following that of its
    publication". -/
theorem ukraineInForce_eq :
    Institutions.OfficialJournal.entryIntoForce ⟨2025, 12, 22⟩ (some .dayFollowing) =
      ukraineInForce := by decide

/-- Arts. 12 to 14 and others as amended by Regulation 2026/2382, OJ 3.11.2026: in force on
    23 November 2026. -/
def readinessInForce : Date := ⟨2026, 11, 23⟩

/-- Regulation 2026/2382, Art. 6: "the twentieth day following that of its publication". -/
theorem readinessInForce_eq :
    Institutions.OfficialJournal.entryIntoForce ⟨2026, 11, 3⟩ (some .twentiethDay) =
      readinessInForce := by decide

/-- Art. 37 and the amending acts: the versions of the Regulation (see the module docstring). -/
inductive Version where
  /-- The original text, Arts. 1 to 37. -/
  | original
  /-- As amended by Regulation 2024/795 (Art. 4). -/
  | step2024
  /-- As amended by Regulation 2025/2653 (Arts. 5, 6, 8a). -/
  | ukraine2025
  /-- As amended by Regulation 2026/2382 (Arts. 2, 4, 6, 8, 9, 11 to 14, 17, 22 to 24). -/
  | readiness2026
  deriving DecidableEq, Repr

/-- Chronological order of the versions (Arts. 4, 5, 13 as successively amended). -/
def Version.rank : Version → Nat
  | .original => 0
  | .step2024 => 1
  | .ukraine2025 => 2
  | .readiness2026 => 3

/-- Whether version `v` is `w` or a later one (Arts. 4, 5, 13 as successively amended). -/
def Version.atLeast (v w : Version) : Bool := decide (w.rank ≤ v.rank)

/-- The version in force on a date (Art. 37 and the amending acts). -/
def versionAt (d : Date) : Version :=
  if readinessInForce.toDays ≤ d.toDays then .readiness2026
  else if ukraineInForce.toDays ≤ d.toDays then .ukraine2025
  else if stepInForce.toDays ≤ d.toDays then .step2024
  else .original

/-- Helper for Art. 37 and the amending acts: later dates never get an earlier version. -/
theorem versionAt_mono {a b : Date} (h : a ≤ b) : (versionAt a).rank ≤ (versionAt b).rank := by
  have h' : a.toDays ≤ b.toDays := h
  have h1 : stepInForce.toDays ≤ ukraineInForce.toDays := by decide
  have h2 : ukraineInForce.toDays ≤ readinessInForce.toDays := by decide
  unfold versionAt
  (repeat' split) <;> simp only [Version.rank] <;> omega

/-- Art. 35: Regulation 2018/1092 (EDIDP) is repealed from 1 January 2021. -/
def edidpRepealed (d : Date) : Bool := implementationStart ≤ d

/-- Art. 36(1): the regime governing an action, by its legal basis. -/
inductive Regime where
  /-- Regulation 2018/1092 (EDIDP) or the Preparatory Action on Defence Research (PADR). -/
  | edidpOrPadr
  /-- This Regulation. -/
  | fund
  deriving DecidableEq, Repr

/-- Art. 36(1): actions initiated under Regulation 2018/1092 or the PADR stay under it until
    closure, including their modification and results. -/
def regimeOf (initiatedUnderEdidpOrPadr : Bool) : Regime :=
  if initiatedUnderEdidpOrPadr then .edidpOrPadr else .fund

/-- Art. 36(3): appropriations may be entered beyond 31 December 2027, if necessary, for the
    expenses of Art. 4(4) (cross-reference modelled as written, see Assumptions). -/
def appropriationAllowed (budgetYear : Nat) (necessaryForUncompletedActions : Bool) : Bool :=
  budgetYear ≤ 2027 || necessaryForUncompletedActions

/-! ## Definitions (Art. 2) -/

/-- Art. 2(15): a mid-cap is not an SME and employs at most 3 000 persons. -/
def isMidCap (isSme : Bool) (headcount : Nat) : Bool := !isSme && headcount ≤ 3000

/-- Art. 2(15): every small mid-cap of Horizon Europe (Art. 2(20) of Regulation 2021/695) is a
    mid-cap under this Regulation. -/
theorem smallMidCap_isMidCap (isSme : Bool) (n : Nat)
    (h : HorizonEurope.isSmallMidCap isSme n = true) : isMidCap isSme n = true := by
  simp only [HorizonEurope.isSmallMidCap, isMidCap, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-! ## Budget (Art. 4) -/

/-- Art. 4: EUR `m` million, in cents. -/
def mEur (m : Nat) : Nat := m * 100000000

/-- Art. 4: the same unit as in the Horizon Europe module. -/
theorem mEur_eq : mEur = HorizonEurope.mEur := rfl

/-- Art. 4(1): the financial envelope for 2021 to 2027, in current prices. -/
def envelope : Version → Nat
  | .original => mEur 7953
  | _ => mEur 9453

/-- Art. 4(2)(a): the amount for research actions. -/
def researchAmount : Version → Nat
  | .original => mEur 2651
  | _ => mEur 3151

/-- Art. 4(2)(b): the amount for development actions. -/
def developmentAmount : Version → Nat
  | .original => mEur 5302
  | _ => mEur 6302

/-- Art. 4(2): the research and development amounts add up to the envelope, in every version. -/
theorem split_sum (v : Version) : researchAmount v + developmentAmount v = envelope v := by
  cases v <;> decide

/-- Art. 4(2): in every version the development amount is twice the research amount. -/
theorem development_twice_research (v : Version) :
    developmentAmount v = 2 * researchAmount v := by
  cases v <;> decide

/-- Art. 4(5): the STEP amount, EUR 1 500 000 000 (from Regulation 2024/795). -/
def stepAmount : Nat := mEur 1500

/-- Art. 4(1), (2), (5): STEP raised the envelope by exactly the STEP amount, EUR 500 million
    for research and EUR 1 000 million for development. -/
theorem step_increase :
    envelope .step2024 = envelope .original + stepAmount ∧
    researchAmount .step2024 = researchAmount .original + mEur 500 ∧
    developmentAmount .step2024 = developmentAmount .original + mEur 1000 := by decide

/-- Art. 4(1): since STEP the envelope is the defence research programme envelope of Art. 12(1)
    of Regulation 2021/695. -/
theorem envelope_eq_horizon (v : Version) (h : v ≠ .original) :
    envelope v = HorizonEurope.envelopeDefence := by
  cases v
  · exact absurd rfl h
  all_goals decide

/-- Art. 4(5): the STEP earmark, part of the amounts of Art. 4(2), from Regulation 2024/795. -/
def stepEarmark : Version → Nat
  | .original => 0
  | _ => stepAmount

/-- Art. 4(5): the STEP earmark never exceeds the development amount. -/
theorem stepEarmark_le (v : Version) : stepEarmark v ≤ developmentAmount v := by
  cases v <;> decide

/-- Art. 4(2): the two lines of the envelope. -/
inductive Line where
  /-- Art. 4(2)(a). -/
  | research
  /-- Art. 4(2)(b). -/
  | development
  deriving DecidableEq, Repr

/-- Art. 4(2): the amount of a line. -/
def Line.amount (v : Version) : Line → Nat
  | .research => researchAmount v
  | .development => developmentAmount v

/-- Art. 4(2), second subparagraph: the Commission may move up to 20 % of the amount of a line
    (measured on the source line, see Assumptions). -/
def reallocationOk (v : Version) (src : Line) (moved : Nat) : Bool :=
  100 * moved ≤ 20 * src.amount v

/-- Art. 4(2): the (research, development) amounts after moving `moved` out of `src`. -/
def reallocated (v : Version) (src : Line) (moved : Nat) : Nat × Nat :=
  match src with
  | .research => (researchAmount v - moved, developmentAmount v + moved)
  | .development => (researchAmount v + moved, developmentAmount v - moved)

/-- Art. 4(2): a lawful reallocation keeps the envelope of Art. 4(1). -/
theorem reallocation_keeps_envelope (v : Version) (src : Line) (moved : Nat)
    (h : reallocationOk v src moved = true) :
    (reallocated v src moved).1 + (reallocated v src moved).2 = envelope v := by
  have h' : 100 * moved ≤ 20 * src.amount v := of_decide_eq_true h
  cases v <;> cases src <;>
    simp only [Line.amount, reallocated, researchAmount, developmentAmount, envelope,
      mEur] at h' ⊢ <;> omega

/-- Art. 4(2): after a lawful reallocation, research keeps at least 80 % of its amount. -/
theorem research_floor (v : Version) (moved : Nat) (h : reallocationOk v .research moved = true) :
    80 * researchAmount v ≤ 100 * (reallocated v .research moved).1 := by
  have h' : 100 * moved ≤ 20 * Line.amount v .research := of_decide_eq_true h
  cases v <;>
    simp only [Line.amount, reallocated, researchAmount, mEur] at h' ⊢ <;> omega

/-- Art. 4(4): at least 4 % and at most 8 % of the envelope for disruptive technologies. -/
def disruptiveOk (v : Version) (amount : Nat) : Bool :=
  4 * envelope v ≤ 100 * amount && 100 * amount ≤ 8 * envelope v

/-- Art. 4(4): the bounds since STEP are EUR 378 120 000 and EUR 756 240 000, exactly. -/
theorem disruptive_bounds_step :
    disruptiveOk .step2024 37812000000 = true ∧ disruptiveOk .step2024 37811999999 = false ∧
    disruptiveOk .step2024 75624000000 = true ∧ disruptiveOk .step2024 75624000001 = false := by
  decide

/-- Art. 4(4): in the original text the bounds were EUR 318 120 000 and EUR 636 240 000. -/
theorem disruptive_bounds_original :
    disruptiveOk .original 31812000000 = true ∧ disruptiveOk .original 31811999999 = false ∧
    disruptiveOk .original 63624000000 = true ∧ disruptiveOk .original 63624000001 = false := by
  decide

/-- Art. 4(4): any amount between two lawful amounts is lawful. -/
theorem disruptive_between (v : Version) {a b c : Nat} (ha : disruptiveOk v a = true)
    (hb : disruptiveOk v b = true) (hac : a ≤ c) (hcb : c ≤ b) : disruptiveOk v c = true := by
  simp only [disruptiveOk, Bool.and_eq_true, decide_eq_true_eq] at ha hb ⊢
  omega

/-- Art. 4(4): the disruptive allocation is at most the research amount, so it fits in either
    line (8 % of the envelope is below a third of it). -/
theorem disruptive_le_research (v : Version) {a : Nat} (h : disruptiveOk v a = true) :
    a ≤ researchAmount v := by
  simp only [disruptiveOk, Bool.and_eq_true, decide_eq_true_eq] at h
  have h' := h.2
  cases v <;> simp only [envelope, researchAmount, mEur] at h' ⊢ <;> omega

/-- Art. 4(6), added by Regulation 2026/2382: commitments over several financial years may be
    broken down into annual instalments. -/
def annualInstalmentsProvided (v : Version) : Bool := v == .readiness2026

/-! ## Associated countries and eligible entities (Arts. 2(24), 5, 9) -/

/-- Art. 5: third countries relevant to the Fund. -/
inductive ThirdCountry where
  | iceland
  | liechtenstein
  | norway
  | ukraine
  /-- An EFTA State that is not in the EEA. -/
  | switzerland
  /-- Any other third country, by code. -/
  | other (code : String)
  deriving DecidableEq, Repr

/-- Art. 5(a): EFTA States that are members of the EEA. -/
def ThirdCountry.eeaEfta : ThirdCountry → Bool
  | .iceland | .liechtenstein | .norway => true
  | _ => false

/-- Art. 5: associated countries: the EEA EFTA States, and Ukraine since Regulation 2025/2653. -/
def associated (v : Version) : ThirdCountry → Bool
  | .ukraine => v.atLeast .ukraine2025
  | c => c.eeaEfta

/-- Art. 5: association only widens over the versions. -/
theorem associated_mono {v w : Version} (h : v.rank ≤ w.rank) (c : ThirdCountry)
    (hc : associated v c = true) : associated w c = true := by
  cases c <;> simp_all [associated, Version.atLeast] <;> omega

/-- Arts. 9 and 10(4): where a legal entity, its management or its assets are. -/
inductive Place where
  | memberState (s : MemberState)
  | third (c : ThirdCountry)
  deriving DecidableEq, Repr

/-- Art. 9(1): in a Member State or an associated country. -/
def Place.inMsOrAc (v : Version) : Place → Bool
  | .memberState _ => true
  | .third c => associated v c

/-- Art. 9: a legal entity applying for or receiving funding. -/
structure Entity where
  /-- Name, for tests. -/
  name : String
  /-- Art. 9(1): place of establishment. -/
  established : Place
  /-- Arts. 2(24), 9(2): place of the executive management structures. -/
  executiveManagement : Place
  /-- Art. 9(2): infrastructure, facilities, assets and resources used for the action are in a
      Member State or an associated country for its whole duration. -/
  assetsInMsOrAc : Bool := true
  /-- Art. 9(3): controlled by a non-associated third country or third-country entity. -/
  controlledByNonAssociated : Bool := false
  /-- Art. 9(4): guarantees approved by the State of establishment made available. -/
  guaranteesApproved : Bool := false
  /-- Art. 10(4): entities with the same group are controlled by the same entity or control
      each other (see Assumptions). -/
  controlGroup : Nat
  deriving Repr

/-- Art. 2(24): a non-associated third-country entity is established in a non-associated third
    country, or has its executive management structures there. -/
def Entity.nonAssociated (v : Version) (e : Entity) : Bool :=
  !e.established.inMsOrAc v || !e.executiveManagement.inMsOrAc v

/-- Art. 9(1) to (4): eligibility of a recipient or subcontractor involved in an action. -/
def eligible (v : Version) (e : Entity) : Bool :=
  e.established.inMsOrAc v && e.executiveManagement.inMsOrAc v && e.assetsInMsOrAc &&
  (!e.controlledByNonAssociated || e.guaranteesApproved)

/-- Art. 9(1), (2) and Art. 2(24): an eligible entity is never a non-associated third-country
    entity. -/
theorem eligible_not_nonAssociated (v : Version) (e : Entity) (h : eligible v e = true) :
    e.nonAssociated v = false := by
  simp only [eligible, Bool.and_eq_true] at h
  simp [Entity.nonAssociated, h.1.1.1, h.1.1.2]

/-- Art. 9(3), (4): a controlled entity is eligible only with approved guarantees. -/
theorem controlled_needs_guarantees (v : Version) (e : Entity) (h : eligible v e = true)
    (hc : e.controlledByNonAssociated = true) : e.guaranteesApproved = true := by
  simp only [eligible, hc, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact h.2

/-- Arts. 5 and 9: eligibility only widens over the versions. -/
theorem eligible_mono {v w : Version} (h : v.rank ≤ w.rank) (e : Entity)
    (he : eligible v e = true) : eligible w e = true := by
  have key : ∀ p : Place, p.inMsOrAc v = true → p.inMsOrAc w = true := by
    intro p hp
    cases p with
    | memberState _ => rfl
    | third c => exact associated_mono h c hp
  simp only [eligible, Bool.and_eq_true] at he ⊢
  exact ⟨⟨⟨key _ he.1.1.1, key _ he.1.1.2⟩, he.1.2⟩, he.2⟩

/-- Art. 9(8): a subcontractor is "involved in an action" if it has a direct contract with a
    recipient, receives at least 10 % of the total eligible costs, or may need access to
    classified information. -/
def subcontractorInvolved (directContract : Bool) (allocated totalEligible : Nat)
    (needsClassified : Bool) : Bool :=
  directContract || decide (10 * totalEligible ≤ 100 * allocated) || needsClassified

/-- Art. 9(5), (6): where the costs of an activity arise. -/
inductive CostOrigin where
  /-- Within the Member States or associated countries. -/
  | inside
  /-- Art. 9(5): own assets outside, no competitive substitute in the Union. -/
  | outsideOwnAssets
  /-- Art. 9(6): cooperation with entities outside or controlled from outside. -/
  | cooperationOutside
  /-- Art. 9(6), third subparagraph as replaced by Regulation 2026/2382: use of the assets of
      entities established in, or controlled by, Ukraine for testing (Art. 10(3)(f)). -/
  | ukraineTesting
  deriving DecidableEq, Repr

/-- Regulation 2026/2382, Art. 6: Art. 9(6), third subparagraph, applies from 1 January 2025. -/
def ukraineTestingFrom : Date := ⟨2025, 1, 1⟩

/-- Art. 9(5), (6): whether costs are eligible, assessed on `asOf`, for costs incurred on
    `incurred`; the Ukraine exception requires that the costs benefit the action and are
    necessary for the objectives of Art. 3. -/
def costEligible (asOf incurred : Date) (o : CostOrigin) (benefitsAndNecessary : Bool) : Bool :=
  match o with
  | .inside => true
  | .outsideOwnAssets => false
  | .cooperationOutside => false
  | .ukraineTesting =>
    decide (readinessInForce ≤ asOf) && decide (ukraineTestingFrom ≤ incurred) &&
      benefitsAndNecessary

/-- Art. 9(5), (6): costs outside the Union and the associated countries are never eligible,
    except the Ukraine testing costs. -/
theorem outside_not_eligible (asOf inc : Date) (o : CostOrigin) (b : Bool)
    (h : costEligible asOf inc o b = true) : o = .inside ∨ o = .ukraineTesting := by
  cases o <;> simp_all [costEligible]

/-! ## Eligible actions and the consortium (Art. 10) -/

/-- Art. 10(3): the activities an eligible action may relate to. -/
inductive Activity where
  /-- (a) knowledge, products and technologies, including disruptive ones. -/
  | knowledge
  /-- (b) interoperability, resilience, critical technologies, security of supply. -/
  | interoperability
  /-- (c) studies, such as feasibility studies. -/
  | studies
  /-- (d) design and technical specifications. -/
  | design
  /-- (e) system prototyping. -/
  | prototype
  /-- (f) testing. -/
  | testing
  /-- (g) qualification. -/
  | qualification
  /-- (h) certification. -/
  | certification
  /-- (i) technologies or assets increasing life-cycle efficiency. -/
  | lifeCycle
  deriving DecidableEq, Repr

/-- Art. 10(3)(e) to (h): the activities of Art. 13(2) and 21(3) and of Art. 8a(3). -/
def Activity.lateStage : Activity → Bool
  | .prototype | .testing | .qualification | .certification => true
  | _ => false

/-- Arts. 2(11), 2(12): research and development actions. -/
inductive ActionKind where
  | research
  | development
  deriving DecidableEq, Repr

/-- Art. 10(4): two entities are independent of each other. -/
def independent (a b : Entity) : Bool := a.controlGroup != b.controlGroup

/-- Art. 10(4), first sentence: three eligible entities in three different Member States or
    associated countries. -/
def threeCountries (v : Version) (l : List Entity) : Bool :=
  l.any fun a => l.any fun b => l.any fun c =>
    eligible v a && eligible v b && eligible v c &&
    a.established != b.established && a.established != c.established &&
    b.established != c.established

/-- Art. 10(4), second sentence: three eligible entities, in at least two different countries,
    none controlled by the same entity as another nor controlling another. -/
def independentTriple (v : Version) (l : List Entity) : Bool :=
  l.any fun a => l.any fun b => l.any fun c =>
    eligible v a && eligible v b && eligible v c &&
    independent a b && independent a c && independent b c &&
    (a.established != b.established || a.established != c.established)

/-- Art. 10(5): para. 4 does not apply to actions on disruptive technologies or to studies
    (a non-empty list of activities all of point (c), see Assumptions). -/
def consortiumRequired (disruptive : Bool) (acts : List Activity) : Bool :=
  !disruptive && (acts.isEmpty || acts.any (· != .studies))

/-- Art. 10(4), (5): the consortium condition. -/
def consortiumOk (v : Version) (disruptive : Bool) (acts : List Activity) (l : List Entity) :
    Bool :=
  !consortiumRequired disruptive acts || (threeCountries v l && independentTriple v l)

/-- Art. 10(5): an action on disruptive technologies may be carried out by any single entity. -/
theorem disruptive_single (v : Version) (acts : List Activity) (l : List Entity) :
    consortiumOk v true acts l = true := by
  simp [consortiumOk, consortiumRequired]

/-- Art. 10(4): where the condition applies, the consortium has an eligible member. -/
theorem consortium_has_eligible (v : Version) (d : Bool) (acts : List Activity) (l : List Entity)
    (hr : consortiumRequired d acts = true) (h : consortiumOk v d acts l = true) :
    ∃ e ∈ l, eligible v e = true := by
  simp only [consortiumOk, hr, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  simp only [threeCountries, List.any_eq_true, Bool.and_eq_true] at h
  obtain ⟨⟨a, ha, _, _, _, _, hx⟩, _⟩ := h
  exact ⟨a, ha, hx.1.1.1.1.1⟩

/-- Art. 10(6): actions excluded from support: products prohibited by international law, and
    lethal autonomous weapons without meaningful human control, unless early warning systems or
    countermeasures for defensive purposes. -/
def notExcluded (prohibitedByIntlLaw lethalAutonomous meaningfulHumanControl
    defensiveCountermeasure : Bool) : Bool :=
  !prohibitedByIntlLaw &&
    (!lethalAutonomous || meaningfulHumanControl || defensiveCountermeasure)

/-- Art. 7(4): proposals considered not ethically acceptable are rejected. -/
def ethicsPass (ethicallyAcceptable : Bool) : Bool := ethicallyAcceptable

/-- Art. 19: Arts. 9 and 10 apply mutatis mutandis to prizes and to the procurement of studies;
    the eligibility of the winner or contractor is that of Art. 9. -/
def prizeOrStudyEligible (v : Version) (e : Entity) : Bool := eligible v e

/-! ## Forms of funding and award (Arts. 8, 8a, 11, 12, 22, 24) -/

/-- Art. 8(2): indirect management. Original: in substantiated cases, not for the selection and
    award procedure of Art. 11; since Regulation 2026/2382: in substantiated cases, under the
    conditions of the work programme. -/
def indirectManagementAllowed (v : Version) (substantiated wpConditionsMet
    coversSelectionAward : Bool) : Bool :=
  if v = .readiness2026 then substantiated && wpConditionsMet
  else substantiated && !coversSelectionAward

/-- Art. 8a(4): the date by which transferred resources must be committed. -/
def commitmentDeadline8a : Date := ⟨2027, 9, 30⟩

/-- Art. 8a(4): uncommitted transferred resources may go back to the source programme, at the
    request of the Member State, once 30 September 2027 has passed (see Assumptions). -/
def transferBackAllowed (v : Version) (committed requested : Bool) (asOf : Date) : Bool :=
  v.atLeast .ukraine2025 && !committed && requested && decide (commitmentDeadline8a < asOf)

/-- Art. 8a(1): cumulative funding is allowed if the contributions do not cover the same costs. -/
def cumulativeOk (sameCostsCovered : Bool) : Bool := !sameCostsCovered

/-- Art. 11(1): award without a call for proposals only in duly substantiated and exceptional
    circumstances. -/
def awardWithoutCallAllowed (substantiatedExceptional : Bool) : Bool := substantiatedExceptional

/-- Art. 12(2) as replaced by Regulation 2026/2382: the criteria chosen call by call. -/
inductive OptionalCriterion where
  | innovationOrDisruption
  | competitiveness
  | dependencyReduction
  | crossBorderCooperation
  | lifeCycleEfficiency
  | integration
  | threatExposure
  deriving DecidableEq, Repr

/-- Art. 12: the number of criteria applying to every proposal: six (points (a) to (f)) in the
    original text, two (para. 1) since Regulation 2026/2382. -/
def mandatoryCriteria (v : Version) : Nat := if v = .readiness2026 then 2 else 6

/-- Former Art. 22 (deleted by Regulation 2026/2382): two additional criteria for development
    actions; since then they are optional criteria (e) and (f) of Art. 12(2). -/
def developmentExtraCriteria (v : Version) (k : ActionKind) : Nat :=
  if v = .readiness2026 then 0 else if k = .development then 2 else 0

/-- Art. 12(2) as replaced: at least one optional criterion is set out for each call. -/
def criteriaSelectionOk (v : Version) (selected : List OptionalCriterion) : Bool :=
  if v = .readiness2026 then !selected.isEmpty else true

/-- Art. 24(1): annual work programmes; multiannual ones too since Regulation 2026/2382. -/
def workProgrammeOk (v : Version) (years : Nat) : Bool :=
  years == 1 || (v == .readiness2026 && 1 < years)

/-- Art. 34(2): the committee procedure for awards (Art. 11(2)) and work programmes (Art. 24(2)):
    examination procedure where no opinion bars adoption. -/
def committeeContext : Institutions.Comitology.Context := { noOpinionBars := true }

/-- Art. 34(2), second subparagraph: if the committee delivers no opinion, the Commission does
    not adopt the draft implementing act. -/
theorem no_opinion_no_award (b : Institutions.Ballot)
    (h : Institutions.Comitology.examinationOpinion committeeContext.allParticipate b =
      .noOpinion) :
    Institutions.Comitology.examinationOutcome committeeContext b = .cannotAdopt := by
  have hb : Institutions.Comitology.NoOpinionBarred committeeContext b := Or.inr (Or.inl rfl)
  have hs : ¬ (committeeContext.subject = .antiDumping ∧
      Institutions.Comitology.MajorityOpposes b) := by
    simp [committeeContext]
  simp only [Institutions.Comitology.examinationOutcome, h]
  simp [hs, hb]

/-! ## Funding rates (Art. 13, Art. 8a(3)) -/

/-- Art. 13(1), (2): the rate of an activity before increases, in basis points: 100 %, 20 % for
    system prototypes, 80 % for testing, qualification and certification until Regulation
    2026/2382 removed that cap. -/
def baseRateBp (v : Version) : Activity → Nat
  | .prototype => 2000
  | .testing | .qualification | .certification => if v = .readiness2026 then 10000 else 8000
  | _ => 10000

/-- Art. 13(3): the costs of an activity, in cents, and the facts giving increases. -/
structure Shares where
  /-- Total eligible costs of the activity. -/
  total : Nat
  /-- SMEs established in the countries of non-SME recipients (since 2026/2382: of recipients
      that are neither SMEs nor mid-caps). -/
  smeDomestic : Nat := 0
  /-- SMEs established in other countries (Art. 2(6a), cross-border SMEs). -/
  smeCrossBorder : Nat := 0
  /-- Other SMEs established in Member States or associated countries (see Assumptions). -/
  smeOther : Nat := 0
  /-- Mid-caps established in Member States or associated countries. -/
  midCap : Nat := 0
  /-- Art. 13(3)(a): action in the context of a PESCO project. -/
  pesco : Bool := false
  /-- Art. 13(3)(a) as amended: action in the context of a SEAP (Regulation 2025/2643). -/
  seap : Bool := false
  deriving Repr

/-- Art. 13(3)(b), second subparagraph: the cap on the domestic SME increase, 5 points, 10 since
    Regulation 2026/2382. -/
def domesticCapBp (v : Version) : Nat := if v = .readiness2026 then 1000 else 500

/-- Art. 13(3)(b): the SME increase on raw figures: if at least 10 % of the costs go to SMEs,
    the domestic share (capped) plus twice the cross-border share. -/
def smeBonusRaw (cap total dom cross other : Nat) : Nat :=
  if 10 * total ≤ 100 * (dom + cross + other) then
    min (dom * 10000 / total) cap + 2 * (cross * 10000 / total)
  else 0

/-- Art. 13(3)(b): the SME increase in basis points. -/
def smeBonusBp (v : Version) (s : Shares) : Nat :=
  smeBonusRaw (domesticCapBp v) s.total s.smeDomestic s.smeCrossBorder s.smeOther

/-- Art. 13(3)(a): 10 points for PESCO, or (since Regulation 2026/2382) SEAP. -/
def pescoBonusBp (v : Version) (s : Shares) : Nat :=
  if s.pesco || (v == .readiness2026 && s.seap) then 1000 else 0

/-- Art. 13(3)(c): 10 points where at least 15 % of the costs go to mid-caps. -/
def midCapBonusBp (s : Shares) : Nat := if 15 * s.total ≤ 100 * s.midCap then 1000 else 0

/-- Art. 13(3): the increases before the 35-point cap. -/
def rawBonusBp (v : Version) (s : Shares) : Nat :=
  pescoBonusBp v s + smeBonusBp v s + midCapBonusBp s

/-- Art. 13(3), last two subparagraphs: increase capped at 35 points, rate at 100 %. -/
def cappedRate (base bonus : Nat) : Nat := min 10000 (base + min 3500 bonus)

/-- Art. 13: the rate of an activity, without Art. 8a(3); increases only for development
    actions. -/
def ordinaryRateBp (v : Version) (k : ActionKind) (a : Activity) (s : Shares) : Nat :=
  match k with
  | .research => cappedRate (baseRateBp v a) 0
  | .development => cappedRate (baseRateBp v a) (rawBonusBp v s)

/-- Art. 8a(3), since Regulation 2025/2653: resources transferred from shared management may fund
    activities (e) to (h) up to 100 %, by derogation from Art. 13(2). -/
def rateBp (v : Version) (k : ActionKind) (a : Activity) (s : Shares) (transferred : Bool) :
    Nat :=
  if transferred && v.atLeast .ukraine2025 && a.lateStage then 10000
  else ordinaryRateBp v k a s

/-- Art. 13(3), last subparagraph: support never exceeds 100 % of the eligible costs. -/
theorem rate_le_full (v : Version) (k : ActionKind) (a : Activity) (s : Shares) (t : Bool) :
    rateBp v k a s t ≤ 10000 := by
  unfold rateBp ordinaryRateBp cappedRate
  split
  · exact Nat.le_refl _
  · cases k <;> exact Nat.min_le_left _ _

/-- Art. 13(3): the increase never exceeds 35 points. -/
theorem increase_le_35 (v : Version) (k : ActionKind) (a : Activity) (s : Shares) :
    ordinaryRateBp v k a s ≤ baseRateBp v a + 3500 := by
  cases k <;> simp only [ordinaryRateBp, cappedRate] <;> omega

/-- Art. 13(2), (3): a system prototype is funded at most at 55 % (20 % + 35 points), outside
    Art. 8a(3). -/
theorem prototype_le_55 (v : Version) (k : ActionKind) (s : Shares) :
    ordinaryRateBp v k .prototype s ≤ 5500 := by
  have := increase_le_35 v k .prototype s
  simp only [baseRateBp] at this
  omega

/-- Art. 13(3): research actions get no increase. -/
theorem research_no_increase (v : Version) (a : Activity) (s s' : Shares) :
    ordinaryRateBp v .research a s = ordinaryRateBp v .research a s' := rfl

/-- Helper for Art. 13(3): the capped rate is monotone in the increase. -/
theorem cappedRate_mono (base : Nat) {x y : Nat} (h : x ≤ y) :
    cappedRate base x ≤ cappedRate base y := by
  simp only [cappedRate]
  omega

/-- Art. 13(3)(b): more costs for cross-border SMEs never lower the SME increase. -/
theorem smeBonusRaw_mono_cross (cap t d c o x : Nat) :
    smeBonusRaw cap t d c o ≤ smeBonusRaw cap t d (c + x) o := by
  have hd : c * 10000 / t ≤ (c + x) * 10000 / t :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_add_right _ _))
  have hk := Nat.zero_le (d * 10000 / t)
  have hc := Nat.zero_le (c * 10000 / t)
  unfold smeBonusRaw
  split <;> split <;> omega

/-- Art. 13(3)(b): for a development action, more costs for cross-border SMEs never lower the
    funding rate. -/
theorem rate_mono_cross (v : Version) (a : Activity) (s : Shares) (x : Nat) :
    ordinaryRateBp v .development a s ≤
      ordinaryRateBp v .development a { s with smeCrossBorder := s.smeCrossBorder + x } := by
  simp only [ordinaryRateBp, rawBonusBp, smeBonusBp, pescoBonusBp, midCapBonusBp]
  apply cappedRate_mono
  have := smeBonusRaw_mono_cross (domesticCapBp v) s.total s.smeDomestic s.smeCrossBorder
    s.smeOther x
  omega

/-- Art. 13(3)(b): under the original text a domestic SME share above 5 % adds nothing more
    (counterexample to a linear reading): 5 % and 9 % of domestic SMEs (the 10 % threshold being
    met with other SMEs) give the same 5 points. -/
theorem domestic_capped_original :
    smeBonusBp .original { total := 100, smeDomestic := 9, smeOther := 1 } = 500 ∧
    smeBonusBp .original { total := 100, smeDomestic := 5, smeOther := 5 } = 500 := by
  decide

/-- Art. 13(3)(b), as amended by Regulation 2026/2382: a 10 % domestic SME share gives 10 points
    instead of 5. -/
theorem domestic_cap_raised :
    smeBonusBp .ukraine2025 { total := 100, smeDomestic := 10 } = 500 ∧
    smeBonusBp .readiness2026 { total := 100, smeDomestic := 10 } = 1000 := by decide

/-- Art. 13(3)(b): below the 10 % threshold there is no SME increase at all, even for
    cross-border SMEs. -/
theorem sme_threshold :
    smeBonusBp .readiness2026 { total := 1000, smeCrossBorder := 99 } = 0 ∧
    smeBonusBp .readiness2026 { total := 1000, smeCrossBorder := 100 } = 2000 := by decide

/-- Art. 13(2), (3): non-vacuity witness: a PESCO prototype with 15 % mid-caps and 10 %
    cross-border SMEs reaches 55 %, the 35-point cap binding (raw increase 40 points). -/
theorem prototype_55_attained :
    rawBonusBp .original { total := 100, smeCrossBorder := 10, midCap := 15, pesco := true } =
      4000 ∧
    ordinaryRateBp .original .development .prototype
      { total := 100, smeCrossBorder := 10, midCap := 15, pesco := true } = 5500 := by decide

/-- Art. 13(2) as replaced by Regulation 2026/2382: testing is funded up to 100 % instead of
    80 %. -/
theorem testing_rate_change :
    ordinaryRateBp .ukraine2025 .research .testing { total := 1 } = 8000 ∧
    ordinaryRateBp .readiness2026 .research .testing { total := 1 } = 10000 := by decide

/-- Art. 13(3)(a) as amended: SEAP counts only since Regulation 2026/2382. -/
theorem seap_from_2026 :
    pescoBonusBp .ukraine2025 { total := 1, seap := true } = 0 ∧
    pescoBonusBp .readiness2026 { total := 1, seap := true } = 1000 := by decide

/-- Art. 8a(3): transferred resources fund a prototype at 100 % since Regulation 2025/2653, not
    before. -/
theorem transferred_prototype :
    rateBp .step2024 .development .prototype { total := 1 } true = 2000 ∧
    rateBp .ukraine2025 .development .prototype { total := 1 } true = 10000 := by decide

/-! ## Financial capacity, costs and guarantee (Arts. 14 to 18) -/

/-- Art. 14(1), original: EUR 500 000, the same threshold as Art. 27 of Regulation 2021/695. -/
def capacityThreshold : Nat := 50000000

/-- Art. 14(1): the threshold is the Horizon Europe one. -/
theorem capacityThreshold_eq : capacityThreshold = HorizonEurope.financialCapacityThreshold :=
  rfl

/-- Art. 14(1), (2): whether the financial capacity of an applicant is verified. Original: only
    the coordinator from EUR 500 000 requested, all applicants below it if there are doubts;
    since Regulation 2026/2382: only the coordinator. Never if a Member State guarantees its
    viability. -/
def capacityVerified (v : Version) (isCoordinator : Bool) (requested : Nat) (doubts : Bool)
    (viabilityGuaranteedByState : Bool) : Bool :=
  if viabilityGuaranteedByState then false
  else if v = .readiness2026 then isCoordinator
  else if capacityThreshold ≤ requested then isCoordinator
  else doubts

/-- Art. 14(1) as replaced by Regulation 2026/2382: a member other than the coordinator is never
    verified. -/
theorem partner_not_verified_2026 (r : Nat) (d g : Bool) :
    capacityVerified .readiness2026 false r d g = false := by
  cases g <;> rfl

/-- Art. 14(1), original: a small request without doubts is not verified, even for the
    coordinator. -/
theorem small_request_not_verified (v : Version) (hv : v ≠ .readiness2026) (c g : Bool) :
    capacityVerified v c 49999999 false g = false := by
  cases g <;> simp [capacityVerified, hv, capacityThreshold]

/-- Art. 14(3): whose capacity is verified where another entity structurally guarantees it. -/
def capacityCheckedOn {α : Type} (self : α) (structuralGuarantor : Option α) : α :=
  structuralGuarantor.getD self

/-- Art. 15(1): indirect costs at the flat rate of 25 %, the formula of Art. 35(1) of Regulation
    2021/695 (same exclusions). -/
def flatIndirect (c : HorizonEurope.Costs) : Nat := c.indirect

/-- Art. 15(1): the flat rate never exceeds a quarter of the direct costs. -/
theorem flatIndirect_le_quarter (c : HorizonEurope.Costs) : 4 * flatIndirect c ≤ c.direct :=
  HorizonEurope.indirect_le_quarter c

/-- Art. 15(2): actual indirect costs may be used if the recipient's usual practices are
    accepted by national authorities and communicated to the Commission. -/
def indirectCosts (c : HorizonEurope.Costs) (actual : Option Nat) (acceptedAndCommunicated : Bool) :
    Nat :=
  match actual with
  | some a => if acceptedAndCommunicated then a else flatIndirect c
  | none => flatIndirect c

/-- Art. 16: a contribution not linked to costs or a single lump sum only where the Union grant
    co-finances less than 50 % of the total costs. -/
def lumpSumAllowed (grant totalCosts : Nat) : Bool := 2 * grant < totalCosts

/-- Art. 16: never for a grant covering half of the costs or more. -/
theorem no_lump_sum_at_half (t : Nat) : lumpSumAllowed t (2 * t) = false := by
  simp [lumpSumAllowed]

/-- Art. 18: the contribution to the mutual insurance mechanism, under Art. 37 of Regulation
    2021/695. -/
def mutualInsurance (funding initialPrefinancing rateBp : Nat) : Nat :=
  HorizonEurope.mechanismContribution funding initialPrefinancing rateBp

/-- Art. 18 with Art. 37(3) of Regulation 2021/695: never above the initial pre-financing. -/
theorem mutualInsurance_le (f p r : Nat) : mutualInsurance f p r ≤ p :=
  HorizonEurope.mechanism_le_prefinancing f p r

/-! ## Development actions and results (Arts. 20, 21, 23) -/

/-- Art. 21: additional eligibility of a development activity: costs not covered by the Union
    are covered otherwise; design based on requirements agreed by at least two Member States or
    associated countries; points (e) to (h) with at least two intending to procure or use in a
    coordinated way and common technical specifications. -/
def developmentEligible (a : Activity) (otherCostsCovered : Bool) (statesAgreeingRequirements
    statesIntendingToProcure : Nat) (commonSpecifications : Bool) : Bool :=
  otherCostsCovered &&
    (if a = .design then decide (2 ≤ statesAgreeingRequirements)
     else if a.lateStage then decide (2 ≤ statesIntendingToProcure) && commonSpecifications
     else true)

/-- Art. 20(1), (2): who owns the results of a research action. -/
inductive Owner where
  /-- The recipients generating them (jointly if not separable). -/
  | recipients
  /-- The Union, for public procurement. -/
  | union
  deriving DecidableEq, Repr

/-- Art. 20(1), (2): the Union owns research results only where support is procurement; Art.
    23(1): it never owns development results. -/
def resultsOwner (k : ActionKind) (procurement : Bool) : Owner :=
  if k = .research && procurement then .union else .recipients

/-- Art. 23(1): the Union never owns development results. -/
theorem development_never_union (p : Bool) : resultsOwner .development p = .recipients := by
  cases p <;> rfl

/-- Art. 20(4): any transfer of ownership or exclusive licence of research results to a
    non-associated third country or entity is notified, without time limit. -/
def researchNotificationRequired : Bool := true

/-- Art. 23(4): notification of a transfer of ownership of development results to a
    non-associated third country or entity; since Regulation 2026/2382 only within three years
    of the final payment (version at the date of the transfer). -/
def developmentNotificationRequired (finalPayment transfer : Date) : Bool :=
  if versionAt transfer = .readiness2026 then decide (transfer ≤ finalPayment.addMonths 36)
  else true

/-- Art. 23(4), before Regulation 2026/2382: every transfer is notified. -/
theorem notification_before_2026 (fp t : Date) (h : t.toDays < readinessInForce.toDays) :
    developmentNotificationRequired fp t = true := by
  have hv : versionAt t ≠ .readiness2026 := by
    have hn : ¬ readinessInForce.toDays ≤ t.toDays := by omega
    unfold versionAt
    simp only [hn, ↓reduceIte]
    (repeat' split) <;> simp
  simp [developmentNotificationRequired, hv]

/-! ## Evaluation and delegated acts (Arts. 29, 33) -/

/-- Art. 29(2): the interim evaluation no later than four years after the start of the
    implementation period (1 January 2021), that is by 31 December 2024. -/
def interimDeadline : Date := ⟨2024, 12, 31⟩

/-- Art. 29(2): the deadline is the day before the fourth anniversary of the start. -/
theorem interimDeadline_spec :
    interimDeadline.toDays + 1 = (implementationStart.addMonths 48).toDays := by decide

/-- Art. 29(2): the interim report covers the period until 31 July 2024. -/
def interimCoverageEnd : Date := ⟨2024, 7, 31⟩

/-- Art. 29(3): the final evaluation no later than 31 December 2031. -/
def finalDeadline : Date := ⟨2031, 12, 31⟩

/-- Art. 29: the evaluation dates are in order, after the end of the programme. -/
theorem evaluations_ordered :
    interimCoverageEnd < interimDeadline ∧ interimDeadline < programmeEnd ∧
    programmeEnd < finalDeadline := by decide

/-- Art. 33(2): the power to adopt delegated acts is conferred from 12 May 2021. -/
def delegationFrom : Date := ⟨2021, 5, 12⟩

/-- Art. 33(6): end of the objection period, two months from notification, extended by two
    months on the initiative of the Parliament or the Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 33(6): a delegated act enters into force once the period ends without objection, or
    earlier if both institutions say they will not object. -/
def delegatedActInForce (notified asOf : Date) (extended objected bothWaived : Bool) : Bool :=
  !objected && (bothWaived || decide (objectionEnd notified extended < asOf))

end EuLaw.Programmes.DefenceFund
