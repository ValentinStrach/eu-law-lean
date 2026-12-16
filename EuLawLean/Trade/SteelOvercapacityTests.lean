import EuLawLean.Trade.SteelOvercapacity

/-!
# Tests: Regulation (EU) 2026/1384 on global overcapacity and the Union steel market

Concrete cases for the quotas and duty (Art. 2), the carry-over threshold (Art. 3), the quota
total bounds (Art. 8) and the application dates (Art. 14).
-/

namespace EuLaw.Trade.SteelOvercapacity

open EuLaw.Time

/-! ## Art. 2: quota and origin -/

#guard withinQuota true == false
#guard withinQuota false == true
#guard dutyApplies .fta == true
#guard dutyApplies .autonomousPreference == true
#guard dutyApplies .norwayIcelandLiechtenstein == false
#guard dutyApplies .bilateralSafeguard == false

/-! ## Arts. 3, 4 and 8: thresholds and bounds -/

#guard aboveAverageThreshold 8000 == false
#guard aboveAverageThreshold 8001 == true
#guard evidenceRequired true == true
#guard quotaTotalOk 14400000 == true
#guard quotaTotalOk 14399999 == false
#guard quotaTotalOk 22200000 == true
#guard quotaTotalOk 22200001 == false

/-! ## Art. 14: dates -/

#guard inForce.toDays == (⟨2026, 6, 25⟩ : Date).toDays
#guard inForce.toDays < appliesFrom.toDays
#guard appliesFrom.toDays < meltPourEvidenceFrom.toDays

end EuLaw.Trade.SteelOvercapacity
