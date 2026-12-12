import EuLawLean.Time.Reg1182_71
import EuLawLean.Environment.EnvironmentalInformation

/-!
# Regulation (EU) 2024/1244: Industrial Emissions Portal

Source: https://eur-lex.europa.eu/eli/reg/2024/1244/oj/eng (OJ L, 2 May 2024).
This module covers the application dates, the waste-transfer threshold limb,
below-threshold declarations, transmission to the Portal, data quality and
public access and participation. It uses Commission Implementing Decision
(EU) 2026/2267 (https://eur-lex.europa.eu/eli/dec_impl/2026/2267/oj/eng)
for the declaration equivalence and Member State reporting format and timing.
It takes waste classification, facility membership, transfer destinations
and the applicable reporting thresholds as facts.
-/

namespace EuLaw.Environment.IndustrialEmissionsPortal

open EuLaw.Time

/-- Art. 22: the Regulation entered into force on the twentieth day after publication. -/
def entryIntoForce : Date := (⟨2024, 5, 2⟩ : Date).addDays 20

/-- Art. 22: the Regulation applies from 1 January 2028. -/
def applicationStart : Date := ⟨2028, 1, 1⟩

/-- Art. 20, first paragraph: Regulation (EC) No 166/2006 is repealed from
    1 January 2028, subject to the reporting rule in Art. 21. -/
def predecessorRepealDate : Date := ⟨2028, 1, 1⟩

/-- Art. 21: reporting for the year 2026 continues under Regulation (EC) No 166/2006. -/
def savedReportingYear : Nat := 2026

/-- Arts. 20 and 22: the new application starts on the day of the predecessor's repeal. -/
theorem applicationStartsOnRepeal : applicationStart = predecessorRepealDate := rfl

/-- Art. 6(1)(b): the classification for the two separate annual waste thresholds. -/
inductive WasteClass where
  | hazardous | nonHazardous
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): land treatment and deep injection are treated separately
    as releases to land. The two other cases cover the waste-transfer check. -/
inductive WasteDestination where
  | recovery | otherDisposal | landTreatment | deepInjection
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): a recorded off-site movement of waste. Supply all movements
    belonging to the same facility and reporting year, using exact kilograms. -/
structure WasteTransfer where
  wasteClass : WasteClass
  destination : WasteDestination
  kilograms : { amount : Rat // 0 ≤ amount }

/-- Art. 6(1)(b): sum the relevant movements of one class for one facility and
    year. Waste sent for land treatment or deep injection belongs in the
    separate originating-installation release-to-land assessment. -/
def annualWasteTransferKg (wasteClass : WasteClass) (transfers : List WasteTransfer) : Rat :=
  transfers.foldl (fun total transfer =>
    if transfer.wasteClass = wasteClass then
      match transfer.destination with
      | .recovery | .otherDisposal => total + transfer.kilograms.val
      | .landTreatment | .deepInjection => total
    else total) 0

/-- Art. 6(1)(b): the annual facility thresholds are 2 tonnes of hazardous
    waste and 2,000 tonnes of non-hazardous waste, expressed in kilograms. -/
def annualWasteThresholdKg : WasteClass → Rat
  | .hazardous => 2_000
  | .nonHazardous => 2_000_000

/-- Art. 6(1)(b): equality with the threshold does not trigger the waste limb. -/
def exceedsWasteTransferThreshold (wasteClass : WasteClass)
    (transfers : List WasteTransfer) : Bool :=
  decide (annualWasteThresholdKg wasteClass < annualWasteTransferKg wasteClass transfers)

/-- Art. 6(1)(b): either class can independently trigger the waste threshold limb. -/
def wasteThresholdLimbMet (transfers : List WasteTransfer) : Bool :=
  exceedsWasteTransferThreshold .hazardous transfers ||
    exceedsWasteTransferThreshold .nonHazardous transfers

/-- Art. 6(1)(b): equality with the threshold never suffices, for either waste class. -/
theorem atWasteThresholdDoesNotTrigger (wasteClass : WasteClass)
    (transfers : List WasteTransfer)
    (h : annualWasteTransferKg wasteClass transfers = annualWasteThresholdKg wasteClass) :
    exceedsWasteTransferThreshold wasteClass transfers = false := by
  simp [exceedsWasteTransferThreshold, h]

/-- Art. 6(1)(a)-(c) and (2): comparison for one applicable annual reporting
    item. Use an unknown status if the quantity or applicable threshold is
    missing. Items without an applicable threshold are outside this check. -/
inductive ThresholdStatus where
  | below | equal | above | unknown
  deriving DecidableEq, Repr

/-- Art. 6(1)(a)-(c) and (2): compare exact quantities in the same units. Keep
    equality distinct because the ordinary declaration test is non-exceedance. -/
def thresholdStatus (quantity threshold : Rat) : ThresholdStatus :=
  if quantity < threshold then .below
  else if quantity = threshold then .equal
  else .above

/-- Art. 6(1)(b) and (2): compare the annual total of one waste class against
    its facility threshold. The caller supplies the complete year's transfers. -/
def annualWasteThresholdStatus (wasteClass : WasteClass) (transfers : List WasteTransfer) :
    ThresholdStatus :=
  thresholdStatus (annualWasteTransferKg wasteClass transfers) (annualWasteThresholdKg wasteClass)

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(3): operator
    declaration outcome for one applicable release or transfer item. -/
inductive OperatorDeclaration where
  | separateDeclarationRequired | satisfiedByNationalData | aboveThreshold | unresolved
  deriving DecidableEq, Repr

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(3): for an
    installation in scope, non-exceedance calls for a declaration. Read
    the Decision's equivalence for a numeric value below the threshold
    strictly. It applies when the value was reported under a national
    system without reporting thresholds for this obligation. This check
    does not determine the contents of the rest of the report. -/
def operatorDeclaration (status : ThresholdStatus) (nationalSystemWithoutThresholds
    numericValueReported : Bool) : OperatorDeclaration :=
  match status with
  | .unknown => .unresolved
  | .above => .aboveThreshold
  | .equal => .separateDeclarationRequired
  | .below =>
    if nationalSystemWithoutThresholds && numericValueReported then .satisfiedByNationalData
    else .separateDeclarationRequired

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(3): equality
    requires a declaration even with a numeric report under a threshold-free system. -/
theorem equalThresholdNeedsDeclaration (nationalSystemWithoutThresholds
    numericValueReported : Bool) :
    operatorDeclaration .equal nationalSystemWithoutThresholds numericValueReported =
      .separateDeclarationRequired := rfl

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(2): the
    Member State's choice for reporting the non-exceedance status. -/
inductive BelowThresholdFrequency where
  | annually | firstObservationOrReturn
  deriving DecidableEq, Repr

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Arts. 4(1), 4(3)
    and 6(1)-(2): determine whether the Member State must report this item's
    status. Under periodic reporting, a first non-exceedance after an exceedance
    triggers a new report. The optional prior status is for the preceding
    applicable observation for the same item. Use none when there has been no
    previous applicable observation and some .unknown when it is undetermined. -/
def memberStateStatusReportRequired (status : ThresholdStatus) (reportingYear firstYear : Nat)
    (frequency : BelowThresholdFrequency) (priorStatus : Option ThresholdStatus) : Option Bool :=
  if reportingYear < firstYear then some false
  else
    match status with
    | .unknown => none
    | .above => some false
    | .below | .equal =>
      if reportingYear == firstYear || frequency == .annually then some true
      else
        match priorStatus with
        | none | some .above => some true
        | some .below | some .equal => some false
        | some .unknown => none

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(1)-(2):
    a non-exceedance in the first reporting year needs a report under either frequency. -/
theorem firstYearEqualThresholdStatusRequired (firstYear : Nat)
    (frequency : BelowThresholdFrequency) (priorStatus : Option ThresholdStatus) :
    memberStateStatusReportRequired .equal firstYear firstYear frequency priorStatus =
      some true := by
  simp [memberStateStatusReportRequired]

/-- Art. 6(2), second subparagraph: a return to the threshold triggers a new
    status report even where the Member State chose the reduced frequency. -/
theorem returnToThresholdRequiresStatusReport (reportingYear firstYear : Nat)
    (h : firstYear ≤ reportingYear) :
    memberStateStatusReportRequired .equal reportingYear firstYear .firstObservationOrReturn
      (some .above) = some true := by
  simp [memberStateStatusReportRequired, Nat.not_lt_of_ge h]

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1-2:
    administrative and thematic information have separate reporting dates. -/
inductive MemberStateReportKind where
  | administrative | thematic
  deriving DecidableEq, Repr

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1(2) and 2(2):
    the named calendar deadlines fall in the year after the reporting year. -/
def memberStateReportDeadline (reportingYear : Nat) : MemberStateReportKind → Date
  | .administrative => ⟨reportingYear + 1, 9, 30⟩
  | .thematic => ⟨reportingYear + 1, 11, 30⟩

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Art. 1(3): an administrative
    item for an installation subject to Directive 2010/75/EU need only be
    included to the extent it has not already been reported under its Art. 72. -/
def administrativeItemRequired (installationSubjectToIED alreadyReportedUnderIEDArt72 : Bool) :
    Bool :=
  !(installationSubjectToIED && alreadyReportedUnderIEDArt72)

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1-2: evidence for
    an annual Member State submission. Completeness is relative to the data
    due for that submission. Use the format established under the Art. 17(2)
    examination procedure and the Commission's harmonised electronic tool. -/
structure MemberStateSubmission where
  submittedOn : Date
  allRequiredDataIncluded : Bool := false
  prescribedFormatUsed : Bool := false
  harmonisedElectronicToolUsed : Bool := false

/-- Art. 7(1), Implementing Decision (EU) 2026/2267, Arts. 1-2: check the
    submission for one completed reporting year against its named deadline. -/
def MemberStateSubmission.safeguardsMet (record : MemberStateSubmission)
    (reportingYear : Nat) (kind : MemberStateReportKind) : Bool :=
  decide (record.submittedOn.Valid ∧ reportingYear < record.submittedOn.year ∧
    record.submittedOn ≤ memberStateReportDeadline reportingYear kind) &&
    record.allRequiredDataIncluded && record.prescribedFormatUsed && record.harmonisedElectronicToolUsed

/-- Art. 7(2), Regulation (EEC, Euratom) No 1182/71, Art. 3: the month runs
    from completion of Member State reporting. The caller supplies the
    applicable holidays and the actual completion date. -/
def portalIncorporationDeadline (holidays : List Date) (reportingCompletedOn : Date) : Date :=
  Reg1182_71.periodEndDate holidays reportingCompletedOn (.months 1)

/-- Art. 7(2): Commission services incorporate all the reported data with the
    assistance of the European Environment Agency within the applicable month. -/
def portalIncorporationMet (holidays : List Date) (reportingCompletedOn incorporatedOn : Date)
    (allReportedDataIncorporated agencyAssisted : Bool) : Bool :=
  decide (reportingCompletedOn.Valid ∧ incorporatedOn.Valid ∧
    reportingCompletedOn ≤ incorporatedOn ∧
    incorporatedOn ≤ portalIncorporationDeadline holidays reportingCompletedOn) &&
    allReportedDataIncorporated && agencyAssisted

/-- Art. 7(2): an unassisted incorporation fails the procedure even if timely. -/
theorem portalIncorporationNeedsAgencyAssistance (holidays : List Date)
    (reportingCompletedOn incorporatedOn : Date) (allReportedDataIncorporated : Bool) :
    portalIncorporationMet holidays reportingCompletedOn incorporatedOn
      allReportedDataIncorporated false = false := by
  simp [portalIncorporationMet]

/-- Art. 8(1) and (3): the findings that determine publication and whether a
    delegated act may initiate new diffuse-source reporting. -/
inductive DiffuseDataStatus where
  | availableAndReported | availableButNotReported | noDataAfterCommissionDetermination | unknown
  deriving DecidableEq, Repr

/-- Art. 8(1)-(2): the Commission includes existing reported data with the
    Agency's assistance. The public can search and identify releases at an
    adequate geographical resolution, with information about the method used. -/
structure DiffuseDataPublication where
  includedInPortal : Bool := false
  agencyAssisted : Bool := false
  geographicallyDisaggregatedSearchAndIdentification : Bool := false
  methodologyTypeAvailable : Bool := false

/-- Art. 8(1)-(2): an unknown data status leaves the publication duty unresolved. -/
def DiffuseDataPublication.safeguardsMet (record : DiffuseDataPublication)
    (status : DiffuseDataStatus) : Option Bool :=
  match status with
  | .unknown => none
  | .availableButNotReported | .noDataAfterCommissionDetermination => some true
  | .availableAndReported =>
    some (record.includedInPortal && record.agencyAssisted &&
      record.geographicallyDisaggregatedSearchAndIdentification && record.methodologyTypeAvailable)

/-- Art. 8(3): the delegated reporting route requires a Commission finding of
    no data, the Art. 16 procedure and internationally approved methods where
    appropriate. The power is discretionary and does not create a reporting
    duty by itself. -/
def diffuseReportingDelegationPermitted (status : DiffuseDataStatus)
    (article16ProcedureFollowed internationalMethodAppropriate internationalMethodUsed : Bool) :
    Bool :=
  status == .noDataAfterCommissionDetermination && article16ProcedureFollowed &&
    (!internationalMethodAppropriate || internationalMethodUsed)

/-- Art. 9(1)-(2): operator assurance and the authority's quality assessment
    are distinct. These facts concern an installation reporting under Art. 6. -/
structure ReportingQuality where
  operatorEnsuredHighQuality : Bool := false
  accuracyAssessed : Bool := false
  completenessAssessed : Bool := false
  consistencyAssessed : Bool := false
  credibilityAssessed : Bool := false
  qualitativeDeficiencyFound : Bool := false
  authorityRequestedCorrection : Bool := false
  correctedDataProvidedWithoutDelay : Bool := false

/-- Art. 9(2): a request following a deficiency requires correction without delay.
    The contextual finding of delay is supplied as an input. -/
def ReportingQuality.correctionDutyMet (record : ReportingQuality) : Bool :=
  !(record.qualitativeDeficiencyFound && record.authorityRequestedCorrection) ||
    record.correctedDataProvidedWithoutDelay

/-- Art. 9(1)-(2): check the operator's and authority's respective quality duties. -/
def ReportingQuality.safeguardsMet (record : ReportingQuality) : Bool :=
  record.operatorEnsuredHighQuality && record.accuracyAssessed &&
    record.completenessAssessed && record.consistencyAssessed &&
    record.credibilityAssessed && record.correctionDutyMet

/-- Art. 10(1), Regulation (EEC, Euratom) No 1182/71, Art. 3: check timely,
    free online access to the data included in the Portal. The clock starts
    at submission of the relevant Member State reporting, independently of
    the later incorporation check in Art. 7(2). -/
def portalPublicAccessMet (holidays : List Date) (submittedOn publishedOn : Date)
    (portalDataPublicOnline freeOfCharge agencyAssisted : Bool) : Bool :=
  decide (submittedOn.Valid ∧ publishedOn.Valid ∧ submittedOn ≤ publishedOn ∧
    publishedOn ≤ Reg1182_71.periodEndDate holidays submittedOn (.months 1)) &&
    portalDataPublicOnline && freeOfCharge && agencyAssisted

/-- Art. 10(2): where access is difficult, both the Commission and the
    Member State must facilitate electronic access in public locations. -/
def publicLocationAccessMet (portalEasilyAccessible commissionFacilitated memberStateFacilitated :
    Bool) : Bool :=
  portalEasilyAccessible || (commissionFacilitated && memberStateFacilitated)

/-- Art. 10(3): national access covers reported Art. 6 data and any available
    Art. 8(1) data, subject to lawful confidentiality. It is continuous, free
    of charge and does not require registration. -/
def memberStatePublicAccessMet (article6DataAvailable diffuseDataAvailableWhenRequired
    continuous freeOfCharge registrationRequired : Bool) : Bool :=
  article6DataAvailable && diffuseDataAvailableWhenRequired && continuous &&
    freeOfCharge && !registrationRequired

/-- Art. 10(3): compulsory registration is incompatible with public access. -/
theorem mandatoryRegistrationPrecludesMemberStatePublicAccess
    (article6DataAvailable diffuseDataAvailableWhenRequired continuous freeOfCharge : Bool) :
    memberStatePublicAccessMet article6DataAvailable diffuseDataAvailableWhenRequired
      continuous freeOfCharge true = false := by
  simp [memberStatePublicAccessMet]

/-- Art. 11 and Directive 2003/4/EC, Art. 4(2): one withheld data item and
    its confidentiality evidence. Installation and item identifiers are
    local to one Member State's report for the reporting year. -/
structure WithheldPortalDatum where
  installationId : Nat
  datumId : Nat
  onEmissions : Bool
  claim : EnvironmentalInformation.Claim

/-- Art. 11: the report identifies the withheld datum and provides reasons
    separately for the installation concerned. -/
structure PortalWithholdingNotice where
  installationId : Nat
  datumId : Nat
  reasonsProvided : Bool

/-- Art. 11 refers to Art. 4(2) of Directive 2003/4/EC. Grounds for refusal
    under Art. 4(1) are outside that cross-reference. -/
private def isArticle4_2Ground : EnvironmentalInformation.Ground → Bool
  | .g1a_notHeld | .g1b_manifestlyUnreasonable | .g1c_tooGeneral
  | .g1d_unfinished | .g1e_internalCommunications => false
  | _ => true

/-- Art. 11: check each withheld datum for a lawful confidentiality basis and
    a matching, reasoned notice in the Member State's Art. 7(1) report.
    The environmental information model supplies the emissions safeguard
    and public-interest weighing under Directive 2003/4/EC, Art. 4(2). -/
def portalConfidentialityMet (ms : EnvironmentalInformation.Transposition)
    (withheld : List WithheldPortalDatum) (notices : List PortalWithholdingNotice) : Bool :=
  withheld.all fun item =>
    isArticle4_2Ground item.claim.ground &&
    EnvironmentalInformation.claimSucceeds ms item.onEmissions item.claim &&
    notices.any fun notice => notice.installationId == item.installationId &&
      notice.datumId == item.datumId && notice.reasonsProvided

/-- Art. 12(1)-(3): participation in further development of the Portal,
    including in capacity-building and amendments. Reasonableness of the
    time allowed and due regard to submissions are contextual inputs. -/
structure PortalParticipation where
  earlyAndEffectiveOpportunities : Bool := false
  capacityBuildingAndAmendmentsCovered : Bool := false
  commentsInformationAnalysesAndOpinionsAccepted : Bool := false
  reasonableTimeAllowed : Bool := false
  allOfficialUnionLanguagesAccepted : Bool := false
  commissionTookDueAccount : Bool := false
  publicInformedOfOutcome : Bool := false

/-- Art. 12(1)-(3): participation requires the opportunity to contribute,
    due consideration and public information about the outcome. -/
def PortalParticipation.safeguardsMet (record : PortalParticipation) : Bool :=
  record.earlyAndEffectiveOpportunities && record.capacityBuildingAndAmendmentsCovered &&
    record.commentsInformationAnalysesAndOpinionsAccepted && record.reasonableTimeAllowed &&
    record.allOfficialUnionLanguagesAccepted && record.commissionTookDueAccount &&
    record.publicInformedOfOutcome

end EuLaw.Environment.IndustrialEmissionsPortal
