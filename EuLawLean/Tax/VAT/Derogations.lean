import EuLawLean.Tax.VAT.Basic

/-!
# VAT Directive 2006/112/EC, Titles XIII to XV: derogations, VAT Committee, accession, final rules

Arts. 370 to 414 of Directive 2006/112/EC (consolidated version 02006L0112-20250414), other than
Art. 413 (`Basic`). Transactions are designated by their point in Annex X.
-/

namespace EuLaw.Tax.VAT.Derogations

open EuLaw.Time EuLaw.Tax.VAT

/-! ## Historic derogations (Arts. 370 to 393) -/

/-- Member States of 1 January 1978. -/
def members1978 : List MemberState := [.BE, .DE, .DK, .FR, .IE, .IT, .LU, .NL]

/-- Art. 370: a transaction of Annex X, Part A may still be taxed if taxed on 1 January 1978. -/
def mayTax370 (m : MemberState) (taxedIn1978 : Bool) : Bool := members1978.contains m && taxedIn1978

/-- Art. 371: a transaction of Annex X, Part B may still be exempted if exempted on that date. -/
def mayExempt371 (m : MemberState) (exemptedIn1978 : Bool) : Bool :=
  members1978.contains m && exemptedIn1978

/-- Arts. 372 to 374: rules kept if applied on 1 January 1978: delayed deduction (Art. 179), Art. 28
    and Art. 79(c), exemption without deduction for travel agents (Art. 309). -/
inductive Kept1978 where
  | delayedDeduction372
  | undisclosedAgent373
  | disbursements373
  | travelAgents374
  deriving DecidableEq, Repr

/-- Arts. 372 to 374. -/
def Kept1978.allowed (_k : Kept1978) (m : MemberState) (appliedIn1978 : Bool) : Bool :=
  members1978.contains m && appliedIn1978

/-- How long a derogation of Arts. 375 to 390c lasts. -/
inductive Term where
  /-- Until the definitive arrangements (Art. 402). -/
  | untilDefinitive
  /-- For as long as a Member State of the earlier Community, at the given date, does the same. -/
  | whileOthersDo (membersOn : Date)
  /-- Until a fixed date. -/
  | untilDate (last : Date)
  deriving DecidableEq, Repr

/-- Arts. 375 to 390c: points of Annex X, Part B that a later Member State may still exempt, with the
    duration. Art. 378(2)(b) (Austria, passenger transport other than on Lake Constance, with
    deduction) is recorded as point 10. -/
def partBExemptions : MemberState → List (Nat × Term)
  | .EL => [2, 8, 9, 11, 12].map (·, .untilDefinitive)
  | .ES => [2, 11, 12].map (·, .untilDefinitive)
  | .PT => [2, 4, 7, 9, 10, 13].map (·, .untilDefinitive)
  | .AT => [5, 9, 10].map (·, .whileOthersDo ⟨1994, 12, 31⟩)
  | .FI => [2, 5, 9, 10].map (·, .whileOthersDo ⟨1994, 12, 31⟩)
  | .SE => [1, 2, 9, 10].map (·, .whileOthersDo ⟨1994, 12, 31⟩)
  | .CZ | .EE | .LT | .HU | .PL | .SI | .SK => [(10, .whileOthersDo ⟨2004, 4, 30⟩)]
  | .CY => [(9, .untilDate ⟨2007, 12, 31⟩), (10, .whileOthersDo ⟨2004, 4, 30⟩)]
  | .LV => [2, 10].map (·, .whileOthersDo ⟨2004, 4, 30⟩)
  | .MT => [8, 9].map (·, .whileOthersDo ⟨2004, 4, 30⟩)
  | .BG | .RO => [(10, .whileOthersDo ⟨2006, 12, 31⟩)]
  | .HR => [(9, .untilDate ⟨2014, 12, 31⟩), (10, .whileOthersDo ⟨2013, 6, 30⟩)]
  | _ => []

/-- Arts. 378(1) and 379(1): Austria and Finland may tax public broadcasting (Part A, point 2);
    Finland only while a Member State of 31 December 1994 does. -/
def mayTaxBroadcasting (m : MemberState) (anotherOf1994Taxes : Bool) : Bool :=
  m == .AT || (m == .FI && anotherOf1994Taxes)

/-- Whether a term still runs. -/
def Term.running (t : Term) (on : Date) (othersDo definitiveInForce : Bool) : Bool :=
  !definitiveInForce && match t with
    | .untilDefinitive => true
    | .whileOthersDo _ => othersDo
    | .untilDate l => decide (on ≤ l)

/-- Arts. 375 to 390c: whether the exemption is available. `appliedAtReference`: applied under the
    conditions of the reference date (1987 Greece, 1989 Portugal, 1993 Spain, accession for the
    others). -/
def mayExempt (m : MemberState) (point : Nat) (on : Date)
    (appliedAtReference othersDo definitiveInForce : Bool) : Bool :=
  appliedAtReference && (partBExemptions m).any fun (p, t) =>
    p == point && t.running on othersDo definitiveInForce

/-- Arts. 383(a) and 390c(a): the building land derogations of Cyprus and Croatia have expired. -/
theorem building_land_expired (o d : Bool) :
    mayExempt .CY 9 ⟨2026, 12, 22⟩ true o d = false ∧ mayExempt .HR 9 ⟨2026, 12, 22⟩ true o d = false := by
  cases o <;> cases d <;> decide

/-- Arts. 381 to 390c: every State that joined from 2004 except Malta may exempt international
    passenger transport while others do. -/
theorem passenger_transport_2004 :
    [MemberState.CZ, .EE, .CY, .LV, .LT, .HU, .PL, .SI, .SK, .BG, .RO, .HR].all
      (fun m => mayExempt m 10 ⟨2026, 12, 22⟩ true true false) = true
      ∧ mayExempt .MT 10 ⟨2026, 12, 22⟩ true true false = false := by decide

/-- Arts. 390a and 390b: Bulgaria and Romania have the same derogation, tied to the Member States of
    31 December 2006. -/
theorem bulgaria_romania :
    partBExemptions .BG = [(10, .whileOthersDo ⟨2006, 12, 31⟩)] ∧
    partBExemptions .RO = partBExemptions .BG := ⟨rfl, rfl⟩

/-- Art. 391: the States using these exemptions may grant an option for taxation. -/
def taxedByOption (exempt stateGrantsOption exercised : Bool) : Bool :=
  exempt && stateGrantsOption && exercised

/-- Art. 392: buildings and building land bought for resale without deductible VAT: the State may tax
    the margin only. -/
def buildingLandAmount (selling purchase : Nat) (vatWasDeductible option392 : Bool) : Nat :=
  if option392 && !vatWasDeductible then selling - purchase else selling

/-- Art. 393(2): definitive rule for passenger transport: taxed in the State of departure for the
    part of the journey within the Community. Kilometres inside and outside. -/
def definitivePassengerTransport (price kmInside kmOutside : Nat) : Nat :=
  price * kmInside / (kmInside + kmOutside)

/-- Art. 393(1): abolition of a derogation: by the Council under Art. 93 EC (now 113 TFEU), which
    requires unanimity, on a report from the Commission. -/
def derogationAbolished (commissionReport unanimity : Bool) : Bool := commissionReport && unanimity

/-! ## Authorised derogations and agreements (Arts. 394 to 396) -/

/-- Art. 394: measures applied on 1 January 1977 and notified before 1 January 1978. -/
def oldMeasureKept (applied1977 : Bool) (notified : Date) (negligibleRevenueEffect : Bool) : Bool :=
  applied1977 && decide (notified < (⟨1978, 1, 1⟩ : Date)) && negligibleRevenueEffect

/-- Arts. 395(1) and 396(1): a request. -/
inductive Request where
  /-- Art. 395: simplification, with its effect on revenue at final consumption. -/
  | simplification (negligibleRevenueEffect : Bool)
  /-- Art. 395: prevention of evasion or avoidance. -/
  | antiEvasion
  /-- Art. 396: agreement with a third country or international body. -/
  | internationalAgreement
  deriving DecidableEq, Repr

/-- Arts. 395(1), 396(1) and 397: the Council decides unanimously on a proposal. -/
def Request.authorised (r : Request) (proposal unanimity : Bool) : Bool :=
  proposal && unanimity && match r with
    | .simplification n => n
    | _ => true

/-- Arts. 395(2) to (4) and 396(2) to (4): deadlines of the Commission. -/
structure Procedure where
  received : Date
  /-- Date on which all the information is available. -/
  complete : Date
  deriving Repr

/-- Request for more information: two months from receipt. -/
def Procedure.askInformationBy (p : Procedure) : Date := p.received.addMonths 2

/-- Notification to the State and transmission to the others: one month from completeness. -/
def Procedure.notifyBy (p : Procedure) : Date := p.complete.addMonths 1

/-- Arts. 395(3), 396(3): proposal or objections: three months after the notification, but
    Arts. 395(4), 396(4): never later than eight months after receipt. -/
def Procedure.concludeBy (p : Procedure) (notified : Date) : Date :=
  let a := notified.addMonths 3
  let b := p.received.addMonths 8
  if a ≤ b then a else b

/-! ## Implementation, VAT Committee, conversion (Arts. 397 to 401) -/

/-- Art. 398(1), (2): composition of the VAT Committee. -/
structure Committee where
  memberStates : List MemberState
  commissionPresent : Bool
  chairedByCommission : Bool
  deriving Repr

/-- Art. 398(2): regular composition. -/
def Committee.regular (c : Committee) : Bool :=
  c.commissionPresent && c.chairedByCommission && MemberState.all.all c.memberStates.contains

/-- Art. 398(4): questions examined: compulsory consultations, or questions of the chair, of its own
    motion or at the request of a State. The Committee is advisory (Art. 398(1)). -/
def Committee.examines (consultationRequired raisedByChair : Bool) : Bool :=
  consultationRequired || raisedByChair

/-- Arts. 399 and 400: equivalents in national currency: at the euro rate of 1 January 1999, or of
    the accession for later Member States outside the euro, adjusted by at most 10 %. -/
def equivalentLawful (euro ratePerThousand national : Nat) : Bool :=
  let exact := euro * ratePerThousand
  exact * 90 ≤ national * 1000 * 100 && national * 1000 * 100 ≤ exact * 110

/-- Art. 399: date of the rate. -/
def rateDate (accession : Option Date) : Date :=
  match accession with
  | some a => if (⟨1999, 1, 1⟩ : Date) < a then a else ⟨1999, 1, 1⟩
  | none => ⟨1999, 1, 1⟩

/-- Art. 401: characteristics of a national tax. A tax is a turnover tax when it has the essential
    features of VAT: general, proportional to the price, charged at each stage, with deduction (Court
    of Justice, C-475/03, Banca popolare di Cremona). -/
structure NationalTax where
  general : Bool
  proportional : Bool
  eachStage : Bool
  deduction : Bool
  frontierFormalities : Bool
  deriving Repr

/-- Art. 401: other taxes are allowed, without frontier formalities. -/
def NationalTax.allowed (t : NationalTax) : Bool :=
  !(t.general && t.proportional && t.eachStage && t.deduction) && !t.frontierFormalities

/-- Art. 401: a tax without deduction mechanism is not a turnover tax. -/
theorem no_deduction_allowed (g p e : Bool) : (⟨g, p, e, false, false⟩ : NationalTax).allowed = true := by
  cases g <;> cases p <;> cases e <;> rfl

/-! ## Transitional arrangements and accession (Arts. 402 to 410) -/

/-- Art. 402: taxation of trade between Member States: at destination for now, in principle in the
    State of origin under definitive arrangements adopted by the Council. -/
def tradeTaxedIn (definitiveInForce : Bool) (origin destination : MemberState) : MemberState :=
  if definitiveInForce then origin else destination

/-- Arts. 405 to 407: goods under an arrangement at the time of an accession. -/
structure GoodsAtAccession where
  accession : Date
  /-- Placed under temporary importation, an Art. 156 arrangement or customs transit. -/
  placed : Date
  /-- Day on which the goods left the arrangement, if any. -/
  left : Option Date
  deriving Repr

/-- Arts. 406 and 407: the former provisions continue to apply until the goods leave the
    arrangement, if they were placed before and had not left before accession. -/
def GoodsAtAccession.oldRulesApply (g : GoodsAtAccession) (on : Date) : Bool :=
  decide (g.placed < g.accession) && match g.left with
    | some l => decide (g.accession ≤ l) && decide (on ≤ l)
    | none => true

/-- Art. 408: events treated as importation although the goods were in free circulation. -/
inductive AccessionEvent where
  /-- (1)(a) and (b): removal, even irregular, from temporary importation or an Art. 156
      arrangement. `meansOfTransport` matters for Art. 410. -/
  | removal (meansOfTransport : Bool)
  /-- (1)(c) and (d): end of transit, or irregularity in transit, for a supply made before. -/
  | transitEnded
  /-- (2): use after accession of goods supplied before with an export exemption and never imported. -/
  | useOfExemptGoods (exemptedAsExport neverImported : Bool)
  deriving DecidableEq, Repr

/-- Art. 408. -/
def AccessionEvent.isImportation : AccessionEvent → Bool
  | .removal _ | .transitEnded => true
  | .useOfExemptGoods e n => e && n

/-- Art. 409: place of that importation: where the goods leave the arrangement. -/
def accessionImportPlace (leaves : MemberState) : MemberState := leaves

/-- Art. 410: circumstances that end the importation without a chargeable event. -/
structure NoCharge where
  /-- (1)(a) sent outside the enlarged Community. -/
  leavesEnlargedCommunity : Bool := false
  /-- (1)(b) returned to the State and person of exportation. -/
  returnedToExporter : Bool := false
  /-- (1)(c) means of transport bought or imported before accession under the general tax conditions
      of a Member State. -/
  taxedBefore : Bool := false
  /-- (2)(a) years between first entry into service and accession. -/
  yearsInService : Nat := 0
  /-- (2)(b) -/
  insignificantTax : Bool := false
  deriving Repr

/-- Art. 410(1) and (2). -/
def NoCharge.applies (n : NoCharge) (e : AccessionEvent) : Bool :=
  n.leavesEnlargedCommunity || match e with
    | .removal false => n.returnedToExporter
    | .removal true => n.taxedBefore || decide (8 < n.yearsInService) || n.insignificantTax
    | _ => false

/-- Art. 410(2)(a): a car more than eight years old at accession is not taxed. -/
theorem old_car_not_taxed (n : NoCharge) (h : 8 < n.yearsInService) :
    n.applies (.removal true) = true := by simp [NoCharge.applies, h]

/-! ## New legislation, repeal, transposition (Arts. 410a to 414) -/

/-- Art. 410a: Arts. 30a, 30b and 73a apply to vouchers issued after 31 December 2018. -/
def voucherRulesApply (issued : Date) : Bool := decide ((⟨2018, 12, 31⟩ : Date) < issued)

/-- Art. 410b: assessment report on vouchers. -/
def voucherReportDue : Date := ⟨2022, 12, 31⟩

/-- Art. 411: repealed Directives; references to them are read as references to this one. -/
def readReference (directive : String) : String :=
  if directive == "67/227/EEC" || directive == "77/388/EEC" then "2006/112/EC" else directive

/-- Art. 412(1): provisions to transpose, with effect from 1 January 2008: those that changed on
    recasting. The others were already binding under the repealed Directives. -/
def newOnRecast : List String := ["2(3)", "44", "59(1)", "399", "Annex III, point (18)"]

/-- Art. 412(1): date of effect of the transposition. -/
def transpositionDate : Date := ⟨2008, 1, 1⟩

/-- Arts. 412(1), (2): duties of a State: provisions in force, communicated with a correlation table
    and a reference to the Directive. -/
def transposed (inForceSince : Date) (communicated reference : Bool) : Bool :=
  decide (inForceSince ≤ transpositionDate) && communicated && reference

/-- Art. 414: addressees: the Member States, hence no direct obligation for private persons. -/
def addressee (isMemberState : Bool) : Bool := isMemberState

/-! ## Worked examples -/

example : mayExempt .AT 9 ⟨2026, 12, 22⟩ true true false = true := by decide
example : mayExempt .FR 9 ⟨2026, 12, 22⟩ true true false = false := by decide
example : buildingLandAmount 200000 150000 false true = 50000 := by decide
example : (⟨⟨2026, 1, 15⟩, ⟨2026, 5, 20⟩⟩ : Procedure).concludeBy ⟨2026, 6, 20⟩ = ⟨2026, 9, 15⟩ := by
  decide +kernel
example : equivalentLawful 10000 4000 43000 = true := by decide
example : equivalentLawful 10000 4000 44001 = false := by decide
example : tradeTaxedIn false .FR .DE = .DE := rfl
example : readReference "77/388/EEC" = "2006/112/EC" := by decide

end EuLaw.Tax.VAT.Derogations
