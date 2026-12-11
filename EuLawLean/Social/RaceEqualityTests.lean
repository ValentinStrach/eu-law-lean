import EuLawLean.Social.RaceEquality

/-!
# Tests: Race Equality Directive 2000/43/EC

Realistic cases on Arts. 2 to 5, 7, 8, 9, 13 (deleted), 15, 16 and 18, and the case law
C-54/07 Feryn, C-83/14 CHEZ and C-668/15 Jyske Finans.
-/

namespace EuLaw.Social.RaceEquality.Tests

open EuLaw.Social.RaceEquality
open EuLaw.Social.EqualTreatment (Ground Test OccupationalRequirement Conduct Proceedings)

-- Feryn (C-54/07, para. 16): an employer looking for fitters states publicly that it cannot
-- employ "immigrants". Direct discrimination in recruitment, Art. 3(1)(a), with no complainant.
def feryn : RaceCase :=
  { area := .access, basis := .racialOrEthnicOrigin, conduct := .direct true true,
    identifiableVictim := false }
#guard feryn.discrimination
#guard ferynPresumption true
#guard burdenShifts (.association true false true) .civil false (ferynPresumption true)
-- the employer rebuts by showing that its actual recruitment differs; the court then finds no breach
#guard respondentLiable (.association true false true) .civil false true (ferynRebutted true) false == false
#guard sanctionsRequired true false

-- CHEZ (C-83/14): electricity meters placed at 6 to 7 metres in a Roma district.
-- If introduced for reasons of ethnic origin: direct discrimination, Art. 3(1)(h).
def chezDirect : RaceCase :=
  { area := .goodsAndServices, basis := .racialOrEthnicOrigin, conduct := .direct true true,
    claimantHasOrigin := false }
#guard chezDirect.discrimination
-- The claimant, a shopkeeper in the district whose own Roma origin was disputed, is protected
-- whatever her origin (para. 56: discrimination by association).
#guard ({ chezDirect with claimantHasOrigin := true } : RaceCase).discrimination == chezDirect.discrimination

-- Otherwise indirect: a neutral practice with a particular disadvantage for persons of Roma origin.
def chezAim : Test := ⟨true, true, true⟩
def chezIndirectProportionate : RaceCase :=
  { area := .goodsAndServices, basis := .neutral, conduct := .indirect true,
    defences := { objective := ⟨chezAim, true⟩ } }
def chezIndirectExcessive : RaceCase :=
  { area := .goodsAndServices, basis := .neutral, conduct := .indirect true,
    defences := { objective := ⟨chezAim, false⟩ } }
#guard !chezIndirectProportionate.discrimination
#guard chezIndirectExcessive.discrimination

-- Jyske Finans (C-668/15): extra identification for a loan applicant born in Bosnia and Herzegovina.
def jyskeDirect : RaceCase :=
  { area := .goodsAndServices, basis := .countryOfBirth, conduct := .direct true true }
def jyskeIndirect : RaceCase :=
  { area := .goodsAndServices, basis := .countryOfBirth, conduct := .indirect false }
#guard !jyskeDirect.discrimination
#guard !jyskeIndirect.discrimination

-- CHEZ (point 4): a criterion tied to another ground (for example language) is neutral as to
-- ethnic origin and can be indirect discrimination when it disadvantages an ethnic group.
#guard ({ area := .education, basis := .otherGround, conduct := .indirect true } : RaceCase).discrimination

-- Art. 3(2): a landlord refusing tenants of a given nationality; not covered by this Directive.
def nationalityHousing : RaceCase :=
  { area := .goodsAndServices, basis := .nationality, conduct := .direct true true }
#guard !nationalityHousing.discrimination
#guard !({ area := .socialProtection, basis := .thirdCountryStatus, conduct := .indirect true } : RaceCase).discrimination
#guard Basis.ofGround Ground.nationality == .nationality
#guard Basis.ofGround Ground.age == .otherGround
#guard !({ area := .access, basis := .ofGround Ground.sex, conduct := .direct true true } : RaceCase).discrimination

-- Art. 3(1): outside the listed areas (a private dinner invitation).
#guard !({ area := .outside, basis := .racialOrEthnicOrigin, conduct := .direct true true } : RaceCase).discrimination

-- Art. 4: an actor of a given ethnic origin for a role requiring authenticity.
def castingReq : OccupationalRequirement := ⟨true, true, true⟩
def casting : RaceCase :=
  { area := .access, basis := .racialOrEthnicOrigin, conduct := .direct true true,
    defences := { occupational := some castingReq } }
#guard !casting.discrimination
-- The same requirement cannot be relied on by a restaurant serving the public (Art. 3(1)(h)).
def restaurant : RaceCase :=
  { area := .goodsAndServices, basis := .racialOrEthnicOrigin, conduct := .direct true true,
    defences := { occupational := some castingReq } }
#guard restaurant.discrimination

-- Art. 2(2)(a): an objective justification does not excuse a direct difference.
def directJustified : RaceCase :=
  { area := .education, basis := .racialOrEthnicOrigin, conduct := .direct true true,
    defences := { objective := ⟨chezAim, true⟩ } }
#guard directJustified.discrimination

-- Art. 5: a traineeship scheme reserved to Roma applicants to compensate for disadvantages.
def traineeship : RaceCase :=
  { area := .vocationalTraining, basis := .racialOrEthnicOrigin, conduct := .direct true true,
    defences := { positiveAction := true } }
#guard !traineeship.discrimination

-- Art. 2(3) harassment and Art. 2(4) instruction.
#guard ({ area := .conditions, basis := .racialOrEthnicOrigin, conduct := .harassment true true true } : RaceCase).discrimination
#guard !({ area := .conditions, basis := .racialOrEthnicOrigin, conduct := .harassment true true false } : RaceCase).discrimination
#guard ({ area := .access, basis := .racialOrEthnicOrigin, conduct := .instruction } : RaceCase).discrimination

-- Art. 7: standing.
#guard Claimant.person.mayAct
#guard (Claimant.association true true false).mayAct
#guard !(Claimant.association true false false).mayAct
#guard !(Claimant.association false true true).mayAct
#guard procedureAvailable true true

-- Art. 8: burden of proof.
#guard burdenShifts .person .civil false true
#guard !burdenShifts .person .criminal true true
#guard !burdenShifts .person .inquisitorial false true
#guard burdenShifts .person .inquisitorial true true
#guard respondentLiable .person .administrative false true false false
#guard !respondentLiable .person .civil false false false false

-- Art. 9 and Art. 15.
#guard victimisation true true
#guard !victimisation true false
#guard (Sanctions.mk true true true).adequate
#guard !(Sanctions.mk true true false).adequate

-- Arts. 15, 16, 18 and Art. 13 with Directive 2024/1499.
#guard entryIntoForce == ⟨2000, 7, 19⟩
#guard transpositionDeadline == ⟨2003, 7, 19⟩
#guard equalityBodyRegime ⟨2020, 1, 1⟩ == .art13
#guard equalityBodyRegime ⟨2026, 12, 11⟩ == .dir2024_1499

end EuLaw.Social.RaceEquality.Tests
