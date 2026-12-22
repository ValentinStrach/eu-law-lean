import EuLawLean.Tax.VAT.Place

/-!
# VAT Directive 2006/112/EC, Title XII, Chapters 6 to 8: one-stop schemes, import arrangements

Arts. 358 to 369zc of Directive 2006/112/EC (consolidated version 02006L0112-20250414), before the
changes of Directive (EU) 2025/516 (ViDA) that apply later. Which supplies the schemes cover
(Arts. 369b, 369l) and the EUR 150 limit are also in `PlaceOfSupply` (`ossCovers`, `iossEligible`).

The three schemes share one structure, with parameters where the Sections differ:

| | non-Union (Arts. 358a to 369) | Union (369a to 369k) | import (369l to 369x) |
|---|---|---|---|
| period | quarter | quarter | month |
| number | special | ordinary VAT number | special |
-/

namespace EuLaw.Tax.VAT.OneStopShop

open EuLaw.Time EuLaw.Tax.VAT

/-- Sections 2, 3 and 4 of Chapter 6. -/
inductive Scheme where
  | nonUnion
  | union
  | importScheme
  deriving DecidableEq, Repr

/-! ## Definitions and access (Arts. 358 to 359, 369a, 369l, 369m) -/

/-- Arts. 358a(1), 369a(1) and 369l(1): where the trader is established. -/
structure Trader where
  seat : Option MemberState
  /-- Fixed establishments in the Community. -/
  fixed : List MemberState
  deriving Repr

/-- Arts. 358a(1) and 369l(1): not established within the Community. -/
def Trader.outside (t : Trader) : Bool := t.seat.isNone && t.fixed.isEmpty

/-- Art. 369a(1): established in the Community, but neither seat nor establishment in `consumption`. -/
def Trader.notEstablishedIn (t : Trader) (consumption : MemberState) : Bool :=
  !t.outside && t.seat != some consumption && !t.fixed.contains consumption

/-- Art. 359: the non-Union scheme: services to non-taxable persons located in the Community; it then
    covers all such services. -/
def nonUnionAccess (t : Trader) (customerNonTaxable customerInCommunity : Bool) : Bool :=
  t.outside && customerNonTaxable && customerInCommunity

/-- Arts. 358a(2), 369a(2) and 369l(3): Member State of identification. `choice` is the State the
    trader indicates; `departures` those from which goods are sent. -/
def identificationState (s : Scheme) (t : Trader) (departures : List MemberState)
    (choice : Option MemberState) : Option MemberState :=
  match s with
  | .nonUnion => if t.outside then choice else none
  | .union =>
      match t.seat, t.fixed, departures with
      | some m, _, _ => some m
      | none, [m], _ => some m
      | none, _ :: _, _ => choice.filter t.fixed.contains
      | none, [], [m] => some m
      | none, [], ds => choice.filter ds.contains
  | .importScheme =>
      match t.seat, t.fixed with
      | some m, _ => some m
      | none, [] => choice
      | none, fs => choice.filter fs.contains

/-- Arts. 369a(2) and 369l(3): a trader established in a Member State has no choice. -/
theorem seat_decides (m : MemberState) (f d : List MemberState) (c : Option MemberState) :
    identificationState .union ⟨some m, f⟩ d c = some m
      ∧ identificationState .importScheme ⟨some m, f⟩ d c = some m := ⟨rfl, rfl⟩

/-- Arts. 369a(2) and 369l(3): a choice binds for the calendar year and the two following ones. -/
def choiceBindsUntil (year : Nat) : Date := ⟨year + 2, 12, 31⟩

/-- Arts. 358a(3), 369a(3), 369l(4): Member State of consumption: of the supply for services, of
    arrival for distance sales, the single State for domestic platform sales. -/
inductive OssFlow where
  | service (placeOfSupply : MemberState)
  | distanceSale (departure arrival : MemberState)
  | domesticPlatformSale (state : MemberState)
  | importedSale (arrival : MemberState)
  deriving DecidableEq, Repr

/-- Arts. 358a(3), 369a(3), 369l(4). -/
def OssFlow.consumption : OssFlow → MemberState
  | .service m | .domesticPlatformSale m | .importedSale m => m
  | .distanceSale _ a => a

/-- Art. 369l, first paragraph: consignments of at most EUR 150 (cents), excise goods excluded. -/
def importConsignment (intrinsicValue : Nat) (excise : Bool) : Bool :=
  decide (intrinsicValue ≤ 15000) && !excise

/-- Art. 369m(1): access to the import scheme: (a) established in the Community; (b) represented by an
    intermediary established there; (c) established in a listed third country with a mutual
    assistance agreement, for goods from that country. -/
def importAccess (t : Trader) (intermediaries : Nat) (thirdCountryListed goodsFromIt : Bool) : Bool :=
  !t.outside || intermediaries == 1 || (intermediaries == 0 && thirdCountryListed && goodsFromIt)

/-- Art. 369m(2): one intermediary at a time. -/
theorem two_intermediaries_refused : importAccess ⟨none, []⟩ 2 true true = false := rfl

/-- Art. 369n: event and chargeability when the payment has been accepted. -/
def importSaleTaxPoint (paymentAccepted : Date) : PlaceRules.TaxPoint :=
  PlaceRules.platformTaxPoint paymentAccepted

/-! ## Registration (Arts. 360 to 363, 369c to 369e, 369o to 369r) -/

/-- Arts. 360, 369c and 369o: events to declare electronically. -/
inductive RegistrationEvent where
  | commencement | cessation | conditionsLost
  /-- Arts. 361(2) and 369p(4): change of the information provided. -/
  | informationChanged
  deriving DecidableEq, Repr

/-- Arts. 361 and 369p: information to provide; the Union scheme relies on the ordinary identification
    (Art. 369d). -/
inductive Information where
  | name | postalAddress | electronicAddress | websites | taxNumber
  /-- Art. 361(1)(e): statement of not being established in the Community. -/
  | nonEstablishmentStatement
  /-- Art. 369p(3)(e): number of the intermediary. -/
  | intermediaryNumber
  deriving DecidableEq, Repr

/-- Who registers under the import scheme (Art. 369p(1) to (3)). -/
inductive ImportRegistrant where
  | trader | intermediary | representedTrader
  deriving DecidableEq, Repr

/-- Art. 361(1). -/
def nonUnionInformation : List Information :=
  [.name, .postalAddress, .electronicAddress, .websites, .taxNumber, .nonEstablishmentStatement]

/-- Art. 369p(1) to (3). -/
def ImportRegistrant.information : ImportRegistrant → List Information
  | .trader => [.name, .postalAddress, .electronicAddress, .websites, .taxNumber]
  | .intermediary => [.name, .postalAddress, .electronicAddress, .taxNumber]
  | .representedTrader =>
      [.name, .postalAddress, .electronicAddress, .websites, .taxNumber, .intermediaryNumber]

/-- Arts. 362, 369d and 369q: number used. -/
inductive Number where
  /-- Allocated for the scheme only (Arts. 362, 369q). -/
  | schemeOnly
  /-- Art. 369d: the number of the internal system. -/
  | ordinary
  deriving DecidableEq, Repr

/-- Arts. 362, 369d and 369q(4). -/
def Scheme.number : Scheme → Number
  | .union => .ordinary
  | _ => .schemeOnly

/-- Art. 369q(1) to (3): numbers of an intermediary: its own, plus one per trader represented. -/
def intermediaryNumbers (represented : Nat) : Nat := 1 + represented

/-- Arts. 363, 369e and 369r(1), (3): grounds for removal from the register. -/
inductive ExclusionGround where
  | notifiedCessation
  | presumedCessation
  | conditionsNotMet
  | persistentFailure
  /-- Art. 369r(3)(e): the intermediary no longer represents the trader. -/
  | representationEnded
  deriving DecidableEq, Repr

/-- Arts. 363, 369e, 369r: whether the ground exists in the scheme. -/
def ExclusionGround.appliesTo (g : ExclusionGround) (s : Scheme) (represented : Bool) : Bool :=
  match g with
  | .representationEnded => s == .importScheme && represented
  | _ => true

/-- Art. 369r(2): removal of an intermediary: idle for two consecutive calendar quarters, conditions
    lost, or persistent failure. -/
def intermediaryRemoved (idleQuarters : Nat) (conditionsMet persistentFailure : Bool) : Bool :=
  2 ≤ idleQuarters || !conditionsMet || persistentFailure

/-! ## Returns and payment (Arts. 364 to 367, 369f to 369i, 369s to 369v) -/

/-- Arts. 364, 369f and 369s: length of the tax period in months. -/
def Scheme.periodMonths : Scheme → Nat
  | .importScheme => 1
  | _ => 3

/-- First day after the tax period containing `d`. -/
def Scheme.nextPeriod (s : Scheme) (d : Date) : Date :=
  let first := (d.month - 1) / s.periodMonths * s.periodMonths + 1
  (Date.mk d.year first 1).addMonths s.periodMonths

/-- Arts. 364, 369f, 369s: the return (even nil) is due by the end of the month following the period;
    Arts. 367, 369i, 369v: payment at the latest at the same date. -/
def Scheme.returnDue (s : Scheme) (d : Date) : Date :=
  let n := s.nextPeriod d
  ⟨n.year, n.month, daysInMonth n.year n.month⟩

/-- Arts. 365, 369g(4), 369t(2): corrections in a later return within three years of the date on which
    the initial return was due. -/
def Scheme.correctionUntil (s : Scheme) (d : Date) : Date := (s.returnDue d).addMonths 36

/-- Arts. 365, 369g(1), 369t(1): a line of the return. -/
structure ReturnLine where
  consumption : MemberState
  /-- Art. 369g(2) and (3): State of departure of goods, or of the establishment supplying services,
      when other than the State of identification. -/
  from_ : Option MemberState := none
  /-- Rate in tenths of a percent. -/
  rate : Nat
  /-- Total value exclusive of VAT, in cents. -/
  value : Nat
  deriving Repr

/-- Arts. 365, 369g, 369t: VAT per line. -/
def ReturnLine.vat (l : ReturnLine) : Nat := l.value * l.rate / 1000

/-- Art. 358(4): a "VAT return" is a statement with the information necessary to establish the VAT due
    in each Member State: `dueIn` is the amount due in each, and the lines must give it. -/
def isVatReturn (lines : List ReturnLine) (dueIn : MemberState → Nat) : Bool :=
  MemberState.all.all fun m =>
    dueIn m == ((lines.filter (·.consumption == m)).map ReturnLine.vat).sum

/-- Arts. 365, 369g(1), 369t(1): VAT due to one State of consumption. -/
def dueTo (lines : List ReturnLine) (m : MemberState) : Nat :=
  ((lines.filter (·.consumption == m)).map ReturnLine.vat).sum

/-- Arts. 365, 369g(1), 369t(1): total VAT due, paid in one payment to the State of identification. -/
def totalDue (lines : List ReturnLine) : Nat := (lines.map ReturnLine.vat).sum

/-- Arts. 367 and 369i: what is owed to one State is part of the single payment. -/
theorem dueTo_le_total (l : List ReturnLine) (m : MemberState) : dueTo l m ≤ totalDue l := by
  unfold dueTo totalDue
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.filter_cons]
    split <;> simp only [List.map_cons, List.sum_cons] <;> omega

/-- Art. 369g(2), third subparagraph: number of the State of departure: compulsory for ordinary
    sellers, only if available for platforms under Art. 14a(2). -/
def departureNumberRequired (platform14a2 numberAvailable : Bool) : Bool :=
  !platform14a2 || numberAvailable

/-- Arts. 366, 369h, 369u: exchange rate day: the last day of the period, or the next day with an ECB
    publication. -/
def rateDay (s : Scheme) (d : Date) (publication : Date → Bool) : Option Date :=
  let last := Date.ofDays ((s.nextPeriod d).toDays - 1)
  ((List.range 15).map fun k => last.addDays k).find? publication

/-- Arts. 366(1), 367, 369h, 369i, 369u, 369v: currency of return and payment: the euro, or the
    national currency if the State of identification has not adopted the euro and requires it. -/
def nationalCurrencyMayBeRequired (euroArea : Bool) : Bool := !euroArea

/-- Art. 369s, third paragraph: no further VAT formality on importation when the import scheme is
    used. -/
def importFormalities (importSchemeUsed : Bool) (national : Nat) : Nat :=
  if importSchemeUsed then 0 else national

/-! ## Deduction, refund and records (Arts. 368, 369, 369j, 369k, 369w, 369x) -/

/-- How input VAT borne in the State of consumption is recovered. -/
inductive InputRecovery where
  /-- Ordinary return, when registered there for other activities. -/
  | ordinaryReturn
  /-- Directive 2008/9/EC. -/
  | refund2008_9
  /-- Directive 86/560/EEC, without its reciprocity and other options. -/
  | refund86_560
  deriving DecidableEq, Repr

/-- Arts. 368, 369j and 369w: never in the special scheme return. -/
def inputRecovery (t : Trader) (registeredThereForOther : Bool) : InputRecovery :=
  if registeredThereForOther then .ordinaryReturn
  else if t.outside then .refund86_560 else .refund2008_9

/-- Arts. 369, 369k and 369x: records available electronically and kept ten years from the end of the
    year of the transaction, by the trader or its intermediary. -/
def recordsUntil (transaction : Date) : Date := ⟨transaction.year + 10, 12, 31⟩

/-- Arts. 369(2), 369k(2), 369x(2): States that may ask for the records. -/
def mayRequestRecords (identification consumption asking : MemberState) : Bool :=
  asking == identification || asking == consumption

/-! ## Special arrangements for import VAT (Arts. 369y to 369zb) -/

/-- Art. 369y: consignments of at most EUR 150, without excise goods, outside the import scheme, the
    transport ending in the State of importation. -/
def specialArrangement (intrinsicValue : Nat) (excise importSchemeUsed endsInImportState : Bool) :
    Bool := importConsignment intrinsicValue excise && !importSchemeUsed && endsInImportState

/-- Art. 369z: the addressee owes the VAT, the person presenting the goods collects and pays it. -/
inductive ImportRole where
  | addressee | presenter
  deriving DecidableEq, Repr

/-- Art. 369z(1). -/
def ImportRole.owes : ImportRole → Bool
  | .addressee => true
  | .presenter => false

/-- Art. 369z(1)(b): amount the presenter transfers: what was collected, undelivered parcels giving no
    tax to pay. -/
def presenterPays (collected : List Nat) : Nat := collected.sum

/-- Art. 369za: the State may apply the standard rate to everything under this arrangement. -/
def arrangementRate (option369za : Bool) (standard applicable : Nat) : Nat :=
  if option369za then standard else applicable

/-- Art. 369zb(1) and (2): monthly declaration; payment by the deadline that applies to import duty,
    here the 16th day of the following month (deferred payment, Art. 111 of Reg. 952/2013). -/
def monthlyPaymentDue (month : Date) : Date :=
  let n := (Date.mk month.year month.month 1).addMonths 1
  ⟨n.year, n.month, 16⟩

/-- Art. 369zb(3): records for the period set by the State of importation. -/
def importRecordsUntil (transaction : Date) (nationalYears : Nat) : Date :=
  transaction.addMonths (12 * nationalYears)

/-! ## Exchange values (Art. 369zc) -/

/-- Art. 369zc(1): first working day of October fixes the rate for the next calendar year. -/
def yearlyRateDay (year : Nat) (isWorkingDay : Date → Bool) : Option Date :=
  ((List.range 10).map fun k => (Date.mk year 10 1).addDays k).find? isWorkingDay

/-- Art. 369zc(3): the State may keep the amount in force when the converted amount, before rounding,
    changes by less than 5 % or falls. -/
def mayKeepAmount (inForce converted : Nat) : Bool :=
  converted < inForce || (converted - inForce) * 100 < 5 * inForce

/-! ## Worked examples -/

example : identificationState .union ⟨none, []⟩ [.DE, .PL] (some .PL) = some .PL := by decide
example : identificationState .union ⟨none, []⟩ [.DE, .PL] (some .FR) = none := by decide
example : Scheme.union.returnDue ⟨2026, 11, 8⟩ = ⟨2027, 1, 31⟩ := by decide +kernel
example : Scheme.importScheme.returnDue ⟨2027, 1, 8⟩ = ⟨2027, 2, 28⟩ := by decide +kernel
example : Scheme.union.correctionUntil ⟨2026, 11, 8⟩ = ⟨2030, 1, 31⟩ := by decide +kernel
example : dueTo [⟨.DE, none, 190, 100000⟩, ⟨.ES, none, 210, 50000⟩, ⟨.DE, some .PL, 70, 20000⟩] .DE
    = 20400 := by decide
example : specialArrangement 15000 false false true = true := by decide
example : mayKeepAmount 10000 10499 = true ∧ mayKeepAmount 10000 10500 = false := by decide

end EuLaw.Tax.VAT.OneStopShop
