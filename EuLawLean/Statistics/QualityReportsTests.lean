import EuLawLean.Statistics.QualityReports

/-! Concrete cases for Regulation 2019/2180. -/

open EuLaw.Statistics.QualityReports
open EuLaw.Time

-- Art. 2: ten definitions and the composition of the gross sample.
#guard definedTerms.length == 10
#guard grossSample 120 30 5 == 155
#guard grossSample 0 0 0 == 0

-- Art. 3: disclosure of non-compliance or misapplied concepts.
#guard mustDisclose true false == true
#guard mustDisclose false true == true
#guard mustDisclose false false == false

-- Art. 4: six assessment factors.
#guard assessmentFactors.length == 6

-- Art. 6: published 20 December 2019, in force 9 January 2020.
#guard entryDate == ⟨2020, 1, 9⟩
#guard (entryOn ⟨2019, 12, 20⟩).toDays == (⟨2020, 1, 9⟩ : Date).toDays
#guard needsTransposition "France" == false
