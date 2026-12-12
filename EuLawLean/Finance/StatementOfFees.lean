import EuLawLean.Finance.PaymentAccounts

/-!
# Regulation (EU) 2018/33 on the statement of fees for payment accounts

[OJ L 6, 11 January 2018, p. 26](https://eur-lex.europa.eu/eli/reg_impl/2018/33/oj/eng).
[Consolidation 02018R0033-20180111](https://eur-lex.europa.eu/eli/reg_impl/2018/33/2018-01-11/eng),
checked against CELLAR on 12 December 2026. The English [corrigendum of 31 August
2018](https://eur-lex.europa.eu/eli/reg_impl/2018/33/corrigendum/2018-08-31/oj/eng) corrects
Art. 11(2): an additional fee-type description is right-indented. The German-only corrigendum
32018R0033R(01) (OJ L 82, 26 March 2018, p. 18) changes the German Art. 10(5) wording
from “Gebühr” to “Entgelt” and leaves the count conditions unchanged.

This model generates the numerical content of the summary and detailed tables for a euro
account with fixed per-occurrence tariffs. The provider supplies actual service uses and actual
positive-price fee occurrences for each type and successive tariff period, in statement order.
Free uses need not correspond to a charge. A package fee included in the general account fee
is entered once as the combined fee, with ordinary services containing only other charges.
Separate regular packages below have a fixed contractual fee and a known number of charges
in a full tariff year. The actual statement period can be shorter. The model does not set
prices, determine national disclosure rules, or render the full typographic template.
-/

namespace EuLaw.Finance.StatementOfFees

open EuLaw.Time

/-- Art. 19: twentieth day after publication in OJ L 6 of 11 January 2018. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2018, 1, 11⟩ none

/-- Art. 19: entry into force on 31 January 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 1, 31⟩ := by decide

/-- Arts. 10(4)-(6) and 11(3): an applied unit price and actual count of charges at that price.
    `fromDate` identifies the tariff period. A zero price generates no charge. -/
structure TariffPeriod where
  fromDate : Date
  unitCents : Nat
  chargedOccurrences : Nat
  deriving DecidableEq, Repr

/-- Art. 10(5): count fees actually charged; an operation at a zero tariff is free. -/
def TariffPeriod.chargeCount (t : TariffPeriod) : Nat :=
  if t.unitCents = 0 then 0 else t.chargedOccurrences

/-- Art. 10(6): amount paid at a flat unit price, in cents. -/
def TariffPeriod.paidCents (t : TariffPeriod) : Nat := t.unitCents * t.chargeCount

/-- Art. 11(1)-(3): one charging instance, channel or condition and any further conditions
    defining a combined tariff. List each applied tariff period, even when a price recurs. -/
structure FeeType where
  description : String
  furtherConditions : List String
  tariffs : List TariffPeriod
  deriving Repr

/-- Art. 11(1)-(2) as corrected: placement of a primary or additional tariff description. -/
inductive FeeDescription where
  | leftAligned (wording : String)
  | rightIndented (wording : String)
  deriving DecidableEq, Repr

/-- Art. 11(1)-(3): service-column descriptions and separate unit-fee lines, in supplied
    statement order. The dates distinguish successive price periods. -/
def FeeType.lines (t : FeeType) : List FeeDescription × List (Date × Nat) :=
  (.leftAligned t.description :: t.furtherConditions.map FeeDescription.rightIndented,
   t.tariffs.map fun p => (p.fromDate, p.unitCents))

/-- Art. 10(3)-(6): a service used in the reporting period with all its fee types.
    Its usage is recorded independently of how many fees the provider charged. -/
structure Service where
  name : String
  uses : Nat
  types : List FeeType
  deriving Repr

/-- Art. 10(5)-(6): recorded charges from every tariff period of every fee type. -/
def Service.periods (s : Service) : List TariffPeriod := s.types.flatMap FeeType.tariffs

/-- Art. 10(5): number of fees charged across fee types and periods. -/
def Service.chargeCount (s : Service) : Nat := (s.periods.map TariffPeriod.chargeCount).sum

/-- Art. 10(6): fees paid for this service over the whole statement period. -/
def Service.totalCents (s : Service) : Nat := (s.periods.map TariffPeriod.paidCents).sum

/-- Art. 10(3), (5): either show both counts, or leave service uses blank and print
    the words “fee not charged” in the charge-count column. -/
inductive CountCells where
  | counts (serviceUses feesCharged : Nat)
  | blankUsesAndFeeNotCharged
  deriving DecidableEq, Repr

/-- Art. 10(3), (5): content for a service row in the detailed table. The special wording
    depends on the national transposition permitting or requiring that information. This
    function does not require the inclusion of an uncharged row under other national rules. -/
def Service.countCells (s : Service) (nationalFreeUseDisclosure : Bool) : CountCells :=
  if 0 < s.uses ∧ s.chargeCount = 0 ∧ nationalFreeUseDisclosure then .blankUsesAndFeeNotCharged
  else .counts s.uses s.chargeCount

/-- Art. 10(3), (5): the special cells occur exactly when the service was used, no fee was
    charged, and national provisions enable or require the disclosure. -/
theorem blank_uses_iff (s : Service) (n : Bool) :
    s.countCells n = .blankUsesAndFeeNotCharged ↔ 0 < s.uses ∧ s.chargeCount = 0 ∧ n := by
  unfold Service.countCells
  split <;> simp_all

/-- Arts. 12(2)-(3), 13(1), (5): usage of one included service in one contractual allowance
    period. `none` is unlimited. Allowances for different periods or services are separate. -/
structure AllowanceWindow where
  included : Option Nat
  used : Nat
  deriving Repr

/-- Arts. 12(2)-(3), 13(1), (5): uses above this allowance; equality incurs no excess. -/
def AllowanceWindow.excess (w : AllowanceWindow) : Nat :=
  match w.included with
  | none => 0
  | some cap => w.used - cap

/-- Arts. 12(2) and 13(1): a package service, its contractual allowance windows, and the
    applicable tariffs with actual charges for uses above those allowances. -/
structure PackageService where
  name : String
  windows : List AllowanceWindow
  excessFeeTypes : List FeeType
  deriving Repr

/-- Arts. 12(2) and 13(1): report only fees actually charged for the service beyond the
    covered quantities. Do not offset unused quota in one window against another. -/
def PackageService.excessService (s : PackageService) : Service :=
  ⟨s.name, (s.windows.map AllowanceWindow.excess).sum, s.excessFeeTypes⟩

/-- Arts. 12(1), 13(1)-(2): a general-account package or a separately charged package. A
    regular separate fee has a billing frequency and a contractual number of charges per year. -/
inductive PackageBilling where
  | generalAccountFee
  | separateIrregular
  | separateRegular (frequency : String) (chargesPerYear : Nat)
  deriving DecidableEq, Repr

/-- Arts. 12 and 13: a single package at its contractual price, with the bank's actual number
    of package uses and charges. `description` contains its brand if applicable, or contents. -/
structure Package where
  description : String
  billing : PackageBilling
  unitCents : Nat
  timesUsed : Nat
  timesCharged : Nat
  services : List PackageService
  deriving Repr

/-- Arts. 12(2) and 13(1): billed excess goes in the service-and-fees table for either
    kind of package. The fee occurrences supplied here concern actual excess uses. -/
def Package.excessRows (p : Package) : List Service :=
  (p.services.map PackageService.excessService).filter fun s => 0 < s.totalCents

/-- Arts. 12(3) and 13(5): the notice about charging beyond included quantities must be
    removed if every service was unlimited or stayed within its allowance. Exceeding an
    allowance does not itself establish that the bank charged an extra fee. -/
def Package.mustDeleteExcessNotice (p : Package) : Bool :=
  p.services.all (fun s => s.excessService.uses == 0)

/-- Arts. 12(1), 13(1): keep the whole-package fee separate from the billed excess in the
    detailed fees table, reusing the underlying Directive's package calculation. -/
def Package.basePaid (p : Package) : Nat :=
  (⟨p.unitCents, p.timesCharged, 0⟩ : PaymentAccounts.PackageLine).total

/-- Arts. 12(1), 13(1)-(4): the package entry is placed in exactly one of the two tables.
    For general services disclose package use as well as package fee occurrences. A separate
    regular package has its billing frequency and total annual cost in addition to charges
    for the statement period. -/
inductive PackageEntry where
  | general (uses feePerChargeCents charges : Nat)
  | separate (feePerChargeCents paidInPeriodCents charges : Nat) (annual : Option (String × Nat))
  deriving DecidableEq, Repr

/-- Arts. 12(1), 13(1)-(4): package cells after the name and included services. -/
def Package.entry (p : Package) : PackageEntry :=
  match p.billing with
  | .generalAccountFee => .general p.timesUsed p.unitCents p.timesCharged
  | .separateIrregular => .separate p.unitCents p.basePaid p.timesCharged none
  | .separateRegular frequency n => .separate p.unitCents p.basePaid p.timesCharged (some (frequency, p.unitCents * n))

/-- Art. 9(1), Art. 10(8) and the Annex: the detailed service table includes whole-package
    fees only for packages included in general account services. All billed excess appears
    here. The other total counts only whole-package fees from separate package tables. -/
structure FeeTotals where
  detailedCents : Nat
  separatePackageCents : Nat
  deriving DecidableEq, Repr

/-- Arts. 12(1)-(2) and 13(1), (4): each package contributes to the correct tables once. -/
def Package.totals (p : Package) : FeeTotals :=
  let excess := (p.excessRows.map Service.totalCents).sum
  match p.billing with
  | .generalAccountFee => ⟨p.basePaid + excess, 0⟩
  | _ => ⟨excess, p.basePaid⟩

/-- Art. 9(1) and Annex: summary fees include the amounts from both tables. -/
def FeeTotals.summaryCents (t : FeeTotals) : Nat := t.detailedCents + t.separatePackageCents

/-- Art. 9(1) and Arts. 12-13: assigning a package to its proper table cannot duplicate or
    lose its whole-package charge or any paid excess. -/
theorem package_summary (p : Package) :
    p.totals.summaryCents = p.basePaid + (p.excessRows.map Service.totalCents).sum := by
  cases h : p.billing <;> simp [Package.totals, FeeTotals.summaryCents, h, Nat.add_comm]

/-- Arts. 9(1) and 10(8): the detailed total and separate-package total for an account. Each
    package in `packages` is included once. The input `ordinary` excludes those same charges. -/
def feeTotals (ordinary : List Service) (packages : List Package) : FeeTotals :=
  let grouped := packages.map Package.totals
  ⟨(ordinary.map Service.totalCents).sum + (grouped.map FeeTotals.detailedCents).sum,
    (grouped.map FeeTotals.separatePackageCents).sum⟩

/-- Arts. 10(1), 12 and 13: service rows (including charged overages), general-account
    package rows, packages for the separate-table section, and the totals.
    A package supplies its description, included services and quantities alongside `entry`. -/
structure Tables where
  serviceRows : List Service
  generalPackageRows : List Package
  separatelyChargedPackages : List Package
  totals : FeeTotals
  deriving Repr

/-- Art. 13(3)-(4): different packages incurring different fees go in separate tables. The
    fee comparison is a finding about the actual tariffs (including their frequencies). The
    rule does not prescribe an additional table solely because two package names differ. -/
def mustUseDistinctTables (a b : Package) (differentPackages differentFees : Bool) : Bool :=
  a.billing != .generalAccountFee && b.billing != .generalAccountFee && differentPackages && differentFees

/-- Arts. 12(2)-(3), 13(1), (4)-(5): prepare the tables from the same package records used
    for the summary. A billed excess without any actual excess use of that service is
    inconsistent source data, and cannot produce a faithful package statement. -/
def statementTables? (ordinary : List Service) (packages : List Package) : Option Tables :=
  if packages.all (fun p => p.services.all (fun s =>
      s.excessService.totalCents == 0 || 0 < s.excessService.uses)) then
    some {
      serviceRows := ordinary ++ packages.flatMap Package.excessRows
      generalPackageRows := packages.filter (fun p => p.billing == .generalAccountFee)
      separatelyChargedPackages := packages.filter (fun p => p.billing != .generalAccountFee)
      totals := feeTotals ordinary packages }
  else none

/-- Art. 9(1)-(3): a summary interest amount in account currency, the literal “interest not
    applicable”, or a case for which the conditional zero/inapplicable wording is unspecified. -/
inductive InterestCell where
  | amount (cents : Nat) | interestNotApplicable | noSpecialEntrySpecified
  deriving DecidableEq, Repr

/-- Art. 9(1)-(3): run separately for interest paid and interest earned. `none` means interest
    is inapplicable to this account; `some 0` means applicable with no interest in this period. -/
def summaryInterest (amount : Option Nat) (nationalDisclosure : Bool) : InterestCell :=
  match amount with
  | none => if nationalDisclosure then .interestNotApplicable else .noSpecialEntrySpecified
  | some 0 => if nationalDisclosure then .amount 0 else .noSpecialEntrySpecified
  | some (n + 1) => .amount (n + 1)

/-- Art. 15(4)-(5): in the detailed earned-interest column the zero or inapplicable entry
    is required regardless of national options. The summary (Art. 9(2)-(3)) and the total
    earned row (Art. 15(7)) have different conditions. This does not calculate interest. -/
def earnedInterestDetailCell (amount : Option Nat) : InterestCell :=
  match amount with
  | none => .interestNotApplicable
  | some n => .amount n

/-- Art. 9(4): retain the comprehensive cost indicator in its own table only where national
    provisions require it. Its calculation is governed by those provisions. -/
def comprehensiveIndicator (nationallyRequired : Bool) (indicator : Nat) : Option Nat :=
  if nationallyRequired then some indicator else none

/-- Art. 9(1)-(4): the summary keeps the combined fees, paid interest, earned interest and
    nationally required annual indicator in distinct entries. -/
structure Summary where
  totalFeesPaidCents : Nat
  interestPaid : InterestCell
  interestEarned : InterestCell
  costIndicator : Option Nat
  deriving DecidableEq, Repr

/-- Art. 9(1)-(4): summarise the same detail records that supply the package and service rows.
    The national conditions for each special interest entry are supplied separately. -/
def Tables.summary (t : Tables) (paid earned : Option Nat) (paidDisclosure earnedDisclosure
    indicatorRequired : Bool) (indicator : Nat) : Summary :=
  ⟨t.totals.summaryCents, summaryInterest paid paidDisclosure,
   summaryInterest earned earnedDisclosure, comprehensiveIndicator indicatorRequired indicator⟩

end EuLaw.Finance.StatementOfFees
