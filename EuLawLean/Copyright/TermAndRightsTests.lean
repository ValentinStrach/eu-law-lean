import EuLawLean.Copyright.TermAndRights

/-!
# Term, rental and lending, resale right, computer programs: tests

Realistic scenarios run through `EuLaw.Copyright.TermAndRights`. Names of artists and works are
illustrations of the year arithmetic; death and release years are public facts, national
choices (resale thresholds, gallery exemption) are assumptions of the tests.
-/

namespace EuLaw.Copyright.TermAndRightsTests

open EuLaw.Time EuLaw.Copyright.TermAndRights

def noFacts : Availability := { creationYear := 0 }

/-! ## Directive 2006/116/EC: authors -/

-- Picasso (died 1973): protected until 31 December 2043.
#guard authorTerm noFacts (.authors [some 1973]) = .endsIn 2043
#guard (authorTerm noFacts (.authors [some 1973])).lastDay = some ⟨2043, 12, 31⟩
#guard (authorTerm noFacts (.authors [some 1973])).protectedOn ⟨2026, 12, 10⟩
-- Mondrian (died 1944): public domain since 1 January 2015.
#guard (authorTerm noFacts (.authors [some 1944])).publicDomainFrom = some ⟨2015, 1, 1⟩
#guard !(authorTerm noFacts (.authors [some 1944])).protectedOn ⟨2026, 12, 10⟩
-- Living author: running.
#guard authorTerm noFacts (.authors [none]) = .running
-- Joint work: the last surviving author counts (Art. 1(2)).
#guard authorTerm noFacts (.authors [some 1950, some 1990, some 1970]) = .endsIn 2060
#guard authorTerm noFacts (.authors [some 1950, none]) = .running

-- Anonymous work created 1960, published 1965: until 2035 (Art. 1(3)).
def anon : Availability := { creationYear := 1960, madeAvailableYear := some 1965 }
#guard authorTerm anon (.anonymous .unknown) = .endsIn 2035
-- The author discloses identity in 2000 and dies in 2010: life plus 70.
#guard authorTerm anon (.anonymous (.disclosed 2000 (some 2010))) = .endsIn 2080
-- Disclosure after the term has expired changes nothing.
#guard authorTerm anon (.anonymous (.disclosed 2040 (some 2010))) = .endsIn 2035
-- A transparent pseudonym (Art. 1(3)): life plus 70.
#guard authorTerm anon (.anonymous (.beyondDoubt (some 1999))) = .endsIn 2069

-- Art. 1(6): a work created in 1900 and first published in 1980 lost protection in 1970.
#guard authorTerm { creationYear := 1900, madeAvailableYear := some 1980 } (.anonymous .unknown)
  = .endsIn 1970
-- Art. 1(4): a collective work without identified creators runs from availability.
#guard authorTerm { creationYear := 2001, madeAvailableYear := some 2002 } (.collective none)
  = .endsIn 2072
#guard authorTerm anon (.collective (some [some 2005])) = .endsIn 2075
-- Art. 1(5): instalments of a serial published 1990, 1991, 1995 each have their own term.
#guard instalmentTerms 1989 [1990, 1991, 1995] = [.endsIn 2060, .endsIn 2061, .endsIn 2065]

-- Art. 2(2): film. Director died 1980, screenwriter 2000, composer of the score 2015.
#guard authorTerm noFacts (.film (some 1980) [some 2000] [] [some 2015]) = .endsIn 2085
#guard authorTerm noFacts (.film (some 1980) [some 2000] [] [none]) = .running
-- Art. 1(7): song, lyricist died 1960, composer 1990: one term to 2060.
#guard authorTerm noFacts (.musicWithWords [some 1960] [some 1990]) = .endsIn 2060
-- Art. 10(6): the rule applies if one contribution was protected on 1 November 2013.
#guard art1_7Applies (lifeTerm [some 1990]) (lifeTerm [some 1930]) false
#guard !art1_7Applies (lifeTerm [some 1940]) (lifeTerm [some 1930]) false
-- Art. 10(4): films created before 1 July 1994.
#guard !directorRuleMandatory ⟨1990, 5, 1⟩
#guard directorRuleMandatory ⟨1994, 7, 1⟩

/-! ## Directive 2006/116/EC: related rights -/

-- A performance recorded and released on disc in 1971: performer and producer to 2041.
#guard performerTermInForce 1971 (some 1971) none true = .endsIn 2041
#guard phonogramTermInForce 1971 (some 1971) none = .endsIn 2041
-- Released in 1962: expired at the end of 2012 under the old rules, not revived.
#guard performerTermInForce 1962 (some 1962) none true = .endsIn 2012
#guard phonogramTermInForce 1962 (some 1962) none = .endsIn 2012
-- Released in 1963 (for example the album "Please Please Me"): extended to 2033.
#guard phonogramTermInForce 1963 (some 1963) none = .endsIn 2033
#guard performerTermInForce 1963 (some 1963) none true = .endsIn 2033
-- A performance in a film (not a phonogram) keeps 50 years.
#guard performerTermInForce 1990 (some 1991) none false = .endsIn 2041
-- An unreleased performance: 50 years from the performance.
#guard performerTerm 2000 none none true = .endsIn 2050
-- Publication after the 50-year period does not count.
#guard phonogramTerm 1950 (some 2005) none = .endsIn 2000
-- Broadcast first in 1965, released in 1975: producer 2045 (publication prevails), performer
-- 2035 (earlier of the two).
#guard phonogramTerm 1960 (some 1975) (some 1965) = .endsIn 2045
#guard performerTerm 1960 (some 1975) (some 1965) true = .endsIn 2035
-- Art. 3(3), (4): film producers and broadcasts.
#guard filmProducerTerm 1980 (some 1981) none = .endsIn 2031
#guard broadcastTerm 1999 = .endsIn 2049
-- Art. 3(2) second subparagraph: a 1950 recording published in 1951 expired in 2001 under
-- 93/98 and is not revived; one published in 1953 was still protected in 2002.
#guard phonogramRevivalBarred 1950 (some 1951) none
#guard !phonogramRevivalBarred 1952 (some 1953) none

-- Use it or lose it (Art. 3(2a)): a 1970 record, out of print and not online.
def neglected : Exploitation := { copiesOnSale := false, onDemand := false }
def exploited : Exploitation := { copiesOnSale := true, onDemand := true }
#guard mayNotify 1970 ⟨2021, 3, 1⟩ neglected
#guard !mayNotify 1970 ⟨2020, 12, 31⟩ neglected
#guard !mayNotify 1970 ⟨2021, 3, 1⟩ exploited
-- Only on sale on CD, not on demand: still notifiable (both acts required).
#guard mayNotify 1970 ⟨2021, 3, 1⟩ { copiesOnSale := true, onDemand := false }
#guard cureDeadline ⟨2021, 3, 1⟩ = ⟨2022, 3, 1⟩
#guard mayTerminate 1970 ⟨2021, 3, 1⟩ neglected none ⟨2022, 3, 2⟩
#guard !mayTerminate 1970 ⟨2021, 3, 1⟩ neglected none ⟨2022, 3, 1⟩
#guard !mayTerminate 1970 ⟨2021, 3, 1⟩ neglected (some ⟨2021, 12, 1⟩) ⟨2022, 6, 1⟩
#guard mayTerminate 1970 ⟨2021, 3, 1⟩ neglected (some ⟨2022, 5, 1⟩) ⟨2022, 6, 1⟩
#guard producerTermAfterTermination (.endsIn 2040) true 2022 = .endsIn 2022
-- Supplementary remuneration: 20 % of EUR 10 000 revenue = EUR 2 000 (in cents).
#guard supplementaryRemuneration 1970 2022 true 1000000 = 200000
#guard supplementaryRemuneration 1970 2020 true 1000000 = 0
#guard supplementaryRemuneration 1970 2022 false 1000000 = 0
-- Clean slate: EUR 500 of royalties, EUR 300 of advances outstanding.
#guard recurringPayment 1970 2020 50000 30000 = 20000
#guard recurringPayment 1970 2021 50000 30000 = 50000
#guard contractContinues ⟨1965, 1, 1⟩ false

-- Art. 4: a manuscript of an author who died in 1900, first published in 2020: 25 years.
#guard posthumousTerm (lifeTerm [some 1900]) 2020 = some (.endsIn 2045)
#guard posthumousTerm (lifeTerm [some 1990]) 2020 = none
#guard criticalEditionTermAllowed 30 && !criticalEditionTermAllowed 31
-- Art. 7(1): a US work whose US term ends in 2030 and EU term in 2043.
#guard comparedTerm (.endsIn 2043) (.endsIn 2030) true false = .endsIn 2030
-- Tod's: no comparison for a work originating in a Member State.
#guard comparedTerm (.endsIn 2043) (.endsIn 2030) false false = .endsIn 2043
-- Art. 10(1): a longer national term (to 2050) running on 1 July 1995 is kept.
#guard withAcquiredTerm (.endsIn 2040) (some (.endsIn 2050)) = .endsIn 2050
#guard withAcquiredTerm (.endsIn 2040) (some (.endsIn 1990)) = .endsIn 2040
#guard termsApply true false

/-! ## Directive 2006/115/EC -/

-- A video shop: rental; a public library: lending; a sale: outside.
#guard classify true true false = .rental
#guard classify true false true = .lending
#guard classify false true true = .outside
#guard classify true false false = .outside
#guard hasRentalLendingRight .author .work .rental
#guard !hasRentalLendingRight .author .building .lending
#guard !hasRentalLendingRight .author .appliedArt .rental
#guard !hasRentalLendingRight .broadcaster .film .rental
#guard !hasRentalLendingRight .author .computerProgram .rental
#guard hasRentalLendingRight .phonogramProducer .phonogram .lending
#guard presumedTransferred true false
-- Art. 5 and 11(7): a performer in a film, contract 2000; another contract of 1990 with a
-- request in 1996, and one with a request in 1998.
#guard equitableRemunerationForRental .performer .film true ⟨2000, 1, 1⟩ none true
#guard equitableRemunerationForRental .author .film true ⟨1990, 1, 1⟩ (some ⟨1996, 6, 1⟩) false
#guard !equitableRemunerationForRental .author .film true ⟨1990, 1, 1⟩ (some ⟨1998, 6, 1⟩) false
#guard !equitableRemunerationForRental .phonogramProducer .phonogram true ⟨2000, 1, 1⟩ none false
-- Art. 6: lending regimes.
#guard ({ exclusiveRight := false, authorsRemunerated := true, exemptionsLimited := true, reflectsBorrowers := true } : LendingRegime).compliant
#guard !({ exclusiveRight := false, authorsRemunerated := true, exemptionsLimited := false, reflectsBorrowers := true } : LendingRegime).compliant
#guard eLendingIsLending true true true true
#guard !eLendingIsLending false true true true
-- Chapter II.
#guard hasExclusiveRight .performer .liveBroadcastOrCommunication false
#guard !hasExclusiveRight .performer .liveBroadcastOrCommunication true
#guard hasExclusiveRight .broadcaster .communicationAgainstEntranceFee false
#guard !hasExclusiveRight .cableDistributor .fixation false
#guard distributionExhausted true true && !distributionExhausted false true
-- Art. 8(2): a radio station playing commercial records; a TV channel showing films with music.
#guard singleRemunerationDue { commercialPhonogram := true, broadcastOrCommunication := true }
#guard !singleRemunerationDue { commercialPhonogram := true, audiovisualFixation := true, broadcastOrCommunication := true }
#guard !singleRemunerationDue { commercialPhonogram := true, broadcastOrCommunication := false }
#guard shareRemuneration 10001 50 = (5000, 5001)
#guard limitationPermitted .privateUse true false false
#guard !limitationPermitted .teachingOrResearch true true false

/-! ## Directive 2001/84/EC -/

-- Royalties (in cents) under the standard scheme.
#guard royalty standardLaw (euro 3000) = euro 120
#guard royalty standardLaw (euro 50000) = euro 2000
#guard royalty standardLaw (euro 200000) = euro 6500
#guard royalty standardLaw (euro 350000) = euro 8000
#guard royalty standardLaw (euro 500000) = euro 8750
#guard royalty standardLaw (euro 1000000) = euro 10000
#guard royalty standardLaw (euro 2000000) = euro 12500
#guard royalty standardLaw (euro 30000000) = euro 12500
-- Rounding down to the cent: EUR 50 000.10 gives EUR 2 000.003.
#guard royalty standardLaw (euro 50000 + 10) = euro 2000
-- Art. 4(2): the 5 % option (as in the United Kingdom before Brexit; illustration).
def fivePercent : ResaleLaw := { fivePercentFirstBand := true }
#guard royalty fivePercent (euro 50000) = euro 2500
#guard royalty fivePercent (euro 1800000) = euro 12500
-- Art. 3(2), 4(3): a threshold of EUR 750 with 4 % on the portion up to EUR 3 000 (France).
def france : ResaleLaw := { threshold := euro 750 }
#guard france.valid
#guard !({ threshold := euro 4000 } : ResaleLaw).valid
#guard !({ threshold := euro 1000, lowBandBp := 300 } : ResaleLaw).valid

def sale (price : Nat) (death : Option Nat) : Resale :=
  { priceNet := price, date := ⟨2026, 6, 1⟩, professionalInvolved := true, authorDeath := death }

#guard royaltyDue france (sale (euro 1000) none) = euro 40
#guard royaltyDue standardLaw (sale (euro 1000) none) = 0
#guard royaltyDue standardLaw (sale (euro 100000) (some 1973)) = euro 3500
-- Author died in 1950: protection ended in 2020, no royalty in 2026.
#guard royaltyDue standardLaw (sale (euro 100000) (some 1950)) = 0
-- Private sale between individuals.
#guard royaltyDue standardLaw { sale (euro 100000) none with professionalInvolved := false } = 0
-- A third-country author without reciprocity (Art. 7).
#guard royaltyDue standardLaw { sale (euro 100000) none with authorEligible := false } = 0
-- Gallery exemption (Art. 1(3)): bought from the artist in 2024 for resale in 2026 at EUR 8 000.
def gallery : ResaleLaw := { galleryExemption := true }
#guard royaltyDue gallery { sale (euro 8000) none with acquiredFromAuthor := some ⟨2024, 1, 1⟩ } = 0
#guard royaltyDue gallery { sale (euro 12000) none with acquiredFromAuthor := some ⟨2024, 1, 1⟩ }
  = euro 480
#guard royaltyDue gallery { sale (euro 8000) none with acquiredFromAuthor := some ⟨2023, 1, 1⟩ }
  = euro 320
#guard informationUntil ⟨2026, 6, 1⟩ = ⟨2029, 6, 1⟩
#guard !heirsEntitled true true ⟨2011, 6, 1⟩
#guard heirsEntitled true false ⟨2011, 6, 1⟩
#guard heirsEntitled false true ⟨2005, 6, 1⟩
#guard resaleDirectiveApplies (sale 0 (some 1940))
#guard !resaleDirectiveApplies (sale 0 (some 1935))

/-! ## Directive 2009/24/EC -/

#guard protectedAsProgram .sourceOrObjectCode true
#guard !protectedAsProgram .sourceOrObjectCode false
#guard !protectedAsProgram .functionality true
#guard !protectedAsProgram .programmingLanguage true
#guard !protectedAsProgram .graphicalUserInterface true
#guard employerHoldsEconomicRights true false
#guard !employerHoldsEconomicRights true true

-- Running a licensed program, as needed.
#guard softwareUseLawful { act := .reproduction, purpose := .intendedUse, lawfulAcquirer := true, necessary := true }
#guard !softwareUseLawful { act := .reproduction, purpose := .intendedUse, lawfulAcquirer := true, necessary := true, contractExcludes := true }
-- Top System: decompiling to fix a bug.
#guard softwareUseLawful { act := .alteration, purpose := .errorCorrection, lawfulAcquirer := true, necessary := true }
-- Back-up copy despite a licence clause forbidding it.
#guard softwareUseLawful { act := .reproduction, purpose := .backup, rightToUse := true, necessary := true, contractExcludes := true }
-- Decompilation for interoperability, all conditions met, then with published interfaces.
def decompile : SoftwareUse :=
  { act := .alteration, purpose := .interoperability, rightToUse := true, necessary := true,
    confinedToNecessaryParts := true, independentProgram := true }
#guard softwareUseLawful decompile
#guard !softwareUseLawful { decompile with infoReadilyAvailable := true }
#guard !softwareUseLawful { decompile with confinedToNecessaryParts := false }
#guard !softwareUseLawful { act := .distribution, purpose := .intendedUse, lawfulAcquirer := true, necessary := true }
#guard decompiledInfoUseAllowed true false false false
#guard !decompiledInfoUseAllowed true false false true
#guard !decompiledInfoUseAllowed true true false false
-- UsedSoft and Ranks.
#guard resaleWithoutConsent { firstSoldInUnionWithConsent := true }
#guard !resaleWithoutConsent { firstSoldInUnionWithConsent := true, sellerCopyUnusable := false }
#guard !resaleWithoutConsent { firstSoldInUnionWithConsent := true, isBackupCopy := true }
#guard actUnaffected ⟨1992, 6, 1⟩
-- A program of a company (Art. 2(1), legal person rightholder) published in 2010.
#guard programTerm { creationYear := 2009, madeAvailableYear := some 2010 } (.collective none)
  = .endsIn 2080

end EuLaw.Copyright.TermAndRightsTests
