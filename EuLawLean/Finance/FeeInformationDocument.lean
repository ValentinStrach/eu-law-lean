import EuLawLean.Finance.PaymentAccounts

/-!
# Pre-contractual fee information for payment accounts (Implementing Regulation 2018/34)

Commission Implementing Regulation (EU) 2018/34 specifies the document required by
Art. 4 of Directive 2014/92/EU. Sources: https://eur-lex.europa.eu/eli/reg_impl/2018/34/oj
and the English consolidation https://eur-lex.europa.eu/eli/reg_impl/2018/34/2018-01-11/eng
(CELEX 02018R0034-20180111). Corrigendum 32018R0034R(02) corrects the indentation in
Art. 7(5). Corrigendum 32018R0034R(01) concerns Art. 1(4) in French and German.

The input is one account and the packages included in one fee information document.
Arts. 7 to 11 determine which published prices, allowances and tables a consumer sees
before contracting. Fees below are fixed amounts in the document currency's minor unit;
the regular periods modelled divide the year exactly. Percentage, variable and negotiated
prices, typography, other document particulars and the national indicator formula are
outside scope. Service terms and charging cases are canonical inputs for this account.
-/

namespace EuLaw.Finance.FeeInformationDocument

open EuLaw.Time

/-- Art. 14: publication on 11 January 2018 (OJ L 6), followed by twenty days. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2018, 1, 11⟩ (some .twentiethDay)

/-- Art. 7(1)(d) and Art. 9(2): regular fee periods modelled here. -/
inductive FeePeriod where
  | month | quarter | halfYear | year
  deriving DecidableEq, Repr

/-- Art. 7(1)(d) and Art. 9(2): charges during a full year at the stated regular tariff. -/
def FeePeriod.chargesPerYear : FeePeriod → Nat
  | .month => 12
  | .quarter => 4
  | .halfYear => 2
  | .year => 1

/-- Art. 7(1)(d) and Art. 9(1)(c), (2): a fee per use or instance, or per regular period. -/
inductive Fee where
  | perInstance (amount : Nat)
  | regular (period : FeePeriod) (amount : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(1)(d) and Art. 9(2): the separate total annual fee for a recurring price. -/
def Fee.totalAnnualFee? : Fee → Option Nat
  | .perInstance _ => none
  | .regular period amount => some (amount * period.chargesPerYear)

/-- Art. 7(4) and (5): one price and its charging case, including any nested instance,
channel or threshold conditions, in outer-to-inner order. The caller represents equivalent
cases with the same path and splits overlapping cases into comparable alternatives. -/
structure FeeLine where
  conditions : List String
  fee : Fee
  deriving DecidableEq, Repr

/-- Art. 7(1) to (4): distinguish the provider's overall offer from availability with the
particular account. An offered service has at least one price line, which may be zero. -/
inductive ServiceOffer where
  | notOffered
  | unavailableWithAccount
  | available (first : FeeLine) (others : List FeeLine)
  deriving DecidableEq, Repr

/-- Art. 7(1), (3): an existing Directive 2014/92/EU Art. 4 fee entry with one
unconditional per-instance price. In that representation `none` means not offered. -/
def ServiceOffer.ofFeeEntry (entry : PaymentAccounts.FeeEntry) : ServiceOffer :=
  match entry.fee with
  | none => .notOffered
  | some amount => .available ⟨[], .perInstance amount⟩ []

/-- Art. 7(1) to (4): a listed service carries its tariff lines, or the statement
'service not available'. -/
inductive ServicePrice where
  | notAvailable
  | prices (lines : List FeeLine)
  deriving DecidableEq, Repr

/-- Art. 7(1) to (4): rows for one Annex sub-heading, supplied with the national final
list terms belonging to it. Para. 2 deletes the sub-heading if the provider offers none
of its listed services. In a retained sub-heading para. 3 also applies to a service the
provider offers elsewhere but does not make available with this particular account. -/
def serviceRows (nationalTerms : List String) (offer : String → ServiceOffer) :
    List (String × ServicePrice) := Id.run do
  let terms := nationalTerms.eraseDups
  if terms.all (fun term => offer term == .notOffered) then return []
  return terms.map fun term => (term, match offer term with
    | .notOffered | .unavailableWithAccount => .notAvailable
    | .available first others => .prices (first :: others))

/-- Art. 7(2): a provider that offers no service in a national sub-heading deletes its row. -/
theorem no_offers_no_rows (terms : List String) : serviceRows terms (fun _ => .notOffered) = [] := by
  simp [serviceRows, List.all_eq_true]

/-- Art. 8(1) to (3) and Art. 9(1)(a),(b), (3),(4): package service quantities and the
applicable prospective tariff lines beyond a finite allowance. -/
inductive Allowance where
  | limited (quantity : Nat) (excessFees : List FeeLine)
  | unlimited
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 9(1): internal service key/standardised term and its allowance.
Package contents can include services outside the national final list. -/
structure IncludedService where
  term : String
  allowance : Allowance
  deriving DecidableEq, Repr

/-- Art. 8(1),(4) and Art. 9(1),(6): the position follows the charging arrangement. -/
inductive PackageCharge where
  | inGeneralAccountFee
  | separate (fee : Fee)
  deriving DecidableEq, Repr

/-- Art. 9(5) and Art. 10(2): stable package identity and the brand name, if applicable.
The internal ID distinguishes unbranded packages and is not prescribed display wording. -/
structure PackageRef where
  id : String
  brand : Option String
  deriving DecidableEq, Repr

/-- Arts. 8 to 10: a package included in this document, with its complete nonempty contents. -/
structure Package where
  ref : PackageRef
  charge : PackageCharge
  first : IncludedService
  others : List IncludedService := []
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 9(1)(a): all services included in the package. -/
def Package.services (p : Package) : List IncludedService := p.first :: p.others

/-- Art. 8(3) and Art. 9(4): retain the excess-quantity statement exactly when at least
one service has a finite allowance. No history of the particular consumer's use is needed. -/
def Package.showExcessStatement (p : Package) : Bool :=
  p.services.any fun s => match s.allowance with
    | .limited .. => true
    | .unlimited => false

/-- Art. 8(1),(3) and Art. 9(1),(4),(5): the package contents as shown to the consumer.
A missing numeric quantity denotes unlimited use. -/
structure PackageContents where
  ref : PackageRef
  quantities : List (String × Option Nat)
  showExcessStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1),(3) and Art. 9(1),(4),(5): no national-list filter applies here. -/
def Package.contents (p : Package) : PackageContents :=
  ⟨p.ref, p.services.map (fun s => (s.term, match s.allowance with
    | .limited quantity _ => some quantity
    | .unlimited => none)), p.showExcessStatement⟩

/-- Art. 8(1),(4): only packages charged within general account fees have a package row
in the general account section. An empty result means deleting the template package row. -/
def generalAccountPackageRows (packages : List Package) : List PackageContents :=
  packages.filterMap fun p => match p.charge with
    | .inGeneralAccountFee => some p.contents
    | .separate _ => none

/-- Art. 9(1),(2),(5),(6): one table per separately charged package, retaining its brand,
frequency and fee. `Fee.totalAnnualFee?` supplies the extra annual line for recurring fees.
An empty result means deleting the separate-package table. -/
def separatePackageTables (packages : List Package) : List (PackageContents × Fee) :=
  packages.filterMap fun p => match p.charge with
    | .inGeneralAccountFee => none
    | .separate fee => some (p.contents, fee)

/-- Art. 8(4) and Art. 9(1),(5): a separately charged package adds one separate table
and no row in the general account services section, independently of other packages. -/
theorem separately_charged_placement (p : Package) (fee : Fee) (h : p.charge = .separate fee)
    (rest : List Package) :
    generalAccountPackageRows (p :: rest) = generalAccountPackageRows rest ∧
      separatePackageTables (p :: rest) = (p.contents, fee) :: separatePackageTables rest := by
  simp [generalAccountPackageRows, separatePackageTables, h]

/-- Art. 10(1): a specific service and charging case with its applicable price is already
shown in the ordinary services and fees table. An unavailable service has no price there. -/
def alreadyShown (ordinary : List (String × ServicePrice)) (term : String) (line : FeeLine) : Bool :=
  ordinary.any fun (name, price) => name == term && match price with
    | .notAvailable => false
    | .prices lines => lines.contains line

/-- Art. 10(1),(2): requirements indexed by package (with brand where applicable). Different
package-dependent prices must be separately identifiable. Equal prices need not be printed
on duplicate lines merely because the same information applies to several packages. -/
structure AdditionalFee where
  packageRef : PackageRef
  service : String
  line : FeeLine
  deriving DecidableEq, Repr

/-- Art. 8(2), Art. 9(3) and Art. 10(1),(2): obtain the required excess tariffs of this
package from its finite allowances and the prices actually shown in the ordinary table. -/
def Package.additionalFees (ordinary : List (String × ServicePrice)) (p : Package) : List AdditionalFee :=
  p.services.flatMap fun s => match s.allowance with
    | .unlimited => []
    | .limited _ fees => (fees.filter (fun f => !alreadyShown ordinary s.term f)).map
        (fun f => ⟨p.ref, s.term, f⟩)

/-- Art. 10(1): no entry returned as a required addition already appears for the same
service, charging case and price in the ordinary table. -/
theorem additionalFee_not_already_shown (ordinary : List (String × ServicePrice))
    (p : Package) (row : AdditionalFee) (h : row ∈ p.additionalFees ordinary) :
    alreadyShown ordinary row.service row.line = false := by
  obtain ⟨s, _, hs⟩ := List.mem_flatMap.mp h
  cases ha : s.allowance with
  | unlimited => simp [ha] at hs
  | limited n fees =>
    simp [ha] at hs
    obtain ⟨line, ⟨_, hf⟩, rfl⟩ := hs
    exact hf

/-- Art. 10(1),(4): no packages requires deletion of the table. With packages, no missing
or different charges means no entries are required by para. 1; para. 4 does not itself
require deleting the table in that situation. -/
inductive AdditionalFeeTable where
  | delete
  | withPackages (required : List AdditionalFee)
  deriving DecidableEq, Repr

/-- Art. 10(1),(2),(4): use the full ordinary services/fees table across its retained
sub-headings and the packages actually included in the current document. -/
def additionalFeeTable (ordinary : List (String × ServicePrice)) : List Package → AdditionalFeeTable
  | [] => .delete
  | p :: rest => .withPackages ((p :: rest).flatMap (Package.additionalFees ordinary))

/-- Art. 10(4): mandatory deletion on this ground is equivalent to the absence of
package information, independently of what the ordinary fee table contains. -/
theorem additionalFeeTable_deleted_iff (ordinary : List (String × ServicePrice)) (packages : List Package) :
    additionalFeeTable ordinary packages = .delete ↔ packages = [] := by
  cases packages <;> simp [additionalFeeTable]

/-- Art. 11(1),(2): display the annual comprehensive cost in its own table only where
national law requires it. The national method supplies the amount, which can be zero. -/
def comprehensiveCostTable (nationallyRequired : Bool) (nationalAnnualCost : Nat) : Option Nat :=
  if nationallyRequired then some nationalAnnualCost else none

/-- Arts. 7 to 11: the content of the five kinds of tables or sections considered here. -/
structure Tables where
  ordinarySections : List (String × List (String × ServicePrice))
  generalAccountPackages : List PackageContents
  separatePackages : List (PackageContents × Fee)
  additionalFees : AdditionalFeeTable
  comprehensiveCost : Option Nat
  deriving DecidableEq, Repr

/-- Arts. 7 to 11: generate the scoped contents of one document from the national list
grouped by Annex sub-heading, the provider's account-specific tariffs, the included packages
and the Art. 11 national rule. The Art. 10 comparison uses the ordinary fees actually shown.
Each national term belongs to its designated sub-heading; package IDs are unique. -/
def feeTables (nationalGroups : List (String × List String)) (offer : String → ServiceOffer)
    (packages : List Package) (indicatorRequired : Bool) (nationalAnnualCost : Nat) : Tables :=
  let sections := nationalGroups.filterMap fun (heading, terms) =>
    let rows := serviceRows terms offer
    if rows.isEmpty then none else some (heading, rows)
  ⟨sections, generalAccountPackageRows packages, separatePackageTables packages,
    additionalFeeTable (sections.flatMap Prod.snd) packages,
    comprehensiveCostTable indicatorRequired nationalAnnualCost⟩

end EuLaw.Finance.FeeInformationDocument
