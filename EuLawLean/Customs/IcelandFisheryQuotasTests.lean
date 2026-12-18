import EuLawLean.Customs.IcelandFisheryQuotas

/-! Concrete cases for Regulation 499/96. -/

open EuLaw.Customs.IcelandFisheryQuotas
open EuLaw.Time

-- Art. 1: quota period, leftover and exclusion window.
#guard quotaPeriodStart.toDays < quotaPeriodEnd.toDays
#guard quotaPeriodEnd.addMonths 24 == leftoverEnd
#guard excluded2026 ⟨2026, 2, 15⟩ == true
#guard excluded2026 ⟨2026, 6, 15⟩ == true
#guard excluded2026 ⟨2026, 6, 16⟩ == false

-- Arts. 2 and 4: access and management.
#guard access 1 == true
#guard access 0 == false

-- Art. 5: forbidden measures.
#guard mayAdopt "transfer" == false
#guard mayAdopt "technical adaptation" == true

-- Arts. 6 to 8: committee and entry into force.
#guard deferMonths false == 3
#guard inForceOn == ⟨1996, 3, 24⟩
#guard appliesFrom.toDays < publishedOn.toDays
