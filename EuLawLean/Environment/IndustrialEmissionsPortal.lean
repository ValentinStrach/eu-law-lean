import EuLawLean.Time.Calendar

/-!
# Regulation (EU) 2024/1244: Industrial Emissions Portal

Source: https://eur-lex.europa.eu/eli/reg/2024/1244/oj/eng (OJ L, 2 May 2024).
This module covers the application dates and the waste-transfer threshold limb.
It takes waste classification, facility membership and transfer destinations as
facts. It does not decide the other triggers or the completeness of a report.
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

end EuLaw.Environment.IndustrialEmissionsPortal
