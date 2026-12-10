import EuLawLean.Customs.Nomenclature

/-!
# Union Customs Code, Regulation (EU) No 952/2013: customs value, customs debt, BTI

Source: OJ L 269, 10.10.2013, p. 1, CELEX 32013R0952, text retrieved from CELLAR on
10 December 2026. The articles modelled here (33, 34(1), 56, 57, 70 to 74, 77, 85) have not been
amended.

## Status on 10 December 2026: the customs reform

Regulation (EU) 2026/2108 of the European Parliament and of the Council of 16 September 2026
establishing the Union Customs Code and the European Union Customs Authority, and repealing
Regulation (EU) No 952/2013 (OJ L, 2026/2108, 19.9.2026) entered into force on 20 September 2026
and applies from 21 September 2027 (Art. 287(2)), except for listed provisions applying from entry
into force (Art. 287(3), among them Art. 20 except paragraphs 1, 2 and 4, Art. 85(2), Art. 175 and
Art. 180) and others from 1 July 2028 (Art. 287(5)). Art. 20(2), the Union handling fee on goods
sold in distance sales, applies from 10 days after the delegated act fixing it (Art. 287(4)):
Delegated Regulation (EU) 2026/2152 sets it at EUR 2 per item from 1 November 2026 (see
`EuLaw.Customs.LowValue`). Regulation 952/2013 therefore still governs the provisions below on
10 December 2026. In the new Code the same rules are, with drafting changes: BTI validity of three
years in Art. 15(3); transaction value in Art. 174, with a new Art. 175 (distance sales: the
transaction value is that of the distance sale) and additions in Art. 176; secondary methods in
Art. 179; customs debt on release for free circulation in Art. 183, incurred when the importer
notifies the availability of the goods, or on acceptance of the customs declaration until
28 February 2034, or on acceptance of payment for IOSS distance sales; calculation rules in
Art. 191. These are not modelled.

## Provisions modelled

* Art. 56(2): the Common Customs Tariff comprises the CN, the conventional or normal autonomous
  duties, preferential measures, etc. (see `EuLaw.Customs.Duty`).
* Art. 57(1): tariff classification is the determination of the CN subheading.
* Art. 70(1), (2): the primary basis of customs value is the transaction value, the price actually
  paid or payable for the goods when sold for export to the customs territory of the Union,
  adjusted where necessary. Art. 70(3): it applies only if (a) there are no restrictions on
  disposal or use (with exceptions), (b) no condition or consideration whose value cannot be
  determined, (c) no part of resale proceeds accrues to the seller unless an adjustment can be
  made, (d) buyer and seller are not related or the relationship did not influence the price.
* Art. 71(1): additions, to the extent incurred by the buyer and not included in the price:
  (a)(i) commissions and brokerage, except buying commissions; (a)(ii) containers; (a)(iii)
  packing; (b) assists (materials, tools, consumed materials, engineering done outside the Union);
  (c) royalties and licence fees as a condition of sale; (d) proceeds of resale accruing to the
  seller; (e) transport and insurance costs, and loading and handling charges, up to the place
  where the goods are brought into the customs territory. Art. 71(2): only on the basis of
  objective and quantifiable data.
* Art. 72: not included: (a) transport after entry; (b) construction, erection, assembly,
  maintenance or technical assistance after entry; (c) interest under a written financing
  arrangement; (d) rights to reproduce the goods in the Union; (e) buying commissions; (f) import
  duties and other charges payable in the Union; (g) payments for the right to distribute or
  resell if not a condition of sale.
* Art. 74(1), (2): otherwise, sequentially: (a) identical goods, (b) similar goods,
  (c) deductive value, (d) computed value; (c) and (d) reversed if the declarant so requests.
  Art. 74(3): fallback on reasonable means consistent with GATT Article VII.
* Art. 77(1), (2): a customs debt on import is incurred by placing non-Union goods liable to
  import duty under release for free circulation (or temporary admission with partial relief),
  at the time of acceptance of the customs declaration. Art. 77(3): the declarant is the debtor;
  in indirect representation, also the person on whose behalf the declaration is made; and a
  person who provided information he knew or ought reasonably to have known was false.
* Art. 85(1): the duty is determined on the basis of the rules applicable when the debt was
  incurred; with Art. 12 of Regulation 2658/87, the CN version is that of the year of acceptance.
* Art. 33(3): BTI decisions are valid for three years from the date on which the decision takes
  effect. Art. 33(2): binding on the authorities only for goods whose formalities are completed
  after that date. Art. 34(1)(a): a BTI ceases to be valid before the end of that period when it
  no longer conforms to the law because of an amendment to the nomenclatures.

Assumptions:
* Amounts are natural numbers of euro cents. Additions are amounts not included in the price;
  `excluded` are Art. 72 amounts that are included in the price and distinguished from it (they
  are deducted; amounts of Art. 72 not included in the price simply do not enter the value). The
  excluded total is assumed not to exceed the price.
* BTI validity: valid from the day it takes effect up to the day before the same date three
  years later (the practice of the EBTI database, for example from 15 March 2026 to
  14 March 2029). Reading Art. 33(3) with Art. 3(1) and (2)(c) of Regulation 1182/71 would end
  the period one day later.
-/

namespace EuLaw.Customs.UCC

open EuLaw.Time EuLaw.Customs.Nomenclature

/-! ## Customs value (Arts. 70 to 74) -/

/-- Art. 71(1): additions not included in the price actually paid or payable. -/
structure Additions where
  /-- (a)(i) commissions and brokerage, except buying commissions. -/
  sellingCommissions : Nat := 0
  /-- (a)(ii) containers treated as one with the goods. -/
  containers : Nat := 0
  /-- (a)(iii) packing, labour or materials. -/
  packing : Nat := 0
  /-- (b) assists supplied by the buyer free or at reduced cost. -/
  assists : Nat := 0
  /-- (c) royalties and licence fees payable as a condition of sale. -/
  royalties : Nat := 0
  /-- (d) proceeds of resale accruing to the seller. -/
  proceeds : Nat := 0
  /-- (e) transport, insurance, loading and handling up to the place of entry. -/
  transportToEntry : Nat := 0
  deriving Repr

/-- Art. 72: amounts included in the price but not part of the customs value. -/
structure Excluded where
  /-- (a) transport after entry. -/
  transportAfterEntry : Nat := 0
  /-- (b) construction, assembly, maintenance after entry. -/
  postEntryServices : Nat := 0
  /-- (c) interest under a written financing arrangement. -/
  interest : Nat := 0
  /-- (d) reproduction rights in the Union. -/
  reproductionRights : Nat := 0
  /-- (e) buying commissions. -/
  buyingCommissions : Nat := 0
  /-- (f) import duties and charges payable in the Union. -/
  importCharges : Nat := 0
  /-- (g) distribution or resale rights not a condition of sale. -/
  distributionRights : Nat := 0
  deriving Repr

/-- A sale for export to the customs territory of the Union. -/
structure Sale where
  /-- Art. 70(1), (2): price actually paid or payable. -/
  price : Nat
  additions : Additions := {}
  excluded : Excluded := {}
  /-- Art. 70(3)(a): restrictions on disposal or use (other than those allowed). -/
  restrictions : Bool := false
  /-- Art. 70(3)(b): condition or consideration whose value cannot be determined. -/
  unvaluableCondition : Bool := false
  /-- Art. 70(3)(c): proceeds accruing to the seller without possible adjustment. -/
  unadjustableProceeds : Bool := false
  /-- Art. 70(3)(d): related parties whose relationship influenced the price. -/
  relationshipInfluenced : Bool := false
  deriving Repr

def Additions.total (a : Additions) : Nat :=
  a.sellingCommissions + a.containers + a.packing + a.assists + a.royalties + a.proceeds +
    a.transportToEntry

def Excluded.total (e : Excluded) : Nat :=
  e.transportAfterEntry + e.postEntryServices + e.interest + e.reproductionRights +
    e.buyingCommissions + e.importCharges + e.distributionRights

/-- Art. 70(3): the transaction value method can be used. -/
def Sale.acceptable (s : Sale) : Bool :=
  !s.restrictions && !s.unvaluableCondition && !s.unadjustableProceeds &&
    !s.relationshipInfluenced

/-- Arts. 70 to 72: the transaction value. -/
def Sale.transactionValue (s : Sale) : Nat := s.price - s.excluded.total + s.additions.total

/-- Art. 74: values available under the secondary methods. -/
structure Secondary where
  identical : Option Nat := none
  similar : Option Nat := none
  deductive : Option Nat := none
  computed : Option Nat := none
  /-- Art. 74(1): the declarant requests that (d) be applied before (c). -/
  reverse : Bool := false
  /-- Art. 74(3): value by reasonable means. -/
  fallback : Nat

/-- Art. 74(1), (2), (3): the first method that gives a value. -/
def Secondary.value (m : Secondary) : Nat :=
  let cd := if m.reverse then [m.computed, m.deductive] else [m.deductive, m.computed]
  ((m.identical :: m.similar :: cd).findSome? id).getD m.fallback

/-- Arts. 70 and 74: the customs value. -/
def customsValue (s : Sale) (m : Secondary) : Nat :=
  if s.acceptable then s.transactionValue else m.value

/-- Art. 71(1)(a)(i): a selling commission of `c` borne by the buyer outside the price raises
    the customs value by `c`. -/
theorem sellingCommission_added (s : Sale) (c : Nat) :
    ({ s with additions := { s.additions with
        sellingCommissions := s.additions.sellingCommissions + c } } : Sale).transactionValue =
      s.transactionValue + c := by
  simp only [Sale.transactionValue, Additions.total]; omega

/-- Art. 72(e): a buying commission included in the price and shown separately does not change
    the customs value (the excluded amounts not exceeding the price). -/
theorem buyingCommission_deducted (s : Sale) (c : Nat) (h : s.excluded.total ≤ s.price) :
    ({ s with price := s.price + c, excluded := { s.excluded with
        buyingCommissions := s.excluded.buyingCommissions + c } } : Sale).transactionValue =
      s.transactionValue := by
  simp only [Sale.transactionValue, Excluded.total] at *; omega

/-- The transaction value is monotone in the price. -/
theorem transactionValue_mono (s : Sale) (p : Nat) (h : s.price ≤ p) :
    s.transactionValue ≤ ({ s with price := p } : Sale).transactionValue := by
  simp only [Sale.transactionValue]; omega

/-- Art. 74(2)(a): when the transaction value cannot be used and the value of identical goods is
    known, it is the customs value. -/
theorem customsValue_identical (s : Sale) (m : Secondary) (v : Nat)
    (hs : s.acceptable = false) (hm : m.identical = some v) : customsValue s m = v := by
  simp only [customsValue, hs, Secondary.value, hm]; rfl

/-- Art. 74(1): the declarant's request only swaps (c) and (d); it is irrelevant when identical
    or similar goods give a value. -/
theorem reverse_irrelevant (m : Secondary) (hm : m.identical.isSome ∨ m.similar.isSome) :
    m.value = ({ m with reverse := !m.reverse } : Secondary).value := by
  unfold Secondary.value
  cases hi : m.identical with
  | some v => simp [List.findSome?]
  | none =>
    cases hs : m.similar with
    | some v => simp [List.findSome?]
    | none => simp [hi, hs] at hm

/-! ## Customs debt (Arts. 77 and 85) -/

/-- Art. 77(3): persons who may be debtors. -/
inductive Person where
  | declarant
  /-- The person on whose behalf an indirect representative declares. -/
  | principal
  /-- The person who provided information known (or that ought reasonably to have been known)
      to be false. -/
  | informant
  deriving DecidableEq, Repr

/-- A customs declaration for release for free circulation. -/
structure Declaration where
  accepted : Date
  indirectRepresentation : Bool := false
  falseInformation : Bool := false
  deriving Repr

/-- Art. 77(2): the debt is incurred at the time of acceptance of the declaration. -/
def Declaration.debtIncurred (d : Declaration) : Date := d.accepted

/-- Art. 77(3): the debtors. -/
def Declaration.debtors (d : Declaration) : List Person :=
  [.declarant] ++ (if d.indirectRepresentation then [.principal] else []) ++
    (if d.falseInformation then [.informant] else [])

/-- Art. 85(1) and Art. 12 of Regulation 2658/87: the CN version applicable to the debt. -/
def Declaration.cnVersion (d : Declaration) : Option Version := versionOn d.debtIncurred

/-- Art. 77(3): the declarant is always a debtor. -/
theorem declarant_debtor (d : Declaration) : Person.declarant ∈ d.debtors := by
  simp [Declaration.debtors]

/-- Art. 77(3): in indirect representation, the principal is a debtor too. -/
theorem principal_debtor (d : Declaration) (h : d.indirectRepresentation = true) :
    Person.principal ∈ d.debtors := by
  simp [Declaration.debtors, h]

/-! ## Binding tariff information (Arts. 33 and 34) -/

/-- A BTI decision. -/
structure BTI where
  /-- The CN code of the decision. -/
  code : Nat
  /-- Date on which the decision takes effect. -/
  takesEffect : Date
  deriving Repr

/-- Art. 33(3): the first day on which the BTI is no longer valid (three years later). -/
def BTI.expiry (b : BTI) : Date := b.takesEffect.addMonths 36

/-- Arts. 33(2), (3) and 34(1)(a): the BTI is valid on `d` against the authorities, given the CN
    codes then in force. -/
def BTI.validOn (b : BTI) (d : Date) (codesInForce : List Nat) : Bool :=
  decide (b.takesEffect ≤ d) && decide (d < b.expiry) && codesInForce.contains b.code

/-- Art. 33(3): never valid three years or more after taking effect. -/
theorem BTI.not_valid_after (b : BTI) (d : Date) (cs : List Nat) (h : b.expiry ≤ d) :
    b.validOn d cs = false := by
  unfold BTI.validOn
  have : ¬ d < b.expiry := by
    intro h'; exact absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  simp [this]

/-- Art. 34(1)(a): a BTI whose code has disappeared from the nomenclature is not valid. -/
theorem BTI.not_valid_removed (b : BTI) (d : Date) (cs : List Nat) (h : b.code ∉ cs) :
    b.validOn d cs = false := by
  unfold BTI.validOn
  simp [h]

end EuLaw.Customs.UCC
