import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Transport.InlandNavigationQualifications

/-!
# Directive (EU) 2016/1629: technical requirements for inland waterway vessels

Source: Directive (EU) 2016/1629 of the European Parliament and of the Council of 14 September
2016 laying down technical requirements for inland waterway vessels, amending Directive
2009/100/EC and repealing Directive 2006/87/EC, OJ L 252, 16.9.2016, p. 118,
ELI <http://data.europa.eu/eli/dir/2016/1629/oj>, CELEX 32016L1629.

Version used: the consolidated text 02016L1629-20260101, retrieved from CELLAR, which includes
Commission Delegated Directive (EU) 2018/970 (M1, Annexes II, III and V), Delegated Regulations
(EU) 2019/1668 (M2), 2021/1308 (M3, Annexes I and II), 2023/2477 (M4, Annex I as replaced) and
2025/2177 (M5, Annex II: ES-TRIN standard 2025/1), and the corrigendum OJ L 181, 5.7.2019,
p. 123 (C1). CELLAR records no amending act later than Delegated Regulation 2025/2177, which the
consolidated text already includes. No judgment of the Court of Justice is linked to the
Directive by CELLAR; none is cited. Pending proposals were not checked against their text; none
is modelled.

Annex II is a single sentence referring to the ES-TRIN standard 2025/1; the content of ES-TRIN
(technical requirements and its transitional provisions) is not part of the Directive's text and
is an input here (Booleans such as "complies with Annexes II and V").

Scope reuses the size thresholds of Directive (EU) 2017/2397 (`InlandNavigationQualifications`),
whose Art. 2(1) covers the same craft plus craft needing an ADN certificate of approval; Member
States are `Institutions.MemberState`; deadlines use Regulation 1182/71 (`Time.Reg1182_71`).

## Units

Lengths in centimetres, volumes in cubic centimetres (as in `InlandNavigationQualifications`),
water displacement in litres, dead weight in kilograms, speeds in km/h.

## Checked figures and rules

* Art. 1: technical requirements for craft on the waterways of Art. 4 and their classification.
* Art. 2(1): vessels of 20 m or more (a); L × B × T of 100 m³ or more (b); tugs and pushers
  intended for towing, pushing or moving alongside craft of (a) or (b) or floating equipment (c);
  passenger vessels (d); floating equipment (e). Art. 2(2): ferries, naval vessels, and seagoing
  ships operating or based on tidal waters or operating temporarily on inland waterways that
  carry the certificates of the four indents, are excluded.
* Art. 3: craft, vessel, inland waterway vessel, tug, pusher, passenger vessel (more than 12
  passengers), floating equipment, establishment and object, recreational craft, high-speed vessel
  (motorised, over 40 km/h in relation to water), water displacement, L, B, T, linked waterways.
* Art. 4(1): Zones 1 and 2 (Chapter 1 of Annex I), Zone 3 (Chapter 2), Zone 4 (all other
  waterways navigable under national law), Zone R (those of the zones for which certificates are
  issued under Art. 22 of the Revised Convention for Rhine Navigation as worded on 6 October
  2016). Art. 4(2): Annex I amended only on request of the Member State concerned.
* Annex I (as replaced by Delegated Regulation 2023/2477): the Member States having waterways in
  each Zone, transcribed from the country headings; a sample of named waterways.
* Art. 5: compliance attested by a certificate.
* Art. 6: issue by competent authorities after checking that no valid Art. 7 certificate was
  already issued (Art. 6(1)); technical inspection before putting into service (Art. 6(4));
  voluntary certificate on request for craft outside the Directive (Art. 6(7)).
* Art. 7: on Zone R, a Rhine certificate or a Union certificate attesting full compliance with
  established equivalence; elsewhere, a Union or a Rhine certificate plus any supplementary
  certificate.
* Art. 8: supplementary Union certificate under Art. 23.
* Art. 9: the seven grounds for a provisional certificate; validity of one single trip within at
  most one month (points (a), (d), (e), (f)), an appropriate duration (points (b), (c)), six
  months extendable by six months at a time until the implementing act (point (g)).
* Art. 10: validity of at most five years for passenger and high-speed vessels and ten years for
  other craft, also for craft already in operation (Art. 10(2)).
* Art. 11: exceptional extension without inspection, at most six months, by the authority that
  issued or renewed the certificate.
* Art. 12: renewal after a technical inspection by any notified competent authority.
* Art. 13: replacement on declaration of loss or return of the damaged certificate; duplicate.
* Art. 14: inspection before any further voyage after major alterations or repairs; information
  of the original authority within 30 days of a new certificate issued in another Member State.
* Art. 15: reasons and appeal information for refusals; withdrawal only by the issuing or
  renewing authority, when the craft ceases to comply.
* Art. 16: recognition of third-country certificates for navigation within the Member State.
* Art. 17: registers of the certificates of Arts. 6, 8, 9 and 12.
* Art. 18: one ENI per craft, unchanged for life, in the certificate; Annex V, Art. 2.18: eight
  Arabic numerals.
* Art. 19: EHDB data, the four purposes of processing, deletion on scrapping.
* Art. 20: inspections may be waived on a valid attestation of a recognised classification
  society.
* Art. 21: recognition on the 14 criteria of Annex VI; societies recognised under Directive
  2006/87/EC by 6 October 2016 retain recognition; list by 7 October 2017.
* Art. 22: control of certificates; information within seven days of the control (Art. 22(1))
  and of the decision (Art. 22(4)); voyage may be stopped without a valid certificate or in case
  of manifest danger.
* Art. 23: additional requirements on Zones 1 and 2 and for passenger vessels on non-linked
  Zone 3 waterways (Annex III); disapplication of transitional provisions for passenger vessels
  on non-linked waterways from 30 December 2008; reductions on Zones 3 and 4 (Annex IV, two
  lists); notification at least six months before application.
* Art. 24: derogations for non-linked waterways and for craft laid down before 1 January 1950
  of at most 350 t dead weight or, not carrying goods, under 100 m³ displacement; local journeys
  and harbour areas.
* Arts. 25, 26, 27: derogations and equivalences by implementing act, stated in the certificate;
  register of type-approved equipment.
* Art. 28: documents issued under Directive 2006/87/EC before 6 October 2018 stay valid until
  they expire.
* Art. 29: craft excluded from Directive 82/714/EEC but covered: inspection on expiry of the
  current certificate and no later than 30 December 2018; shortcomings; manifest danger presumed
  for structural soundness, navigation, manoeuvrability or special features.
* Art. 30: temporary requirements under Art. 1.06 of Annex II to Directive 2006/87/EC stay valid
  until they expire.
* Art. 31: delegated acts adapting Annexes II to VI.
* Art. 32: delegation for five years from 6 October 2016, report nine months and opposition
  three months before the end; objection period of two months, extendable by two.
* Art. 33: advisory procedure (Art. 4 of Regulation 182/2011); written procedure ended by the
  chair. Art. 34: review report before 7 October 2021. Art. 35: penalties.
* Art. 36: Directive 2009/100/EC now covers goods vessels of 20 t dead weight or more with a
  length under 20 m and L × B × T under 100 m³.
* Art. 37: transposition and application by 7 October 2018; Art. 37(3) exemption.
  Art. 38: repeal of Directive 2006/87/EC from 7 October 2018. Art. 39: entry into force on the
  twentieth day after publication (6 October 2016). Art. 40: addressed to 16 Member States.

## Assumptions

1. Art. 2(2)(c): the proviso on certificates attaches to point (c) only; the four indents are
   alternatives by category of ship, and the three certificates of the first indent are
   cumulative.
2. Art. 7(a): the text asks for no supplementary certificate on Zone R; Art. 7(b) adds them on
   other waterways. Where additional requirements adopted under Art. 23(1) or (2) and approved
   under Art. 23(5) apply on the waterway (Art. 8(1)), Art. 23(6) lets compliance be specified
   either in the Union certificate or in a supplementary certificate; a craft holding only a
   Rhine certificate therefore needs the supplementary one. Reductions under Art. 23(4) may also
   be recorded in either certificate; they are not modelled as a carriage duty.
3. Art. 10 and Art. 11: a certificate stated to run for N years from its issue may run until the
   day of the same date N years later (Art. 3(2)(c) of Regulation 1182/71), with no extension to
   the next working day, since the certificate states its own expiry date.
4. Art. 23(4) and Annex IV: a reduction applies to a craft only if allowed for every zone it
   operates on; the different wording "collective life-saving appliances" (Zone 3) and
   "life-saving appliances" (Zone 4) is kept literally.
5. Art. 29(4): the presumption of manifest danger is treated as conclusive, and the authority's
   own finding of manifest danger is an input.
6. Art. 28 says "before 6 October 2018" while Arts. 37 and 38 use 7 October 2018: the text is
   kept, so a document issued on 6 October 2018 is outside Art. 28.
7. Art. 9(3)(a): "a suitable period, which shall not exceed one month" runs from the issue of
   the provisional certificate.
8. Art. 6(1) only requires the authority to verify that no valid Art. 7 certificate was already
   issued; the model reads this as a bar to issuing a second certificate.
9. Art. 11: each extension is capped at six months; the text does not say whether an extension
   may be repeated, and the model does not exclude it.
10. The Zone R status of the German Rhine in the examples and tests is an illustration: the
   Directive does not list the Zone R waterways.
-/

namespace EuLaw.Transport.InlandWaterwayVessels

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEnd)
open EuLaw.Institutions (MemberState allStates)

/-! ## Dates (Arts. 4, 21, 23, 28, 29, 32, 34, 37 to 39) -/

/-- Art. 39: publication in the Official Journal (OJ L 252, 16.9.2016, p. 118). -/
def published : Date := ⟨2016, 9, 16⟩

/-- Art. 39: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 39: the Directive entered into force on 6 October 2016. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 10, 6⟩ := by decide

/-- Art. 4(1)(b): the wording date of Art. 22 of the Revised Convention for Rhine Navigation. -/
def rhineWordingDate : Date := ⟨2016, 10, 6⟩

/-- Art. 21(4): classification societies recognised by this date retain recognition. -/
def recognitionCutoff : Date := ⟨2016, 10, 6⟩

/-- Art. 32(2): start of the five-year delegation. -/
def delegationStart : Date := ⟨2016, 10, 6⟩

/-- Arts. 4(1)(b), 21(4) and 32(2) all use the date of entry into force (Art. 39). -/
theorem dates_of_entry_into_force :
    rhineWordingDate = entryIntoForce ∧ recognitionCutoff = entryIntoForce ∧
    delegationStart = entryIntoForce := by decide

/-- Art. 21(5): first publication of the list of recognised classification societies. -/
def classificationListDeadline : Date := ⟨2017, 10, 7⟩

/-- Art. 37(1): transposition deadline and date of application. -/
def transpositionDeadline : Date := ⟨2018, 10, 7⟩

/-- Art. 38: repeal of Directive 2006/87/EC. -/
def repealDate : Date := ⟨2018, 10, 7⟩

/-- Art. 28: documents under Directive 2006/87/EC issued before this date stay valid. -/
def art28Cutoff : Date := ⟨2018, 10, 6⟩

/-- Art. 29(1): latest date of the technical inspection of craft excluded from Directive
82/714/EEC. -/
def art29Deadline : Date := ⟨2018, 12, 30⟩

/-- Art. 23(3): date from which full compliance may be required of passenger vessels on
non-linked waterways. -/
def art23_3Date : Date := ⟨2008, 12, 30⟩

/-- Art. 34: the review report is due before this date. -/
def reviewDeadline : Date := ⟨2021, 10, 7⟩

/-- Art. 32(2): end of the first five-year period of delegation. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- Art. 32(2): the delegation report is due nine months before the end. -/
def delegationReportBy : Date := ⟨2021, 1, 6⟩

/-- Art. 32(2): the opposition to tacit extension is due three months before the end. -/
def oppositionBy : Date := ⟨2021, 7, 6⟩

/-- Art. 32(2): the five years end on 6 October 2021; report and opposition dates are nine and
three months before. -/
theorem delegation_dates :
    delegationEnd = ⟨2021, 10, 6⟩ ∧ delegationReportBy.addMonths 9 = delegationEnd ∧
    oppositionBy.addMonths 3 = delegationEnd := by decide

/-- Art. 32(6): last day for objections to a delegated act notified on `notified`, two months or
four months if extended. -/
def objectionLastDay (notified : Date) (extended : Bool) : Nat :=
  Period.lastDay notified (.months (if extended then 4 else 2))

/-- Arts. 21, 28, 29, 34, 37 to 39: the dates are in order. -/
theorem dates_in_order :
    published < entryIntoForce ∧ entryIntoForce < classificationListDeadline ∧
    classificationListDeadline < art28Cutoff ∧ art28Cutoff < transpositionDeadline ∧
    transpositionDeadline = repealDate ∧ repealDate < art29Deadline ∧
    art29Deadline < reviewDeadline := by decide

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Art. 3(a): a craft is a vessel or floating equipment; the kinds of Directive 2017/2397
(`InlandNavigationQualifications.CraftKind`) are the same. -/
abbrev CraftKind := EuLaw.Transport.InlandNavigationQualifications.CraftKind

/-- Art. 2(2)(c): the category of a seagoing ship, which decides the certificates it carries. -/
inductive SeagoingClass where
  /-- First indent: covered by SOLAS, the Load Lines Convention and Marpol. -/
  | convention
  /-- Second indent: not covered by SOLAS, the 1966 Load Lines Convention or Marpol. -/
  | nonConvention
  /-- Third indent: passenger vessel not covered by any of the Conventions. -/
  | passengerNonConvention
  /-- Fourth indent: recreational craft not covered by any of the Conventions. -/
  | recreationalNonConvention
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): the certificates a seagoing ship may carry. -/
inductive SeagoingCert where
  /-- First indent: SOLAS certificate or equivalent. -/
  | solas
  /-- First indent: 1966 Load Lines certificate or equivalent. -/
  | loadLines
  /-- First indent: IOPP certificate under Marpol 1973/78. -/
  | iopp
  /-- Second indent: the certificates and freeboard marks required by the flag State. -/
  | flagStateCertsAndFreeboard
  /-- Third indent: certificate under Directive 2009/45/EC. -/
  | dir2009_45
  /-- Fourth indent: flag State certificate demonstrating an adequate level of safety. -/
  | flagStateSafety
  deriving DecidableEq, Repr

/-- Art. 2(2)(c): the certificates required of each category (Assumption 1). -/
def SeagoingClass.required : SeagoingClass → List SeagoingCert
  | .convention => [.solas, .loadLines, .iopp]
  | .nonConvention => [.flagStateCertsAndFreeboard]
  | .passengerNonConvention => [.dir2009_45]
  | .recreationalNonConvention => [.flagStateSafety]

/-- Arts. 2 and 3: the facts about a craft. -/
structure Craft where
  /-- Art. 3(a). -/
  kind : CraftKind := .vessel
  /-- Art. 3(m): length L, in centimetres. -/
  lengthCm : Nat := 0
  /-- Art. 3(n): breadth B, in centimetres. -/
  breadthCm : Nat := 0
  /-- Art. 3(o): draught T, in centimetres. -/
  draughtCm : Nat := 0
  /-- Art. 3(d), (e): a tug or a pusher. -/
  tugOrPusher : Bool := false
  /-- Art. 2(1)(c): intended for towing, pushing or moving alongside craft of points (a) or (b)
  or floating equipment. -/
  servesScopeCraft : Bool := false
  /-- Art. 3(f): number of passengers it is constructed and equipped to carry. -/
  maxPassengers : Nat := 0
  /-- Art. 3(k): motorised. -/
  motorised : Bool := true
  /-- Art. 3(k): maximum speed in relation to water, in km/h. -/
  maxSpeedKmh : Nat := 0
  /-- Art. 2(2)(a): a ferry. -/
  ferry : Bool := false
  /-- Art. 2(2)(b): a naval vessel. -/
  naval : Bool := false
  /-- Art. 3(b): a seagoing ship rather than an inland waterway vessel (Art. 3(c)). -/
  seagoing : Bool := false
  /-- Art. 2(2)(c)(i), (ii): operates or is based on tidal waters, or operates temporarily on
  inland waterways. -/
  tidalOrTemporary : Bool := false
  /-- Art. 2(2)(c): the category of the seagoing ship. -/
  seagoingClass : SeagoingClass := .convention
  /-- Art. 2(2)(c): the certificates carried. -/
  seagoingCerts : List SeagoingCert := []
  deriving Repr

/-- Art. 3(f): a passenger vessel is a vessel equipped to carry more than 12 passengers. -/
def Craft.passengerVessel (c : Craft) : Bool := c.kind == .vessel && decide (12 < c.maxPassengers)

/-- Art. 3(k): a high-speed vessel is a motorised craft capable of over 40 km/h in relation to
water. -/
def Craft.highSpeed (c : Craft) : Bool := c.motorised && decide (40 < c.maxSpeedKmh)

/-- Art. 2(1)(a): 20 metres, the threshold of Directive 2017/2397, in centimetres. -/
abbrev lengthThresholdCm : Nat := EuLaw.Transport.InlandNavigationQualifications.lengthThresholdCm

/-- Art. 2(1)(b): 100 cubic metres, the threshold of Directive 2017/2397, in cm³. -/
abbrev volumeThresholdCm3 : Nat :=
  EuLaw.Transport.InlandNavigationQualifications.volumeThresholdCm3

/-- Art. 2(1): the craft is of a type to which the Directive applies. -/
def Craft.art2_1 (c : Craft) : Bool :=
  match c.kind with
  | .floatingEquipment => true
  | .vessel =>
    decide (lengthThresholdCm ≤ c.lengthCm) ||
    decide (volumeThresholdCm3 ≤ c.lengthCm * c.breadthCm * c.draughtCm) ||
    (c.tugOrPusher && c.servesScopeCraft) || decide (12 < c.maxPassengers)

/-- Art. 2(2)(c): the seagoing ship carries every certificate of its category. -/
def Craft.carriesSeagoingCerts (c : Craft) : Bool :=
  c.seagoingClass.required.all (fun x => c.seagoingCerts.contains x)

/-- Art. 2(2): the exclusions (Assumption 1). -/
def Craft.excluded (c : Craft) : Bool :=
  c.ferry || c.naval || (c.seagoing && c.tidalOrTemporary && c.carriesSeagoingCerts)

/-- Art. 2: the Directive applies to the craft. -/
def Craft.subject (c : Craft) : Bool := c.art2_1 && !c.excluded

/-- Art. 2(1)(e): floating equipment is covered whatever its size. -/
theorem floatingEquipment_art2_1 (c : Craft) (h : c.kind = .floatingEquipment) :
    c.art2_1 = true := by
  simp [Craft.art2_1, h]

/-- Art. 2(1)(a): a vessel of 20 metres or more is covered. -/
theorem long_vessel_art2_1 (c : Craft) (hk : c.kind = .vessel) (h : 2000 ≤ c.lengthCm) :
    c.art2_1 = true := by
  simp [Craft.art2_1, hk, lengthThresholdCm,
    EuLaw.Transport.InlandNavigationQualifications.lengthThresholdCm, h]

/-- Art. 2(1)(d): every passenger vessel is covered. -/
theorem passengerVessel_art2_1 (c : Craft) (h : c.passengerVessel = true) :
    c.art2_1 = true := by
  simp only [Craft.passengerVessel, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  simp [Craft.art2_1, h.1, h.2]

/-- Art. 2(2): the exclusions prevail over Art. 2(1). -/
theorem excluded_not_subject (c : Craft) (h : c.excluded = true) : c.subject = false := by
  simp [Craft.subject, h]

/-- Art. 2(2)(a): a ferry is never subject to the Directive. -/
theorem ferry_not_subject (c : Craft) (h : c.ferry = true) : c.subject = false := by
  simp [Craft.subject, Craft.excluded, h]

/-- Art. 2(2)(c): an inland waterway vessel (not seagoing) that is no ferry and no naval vessel
is subject exactly when Art. 2(1) applies. -/
theorem inland_subject_iff (c : Craft) (hs : c.seagoing = false) (hf : c.ferry = false)
    (hn : c.naval = false) : c.subject = c.art2_1 := by
  simp [Craft.subject, Craft.excluded, hs, hf, hn]

/-- Art. 2(2)(c): a seagoing ship lacking one certificate of its category stays subject. -/
theorem seagoing_without_certs_subject (c : Craft) (h1 : c.art2_1 = true)
    (hf : c.ferry = false) (hn : c.naval = false) (hc : c.carriesSeagoingCerts = false) :
    c.subject = true := by
  simp [Craft.subject, Craft.excluded, h1, hf, hn, hc]

/-- Art. 2(1) of this Directive in terms of Directive 2017/2397: the same facts, with no ADN
certificate of approval. -/
def Craft.toQualifications (c : Craft) : EuLaw.Transport.InlandNavigationQualifications.Craft :=
  { kind := c.kind, lengthCm := c.lengthCm, breadthCm := c.breadthCm, draughtCm := c.draughtCm,
    tugOrPusher := c.tugOrPusher, servesScopeCraft := c.servesScopeCraft,
    maxPassengers := c.maxPassengers, adnApproval := false }

/-- Art. 2(1): the craft covered here are exactly the craft covered by Art. 2(1)(a) to (d) and
(f) of Directive 2017/2397. -/
theorem art2_1_eq_qualifications (c : Craft) :
    c.art2_1 = c.toQualifications.inScope := by
  cases hk : c.kind <;>
    simp [Craft.art2_1, Craft.toQualifications,
      EuLaw.Transport.InlandNavigationQualifications.Craft.inScope,
      EuLaw.Transport.InlandNavigationQualifications.Craft.passengerVessel, hk]

/-- Art. 2(1): every craft in the scope of this Directive is in the scope of Directive
2017/2397. -/
theorem art2_1_implies_qualifications (c : Craft) (h : c.art2_1 = true) :
    c.toQualifications.inScope = true := by
  rw [← art2_1_eq_qualifications]; exact h

/-- Art. 2(1), counterexample to the converse: a 15 m tanker with an ADN certificate of approval
is covered by Directive 2017/2397 (Art. 2(1)(e)) but not by this Directive. -/
theorem adn_tanker_only_qualifications :
    EuLaw.Transport.InlandNavigationQualifications.Craft.inScope
        { lengthCm := 1500, breadthCm := 400, draughtCm := 100, adnApproval := true } = true ∧
      Craft.art2_1 { lengthCm := 1500, breadthCm := 400, draughtCm := 100 } = false := by
  decide

/-- Art. 6(7): a craft outside the Directive may get a Union certificate on request if it
fulfils the requirements. -/
def mayHoldUnionCertificate (c : Craft) (requested fulfils : Bool) : Bool :=
  c.subject || (requested && fulfils)

/-! ## Waterway zones (Art. 4, Annex I) -/

/-- Art. 4(1)(a): the four zones. -/
inductive Zone where
  | z1
  | z2
  | z3
  | z4
  deriving DecidableEq, Repr

/-- Art. 4(1)(a)(i), (ii): the zones listed in Annex I (Chapter 1: Zones 1 and 2; Chapter 2:
Zone 3). Zone 4 is residual and not listed. -/
inductive AnnexIZone where
  | z1
  | z2
  | z3
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): the zone of an Annex I listing. -/
def AnnexIZone.toZone : AnnexIZone → Zone
  | .z1 => .z1
  | .z2 => .z2
  | .z3 => .z3

/-- Art. 4(1) and Art. 3(p): the facts about a waterway. -/
structure Waterway where
  /-- Art. 4(2): the Member State on whose territory it lies. -/
  state : MemberState
  /-- Art. 4(1)(a)(i), (ii): its listing in Annex I, if any. -/
  listed : Option AnnexIZone := none
  /-- Art. 4(1)(b): certificates are issued for it under Art. 22 of the Revised Convention for
  Rhine Navigation (Zone R). -/
  zoneR : Bool := false
  /-- Art. 3(p): linked to the inland waterways of another Member State. -/
  linked : Bool := true
  deriving Repr

/-- Art. 4(1)(a): the zone of a waterway; Zone 4 when not listed in Annex I. -/
def Waterway.zone (w : Waterway) : Zone :=
  match w.listed with
  | some z => z.toZone
  | none => .z4

/-- Art. 4(1)(a)(iii): every waterway not listed in Annex I is Zone 4. -/
theorem unlisted_zone4 (w : Waterway) (h : w.listed = none) : w.zone = .z4 := by
  simp [Waterway.zone, h]

/-- Art. 4(1)(a): a listed waterway is never Zone 4. -/
theorem listed_not_zone4 (w : Waterway) (z : AnnexIZone) (h : w.listed = some z) :
    w.zone ≠ .z4 := by
  cases z <;> simp [Waterway.zone, h, AnnexIZone.toZone]

open EuLaw.Institutions.MemberState in
/-- Annex I, Chapters 1 and 2: the Member States with waterways in each listed zone, from the
country headings of Annex I as replaced by Delegated Regulation 2023/2477. -/
def annexIStates : AnnexIZone → List MemberState
  | .z1 => [germany, france, poland, sweden]
  | .z2 => [czechia, germany, france, hungary, netherlands, poland, sweden]
  | .z3 => [belgium, bulgaria, czechia, germany, france, croatia, hungary, netherlands, austria,
      poland, romania, slovakia, sweden]

/-- Art. 4(1)(a): a waterway is consistent with Annex I if its zone is one listed for its State. -/
def Waterway.consistent (w : Waterway) : Bool :=
  match w.listed with
  | some z => (annexIStates z).contains w.state
  | none => true

/-- Annex I: one entry of the list of waterways. -/
structure AnnexIEntry where
  /-- Annex I: the country heading. -/
  state : MemberState
  /-- Annex I: the waterway. -/
  name : String
  /-- Annex I: the zone. -/
  zone : AnnexIZone
  deriving Repr

open EuLaw.Institutions.MemberState in
/-- Annex I: a sample of the listed waterways (not the full list). -/
def annexISample : List AnnexIEntry :=
  [ ⟨sweden, "Lake Vänern", .z1⟩, ⟨sweden, "Lake Vättern", .z1⟩,
    ⟨czechia, "Dam Lake Lipno", .z2⟩, ⟨france, "Lake Geneva", .z2⟩,
    ⟨hungary, "Lake Balaton", .z2⟩, ⟨netherlands, "Waddenzee", .z2⟩,
    ⟨belgium, "Maritime Scheldt (downstream of Antwerp open anchorage)", .z3⟩,
    ⟨germany,
      "Rhine, from the German-Swiss border at Basel to the German-Dutch border at Millingen",
      .z3⟩,
    ⟨austria, "Danube: from the border with Germany to the border with Slovakia", .z3⟩,
    ⟨bulgaria, "Danube: from rkm 845,650 to rkm 374,100", .z3⟩,
    ⟨sweden, "Lake Mälaren", .z3⟩ ]

/-- Annex I: every sample entry sits under a country heading of its zone. -/
theorem annexISample_consistent :
    annexISample.all (fun e => (annexIStates e.zone).contains e.state) = true := by decide

open EuLaw.Institutions.MemberState in
/-- Art. 40: the Member States to which the Directive is not addressed. -/
def notAddressed : List MemberState :=
  [denmark, estonia, ireland, greece, spain, cyprus, latvia, malta, portugal, slovenia, finland]

/-- Art. 40: the Directive is addressed to this Member State. -/
def addressee (s : MemberState) : Bool := !(notAddressed.contains s)

/-- Art. 40: the Directive is addressed to 16 of the 27 Member States. -/
theorem addressees_count : (allStates.filter addressee).length = 16 := by decide

/-- Art. 40 and Annex I: every Member State with a listed waterway is an addressee. -/
theorem annexI_states_addressed (z : AnnexIZone) :
    (annexIStates z).all addressee = true := by
  cases z <;> decide

open EuLaw.Institutions.MemberState in
/-- Art. 40 and Annex I: Italy, Lithuania and Luxembourg are addressees with no waterway listed in
Annex I, so all their waterways in scope are Zone 4. -/
theorem addressees_without_annexI :
    [italy, lithuania, luxembourg].all (fun s => addressee s &&
      !((annexIStates .z1).contains s || (annexIStates .z2).contains s ||
        (annexIStates .z3).contains s)) = true := by decide

/-! ## Certificates to carry (Arts. 5, 7, 8 and 23) -/

/-- Art. 7: the original documents carried on board. -/
structure Documents where
  /-- Arts. 6 and 7: a Union inland navigation certificate. -/
  unionCert : Bool := false
  /-- Art. 7(a), second indent: the Union certificate attests full compliance with Annexes II and
  V with equivalence to the Rhine requirements established. -/
  unionRhineEquivalent : Bool := false
  /-- Art. 7: a certificate under Art. 22 of the Revised Convention for Rhine Navigation. -/
  rhineCert : Bool := false
  /-- Art. 23(6): the Union certificate itself specifies compliance with the altered requirements
  applying on the waterway. -/
  unionRecordsAltered : Bool := false
  /-- Art. 8: a supplementary Union inland navigation certificate. -/
  supplementary : Bool := false
  deriving Repr

/-- Art. 7: the craft carries the certificates required on the waterway; `additional` says
whether additional requirements apply (Arts. 8 and 23, Assumption 2). -/
def carriesRequired (w : Waterway) (additional : Bool) (d : Documents) : Bool :=
  if w.zoneR then d.rhineCert || (d.unionCert && d.unionRhineEquivalent)
  else (d.unionCert || d.rhineCert) &&
    (!additional || d.supplementary || (d.unionCert && d.unionRecordsAltered))

/-- Art. 7: a Rhine certificate is recognised on every waterway, with any supplementary
certificate required. -/
theorem rhine_cert_suffices (w : Waterway) (n : Bool) (d : Documents) (h : d.rhineCert = true)
    (hs : n = true → d.supplementary = true) : carriesRequired w n d = true := by
  unfold carriesRequired
  cases n <;> cases hw : w.zoneR <;> simp_all

/-- Art. 7(a), counterexample: on Zone R, a Union certificate without the full-compliance
attestation is not enough. -/
theorem union_without_equivalence_fails_on_R (w : Waterway) (h : w.zoneR = true) :
    carriesRequired w false { unionCert := true } = false := by
  simp [carriesRequired, h]

/-- Art. 7(b): outside Zone R, a Union certificate suffices where no additional requirement
applies. -/
theorem union_suffices_outside_R (w : Waterway) (h : w.zoneR = false) (d : Documents)
    (hu : d.unionCert = true) : carriesRequired w false d = true := by
  simp [carriesRequired, h, hu]

/-- Art. 23(6): outside Zone R, a Union certificate that records the altered requirements needs
no supplementary certificate. -/
theorem union_recording_altered_suffices (w : Waterway) (h : w.zoneR = false) :
    carriesRequired w true { unionCert := true, unionRecordsAltered := true } = true := by
  simp [carriesRequired, h]

/-- Arts. 7(b) and 8(1): outside Zone R, a craft with only a Rhine certificate needs the
supplementary certificate where additional requirements apply. -/
theorem rhine_only_needs_supplementary (w : Waterway) (h : w.zoneR = false) :
    carriesRequired w true { rhineCert := true } = false := by
  simp [carriesRequired, h]

/-- Art. 23(1) and (2): additional technical requirements are possible on Zones 1 and 2, and for
passenger vessels on non-linked Zone 3 waterways. -/
def additionalPossible (w : Waterway) (c : Craft) : Bool :=
  w.zone == .z1 || w.zone == .z2 || (c.passengerVessel && w.zone == .z3 && !w.linked)

/-- Art. 8(1) and Art. 23(1), (2), (5): additional requirements apply where the Member State has
adopted them and the Commission approved them, on a waterway where they are possible
(Assumption 2). -/
def additionalApply (w : Waterway) (c : Craft) (adoptedAndApproved : Bool) : Bool :=
  adoptedAndApproved && additionalPossible w c

/-- Art. 23(1) and (2): no additional requirement ever applies on Zone 4. -/
theorem no_additional_zone4 (w : Waterway) (c : Craft) (b : Bool) (h : w.zone = .z4) :
    additionalApply w c b = false := by
  simp [additionalApply, additionalPossible, h]

/-- Art. 23(2): on a linked Zone 3 waterway no additional requirement can apply. -/
theorem no_additional_linked_zone3 (w : Waterway) (c : Craft) (b : Bool) (h : w.zone = .z3)
    (hl : w.linked = true) : additionalApply w c b = false := by
  simp [additionalApply, additionalPossible, h, hl]

/-- Annex III: the subjects on which additional requirements may be adopted under Art. 23(1)
and (2). -/
inductive AdditionalSubject where
  | definitions
  | strengthAndStability
  | safetyClearanceAndFreeboard
  | watertightness
  | equipment
  | passengerVesselProvisions
  | convoysAndContainers
  | machinery
  deriving DecidableEq, Repr

/-- Annex III, point 6: the passenger vessel provisions apply only to passenger vessels. -/
def AdditionalSubject.applicable (s : AdditionalSubject) (c : Craft) : Bool :=
  match s with
  | .passengerVesselProvisions => c.passengerVessel
  | _ => true

/-- Annex IV: the subjects on which requirements may be reduced under Art. 23(4). -/
inductive ReductionSubject where
  | anchorEquipment
  | forwardSpeed
  /-- Annex IV, Zone 3: collective life-saving appliances. -/
  | collectiveLifeSaving
  /-- Annex IV, Zone 4: life-saving appliances. -/
  | lifeSaving
  | twoCompartmentStatus
  | wheelhouseVisibility
  | secondIndependentPropulsion
  deriving DecidableEq, Repr

/-- Annex IV: the reductions allowed on each zone; none on Zones 1 and 2. -/
def reductionAllowed : Zone → ReductionSubject → Bool
  | .z3, .anchorEquipment | .z3, .forwardSpeed | .z3, .collectiveLifeSaving
  | .z3, .twoCompartmentStatus | .z3, .wheelhouseVisibility => true
  | .z4, .anchorEquipment | .z4, .forwardSpeed | .z4, .lifeSaving
  | .z4, .twoCompartmentStatus | .z4, .wheelhouseVisibility
  | .z4, .secondIndependentPropulsion => true
  | _, _ => false

/-- Art. 23(4): a reduction for a craft operating exclusively on the given zones of the Member
State (Assumption 4). -/
def reductionAllowedFor (zones : List Zone) (s : ReductionSubject) : Bool :=
  !zones.isEmpty && zones.all (fun z => reductionAllowed z s)

/-- Art. 23(4): no reduction is allowed for a craft operating on Zone 1 or 2. -/
theorem no_reduction_zone12 (zones : List Zone) (s : ReductionSubject)
    (h : Zone.z1 ∈ zones ∨ Zone.z2 ∈ zones) : reductionAllowedFor zones s = false := by
  unfold reductionAllowedFor
  rcases h with h | h
  · have : zones.all (fun z => reductionAllowed z s) = false := by
      rw [List.all_eq_false]; exact ⟨_, h, by cases s <;> decide⟩
    simp [this]
  · have : zones.all (fun z => reductionAllowed z s) = false := by
      rw [List.all_eq_false]; exact ⟨_, h, by cases s <;> decide⟩
    simp [this]

/-- Annex IV: the second independent propulsion system may be reduced on Zone 4 only. -/
theorem secondPropulsion_only_zone4 (z : Zone) :
    reductionAllowed z .secondIndependentPropulsion = true ↔ z = .z4 := by
  cases z <;> decide

/-- Annex IV, counterexample: the Zone 3 list is not a subset of the Zone 4 list as worded
(collective life-saving appliances), nor conversely (life-saving appliances). -/
theorem annexIV_lists_differ :
    reductionAllowed .z3 .collectiveLifeSaving = true ∧
      reductionAllowed .z4 .collectiveLifeSaving = false ∧
      reductionAllowed .z4 .lifeSaving = true ∧ reductionAllowed .z3 .lifeSaving = false := by
  decide

/-- Art. 23(5): notification at least six months before the envisaged date of application. -/
def notifiedInTime (notified application : Date) : Bool :=
  decide (notified.addMonths 6 ≤ application)

/-- Art. 23(3): from 30 December 2008 a Member State may require full compliance of passenger
vessels on its non-linked waterways when the transitional provisions would lower national
standards. -/
def fullComplianceMayBeRequired (c : Craft) (w : Waterway) (lowersStandards : Bool)
    (d : Date) : Bool :=
  c.passengerVessel && !w.linked && lowersStandards && decide (art23_3Date ≤ d)

/-! ## Issue, validity, renewal and withdrawal (Arts. 6 and 9 to 17) -/

/-- Arts. 6(3), 11, 12 and 15: a competent authority. -/
structure Authority where
  /-- Its Member State. -/
  state : MemberState
  /-- An identifier within the Member State. -/
  id : Nat := 0
  /-- Art. 6(3): notified to the Commission. -/
  notified : Bool := true
  deriving DecidableEq, Repr

/-- Art. 6(1) and (4): the conditions for issuing a Union inland navigation certificate
(Assumption 8). -/
def mayIssue (inspected compliesAnnexesIIV alreadyValidArt7Cert : Bool) : Bool :=
  inspected && compliesAnnexesIIV && !alreadyValidArt7Cert

/-- Art. 6(1): no Union certificate is issued to a craft that already holds a valid Art. 7
certificate. -/
theorem no_double_certificate (i c : Bool) : mayIssue i c true = false := by
  simp [mayIssue]

/-- Art. 10(1): maximum validity in years: five for passenger and high-speed vessels, ten for
other craft. -/
def maxValidityYears (c : Craft) : Nat := if c.passengerVessel || c.highSpeed then 5 else 10

/-- Art. 10: day number of the last day a certificate issued on `issued` may be valid
(Assumption 3). Art. 10(2) applies the same caps to craft already in operation. -/
def maxValidityLastDay (issued : Date) (c : Craft) : Nat :=
  Period.lastDay issued (.years (maxValidityYears c))

/-- Art. 10(1): the stated expiry date respects the cap. -/
def validityOk (issued stated : Date) (c : Craft) : Bool :=
  decide (issued < stated) && decide (stated.toDays ≤ maxValidityLastDay issued c)

/-- Art. 10(1): the cap is five or ten years. -/
theorem maxValidityYears_cases (c : Craft) :
    maxValidityYears c = 5 ∨ maxValidityYears c = 10 := by
  unfold maxValidityYears; split <;> simp

/-- Art. 10(1)(a): a passenger vessel never gets more than five years. -/
theorem passenger_five_years (c : Craft) (h : c.passengerVessel = true) :
    maxValidityYears c = 5 := by
  simp [maxValidityYears, h]

/-- Art. 10(1): the cap of passenger and high-speed vessels is never longer than that of other
craft. -/
theorem maxValidity_le_ten (c : Craft) : maxValidityYears c ≤ 10 := by
  rcases maxValidityYears_cases c with h | h <;> omega

/-- Art. 10: a certificate issued later never has an earlier cap, for the same craft. -/
theorem maxValidityLastDay_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (c : Craft) : maxValidityLastDay a c ≤ maxValidityLastDay b c :=
  EuLaw.Time.Reg1182_71.lastDay_mono ha hb h _

/-- Art. 11: an exceptional extension is lawful when granted by the authority that issued or
renewed the certificate, for at most six months (Assumption 9). -/
def extensionOk (granting issuerOrRenewer : Authority) (months : Nat) : Bool :=
  granting == issuerOrRenewer && decide (0 < months) && decide (months ≤ 6)

/-- Art. 11: last day of a certificate expiring on `expiry` and extended by `months`. -/
def extendedLastDay (expiry : Date) (months : Nat) : Nat := Period.lastDay expiry (.months months)

/-- Art. 11: another authority may not extend the certificate. -/
theorem extension_only_by_issuer (a b : Authority) (h : a ≠ b) (m : Nat) :
    extensionOk a b m = false := by
  simp [extensionOk, h]

/-- Art. 11: seven months is never a lawful extension. -/
theorem extension_max_six (a b : Authority) : extensionOk a b 7 = false := by
  simp [extensionOk]

/-- Art. 12(1): renewal after a technical inspection, by any notified competent authority. -/
def renewalOk (renewer : Authority) (inspected compliesAnnexesIIV : Bool) : Bool :=
  renewer.notified && inspected && compliesAnnexesIIV

/-- Art. 12(1) and Art. 11: a notified authority of another Member State may renew a certificate
it may not extend. -/
theorem renew_but_not_extend (issuer other : Authority) (h : issuer ≠ other)
    (hn : other.notified = true) :
    renewalOk other true true = true ∧ extensionOk other issuer 6 = false := by
  refine ⟨by simp [renewalOk, hn], ?_⟩
  simp [extensionOk, Ne.symm h]

/-- Art. 9(1): the grounds for a provisional Union inland navigation certificate. -/
inductive ProvisionalGround where
  /-- Art. 9(1)(a): travel to a place to obtain a certificate. -/
  | travelToObtain
  /-- Art. 9(1)(b): certificate lost, damaged or temporarily withdrawn. -/
  | lostDamagedWithdrawn
  /-- Art. 9(1)(c): certificate being prepared after a successful inspection. -/
  | beingPrepared
  /-- Art. 9(1)(d): not all conditions met. -/
  | conditionsNotMet
  /-- Art. 9(1)(e): so damaged that the craft no longer complies. -/
  | damaged
  /-- Art. 9(1)(f): floating establishment or object for a special transport operation. -/
  | specialTransport
  /-- Art. 9(1)(g): derogation under Arts. 25 and 26 pending the implementing act. -/
  | derogationPending
  deriving DecidableEq, Repr

/-- Art. 9(1)(f): the floating units that may get a provisional certificate. -/
inductive FloatingUnit where
  /-- Art. 3(a). -/
  | craft
  /-- Art. 3(h). -/
  | floatingEstablishment
  /-- Art. 3(i). -/
  | floatingObject
  deriving DecidableEq, Repr

/-- Art. 9(1): point (f) concerns floating establishments and objects; the other points craft. -/
def ProvisionalGround.appliesTo : ProvisionalGround → FloatingUnit → Bool
  | .specialTransport, u => u != .craft
  | _, u => u == .craft

/-- Art. 9(3): the validity regimes of provisional certificates. -/
inductive ProvisionalValidity where
  /-- Art. 9(3)(a): one specific trip within a period of at most one month. -/
  | singleTripOneMonth
  /-- Art. 9(3)(b): an appropriate duration. -/
  | appropriate
  /-- Art. 9(3)(c): six months, extendable by six months at a time. -/
  | sixMonthsRenewable
  deriving DecidableEq, Repr

/-- Art. 9(3): the validity regime of each ground. -/
def ProvisionalGround.validity : ProvisionalGround → ProvisionalValidity
  | .travelToObtain | .conditionsNotMet | .damaged | .specialTransport => .singleTripOneMonth
  | .lostDamagedWithdrawn | .beingPrepared => .appropriate
  | .derogationPending => .sixMonthsRenewable

/-- Art. 9(2) and (3): the provisional certificate may be issued (navigability adequately
ensured, ground fits the unit). -/
def provisionalMayIssue (g : ProvisionalGround) (u : FloatingUnit) (navigable : Bool) : Bool :=
  navigable && g.appliesTo u

/-- Art. 9(3): day number of the last day of validity of a provisional certificate issued on
`issued`, after `extensions` extensions for point (g) (Assumption 7); `none` for points (b) and
(c), where the authority sets an appropriate duration. -/
def provisionalLastDay (issued : Date) (g : ProvisionalGround) (extensions : Nat) : Option Nat :=
  match g.validity with
  | .singleTripOneMonth => some (Period.lastDay issued (.months 1))
  | .appropriate => none
  | .sixMonthsRenewable => some (Period.lastDay issued (.months (6 * (extensions + 1))))

/-- Art. 9(3)(c): an extension is possible only while the implementing act is not adopted. -/
def provisionalExtensionAllowed (g : ProvisionalGround) (actAdopted : Bool) : Bool :=
  g == .derogationPending && !actAdopted

/-- Art. 9(3), counterexample: points (b) and (c) have no fixed cap, so not every provisional
certificate is capped at six months. -/
theorem provisional_no_cap (d : Date) : provisionalLastDay d .lostDamagedWithdrawn 0 = none := by
  rfl

/-- Art. 9(3)(a): a single-trip certificate never runs beyond one month. -/
theorem singleTrip_one_month (d : Date) (g : ProvisionalGround)
    (h : g.validity = .singleTripOneMonth) (k : Nat) :
    provisionalLastDay d g k = some (Period.lastDay d (.months 1)) := by
  simp [provisionalLastDay, h]

/-- Art. 13: the causes of replacement. -/
inductive ReplacementCause where
  | lost
  | damaged
  deriving DecidableEq, Repr

/-- Art. 13: replacement requires a declaration of loss, or the return of the damaged
certificate; the replacement states that it is a duplicate. -/
def replacementOk (cause : ReplacementCause) (lossDeclared damagedReturned markedDuplicate : Bool) :
    Bool :=
  markedDuplicate &&
    match cause with
    | .lost => lossDeclared
    | .damaged => damagedReturned

/-- Art. 14: after major alterations or repairs affecting compliance, a technical inspection is
needed before any further voyage. -/
def inspectionBeforeVoyage (majorAlterationOrRepair affectsCompliance : Bool) : Bool :=
  majorAlterationOrRepair && affectsCompliance

/-- Art. 14, second paragraph: a new certificate issued in another Member State must be reported
to the original authority; day number of the last day, 30 days from issue (Reg 1182/71). -/
def art14InformBy (hol : List Date) (newIssued : Date) : Nat := periodEnd hol newIssued (.days 30)

/-- Art. 14: information is needed only if the new certificate comes from another Member State. -/
def art14InformationRequired (original new : Authority) : Bool := original.state != new.state

/-- Art. 14: the 30 days never end before the thirtieth day after issue. -/
theorem art14_not_early (hol : List Date) (d : Date) : d.toDays + 30 ≤ art14InformBy hol d :=
  EuLaw.Time.Reg1182_71.days_le_periodEnd hol d 30

/-- Art. 15(1): a refusal to issue or renew states its grounds and is notified with the appeal
procedure and time limits. -/
def refusalValid (groundsStated notified appealInformed : Bool) : Bool :=
  groundsStated && notified && appealInformed

/-- Art. 15(2): withdrawal by the authority that issued or renewed the certificate, if the craft
ceases to comply with the requirements in it. -/
def withdrawalOk (withdrawing issuerOrRenewer : Authority) (ceasesToComply : Bool) : Bool :=
  withdrawing == issuerOrRenewer && ceasesToComply

/-- Art. 16: a Member State may recognise a third-country certificate, pending Union agreements,
only for navigation within its own territory. -/
def thirdCountryRecognised (recognisingState navigationState : MemberState)
    (stateRecognises : Bool) : Bool :=
  stateRecognises && recognisingState == navigationState

/-- Art. 17: the certificates entered in the register. -/
inductive CertificateKind where
  /-- Art. 6. -/
  | union
  /-- Art. 8. -/
  | supplementary
  /-- Art. 9. -/
  | provisional
  /-- Art. 12. -/
  | renewed
  deriving DecidableEq, Repr

/-- Art. 17: every certificate issued or renewed under Arts. 6, 8, 9 and 12 is registered. -/
def registered (_ : CertificateKind) : Bool := true

/-! ## Identification, database and inspections (Arts. 18 to 22) -/

/-- Art. 18(1) and Annex V, Art. 2.18(1): an ENI consists of eight Arabic numerals. -/
def eniWellFormed (s : String) : Bool := s.length == 8 && s.all Char.isDigit

/-- Art. 18(2): the ENIs recorded over the life of a craft: one, unchanged. -/
def eniLifetimeOk : List String → Bool
  | [] => false
  | e :: rest => eniWellFormed e && rest.all (· == e)

/-- Art. 18(3): the Union certificate states the craft's ENI. -/
def certificateEniOk (craftEni certificateEni : String) : Bool := craftEni == certificateEni

/-- Annex V, Art. 2.18(2): who assigns the ENI: the State of registration or home port, or, for
craft from countries where assignment is not possible, the issuing authority. -/
def eniAssignedBy (registrationOrHomePort : Option MemberState) (issuingState : MemberState) :
    MemberState :=
  registrationOrHomePort.getD issuingState

/-- Art. 19(3): the purposes for which EHDB data may be processed. -/
inductive EhdbPurpose where
  /-- Art. 19(3)(a). -/
  | applyingDirectives
  /-- Art. 19(3)(b). -/
  | trafficAndInfrastructure
  /-- Art. 19(3)(c). -/
  | safetyOfNavigation
  /-- Art. 19(3)(d). -/
  | statistics
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19(3): processing is allowed only for the four purposes. -/
def ehdbProcessingAllowed (p : EhdbPurpose) : Bool := p != .other

/-- Art. 19(6): the craft's data is kept in the EHDB until it is scrapped. -/
def ehdbRetained (scrapped : Bool) : Bool := !scrapped

/-- Art. 20(2): the inspection may be waived, wholly or partly, on a valid attestation of a
recognised classification society. -/
def inspectionMayBeWaived (attestationValid societyRecognised : Bool) : Bool :=
  attestationValid && societyRecognised

/-- Annex VI: the number of criteria for recognition of a classification society. -/
def annexVICriteria : Nat := 14

/-- Art. 21(1) and Annex VI: a society is recognisable only if it meets all criteria (numbered
1 to 14). -/
def meetsAnnexVI (met : List Nat) : Bool :=
  (List.range annexVICriteria).all (fun i => met.contains (i + 1))

/-- Art. 21(4): a society recognised under Directive 2006/87/EC by 6 October 2016 retains its
recognition. -/
def retainsRecognition (recognisedOn : Option Date) : Bool :=
  match recognisedOn with
  | some d => decide (d ≤ recognitionCutoff)
  | none => false

/-- Art. 21(1) to (4): the society is recognised. -/
def classificationSocietyRecognised (recognisedOn : Option Date) (met : List Nat)
    (implementingAct : Bool) : Bool :=
  retainsRecognition recognisedOn || (implementingAct && meetsAnnexVI met)

/-- Art. 21(1): missing one criterion of Annex VI prevents recognition. -/
theorem thirteen_criteria_not_enough :
    meetsAnnexVI [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13] = false := by decide

/-- Art. 22(1): day number of the last day to inform the issuing authority of a failure found in
a control, seven days (Reg 1182/71). -/
def art22InformBy (hol : List Date) (control : Date) : Nat := periodEnd hol control (.days 7)

/-- Art. 22(4): day number of the last day to inform the authority that issued or last renewed
the certificate of a decision to stop the craft, seven days (Reg 1182/71). -/
def art22_4InformBy (hol : List Date) (decision : Date) : Nat := periodEnd hol decision (.days 7)

/-- Art. 22(2) and (3): the craft may be stopped without a valid certificate or in case of
manifest danger. -/
def mayPreventVoyage (validCertificate manifestDanger : Bool) : Bool :=
  !validCertificate || manifestDanger

/-- Art. 22(2): a craft without a valid certificate may always be stopped. -/
theorem no_cert_may_stop (m : Bool) : mayPreventVoyage false m = true := by
  simp [mayPreventVoyage]

/-- Art. 22(5): a decision to interrupt the passage states detailed reasons and is notified with
the appeal procedures. -/
def interruptionValid (reasonsStated notifiedWithAppeal : Bool) : Bool :=
  reasonsStated && notifiedWithAppeal

/-! ## Derogations (Arts. 24 to 27) -/

/-- Art. 24(1)(b): the facts about an old craft. -/
structure OldCraft where
  /-- Art. 24(1)(b): dead weight in kilograms. -/
  deadweightKg : Nat
  /-- Art. 24(1)(b): intended for the carriage of goods. -/
  carriesGoods : Bool
  /-- Art. 3(l): water displacement in litres. -/
  displacementL : Nat
  /-- Art. 24(1)(b): the date the craft was laid down. -/
  laidDown : Date
  /-- Art. 24(1)(b): operates exclusively within the Member State. -/
  exclusivelyDomestic : Bool
  deriving Repr

/-- Art. 24(1)(b): old craft for which a derogation may be authorised. -/
def OldCraft.derogationPossible (c : OldCraft) : Bool :=
  c.exclusivelyDomestic && decide (c.laidDown < ⟨1950, 1, 1⟩) &&
    (decide (c.deadweightKg ≤ 350000) || (!c.carriesGoods && decide (c.displacementL < 100000)))

/-- Art. 24(1) and (2): a derogation may be authorised. -/
def derogationPossible (w : Waterway) (old : Option OldCraft) (localOrHarbour : Bool) : Bool :=
  !w.linked || (old.map OldCraft.derogationPossible).getD false || localOrHarbour

/-- Art. 24(1)(a): derogations are always possible on non-linked waterways. -/
theorem nonLinked_derogation (w : Waterway) (h : w.linked = false) (o : Option OldCraft)
    (l : Bool) : derogationPossible w o l = true := by
  simp [derogationPossible, h]

/-- Arts. 24(2), 25(2) and 26(2): derogations and equivalences are specified in the certificate. -/
def derogationRecorded (specifiedInCertificate : Bool) : Bool := specifiedInCertificate

/-- Art. 25(1): an implementing act may allow an equivalent arrangement (equivalent safety) or a
trial certificate for a limited period (adequate safety). -/
def newTechnologyCertificate (trial : Bool) (equivalentSafety adequateSafety limitedPeriod
    implementingAct : Bool) : Bool :=
  implementingAct && (if trial then adequateSafety && limitedPeriod else equivalentSafety)

/-- Art. 26(1): hardship derogations only after the expiry of the transitional provisions of
Annex II, for requirements that were subject to them. -/
def hardshipDerogationPossible (transitionalExpired wasTransitional difficultOrCostly
    implementingAct : Bool) : Bool :=
  transitionalExpired && wasTransitional && difficultOrCostly && implementingAct

/-- Art. 27: the Commission publishes a register of equipment type-approved under Annexes II and
V. -/
def typeApprovedListed (typeApproved : Bool) : Bool := typeApproved

/-! ## Transitional provisions (Arts. 28 to 30) -/

/-- Art. 28: a document issued under Directive 2006/87/EC stays valid on `today` if issued before
6 October 2018 and not expired (Assumption 6). -/
def legacyDocumentValid (issued expiry today : Date) : Bool :=
  decide (issued < art28Cutoff) && decide (today ≤ expiry)

/-- Art. 29(1): date of the technical inspection of a craft excluded from Directive 82/714/EEC:
on expiry of its current certificate, and no later than 30 December 2018. -/
def art29InspectionDue (currentExpiry : Date) : Date :=
  if currentExpiry ≤ art29Deadline then currentExpiry else art29Deadline

/-- Art. 29(1): the inspection is never due after 30 December 2018. -/
theorem art29_due_le (e : Date) : art29InspectionDue e ≤ art29Deadline := by
  unfold art29InspectionDue
  split
  · assumption
  · show art29Deadline.toDays ≤ art29Deadline.toDays; omega

/-- Art. 29(4): the areas of a shortcoming. -/
inductive ShortcomingArea where
  | structuralSoundness
  | navigation
  | manoeuvrability
  | specialFeatures
  | other
  deriving DecidableEq, Repr

/-- Art. 29(4): manifest danger is presumed for these areas (Assumption 5). -/
def ShortcomingArea.presumedDanger : ShortcomingArea → Bool
  | .other => false
  | _ => true

/-- Art. 29(2) and (4): a shortcoming recorded in the certificate. -/
structure Shortcoming where
  /-- Art. 29(4): the area concerned. -/
  area : ShortcomingArea
  /-- Art. 29(4): a derogation provided for in the technical requirements. -/
  isDerogation : Bool := false
  /-- Art. 29(2): the authority considers it a manifest danger. -/
  authorityFindsDanger : Bool := false
  deriving Repr

/-- Art. 29(2) and (4): the shortcoming is a manifest danger. -/
def Shortcoming.manifestDanger (s : Shortcoming) : Bool :=
  !s.isDerogation && (s.area.presumedDanger || s.authorityFindsDanger)

/-- Art. 29(2): the craft may continue to operate if no shortcoming is a manifest danger. -/
def mayContinue (shortcomings : List Shortcoming) : Bool :=
  shortcomings.all (fun s => !s.manifestDanger)

/-- Art. 29(4): a derogation provided for in the technical requirements is never a manifest
danger. -/
theorem derogation_not_danger (s : Shortcoming) (h : s.isDerogation = true) :
    s.manifestDanger = false := by
  simp [Shortcoming.manifestDanger, h]

/-- Art. 29(2) and (3): after replacement or alteration a component must meet the requirements,
unless it was replaced by an identical or equivalent part in routine maintenance. -/
def componentMustComply (replacedOrAltered identicalInMaintenance : Bool) : Bool :=
  replacedOrAltered && !identicalInMaintenance

/-- Art. 30: a temporary requirement under Art. 1.06 of Annex II to Directive 2006/87/EC stays
valid until its expiry. -/
def temporaryRequirementValid (expiry today : Date) : Bool := decide (today ≤ expiry)

/-! ## Final provisions (Arts. 31 to 40) -/

/-- Art. 31: the annexes the Commission may adapt by delegated act. -/
def adaptableAnnexes : List Nat := [2, 3, 4, 5, 6]

/-- Art. 4(2): Annex I is amended only on request of the Member State concerned. -/
def annexIAmendmentPossible (requestedByState waterwayInState : Bool) : Bool :=
  requestedByState && waterwayInState

/-- Art. 33(2): the committee procedure for Arts. 21, 23, 25 and 26 implementing acts. -/
inductive CommitteeProcedure where
  /-- Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 33(2): the implementing acts follow the advisory procedure. -/
def procedure : CommitteeProcedure := .advisory

/-- Art. 33(2), second subparagraph: the written procedure ends without result when the chair so
decides within the time limit. -/
def writtenProcedureEndsWithoutResult (chairDecides withinTimeLimit : Bool) : Bool :=
  chairDecides && withinTimeLimit

/-- Art. 35: national penalties are effective, proportionate and dissuasive. -/
def penaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 36(1): the scope of Directive 2009/100/EC as amended: goods vessels of 20 t dead weight
or more, shorter than 20 m and with L × B × T under 100 m³. -/
def dir2009_100Scope (c : Craft) (carriesGoods : Bool) (deadweightKg : Nat) : Bool :=
  carriesGoods && decide (20000 ≤ deadweightKg) && decide (c.lengthCm < lengthThresholdCm) &&
    decide (c.lengthCm * c.breadthCm * c.draughtCm < volumeThresholdCm3)

/-- Art. 36 and Art. 2(1)(a), (b): the amended Directive 2009/100/EC covers no vessel of 20 m or
more or of 100 m³ or more. -/
theorem dir2009_100_disjoint (c : Craft) (g : Bool) (dw : Nat)
    (h : dir2009_100Scope c g dw = true) :
    ¬ (lengthThresholdCm ≤ c.lengthCm) ∧
      ¬ (volumeThresholdCm3 ≤ c.lengthCm * c.breadthCm * c.draughtCm) := by
  simp only [dir2009_100Scope, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 37(3): the provisions a Member State with no craft subject to the Directive (because of
Art. 24(1) and (2) derogations) need not transpose. -/
inductive Provision where
  /-- Chapter 2 (Arts. 5 to 17). -/
  | chapter2
  /-- Art. 18(3). -/
  | art18_3
  /-- Art. 20. -/
  | art20
  /-- Art. 21. -/
  | art21
  /-- Any other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 37(3): the provision must be transposed. -/
def transpositionRequired (p : Provision) (noCraftDueToDerogations : Bool) : Bool :=
  p == .other || !noCraftDueToDerogations

/-- Art. 37(1) and Art. 38: application of the Directive and repeal of Directive 2006/87/EC
on the same day. -/
theorem application_equals_repeal : transpositionDeadline = repealDate := rfl

/-- Arts. 2(1)(a), 7(a) and 10(1)(b), non-vacuity: a 110 m motor cargo vessel on the German
Rhine (Zone 3, and Zone R by Assumption 10) with a Rhine certificate is subject, holds the
required certificate, and gets ten years. -/
theorem rhine_cargo_example :
    Craft.subject { lengthCm := 11000, breadthCm := 1145, draughtCm := 350 } = true ∧
      carriesRequired { state := .germany, listed := some .z3, zoneR := true } false
        { rhineCert := true } = true ∧
      maxValidityYears { lengthCm := 11000, breadthCm := 1145, draughtCm := 350 } = 10 := by
  decide

end EuLaw.Transport.InlandWaterwayVessels
