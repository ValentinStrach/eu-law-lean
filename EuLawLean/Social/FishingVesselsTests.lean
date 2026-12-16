import EuLawLean.Social.FishingVessels

/-!
# Tests for Directive 93/103/EC: fishing vessels

Concrete cases: the 15- and 18-metre thresholds, the muster-list triggers, the seven-year
deadline and the transposition deadline.
-/

namespace EuLaw.Social.FishingVessels

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2: the length thresholds.
#guard isNewVessel 15 == true
#guard isNewVessel 14 == false
#guard isExistingVessel 18 == true
#guard isExistingVessel 17 == false

-- Annex I: the muster list.
#guard musterRequired 46 1 == true
#guard musterRequired 45 4 == false
#guard musterRequired 10 5 == true
#guard musterRequired 45 5 == true

-- Arts. 5 and 13: the deadlines.
#guard existingVesselsDeadline == ⟨2002, 11, 23⟩
#guard compliantBy ⟨2002, 11, 23⟩ == true
#guard compliantBy ⟨2002, 11, 24⟩ == false
#guard transposedBy ⟨1995, 11, 23⟩ == true
#guard transposedBy ⟨1995, 11, 24⟩ == false

end EuLaw.Social.FishingVessels
