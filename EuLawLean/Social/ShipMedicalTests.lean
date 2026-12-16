import EuLawLean.Social.ShipMedical

/-!
# Tests for Directive 92/29/EEC: medical treatment on board vessels

Concrete cases: the vessel categories and the 150-mile limit, the sick-bay and doctor
thresholds, the annual inspection and the transposition deadline.
-/

namespace EuLaw.Social.ShipMedical

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex I: categories and the 150-mile limit.
#guard categories.length == 3
#guard withinShortTrips 100 == true
#guard withinShortTrips 149 == true
#guard withinShortTrips 150 == false

-- Art. 2: the sick-bay and doctor thresholds.
#guard sickBayRequired 800 20 5 == true
#guard sickBayRequired 501 15 4 == true
#guard sickBayRequired 500 15 4 == false
#guard sickBayRequired 501 14 4 == false
#guard sickBayRequired 501 15 3 == false
#guard doctorRequired (100, 4, true) == true
#guard doctorRequired (99, 4, true) == false

-- Art. 7: the annual inspection.
#guard inspectionInTime ⟨2025, 3, 15⟩ ⟨2026, 3, 15⟩ == true
#guard inspectionInTime ⟨2025, 3, 15⟩ ⟨2026, 3, 16⟩ == false

-- Art. 9: transposition by 31 December 1994.
#guard transposedBy ⟨1994, 12, 31⟩ == true
#guard transposedBy ⟨1995, 1, 1⟩ == false

end EuLaw.Social.ShipMedical
