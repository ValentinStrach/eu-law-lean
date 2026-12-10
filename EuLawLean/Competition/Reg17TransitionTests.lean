import EuLawLean.Competition.Reg17Transition

/-!
# Regulation No 17, its transition into Regulation 1/2003, and Regulation 812/86: tests

The exemption decisions below are stylised: dates and figures are invented, except the legal
dates (13 March 1962, 1 November 1962, 1 February 1963, 1 January 1967, 1 May 2004, the
accession dates) taken from the texts.
-/

namespace EuLaw.Competition.Reg17TransitionTests

open EuLaw.Time EuLaw.Competition.Antitrust EuLaw.Competition.Reg17Transition

/-! ## What survives of Regulation No 17 -/

-- Before the reform every article applies.
#guard applicable ⟨15, 2⟩ ⟨1999, 6, 1⟩ false
#guard applicable ⟨8, 3⟩ ⟨2003, 12, 31⟩ false
-- Not before Regulation No 17 entered into force.
#guard !applicable ⟨4, 1⟩ ⟨1962, 3, 12⟩ false
-- From 1 May 2004: only Art. 8(3), and only for a running pre-reform decision.
#guard !applicable ⟨15, 2⟩ ⟨2004, 5, 1⟩ true
#guard !applicable ⟨8, 1⟩ ⟨2004, 5, 1⟩ true
#guard applicable ⟨8, 3⟩ ⟨2004, 5, 1⟩ true
#guard !applicable ⟨8, 3⟩ today false

#guard construe .reg17 = .reg1_2003
#guard construe .reg141 = .reg1_2003
#guard construe .other = .other

/-! ## Notification deadlines -/

#guard art5Deadline 2 = ⟨1963, 1, 31⟩
#guard art5Deadline 5 = ⟨1962, 10, 31⟩
#guard art25Deadline ⟨1986, 1, 1⟩ = ⟨1986, 7, 1⟩
#guard accessions.map art25Deadline =
  [⟨1973, 7, 1⟩, ⟨1981, 7, 1⟩, ⟨1986, 7, 1⟩, ⟨1995, 7, 1⟩]

/-- A cartel of five producers existing in 1962, notified on 15 October 1962: in time. -/
def oldMultiparty : Notified := { existing := true, parties := 5, notifiedOn := some ⟨1962, 10, 15⟩ }
/-- The same agreement notified on 15 December 1962: late (only bilateral agreements had until
    1 February 1963). -/
def lateMultiparty : Notified := { oldMultiparty with notifiedOn := some ⟨1962, 12, 15⟩ }
/-- A bilateral exclusive dealing agreement existing in 1962, notified 20 January 1963. -/
def oldBilateral : Notified := { existing := true, parties := 2, notifiedOn := some ⟨1963, 1, 20⟩ }
/-- A new joint venture notified on 1 March 1995. -/
def newJV : Notified := { existing := false, parties := 3, notifiedOn := some ⟨1995, 3, 1⟩ }
/-- A vertical agreement dispensed under Art. 4(2)(2)(a) (Reg 1216/1999), never notified. -/
def vertical : Notified := { existing := false, parties := 2, dispensation := some .vertical }
/-- A specialisation agreement over the 15 % threshold: not dispensed. -/
def bigSpecialisation : Notified :=
  { existing := false, parties := 2, dispensation := some (.specialisation 200 50000000) }

#guard oldMultiparty.timelyExisting
#guard !lateMultiparty.timelyExisting
#guard oldBilateral.timelyExisting
#guard vertical.dispensed && vertical.exemptable
#guard !bigSpecialisation.dispensed && !bigSpecialisation.exemptable

/-! ## Art. 6: effective date -/

-- Timely notified existing agreements may be exempted from before notification.
#guard art6Lawful oldMultiparty ⟨1962, 3, 13⟩
-- A late notification may not be backdated.
#guard !art6Lawful lateMultiparty ⟨1962, 3, 13⟩
#guard art6Lawful lateMultiparty ⟨1962, 12, 15⟩
-- A new joint venture: not before notification.
#guard !art6Lawful newJV ⟨1995, 1, 1⟩
#guard art6Lawful newJV ⟨1995, 3, 1⟩
-- A dispensed agreement may be exempted from any date.
#guard art6Lawful vertical ⟨1999, 1, 1⟩

/-! ## Art. 8 and Art. 43(1): exemption decisions across 1 May 2004 -/

/-- A joint selling exemption adopted in July 2003, running from 1 August 2003 to
    31 July 2009 (stylised on the UEFA Champions League decision). -/
def jointSelling : ExemptionDecision :=
  { adopted := ⟨2003, 7, 23⟩, effectiveFrom := ⟨2003, 8, 1⟩, expires := ⟨2009, 7, 31⟩ }
/-- A research joint venture exemption that expired before the reform. -/
def oldRD : ExemptionDecision :=
  { adopted := ⟨1994, 3, 1⟩, effectiveFrom := ⟨1993, 9, 1⟩, expires := ⟨2003, 8, 31⟩ }

#guard jointSelling.wellFormed && jointSelling.preReform
#guard jointSelling.running ⟨2006, 1, 1⟩
#guard !jointSelling.running today
-- Art. 8(3) still available in 2006 and on the day of expiry, not after.
#guard art8_3Available jointSelling ⟨2006, 1, 1⟩
#guard art8_3Available jointSelling ⟨2009, 7, 31⟩
#guard !art8_3Available jointSelling ⟨2009, 8, 1⟩
#guard !art8_3Available jointSelling today
-- An expired decision could be revoked before 2004 (e.g. retroactively for deceit), not after.
#guard art8_3Available oldRD ⟨2004, 4, 30⟩
#guard !art8_3Available oldRD ⟨2004, 5, 1⟩
-- Renewal under Art. 8(2) ends with the reform.
#guard renewalPossible ⟨2004, 4, 30⟩ true
#guard !renewalPossible ⟨2004, 5, 3⟩ true

/-- Revocation in 2007 for a change of facts, for the future: lawful. -/
def revFuture : Revocation := { date := ⟨2007, 1, 1⟩, ground := .changeOfFacts, retroactive := false }
/-- The same, retroactive: unlawful. -/
def revRetroFacts : Revocation := { revFuture with retroactive := true }
/-- Retroactive revocation for incorrect information: lawful. -/
def revRetroDeceit : Revocation := { revFuture with ground := .incorrectInformation, retroactive := true }
/-- A revocation attempted in 2010, after expiry. -/
def revLate : Revocation := { date := ⟨2010, 1, 1⟩, ground := .abuse, retroactive := false }

#guard revFuture.lawful jointSelling
#guard !revRetroFacts.lawful jointSelling
#guard revRetroDeceit.lawful jointSelling
#guard !revLate.lawful jointSelling

#guard exemptOn jointSelling (some revFuture) ⟨2006, 12, 31⟩
#guard !exemptOn jointSelling (some revFuture) ⟨2007, 1, 1⟩
#guard !exemptOn jointSelling (some revRetroDeceit) ⟨2005, 1, 1⟩

/-! ## Status of the agreement under Reg 1/2003 -/

def noEfficiency : Exemption := ⟨false, true, true, true⟩
def efficient : Exemption := ⟨true, true, true, true⟩
/-- The joint selling arrangement, which in the stylised case no longer meets Art. 101(3). -/
def sellingNoLonger : Agreement := { restriction := true, affectsTrade := true, exemption := noEfficiency }
def sellingStillOk : Agreement := { sellingNoLonger with exemption := efficient }

-- While the decision runs, it protects even though the conditions are no longer met.
#guard !prohibitedOn sellingNoLonger (some jointSelling) none ⟨2008, 1, 1⟩
-- After revocation (Art. 8(3)(a)), and after expiry, the legal exception decides.
#guard prohibitedOn sellingNoLonger (some jointSelling) (some revFuture) ⟨2008, 1, 1⟩
#guard prohibitedOn sellingNoLonger (some jointSelling) none today
#guard !prohibitedOn sellingStillOk (some jointSelling) none today

/-! ## Art. 34 -/

-- A notification lodged in 2002 and still pending lapses on 1 May 2004.
#guard pendingEffective ⟨2002, 6, 1⟩ ⟨2004, 4, 30⟩
#guard !pendingEffective ⟨2002, 6, 1⟩ ⟨2004, 5, 1⟩
-- A 2003 statement of objections remains effective under Reg 1/2003.
#guard stepEffectiveUnderReg1 ⟨2003, 11, 5⟩
#guard procedureRegime ⟨2004, 4, 30⟩ = .reg17
#guard procedureRegime ⟨2004, 5, 1⟩ = .reg1_2003

-- Immunity for acts after the 2002 notification, until 30 April 2004 only.
#guard immuneFromFine ⟨2003, 6, 1⟩ ⟨2002, 6, 1⟩ none none true
#guard !immuneFromFine ⟨2004, 6, 1⟩ ⟨2002, 6, 1⟩ none none true
-- Not after an Art. 15(6) letter, nor outside the notified activity.
#guard !immuneFromFine ⟨2003, 6, 1⟩ ⟨2002, 6, 1⟩ none (some ⟨2003, 1, 1⟩) true
#guard !immuneFromFine ⟨2003, 6, 1⟩ ⟨2002, 6, 1⟩ none none false

/-! ## Fine ceilings -/

#guard reg17Ceiling 2000000 = 1000000
#guard reg1Ceiling 2000000 = 200000
#guard reg17Ceiling 500000000 = 50000000 && reg1Ceiling 500000000 = 50000000
#guard art15_1Range 5000 && !art15_1Range 6000
#guard art16Range 1000 && !art16Range 20

end EuLaw.Competition.Reg17TransitionTests

namespace EuLaw.Competition.Reg812_86Tests

open EuLaw.Time EuLaw.Competition.Reg812_86

/-! ## Regulation 812/86 (historical, stylised figures) -/

-- Export price 80, normal value 100: dumped, margin 20; injury removed at 12: duty 12.
#guard dumped 80 100
#guard margin 80 100 = 20
#guard duty 80 100 12 = 12
#guard duty 80 100 30 = 20
#guard duty 100 100 30 = 0
#guard refund 20 15 = 5

-- Retroactive levy after violation of an undertaking: up to 90 days, not before violation.
#guard levyAllowed ⟨1988, 6, 1⟩ ⟨1988, 5, 1⟩ none
#guard !levyAllowed ⟨1988, 4, 1⟩ ⟨1988, 5, 1⟩ none
#guard levyAllowed ⟨1988, 4, 1⟩ ⟨1988, 5, 1⟩ (some ⟨1988, 3, 1⟩)
#guard !levyAllowed ⟨1988, 1, 15⟩ ⟨1988, 5, 1⟩ (some ⟨1988, 1, 1⟩)
#guard !levyAllowed ⟨1988, 4, 1⟩ ⟨1988, 5, 1⟩ (some ⟨1988, 4, 15⟩)

#guard investigationPeriodNormal 6 && !investigationPeriodNormal 5
#guard disclosureTimely ⟨1987, 3, 1⟩ ⟨1987, 3, 16⟩
#guard !disclosureTimely ⟨1987, 3, 2⟩ ⟨1987, 3, 16⟩

/-- An industrial product duty from 1 June 1987: lapses five years later (1 June 1992). -/
def industrialDuty : Measure := { lastConfirmed := ⟨1987, 6, 1⟩, transitionEnd := industrialTransitionEnd }
/-- An agricultural duty confirmed in 1993 with a pending review: lapses with the
    transitional measures on 31 December 1995. -/
def agriDuty : Measure :=
  { lastConfirmed := ⟨1993, 3, 1⟩, transitionEnd := agriculturalTransitionEnd, reviewPending := true }

#guard industrialDuty.fiveYearExpiry = ⟨1992, 6, 1⟩
#guard industrialDuty.noticeLatest = ⟨1991, 12, 1⟩
#guard industrialDuty.inForce ⟨1992, 5, 31⟩
#guard !industrialDuty.inForce ⟨1992, 6, 1⟩
#guard agriDuty.inForce ⟨1995, 12, 31⟩
#guard !agriDuty.inForce ⟨1996, 1, 1⟩
#guard !agriDuty.inForce EuLaw.Competition.Reg17Transition.today
#guard proceedingAdmissible ⟨1990, 1, 1⟩ industrialTransitionEnd
#guard !proceedingAdmissible ⟨1993, 1, 1⟩ industrialTransitionEnd

/-- Every measure is spent on 10 December 2026. -/
example : agriDuty.inForce EuLaw.Competition.Reg17Transition.today = false :=
  spent_today agriDuty (by decide)

end EuLaw.Competition.Reg812_86Tests
