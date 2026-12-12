import EuLawLean.Transport.InlandWaterwayVessels

/-!
# Directive (EU) 2016/1629: concrete cases

Craft, waterways, authorities and dates are realistic illustrations. Lengths in cm, volumes in
cm³, dead weight in kg, displacement in litres. Public holidays are invented for the deadline
tests.
-/

namespace EuLaw.Transport.InlandWaterwayVesselsTests

open EuLaw.Time
open EuLaw.Transport.InlandWaterwayVessels

/-! ## Arts. 2 and 3: scope -/

-- Art. 2(1)(a): an 86 m motor cargo vessel.
/-- Art. 2(1)(a): an 86 m motor cargo vessel. -/
def cargo86 : Craft := { lengthCm := 8600, breadthCm := 950, draughtCm := 250 }
#guard cargo86.subject
-- Art. 2(1)(b): an 18 m barge of 6 m by 1 m (108 m³) is covered by volume only.
/-- Art. 2(1)(b): an 18 m barge of 108 m³. -/
def barge18 : Craft := { lengthCm := 1800, breadthCm := 600, draughtCm := 100 }
#guard barge18.subject
-- Art. 2(1): a 15 m workboat of 5 m by 1,2 m (90 m³) is not covered.
/-- Art. 2(1): a 15 m workboat of 90 m³. -/
def workboat15 : Craft := { lengthCm := 1500, breadthCm := 500, draughtCm := 120 }
#guard !workboat15.subject
-- Art. 2(1)(d) and Art. 3(f): a 14 m day trip boat for 60 passengers is covered; 12 is not enough.
/-- Art. 2(1)(d): a 14 m day trip boat for 60 passengers. -/
def tripBoat : Craft := { lengthCm := 1400, breadthCm := 400, draughtCm := 80, maxPassengers := 60 }
#guard tripBoat.passengerVessel && tripBoat.subject
#guard !Craft.subject { tripBoat with maxPassengers := 12 }
-- Art. 2(1)(c): a 12 m pusher is covered only if intended for craft of points (a) or (b).
/-- Art. 2(1)(c): a 12 m pusher. -/
def pusher12 : Craft :=
  { lengthCm := 1200, breadthCm := 500, draughtCm := 120, tugOrPusher := true }
#guard Craft.subject { pusher12 with servesScopeCraft := true }
#guard !pusher12.subject
-- Art. 2(1)(e): a small floating crane is covered.
#guard Craft.subject { kind := .floatingEquipment, lengthCm := 1000, breadthCm := 500 }
-- Art. 2(2)(a), (b): a ferry and a naval vessel are excluded.
#guard !Craft.subject { cargo86 with ferry := true }
#guard !Craft.subject { cargo86 with naval := true }
-- Art. 2(2)(c): a SOLAS coaster on the Western Scheldt with the three certificates is excluded;
-- without its IOPP certificate it stays subject.
/-- Art. 2(2)(c): a SOLAS coaster on tidal waters. -/
def coaster : Craft :=
  { lengthCm := 9000, breadthCm := 1400, draughtCm := 550, seagoing := true,
    tidalOrTemporary := true, seagoingCerts := [.solas, .loadLines, .iopp] }
#guard !coaster.subject
#guard Craft.subject { coaster with seagoingCerts := [.solas, .loadLines] }
-- Art. 2(2)(c): a seagoing ship trading on inland waters permanently, not tidal, stays subject.
#guard Craft.subject { coaster with tidalOrTemporary := false }
-- Art. 2(2)(c), fourth indent: a foreign yacht with its flag State safety certificate.
/-- Art. 2(2)(c), fourth indent: a 24 m foreign sailing yacht on tidal waters. -/
def yacht : Craft :=
  { lengthCm := 2400, breadthCm := 600, draughtCm := 200, seagoing := true,
    tidalOrTemporary := true, seagoingClass := .recreationalNonConvention,
    seagoingCerts := [.flagStateSafety] }
#guard !yacht.subject
-- Art. 3(k): a motorised craft at 45 km/h is high-speed; 40 km/h is not.
#guard Craft.highSpeed { motorised := true, maxSpeedKmh := 45 }
#guard !Craft.highSpeed { motorised := true, maxSpeedKmh := 40 }
-- Art. 6(7): the 15 m workboat may get a Union certificate on request.
#guard mayHoldUnionCertificate workboat15 true true
#guard !mayHoldUnionCertificate workboat15 false true

/-! ## Art. 4 and Annex I: zones -/

/-- Annex I, Zone 2: Lake Balaton, taken as non-linked. -/
def balaton : Waterway := { state := .hungary, listed := some .z2, linked := false }
/-- Annex I, Zone 3: the Austrian Danube. -/
def austrianDanube : Waterway := { state := .austria, listed := some .z3 }
/-- Annex I, Zone 3, and Art. 4(1)(b), Zone R: the German Rhine. -/
def germanRhine : Waterway := { state := .germany, listed := some .z3, zoneR := true }
/-- Annex I, Zone 2: the Waddenzee. -/
def waddenzee : Waterway := { state := .netherlands, listed := some .z2 }
/-- Art. 4(1)(a)(iii): an Italian waterway, not listed in Annex I. -/
def italianCanal : Waterway := { state := .italy }
#guard balaton.zone == .z2 && balaton.consistent
#guard austrianDanube.zone == .z3 && germanRhine.zone == .z3
-- Art. 4(1)(a)(iii): Italy has no Annex I waterway, so its waterways in scope are Zone 4.
#guard italianCanal.zone == .z4
-- Annex I: Austria has no Zone 1 waterway.
#guard !Waterway.consistent { state := .austria, listed := some .z1 }
-- Art. 40: addressed to Germany and Italy, not to Finland or Spain.
#guard addressee .germany && addressee .italy && !addressee .finland && !addressee .spain

/-! ## Arts. 7, 8 and 23: certificates to carry -/

-- Art. 7(a): on the German Rhine (Zone R), a Rhine certificate is enough.
#guard carriesRequired germanRhine false { rhineCert := true }
-- Art. 7(a): a Union certificate needs the full-compliance attestation on Zone R.
#guard !carriesRequired germanRhine false { unionCert := true }
#guard carriesRequired germanRhine false { unionCert := true, unionRhineEquivalent := true }
-- Art. 7(b): on the Austrian Danube, a Union or a Rhine certificate.
#guard carriesRequired austrianDanube false { unionCert := true }
#guard carriesRequired austrianDanube false { rhineCert := true }
#guard !carriesRequired austrianDanube false {}
-- Arts. 8 and 23(1), (6): on the Waddenzee (Zone 2), with approved Dutch additional
-- requirements, the altered requirements must be recorded in the Union certificate or in a
-- supplementary certificate.
#guard additionalApply waddenzee cargo86 true
#guard !additionalApply waddenzee cargo86 false
/-- Arts. 8 and 23: additional requirements apply to the cargo vessel on the Waddenzee. -/
def wadAdd : Bool := additionalApply waddenzee cargo86 true
#guard !carriesRequired waddenzee wadAdd { unionCert := true }
#guard carriesRequired waddenzee wadAdd { unionCert := true, unionRecordsAltered := true }
#guard !carriesRequired waddenzee wadAdd { rhineCert := true }
#guard carriesRequired waddenzee wadAdd { rhineCert := true, supplementary := true }
-- Art. 23(2): on a non-linked Zone 3 lake, additional requirements only for passenger vessels.
/-- Art. 23(2): a non-linked Zone 3 dam lake in Slovakia. -/
def lakeZ3 : Waterway := { state := .slovakia, listed := some .z3, linked := false }
#guard additionalApply lakeZ3 tripBoat true
#guard !additionalApply lakeZ3 cargo86 true
-- Annex IV and Art. 23(4): a craft on Zones 3 and 4 may have reduced anchor equipment but keeps
-- its second propulsion system; on Zone 4 only, that system may be reduced.
#guard reductionAllowedFor [.z3, .z4] .anchorEquipment
#guard !reductionAllowedFor [.z3, .z4] .secondIndependentPropulsion
#guard reductionAllowedFor [.z4] .secondIndependentPropulsion
#guard !reductionAllowedFor [.z2, .z3] .forwardSpeed
#guard !reductionAllowedFor [] .forwardSpeed
-- Annex III, point 6: passenger provisions are not applicable to a cargo vessel.
#guard !AdditionalSubject.passengerVesselProvisions.applicable cargo86
#guard AdditionalSubject.passengerVesselProvisions.applicable tripBoat
-- Art. 23(5): notified 15 January 2026, application on 15 July 2026 is in time, not on 14 July.
#guard notifiedInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩
#guard !notifiedInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩
-- Art. 23(3): full compliance may be required of a passenger vessel on Lake Balaton from 2008.
#guard fullComplianceMayBeRequired tripBoat balaton true ⟨2009, 1, 1⟩
#guard !fullComplianceMayBeRequired tripBoat balaton true ⟨2008, 12, 29⟩

/-! ## Arts. 6 and 9 to 17: certificates -/

/-- Art. 6(3): a Dutch competent authority. -/
def rotterdam : Authority := { state := .netherlands, id := 1 }
/-- Art. 6(3): a German competent authority. -/
def duisburg : Authority := { state := .germany, id := 2 }
-- Art. 6(1) (Assumption 8): a craft already holding a valid Rhine certificate gets no Union
-- certificate.
#guard !mayIssue true true true
#guard mayIssue true true false
-- Art. 10(1)(b): a cargo vessel certificate issued on 15 March 2026 may run to 15 March 2036.
#guard maxValidityYears cargo86 == 10
#guard maxValidityLastDay ⟨2026, 3, 15⟩ cargo86 == (⟨2036, 3, 15⟩ : Date).toDays
#guard validityOk ⟨2026, 3, 15⟩ ⟨2036, 3, 15⟩ cargo86
#guard !validityOk ⟨2026, 3, 15⟩ ⟨2036, 3, 16⟩ cargo86
-- Art. 10(1)(a): a passenger vessel and a 45 km/h craft get five years at most.
#guard maxValidityYears tripBoat == 5
#guard maxValidityYears { cargo86 with maxSpeedKmh := 45 } == 5
#guard !validityOk ⟨2026, 3, 15⟩ ⟨2032, 3, 15⟩ tripBoat
#guard validityOk ⟨2026, 3, 15⟩ ⟨2031, 3, 15⟩ tripBoat
-- Art. 11: Rotterdam may extend its own certificate by six months, not seven; Duisburg may not.
#guard extensionOk rotterdam rotterdam 6
#guard !extensionOk rotterdam rotterdam 7
#guard !extensionOk duisburg rotterdam 3
#guard extendedLastDay ⟨2031, 3, 15⟩ 6 == (⟨2031, 9, 15⟩ : Date).toDays
-- Art. 12(1): Duisburg, a notified authority, may renew after inspection.
#guard renewalOk duisburg true true
#guard !renewalOk duisburg false true
#guard !renewalOk { duisburg with notified := false } true true
-- Art. 9: provisional certificates.
#guard provisionalMayIssue .travelToObtain .craft true
#guard !provisionalMayIssue .travelToObtain .craft false
#guard provisionalMayIssue .specialTransport .floatingEstablishment true
#guard !provisionalMayIssue .specialTransport .craft true
-- Art. 9(3)(a): one trip within one month of 10 March 2026, so by 10 April 2026.
#guard provisionalLastDay ⟨2026, 3, 10⟩ .damaged 0 == some (⟨2026, 4, 10⟩ : Date).toDays
-- Art. 9(3)(c): six months, extended once to twelve months.
/-- Art. 9(3)(c): a provisional certificate issued on 10 March 2026, extended once. -/
def provisionalG : Option Nat := provisionalLastDay ⟨2026, 3, 10⟩ .derogationPending 1
#guard provisionalG == some (⟨2027, 3, 10⟩ : Date).toDays
#guard provisionalExtensionAllowed .derogationPending false
#guard !provisionalExtensionAllowed .derogationPending true
#guard !provisionalExtensionAllowed .beingPrepared false
-- Art. 9(3)(b): appropriate duration, no fixed cap.
#guard provisionalLastDay ⟨2026, 3, 10⟩ .beingPrepared 0 == none
-- Art. 13: a lost certificate is replaced on a declaration of loss, marked as a duplicate.
#guard replacementOk .lost true false true
#guard !replacementOk .damaged true false true
#guard !replacementOk .lost true false false
-- Art. 14: a new certificate issued in Germany on Friday 12 June 2026 for a Dutch-certified
-- craft: 30 days end on Sunday 12 July, so Rotterdam is informed by Monday 13 July.
#guard art14InformationRequired rotterdam duisburg
#guard !art14InformationRequired rotterdam { rotterdam with id := 7 }
#guard art14InformBy [] ⟨2026, 6, 12⟩ == (⟨2026, 7, 13⟩ : Date).toDays
#guard inspectionBeforeVoyage true true && !inspectionBeforeVoyage true false
-- Art. 15: withdrawal only by the issuer, if the craft ceases to comply.
#guard withdrawalOk rotterdam rotterdam true
#guard !withdrawalOk duisburg rotterdam true
#guard !refusalValid true true false
-- Art. 16: Austria may recognise a Serbian certificate for the Austrian Danube only.
#guard thirdCountryRecognised .austria .austria true
#guard !thirdCountryRecognised .austria .germany true

/-! ## Arts. 18 to 22 -/

-- Art. 18 and Annex V, Art. 2.18: ENIs have eight numerals and never change.
#guard eniWellFormed "02334567"
#guard !eniWellFormed "0233456"
#guard !eniWellFormed "0233456A"
#guard eniLifetimeOk ["02334567", "02334567"]
#guard !eniLifetimeOk ["02334567", "02334568"]
#guard !eniLifetimeOk []
-- Annex V, Art. 2.18(2): a Belgian-registered vessel inspected in France gets a Belgian ENI.
#guard eniAssignedBy (some .belgium) .france == .belgium
#guard eniAssignedBy none .france == .france
-- Art. 19(3), (6).
#guard ehdbProcessingAllowed .statistics && !ehdbProcessingAllowed .other
#guard !ehdbRetained true
-- Art. 21: a society recognised under Directive 2006/87/EC in 2010 keeps its recognition.
#guard classificationSocietyRecognised (some ⟨2010, 5, 1⟩) [] false
#guard !classificationSocietyRecognised (some ⟨2017, 5, 1⟩) [] false
#guard classificationSocietyRecognised none (List.range' 1 14) true
#guard !classificationSocietyRecognised none (List.range' 1 14) false
-- Art. 22(1): a control on Thursday 17 December 2026 with 24 and 25 December as holidays: the
-- seven days end on Thursday 24 December, a holiday, so the deadline is Monday 28 December.
/-- Art. 22(1): invented public holidays on 24 and 25 December 2026. -/
def xmas2026 : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩]
#guard art22InformBy xmas2026 ⟨2026, 12, 17⟩ == (⟨2026, 12, 28⟩ : Date).toDays
#guard mayPreventVoyage false false && mayPreventVoyage true true && !mayPreventVoyage true false

/-! ## Arts. 24 to 30 -/

-- Art. 24(1)(b): a 1932 steam tug of 80 t operating only domestically.
/-- Art. 24(1)(b): a 1932 steam tug of 80 t. -/
def steamTug : OldCraft :=
  { deadweightKg := 80000, carriesGoods := false, displacementL := 150000,
    laidDown := ⟨1932, 4, 1⟩, exclusivelyDomestic := true }
#guard steamTug.derogationPossible
#guard !OldCraft.derogationPossible { steamTug with laidDown := ⟨1955, 1, 1⟩ }
#guard !OldCraft.derogationPossible { steamTug with exclusivelyDomestic := false }
-- Art. 24(1)(b): a 1948 cargo barge of 400 t is too heavy.
/-- Art. 24(1)(b): a 1948 cargo barge of 400 t. -/
def barge1948 : OldCraft :=
  { deadweightKg := 400000, carriesGoods := true, displacementL := 500000,
    laidDown := ⟨1948, 1, 1⟩, exclusivelyDomestic := true }
#guard !barge1948.derogationPossible
#guard derogationPossible balaton none false
#guard !derogationPossible austrianDanube none false
#guard derogationPossible austrianDanube none true
-- Art. 25(1): a trial certificate needs adequate safety and a limited period.
#guard newTechnologyCertificate true false true true true
#guard !newTechnologyCertificate true false true false true
-- Art. 28: a 2006/87 certificate issued on 1 May 2018 and expiring on 1 May 2023.
#guard legacyDocumentValid ⟨2018, 5, 1⟩ ⟨2023, 5, 1⟩ ⟨2020, 1, 1⟩
#guard !legacyDocumentValid ⟨2018, 5, 1⟩ ⟨2023, 5, 1⟩ ⟨2023, 5, 2⟩
#guard !legacyDocumentValid ⟨2018, 10, 6⟩ ⟨2023, 10, 6⟩ ⟨2020, 1, 1⟩
-- Art. 29(1): certificate expiring 30 June 2019, inspection by 30 December 2018.
#guard art29InspectionDue ⟨2019, 6, 30⟩ == ⟨2018, 12, 30⟩
#guard art29InspectionDue ⟨2017, 3, 1⟩ == ⟨2017, 3, 1⟩
-- Art. 29(2), (4): navigation lights shortcoming (not a presumed danger) versus steering.
#guard mayContinue [{ area := .other }]
#guard !mayContinue [{ area := .other }, { area := .manoeuvrability }]
#guard mayContinue [{ area := .structuralSoundness, isDerogation := true }]
#guard !mayContinue [{ area := .other, authorityFindsDanger := true }]
-- Art. 29(3): replacing a pump by an identical one is not a replacement.
#guard !componentMustComply true true && componentMustComply true false
#guard temporaryRequirementValid ⟨2027, 1, 1⟩ ⟨2026, 6, 1⟩

/-! ## Arts. 32 to 40 -/

-- Art. 32(6): a delegated act notified on 10 March 2026: two months, or four if extended.
#guard objectionLastDay ⟨2026, 3, 10⟩ false == (⟨2026, 5, 10⟩ : Date).toDays
#guard objectionLastDay ⟨2026, 3, 10⟩ true == (⟨2026, 7, 10⟩ : Date).toDays
#guard procedure == .advisory
-- Art. 36: an 18 m goods vessel of 5 m by 1 m (90 m³) and 40 t falls under Directive 2009/100,
-- not this Directive.
/-- Art. 36: an 18 m goods barge of 90 m³. -/
def smallBarge : Craft := { lengthCm := 1800, breadthCm := 500, draughtCm := 100 }
#guard dir2009_100Scope smallBarge true 40000
#guard !smallBarge.subject
#guard !dir2009_100Scope barge18 true 40000
-- Art. 37(3): a Member State without craft subject to the Directive need not transpose Art. 20.
#guard !transpositionRequired .art20 true
#guard transpositionRequired .art20 false
#guard transpositionRequired .other true
#guard entryIntoForce == ⟨2016, 10, 6⟩

end EuLaw.Transport.InlandWaterwayVesselsTests
