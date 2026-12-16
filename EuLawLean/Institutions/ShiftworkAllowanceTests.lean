import EuLawLean.Institutions.ShiftworkAllowance

/-!
# Tests for Regulation (EEC, Euratom, ECSC) No 300/76: shiftwork allowances

Concrete cases: the four rates, the proration, the retention, the arduous cap and the
dates.
-/

namespace EuLaw.Institutions.ShiftworkAllowance

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1(1): the rates.
#guard monthlyAllowancesCents.length == 4
#guard weightedAllowance 42064 10000 == 42064
#guard weightedAllowance 42064 5000 == 21032

-- Art. 1(2): the proration.
#guard proratedAllowance 42064 30 == 42064
#guard proratedAllowance 42064 15 == 21032
#guard proratedAllowance 42064 0 == 0

-- Art. 1(3): the retention.
#guard allowanceRetained 30 == true
#guard allowanceRetained 31 == false
#guard allowanceRetained 0 == true

-- Art. 2: the arduous cap.
#guard arduousCap == 600

-- Art. 3: the staff categories.
#guard staffCategories.length == 4

-- Art. 5: the dates.
#guard entryRule ⟨1976, 2, 10⟩ == ⟨1976, 2, 11⟩
#guard appliesOn ⟨1976, 2, 1⟩ == true
#guard appliesOn ⟨1976, 1, 31⟩ == false

end EuLaw.Institutions.ShiftworkAllowance
