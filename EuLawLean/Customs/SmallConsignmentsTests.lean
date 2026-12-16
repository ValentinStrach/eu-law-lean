import EuLawLean.Customs.SmallConsignments

/-!
# Tests: Regulation (EEC) No 3539/73 on the flat rate charge

Concrete cases for the 10 % flat rate, the single charge for all charges (Art. 1(2)), the
request for the normal charges (Art. 1(3)), the commercial exclusion (CCT Part II B(2)) and
entry into force (Art. 2).
-/

namespace EuLaw.Customs.SmallConsignments

open EuLaw.Time

/-- A non-commercial consignment worth EUR 123.45, liable to a CAP charge of EUR 50 and a
    1059/69 charge of EUR 25 under the normal regime. -/
def sample : Consignment :=
  { valueCents := 12345, charges := [(.cap, 5000), (.processedGoods, 2500)] }

/-! ## The 10 % rate -/

#guard flatChargeCents 999 == 99
#guard flatChargeCents 1000 == 100
#guard flatChargeCents 9 == 0
#guard flatChargeCents 10 == 1

/-! ## Art. 1(1) and 1(2): one flat charge in place of all the charges -/

#guard flatApplies sample == true
#guard normalTotal sample == 7500
#guard payableCents sample == 1234
#guard payableCents { sample with charges := sample.charges ++ sample.charges } == 1234
#guard payableCents { sample with charges := [(.cap, 999999)] } == 1234

/-! ## CCT Part II B(2): non-commercial importations only -/

#guard flatApplies { sample with commercial := true } == false
#guard payableCents { sample with commercial := true } == 7500

/-! ## Art. 1(3): the addressee's request -/

#guard flatApplies { sample with requestedNormal := true } == false
#guard payableCents { sample with requestedNormal := true } == 7500
#guard flatApplies { sample with requestedNormal := true, imposed := true } == true
#guard payableCents { sample with requestedNormal := true, imposed := true } == 1234

/-! ## Art. 2: entry into force -/

#guard inForce.toDays == (⟨1973, 12, 30⟩ : Date).toDays
#guard inForce.toDays == published.toDays + 1

end EuLaw.Customs.SmallConsignments
