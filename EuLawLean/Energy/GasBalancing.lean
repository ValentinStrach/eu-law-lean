import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Gas balancing of transmission networks: Commission Regulation (EU) No 312/2014

Source: Commission Regulation (EU) No 312/2014 of 26 March 2014 establishing a Network
Code on Gas Balancing of Transmission Networks, OJ L 91, 27.3.2014, p. 15, ELI
<http://data.europa.eu/eli/reg/2014/312/oj>, original text, retrieved from CELLAR.

Checked figures and rules:
* Art. 1 and Art. 2: the balancing rules for the balancing zones within the Union.
* Art. 4: the network users are responsible for balancing their own balancing
  portfolios.
* Art. 6: the transmission system operator undertakes balancing actions.
* Art. 9: the merit order when deciding on the appropriate balancing action.
* Art. 25: three types of within-day obligations, each with a specific objective, the
  system-wide one first, aiming to keep the network within its operational limits.
* Art. 29: the neutrality principle, the transmission system operator neither gaining
  nor losing from the balancing.
* Art. 30: the balancing neutrality charge flows.
* Art. 38(1): within two years of entry into force, the transmission system operator
  carries out a cost benefit analysis.
* Art. 45 to Art. 49: the interim measures where the market is insufficiently liquid,
  including the balancing platform and the interim imbalance charge.
* Art. 50(1): tolerances may be applied only where network users lack (a) a sufficiently
  liquid short-term market, (b) gas for short-term fluctuations, or (c) sufficient
  information on their inputs and off-takes; Art. 50(2) they are transparent,
  non-discriminatory and kept to the minimum.
* Art. 53: entry into force on the twentieth day following publication (OJ of
  27 March 2014, so 16 April 2014).

Assumptions: none. Not modelled: the price formulas of Arts. 20 to 23 and the Annexes.
-/

namespace EuLaw.Energy.GasBalancing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Responsibility and neutrality (Arts. 4 and 29) -/

/-- Art. 4: the balancing responsibility lies with the network user. -/
def responsibleParty : String := "network user"

/-- Art. 4: not with the transmission system operator. -/
theorem not_tso : responsibleParty ≠ "transmission system operator" := by decide

/-- Art. 29: the two sides of the neutrality equation, costs and revenues.
    -/
def neutralityHolds (costs revenues : Nat) : Bool := costs == revenues

/-- Art. 29: balanced flows keep neutrality. -/
theorem neutral_balanced : neutralityHolds 100 100 = true := by decide

/-- Art. 29: a gain breaks it. -/
theorem not_neutral_gain : neutralityHolds 100 120 = false := by decide

/-- Art. 29: a loss breaks it too. -/
theorem not_neutral_loss : neutralityHolds 120 100 = false := by decide

/-- Art. 30: the amount charged to the network users, zero when the revenues exceed the
    costs. -/
def chargedToUsers (costs revenues : Nat) : Nat := costs - revenues

/-- Art. 30: the amount paid back to them, zero when the costs exceed the revenues. -/
def paidToUsers (costs revenues : Nat) : Nat := revenues - costs

/-- Art. 30: one of the two directions is zero, the operator never both charges and
    pays. -/
theorem one_direction (costs revenues : Nat) :
    chargedToUsers costs revenues = 0 ∨ paidToUsers costs revenues = 0 := by
  unfold chargedToUsers paidToUsers
  omega

/-- Art. 29: with a cost surplus, the users are charged the difference. -/
theorem charge_positive : chargedToUsers 120 100 = 20 := by decide

/-- Art. 30: with a revenue surplus, they are paid back. -/
theorem payment_positive : paidToUsers 100 120 = 20 := by decide

/-! ## Within-day obligations (Art. 25) -/

/-- Art. 25: the three types of within-day obligations. -/
def withinDayTypes : List String :=
  ["system-wide", "balancing portfolio", "network user"]

/-- Art. 25: three types. -/
theorem within_day_count : withinDayTypes.length = 3 := rfl

/-- Art. 25: the system-wide obligation is designed around the operational limits. -/
def keepsWithinLimits (position limit : Nat) : Bool := decide (position ≤ limit)

/-- Art. 25: a position within the limit holds. -/
theorem within_limits : keepsWithinLimits 80 100 = true := by decide

/-- Art. 25: beyond it, not. -/
theorem beyond_limits : keepsWithinLimits 120 100 = false := by decide

/-! ## Tolerances (Art. 50) -/

/-- Art. 50(1): tolerances apply only where access is missing on at least one of the
    three grounds: liquid market, gas for fluctuations, information. -/
def toleranceAllowed (noLiquidMarket noGasForFluctuations insufficientInformation :
    Bool) : Bool :=
  noLiquidMarket || noGasForFluctuations || insufficientInformation

/-- Art. 50(1): with all access available, no tolerance. -/
theorem no_tolerance (b : Bool) :
    toleranceAllowed false false b = b := by
  cases b <;> rfl

/-- Art. 50(1): on any one ground, tolerances are possible. -/
theorem tolerance_on_information :
    toleranceAllowed false false true = true := rfl

/-- Art. 50(2): the tolerance is transparent and non-discriminatory, so all users get
    the same level. -/
def sameToleranceForAll (levels : List Nat) : Bool := levels.eraseDups.length ≤ 1

/-- Art. 50(2): a uniform level. -/
theorem uniform_tolerance : sameToleranceForAll [50, 50, 50] = true := by decide

/-- Art. 50(2): a differentiated level is not non-discriminatory. -/
theorem discriminatory : sameToleranceForAll [50, 60] = false := by decide

/-! ## Dates (Arts. 38 and 53) -/

/-- Art. 53: publication in the Official Journal on 27 March 2014. -/
def published : Date := ⟨2014, 3, 27⟩

/-- Art. 53: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 53: the Regulation entered into force on 16 April 2014. -/
theorem entry_eq : entryDate = ⟨2014, 4, 16⟩ := by decide

/-- Art. 38(1): the cost benefit analysis within two years of entry into force. -/
def cbaDeadline : Date := entryDate.addMonths 24

/-- Art. 38(1): the analysis was due by 16 April 2016. -/
theorem cba_deadline_eq : cbaDeadline = ⟨2016, 4, 16⟩ := by decide

/-- Art. 38(1): whether the analysis was done in time. -/
def cbaInTime (d : Date) : Bool := decide (d.toDays ≤ cbaDeadline.toDays)

/-- Art. 38(1): on the deadline, in time. -/
theorem cba_at_deadline : cbaInTime ⟨2016, 4, 16⟩ = true := by decide

/-- Art. 38(1): one day later, late. -/
theorem cba_late : cbaInTime ⟨2016, 4, 17⟩ = false := by decide

end EuLaw.Energy.GasBalancing
