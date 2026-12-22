import EuLawLean.Tax.VAT.SME
import EuLawLean.Institutions.AccessToDocuments

/-!
# VAT Directive 2006/112/EC, Title XII, Chapters 1 to 3: small enterprises, farmers, travel agents

Arts. 280a to 310 of Directive 2006/112/EC (consolidated version 02006L0112-20250414), other than
the thresholds of Arts. 284 and 288a, which are in `SME`. Amounts in cents unless stated.
-/

namespace EuLaw.Tax.VAT.SpecialSchemes

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Small enterprises (Arts. 280a to 292d) -/

/-- Art. 280a: supplies of a calendar year by Member State, exclusive of VAT. -/
abbrev YearSupplies := List (MemberState × Nat)

/-- Art. 280a(1): Member State annual turnover. -/
def memberStateTurnover (y : YearSupplies) (m : MemberState) : Nat :=
  ((y.filter (·.1 == m)).map (·.2)).sum

/-- Art. 280a(2): Union annual turnover. -/
def unionTurnover (y : YearSupplies) : Nat := (y.map (·.2)).sum

/-- Art. 280a: no State turnover exceeds the Union turnover. -/
theorem state_le_union (y : YearSupplies) (m : MemberState) :
    memberStateTurnover y m ≤ unionTurnover y := by
  unfold memberStateTurnover unionTurnover
  induction y with
  | nil => simp
  | cons a l ih =>
    simp only [List.filter_cons]
    split <;> simp only [List.map_cons, List.sum_cons] <;> omega

/-- Art. 281: simplified procedures such as flat rates: consultation of the VAT Committee, no
    reduction of the tax. -/
def simplifiedProcedureLawful (committeeConsulted : Bool) (flatRateTax normalTax : Nat) : Bool :=
  committeeConsulted && normalTax ≤ flatRateTax

/-- Arts. 282 and 283: supplies that may be exempt: not occasional transactions of Art. 12, not new
    means of transport sent to another State, nor what the State excludes. -/
def withinExemption (occasional12 newTransportIntra nationalExclusion : Bool) : Bool :=
  !occasional12 && !newTransportIntra && !nationalExclusion

/-- Art. 284a(1): prior notification for the exemption in other Member States. -/
structure PriorNotification where
  /-- (a) name, activity, legal form, address. -/
  identity : Bool
  /-- (b) -/
  statesConcerned : List MemberState
  /-- (c) supplies of the previous calendar years, per State. -/
  previousYears : List YearSupplies
  /-- (d) supplies of the current year before the notification. -/
  currentYear : YearSupplies
  deriving Repr

/-- Art. 284a(1): complete: the previous year, or the two previous ones when a State concerned uses
    the two-year option of Art. 288a(1). -/
def PriorNotification.complete (n : PriorNotification) (twoYearOption : Bool) : Bool :=
  n.identity && !n.statesConcerned.isEmpty
    && decide ((if twoYearOption then 2 else 1) ≤ n.previousYears.length)

/-- Art. 284a(2): an update need not repeat figures already given in quarterly reports, but must
    mention the individual number (suffix EX). -/
def updateComplete (individualNumber figuresGiven alreadyReported : Bool) : Bool :=
  individualNumber && (figuresGiven || alreadyReported)

/-- Art. 284b(1) and (2): quarterly report due within one month from the end of the quarter;
    `next` is the first day after the quarter. Nil quarters are reported as 0. -/
def quarterlyReportDue (next : Date) : Date := ⟨next.year, next.month, daysInMonth next.year next.month⟩

/-- Art. 284b(3): the Union threshold being exceeded is reported within 15 working days. -/
def excessReportDue (holidays : List Date) (exceeded : Date) : Nat :=
  Institutions.AccessToDocuments.addWorkingDays holidays exceeded.toDays 15

/-- Art. 284c(1): currency and rate: euro, or national currency if the State requires it; conversion
    at the ECB rate of the first day of the calendar year, or of the next publication. -/
def conversionDay (year : Nat) (publication : Date → Bool) : Option Date :=
  ((List.range 15).map fun k => (Date.mk year 1 1).addDays k).find? publication

/-- Art. 284d: obligations waived for supplies under the exemption. -/
structure Relief where
  registration : Bool
  vatReturn : Bool
  deriving DecidableEq, Repr

/-- Art. 284d(1) to (3): in a State where the person is not established: no registration, no return;
    in the State of establishment, no return if the exemption is used there and elsewhere. A person
    who fails to report under Art. 284b may lose the relief. -/
def relief (establishedThere usesExemptionElsewhere failsToReport stateReacts : Bool) : Relief :=
  if failsToReport && stateReacts then ⟨false, false⟩
  else if !establishedThere then ⟨true, true⟩
  else ⟨false, usesExemptionElsewhere⟩

/-- Art. 284e: events that end the exemption abroad. -/
inductive ExitEvent where
  /-- (a) Union turnover above the limit. -/
  | unionThresholdExceeded
  /-- (b) the State granting the exemption has notified ineligibility. -/
  | notEligibleIn (m : MemberState)
  /-- (c) decision of the taxable person, for one State. -/
  | withdrawnFrom (m : MemberState)
  /-- (d) -/
  | activityCeased
  deriving DecidableEq, Repr

/-- Art. 284e: States in which the number remains valid after the event; the number is deactivated
    when none is left. -/
def remainingStates (states : List MemberState) : ExitEvent → List MemberState
  | .unionThresholdExceeded | .activityCeased => []
  | .notEligibleIn m | .withdrawnFrom m => states.filter (· != m)

/-- Art. 284e(a): above the Union threshold, no State is left. -/
theorem union_excess_ends_all (s : List MemberState) :
    remainingStates s .unionThresholdExceeded = [] := rfl

/-- Art. 288: components of the reference turnover, exclusive of VAT. -/
structure ReferenceTurnover where
  /-- (a) supplies that would be taxed for a non-exempt person. -/
  taxed : Nat
  /-- (b) zero-rated supplies (Arts. 98(2), 105a). -/
  zeroRated : Nat := 0
  /-- (c) Arts. 146 to 149, 151 to 153. -/
  exports : Nat := 0
  /-- (d) Art. 138. -/
  intraCommunity : Nat := 0
  /-- (e) real estate, financial, insurance transactions, and whether they are ancillary. -/
  financial : Nat := 0
  financialAncillary : Bool := false
  /-- (2) disposals of capital assets: never counted. -/
  capitalDisposals : Nat := 0
  deriving Repr

/-- Art. 288. -/
def ReferenceTurnover.total (r : ReferenceTurnover) : Nat :=
  r.taxed + r.zeroRated + r.exports + r.intraCommunity
    + (if r.financialAncillary then 0 else r.financial)

/-- Art. 288(2): selling a machine does not make the enterprise lose the exemption. -/
theorem capital_disposal_neutral (r : ReferenceTurnover) (n : Nat) :
    { r with capitalDisposals := n }.total = r.total := rfl

/-- Arts. 289 and 290: regimes open to an eligible small enterprise. -/
inductive SmallRegime where
  | exempt
  | normal
  | simplified281
  deriving DecidableEq, Repr

/-- Art. 289: right of deduction and mention of VAT on invoices: none under the exemption. -/
def SmallRegime.deductsAndInvoicesVat : SmallRegime → Bool
  | .exempt => false
  | _ => true

/-- Art. 290: the option: any regime, the simplified one where the State has set it up. -/
def SmallRegime.available (eligible has281 : Bool) : SmallRegime → Bool
  | .exempt => eligible
  | .normal => true
  | .simplified281 => has281

/-- Arts. 292a and 292b: an exempt small enterprise established in the State and using the exemption
    only there: it may be released from the statement of Art. 213 and from identification, except
    when it has transactions under Art. 214(1)(b), (d) or (e). -/
def releasedFromIdentification (onlyDomestic optionUsed has214bde : Bool) : Bool :=
  onlyDomestic && optionUsed && !has214bde

/-- Art. 292b, second paragraph: identification within 15 working days, more time being possible in
    specific cases for checks against evasion. -/
def identificationDue (holidays : List Date) (requested : Date) (extraChecks : Bool) : Option Nat :=
  if extraChecks then none
  else some (Institutions.AccessToDocuments.addWorkingDays holidays requested.toDays 15)

/-- Art. 292c: returns of such an enterprise. -/
inductive SmallReturn where
  | none
  | simplifiedAnnual
  | ordinaryPeriods
  deriving DecidableEq, Repr

/-- Art. 292c: release by option; otherwise a simplified annual return, unless the enterprise prefers
    the ordinary periods of Art. 252. -/
def smallReturn (stateReleases prefersOrdinary : Bool) : SmallReturn :=
  if stateReleases then .none else if prefersOrdinary then .ordinaryPeriods else .simplifiedAnnual

/-- Art. 292d: obligations from which a State may release exempt small enterprises. -/
def releasable292d (article : Nat) : Bool := 217 ≤ article && article ≤ 271

/-! ## Flat-rate scheme for farmers (Arts. 295 to 305) -/

/-- Art. 295: activities; processing of the farmer's own products with normal means counts as
    production (Art. 295(2)). -/
inductive FarmActivity where
  | annexVIIProduction
  | processing (ownProducts normalMeans : Bool)
  | annexVIIIService (ownLabourOrEquipment : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 295(1) and (2): whether the activity is within the scheme. -/
def FarmActivity.covered : FarmActivity → Bool
  | .annexVIIProduction => true
  | .processing o n => o && n
  | .annexVIIIService l => l
  | .other => false

/-- Art. 296: a farmer is under the scheme when the State applies it, has not excluded the category,
    and the farmer has not opted out. -/
def flatRateFarmer (stateApplies excludedCategory optedOut : Bool) : Bool :=
  stateApplies && !excludedCategory && !optedOut

/-- Arts. 297 to 299: macro-economic data of flat-rate farmers over the three preceding years:
    turnover and input VAT that would be deductible. -/
structure FarmStatistics where
  turnover : Nat
  inputVat : Nat
  deriving Repr

/-- Art. 298: percentage in half-points: value rounded down, up or to nil. -/
def percentageAllowed (s : FarmStatistics) (halfPoints : Nat) : Bool :=
  let floor := s.inputVat * 200 / s.turnover
  halfPoints == 0 || halfPoints == floor || halfPoints == floor + 1

/-- Art. 299: no refund greater than the input VAT charged. -/
def noOvercompensation (s : FarmStatistics) (halfPoints : Nat) : Bool :=
  s.turnover * halfPoints ≤ s.inputVat * 200

/-- Arts. 297 and 298: a State may reduce the percentage to nil; nil never overcompensates. -/
theorem nil_rate_lawful (s : FarmStatistics) :
    percentageAllowed s 0 = true ∧ noOvercompensation s 0 = true := by
  simp [percentageAllowed, noOvercompensation]

/-- Art. 297: the percentages are notified before they are applied. -/
def percentageApplicable (notified applied : Date) : Bool := decide (notified < applied)

/-- Art. 300: customers of a flat-rate farmer. -/
inductive FarmCustomer where
  /-- (1), (3) taxable person, itself a flat-rate farmer or not. -/
  | taxable (flatRate : Bool)
  /-- (2) non-taxable legal person with taxed acquisitions, supplied under Art. 138. -/
  | legalPersonAbroad
  | consumer
  deriving DecidableEq, Repr

/-- Art. 300: compensation applies (services: only to taxable customers). -/
def FarmCustomer.compensated (service : Bool) : FarmCustomer → Bool
  | .taxable f => !f
  | .legalPersonAbroad => !service
  | .consumer => false

/-- Arts. 295(1)(8) and 300: the compensation: percentage of the price exclusive of VAT. -/
def compensation (c : FarmCustomer) (service : Bool) (price halfPoints : Nat) : Nat :=
  if c.compensated service then price * halfPoints / 200 else 0

/-- Art. 301: who pays: the customer or the public authorities under Art. 300; for other supplies it
    is deemed to be in the price paid by the customer. -/
inductive CompensationPayer where
  | customer | publicAuthorities | deemedInPrice
  deriving DecidableEq, Repr

/-- Art. 301. -/
def payer (c : FarmCustomer) (service paidByState : Bool) : CompensationPayer :=
  if !c.compensated service then .deemedInPrice
  else if paidByState then .publicAuthorities else .customer

/-- Art. 302: no deduction for the farmer in respect of the scheme. -/
def farmerDeducts (underScheme : Bool) : Bool := !underScheme

/-- Art. 303: the customer who paid the compensation. -/
inductive CompensationRecovery where
  /-- (1) deducted like input VAT. -/
  | deducted
  /-- (2) refunded: exempt intra-Community supply, export or supply to a customer abroad. -/
  | refunded
  | none
  deriving DecidableEq, Repr

/-- Art. 303: `share` of deductible use is applied through Arts. 173 to 175. -/
def recovery (p : CompensationPayer) (customerAbroad qualifyingUse : Bool) : CompensationRecovery :=
  if p != .customer || !qualifyingUse then .none else if customerAbroad then .refunded else .deducted

/-- Arts. 304 and 305: the State verifies the payments, and distance sales of agricultural products
    are taxed alike whether or not the seller is a flat-rate farmer. -/
def distanceSaleNeutral (taxIfFlatRate taxOtherwise : Nat) : Bool := taxIfFlatRate == taxOtherwise

/-! ## Travel agents (Arts. 306 to 310) -/

/-- Art. 306: a transaction of a travel agent or tour operator. -/
structure Travel where
  ownName : Bool
  /-- Uses supplies of other taxable persons. -/
  usesOtherSuppliers : Bool
  /-- Only an intermediary, with Art. 79(c) accounting. -/
  intermediaryOnly : Bool
  /-- Total paid by the traveller, exclusive of VAT. -/
  price : Nat
  /-- Cost of supplies by others for the direct benefit of the traveller, inside the Community. -/
  costInside : Nat
  /-- The same, performed outside the Community. -/
  costOutside : Nat
  deriving Repr

/-- Art. 306(1): the special scheme applies. -/
def Travel.scheme (t : Travel) : Bool := t.ownName && t.usesOtherSuppliers && !t.intermediaryOnly

/-- Art. 307: a single service, located where the agent is established or has the fixed establishment
    that made the supply. -/
def travelPlace (seat : MemberState) (supplyingEstablishment : Option MemberState) : MemberState :=
  supplyingEstablishment.getD seat

/-- Art. 308: the margin; the difference is floored at zero. -/
def Travel.margin (t : Travel) : Nat := t.price - (t.costInside + t.costOutside)

/-- Art. 309: the part of the margin that relates to services performed outside the Community is
    exempt, here in proportion to the costs. -/
def Travel.taxableMargin (t : Travel) : Nat :=
  let c := t.costInside + t.costOutside
  if c = 0 then t.margin else t.margin * t.costInside / c

/-- Art. 310: VAT on the supplies bought for the traveller is neither deductible nor refundable. -/
def Travel.deductible (t : Travel) (inputVat : Nat) : Nat := if t.scheme then 0 else inputVat

/-- Art. 309: a journey wholly outside the Community is exempt. -/
theorem outside_exempt (t : Travel) (h : t.costInside = 0) (h2 : t.costOutside ≠ 0) :
    t.taxableMargin = 0 := by simp [Travel.taxableMargin, h, h2]

/-! ## Worked examples -/

example : memberStateTurnover [(.FR, 3000), (.DE, 500), (.FR, 200)] .FR = 3200 := by decide
example : ({ taxed := 40000, financial := 9000, financialAncillary := true,
             capitalDisposals := 50000 } : ReferenceTurnover).total = 40000 := by decide
example : quarterlyReportDue ⟨2026, 7, 1⟩ = ⟨2026, 7, 31⟩ := by decide +kernel
example : remainingStates [.FR, .BE] (.withdrawnFrom .BE) = [.FR] := by decide
example : percentageAllowed ⟨1000000, 43000⟩ 8 = true ∧ percentageAllowed ⟨1000000, 43000⟩ 10 = false := by
  decide
example : noOvercompensation ⟨1000000, 43000⟩ 9 = false := by decide
example : compensation (.taxable false) false 100000 8 = 4000 := by decide
example : (⟨true, true, false, 120000, 60000, 40000⟩ : Travel).taxableMargin = 12000 := by decide

end EuLaw.Tax.VAT.SpecialSchemes
