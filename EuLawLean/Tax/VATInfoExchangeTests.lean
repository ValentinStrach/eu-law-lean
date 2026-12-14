import EuLawLean.Tax.VATInfoExchange

/-! Tests for Implementing Regulation (EU) No 79/2012 on VAT information exchange. -/

namespace EuLaw.Tax.VATInfoExchange

open EuLaw.Time

-- Arts. 2 and 3: categories.
#guard categories.length == 2
#guard subcategoriesFor .nonEstablishedTraders "s" == true
#guard subcategoriesFor .newMeansOfTransport "s" == false

-- Art. 4: abstention.
#guard notifiedBy ⟨2012, 5, 20⟩ == true
#guard notifiedBy ⟨2012, 5, 21⟩ == false

-- Art. 6: transmission.
#guard transmissionValid true false == true
#guard transmissionValid false true == true
#guard transmissionValid false false == false

-- Art. 7: rates date.
#guard ratesDate == ⟨2021, 7, 1⟩

-- Art. 8: NACE level.
#guard naceLevel == 4

end EuLaw.Tax.VATInfoExchange
