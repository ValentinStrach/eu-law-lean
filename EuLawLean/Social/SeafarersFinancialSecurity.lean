import EuLawLean.Institutions.OfficialJournal

/-!
# Directive (EU) 2018/131: financial security for seafarers

Source: Council Directive (EU) 2018/131 of 23 January 2018 implementing the Agreement concluded
by the European Community Shipowners' Associations (ECSA) and the European Transport Workers'
Federation (ETF) on the Maritime Labour Convention, 2006, as amended, and amending Council
Directive 2009/13/EC, OJ L 22, 26.1.2018, p. 28, ELI
<http://data.europa.eu/eli/dir/2018/131/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32018L0131>) on 17 December 2026.

## Legal status on 17 December 2026

* In force. Art. 4: entry into force on the fifteenth day of February 2018 (twentieth day after
  the OJ of 26 January 2018); Art. 3 gave the Member States until 16 February 2020.

## Provisions modelled

From the Agreement as amended by the Annex (the substance of the Directive) and its own dates:

* Abandonment by unpaid wages: the shipowner's failure to pay contractual wages for at least
  two months is one of the abandonment situations, the boundary proved (one month no, two yes).
* The financial security covers outstanding wages and entitlements up to four months, the
  covered amount modelled as a monthly wage times the months covered, proved to be the full
  amount below the limit, the limit above it, and monotone in the unpaid months.
* Art. 3: transposition by 16 February 2020.
* Art. 4: entry into force on the twentieth day after publication, on 15 February 2018, proved
  before the transposition deadline.

## Assumptions and readings

* Months are whole numbers and the monthly wage is a natural number (cents in practice).
* The two-month rule uses "at least", so exactly two months already counts.
* Not modelled: the documentary evidence on board, the compensation for death or long-term
  disability, the social partners' role of Art. 3(3), addressees (Art. 5) and the rest of the
  amended Agreement.
-/

namespace EuLaw.Social.SeafarersFinancialSecurity

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Abandonment -/

/-- The abandonment situations the amended Standard names. -/
inductive AbandonmentSituation where
  | noMaintenanceAndSupport
  | severedTies
  | unpaidWages
  deriving DecidableEq, Repr

/-- The unpaid-wages situation: contractual wages unpaid for at least two months. -/
def unpaidMonthsThreshold : Nat := 2

/-- A shipowner who has paid nothing for `unpaidMonths` months has abandoned the seafarer. -/
def abandonedByUnpaidWages (unpaidMonths : Nat) : Bool :=
  decide (unpaidMonthsThreshold ≤ unpaidMonths)

/-- One month of non-payment is not enough. -/
theorem one_month_not_enough : abandonedByUnpaidWages 1 = false := by decide

/-- Exactly two months is. -/
theorem two_months_enough : abandonedByUnpaidWages 2 = true := by decide

/-- More is too. -/
theorem six_months_enough : abandonedByUnpaidWages 6 = true := by decide

/-- The three situations as data, counted. -/
def abandonmentSituations : List AbandonmentSituation :=
  [.noMaintenanceAndSupport, .severedTies, .unpaidWages]

theorem abandonmentSituations_length : abandonmentSituations.length = 3 := rfl

/-! ## Financial security -/

/-- The Standard: outstanding wages covered up to four months. -/
def coveredWagesMonths : Nat := 4

/-- The same limit for outstanding entitlements. -/
def coveredEntitlementsMonths : Nat := 4

/-- The wages covered: the monthly wage times the months outstanding, at most four. -/
def coveredWages (monthlyWage unpaidMonths : Nat) : Nat :=
  monthlyWage * min unpaidMonths coveredWagesMonths

/-- Four months' wages is the maximum per month of wage. -/
theorem covered_le_four_months (w u : Nat) : coveredWages w u ≤ w * coveredWagesMonths :=
  Nat.mul_le_mul_left w (Nat.min_le_right _ _)

/-- Below the limit, all outstanding months are covered. -/
theorem covered_in_full {w u : Nat} (h : u ≤ coveredWagesMonths) : coveredWages w u = w * u := by
  unfold coveredWages
  rw [Nat.min_eq_left h]

/-- Above it, only four months are. -/
theorem covered_capped {w u : Nat} (h : coveredWagesMonths ≤ u) :
    coveredWages w u = w * coveredWagesMonths := by
  unfold coveredWages
  rw [Nat.min_eq_right h]

/-- Six months unpaid, four covered. -/
theorem six_months_capped : coveredWages 2000 6 = 8000 := by decide

/-- Three months unpaid, three covered. -/
theorem three_months_full : coveredWages 2000 3 = 6000 := by decide

/-- More unpaid months never reduce the covered amount. -/
theorem coveredWages_mono {u1 u2 : Nat} (h : u1 ≤ u2) (w : Nat) :
    coveredWages w u1 ≤ coveredWages w u2 := by
  unfold coveredWages
  apply Nat.mul_le_mul_left
  by_cases h2 : u2 ≤ coveredWagesMonths
  · rw [Nat.min_eq_left (Nat.le_trans h h2), Nat.min_eq_left h2]
    exact h
  · rw [Nat.min_eq_right (Nat.le_of_lt (Nat.lt_of_not_le h2))]
    exact Nat.min_le_right _ _

/-- Wages and entitlements are capped alike. -/
theorem entitlements_cap_eq : coveredEntitlementsMonths = coveredWagesMonths := rfl

/-! ## Arts. 3 and 4: dates -/

/-- OJ L 22 of 26 January 2018. -/
def publication : Date := ⟨2018, 1, 26⟩

/-- Art. 4: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- The offset lemma for the twentieth day. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Directive entered into force on 15 February 2018. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2018, 2, 15⟩ := by decide

/-- Art. 3(1): transposition by 16 February 2020. -/
def transpositionDeadline : Date := ⟨2020, 2, 16⟩

/-- Entry into force precedes transposition. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by decide

/-! ## Arts. 1 and 2: the social partners' agreement -/

/-- Art. 1: the agreement of ECSA and ETF of 5 December 2016, following the 2014 MLC
    amendments. -/
def agreementParties : List String := ["ECSA", "ETF"]

def agreementDate : Date := ⟨2016, 12, 5⟩

theorem agreement_before_publication : agreementDate < publication := by decide

/-- Art. 2: the Annex to Directive 2009/13 is amended; the repatriation standard becomes
    A2.5.1 and the financial security standard A2.5.2 is inserted. -/
def standards : List String := ["A2.5.1 Repatriation", "A2.5.2 Financial security"]

theorem standards_count : standards.length = 2 := rfl

/-! ## Art. 5: addressees -/

def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees.length = 1 := rfl

end EuLaw.Social.SeafarersFinancialSecurity
