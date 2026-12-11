import EuLawLean.InternalMarket.Pyrotechnics

/-!
# Directive 2013/29/EU (pyrotechnic articles): tests

Realistic cases run through `EuLaw.InternalMarket.Pyrotechnics`: scope, categories, age limits
with national variations, national restrictions after C-137/17 and C-220/15, labels of New Year's
Eve fireworks, conformity assessment and CE marking, the Annex I figures, the periods of
Arts. 29(5) and 39(7) and the transitional provisions.
-/

namespace EuLaw.InternalMarket.PyrotechnicsTests

open EuLaw.Time EuLaw.InternalMarket.Pyrotechnics

/-! ## Dates (Arts. 47 to 49) -/

-- Art. 49: published on 28 June 2013, in force on 29 June 2013.
#guard inForce == ⟨2013, 6, 29⟩
-- Art. 47(1): applied from 1 July 2015, the day after the transposition deadline.
#guard transpositionDeadline.addDays 1 == applicationDate

/-! ## Scope (Arts. 2 and 3) -/

-- Art. 2(1): a rocket is a pyrotechnic article within the Directive.
#guard ({} : Product).inScope
-- Art. 2(2)(f): ammunition is excluded.
#guard !({ exclusion := some .ammunition } : Product).inScope
-- Art. 2(2)(a): flares for non-commercial police use are excluded.
#guard !({ exclusion := some .armedForcesPoliceFire } : Product).inScope
-- Art. 3(1): a product without an explosive substance is not a pyrotechnic article.
#guard !({ containsExplosive := false } : Product).isPyrotechnic

/-! ## Categories (Art. 6) -/

-- Art. 6(1): F1 sparklers are below F2 rockets; theatrical and firework categories are not
-- comparable.
#guard decide (Category.F1 ≤ .F2)
#guard !decide (Category.T1 ≤ .F2)
#guard decide (Category.P1 ≤ .P2) && !decide (Category.P2 ≤ .P1)
#guard Category.F3.hazard == some .medium
#guard Category.T2.hazard == none

/-! ## Age limits (Art. 7) -/

/-- Art. 7(1): no national variation. -/
def noRule : NationalAgeRule := {}
/-- Art. 7(2): a Member State raising the F2 limit to 18 on public-order grounds. -/
def raised18 : NationalAgeRule := { raisedTo := some 18, ground := .publicOrder }
/-- Art. 7(2): raised on environmental grounds (not an Art. 7(2) ground). -/
def raisedEnv : NationalAgeRule := { raisedTo := some 18, ground := .environmentalProtection }
/-- Art. 7(2), second sentence: lowered to 16 for pyrotechnic apprentices. -/
def apprentices : NationalAgeRule := { vocationalTo := some 16 }

-- Art. 7(1)(a)(i): a 12-year-old may buy F1 party poppers; an 11-year-old may not.
#guard maySupply noRule .F1 {} { age := 12 }
#guard !maySupply noRule .F1 {} { age := 11 }
-- Art. 7(1)(a)(ii): F2 from 16.
#guard maySupply noRule .F2 {} { age := 16 }
#guard !maySupply noRule .F2 {} { age := 15 }
-- Art. 7(1)(a)(iii), (b): F3, T1 and P1 from 18.
#guard !maySupply noRule .F3 {} { age := 17 }
#guard maySupply noRule .T1 {} { age := 18 }
-- Art. 7(2): raised to 18 on public-order grounds, a 17-year-old cannot buy F2.
#guard !maySupply raised18 .F2 {} { age := 17 }
-- Art. 7(2): an increase on environmental grounds is disregarded.
#guard maySupply raisedEnv .F2 {} { age := 16 }
-- Art. 7(2), second sentence: a 16-year-old apprentice may handle T1 articles.
#guard maySupply apprentices .T1 {} { age := 16, vocational := true }
#guard !maySupply apprentices .T1 {} { age := 16 }
-- Art. 7(3): F4 display shells only to persons with specialist knowledge, whatever the age.
#guard !maySupply noRule .F4 {} { age := 45 }
#guard maySupply noRule .F4 {} { age := 30, specialist := true }
-- Art. 7(4): a loose seat-belt pretensioner is not sold to the public; a garage may buy it.
#guard !maySupply noRule .P1 { forVehicle := true } { age := 40 }
#guard maySupply noRule .P1 { forVehicle := true } { age := 40, generalPublic := false }
#guard maySupply noRule .P1 { forVehicle := true, incorporated := true } { age := 40 }

/-! ## National measures (Art. 4) -/

/-- C-137/17: a Belgian-style rule restricting F3 fireworks above 1 kg on public-order
    grounds. -/
def oneKgRule : NationalMeasure :=
  { kind := .restrictPossessionUseOrSale, category := .F3, ground := .publicOrder }
/-- Art. 4(2): an environmental ban on F2 rockets. -/
def envBanF2 : NationalMeasure :=
  { kind := .restrictPossessionUseOrSale, category := .F2, ground := .environmentalProtection }
/-- Art. 4(2): a ban on F1 sparklers. -/
def banF1 : NationalMeasure :=
  { kind := .restrictPossessionUseOrSale, category := .F1, ground := .publicOrder }
/-- C-220/15: a second national review of the instructions after conformity assessment. -/
def secondReview : NationalMeasure :=
  { kind := .additionalPrePlacingProcedure, category := .F2, ground := .healthAndSafety }

-- C-137/17: the rule, if proportionate, is permitted; if it goes beyond what is necessary, not.
#guard oneKgRule.permitted
#guard !({ oneKgRule with necessary := false } : NationalMeasure).permitted
-- Art. 4(2): the environmental ban on F2 is possible; the ban on F1 is not.
#guard envBanF2.permitted
#guard !banF1.permitted
-- C-220/15: the second review breaches Art. 4(1).
#guard !secondReview.permitted
-- Art. 4(3): a prototype at a trade fair needs a sign naming the fair and its date.
#guard nonConformingAllowed .tradeFair { namesEventAndDate := true }
#guard !nonConformingAllowed .tradeFair {}
-- Art. 4(4): research use does not need the event details.
#guard nonConformingAllowed .research {}

/-! ## Economic operators (Arts. 8, 12 to 15) -/

-- Art. 8(3): an article placed on 31 October 2025 has its documents kept until
-- 31 October 2035.
#guard retentionEnd ⟨2025, 10, 31⟩ == ⟨2035, 10, 31⟩
-- Art. 14: an importer relabelling under its own brand is a manufacturer.
#guard treatedAsManufacturer .importer true false
#guard !treatedAsManufacturer .distributor false false
-- Art. 12(2): no CE marking, no placing on the market.
#guard !({ ceMarking := false } : SupplyCheck).importerMayPlace
-- Art. 13(2): a distributor who suspects non-conformity holds the batch back.
#guard !({ suspectedNonConformity := true } : SupplyCheck).distributorMayMakeAvailable

/-! ## Labelling (Arts. 10 and 11) -/

/-- Art. 10: a battery of F2 rockets sold in a State with the Union limit of 16. -/
def f2Ctx : LabelContext := { category := .F2, requiredAge := some 16 }
/-- Art. 10: its label. -/
def f2Label : Label :=
  { minAge := some 16, category := some .F2, necMg := some 45000, outdoorOnly := true }
-- Art. 10(2), (3)(b): complete.
#guard labelCompliant f2Ctx f2Label
-- Art. 10(3)(b): without "for outdoor use only" it is incomplete.
#guard missingItems f2Ctx { f2Label with outdoorOnly := false } == [.outdoorOnly]
-- Art. 10(2): without NEC it is incomplete.
#guard missingItems f2Ctx { f2Label with necMg := none } == [.netExplosiveContent]
-- Art. 10(2): in a State that raised the age to 18, the label showing 16 is incomplete.
#guard missingItems { f2Ctx with requiredAge := some 18 } f2Label == [.minimumAge]
-- Art. 10(2): a Chinese manufacturer's article needs the importer's details.
/-- Art. 10(2): the same label for an article made outside the Union, without importer. -/
def noImporter : Label := { f2Label with importer := false }
#guard missingItems { f2Ctx with manufacturerInUnion := false } noImporter == [.importer]
-- Art. 10(2), (3)(c): an F3 cake needs the year of production and the safety distance.
/-- Art. 10(3)(c): an F3 label without year and distance. -/
def f3Label : Label := { sampleF3Label with yearOfProduction := none, safetyDistanceCm := none }
#guard missingItems { category := .F3, requiredAge := some 18 } f3Label == [.yearOfProduction, .safetyDistance]
-- Art. 10(3)(d): an F4 shell needs the specialist notice.
/-- Art. 10(3)(d): an F4 label. -/
def f4Label : Label :=
  { category := some .F4, yearOfProduction := some 2026, safetyDistanceCm := some 10000,
    necMg := some 250000 }
#guard missingItems { category := .F4 } f4Label == [.specialistNotice]
#guard labelCompliant { category := .F4 } { f4Label with specialistNotice := true }
-- Art. 10(5): a tiny cracker carries the information on its smallest packaging.
#guard labelCarrier false false == .smallestPackaging
-- Art. 11(2): an airbag initiator on its packaging.
#guard labelCarrier true false == .packaging
-- Art. 11(3): a professional user without a safety data sheet: not compliant.
#guard !vehicleLabelCompliant {} false true false

/-! ## Annex I -/

-- Annex I point 5.A.1(b): an F2 rocket with an 8 m distance and 115 dB is fine.
#guard ({ category := .F2, safetyDistanceCm := 800, noiseDb := 115 } : Firework).meetsAnnexI5A1
-- Annex I point 5.A.1(b)(ii): 125 dB is too loud.
#guard !({ category := .F2, safetyDistanceCm := 800, noiseDb := 125 } : Firework).meetsAnnexI5A1
-- Annex I point 5.A.1(c)(i): an F3 with 10 m distance needs justification.
#guard !({ category := .F3, safetyDistanceCm := 1000, noiseDb := 110 } : Firework).meetsAnnexI5A1
#guard ({ category := .F3, safetyDistanceCm := 1000, noiseDb := 110, smallerDistanceAppropriate := true } : Firework).meetsAnnexI5A1
-- Annex I point 5.A.1(a)(iv): an F1 throwdown with 2.5 mg silver fulminate is fine, 2.6 mg is
-- not.
/-- Annex I point 5.A.1(a): an F1 throwdown. -/
def throwdown : Firework := { category := .F1, safetyDistanceCm := 100, noiseDb := 90, silverFulminateTenthMg := 25 }
#guard throwdown.meetsAnnexI5A1
#guard !({ throwdown with silverFulminateTenthMg := 26 } : Firework).meetsAnnexI5A1
-- Annex I point 4: an F4 shell with non-extractable detonative charge unable to initiate
-- secondary explosives is fine; the same in F3 is not.
/-- Annex I point 4: a shell charge. -/
def shellCharge : Detonative := { containsOther := true, detonates := true }
#guard meetsAnnexI4 .F4 shellCharge
#guard !meetsAnnexI4 .F3 shellCharge
#guard !meetsAnnexI4 .F4 { shellCharge with initiatesSecondary := true }

/-! ## Conformity assessment and CE marking (Arts. 17 to 20) -/

-- Art. 17: Module H is open for F4 only.
#guard allowedProcedures .F4 == [.BC2, .BD, .BE, .G, .H]
#guard allowedProcedures .F2 == [.BC2, .BD, .BE, .G]
-- Art. 20(2), (3): affixed on 1 September 2026 with the notified body's number, placed on
-- 1 October 2026.
/-- Art. 20: a CE marking affixed on 1 September 2026. -/
def ce : CEMarking := { affixedOn := ⟨2026, 9, 1⟩ }
#guard ce.compliant .BC2 ⟨2026, 10, 1⟩
-- Art. 20(2): placed on the market before the marking was affixed.
#guard !ce.compliant .BC2 ⟨2026, 8, 1⟩
-- Art. 20(3): without the notified body's number.
#guard !({ ce with nbNumberFollows := false } : CEMarking).compliant .G ⟨2026, 10, 1⟩
-- Art. 20(1): on packaging only, although the article could bear it.
/-- Art. 20(1): the marking only on the packaging. -/
def ceOnPackaging : CEMarking := { ce with onArticle := false, onPackagingAndDocuments := true }
#guard !ceOnPackaging.compliant .BD ⟨2026, 10, 1⟩
-- Art. 18, Annex III: a declaration without the registration number is incomplete.
#guard !({ registrationNumber := false } : Declaration).complete
#guard ({} : Declaration).complete

/-! ## Periods (Arts. 29(5), 39(7)) -/

-- Art. 29(5): notified on Monday 2 March 2026 with accreditation: two weeks end on Monday
-- 16 March, so the body may act from 17 March.
#guard mayActFrom [] ⟨2026, 3, 2⟩ true == ⟨2026, 3, 17⟩
-- Without accreditation: two months end on 2 May 2026 (Saturday), extended to Monday 4 May.
#guard mayActFrom [] ⟨2026, 3, 2⟩ false == ⟨2026, 5, 5⟩
-- Art. 39(7): information received 15 January 2026; no objection; deemed justified on
-- 16 April 2026 but not yet on 15 April.
#guard deemedJustified [] ⟨2026, 1, 15⟩ false ⟨2026, 4, 16⟩
#guard !deemedJustified [] ⟨2026, 1, 15⟩ false ⟨2026, 4, 15⟩

/-! ## Formal non-compliance (Art. 42) -/

#guard formalResponse [] true == .none
#guard formalResponse [.ceMissing] false == .requireEnd
#guard formalResponse [.ceMissing, .noDeclaration] true == .restrictOrWithdraw

/-! ## Transitional provisions (Art. 46) -/

-- Art. 46(1): a 2007/23 rocket placed on 30 June 2015 may still be sold; one placed on
-- 1 July 2015 may not rely on the old Directive.
#guard legacyMayBeMadeAvailable true ⟨2015, 6, 30⟩
#guard !legacyMayBeMadeAvailable true ⟨2015, 7, 1⟩
-- Art. 46(2): an F2 authorisation of 2009 without expiry was valid in 2016, not in 2018.
#guard nationalAuthorisationValid .F2 {} ⟨2009, 5, 1⟩ none ⟨2016, 12, 31⟩
#guard !nationalAuthorisationValid .F2 {} ⟨2009, 5, 1⟩ none ⟨2018, 1, 1⟩
-- Art. 46(2): an F2 authorisation granted in 2011 is outside the transitional rule.
#guard !nationalAuthorisationValid .F2 {} ⟨2011, 1, 1⟩ none ⟨2012, 1, 1⟩
-- Art. 46(3): an F4 authorisation of 2012 expiring in 2015 lapses at its expiry.
#guard !nationalAuthorisationValid .F4 {} ⟨2012, 1, 1⟩ (some ⟨2015, 1, 1⟩) ⟨2016, 1, 1⟩
-- Art. 46(4): an airbag initiator authorisation of 2012 remains valid in 2026 until expiry.
#guard nationalAuthorisationValid .P1 { forVehicle := true } ⟨2012, 1, 1⟩ (some ⟨2030, 1, 1⟩) ⟨2026, 12, 11⟩

end EuLaw.InternalMarket.PyrotechnicsTests
