import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage
import EuLawLean.InternalMarket.ATEX

/-!
# Directive 2014/28/EU: explosives for civil uses (recast)

Directive 2014/28/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to the making available on the market and
supervision of explosives for civil uses (recast), OJ L 96, 29.3.2014, p. 1,
ELI <http://data.europa.eu/eli/dir/2014/28/oj>, CELEX 32014L0028.

## Version used

The original text 32014L0028, read on EUR-Lex on 24 December 2026. The EUR-Lex page states
"In force" and lists a single consolidated version, 02014L0028-20140329, which is the original
text; no amending act is recorded, so the original text is the text in force. Pending proposals
were not checked; none is modelled.

## Modelled

* Dates: publication, entry into force on the twentieth day (Art. 54), transposition and
  application (Art. 52), repeal of Directives 93/15/EEC and 2004/57/EC (Art. 53), and the
  five-year delegation from 18 April 2014 (Art. 47(2)).
* Scope (Art. 1) with the exclusions of the armed forces and police, pyrotechnic articles and
  ammunition, which stays subject to Arts. 12 to 14; the UN numbers of Annex I; definitions of
  transfer (Art. 2(6)) and economic operator (Art. 2(13)).
* Free movement and making available (Arts. 3, 4, 41 second paragraph).
* Economic operators (Arts. 5 to 10), reusing `LowVoltage` for roles, retention, the
  authorised representative's mandate, requalification as manufacturer and corrective actions;
  the checks of importers and distributors; identification of suppliers and customers (Art. 10)
  for explosives outside the traceability system.
* Security provisions (Chapter 3): transfers of explosives with the per-transfer and fixed-period
  approvals, transit approvals, the accompanying document and the information of Art. 11(5)
  (Art. 11); transfers of ammunition with the individual licence and the three-year dealer
  authorisation (Art. 12); security derogations (Art. 13); the traceability system, its
  exemptions and its ten-year data retention (Art. 15); licences (Arts. 16, 17); seizure
  (Art. 18).
* Conformity (Arts. 19 to 23): presumption, the five procedures of Art. 20, the EU declaration
  (Art. 21, Annex IV), CE marking with the notified body number and the accompanying-document
  rule of Art. 23(5), reusing `Accreditation.CEAffixing`.
* The objection period for notified bodies (Art. 32(5)), reused from `ATEX`.
* Market surveillance: national procedure (Art. 42), the three-month period of Art. 42(7)
  reused from `LowVoltage`, the Union safeguard outcome (Art. 43), formal non-compliance
  (Art. 45).
* Essential safety requirements (Annex II): the thirteen points of part II.1 and the four groups
  of point II.3.
* Penalties (Art. 50) and transitional provisions (Art. 51).

## Checked figures and rules

* Art. 54: published 29 March 2014, in force on the twentieth day following, 18 April 2014.
* Art. 52(1): transposition by 19 April 2016, application from 20 April 2016. Art. 54 second
  paragraph: the directly applicable provisions also apply from 20 April 2016. Art. 53: repeal
  with effect from 20 April 2016. Art. 51(1): explosives placed on the market before
  20 April 2016 under Directive 93/15/EEC.
* Arts. 5(3), 6(2)(a), 7(7), 10 second paragraph, 15(3), Annex III: 10 years.
* Art. 11(5)(a) to (g): seven items of information. Art. 12(2)(a) to (f): six particulars, of
  which (e) and (f) need not be supplied between dealers. Art. 12(3): dealer authorisation valid
  for three years.
* Art. 20: B + C2, B + D, B + E, B + F, or G (Module A and Module H are not available).
* Art. 32(5): two weeks with an accreditation certificate, two months without.
* Art. 42(7): three months.
* Art. 45(1)(a) to (h): eight findings.
* Art. 47(2): five years from 18 April 2014, report nine months before the end, opposition three
  months before the end. Art. 47(5): two months, extendable by two months.
* Annex II part II.1: points (a) to (m); point II.3: groups 3.1 (three requirements), 3.2
  (three), 3.3 (six), 3.4 (three).

## Assumptions

* Art. 2(6) defines a transfer as any physical movement within the Union except within one and
  the same site. The model applies Art. 11 to every such movement, including one between two
  sites in the same Member State; departure and transit Member States matter only when they
  differ from the consignee's.
* Art. 11(5), (6): whether a Member State requires special supervision is an input. With special
  supervision, approval is per transfer, after the information of Art. 11(5) is supplied; without
  it, the approval is for a fixed period and must cover the day of the transfer. A fixed-period
  approval relied on in a Member State that requires special supervision is not valid.
* Art. 11(2), (5) third subparagraph: every transit Member State must have been notified and
  have approved the transfer before it takes place.
* Art. 12(3), (4): the dealer authorisation can only be used for ammunition on the list of the
  Member State of destination (the list of ammunition whose transfer "may be authorised without
  its prior consent" is communicated to exactly those dealers). The authorisation is valid up to
  and including the same calendar date three years after grant (no working-day extension, since
  it is a validity period and not a time limit for an act).
* Art. 15(3): when the explosive has been used or disposed of, the ten years run from use or
  disposal, otherwise from the transaction; the end of trading by the operator does not shorten
  the period.
* Arts. 7(2), 8(2): the requirements of Art. 5(5) are checked as one fact (unique
  identification, or for explosives outside the system the identification number and the
  manufacturer's contact details).
* Art. 20, Annex III: every procedure involves a notified body in the production control phase
  (C2, D, E, F, G), so the CE marking is always followed by its number (Art. 23(3)).
* Art. 32(5) and Art. 42(7): periods counted under Regulation 1182/71, as in `ATEX` and
  `LowVoltage`.

Not modelled: the qualitative content of the essential safety requirements of Annex II, the
internal steps of the modules of Annex III, the requirements on notifying authorities and
notified bodies (Arts. 24 to 31, 33 to 40) other than Art. 32(5), the information exchange
networks and confidentiality (Art. 14), compliant explosives presenting a risk beyond the steps
of `ATEX.nationalSteps` (Art. 44), the committee (Arts. 46, 48, 49) other than the delegation
periods, and Arts. 52(2), 55. Art. 41 first paragraph refers to Arts. 16 to 29 of Regulation (EC)
No 765/2008, deleted by Regulation (EU) 2019/1020 with effect from 16 July 2021
(`Accreditation.marketSurveillanceDeleted`); the reference is not modelled.
-/

namespace EuLaw.InternalMarket.CivilExplosives

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 47, 51 to 54) -/

/-- Art. 54: publication in OJ L 96 of 29 March 2014, p. 1. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 54, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 54: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 52(1), first subparagraph: transposition by 19 April 2016. -/
def transpositionDeadline : Date := ⟨2016, 4, 19⟩

/-- Art. 52(1), second subparagraph, and Art. 54, second paragraph: application from
    20 April 2016. -/
def applicationDate : Date := ⟨2016, 4, 20⟩

/-- Art. 53: Directives 93/15/EEC and 2004/57/EC are repealed with effect from 20 April 2016. -/
def repealDate : Date := ⟨2016, 4, 20⟩

/-- Arts. 52 to 54: entry into force, transposition and application are in order, application
    is the day after the transposition deadline, and the old Directives lapse that day. -/
theorem dates_in_order :
    published < inForce ∧ inForce < transpositionDeadline ∧
    transpositionDeadline.addDays 1 = applicationDate ∧ repealDate = applicationDate := by
  decide

/-- Art. 47(2): the delegation runs for five years from 18 April 2014, the date of entry into
    force. -/
def delegationStart : Date := ⟨2014, 4, 18⟩

/-- Art. 47(2): the delegation starts on the day of entry into force. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 47(2): end of the `k`-th five-year period (`k = 0` for the first), tacitly extended
    for periods of identical duration. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 47(2): the Commission reports not later than nine months before the end of the period
    (stated for the first period). -/
def delegationReportDeadline : Date := (delegationStart.addMonths 51)

/-- Art. 47(2): Parliament or Council oppose an extension not later than three months before
    the end of each period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 47(2): the first period ends on 18 April 2019, the report is due by 18 July 2018 and
    opposition by 18 January 2019. -/
theorem delegation_first_period :
    delegationPeriodEnd 0 = ⟨2019, 4, 18⟩ ∧ delegationReportDeadline = ⟨2018, 7, 18⟩ ∧
    oppositionDeadline 0 = ⟨2019, 1, 18⟩ := by decide

/-- Art. 47(2): the period running on 24 December 2026 is the third (ending 18 April 2029). -/
theorem delegation_third_period : delegationPeriodEnd 2 = ⟨2029, 4, 18⟩ := by decide

/-- Art. 47(5): the objection period of Parliament and Council on a delegated act, two months,
    extended by two months at their initiative. -/
def delegatedObjectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(1), (2), Art. 2(1), (2): what the product is. -/
inductive Kind where
  /-- Art. 2(1): a material or article in Class 1 of the UN recommendations on the transport of
      dangerous goods. -/
  | explosive
  /-- Art. 1(2)(b): a pyrotechnic article within Directive 2013/29/EU. -/
  | pyrotechnicArticle
  /-- Art. 2(2): projectiles and blank ammunition for portable firearms, other guns and
      artillery. -/
  | ammunition
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 2(1): the facts that decide the scope. -/
structure Product where
  /-- Art. 1(2)(a), (b), (c): the kind of product. -/
  kind : Kind := .explosive
  /-- Art. 2(1): falls within Class 1 of the UN recommendations. -/
  unClass1 : Bool := true
  /-- Art. 1(2)(a): intended for use, under national law, by the armed forces or the police. -/
  armedForcesOrPolice : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1), (2): the Directive as a whole applies (an explosive for civil uses). -/
def Product.inScope (p : Product) : Bool :=
  p.unClass1 && p.kind == .explosive && !p.armedForcesOrPolice

/-- Art. 1(2)(c): ammunition is excluded save as provided for in Arts. 12, 13 and 14; only
    those Articles apply to it. -/
def Product.articleApplies (p : Product) (art : Nat) : Bool :=
  if p.armedForcesOrPolice then false
  else match p.kind with
    | .explosive => p.unClass1
    | .pyrotechnicArticle => false
    | .ammunition => art == 12 || art == 13 || art == 14

/-- Art. 1(2)(a): explosives and ammunition for the armed forces or police are wholly outside. -/
theorem military_outside (p : Product) (art : Nat) (h : p.armedForcesOrPolice = true) :
    p.articleApplies art = false := by
  simp [Product.articleApplies, h]

/-- Art. 1(2)(c): for civil ammunition, Art. 11 (transfers of explosives) does not apply but
    Art. 12 (transfers of ammunition) does. -/
theorem ammunition_only_12_to_14 :
    ({ kind := .ammunition } : Product).articleApplies 11 = false ∧
    ({ kind := .ammunition } : Product).articleApplies 12 = true ∧
    ({ kind := .ammunition } : Product).articleApplies 15 = false := by decide

/-- Art. 1(2)(b): pyrotechnic articles under Directive 2013/29/EU are wholly outside. -/
theorem pyrotechnic_outside (art : Nat) :
    ({ kind := .pyrotechnicArticle } : Product).articleApplies art = false := by
  simp [Product.articleApplies]

/-- Annex I: the UN numbers of the articles considered pyrotechnic or ammunition in the UN
    recommendations (compatibility groups G and S), a non-exhaustive guide (Art. 1(2) second
    subparagraph). -/
def annexI : List Nat :=
  [9, 10, 15, 16, 18, 19, 39, 49, 50, 54, 66, 92, 93, 101, 103, 171, 191, 192, 194, 195, 196,
   197, 212, 254, 297, 299, 300, 301, 303, 306, 312, 313, 318, 319, 320, 333, 334, 335, 336,
   362, 363, 372, 373, 403, 418, 419, 420, 421, 424, 425, 428, 429, 430, 431, 434, 435, 452,
   487, 488, 492, 493, 503, 110, 193, 337, 345, 376, 404, 405, 432]

/-- Annex I: the list has 70 entries, without duplicates. -/
theorem annexI_length : annexI.length = 70 ∧ annexI.eraseDups.length = 70 := by decide

/-- Annex I: fireworks (UN 0333 to 0337) and airbag inflators (UN 0503) are listed. -/
theorem fireworks_listed : [333, 334, 335, 336, 337, 503].all annexI.contains = true := by
  decide

/-- Art. 2(6): a transfer is any physical movement within the Union except within one and the
    same site. -/
def isTransfer (withinUnion sameSite : Bool) : Bool := withinUnion && !sameSite

/-- Art. 2(13), Art. 16: the activities that make a person an economic operator. -/
inductive Activity where
  | manufacture | storage | use | transfer | import | export | trade
  deriving DecidableEq, Repr

/-- Art. 2(13): economic operators are the four supply chain roles and anyone engaged in the
    storage, use, transfer, import, export or trade of explosives (wider than Art. 2(7) of
    Regulation 765/2008). -/
def isEconomicOperator (r : Role) (acts : List Activity) : Bool :=
  r.isEconomicOperator || acts.any (· != .manufacture)

/-- Art. 2(13): a quarry operator that only uses explosives is an economic operator, although
    it has none of the supply chain roles. -/
theorem quarry_user_is_operator : isEconomicOperator .other [.use] = true := rfl

/-! ## Free movement and making available (Arts. 3, 4, 41) -/

/-- Arts. 3 and 4: an explosive may be made available if and only if it complies; Member States
    may not hinder a compliant explosive. -/
def mayBeMadeAvailable (complies : Bool) : Bool := complies

/-- Art. 41, second paragraph: an explosive may be placed on the market only if, properly stored
    and used for its intended purpose, it does not endanger the health or safety of persons. -/
def mayBePlaced (complies endangersWhenProperlyUsed : Bool) : Bool :=
  complies && !endangersWhenProperlyUsed

/-! ## Economic operators (Arts. 5 to 10) -/

/-- Art. 9: an importer or distributor placing an explosive on the market under its own name or
    trade mark, or modifying it so that compliance may be affected, is a manufacturer (reused
    from `LowVoltage.effectiveRole`). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 9: a distributor relabelling detonators under its own brand bears Art. 5. -/
theorem relabelling_distributor : effectiveRole .distributor true false = .manufacturer := rfl

/-- Arts. 5(3), 6(2)(a), 7(7): end of the 10-year retention period after placing on the market
    (reused from `LowVoltage.retentionEnd`, 120 months). -/
def retentionEnd (placed : Date) : Date := LowVoltage.retentionEnd placed

/-- Arts. 5(3), 6(2)(a), 7(7): the documents kept for the market surveillance authorities, with
    the same split between manufacturer, authorised representative and importer as in
    `LowVoltage.keeps`. -/
def mustKeep (r : Role) (doc : LowVoltage.Document) (placed today : Date) : Bool :=
  LowVoltage.mustKeep r doc placed today

/-- Art. 5(3): the retention period is 120 months. -/
theorem retentionEnd_eq (placed : Date) : retentionEnd placed = placed.addMonths 120 := rfl

/-- Art. 6(1), (2): a mandate is valid if written, covers at least the tasks of Art. 6(2)(a) to
    (c) and excludes Art. 5(1) and drawing up the technical documentation (reused from
    `LowVoltage.mandateValid`). -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 6(1): a mandate covering the design and manufacture is invalid. -/
theorem mandate_no_design (w : Bool) (ts : List LowVoltage.ManufacturerTask) :
    mandateValid w (.designAndManufacture :: ts) = false := by
  simp [mandateValid, LowVoltage.mandateValid, LowVoltage.delegable]

/-- Art. 5(5): how the manufacturer identifies the explosive. -/
structure Identification where
  /-- Art. 5(5), first sentence, Art. 15: the explosive falls under the traceability system. -/
  inSystem : Bool := true
  /-- Art. 5(5), first sentence: it bears a unique identification under Art. 15. -/
  uniqueIdentification : Bool := true
  /-- Art. 5(5)(a): type, batch or serial number or other identifying element (on the
      explosive, or on its packaging or accompanying document where size, shape or design do
      not allow it). -/
  batchNumber : Bool := false
  /-- Art. 5(5)(b): name, trade name or mark and single postal contact address of the
      manufacturer. -/
  manufacturerContact : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(5): the identification duty is met. -/
def Identification.ok (i : Identification) : Bool :=
  if i.inSystem then i.uniqueIdentification else i.batchNumber && i.manufacturerContact

/-- Art. 5(5): an explosive in the system needs the unique identification; a batch number is not
    enough. -/
theorem batch_not_enough_in_system :
    ({ uniqueIdentification := false, batchNumber := true, manufacturerContact := true } :
      Identification).ok = false := rfl

/-- Art. 7(2) to (4): what an importer checks before placing an explosive on the market. -/
structure ImporterChecks where
  /-- Art. 7(2): the conformity assessment procedure of Art. 20 was carried out. -/
  conformityAssessment : Bool := true
  /-- Art. 7(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 7(2): the explosive bears the CE marking. -/
  ceMarking : Bool := true
  /-- Art. 7(2): accompanied by the required documents. -/
  documents : Bool := true
  /-- Art. 7(2) with Art. 5(5): the manufacturer met the identification duty. -/
  identification : Bool := true
  /-- Art. 7(3): the importer's own name and postal address are indicated. -/
  importerContact : Bool := true
  /-- Art. 7(4): instructions and safety information in a language easily understood. -/
  instructions : Bool := true
  /-- Art. 7(2), second subparagraph: reason to believe it does not conform to Annex II. -/
  believesNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1) to (4): the importer may place the explosive on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.documents &&
    c.identification && c.importerContact && c.instructions && !c.believesNonConforming

/-- Art. 8(2): what a distributor checks before making an explosive available. -/
structure DistributorChecks where
  /-- Art. 8(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 8(2): required documents. -/
  documents : Bool := true
  /-- Art. 8(2): instructions and safety information in a language easily understood by
      end-users in the Member State where it is made available. -/
  instructions : Bool := true
  /-- Art. 8(2) with Art. 5(5): the manufacturer's identification duty. -/
  identification : Bool := true
  /-- Art. 8(2) with Art. 7(3): the importer's contact details. -/
  importerContact : Bool := true
  /-- Art. 8(2), second subparagraph: reason to believe it does not conform to Annex II. -/
  believesNonConforming : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(2): the distributor may make the explosive available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.ceMarking && c.documents && c.instructions && c.identification && c.importerContact &&
    !c.believesNonConforming

/-- Art. 8(2) counterexample: the distributor does not check the technical documentation or
    the conformity assessment, which the importer must (Art. 7(2)). -/
theorem distributor_checks_less :
    ({ technicalDocumentation := false } : ImporterChecks).mayPlace = false ∧
    ({} : DistributorChecks).mayMakeAvailable = true := by decide

/-- Arts. 5(7), 7(2), 7(6), 8(2), 8(4): the actions on suspected non-conformity are those of
    the New Legislative Framework, reused from `LowVoltage.actionsBefore`. -/
def actionsBefore (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsBefore r presentsRisk

/-- Arts. 5(7), 7(6), 8(4): actions after placing or making available, reused from
    `LowVoltage.actionsAfter`. -/
def actionsAfter (r : Role) (presentsRisk : Bool) : List LowVoltage.Action :=
  LowVoltage.actionsAfter r presentsRisk

/-- Art. 8(4): the distributor makes sure that the corrective measures are taken. -/
theorem distributor_ensures (risk : Bool) :
    LowVoltage.Action.ensureCorrectiveMeasures ∈ actionsAfter .distributor risk :=
  (LowVoltage.distributor_ensures risk).2

/-- Art. 10, second paragraph: end of the 10-year period to identify the supplier (from being
    supplied) or the customer (from supplying). -/
def identificationEnd (event : Date) : Date := LowVoltage.identificationEnd event

/-- Art. 10: the duty to identify suppliers and customers applies only to explosives outside the
    traceability system of Art. 15, and for 10 years. -/
def mustIdentify (inSystem : Bool) (event today : Date) : Bool :=
  !inSystem && decide (today ≤ identificationEnd event)

/-- Art. 10: an explosive in the Art. 15 system is traced by the system, not by Art. 10. -/
theorem system_replaces_art10 (e t : Date) : mustIdentify true e t = false := rfl

/-! ## Transfers of explosives (Art. 11) -/

/-- Art. 11(5)(a) to (g): the information provided by the consignee before a specially
    supervised transfer. -/
structure TransferInfo where
  /-- Art. 11(5)(a): names and addresses of the economic operators, detailed enough to contact
      them and confirm their entitlement. -/
  operators : Bool := true
  /-- Art. 11(5)(b): number and quantity of the explosives. -/
  quantity : Bool := true
  /-- Art. 11(5)(c): full description, means of identification and UN number. -/
  description : Bool := true
  /-- Art. 11(5)(d): where they are to be placed on the market, compliance with the conditions
      for placing on the market. -/
  placingConditions : Bool := true
  /-- Art. 11(5)(e): means of transfer and itinerary. -/
  meansAndItinerary : Bool := true
  /-- Art. 11(5)(f): expected dates of departure and arrival. -/
  dates : Bool := true
  /-- Art. 11(5)(g): where necessary, the precise points of entry to and exit from Member
      States. -/
  entryExitPoints : Bool := true
  deriving DecidableEq, Repr

/-- Art. 11(5): the information is complete; points (d) and (g) only where they apply. -/
def TransferInfo.complete (i : TransferInfo) (toBePlaced entryExitNecessary : Bool) : Bool :=
  i.operators && i.quantity && i.description && (!toBePlaced || i.placingConditions) &&
    i.meansAndItinerary && i.dates && (!entryExitNecessary || i.entryExitPoints)

/-- Art. 11(4) to (6): the approval granted by the competent authority of the consignee's
    Member State. -/
inductive Approval where
  /-- Art. 11(2), (4), (5): approval of a single transfer. With `infoSupplied` the information
      of Art. 11(5) was provided; `securitySatisfied` records the authority's finding that the
      special security requirements are satisfied. -/
  | perTransfer (infoSupplied securitySatisfied : Bool)
  /-- Art. 11(6): approval for a fixed period, from `start` to `finish` inclusive, which may be
      suspended or withdrawn at any time on reasoned justification. -/
  | fixedPeriod (start finish : Date) (suspendedOrWithdrawn : Bool)
  deriving DecidableEq, Repr

/-- Art. 11: the facts of a movement of explosives. -/
structure Transfer where
  /-- Art. 2(6): the movement takes place within the Union. -/
  withinUnion : Bool := true
  /-- Art. 2(6): the movement stays within one and the same site. -/
  sameSite : Bool := false
  /-- Art. 11(2): the Member State of the consignee. -/
  consigneeState : MemberState
  /-- Art. 11(2), (5): the Member States crossed in transit. -/
  transit : List MemberState := []
  /-- Art. 11(2): the consignee is legally authorised to acquire explosives. -/
  consigneeAuthorised : Bool := true
  /-- Art. 11(2), Art. 16: the consignee holds the necessary licences or authorisations. -/
  consigneeLicensed : Bool := true
  /-- Art. 11(5), (6): the consignee's Member State requires special supervision. -/
  specialSupervision : Bool := true
  /-- Art. 11(2), (4) to (6): the approval held by the consignee, if any. -/
  approval : Option Approval := none
  /-- Art. 11(2): the transit Member States notified by the operator responsible. -/
  transitNotified : List MemberState := []
  /-- Art. 11(2), (5) third subparagraph: the transit Member States that gave prior approval. -/
  transitApproved : List MemberState := []
  /-- Art. 11(4), (6): the approval document accompanies the explosives to their destination. -/
  documentAccompanies : Bool := true
  /-- Art. 11(4): day of the transfer. -/
  day : Date
  deriving DecidableEq, Repr

/-- Art. 11(4) to (6): the approval covers the transfer. A per-transfer approval under special
    supervision requires the information and a positive security finding; a fixed-period
    approval is only available where special supervision is not required and covers the day. -/
def approvalValid (special : Bool) (day : Date) : Approval → Bool
  | .perTransfer info sec => !special || (info && sec)
  | .fixedPeriod s f susp => !special && !susp && decide (s ≤ day) && decide (day ≤ f)

/-- Art. 11(8), with (2), (4) to (6): the movement may take place. A movement within one site is
    not a transfer (Art. 2(6)). -/
def Transfer.lawful (t : Transfer) : Bool :=
  !isTransfer t.withinUnion t.sameSite ||
    (t.consigneeAuthorised && t.consigneeLicensed &&
      t.approval.any (approvalValid t.specialSupervision t.day) && t.documentAccompanies &&
      t.transit.all t.transitNotified.contains && t.transit.all t.transitApproved.contains)

/-- Art. 11(8): no transfer without an approval obtained by the consignee. -/
theorem no_transfer_without_approval (t : Transfer) (ht : isTransfer t.withinUnion t.sameSite)
    (h : t.approval = none) : t.lawful = false := by
  simp [Transfer.lawful, ht, h]

/-- Art. 11(2): no transfer to a consignee lacking the licences, whatever approval it shows. -/
theorem no_transfer_to_unlicensed (t : Transfer) (ht : isTransfer t.withinUnion t.sameSite)
    (h : t.consigneeLicensed = false) : t.lawful = false := by
  simp [Transfer.lawful, ht, h]

/-- Art. 2(6): a movement within one and the same site needs no approval. -/
theorem same_site_free (t : Transfer) (h : t.sameSite = true) : t.lawful = true := by
  simp [Transfer.lawful, isTransfer, h]

/-- Art. 11(6): a fixed-period approval never covers a day after its end. -/
theorem fixedPeriod_lapses (sp : Bool) (s f d : Date) (susp : Bool) (h : f < d) :
    approvalValid sp d (.fixedPeriod s f susp) = false := by
  have : ¬ d ≤ f := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [approvalValid, this]

/-- Art. 11(5), (6): a fixed-period approval is not available where special supervision is
    required. -/
theorem fixedPeriod_needs_no_supervision (d s f : Date) (susp : Bool) :
    approvalValid true d (.fixedPeriod s f susp) = false := by
  simp [approvalValid]

/-- Art. 11(2), (5): a transit Member State that has not approved blocks the transfer. -/
theorem transit_needs_approval (t : Transfer) (ht : isTransfer t.withinUnion t.sameSite)
    (m : MemberState) (hm : m ∈ t.transit) (h : m ∉ t.transitApproved) : t.lawful = false := by
  have : t.transit.all t.transitApproved.contains = false := by
    rw [List.all_eq_false]
    exact ⟨m, hm, by simpa using h⟩
  simp [Transfer.lawful, ht, this]

/-- Art. 11(4) to (6): who must produce or keep the approval document. -/
inductive DocumentHolder where
  /-- Art. 11(4): it accompanies the explosives until their destination. -/
  | withExplosives
  /-- Art. 11(4): the consignee retains a copy. -/
  | consigneeCopy
  deriving DecidableEq, Repr

/-- Art. 11(4), (6): the document always accompanies the explosives and the consignee keeps a
    copy; under Art. 11(6) it refers solely to the fixed-period approval. -/
def documentHolders : List DocumentHolder := [.withExplosives, .consigneeCopy]

/-- Art. 11(6): the document of a fixed-period approval refers only to that approval, not to
    the details of Art. 11(5). -/
def documentRefersToDetails : Approval → Bool
  | .perTransfer _ _ => true
  | .fixedPeriod _ _ _ => false

/-! ## Transfers of ammunition (Art. 12) -/

/-- Art. 12(2)(a) to (f): the particulars communicated to the Member State where the
    ammunition is located. -/
structure AmmoParticulars where
  /-- Art. 12(2)(a): seller or transferor, purchaser or acquirer and, where appropriate,
      owner. -/
  parties : Bool := true
  /-- Art. 12(2)(b): address of consignment. -/
  address : Bool := true
  /-- Art. 12(2)(c): quantity. -/
  quantity : Bool := true
  /-- Art. 12(2)(d): identification data and proof under the 1969 Convention on proofmarks. -/
  identificationAndProof : Bool := true
  /-- Art. 12(2)(e): means of transfer. -/
  means : Bool := true
  /-- Art. 12(2)(f): date of departure and estimated date of arrival. -/
  dates : Bool := true
  deriving DecidableEq, Repr

/-- Art. 12(2): the particulars are complete; points (e) and (f) may be left out when
    `reduced` (a transfer between dealers under Art. 12(2) second subparagraph). -/
def AmmoParticulars.complete (p : AmmoParticulars) (reduced : Bool) : Bool :=
  p.parties && p.address && p.quantity && p.identificationAndProof &&
    (reduced || (p.means && p.dates))

/-- Art. 12(2), (3): the routes for a transfer of ammunition between Member States. -/
inductive AmmoRoute where
  /-- Art. 12(2): the licence of the Member State where the ammunition is located. -/
  | licence (issued : Bool)
  /-- Art. 12(3): the dealer's authorisation of the Member State of departure, granted on
      `granted`, valid three years unless suspended or cancelled. -/
  | dealerAuthorisation (granted : Date) (suspendedOrCancelled : Bool)
  deriving DecidableEq, Repr

/-- Art. 12(3): the dealer authorisation is valid for three years; last day of validity
    (assumption: the same calendar date three years later). -/
def dealerAuthorisationEnd (granted : Date) : Date := granted.addMonths 36

/-- Art. 12: the facts of a transfer of ammunition. -/
structure AmmoTransfer where
  /-- Art. 12(2), (3): both parties are dealers (Art. 2(14)). -/
  betweenDealers : Bool := false
  /-- Art. 12(2), (3): the particulars communicated before dispatch. -/
  particulars : AmmoParticulars := {}
  /-- Art. 12(2), (3): the route used. -/
  route : AmmoRoute
  /-- Art. 12(4): the ammunition is on the list of the Member State of destination. -/
  onDestinationList : Bool := true
  /-- Art. 12(2), (3): the licence or the document referring to the authorisation accompanies
      the ammunition. -/
  documentAccompanies : Bool := true
  /-- Day of dispatch. -/
  day : Date
  deriving DecidableEq, Repr

/-- Art. 12(1) to (4): the transfer is lawful. Under a licence, transfers between dealers may
    omit points (e) and (f); under the dealer authorisation, all the particulars are required
    (Art. 12(3), second subparagraph), the destination must list the ammunition (assumption on
    Art. 12(4)) and the authorisation must be in force. -/
def AmmoTransfer.lawful (t : AmmoTransfer) : Bool :=
  t.documentAccompanies &&
    match t.route with
    | .licence issued => issued && t.particulars.complete t.betweenDealers
    | .dealerAuthorisation g susp =>
      t.betweenDealers && !susp && t.onDestinationList && t.particulars.complete false &&
        decide (g ≤ t.day) && decide (t.day ≤ dealerAuthorisationEnd g)

/-- Art. 12(3): the dealer authorisation is only for transfers to a dealer. -/
theorem dealerAuthorisation_dealers_only (t : AmmoTransfer) (g : Date) (s : Bool)
    (h1 : t.route = .dealerAuthorisation g s) (h2 : t.betweenDealers = false) :
    t.lawful = false := by
  simp [AmmoTransfer.lawful, h1, h2]

/-- Art. 12(3): a dealer authorisation granted on 1 March 2024 still covers a dispatch on
    1 March 2027, but not on 2 March 2027. -/
theorem dealerAuthorisation_three_years :
    ({ betweenDealers := true, route := .dealerAuthorisation ⟨2024, 3, 1⟩ false,
       day := ⟨2027, 3, 1⟩ } : AmmoTransfer).lawful = true ∧
    ({ betweenDealers := true, route := .dealerAuthorisation ⟨2024, 3, 1⟩ false,
       day := ⟨2027, 3, 2⟩ } : AmmoTransfer).lawful = false := by decide

/-- Art. 12(2), (3) counterexample: points (e) and (f) may be omitted between dealers under a
    licence, but not under the dealer authorisation. -/
theorem reduced_particulars_only_with_licence :
    let p : AmmoParticulars := { means := false, dates := false }
    ({ betweenDealers := true, particulars := p, route := .licence true,
       day := ⟨2026, 6, 1⟩ } : AmmoTransfer).lawful = true ∧
    ({ betweenDealers := true, particulars := p,
       route := .dealerAuthorisation ⟨2025, 1, 1⟩ false, day := ⟨2026, 6, 1⟩ } :
      AmmoTransfer).lawful = false := by decide

/-- Art. 12(5), second subparagraph: the information received is communicated to the Member
    State of destination (and, where appropriate, of transit) not later than the transfer. -/
def forwardedInTime (forwarded transferDay : Date) : Bool := decide (forwarded ≤ transferDay)

/-! ## Security derogations (Art. 13) -/

/-- Art. 13: a national measure on transfers derogating from Art. 11(2), (4) to (6) or
    Art. 12. -/
structure SecurityMeasure where
  /-- Art. 13, first paragraph: serious threats to, or attacks on, public security from illicit
      possession or use of explosives or ammunition. -/
  seriousThreat : Bool := true
  /-- Art. 13, second paragraph: the measure respects proportionality. -/
  proportionate : Bool := true
  /-- Art. 13, second paragraph: no arbitrary discrimination. -/
  nonDiscriminatory : Bool := true
  /-- Art. 13, second paragraph: no veiled restriction in trade between Member States. -/
  noVeiledRestriction : Bool := true
  deriving DecidableEq, Repr

/-- Art. 13, first and second paragraphs: the derogation is permitted. -/
def SecurityMeasure.permitted (m : SecurityMeasure) : Bool :=
  m.seriousThreat && m.proportionate && m.nonDiscriminatory && m.noVeiledRestriction

/-- Art. 13, third paragraph: a Member State adopting the measure has notified the Commission,
    which must inform the other Member States; the duty arises "forthwith" on adoption. -/
def notificationDue (adopted notified : Bool) : Bool := adopted && !notified

/-- Art. 13: without a serious threat or attack, no derogation. -/
theorem no_threat_no_derogation (m : SecurityMeasure) (h : m.seriousThreat = false) :
    m.permitted = false := by
  simp [SecurityMeasure.permitted, h]

/-- Art. 13: the derogation never covers Art. 11(8) (the consignee's authorisation), only
    Art. 11(2), (4), (5), (6) and Art. 12. -/
def derogable (art11Paragraph : Nat) : Bool :=
  art11Paragraph == 2 || art11Paragraph == 4 || art11Paragraph == 5 || art11Paragraph == 6

/-- Art. 13: Art. 11(7) and (8) are not derogable. -/
theorem art11_7_8_not_derogable : derogable 7 = false ∧ derogable 8 = false := by decide

/-! ## Traceability (Art. 15) -/

/-- Art. 15(1): why an explosive is outside the traceability system. -/
inductive TraceExemption where
  /-- Art. 15(1), first subparagraph, Art. 15(4)(b): low level of hazard, as identified by
      implementing act. -/
  | lowHazard
  /-- Art. 15(1), second subparagraph: transported and delivered unpackaged or in pump trucks for
      direct unloading into the blast-hole. -/
  | unpackagedOrPumpTruck
  /-- Art. 15(1), second subparagraph: manufactured at the blasting site and loaded immediately
      after production (in situ production). -/
  | inSitu
  deriving DecidableEq, Repr

/-- Art. 15(1): the explosive is in the system unless exempted. -/
def inTraceabilitySystem (e : Option TraceExemption) : Bool := e.isNone

/-- Art. 15(3): end of the 10-year storage of traceability data, from the transaction or, where
    the explosive was used or disposed of, from use or disposal; ceasing to trade does not change
    it. -/
def traceDataEnd (transaction : Date) (usedOrDisposed : Option Date) (_ceasedTrading : Bool) :
    Date :=
  (usedOrDisposed.getD transaction).addMonths 120

/-- Art. 15(3): an operator that has ceased trading keeps the data for the same period. -/
theorem ceased_trading_irrelevant (t : Date) (u : Option Date) :
    traceDataEnd t u true = traceDataEnd t u false := rfl

/-- Art. 15(3): use after the transaction never shortens the storage. -/
theorem use_extends {t u : Date} (ht : t.Valid) (hu : u.Valid) (h : t ≤ u) :
    traceDataEnd t none false ≤ traceDataEnd t (some u) false :=
  Date.addMonths_mono ht hu h 120

/-- Art. 15(2), (3): the traceability data held by an operator. -/
structure TraceData where
  /-- Art. 15(2): the unique identification is placed on the explosive and/or its packaging. -/
  idPlaced : Bool := true
  /-- Art. 15(2): data on the location while in the operator's possession. -/
  location : Bool := true
  /-- Art. 15(2): identity of the economic operators. -/
  operators : Bool := true
  /-- Art. 15(3): tested at regular intervals. -/
  tested : Bool := true
  /-- Art. 15(3): protected against accidental or malicious damage or destruction. -/
  protected_ : Bool := true
  /-- Art. 15(3): immediately available at the request of the competent authorities. -/
  immediatelyAvailable : Bool := true
  deriving DecidableEq, Repr

/-- Art. 15(1) to (3): the operator complies with the system for an explosive with exemption
    `e`, on `today`, for data on a transaction of `transaction`. -/
def TraceData.compliant (d : TraceData) (e : Option TraceExemption) (transaction : Date)
    (usedOrDisposed : Option Date) (today : Date) : Bool :=
  !inTraceabilitySystem e || decide (traceDataEnd transaction usedOrDisposed false < today) ||
    (d.idPlaced && d.location && d.operators && d.tested && d.protected_ &&
      d.immediatelyAvailable)

/-! ## Licences and seizure (Arts. 16 to 18) -/

/-- Art. 16: an operator engaging in `acts` needs a licence covering them; employees of a
    licensed operator are exempt. -/
def licenceOk (acts licensed : List Activity) (employeeOfLicensed : Bool) : Bool :=
  employeeOfLicensed || acts.all licensed.contains

/-- Art. 16: storage is covered only if the licence covers it. -/
theorem storage_needs_licence : licenceOk [.storage] [.trade] false = false := rfl

/-- Art. 17: a manufacturing licence requires a check that the operator can comply with its
    technical commitments. -/
def mayLicenceManufacture (capableOfTechnicalCommitments : Bool) : Bool :=
  capableOfTechnicalCommitments

/-- Art. 18: the competent authorities may seize an explosive on sufficient evidence that it
    will be illicitly acquired, used or dealt in. -/
def maySeize (sufficientEvidence : Bool) : Bool := sufficientEvidence

/-! ## Conformity, declaration and CE marking (Arts. 19 to 23, Annex IV) -/

/-- Art. 19: presumption of conformity with the essential safety requirements covered by
    harmonised standards whose references are published in the Official Journal. -/
def presumedConforming (conformsToStandard referencePublished : Bool) : Bool :=
  conformsToStandard && referencePublished

/-- Art. 20: the conformity assessment procedures. -/
inductive Procedure where
  /-- Art. 20(a)(i): Module B plus Module C2. -/
  | BC2
  /-- Art. 20(a)(ii): Module B plus Module D. -/
  | BD
  /-- Art. 20(a)(iii): Module B plus Module E. -/
  | BE
  /-- Art. 20(a)(iv): Module B plus Module F. -/
  | BF
  /-- Art. 20(b): Module G. -/
  | G
  deriving DecidableEq, Repr

/-- Art. 20: all procedures in the order of the text. -/
def allProcedures : List Procedure := [.BC2, .BD, .BE, .BF, .G]

/-- Art. 20(a): the procedures that start with EU-type examination (Module B). -/
def Procedure.usesTypeExamination : Procedure → Bool
  | .G => false
  | _ => true

/-- Art. 20: five procedures, four with Module B. -/
theorem procedures_count :
    allProcedures.length = 5 ∧ (allProcedures.filter (·.usesTypeExamination)).length = 4 := by
  decide

/-- Art. 23(3), Annex III: under every procedure a notified body is involved in the production
    control phase. -/
def Procedure.notifiedBodyInProduction (_p : Procedure) : Bool := true

/-- Art. 23(1), (5): where the CE marking is placed. -/
inductive CEPlace where
  /-- Art. 23(1): on the explosive. -/
  | explosive
  /-- Art. 23(1): on the packaging and the accompanying documents. -/
  | packagingAndDocuments
  /-- Art. 23(5): on the accompanying documents only. -/
  | documents
  deriving DecidableEq, Repr

/-- Art. 23(5): the special cases where the marking goes on the accompanying documents. -/
inductive Special where
  /-- Art. 23(5): manufactured for own use. -/
  | ownUse
  /-- Art. 23(5): transported and delivered unpackaged or in a MEMU for direct unloading into
      the blast-hole. -/
  | unpackagedOrMEMU
  /-- Art. 23(5): manufactured at the blasting site and loaded immediately (in situ). -/
  | inSitu
  deriving DecidableEq, Repr

/-- Art. 23(1), (5): the placement required, given the special case and whether affixing on the
    explosive is possible and warranted. -/
def requiredPlace (special : Option Special) (onExplosivePossible : Bool) : CEPlace :=
  match special with
  | some _ => .documents
  | none => if onExplosivePossible then .explosive else .packagingAndDocuments

/-- Arts. 22 and 23: the facts of the CE marking of an explosive. -/
structure CEMarking where
  /-- Art. 22, Art. 30 of Regulation 765/2008: the general rules of affixing. -/
  affixing : CEAffixing := {}
  /-- Art. 23(1), (5): where it is placed. -/
  place : CEPlace := .explosive
  /-- Art. 23(2): date of affixing. -/
  affixedOn : Date
  /-- Art. 23(3): followed by the notified body's identification number. -/
  nbNumberFollows : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 22, 23(1) to (3), (5): the marking is compliant for an explosive placed on `placed`. -/
def CEMarking.compliant (m : CEMarking) (special : Option Special) (onExplosivePossible : Bool)
    (p : Procedure) (placed : Date) : Bool :=
  m.affixing.lawful && m.place == requiredPlace special onExplosivePossible &&
    decide (m.affixedOn ≤ placed) && (!p.notifiedBodyInProduction || m.nbNumberFollows)

/-- Art. 23(3): a compliant CE marking always carries the notified body's number. -/
theorem compliant_has_nbNumber (m : CEMarking) (s : Option Special) (o : Bool) (p : Procedure)
    (d : Date) (h : m.compliant s o p d = true) : m.nbNumberFollows = true := by
  simp_all [CEMarking.compliant, Procedure.notifiedBodyInProduction]

/-- Art. 23(5): for in situ production the marking on the explosive itself is not compliant. -/
theorem inSitu_on_documents (m : CEMarking) (p : Procedure) (d : Date) (o : Bool)
    (h : m.place = .explosive) : m.compliant (some .inSitu) o p d = false := by
  simp [CEMarking.compliant, requiredPlace, h]

/-- Art. 23(2): a marking affixed after placing on the market is not compliant. -/
theorem late_ce (m : CEMarking) (s : Option Special) (o : Bool) (p : Procedure) (d : Date)
    (h : d < m.affixedOn) : m.compliant s o p d = false := by
  have : ¬ m.affixedOn ≤ d := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [CEMarking.compliant, this]

/-- Art. 21, Annex IV: the elements of the EU declaration of conformity. -/
structure Declaration where
  /-- Annex IV point 1: product, type, batch or serial number. -/
  number : Bool := true
  /-- Annex IV point 2: manufacturer and, where applicable, authorised representative. -/
  manufacturer : Bool := true
  /-- Annex IV point 3: sole responsibility of the manufacturer. -/
  soleResponsibility : Bool := true
  /-- Annex IV point 4: object allowing traceability. -/
  object : Bool := true
  /-- Art. 21(1), Annex IV point 5: conformity with Union harmonisation legislation. -/
  conformityStatement : Bool := true
  /-- Annex IV point 6: harmonised standards or other specifications. -/
  standards : Bool := true
  /-- Annex IV point 7: notified body, number, intervention and certificate. -/
  notifiedBody : Bool := true
  /-- Art. 21(2): translated into the language(s) required by the Member State. -/
  translated : Bool := true
  /-- Art. 21(2): continuously updated. -/
  updated : Bool := true
  /-- Art. 21(3): number of declarations drawn up for the Union acts requiring one. -/
  declarationsDrawnUp : Nat := 1
  deriving DecidableEq, Repr

/-- Art. 21(1) to (3), Annex IV: the declaration is complete and single. -/
def Declaration.complete (d : Declaration) : Bool :=
  d.number && d.manufacturer && d.soleResponsibility && d.object && d.conformityStatement &&
    d.standards && d.notifiedBody && d.translated && d.updated && d.declarationsDrawnUp == 1

/-! ## Notified bodies (Art. 32(5)) -/

/-- Art. 32(5): the objection period, two weeks with an accreditation certificate and two months
    without (the same rule as Art. 25(5) of Directive 2014/34/EU, reused from `ATEX`). -/
def objectionPeriod (accredited : Bool) : Period := ATEX.objectionPeriod accredited

/-- Art. 32(1), (5): the body may act as a notified body on `today`. -/
def mayActAsNotified (hol : List Date) (notified today : Date)
    (meetsArt28 accredited objection : Bool) : Bool :=
  ATEX.mayActAsNotified hol notified today meetsArt28 accredited objection

/-- Art. 32(5): an accredited body waits at least two weeks. -/
theorem accredited_waits (hol : List Date) (n : Date) :
    n.toDays + 14 ≤ ATEX.objectionEnd hol n true :=
  ATEX.accredited_waits hol n

/-! ## Market surveillance and safeguard (Arts. 41 to 45) -/

/-- Arts. 42(1), (2), (4) and 44(1), (3): the steps of the market surveillance authorities,
    reused from `ATEX.nationalSteps` (risk to the health or safety of persons, or to property or
    the environment). -/
def nationalSteps (e : ATEX.Evaluation) : List ATEX.Step := ATEX.nationalSteps e

/-- Art. 42(4): provisional measures only after the operator failed to correct in time. -/
theorem provisional_only_after_failure (e : ATEX.Evaluation)
    (h : ATEX.Step.provisionalMeasures ∈ nationalSteps e) :
    e.correctedInTime = false ∧ e.nonCompliant = true :=
  ATEX.provisional_only_after_failure e h

/-- Art. 42(7): the provisional measure is deemed justified once three months from receipt of
    the information have run without objection (reused from `LowVoltage.deemedJustified`). -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 42(7): an objection prevents the measure from being deemed justified. -/
theorem objection_blocks (hol : List Date) (r t : Date) : deemedJustified hol r t true = false :=
  rfl

/-- Art. 43(2), (3): the outcome of the Union safeguard procedure (reused from
    `ATEX.art36Outcome`; the cause is that of Art. 42(5)(a) or (b)). -/
def safeguardOutcome (justified : Bool) (cause : ATEX.Cause) : ATEX.Outcome :=
  ATEX.art36Outcome justified cause

/-- Art. 43(2): an unjustified national measure is withdrawn by its Member State. -/
theorem unjustified_withdrawn (c : ATEX.Cause) : safeguardOutcome false c = .measureWithdrawn :=
  rfl

/-- Art. 45(1)(a) to (h): the facts checked for formal non-compliance. -/
structure FormalFacts where
  /-- Art. 45(1)(b): the CE marking is affixed. -/
  ceAffixed : Bool := true
  /-- Art. 45(1)(a): it is affixed in line with Art. 30 of Regulation 765/2008 and Art. 23. -/
  ceLawful : Bool := true
  /-- Art. 45(1)(c): the notified body number, where involved in production control, is affixed
      in line with Art. 23. -/
  nbNumber : Bool := true
  /-- Art. 45(1)(d): the EU declaration of conformity has been drawn up. -/
  declarationDrawnUp : Bool := true
  /-- Art. 45(1)(e): it has been drawn up correctly. -/
  declarationCorrect : Bool := true
  /-- Art. 45(1)(f): the technical documentation is available and complete. -/
  technicalDocumentation : Bool := true
  /-- Art. 45(1)(g): the information of Art. 5(5) or 7(3) is present, true and complete. -/
  identificationInformation : Bool := true
  /-- Art. 45(1)(h): the other administrative requirements of Arts. 5 and 7 are met. -/
  otherAdministrative : Bool := true
  deriving DecidableEq, Repr

/-- Art. 45(1)(a) to (h). -/
inductive Finding where
  | ceViolation | ceMissing | nbNumber | declarationMissing | declarationIncorrect
  | technicalDocumentation | identificationInformation | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 45(1): the findings made; a missing marking is not also an unlawful one, and a missing
    declaration is not also an incorrect one. -/
def findings (f : FormalFacts) : List Finding :=
  (if f.ceAffixed then (if f.ceLawful then [] else [.ceViolation]) else [.ceMissing]) ++
  (if f.nbNumber then [] else [.nbNumber]) ++
  (if f.declarationDrawnUp then (if f.declarationCorrect then [] else [.declarationIncorrect])
    else [.declarationMissing]) ++
  (if f.technicalDocumentation then [] else [.technicalDocumentation]) ++
  (if f.identificationInformation then [] else [.identificationInformation]) ++
  (if f.otherAdministrative then [] else [.otherAdministrative])

/-- Art. 45(1), (2): the Member State's response. -/
inductive FormalResponse where
  /-- No finding. -/
  | none
  /-- Art. 45(1): require the operator to put an end to the non-compliance. -/
  | requireEnd
  /-- Art. 45(2): restrict, prohibit, recall or withdraw. -/
  | restrictOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 45(1), (2): the response; restriction only where the non-compliance persists. -/
def formalResponse (f : FormalFacts) (persists : Bool) : FormalResponse :=
  if (findings f).isEmpty then .none else if persists then .restrictOrWithdraw else .requireEnd

/-- Art. 45(2): a first finding never leads straight to restriction. -/
theorem restrict_only_if_persists (f : FormalFacts) :
    formalResponse f false ≠ .restrictOrWithdraw := by
  unfold formalResponse; split <;> simp

/-! ## Essential safety requirements (Annex II) -/

/-- Annex II, part II.1: the number of properties to be considered or tested, points (a) to
    (m). -/
def specialRequirementPoints : Nat := 13

/-- Annex II, point II.3: the groups of explosives with additional requirements. -/
inductive Group where
  /-- Point 3.1: blasting explosives. -/
  | blasting
  /-- Point 3.2: detonating cords, safety fuses, other fuses and shock tubes. -/
  | cordsAndFuses
  /-- Point 3.3: detonators (including delay detonators) and relays. -/
  | detonators
  /-- Point 3.4: propellants and rocket propellants. -/
  | propellants
  deriving DecidableEq, Repr

/-- Annex II, point II.3: number of additional requirements per group. -/
def Group.extraRequirements : Group → Nat
  | .blasting => 3
  | .cordsAndFuses => 3
  | .detonators => 6
  | .propellants => 3

/-- Annex II, point II.3.4(a): propellants must not detonate when used for their intended
    purpose; point 3.1(a): blasting explosives must detonate or deflagrate completely. -/
def intendedBehaviourOk (g : Group) (detonatesInIntendedUse : Bool) : Bool :=
  match g with
  | .propellants => !detonatesInIntendedUse
  | _ => true

/-- Annex II: a detonator must be checked against 19 points (13 general plus 6 specific). -/
theorem detonator_points : specialRequirementPoints + Group.detonators.extraRequirements = 19 :=
  rfl

/-- Annex II, point II.2: testing under realistic conditions, in the conditions of use where a
    laboratory test is not possible. -/
inductive TestSetting where
  | laboratory | conditionsOfUse
  deriving DecidableEq, Repr

/-- Annex II, point II.2: the setting required. -/
def testSetting (laboratoryPossible : Bool) : TestSetting :=
  if laboratoryPossible then .laboratory else .conditionsOfUse

/-! ## Penalties and transitional provisions (Arts. 50, 51) -/

/-- Art. 50: penalties are effective, proportionate and dissuasive; criminal penalties are
    allowed only for serious infringements. -/
def penaltiesOk (effective proportionate dissuasive criminal serious : Bool) : Bool :=
  effective && proportionate && dissuasive && (!criminal || serious)

/-- Art. 51(1): an explosive conforming to Directive 93/15/EEC and placed on the market before
    20 April 2016 may still be made available. -/
def legacyMayBeMadeAvailable (conforms93_15 : Bool) (placed : Date) : Bool :=
  conforms93_15 && decide (placed < applicationDate)

/-- Art. 51(1): an explosive placed on 20 April 2016 must meet this Directive. -/
theorem legacy_cutoff : legacyMayBeMadeAvailable true ⟨2016, 4, 20⟩ = false := by decide

/-- Art. 51(2): a certificate is valid under this Directive if issued under it or under
    Directive 93/15/EEC. -/
def certificateValid (issuedUnder2014_28 issuedUnder93_15 : Bool) : Bool :=
  issuedUnder2014_28 || issuedUnder93_15

/-- Art. 51(3): Directive 2008/43/EC applies until replaced by measures under Art. 15. -/
def directive2008_43Applies (replacedByArt15Measures : Bool) : Bool := !replacedByArt15Measures

end EuLaw.InternalMarket.CivilExplosives
