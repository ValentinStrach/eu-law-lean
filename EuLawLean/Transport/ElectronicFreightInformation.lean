import EuLawLean.Environment.WasteShipments

/-!
# Regulation (EU) 2020/1056 on electronic freight transport information (eFTI)

Sources: <https://eur-lex.europa.eu/eli/reg/2020/1056/oj> and the English CELLAR consolidation
02020R1056-20250109, <https://eur-lex.europa.eu/eli/reg/2020/1056/2025-01-09/eng>.
Regulation 2024/1157, Arts. 83(1)-(3), 85(3) and 86(3)(b), replaced the waste references,
inserted Art. 5(1a) and deleted Art. 5(2). Delegated Regulation 2024/2025 amended Annex I,
Part B. The first acts under Arts. 7 and 8 were published together on 20 December 2024:
<https://eur-lex.europa.eu/eli/reg_del/2024/2024/oj> (Art. 2) and
<https://eur-lex.europa.eu/eli/reg_impl/2024/1942/oj> (Art. 14). The Commission confirms the
resulting general acceptance date in COM(2025) 32, section 1 and footnote 4.

Scope: for a particular information requirement and control, the model decides whether
Art. 5 obliges the authority to accept an eFTI presentation. It also checks electronic
validation, Member State readiness and the protection of commercial information. Under
Arts. 1, 3(1), (3), (14) the user supplies the underlying requirement applicable to this
shipment, the competent recipient needing access, and the responsible operator. Membership
of the national provision in Annex I, Part B is an input for the date and State concerned.

An operator can choose the eFTI channel (recital 7, Art. 4(2)). The decision concerns
the medium. Accuracy, sufficiency of evidence under sectoral law, customs controls, and rights
or obligations under other electronic or paper channels are separate. In particular the
waste-shipment system under Art. 27 of Regulation 2024/1157 and its interoperability with
eFTI remain available under that act. The Art. 5(1a) derogation changes the date for
acceptance of the covered waste information. Art. 4(1) still expressly names Art. 5(1),
(2) and (3), omitting the new (1a) and retaining the deleted (2). For presentations made
*as eFTI* the model applies Art. 4(2)-(4) also to Art. 5(1a): Art. 4(2) addresses
electronic presentation generally and Art. 5(1a) sets a different acceptance date.
This reading does not impose Art. 4 on other waste channels.
Sources: <https://eur-lex.europa.eu/eli/reg/2024/1157/oj> and
<https://eur-lex.europa.eu/eli/reg_del/2024/2025/oj>.

The Commission's 25 November 2026 notice on the optional use of DIWASS for Annex VII
documents until 1 September 2027 concerns use of that waste system; it does not change
the Art. 5(1a) date. <https://environment.ec.europa.eu/news/eu-extends-digital-transition-waste-shipment-documents-2026-11-25_en>
Proposed eFTI amendments in COM(2023) 445 (vehicle weights and dimensions) and COM(2023)
702 (combined transport) are outside the consolidated rules implemented here.

Outside scope: the complete national-law inventory, notifications and Annex I amendment
procedure, technical data schemas and access specifications, how certification is obtained,
reporting and institutional provisions. Dates supplied for controls are valid calendar dates.
-/

namespace EuLaw.Transport.ElectronicFreightInformation

open EuLaw.Time
open EuLaw.Institutions EuLaw.Environment

/-- Art. 18(1): OJ L 249, 31 July 2020, twentieth day following publication. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce ⟨2020, 7, 31⟩ (some .twentiethDay)

/-- Art. 18(2): general application of the base Regulation. -/
def generalApplication : Date := ⟨2024, 8, 21⟩

/-- Art. 18(3): the six provisions applicable from entry into force. -/
inductive Provision where
  | nationalNotifications | authorityReadiness | dataSets | accessProcedures
  | platformSpecifications | providerSpecifications | other
  deriving DecidableEq, Repr

/-- Art. 18(2)-(3): the early provisions are respectively Arts. 2(2), 5(4), 7, 8, 9(2)
    and 10(2). Art. 5 has additional dates for the duty to accept. -/
def appliesFrom : Provision → Date
  | .other => generalApplication
  | _ => entryIntoForce

/-- Arts. 5(1), 7 and 8: the first delegated and implementing acts both entered into
    force twenty days after publication on 20 December 2024. -/
def firstActsInForce : Date := OfficialJournal.entryIntoForce ⟨2024, 12, 20⟩ (some .twentiethDay)

/-- Art. 5(1): thirty months from the first acts' entry into force; COM(2025) 32, fn 4. -/
def generalAcceptance : Date := firstActsInForce.addMonths 30

/-- Art. 5(1a): the earlier waste deadline coincides with Art. 86(2) of Regulation 2024/1157. -/
def wasteAcceptance : Date := WasteShipments.applicationDate

/-- Art. 2(1)(a)(iv): the three specific provisions of Regulation 2024/1157. -/
inductive WasteProvision where
  | decisionArt9_2 | movementDocumentArt16_1 | annexVIIArt18_4
  deriving DecidableEq, Repr

/-- Art. 2(1)(a)-(c) and Annex I: the applicable source of the regulatory information.
    For the waste branch the governing regime is a legal fact. For intra-Union shipments,
    `WasteShipments.intraUnionRegime` applies the old-notification transition. -/
inductive Requirement where
  | transportRates         -- Regulation No 11, Art. 6(1)
  | combinedTransport      -- Directive 92/106/EEC, Art. 3
  | roadCabotage           -- Regulation 1072/2009, Art. 8(3)
  | waste (provision : WasteProvision) (regime : WasteShipments.Regime)
  | dangerousGoodsRoad | dangerousGoodsRail | dangerousGoodsInlandWaterway -- Ch. 5.4 ADR/RID/ADN
  | aviationSecurity       -- Annex I, Part A: Regulation 2015/1998, Annex 6.3.2.6(a)-(g)
  | national (listedInPartB : Bool)
  | other
  deriving DecidableEq, Repr

/-- Arts. 2(1) and 5(1), (1a): first date of mandatory eFTI acceptance for this requirement.
    An unlisted national obligation or a shipment still governed by Regulation 1013/2006
    cannot acquire the special waste entitlement by reaching the general date. -/
def Requirement.acceptanceFrom : Requirement → Option Date
  | .other | .national false | .waste _ .reg1013_2006 => none
  | .waste _ .reg2024_1157 => some wasteAcceptance
  | _ => some generalAcceptance

/-- Art. 5(3) and Art. 18(2): validation is not subject to the 30-month delay. The
    current waste provisions apply from 21 May 2026 under Regulation 2024/1157, Art. 86(2).
    National entries in Annex I, Part B were first inserted by Delegated Regulation
    2024/2025, effective on the same day as the first Arts. 7 and 8 acts. -/
def Requirement.withinValidationScope (r : Requirement) (day : Date) : Bool :=
  match r with
  | .waste _ .reg2024_1157 => decide (wasteAcceptance ≤ day)
  | .national true => decide (firstActsInForce ≤ day)
  | _ => r.acceptanceFrom.isSome && decide (generalApplication ≤ day)

/-- Arts. 2(1) and 5(1), (1a): the requirement is within the current acceptance timetable. -/
def Requirement.acceptanceDue (r : Requirement) (day : Date) : Bool :=
  r.acceptanceFrom.any (fun start => decide (start ≤ day))

/-- Arts. 3(1), (3), (14): the regulatory exchange concerning carriage in Union territory
    (including transit), by a responsible operator to an authority competent for the task
    and needing the information. Customs' independent powers are preserved by Art. 2(1)(a)(iv). -/
structure Control where
  carriageOnUnionTerritory : Bool
  responsibleOperator : Bool
  competentAuthorityNeedingAccess : Bool
  humanReadableRequested : Bool
  deriving DecidableEq, Repr

/-- Arts. 1 and 3(1), (3), (14): territorial and personal scope of the exchange. -/
def Control.inScope (c : Control) : Bool :=
  c.carriageOnUnionTerritory && c.responsibleOperator && c.competentAuthorityNeedingAccess

/-- Art. 4(2): processing can be undertaken without a separate service provider. -/
inductive ServiceProvider where
  | notUsed | certified | uncertified
  deriving DecidableEq, Repr

/-- Art. 4(2), (4) and Art. 3(15): the requested electronic display can be read by a person
    without further processing, on the spot, on a device owned by the operator. -/
structure Display where
  readableWithoutFurtherProcessing : Bool
  onTheSpot : Bool
  onOperatorOwnedScreen : Bool
  deriving DecidableEq, Repr

/-- Art. 4(4): all three conditions apply when the authority requests a human-readable format. -/
def Display.compliant (h : Display) : Bool :=
  h.readableWithoutFurtherProcessing && h.onTheSpot && h.onOperatorOwnedScreen

/-- Art. 4(2)-(4): factual record for one electronic presentation. The unique link
    identifies this shipment's regulatory information, as required by Art. 9(1)(e). -/
structure ElectronicPresentation where
  certifiedPlatform : Bool
  provider : ServiceProvider
  machineReadable : Bool
  authenticatedSecureAccessToPlatformSource : Bool
  uniqueShipmentLinkCommunicated : Bool
  display : Option Display
  deriving DecidableEq, Repr

/-- Art. 4(1)-(4): machine-readable access and the identifying link are always needed
    for this channel. Display on an operator-owned device is additionally due on request. -/
def ElectronicPresentation.compliant (p : ElectronicPresentation) (displayRequested : Bool) : Bool :=
  p.certifiedPlatform && p.provider != .uncertified && p.machineReadable &&
    p.authenticatedSecureAccessToPlatformSource && p.uniqueShipmentLinkCommunicated &&
    (!displayRequested || p.display.any Display.compliant)

/-- Art. 5(1), (1a): the same information may be requested subsequently in a control. -/
inductive Material where
  | initial (requirement : Requirement)
  | additional (requirement : Requirement)
  deriving DecidableEq, Repr

/-- Art. 5(1), (1a): the underlying provision determines the timetable in either case. -/
def Material.requirement : Material → Requirement
  | .initial r | .additional r => r

/-- Arts. 4-5: a decision on the duty to accept this presentation through eFTI. -/
inductive Acceptance where
  | outsideScope | otherChannel | notYetMandatory | presentationDeficient | mandatory
  deriving DecidableEq, Repr

/-- Art. 5(1), (1a), subject to Arts. 2-4: `none` denotes a different channel (including
    paper). Before the deadline an authority may accept voluntarily. A mandatory outcome
    accepts the electronic presentation; the authority can still check its substance. -/
def acceptance (day : Date) (c : Control) (m : Material) (p : Option ElectronicPresentation) :
    Acceptance :=
  if !c.inScope || m.requirement.acceptanceFrom.isNone then .outsideScope
  else match p with
    | none => .otherChannel
    | some e =>
      if !m.requirement.acceptanceDue day then .notYetMandatory
      else if e.compliant c.humanReadableRequested then .mandatory else .presentationDeficient

/-- Art. 5(3), Art. 4(1) and Art. 18(2): if the underlying applicable provision requires
    validation (e.g. a stamp), the respective authority must provide it electronically.
    The input records that a validation under that specific provision is due now;
    Art. 5(1)'s general acceptance deadline does not postpone Art. 5(3). -/
def electronicValidationDue (day : Date) (c : Control) (r : Requirement)
    (underlyingValidationDue : Bool) (p : Option ElectronicPresentation) : Bool :=
  r.withinValidationScope day && c.inScope && underlyingValidationDue && p.any (fun e => e.compliant c.humanReadableRequested)

/-- Art. 5(3): compliance requires electronic validation according to the acts under
    Arts. 7 and 8 whenever validation is due. -/
def validationCompliant (due electronicallyProvided conformsToArts7And8 : Bool) : Bool :=
  !due || (electronicallyProvided && conformsToArts7And8)

/-- Art. 5(4), Art. 18(3): the Member State must enable *all* competent authorities to
    access and process Art. 4 information, in conformity with applicable Arts. 7-8 measures. -/
def stateReadinessCompliant (day : Date) (allEnabledForAccessAndProcessing
    conformsToArts7And8 : Bool) : Bool :=
  decide (day < appliesFrom .authorityReadiness) ||
    (allEnabledForAccessAndProcessing && conformsToArts7And8)

/-- Art. 6: each competent authority, provider and operator concerned must protect commercial
    information processed/exchanged under this Regulation and restrict access and processing
    to authorised use. The three inputs refer to the measures taken by that party. -/
def commercialConfidentialityCompliant (protectsConfidentiality restrictsAccess
    restrictsProcessing : Bool) : Bool :=
  protectsConfidentiality && restrictsAccess && restrictsProcessing

/-- Art. 5(1), (1a): the later request for the same information has the same legal outcome. -/
theorem additional_same_acceptance (day : Date) (c : Control) (r : Requirement)
    (p : Option ElectronicPresentation) :
    acceptance day c (.additional r) p = acceptance day c (.initial r) p := rfl

/-- Arts. 4-5: mandatory acceptance entails an in-scope exchange, an operative timetable
    and an electronic presentation satisfying the requirements for this request. -/
theorem mandatory_conditions (day : Date) (c : Control) (m : Material)
    (p : Option ElectronicPresentation) (h : acceptance day c m p = .mandatory) :
    c.inScope = true ∧ m.requirement.acceptanceDue day = true ∧
      ∃ e, p = some e ∧ e.compliant c.humanReadableRequested = true := by
  unfold acceptance at h
  split at h
  · contradiction
  · rename_i hscope
    cases p with
    | none => contradiction
    | some e =>
      by_cases hd : m.requirement.acceptanceDue day = true <;>
        by_cases he : e.compliant c.humanReadableRequested = true <;> simp_all

/-- Art. 5(1), (1a): once a covered requirement reaches its acceptance date, a compliant
    eFTI submission by the responsible operator in an in-scope control must be accepted. -/
theorem mandatory_on_or_after (start day : Date) (c : Control) (m : Material)
    (p : ElectronicPresentation) (hstart : m.requirement.acceptanceFrom = some start)
    (hd : start ≤ day) (hc : c.inScope = true) (hp : p.compliant c.humanReadableRequested = true) :
    acceptance day c m (some p) = .mandatory := by
  simp [acceptance, Requirement.acceptanceDue, hstart, hd, hc, hp]

/-- Art. 4(2)-(4): a valid screen display cannot replace machine-readable access. -/
theorem no_machine_readable_no_compliance (p : ElectronicPresentation) (requested : Bool)
    (h : p.machineReadable = false) : p.compliant requested = false := by
  simp [ElectronicPresentation.compliant, h]

/-- Arts. 2(1)(a)(iv) and 5(1a), Regulation 2024/1157 Art. 85(3): a notification duly
    submitted under the former rules and acknowledged by the destination authority before
    21 May 2026 stays outside the new eFTI waste acceptance duty even after 9 July 2027. -/
theorem earlier_acknowledgement_excludes_waste_duty (ack day : Date) (w : WasteProvision)
    (h : ack < wasteAcceptance) :
    (Requirement.waste w (WasteShipments.intraUnionRegime (some ack) day)).acceptanceDue day = false := by
  rw [WasteShipments.intraUnionRegime_old_ack ack day h]
  rfl

end EuLaw.Transport.ElectronicFreightInformation
