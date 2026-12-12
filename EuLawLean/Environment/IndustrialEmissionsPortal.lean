import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2024/1244: Industrial Emissions Portal

Source: https://eur-lex.europa.eu/eli/reg/2024/1244/oj/eng (OJ L, 2 May 2024).
This module covers the application dates, the waste-transfer threshold limb
and below-threshold declarations. It uses Commission Implementing Decision
(EU) 2026/2267 (https://eur-lex.europa.eu/eli/dec_impl/2026/2267/oj/eng)
for the declaration equivalence and Member State reporting frequency.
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
  | annually | firstObservation
  deriving DecidableEq, Repr

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Arts. 4(1), 4(3)
    and 6(1)-(2): determine whether the Member State must report this item's
    status. Supply the first applicable reporting year for the installation
    and whether non-exceedance for the item was previously observed from
    that year onward. An unknown comparison cannot confirm either outcome.
    This checks the status report independently of administrative information. -/
def memberStateStatusReportRequired (status : ThresholdStatus) (reportingYear firstYear : Nat)
    (frequency : BelowThresholdFrequency) (previousNonExceedanceObserved : Bool) : Option Bool :=
  if reportingYear < firstYear then some false
  else
    match status with
    | .unknown => none
    | .above => some false
    | .below | .equal =>
      some (reportingYear == firstYear || frequency == .annually || !previousNonExceedanceObserved)

/-- Art. 6(2), Implementing Decision (EU) 2026/2267, Art. 6(1)-(2):
    a non-exceedance in the first reporting year needs a report under either frequency. -/
theorem firstYearEqualThresholdStatusRequired (firstYear : Nat)
    (frequency : BelowThresholdFrequency) (previousNonExceedanceObserved : Bool) :
    memberStateStatusReportRequired .equal firstYear firstYear frequency
      previousNonExceedanceObserved = some true := by
  simp [memberStateStatusReportRequired]

end EuLaw.Environment.IndustrialEmissionsPortal
