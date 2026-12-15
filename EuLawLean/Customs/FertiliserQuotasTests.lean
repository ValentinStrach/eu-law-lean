import EuLawLean.Customs.FertiliserQuotas

/-!
# Tests for Council Regulation (EU) 2026/1181: suspension of CCT duties and tariff quotas
for fertilisers

Concrete cases: the Art. 1 exclusions, the Annex volumes and the dates of Art. 4.
-/

namespace EuLaw.Customs.FertiliserQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1: the suspension and the origin exclusions.
#guard suspensionApplies ⟨true, false, false, false⟩ == true
#guard suspensionApplies ⟨false, false, false, false⟩ == false
#guard suspensionApplies ⟨true, true, true, false⟩ == false
#guard suspensionApplies ⟨true, true, true, true⟩ == false
#guard suspensionApplies ⟨true, true, false, true⟩ == false
#guard suspensionApplies ⟨true, true, false, false⟩ == true

-- Annex: the quotas.
#guard quotaOf "09.0172" == some (300000, ["28141000", "28142000"], true)
#guard quotaOf "09.0174" == some (413000, ["31022100"], false)
#guard quotaOf "09.0176" == some (583000, ["31028000"], false)
#guard quotaOf "09.0179" == some (83000, ["31054000"], false)
#guard quotaOf "09.0180" == none
#guard (quotas.map (·.2.1)).sum == 2743000

-- Art. 4: entry into force and application.
#guard entryDate == ⟨2026, 5, 30⟩
#guard appliesUntil == ⟨2027, 5, 31⟩
#guard inApplicationPeriod ⟨2026, 5, 30⟩ == true
#guard inApplicationPeriod ⟨2027, 5, 31⟩ == true
#guard inApplicationPeriod ⟨2026, 5, 29⟩ == false
#guard inApplicationPeriod ⟨2027, 6, 1⟩ == false

end EuLaw.Customs.FertiliserQuotas
