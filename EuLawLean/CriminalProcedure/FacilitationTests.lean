import EuLawLean.CriminalProcedure.Facilitation

/-!
# Directive 2002/90/EC: tests

Worked cases for `Facilitation.lean`. The cases are invented and typical of the situations the
Directive addresses (a smuggler driving migrants across a border for money, a volunteer rescuing
people at sea, a landlord renting to irregularly staying persons, a parent travelling with
children), plus the facts of the judgments read.
-/

namespace EuLaw.CriminalProcedure.FacilitationTests

open EuLaw.Time EuLaw.CriminalProcedure.Facilitation
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates and addressees (Arts. 4 to 7) -/

-- Art. 6: in force on the day of publication, 5 December 2002.
#guard entryIntoForce == ⟨2002, 12, 5⟩
-- Art. 4(1): measures in force on 4 December 2004 are in time, on 5 December 2004 too late.
#guard transposedInTime ⟨2004, 12, 4⟩
#guard !transposedInTime ⟨2004, 12, 5⟩
-- C-48/06: Luxembourg had not transposed within the period.
def luxembourg2006 : Transposition := ⟨none, false, false⟩
#guard !luxembourg2006.compliant
def onTime : Transposition := ⟨some ⟨2004, 6, 1⟩, true, true⟩
#guard onTime.compliant
def noTable : Transposition := ⟨some ⟨2004, 6, 1⟩, true, false⟩
#guard !noTable.compliant
-- Art. 5: Schengen Convention Art. 27(1) until 4 December 2004, or until early implementation.
#guard schengenArt27Applies none ⟨2004, 12, 4⟩
#guard !schengenArt27Applies none ⟨2004, 12, 5⟩
#guard !schengenArt27Applies (some ⟨2003, 3, 1⟩) ⟨2003, 3, 1⟩
#guard schengenArt27Applies (some ⟨2003, 3, 1⟩) ⟨2003, 2, 28⟩
-- Late implementation does not keep Art. 27(1) alive after 5 December 2004.
#guard !schengenArt27Applies (some ⟨2006, 1, 1⟩) ⟨2005, 1, 1⟩
-- Recitals 7 and 8: Ireland bound, Denmark not.
#guard bound .ireland
#guard !bound .denmark
#guard bound .otherMemberState

/-! ## Art. 1(1)(a): entry and transit -/

-- A driver smuggles third-country nationals across a land border for payment.
def smuggler : Facts := ⟨.entryOrTransit, true, true, true, true, true, false, false⟩
#guard art1_1a smuggler
#guard infringement smuggler == some .entryOrTransit
#guard sanctionRequired ⟨true⟩ smuggler
-- The same without payment is still an infringement of 1(a).
def unpaidDriver : Facts := { smuggler with financialGain := false }
#guard art1_1a unpaidDriver
#guard sanctionRequired ⟨false⟩ unpaidDriver
-- A driver who did not know the passengers were hidden in the truck: no intention.
def unknowingDriver : Facts := { smuggler with intentional := false }
#guard infringement unknowingDriver == none
-- Assisting a Union citizen is outside the Directive.
def unionCitizen : Facts := { smuggler with assistedIsNonNational := false }
#guard infringement unionCitizen == none
-- C-83/12 Vo: a fraudulently obtained, unannulled visa; national law may treat the entry as in
-- breach, and then the facts constitute an infringement.
def voCase : Facts := ⟨.entryOrTransit, true, true, true, true, true, false, false⟩
#guard art1_1a voCase

/-! ## Art. 1(2): humanitarian exception -/

-- A volunteer brings rescued persons ashore without permission, with a humanitarian aim.
def rescuer : Facts := ⟨.entryOrTransit, true, true, true, true, false, true, false⟩
#guard humanitarianExceptionAvailable rescuer
#guard !sanctionRequired ⟨true⟩ rescuer
-- A Member State that does not use the option must sanction it.
#guard sanctionRequired ⟨false⟩ rescuer

/-! ## Art. 1(1)(b): residence -/

-- A landlord rents rooms at a premium to persons staying irregularly.
def landlord : Facts := ⟨.residence, true, true, true, true, true, false, false⟩
#guard art1_1b landlord
#guard infringement landlord == some .residence
#guard sanctionRequired ⟨true⟩ landlord
-- A friend who houses an irregularly staying person free of charge: no financial gain.
def friend : Facts := { landlord with financialGain := false }
#guard infringement friend == none
#guard !sanctionRequired ⟨false⟩ friend
-- A charity charging rent with a humanitarian aim: no exception for residence.
def charityRent : Facts := { landlord with humanitarianAim := true }
#guard !humanitarianExceptionAvailable charityRent
#guard sanctionRequired ⟨true⟩ charityRent

/-! ## C-460/23 Kinsa -/

-- A mother enters with false documents with her child and niece in her actual care.
def kinsa : Facts := ⟨.entryOrTransit, true, true, true, true, false, false, true⟩
#guard !art1_1a kinsa
#guard criminalisationPrecluded kinsa
#guard !sanctionRequired ⟨false⟩ kinsa

/-! ## C-218/15 Paoletti -/

-- Romanian nationals smuggled into Italy in 2004; Romania acceded on 1 January 2007.
#guard nonNationalAt (some ⟨2007, 1, 1⟩) ⟨2004, 6, 1⟩
#guard !nonNationalAt (some ⟨2007, 1, 1⟩) ⟨2007, 3, 1⟩
#guard nonNationalAt none ⟨2026, 12, 11⟩

/-! ## Art. 2: instigation, complicity, attempt -/

#guard liable ⟨false⟩ .instigator smuggler
#guard liable ⟨false⟩ .accomplice landlord
-- An attempt to bring persons across the border, stopped at the border control.
#guard liable ⟨false⟩ .attempt unpaidDriver
#guard !liable ⟨true⟩ .accomplice rescuer
#guard !liable ⟨false⟩ .accomplice friend
#guard roles.length == 4

/-! ## Art. 3 -/

def imprisonmentRegime : Sanctions := ⟨true, true, true⟩
#guard imprisonmentRegime.compliant
def tokenFine : Sanctions := ⟨true, true, false⟩
#guard !tokenFine.compliant

end EuLaw.CriminalProcedure.FacilitationTests
