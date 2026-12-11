import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Food contact materials, Regulation (EC) No 1935/2004

Regulation (EC) No 1935/2004 of the European Parliament and of the Council of 27 October 2004
on materials and articles intended to come into contact with food and repealing Directives
80/590/EEC and 89/109/EEC (OJ L 338, 13.11.2004, p. 4), ELI
<http://data.europa.eu/eli/reg/2004/1935/oj>.

Version used: consolidated version 02004R1935-20210327 (27 March 2021), retrieved from CELLAR.
CELLAR records two amending acts, Regulation (EC) No 596/2009 (regulatory procedure with
scrutiny, Arts. 5, 11, 12, 22 and 23) and Regulation (EU) 2019/1381 (transparency, Arts. 9, 19
and 20); both predate the version used, so the text read is the text in force. CELLAR links no
judgment of the Court of Justice to the act; no case law is cited. Pending proposals were not
checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(2), (3): three limbs of scope (intended for food contact; already in contact and
  intended for it; reasonably expected to be brought into contact or to transfer constituents)
  and three exclusions (antiques, edible coverings forming part of the food, fixed water supply
  equipment).
* Art. 2(1)(b): placing on the market covers holding for sale and transfers free of charge or
  not. Art. 2(2)(a), (b): active materials (intended to extend shelf-life or maintain or improve
  the condition of packaged food, and designed to release or absorb substances) and intelligent
  materials (monitor the condition of packaged food). Art. 2(2)(c): a business, for profit or
  not, public or private.
* Art. 3(1)(a) to (c), (2): good manufacturing practice; no transfer of constituents that could
  endanger health, change the composition unacceptably or deteriorate organoleptic
  characteristics; no misleading labelling, advertising or presentation.
* Art. 4(1) to (6): active materials may change composition or organoleptic characteristics if
  the change complies with food law (never the health limb); released substances authorised
  under food law; no misleading change (masking spoilage) or misleading information; labelling
  of non-edible parts and of the active or intelligent nature.
* Art. 5(1) and Annex I: the 17 groups of materials for which specific measures may be adopted;
  the 14 kinds of measures, points (a) to (n), and their committee procedures (point (m):
  Art. 23(2); points (f) to (l) and (n): Art. 23(3); points (a) to (e): Art. 23(4)). Art. 5(2):
  amendment of existing specific directives under Art. 23(4).
* Arts. 6 and 16(2): national provisions only in the absence of specific measures.
* Art. 7: EFSA consulted on provisions liable to affect public health.
* Art. 8(1), (2): an application is needed once a list under Art. 5(1)(a) or (b) exists and the
  substance is not on it; authorisation needs adequate demonstration of Arts. 3 and 4.
* Art. 9(1)(a), (b)(i): contents of the application; acknowledgement of receipt within 14 days.
* Art. 10(1) to (4): opinion within six months of a valid application, extendable by at most
  a further six months; suspension while supplementary information or explanations are awaited;
  validity check; contents of a favourable opinion.
* Art. 11(1) to (4): authorisation by specific measure under Art. 23(4); explanation when the
  draft departs from the opinion or when no draft follows a favourable opinion; the operator
  complies with the conditions. The text sets no time limit for the Commission's draft.
* Art. 12(1), (2), (6): application for modification (reference, dossier, new summary);
  modification, suspension or revocation under Art. 23(4), or Art. 23(5) on imperative grounds
  of urgency.
* Art. 14: request for administrative review within two months of becoming aware; decision
  within two months; who may ask.
* Art. 15(1) to (9): labelling particulars of materials not yet in contact with food ("for food
  contact", a specific indication or the Annex II symbol, unless clearly intended), safe-use
  instructions if necessary, the responsible person established in the Union, traceability,
  information for active materials; conspicuous, legible and indelible; language at retail and
  national official-language requirements; where the particulars are displayed at retail and at
  other stages; the use indication only for compliant materials.
* Art. 16(1): declaration of compliance and documentation required by specific measures.
* Art. 17: traceability at all stages, one step back and one step forward between businesses
  (reusing `GeneralFoodLaw`), applicable from 27 October 2006 (Art. 28, second paragraph).
* Art. 18: national safeguard measures on detailed grounds, retained until amendments are
  adopted under Art. 23(2) or declined.
* Art. 20(2): extra items of confidential information, never information relevant to safety.
* Art. 21: sharing of data with the original applicant's agreement for the same substance.
* Art. 22: Annexes I and II amended under Art. 23(3).
* Art. 23(2), (4), (5): periods of the committee procedures (three months; two months, one
  month, two months).
* Art. 25: sanctions communicated by 13 May 2005.
* Art. 26: Directives 80/590/EEC and 89/109/EEC repealed; certain rows of the Annex III table.
* Art. 27: materials lawfully placed on the market before 3 December 2004 may be sold until
  stocks are exhausted.
* Art. 28: in force on the 20th day after publication on 13 November 2004 (3 December 2004).

Assumptions:
* Procedural periods (Arts. 9(1)(b)(i), 10(1), 14) are computed under Regulation 1182/71
  (`periodEnd`), as for the other food authorisation procedures in this library.
* Art. 10(2): the suspension is counted by shifting the start of the six-month period by the
  number of days during which the period was suspended.
* Art. 10(1): an extension is counted in whole months added to the six-month period and is
  capped at six months.
* Art. 14: the Commission's two months to decide run from the receipt of the request.
* Art. 4(3) is read as applying to active materials and Art. 4(4) to intelligent materials,
  as written; misleading effects of passive materials fall under Art. 3.
* Art. 15(1)(a): the specific indication of use and the symbol are alternatives to the words
  "for food contact"; Art. 15(2) dispenses with point (a) only.
* Art. 15(7)(c): the notice option for the responsible person (point (c)) requires technical
  reasons; for the other particulars it is always open at retail.
* Annex II: the extract read shows only the heading "Symbol" (an image); the symbol is not
  described here.
* Art. 26 and Annex III: only rows read unambiguously are reproduced (Directive 89/109/EEC
  Art. 1 and Annex I; Directive 80/590/EEC Annex).
-/

namespace EuLaw.Food.FoodContactMaterials

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: scope -/

/-- Art. 1(3): the three exclusions. -/
inductive Exclusion where
  /-- Art. 1(3)(a): supplied as antiques. -/
  | antique
  /-- Art. 1(3)(b): covering or coating materials forming part of the food, consumed with it
      (cheese rinds, prepared meat products, fruits). -/
  | edibleCoating
  /-- Art. 1(3)(c): fixed public or private water supply equipment. -/
  | fixedWaterSupply
  deriving DecidableEq, Repr

/-- Art. 1(2): facts about a material or article in its finished state. -/
structure Item where
  /-- Art. 1(2)(a): intended to be brought into contact with food. -/
  intendedForFood : Bool := false
  /-- Art. 1(2)(b): already in contact with food. -/
  inContact : Bool := false
  /-- Art. 1(2)(c): can reasonably be expected to be brought into contact with food or to
      transfer its constituents to food under normal or foreseeable conditions of use. -/
  reasonablyExpected : Bool := false
  /-- Art. 1(3): an exclusion, if any. -/
  exclusion : Option Exclusion := none
  deriving DecidableEq, Repr

/-- Art. 1(2)(b): already in contact with food and intended for that purpose. -/
def Item.limbB (i : Item) : Bool := i.inContact && i.intendedForFood

/-- Art. 1(2) and (3): the Regulation applies. -/
def inScope (i : Item) : Bool :=
  (i.intendedForFood || i.limbB || i.reasonablyExpected) && i.exclusion.isNone

/-- Art. 1(3): an excluded item is never in scope. -/
theorem excluded_out_of_scope (i : Item) (e : Exclusion) (h : i.exclusion = some e) :
    inScope i = false := by
  simp [inScope, h]

/-- Art. 1(2)(b): accidental contact alone (not intended, not reasonably expected) does not
    bring an item into scope. -/
theorem accidental_contact_out (i : Item) (h1 : i.intendedForFood = false)
    (h2 : i.reasonablyExpected = false) : inScope i = false := by
  simp [inScope, Item.limbB, h1, h2]

/-- Art. 1(2)(c): an item reasonably expected to transfer constituents is in scope unless
    excluded. -/
theorem reasonablyExpected_in_scope (i : Item) (h : i.reasonablyExpected = true)
    (hx : i.exclusion = none) : inScope i = true := by
  simp [inScope, h, hx]

/-! ## Art. 2: definitions -/

/-- Art. 2(1)(b): activities relevant to placing on the market. -/
inductive MarketActivity where
  | holdingForSale | offeringForSale | sale | distribution | otherTransfer
  /-- Use of a material by its owner without any transfer. -/
  | ownUseWithoutTransfer
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): placing on the market is the holding for sale, including offering or any other
    transfer, and the sale, distribution and other transfers themselves; whether the transfer is
    free of charge or not (the `freeOfCharge` argument) is irrelevant. -/
def isPlacingOnMarket (a : MarketActivity) (_freeOfCharge : Bool) : Bool :=
  a != .ownUseWithoutTransfer

/-- Art. 2(1)(b): a free transfer is placing on the market as much as a sale. -/
theorem free_transfer_is_placing (a : MarketActivity) (f g : Bool) :
    isPlacingOnMarket a f = isPlacingOnMarket a g := rfl

/-- Art. 2(2)(a), (b): design features of a material. -/
structure Design where
  /-- Art. 2(2)(a): intended to extend shelf-life or to maintain or improve the condition of
      packaged food. -/
  extendsShelfLife : Bool := false
  /-- Art. 2(2)(a): designed to deliberately incorporate components that release or absorb
      substances into or from the packaged food or its environment. -/
  releasesOrAbsorbs : Bool := false
  /-- Art. 2(2)(b): monitors the condition of packaged food or its environment. -/
  monitorsCondition : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): an active material or article (both elements of the definition). -/
def Design.isActive (d : Design) : Bool := d.extendsShelfLife && d.releasesOrAbsorbs

/-- Art. 2(2)(b): an intelligent material or article. -/
def Design.isIntelligent (d : Design) : Bool := d.monitorsCondition

/-- Art. 2(2)(a): a material that releases substances without being intended to extend
    shelf-life or maintain the condition of food is not active (counterexample to reading the
    second sentence alone). -/
theorem release_alone_not_active : ({ releasesOrAbsorbs := true } : Design).isActive = false :=
  rfl

/-- Art. 2(2)(c): stages of the chain for materials and articles. -/
inductive ChainStage where
  | manufacture | processing | distribution
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): an undertaking. -/
structure Undertaking where
  /-- Stages at which it carries out activities related to materials and articles. -/
  stages : List ChainStage
  /-- Run for profit (irrelevant under Art. 2(2)(c)). -/
  forProfit : Bool := true
  /-- Public body (irrelevant under Art. 2(2)(c)). -/
  isPublic : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): a business is any undertaking, for profit or not, public or private, carrying
    out an activity at any stage of manufacture, processing and distribution. -/
def isBusiness (u : Undertaking) : Bool := !u.stages.isEmpty

/-- Art. 2(2)(c): profit motive and public ownership are irrelevant. -/
theorem business_profit_public_irrelevant (u : Undertaking) (p q : Bool) :
    isBusiness { u with forProfit := p, isPublic := q } = isBusiness u := rfl

/-! ## Arts. 3 and 4: general and special requirements -/

/-- Arts. 3 and 4: facts about a material under normal or foreseeable conditions of use. -/
structure Migration where
  /-- Art. 3(1): manufactured in compliance with good manufacturing practice. -/
  gmp : Bool := true
  /-- Art. 3(1)(a): transfers constituents in quantities which could endanger human health. -/
  endangersHealth : Bool := false
  /-- Art. 3(1)(b): brings about a change in the composition of the food that would be
      unacceptable under Art. 3(1)(b) alone. -/
  changesComposition : Bool := false
  /-- Art. 3(1)(c): brings about a deterioration in organoleptic characteristics. -/
  deterioratesOrganoleptic : Bool := false
  /-- Art. 4(1): the changes comply with the Union (or, failing them, national) provisions
      applicable to food. -/
  changesComplyFoodLaw : Bool := false
  /-- Art. 4(2): substances deliberately released are authorised and used under the food
      provisions (for example as food additives). -/
  releasedSubstancesAuthorised : Bool := true
  /-- Art. 4(3): the changes could mislead consumers, for instance by masking spoilage. -/
  misleadingChange : Bool := false
  /-- Art. 4(4): the information on the condition of the food could mislead consumers. -/
  misleadingInformation : Bool := false
  /-- Art. 3(2): the labelling, advertising or presentation misleads consumers. -/
  misleadingPresentation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1)(b), (c) with Art. 4(1): the change in composition or organoleptic characteristics
    is acceptable: there is none, or the material is active and the change complies with food
    law. -/
def changeAcceptable (d : Design) (m : Migration) : Bool :=
  !(m.changesComposition || m.deterioratesOrganoleptic) || (d.isActive && m.changesComplyFoodLaw)

/-- Arts. 3 and 4: the material satisfies the general requirements and, where they apply, the
    special requirements for active and intelligent materials. -/
def compliesArts3And4 (d : Design) (m : Migration) : Bool :=
  m.gmp && !m.endangersHealth && changeAcceptable d m && !m.misleadingPresentation
    && (!d.isActive || (m.releasedSubstancesAuthorised && !m.misleadingChange))
    && (!d.isIntelligent || !m.misleadingInformation)

/-- Art. 3(1)(a) with Art. 4(1): a transfer that could endanger health is never excused, not
    even for active materials. -/
theorem health_never_excused (d : Design) (m : Migration) (h : m.endangersHealth = true) :
    compliesArts3And4 d m = false := by
  simp [compliesArts3And4, h]

/-- Art. 4(1): a passive material (not active) gets no derogation from Art. 3(1)(b). -/
theorem passive_no_derogation (d : Design) (m : Migration) (ha : d.isActive = false)
    (h : m.changesComposition = true) : compliesArts3And4 d m = false := by
  simp [compliesArts3And4, changeAcceptable, ha, h]

/-- Art. 4(3): an active material whose change complies with food law still fails if it masks
    spoilage. -/
theorem masking_spoilage_fails (d : Design) (m : Migration) (ha : d.isActive = true)
    (h : m.misleadingChange = true) : compliesArts3And4 d m = false := by
  simp [compliesArts3And4, ha, h]

/-- Art. 3(1): without good manufacturing practice there is no compliance. -/
theorem gmp_required (d : Design) (m : Migration) (h : m.gmp = false) :
    compliesArts3And4 d m = false := by
  simp [compliesArts3And4, h]

/-- Art. 2(2)(a): an oxygen absorber, an active material (fixture for Art. 4(1)). -/
def oxygenAbsorber : Design := { extendsShelfLife := true, releasesOrAbsorbs := true }

/-- Arts. 3 and 4(1): non-vacuity witness: an active material changing the composition of food
    in compliance with food law complies. -/
theorem active_witness :
    compliesArts3And4 oxygenAbsorber
      { changesComposition := true, changesComplyFoodLaw := true } = true := rfl

/-- Art. 4(1): the same change by a passive material does not comply (counterexample to
    extending Art. 4(1) to all materials). -/
theorem passive_counterexample :
    compliesArts3And4 {} { changesComposition := true, changesComplyFoodLaw := true } = false :=
  rfl

/-- Art. 4(5), (6): labelling of active and intelligent materials. -/
structure ActiveLabel where
  /-- Art. 4(6): labelled to indicate that the material is active and/or intelligent. -/
  indicatesNature : Bool := false
  /-- Art. 4(5): already in contact with food. -/
  inContact : Bool := false
  /-- Art. 4(5): labelled to allow identification of non-edible parts. -/
  nonEdiblePartsIdentified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(5), (6): the labelling requirements specific to active and intelligent materials;
    they do not apply to other materials. -/
def activeLabelOk (d : Design) (l : ActiveLabel) : Bool :=
  !(d.isActive || d.isIntelligent) ||
    (l.indicatesNature && (!l.inContact || l.nonEdiblePartsIdentified))

/-! ## Art. 5 and Annex I: specific measures -/

/-- Annex I: groups of materials and articles which may be covered by specific measures. -/
inductive Group where
  | activeIntelligent | adhesives | ceramics | cork | rubbers | glass | ionExchangeResins
  | metalsAlloys | paperBoard | plastics | printingInks | regeneratedCellulose | silicones
  | textiles | varnishesCoatings | waxes | wood
  deriving DecidableEq, Repr

/-- Annex I: the list, in the order of the Annex. -/
def annexI : List Group :=
  [.activeIntelligent, .adhesives, .ceramics, .cork, .rubbers, .glass, .ionExchangeResins,
   .metalsAlloys, .paperBoard, .plastics, .printingInks, .regeneratedCellulose, .silicones,
   .textiles, .varnishesCoatings, .waxes, .wood]

/-- Annex I: the number of each group in the Annex. -/
def Group.number : Group → Nat
  | .activeIntelligent => 1 | .adhesives => 2 | .ceramics => 3 | .cork => 4 | .rubbers => 5
  | .glass => 6 | .ionExchangeResins => 7 | .metalsAlloys => 8 | .paperBoard => 9
  | .plastics => 10 | .printingInks => 11 | .regeneratedCellulose => 12 | .silicones => 13
  | .textiles => 14 | .varnishesCoatings => 15 | .waxes => 16 | .wood => 17

/-- Annex I: 17 groups, numbered 1 to 17 in order. -/
theorem annexI_numbering : annexI.map Group.number = List.range' 1 17 := rfl

/-- Annex I: 17 groups. -/
theorem annexI_length : annexI.length = 17 := rfl

/-- Annex I: the list is complete for the type. -/
theorem annexI_complete (g : Group) : g ∈ annexI := by
  cases g <;> decide

/-- Art. 5(1): the subject of a specific measure. -/
inductive Subject where
  /-- A group listed in Annex I. -/
  | group (g : Group)
  /-- A combination of listed groups. -/
  | combination (gs : List Group)
  /-- Recycled materials used in the manufacture of a listed group. -/
  | recycled (g : Group)
  /-- A material not listed in Annex I (Annex I must first be amended, Art. 22). -/
  | unlisted
  deriving DecidableEq, Repr

/-- Art. 5(1), first subparagraph: specific measures may be adopted for the groups in Annex I,
    combinations of them, or recycled materials used in their manufacture. -/
def specificMeasurePossible : Subject → Bool
  | .group _ => true
  | .combination gs => !gs.isEmpty
  | .recycled _ => true
  | .unlisted => false

/-- Art. 5(1), second subparagraph: the kinds of specific measures, points (a) to (n). -/
inductive MeasurePoint where
  | a | b | c | d | e | f | g | h | i | j | k | l | m | n
  deriving DecidableEq, Repr

/-- Art. 23: committee procedures referred to in the Regulation. -/
inductive Procedure where
  /-- Art. 23(2): regulatory procedure (Arts. 5 and 7 of Decision 1999/468/EC). -/
  | regulatory
  /-- Art. 23(3): regulatory procedure with scrutiny (Art. 5a(1) to (4)). -/
  | scrutiny
  /-- Art. 23(4): regulatory procedure with scrutiny with shortened time limits
      (Art. 5a(1) to (4) and (5)(b)). -/
  | scrutinyShortened
  /-- Art. 23(5): urgency procedure (Art. 5a(1), (2), (4) and (6)). -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 5(1), third to fifth subparagraphs: the procedure for each kind of specific measure. -/
def MeasurePoint.procedure : MeasurePoint → Procedure
  | .m => .regulatory
  | .f | .g | .h | .i | .j | .k | .l | .n => .scrutiny
  | .a | .b | .c | .d | .e => .scrutinyShortened

/-- Art. 5(1), fifth subparagraph: the substance lists, purity standards, conditions of use and
    specific migration limits (points (a) to (e)) follow Art. 23(4); the overall migration limit
    (point (f)) follows Art. 23(3). -/
theorem migration_limits_procedures :
    MeasurePoint.e.procedure = .scrutinyShortened ∧ MeasurePoint.f.procedure = .scrutiny := ⟨rfl, rfl⟩

/-- Art. 5(1): no measure under Art. 5(1) uses the urgency procedure. -/
theorem art5_no_urgency (p : MeasurePoint) : p.procedure ≠ .urgency := by
  cases p <;> decide

/-- Art. 23(2), second subparagraph, and Art. 23(4), second subparagraph: the periods, in
    months, fixed for each procedure (Art. 5(6) of Decision 1999/468/EC: three months; Art.
    5a(3)(c), (4)(b) and (4)(e): two months, one month and two months). -/
def Procedure.periodsMonths : Procedure → List Nat
  | .regulatory => [3]
  | .scrutiny => []
  | .scrutinyShortened => [2, 1, 2]
  | .urgency => []

/-- Art. 5(2): amendment of existing specific directives follows Art. 23(4). -/
def existingDirectiveAmendmentProcedure : Procedure := .scrutinyShortened

/-- Art. 22: amendments to Annexes I and II follow Art. 23(3). -/
def annexAmendmentProcedure : Procedure := .scrutiny

/-- Art. 6: national provisions may be maintained or adopted only in the absence of specific
    measures under Art. 5, and only if they comply with the Treaty. -/
def nationalMeasureAllowed (specificMeasureExists treatyCompliant : Bool) : Bool :=
  !specificMeasureExists && treatyCompliant

/-- Art. 6: a specific measure excludes national provisions on the same matter. -/
theorem specific_excludes_national (t : Bool) : nationalMeasureAllowed true t = false := rfl

/-- Art. 7: provisions liable to affect public health are adopted after consulting EFSA. -/
def efsaConsultationRequired (liableToAffectPublicHealth : Bool) : Bool :=
  liableToAffectPublicHealth

/-! ## Arts. 8 to 12: authorisation of substances -/

/-- Art. 8(1): an application under Art. 9(1) is needed once a list under Art. 5(1)(a) or (b)
    has been adopted and the substance is not yet on it. -/
def applicationNeeded (listAdopted onList : Bool) : Bool := listAdopted && !onList

/-- Art. 8(2): a substance may be authorised only if it is adequately and sufficiently
    demonstrated that the final material, under the conditions to be set, satisfies Art. 3 and,
    where they apply, Art. 4. -/
def authorisable (demonstrated : Bool) (d : Design) (m : Migration) : Bool :=
  demonstrated && compliesArts3And4 d m

/-- Art. 8(2): without demonstration there is no authorisation, whatever the facts. -/
theorem no_demonstration_no_authorisation (d : Design) (m : Migration) :
    authorisable false d m = false := rfl

/-- Art. 9(1)(a): the application file. -/
structure Application where
  /-- Art. 9(1)(a)(i): name and address of the applicant. -/
  nameAndAddress : Bool
  /-- Art. 9(1)(a)(ii): technical dossier following the EFSA guidelines. -/
  technicalDossier : Bool
  /-- Art. 9(1)(a)(iii): summary of the technical dossier. -/
  summary : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3)(a): an application in accordance with Art. 9(1)(a) is regarded as valid. -/
def Application.valid (a : Application) : Bool :=
  a.nameAndAddress && a.technicalDossier && a.summary

/-- Art. 9(1)(b)(i): last day for the competent authority to acknowledge receipt in writing,
    14 days from receipt. -/
def acknowledgementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 14)

/-- Art. 10(1): the extension, capped at a further six months. -/
def cappedExtension (extensionMonths : Nat) : Nat := min extensionMonths 6

/-- Art. 10(1), (2): last day for the EFSA opinion: six months from receipt of a valid
    application, plus any extension (at most six months), with the period suspended for
    `suspendedDays` days while supplementary information or explanations are awaited. -/
def opinionDeadline (hol : List Date) (validReceipt : Date) (suspendedDays extensionMonths : Nat) :
    Nat :=
  periodEnd hol (validReceipt.addDays suspendedDays) (.months (6 + cappedExtension extensionMonths))

/-- Art. 10(1): the extension never exceeds six months. -/
theorem cappedExtension_le (e : Nat) : cappedExtension e ≤ 6 := Nat.min_le_right e 6

/-- Art. 10(1): asking for more than six months of extension gives the twelve-month limit. -/
theorem extension_cap (hol : List Date) (r : Date) (s e : Nat) (h : 6 ≤ e) :
    opinionDeadline hol r s e = opinionDeadline hol r s 6 := by
  simp [opinionDeadline, cappedExtension, Nat.min_eq_right h]

/-- Art. 10(1): the opinion deadline is never earlier than the end of six months (plus the
    extension) from the day the clock restarts. -/
theorem opinion_after_period (hol : List Date) (r : Date) (s e : Nat) :
    (Period.months (6 + cappedExtension e)).lastDay (r.addDays s) ≤ opinionDeadline hol r s e :=
  lastDay_le_periodEnd hol _ _

/-- Art. 10(2): a suspension only postpones the opinion deadline. -/
theorem opinion_mono_suspension (hol : List Date) (r : Date) (e : Nat) {a b : Nat} (h : a ≤ b) :
    opinionDeadline hol r a e ≤ opinionDeadline hol r b e :=
  periodEnd_mono (Date.addDays_valid r a) (Date.addDays_valid r b) (Date.addDays_mono r h) hol _

/-- Helper for Arts. 9, 10 and 14: a period of months never ends before its event day. -/
theorem event_le_months (hol : List Date) {d : Date} (hd : d.Valid) (n : Nat) :
    d.toDays ≤ periodEnd hol d (.months n) := by
  have h1 := lastDay_le_periodEnd hol d (.months n)
  have h2 := Date.toDays_le_addMonths hd n
  simp only [Period.lastDay] at h1
  omega

/-- Arts. 9(1)(b)(i) and 10(1): the acknowledgement is due at least 14 days after receipt. -/
theorem acknowledgement_after_receipt (hol : List Date) (r : Date) :
    r.toDays + 14 ≤ acknowledgementDeadline hol r :=
  lastDay_le_periodEnd hol r (.days 14)

/-- Art. 10(4): a favourable opinion. -/
structure FavourableOpinion where
  /-- Art. 10(4)(a): designation of the substance including its specifications. -/
  designation : Bool
  /-- Art. 10(4)(b): whether conditions or restrictions of use are appropriate. -/
  conditionsAppropriate : Bool
  /-- Art. 10(4)(b): recommendations for conditions or restrictions given. -/
  conditionsGiven : Bool
  /-- Art. 10(4)(c): assessment of the proposed analytical method. -/
  methodAssessment : Bool
  deriving DecidableEq, Repr

/-- Art. 10(4): the opinion includes the required elements. -/
def FavourableOpinion.complete (o : FavourableOpinion) : Bool :=
  o.designation && (!o.conditionsAppropriate || o.conditionsGiven) && o.methodAssessment

/-- Art. 11(2): what the Commission does after the opinion. -/
inductive CommissionStep where
  /-- A draft specific measure, in accordance with the opinion or not. -/
  | draft (inAccordanceWithOpinion : Bool)
  /-- No draft specific measure. -/
  | noDraft
  deriving DecidableEq, Repr

/-- Art. 11(2): an explanation is owed without delay when the draft departs from the opinion,
    and to the applicant when no draft follows a favourable opinion. -/
def explanationOwed (favourable : Bool) : CommissionStep → Bool
  | .draft accordance => !accordance
  | .noDraft => favourable

/-- Art. 11(2): a draft in accordance with the opinion needs no explanation. -/
theorem accordance_no_explanation (f : Bool) : explanationOwed f (.draft true) = false := rfl

/-- Arts. 11(3) and 12(6): the procedure for adopting an authorisation or its modification,
    suspension or revocation: Art. 23(4), or Art. 23(5) on imperative grounds of urgency (for
    Art. 12(6) only). -/
def authorisationProcedure (isModification urgent : Bool) : Procedure :=
  if isModification && urgent then .urgency else .scrutinyShortened

/-- Art. 11(3): an initial authorisation never uses the urgency procedure. -/
theorem initial_not_urgent (u : Bool) : authorisationProcedure false u = .scrutinyShortened := rfl

/-- Art. 11(4): an operator using an authorised substance complies with the conditions and
    restrictions attached to the authorisation. -/
def operatorCompliesAuthorisation (conditionsMet restrictionsMet : Bool) : Bool :=
  conditionsMet && restrictionsMet

/-- Art. 12(2): the application for modification. -/
structure ModificationApplication where
  /-- Art. 12(2)(a): reference to the original application. -/
  referenceToOriginal : Bool
  /-- Art. 12(2)(b): technical dossier with the new information. -/
  newDossier : Bool
  /-- Art. 12(2)(c): new complete summary in standardised form. -/
  newSummary : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): who may apply for modification: the applicant or a business operator using the
    authorised substance. -/
def mayApplyForModification (isApplicant usesSubstance : Bool) : Bool :=
  isApplicant || usesSubstance

/-- Art. 12(2): the modification application is complete. -/
def ModificationApplication.complete (a : ModificationApplication) : Bool :=
  a.referenceToOriginal && a.newDossier && a.newSummary

/-! ## Art. 14: administrative review -/

/-- Art. 14: who may trigger the review of an act or omission of EFSA. -/
inductive Requester where
  | commissionOwnInitiative | memberState
  /-- Any person; `directlyAndIndividuallyConcerned` is the standing condition. -/
  | person (directlyAndIndividuallyConcerned : Bool)
  deriving DecidableEq, Repr

/-- Art. 14, first paragraph: the review may be triggered by the Commission, a Member State or a
    person directly and individually concerned. -/
def mayTriggerReview : Requester → Bool
  | .commissionOwnInitiative => true
  | .memberState => true
  | .person c => c

/-- Art. 14, second paragraph: last day for the request, two months from the day the party
    became aware of the act or omission. -/
def reviewRequestDeadline (hol : List Date) (aware : Date) : Nat :=
  periodEnd hol aware (.months 2)

/-- Art. 14, third paragraph: last day for the Commission's decision, two months from receipt
    of the request (assumption on the starting point). -/
def reviewDecisionDeadline (hol : List Date) (requestReceived : Date) : Nat :=
  periodEnd hol requestReceived (.months 2)

/-- Art. 14: the decision deadline never precedes the request. -/
theorem decision_after_request (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ reviewDecisionDeadline hol d :=
  event_le_months hol hd 2

/-- Art. 14: a later awareness gives a later request deadline. -/
theorem request_deadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : reviewRequestDeadline hol a ≤ reviewRequestDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-! ## Art. 15: labelling -/

/-- Art. 15(1)(a): how the use for food contact is indicated. -/
inductive UseIndication where
  /-- The words "for food contact". -/
  | words
  /-- A specific indication of use, such as coffee machine, wine bottle, soup spoon. -/
  | specificUse
  /-- The symbol reproduced in Annex II. -/
  | annexIISymbol
  deriving DecidableEq, Repr

/-- Art. 15(1): labelling facts of a material or article placed on the market. -/
structure LabelFacts where
  /-- Art. 15(1): already in contact with food when placed on the market. -/
  inContactWhenPlaced : Bool := false
  /-- Art. 15(2): because of its characteristics, clearly intended for food contact. -/
  clearlyIntended : Bool := false
  /-- Art. 15(1)(a): the indication given, if any. -/
  indication : Option UseIndication := none
  /-- Art. 15(1)(b): special instructions are necessary for safe and appropriate use. -/
  instructionsNeeded : Bool := false
  /-- Art. 15(1)(b): those instructions are given. -/
  instructionsGiven : Bool := false
  /-- Art. 15(1)(c): name or trade name and address of the manufacturer, processor or seller
      responsible, established in the Union. -/
  responsiblePerson : Bool := false
  /-- Art. 15(1)(d): labelling or identification ensuring traceability (Art. 17). -/
  traceabilityLabel : Bool := false
  /-- Art. 15(1)(e): for active materials, permitted uses and the name and quantity of the
      substances released. -/
  activeInformation : Bool := false
  /-- Art. 15(3): conspicuous, clearly legible and indelible. -/
  legible : Bool := false
  deriving DecidableEq, Repr

/-- Art. 15(1)(a) with 15(2): the use indication is given or dispensed with. -/
def LabelFacts.useIndicationOk (l : LabelFacts) : Bool :=
  l.indication.isSome || l.clearlyIntended

/-- Art. 15(1) to (3): the labelling particulars are complete. Art. 15(1) concerns only materials
    not yet in contact with food when placed on the market. -/
def art15Complies (d : Design) (l : LabelFacts) : Bool :=
  l.inContactWhenPlaced ||
    (l.useIndicationOk && (!l.instructionsNeeded || l.instructionsGiven) && l.responsiblePerson
      && l.traceabilityLabel && (!d.isActive || l.activeInformation) && l.legible)

/-- Art. 15(2): a soup spoon, clearly intended for food contact, needs no point (a) indication. -/
theorem clearlyIntended_no_indication (l : LabelFacts)
    (h : l.clearlyIntended = true) : l.useIndicationOk = true := by
  simp [LabelFacts.useIndicationOk, h]

/-- Art. 15(2): the exemption covers point (a) only: without the responsible person the label
    fails even for an article clearly intended for food contact. -/
theorem clearlyIntended_still_needs_c (d : Design) (l : LabelFacts)
    (h0 : l.inContactWhenPlaced = false) (h : l.responsiblePerson = false) :
    art15Complies d l = false := by
  simp [art15Complies, h0, h]

/-- Art. 15(1)(e): an active material without the information on released substances fails. -/
theorem active_needs_information (d : Design) (l : LabelFacts) (ha : d.isActive = true)
    (h0 : l.inContactWhenPlaced = false) (h : l.activeInformation = false) :
    art15Complies d l = false := by
  simp [art15Complies, ha, h0, h]

/-- Art. 15(4): at retail, the particulars of points (a), (b) and (e) must be in a language
    easily understood by purchasers; otherwise retail trade is prohibited. -/
def retailTradeAllowed (d : Design) (l : LabelFacts) (abeInUnderstoodLanguage : Bool) : Bool :=
  art15Complies d l && (l.inContactWhenPlaced || abeInUnderstoodLanguage)

/-- Art. 15(5): the languages required by the Member State of marketing, chosen among the
    official languages (`OfficialJournal.Language`), all appear on the label. -/
def languagesOk (required shown : List Institutions.OfficialJournal.Language) : Bool :=
  required.all fun x => shown.contains x

/-- Art. 15(6): giving the particulars in several languages is never a breach: adding languages
    preserves compliance with Art. 15(5). -/
theorem more_languages_ok (req shown extra : List Institutions.OfficialJournal.Language)
    (h : languagesOk req shown = true) : languagesOk req (shown ++ extra) = true := by
  simp only [languagesOk, List.all_eq_true, List.contains_iff_mem] at h ⊢
  intro x hx
  exact List.mem_append_left _ (h x hx)

/-- Art. 15(7), (8): where a particular is displayed. -/
inductive Placement where
  | onArticle | onPackaging | affixedLabel | nearbyNotice | accompanyingDocuments
  deriving DecidableEq, Repr

/-- Art. 15(7), (8): the marketing stage. -/
inductive MarketStage where
  | retail | otherStage
  deriving DecidableEq, Repr

/-- Art. 15(1): the particulars. -/
inductive Particular where
  | useIndication | instructions | responsiblePerson | traceability | activeInformation
  deriving DecidableEq, Repr

/-- Art. 15(7), (8): the placement is allowed. At retail: on the material or its packaging, a
    label affixed to them, or a clearly visible notice in the immediate vicinity (for the
    responsible person only if, for technical reasons, it cannot be affixed). At other stages:
    accompanying documents, labels or packaging, or the material itself. -/
def placementAllowed (s : MarketStage) (p : Particular) (pl : Placement)
    (technicalReasons : Bool) : Bool :=
  match s, pl with
  | .retail, .nearbyNotice => p != .responsiblePerson || technicalReasons
  | .retail, .accompanyingDocuments => false
  | .retail, _ => true
  | .otherStage, .nearbyNotice => false
  | .otherStage, _ => true

/-- Art. 15(7): accompanying documents never suffice at retail. -/
theorem retail_no_documents (p : Particular) (t : Bool) :
    placementAllowed .retail p .accompanyingDocuments t = false := rfl

/-- Art. 15(7)(c): a notice for the responsible person needs technical reasons. -/
theorem notice_responsible_needs_reasons :
    placementAllowed .retail .responsiblePerson .nearbyNotice false = false := rfl

/-- Art. 15(9): the particulars of points (a), (b) and (e) (the indication "for food contact",
    the symbol, the instructions, the active information) may be given only for materials that
    comply with Arts. 3 and 4 and with the specific measures or, failing them, national
    provisions. -/
def mayBearUseIndication (d : Design) (m : Migration) (compliesSpecificOrNational : Bool) :
    Bool :=
  compliesArts3And4 d m && compliesSpecificOrNational

/-- Art. 15(9) with Art. 3(1)(a): a material that could endanger health may not bear the symbol
    or the words "for food contact". -/
theorem unsafe_no_symbol (d : Design) (m : Migration) (c : Bool) (h : m.endangersHealth = true) :
    mayBearUseIndication d m c = false := by
  simp [mayBearUseIndication, health_never_excused d m h]

/-! ## Art. 16: declaration of compliance -/

/-- Art. 16(1): a declaration of compliance is required for materials covered by specific
    measures, with documentation available to the competent authorities on demand. -/
def declarationOk (coveredBySpecificMeasure declarationGiven documentationAvailable : Bool) :
    Bool :=
  !coveredBySpecificMeasure || (declarationGiven && documentationAvailable)

/-- Art. 16(2): national provisions on declarations only in the absence of specific measures. -/
def nationalDeclarationAllowed (specificMeasureExists : Bool) : Bool := !specificMeasureExists

/-- Arts. 16(1) and (2): the Union and national declaration regimes never overlap. -/
theorem declaration_regimes_exclusive (s : Bool) :
    !(s && nationalDeclarationAllowed s) = true := by
  cases s <;> rfl

/-! ## Arts. 17 and 28: traceability -/

/-- Art. 28, second paragraph: Art. 17 applies from 27 October 2006. -/
def art17Applies : Date := ⟨2006, 10, 27⟩

/-- Art. 17(2): the traceability duty is met at date `d`: before 27 October 2006 there is no
    duty; afterwards every business can identify, one step back and one step forward, the
    businesses from which and to which materials were supplied (the same structure as Art. 18
    of Regulation 178/2002, `GeneralFoodLaw.traceable`). -/
def traceabilityMet (d : Date) (log : List GeneralFoodLaw.Transfer)
    (r : GeneralFoodLaw.Records) : Prop :=
  d < art17Applies ∨ GeneralFoodLaw.traceable log r

/-- Art. 17(1): once the duty applies, a material can be followed forward through the whole
    chain to every business it reached, from the operators' own records. -/
theorem trace_forward (d : Date) (h : art17Applies ≤ d) (log : List GeneralFoodLaw.Transfer)
    (r : GeneralFoodLaw.Records) (ht : traceabilityMet d log r) {l : Nat}
    {a b : GeneralFoodLaw.Operator} (hr : GeneralFoodLaw.Reaches log l a b) :
    GeneralFoodLaw.TracedForward r l a b := by
  rcases ht with hl | ht
  · exact absurd h (Nat.not_le_of_lt hl)
  · exact GeneralFoodLaw.chain_forward log r ht.2 hr

/-- Art. 17(1): and backward to every business it came through (recall of defective products,
    attribution of responsibility). -/
theorem trace_back (d : Date) (h : art17Applies ≤ d) (log : List GeneralFoodLaw.Transfer)
    (r : GeneralFoodLaw.Records) (ht : traceabilityMet d log r) {l : Nat}
    {a b : GeneralFoodLaw.Operator} (hr : GeneralFoodLaw.Reaches log l a b) :
    GeneralFoodLaw.TracedBack r l b a := by
  rcases ht with hl | ht
  · exact absurd h (Nat.not_le_of_lt hl)
  · exact GeneralFoodLaw.chain_back log r ht.1 hr

/-- Art. 17(3): materials placed on the market are identifiable by labelling, documentation or
    information. -/
def identifiable (byLabelling byDocumentation byInformation : Bool) : Bool :=
  byLabelling || byDocumentation || byInformation

/-! ## Art. 18: safeguard measures -/

/-- Art. 18(1): a national safeguard measure. -/
structure Safeguard where
  /-- Art. 18(1): detailed grounds, from new information or a reassessment, for concluding that
      the use endangers human health although it complies with the specific measures. -/
  detailedGrounds : Bool
  /-- Art. 18(1): the measure is temporary (a suspension or restriction). -/
  temporary : Bool
  /-- Art. 18(1), second subparagraph: other Member States and the Commission informed
      immediately, with reasons. -/
  informed : Bool
  deriving DecidableEq, Repr

/-- Art. 18(1): the safeguard measure may be taken. -/
def Safeguard.lawful (s : Safeguard) : Bool := s.detailedGrounds && s.temporary && s.informed

/-- Art. 18(4): the Member State may retain the measure until the amendments are adopted (under
    Art. 23(2), Art. 18(3)) or the Commission declines to adopt them. -/
def mayRetain (s : Safeguard) (amendmentsAdopted declined : Bool) : Bool :=
  s.lawful && !amendmentsAdopted && !declined

/-- Art. 18(3): amendments of the specific measures follow Art. 23(2). -/
def safeguardAmendmentProcedure : Procedure := .regulatory

/-- Art. 18(4): once the Commission declines to amend, the measure can no longer be retained. -/
theorem declined_ends_retention (s : Safeguard) (a : Bool) : mayRetain s a true = false := by
  simp [mayRetain]

/-! ## Arts. 20 and 21: confidentiality and data sharing -/

/-- Art. 20(2): additional items that may be treated as confidential. -/
inductive ConfidentialItem where
  /-- Art. 20(2)(a): starting substances, compositions, manufacturing methods, impurities,
      migration testing results. -/
  | detailedDescriptions
  /-- Art. 20(2)(b): trademark and tradename. -/
  | trademark
  /-- Art. 20(2)(c): information deemed confidential under the Art. 5(1)(n) rules. -/
  | specificRules
  deriving DecidableEq, Repr

/-- Art. 20(2): confidential treatment may be granted only if the applicant demonstrates
    potential significant harm, and for point (a) never for information relevant to the
    assessment of safety. -/
def confidentialityGrantable (i : ConfidentialItem) (harmDemonstrated relevantToSafety : Bool) :
    Bool :=
  harmDemonstrated && (i != .detailedDescriptions || !relevantToSafety)

/-- Art. 20(2)(a): safety-relevant migration data are never confidential under point (a). -/
theorem safety_data_not_confidential (h : Bool) :
    confidentialityGrantable .detailedDescriptions h true = false := by
  cases h <;> rfl

/-- Art. 21: data given in an application may be used for another applicant if EFSA considers
    the substance the same (including purity and the nature of impurities) and the original
    applicant agrees. -/
def mayShareData (sameSubstance samePurity sameImpurities agreed : Bool) : Bool :=
  sameSubstance && samePurity && sameImpurities && agreed

/-- Art. 21: without the original applicant's agreement there is no sharing. -/
theorem no_agreement_no_sharing (a b c : Bool) : mayShareData a b c false = false := by
  simp [mayShareData]

/-! ## Arts. 25 to 28: final provisions -/

/-- Art. 25: Member States communicate their rules on sanctions by 13 May 2005. -/
def sanctionsCommunicationDeadline : Date := ⟨2005, 5, 13⟩

/-- Art. 26: the repealed directives. -/
inductive RepealedDirective where
  /-- Directive 80/590/EEC (the symbol). -/
  | d80_590
  /-- Directive 89/109/EEC (materials and articles). -/
  | d89_109
  deriving DecidableEq, Repr

/-- Art. 26 and Annex III: provisions of the repealed directives, and where references to them
    are read in this Regulation (rows read unambiguously only). -/
inductive OldProvision where
  | d89_109_art1 | d89_109_annexI | d80_590_annex
  deriving DecidableEq, Repr

/-- Art. 26, second paragraph, with Annex III: references to repealed provisions are read as
    references to this Regulation (Art. 1, Annex I and Annex II respectively). -/
def OldProvision.readAs : OldProvision → String
  | .d89_109_art1 => "Article 1"
  | .d89_109_annexI => "Annex I"
  | .d80_590_annex => "Annex II"

/-- Art. 28: publication in OJ L 338 of 13 November 2004. -/
def published : Date := ⟨2004, 11, 13⟩

/-- Art. 28, first paragraph: in force on the 20th day following publication, 3 December 2004. -/
theorem entry_into_force :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2004, 12, 3⟩ := by
  decide

/-- Art. 27: the transitional cut-off, 3 December 2004 (the entry into force). -/
def transitionalCutOff : Date := ⟨2004, 12, 3⟩

/-- Art. 27: materials lawfully placed on the market before 3 December 2004 may be marketed
    until stocks are exhausted. -/
def transitionalMarketingAllowed (placed : Date) (lawfullyPlaced stocksExhausted : Bool) : Bool :=
  decide (placed < transitionalCutOff) && lawfullyPlaced && !stocksExhausted

/-- Arts. 27 and 28: the transitional cut-off is the date of entry into force. -/
theorem cutOff_is_entry_into_force :
    transitionalCutOff = Institutions.OfficialJournal.entryIntoForce published none :=
  entry_into_force.symm

/-- Arts. 25, 28 and 17: dates in order: entry into force, sanctions communicated, traceability
    applies. -/
theorem dates_in_order :
    transitionalCutOff < sanctionsCommunicationDeadline ∧
      sanctionsCommunicationDeadline < art17Applies := by
  decide

end EuLaw.Food.FoodContactMaterials
