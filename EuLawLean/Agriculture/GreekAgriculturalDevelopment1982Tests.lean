import EuLawLean.Agriculture.GreekAgriculturalDevelopment1982

/-!
# Regulation (EEC) No 1975/82: tests

Worked cases for `GreekAgriculturalDevelopment1982.lean`.
-/

namespace EuLaw.Agriculture.GreekAgriculturalDevelopment1982Tests

open EuLaw.Time EuLaw.Agriculture.GreekAgriculturalDevelopment1982

#guard regions.length == 22
#guard "Euritania" ∈ regions
#guard "Attica" ∉ regions
#guard measures.length == 6
#guard titles.length == 6
#guard irrigationAccepted 400
#guard !irrigationAccepted 401
#guard infrastructureParticulars.length == 3
#guard livestockParticulars.length == 5
#guard trainingParticulars.length == 5
#guard !dairyBullEligible
#guard endDate == (⟨1989, 12, 31⟩ : Date)
#guard estimatedCost == 198600000
#guard ownerShare 10000 == 1500
#guard ownerShare 10000 <= 10000
#guard !authorityMayTakeOver true false
#guard authorityMayTakeOver true true
#guard investmentCapPercent < reimbursementPercent
#guard electricityMax < roadsMax && roadsMax < drinkingWaterMax
#guard areaRates.length == 7
#guard areaRates.all (fun a => decide (a.expenditureCap < a.rate * a.area))
#guard effectiveMax 5000 35000 115000000 == 115000000
#guard 30 * 173333 <= 5200000
#guard inTime 1988 ⟨1989, 6, 30⟩
#guard !inTime 1988 ⟨1989, 7, 1⟩
#guard publication == (⟨1982, 7, 22⟩ : Date)
#guard entryOn publication == (⟨1982, 7, 26⟩ : Date)
#guard (⟨1982, 7, 25⟩ : Date).toDays == publication.toDays + 3
#guard entryOn publication < endDate

end EuLaw.Agriculture.GreekAgriculturalDevelopment1982Tests
