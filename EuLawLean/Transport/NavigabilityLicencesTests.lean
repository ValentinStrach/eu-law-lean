import EuLawLean.Transport.NavigabilityLicences

/-! # Directive 2009/100/EC: licences, proof and interruption of passage -/

namespace EuLaw.Transport.NavigabilityLicencesTests

open EuLaw.Time EuLaw.Institutions EuLaw.Transport.NavigabilityLicences

-- Art. 1: the carrier's 19 m inland cargo boat (19 x 4 x 1 = 76 cubic metres).
private def cargo : Operation :=
  { craft := { lengthCm := 1900, breadthCm := 400, draughtCm := 100 },
    inlandGoodsService := true, deadweightKg := 20000 }

#guard cargo.covered .france false
#guard !({ cargo with deadweightKg := 19999 }).covered .france false
#guard !({ cargo with inlandGoodsService := false }).covered .france false
#guard !({ cargo with craft := { cargo.craft with lengthCm := 2000 } }).covered .france false
-- Below 20 m but exactly 100 cubic metres: independently excluded by the current text.
#guard !({ cargo with craft := { lengthCm := 1600, breadthCm := 625, draughtCm := 100 } }).covered .france false
#guard ({ cargo with craft := { lengthCm := 1600, breadthCm := 624, draughtCm := 100 } }).covered .france false
#guard !({ cargo with confinedTo := some .france }).covered .france true
#guard ({ cargo with confinedTo := some .france }).covered .france false
#guard cargo.covered .france true

-- Art. 2: registration and home port outrank the owner's domicile. Only the operator's
-- State of nationality can make the request to another State.
private def links : Links := ⟨some .netherlands, some .belgium, some .france, [.germany]⟩
#guard links.competent .netherlands none && links.competent .belgium none
#guard !links.competent .france none && links.competent .france (some .germany)
#guard !links.competent .france (some .belgium)
#guard !links.competent .germany (some .germany)
#guard !({ links with registration := none }).competent .france none
#guard ({ links with registration := none, homePort := none }).competent .france none
#guard nationalProceduresMeetDuty false false && !nationalProceduresMeetDuty true false

private def issued : Date := ⟨2020, 2, 29⟩
private def endOfTerm : Date := ⟨2028, 3, 10⟩
private def feb28 : Date := ⟨2025, 2, 28⟩
private def entry (f : Field) : Entry := ⟨f, f.number, true⟩
private def entries : List Entry :=
  (compulsory ++ ([.registrationPlaceAndNumber, .homePort, .deadweightTonnesOrDisplacementM3] : List Field)).map entry
private def relevant (f : Field) : Bool := f == .deadweightTonnesOrDisplacementM3
private def dutch : Option Licence :=
  issueLicence links .netherlands none (.otherBody true true) issued endOfTerm (some .nl) entries relevant

#guard dutch.isSome
#guard (issueLicence links .france none .nationalAuthority issued endOfTerm (some .fr) entries relevant).isNone
#guard (issueLicence links .netherlands none (.otherBody true false) issued endOfTerm (some .nl) entries relevant).isNone
#guard (issueLicence links .netherlands none .nationalAuthority issued endOfTerm none entries relevant).isNone
#guard (issueLicence links .netherlands none .nationalAuthority issued ⟨2028, 11, 31⟩ (some .nl) entries relevant).isNone
#guard !formValid issued (some .nl) (entries.filter (fun e => e.field != .stampAndSignature)) relevant
#guard !formValid issued (some .nl) (entries.filter (fun e => e.field != .deadweightTonnesOrDisplacementM3)) relevant
#guard !issueCompliant links .netherlands none .nationalAuthority issued (some .nl)
  (entries.filter (fun e => e.field != .homePort)) relevant
#guard formValid issued (some .nl) (entries ++ [entry .documentNumber]) relevant
#guard !formValid issued (some .nl) (entries ++ [⟨.documentNumber, (2, 1), true⟩]) relevant

-- Art. 3: national licence, effective extension and expiry; full validity of Rhine proof.
private def mar1 : Date := ⟨2025, 3, 1⟩
#guard admission cargo .france false feb28 dutch {} {} == .admit
#guard admission cargo .france false mar1 dutch {} {} == .entitlementNotEstablished
#guard admission cargo .france false ⟨2016, 10, 7⟩ dutch {} {} == .outsideCurrentPeriod
#guard admission { cargo with confinedTo := some .france } .france true feb28 dutch {} {} == .outsideScope
private def extended (d : Date) : Option Licence := dutch.map (fun l => { l with extensions := [⟨d, endOfTerm⟩] })
#guard admission cargo .france false mar1 (extended feb28) {} {} == .admit
-- A decision tomorrow cannot extinguish a still-current original today or revive a stale
-- document for yesterday. A later effective extension supplies its own new expiry.
#guard admission cargo .france false feb28 (extended ⟨2025, 3, 2⟩) {} {} == .admit
#guard admission cargo .france false ⟨2028, 3, 11⟩
  (dutch.map fun l => { l with extensions := [⟨feb28, ⟨2029, 3, 10⟩⟩] }) {} {} == .admit
#guard admission cargo .france false mar1 (extended ⟨2025, 3, 2⟩) {} {} == .entitlementNotEstablished
#guard admission cargo .france false mar1 (extended ⟨2025, 2, 29⟩) {} {} == .entitlementNotEstablished
#guard admission cargo .france false endOfTerm (extended feb28) {} {} == .admit
#guard admission cargo .france false ⟨2028, 3, 11⟩ (extended feb28) {} {} == .entitlementNotEstablished
#guard admission cargo .france false feb28 (dutch.map fun l => { l with withdrawnFrom := some feb28 }) {} {} ==
  .entitlementNotEstablished

private def rhine : DocumentPeriod := ⟨⟨2018, 1, 1⟩, ⟨2027, 12, 31⟩⟩
private def stringent : HostRules :=
  { requireRhineCompliance := true, requireRhineCertificate := true,
    requireADNCompliance := true, requireADNAuthorisation := true }
#guard admission cargo .france false mar1 none stringent { rhineCertificate := some rhine } == .admit
#guard admission cargo .france false feb28 dutch stringent {} == .technicalRequirementsOutstanding
#guard admission cargo .france false mar1 none stringent { rhineEstablished := true } ==
  .technicalRequirementsOutstanding
#guard admission cargo .france false mar1 none {} { rhineEstablished := true } == .admit
#guard admission cargo .france false mar1 none stringent
  { rhineCertificate := some rhine, carriesADNGoods := true, adnEstablished := true } ==
  .technicalRequirementsOutstanding
#guard admission cargo .france false mar1 none stringent
  { rhineCertificate := some rhine, carriesADNGoods := true,
    adnAuthorisation := some ⟨mar1, ⟨2025, 3, 31⟩⟩ } == .admit
#guard admission cargo .france false mar1 none { maritimeLane := true, requiresEquivalentAdditionalConditions := true }
  { rhineCertificate := some rhine } == .technicalRequirementsOutstanding
#guard admission cargo .france false mar1 none { requiresEquivalentAdditionalConditions := true }
  { rhineCertificate := some rhine } == .admit
#guard completeLaneNotice [1, 2] [2, 1] && !completeLaneNotice [1, 2] [1] && !completeLaneNotice [1] [1, 3]
#guard (commissionLaneList (fun s => if s == .france || s == .belgium then [1] else [])).length == 2

-- Art. 4: a host can stop passage on inspection even if it cannot withdraw the licence.
#guard dutch.any (mayWithdraw .netherlands) && !dutch.any (mayWithdraw .france)
#guard (Inspection.mk true true false false).mayInterrupt
#guard (Inspection.mk true false false true).mayInterrupt
#guard !(Inspection.mk false false false true).mayInterrupt
#guard !(Inspection.mk true false false false).mayInterrupt
#guard afterInspection (admission cargo .france false mar1 none stringent { rhineCertificate := some rhine })
  ⟨true, true, false, false⟩ true == .interrupted
#guard afterInspection (admission cargo .france false mar1 none stringent { rhineCertificate := some rhine })
  ⟨true, false, false, false⟩ true == .article3 .admit
private def warning : Notices := { issuersGivenReasons := [.netherlands, .germany] }
#guard noticesComplete .conditionalWarning [.germany, .netherlands] warning
#guard !noticesComplete .conditionalWarning [.germany, .netherlands] { warning with issuersGivenReasons := [.netherlands] }
#guard !noticesComplete .interruption [.germany, .netherlands] warning
private def fullNotice : Notices :=
  { issuersGivenReasons := [.netherlands], decisionStatesDetailedReasons := true,
    partyNotified := true, remediesAdvisedAtNotification := true, timeLimitsAdvisedAtNotification := true }
#guard noticesComplete .interruption [.netherlands] fullNotice
#guard !noticesComplete .interruption [.netherlands] { fullNotice with timeLimitsAdvisedAtNotification := false }

-- Arts. 5-7: codification and all-State addressees (including Finland).
#guard entryIntoForce == ⟨2009, 10, 22⟩
#guard !predecessorRepealed ⟨2009, 10, 21⟩ && predecessorRepealed ⟨2009, 10, 22⟩
#guard predecessorTransposition == ⟨1977, 1, 19⟩
#guard correlate .art8 == some .art7 && correlate .art6 == none
#guard correlate .art1IntroAndA == some .art1Intro && correlate .art1b == none
#guard addresseeStates.contains .finland && !EuLaw.Transport.InlandWaterwayVessels.addressee .finland

end EuLaw.Transport.NavigabilityLicencesTests
