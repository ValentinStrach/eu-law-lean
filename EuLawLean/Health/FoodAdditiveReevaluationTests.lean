import EuLawLean.Health.FoodAdditiveReevaluation

/-!
# Tests for the re-evaluation of approved food additives

Concrete cases for Commission Regulation (EU) No 257/2010, checked with `#guard`.
-/

namespace EuLaw.Health.FoodAdditiveReevaluation

open EuLaw.Time

-- Art. 10: entry into force on 15 April 2010, twenty days after the OJ of 26 March 2010.
#guard entryDate == ⟨2010, 4, 15⟩

-- Art. 3(1): the three class deadlines.
#guard classDeadline .colour == ⟨2015, 12, 31⟩
#guard classDeadline .other == ⟨2018, 12, 31⟩
#guard classDeadline .sweetener == ⟨2020, 12, 31⟩

-- Art. 3(2): the latest Annex II specific deadline per class.
#guard latest colourSpecific == (⟨2015, 12, 31⟩ : Date).toDays
#guard latest otherSpecific == (⟨2018, 12, 31⟩ : Date).toDays

-- Art. 2(a): 19 January 2009 is before the cut-off, 20 January 2009 is not.
#guard isApproved ⟨"E 102", ⟨2009, 1, 19⟩, true⟩ == true
#guard isApproved ⟨"E 102", ⟨2009, 1, 20⟩, true⟩ == false

-- Art. 7a(2): removal for unconfirmed safety with missing or insufficient data, not otherwise.
#guard mayRemove false false true == true
#guard mayRemove false true false == true
#guard mayRemove false true true == false
#guard mayRemove true false false == false

-- Art. 6(4): late data ignored without the Commission's agreement.
#guard lateDataConsidered true false false == false
#guard lateDataConsidered true true true == true

-- Art. 7d: electronic format before the standard formats, standard ones after.
#guard formatAccepted false .electronic == true
#guard formatAccepted false .standard == false
#guard formatAccepted true .standard == true

-- Annex I: seventeen additives already re-evaluated.
#guard annexICompleted.length == 17

-- Art. 9: the December 2010 progress report.
#guard progressReport 2010 == ⟨2010, 12, 1⟩

end EuLaw.Health.FoodAdditiveReevaluation
