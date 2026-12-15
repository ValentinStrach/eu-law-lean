import EuLawLean.Customs.CctSuspension

/-!
# Tests for Regulation (EU) 2021/2278: suspension of CCT duties

Concrete cases: the Art. 1(2) exclusions and the TARIC exception, the review year of
Art. 2(2), the Annex figures and the dates of Art. 5.
-/

namespace EuLaw.Customs.CctSuspension

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

-- Art. 1: the suspension.
#guard suspensionApplies ⟨true, false, false, false, false⟩ == true
#guard suspensionApplies ⟨false, false, false, false, false⟩ == false
#guard suspensionApplies ⟨true, true, false, false, false⟩ == false
#guard suspensionApplies ⟨true, false, true, false, false⟩ == false
#guard suspensionApplies ⟨true, false, false, true, false⟩ == false
#guard suspensionApplies ⟨true, false, false, true, true⟩ == true
#guard suspensionApplies ⟨true, false, true, false, true⟩ == false
#guard exceptionalTaricCode == "8401 30 00 20"

-- Art. 2: the review year.
#guard reviewYear ⟨2027, 12, 31⟩ == (⟨2026, 1, 1⟩, ⟨2026, 12, 31⟩)
#guard reviewYear ⟨2030, 6, 30⟩ == (⟨2029, 1, 1⟩, ⟨2029, 12, 31⟩)

-- Annex: rows and rates.
#guard annexRows.length == 2125
#guard rowOf "0.3349" == some (0, ⟨2029, 12, 31⟩)
#guard rowOf "0.2829" == some (0, ⟨2026, 12, 31⟩)
#guard rowOf "0.5875" == some (780, ⟨2029, 12, 31⟩)
#guard rowOf "0.9999" == none
#guard reducedRateRows.length == 42
#guard reviewCount ⟨2029, 12, 31⟩ == 904
#guard reviewCount ⟨2026, 12, 31⟩ == 396

-- Art. 5: entry into force and application.
#guard entryDate == ⟨2021, 12, 30⟩
#guard appliesFrom == ⟨2022, 1, 1⟩

end EuLaw.Customs.CctSuspension
