import EuLawLean.Transport.VehicleRecyclability

/-!
# Tests: Directive 2005/64/EC on vehicle reusability, recyclability and recoverability

Concrete cases for the scope (Art. 2), the rates (Annex I), the rounding (Annex I), the
certificate (Art. 6) and the dates (Arts. 10 and 12).
-/

namespace EuLaw.Transport.VehicleRecyclability

open EuLaw.Time

/-! ## Arts. 2 and 3: scope and exemptions -/

#guard inScope .m1 == true
#guard inScope .n1 == true
#guard inScope .m2 == false
#guard exemptions.length == 3

/-! ## Annex I: rates and rounding -/

#guard meetsRates 850 950 == true
#guard meetsRates 849 950 == false
#guard meetsRates 850 949 == false
#guard contribution true 120 = 0
#guard roundTenth 854 == 85
#guard roundTenth 855 == 86

/-! ## Art. 6: certificate -/

#guard certificateValid 2 == true
#guard certificateValid 1 == false

/-! ## Arts. 10 and 12: dates -/

#guard firstDate.toDays < secondDate.toDays
#guard secondDate.toDays < thirdDate.toDays
#guard inForce.toDays < firstDate.toDays

end EuLaw.Transport.VehicleRecyclability
