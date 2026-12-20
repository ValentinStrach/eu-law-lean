import EuLawLean.Social.FlagStateResponsibilities

/-! Concrete cases for Directive 2013/54/EU. -/

open EuLaw.Social.FlagStateResponsibilities
open EuLaw.Time

-- Art. 2: relevant parts.
#guard relevantPart true true == true
#guard relevantPart true false == false

-- Art. 3: the 200 gross tonnage boundary and access to the Agreement.
#guard mayAdapt 199 false == true
#guard mayAdapt 200 false == false
#guard mayAdapt 199 true == false
#guard accessProvided false true == true

-- Art. 4: detention and minimum organisation powers.
#guard mayDetain true false == true
#guard mayDetain true true == false
#guard orgPowers true false == false

-- Art. 5: complaints.
#guard mustInvestigate true false == true
#guard mustInvestigate false false == false
#guard mayInformShipowner true == false

-- Arts. 6 to 8: dates.
#guard transpositionDeadline == ⟨2015, 3, 31⟩
#guard inForceOn == ⟨2013, 12, 30⟩
#guard (entryOn ⟨2013, 12, 10⟩).toDays == (⟨2013, 12, 30⟩ : Date).toDays
