import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community contribution for EAGGF checks in Portugal: Regulation (EEC) No 3151/90

Source: Council Regulation (EEC) No 3151/90 of 29 October 1990 on stepping up checks in
Portugal on expenditure charged to the Guarantee Section of the European Agricultural
Guidance and Guarantee Fund, OJ L 302, 31.10.1990, p. 52, ELI
<http://data.europa.eu/eli/reg/1990/3151/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): a Community contribution to Portugal to set up a data-processing system in
  the Instituto Nacional de Intervencao e Garantia Agricola, linked to the other paying
  and monitoring agencies.
* Art. 1(2): the system must permit the collection, processing, monitoring and
  transmission of EAGGF Guarantee expenditure data, in particular for the sound
  management of checks and the prevention of irregularities and fraud.
* Art. 1(3): the contribution is at most 70 % of the expenditure actually incurred and at
  most ECU 4 million in total.
* Art. 2(1): advance instalments are possible.
* Art. 2(2): for the ECU 4 million ceiling, the conversion into Portuguese escudos uses
  the exchange rate in force on the penultimate working day of the month preceding the
  balance payment month, as published in the C series of the Official Journal.
* Art. 3: implementing rules per Art. 13 of Regulation (EEC) No 729/70.
* Art. 4: entry into force on the day of publication (OJ of 31 October 1990).

Assumptions: amounts in cents (ECU 4 million as 400 000 000). Not modelled: the content of
the implementing rules.

Note: the act has no end date of its own; it is a financing authorisation whose life is
that of the system it funds.
-/

namespace EuLaw.Agriculture.EaggfPortugal

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The contribution (Art. 1) -/

/-- Art. 1(3): the maximum share of the expenditure, in basis points. -/
def shareBp : Nat := 7000

/-- Art. 1(3): the ceiling, ECU 4 million in cents. -/
def ceilingCents : Nat := 400000000

/-- Art. 1(3): the Community contribution, the lower of the 70 % share and the
    ceiling. -/
def contribution (spentCents : Nat) : Nat :=
  min (spentCents * shareBp / 10000) ceilingCents

/-- Art. 1(3): the contribution never exceeds 70 % of the expenditure. -/
theorem contribution_le_share (spent : Nat) :
    contribution spent ≤ spent * shareBp / 10000 := by
  unfold contribution
  exact Nat.min_le_left _ _

/-- Art. 1(3): the contribution never exceeds ECU 4 million. -/
theorem contribution_le_ceiling (spent : Nat) :
    contribution spent ≤ ceilingCents := by
  unfold contribution
  exact Nat.min_le_right _ _

/-- Art. 1(3): on ECU 10 million of expenditure, the ceiling binds (70 % would be
    ECU 7 million). -/
theorem ceiling_binds : contribution 1000000000 = 400000000 := by decide

/-- Art. 1(3): on ECU 5 million, the 70 % share binds (ECU 3,5 million). -/
theorem share_binds : contribution 500000000 = 350000000 := by decide

/-- Art. 1(3): at the expenditure where both bounds meet, they are equal. -/
theorem both_bounds_equal :
    contribution 571428572 = 400000000 ∧ 571428572 * shareBp / 10000 = 400000000 := by
  decide

/-- Art. 1(3): with no expenditure, no contribution. -/
theorem no_spending_no_contribution : contribution 0 = 0 := rfl

/-! ## Instalments and conversion (Art. 2) -/

/-- Art. 2(1): the contribution may be paid in advance instalments; the instalments
    drawn never exceed the contribution. -/
def instalmentsOk (drawn total : Nat) : Bool := decide (drawn ≤ total)

/-- Art. 2(1): drawing the whole contribution is within. -/
theorem instalments_full : instalmentsOk 350000000 350000000 = true := by decide

/-- Art. 2(1): drawing more than the contribution is not. -/
theorem instalments_excess : instalmentsOk 350000001 350000000 = false := by decide

/-- Art. 2(2): the rate date is the penultimate working day of the month preceding the
    payment of the balance. -/
def penultimateWorkingDay (workingDaysInMonth : Nat) : Nat := workingDaysInMonth - 1

/-- Art. 2(2): in a month of 22 working days, the rate date is the 21st. -/
theorem rate_day_example : penultimateWorkingDay 22 = 21 := by decide

/-- Art. 2(2): the rate date precedes the last working day. -/
theorem rate_day_before_last (n : Nat) (h : 0 < n) : penultimateWorkingDay n < n := by
  unfold penultimateWorkingDay
  exact Nat.sub_one_lt (by omega)

/-- Art. 2(2): the escudo amount at the published rate, in cent-escudos. -/
def escudosAmount (ecuCents rate : Nat) : Nat := ecuCents * rate / 100

/-- Art. 2(2): at rate 200 (2 escudos per cent of ECU), 1 ECU gives 2 escudos. -/
theorem escudos_example : escudosAmount 100 200 = 200 := by decide

/-! ## Committee and entry into force (Arts. 3 and 4) -/

/-- Art. 3: the implementing rules follow the procedure of Art. 13 of Regulation
    729/70. -/
def implementationArticle : String := "Art. 13 of Regulation (EEC) No 729/70"

/-- Art. 4: publication in the Official Journal on 31 October 1990. -/
def published : Date := ⟨1990, 10, 31⟩

/-- Art. 4: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 4: entry into force coincides with the publication date. -/
theorem entry_eq : entryDate = published := by decide

end EuLaw.Agriculture.EaggfPortugal
