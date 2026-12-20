import EuLawLean.Institutions.PensionContribution2014

/-! Concrete cases for Regulation 1201/2014. -/

open EuLaw.Institutions.PensionContribution2014
open EuLaw.Time

-- Art. 1: the three rates and their dates.
#guard rateChanges.length == 3
#guard ratesBp == [1100, 1000, 1090]
#guard 1090 ∈ ratesBp
#guard 1091 ∉ ratesBp
#guard rateChanges[0]?.map (fun r => r.startsOn) == some ⟨2011, 7, 1⟩

-- Art. 2: entry into force and retroactivity.
#guard inForceOn == ⟨2014, 11, 9⟩
#guard (⟨2011, 7, 1⟩ : Date).toDays < publishedOn.toDays
#guard (⟨2013, 7, 1⟩ : Date).toDays < publishedOn.toDays
