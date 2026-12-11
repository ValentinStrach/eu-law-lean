import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure

/-!
# Regulation (EU) 2021/821: Union regime for the control of dual-use items (recast)

Regulation (EU) 2021/821 of the European Parliament and of the Council of 20 May 2021 setting up
a Union regime for the control of exports, brokering, technical assistance, transit and transfer
of dual-use items (recast), OJ L 206, 11.6.2021, p. 1.
ELI: http://data.europa.eu/eli/reg/2021/821/oj

Version used: consolidated text 02021R0821-20260921, which includes Commission Delegated
Regulations 2022/1, 2022/699, 2023/66, 2023/996, 2023/2616, 2024/2547, 2025/2003 and
2026/1405 (the last corrects certain language versions) and corrigenda C1 and C2. All of these
were adopted under Art. 17 and amend the Annexes; the consolidated text has no amendment marker
in Arts. 1 to 32 (markers M1, M2 and M7 appear only in Annexes I, II and IV; M2, Delegated
Regulation 2022/699, removed destinations from Annex II). Commission Delegated Regulation
2026/2288 of 14 September 2026 is recorded by CELLAR but is not in the consolidated version; its
English title, read on CELLAR in this run, is "amending Regulation (EU) 2021/821 ... as regards
the list of dual-use items subject to controls on export", so it amends Annex I (and, under
Art. 17(1)(b), Annexes II and IV accordingly) but not the articles or the Annex II destinations,
which Art. 17(2) governs. Its body was not read. Annex I item entries are not transcribed: only
the category and section structure is modelled.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: Union regime for exports, brokering, technical assistance, transit and transfer.
* Art. 2(2): four kinds of export (export procedure, re-export, outward processing, electronic
  transmission of software or technology, including oral transmission over voice media).
* Art. 2(7): brokering services are third country to third country; the sole provision of
  ancillary services (transport, financial services, insurance, general advertising) is excluded.
  Art. 2(8): a broker provides them from the customs territory of the Union.
* Art. 2(10): three kinds of provider of technical assistance; (b) and (c) only if resident or
  established in a Member State.
* Art. 2(11): transit of non-Union items in four situations (a) to (d).
* Art. 2(20): cyber-surveillance items; Art. 2(22): essentially identical transaction.
* Art. 3(1): an authorisation is required for the export of items listed in Annex I.
  Art. 3(2): for non-listed items, only pursuant to Art. 4, 5, 9 or 10.
* Art. 4(1): catch-all for non-listed items when the exporter has been informed by the competent
  authority of (a) a WMD or missile use, (b) a military end-use where the purchasing country or
  country of destination is subject to an arms embargo, (c) parts of illegally exported military
  items. Art. 4(2): an exporter who is aware must notify; the authority decides. Art. 4(3):
  national legislation may cover grounds for suspicion.
* Art. 5(1)-(3): the same three levels for cyber-surveillance items not listed in Annex I and
  intended for internal repression and/or serious violations of human rights and international
  humanitarian law; awareness is "according to its due diligence findings". Art. 5(5): review
  within 30 working days, extension not exceeding 30 working days. Art. 5(6): publication in the
  C series when all Member States notify.
* Art. 6: brokering of Annex I items when informed of an Art. 4(1) use; awareness duty;
  national extension to non-listed items (6(3)) and suspicion legislation (6(4)).
* Art. 7: transit of non-Union Annex I items may be prohibited if intended for an Art. 4(1) use;
  an authorisation requirement may be imposed on the contract holder or, if it is not resident
  or established in the Union, on the declarant, the carrier or the traveller; Art. 7(3)
  national extension to non-listed items.
* Art. 8(1)-(5): technical assistance for Annex I items, same structure as Art. 6, with the six
  exemptions of Art. 8(3)(a)-(f) (Part 2 of Section A of Annex II, public domain, official
  tasks, armed forces, MTCR exception, minimum necessary).
* Art. 9(1): national prohibition or authorisation requirement for non-listed items for public
  security or human rights. Art. 10(1): authorisation required where another Member State's
  national control list, published under Art. 9(4), lists the item and the exporter has been
  informed of uses of concern.
* Art. 11(1): an authorisation is required for intra-Union transfers of Annex IV items; Part 2
  items cannot be covered by a general authorisation. Art. 11(2): national requirement for other
  items if (a), (b) and (c) all hold. Art. 11(3): applied for in the Member State of dispatch.
  Art. 11(4): issued immediately where the subsequent export was accepted under Art. 14.
* Art. 12(1): individual, global, national general and Union general export authorisations
  (Sections A to H of Annex II, EU001 to EU008). Art. 12(2): granted by the Member State of
  residence or establishment, or (individual only) where the items are located. Art. 12(3):
  individual and global authorisations valid for up to two years unless the authority decides
  otherwise; large project authorisations no longer than four years except in duly justified
  circumstances based on the duration of the project. Art. 12(4): end-use statement and ICP.
  Art. 12(6): national general authorisations exclude Annex II Section I items, are limited to
  exporters resident or established in the issuing Member State and are unusable when the
  exporter is informed or aware of an Art. 4(1) use. Art. 12(7): prohibition from using Union
  general export authorisations.
* Annex II, Section A (EU001): destinations Australia, Canada, Iceland, Japan, New Zealand,
  Norway, Switzerland including Liechtenstein, the United Kingdom and the United States; all
  Annex I items except Section I of Annex II; not usable when informed or aware of an Art. 4(1)
  use or for exports to a customs-free zone or free warehouse in a covered destination;
  notification of first use within 30 days from the first export.
* Art. 13(1)-(2): brokering and technical assistance authorisations, granting Member State and
  content.
* Art. 14(1): consultation where the items are located in another Member State, for an
  individual export authorisation to a destination outside Part 2 of Section A of Annex II or,
  for Annex IV items, to any destination; objections within 10 working days bind; silence is no
  objection; extension not exceeding 30 working days. Art. 14(2): non-binding consultations on
  essential security interests, terminated within 10 working days.
* Art. 15(1)-(2): criteria; for global authorisations, the exporter's ICP.
* Art. 16(1)-(2): denials notified; reviewed within three years and every three years; reasons
  for maintaining at the third review. Art. 16(5): consultation on essentially identical
  transactions, 10 working days, silence means "not essentially identical", agreed extension not
  exceeding 30 working days.
* Art. 18(2): delegation for five years from 9 September 2021, report nine months before the end,
  tacit extension unless opposed three months before the end. Art. 18(6): two months plus two.
* Art. 21(3)-(4): suspension of export; reply within 10 working days, extendable to 30 working
  days; release if no reply.
* Art. 26(4): evaluation between 10 September 2026 and 10 September 2028; Art. 5 evaluation
  after 10 September 2024.
* Art. 27(1)-(3): exporters' records (description, quantity, names and addresses, end-use and
  end-user where known) kept for at least five years from the end of the calendar year of the
  export; Art. 27(4): intra-Union transfer records of Annex I items, three years.
* Art. 31: Regulation 428/2009 repealed; applications made before 9 September 2021 stay under it.
* Art. 32: entry into force on the ninetieth day following publication (11 June 2021), that is
  9 September 2021.

## Assumptions

* Knowledge (informed, aware, grounds for suspicion), the decisions of the competent authority
  and the assessment of uses are Boolean inputs; the Regulation leaves them to the authorities.
* Art. 4(1)(b): a military end-use is relevant only if the arms-embargo input is true; the
  embargo is not computed from the Sanctions modules (Art. 2(19) covers Council, OSCE and UN
  embargoes, which are not all modelled there).
* Arts. 5(5), 14(1) and 16(5): "the extension shall not exceed 30 working days" is read as an
  extension of at most 30 working days added to the initial period (at most 40, or 60 for
  Art. 5(5), working days in all). Art. 21(4) says instead "may be extended to 30 working days"
  and is read as a total of 30.
* Art. 14(1): an objection made after the 10 working days (or the extended period) does not
  bind.
* Art. 12(3): "unless the competent authority decides otherwise" lets the authority set a
  different period with no outer limit; the default period ends on the anniversary day computed
  with `addMonths` (1182/71 Art. 3(2)(c)) without the Art. 3(4) extension, since validity is not
  a time limit for an act.
* Art. 8(3): the exemptions apply to paragraphs 1 and 2 and to the extension of paragraph 1 by
  Art. 8(4); they do not limit national suspicion legislation under Art. 8(5).
* Art. 16(2): "at the third review" is read literally (the third review only); the `n`-th review
  is placed 3n years (36n months, `addMonths`) after the notification of the denial, assuming
  each review is held on its last possible day.
* Art. 18(2): the five-year periods end on the anniversary of 9 September 2021 computed with
  `addMonths`; "nine months" and "three months before the end" are counted back the same way.
* Art. 9(1): a national prohibition is folded into the authorisation ground `art9National`
  (both make the export unlawful without a national decision).
* Art. 27(3) and (4): "from the end of the calendar year" is 31 December of the year of the
  export or transfer; the records are kept at least until 31 December of the fifth (third)
  following year.
* Annex II EU001 first-use notification: 30 days counted under Regulation 1182/71 (working-day
  extension of Art. 3(4) included); the alternative prior notification is an input.
* Working-day periods use `EuLaw.Competition.MergerProcedure.addWorkingDays` (1182/71 Arts. 3(1)
  and 3(3)), given a list of holidays.
-/

namespace EuLaw.Trade.DualUse

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Entry into force and transition (Arts. 31, 32) -/

/-- Art. 32: publication in OJ L 206 of 11 June 2021. -/
def published : Date := ⟨2021, 6, 11⟩

/-- Art. 32: entry into force on the ninetieth day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 90))

/-- Art. 32: the ninetieth day following 11 June 2021 is 9 September 2021, the date used in
    Arts. 18(2) and 31. -/
theorem inForce_eq : inForce = ⟨2021, 9, 9⟩ := by decide

/-- Art. 31: the regime applicable to an authorisation application. -/
inductive Regime where
  /-- Art. 31 second paragraph: Regulation (EC) No 428/2009 continues to apply. -/
  | reg428_2009
  /-- This Regulation. -/
  | reg2021_821
  deriving DecidableEq, Repr

/-- Art. 31: applications made before 9 September 2021 stay under Regulation 428/2009. -/
def applicableRegime (application : Date) : Regime :=
  if application < inForce then .reg428_2009 else .reg2021_821

/-- Art. 1: the five kinds of control of the Union regime. -/
inductive Control where
  | export | brokering | technicalAssistance | transit | transfer
  deriving DecidableEq, Repr

/-- Art. 1: all five controls established by this Regulation. -/
def controls : List Control := [.export, .brokering, .technicalAssistance, .transit, .transfer]

/-- Art. 1: the list of controls is complete. -/
theorem controls_complete (c : Control) : c ∈ controls := by
  cases c <;> decide

/-! ## Annex I structure and items (Arts. 2(1), 2(20), 3, 11, 20) -/

/-- Annex I: the ten categories (Parts II to XI of Annex I). -/
inductive Category where
  | cat0 | cat1 | cat2 | cat3 | cat4 | cat5 | cat6 | cat7 | cat8 | cat9
  deriving DecidableEq, Repr

/-- Annex I: the number of a category. -/
def Category.number : Category → Nat
  | .cat0 => 0 | .cat1 => 1 | .cat2 => 2 | .cat3 => 3 | .cat4 => 4
  | .cat5 => 5 | .cat6 => 6 | .cat7 => 7 | .cat8 => 8 | .cat9 => 9

/-- Annex I: the titles of the categories. -/
def Category.title : Category → String
  | .cat0 => "Nuclear materials, facilities and equipment"
  | .cat1 => "Special materials and related equipment"
  | .cat2 => "Materials processing"
  | .cat3 => "Electronics"
  | .cat4 => "Computers"
  | .cat5 => "Telecommunications and information security"
  | .cat6 => "Sensors and lasers"
  | .cat7 => "Navigation and avionics"
  | .cat8 => "Marine"
  | .cat9 => "Aerospace and propulsion"

/-- Annex I: the five sections of each category (for example 0A to 0E). -/
inductive ListSection where
  /-- Systems, equipment and components. -/
  | A
  /-- Test, inspection and production equipment. -/
  | B
  /-- Materials. -/
  | C
  /-- Software. -/
  | D
  /-- Technology. -/
  | E
  deriving DecidableEq, Repr

/-- Annex I: the letter of a section. -/
def ListSection.letter : ListSection → String
  | .A => "A" | .B => "B" | .C => "C" | .D => "D" | .E => "E"

/-- Annex I: an entry, identified by category, section and a three-digit number (e.g. 5A002). -/
structure Entry where
  /-- Annex I category. -/
  category : Category
  /-- Annex I section within the category. -/
  sec : ListSection
  /-- The three-digit number. -/
  number : Nat
  deriving DecidableEq, Repr

/-- Annex I: an entry number has three digits and is not zero. -/
def Entry.wellFormed (e : Entry) : Bool := decide (1 ≤ e.number) && decide (e.number ≤ 999)

/-- Annex I: the three-digit number, zero-padded. -/
def pad3 (n : Nat) : String :=
  if n < 10 then "00" ++ toString n else if n < 100 then "0" ++ toString n else toString n

/-- Annex I: the control code of an entry, e.g. "5A002". -/
def Entry.code (e : Entry) : String := s!"{e.category.number}{e.sec.letter}{pad3 e.number}"

/-- Art. 11(1), Annex IV: Part I (national general authorisation possible) or Part II (none). -/
inductive AnnexIVPart where
  | part1 | part2
  deriving DecidableEq, Repr

/-- Art. 2(1), 2(18), 2(20): a dual-use item and its listings. -/
structure Item where
  /-- Art. 3(1): the Annex I entry, if the item is listed. -/
  annexI : Option Entry
  /-- Art. 11(1), Art. 20: the Annex IV listing, if any. -/
  annexIV : Option AnnexIVPart
  /-- Art. 12(6)(a): listed in Section I of Annex II. -/
  annexIISectionI : Bool
  /-- Art. 2(20): a cyber-surveillance item. -/
  cyberSurveillance : Bool
  /-- Art. 2(18): the item has the status of non-Union goods. -/
  nonUnion : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the item is listed in Annex I. -/
def Item.listed (i : Item) : Bool := i.annexI.isSome

/-- Art. 20 and Annex II Section I: Annex IV is a subset of Annex I, Section I of Annex II lists
    Annex I items and includes all Annex IV items. -/
def Item.consistent (i : Item) : Bool :=
  (i.annexIV.isNone || i.listed) && (!i.annexIISectionI || i.listed) &&
    (i.annexIV.isNone || i.annexIISectionI)

/-- Art. 2(20): the elements of the definition of cyber-surveillance items. -/
structure CyberSurveillanceTest where
  /-- Art. 2(1): the item is a dual-use item. -/
  dualUse : Bool
  /-- Specially designed to enable covert surveillance of natural persons. -/
  speciallyDesignedCovertSurveillance : Bool
  /-- By monitoring, extracting, collecting or analysing data from information and
      telecommunication systems. -/
  fromICTSystems : Bool
  deriving DecidableEq, Repr

/-- Art. 2(20): all elements are cumulative. -/
def CyberSurveillanceTest.holds (t : CyberSurveillanceTest) : Bool :=
  t.dualUse && t.speciallyDesignedCovertSurveillance && t.fromICTSystems

/-! ## Definitions of the controlled activities (Art. 2) -/

/-- Art. 2(2): the kinds of export. -/
inductive ExportKind where
  /-- Art. 2(2)(a): export procedure (Art. 269 UCC). -/
  | exportProcedure
  /-- Art. 2(2)(b): re-export (Art. 270 UCC). -/
  | reExport
  /-- Art. 2(2)(c): outward processing (Art. 259 UCC). -/
  | outwardProcessing
  /-- Art. 2(2)(d): electronic (or oral, by voice medium) transmission of software or
      technology to a destination outside the customs territory of the Union. -/
  | transmission
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): during a transit, a re-export occurs if an exit summary declaration has to be
    lodged because the final destination was changed. -/
def transitBecomesReExport (exitSummaryDeclaration destinationChanged : Bool) : Bool :=
  exitSummaryDeclaration && destinationChanged

/-- Art. 2(7): a brokering activity. -/
structure BrokeringActivity where
  /-- Art. 2(7)(a): negotiation or arrangement of transactions from a third country to another. -/
  arrangesThirdToThird : Bool
  /-- Art. 2(7)(b): selling or buying items located in third countries for transfer to another. -/
  tradesThirdToThird : Bool
  /-- Art. 2(7), last subparagraph: only ancillary services (transport, financial services,
      insurance or re-insurance, general advertising or promotion). -/
  onlyAncillary : Bool
  deriving DecidableEq, Repr

/-- Art. 2(7): brokering services, excluding the sole provision of ancillary services. -/
def BrokeringActivity.isBrokering (b : BrokeringActivity) : Bool :=
  (b.arrangesThirdToThird || b.tradesThirdToThird) && !b.onlyAncillary

/-- Art. 2(10): where technical assistance is provided. -/
inductive TAPlace where
  /-- Art. 2(10)(a): from the customs territory of the Union into a third country. -/
  | fromUnionIntoThird
  /-- Art. 2(10)(b): within the territory of a third country. -/
  | withinThird
  /-- Art. 2(10)(c): to a third-country resident temporarily present in the Union. -/
  | toVisitorInUnion
  /-- Any other situation (e.g. within the Union to a Union resident). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(10): provider of technical assistance; (b) and (c) require residence or
    establishment in a Member State. -/
def isTAProvider (place : TAPlace) (residentInMemberState : Bool) : Bool :=
  match place with
  | .fromUnionIntoThird => true
  | .withinThird => residentInMemberState
  | .toVisitorInUnion => residentInMemberState
  | .other => false

/-- Art. 2(11): the four transit situations. -/
inductive TransitMode where
  /-- Art. 2(11)(a): external transit procedure (Art. 226 UCC), only passing through. -/
  | externalTransit
  /-- Art. 2(11)(b): trans-shipped within, or directly re-exported from, a free zone. -/
  | freeZone
  /-- Art. 2(11)(c): temporary storage, directly re-exported. -/
  | temporaryStorage
  /-- Art. 2(11)(d): same vessel or aircraft, without unloading. -/
  | sameVessel
  /-- Any other movement. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(11): a transit is a transport of non-Union items with a destination outside the
    customs territory of the Union in one of the situations (a) to (d). -/
def isTransit (nonUnion destinationOutside : Bool) (m : TransitMode) : Bool :=
  nonUnion && destinationOutside && m != .other

/-- Art. 2(22): a transaction, as relevant for essential identity. -/
structure Transaction where
  /-- Parameters or technical characteristics of the items (abstracted as a label). -/
  parameters : String
  /-- The end-user or consignee. -/
  endUser : String
  deriving DecidableEq, Repr

/-- Art. 2(22): essentially identical parameters and the same end-user or consignee. -/
def essentiallyIdentical (a b : Transaction) : Bool :=
  a.parameters == b.parameters && a.endUser == b.endUser

/-! ## Catch-all controls (Arts. 4, 5, 9, 10) -/

/-- Art. 4(1): the end-uses of concern. -/
inductive Concern where
  /-- Art. 4(1)(a): chemical, biological or nuclear weapons, nuclear explosive devices, missiles
      capable of delivering them. -/
  | wmd
  /-- Art. 4(1)(b): military end-use (incorporation, production equipment, unfinished products). -/
  | militaryEndUse
  /-- Art. 4(1)(c): parts or components of military items exported without or in violation of
      a national authorisation. -/
  | illicitMilitaryParts
  deriving DecidableEq, Repr

/-- Art. 4(1)(b): a military end-use counts only where the purchasing country or the country of
    destination is subject to an arms embargo (Art. 2(19)). -/
def Concern.relevant (armsEmbargo : Bool) : Concern → Bool
  | .militaryEndUse => armsEmbargo
  | _ => true

/-- Arts. 4, 6, 7, 8: the Art. 4(1) uses at stake and the operator's knowledge of them. -/
structure EndUse where
  /-- The Art. 4(1) uses the items are or may be intended for. -/
  concerns : List Concern
  /-- Art. 4(1)(b), Art. 2(19): an arms embargo applies to the purchasing or destination country. -/
  armsEmbargo : Bool
  /-- Arts. 4(1), 6(1), 8(1): informed by the competent authority. -/
  informed : Bool
  /-- Arts. 4(2), 6(2), 8(2): the operator is aware. -/
  aware : Bool
  /-- Arts. 4(3), 6(4), 8(5): the operator has grounds for suspecting. -/
  suspects : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): at least one relevant Art. 4(1) use is at stake. -/
def EndUse.relevant (u : EndUse) : Bool := u.concerns.any (Concern.relevant u.armsEmbargo)

/-- Art. 4(1): informed of a relevant use. -/
def EndUse.informedOf (u : EndUse) : Bool := u.relevant && u.informed

/-- Art. 4(2): aware of a relevant use. -/
def EndUse.awareOf (u : EndUse) : Bool := u.relevant && u.aware

/-- Art. 4(3): grounds for suspecting a relevant use. -/
def EndUse.suspectsOf (u : EndUse) : Bool := u.relevant && u.suspects

/-- Art. 5(1): the human-rights use of cyber-surveillance items and the exporter's knowledge. -/
structure HumanRightsUse where
  /-- Art. 5(1): internal repression and/or serious violations of human rights and IHL. -/
  atStake : Bool
  /-- Art. 5(1): informed by the competent authority. -/
  informed : Bool
  /-- Art. 5(2): aware according to the exporter's due diligence findings. -/
  awareByDueDiligence : Bool
  /-- Art. 5(3): grounds for suspecting. -/
  suspects : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 to 10: the facts of an export of a dual-use item. -/
structure ExportCase where
  /-- The item. -/
  item : Item
  /-- Art. 4: the Art. 4(1) uses and the exporter's knowledge. -/
  use : EndUse
  /-- Art. 5: the human-rights use. -/
  hr : HumanRightsUse
  /-- Art. 4(2): following notification, the authority decided to require an authorisation. -/
  art4Decision : Bool
  /-- Art. 5(2): following notification, the authority decided to require an authorisation. -/
  art5Decision : Bool
  /-- Art. 4(3): the Member State has suspicion legislation for Art. 4(1) uses. -/
  art4NationalLaw : Bool
  /-- Art. 5(3): the Member State has suspicion legislation for cyber-surveillance items. -/
  art5NationalLaw : Bool
  /-- Art. 9(1): a national measure of the exporting Member State covers the item. -/
  art9Measure : Bool
  /-- Art. 10(1): another Member State's national control list, published under Art. 9(4),
      lists the item. -/
  otherListPublished : Bool
  /-- Art. 10(1): informed of uses of concern for public security or human rights. -/
  art10Informed : Bool
  deriving DecidableEq, Repr

/-- Arts. 3 to 10: the legal grounds for an export authorisation requirement. -/
inductive Ground where
  /-- Art. 3(1): listed in Annex I. -/
  | annexI
  /-- Art. 4(1): informed of an Art. 4(1) use. -/
  | art4Informed
  /-- Art. 4(2): notified awareness and the authority's decision. -/
  | art4Decided
  /-- Art. 4(3): national suspicion legislation. -/
  | art4National
  /-- Art. 5(1): cyber-surveillance item, informed. -/
  | art5Informed
  /-- Art. 5(2): cyber-surveillance item, notified awareness and decision. -/
  | art5Decided
  /-- Art. 5(3): cyber-surveillance item, national suspicion legislation. -/
  | art5National
  /-- Art. 9(1): national measure. -/
  | art9National
  /-- Art. 10(1): another Member State's published national control list. -/
  | art10OtherList
  deriving DecidableEq, Repr

/-- Helper for Arts. 3 to 10: a ground if a condition holds. -/
def onlyIf (b : Bool) (g : Ground) : List Ground := if b then [g] else []

/-- Arts. 3 to 10: all grounds that make the export subject to authorisation. Arts. 4, 5, 9 and
    10 concern items not listed in Annex I (Art. 3(2)). -/
def grounds (c : ExportCase) : List Ground :=
  let nl := !c.item.listed
  let cy := nl && c.item.cyberSurveillance && c.hr.atStake
  onlyIf c.item.listed .annexI ++
  onlyIf (nl && c.use.informedOf) .art4Informed ++
  onlyIf (nl && c.use.awareOf && c.art4Decision) .art4Decided ++
  onlyIf (nl && c.art4NationalLaw && c.use.suspectsOf) .art4National ++
  onlyIf (cy && c.hr.informed) .art5Informed ++
  onlyIf (cy && c.hr.awareByDueDiligence && c.art5Decision) .art5Decided ++
  onlyIf (cy && c.art5NationalLaw && c.hr.suspects) .art5National ++
  onlyIf (nl && c.art9Measure) .art9National ++
  onlyIf (nl && c.otherListPublished && c.art10Informed) .art10OtherList

/-- Arts. 3 to 10: an export authorisation is required. -/
def authorisationRequired (c : ExportCase) : Bool := !(grounds c).isEmpty

/-- Art. 4(2): the exporter must notify the competent authority. -/
def mustNotifyArt4 (c : ExportCase) : Bool := !c.item.listed && c.use.awareOf

/-- Art. 5(2): the exporter must notify the competent authority. -/
def mustNotifyArt5 (c : ExportCase) : Bool :=
  !c.item.listed && c.item.cyberSurveillance && c.hr.atStake && c.hr.awareByDueDiligence

/-- Art. 3(1): an Annex I item always needs an export authorisation. -/
theorem annexI_requires (c : ExportCase) (h : c.item.listed = true) :
    authorisationRequired c = true := by
  simp [authorisationRequired, grounds, onlyIf, h]

/-- Art. 3(2): for a listed item, the only ground is Annex I. -/
theorem listed_grounds (c : ExportCase) (h : c.item.listed = true) : grounds c = [.annexI] := by
  simp [grounds, onlyIf, h]

/-- Art. 4(1): being informed of a relevant use suffices for a non-listed item. -/
theorem art4_informed_requires (c : ExportCase) (h1 : c.item.listed = false)
    (h2 : c.use.informedOf = true) : authorisationRequired c = true := by
  simp [authorisationRequired, grounds, onlyIf, h1, h2]

/-- Art. 4(1)(b): a military end-use alone does not trigger the catch-all without an arms
    embargo. -/
theorem military_needs_embargo (u : EndUse) (h1 : u.concerns = [.militaryEndUse])
    (h2 : u.armsEmbargo = false) : u.informedOf = false := by
  simp [EndUse.informedOf, EndUse.relevant, h1, h2, Concern.relevant]

/-- Art. 5: the human-rights catch-all applies only to cyber-surveillance items. -/
theorem art5_only_cyber (c : ExportCase) (h : c.item.cyberSurveillance = false) :
    .art5Informed ∉ grounds c ∧ .art5Decided ∉ grounds c ∧ .art5National ∉ grounds c := by
  simp [grounds, onlyIf, h]

/-- Arts. 3 to 10: a non-listed item with no knowledge, no decision and no national measure needs
    no export authorisation. -/
theorem unlisted_free (c : ExportCase) (h1 : c.item.listed = false) (h2 : c.use.informed = false)
    (h3 : c.use.aware = false) (h4 : c.use.suspects = false) (h5 : c.hr.informed = false)
    (h6 : c.hr.awareByDueDiligence = false) (h7 : c.hr.suspects = false)
    (h8 : c.art9Measure = false) (h9 : c.art10Informed = false) :
    authorisationRequired c = false := by
  simp [authorisationRequired, grounds, onlyIf, EndUse.informedOf, EndUse.awareOf,
    EndUse.suspectsOf, h1, h2, h3, h4, h5, h6, h7, h8, h9]

/-- Art. 5(5): days to review information received (30 working days). -/
def art5ReviewDays : Nat := 30

/-- Arts. 5(5), 14(1), 16(5): the maximal extension, 30 working days. -/
def maxExtension : Nat := 30

/-- Arts. 5(5), 14(1), 16(5), 21(4): the last day of a period of `k` working days from `event`. -/
def workingDaysEnd (hol : List Date) (event : Date) (k : Nat) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol event.toDays k

/-- Art. 5(5): last day of the review, with an extension of `ext` working days (capped at 30). -/
def art5ReviewEnd (hol : List Date) (received : Date) (ext : Nat) : Nat :=
  workingDaysEnd hol received (art5ReviewDays + min ext maxExtension)

/-- Art. 5(6): the Commission publishes when all Member States have notified. -/
def art5Publication {MS : Type} [DecidableEq MS] (all notifying : List MS) : Bool :=
  all.all (fun m => decide (m ∈ notifying))

/-- Art. 10(2) and Art. 9(2): a Member State that adopts a national measure, or refuses an
    Art. 10 authorisation, informs the Commission and the other Member States. -/
def mustInformOthers (nationalMeasureOrRefusal : Bool) : Bool := nationalMeasureOrRefusal

/-! ## Brokering, transit and technical assistance (Arts. 6, 7, 8) -/

/-- Art. 6: the facts of a brokering service. -/
structure BrokeringCase where
  /-- Art. 2(7): the activity. -/
  activity : BrokeringActivity
  /-- Art. 2(8): provided from the customs territory of the Union into a third country. -/
  fromUnion : Bool
  /-- The item. -/
  item : Item
  /-- Art. 4(1) uses and the broker's knowledge. -/
  use : EndUse
  /-- Art. 6(2): the authority decided to require an authorisation. -/
  decision : Bool
  /-- Art. 6(3): national extension of Art. 6(1) to non-listed items. -/
  nationalExtension : Bool
  /-- Art. 6(4): national suspicion legislation. -/
  nationalSuspicionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1)-(4): a brokering authorisation is required. -/
def brokeringAuthorisationRequired (c : BrokeringCase) : Bool :=
  c.activity.isBrokering && c.fromUnion &&
    (((c.item.listed || c.nationalExtension) && c.use.informedOf) ||
      (c.item.listed && c.use.awareOf && c.decision) ||
      (c.nationalSuspicionLaw && c.use.suspectsOf))

/-- Art. 6(2): the broker must notify the competent authority. -/
def brokerMustNotify (c : BrokeringCase) : Bool :=
  c.activity.isBrokering && c.fromUnion && c.item.listed && c.use.awareOf

/-- Art. 2(7): the sole provision of ancillary services never needs a brokering authorisation. -/
theorem ancillary_free (c : BrokeringCase) (h : c.activity.onlyAncillary = true) :
    brokeringAuthorisationRequired c = false := by
  simp [brokeringAuthorisationRequired, BrokeringActivity.isBrokering, h]

/-- Art. 6(1): unlike exports (Art. 3(1)), a listed item alone does not require a brokering
    authorisation: the broker must be informed (or aware and the authority decide). -/
theorem brokering_listed_not_enough (c : BrokeringCase) (h1 : c.use.informed = false)
    (h2 : c.use.aware = false) (h3 : c.use.suspects = false) :
    brokeringAuthorisationRequired c = false := by
  simp [brokeringAuthorisationRequired, EndUse.informedOf, EndUse.awareOf, EndUse.suspectsOf,
    h1, h2, h3]

/-- Art. 7: the facts of a transit. -/
structure TransitCase where
  /-- Art. 2(11): the transit situation. -/
  mode : TransitMode
  /-- Art. 2(11): the destination is outside the customs territory of the Union. -/
  destinationOutside : Bool
  /-- The item (with its non-Union status). -/
  item : Item
  /-- Art. 7(1): the Art. 4(1) uses the items are or may be intended for. -/
  use : EndUse
  /-- Art. 7(3): national extension of Art. 7(1) to non-listed items. -/
  nationalExtension : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), (3): the competent authority may prohibit the transit. -/
def mayProhibitTransit (c : TransitCase) : Bool :=
  isTransit c.item.nonUnion c.destinationOutside c.mode &&
    (c.item.listed || c.nationalExtension) && c.use.relevant

/-- Art. 7(2): before deciding, an authorisation requirement may be imposed for Annex I items. -/
def mayRequireTransitAuthorisation (c : TransitCase) : Bool :=
  isTransit c.item.nonUnion c.destinationOutside c.mode && c.item.listed && c.use.relevant

/-- Art. 7(2): the persons on whom a transit authorisation requirement may be imposed. -/
inductive TransitAddressee where
  /-- Second subparagraph: the holder of the contract with the third-country consignee. -/
  | contractHolder
  /-- Third subparagraph (a): the declarant (Art. 5(15) UCC). -/
  | declarant
  /-- Third subparagraph (b): the carrier (Art. 5(40) UCC). -/
  | carrier
  /-- Third subparagraph (c): the natural person carrying the items in personal baggage. -/
  | traveller
  deriving DecidableEq, Repr

/-- Art. 7(2): the addressees, depending on whether the contract holder is resident or
    established in the customs territory of the Union. -/
def transitAddressees (holderInUnion personalBaggage : Bool) : List TransitAddressee :=
  if holderInUnion then [.contractHolder]
  else [.declarant, .carrier] ++ (if personalBaggage then [.traveller] else [])

/-- Art. 7(2): an authorisation requirement implies that the transit could be prohibited. -/
theorem transitAuth_imp_prohibit (c : TransitCase) (h : mayRequireTransitAuthorisation c = true) :
    mayProhibitTransit c = true := by
  simp only [mayRequireTransitAuthorisation, mayProhibitTransit, Bool.and_eq_true,
    Bool.or_eq_true] at h ⊢
  exact ⟨⟨h.1.1, Or.inl h.1.2⟩, h.2⟩

/-- Art. 7, Art. 2(11): Union goods are never in transit under this Regulation. -/
theorem union_goods_no_transit (c : TransitCase) (h : c.item.nonUnion = false) :
    mayProhibitTransit c = false := by
  simp [mayProhibitTransit, isTransit, h]

/-- Art. 2(15), Annex II Section A Part 2 (EU001): the destinations. -/
inductive EU001Destination where
  | australia | canada | iceland | japan | newZealand | norway
  /-- Switzerland, including Liechtenstein. -/
  | switzerland
  /-- The United Kingdom, without prejudice to Northern Ireland (Protocol, Annex 2 point 47). -/
  | unitedKingdom
  | unitedStates
  deriving DecidableEq, Repr

/-- Annex II Section A Part 2: the list of EU001 destinations. -/
def eu001Destinations : List EU001Destination :=
  [.australia, .canada, .iceland, .japan, .newZealand, .norway, .switzerland, .unitedKingdom,
    .unitedStates]

/-- Annex II Section A Part 2: nine destinations (Liechtenstein within Switzerland). -/
theorem eu001Destinations_length : eu001Destinations.length = 9 := rfl

/-- Art. 8(3)(a)-(f): the exemptions for technical assistance. -/
inductive TAExemption where
  /-- (a) within or into, or towards a resident of, a country of Part 2 of Section A of Annex II. -/
  | eu001Country
  /-- (b) information in the public domain or basic scientific research. -/
  | publicDomain
  /-- (c) by authorities or agencies of a Member State in their official tasks. -/
  | officialTasks
  /-- (d) for the armed forces of a Member State. -/
  | armedForces
  /-- (e) for a purpose cited in the MTCR technology exceptions of Annex IV. -/
  | mtcrException
  /-- (f) the minimum necessary for installation, operation, maintenance or repair of items
      whose export has been authorised. -/
  | minimumNecessary
  deriving DecidableEq, Repr

/-- Art. 8: the facts of technical assistance. -/
structure TACase where
  /-- Art. 2(10): where it is provided. -/
  place : TAPlace
  /-- Art. 2(10)(b), (c): the provider is resident or established in a Member State. -/
  residentInMemberState : Bool
  /-- The item. -/
  item : Item
  /-- Art. 4(1) uses and the provider's knowledge. -/
  use : EndUse
  /-- Art. 8(2): the authority decided to require an authorisation. -/
  decision : Bool
  /-- Art. 8(3): an exemption, if any. -/
  exemption : Option TAExemption
  /-- Art. 8(4): national extension of Art. 8(1) to non-listed items. -/
  nationalExtension : Bool
  /-- Art. 8(5): national suspicion legislation. -/
  nationalSuspicionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1)-(5): a technical assistance authorisation is required. -/
def taAuthorisationRequired (c : TACase) : Bool :=
  isTAProvider c.place c.residentInMemberState &&
    ((c.exemption.isNone &&
        (((c.item.listed || c.nationalExtension) && c.use.informedOf) ||
          (c.item.listed && c.use.awareOf && c.decision))) ||
      (c.nationalSuspicionLaw && c.use.suspectsOf))

/-- Art. 8(2), (3): the provider must notify unless exempted. -/
def taMustNotify (c : TACase) : Bool :=
  isTAProvider c.place c.residentInMemberState && c.exemption.isNone && c.item.listed &&
    c.use.awareOf

/-- Art. 8(3): an exempted provider needs no authorisation under Art. 8(1) or (2) (absent
    national suspicion legislation under Art. 8(5)). -/
theorem ta_exempt (c : TACase) (e : TAExemption) (h1 : c.exemption = some e)
    (h2 : c.nationalSuspicionLaw = false) : taAuthorisationRequired c = false := by
  simp [taAuthorisationRequired, h1, h2]

/-! ## Intra-Union transfers (Art. 11) -/

/-- Art. 11: the facts of an intra-Union transfer. -/
structure TransferCase where
  /-- The item. -/
  item : Item
  /-- Art. 11(2): the dispatching Member State has adopted legislation under Art. 11(2). -/
  nationalLaw : Bool
  /-- Art. 11(2)(a): the operator or authority knows the final destination is outside the Union. -/
  finalDestinationOutside : Bool
  /-- Art. 11(2)(b): the export to that destination would need an authorisation under Art. 3, 4,
      5, 9 or 10 in the dispatching Member State. -/
  exportNeedsAuthorisation : Bool
  /-- Art. 11(2)(b): such an export is authorised by a general or a global authorisation. -/
  coveredByGeneralOrGlobal : Bool
  /-- Art. 11(2)(c): processing or working (Art. 60(2) UCC) in the receiving Member State. -/
  processing : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): a transfer authorisation is required. -/
def transferAuthorisationRequired (c : TransferCase) : Bool :=
  c.item.annexIV.isSome ||
    (c.nationalLaw && c.finalDestinationOutside && c.exportNeedsAuthorisation &&
      !c.coveredByGeneralOrGlobal && !c.processing)

/-- Art. 11(1), Annex IV: a general authorisation may cover the transfer only outside Part 2. -/
def generalTransferAuthorisationPossible (i : Item) : Bool := i.annexIV != some .part2

/-- Art. 11(3): the transfer authorisation is applied for in the dispatching Member State. -/
def transferApplicationState {MS : Type} (dispatching _receiving : MS) : MS := dispatching

/-- Art. 11(4): the transfer authorisation is issued immediately where the subsequent export was
    accepted in the Art. 14 consultation, unless circumstances have substantially changed. -/
def issueTransferImmediately (acceptedUnderArt14 substantialChange : Bool) : Bool :=
  acceptedUnderArt14 && !substantialChange

/-- Art. 11(1): Annex IV items always need a transfer authorisation. -/
theorem annexIV_transfer (c : TransferCase) (h : c.item.annexIV.isSome = true) :
    transferAuthorisationRequired c = true := by
  simp [transferAuthorisationRequired, h]

/-- Art. 11(2)(c): a national requirement does not apply where the items are processed in the
    receiving Member State (for items outside Annex IV). -/
theorem processing_free (c : TransferCase) (h1 : c.item.annexIV = none)
    (h2 : c.processing = true) : transferAuthorisationRequired c = false := by
  simp [transferAuthorisationRequired, h1, h2]

/-! ## Types of authorisation and validity (Arts. 12, 13) -/

/-- Annex II, Sections A to H: the Union general export authorisations. -/
inductive UGEA where
  /-- Section A: exports to Australia, Canada, Iceland, Japan, New Zealand, Norway, Switzerland
      including Liechtenstein, the United Kingdom and the United States. -/
  | EU001
  /-- Section B: certain dual-use items to certain destinations. -/
  | EU002
  /-- Section C: export after repair or replacement. -/
  | EU003
  /-- Section D: temporary export for exhibition or fair. -/
  | EU004
  /-- Section E: telecommunications. -/
  | EU005
  /-- Section F: chemicals. -/
  | EU006
  /-- Section G: intra-group export of software and technology. -/
  | EU007
  /-- Section H: encryption. -/
  | EU008
  deriving DecidableEq, Repr

/-- Annex II: the section letter of each Union general export authorisation. -/
def UGEA.annexIISection : UGEA → String
  | .EU001 => "A" | .EU002 => "B" | .EU003 => "C" | .EU004 => "D"
  | .EU005 => "E" | .EU006 => "F" | .EU007 => "G" | .EU008 => "H"

/-- Art. 12(1): the types of export authorisation. -/
inductive AuthType where
  /-- Art. 12(1)(a), Art. 2(12). -/
  | individual
  /-- Art. 12(1)(b), Art. 2(13). -/
  | global
  /-- Art. 12(1)(c), Art. 2(16). -/
  | nationalGeneral
  /-- Art. 12(1)(d), Art. 2(15). -/
  | unionGeneral (g : UGEA)
  deriving DecidableEq, Repr

/-- Art. 12(1) last subparagraph: all authorisations are valid throughout the customs territory
    of the Union. -/
def validThroughoutUnion (_t : AuthType) : Bool := true

/-- Art. 12(2): the Member State whose authority grants individual or global authorisations
    (residence or establishment; for individual authorisations of non-resident exporters, where
    the items are located). General authorisations are not granted case by case. -/
def grantingState {MS : Type} (t : AuthType) (exporterState : Option MS) (itemsLocated : MS) :
    Option MS :=
  match t with
  | .individual => some (exporterState.getD itemsLocated)
  | .global => exporterState
  | _ => none

/-- Arts. 2(12)-(14), 12(3): an export authorisation granted by a competent authority. -/
structure Authorisation where
  /-- Art. 12(1): the type. -/
  type : AuthType
  /-- Art. 2(14): a large project authorisation (an individual or global authorisation). -/
  largeProject : Bool
  /-- Date of grant. -/
  granted : Date
  /-- Validity period set by the authority, in months. -/
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 2(14): a large project authorisation is an individual or a global authorisation. -/
def Authorisation.wellFormed (a : Authorisation) : Bool :=
  !a.largeProject || a.type == .individual || a.type == .global

/-- Art. 12(3): two years (24 months) for individual and global authorisations. -/
def standardMaxMonths : Nat := 24

/-- Art. 12(3): four years (48 months) for large project authorisations. -/
def largeProjectMaxMonths : Nat := 48

/-- Art. 12(3): the validity set is permitted. `otherwise` is the authority's decision otherwise
    (first subparagraph); `projectJustified` the duly justified circumstances based on the
    duration of the project (second subparagraph). General authorisations have no such limit. -/
def validityPermitted (a : Authorisation) (otherwise projectJustified : Bool) : Bool :=
  match a.type with
  | .individual | .global =>
    if a.largeProject then decide (a.months ≤ largeProjectMaxMonths) || projectJustified
    else decide (a.months ≤ standardMaxMonths) || otherwise
  | _ => true

/-- Art. 12(3): the last day of validity of an individual or global authorisation. -/
def lastValidDay (a : Authorisation) : Option Nat :=
  match a.type with
  | .individual | .global => some (Period.lastDay a.granted (.months a.months))
  | _ => none

/-- Art. 12(3): the authorisation is valid on day `d`. -/
def validOn (a : Authorisation) (d : Date) : Bool :=
  match lastValidDay a with
  | some l => decide (a.granted.toDays ≤ d.toDays) && decide (d.toDays ≤ l)
  | none => decide (inForce.toDays ≤ d.toDays)

/-- Art. 12(3): a two-year authorisation is always permitted. -/
theorem two_years_ok (a : Authorisation) (h : a.months ≤ 24) (o p : Bool) :
    validityPermitted a o p = true := by
  obtain ⟨t, lp, g, m⟩ := a
  simp only at h
  have h1 : m ≤ 48 := by omega
  cases t <;> cases lp <;> simp [validityPermitted, largeProjectMaxMonths, standardMaxMonths, h, h1]

/-- Art. 12(3): a three-year individual authorisation (not a large project) needs the
    authority's decision otherwise. -/
theorem three_years_needs_decision (g : Date) :
    validityPermitted ⟨.individual, false, g, 36⟩ false false = false ∧
      validityPermitted ⟨.individual, false, g, 36⟩ true false = true :=
  ⟨rfl, rfl⟩

/-- Art. 12(3): a five-year large project authorisation needs duly justified circumstances. -/
theorem lpa_five_years (g : Date) :
    validityPermitted ⟨.global, true, g, 60⟩ true false = false ∧
      validityPermitted ⟨.global, true, g, 60⟩ false true = true :=
  ⟨rfl, rfl⟩

/-- Helper for Arts. 12(3) and 16(2): adding more months gives a later date key. -/
theorem addMonths_key_le (d : Date) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  rcases Nat.lt_or_eq_of_le h with h | h
  · simp only [Date.addMonths, Date.key]
    have := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
    have := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
    omega
  · subst h; exact Nat.le_refl _

/-- Helper for Arts. 12(3) and 16(2): adding more months gives a later date. -/
theorem addMonths_le_months {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    (addMonths_key_le d h)

/-- Art. 12(3): a longer validity period ends later (monotonicity). -/
theorem lastDay_mono {g : Date} (hg : g.Valid) {m n : Nat} (h : m ≤ n) :
    Period.lastDay g (.months m) ≤ Period.lastDay g (.months n) :=
  addMonths_le_months hg h

/-- Art. 12(4) second subparagraph: an end-use statement is required for an individual
    authorisation unless exempted; for a global one where appropriate. -/
def endUseStatementRequired (t : AuthType) (exempted appropriate : Bool) : Bool :=
  match t with
  | .individual => !exempted
  | .global => appropriate
  | _ => false

/-- Art. 12(4) third subparagraph: exporters using a global authorisation implement an ICP unless
    the authority considers it unnecessary. -/
def icpRequired (t : AuthType) (unnecessary : Bool) : Bool := t == .global && !unnecessary

/-- Art. 12(6): a national general export authorisation may be used. -/
def ngeaUsable (i : Item) (residentInIssuingState : Bool) (u : EndUse) : Bool :=
  !i.annexIISectionI && residentInIssuingState && !u.informedOf && !u.awareOf

/-- Annex II Section A Part 1 and Part 3, Art. 12(7): EU001 may be used. -/
def eu001Usable (i : Item) (dest : Option EU001Destination) (u : EndUse)
    (freeZoneInDestination prohibitedUnderArt12_7 : Bool) : Bool :=
  i.listed && !i.annexIISectionI && dest.isSome && !u.informedOf && !u.awareOf &&
    !freeZoneInDestination && !prohibitedUnderArt12_7

/-- Annex II Section A Part 3 point 3: the first use of EU001 is notified within 30 days from
    the first export (unless the Member State requires prior notification). -/
def eu001FirstUseDeadline (hol : List Date) (firstExport : Date) : Nat :=
  periodEnd hol firstExport (.days 30)

/-- Art. 12(6)(c), Annex II Section A Part 3: knowledge of an Art. 4(1) use rules out general
    authorisations. -/
theorem general_excluded_by_knowledge (i : Item) (u : EndUse) (r : Bool)
    (d : Option EU001Destination) (f p : Bool) (h : u.informedOf = true) :
    ngeaUsable i r u = false ∧ eu001Usable i d u f p = false := by
  simp [ngeaUsable, eu001Usable, h]

/-- Art. 13(2): content of a brokering authorisation. -/
structure BrokeringAuthorisation where
  /-- A set quantity of specific items. -/
  quantity : Nat
  /-- The location of the items in the originating third country. -/
  itemsLocation : Option String
  /-- The end-user. -/
  endUser : Option String
  /-- The exact location of the end-user. -/
  endUserLocation : Option String
  deriving DecidableEq, Repr

/-- Art. 13(2): a brokering authorisation identifies all four elements. -/
def BrokeringAuthorisation.wellFormed (b : BrokeringAuthorisation) : Bool :=
  decide (0 < b.quantity) && b.itemsLocation.isSome && b.endUser.isSome &&
    b.endUserLocation.isSome

/-- Art. 13(1): the Member State granting brokering and technical assistance authorisations. -/
def art13GrantingState {MS : Type} (residence : Option MS) (providedFrom : MS) : MS :=
  residence.getD providedFrom

/-! ## Consultation (Arts. 14, 16) -/

/-- Art. 14(1): consultation is required (individual authorisations only; destination outside
    Part 2 of Section A of Annex II, or any destination for Annex IV items). -/
def consultationRequired (t : AuthType) (itemsInOtherState toEU001Destination annexIV : Bool) :
    Bool :=
  t == .individual && itemsInOtherState && (!toEU001Destination || annexIV)

/-- Art. 14(1): the initial period, 10 working days. -/
def consultationDays : Nat := 10

/-- Art. 14(1): last day for objections, with an extension of `ext` working days (capped). -/
def art14Deadline (hol : List Date) (consulted : Date) (ext : Nat) : Nat :=
  workingDaysEnd hol consulted (consultationDays + min ext maxExtension)

/-- Art. 14(1): a consulted Member State's reply (the day of an objection, if any). -/
structure Reply where
  /-- Day number of the objection, if one was made. -/
  objectionDay : Option Nat
  deriving DecidableEq, Repr

/-- Art. 14(1): an objection made within the period binds; silence is no objection. -/
def Reply.binding (deadline : Nat) (r : Reply) : Bool :=
  match r.objectionDay with
  | some d => decide (d ≤ deadline)
  | none => false

/-- Art. 14(1): the applicant Member State may grant only if no binding objection. -/
def mayGrantAfterConsultation (deadline : Nat) (replies : List Reply) : Bool :=
  replies.all (fun r => !r.binding deadline)

/-- Art. 14(1): silence of every consulted Member State allows the grant. -/
theorem silence_allows (deadline : Nat) (rs : List Reply)
    (h : ∀ r ∈ rs, r.objectionDay = none) : mayGrantAfterConsultation deadline rs = true := by
  simp only [mayGrantAfterConsultation, List.all_eq_true]
  intro r hr
  simp [Reply.binding, h r hr]

/-- Art. 14(1): a timely objection blocks the grant. -/
theorem objection_blocks (deadline d : Nat) (rs : List Reply) (hd : d ≤ deadline) :
    mayGrantAfterConsultation deadline (⟨some d⟩ :: rs) = false := by
  simp [mayGrantAfterConsultation, Reply.binding, hd]

/-- Art. 14(1): the deadline is at least the 10th working day. -/
theorem art14_ge_base (hol : List Date) (c : Date) (ext : Nat) :
    workingDaysEnd hol c 10 ≤ art14Deadline hol c ext := by
  unfold art14Deadline workingDaysEnd consultationDays
  exact EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol _ (by omega)

/-- Art. 14(1): the deadline is never later than the 40th working day. -/
theorem art14_le_max (hol : List Date) (c : Date) (ext : Nat) :
    art14Deadline hol c ext ≤ workingDaysEnd hol c 40 := by
  unfold art14Deadline workingDaysEnd consultationDays maxExtension
  exact EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol _ (by omega)

/-- Art. 14(1): a longer extension gives a later (or the same) deadline. -/
theorem art14_mono (hol : List Date) (c : Date) {e1 e2 : Nat} (h : e1 ≤ e2) :
    art14Deadline hol c e1 ≤ art14Deadline hol c e2 := by
  unfold art14Deadline workingDaysEnd consultationDays maxExtension
  exact EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol _ (by omega)

/-- Art. 5(5): the review ends between the 30th and the 60th working day. -/
theorem art5_review_bounds (hol : List Date) (c : Date) (ext : Nat) :
    workingDaysEnd hol c 30 ≤ art5ReviewEnd hol c ext ∧
      art5ReviewEnd hol c ext ≤ workingDaysEnd hol c 60 := by
  unfold art5ReviewEnd workingDaysEnd art5ReviewDays maxExtension
  exact ⟨EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol _ (by omega),
    EuLaw.Competition.MergerProcedure.addWorkingDays_mono_days hol _ (by omega)⟩

/-- Art. 14(2): end of the non-binding consultations on essential security interests. -/
def art14_2End (hol : List Date) (request : Date) : Nat := workingDaysEnd hol request 10

/-- Art. 14(2): granting despite a request triggers a notification to the Commission and the
    other Member States. -/
def art14_2MustNotify (requested granted : Bool) : Bool := requested && granted

/-- Art. 15(1)-(2): the considerations for granting an authorisation or prohibiting a transit. -/
inductive Criterion where
  /-- Art. 15(1)(a): international obligations and commitments. -/
  | internationalObligations
  /-- Art. 15(1)(b): sanctions obligations (Council, OSCE, UN Security Council). -/
  | sanctions
  /-- Art. 15(1)(c): national foreign and security policy, Common Position 2008/944/CFSP. -/
  | foreignSecurityPolicy
  /-- Art. 15(1)(d): intended end-use and the risk of diversion. -/
  | endUseDiversion
  /-- Art. 15(2): the exporter's ICP (global authorisations). -/
  | icp
  deriving DecidableEq, Repr

/-- Art. 15: the considerations for an application. -/
def criteria (globalApplication : Bool) : List Criterion :=
  [.internationalObligations, .sanctions, .foreignSecurityPolicy, .endUseDiversion] ++
    (if globalApplication then [.icp] else [])

/-- Art. 15(2): the ICP is a criterion only for global authorisations. -/
theorem icp_only_global : Criterion.icp ∈ criteria true ∧ Criterion.icp ∉ criteria false := by
  decide

/-- Art. 16(1): decisions that must be notified to the other Member States and the Commission. -/
inductive Decision where
  | grant | refuse | annul | suspend | substantiallyLimit | modify | revoke
  deriving DecidableEq, Repr

/-- Art. 16(1): a refusal, annulment, suspension, substantial limitation or revocation is
    notified (a mere modification that does not substantially limit is not listed). -/
def mustNotifyDecision : Decision → Bool
  | .refuse | .annul | .suspend | .substantiallyLimit | .revoke => true
  | _ => false

/-- Art. 16(2): the `n`-th review of a denial, 3n years after its notification (reviews every
    three years, each assumed held on its last possible day). -/
def denialReviewDue (notified : Date) (n : Nat) : Date := notified.addMonths (36 * n)

/-- Art. 16(2): at the third review, the reasons for maintaining the denial are explained. -/
def explanationRequired (n : Nat) : Bool := n == 3

/-- Art. 16(2): successive reviews come in order. -/
theorem denialReview_mono {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    denialReviewDue d m ≤ denialReviewDue d n := by
  unfold denialReviewDue
  exact addMonths_le_months hd (by omega)

/-- Art. 16(5): last day for the consulted Member States to answer on essential identity. -/
def art16_5Deadline (hol : List Date) (consulted : Date) (ext : Nat) : Nat :=
  workingDaysEnd hol consulted (10 + min ext maxExtension)

/-- Art. 16(5): silence means "not essentially identical". -/
def consideredIdentical (answer : Option Bool) : Bool := answer.getD false

/-- Art. 16(5) last subparagraph: granting after an essentially identical denial must be
    notified with reasons. -/
def mustExplainGrant (granted identicalDenial : Bool) : Bool := granted && identicalDenial

/-! ## Customs (Art. 21) -/

/-- Art. 21(4): last day for the reply of the authority consulted after a suspension, 10
    working days or, at its request in exceptional circumstances, 30. -/
def art21ReplyDeadline (hol : List Date) (consulted : Date) (extended : Bool) : Nat :=
  workingDaysEnd hol consulted (if extended then 30 else 10)

/-- Art. 21(4): the items are released if the authority maintains the authorisation (or takes
    no action) or if it does not reply in time. -/
def mustRelease (deadline today : Nat) (reply : Option Bool) : Bool :=
  match reply with
  | some actionTaken => !actionTaken
  | none => decide (deadline < today)

/-! ## Delegated acts and evaluation (Arts. 18, 26) -/

/-- Art. 18(2): start of the delegation, 9 September 2021. -/
def delegationStart : Date := ⟨2021, 9, 9⟩

/-- Art. 18(2): end of the `k`-th five-year period (k = 0 for the first). -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 18(2): the report on the first period, nine months before its end. -/
def firstReportDeadline : Date := delegationStart.addMonths 51

/-- Art. 18(2): opposition to the first tacit extension, three months before the end. -/
def firstOppositionDeadline : Date := delegationStart.addMonths 57

/-- Art. 18(2): the first period ends on 9 September 2026; the report is due by 9 December
    2025 and opposition by 9 June 2026. -/
theorem art18_dates : delegationEnd 0 = ⟨2026, 9, 9⟩ ∧ firstReportDeadline = ⟨2025, 12, 9⟩ ∧
    firstOppositionDeadline = ⟨2026, 6, 9⟩ := by decide

/-- Art. 18(6): the objection period, two months, extended by two months. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 26(4): the evaluation of the Regulation takes place between these dates. -/
def evaluationWindow : Date × Date := (⟨2026, 9, 10⟩, ⟨2028, 9, 10⟩)

/-- Art. 26(4): the evaluation of Art. 5 is due after 10 September 2024. -/
def art5EvaluationAfter : Date := ⟨2024, 9, 10⟩

/-! ## Records (Art. 27) -/

/-- Art. 27(1): an exporter's record. -/
structure ExportRecord where
  /-- (a) description of the items. -/
  description : Option String
  /-- (b) quantity. -/
  quantity : Option Nat
  /-- (c) name and address of the exporter and of the consignee. -/
  exporterAndConsignee : Option String
  /-- (d) end-use and end-user, where known. -/
  endUse : Option String
  /-- Whether the end-use and end-user are known. -/
  endUseKnown : Bool
  deriving DecidableEq, Repr

/-- Art. 27(1): the record identifies (a) to (c), and (d) where known. -/
def ExportRecord.complete (r : ExportRecord) : Bool :=
  r.description.isSome && r.quantity.isSome && r.exporterAndConsignee.isSome &&
    (!r.endUseKnown || r.endUse.isSome)

/-- Art. 27(3): retention of export, brokering and technical assistance records, at least five
    years from the end of the calendar year of the export or service. -/
def exportRecordsUntil (d : Date) : Date := ⟨d.year + 5, 12, 31⟩

/-- Art. 27(4): retention of intra-Union transfer records of Annex I items, three years. -/
def transferRecordsUntil (d : Date) : Date := ⟨d.year + 3, 12, 31⟩

/-- Art. 27(3)-(4): export records are kept longer than transfer records. -/
theorem transfer_before_export (d : Date) :
    (transferRecordsUntil d).key < (exportRecordsUntil d).key := by
  simp only [transferRecordsUntil, exportRecordsUntil, Date.key]
  omega

/-- Art. 27(3): a later export is kept at least as long. -/
theorem exportRecords_mono {a b : Date} (h : a.year ≤ b.year) :
    (exportRecordsUntil a).key ≤ (exportRecordsUntil b).key := by
  simp only [exportRecordsUntil, Date.key]
  omega

/-- Art. 27(3): records end after the export (for valid dates). -/
theorem export_before_retention (d : Date) (hd : d.Valid) :
    d.key < (exportRecordsUntil d).key := by
  simp only [Date.Valid] at hd
  have := daysInMonth_le d.year d.month
  simp only [exportRecordsUntil, Date.key]
  omega

end EuLaw.Trade.DualUse
