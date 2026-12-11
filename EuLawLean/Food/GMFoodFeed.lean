import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Environment.GMO

/-!
# Genetically modified food and feed, Regulation (EC) No 1829/2003

Regulation (EC) No 1829/2003 of the European Parliament and of the Council of 22 September 2003
on genetically modified food and feed, OJ L 268, 18.10.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/1829/oj>.

Source: consolidated version 02003R1829-20210327 (27 March 2021), retrieved from CELLAR. Amending
acts recorded by CELLAR: Regulation (EC) No 298/2008 (regulatory procedure with scrutiny,
Arts. 3(2), 12(4), 15(2), 24(4), 47(3)) and Regulation (EU) 2019/1381 (transparency, applicable
since 27 March 2021: standard data formats and confidentiality in Arts. 5(3), 6(7), 10(1),
11(2), 17(3), 18(7), 22(1), 23(2), 29, 30). Commission Regulation (EC) No 1981/2006 implements
Art. 32 (reference laboratory) and does not amend the text. CELLAR records no later amending act.

Regulation (EU) 2026/1388 on plants obtained by certain new genomic techniques (NGT) applies from
17 July 2028 (its Art. 38); its Art. 5(1) disapplies the Union GMO rules to declared category 1
NGT plants. CELLAR does not record it as amending this Regulation and it has no effect on
11 December 2026; it is only mentioned here (its exclusion is modelled in
`EuLaw.Environment.GMO.ngtCategory1Excluded`).

## Checked figures and rules
* Art. 2(5): a GMO is a GMO within Art. 2(2) of Directive 2001/18/EC, excluding organisms
  obtained by the techniques of its Annex I B; reused from `EuLaw.Environment.GMO`.
  Art. 2(10): 'produced from GMOs' means derived in whole or in part from GMOs, but not
  containing or consisting of GMOs.
* Art. 3(1): Section 1 of Chapter II covers (a) GMOs for food use, (b) food containing or
  consisting of GMOs, (c) food produced from or containing ingredients produced from GMOs.
  Art. 15(1): Section 1 of Chapter III covers (a) GMOs for feed use, (b) feed containing or
  consisting of GMOs, (c) feed produced from GMOs.
* Arts. 4(1) and 16(1): the substantive conditions (no adverse effects on human health, animal
  health or the environment; not misleading; not nutritionally disadvantageous; for feed also
  not impairing the distinctive features of animal products). Arts. 4(2) and 16(2): no placing
  on the market (for feed also no use or processing) without an authorisation whose conditions
  are met. Arts. 4(3), 16(3): authorisation only if the applicant has demonstrated the
  conditions. Arts. 4(6), 16(6): applicant and holder established in the Union.
* Arts. 5(2)(a)(i), 17(2)(a)(i): acknowledgement of receipt within 14 days.
* Arts. 6(1), 18(1): EFSA endeavours to give its opinion within six months of receipt of a
  valid application; the time limit is extended whenever EFSA seeks supplementary information.
  Arts. 6(4), 18(4): national competent authorities under Directive 2001/18/EC have three months
  to give their opinion. Arts. 6(7), 18(7): public comments within 30 days of publication.
* Arts. 7(1), 19(1): the Commission submits a draft decision within three months after
  receiving the opinion. Arts. 7(5), 19(5): the authorisation is valid for 10 years and entered
  in the Register with its date and the Art. 7(2) particulars (holder, unique identifier).
* Arts. 11(1), 23(1): renewable for 10-year periods, on application at the latest one year
  before expiry. Arts. 11(4), 23(4): if no decision is taken before expiry for reasons beyond the
  holder's control, the authorisation is extended automatically until a decision is taken.
* Art. 12(1): Section 2 (labelling) applies to food delivered as such to the final consumer or
  mass caterers that contains or consists of GMOs or is produced from or contains ingredients
  produced from GMOs. Art. 12(2): not to GM material up to 0.9 % of each food ingredient
  considered individually (or of a single-ingredient food), provided the presence is
  adventitious or technically unavoidable. Art. 12(3): operators must be able to show the
  competent authorities that they took appropriate steps to avoid it.
* Art. 13(1)(a) to (c): the words 'genetically modified' or 'produced from genetically modified
  (name)'; Art. 13(1)(e): for non-pre-packaged food and for small containers whose largest
  surface is under 10 cm2, display on or next to the food display. Art. 13(2) and (3):
  additional particulars as specified in the authorisation.
* Art. 24(1), (2), (3): the same 0.9 % rule for feed, per feed and per feed of which it is
  composed. Art. 25(2)(a), (b): the words 'genetically modified (organism)' or 'produced from
  genetically modified (organism)' after the name of each feed; Art. 25(2)(c), (d) and (3):
  additional particulars.
* Art. 28: the Commission keeps a public Community register of GM food and feed.
* Art. 47: transitional tolerance of up to 0.5 % adventitious or technically unavoidable GM
  material with a favourable opinion before the date of application, an application not
  rejected and public detection methods; applicable for three years after the date of
  application, so it expired on 18 April 2007.
* Art. 49: published 18 October 2003, in force on the 20th day (7 November 2003), applicable
  six months after publication (18 April 2004).

## Case law
* C-442/09 Bablok and Others (Grand Chamber, 6 September 2011), operative part read on CELLAR:
  (1) pollen of a GM maize variety that has lost its ability to reproduce and cannot transfer
  its genetic material is not a GMO within Art. 2(5); (2) honey and food supplements containing
  such pollen are 'food containing ingredients produced from GMOs' under Art. 3(1)(c),
  whether the presence is intentional or adventitious; (3) the labelling tolerance of Art. 12(2)
  cannot be applied by analogy to the authorisation obligation of Arts. 3(1) and 4(2).

## Assumptions
* Proportions are in hundredths of a per cent (basis points): 0.9 % = 90, 0.5 % = 50,
  100 % = 10000; the proportion of GM material is given per ingredient (food) or per component
  feed (feed). A single-ingredient food is a list with one ingredient.
* Art. 12(3) is read as a condition of Art. 12(2): the presence counts as adventitious or
  technically unavoidable only if the operator can show appropriate steps (Boolean input).
* Art. 6(1) is an endeavour, not a binding deadline: `opinionTarget` is the indicative date.
  The extension is modelled by adding the days during which EFSA awaited supplementary
  information to the start of the six months.
* Procedural periods are computed under Regulation 1182/71 (`periodEnd`), the holiday list
  being an input. The 10-year validity runs from the date of authorisation and ends on the last
  day given by Art. 3(2)(c) of Regulation 1182/71, without the working-day extension of its
  Art. 3(4). A renewed period runs from the expiry of the previous one.
* For feed, a feed containing a feed produced from GMOs is itself produced in part from GMOs
  (Art. 2(10), 'in part'), hence within Art. 15(1)(c).
* The substantive conditions of Arts. 4(1) and 16(1) and the additional particulars of
  Arts. 13(2), (3) and 25(2)(c), (d), (3) are Boolean inputs.
* Art. 47 applies from the date of application (18 April 2004) to the end of 18 April 2007.

Not modelled: Arts. 8 and 20 (existing products, spent), 9 and 21 (supervision), 10 and 22
(modification, suspension, revocation), 14 and 26 (implementing measures), 29 to 46 (access,
confidentiality, reference laboratory, committee, emergency measures, sanctions, amendments).
-/

namespace EuLaw.Food.GMFoodFeed

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Art. 49: dates -/

/-- Art. 49: date of publication in the Official Journal (OJ L 268, 18.10.2003). -/
def published : Date := ⟨2003, 10, 18⟩

/-- Art. 49, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForce : Date := ⟨2003, 11, 7⟩

/-- Art. 49, second paragraph: date of application, six months after publication. -/
def applicationDate : Date := ⟨2004, 4, 18⟩

/-- Art. 49, first paragraph: 7 November 2003 is the 20th day after publication. -/
theorem entryIntoForce_eq : published.addDays 20 = entryIntoForce := by decide

/-- Art. 49, second paragraph: 18 April 2004 is six months after publication. -/
theorem applicationDate_eq : published.addMonths 6 = applicationDate := by decide

/-! ## Arts. 2, 3 and 15: scope -/

/-- Art. 2(5): a GMO is an organism (capable of replication or of transferring genetic
    material, Art. 2(1) of Directive 2001/18/EC) that is a GMO within that Directive and not
    obtained by an Annex I B technique. C-442/09 Bablok, point 1: pollen that has lost its
    ability to reproduce and cannot transfer genetic material is not a GMO. -/
def isGMO (o : EuLaw.Environment.GMO.Organism) (capableOfReplicationOrTransfer : Bool) : Bool :=
  capableOfReplicationOrTransfer && o.inScope

/-- Arts. 3 and 15: food or feed. -/
inductive Sector where
  /-- Chapter II: genetically modified food. -/
  | food
  /-- Chapter III: genetically modified feed. -/
  | feed
  deriving DecidableEq, Repr

/-- Arts. 2(6), 2(7), 2(10), 3(1) and 15(1): how a product relates to GMOs. -/
structure Product where
  /-- Food or feed. -/
  sector : Sector
  /-- Arts. 3(1)(a), 15(1)(a): the product is a GMO for food or feed use. -/
  isGMOForUse : Bool := false
  /-- Arts. 3(1)(b), 15(1)(b): contains or consists of GMOs. -/
  containsGMO : Bool := false
  /-- Arts. 2(10), 3(1)(c), 15(1)(c): produced (in whole or in part) from GMOs. -/
  producedFromGMO : Bool := false
  /-- Art. 3(1)(c): contains ingredients produced from GMOs (C-442/09, point 2: whether
      intentional or adventitious). -/
  containsIngredientFromGMO : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) (food) and Art. 15(1) (feed): the product falls within the authorisation
    Section. For feed, an ingredient produced from GMOs makes the feed produced in part from
    GMOs (Art. 2(10); see Assumptions). -/
def Product.inScope (p : Product) : Bool :=
  p.isGMOForUse || p.containsGMO || p.producedFromGMO || p.containsIngredientFromGMO

/-! ## Arts. 4 and 16: requirements and authorisation -/

/-- Arts. 4(1) and 16(1): facts about the product relevant to the substantive conditions. -/
structure SafetyFacts where
  /-- Arts. 4(1)(a), 16(1)(a): adverse effects on human health, animal health or the
      environment. -/
  adverseEffects : Bool
  /-- Art. 4(1)(b): misleads the consumer; Art. 16(1)(b): misleads the user. -/
  misleading : Bool
  /-- Arts. 4(1)(c), 16(1)(d): nutritionally disadvantageous compared with the product it is to
      replace. -/
  nutritionallyDisadvantageous : Bool
  /-- Art. 16(1)(c): harms or misleads the consumer by impairing the distinctive features of
      the animal products (feed only). -/
  impairsAnimalProducts : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 4(1) and 16(1): the substantive conditions are met. -/
def meetsRequirements (s : Sector) (f : SafetyFacts) : Bool :=
  !f.adverseEffects && !f.misleading && !f.nutritionallyDisadvantageous &&
    (s == .food || !f.impairsAnimalProducts)

/-- Arts. 4(3), 4(6), 16(3) and 16(6): an authorisation may be granted only if the applicant,
    established in the Union, has adequately and sufficiently demonstrated the conditions and
    they are met. -/
def authorisable (s : Sector) (f : SafetyFacts) (demonstrated establishedInUnion : Bool) : Bool :=
  demonstrated && establishedInUnion && meetsRequirements s f

/-- Art. 16(1)(c): a feed impairing the distinctive features of animal products is never
    authorisable. -/
theorem feed_impairing_not_authorisable (f : SafetyFacts) (d e : Bool)
    (h : f.impairsAnimalProducts = true) : authorisable .feed f d e = false := by
  simp [authorisable, meetsRequirements, h]

/-! ## Arts. 5, 6 and 7: procedure -/

/-- Arts. 5(2)(a)(i) and 17(2)(a)(i): last day for acknowledging receipt, 14 days. -/
def acknowledgementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 14)

/-- Arts. 6(1) and 18(1): indicative last day for the EFSA opinion, six months from receipt of
    a valid application, extended by the days during which EFSA awaited supplementary
    information requested under Arts. 6(2) and 18(2). -/
def opinionTarget (hol : List Date) (validReceipt : Date) (awaitingInfoDays : Nat) : Nat :=
  periodEnd hol (validReceipt.addDays awaitingInfoDays) (.months 6)

/-- Arts. 6(4) and 18(4): last day for the opinion of a national competent authority under
    Directive 2001/18/EC, three months from receiving the request. -/
def nationalOpinionDeadline (hol : List Date) (requestReceived : Date) : Nat :=
  periodEnd hol requestReceived (.months 3)

/-- Arts. 6(7) and 18(7): last day for public comments, 30 days from publication of the
    opinion. -/
def publicCommentDeadline (hol : List Date) (opinionPublished : Date) : Nat :=
  periodEnd hol opinionPublished (.days 30)

/-- Arts. 7(1) and 19(1): last day for the Commission's draft decision, three months after
    receiving the opinion. -/
def draftDecisionDeadline (hol : List Date) (opinionReceived : Date) : Nat :=
  periodEnd hol opinionReceived (.months 3)

/-- Arts. 6(1) and 7(1): the indicative timetable: the draft decision deadline counted from the
    EFSA opinion target. -/
def indicativeDraftDeadline (hol : List Date) (validReceipt : Date) (awaitingInfoDays : Nat) :
    Nat :=
  draftDecisionDeadline hol (Date.ofDays (opinionTarget hol validReceipt awaitingInfoDays))

/-- Art. 6(1): the opinion target is never earlier than the end of six months from the day
    the clock restarts. -/
theorem opinion_after_six_months (hol : List Date) (r : Date) (k : Nat) :
    (Period.months 6).lastDay (r.addDays k) ≤ opinionTarget hol r k :=
  lastDay_le_periodEnd hol _ _

/-- Art. 6(1), second sentence: requesting supplementary information only postpones the
    opinion target. -/
theorem opinion_mono_awaiting (hol : List Date) (r : Date) {a b : Nat} (h : a ≤ b) :
    opinionTarget hol r a ≤ opinionTarget hol r b :=
  periodEnd_mono (Date.addDays_valid r a) (Date.addDays_valid r b) (Date.addDays_mono r h) hol _

/-- Helper for Arts. 6 and 7: a period of months never ends before its event day. -/
theorem event_le_months (hol : List Date) {d : Date} (hd : d.Valid) (n : Nat) :
    d.toDays ≤ periodEnd hol d (.months n) := by
  have h1 := lastDay_le_periodEnd hol d (.months n)
  have h2 := Date.toDays_le_addMonths hd n
  simp only [Period.lastDay] at h1
  omega

/-- Arts. 6(1) and 7(1): deadlines in order: the draft decision deadline never precedes the
    opinion target. -/
theorem opinion_le_draft (hol : List Date) (r : Date) (k : Nat) :
    opinionTarget hol r k ≤ indicativeDraftDeadline hol r k := by
  have hv := Date.ofDays_spec (opinionTarget hol r k)
  have := event_le_months hol hv.1 3
  unfold indicativeDraftDeadline draftDecisionDeadline
  omega

/-- Arts. 6(1) and 7(1): the opinion target never precedes the receipt of a valid
    application. -/
theorem receipt_le_opinion (hol : List Date) (r : Date) (k : Nat) :
    r.toDays ≤ opinionTarget hol r k := by
  have h1 := event_le_months hol (Date.addDays_valid r k) 6
  have h2 : r.toDays ≤ (r.addDays k).toDays := by
    have := (Date.ofDays_spec (r.toDays + k)).2
    simp only [Date.addDays]
    omega
  unfold opinionTarget
  omega

/-! ## Arts. 7(5), 11, 19(5), 23 and 28: duration, renewal, register -/

/-- Arts. 7(2), 7(5), 19(2), 19(5) and 28: an authorisation as entered in the Register. -/
structure Authorisation where
  /-- Product designation. -/
  product : String
  /-- Food or feed. -/
  sector : Sector
  /-- Arts. 7(2), 19(2): the authorisation-holder. -/
  holder : String
  /-- Arts. 7(2), 19(2): the unique identifier under Regulation (EC) No 1830/2003, where
      appropriate. -/
  uniqueId : Option String := none
  /-- Arts. 7(5), 19(5): date of authorisation (start of the current 10-year period). -/
  start : Date
  deriving DecidableEq, Repr

/-- Arts. 7(5) and 19(5): the last day of validity, 10 years from the start. -/
def Authorisation.expiry (a : Authorisation) : Nat := (Period.years 10).lastDay a.start

/-- Arts. 11(1) and 23(1): the renewed authorisation, valid for a further 10-year period from
    the expiry of the previous one. -/
def Authorisation.renew (a : Authorisation) : Authorisation :=
  { a with start := Date.ofDays a.expiry }

/-- Arts. 11(1) and 23(1): the renewal application is made at the latest one year before
    expiry. -/
def Authorisation.renewalTimely (a : Authorisation) (submitted : Date) : Bool :=
  decide ((submitted.addMonths 12).toDays ≤ a.expiry)

/-- Arts. 11(4) and 23(4): the authorisation is extended automatically when renewal was applied
    for, no decision was taken before expiry and the delay is beyond the holder's control. -/
def automaticallyExtended (renewalApplied beyondHolderControl decisionTaken : Bool) : Bool :=
  renewalApplied && beyondHolderControl && !decisionTaken

/-- Arts. 7(5), 11(4), 19(5) and 23(4): the authorisation is valid on day `d`. -/
def Authorisation.validOn (a : Authorisation) (d : Date) (extended : Bool) : Bool :=
  decide (a.start ≤ d) && (decide (d.toDays ≤ a.expiry) || extended)

/-- Arts. 7(5) and 19(5): the authorisation lasts exactly 10 years under Regulation 1182/71. -/
theorem expiry_ten_years (a : Authorisation) :
    a.expiry = (a.start.addMonths 120).toDays := rfl

/-- Arts. 7(5) and 19(5): without renewal or automatic extension the authorisation lapses
    after 10 years. -/
theorem lapses_after_ten_years (a : Authorisation) (d : Date) (h : a.expiry < d.toDays) :
    a.validOn d false = false := by
  have : ¬ d.toDays ≤ a.expiry := by omega
  simp [Authorisation.validOn, this]

/-- Arts. 11(1) and 23(1): a renewal never shortens the validity. -/
theorem renew_extends (a : Authorisation) : a.expiry ≤ a.renew.expiry := by
  have hv := Date.ofDays_spec a.expiry
  have h1 := Date.toDays_le_addMonths hv.1 (12 * 10)
  rw [hv.2] at h1
  show a.expiry ≤ ((Date.ofDays a.expiry).addMonths (12 * 10)).toDays
  exact h1

/-- Arts. 11(1) and 23(1): a timely renewal application precedes expiry. -/
theorem renewalTimely_before_expiry (a : Authorisation) {s : Date} (hs : s.Valid)
    (h : a.renewalTimely s = true) : s.toDays ≤ a.expiry := by
  have := Date.toDays_le_addMonths hs 12
  simp only [Authorisation.renewalTimely, decide_eq_true_eq] at h
  omega

/-- Art. 28: the Community register of GM food and feed. -/
abbrev Register := List Authorisation

/-- Arts. 7(5), 19(5) and 28: the product is entered in the Register with an authorisation of
    the given sector valid on `d`. -/
def Register.authorised (r : Register) (product : String) (s : Sector) (d : Date) : Bool :=
  r.any (fun a => a.product == product && a.sector == s && a.validOn d false)

/-! ## Arts. 4(2), 16(2) and 47: placing on the market -/

/-- Art. 47(1)(b), (c), (d) and 47(2): facts for the transitional tolerance. -/
structure TransitionalFacts where
  /-- Art. 47(1)(b): favourable opinion of a Community Scientific Committee or EFSA before
      18 April 2004. -/
  favourableOpinionBefore : Bool
  /-- Art. 47(1)(c): the application for authorisation has not been rejected. -/
  notRejected : Bool
  /-- Art. 47(1)(d): detection methods are publicly available. -/
  detectionPublic : Bool
  deriving DecidableEq, Repr

/-- Arts. 4(2), 12(2), 16(2), 24(2) and 47(1): the presence of GM material in a food or feed
    (or in one ingredient). -/
structure Presence where
  /-- Proportion of GM material, in hundredths of a per cent. -/
  gmBp : Nat
  /-- Arts. 12(2), 24(2), 47(1)(a): the presence is adventitious or technically unavoidable. -/
  adventitious : Bool
  /-- Arts. 12(3), 24(3), 47(2): the operator can show appropriate steps to avoid it. -/
  stepsShown : Bool
  deriving DecidableEq, Repr

/-- Art. 47(1): the transitional threshold, 0.5 %. -/
def transitionalThresholdBp : Nat := 50

/-- Art. 47(5): last day of the transitional tolerance, three years after the date of
    application (Regulation 1182/71, Art. 3(2)(c)). -/
def transitionalEnd : Nat := (Period.years 3).lastDay applicationDate

/-- Art. 47(5): the transitional tolerance ended on 18 April 2007. -/
theorem transitionalEnd_eq : transitionalEnd = (⟨2007, 4, 18⟩ : Date).toDays := by decide

/-- Art. 47(1) and (2): the presence is not a breach of Art. 4(2) or 16(2) on day `d`. -/
def transitionallyTolerated (d : Date) (p : Presence) (t : TransitionalFacts) : Bool :=
  decide (applicationDate ≤ d) && decide (d.toDays ≤ transitionalEnd) &&
    decide (p.gmBp ≤ transitionalThresholdBp) && p.adventitious && p.stepsShown &&
    t.favourableOpinionBefore && t.notRejected && t.detectionPublic

/-- Arts. 4(2) and 16(2) with Art. 47: the product may be placed on the market (for feed also
    used or processed) on day `d`: no GM material, or an authorisation whose conditions are met,
    or the transitional tolerance. -/
def mayPlaceOnMarket (d : Date) (p : Presence) (authorised conditionsMet : Bool)
    (t : TransitionalFacts) : Bool :=
  p.gmBp == 0 || (authorised && conditionsMet) || transitionallyTolerated d p t

/-- C-442/09 Bablok, point 3, with Art. 47(5): after 18 April 2007 no tolerance threshold
    applies to the authorisation requirement: any unauthorised GM material, however small and
    however adventitious, bars placing on the market. -/
theorem no_threshold_for_authorisation (d : Date) (p : Presence) (c : Bool)
    (t : TransitionalFacts) (hd : transitionalEnd < d.toDays) (hp : 0 < p.gmBp) :
    mayPlaceOnMarket d p false c t = false := by
  have h1 : (p.gmBp == 0) = false := by simp; omega
  have h2 : ¬ d.toDays ≤ transitionalEnd := by omega
  simp [mayPlaceOnMarket, transitionallyTolerated, h1, h2]

/-- Art. 47(1): even during the transition, above 0.5 % unauthorised material was a breach. -/
theorem transitional_threshold_bound (d : Date) (p : Presence) (c : Bool)
    (t : TransitionalFacts) (hp : transitionalThresholdBp < p.gmBp) :
    mayPlaceOnMarket d p false c t = false := by
  have h1 : (p.gmBp == 0) = false := by
    simp only [transitionalThresholdBp] at hp; simp; omega
  have h2 : ¬ p.gmBp ≤ transitionalThresholdBp := by omega
  simp [mayPlaceOnMarket, transitionallyTolerated, h1, h2]

/-! ## Arts. 12, 13, 24 and 25: labelling -/

/-- Arts. 12(2) and 24(2): the labelling threshold, 0.9 %. -/
def labellingThresholdBp : Nat := 90

/-- Arts. 12(2) and 24(2): the threshold is the same as under Art. 21(3) of Directive
    2001/18/EC. -/
theorem threshold_as_directive :
    labellingThresholdBp = EuLaw.Environment.GMO.traceThresholdBp := rfl

/-- Arts. 13(1) and 25(2)(a), (b): the kind of GM material in an ingredient or component feed. -/
inductive GMKind where
  /-- Arts. 13(1)(a), 25(2)(a): contains or consists of GMOs. -/
  | containsGMO
  /-- Arts. 13(1)(a), 25(2)(b): produced from GMOs. -/
  | producedFromGMO
  deriving DecidableEq, Repr

/-- Arts. 12(2) and 24(2): an ingredient (food) or a feed of which a feed is composed. -/
structure Ingredient where
  /-- Name of the ingredient or feed. -/
  name : String
  /-- Name of the organism (for the wording of Arts. 13(1) and 25(2)). -/
  organism : String
  /-- Kind of GM material. -/
  kind : GMKind
  /-- Presence of GM material in this ingredient considered individually. -/
  presence : Presence
  deriving DecidableEq, Repr

/-- Arts. 12(2), 12(3), 24(2) and 24(3): the presence is below the labelling threshold and
    adventitious or technically unavoidable, shown by appropriate steps. -/
def Presence.labellingExempt (p : Presence) : Bool :=
  decide (p.gmBp ≤ labellingThresholdBp) && p.adventitious && p.stepsShown

/-- Arts. 12(2), 13(1), 24(2) and 25(2): the ingredient must be labelled. -/
def Ingredient.needsLabel (i : Ingredient) : Bool :=
  decide (0 < i.presence.gmBp) && !i.presence.labellingExempt

/-- Art. 12(1) and (2): the labelling Section applies to a food delivered as such to the final
    consumer or mass caterers when one of its ingredients, considered individually, needs a
    label. -/
def foodLabellingRequired (deliveredToFinalConsumerOrCaterer : Bool) (ingredients : List Ingredient) :
    Bool :=
  deliveredToFinalConsumerOrCaterer && ingredients.any Ingredient.needsLabel

/-- Arts. 24(1) and (2): the labelling Section applies to a feed when it, or one of the feeds of
    which it is composed, needs a label. -/
def feedLabellingRequired (components : List Ingredient) : Bool :=
  components.any Ingredient.needsLabel

/-- Art. 13(1)(a), (c): the words for a food ingredient. -/
def foodWording (i : Ingredient) : String :=
  match i.kind with
  | .containsGMO => "genetically modified"
  | .producedFromGMO => s!"produced from genetically modified {i.organism}"

/-- Art. 25(2)(a), (b): the words for a feed. -/
def feedWording (i : Ingredient) : String :=
  match i.kind with
  | .containsGMO => s!"genetically modified {i.organism}"
  | .producedFromGMO => s!"produced from genetically modified {i.organism}"

/-- Arts. 13(1)(a) and 25(2): the ingredients to be followed by the words, with their wording. -/
def labelEntries (s : Sector) (ingredients : List Ingredient) : List (String × String) :=
  (ingredients.filter Ingredient.needsLabel).map fun i =>
    (i.name, if s == .food then foodWording i else feedWording i)

/-- Art. 13(1)(e): the information may (and must) be displayed on or next to the food display
    for non-pre-packaged food and for pre-packaged food whose largest surface is under 10 cm2
    (areas in mm2). -/
def displayNextToFood (prePackaged : Bool) (largestSurfaceMm2 : Nat) : Bool :=
  !prePackaged || largestSurfaceMm2 < 1000

/-- Arts. 13(2), 13(3), 25(2)(c), (d) and 25(3): particulars specified in the authorisation. -/
structure AdditionalParticulars where
  /-- Arts. 13(2)(a), 25(2)(c): different from the conventional counterpart in composition,
      nutritional value or properties, intended use or health implications. -/
  differsFromCounterpart : Bool
  /-- Arts. 13(2)(b), 25(2)(d): may give rise to ethical or religious concerns. -/
  ethicalOrReligiousConcerns : Bool
  /-- Arts. 13(3), 25(3): no conventional counterpart. -/
  noCounterpart : Bool
  deriving DecidableEq, Repr

/-- Arts. 13(2), 13(3), 25(2)(c), (d) and 25(3): additional particulars are required. -/
def AdditionalParticulars.required (a : AdditionalParticulars) : Bool :=
  a.differsFromCounterpart || a.ethicalOrReligiousConcerns || a.noCounterpart

/-! ## Theorems on labelling -/

/-- Arts. 12(2) and 12(3): GM material in an ingredient escapes labelling only if it is at most
    0.9 % of that ingredient, adventitious or technically unavoidable, and the operator can show
    appropriate steps. -/
theorem no_label_only_if_adventitious (i : Ingredient) (hp : 0 < i.presence.gmBp)
    (h : i.needsLabel = false) :
    i.presence.gmBp ≤ labellingThresholdBp ∧ i.presence.adventitious = true ∧
      i.presence.stepsShown = true := by
  simp only [Ingredient.needsLabel, Presence.labellingExempt, Bool.and_eq_false_iff,
    Bool.not_eq_false', Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not] at h
  rcases h with h | ⟨⟨h1, h2⟩, h3⟩
  · exact absurd hp h
  · exact ⟨h1, h2, h3⟩

/-- Arts. 12(1) and 12(2): a food delivered to the final consumer without GM label has every
    ingredient with GM material adventitious, shown, and at most 0.9 %. -/
theorem food_no_label_ingredients (ings : List Ingredient)
    (h : foodLabellingRequired true ings = false) (i : Ingredient) (hi : i ∈ ings)
    (hp : 0 < i.presence.gmBp) :
    i.presence.gmBp ≤ labellingThresholdBp ∧ i.presence.adventitious = true ∧
      i.presence.stepsShown = true := by
  simp only [foodLabellingRequired, Bool.true_and, List.any_eq_false] at h
  have hn : i.needsLabel = false := by
    have := h i hi
    simpa using this
  exact no_label_only_if_adventitious i hp hn

/-- Arts. 12(2) and 24(2): GM material above 0.9 % of an ingredient is always labelled. -/
theorem above_threshold_labelled (i : Ingredient) (h : labellingThresholdBp < i.presence.gmBp) :
    i.needsLabel = true := by
  have h1 : 0 < i.presence.gmBp := by simp only [labellingThresholdBp] at h; omega
  have h2 : ¬ i.presence.gmBp ≤ labellingThresholdBp := by omega
  simp [Ingredient.needsLabel, Presence.labellingExempt, h1, h2]

/-- Arts. 12(2) and 24(2): intentional GM material is labelled at any proportion. -/
theorem intentional_labelled (i : Ingredient) (hp : 0 < i.presence.gmBp)
    (h : i.presence.adventitious = false) : i.needsLabel = true := by
  simp [Ingredient.needsLabel, Presence.labellingExempt, hp, h]

/-- Arts. 12(2) and 12(3): the exemption is monotone: lowering the proportion keeps an exempt
    presence exempt. -/
theorem exempt_mono (p : Presence) (k : Nat) (hk : k ≤ p.gmBp) (h : p.labellingExempt = true) :
    ({ p with gmBp := k } : Presence).labellingExempt = true := by
  simp only [Presence.labellingExempt, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨by omega, h.1.2⟩, h.2⟩

/-! ## Counterexamples and witnesses -/

/-- Art. 12(2) fixture: adventitious soya lecithin at 0.8 %, steps shown. -/
def lecithin : Ingredient :=
  ⟨"soya lecithin", "soya", .producedFromGMO, ⟨80, true, true⟩⟩

/-- Art. 12(2) fixture: adventitious maize starch at 0.8 %, steps shown. -/
def starch : Ingredient :=
  ⟨"maize starch", "maize", .producedFromGMO, ⟨80, true, true⟩⟩

/-- Arts. 12(2): the threshold applies per ingredient, not to the whole food: two ingredients
    at 0.8 % each (1.6 % in all) need no label. -/
theorem per_ingredient_counterexample :
    foodLabellingRequired true [lecithin, starch] = false ∧
      labellingThresholdBp < lecithin.presence.gmBp + starch.presence.gmBp := by decide

/-- Art. 12(3): without evidence of appropriate steps, even 0.1 % must be labelled. -/
theorem steps_needed_counterexample :
    ({ lecithin with presence := ⟨10, true, false⟩ } : Ingredient).needsLabel = true := by decide

/-- C-442/09 Bablok, point 3: exemption from labelling does not make unauthorised material
    lawful: 0.1 % adventitious material is exempt from labelling but cannot be placed on the
    market in 2026 without authorisation. -/
theorem label_exempt_but_unlawful :
    (⟨10, true, true⟩ : Presence).labellingExempt = true ∧
      mayPlaceOnMarket ⟨2026, 12, 11⟩ ⟨10, true, true⟩ false false ⟨true, true, true⟩ = false := by
  decide

/-- Art. 47: during the transition 0.4 % adventitious unauthorised material with a favourable
    opinion was tolerated. -/
theorem transitional_witness :
    mayPlaceOnMarket ⟨2006, 1, 10⟩ ⟨40, true, true⟩ false false ⟨true, true, true⟩ = true := by
  decide

/-- Arts. 4(2) and 12(1), non-vacuity: an authorised GM food meeting its conditions may be placed on the market and
    is labelled. -/
theorem authorised_witness :
    mayPlaceOnMarket ⟨2026, 12, 11⟩ ⟨10000, false, false⟩ true true ⟨false, false, false⟩ = true ∧
      foodLabellingRequired true [{ lecithin with presence := ⟨10000, false, false⟩ }] = true := by
  decide

end EuLaw.Food.GMFoodFeed
