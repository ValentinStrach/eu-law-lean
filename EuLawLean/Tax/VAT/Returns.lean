import EuLawLean.Tax.VAT.Basic

/-!
# VAT Directive 2006/112/EC, Title XI, Chapters 5 to 8: returns, recapitulative statements, customs

Arts. 250 to 280 of Directive 2006/112/EC (consolidated version 02006L0112-20250414). Amounts in
whole euros. The Digital Reporting Requirements of Directive (EU) 2025/516, applicable from 1 July
2030, are not in this version of the text.
-/

namespace EuLaw.Tax.VAT.Returns

open EuLaw.Time EuLaw.Tax.VAT

/-! ## VAT returns (Arts. 250 to 261) -/

/-- Arts. 250 and 251: content of a return. -/
structure Return where
  /-- Art. 250: output tax, deductions. -/
  taxDue : Nat
  deductions : Nat
  /-- Art. 251(a): supplies exempt under Art. 138. -/
  intraSupplies : Nat := 0
  /-- (b): distance sales and installed goods taxed in another State, sent from here. -/
  distanceSalesOut : Nat := 0
  /-- (c): intra-Community acquisitions. -/
  acquisitions : Nat := 0
  /-- (d): distance sales and installed goods taxed here, sent from another State. -/
  distanceSalesIn : Nat := 0
  /-- (e): supplies for which the person is liable under Art. 197. -/
  triangularPurchases : Nat := 0
  deriving Repr

/-- Art. 250: net amount; negative when deductions exceed the tax. -/
def Return.net (r : Return) : Int := (r.taxDue : Int) - r.deductions

/-- Facts that decide which boxes of Art. 251 a transaction enters. -/
inductive ReportedTransaction where
  | exemptIntraSupply
  /-- Arts. 33 and 36, by State of departure and State of supply. -/
  | distanceOrInstalled (departure supply : MemberState)
  | acquisition
  | liableUnder197
  deriving DecidableEq, Repr

/-- Art. 251(a) to (e): the box in the return of `state`. -/
def ReportedTransaction.box (state : MemberState) : ReportedTransaction → Option Char
  | .exemptIntraSupply => some 'a'
  | .distanceOrInstalled d s =>
      if d == s then none
      else if d == state then some 'b' else if s == state then some 'd' else none
  | .acquisition => some 'c'
  | .liableUnder197 => some 'e'

/-- Art. 251(b) and (d): the same distance sale is reported in both States, in different boxes. -/
theorem mirrored_boxes (d s : MemberState) (h : d ≠ s) :
    (ReportedTransaction.distanceOrInstalled d s).box d = some 'b' ∧
      (ReportedTransaction.distanceOrInstalled d s).box s = some 'd' := by
  simp [ReportedTransaction.box, h]

/-- Art. 252(2): tax period in months: one, two or three; others up to a year. -/
def taxPeriodLawful (months : Nat) : Bool := 1 ≤ months && months ≤ 12

/-- Art. 252(1): latest day a State may allow: two months after the end of the period. The period
    ends on the day before `nextPeriod`. -/
def latestReturnDate (nextPeriod : Date) : Date :=
  let m := nextPeriod.addMonths 1
  ⟨m.year, m.month, daysInMonth m.year m.month⟩

/-- Art. 253: Sweden: small and medium-sized enterprises with only national transactions: three
    months after the end of the annual direct tax period. -/
def swedishDeadline (periodEndMonthStart : Date) (onlyNational : Bool) : Option Date :=
  if onlyNational then
    let m := periodEndMonthStart.addMonths 3
    some ⟨m.year, m.month, daysInMonth m.year m.month⟩
  else none

/-- Arts. 254 to 260: other persons with reporting duties. -/
inductive SpecialReporter where
  /-- Art. 254: seller of a new means of transport to a person not identified, or occasional seller. -/
  | newTransportSeller
  /-- Art. 255: customer for investment gold designated as liable. -/
  | goldCustomer
  /-- Art. 256: person liable instead of a foreign trader (Arts. 194 to 197, 204). -/
  | substituteDebtor
  /-- Art. 257: non-taxable legal person making acquisitions. -/
  | legalPersonAcquirer
  /-- Arts. 258 and 259: buyer of a new means of transport or of excise goods. -/
  | newTransportOrExciseBuyer
  /-- Art. 260: importer. -/
  | importer
  deriving DecidableEq, Repr

/-- What such a person files. -/
inductive Filing where
  | informationOnly
  | ordinaryReturn
  /-- Return under detailed national rules. -/
  | nationalRules
  deriving DecidableEq, Repr

/-- Arts. 254 to 260. -/
def SpecialReporter.filing : SpecialReporter → Filing
  | .newTransportSeller => .informationOnly
  | .goldCustomer | .substituteDebtor | .legalPersonAcquirer => .ordinaryReturn
  | .newTransportOrExciseBuyer | .importer => .nationalRules

/-- Art. 261: annual summary return: by national option; electronic filing must be allowed. -/
def annualReturnDue (stateRequires : Bool) : Bool := stateRequires

/-- Arts. 250(2), 261(2) and 263(2): a State may refuse paper but not electronic filing. -/
def filingFormLawful (electronicAllowed : Bool) (_paperAllowed : Bool) : Bool := electronicAllowed

/-! ## Recapitulative statements (Arts. 262 to 271) -/

/-- Art. 262: transactions to list. -/
inductive Listed where
  /-- (1)(a) supplies under Art. 138(1) and transfers under Art. 138(2)(c). -/
  | intraSupply
  /-- (1)(b) onward supply in a triangulation (Art. 42). -/
  | triangularSupply
  /-- (1)(c) services under Art. 196. -/
  | service (exemptAtDestination : Bool)
  /-- (2) call-off stock: number of the intended customer and changes. -/
  | callOffStock
  /-- New car sold to a private person: not listed. -/
  | newTransportToPrivate
  deriving DecidableEq, Repr

/-- Art. 262. -/
def Listed.due : Listed → Bool
  | .service e => !e
  | .newTransportToPrivate => false
  | _ => true

/-- Art. 263(1a): quarterly threshold for goods, in euros. -/
def quarterlyThreshold : Nat := 50000

/-- Art. 263(1a) and (1b): threshold for a period; up to EUR 100 000 until 31 December 2011. -/
def maxQuarterlyThreshold (on : Date) : Nat :=
  if on ≤ (⟨2011, 12, 31⟩ : Date) then 100000 else quarterlyThreshold

/-- How often the statement is filed. -/
inductive Frequency where
  | monthly
  | quarterly
  deriving DecidableEq, Repr

/-- Art. 263(1), (1a): goods: quarterly statements by option while neither the current quarter nor any
    of the four previous ones exceeds the threshold. -/
def goodsFrequency (option1a : Bool) (current : Nat) (previousFour : List Nat) : Frequency :=
  if option1a && current ≤ quarterlyThreshold && previousFour.all (· ≤ quarterlyThreshold)
  then .quarterly else .monthly

/-- Art. 263(1c): services: quarterly by option, without a threshold, unless the State aligns them
    with goods for traders who supply both. -/
def servicesFrequency (option1c alignWithGoods suppliesGoodsToo : Bool) (goods : Frequency) :
    Frequency :=
  if alignWithGoods && suppliesGoodsToo then goods else if option1c then .quarterly else .monthly

/-- Art. 263(1a): above the threshold, goods go back to monthly statements. -/
theorem above_threshold_monthly (o : Bool) (c : Nat) (p : List Nat) (h : 50000 < c) :
    goodsFrequency o c p = .monthly := by
  have : ¬ c ≤ quarterlyThreshold := by unfold quarterlyThreshold; omega
  simp [goodsFrequency, this]

/-- Art. 263(1), (1a), (1c): filing within one month of the end of the month or quarter. `next` is the
    first day after the period. -/
def statementDeadline (next : Date) : Date := ⟨next.year, next.month, daysInMonth next.year next.month⟩

/-- Arts. 264 and 265: a line of the statement. -/
structure Line where
  ownNumber : Bool
  /-- (b): customer's number in the other State; for a transfer (c), the trader's own number there. -/
  counterpartNumber : Bool
  goodsTotal : Nat
  servicesTotal : Nat
  /-- (e): value of transfers, determined under Art. 76. -/
  transfersTotal : Nat
  /-- (f): adjustments under Art. 90, for the period in which they were notified to the customer. -/
  adjustments : Int
  triangular : Bool
  deriving Repr

/-- Arts. 264(1) and 265(1): a line is usable for the cross-check with both numbers. -/
def Line.valid (l : Line) : Bool := l.ownNumber && l.counterpartNumber

/-- Art. 264(1)(d) and (f): net value reported for a customer. -/
def Line.net (l : Line) : Int := (l.goodsTotal : Int) + l.servicesTotal + l.adjustments

/-- Art. 264(2) and 265(2): the period of a value is that of chargeability; the period of an
    adjustment is that of its notification. -/
def reportingDate (chargeable : Date) (adjustmentNotified : Option Date) : Date :=
  adjustmentNotified.getD chargeable

/-- Arts. 266 and 268: further information: more data in the statements, and statements of
    acquisitions, the latter for periods of at least a month. -/
def acquisitionStatementLawful (periodMonths : Nat) : Bool := 1 ≤ periodMonths

/-- Art. 267: persons liable under Arts. 194 and 204 instead of a foreign trader file as well. -/
def substituteFiles (liable194or204 : Bool) : Bool := liable194or204

/-- Arts. 269 to 271: figures of a small trader, exclusive of VAT, per year. -/
structure SmallTrader where
  supplies : Nat
  intraSupplies : Nat
  newTransport : Bool
  /-- Reference turnover of the small enterprise exemption (Art. 284). -/
  exemptionThreshold : Nat
  /-- Tax period in months. -/
  taxPeriod : Nat
  deriving Repr

/-- Art. 270: annual statements, with a Council authorisation (Art. 269). -/
def SmallTrader.annualStatement (t : SmallTrader) (authorised : Bool) : Bool :=
  authorised && t.supplies ≤ t.exemptionThreshold + 35000 && t.intraSupplies ≤ 15000
    && !t.newTransport

/-- Art. 271: statements for the same period as returns, when that period exceeds three months. -/
def SmallTrader.alignedStatement (t : SmallTrader) (authorised : Bool) : Bool :=
  authorised && 3 < t.taxPeriod && t.supplies ≤ 200000 && t.intraSupplies ≤ 15000 && !t.newTransport

/-- Art. 269: without a unanimous Council authorisation neither simplification exists. -/
theorem authorisation_needed (t : SmallTrader) :
    t.annualStatement false = false ∧ t.alignedStatement false = false := ⟨rfl, rfl⟩

/-! ## Releases and further obligations (Arts. 272 and 273) -/

/-- Art. 272(1): categories that may be released from obligations of Chapters 2 to 6. -/
inductive Releasable where
  /-- (a) -/
  | untaxedAcquirer
  /-- (b) none of the transactions of Arts. 20 to 22, 33, 36, 136a, 138, 141. -/
  | purelyDomestic
  /-- (c) only exempt supplies of Arts. 132, 135, 136, 146 to 149, 151 to 153. -/
  | onlyExempt
  /-- (e) flat-rate farmer. -/
  | flatRateFarmer
  deriving DecidableEq, Repr

/-- Art. 272(1): category (b) cannot be released from invoicing. -/
def Releasable.canBeReleased (r : Releasable) (invoicing : Bool) : Bool :=
  !(r == .purelyDomestic && invoicing)

/-- Art. 273: further obligations: necessary to collect VAT or prevent evasion, equal treatment of
    domestic and cross-border transactions, no frontier formalities, no extra invoicing duty. -/
def furtherObligationLawful (necessary equalTreatment frontierFormality invoicing : Bool) : Bool :=
  necessary && equalTreatment && !frontierFormality && !invoicing

/-! ## Importations and exportations with third territories (Arts. 274 to 280) -/

/-- Arts. 274 and 278: goods concerned: in free circulation, moving from or to a third territory
    that belongs to the customs territory (for example the Canary Islands). -/
def section8Applies (freeCirculation customsTerritoryThirdTerritory : Bool) : Bool :=
  freeCirculation && customsTerritoryThirdTerritory

/-- What the goods must follow. -/
inductive Procedure where
  /-- Arts. 275 and 279: same formalities as in customs law. -/
  | customsFormalities
  /-- Art. 276: internal Community transit to another Member State. -/
  | internalTransit
  /-- Art. 277: warehousing or temporary importation under the same conditions. -/
  | suspensiveArrangement
  deriving DecidableEq, Repr

/-- Arts. 275 to 277: procedure on entry. -/
def entryProcedure (endsInOtherState declaredForTransit wouldQualifyForArrangement : Bool) :
    Procedure :=
  if wouldQualifyForArrangement then .suspensiveArrangement
  else if endsInOtherState && declaredForTransit then .internalTransit else .customsFormalities

/-- Art. 280: goods temporarily exported to such a territory return under the rules for goods
    temporarily exported from the customs territory. -/
def temporaryExportRelief (temporarilyExported reimported : Bool) : Bool :=
  temporarilyExported && reimported

/-! ## Worked examples -/

example : (⟨50000, 62000, 0, 0, 0, 0, 0⟩ : Return).net = -12000 := by decide
/-- Period ending on 31 December 2026: return at the latest on 28 February 2027. -/
example : latestReturnDate ⟨2027, 1, 1⟩ = ⟨2027, 2, 28⟩ := by decide +kernel
example : goodsFrequency true 40000 [10000, 20000, 60000, 0] = .monthly := by decide
example : statementDeadline ⟨2026, 4, 1⟩ = ⟨2026, 4, 30⟩ := by decide +kernel
example : (⟨118000, 15000, false, 85000, 12⟩ : SmallTrader).annualStatement true = true := by decide

end EuLaw.Tax.VAT.Returns
