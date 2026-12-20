import EuLawLean.ExternalRelations.CyprusInstrument2006

namespace EuLaw.ExternalRelations.CyprusInstrument2006Tests

open EuLaw.ExternalRelations.CyprusInstrument2006
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 389/2006. -/

/-! ### Art. 1 and Art. 2 -/

#guard recognisedAuthorities == ["Government of the Republic of Cyprus"]
#guard beneficiarySample.length == 5
#guard objectives.length == 6

/-! ### Art. 3: thresholds and periods -/

#guard needsOpinion 500000000 == false
#guard needsOpinion 500000001 == true
#guard needsOpinion 499999999 == false
#guard withinAmendmentLimit 150 1000 == true
#guard withinAmendmentLimit 151 1000 == false

/-! ### Art. 5, 7 and 9 -/

#guard commitmentsMonths == 36
#guard eligibleGroups.length == 3
#guard settlementRule == .unanimity

/-! ### Art. 12: entry into force -/

-- 7 March 2006 was a Tuesday: the third day is Friday 10 March 2006.
#guard entryDay == (⟨2006, 3, 10⟩ : Date).toDays
#guard adoptionDate.toDays < entryDay

end EuLaw.ExternalRelations.CyprusInstrument2006Tests
