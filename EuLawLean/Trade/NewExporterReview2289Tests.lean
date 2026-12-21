import EuLawLean.Trade.NewExporterReview2289

/-!
# Tests for the new exporter review of Regulation 2289/2002

Concrete cases for Council Regulation (EC) No 2289/2002, checked with `#guard`.
-/

namespace EuLaw.Trade.NewExporterReview2289

open EuLaw.Time

-- Art. 4: entry into force on 22 December 2002, the day after the OJ of 21 December 2002.
#guard entryDate == ⟨2002, 12, 22⟩

-- Art. 1: 2,5 % nickel is in scope, the 28 to 31 % nickel with 20 to 22 % chromium window is
-- excluded, and 22,01 % chromium is outside it.
#guard inScope 1 250 2000 == true
#guard inScope 2 2800 2000 == false
#guard inScope 2 2800 2201 == true
#guard inScope 0 500 0 == false

-- Arts. 2 and 3: with the duty re-imposed, no registration.
#guard dutyApplies .dutyReimposed == true
#guard registered .dutyReimposed == false
#guard registered .underReview == true

-- Art. 2: the duty applies 150 days before publication.
#guard published.toDays - dutyAppliesFrom.toDays == 150

end EuLaw.Trade.NewExporterReview2289
