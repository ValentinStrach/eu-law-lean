import EuLawLean.Customs.GreekTariffSubdivisions

/-! Tests for Regulation (EEC) No 42/81 on the Greek tariff subdivisions. -/

namespace EuLaw.Customs.GreekTariffSubdivisions

open EuLaw.Time

#guard maySubdivide true true true == true
#guard maySubdivide true true false == false
#guard maySubdivide true false true == false
#guard withinNomenclature true == true
#guard purposes.length == 2
#guard entryDate == ⟨1981, 1, 1⟩
#guard inForce ⟨1981, 1, 1⟩ == true
#guard inForce ⟨1980, 12, 31⟩ == false

end EuLaw.Customs.GreekTariffSubdivisions
