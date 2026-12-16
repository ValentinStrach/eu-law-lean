import EuLawLean.Transport.CovidCertificates

/-!
# Tests for Regulation (EU) 2020/698: COVID-19 certificate measures

Concrete cases: the extension window, the six-month extension with its caps, and the
entry date.
-/

namespace EuLaw.Transport.CovidCertificates

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- The extension window.
#guard inWindow ⟨2020, 2, 29⟩ == false
#guard inWindow ⟨2020, 3, 1⟩ == true
#guard inWindow ⟨2020, 8, 31⟩ == true
#guard inWindow ⟨2020, 9, 1⟩ == false

-- The extension and the caps.
#guard extended ⟨2020, 3, 1⟩ == ⟨2020, 9, 1⟩
#guard extended ⟨2020, 5, 15⟩ == ⟨2020, 11, 15⟩
#guard extendedCapped ⟨2020, 3, 1⟩ ⟨2020, 12, 31⟩ == ⟨2020, 9, 1⟩
#guard extendedCapped ⟨2020, 8, 31⟩ ⟨2020, 12, 31⟩ == ⟨2020, 12, 31⟩
#guard extendedCapped ⟨2020, 8, 31⟩ ⟨2020, 11, 30⟩ == ⟨2020, 11, 30⟩

-- Entry into force.
#guard entryDate == ⟨2020, 5, 28⟩

end EuLaw.Transport.CovidCertificates
