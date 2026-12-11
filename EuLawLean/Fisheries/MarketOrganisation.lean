import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Fisheries.LandingObligation
import EuLawLean.Fisheries.TechnicalMeasures
import EuLawLean.Food.FoodInformation

/-!
# Regulation (EU) No 1379/2013: common organisation of the markets in fishery and aquaculture products

Regulation (EU) No 1379/2013 of the European Parliament and of the Council of 11 December 2013
on the common organisation of the markets in fishery and aquaculture products, amending Council
Regulations (EC) No 1184/2006 and (EC) No 1224/2009 and repealing Council Regulation (EC)
No 104/2000 (OJ L 354, 28.12.2013, p. 1), ELI <http://data.europa.eu/eli/reg/2013/1379/oj>.

Source: consolidated version 02013R1379-20241127 (27 November 2024), retrieved from CELLAR. It
includes all four amending acts recorded by CELLAR: M1 Council Regulation (EU) No 1385/2013
(Art. 35(6), Mayotte), M2 Regulation (EU) 2015/812 (Art. 28(8), Art. 47), M3 Regulation (EU)
2020/560 (Art. 8(3)(f), Art. 30 replaced, Art. 31(1) and (5)) and M4 Regulation (EU) 2024/2838
(Art. 47(1), the exception for Art. 13 of Regulation 2406/96). No amending act is later than the
consolidated version.
Pending proposals were not checked against their text; none is modelled.

Case law read in this run: C-386/18 Coöperatieve Producentenorganisatie en Beheersgroep Texel
(19 December 2019) concerns the production and marketing plans of Art. 28; its operative part
interprets Art. 66(1) of Regulation 508/2014 (EMFF support for those plans) and Art. 65(6) of
Regulation 1303/2013, not Art. 28 itself, so it does not change the model of Art. 28.

## Checked figures and rules

* Art. 2 and Annex I: the CMO covers the products of Annex I points (a) to (l); the four-digit
  headings listed in full are 0301 to 0304 (a), 0305 (b), 0306 and 0307 (c), 1604 (h) and
  1605 (i).
* Art. 6: fishery, aquaculture and joint fishery and aquaculture producer organisations.
* Art. 7(1) and (2): core objectives for fishery and aquaculture organisations; Art. 7(3): in
  addition, two or more of five listed objectives.
* Art. 8(1) to (3): the measures open to all producer organisations, to fishery and to
  aquaculture organisations; storage under Arts. 30 and 31 is Art. 8(2)(c) and 8(3)(f).
* Art. 9: associations of producer organisations are set up by recognised organisations and
  the rules for producer organisations apply to them.
* Art. 13: measures of inter-branch organisations, points (a) to (h).
* Art. 14(1): the seven recognition conditions (a) to (g); Art. 14(2): organisations
  recognised before 29 December 2013 are producer organisations under this Regulation.
* Art. 16(1): the eight recognition conditions (a) to (h) of inter-branch organisations;
  Art. 16(2): organisations established before 29 December 2013 may be recognised;
  Art. 16(3): those recognised before that date are deemed recognised.
* Art. 17: the seven principles of internal functioning (a) to (g).
* Art. 18(1): non-compliance with Arts. 14 or 16 may result in withdrawal of recognition;
  Art. 18(2) and Art. 19: organisations with members from several Member States.
* Art. 22: extension of rules of producer organisations: at least one year of existence,
  representativeness of at least 55 % (fishery, para. 2) or 40 % (aquaculture, para. 3) of the
  quantities marketed in the previous year, only measures of Art. 8(1)(a) to (c), 8(2)(a), (b)
  and 8(3)(a) to (e), for between 60 days and 12 months (para. 4).
* Art. 23: extension of rules of inter-branch organisations: at least 65 % of each of at least
  two of production, processing and marketing; measures of Art. 13(a) to (g) only; no more than
  three years.
* Art. 24: non-members may be made liable for all or part of the members' costs.
* Art. 25(3): Commission decision within one month of receipt of the notification; silence
  means authorisation. Art. 25(4): continued application if notified at least one month before
  expiry and authorised or not objected to within one month.
* Art. 26: withdrawal of authorisation where a requirement is not met.
* Art. 28(1), (2), (7), (8): content of the production and marketing plan.
* Art. 30 (as replaced by Regulation 2020/560): storage aid for Annex II products or products
  of CN 0302 (Annex I point (a)), conditions (a) to (g), including storage for at least five
  days. There is no 15 % ceiling in the text in force.
* Art. 31(2): the trigger price does not exceed 80 % of the weighted average price of the three
  years immediately preceding the year for which it is fixed.
* Art. 33 and 34: common marketing standards; products not meeting them may not be made
  available for human consumption, but may be used for fish meal, fish oil, pet food, food
  additives, pharmaceuticals or cosmetics (Art. 34(2)).
* Art. 35(1): commercial designation and scientific name, production method ("caught",
  "caught in freshwater", "farmed"), catch or farming area, fishing gear category (first column
  of Annex III), whether defrosted (with four exceptions), date of minimum durability where
  appropriate; only for Annex I points (a), (b), (c) and (e) and only for sale to the final
  consumer or a mass caterer. Art. 35(2): billboards for non-prepacked products. Art. 35(3):
  mixed products. Art. 35(4): optional exemption of small direct sales from vessels.
  Art. 35(5): stocks labelled before 13 December 2014. Art. 35(6): Mayotte retail until
  31 December 2021.
* Art. 37: national lists of commercial designations; "fish" for ingredients (para. 2).
* Art. 38(1): FAO sub-area or division plus a consumer-friendly name, map or pictogram; for
  waters other than FAO areas 27 (North-East Atlantic) and 37 (Mediterranean and Black Sea),
  the FAO area name suffices. Freshwater: body of water and country. Aquaculture: country where
  the product reached more than half its final weight or stayed more than half of the rearing
  period, or, for shellfish, underwent a final stage of at least six months.
* Art. 39: voluntary information must be clear, unambiguous and verifiable and not reduce the
  space for mandatory information; Annex III second column gives the 28 gear codes.
* Art. 41(1) and (2): conditions under which Art. 101(1) TFEU does not apply.
* Art. 36: eco-label feasibility report by 1 January 2015; Art. 48: review report by
  31 December 2022.
* Art. 46: Regulation 104/2000 repealed, its Art. 4 applying until 12 December 2014.
* Art. 47(2): minimum conservation reference sizes constitute minimum marketing sizes
  (reusing `TechnicalMeasures.belowMcrs`).
* Art. 49: in force the day after publication (29 December 2013), applicable from
  1 January 2014, Chapter IV and Art. 45 from 13 December 2014.

## Differences from figures sometimes quoted

* The Regulation sets no time limit for a decision on recognition: Art. 15 concerns financial
  support and Art. 21(1)(a) leaves the time limits to implementing acts, which were not read.
* Art. 30 in force has no ceiling of 15 % of annual quantities; the condition is a minimum
  storage period of five days (Art. 30(g)). Art. 30 is in the consolidated text, but its
  point (a) refers to the storage aid conditions of Regulation 508/2014, whose status and time
  limits were not read; whether storage aid is still available is not asserted here.

## Assumptions

* Art. 7 and 8: a joint organisation (Art. 6(3)) pursues both sets of core objectives and may
  use the measures of both Art. 8(2) and 8(3).
* Art. 22(2), (3): for a joint organisation the threshold follows the relevant product (40 % for
  a farmed product, 55 % otherwise).
* Art. 22(1)(a): the year of existence is counted to the date of the application. Periods are
  half-open: an extension running from `start` and ending before `expiry`; "between 60 days and
  12 months" means `start + 60 days <= expiry <= start + 12 months`.
* Art. 25(3): the month runs under Regulation 1182/71 (Art. 3), with the Commission's holidays
  as input. Art. 25(4): "at least one month before the expiry" means notification plus one
  month is no later than the expiry date.
* Art. 30(b): "no buyer found at the trigger price" means no offer at or above the trigger
  price. Art. 30(g): five days counted from the day of entry into storage.
* Art. 31(2): the average is weighted by quantity, over the calendar years `y - 3` to `y - 1`.
* Art. 35(1)(c): the gear category is required for every caught batch, also from freshwater.
* Art. 35(1)(e): for prepacked products the date is "appropriate" when Art. 9(1)(f) of
  Regulation 1169/2011 requires it (`FoodInformation.Food.requires`).
* Art. 35(4): the value of Art. 58(8) of Regulation 1224/2009 was not read here; it is a
  parameter (none when the Member State does not use the option).
* Art. 38(1)(a): the sub-area indication also satisfies the requirement outside areas 27 and
  37. Art. 38(1)(c): weights in grams and stays in days; any qualifying country may be given.
  "Reached more than half of its final weight" is read as the weight gained in that country
  being more than half the final weight. For shellfish, the final stage of at least six months
  is read as an additional alternative, not as the only test.
* Art. 38(1)(c) and 35(1): each batch's provenance must match its production method (caught at
  sea, caught in freshwater, farmed).
* Art. 35(1)(e): a "use by" date required by Art. 9(1)(f) and Art. 24 of Regulation 1169/2011
  is treated as satisfying point (e).
* Art. 39(2): a QR code supplements the marking or labelling and does not replace it.
* Qualitative conditions (Arts. 14, 16, 17, 28, 30(a), (c), 41) are Boolean inputs.
-/

namespace EuLaw.Fisheries.MarketOrganisation

open EuLaw.Time

/-! ## Dates, Arts. 14(2), 16(3), 36, 46, 48 and 49 -/

/-- Art. 49: publication in OJ L 354 of 28 December 2013. -/
def published : Date := ⟨2013, 12, 28⟩

/-- Art. 49, first paragraph: entry into force on the day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 49: the Regulation entered into force on 29 December 2013. -/
theorem inForce_eq : inForce = ⟨2013, 12, 29⟩ := by decide

/-- Arts. 14(2), 16(2) and 16(3): the reference date 29 December 2013. -/
def recognitionCutoff : Date := ⟨2013, 12, 29⟩

/-- Arts. 14(2) and 49: the cut-off for earlier recognitions is the date of entry into force. -/
theorem recognitionCutoff_eq_inForce : recognitionCutoff = inForce := by decide

/-- Art. 49, second paragraph: general date of application. -/
def generalApplication : Date := ⟨2014, 1, 1⟩

/-- Art. 49, second paragraph: Chapter IV (Arts. 35 to 39) and Art. 45 apply from
    13 December 2014. -/
def chapterIVApplication : Date := ⟨2014, 12, 13⟩

/-- Art. 46: Art. 4 of the repealed Regulation (EC) No 104/2000 applies until 12 December 2014. -/
def oldArt4LastDay : Date := ⟨2014, 12, 12⟩

/-- Art. 36: deadline for the eco-label feasibility report. -/
def ecoLabelReportDeadline : Date := ⟨2015, 1, 1⟩

/-- Art. 48: deadline for the Commission's review report. -/
def reviewDeadline : Date := ⟨2022, 12, 31⟩

/-- Art. 49: parts of the Regulation with distinct dates of application. -/
inductive Part where
  /-- Chapter IV, consumer information (Arts. 35 to 39). -/
  | chapterIV
  /-- Art. 45, amendments to Regulation 1224/2009. -/
  | art45
  /-- Every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 49: whether a part applies on date `d`. -/
def Part.applies (p : Part) (d : Date) : Bool :=
  match p with
  | .chapterIV | .art45 => decide (chapterIVApplication ≤ d)
  | .other => decide (generalApplication ≤ d)

/-- Art. 49: once a part applies, it keeps applying. -/
theorem Part.applies_mono (p : Part) {a b : Date} (h : a ≤ b) (ha : p.applies a = true) :
    p.applies b = true := by
  have h' : a.toDays ≤ b.toDays := h
  cases p <;> simp only [Part.applies, decide_eq_true_eq] at ha ⊢ <;> exact Nat.le_trans ha h'

/-- Arts. 46 and 49: Art. 4 of Regulation 104/2000 gives way to Chapter IV without gap or
    overlap. -/
theorem art46_handover : oldArt4LastDay.addDays 1 = chapterIVApplication := by decide

/-- Art. 49: Chapter IV applies later than the rest of the Regulation. -/
theorem chapterIV_later : generalApplication < chapterIVApplication := by decide

/-! ## Scope, Art. 2 and Annex I -/

/-- Annex I: the points (a) to (l) listing the products covered by the CMO (Art. 2). -/
inductive AnnexIPoint where
  /-- (a) CN 0301 to 0304: live, fresh, chilled or frozen fish, fillets and fish meat. -/
  | a
  /-- (b) CN 0305: dried, salted, smoked fish; flours fit for human consumption. -/
  | b
  /-- (c) CN 0306 and 0307: crustaceans, molluscs and other aquatic invertebrates. -/
  | c
  /-- (d) CN 0511 91 10 and 0511 91 90: fish waste and other products unfit for consumption. -/
  | d
  /-- (e) CN 1212 20 00: seaweeds and other algae. -/
  | e
  /-- (f) CN 1504 10 and 1504 20: fish fats and oils. -/
  | f
  /-- (g) CN 1603 00: extracts and juices. -/
  | g
  /-- (h) CN 1604: prepared or preserved fish; caviar. -/
  | h
  /-- (i) CN 1605: crustaceans and molluscs, prepared or preserved. -/
  | i
  /-- (j) CN 1902 20 10: stuffed pasta with more than 20 % fish. -/
  | j
  /-- (k) CN 2301 20 00: flours, meals and pellets unfit for human consumption. -/
  | k
  /-- (l) ex CN 2309 90 10: fish solubles. -/
  | l
  deriving DecidableEq, Repr

/-- Annex I and Art. 2: the four-digit CN headings that Annex I lists in full. Other points list
    only subheadings, which are inputs. -/
def headingPoint : Nat → Option AnnexIPoint
  | 301 | 302 | 303 | 304 => some .a
  | 305 => some .b
  | 306 | 307 => some .c
  | 1604 => some .h
  | 1605 => some .i
  | _ => none

/-- Art. 35(1): consumer information applies to points (a), (b), (c) and (e) of Annex I. -/
def AnnexIPoint.consumerInfo : AnnexIPoint → Bool
  | .a | .b | .c | .e => true
  | _ => false

/-- Art. 35(1): preserved fish (Annex I point (h)) is outside the consumer information rules of
    this Regulation (Regulation 1169/2011 still applies). -/
theorem preserved_outside_art35 : AnnexIPoint.h.consumerInfo = false ∧
    AnnexIPoint.i.consumerInfo = false := by decide

/-! ## Producer organisations, Arts. 6 to 8 -/

/-- Art. 6(1), (3): kinds of producer organisation. -/
inductive POKind where
  /-- Fishery producer organisation. -/
  | fishery
  /-- Aquaculture producer organisation. -/
  | aquaculture
  /-- Art. 6(3): joint fishery and aquaculture producer organisation. -/
  | joint
  deriving DecidableEq, Repr

/-- Art. 7(3): the additional objectives. -/
inductive ExtraObjective where
  /-- (a) improving the conditions for placing members' products on the market. -/
  | marketing
  /-- (b) improving economic returns. -/
  | returns
  /-- (c) stabilising the markets. -/
  | stabilising
  /-- (d) food supply, quality and safety, employment in coastal and rural areas. -/
  | foodSupply
  /-- (e) reducing the environmental impact of fishing. -/
  | environment
  deriving DecidableEq, Repr

/-- Art. 7(3): the list of additional objectives. -/
def allExtra : List ExtraObjective := [.marketing, .returns, .stabilising, .foodSupply, .environment]

/-- Art. 7: the objectives an organisation pursues. -/
structure Objectives where
  /-- Art. 7(1)(a) to (d), objectives of fishery producer organisations. -/
  fisheryCore : Bool
  /-- Art. 7(2)(a) to (c), objectives of aquaculture producer organisations. -/
  aquacultureCore : Bool
  /-- Art. 7(3): the additional objectives pursued. -/
  extra : List ExtraObjective
  deriving DecidableEq, Repr

/-- Art. 7(3): number of distinct additional objectives pursued. -/
def Objectives.extraCount (o : Objectives) : Nat := allExtra.countP fun x => o.extra.contains x

/-- Art. 7(1) to (3): the objectives required by kind, plus two or more additional ones. -/
def Objectives.adequate (k : POKind) (o : Objectives) : Bool :=
  let core := match k with
    | .fishery => o.fisheryCore
    | .aquaculture => o.aquacultureCore
    | .joint => o.fisheryCore && o.aquacultureCore
  core && decide (2 ≤ o.extraCount)

/-- Art. 7(3): repeating one additional objective does not count twice. -/
theorem extraCount_le_five (o : Objectives) : o.extraCount ≤ 5 := by
  unfold Objectives.extraCount
  exact List.countP_le_length

/-- Art. 8: measures deployable by producer organisations. -/
inductive POMeasure where
  /-- Art. 8(1)(a) adjusting production to market requirements. -/
  | adjustProduction
  /-- Art. 8(1)(b) channelling supply and marketing. -/
  | channelSupply
  /-- Art. 8(1)(c) promoting members' products. -/
  | promoteProducts
  /-- Art. 8(1)(d) controlling members' compliance. -/
  | controlMembers
  /-- Art. 8(1)(e) vocational training. -/
  | training
  /-- Art. 8(1)(f) reducing environmental impact. -/
  | reduceImpact
  /-- Art. 8(1)(g) information and communication technology. -/
  | ict
  /-- Art. 8(1)(h) consumer access to information. -/
  | consumerAccess
  /-- Art. 8(2)(a) collective planning of fishing activities. -/
  | planFishing
  /-- Art. 8(2)(b) avoiding and minimising unwanted catches. -/
  | unwantedCatches
  /-- Art. 8(2)(c) temporary storage of fishery products. -/
  | fisheryStorage
  /-- Art. 8(3)(a) promoting sustainable aquaculture. -/
  | sustainableAquaculture
  /-- Art. 8(3)(b) collecting market information. -/
  | marketInformation
  /-- Art. 8(3)(c) collecting environmental information. -/
  | environmentalInformation
  /-- Art. 8(3)(d) planning aquaculture activities. -/
  | planAquaculture
  /-- Art. 8(3)(e) supporting programmes for professionals. -/
  | supportProgrammes
  /-- Art. 8(3)(f) temporary storage of aquaculture products. -/
  | aquacultureStorage
  deriving DecidableEq, Repr

/-- Art. 8(1) to (3): measures available to each kind of producer organisation. -/
def POMeasure.availableTo (k : POKind) : POMeasure → Bool
  | .planFishing | .unwantedCatches | .fisheryStorage => k != .aquaculture
  | .sustainableAquaculture | .marketInformation | .environmentalInformation
  | .planAquaculture | .supportProgrammes | .aquacultureStorage => k != .fishery
  | _ => true

/-- Art. 22(1)(b): measures whose rules may be extended to non-members: Art. 8(1)(a) to (c),
    8(2)(a), (b) and 8(3)(a) to (e). -/
def POMeasure.extendable : POMeasure → Bool
  | .adjustProduction | .channelSupply | .promoteProducts => true
  | .planFishing | .unwantedCatches => true
  | .sustainableAquaculture | .marketInformation | .environmentalInformation
  | .planAquaculture | .supportProgrammes => true
  | _ => false

/-- Art. 22(1)(b): storage (Art. 8(2)(c), 8(3)(f)) and internal control (Art. 8(1)(d)) can never
    be extended to non-members. -/
theorem storage_not_extendable : POMeasure.fisheryStorage.extendable = false ∧
    POMeasure.aquacultureStorage.extendable = false ∧
    POMeasure.controlMembers.extendable = false := by decide

/-! ## Recognition, Arts. 9, 13, 14, 16 to 19 -/

/-- Art. 17(a) to (g): principles of internal functioning of producer and inter-branch
    organisations. -/
structure InternalRules where
  /-- (a) members comply with the organisation's rules. -/
  membersComply : Bool
  /-- (b) non-discrimination among members. -/
  nonDiscrimination : Bool
  /-- (c) financial contributions from members. -/
  contributions : Bool
  /-- (d) democratic functioning. -/
  democratic : Bool
  /-- (e) effective, dissuasive and proportionate penalties. -/
  penalties : Bool
  /-- (f) rules on admission and withdrawal. -/
  membershipRules : Bool
  /-- (g) accounting and budgetary rules. -/
  accountingRules : Bool
  deriving DecidableEq, Repr

/-- Art. 17: all seven principles are met. -/
def InternalRules.ok (r : InternalRules) : Bool :=
  r.membersComply && r.nonDiscrimination && r.contributions && r.democratic && r.penalties &&
    r.membershipRules && r.accountingRules

/-- Art. 14(1): an application for recognition as a producer organisation. -/
structure POApplication where
  /-- Art. 14(1) and 6(1): a group set up on the initiative of producers. -/
  producerInitiative : Bool
  /-- Art. 6: kind of organisation. -/
  kind : POKind
  /-- Art. 14(1)(a) with Art. 17. -/
  rules : InternalRules
  /-- Art. 14(1)(b): sufficiently economically active (members or marketable volume). -/
  economicallyActive : Bool
  /-- Art. 14(1)(c): legal personality, establishment and official headquarters in the Member
      State. -/
  seatInMemberState : Bool
  /-- Art. 14(1)(d) with Art. 7: objectives. -/
  objectives : Objectives
  /-- Art. 14(1)(e): compliance with the competition rules of Chapter V. -/
  competitionRules : Bool
  /-- Art. 14(1)(f): no abuse of a dominant position. -/
  noAbuse : Bool
  /-- Art. 14(1)(g): details of membership, governance and funding provided. -/
  disclosure : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1): the Member State may recognise the group (recognition is discretionary). -/
def POApplication.mayRecognise (a : POApplication) : Bool :=
  a.producerInitiative && a.rules.ok && a.economicallyActive && a.seatInMemberState &&
    a.objectives.adequate a.kind && a.competitionRules && a.noAbuse && a.disclosure

/-- Art. 14(1)(d) with Art. 7(3): an organisation pursuing fewer than two additional objectives
    cannot be recognised. -/
theorem mayRecognise_needs_two_extra (a : POApplication) (h : a.objectives.extraCount < 2) :
    a.mayRecognise = false := by
  have h2 : decide (2 ≤ a.objectives.extraCount) = false := by simp; omega
  simp [POApplication.mayRecognise, Objectives.adequate, h2]

/-- Art. 14(1)(a) with Art. 17: an organisation without the internal principles cannot be
    recognised. -/
theorem mayRecognise_needs_rules (a : POApplication) (h : a.rules.ok = false) :
    a.mayRecognise = false := by
  simp [POApplication.mayRecognise, h]

/-- Art. 14(2): an organisation recognised before 29 December 2013 is a producer organisation
    under this Regulation, without a new decision. -/
def poDeemed (recognisedOn : Date) : Bool := decide (recognisedOn < recognitionCutoff)

/-- Art. 13: measures deployable by inter-branch organisations. -/
inductive IBOMeasure where
  /-- (a) standard contracts. -/
  | standardContracts
  /-- (b) promotion of Union products. -/
  | promote
  /-- (c) stricter production and marketing rules. -/
  | stricterRules
  /-- (d) quality, transparency, training. -/
  | quality
  /-- (e) research and market studies. -/
  | research
  /-- (f) information for sustainable supplies. -/
  | supplies
  /-- (g) promoting species from sustainable stocks that are not widely consumed. -/
  | promoteSpecies
  /-- (h) controlling members' compliance. -/
  | controlMembers
  deriving DecidableEq, Repr

/-- Art. 23(1)(b): only the measures of Art. 13(a) to (g) may be extended. -/
def IBOMeasure.extendable : IBOMeasure → Bool
  | .controlMembers => false
  | _ => true

/-- Art. 16(1): an application for recognition as an inter-branch organisation. -/
structure IBOApplication where
  /-- Art. 16(1): established on the territory of the Member State. -/
  onTerritory : Bool
  /-- Art. 16(1)(a) with Art. 17. -/
  rules : InternalRules
  /-- Art. 16(1)(b): significant share of production activity. -/
  significantProduction : Bool
  /-- Art. 16(1)(b): significant share of processing activity. -/
  significantProcessing : Bool
  /-- Art. 16(1)(b): significant share of marketing activity. -/
  significantMarketing : Bool
  /-- Art. 16(1)(c): the organisation is itself engaged in production, processing or marketing. -/
  engagedItself : Bool
  /-- Art. 16(1)(d): legal personality, establishment and headquarters. -/
  seatInMemberState : Bool
  /-- Art. 16(1)(e): capable of pursuing the objectives of Art. 12. -/
  capable : Bool
  /-- Art. 16(1)(f): takes into account the interest of consumers. -/
  consumerInterest : Bool
  /-- Art. 16(1)(g): hinders the sound operation of the CMO. -/
  hindersCMO : Bool
  /-- Art. 16(1)(h): complies with the competition rules of Chapter V. -/
  competitionRules : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): the Member State may recognise the group. Point (b) requires production and at
    least one of processing or marketing. -/
def IBOApplication.mayRecognise (a : IBOApplication) : Bool :=
  a.onTerritory && a.rules.ok && a.significantProduction &&
    (a.significantProcessing || a.significantMarketing) && !a.engagedItself &&
    a.seatInMemberState && a.capable && a.consumerInterest && !a.hindersCMO &&
    a.competitionRules

/-- Art. 16(1)(c): an organisation engaged itself in production cannot be an inter-branch
    organisation. -/
theorem ibo_not_engaged (a : IBOApplication) (h : a.engagedItself = true) :
    a.mayRecognise = false := by
  simp [IBOApplication.mayRecognise, h]

/-- Arts. 16(2) and 16(3): standing of an inter-branch organisation. -/
inductive IBOStanding where
  /-- Art. 16(3): recognised before 29 December 2013, deemed recognised. -/
  | deemed
  /-- Art. 16(1) or (2): may be recognised at the Member State's discretion. -/
  | mayBeRecognised
  /-- The conditions are not met. -/
  | notRecognisable
  deriving DecidableEq, Repr

/-- Arts. 16(1) to (3): standing given an earlier recognition, if any. Art. 16(2) (established
    before 29 December 2013 but not recognised) requires the same compliance as Art. 16(1). -/
def iboStanding (earlier : Option Date) (a : IBOApplication) : IBOStanding :=
  match earlier with
  | some r => if r < recognitionCutoff then .deemed
              else if a.mayRecognise then .mayBeRecognised else .notRecognisable
  | none => if a.mayRecognise then .mayBeRecognised else .notRecognisable

/-- Art. 16(3): an earlier recognition is kept automatically, even where the Art. 16(1)
    conditions would not be met today (Art. 18 checks may then lead to withdrawal). -/
theorem ibo_deemed_automatic (r : Date) (h : r < recognitionCutoff) (a : IBOApplication) :
    iboStanding (some r) a = .deemed := by
  simp [iboStanding, h]

/-- Art. 18(1) and Art. 28(7): a finding of non-compliance with the recognition conditions or
    with Art. 28 may result in withdrawal of recognition; compliance never does. -/
def mayWithdrawRecognition (compliesRecognition compliesPlan : Bool) : Bool :=
  !compliesRecognition || !compliesPlan

/-- Art. 18(2) and Art. 19: the members (identified by Member State) come from more than one
    Member State; administrative cooperation and the allocation rules of Art. 16 of Regulation
    1380/2013 then apply. -/
def multinational : List Nat → Bool
  | [] => false
  | m :: ms => ms.any (· != m)

/-- Art. 9(1): an association of producer organisations is set up on the initiative of
    recognised producer organisations (Art. 9(2): the rules for producer organisations apply to
    it). -/
def associationMayBeEstablished (membersRecognised : List Bool) : Bool :=
  !membersRecognised.isEmpty && membersRecognised.all id

/-! ## Extension of rules, Arts. 22 to 26 -/

/-- Art. 22(2), (3): representativeness threshold in basis points: 55 % for fishery and 40 %
    for aquaculture organisations; for a joint organisation it follows the product. -/
def poThresholdBp (k : POKind) (farmedProduct : Bool) : Nat :=
  match k with
  | .fishery => 5500
  | .aquaculture => 4000
  | .joint => if farmedProduct then 4000 else 5500

/-- Art. 22(2), (3): the threshold lies between 40 % and 55 %. -/
theorem poThreshold_bounds (k : POKind) (f : Bool) :
    4000 ≤ poThresholdBp k f ∧ poThresholdBp k f ≤ 5500 := by
  cases k <;> cases f <;> decide

/-- Art. 22(4): the extended rules apply for between 60 days and 12 months. -/
def poExtensionPeriodOk (start expiry : Date) : Bool :=
  decide (start.addDays 60 ≤ expiry) && decide (expiry ≤ start.addMonths 12)

/-- Art. 22(1): a request to extend the rules of a producer organisation. -/
structure POExtension where
  /-- Art. 6: kind of organisation. -/
  kind : POKind
  /-- The relevant product is an aquaculture product. -/
  farmedProduct : Bool
  /-- Date of establishment of the organisation. -/
  established : Date
  /-- Date of the application to the competent national authorities. -/
  applied : Date
  /-- Art. 22(2), (3): share of the quantities of the product marketed in the area in the
      previous year, in basis points. -/
  shareBp : Nat
  /-- Art. 22(1)(a): representative, where relevant, of the small-scale and artisanal sector. -/
  smallScaleRepresented : Bool
  /-- Art. 22(1)(b): measures concerned. -/
  measures : List POMeasure
  /-- Art. 22(1)(c): competition rules complied with. -/
  competitionRules : Bool
  /-- Art. 22(4): first day of application of the extended rules. -/
  start : Date
  /-- Art. 22(4): first day on which they no longer apply. -/
  expiry : Date
  deriving DecidableEq, Repr

/-- Art. 22(1)(a): established for at least one year. -/
def POExtension.oneYear (e : POExtension) : Bool := decide (e.established.addMonths 12 ≤ e.applied)

/-- Art. 22(1)(a), (2), (3): representative of production and marketing. -/
def POExtension.representative (e : POExtension) : Bool :=
  decide (poThresholdBp e.kind e.farmedProduct ≤ e.shareBp) && e.smallScaleRepresented

/-- Art. 22: the Member State may extend the rules. -/
def POExtension.eligible (e : POExtension) : Bool :=
  e.oneYear && e.representative &&
    e.measures.all (fun m => m.extendable && m.availableTo e.kind) &&
    e.competitionRules && poExtensionPeriodOk e.start e.expiry

/-- Art. 22(2), (3): a larger market share keeps an organisation representative. -/
theorem representative_mono (e : POExtension) {s : Nat} (hs : e.shareBp ≤ s)
    (h : e.representative = true) : ({ e with shareBp := s }).representative = true := by
  simp only [POExtension.representative, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨Nat.le_trans h.1 hs, h.2⟩

/-- Art. 23(1)(a): at least 65 %, in basis points. -/
def atLeast65 (x : Nat) : Bool := decide (6500 ≤ x)

/-- Art. 23(1)(a): at least 65 % of each of at least two of production, processing and
    marketing. -/
def coversTwoOfThree (production processing marketing : Nat) : Bool :=
  (atLeast65 production && atLeast65 processing) || (atLeast65 production && atLeast65 marketing) ||
    (atLeast65 processing && atLeast65 marketing)

/-- Art. 23(1)(a): higher shares never remove coverage. -/
theorem coversTwoOfThree_mono {p q m p' q' m' : Nat} (hp : p ≤ p') (hq : q ≤ q') (hm : m ≤ m')
    (h : coversTwoOfThree p q m = true) : coversTwoOfThree p' q' m' = true := by
  simp only [coversTwoOfThree, atLeast65, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  omega

/-- Art. 23(1)(a), non-vacuity: 65 % of production and processing suffices. -/
theorem coversTwoOfThree_witness : coversTwoOfThree 6500 6500 0 = true := by decide

/-- Art. 23(1)(a): full coverage of a single activity is not enough. -/
theorem single_activity_insufficient : coversTwoOfThree 10000 6499 6499 = false := by decide

/-- Art. 23: a request to extend the rules of an inter-branch organisation. -/
structure IBOExtension where
  /-- Art. 23(1)(a): share of production in the previous year, in basis points. -/
  productionBp : Nat
  /-- Share of processing, in basis points. -/
  processingBp : Nat
  /-- Share of marketing, in basis points. -/
  marketingBp : Nat
  /-- Art. 23(1)(b): measures concerned. -/
  measures : List IBOMeasure
  /-- Art. 23(1)(b): no damage to other operators. -/
  noDamage : Bool
  /-- First day of application. -/
  start : Date
  /-- First day on which the rules no longer apply. -/
  expiry : Date
  deriving DecidableEq, Repr

/-- Art. 23: the Member State may extend the rules, for no more than three years (Art. 23(2)). -/
def IBOExtension.eligible (e : IBOExtension) : Bool :=
  coversTwoOfThree e.productionBp e.processingBp e.marketingBp &&
    e.measures.all IBOMeasure.extendable && e.noDamage &&
    decide (e.start ≤ e.expiry) && decide (e.expiry ≤ e.start.addMonths 36)

/-- Art. 24: non-members may be made liable for the equivalent of all or part of the costs
    paid by members, never more. -/
def liabilityLawful (chargedCents memberCostsCents : Nat) : Bool :=
  decide (chargedCents ≤ memberCostsCents)

/-- Art. 25(3): last day (day number) for the Commission's decision, one month from receipt of
    the notification, computed under Regulation 1182/71. -/
def decisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  Reg1182_71.periodEnd hol receipt (.months 1)

/-- Art. 25(3): the deadline is never earlier than the same date one month later. -/
theorem decisionDeadline_ge (hol : List Date) (receipt : Date) :
    (receipt.addMonths 1).toDays ≤ decisionDeadline hol receipt :=
  Reg1182_71.lastDay_le_periodEnd hol receipt (.months 1)

/-- Art. 25(3): state of the Commission's authorisation. -/
inductive Authorisation where
  /-- Authorised, expressly or by silence. -/
  | authorised
  /-- Refused within the time limit. -/
  | refused
  /-- Within the month, no decision yet. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 25(3): outcome on `asOf`, given the Commission's decision (date and whether it
    authorises), if any. A decision after the month is too late: the extension is then deemed
    authorised. -/
def authorisation (hol : List Date) (receipt asOf : Date) (decision : Option (Date × Bool)) :
    Authorisation :=
  let dl := decisionDeadline hol receipt
  match decision with
  | some (d, ok) =>
    if d.toDays ≤ dl ∧ d.toDays ≤ asOf.toDays then (if ok then .authorised else .refused)
    else if dl < asOf.toDays then .authorised else .pending
  | none => if dl < asOf.toDays then .authorised else .pending

/-- Art. 25(3): silence for one month means authorisation. -/
theorem silence_authorises (hol : List Date) (receipt asOf : Date)
    (h : decisionDeadline hol receipt < asOf.toDays) :
    authorisation hol receipt asOf none = .authorised := by
  simp [authorisation, h]

/-- Art. 25(3): a refusal adopted after the month has no effect. -/
theorem late_refusal_ineffective (hol : List Date) (receipt asOf d : Date)
    (hd : decisionDeadline hol receipt < d.toDays) (h : d.toDays ≤ asOf.toDays) :
    authorisation hol receipt asOf (some (d, false)) = .authorised := by
  have h1 : ¬ (d.toDays ≤ decisionDeadline hol receipt ∧ d.toDays ≤ asOf.toDays) := by omega
  have h2 : decisionDeadline hol receipt < asOf.toDays := by omega
  simp only [authorisation, h1, h2, ite_false, ite_true]

/-- Art. 25(2): conditions for the Commission to authorise the extension. -/
def commissionMayAuthorise (art22or23 competition freeTrade art39TFEU : Bool) : Bool :=
  art22or23 && competition && freeTrade && art39TFEU

/-- Art. 25(4): continued application after the initial period: notified at least one month
    before the expiry and not objected to (or authorised) within one month of receipt. -/
def continuationOk (expiry notified : Date) (objected : Bool) : Bool :=
  decide (notified.addMonths 1 ≤ expiry) && !objected

/-- Art. 26: the Commission may withdraw the authorisation where a requirement is not met. -/
def mayWithdrawAuthorisation (requirementsMet : Bool) : Bool := !requirementsMet

/-! ## Production and marketing plan, Art. 28 -/

/-- Art. 28(1), (2) and (8): a production and marketing plan. -/
structure ProductionMarketingPlan where
  /-- Art. 28(1): covers at least the main marketed species. -/
  coversMainSpecies : Bool
  /-- Art. 28(2)(a) production programme. -/
  productionProgramme : Bool
  /-- Art. 28(2)(b) marketing strategy. -/
  marketingStrategy : Bool
  /-- Art. 28(2)(c) measures contributing to Art. 7. -/
  contributionMeasures : Bool
  /-- Art. 28(2)(d) special anticipatory measures. -/
  anticipatoryMeasures : Bool
  /-- Art. 28(2)(e) penalties. -/
  penalties : Bool
  /-- Art. 28(8): landings below the MCRS do not lead to targeted catching. -/
  undersizedSafeguard : Bool
  deriving DecidableEq, Repr

/-- Art. 28(1), (2), (8): the plan has the required content. -/
def ProductionMarketingPlan.complete (p : ProductionMarketingPlan) : Bool :=
  p.coversMainSpecies && p.productionProgramme && p.marketingStrategy &&
    p.contributionMeasures && p.anticipatoryMeasures && p.penalties && p.undersizedSafeguard

/-! ## Storage mechanism, Arts. 30 and 31 -/

/-- Art. 30(d): methods of stabilisation or processing. -/
inductive Stabilisation where
  /-- Freezing, on board or on land. -/
  | freezing
  /-- Salting. -/
  | salting
  /-- Drying. -/
  | drying
  /-- Marinating. -/
  | marinating
  /-- Where relevant, boiling and pasteurisation. -/
  | boilingPasteurisation
  deriving DecidableEq, Repr

/-- Art. 30, chapeau: Annex II products, or products of CN 0302 (Annex I point (a)). -/
def storableProduct (annexII : Bool) (point : Option AnnexIPoint) (cnHeading : Nat) : Bool :=
  annexII || (point == some .a && cnHeading == 302)

/-- Art. 30(b): no buyer found at the trigger price (no offer at or above it). -/
def noBuyerAtTrigger (bestOfferCents : Option Nat) (triggerCents : Nat) : Bool :=
  match bestOfferCents with
  | none => true
  | some o => decide (o < triggerCents)

/-- Art. 30(g): stored for at least five days. -/
def fiveDays (stored released : Date) : Bool := decide (stored.addDays 5 ≤ released)

/-- Art. 30: a storage operation for which a producer organisation seeks support. -/
structure StorageOperation where
  /-- Listed in Annex II. -/
  annexII : Bool
  /-- Annex I point. -/
  point : Option AnnexIPoint
  /-- Four-digit CN heading (302 for 0302). -/
  cnHeading : Nat
  /-- Art. 30(a): conditions of Regulation 508/2014 (not modelled here). -/
  emffConditions : Bool
  /-- Art. 30(b): placed on the market by the producer organisation. -/
  placedByPO : Bool
  /-- Art. 30(b): best offer received, in cents per kg. -/
  bestOfferCents : Option Nat
  /-- Art. 31: trigger price, in cents per kg. -/
  triggerCents : Nat
  /-- Art. 30(c): a common marketing standard applies. -/
  standardApplies : Bool
  /-- Art. 30(c): the standard is met. -/
  meetsStandard : Bool
  /-- Art. 30(c): adequate quality for human consumption. -/
  fitForHumanConsumption : Bool
  /-- Art. 30(d): stabilisation method. -/
  method : Option Stabilisation
  /-- Art. 30(e): aquaculture product. -/
  aquaculture : Bool
  /-- Art. 30(e): stored alive. -/
  storedAlive : Bool
  /-- Art. 30(f): later reintroduced into the market for human consumption. -/
  reintroduced : Bool
  /-- Art. 30(g): entry into storage. -/
  stored : Date
  /-- Art. 30(g): release from storage. -/
  released : Date
  deriving DecidableEq, Repr

/-- Art. 30: the operation may receive financial support. -/
def StorageOperation.eligible (s : StorageOperation) : Bool :=
  storableProduct s.annexII s.point s.cnHeading && s.emffConditions && s.placedByPO &&
    noBuyerAtTrigger s.bestOfferCents s.triggerCents &&
    (!s.standardApplies || s.meetsStandard) && s.fitForHumanConsumption && s.method.isSome &&
    !(s.aquaculture && s.storedAlive) && s.reintroduced && fiveDays s.stored s.released

/-- Art. 30(e): aquaculture products stored alive are never supported. -/
theorem storage_not_alive (s : StorageOperation) (ha : s.aquaculture = true)
    (hl : s.storedAlive = true) : s.eligible = false := by
  simp [StorageOperation.eligible, ha, hl]

/-- Art. 30(g): a later release keeps the five-day condition. -/
theorem fiveDays_mono {s r r' : Date} (h : r ≤ r') (h5 : fiveDays s r = true) :
    fiveDays s r' = true := by
  have h' : r.toDays ≤ r'.toDays := h
  simp only [fiveDays, decide_eq_true_eq] at h5 ⊢
  exact Nat.le_trans h5 h'

/-- Art. 31(2): a price observation in the area of activity of the producer organisation. -/
structure PriceRecord where
  /-- Calendar year. -/
  year : Nat
  /-- Price in cents per kg. -/
  priceCents : Nat
  /-- Quantity in kg. -/
  quantityKg : Nat
  deriving DecidableEq, Repr

/-- Art. 31(2): the observation falls in the three years immediately preceding year `y`. -/
def inReference (y : Nat) (r : PriceRecord) : Bool := decide (y ≤ r.year + 3 ∧ r.year < y)

/-- Art. 31(2): total quantity in the reference years. -/
def refQuantity (y : Nat) (rs : List PriceRecord) : Nat :=
  ((rs.filter (inReference y)).map (·.quantityKg)).sum

/-- Art. 31(2): total value (cents) in the reference years. -/
def refValue (y : Nat) (rs : List PriceRecord) : Nat :=
  ((rs.filter (inReference y)).map fun r => r.priceCents * r.quantityKg).sum

/-- Art. 31(2): the trigger price for year `y` does not exceed 80 % of the weighted average
    price of the three preceding years (compared by cross-multiplication, no rounding). -/
def triggerPriceOk (y : Nat) (rs : List PriceRecord) (p : Nat) : Bool :=
  decide (0 < refQuantity y rs) && decide (p * 100 * refQuantity y rs ≤ 80 * refValue y rs)

/-- Art. 31(2), non-vacuity: with 2023 to 2025 prices of 2.00, 2.50 and 3.00 EUR/kg on 100,
    100 and 200 kg, a trigger price of 2.10 EUR/kg is exactly 80 % of the weighted average. -/
theorem triggerPriceOk_witness :
    triggerPriceOk 2026 [⟨2023, 200, 100⟩, ⟨2024, 250, 100⟩, ⟨2025, 300, 200⟩] 210 = true ∧
    triggerPriceOk 2026 [⟨2023, 200, 100⟩, ⟨2024, 250, 100⟩, ⟨2025, 300, 200⟩] 211 = false := by
  decide

/-- Art. 31(2): a lower trigger price is also allowed. -/
theorem triggerPriceOk_antitone {y : Nat} {rs : List PriceRecord} {p p' : Nat} (hp : p' ≤ p)
    (h : triggerPriceOk y rs p = true) : triggerPriceOk y rs p' = true := by
  simp only [triggerPriceOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hp)) h.2⟩

/-! ## Marketing standards, Arts. 33, 34 and 47 -/

/-- Arts. 33, 34 and 47: a lot of fishery products. -/
structure Lot where
  /-- Annex I point. -/
  point : AnnexIPoint
  /-- Art. 33(1), 47(1): a common marketing standard applies (Regulations 2136/89, 1536/92,
      2406/96). -/
  standardLaidDown : Bool
  /-- The standard is met. -/
  meetsStandard : Bool
  /-- Art. 47(2): the minimum conservation reference size (Regulation 2019/1241). -/
  mcrs : EuLaw.Fisheries.TechnicalMeasures.Mcrs
  /-- Sizes measured. -/
  measured : List (EuLaw.Fisheries.TechnicalMeasures.Measure × Nat)
  deriving DecidableEq, Repr

/-- Art. 47(2): below the MCRS, hence below the minimum marketing size. -/
def Lot.belowMinimumSize (l : Lot) : Bool :=
  EuLaw.Fisheries.TechnicalMeasures.belowMcrs l.mcrs l.measured

/-- Art. 34(1) and 47(2): the lot may be made available on the Union market for human
    consumption. -/
def Lot.forHumanConsumption (l : Lot) : Bool :=
  !(l.standardLaidDown && !l.meetsStandard) && !l.belowMinimumSize

/-- Art. 34(2): every landed product may be used for purposes other than direct human
    consumption (fish meal, fish oil, pet food, food additives, pharmaceuticals, cosmetics).
    Return to the sea and live bait are governed by Art. 15 of Regulation 1380/2013. -/
def Lot.useAllowed (l : Lot) (u : EuLaw.Fisheries.LandingObligation.Use) : Bool :=
  match u with
  | .directHumanConsumption => l.forHumanConsumption
  | _ => true

/-- Arts. 34 and 47(2), consistent with Art. 15(11) of Regulation 1380/2013: an undersized
    lot is never for direct human consumption under either Regulation. -/
theorem undersized_consistent (a : EuLaw.Fisheries.LandingObligation.Area)
    (s : EuLaw.Fisheries.LandingObligation.Species) (l : Lot) (h : l.belowMinimumSize = true) :
    l.useAllowed .directHumanConsumption = false ∧
    EuLaw.Fisheries.LandingObligation.useLawful a s false true .directHumanConsumption = false :=
  ⟨by simp [Lot.useAllowed, Lot.forHumanConsumption, h],
   EuLaw.Fisheries.LandingObligation.undersize_not_for_consumption a s false⟩

/-- Art. 34(2), consistent with Art. 15(11) of Regulation 1380/2013: an undersized lot of a
    species under the landing obligation may become fish meal under both Regulations. -/
theorem undersized_fishmeal (a : EuLaw.Fisheries.LandingObligation.Area)
    (s : EuLaw.Fisheries.LandingObligation.Species) (l : Lot)
    (hs : EuLaw.Fisheries.LandingObligation.subject a s = true) :
    l.useAllowed .fishMeal = true ∧
    EuLaw.Fisheries.LandingObligation.useLawful a s false true .fishMeal = true := by
  constructor
  · rfl
  · simp [EuLaw.Fisheries.LandingObligation.useLawful, hs]

/-! ## Consumer information, Arts. 35, 37, 38 and 39 -/

/-- Art. 35(1)(b): production method. -/
inductive Method where
  /-- "caught" (at sea). -/
  | caught
  /-- "caught in freshwater". -/
  | caughtFreshwater
  /-- "farmed". -/
  | farmed
  deriving DecidableEq, Repr

/-- Art. 35(1)(b): the words used on the label. -/
def Method.words : Method → String
  | .caught => "caught"
  | .caughtFreshwater => "caught in freshwater"
  | .farmed => "farmed"

/-- Annex III, first column: the categories of fishing gear. -/
inductive GearCategory where
  /-- Seines. -/
  | seines
  /-- Trawls. -/
  | trawls
  /-- Gillnets and similar nets. -/
  | gillnets
  /-- Surrounding nets and lift nets. -/
  | surroundingLiftNets
  /-- Hooks and lines. -/
  | hooksLines
  /-- Dredges. -/
  | dredges
  /-- Pots and traps. -/
  | potsTraps
  deriving DecidableEq, Repr

/-- Annex III: the gear codes (second column) with their category (first column). -/
def annexIII : List (String × GearCategory) :=
  [("SB", .seines), ("SDN", .seines), ("SSC", .seines), ("SPR", .seines),
   ("TBB", .trawls), ("OTB", .trawls), ("PTB", .trawls), ("OTM", .trawls), ("PTM", .trawls),
   ("OTT", .trawls),
   ("GNS", .gillnets), ("GND", .gillnets), ("GNC", .gillnets), ("GTR", .gillnets),
   ("GTN", .gillnets),
   ("PS", .surroundingLiftNets), ("LA", .surroundingLiftNets), ("LNB", .surroundingLiftNets),
   ("LNS", .surroundingLiftNets),
   ("LHP", .hooksLines), ("LHM", .hooksLines), ("LLS", .hooksLines), ("LLD", .hooksLines),
   ("LTL", .hooksLines),
   ("DRB", .dredges), ("DRH", .dredges), ("HMD", .dredges),
   ("FPO", .potsTraps)]

/-- Annex III: 28 gear codes. -/
theorem annexIII_length : annexIII.length = 28 := rfl

/-- Annex III: every category has at least one gear code. -/
theorem annexIII_every_category (c : GearCategory) : annexIII.any (·.2 == c) = true := by
  cases c <;> rfl

/-- Annex III and Art. 39(1)(c): category of a gear code. -/
def gearCategoryOf (code : String) : Option GearCategory :=
  (annexIII.find? (·.1 == code)).map (·.2)

/-- Art. 38(1)(a): FAO major fishing areas 27 (North-East Atlantic) and 37 (Mediterranean and
    Black Sea), where the sub-area or division must be named. -/
def subAreaRequired (fao : Nat) : Bool := fao == 27 || fao == 37

/-- Art. 38(1)(c): a stage of rearing of an aquaculture product. -/
structure RearingStage where
  /-- Member State or third country. -/
  country : String
  /-- First day of the stage. -/
  stageStart : Date
  /-- First day after the stage. -/
  stageStop : Date
  /-- Weight gained during the stage, in grams. -/
  gainG : Nat
  deriving DecidableEq, Repr

/-- Art. 38(1)(c): length of a stage, in days. -/
def RearingStage.days (s : RearingStage) : Nat := s.stageStop.toDays - s.stageStart.toDays

/-- Art. 35(1)(c) and 38(1): where a batch was caught or farmed. -/
inductive Provenance where
  /-- Caught at sea in FAO major area `fao`, sub-area or division `subArea` (e.g. "27.4.b"). -/
  | sea (fao : Nat) (subArea : String)
  /-- Caught in freshwater: body of water and country of provenance. -/
  | freshwater (waterBody : String) (country : String)
  /-- Farmed: initial weight (grams), rearing stages in order, shellfish or not. -/
  | farmed (initialG : Nat) (stages : List RearingStage) (shellfish : Bool)
  deriving DecidableEq, Repr

/-- Art. 38(1)(c): weight gained in country `c`. -/
def gainIn (c : String) (st : List RearingStage) : Nat :=
  ((st.filter (·.country == c)).map (·.gainG)).sum

/-- Art. 38(1)(c): days spent in country `c`. -/
def daysIn (c : String) (st : List RearingStage) : Nat :=
  ((st.filter (·.country == c)).map (·.days)).sum

/-- Art. 38(1)(c): `c` may be indicated: more than half of the final weight reached there, more
    than half of the rearing period spent there, or, for shellfish, a final stage there of at
    least six months. -/
def qualifyingCountry (initialG : Nat) (st : List RearingStage) (shellfish : Bool) (c : String) :
    Bool :=
  let finalG := initialG + (st.map (·.gainG)).sum
  let total := (st.map (·.days)).sum
  decide (finalG < 2 * gainIn c st) || decide (total < 2 * daysIn c st) ||
    (shellfish && match st.getLast? with
      | some s => s.country == c && decide (s.stageStart.addMonths 6 ≤ s.stageStop)
      | none => false)

/-- Helper for Art. 38(1)(c): two countries cannot each account for more than half of the
    same total when their shares add up to at most the total. -/
theorem majority_unique {a b t : Nat} (hab : a + b ≤ t) (ha : t < 2 * a) : ¬ t < 2 * b := by
  omega

/-- Art. 38(1): the area shown on the label. -/
inductive AreaShown where
  /-- FAO sub-area or division in writing, with (`consumerFriendly`) a name understandable to
      the consumer or a map or pictogram. -/
  | faoSubArea (subArea : String) (consumerFriendly : Bool)
  /-- Name of the FAO major area only. -/
  | faoArea (fao : Nat)
  /-- Body of water and country (freshwater). -/
  | waterBody (name : String) (country : String)
  /-- Member State or third country (aquaculture). -/
  | country (c : String)
  deriving DecidableEq, Repr

/-- Art. 38(1): the area shown is a correct indication for the provenance. -/
def areaOk : Provenance → AreaShown → Bool
  | .sea _ sa, .faoSubArea sa' cf => sa == sa' && cf
  | .sea fao _, .faoArea f => !subAreaRequired fao && fao == f
  | .freshwater w c, .waterBody w' c' => w == w' && c == c'
  | .farmed i st sh, .country c => qualifyingCountry i st sh c
  | _, _ => false

/-- Art. 38(1)(a): in the North-East Atlantic (FAO 27) the major area alone is not enough. -/
theorem fao27_needs_subArea (sa : String) : areaOk (.sea 27 sa) (.faoArea 27) = false := by
  simp [areaOk, subAreaRequired]

/-- Art. 38(1)(a): in the Mediterranean and Black Sea (FAO 37) the major area alone is not
    enough. -/
theorem fao37_needs_subArea (sa : String) : areaOk (.sea 37 sa) (.faoArea 37) = false := by
  simp [areaOk, subAreaRequired]

/-- Art. 38(1)(a), derogation: elsewhere (e.g. FAO 71, Western Central Pacific) the name of the
    FAO area suffices. -/
theorem fao71_area_enough (sa : String) : areaOk (.sea 71 sa) (.faoArea 71) = true := by
  simp [areaOk, subAreaRequired]

/-- Art. 35(1)(c) and 35(3): a batch of the same species. -/
structure Batch where
  /-- Production method. -/
  method : Method
  /-- Catch or farming area. -/
  provenance : Provenance
  /-- Category of capture gear (none for farmed products). -/
  gear : Option GearCategory
  /-- Quantity, in kg. -/
  quantityKg : Nat
  deriving DecidableEq, Repr

/-- Art. 35(1), second subparagraph: exceptions to the indication "defrosted". -/
inductive DefrostException where
  /-- (a) ingredients present in the final product. -/
  | ingredient
  /-- (b) freezing is a technologically necessary step. -/
  | technologicallyNecessary
  /-- (c) previously frozen for health safety (Annex III, Section VIII, Regulation 853/2004). -/
  | healthSafety
  /-- (d) defrosted before smoking, salting, cooking, pickling or drying. -/
  | beforeProcessing
  deriving DecidableEq, Repr

/-- Art. 35(1): the buyer. -/
inductive Buyer where
  /-- Final consumer. -/
  | finalConsumer
  /-- Mass caterer. -/
  | massCaterer
  /-- Another business (Art. 35 does not apply). -/
  | business
  deriving DecidableEq, Repr

/-- Art. 35(1): an offer for sale of a fishery or aquaculture product. -/
structure Offer where
  /-- Annex I point. -/
  point : AnnexIPoint
  /-- Art. 35(1)(a), 37: commercial designation. -/
  designation : String
  /-- Art. 35(1)(a), 37(1)(a): scientific name. -/
  scientificName : String
  /-- Art. 35(3): the batches making up the product. -/
  batches : List Batch
  /-- Art. 35(1)(d): the product has been defrosted. -/
  defrosted : Bool
  /-- Art. 35(1), second subparagraph: applicable exception. -/
  defrostException : Option DefrostException := none
  /-- Art. 35(1)(e): a date of minimum durability is appropriate (non-prepacked products). -/
  durabilityAppropriate : Bool := false
  /-- Art. 5(h): prepacked. -/
  prepacked : Bool
  /-- Art. 35(1): buyer. -/
  buyer : Buyer
  /-- Date of the offer. -/
  date : Date
  /-- Art. 35(6): retail sale in Mayotte. -/
  mayotte : Bool := false
  /-- Art. 35(5): date the product or package was labelled. -/
  labelledOn : Date
  /-- Art. 35(4): value in cents of a direct sale from a fishing vessel to consumers. -/
  directFromVesselCents : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 35(6): last day of the Mayotte derogation. -/
def mayotteLastDay : Date := ⟨2021, 12, 31⟩

/-- Art. 35(4): small direct sale exempted by the Member State; `cap` is the value of Art. 58(8)
    of Regulation 1224/2009 where the Member State uses the option. -/
def smallSaleExempt (cap : Option Nat) (o : Offer) : Bool :=
  match cap, o.directFromVesselCents with
  | some c, some v => o.buyer == .finalConsumer && decide (v ≤ c)
  | _, _ => false

/-- Art. 35(1), (4) to (6) and Art. 49: Art. 35 applies to the offer. -/
def Offer.art35Applies (cap : Option Nat) (o : Offer) : Bool :=
  o.point.consumerInfo && (o.buyer == .finalConsumer || o.buyer == .massCaterer) &&
    Part.chapterIV.applies o.date &&
    !decide (o.labelledOn < chapterIVApplication) &&
    !(o.mayotte && o.buyer == .finalConsumer && decide (o.date ≤ mayotteLastDay)) &&
    !smallSaleExempt cap o

/-- Art. 35(1): preserved fish (Annex I point (h)) is never subject to Art. 35. -/
theorem art35_not_preserved (cap : Option Nat) (o : Offer) (h : o.point = .h) :
    o.art35Applies cap = false := by
  simp [Offer.art35Applies, h, AnnexIPoint.consumerInfo]

/-- Art. 35(6): the Mayotte derogation covers retail to the final consumer only, not sales to
    mass caterers. -/
theorem mayotte_not_caterers (cap : Option Nat) (o : Offer) (h : o.buyer = .massCaterer) :
    ({ o with mayotte := true }).art35Applies cap = ({ o with mayotte := false }).art35Applies cap := by
  have hb : (Buyer.massCaterer == Buyer.finalConsumer) = false := by decide
  simp [Offer.art35Applies, smallSaleExempt, h, hb]

/-- Art. 35(1): marking or labelling. -/
structure FishLabel where
  /-- Art. 35(1)(a). -/
  designation : Option String
  /-- Art. 35(1)(a). -/
  scientificName : Option String
  /-- Art. 35(1)(b), 35(3): production methods stated. -/
  methods : List Method
  /-- Art. 35(1)(c), 38: area. -/
  area : Option AreaShown
  /-- Art. 35(3): indication that the product also comes from other areas. -/
  otherAreasNote : Bool := false
  /-- Art. 35(1)(c): gear categories stated. -/
  gears : List GearCategory
  /-- Art. 35(1)(d). -/
  defrostedShown : Bool := false
  /-- Art. 35(1)(e). -/
  durabilityShown : Bool := false
  /-- Art. 35(2): given by billboards or posters. -/
  viaBillboard : Bool := false
  deriving DecidableEq, Repr

/-- Art. 37(1): the commercial designation and scientific name are on the national list and
    shown. -/
def designationOk (national : List (String × String)) (o : Offer) (l : FishLabel) : Bool :=
  l.designation == some o.designation && l.scientificName == some o.scientificName &&
    national.contains (o.designation, o.scientificName)

/-- Art. 35(3): the largest batch quantity. -/
def maxQuantity (bs : List Batch) : Nat := bs.foldl (fun m b => max m b.quantityKg) 0

/-- Art. 35(3): all batches come from the same area. -/
def singleArea : List Batch → Bool
  | [] => true
  | b :: rest => rest.all (·.provenance == b.provenance)

/-- Art. 35(1)(c), 35(3) and 38: area indication. With several areas, at least the area of the
    batch most representative by quantity, plus an indication of the other areas. -/
def areaRuleOk (o : Offer) (l : FishLabel) : Bool :=
  match l.area with
  | none => false
  | some s =>
    if singleArea o.batches then o.batches.all fun b => areaOk b.provenance s
    else l.otherAreasNote &&
      o.batches.any fun b => b.quantityKg == maxQuantity o.batches && areaOk b.provenance s

/-- Art. 35(1)(b), (c) and 38(1): the production method matches the kind of provenance. -/
def Batch.consistent (b : Batch) : Bool :=
  match b.method, b.provenance with
  | .caught, .sea _ _ => true
  | .caughtFreshwater, .freshwater _ _ => true
  | .farmed, .farmed _ _ _ => true
  | _, _ => false

/-- Art. 35(1)(b), 35(3): the method of each batch is stated. -/
def methodsOk (o : Offer) (l : FishLabel) : Bool :=
  o.batches.all fun b => b.consistent && l.methods.contains b.method

/-- Art. 35(1)(c): the gear category of each caught batch is stated. -/
def gearOk (o : Offer) (l : FishLabel) : Bool :=
  o.batches.all fun b => b.method == .farmed ||
    match b.gear with
    | some g => l.gears.contains g
    | none => false

/-- Art. 35(1)(d) and second subparagraph: "defrosted" is shown unless an exception applies. -/
def defrostOk (o : Offer) (l : FishLabel) : Bool :=
  !o.defrosted || o.defrostException.isSome || l.defrostedShown

/-- Art. 35(2): billboards and posters are allowed only for non-prepacked products. -/
def billboardOk (o : Offer) (l : FishLabel) : Bool := !l.viaBillboard || !o.prepacked

/-- Art. 35(1) to (3): the label carries the mandatory information; `durability` says whether a
    date of minimum durability is appropriate. -/
def art35Compliant (national : List (String × String)) (o : Offer) (l : FishLabel)
    (durability : Bool) : Bool :=
  !o.batches.isEmpty && designationOk national o l && methodsOk o l && areaRuleOk o l &&
    gearOk o l && defrostOk o l && (!durability || l.durabilityShown) && billboardOk o l

/-- Art. 35(1): the product may be offered for sale with this label. -/
def mayOffer (cap : Option Nat) (national : List (String × String)) (o : Offer) (l : FishLabel)
    (durability : Bool) : Bool :=
  !o.art35Applies cap || art35Compliant national o l durability

/-- Art. 35(1)(e) with Regulation 1169/2011: for prepacked products the date is "appropriate"
    where Art. 9(1)(f) of Regulation 1169/2011 requires one. -/
def durabilityRequired (o : Offer) (food : EuLaw.Food.FoodInformation.Food) : Bool :=
  if o.prepacked then food.requires .date else o.durabilityAppropriate

/-- Art. 35(1), "without prejudice to Regulation 1169/2011": a prepacked product must meet both
    Art. 35 and Arts. 9 to 21 of Regulation 1169/2011. -/
def mayOfferPrepacked (cap : Option Nat) (national : List (String × String)) (o : Offer)
    (l : FishLabel) (food : EuLaw.Food.FoodInformation.Food)
    (fl : EuLaw.Food.FoodInformation.Label) : Bool :=
  mayOffer cap national o l (durabilityRequired o food) &&
    EuLaw.Food.FoodInformation.compliant food fl

/-- Art. 35(1)(d): a defrosted product without exception and without the indication may not be
    offered where Art. 35 applies. -/
theorem defrosted_must_be_shown (cap : Option Nat) (nat : List (String × String)) (o : Offer)
    (l : FishLabel) (d : Bool) (ha : o.art35Applies cap = true) (hd : o.defrosted = true)
    (he : o.defrostException = none) (hs : l.defrostedShown = false) :
    mayOffer cap nat o l d = false := by
  simp [mayOffer, art35Compliant, defrostOk, ha, hd, he, hs]

/-- Art. 37(2): fish as an ingredient of another food may be designated "fish" where the name
    and presentation of the food do not refer to a specific species. -/
def fishDesignationAllowed (refersToSpecies : Bool) : Bool := !refersToSpecies

/-- Art. 39(1): kinds of voluntary information. -/
inductive VoluntaryKind where
  /-- (a) date of catch or harvest. -/
  | catchDate
  /-- (b) date of landing or port. -/
  | landing
  /-- (c) more detailed gear type (Annex III, second column). -/
  | gearDetail (code : String)
  /-- (d) flag State (fishery products caught at sea). -/
  | flagState
  /-- (e) environmental information. -/
  | environmental
  /-- (f) ethical or social information. -/
  | ethicalSocial
  /-- (g) production techniques and practices. -/
  | techniques
  /-- (h) nutritional content. -/
  | nutrition
  deriving DecidableEq, Repr

/-- Art. 39: an item of voluntary information. -/
structure VoluntaryItem where
  /-- Art. 39(1): kind. -/
  kind : VoluntaryKind
  /-- Art. 39(1): clear and unambiguous. -/
  clear : Bool
  /-- Art. 39(4): verifiable. -/
  verifiable : Bool
  /-- Art. 39(3): displayed to the detriment of the space for mandatory information. -/
  encroaches : Bool
  deriving DecidableEq, Repr

/-- Art. 39: the voluntary item may be given. The gear code must belong to a category shown;
    the flag State only for products caught at sea. -/
def VoluntaryItem.ok (o : Offer) (l : FishLabel) (v : VoluntaryItem) : Bool :=
  v.clear && v.verifiable && !v.encroaches &&
    match v.kind with
    | .gearDetail code =>
      match gearCategoryOf code with
      | some g => l.gears.contains g
      | none => false
    | .flagState => o.batches.any fun b => b.method == .caught
    | _ => true

/-! ## Competition, Art. 41 -/

/-- Art. 41(1): agreements of producer organisations on production, sale or joint storage. -/
structure POAgreement where
  /-- (a) necessary for the objectives of Art. 39 TFEU. -/
  necessary : Bool
  /-- (b) implies an obligation to charge identical prices. -/
  identicalPrices : Bool
  /-- (c) partitions markets. -/
  partitions : Bool
  /-- (d) excludes competition. -/
  excludesCompetition : Bool
  /-- (e) eliminates competition for a substantial proportion. -/
  eliminatesCompetition : Bool
  deriving DecidableEq, Repr

/-- Art. 41(1): Art. 101(1) TFEU does not apply. -/
def POAgreement.exempt (a : POAgreement) : Bool :=
  a.necessary && !a.identicalPrices && !a.partitions && !a.excludesCompetition &&
    !a.eliminatesCompetition

/-- Art. 41(2): agreements of inter-branch organisations. -/
structure IBOAgreement where
  /-- (a) necessary for the objectives of Art. 39 TFEU. -/
  necessary : Bool
  /-- (b) entails a fixed price. -/
  fixedPrice : Bool
  /-- (c) partitions markets. -/
  partitions : Bool
  /-- (d) applies dissimilar conditions to equivalent transactions. -/
  discriminates : Bool
  /-- (e) eliminates competition for a substantial proportion. -/
  eliminatesCompetition : Bool
  /-- (f) restricts competition beyond what is essential for the CFP. -/
  unnecessaryRestriction : Bool
  deriving DecidableEq, Repr

/-- Art. 41(2): Art. 101(1) TFEU does not apply. -/
def IBOAgreement.exempt (a : IBOAgreement) : Bool :=
  a.necessary && !a.fixedPrice && !a.partitions && !a.discriminates &&
    !a.eliminatesCompetition && !a.unnecessaryRestriction

/-- Art. 41(1)(b): a producer organisation agreement imposing identical prices is never
    exempt. -/
theorem identical_prices_not_exempt (a : POAgreement) (h : a.identicalPrices = true) :
    a.exempt = false := by
  simp [POAgreement.exempt, h]

end EuLaw.Fisheries.MarketOrganisation
