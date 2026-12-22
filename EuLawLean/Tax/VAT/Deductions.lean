import EuLawLean.Tax.VAT.Basic

/-!
# VAT Directive 2006/112/EC, Title X: deductions

Arts. 167 to 192 of Directive 2006/112/EC (consolidated version 02006L0112-20250414): origin and
scope of the right of deduction, deductible proportion, exercise, adjustment. Amounts in cents.
-/

namespace EuLaw.Tax.VAT.Deductions

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Origin and scope (Arts. 167 to 172) -/

/-- Art. 167a: ceiling of the turnover threshold of the cash accounting scheme, in euros. -/
def cashSchemeMax : Nat := 2000000

/-- Art. 167a, second paragraph: a national threshold is lawful up to the ceiling. -/
def cashThresholdLawful (t : Nat) : Bool := t ≤ cashSchemeMax

/-- Arts. 167 and 167a: when the right arises: when the tax becomes chargeable; for a trader in the
    optional scheme, when the supplier has been paid (`none` while unpaid). -/
def deductionDate (chargeable : Date) (inCashScheme : Bool) (supplierPaid : Option Date) :
    Option Date := if inCashScheme then supplierPaid else some chargeable

/-- Art. 167: outside the scheme, payment of the supplier is irrelevant. -/
theorem no_payment_needed (d : Date) (p : Option Date) : deductionDate d false p = some d := rfl

/-- Arts. 168 and 169: what the inputs are used for. -/
inductive Use where
  /-- Art. 168: taxed transactions. -/
  | taxed
  /-- Art. 169(a): transactions abroad that would be deductible at home, not exempt under Art. 284. -/
  | abroad (deductibleIfHere exempt284 : Bool)
  /-- Art. 169(b): exempt transactions with deduction (Arts. 136a, 138, 142, 144, 146 to 149, 151 to
      153, 156, 157(1)(b), 158 to 161, 164). -/
  | exemptWithDeduction
  /-- Art. 169(c): exempt financial or insurance transactions (Art. 135(1)(a) to (f)). -/
  | financial (customerOutsideCommunity linkedToExport : Bool)
  /-- Any other exempt transaction. -/
  | exempt
  | private_
  deriving DecidableEq, Repr

/-- Arts. 168 and 169. -/
def Use.deductible : Use → Bool
  | .taxed | .exemptWithDeduction => true
  | .abroad d e => d && !e
  | .financial o x => o || x
  | .exempt | .private_ => false

/-- Art. 169(b): exempting articles that keep the right of deduction. -/
def keepsDeduction (article : Nat) : Bool :=
  [138, 142, 144, 146, 147, 148, 149, 151, 152, 153, 156, 157, 158, 159, 160, 161, 164].contains
    article

/-- Art. 168(a) to (e): input taxes of a period. -/
structure InputTax where
  /-- (a) supplies received. -/
  supplies : Nat
  /-- (b) transactions of Arts. 18(a) and 27. -/
  deemed : Nat := 0
  /-- (c), (d) intra-Community acquisitions, real or deemed. -/
  acquisitions : Nat := 0
  /-- (e) imports. -/
  imports : Nat := 0
  deriving Repr

/-- Art. 168: the total. -/
def InputTax.total (i : InputTax) : Nat := i.supplies + i.deemed + i.acquisitions + i.imports

/-- Art. 168a: mixed use of immovable property (or of other goods by option): only the business share
    is deductible from the start. `share` in percent. -/
def mixedUseDeduction (vat share : Nat) (immovable optionOtherGoods : Bool) : Nat :=
  if immovable || optionOtherGoods then vat * share / 100 else vat

/-- Arts. 170 and 171: refund to a trader not established in the State of purchase. -/
inductive RefundRoute where
  /-- Art. 171(1): Directive 2008/9/EC. -/
  | dir2008_9
  /-- Art. 171(2): Thirteenth Directive 86/560/EEC. -/
  | dir86_560
  /-- Art. 171a: deduction in the return instead of refund, by national option. -/
  | deductionInReturn
  | none
  deriving DecidableEq, Repr

/-- Arts. 170, 171 and 171a. `useQualifies`: use for Art. 169 transactions or for transactions taxed
    in the hands of the customer (Arts. 194 to 197, 199); `liableAsCustomer` for the input itself. -/
def refundRoute (establishedHere establishedInUnion useQualifies liableAsCustomer option171a : Bool) :
    RefundRoute :=
  if establishedHere || !useQualifies then .none
  else if liableAsCustomer && option171a then .deductionInReturn
  else if establishedInUnion then .dir2008_9 else .dir86_560

/-- Art. 171(3): amounts outside the Thirteenth Directive: wrongly invoiced VAT, and VAT on supplies
    exempt or exemptible under Art. 138 or 146(1)(b). -/
def refundable86_560 (wronglyInvoiced exemptOrExemptible : Bool) : Bool :=
  !wronglyInvoiced && !exemptOrExemptible

/-- Art. 172: occasional seller of a new means of transport to another Member State: the VAT paid on
    purchase, capped at the VAT that the sale would bear if taxed; exercised at the time of sale. -/
def occasionalSellerDeduction (vatPaid saleAmount rate : Nat) : Nat :=
  min vatPaid (saleAmount * rate / 1000)

/-- Art. 172(1): the cap holds. -/
theorem occasional_cap (v s r : Nat) : occasionalSellerDeduction v s r ≤ s * r / 1000 :=
  Nat.min_le_right _ _

/-! ## Proportional deduction (Arts. 173 to 175) -/

/-- Art. 174: annual turnover, exclusive of VAT. -/
structure Turnover where
  deductible : Nat
  nonDeductible : Nat
  /-- Art. 174(1), second subparagraph: subsidies not linked to prices. -/
  subsidies : Nat := 0
  /-- Art. 174(2): sales of capital goods, incidental real estate and financial transactions; kept
      apart because they are left out. -/
  capitalGoods : Nat := 0
  incidental : Nat := 0
  deriving Repr

/-- Arts. 174 and 175(1): the deductible proportion in percent, rounded up; `none` without turnover.
    `withSubsidies` is the option on the denominator. -/
def Turnover.proportion (t : Turnover) (withSubsidies : Bool) : Option Nat :=
  let d := t.deductible + t.nonDeductible + (if withSubsidies then t.subsidies else 0)
  if d = 0 then none else some ((t.deductible * 100 + d - 1) / d)

/-- Art. 174: the proportion never exceeds 100 %. -/
theorem proportion_le_100 (t : Turnover) (s : Bool) (p : Nat) (h : t.proportion s = some p) :
    p ≤ 100 := by
  unfold Turnover.proportion at h
  generalize (if s then t.subsidies else 0) = x at h
  by_cases hd : t.deductible + t.nonDeductible + x = 0
  · simp [hd] at h
  · simp only [hd, ite_false, Option.some.injEq] at h
    subst h
    apply Nat.le_of_lt_succ
    rw [Nat.div_lt_iff_lt_mul (by omega)]
    omega

/-- Art. 174(2) and (3): capital goods are left out, unless the State uses Art. 191 and then
    includes them. -/
def Turnover.withCapitalGoods (t : Turnover) (option191 taxedDisposal : Bool) : Turnover :=
  if !option191 then t
  else if taxedDisposal then { t with deductible := t.deductible + t.capitalGoods }
  else { t with nonDeductible := t.nonDeductible + t.capitalGoods }

/-- Art. 173: inputs used for both kinds of transactions. -/
def mixedDeduction (vat proportion : Nat) : Nat := vat * proportion / 100

/-- Art. 173(2): methods a State may allow or require. -/
inductive ProportionMethod where
  /-- (1) one proportion for the whole business. -/
  | general
  /-- (a), (b) a proportion for each sector, with separate accounts. -/
  | bySector (separateAccounts : Bool)
  /-- (c) use of all or part of the goods and services. -/
  | byUse
  /-- (d) the general proportion for all inputs, even those attributable. -/
  | generalForAll
  deriving DecidableEq, Repr

/-- Art. 173(2): sector methods need separate accounts. -/
def ProportionMethod.lawful : ProportionMethod → Bool
  | .bySector a => a
  | _ => true

/-- Art. 173(2)(e): an insignificant non-deductible VAT may be treated as nil. -/
def withInsignificantRule (vat deductible insignificant : Nat) (optionUsed : Bool) : Nat :=
  if optionUsed && vat - deductible ≤ insignificant then vat else deductible

/-- Art. 175(2) and (3): provisional proportion (preceding year, or forecast) and the adjustment once
    the final one is known; positive: more to deduct. -/
def provisionalProportion (precedingYear : Option Nat) (insignificant : Bool) (forecast : Nat) : Nat :=
  match precedingYear with
  | some p => if insignificant then forecast else p
  | none => forecast

/-- Art. 175(3). -/
def finalAdjustment (vat provisional final : Nat) : Int :=
  (mixedDeduction vat final : Int) - mixedDeduction vat provisional

/-! ## Restrictions (Arts. 176 and 177) -/

/-- Art. 176: expenditure that is not strictly business expenditure is never deductible; existing
    national exclusions of 1 January 1979 (or of accession) may be kept until the Council acts. -/
def expenditureDeductible (strictlyBusiness : Bool) (exclusionSince : Option Date)
    (referenceDate : Date) : Bool :=
  strictlyBusiness && !(exclusionSince.any (· ≤ referenceDate))

/-- Art. 176: reference date for the original Member States. -/
def standstillDate : Date := ⟨1979, 1, 1⟩

/-- Art. 177: exclusion of capital goods for cyclical economic reasons after consultation of the VAT
    Committee; the alternative tax may not exceed the VAT on similar goods. -/
def cyclicalMeasureLawful (cyclicalReasons committeeConsulted : Bool)
    (alternativeTax : Option Nat) (vatOnSimilar : Nat) : Bool :=
  cyclicalReasons && committeeConsulted && alternativeTax.all (· ≤ vatOnSimilar)

/-! ## Exercise of the right (Arts. 178 to 183) -/

/-- Art. 178: nature of the input tax. -/
inductive InputKind where
  | supply | deemedSupply | acquisition | deemedAcquisition | importation | reverseCharge
  deriving DecidableEq, Repr

/-- Art. 178: documents and formalities. -/
structure Evidence where
  invoice : Bool := false
  /-- Data in the VAT return of Art. 250. -/
  inReturn : Bool := false
  importDocument : Bool := false
  nationalFormalities : Bool := false
  deriving Repr

/-- Arts. 178 and 181: condition for deduction; `waiver181` is the option to accept an acquisition
    without a compliant invoice. -/
def Evidence.sufficient (e : Evidence) (waiver181 : Bool) : InputKind → Bool
  | .supply => e.invoice
  | .acquisition => e.inReturn && (e.invoice || waiver181)
  | .importation => e.importDocument
  | .deemedSupply | .deemedAcquisition | .reverseCharge => e.nationalFormalities

/-- Art. 178(a) and (f): under the reverse charge no invoice is required by the Directive. -/
theorem reverse_charge_no_invoice (e : Evidence) (w b : Bool) :
    { e with invoice := b }.sufficient w .reverseCharge = e.sufficient w .reverseCharge := rfl

/-- Arts. 179, 180, 182 and 183: result of the period. -/
inductive PeriodResult where
  | toPay (amount : Nat)
  | refund (amount : Nat)
  | carriedForward (amount : Nat)
  /-- Art. 183, second paragraph: insignificant excess neither refunded nor carried forward. -/
  | refused (amount : Nat)
  deriving DecidableEq, Repr

/-- Arts. 179 and 183: VAT due less deductions; the excess is refunded or carried forward, at the
    choice of the State. `late` are deductions of earlier periods, admitted under Arts. 180, 182. -/
def periodResult (due deductions late : Nat) (lateAllowed refunds : Bool) (insignificant : Nat) :
    PeriodResult :=
  let d := deductions + (if lateAllowed then late else 0)
  if d ≤ due then .toPay (due - d)
  else if d - due ≤ insignificant then .refused (d - due)
  else if refunds then .refund (d - due) else .carriedForward (d - due)

/-- Art. 179, second paragraph: occasional traders may have to wait for their supply. -/
def deductionPeriod (arisen supply : Date) (occasional optionUsed : Bool) : Date :=
  if occasional && optionUsed then supply else arisen

/-! ## Adjustment (Arts. 184 to 192) -/

/-- Art. 184: adjustment of the initial deduction towards the entitlement. -/
def adjustment (initial entitled : Nat) : Int := (entitled : Int) - initial

/-- Art. 184: no adjustment when the deduction was right. -/
theorem no_adjustment (n : Nat) : adjustment n n = 0 := by simp [adjustment]

/-- Art. 185: events after the return. -/
inductive Change where
  | purchaseCancelled
  | priceReduction
  | unpaid
  | destructionOrLoss (proved : Bool)
  | theft (proved : Bool)
  | smallGiftOrSample
  deriving DecidableEq, Repr

/-- Arts. 185 and 186: whether adjustment is due; for unpaid transactions and theft, by option. -/
def Change.adjusts (stateRequires : Bool) : Change → Bool
  | .purchaseCancelled | .priceReduction => true
  | .unpaid => stateRequires
  | .destructionOrLoss p => !p
  | .theft p => !p || stateRequires
  | .smallGiftOrSample => false

/-- Art. 187(1): adjustment period in years: five, extensible to 20 for immovable property. -/
def periodLawful (years : Nat) (immovable : Bool) : Bool :=
  years == 5 || (immovable && 5 ≤ years && years ≤ 20)

/-- Art. 187(2): annual adjustment: the fraction of the VAT times the change of entitlement in
    percentage points relative to the first year. Positive: more to deduct. -/
def annualAdjustment (vat years : Nat) (initialShare currentShare : Nat) : Int :=
  ((vat : Int) * ((currentShare : Int) - initialShare)) / (100 * years : Int)

/-- Art. 188: sale during the period: one adjustment for the remaining years, the use being presumed
    fully taxed or fully exempt according to the sale; waiver when the buyer deducts in full. -/
def saleAdjustment (vat years remaining initialShare : Nat) (saleTaxed buyerDeducts waiver : Bool) :
    Int :=
  if !saleTaxed && buyerDeducts && waiver then 0
  else (vat : Int) * remaining * ((if saleTaxed then 100 else 0) - (initialShare : Int))
    / (100 * years : Int)

/-- Art. 188: a taxed sale of goods deducted in full needs no adjustment. -/
theorem taxed_sale_full (v y r : Nat) (b w : Bool) : saleAdjustment v y r 100 true b w = 0 := by
  simp [saleAdjustment]

/-- Arts. 189 and 190: items treated as capital goods: those of the national definition, and
    services of a similar nature by option. -/
def isCapitalGood (nationalDefinition similarService option190 : Bool) : Bool :=
  nationalDefinition || (similarService && option190)

/-- Art. 191: a State may refrain from applying Arts. 187 and 188. -/
def mayRefrain191 (negligibleEffect committeeConsulted distortion : Bool) : Bool :=
  negligibleEffect && committeeConsulted && !distortion

/-- Art. 192: moving between the normal and a special scheme: deduction corrected for the stock held,
    so that no unjustified advantage or harm arises: tax added when leaving the normal scheme,
    deducted when entering it. -/
def schemeChange (vatInStock : Nat) (enteringNormalScheme : Bool) : Int :=
  if enteringNormalScheme then vatInStock else -vatInStock

/-! ## Worked examples -/

example : (⟨700000, 300100, 0, 90000, 0⟩ : Turnover).proportion false = some 70 := by decide
example : (⟨700000, 299999, 0, 0, 0⟩ : Turnover).proportion false = some 71 := by decide
example : (⟨700000, 300000, 400000, 0, 0⟩ : Turnover).proportion true = some 50 := by decide
example : periodResult 100000 130000 0 false true 1000 = .refund 30000 := by decide
/-- VAT of EUR 20 000 on a machine used at 100 %, then at 60 %: EUR 1 600 to repay each year. -/
example : annualAdjustment 2000000 5 100 60 = -160000 := by decide
/-- Exempt sale of the same machine with three years left: EUR 12 000 to repay. -/
example : saleAdjustment 2000000 5 3 100 false false false = -1200000 := by decide

end EuLaw.Tax.VAT.Deductions
