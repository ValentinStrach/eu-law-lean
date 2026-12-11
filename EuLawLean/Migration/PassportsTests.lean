import EuLawLean.Migration.Passports

/-!
# Regulation (EC) No 2252/2004 (biometric passports): tests

Invented but realistic applicants and documents, checked with `#guard`: dates, the
fingerprint exemptions and the transitional national limits of Art. 1(2a), temporary
impossibility under Art. 1(2b), scope under Art. 1(3) (C-446/12 Willems), the "one person, one
document" rule, the storage medium, the purpose rule of Art. 4(3) (C-291/12 Schwarz), the
birth name fields (C-101/13) and the Art. 6 deadlines. The adoption dates of the
specifications below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.Passports.Tests

open EuLaw.Time EuLaw.Migration.Passports

/-! ## Dates -/

#guard inForce == ⟨2005, 1, 18⟩
#guard reg444InForce == ⟨2009, 6, 26⟩
#guard childrenReportDeadline == ⟨2012, 6, 26⟩ && fingerprintReportDeadline == ⟨2012, 6, 26⟩
-- The transitional period includes 26 June 2013 and ends with it.
#guard inTransition ⟨2013, 6, 26⟩ && !inTransition ⟨2013, 6, 27⟩
#guard inTransition ⟨2009, 6, 26⟩ && !inTransition ⟨2026, 12, 11⟩

/-! ## Art. 1(2a): exemptions -/

-- A Member State applying a national limit of 6 from a 2005 law, and one of 4 from 2008.
def lawSix : Option NationalLimit := some ⟨6, ⟨2005, 3, 1⟩⟩
def lawFour : Option NationalLimit := some ⟨4, ⟨2008, 1, 15⟩⟩
-- A national limit of 6 adopted after 26 June 2009 does not qualify.
def lawLate : Option NationalLimit := some ⟨6, ⟨2010, 1, 1⟩⟩

#guard ageLimit none ⟨2026, 12, 11⟩ == 12
#guard ageLimit lawSix ⟨2012, 1, 10⟩ == 6 && ageLimit lawSix ⟨2013, 6, 27⟩ == 12
#guard ageLimit lawFour ⟨2011, 5, 2⟩ == 6
#guard ageLimit lawLate ⟨2011, 5, 2⟩ == 12

-- Lea, 8, applies on 10 January 2012 in the lawSix State: fingerprints required.
def lea : Applicant := ⟨8, false, false, false⟩
#guard fingerprintsRequired lawSix ⟨2012, 1, 10⟩ lea
-- The same application on 27 June 2013 (after the transition): exempt.
#guard !fingerprintsRequired lawSix ⟨2013, 6, 27⟩ lea
-- On 26 June 2013 (last transitional day): still required.
#guard fingerprintsRequired lawSix ⟨2013, 6, 26⟩ lea
-- In a State without a transitional limit: exempt on any date.
#guard !fingerprintsRequired none ⟨2012, 1, 10⟩ lea
-- A five-year-old is never required, even in the lawFour State during the transition.
#guard !fingerprintsRequired lawFour ⟨2011, 5, 2⟩ ⟨5, false, false, false⟩
-- Age from dates: born 12 December 2014, applying on 11 December 2026 (11) and 12 December (12).
#guard (Applicant.ofDates ⟨2014, 12, 12⟩ ⟨2026, 12, 11⟩).ageYears == 11
#guard !fingerprintsRequired none ⟨2026, 12, 11⟩ (Applicant.ofDates ⟨2014, 12, 12⟩ ⟨2026, 12, 11⟩)
#guard fingerprintsRequired none ⟨2026, 12, 12⟩ (Applicant.ofDates ⟨2014, 12, 12⟩ ⟨2026, 12, 12⟩)
-- Art. 1(2a)(b): an adult without hands is exempt.
#guard !fingerprintsRequired none ⟨2026, 12, 11⟩ ⟨40, true, false, false⟩

/-! ## Art. 1(2b): temporary impossibility -/

def adult : Applicant := ⟨35, false, false, false⟩
def bandagedIndex : Applicant := ⟨35, false, true, false⟩
def bothHandsInjured : Applicant := ⟨35, false, true, true⟩

#guard enrolment none ⟨2026, 12, 11⟩ adult == .designatedFingers
#guard enrolment none ⟨2026, 12, 11⟩ bandagedIndex == .otherFingers
#guard enrolment none ⟨2026, 12, 11⟩ bothHandsInjured == .temporaryPassportOption
#guard enrolment none ⟨2026, 12, 11⟩ lea == .notRequired

/-! ## Art. 1(3) and Art. 1(1): scope and individual documents -/

def tenYearPassport : Document :=
  ⟨.passport, true, false, 120, ⟨2026, 12, 11⟩, ⟨2036, 12, 10⟩, 1⟩
def nlIdentityCard : Document :=
  ⟨.identityCard, true, false, 120, ⟨2026, 12, 11⟩, ⟨2036, 12, 10⟩, 1⟩
def emergencyPassport : Document :=
  ⟨.passport, true, true, 12, ⟨2026, 12, 11⟩, ⟨2027, 12, 10⟩, 1⟩
def refugeeTravelDoc : Document :=
  ⟨.travelDocument, true, false, 60, ⟨2026, 12, 11⟩, ⟨2031, 12, 10⟩, 1⟩
def thirdCountryPassport : Document :=
  ⟨.passport, false, false, 120, ⟨2026, 12, 11⟩, ⟨2036, 12, 10⟩, 1⟩

#guard inScope tenYearPassport && inScope refugeeTravelDoc
-- C-446/12: a Netherlands identity card valid ten years and usable for travel is out of scope.
#guard !inScope nlIdentityCard
#guard !inScope emergencyPassport && !inScope thirdCountryPassport
-- A temporary passport valid 13 months is in scope.
#guard inScope { emergencyPassport with validityMonths := 13 }

-- A family passport (holder and two children) issued in 2010, and one issued in 2013.
def familyPassport2010 : Document :=
  ⟨.passport, true, false, 120, ⟨2010, 3, 1⟩, ⟨2020, 2, 28⟩, 3⟩
def familyPassport2013 : Document :=
  ⟨.passport, true, false, 120, ⟨2013, 3, 1⟩, ⟨2023, 2, 28⟩, 3⟩

#guard individualOk familyPassport2010 && !individualOk familyPassport2013
#guard individualOk tenYearPassport
#guard validForHolder familyPassport2010 ⟨2015, 8, 1⟩ && !validForHolder familyPassport2010 ⟨2020, 3, 1⟩
#guard !individualRequired { tenYearPassport with issued := ⟨2012, 6, 25⟩ }
#guard individualRequired { tenYearPassport with issued := ⟨2012, 6, 26⟩ }

/-! ## Art. 1(2) and Art. 1a: storage medium and safeguards -/

def fullChip : StorageMedium := ⟨true, 2, true, true, true⟩
def photoOnly : StorageMedium := ⟨true, 0, true, true, true⟩
def rolledPrints : StorageMedium := ⟨true, 2, false, true, true⟩

#guard mediumCompliant none ⟨2026, 12, 11⟩ adult fullChip
#guard !mediumCompliant none ⟨2026, 12, 11⟩ adult photoOnly
#guard !mediumCompliant none ⟨2026, 12, 11⟩ adult rolledPrints
#guard mediumCompliant none ⟨2026, 12, 11⟩ lea photoOnly
#guard !mediumCompliant none ⟨2026, 12, 11⟩ lea { photoOnly with facialImage := false }
#guard safeguardsOk ⟨true, true, true⟩ && !safeguardsOk ⟨true, true, false⟩

/-! ## Art. 4 -/

#guard requestAvailable false .verify && !requestAvailable false .erasure
#guard requestAvailable true .rectification
#guard mrAllowed .regulationOrAnnex && mrAllowed .mentionedInDocument && !mrAllowed .other
-- Border guard comparing the holder's fingerprints with the chip at an external border.
#guard useUnderRegulation true true .identity && useUnderRegulation false false .authenticity
-- A search of a central fingerprint database is not a use under the Regulation.
#guard !useUnderRegulation true true .other
#guard validForBorderCrossing true true

/-! ## Annex (C-101/13) -/

#guard birthNameEntryOk true .field06 && birthNameEntryOk true .field06and07
#guard !birthNameEntryOk false .field07 && !birthNameEntryOk true .field13
#guard annexCompliant ⟨true, true, true, true⟩ && !annexCompliant ⟨false, true, true, true⟩

/-! ## Arts. 3, 5 and 6 -/

#guard specsAccessible true .designatedPrintingBody && !specsAccessible true .other
#guard specsAccessible false .other
#guard !designationOk [("DE", "Printer B"), ("DE", "Printer C")] "DE"
#guard !designationOk [("DE", "Printer B")] "FR"
#guard councilPeriodLastDay ⟨2026, 12, 31⟩ == (⟨2027, 2, 28⟩ : Date).toDays

-- Hypothetical adoption dates: facial image specifications on 28 February 2005, fingerprint
-- specifications on 28 June 2006.
def specs : SpecDates := ⟨⟨2005, 2, 28⟩, ⟨2006, 6, 28⟩⟩
#guard facialImageDeadline specs == (⟨2006, 8, 28⟩ : Date).toDays
#guard fingerprintDeadline specs == (⟨2009, 6, 28⟩ : Date).toDays
#guard facialImageDeadline specs < fingerprintDeadline specs

end EuLaw.Migration.Passports.Tests
