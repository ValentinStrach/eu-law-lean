import EuLawLean.Agriculture.EquidaeCompetitions

namespace EuLaw.Agriculture.EquidaeCompetitionsTests

open EuLaw.Agriculture.EquidaeCompetitions

/-! Concrete cases for Council Directive 90/428/EEC. -/

/-! ### Art. 2: the six kinds of competition -/

#guard competitionKinds.length == 6
#guard competitionKinds.eraseDups.length == 6
#guard competitionKinds.contains .eventing == true

/-! ### Art. 3 and Art. 4(1): the objective rule ignores the Member State -/

#guard objectiveRule ⟨"BE", "BE", 10, 5⟩ == objectiveRule ⟨"FR", "DE", 10, 5⟩
#guard (objectiveRule ⟨"BE", "BE", 10, 5⟩).minRequirement == 10
#guard (objectiveRule ⟨"BE", "BE", 10, 5⟩).judgingScore == 15
#guard (objectiveRule ⟨"BE", "BE", 10, 5⟩).prizeMoney == 500

-- A quality difference is still read, so the rule is not constant.
#guard objectiveRule ⟨"BE", "BE", 12, 5⟩ != objectiveRule ⟨"BE", "BE", 10, 5⟩

-- The host-biased rule discriminates by registration alone.
#guard hostBiasedScore "BE" ⟨"BE", "BE", 10, 5⟩ != hostBiasedScore "BE" ⟨"FR", "FR", 10, 5⟩
#guard hostBiasedScore "BE" ⟨"BE", "BE", 10, 5⟩ == 11
#guard hostBiasedScore "BE" ⟨"FR", "FR", 10, 5⟩ == 10

/-! ### Art. 4(2): exemptions and the 20 % reserve -/

#guard mayReservePrizes .open == false
#guard mayReservePrizes .studBook == true
#guard mayReservePrizes .regional == true
#guard mayReservePrizes .historic == true
#guard ReserveUse.lawful ⟨.studBook, true⟩ == true
#guard ReserveUse.lawful ⟨.studBook, false⟩ == false
#guard ReserveUse.lawful ⟨.open, true⟩ == false

#guard withinReserveCap 0 == true
#guard withinReserveCap 2000 == true
#guard withinReserveCap 2001 == false

-- 20 % of 1 000,00 EUR is 200,00 EUR; 15 % is 150,00 EUR.
#guard breedingReserve 100000 2000 == 20000
#guard breedingReserve 100000 1500 == 15000

/-! ### Art. 5: refusal and expert opinion -/

#guard mayRequestExpertOpinion ⟨true⟩ == true
#guard mayRequestExpertOpinion ⟨false⟩ == false

/-! ### Art. 7: transposition deadline -/

-- 26 June 1990 to 1 July 1991 is 370 days.
#guard (transpositionDeadline.toDays - adoptionDate.toDays) == 370
#guard adoptionDate.toDays < transpositionDeadline.toDays

end EuLaw.Agriculture.EquidaeCompetitionsTests
