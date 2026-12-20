import EuLawLean.Trade.QuotaAdministration2008

/-!
# Tests for the administration of quantitative quotas

Concrete cases for Council Regulation (EC) No 717/2008, checked with `#guard`.
-/

namespace EuLaw.Trade.QuotaAdministration2008

open EuLaw.Time

-- Art. 27: entry into force on 15 August 2008, twenty days after the OJ of 26 July 2008.
#guard entryDate == ⟨2008, 8, 15⟩

-- Art. 1: Annex I products are excluded.
#guard covered true false == false

-- Art. 2(2): three administration methods.
#guard methods.length == 3

-- Art. 6(2): actual trade makes an operator traditional.
#guard isTraditional ⟨false⟩ == false
#guard isTraditional ⟨true⟩ == true

-- Art. 9(a): within the reserved amount the reference is granted in full.
#guard traditionalGrant 100 50 10 100 == 10

-- Art. 9(b): beyond it, pro rata by reference share, here 10 * 100 / 200.
#guard traditionalGrant 100 150 10 200 == 5

-- Art. 13(4): proportional grant, here 150 * 100 / 200.
#guard proportionalGrant 100 150 200 == 75

-- Art. 18: a licence is not transferable.
#guard usableBy .alice .bob == false

-- Art. 19(2): no forfeiture in force majeure.
#guard securityForfeit true false true == false

-- Art. 20: the 20-day notification deadline, here 15 August 2008.
#guard unusedNotificationDeadline ⟨2008, 7, 26⟩ == ⟨2008, 8, 15⟩

end EuLaw.Trade.QuotaAdministration2008
