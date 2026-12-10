import EuLawLean.IP.Enforcement

/-!
# Concrete cases for Directive 2004/48/EC (IPRED) and Directive (EU) 2016/943 (trade secrets)

Checked at build time with `#guard`. Judicial assessments (proportionality, commercial scale,
good faith) are inputs of each case.
-/

namespace EuLaw.IP.EnforcementTests

open EuLaw.Time
open EuLaw.IP.Enforcement

/-! ## The 20 working days / 31 calendar days period -/

/-- Austrian public holidays around the 2026/2027 turn of the year (8 December, Christmas,
    St Stephen's Day, New Year, Epiphany). -/
def austria : List Date := [⟨2026, 12, 8⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩, ⟨2027, 1, 6⟩]

/-- Order of Friday 11 December 2026. -/
def order : Nat := Date.toDays ⟨2026, 12, 11⟩

-- Without holidays, 31 calendar days govern: Monday 11 January 2027 (`default_nil`).
#guard Date.ofDays (defaultMeritsDeadline [] order) == ⟨2027, 1, 11⟩
-- With Austrian holidays the 20th working day is Wednesday 13 January 2027 and prevails.
#guard Date.ofDays (defaultMeritsDeadline austria order) == ⟨2027, 1, 13⟩
-- Proceedings brought on 12 January 2027 save the measure in Austria, not without holidays.
#guard !mustLapse austria order none (some (Date.toDays ⟨2027, 1, 12⟩)) true
#guard mustLapse [] order none (some (Date.toDays ⟨2027, 1, 12⟩)) true
-- No proceedings at all: the measure lapses only if the defendant asks.
#guard mustLapse austria order none none true
#guard !mustLapse austria order none none false
-- A court-fixed period of 15 days (where national law allows it) replaces the default.
#guard mustLapse austria order (some 15) (some (order + 20)) true

-- The 31-day floor in summer: order of 1 July 2026, deadline 1 August 2026.
#guard Date.ofDays (defaultMeritsDeadline [] (Date.toDays ⟨2026, 7, 1⟩)) == ⟨2026, 8, 1⟩

/-! ## IPRED -/

namespace IPREDCases
open EuLaw.IP.Enforcement.IPRED

#guard transposition == ⟨2006, 4, 29⟩
#guard memberStateReports == ⟨2009, 4, 29⟩
#guard entryIntoForce == (⟨2004, 4, 30⟩ : Date).addDays 20

-- Scope: civil infringement proceedings yes, criminal no (Art. 2(3)(c)).
#guard inScope .civil true && !inScope .criminal true

-- Standing (Art. 4): a licensee depends on national law; the holder never does.
#guard entitled .licensee true && !entitled .licensee false && entitled .rightholder false

-- Art. 5: name on the cover, no contrary proof.
#guard presumedAuthor true false && !presumedAuthor true true

-- Art. 6(2): bank statements of a small-scale infringer cannot be ordered.
#guard !mayOrderProduction { reasonablyAvailableEvidence := true, specifiedInOpponentsControl := true, bankingFinancialCommercial := true, commercialScale := false }
#guard mayOrderProduction { reasonablyAvailableEvidence := true, specifiedInOpponentsControl := true, bankingFinancialCommercial := true, commercialScale := true }

-- Art. 7(1): saisie-contrefaçon ex parte for risk of destruction; Art. 9(4) needs irreparable harm.
#guard evidenceExParteJustified { riskOfDestruction := true }
#guard !provisionalExParteJustified { riskOfDestruction := true }
#guard exParteNoticeTimely 100 100 && !exParteNoticeTimely 100 101

/-- C-264/19 Constantin Film: YouTube asked for uploaders' email and IP addresses. -/
def constantin : InfoRequest :=
  { inInfringementProceedings := true, justifiedAndProportionate := true,
    addressee := .serviceProvider, commercialScale := true, item := .emailPhoneOrIP }
#guard !mayOrderInformation constantin
#guard mayOrderInformation { constantin with item := .namesAndPostalAddresses }
-- A Member State granting fuller information (Art. 8(3)(a)).
#guard mayOrderInformation { constantin with nationalFullerInformation := true }

/-- C-580/13 Coty Germany: a bank asked for the name and address of an account holder selling
    counterfeits; bank secrecy is not a ground of refusal. -/
def coty : InfoRequest :=
  { inInfringementProceedings := true, justifiedAndProportionate := true,
    addressee := .serviceProvider, commercialScale := true, item := .namesAndPostalAddresses }
#guard mayOrderInformation coty
-- Art. 8(3)(d): a close relative's infringement may be withheld where national law so provides.
#guard !mayOrderInformation { coty with selfIncrimination := true }

-- Art. 9(2): asset freeze.
#guard !mayOrderProvisional { measure := .assetFreeze, sufficientCertainty := true, commercialScale := true }
#guard mayOrderProvisional { measure := .assetFreeze, sufficientCertainty := true, commercialScale := true, recoveryEndangered := true }
-- C-494/15 Tommy Hilfiger: injunction against a market-hall tenant (intermediary); C-70/10
-- Scarlet: no general filtering.
#guard mayOrderProvisional { measure := .injunctionIntermediary, sufficientCertainty := true }
#guard !mayOrderProvisional { measure := .injunctionIntermediary, sufficientCertainty := true, generalFiltering := true }

-- Arts. 7(4), 9(7): compensation where no infringement is later found (C-688/17 Bayer).
#guard compensationAvailable false false true && !compensationAvailable false false false

-- Art. 12: an innocent infringer facing destruction of a large stock.
#guard alternativeCompensation { memberStateOption := true, unintentionalAndWithoutNegligence := true, disproportionateHarm := true, compensationReasonablySatisfactory := true }
#guard !alternativeCompensation { memberStateOption := false, unintentionalAndWithoutNegligence := true, disproportionateHarm := true, compensationReasonablySatisfactory := true }

-- Art. 13(1)(a): lost profits EUR 40 000 vs infringer's profits EUR 55 000, moral EUR 5 000.
#guard damages (.allAspects { lostProfits := 4000000, infringerProfits := 5500000, moralPrejudice := 500000 }) == 6000000
-- Art. 13(1)(b): royalty EUR 10 000; OTK double royalty; Liffers moral prejudice on top.
#guard damages (.lumpSum 1000000 100 0) == 1000000
#guard damages (.lumpSum 1000000 200 0) == 2000000
#guard damages (.lumpSum 1000000 200 300000) == 2300000
-- A factor below 100 % is lifted to the royalty ("at least").
#guard damages (.lumpSum 1000000 50 0) == 1000000
-- Art. 13(2): innocent infringer, only if the Member State so provides.
#guard damagesDue false true && !damagesDue false false

-- Art. 14 with a national flat-rate cap of EUR 15 000 (C-57/15 United Video Properties).
#guard recoverableCosts 2000000 (some 1500000) false == 1500000
#guard recoverableCosts 2000000 none false == 2000000
#guard recoverableCosts 2000000 none true == 0

#guard mayOrderPublication true true && !mayOrderPublication true false

end IPREDCases

/-! ## Trade Secrets Directive -/

namespace TradeSecretCases
open EuLaw.IP.Enforcement.TradeSecrets

#guard entryIntoForce == (⟨2016, 6, 15⟩ : Date).addDays 20
#guard transposition == ⟨2018, 6, 9⟩ && evaluation == ⟨2026, 6, 9⟩

/-- A recipe kept in a safe with access logs. -/
def recipe : Information := { secret := true, commercialValueBecauseSecret := true, reasonableSteps := true }
/-- A customer list shared on an open drive without any confidentiality marking. -/
def openList : Information := { recipe with reasonableSteps := false }
#guard recipe.isTradeSecret && !openList.isTradeSecret

-- Acquisition (Arts. 3, 4(2)).
#guard !unlawfulAcquisition .independentDiscovery false
#guard !unlawfulAcquisition (.reverseEngineering true true) false
#guard unlawfulAcquisition (.reverseEngineering true false) false
#guard unlawfulAcquisition .unauthorisedAccess false
#guard !unlawfulAcquisition .unauthorisedAccess true          -- with consent
#guard !unlawfulAcquisition .requiredOrAllowedByLaw false     -- e.g. Directive 2019/1937

-- Use and disclosure (Art. 4(3) to (5)).
/-- A former employee using the employer's source code in breach of a confidentiality clause. -/
def exEmployee : UseOrDisclosure := { breachConfidentiality := true }
/-- The new employer who ought to have known where the code came from (Art. 4(4)). -/
def newEmployer : UseOrDisclosure := { knewTaintedSource := true }
/-- A retailer reselling goods without any reason to suspect (Art. 4(5) not met). -/
def innocentRetailer : UseOrDisclosure := {}
#guard exEmployee.unlawful && newEmployer.unlawful && !innocentRetailer.unlawful

-- Exceptions (Art. 5): the LuxLeaks pattern (journalist and whistleblower).
#guard claimSucceeds recipe true true none
#guard !claimSucceeds recipe true true (some .freedomOfExpression)
#guard !claimSucceeds recipe true true (some (.whistleblowing true))
#guard claimSucceeds recipe true true (some (.whistleblowing false))
#guard !claimSucceeds recipe true true (some (.workersRepresentatives true))
#guard !claimSucceeds openList true true none

#guard abuseMeasures true true true && !abuseMeasures true false true

-- Limitation (Art. 8): a 5-year national period is compliant, a 10-year one is not.
#guard limitationCompliant 5 && limitationCompliant 6 && !limitationCompliant 10
#guard Date.ofDays (limitationExpiry ⟨2020, 2, 29⟩ 6 0) == ⟨2026, 2, 28⟩

-- Confidentiality (Art. 9).
#guard confidentialityDutyContinues false false
#guard !confidentialityDutyContinues false true
#guard restrictedCircleValid [1, 2] true
#guard !restrictedCircleValid [1, 0] true
#guard !restrictedCircleValid [1, 1] false

-- Provisional measures (Arts. 10, 11).
#guard mayOrder .prohibitUseOrDisclosure true true true
#guard mayOrder .continuedUseAgainstGuarantee true true true
#guard !mayOrder .disclosureAgainstGuarantee true true true
#guard !mayOrder .seizure false true true
-- Art. 11(3)(b): the secret was published by a third party: revocation even in time.
#guard mustRevoke austria order none (some (order + 5)) true true
#guard !mustRevoke austria order none (some (order + 5)) false true
-- Art. 11(3)(a): late proceedings.
#guard mustRevoke [] order none (some (order + 40)) false true
#guard compensationClaimants true == ["respondent", "injured third party"]

-- Art. 13(1): an injunction limited to 2 years for a 3-year head start is too short.
#guard !durationSufficient 730 1095 && durationSufficient 1095 1095
-- Art. 13(2): leak by the respondent itself does not end the injunction.
#guard !injunctionRevoked true true true && injunctionRevoked true false true

/-- Art. 13(3): good-faith acquirer of a process, royalty EUR 100 a day, use could have been
    prohibited for 400 days; claim EUR 60 000 is capped at EUR 40 000. -/
def goodFaithUser : Art13_3 :=
  { goodFaith := true, disproportionateHarm := true, reasonablySatisfactory := true,
    dailyRoyalty := 10000, prohibitionDays := 400 }
#guard goodFaithUser.award 6000000 == 4000000
#guard goodFaithUser.award 3000000 == 3000000
#guard ({ goodFaithUser with goodFaith := false } : Art13_3).award 3000000 == 0

-- Art. 14: damages; employee without intent with a national cap of EUR 5 000.
#guard damagesDue 2000000 true false none == 2000000
#guard damagesDue 2000000 true true (some 500000) == 500000
#guard damagesDue 2000000 false false none == 0
#guard lumpSum 1000000 0 == 1000000

-- Art. 15(3): naming an individual requires justification.
#guard !mayPublish true true false && mayPublish true false false && mayPublish true true true

-- Art. 16: recurring penalties for Arts. 10 and 12, sanctions also for Art. 9.
#guard sanctionAvailable 9 && !recurringPenaltyAvailable 9 && recurringPenaltyAvailable 12

-- Art. 1(1): more protective national law may not touch these provisions.
#guard !mayGoFurther 9 1 && mayGoFurther 9 2 && !mayGoFurther 11 3 && mayGoFurther 4 2

end TradeSecretCases

end EuLaw.IP.EnforcementTests
