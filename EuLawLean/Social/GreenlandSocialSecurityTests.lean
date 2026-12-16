import EuLawLean.Social.GreenlandSocialSecurity

/-!
# Tests for Regulation (EEC) No 1661/85: Greenland adaptations

Concrete cases: the amended Annexes, the stay/residence distinction and the two-tier
application.
-/

namespace EuLaw.Social.GreenlandSocialSecurity

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the Annexes.
#guard amendedAnnexes == ["1", "2", "3", "4", "10"]
#guard repealedHeading.contains "Greenland"

-- Art. 3: stay versus residence.
#guard art3Covers .stay == true
#guard art3Covers .residence == false

-- Art. 4: the two tiers.
#guard mainApplies ⟨1985, 3, 1⟩ == true
#guard art3AppliesOn ⟨1985, 6, 1⟩ ⟨1985, 3, 1⟩ == false
#guard art3AppliesOn ⟨1985, 6, 1⟩ ⟨1985, 7, 1⟩ == true

end EuLaw.Social.GreenlandSocialSecurity
