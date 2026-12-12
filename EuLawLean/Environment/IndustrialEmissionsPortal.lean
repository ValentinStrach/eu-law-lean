import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2024/1244: Industrial Emissions Portal

Source: https://eur-lex.europa.eu/eli/reg/2024/1244/oj/eng (OJ L, 2 May 2024).
This module covers the application dates, the waste-transfer threshold limb,
below-threshold declarations and transmission to the Portal. It uses Commission Implementing Decision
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

end EuLaw.Environment.IndustrialEmissionsPortal
