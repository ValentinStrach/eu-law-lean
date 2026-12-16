import EuLawLean.Fisheries.Baltic2026

/-!
# Tests: Regulation (EU) 2025/2454 on Baltic Sea fishing opportunities for 2026

Concrete cases for the cod exemptions (Art. 7), the coastal and offshore limits (Arts. 8 and
9), the recreational rules (Arts. 10 and 11), the sea trout by-catch (Art. 12) and the
derogation dates (Art. 15).
-/

namespace EuLaw.Fisheries.Baltic2026

open EuLaw.Time

/-! ## Art. 7: cod exemptions -/

#guard smallVesselShallow 11 19 == true
#guard smallVesselShallow 12 19 == false
#guard smallVesselShallow 11 20 == false
#guard codExempt false true true true == true
#guard codExempt false false true true == false

/-! ## Arts. 8 and 9: herring and sprat -/

#guard fourMiles 4 == true
#guard fourMiles 5 == false
#guard beyond12 12 == false
#guard beyond12 13 == true

/-! ## Arts. 10 to 12: recreational fisheries and sea trout -/

#guard byCatchRetained 28 == true
#guard byCatchRetained 26 == false
#guard northOf59_5 595 == true
#guard northOf59_5 594 == false
#guard byCatchOk 300 == true
#guard byCatchOk 301 == false

/-! ## Art. 15: derogation dates -/

#guard derogation2Start.toDays < derogation1Start.toDays
#guard derogation1Start.toDays < appliesFrom.toDays

end EuLaw.Fisheries.Baltic2026
