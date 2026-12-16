import EuLawLean.Fisheries.MarketingStandards

/-!
# Tests for Regulation (EC) No 2406/96: marketing standards

Concrete cases: the freshness categories, the herring size arithmetic, the marketing
condition and the dates.
-/

namespace EuLaw.Fisheries.MarketingStandards

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: the freshness categories.
#guard freshnessCount false == 3
#guard freshnessCount true == 2
#guard categories true == ["Extra", "A"]
#guard extraClear false false false == true
#guard extraClear true false false == false

-- Art. 7: the herring size class.
#guard 1000 / herringSize1Grams == 4
#guard size1 250 == true
#guard size1 249 == false

-- Art. 2: the direct sale exemption.
#guard standardsApply true == false
#guard standardsApply false == true

-- Arts. 16 and 14: the dates.
#guard article6Applies ⟨2000, 1, 1⟩ == true
#guard article6Applies ⟨1999, 12, 31⟩ == false

end EuLaw.Fisheries.MarketingStandards
