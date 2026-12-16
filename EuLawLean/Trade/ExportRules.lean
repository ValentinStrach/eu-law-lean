import EuLawLean.Trade.ImportRules
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2015/479: common rules for exports

Regulation (EU) 2015/479 of the European Parliament and of the Council of 11 March 2015 on common
rules for exports (codification), OJ L 83, 27.3.2015, p. 34,
ELI <http://data.europa.eu/eli/reg/2015/479/oj>. Version used: the original text `32015R0479`,
read on CELLAR on 11 December 2026. CELLAR records no amending act and no corrigendum, so the
original text is the text in force. It codifies Council Regulation (EC) No 1061/2009 as amended
by Regulation (EU) No 37/2014 (Annex II). Pending proposals were not checked against their text;
none is modelled.

## Checked figures and rules

* Art. 1: exportation from the Union to third countries is free, that is, not subject to any
  quantitative restriction, except restrictions applied in conformity with the Regulation.
* Art. 2: where, as a result of unusual developments on the market, a Member State considers
  that protective measures under Chapter III might be necessary, it notifies the Commission,
  which advises the other Member States.
* Art. 3(1): the Commission is assisted by the Committee on Safeguards established by
  Regulation (EU) 2015/478 (a committee within the meaning of Regulation (EU) No 182/2011).
  Art. 3(2): Art. 5 of Reg 182/2011 (examination procedure). Art. 3(3): Art. 8 of Reg 182/2011
  in conjunction with its Art. 5 (immediately applicable acts). There is no advisory procedure.
* Art. 4: the Commission may request statistical data on market trends and surveillance of
  exports of a product; Member States give effect to the request; the Commission informs the
  other Member States.
* Art. 5(1): to prevent or remedy a critical situation due to a shortage of essential products,
  where Union interests call for immediate intervention, the Commission, at the request of a
  Member State or on its own initiative, may make exports subject to an export authorisation
  under the examination procedure (Art. 3(2)) or, in urgency, under Art. 3(3).
  Art. 5(2): the European Parliament, the Council and the Member States are notified; the
  measures take effect immediately. Art. 5(3): they may be limited to certain countries or to
  exports from certain regions; they do not affect products already on their way to the Union
  frontier. Art. 5(4): on a Member State's request, decision within a maximum of five working
  days of receipt. Art. 5(5): not later than 12 working days after the entry into force of the
  measure, the Commission decides whether to adopt Art. 6 measures; if, at the end of six weeks
  after entry into force, no measures have been adopted, the measure is deemed revoked.
  Corrections to the brief: there is no Council override in this Regulation, and there are no
  Member State interim measures; the 12 working days are the Commission's time to decide on
  Art. 6 measures after its own Art. 5 measure, and the five working days in Art. 5(4) are its
  time to decide on a Member State's request.
* Art. 6(1): where the interests of the Union so require, the Commission may adopt appropriate
  measures under the examination procedure (a) to prevent or remedy a critical situation owing
  to a shortage of essential products, or (b) to allow international undertakings of the Union
  or of all the Member States to be fulfilled, in particular on trade in primary products.
  Art. 6(2): same territorial limits and protection of goods en route as Art. 5(3). Art. 6(3):
  for quantitative restrictions, account is taken of exports under contracts concluded on normal
  terms before the measure and notified by the Member State, and of the aim pursued.
* Art. 7(1): while an Art. 5 or 6 measure is in operation, the Commission may, at the request of
  a Member State or on its own initiative, examine its effects and ascertain whether it is still
  necessary; if still necessary, it informs the Member States. Art. 7(2): revocation or
  amendment under the examination procedure. Correction to the brief: Art. 7 is the review
  provision.
* Art. 8: for the products in Annex I (crude oil, certain petroleum oils, propane and butanes),
  until the European Parliament and the Council adopt measures pursuant to international
  commitments, Member States may implement the emergency sharing system with an allocation
  obligation towards third countries provided for in international commitments entered into
  before the entry into force of the Regulation; they inform the Commission of intended
  measures.
* Art. 9: implementation reported in the annual report on trade defence measures (Art. 22a of
  Regulation (EC) No 1225/2009).
* Art. 10: without prejudice to other Union provisions, Member States may adopt or apply
  quantitative export restrictions on grounds of public morality, public policy or public
  security, protection of health and life of humans, animals and plants, national treasures of
  artistic, historic or archaeological value, or industrial and commercial property. The list is
  the same as Art. 24(2)(a) of Regulation (EU) 2015/478, so `ImportRules.NationalGround` is
  reused. Correction to the brief: the exception is in Art. 10, as stated.
* Art. 11: the Regulation is without prejudice to, and complements, the common organisation of
  agricultural markets and the Art. 352 instruments for processed agricultural products; Art. 5
  does not apply to products for which the Union rules on trade with third countries provide for
  quantitative export restrictions, and Art. 4 does not apply where those rules require a licence
  or other export document. Art. 6 is not excluded.
* Art. 12: Regulation (EC) No 1061/2009 is repealed (correlation table in Annex III).
* Art. 13: entry into force on the twentieth day following publication (27.3.2015), i.e.
  16 April 2015, the same day as Regulation (EU) 2015/478 published in the same issue.
* Annex I: CN 2709 00; 2710 11 11 to 2710 11 90 (light oils); 2710 19 11 to 2710 19 29 (medium
  oils); 2710 19 31 to 2710 19 99 (heavy oils, except lubricating oils used in clocks and
  watches in receptacles of not more than 250 g net); 2711 12 (propane); 2711 13 (butanes);
  ex 2711 29 00 (propane and butanes in gaseous state).

## Representation and assumptions

Time limits for action by the Commission are computed with Regulation 1182/71 and a list of
holidays of the institution (as in `EuLaw.Trade.ImportRules`); working days are counted with
`EuLaw.Institutions.AccessToDocuments.addWorkingDays`. The urgency procedure of Art. 3(3) reuses
`EuLaw.Institutions.Comitology` (Art. 8 of Reg 182/2011).

Assumptions:
* Art. 5(2) and (5): a measure takes effect immediately, so its entry into force is the day of
  adoption (`entry`).
* Art. 5(4) and (5): working days are counted from the day after receipt or entry into force (the
  day of the event does not count, Art. 3(1) of Reg 1182/71).
* Art. 5(5): the six weeks are a time limit for Commission action (adoption of Art. 6 measures),
  so Art. 3(4) of Reg 1182/71 applies: the period ends at the end of the next working day if the
  last day is a holiday or weekend. The measure is deemed revoked from the day after that end
  unless Art. 6 measures were adopted on or before it.
* Art. 5(5) does not say what happens to the Art. 5 measure once Art. 6 measures are adopted in
  time; we only model that it is then not deemed revoked under Art. 5(5). An Art. 5 measure
  adopted under the urgency procedure also remains subject to Art. 8(2) and (4) of
  Reg 182/2011 (at most six months, repeal on a negative opinion of the committee).
* Art. 5(3) and 6(2): whether a product is "already on its way to the Union frontier" is assessed
  when the measure takes effect and is an input.
* Art. 8: "before the entry into force of this Regulation" is read literally as before
  16 April 2015 (the codification may carry an earlier date from the repealed acts; the literal
  reading is used). The adoption by the European Parliament and the Council of measures is an
  input. Annex I codes are taken as written (8-digit CN codes), without correlation with later
  versions of the Combined Nomenclature.
* Art. 11: a restriction applied under a CMO instrument is treated as compatible with Art. 1.
* Qualitative assessments (critical situation, essential products, Union interest, urgency,
  necessity, Art. 10 justification and proportionality) are inputs.

Not modelled: the content of the export authorisation regime laid down by the Commission
(Art. 5(1)), the surveillance procedure specified by the Commission (Art. 4), Art. 9 (annual
report), the substantive limits of Art. 10 under the Treaties.
-/

namespace EuLaw.Trade.ExportRules

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments
  (addWorkingDays le_addWorkingDays addWorkingDays_mono addWorkingDays_isWorking)
open EuLaw.Trade.ImportRules (NationalGround Procedure)

/-! ## Annex I and Art. 8: emergency sharing of petroleum products -/

/-- Annex I: a product for the purposes of Art. 8, with an 8-digit CN code. -/
structure Product where
  /-- The 8-digit CN code (for example 27090010). -/
  cn : Nat
  /-- Annex I, CN 2710 19 31 to 2710 19 99: lubricating oil used in clocks and watches and the
      like, in receptacles of not more than 250 g net (excluded). -/
  clockLubricantSmall : Bool := false
  /-- Annex I, ex 2711 29 00: the gas is propane or butane. -/
  propaneOrButane : Bool := false
  deriving DecidableEq, Repr

/-- Annex I: whether the product is listed. -/
def annexI (p : Product) : Bool :=
  p.cn / 100 == 270900 ||
  (27101111 ≤ p.cn && p.cn ≤ 27101190) ||
  (27101911 ≤ p.cn && p.cn ≤ 27101929) ||
  (27101931 ≤ p.cn && p.cn ≤ 27101999 && !p.clockLubricantSmall) ||
  p.cn / 100 == 271112 ||
  p.cn / 100 == 271113 ||
  (p.cn == 27112900 && p.propaneOrButane)

/-- Art. 13: publication in OJ L 83 of 27 March 2015. -/
def published : Date := ⟨2015, 3, 27⟩

/-- Art. 13: entry into force, the twentieth day following publication. -/
def inForceDate : Date := ⟨2015, 4, 16⟩

/-- Art. 13: the twentieth day following publication is 16 April 2015. -/
theorem inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForceDate := by
  decide

/-- Art. 13: published in the same Official Journal issue as Regulation (EU) 2015/478. -/
theorem same_issue_as_imports : published = EuLaw.Trade.ImportRules.published := rfl

/-- Art. 12: the repealed act, Council Regulation (EC) No 1061/2009. -/
def repealed : String := "32009R1061"

/-- Art. 8: a national emergency sharing measure. -/
structure EmergencySharing where
  /-- Art. 8 and Annex I: the product concerned. -/
  product : Product
  /-- Art. 8: date of the international commitment providing for the system. -/
  commitment : Date
  /-- Art. 8: the European Parliament and the Council have adopted appropriate measures. -/
  unionMeasuresAdopted : Bool
  deriving DecidableEq, Repr

/-- Art. 8 first paragraph: the Member State is authorised to implement the system. -/
def emergencySharingAllowed (e : EmergencySharing) : Bool :=
  annexI e.product && decide (e.commitment < inForceDate) && !e.unionMeasuresAdopted

/-! ## Art. 1, 10, 11: free exportation and its exceptions -/

/-- Art. 1, 5, 6, 8, 10 and 11: the basis on which a quantitative restriction on exports rests. -/
inductive Basis where
  /-- Art. 5: Commission measure (export authorisation). -/
  | art5
  /-- Art. 6: Commission measure under the examination procedure. -/
  | art6
  /-- Art. 8: national emergency sharing system for Annex I products. -/
  | emergencySharing (e : EmergencySharing)
  /-- Art. 10: national restriction, with its ground if any. -/
  | national (g : Option NationalGround)
  /-- Art. 11: restriction under a CMO or Art. 352 instrument. -/
  | cmoInstrument
  deriving Repr

/-- Art. 1: a quantitative restriction on exports is compatible with the Regulation only when it
    rests on one of the bases in `Basis` with its conditions fulfilled. -/
def restrictionAllowed : Basis → Bool
  | .art5 | .art6 | .cmoInstrument => true
  | .emergencySharing e => emergencySharingAllowed e
  | .national g => g.isSome

/-- Art. 1: the principle of free exportation: a national restriction on no Art. 10 ground is
    not allowed. -/
theorem free_exportation : restrictionAllowed (.national none) = false := rfl

/-- Art. 10: each listed ground supports a national restriction. -/
theorem art10_grounds (g : NationalGround) : restrictionAllowed (.national (some g)) = true := rfl

/-- Art. 8: once the European Parliament and the Council have adopted measures, the national
    emergency sharing system is no longer authorised. -/
theorem art8_ends_with_union_measures (e : EmergencySharing) (h : e.unionMeasuresAdopted = true) :
    emergencySharingAllowed e = false := by
  simp [emergencySharingAllowed, h]

/-- Art. 8: only Annex I products qualify. -/
theorem art8_requires_annexI (e : EmergencySharing) (h : annexI e.product = false) :
    emergencySharingAllowed e = false := by
  simp [emergencySharingAllowed, h]

/-- Art. 8 second paragraph: the Member State informs the Commission, which communicates the
    measures adopted to the Council and the other Member States. -/
def art8Information : List String :=
  ["Member State to Commission: intended measures",
   "Commission to Council and other Member States: measures adopted"]

/-! ## Arts. 2, 3, 4: information, consultation and committee -/

/-- Art. 2: a Member State notifies the Commission where unusual market developments make it
    consider that protective measures might be necessary; the Commission advises the others. -/
def art2Notification (unusualDevelopments measuresMightBeNecessary : Bool) : Bool :=
  unusualDevelopments && measuresMightBeNecessary

/-- Art. 3(1): the committee assisting the Commission. -/
def committee : String := "Committee on Safeguards (Regulation (EU) 2015/478)"

/-- Art. 3(2), (3) and 5(1): the procedure for an Art. 5 measure: examination procedure, or the
    Art. 8 procedure of Reg 182/2011 with its Art. 5 in cases of urgency. -/
def art5Procedure (urgent : Bool) : Procedure :=
  if urgent then .immediatelyApplicable else .examination

/-- Art. 6(1) and 7(2): Art. 6 measures and their revocation or amendment follow the examination
    procedure (Art. 3(2)). -/
def art6Procedure : Procedure := .examination

/-- Art. 3: the Regulation never uses the advisory procedure. -/
theorem no_advisory (u : Bool) : art5Procedure u ≠ .advisory ∧ art6Procedure ≠ .advisory := by
  cases u <;> simp [art5Procedure, art6Procedure]

/-- Art. 4 with Art. 11 second paragraph: the Commission may request statistics and surveillance
    unless the CMO rules on trade require a licence or other export document for the product. -/
def art4Applies (cmoLicenceRequired : Bool) : Bool := !cmoLicenceRequired

/-! ## Art. 5: protective measures in a critical shortage -/

/-- Art. 5(1) and 7(1): who sets the procedure in motion. -/
inductive Initiator where
  /-- At the request of a Member State. -/
  | memberState
  /-- On the Commission's own initiative. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 5(1) and 6(1): the form of a protective measure. -/
inductive Form where
  /-- Art. 5(1): exports subject to the production of an export authorisation. -/
  | exportAuthorisation
  /-- Art. 6(3): quantitative restriction (quota). -/
  | quota
  /-- Any other appropriate measure, such as a prohibition. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1) and Art. 11: the facts on which an Art. 5 measure depends. -/
structure Art5Case where
  /-- Art. 5(1): a critical situation due to a shortage of essential products is to be
      prevented or remedied. -/
  criticalShortage : Bool
  /-- Art. 5(1): Union interests call for immediate intervention. -/
  immediateUnionInterest : Bool
  /-- Art. 11: the product is covered by CMO rules providing for quantitative export
      restrictions. -/
  cmoQuantitativeRules : Bool
  /-- Art. 5(1): the form of the measure. -/
  form : Form
  deriving DecidableEq, Repr

/-- Art. 5(1) and Art. 11 second paragraph: whether the Commission may adopt the Art. 5 measure. -/
def art5Available (c : Art5Case) : Bool :=
  c.criticalShortage && c.immediateUnionInterest && !c.cmoQuantitativeRules &&
    c.form == .exportAuthorisation

/-- Art. 6(1): grounds for Art. 6 measures. -/
inductive Art6Ground where
  /-- Art. 6(1)(a): critical situation owing to a shortage of essential products. -/
  | shortage
  /-- Art. 6(1)(b): international undertakings of the Union or of all the Member States. -/
  | internationalUndertakings
  deriving DecidableEq, Repr

/-- Art. 6(1): the Commission may adopt appropriate measures, of any form, where the interests of
    the Union so require and one of the grounds is met. Art. 11 does not exclude Art. 6. -/
def art6Available (unionInterest : Bool) (g : Option Art6Ground) : Bool :=
  unionInterest && g.isSome

/-- Art. 5(1): the Art. 5 measure requires a critical shortage. -/
theorem art5_needs_shortage (c : Art5Case) (h : c.criticalShortage = false) :
    art5Available c = false := by
  simp [art5Available, h]

/-- Art. 5(1): an Art. 5 measure can only be an export authorisation, never a quota. -/
theorem art5_only_authorisation (c : Art5Case) (h : c.form ≠ .exportAuthorisation) :
    art5Available c = false := by
  simp [art5Available, h]

/-- Art. 11: Art. 5 does not apply to products whose CMO trade rules provide for quantitative
    export restrictions. -/
theorem art5_excluded_cmo (c : Art5Case) (h : c.cmoQuantitativeRules = true) :
    art5Available c = false := by
  simp [art5Available, h]

/-- Art. 6 and 11: counterexample to "Art. 11 excludes protective measures for CMO products":
    a shortage of a CMO product with quantitative trade rules bars Art. 5 but not Art. 6. -/
theorem art6_open_for_cmo :
    art5Available ⟨true, true, true, .exportAuthorisation⟩ = false ∧
      art6Available true (some .shortage) = true := ⟨rfl, rfl⟩

/-- Non-vacuity: a genuine Art. 5 case exists. -/
theorem art5_witness : art5Available ⟨true, true, false, .exportAuthorisation⟩ = true := rfl

/-! ## Arts. 5(3) and 6(2): territorial scope and goods en route -/

/-- Art. 5(3) and 6(2): the coverage of a measure (`none` means all third countries, or the
    whole Union). -/
structure Coverage where
  /-- Destination third countries covered, by code. -/
  countries : Option (List String) := none
  /-- Regions of the Union of exportation covered, by code. -/
  regions : Option (List String) := none
  deriving DecidableEq, Repr

/-- Art. 5(3) and 6(2): an export shipment. -/
structure Shipment where
  /-- Destination third country. -/
  destination : String
  /-- Region of the Union from which the product is exported. -/
  region : String
  /-- Already on its way to the Union frontier when the measure takes effect. -/
  enRoute : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3) and 6(2): whether the coverage reaches the destination and the region. -/
def Coverage.covers (c : Coverage) (dest region : String) : Bool :=
  (c.countries.map (·.contains dest)).getD true && (c.regions.map (·.contains region)).getD true

/-- Art. 5(3) and 6(2): whether a measure affects a shipment. -/
def affects (c : Coverage) (s : Shipment) : Bool :=
  !s.enRoute && c.covers s.destination s.region

/-- Art. 5(3) and 6(2): products already on their way to the Union frontier are never affected. -/
theorem enRoute_unaffected (c : Coverage) (s : Shipment) (h : s.enRoute = true) :
    affects c s = false := by
  simp [affects, h]

/-- Art. 5(3) and 6(2): an unlimited measure affects every shipment not yet en route. -/
theorem unlimited_affects (s : Shipment) (h : s.enRoute = false) : affects {} s = true := by
  simp [affects, h, Coverage.covers]

/-! ## Arts. 5(4) and 5(5): time limits -/

/-- Art. 5(4): last day for the Commission's decision on a Member State's request, five working
    days from receipt. -/
def requestDecisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 5

/-- Art. 5(4) and Art. 5(1): a deadline runs only on a Member State's request. -/
def decisionDeadline (hol : List Date) : Initiator → Date → Option Nat
  | .memberState, r => some (requestDecisionDeadline hol r)
  | .commission, _ => none

/-- Art. 5(4) of this Regulation and Art. 15(6) of Regulation (EU) 2015/478 set the same five
    working days. -/
theorem same_as_imports (hol : List Date) (r : Date) :
    requestDecisionDeadline hol r = EuLaw.Trade.ImportRules.requestDecisionDeadline hol r.toDays :=
  rfl

/-- Art. 5(4): at least five calendar days after receipt. -/
theorem requestDecisionDeadline_ge (hol : List Date) (r : Date) :
    r.toDays + 5 ≤ requestDecisionDeadline hol r := le_addWorkingDays hol _ 5

/-- Art. 5(4): the deadline falls on a working day. -/
theorem requestDecisionDeadline_isWorking (hol : List Date) (r : Date) :
    isWorkingDay hol (requestDecisionDeadline hol r) = true := addWorkingDays_isWorking hol _ 4

/-- Art. 5(5): last day for deciding whether to adopt Art. 6 measures, 12 working days after the
    entry into force of the Art. 5 measure. -/
def art6DecisionDeadline (hol : List Date) (entry : Date) : Nat :=
  addWorkingDays hol entry.toDays 12

/-- Art. 5(5): the 12 working days end at least 12 calendar days after entry into force. -/
theorem art6DecisionDeadline_ge (hol : List Date) (e : Date) :
    e.toDays + 12 ≤ art6DecisionDeadline hol e := le_addWorkingDays hol _ 12

/-- Art. 5(4) and (5): from the same day, the five working days end no later than the twelve. -/
theorem five_le_twelve (hol : List Date) (d : Date) :
    requestDecisionDeadline hol d ≤ art6DecisionDeadline hol d :=
  addWorkingDays_mono hol _ (by decide)

/-- Art. 5(5): the end of the six weeks after entry into force (with Art. 3(4) of 1182/71). -/
def sixWeekEnd (hol : List Date) (entry : Date) : Nat := periodEnd hol entry (.weeks 6)

/-- Art. 5(5): the six weeks last at least 42 calendar days. -/
theorem sixWeekEnd_ge (hol : List Date) (e : Date) : e.toDays + 42 ≤ sixWeekEnd hol e :=
  lastDay_le_periodEnd hol e (.weeks 6)

/-- Art. 5(5): the six weeks end on a working day. -/
theorem sixWeekEnd_isWorking (hol : List Date) (e : Date) :
    isWorkingDay hol (sixWeekEnd hol e) = true := periodEnd_isWorking hol e _

/-- Art. 5(5): Art. 6 measures adopted (on day `a`) in time, at the latest at the end of the six
    weeks. -/
def timelyArt6 (hol : List Date) (entry : Date) : Option Date → Bool
  | some a => decide (a.toDays ≤ sixWeekEnd hol entry)
  | none => false

/-- Art. 5(5): on day `day`, the Art. 5 measure is deemed revoked: the six weeks have ended and no
    Art. 6 measure was adopted in time. -/
def deemedRevoked (hol : List Date) (entry : Date) (art6 : Option Date) (day : Nat) : Bool :=
  decide (sixWeekEnd hol entry < day) && !timelyArt6 hol entry art6

/-- Art. 5(5): once deemed revoked, the measure stays revoked on every later day. -/
theorem deemedRevoked_mono (hol : List Date) (e : Date) (a : Option Date) {d₁ d₂ : Nat}
    (hd : d₁ ≤ d₂) (h : deemedRevoked hol e a d₁ = true) : deemedRevoked hol e a d₂ = true := by
  simp only [deemedRevoked, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Art. 5(5): without Art. 6 measures, the measure is deemed revoked after the six weeks. -/
theorem revoked_without_art6 (hol : List Date) (e : Date) (d : Nat) (h : sixWeekEnd hol e < d) :
    deemedRevoked hol e none d = true := by
  simp [deemedRevoked, timelyArt6, h]

/-- Art. 5(5): never deemed revoked within the first 42 days after entry into force. -/
theorem not_revoked_early (hol : List Date) (e : Date) (a : Option Date) (d : Nat)
    (h : d ≤ e.toDays + 42) : deemedRevoked hol e a d = false := by
  have := sixWeekEnd_ge hol e
  simp only [deemedRevoked, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; omega

/-- Art. 5(5): timely Art. 6 measures prevent the deemed revocation. -/
theorem timely_art6_keeps (hol : List Date) (e a : Date) (ha : a.toDays ≤ sixWeekEnd hol e)
    (d : Nat) : deemedRevoked hol e (some a) d = false := by
  simp [deemedRevoked, timelyArt6, ha]

/-! ## Art. 5 measure in force, with the urgency procedure -/

open EuLaw.Institutions.Comitology (Opinion art8RemainsInForce art8ValidityEnd) in
/-- Art. 5(2), 5(5) and 3(3): whether an Art. 5 measure is in force on day `day`. It takes effect
    on `entry`; it is deemed revoked under Art. 5(5); adopted under the urgency procedure, it is
    also bound by Art. 8(2) and (4) of Reg 182/2011 (six months, repeal on a negative opinion;
    `opinion` is `none` before the committee delivers one). -/
def art5InForce (hol : List Date) (urgent : Bool) (entry : Date) (art6 : Option Date)
    (opinion : Option Opinion) (day : Nat) : Bool :=
  decide (entry.toDays ≤ day) && !deemedRevoked hol entry art6 day &&
    (!urgent || (art8RemainsInForce true (opinion.getD .positive) &&
      decide (day ≤ art8ValidityEnd entry)))

/-- Art. 5(5): an Art. 5 measure not followed by Art. 6 measures is out of force after the six
    weeks. -/
theorem art5_lapses (hol : List Date) (u : Bool) (e : Date) (o : Option _) (d : Nat)
    (h : sixWeekEnd hol e < d) : art5InForce hol u e none o d = false := by
  simp [art5InForce, revoked_without_art6 hol e d h]

/-- Art. 3(3) with Art. 8(4) of Reg 182/2011: a negative opinion of the committee ends an urgent
    Art. 5 measure. -/
theorem urgent_negative_ends (hol : List Date) (e : Date) (a : Option Date) (d : Nat) :
    art5InForce hol true e a (some .negative) d = false := by
  simp [art5InForce, EuLaw.Institutions.Comitology.art8RemainsInForce]

/-- Art. 5(2): a measure takes effect immediately: in force on the day of adoption (examination
    procedure). -/
theorem art5_immediate (hol : List Date) (e : Date) (a : Option Date) :
    art5InForce hol false e a none e.toDays = true := by
  have := not_revoked_early hol e a e.toDays (by omega)
  simp [art5InForce, this]

/-! ## Art. 6(3) and Art. 7: quotas and review -/

/-- Art. 6(3): the matters of which account is taken for a quantitative restriction. -/
inductive QuotaFactor where
  /-- Art. 6(3)(a): exports under contracts concluded on normal terms before the measure and
      notified by the Member State. -/
  | priorContracts
  /-- Art. 6(3)(b): avoiding jeopardising the aim of the restriction. -/
  | aim
  deriving DecidableEq, Repr

/-- Art. 6(3): a quantitative restriction took both factors into account. -/
def art6_3Complied (considered : List QuotaFactor) : Bool :=
  considered.contains .priorContracts && considered.contains .aim

/-- Art. 7: steps in the review of an Art. 5 or 6 measure in operation. -/
inductive ReviewStep where
  /-- Art. 7(1)(a): examine the effects of the measure. -/
  | examineEffects
  /-- Art. 7(1)(b): ascertain whether the measure is still necessary. -/
  | checkNecessity
  /-- Art. 7(1) second subparagraph: inform the Member States that it is still necessary. -/
  | informStillNecessary
  /-- Art. 7(2): revoke or amend the measure. -/
  | revokeOrAmend
  deriving DecidableEq, Repr

/-- Art. 7: the comitology procedure a review step requires (`none`: no committee). -/
def reviewProcedure : ReviewStep → Option Procedure
  | .revokeOrAmend => some .examination
  | _ => none

/-- Art. 7(1): review steps are possible only while the measure is in operation; either a Member
    State or the Commission may initiate them. -/
def reviewAllowed (_i : Initiator) (inOperation : Bool) : Bool := inOperation

/-- Art. 7(2): revocation or amendment is the only review step that needs the committee. -/
theorem review_committee_only_for_revocation (s : ReviewStep) :
    (reviewProcedure s).isSome = true ↔ s = .revokeOrAmend := by
  cases s <;> simp [reviewProcedure]

/-! ## Wave completion: Arts. 2, 4, 6 to 11 -/

/-- Art. 2: the notification of unusual developments is passed by the Commission to the other
    Member States. -/
def art2Recipients : List String := ["Commission", "other Member States (via the Commission)"]

/-- Art. 4: steps of an export surveillance request. -/
def art4Steps : List String :=
  ["Commission requests data or surveillance", "Member State applies national law and Commission procedure",
   "Member State forwards the data", "Commission informs the other Member States"]

/-- Art. 6(1): measures need the interests of the Union. -/
def art6UnionInterest (unionInterestsRequire : Bool) : Bool := unionInterestsRequire

/-- Art. 7(1): review of measures in operation, on request of a Member State or on the
    Commission's own initiative. -/
def art7ReviewStarts (memberStateRequest ownInitiative : Bool) : Bool := memberStateRequest || ownInitiative

/-- Art. 7(1): if the measure is still necessary, the Commission informs the Member States. -/
def art7InformMemberStates (stillNecessary : Bool) : Bool := stillNecessary

/-- Art. 8: national emergency sharing measures are notified to the Commission, which passes them
    to the Council and the other Member States. -/
def art8Chain : List String := ["Member State", "Commission", "Council and other Member States"]

/-- Art. 9: implementation information goes into the annual trade defence report under
    Art. 22a of Regulation 1225/2009. -/
def art9Report : String := "annual report under Regulation (EC) No 1225/2009, Art. 22a"

/-- Art. 10: the six grounds for national quantitative export restrictions. -/
inductive Art10Ground where
  | publicMorality | publicPolicy | publicSecurity | healthAndLife | nationalTreasures | industrialProperty
  deriving DecidableEq, Repr

def art10GroundsList : List Art10Ground :=
  [.publicMorality, .publicPolicy, .publicSecurity, .healthAndLife, .nationalTreasures, .industrialProperty]

theorem art10GroundsList_length : art10GroundsList.length = 6 := rfl

/-- Art. 11: the Regulation complements the CMO and Art. 352 instruments; Art. 5 does not apply
    where those rules provide for export restrictions, Art. 4 not where they require a licence. -/
def art11Art5Applies (cmoProduct cmoProvidesRestrictions : Bool) : Bool :=
  !(cmoProduct && cmoProvidesRestrictions)

def art11Art4Applies (cmoProduct cmoRequiresLicence : Bool) : Bool :=
  !(cmoProduct && cmoRequiresLicence)

end EuLaw.Trade.ExportRules
