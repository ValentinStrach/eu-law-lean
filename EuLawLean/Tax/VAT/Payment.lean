import EuLawLean.Tax.VAT.Basic

/-!
# VAT Directive 2006/112/EC, Title XI, Chapters 1 and 2: person liable, payment, identification

Arts. 192a to 216 of Directive 2006/112/EC (consolidated version 02006L0112-20250414), other than
Art. 196 (services from another State), which is in `PlaceOfSupply.reverseCharge`.
-/

namespace EuLaw.Tax.VAT.Payment

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Persons liable (Arts. 192a to 205) -/

/-- Arts. 192a and 193: the supplier, seen from the State where the tax is due. -/
structure Supplier where
  /-- Seat of the business there. -/
  seatHere : Bool
  fixedEstablishmentHere : Bool := false
  /-- Art. 192a(b): that establishment intervenes in the supply. -/
  establishmentIntervenes : Bool := false
  deriving DecidableEq, Repr

/-- Art. 192a: a fixed establishment that does not intervene is ignored. -/
def Supplier.established (s : Supplier) : Bool :=
  s.seatHere || (s.fixedEstablishmentHere && s.establishmentIntervenes)

/-- Art. 192a. -/
theorem passive_establishment (s : Supplier) (h : s.seatHere = false)
    (h2 : s.establishmentIntervenes = false) : s.established = false := by
  simp [Supplier.established, h, h2]

/-- Supplies for which the customer is or may be liable (domestic taxable supplies). -/
inductive Case where
  /-- Art. 195: gas, electricity, heat, cooling under Arts. 38 and 39. -/
  | networkEnergy
  /-- Art. 196: services under the general rule of Art. 44. -/
  | crossBorderService
  /-- Art. 197: triangulation, with a compliant invoice; (2) derogation when a tax representative was
      appointed. -/
  | triangulation (compliantInvoice representativeDerogation : Bool)
  /-- Art. 198(1): taxed transaction between a member of a regulated gold bullion market and a
      taxable person who is not. -/
  | bullionMarket
  /-- Art. 198(2): gold material of at least 325 thousandths, or investment gold under option. -/
  | goldMaterial (purity : Nat) (optedInvestmentGold : Bool)
  /-- Art. 199(1)(a) to (g). -/
  | domestic199 (point : Fin 7)
  /-- Art. 199a(1)(a) to (j). -/
  | fraudProne199a (point : Fin 10) (reportingObligations : Bool)
  /-- Art. 199b: covered by a Quick Reaction Mechanism measure. -/
  | quickReaction
  | other
  deriving DecidableEq, Repr

/-- Options taken by the Member State. -/
structure Options where
  /-- Art. 194: customer liable when the supplier is not established. -/
  art194 : Bool := false
  art198_2 : Bool := false
  art199 : Fin 7 → Bool := fun _ => false
  art199a : Fin 10 → Bool := fun _ => false

/-- Arts. 199a(1) and 199b(6): last day of both mechanisms. -/
def temporaryMechanismsEnd : Date := ⟨2026, 12, 31⟩

/-- Art. 199a(1b): points (c) to (j) need reporting obligations on the suppliers; allowances and
    other units (a), (b) do not. -/
def needsReporting (point : Fin 10) : Bool := decide (2 ≤ point.val)

/-- Who pays. -/
inductive Liable where
  | supplier
  | customer
  deriving DecidableEq, Repr

/-- Arts. 193 to 199b: the person liable for a taxable supply made on `on`; `customerIdentified`:
    the customer is identified for VAT in the State; `customerTaxable`: a taxable person. -/
def liable (o : Options) (s : Supplier) (customerIdentified customerTaxable : Bool) (on : Date)
    (c : Case) : Liable :=
  let customerIf (b : Bool) : Liable := if b then .customer else .supplier
  let byOption194 := o.art194 && !s.established
  match c with
  | .networkEnergy => customerIf (!s.established && customerIdentified || byOption194)
  | .crossBorderService => customerIf (!s.established && (customerTaxable || customerIdentified))
  | .triangulation i d =>
      customerIf (!s.established && customerIdentified && i && !d || byOption194)
  | .bullionMarket => customerIf customerTaxable
  | .goldMaterial p g => customerIf (o.art198_2 && (325 ≤ p || g) && customerTaxable || byOption194)
  | .domestic199 p => customerIf (o.art199 p && customerTaxable || byOption194)
  | .fraudProne199a p r =>
      customerIf (o.art199a p && customerTaxable && (!needsReporting p || r)
        && decide (on ≤ temporaryMechanismsEnd) || byOption194)
  | .quickReaction => customerIf (customerTaxable && decide (on ≤ temporaryMechanismsEnd)
      || byOption194)
  | .other => customerIf byOption194

/-- Art. 193: without any option, an established supplier pays. -/
theorem supplier_pays (s : Supplier) (ci ct : Bool) (d : Date) (h : s.established = true)
    (p : Fin 7) : liable {} s ci ct d (.domestic199 p) = .supplier := by
  simp [liable, h]

/-- Art. 196: for a cross-border service the customer pays, without any national option. -/
theorem customer_pays_service (o : Options) (s : Supplier) (ci : Bool) (d : Date)
    (h : s.established = false) : liable o s ci true d .crossBorderService = .customer := by
  simp [liable, h]

/-- Art. 198(1), second subparagraph: the vendor performs the tax obligations of a customer who must
    be identified only because of these gold transactions. -/
def vendorPerformsForCustomer (identifiedOnlyForGold : Bool) : Bool := identifiedOnlyForGold

/-- Art. 199(3): recipients a State may treat as taxable persons for Art. 199: partly taxable persons
    for all points; public bodies for points (e), (f), (g) (indices 4 to 6). -/
def treatedAsTaxable199 (partlyTaxable publicBody : Bool) (point : Fin 7) : Bool :=
  partlyTaxable || (publicBody && decide (4 ≤ point.val))

/-- Art. 199b(2) and (3): a notification of a Quick Reaction Mechanism measure. -/
structure QuickReaction where
  imperativeUrgency : Bool
  suddenMassiveFraud : Bool
  /-- Date on which the Commission has all the information it needs. -/
  informationComplete : Date
  objection : Bool
  /-- Parallel application under Art. 395. -/
  appliedUnder395 : Bool
  /-- Requested length in months. -/
  months : Nat
  controls : Bool
  deriving Repr

/-- Art. 199b(3): the Commission answers within one month. -/
def QuickReaction.answerBy (q : QuickReaction) : Date := q.informationComplete.addMonths 1

/-- Art. 199b(1) to (3) and (6): the measure may start on `start`, after the written confirmation. -/
def QuickReaction.lawful (q : QuickReaction) (confirmation : Option Date) (start : Date) : Bool :=
  q.imperativeUrgency && q.suddenMassiveFraud && q.appliedUnder395 && q.controls && !q.objection
    && decide (q.months ≤ 9) && confirmation.any (· ≤ start)
    && decide (start ≤ temporaryMechanismsEnd)

/-- Art. 199b(3): no confirmation, no measure: silence is not consent. -/
theorem silence_is_not_consent (q : QuickReaction) (d : Date) : q.lawful none d = false := by
  simp [QuickReaction.lawful]

/-- Art. 199b(2): in urgent cases the Art. 395 procedure ends within six months of the application. -/
def urgent395Deadline (application : Date) : Date := application.addMonths 6

/-- Arts. 200 to 203: other persons liable. -/
inductive OtherDebtor where
  /-- Art. 200. -/
  | acquirer
  /-- Art. 201: whoever the State of importation designates. -/
  | importer
  /-- Art. 202: whoever takes goods out of an arrangement of Arts. 156 to 161. -/
  | removerFromArrangement
  /-- Art. 203: whoever enters VAT on an invoice. -/
  | issuerOfInvoice
  deriving DecidableEq, Repr

/-- Arts. 200 to 203: VAT owed under each heading. An invoice showing VAT creates the debt even if
    no tax was due. -/
def otherDebt (d : OtherDebtor) (taxDue vatOnInvoice : Nat) : Nat :=
  match d with
  | .issuerOfInvoice => vatOnInvoice
  | _ => taxDue

/-- Art. 203. -/
theorem invoice_creates_debt (v : Nat) : otherDebt .issuerOfInvoice 0 v = v := rfl

/-- Art. 204: tax representative of a trader not established in the State. -/
inductive Representative where
  | mayBeAppointed
  | mayBeRequired
  | notApplicable
  deriving DecidableEq, Repr

/-- Art. 204(1): required only without a mutual assistance instrument with the trader's country, and
    never for a user of the non-Union one-stop scheme. -/
def representative (established mutualAssistance nonUnionScheme : Bool) : Representative :=
  if established then .notApplicable
  else if !mutualAssistance && !nonUnionScheme then .mayBeRequired else .mayBeAppointed

/-- Art. 205: articles for which a State may provide joint and several liability: importation
    (Art. 201) is left out. -/
def jointLiabilityPossible (article : Nat) : Bool :=
  (193 ≤ article && article ≤ 200) || (202 ≤ article && article ≤ 204)

/-- Art. 205: joint liability does not cover Art. 201. -/
theorem no_joint_liability_import : jointLiabilityPossible 201 = false := rfl

/-! ## Payment arrangements (Arts. 206 to 212) -/

/-- Arts. 206 to 209: every debtor pays the net amount with the return, unless the State sets another
    date; interim payments are deducted. The rule covers customers liable instead of a foreign
    supplier, persons jointly liable, buyers of gold and non-taxable legal persons. -/
structure PaymentRule where
  returnSubmitted : Date
  otherDate : Option Date := none
  interimPaid : Nat := 0
  deriving Repr

/-- Art. 206: day of payment. -/
def PaymentRule.dueDate (p : PaymentRule) : Date := p.otherDate.getD p.returnSubmitted

/-- Art. 206: balance to pay. -/
def PaymentRule.balance (p : PaymentRule) (netVat : Nat) : Int := (netVat : Int) - p.interimPaid

/-- Arts. 207 to 209: persons bound by the payment rules though not suppliers. -/
def boundByPaymentRules (liableForForeignSupplier jointlyLiable goldCustomer legalPersonAcquirer :
    Bool) : Bool :=
  liableForForeignSupplier || jointlyLiable || goldCustomer || legalPersonAcquirer

/-- Art. 210: acquisitions that need their own payment arrangements. -/
def separateArrangements (newTransport exciseGoods : Bool) : Bool := newTransport || exciseGoods

/-- Art. 211: import VAT: paid at importation, or only entered in the return where the State allows
    postponed accounting for the category. Returns the amount to pay at the border. -/
def importPayment (vat : Nat) (postponedAccounting enteredInReturn : Bool) : Nat :=
  if postponedAccounting && enteredInReturn then 0 else vat

/-- Art. 212: release for insignificant amounts. -/
def amountPayable (vat insignificant : Nat) (option212 : Bool) : Nat :=
  if option212 && vat ≤ insignificant then 0 else vat

/-! ## Identification (Arts. 213 to 216) -/

/-- Art. 213: events that must be stated. -/
inductive Statement where
  | commencement | change | cessation
  /-- Art. 213(2): the acquisitions no longer satisfy Art. 3(1). -/
  | acquisitionThresholdLost
  deriving DecidableEq, Repr

/-- Art. 213(1): form: a State must accept, and may require, electronic statements. -/
def statementFormLawful (electronicAccepted : Bool) : Bool := electronicAccepted

/-- Art. 214(1): grounds for an individual VAT number. -/
structure Activity where
  /-- (a) supplies with a right of deduction, not taxed only in the customer's hands. -/
  deductibleSupplies : Bool := false
  /-- Art. 9(2): only an occasional supply of a new means of transport. -/
  onlyOccasionalNewTransport : Bool := false
  /-- (b) acquisitions taxed, by right or by option. -/
  taxedAcquisitions : Bool := false
  /-- (c) acquisitions for transactions carried out abroad. -/
  acquisitionsForAbroad : Bool := false
  /-- (d) services received under Art. 196. -/
  servicesReceived196 : Bool := false
  /-- (e) services supplied to another State under Art. 196. -/
  servicesSupplied196 : Bool := false
  /-- Art. 12: occasional transactions. -/
  occasional12 : Bool := false
  deriving Repr

/-- Art. 214: whether the person must be identified; `option214_2` waives it for Art. 12 traders. -/
def Activity.mustBeIdentified (a : Activity) (option214_2 : Bool) : Bool :=
  !(option214_2 && a.occasional12) &&
    ((a.deductibleSupplies && !a.onlyOccasionalNewTransport) || a.taxedAcquisitions
      || a.acquisitionsForAbroad || a.servicesReceived196 || a.servicesSupplied196)

/-- Art. 215: prefix of the VAT number: ISO 3166 alpha 2, but Greece may use EL (its ISO code being
    GR); XI for Northern Ireland. -/
def prefixValid (isoCode numberPrefix : String) (northernIreland : Bool) : Bool :=
  if northernIreland then numberPrefix == "XI"
  else numberPrefix == isoCode || (isoCode == "GR" && numberPrefix == "EL")

/-- Art. 216: the system must identify the persons of Art. 214 and serve the transitional
    arrangements of Art. 402. -/
def systemAdequate (identifiesArt214 supportsTransitional : Bool) : Bool :=
  identifiesArt214 && supportsTransitional

/-! ## Worked examples -/

example : liable { art199 := fun p => p == 0 } ⟨true, false, false⟩ true true ⟨2026, 5, 1⟩
    (.domestic199 0) = .customer := by decide
example : liable { art199a := fun _ => true } ⟨true, false, false⟩ true true ⟨2026, 5, 1⟩
    (.fraudProne199a 2 false) = .supplier := by decide
example : liable { art199a := fun _ => true } ⟨true, false, false⟩ true true ⟨2027, 1, 1⟩
    (.fraudProne199a 0 true) = .supplier := by decide
example : representative false false true = .mayBeAppointed := rfl
example : ({ servicesReceived196 := true } : Activity).mustBeIdentified true = true := by decide
example : prefixValid "GR" "EL" false = true ∧ prefixValid "GB" "XI" true = true := by decide

end EuLaw.Tax.VAT.Payment
