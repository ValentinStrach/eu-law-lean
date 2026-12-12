import EuLawLean.Tax.VAT.Basic
import EuLawLean.Time.Calendar

/-!
# VAT Directive 2006/112/EC: place of supply, OSS and IOSS, ViDA platform rules

Text as amended by the e-commerce package (Directives (EU) 2017/2455 and 2019/1995, applicable
from 1 July 2021) and by ViDA, Directive (EU) 2025/516 (sources in `EuLaw.Tax.VAT.Basic`).

Place of supply:
* Art. 44: services to a taxable person acting as such: where the customer has established its
  business (or the fixed establishment receiving the service).
* Art. 45: services to a non-taxable person: where the supplier has established its business (or
  the fixed establishment from which the service is supplied).
* Art. 58(1): telecommunications, radio and television broadcasting and electronically supplied
  services (Annex II) to a non-taxable person: where the customer is established, has its
  permanent address or usually resides.
* Art. 14(4)(1): intra-Community distance sales of goods: goods dispatched by or on behalf of the
  supplier from another Member State to a non-taxable customer (or a taxable person or
  non-taxable legal person whose intra-Community acquisitions are not subject to VAT under
  Art. 3(1)), other than new means of transport and installed or assembled goods.
* Art. 33(a): their place of supply is generally where the dispatch or transport ends. Art. 35
  excludes goods actually taxed under the relevant second-hand, art, collectors' items,
  antiques or second-hand means of transport arrangements. For an intra-Community dispatch,
  Art. 32 then places the supply where dispatch begins. See the consolidated
  [Arts. 32 to 35](https://eur-lex.europa.eu/eli/dir/2006/112/2025-04-14/eng).
* Art. 59c(1): Art. 33(a) and Art. 58 do not apply where (a) the supplier is established in only
  one Member State, (b) the services go to non-taxable persons in other Member States or the
  goods are dispatched to other Member States, and (c) the total value, exclusive of VAT, of those
  supplies does not exceed EUR 10 000 in the current calendar year, nor did it in the preceding
  one. Art. 59c(2): once the threshold is exceeded during a year, Arts. 33(a) and 58 apply "as of
  that time". Art. 59c(3): the supplier may opt for Arts. 33(a) and 58, for at least two calendar
  years; from 1 January 2027 (ViDA Art. 2(4)) registration in the union OSS scheme is deemed to be
  that option, and Art. 59c(1)(b) speaks of goods dispatched "from" the Member State of
  establishment.
* Below the threshold, Art. 45 (services) or Art. 32 (goods: where dispatch begins) applies.

Special schemes (Title XII, Chapter 6):
* Section 2 (non-union scheme, Arts. 358a to 369): services to non-taxable persons by taxable
  persons not established in the Union.
* Section 3 (union scheme, "OSS", Arts. 369a to 369k): Art. 369b: intra-Community distance sales of
  goods, domestic supplies of goods deemed made by a platform under Art. 14a(2), and services to
  non-taxable persons by suppliers not established in the Member State of consumption. From
  1 July 2028 (ViDA Art. 3(19)) also: supplies of goods with installation or on board (Arts. 36,
  37, 39) and domestic B2C supplies of goods by suppliers not established in the Member State
  where they are taxed, and supplies following a transfer under the new Section 5 scheme
  (transfers of own goods, Arts. 369xa to 369xk). This is the "single VAT registration".
* Section 4 (import scheme, "IOSS", Arts. 369l to 369x): Art. 369l: distance sales of goods imported
  from third territories or third countries, except excise goods, in consignments of an intrinsic
  value not exceeding EUR 150.

Deemed suppliers (platforms):
* Art. 14a(1): a platform facilitating distance sales of imported goods in consignments of an
  intrinsic value not exceeding EUR 150 is deemed to have received and supplied the goods.
* Art. 14a(2): a platform facilitating supplies of goods within the Union by a seller not
  established in the Union to a non-taxable person is the deemed supplier; from 1 January 2027
  (ViDA Art. 2(1)) also where the customer is a taxable person or non-taxable legal person whose
  intra-Community acquisitions are not subject to VAT under Art. 3(1).
* Art. 28a (ViDA Art. 3(1)): a platform facilitating short-term accommodation rental (uninterrupted
  rental to the same person for at most 30 nights) or road passenger transport within the Union
  is deemed to supply the service, unless the underlying provider gave its VAT identification
  number and declared that it will charge the VAT. Member States apply it from 1 July 2028 at the
  earliest and 1 January 2030 at the latest (ViDA Art. 6(3)), and may exclude providers under the
  domestic SME scheme (Art. 28a(5)).

ViDA timeline (Directive (EU) 2025/516, Art. 6; Directive (EU) 2025/1539, Art. 2): see
`vidaMilestones`.

Assumptions:
* Only customers established in the Union are modelled; Art. 59 (customers outside the Union),
  Art. 59a (use and enjoyment) and the other particular rules (Arts. 46 to 57) are not modelled.
* Art. 59c(1)(c) and (2): the threshold is tested on the running total of the year including the
  supply at hand, so the supply that makes the total exceed EUR 10 000 is already taxed in the
  customer's Member State (Commission Explanatory Notes on the VAT e-commerce rules, September
  2020, section 2.2.2). "Does not exceed" means at most EUR 10 000.
* The running totals of Art. 59c(1)(b) supplies (cross-border telecommunications, broadcasting and
  electronic services to consumers plus intra-Community distance sales, combined) are inputs.
* Art. 35 is evaluated for the individual sale before the Art. 59c threshold and option.
  The treatment is a finding about the regime actually applied, not an inference from the
  description of the item. Eligibility, national adoption of optional schemes, the amount
  of the dealer's margin, and an Art. 33(b) or (c) dispatch from a third country are outside
  this intra-Community place-of-supply calculation.
* The Art. 59c(3) option is a flag, which the caller sets for an OSS-registered supplier from
  1 January 2027.
-/

namespace EuLaw.Tax.VAT

open EuLaw.Time

/-! ## Parties -/

/-- The customer of a supply. -/
inductive Customer where
  /-- A taxable person acting as such, established in the given Member State (Art. 44). -/
  | taxable (est : MemberState)
  /-- A non-taxable person established, with permanent address or usual residence in the given
      Member State. -/
  | nonTaxable (res : MemberState)
  deriving DecidableEq, Repr

/-- The kind of service. -/
inductive ServiceKind where
  /-- A service under the general rules (Arts. 44 and 45), e.g. consulting. -/
  | general
  /-- Art. 58: telecommunications, broadcasting or electronically supplied services. -/
  | telecomBroadcastElectronic
  deriving DecidableEq, Repr

/-- The supplier, with its Art. 59c data. -/
structure Supplier where
  /-- Member State where it has established its business. -/
  establishedIn : MemberState
  /-- Art. 59c(1)(a): established only in that Member State (no fixed establishment elsewhere). -/
  onlyOneMemberState : Bool := true
  /-- Art. 59c(1)(c): total value of Art. 59c(1)(b) supplies in the preceding calendar year. -/
  previousYear : Nat := 0
  /-- Art. 59c(1)(c): total value of Art. 59c(1)(b) supplies earlier in the current calendar
      year, before the supply at hand. -/
  currentYearBefore : Nat := 0
  /-- Art. 59c(3): option for taxation at destination (deemed exercised by OSS registration from
      1 January 2027). -/
  opted : Bool := false
  deriving Repr

/-! ## The EUR 10 000 threshold (Art. 59c) -/

/-- Art. 59c(1)(c): the EU-wide threshold, in euros. -/
def threshold59c : Nat := 10000

/-- Art. 59c(1)(a) and (c), (3): destination rules are disapplied for a supply of `amount`
    euros. -/
def Supplier.underThreshold (s : Supplier) (amount : Nat) : Bool :=
  s.onlyOneMemberState && !s.opted
    && decide (s.previousYear ≤ threshold59c)
    && decide (s.currentYearBefore + amount ≤ threshold59c)

/-! ## Services -/

/-- Arts. 44, 45, 58 and 59c: the Member State where a service of `amount` euros is supplied. -/
def placeOfService (s : Supplier) (c : Customer) (k : ServiceKind) (amount : Nat) : MemberState :=
  match c, k with
  | .taxable est, _ => est
  | .nonTaxable _, .general => s.establishedIn
  | .nonTaxable res, .telecomBroadcastElectronic =>
      if res ≠ s.establishedIn ∧ s.underThreshold amount = true then s.establishedIn else res

/-- Art. 196: the customer is liable for the VAT on an Art. 44 service supplied by a taxable person
    not established in the customer's Member State (reverse charge). -/
def reverseCharge (s : Supplier) (c : Customer) : Bool :=
  match c with
  | .taxable est => decide (est ≠ s.establishedIn)
  | .nonTaxable _ => false

/-! ## Intra-Community distance sales of goods -/

/-- Art. 35: VAT treatment actually applied to this supply. The three special cases concern
    the goods in Art. 311(1)(1) to (4) or the second-hand means of transport in Art. 327(3).
    The ordinary treatment also covers eligible goods sold under normal VAT arrangements. -/
inductive DistanceSaleTreatment where
  /-- Arts. 33(a), 59c and 319: includes a dealer's choice of normal VAT for this sale. -/
  | normal
  /-- Arts. 313 to 325: the dealer applies the margin scheme to eligible goods.
      This includes a qualifying Art. 316 option actually exercised where applicable. -/
  | dealerMargin
  /-- Arts. 326 to 332: the applicable transitional special tax arrangements for second-hand
      means of transport; Art. 327(2),(3) excludes new means of transport. -/
  | transitionalUsedTransport
  /-- Arts. 333 and 334: the Member State applies the optional public auction arrangements
      and the organiser makes the qualifying supply in its own name for an eligible principal. -/
  | publicAuctionMargin
  deriving DecidableEq, Repr

/-- Arts. 32, 33(a), 35 and 59c: place of a sale dispatched from one Member State to a
    qualifying customer in another. `amount` is the net supply value in whole euros for the
    ordinary threshold test. Where the sale is subject to Art. 35, Art. 33 does not govern
    it even above the threshold or after opting for destination taxation under Art. 59c(3). -/
def placeOfDistanceSale (s : Supplier) (fromMS toMS : MemberState) (amount : Nat)
    (treatment : DistanceSaleTreatment := .normal) : MemberState :=
  match treatment with
  | .normal =>
    if fromMS ≠ toMS ∧ fromMS = s.establishedIn ∧ s.underThreshold amount = true then fromMS
    else toMS
  | .dealerMargin | .transitionalUsedTransport | .publicAuctionMargin => fromMS

/-- Arts. 32 and 35: a supply actually taxed under an Art. 35 arrangement stays at the place
    of dispatch for every amount, turnover history, establishment and Art. 59c option. -/
theorem special_distance_sale_at_dispatch (s : Supplier) (fromMS toMS : MemberState) (amount : Nat)
    (treatment : DistanceSaleTreatment) (special : treatment ≠ .normal) :
    placeOfDistanceSale s fromMS toMS amount treatment = fromMS := by
  cases treatment <;> simp_all [placeOfDistanceSale]

/-! ## Special schemes -/

/-- Art. 369l: maximum intrinsic value of an IOSS consignment, in euro cents (EUR 150). -/
def iossMaxCents : Nat := 15000

/-- Art. 369l: a distance sale of imported goods is eligible for the import scheme. -/
def iossEligible (intrinsicValueCents : Nat) (exciseGoods : Bool) : Bool :=
  !exciseGoods && decide (intrinsicValueCents ≤ iossMaxCents)

/-- Supplies that may be declared in the union scheme (OSS), Art. 369b. -/
inductive OssSupply where
  /-- (a) intra-Community distance sales of goods. -/
  | distanceSale
  /-- (b) domestic supplies of goods deemed made by a platform under Art. 14a(2). -/
  | platformDomesticGoods
  /-- (c) services to non-taxable persons by a supplier not established in the Member State of
      consumption. -/
  | b2cServicesNotEstablished
  /-- (d), from 1 July 2028: goods installed or supplied on board (Arts. 36, 37, 39) to
      non-taxable customers by a supplier not established where they are taxed. -/
  | installedOrOnBoardGoods
  /-- (e), from 1 July 2028: domestic B2C supplies of goods by a supplier not established in the
      Member State where they are taxed. -/
  | domesticB2CGoodsNotEstablished
  /-- (f), from 1 July 2028: supplies following a transfer under the Section 5 scheme. -/
  | afterOwnGoodsTransfer
  deriving DecidableEq, Repr

/-- ViDA, Art. 3 and Art. 6(3): general date of the 1 July 2028 amendments. -/
def vida2028 : Date := ⟨2028, 7, 1⟩

/-- Art. 369b: the supply is covered by the union scheme on date `d`. -/
def ossCovers (d : Date) : OssSupply → Bool
  | .distanceSale | .platformDomesticGoods | .b2cServicesNotEstablished => true
  | _ => decide (vida2028.toDays ≤ d.toDays)

/-! ## Platforms as deemed suppliers -/

/-- The customer of goods facilitated by a platform (Art. 14a(2)). -/
inductive GoodsCustomer where
  /-- A taxable person whose intra-Community acquisitions are subject to VAT. -/
  | business
  /-- A taxable person or non-taxable legal person whose intra-Community acquisitions are not
      subject to VAT under Art. 3(1). -/
  | art3Exempt
  /-- Any other non-taxable person. -/
  | consumer
  deriving DecidableEq, Repr

/-- ViDA Art. 2 and Art. 6(2): date of the 1 January 2027 amendments. -/
def vida2027 : Date := ⟨2027, 1, 1⟩

/-- Art. 14a(2): the platform is the deemed supplier of goods supplied within the Union by a
    seller not established in the Union. -/
def deemedSupplierGoods (d : Date) (sellerInUnion : Bool) (c : GoodsCustomer) : Bool :=
  !sellerInUnion &&
    match c with
    | .consumer => true
    | .art3Exempt => decide (vida2027.toDays ≤ d.toDays)
    | .business => false

/-- Art. 14a(1): the platform is the deemed supplier of an imported consignment. -/
def deemedSupplierImport (intrinsicValueCents : Nat) : Bool :=
  decide (intrinsicValueCents ≤ iossMaxCents)

/-- Services facilitated by a platform under Art. 28a. -/
inductive PlatformService where
  /-- Short-term accommodation rental for the given number of uninterrupted nights. -/
  | accommodation (nights : Nat)
  /-- Passenger transport by road within the Union. -/
  | roadPassengerTransport
  /-- Any other service. -/
  | other
  deriving DecidableEq, Repr

/-- ViDA Art. 6(3): latest date of application of Art. 28a. -/
def art28aLatest : Date := ⟨2030, 1, 1⟩

/-- ViDA Art. 6(3): the day number from which a Member State applies Art. 28a, given the date it
    chose (clamped to the window from 1 July 2028 to 1 January 2030). -/
def art28aStart (chosen : Date) : Nat :=
  min (max chosen.toDays vida2028.toDays) art28aLatest.toDays

/-- Art. 28a(1) and (5): the platform is deemed to supply the service on date `d` in a Member State
    that applies Art. 28a from `chosen`. `providerCharges`: the provider gave its VAT number and
    declared that it will charge the VAT; `smeExcluded`: the provider is under the domestic SME
    scheme and the Member State used the Art. 28a(5) exclusion. -/
def deemedSupplierService (d chosen : Date) (svc : PlatformService) (providerCharges smeExcluded : Bool) :
    Bool :=
  decide (art28aStart chosen ≤ d.toDays) && !providerCharges && !smeExcluded &&
    match svc with
    | .accommodation n => decide (n ≤ 30)
    | .roadPassengerTransport => true
    | .other => false

/-! ## ViDA and e-commerce timeline -/

/-- Key application dates, with their legal basis. -/
def vidaMilestones : List (Date × String) :=
  [ (⟨2021, 7, 1⟩, "e-commerce package (2017/2455, 2019/1995): EUR 10 000 EU-wide threshold, OSS, IOSS, Art. 14a deemed suppliers"),
    (⟨2025, 1, 1⟩, "2020/285: SME scheme, Arts. 284 to 292d, including the cross-border exemption"),
    (⟨2025, 4, 14⟩, "2025/516 Art. 1: entry into force; optional mandatory domestic e-invoicing without recipient consent (Arts. 218, 232)"),
    (⟨2027, 1, 1⟩, "2025/516 Art. 2: Art. 14a(2) extended to Art. 3(1) customers; Art. 59c amended (OSS registration deemed option)"),
    (⟨2028, 7, 1⟩, "2025/516 Art. 3: Art. 28a platform deemed supplier (Member States may defer to 1 January 2030); OSS extended (single VAT registration); transfers of own goods scheme; Art. 194 mandatory reverse charge; 2025/1539: supplier liable for import VAT outside IOSS"),
    (⟨2029, 6, 30⟩, "2025/516 Art. 2(2): call-off stock rules (Art. 17a) cease to apply; last dispatch 30 June 2028"),
    (⟨2029, 7, 1⟩, "2025/516 Art. 4: Arts. 243(3) and 262(2) deleted"),
    (⟨2030, 1, 1⟩, "2025/516 Art. 6(3): latest application of Art. 28a"),
    (⟨2030, 7, 1⟩, "2025/516 Art. 5: digital reporting requirements and mandatory e-invoicing for intra-Union B2B supplies"),
    (⟨2035, 1, 1⟩, "2025/516 Art. 6(5): alignment deadline for Member States with pre-2024 domestic real-time reporting systems") ]

/-! ## Theorems -/

/-- Art. 44: B2B services are supplied where the customer is established. -/
theorem placeOfService_b2b (s : Supplier) (est : MemberState) (k : ServiceKind) (a : Nat) :
    placeOfService s (.taxable est) k a = est := by
  cases k <;> rfl

/-- Art. 45: general B2C services are supplied where the supplier is established. -/
theorem placeOfService_b2c_general (s : Supplier) (res : MemberState) (a : Nat) :
    placeOfService s (.nonTaxable res) .general a = s.establishedIn := rfl

/-- Art. 59c: under the threshold and without option, B2C electronic services are taxed in the
    supplier's Member State. -/
theorem electronic_under_threshold (s : Supplier) (res : MemberState) (a : Nat)
    (h1 : s.onlyOneMemberState = true) (hopt : s.opted = false)
    (hprev : s.previousYear ≤ 10000) (hcur : s.currentYearBefore + a ≤ 10000) :
    placeOfService s (.nonTaxable res) .telecomBroadcastElectronic a = s.establishedIn := by
  by_cases hr : res = s.establishedIn
  · simp [placeOfService, hr]
  · have hu : s.underThreshold a = true := by
      simp [Supplier.underThreshold, h1, hopt, threshold59c, hprev, hcur]
    simp [placeOfService, hr, hu]

/-- Art. 59c(2): once the current-year total exceeds EUR 10 000, B2C electronic services are taxed
    in the customer's Member State. -/
theorem electronic_over_threshold (s : Supplier) (res : MemberState) (a : Nat)
    (hcur : 10000 < s.currentYearBefore + a) :
    placeOfService s (.nonTaxable res) .telecomBroadcastElectronic a = res := by
  have hc : ¬ (s.currentYearBefore + a ≤ 10000) := by omega
  have hu : s.underThreshold a = false := by simp [Supplier.underThreshold, threshold59c, hc]
  simp [placeOfService, hu]

/-- Art. 59c(1)(c): the threshold is cumulative over two years: if the previous year exceeded
    EUR 10 000, every B2C electronic service of the current year, even the first one, is taxed in
    the customer's Member State. -/
theorem electronic_previous_year (s : Supplier) (res : MemberState) (a : Nat)
    (hprev : 10000 < s.previousYear) :
    placeOfService s (.nonTaxable res) .telecomBroadcastElectronic a = res := by
  have hc : ¬ (s.previousYear ≤ 10000) := by omega
  have hu : s.underThreshold a = false := by simp [Supplier.underThreshold, threshold59c, hc]
  simp [placeOfService, hu]

/-- Art. 59c(3): with the option, destination taxation applies from the first euro. -/
theorem electronic_opted (s : Supplier) (res : MemberState) (a : Nat) (h : s.opted = true) :
    placeOfService s (.nonTaxable res) .telecomBroadcastElectronic a = res := by
  have hu : s.underThreshold a = false := by simp [Supplier.underThreshold, h]
  simp [placeOfService, hu]

/-- Art. 59c(1)(a): a supplier established in several Member States never benefits from the
    threshold. -/
theorem electronic_several_establishments (s : Supplier) (res : MemberState) (a : Nat)
    (h : s.onlyOneMemberState = false) :
    placeOfService s (.nonTaxable res) .telecomBroadcastElectronic a = res := by
  have hu : s.underThreshold a = false := by simp [Supplier.underThreshold, h]
  simp [placeOfService, hu]

/-- Art. 59c(2): once destination taxation applies during a year, it applies to every later supply
    of that year (the running total only grows). -/
theorem underThreshold_antitone (s : Supplier) (a b : Nat) (h : s.underThreshold a = false) :
    ({ s with currentYearBefore := s.currentYearBefore + a } : Supplier).underThreshold b = false := by
  simp only [Supplier.underThreshold, Bool.and_eq_false_iff, decide_eq_false_iff_not] at h ⊢
  rcases h with ((h | h) | h) | h
  · exact Or.inl (Or.inl (Or.inl h))
  · exact Or.inl (Or.inl (Or.inr h))
  · exact Or.inl (Or.inr h)
  · exact Or.inr (by omega)

/-- Arts. 33(a), 35 and 59c: a distance sale under normal VAT is taxed at destination once
    this supply takes qualifying turnover over the threshold. -/
theorem distanceSale_over_threshold (s : Supplier) (fromMS toMS : MemberState) (a : Nat)
    (h : 10000 < s.currentYearBefore + a) : placeOfDistanceSale s fromMS toMS a = toMS := by
  have hc : ¬ (s.currentYearBefore + a ≤ 10000) := by omega
  have hu : s.underThreshold a = false := by simp [Supplier.underThreshold, threshold59c, hc]
  simp [placeOfDistanceSale, hu]

/-- Arts. 32, 33(a), 35 and 319: for a cross-border sale above the threshold, applying
    normal VAT instead of the dealer margin scheme changes the taxing Member State. -/
theorem normal_and_margin_places_differ (s : Supplier) (fromMS toMS : MemberState) (amount : Nat)
    (crossBorder : fromMS ≠ toMS) (over : 10000 < s.currentYearBefore + amount) :
    placeOfDistanceSale s fromMS toMS amount .normal ≠
      placeOfDistanceSale s fromMS toMS amount .dealerMargin := by
  rw [distanceSale_over_threshold s fromMS toMS amount over]
  exact Ne.symm crossBorder

/-- Art. 369l: a consignment above EUR 150 is outside IOSS. -/
theorem ioss_over_150 (v : Nat) (e : Bool) (h : 15000 < v) : iossEligible v e = false := by
  have hv : ¬ (v ≤ 15000) := by omega
  simp [iossEligible, iossMaxCents, hv]

/-- Art. 28a: no platform is a deemed supplier of services before 1 July 2028. -/
theorem art28a_not_before (d chosen : Date) (svc : PlatformService) (pc se : Bool)
    (h : d.toDays < vida2028.toDays) : deemedSupplierService d chosen svc pc se = false := by
  have hle : vida2028.toDays ≤ art28aLatest.toDays := by decide
  have hs : vida2028.toDays ≤ art28aStart chosen := by
    unfold art28aStart; omega
  have : ¬ art28aStart chosen ≤ d.toDays := by omega
  simp [deemedSupplierService, this]

/-- Art. 28a: from 1 January 2030 it applies in every Member State. -/
theorem art28a_from_2030 (d chosen : Date) (n : Nat) (h : art28aLatest.toDays ≤ d.toDays)
    (hn : n ≤ 30) : deemedSupplierService d chosen (.accommodation n) false false = true := by
  have hs : art28aStart chosen ≤ art28aLatest.toDays := Nat.min_le_right _ _
  have : art28aStart chosen ≤ d.toDays := by omega
  simp [deemedSupplierService, this, hn]

/-! ## Tests -/

#guard iossEligible 15000 false && !iossEligible 15001 false && !iossEligible 1000 true
#guard ossCovers ⟨2026, 12, 10⟩ .distanceSale && !ossCovers ⟨2026, 12, 10⟩ .domesticB2CGoodsNotEstablished
#guard ossCovers ⟨2028, 7, 1⟩ .domesticB2CGoodsNotEstablished
#guard !deemedSupplierGoods ⟨2026, 12, 10⟩ false .art3Exempt && deemedSupplierGoods ⟨2027, 1, 1⟩ false .art3Exempt
#guard deemedSupplierGoods ⟨2026, 12, 10⟩ false .consumer && !deemedSupplierGoods ⟨2026, 12, 10⟩ true .consumer
-- Art. 28a: a Member State choosing 1 July 2028; 31 nights is not short-term.
#guard deemedSupplierService ⟨2028, 7, 1⟩ ⟨2028, 7, 1⟩ (.accommodation 7) false false
#guard !deemedSupplierService ⟨2028, 7, 1⟩ ⟨2028, 7, 1⟩ (.accommodation 31) false false
#guard !deemedSupplierService ⟨2028, 7, 1⟩ ⟨2028, 7, 1⟩ .roadPassengerTransport true false
-- A Member State deferring to 2029 or beyond: deemed supplier only from its date, at the latest
-- 1 January 2030.
#guard !deemedSupplierService ⟨2029, 3, 1⟩ ⟨2029, 6, 1⟩ .roadPassengerTransport false false
#guard deemedSupplierService ⟨2030, 1, 1⟩ ⟨2031, 1, 1⟩ .roadPassengerTransport false false
#guard vidaMilestones.length = 10

end EuLaw.Tax.VAT
