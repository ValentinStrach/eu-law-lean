import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Correction coefficients for transfers and pensions from 1 May 2004:
Council Regulation (EC, Euratom) No 856/2004

Source: Council Regulation (EC, Euratom) No 856/2004 of 29 April 2004 fixing from 1 May 2004 the
correction coefficients applying to the pensions of officials and other servants of the European
Communities, OJ L 161, 30.4.2004, p. 6, corrected by the corrigendum OJ L 206, 9.6.2004, p. 3
(which republishes the whole text), ELI <http://data.europa.eu/eli/reg/2004/856/oj>,
CELEX 32004R0856.

## Version used

The original text 32004R0856: EUR-Lex lists no consolidated version and no amending act, only the
corrigendum 32004R0856R(01). EUR-Lex does not show the original English HTML (only French and the
special editions); the English wording is that of the corrigendum OJ L 206, 9.6.2004, and every
figure was compared with the French original of OJ L 161 and found identical (checked on
24 December 2026). EUR-Lex marks the act "In force", with no end date.

The act is spent. Art. 3 of Council Regulation (EC, Euratom) No 31/2005 of 20 December 2004 (the
2004 annual adjustment) fixed new Annex XIII Art. 20(2) pension coefficients with effect from
1 July 2004 and new Annex VII Art. 17(3) transfer coefficients with effect from 1 January 2005.
Annex XIII Art. 20(2) itself ran only "until 1 May 2009" and was deleted by Regulation 1023/2013
(consolidated Staff Regulations 01962R0031-20260101). The act is modelled as written, with the
periods in which its two tables governed (`art1_1Governs`, `art1_2Governs`).

## Checked figures and rules

* Art. 1(1): from 1 May 2004, the coefficients for transfers under Art. 17(3) of Annex VII to the
  Staff Regulations to 23 States: Denmark 130,1; Germany 102,1; Greece 89,5; Spain 94,5; France
  106,3; Ireland 112,1; Italy 103,5; Netherlands 103,8; Austria 107,1; Portugal 89,8; Finland
  115,0; Sweden 109,0; United Kingdom 112,6; Cyprus 94,8; Czech Republic 69,3; Estonia 65,9;
  Hungary 60,2; Latvia 59,3; Lithuania 64,0; Malta 82,1; Poland 59,6; Slovenia 80,1;
  Slovakia 66,4.
* Art. 1(2): from 1 May 2004, the coefficients under Art. 20(2) of Annex XIII: Denmark 134,6;
  Germany 101,8; France 116,5; Ireland 121,1; Italy 106,2; Netherlands 112,8; Austria 107,0;
  Finland 119,5; Sweden 115,2; United Kingdom 134,2; and 100,0 for Greece, Spain, Portugal and
  the ten States acceding on 1 May 2004.
* Art. 2: entry into force on the day following publication (30 April 2004), so 1 May 2004.
* Context from the Staff Regulations as in force on 1 May 2004 (01962R0031-20040501): no
  correction coefficient in Belgium and Luxembourg (Annex XI Art. 3(5)), which is why the act
  lists neither; Annex XIII Art. 20(1) sets a minimum coefficient of 100 and 100 for a third
  country; Annex XIII Art. 20(2) averages the remuneration coefficient (point (a)) and the pension
  coefficient (point (b)) at 80 % and 20 % from 1 May 2004, 60/40 from 1 May 2005, 40/60 from
  1 May 2006, 20/80 from 1 May 2007 and 100 % point (b) from 1 May 2008, until 1 May 2009
  (recital 3 of this act).

## Assumptions

* Coefficients are kept in tenths of a percentage point, as printed (130,1 % is 1301; 100 % is
  1000). Amounts are in euro cents, rounded down.
* The Art. 1(1) figures are read as the point (b) coefficients of Annex XI Art. 3(5) (recital 2:
  the pension coefficients "apply immediately" to transfers).
* Annex XIII Art. 20(2) average: weighted with the table of that paragraph, rounded half up to one
  decimal, then raised to the minimum of 100 of Art. 20(1), second subparagraph (para. 2
  derogates only from the first subparagraph of para. 1). Under that reading every Art. 1(2)
  figure is reproduced from its Art. 1(1) figure and some remuneration coefficient
  (`art1_2_consistent`); the remuneration coefficients themselves are fixed by a separate act
  (Regulation 857/2004) and are not used here: `impliedRemuneration` gives values derived from
  this act alone, unique to the tenth for six States (`implied_unique_denmark` and others).
* Annex VII Art. 17(3), "a coefficient representing the difference" between the two coefficients,
  is read as the ratio of the transfer coefficient to the coefficient applied to the official's
  remuneration (`transferredAmount`).
* A pensioner residing in a State the act does not list is at 100: Belgium and Luxembourg (no
  coefficient) and, in 2004, third countries (Art. 20(1), third subparagraph), which then
  included Bulgaria, Romania and Croatia.
* The shared `EuLaw.Institutions.MemberState` lists today's 27 States; the United Kingdom, a
  Member State in 2004, is added as its own destination.

Not modelled: the exchange rates of Art. 63 of the Staff Regulations, the rules on which part of
the remuneration may be transferred (Annex VII Art. 17(2)), the residence conditions of Annex XIII
Art. 20(3), and the coefficients of later acts.
-/

namespace EuLaw.Institutions.PensionCorrectionCoefficients2004

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Institutions

/-! ## The States listed (Art. 1) -/

/-- Art. 1(1) and 1(2): a State to which the act gives a coefficient. -/
inductive Destination where
  /-- A State that is a Member State today (shared `MemberState`). -/
  | state (m : MemberState)
  /-- The United Kingdom, a Member State in 2004 (Art. 1(1) and 1(2)). -/
  | unitedKingdom
  deriving DecidableEq, Repr

open MemberState

/-- Art. 1(1) and 1(2): the 23 States in the order of the act (both tables use it). -/
def listed : List Destination :=
  [.state denmark, .state germany, .state greece, .state spain, .state france, .state ireland,
   .state italy, .state netherlands, .state austria, .state portugal, .state finland,
   .state sweden, .unitedKingdom, .state cyprus, .state czechia, .state estonia, .state hungary,
   .state latvia, .state lithuania, .state malta, .state poland, .state slovenia,
   .state slovakia]

/-- The ten States that acceded on 1 May 2004, as listed in Art. 1 (Cyprus to Slovakia). -/
def acceding2004 : List Destination :=
  [.state cyprus, .state czechia, .state estonia, .state hungary, .state latvia,
   .state lithuania, .state malta, .state poland, .state slovenia, .state slovakia]

/-! ## Art. 1(1): transfer coefficients -/

/-- Art. 1(1): the coefficient for transfers under Annex VII Art. 17(3), in tenths of a
    percentage point; `none` for a State the act does not list. -/
def transferCoefficient : Destination → Option Nat
  | .state denmark => some 1301
  | .state germany => some 1021
  | .state greece => some 895
  | .state spain => some 945
  | .state france => some 1063
  | .state ireland => some 1121
  | .state italy => some 1035
  | .state netherlands => some 1038
  | .state austria => some 1071
  | .state portugal => some 898
  | .state finland => some 1150
  | .state sweden => some 1090
  | .unitedKingdom => some 1126
  | .state cyprus => some 948
  | .state czechia => some 693
  | .state estonia => some 659
  | .state hungary => some 602
  | .state latvia => some 593
  | .state lithuania => some 640
  | .state malta => some 821
  | .state poland => some 596
  | .state slovenia => some 801
  | .state slovakia => some 664
  | _ => none

/-! ## Art. 1(2): pension coefficients under Annex XIII Art. 20(2) -/

/-- Art. 1(2): the coefficient under Annex XIII Art. 20(2), in tenths of a percentage point;
    `none` for a State the act does not list. -/
def pensionCoefficient : Destination → Option Nat
  | .state denmark => some 1346
  | .state germany => some 1018
  | .state greece => some 1000
  | .state spain => some 1000
  | .state france => some 1165
  | .state ireland => some 1211
  | .state italy => some 1062
  | .state netherlands => some 1128
  | .state austria => some 1070
  | .state portugal => some 1000
  | .state finland => some 1195
  | .state sweden => some 1152
  | .unitedKingdom => some 1342
  | .state cyprus => some 1000
  | .state czechia => some 1000
  | .state estonia => some 1000
  | .state hungary => some 1000
  | .state latvia => some 1000
  | .state lithuania => some 1000
  | .state malta => some 1000
  | .state poland => some 1000
  | .state slovenia => some 1000
  | .state slovakia => some 1000
  | _ => none

/-- Art. 1: the act lists 23 States, without repetition. -/
theorem listed_length : listed.length = 23 ∧ listed.Nodup := by decide

/-- Art. 1(1) and 1(2): both tables give a figure for exactly the listed States. -/
theorem tables_cover_listed :
    listed.all (fun d => (transferCoefficient d).isSome && (pensionCoefficient d).isSome)
      = true := by decide

/-- Art. 1 with Annex XI Art. 3(5): neither table gives a coefficient for Belgium or
    Luxembourg, where no correction coefficient applies. -/
theorem belgium_luxembourg_unlisted :
    transferCoefficient (.state belgium) = none ∧
    transferCoefficient (.state luxembourg) = none ∧
    pensionCoefficient (.state belgium) = none ∧ pensionCoefficient (.state luxembourg) = none :=
  by decide

/-- Art. 1: States that were not Member States on 1 May 2004 are not listed. -/
theorem later_members_unlisted :
    [bulgaria, romania, croatia].all (fun m => (transferCoefficient (.state m)).isNone) = true :=
  by decide

/-- Art. 1(2) with Annex XIII Art. 20(1), second subparagraph: no pension coefficient is below
    the minimum of 100. -/
theorem pension_at_least_100 :
    listed.all (fun d => match pensionCoefficient d with
      | some p => decide (1000 ≤ p)
      | none => false) = true := by decide

/-- Art. 1: the floor of 100 binds exactly for the States whose transfer coefficient is below
    100; every other listed State has a pension coefficient above 100. -/
theorem floor_binds_iff_transfer_below_100 :
    listed.all (fun d => match transferCoefficient d, pensionCoefficient d with
      | some b, some p => (p == 1000) == decide (b < 1000)
      | _, _ => false) = true := by decide

/-- Art. 1(1): every State that acceded on 1 May 2004 has a transfer coefficient below 100,
    so (Art. 1(2)) a pension coefficient of exactly 100. -/
theorem acceding_below_100 :
    acceding2004.all (fun d => match transferCoefficient d, pensionCoefficient d with
      | some b, some p => decide (b < 1000) && p == 1000
      | _, _ => false) = true := by decide

/-- Art. 1(2): the pension coefficient is not always at least the transfer coefficient:
    Germany (101,8 against 102,1) and Austria (107,0 against 107,1) are the counterexamples. -/
theorem pension_below_transfer_germany_austria :
    listed.filter (fun d => match transferCoefficient d, pensionCoefficient d with
      | some b, some p => decide (p < b)
      | _, _ => false) = [.state germany, .state austria] := by decide

/-- Art. 1(1): Denmark has the highest transfer coefficient and Latvia the lowest. -/
theorem transfer_extremes :
    listed.all (fun d => match transferCoefficient d with
      | some b => decide (593 ≤ b ∧ b ≤ 1301)
      | none => false) = true := by decide

/-- Art. 1(2): Denmark (134,6) has the highest pension coefficient, ahead of the United
    Kingdom (134,2). -/
theorem pension_highest_denmark :
    listed.all (fun d => match pensionCoefficient d with
      | some p => decide (p ≤ 1346)
      | none => false) = true ∧ pensionCoefficient .unitedKingdom = some 1342 := by decide

/-! ## Annex XIII Art. 20(2): the weighted average -/

/-- Annex XIII Art. 20(2): the weight, in percent, of the remuneration coefficient (point (a))
    in the average applying on a date; `none` outside 1 May 2004 to 30 April 2009. -/
def remunerationWeight (d : Date) : Option Nat :=
  if d < ⟨2004, 5, 1⟩ then none
  else if d < ⟨2005, 5, 1⟩ then some 80
  else if d < ⟨2006, 5, 1⟩ then some 60
  else if d < ⟨2007, 5, 1⟩ then some 40
  else if d < ⟨2008, 5, 1⟩ then some 20
  else if d < ⟨2009, 5, 1⟩ then some 0
  else none

/-- Annex XIII Art. 20(2) with Art. 20(1), second subparagraph: the average of a remuneration
    coefficient `a` and a pension coefficient `b` (tenths) with weight `w` percent on `a`,
    rounded half up to the tenth and raised to the minimum of 100 (assumption). -/
def averageCoefficient (w a b : Nat) : Nat :=
  max 1000 ((w * a + (100 - w) * b + 50) / 100)

/-- Recital 3 and Annex XIII Art. 20(2): on 1 May 2004, the date of Art. 1(2), the average is
    80 % point (a) and 20 % point (b). -/
theorem weight_on_application : remunerationWeight ⟨2004, 5, 1⟩ = some 80 := by decide

/-- Annex XIII Art. 20(2): the Art. 1(2) table could be used only until 30 April 2005 under the
    80/20 band; it was in fact replaced earlier, from 1 July 2004 (Regulation 31/2005, Art. 3). -/
theorem weight_band_ends : remunerationWeight ⟨2005, 4, 30⟩ = some 80 ∧
    remunerationWeight ⟨2005, 5, 1⟩ = some 60 := by decide

/-- Annex XIII Art. 20(2): the transitional average ends on 1 May 2009. -/
theorem average_ends_2009 : remunerationWeight ⟨2009, 4, 30⟩ = some 0 ∧
    remunerationWeight ⟨2009, 5, 1⟩ = none := by decide

/-- Annex XIII Art. 20(1), second subparagraph: the average is never below 100. -/
theorem average_at_least_100 (w a b : Nat) : 1000 ≤ averageCoefficient w a b :=
  Nat.le_max_left _ _

/-- A remuneration coefficient (tenths) that reproduces each Art. 1(2) figure from the Art. 1(1)
    one under the 80/20 average. Derived from this act only (see the assumptions); for States at
    the floor of 100 any coefficient up to the bound gives 100, and 100 is used. -/
def impliedRemuneration : Destination → Nat
  | .state denmark => 1357
  | .state germany => 1017
  | .state france => 1190
  | .state ireland => 1233
  | .state italy => 1069
  | .state netherlands => 1150
  | .state austria => 1070
  | .state finland => 1206
  | .state sweden => 1167
  | .unitedKingdom => 1396
  | _ => 1000

/-- Art. 1(2) with recital 3: every pension coefficient equals the 80/20 average of the Art. 1(1)
    coefficient and the implied remuneration coefficient, so the two tables are consistent with
    Annex XIII Art. 20(2) as read here. -/
theorem art1_2_consistent :
    listed.all (fun d => match transferCoefficient d, pensionCoefficient d with
      | some b, some p => averageCoefficient 80 (impliedRemuneration d) b == p
      | _, _ => false) = true := by decide

/-- Recital 3: Denmark's 134,6 can only come from a remuneration coefficient of 135,7. -/
theorem implied_unique_denmark (a : Nat) (h : averageCoefficient 80 a 1301 = 1346) :
    a = 1357 := by
  unfold averageCoefficient at h; omega

/-- Recital 3: the United Kingdom's 134,2 can only come from a remuneration coefficient of
    139,6. -/
theorem implied_unique_uk (a : Nat) (h : averageCoefficient 80 a 1126 = 1342) : a = 1396 := by
  unfold averageCoefficient at h; omega

/-- Recital 3: Germany's 101,8 can only come from a remuneration coefficient of 101,7. -/
theorem implied_unique_germany (a : Nat) (h : averageCoefficient 80 a 1021 = 1018) :
    a = 1017 := by
  unfold averageCoefficient at h; omega

/-- Art. 1(2) with Annex XIII Art. 20(1): Greece's 100,0 is reached for any remuneration
    coefficient up to 102,6, the floor absorbing the 89,5 transfer coefficient. -/
theorem greece_floor (a : Nat) (h : a ≤ 1026) : averageCoefficient 80 a 895 = 1000 := by
  unfold averageCoefficient; omega

/-! ## Applying the coefficients -/

/-- Annex XI Art. 3(5) and Annex XIII Art. 20(1): the coefficient applied to a pension
    determined before 1 May 2004 for a pensioner residing in `d`, while Art. 1(2) governs; 100
    for a State the act does not list (Belgium and Luxembourg, and third countries in 2004). -/
def pensionCoefficientFor (d : Destination) : Nat :=
  (pensionCoefficient d).getD 1000

/-- Annex XIII Art. 20(2) with Art. 1(2): the monthly pension (cents) after the coefficient,
    rounded down. -/
def adjustedPension (pensionCents : Nat) (d : Destination) : Nat :=
  pensionCents * pensionCoefficientFor d / 1000

/-- Art. 1(2): a pension paid in a listed State is never reduced by the coefficient. -/
theorem adjusted_ge_pension (p : Nat) (d : Destination) : p ≤ adjustedPension p d := by
  unfold adjustedPension pensionCoefficientFor
  have h : 1000 ≤ (pensionCoefficient d).getD 1000 := by
    cases d with
    | state m => cases m <;> decide
    | unitedKingdom => decide
  have : p * 1000 ≤ p * (pensionCoefficient d).getD 1000 := Nat.mul_le_mul_left p h
  exact (Nat.le_div_iff_mul_le (by decide)).2 this

/-- Annex VII Art. 17(3) with Art. 1(1): the amount (cents) credited for a transfer to `d` by an
    official whose remuneration carries the coefficient `placeCoefficient` (tenths, 1000 in
    Belgium and Luxembourg), read as the ratio of the two coefficients, rounded down; `none` if
    the act gives no coefficient for `d` or the place coefficient is zero. -/
def transferredAmount (amountCents placeCoefficient : Nat) (d : Destination) : Option Nat :=
  match transferCoefficient d with
  | some b => if placeCoefficient = 0 then none else some (amountCents * b / placeCoefficient)
  | none => none

/-- Annex VII Art. 17(3): a transfer to a State whose coefficient equals the official's own
    coefficient keeps its amount. -/
theorem transfer_same_coefficient (x : Nat) (d : Destination) (b : Nat)
    (h : transferCoefficient d = some b) (hb : 0 < b) : transferredAmount x b d = some x := by
  unfold transferredAmount
  rw [h]
  simp only [Nat.pos_iff_ne_zero.mp hb, ite_false]
  rw [Nat.mul_div_cancel x hb]

/-! ## Art. 2: entry into force, and the period in which the act governed -/

/-- The date of publication in the OJ (OJ L 161, 30.4.2004). -/
def publication : Date := ⟨2004, 4, 30⟩

/-- Art. 2: the act enters into force on the day following its publication. -/
def entryIntoForceDate : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 1(1) and 1(2): both tables apply with effect from 1 May 2004. -/
def applicationDate : Date := ⟨2004, 5, 1⟩

/-- Art. 2: the act enters into force on 1 May 2004, the date from which Art. 1 applies, which
    is also the date of the 2004 enlargement and of Regulation 723/2004 reforming the Staff
    Regulations. -/
theorem entry_into_force_eq : entryIntoForceDate = applicationDate := by decide

/-- Regulation 31/2005, Art. 3: new Annex XIII Art. 20(2) coefficients from 1 July 2004. -/
def pensionReplaced : Date := ⟨2004, 7, 1⟩

/-- Regulation 31/2005, Art. 3: new Annex VII Art. 17(3) coefficients from 1 January 2005. -/
def transferReplaced : Date := ⟨2005, 1, 1⟩

/-- Art. 1(1): the transfer table governs from 1 May 2004 until 31 December 2004. -/
def art1_1Governs (d : Date) : Bool :=
  decide (applicationDate ≤ d) && decide (d < transferReplaced)

/-- Art. 1(2): the pension table governs from 1 May 2004 until 30 June 2004. -/
def art1_2Governs (d : Date) : Bool :=
  decide (applicationDate ≤ d) && decide (d < pensionReplaced)

/-- The act is spent: on 24 December 2026 neither table governs. -/
theorem spent_today : art1_1Governs ⟨2026, 12, 24⟩ = false ∧
    art1_2Governs ⟨2026, 12, 24⟩ = false := by decide

/-- The pension table governed for 61 days and the transfer table for 245 days. -/
theorem governing_periods :
    pensionReplaced.toDays - applicationDate.toDays = 61 ∧
    transferReplaced.toDays - applicationDate.toDays = 245 := by decide

/-- Whenever the pension table governs, the transfer table governs too. -/
theorem art1_2_within_art1_1 (d : Date) (h : art1_2Governs d = true) :
    art1_1Governs d = true := by
  unfold art1_2Governs at h
  unfold art1_1Governs
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  show d.toDays < transferReplaced.toDays
  have : pensionReplaced.toDays < transferReplaced.toDays := by decide
  exact Nat.lt_trans h2 this

end EuLaw.Institutions.PensionCorrectionCoefficients2004
