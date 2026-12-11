import EuLawLean.IP.PlantProtectionSPC

/-!
# Tests: supplementary protection certificate for plant protection products (Reg 1610/96)

Realistic scenarios checked with `#guard`. Office closing days other than weekends are given
explicitly.
-/

namespace EuLaw.IP.PlantProtectionSPC.Tests

open EuLaw.Time EuLaw.Health EuLaw.IP.PlantProtectionSPC

/-- Day number of a date, to compare with computed deadlines. -/
def d (y m dd : Nat) : Nat := Date.toDays ⟨y, m, dd⟩

/-- A herbicide (a single active substance) and the same substance with more impurity. -/
def herbicide : Product := { actives := [101], impurityBp := 50 }

/-- The same herbicide with a higher impurity share (C-258/99). -/
def herbicideImpure : Product := { actives := [101], impurityBp := 300 }

/-- A combination with a safener (C-11/13). -/
def withSafener : Product := { actives := [101, 202] }

/-- A standard application: patent granted in 2020, definitive authorisation on 10 March 2025,
    application on 1 September 2025. -/
def app : Application :=
  { applicant := 1, product := herbicide, applicationDate := ⟨2025, 9, 1⟩, patentInForce := true,
    patentGrant := ⟨2020, 6, 3⟩, applicantIsHolder := true, authKind := .definitive,
    authDate := ⟨2025, 3, 10⟩, firstAuthorisation := true }

/-- Art. 7(2): the authorisation (15 January 2024) precedes the grant (29 November 2025). -/
def appLateGrant : Application :=
  { app with
    authDate := ⟨2024, 1, 15⟩, patentGrant := ⟨2025, 11, 29⟩, applicationDate := ⟨2026, 5, 20⟩ }

/-- Default examination: everything in order. -/
def exam : Examination := {}

/-! ## Definitions and conditions (Arts. 1 and 3) -/

-- C-258/99: a different impurity share is the same product; a combination is not.
#guard herbicide.same herbicideImpure
#guard !herbicide.same withSafener
-- C-11/13: a safener with phytotoxic action of its own is an active substance; without, not.
#guard ({ id := 202, actionAgainstHarmful := false, actionOnPlants := true, safener := true } : Substance).isActive
#guard !({ id := 203, actionAgainstHarmful := false, actionOnPlants := false, safener := true } : Substance).isActive

-- Art. 3(1): all conditions met.
#guard art3 app
-- C-229/09: a provisional authorisation under Art. 8(1) of Directive 91/414 qualifies.
#guard art3 { app with authKind := .provisional }
-- C-210/12 point 1: an emergency authorisation under Art. 8(4) does not.
#guard !art3 { app with authKind := .emergency }
-- C-210/12 point 2: an application lodged before the authorisation fails.
#guard !art3 { app with applicationDate := ⟨2025, 3, 9⟩ }
-- Art. 3(1)(a), (d): no patent in force, or not the first authorisation.
#guard !art3 { app with patentInForce := false }
#guard !art3 { app with firstAuthorisation := false }
-- Art. 3(2): the same holder never gets a second certificate; another holder may (C-482/07).
#guard !art3 { app with priorHolders := [1] }
#guard art3 { app with priorHolders := [2] }

/-! ## Application deadline (Art. 7) -/

-- Art. 7(1): six months from 10 March 2025, Wednesday 10 September 2025.
#guard applicationDeadline [] app == d 2025 9 10
#guard timely [] app
#guard !timely [] { app with applicationDate := ⟨2025, 9, 11⟩ }
-- Art. 7(2): six months from the grant on 29 November 2025, Friday 29 May 2026.
#guard deadlineEvent appLateGrant == ⟨2025, 11, 29⟩
#guard applicationDeadline [] appLateGrant == d 2026 5 29
#guard timely [] appLateGrant
-- Under Art. 7(1) alone, the period would have ended in July 2024.
#guard !timely [] { appLateGrant with patentGrant := ⟨2023, 1, 1⟩ }
-- An application before the grant of the patent is not timely (Art. 3(1)(a) reading).
#guard !timely [] { appLateGrant with applicationDate := ⟨2025, 11, 28⟩ }
-- Regulation 1182/71: six months from 13 June 2026 end on Sunday 13 December 2026, so the
-- application can be lodged on Monday 14 December 2026; a closing day on 14 December moves it.
#guard applicationDeadline [] { app with authDate := ⟨2026, 6, 13⟩ } == d 2026 12 14
#guard applicationDeadline [⟨2026, 12, 14⟩] { app with authDate := ⟨2026, 6, 13⟩ } == d 2026 12 15

/-! ## Grant or rejection (Art. 10) -/

#guard decision [] app exam == .grant
-- Art. 10(3), (4): missing content rectified in time, or not.
#guard decision [] app { contentComplete := false, rectifiedInTime := true } == .grant
#guard decision [] app { feePaid := false } == .reject
-- Art. 10(5): a Member State that does not verify Art. 3(1)(c) grants a second certificate to
-- the same holder; the certificate is then invalid under Art. 15(1)(a).
#guard decision [] { app with priorHolders := [1] } { verifiesCD := false } == .grant
#guard decision [] { app with priorHolders := [1] } exam == .reject
#guard invalid { contraryToArt3 := !art3 { app with priorHolders := [1] } }
-- Art. 6 and Art. 9(1): applicant not entitled, or wrong office.
#guard decision [] { app with applicantIsHolder := false } exam == .reject
#guard decision [] app { competentOffice := false } == .reject

/-! ## Duration (Art. 13) and comparison with the medicinal SPC -/

-- Months: 100 months between filing and authorisation give 40 months; 130 give the cap of 60;
-- 50 give nothing.
#guard durationMonths 100 == 40 && durationMonths 130 == 60 && durationMonths 50 == 0
#guard (List.range 400).all fun g => durationMonths g == SPC.spcMonths g

/-- Filing 20 May 2008, first Community authorisation 1 September 2016. -/
def term1 : Term := { filing := ⟨2008, 5, 20⟩, firstAuth := { date := ⟨2016, 9, 1⟩ } }

/-- Filing 10 February 2005, authorisation 1 April 2017: the five-year cap applies. -/
def termCap : Term := { filing := ⟨2005, 2, 10⟩, firstAuth := { date := ⟨2017, 4, 1⟩ } }

/-- Filing 1 January 2015, authorisation 1 June 2019: less than five years, no certificate. -/
def termNone : Term := { filing := ⟨2015, 1, 1⟩, firstAuth := { date := ⟨2019, 6, 1⟩ } }

-- Patent until 20 May 2028; certificate until 1 September 2031 (fifteen years from the
-- authorisation).
#guard term1.patentExpiry == ⟨2028, 5, 20⟩
#guard term1.expiry == some ⟨2031, 9, 1⟩
#guard termCap.expiry == some ⟨2030, 2, 10⟩
#guard termNone.expiry == none
-- The same dates under Regulation 469/2009: identical without paediatric extension, six
-- months more with it.
#guard term1.expiry == term1.toMedicinal.spcExpiry
#guard ({ term1.toMedicinal with paediatric := true } : SPC.Case).spcExpiry == some ⟨2032, 3, 1⟩

-- Art. 13(3): a provisional authorisation of 1 May 2014 not directly followed by a definitive
-- one is disregarded; the definitive one of 1 February 2016 counts.
#guard ({ date := ⟨2014, 5, 1⟩, provisional := true, definitiveDate := ⟨2016, 2, 1⟩ } : FirstAuth).effective == ⟨2016, 2, 1⟩
#guard ({ date := ⟨2014, 5, 1⟩, provisional := true, directlyFollowed := true, definitiveDate := ⟨2016, 2, 1⟩ } : FirstAuth).effective == ⟨2014, 5, 1⟩

/-- Filing 1 March 2006, provisional authorisation 1 May 2014 not directly followed by the
    definitive one of 1 February 2016. -/
def termProv : Term :=
  { filing := ⟨2006, 3, 1⟩,
    firstAuth := { date := ⟨2014, 5, 1⟩, provisional := true, definitiveDate := ⟨2016, 2, 1⟩ } }

#guard termProv.expiry == some ⟨2031, 2, 1⟩
-- Had the provisional authorisation counted, the certificate would end on 1 May 2029.
#guard (rectify termProv { date := ⟨2014, 5, 1⟩ }).expiry == some ⟨2029, 5, 1⟩

/-! ## In force and lapse (Arts. 14 and 16) -/

/-- Withdrawal of the authorisations from 1 March 2030 to 1 September 2030. -/
def withdrawn : Events := { offMarket := [(⟨2030, 3, 1⟩, ⟨2030, 9, 1⟩)] }

#guard !inForceOn term1 {} ⟨2028, 5, 20⟩
#guard inForceOn term1 {} ⟨2028, 5, 21⟩
#guard inForceOn term1 {} ⟨2031, 9, 1⟩
#guard !inForceOn term1 {} ⟨2031, 9, 2⟩
-- Art. 14(d): "if and as long as": not in force during the withdrawal, again afterwards.
#guard inForceOn term1 withdrawn ⟨2030, 2, 28⟩
#guard !inForceOn term1 withdrawn ⟨2030, 6, 1⟩
#guard inForceOn term1 withdrawn ⟨2030, 9, 1⟩
#guard lapseGround ⟨2031, 9, 1⟩ withdrawn ⟨2030, 6, 1⟩ == some .marketingBarred
-- Art. 14(b): surrender is final.
#guard !inForceOn term1 { surrendered := some ⟨2029, 1, 1⟩ } ⟨2030, 12, 1⟩
-- Art. 14(c) with Art. 12: a fee default matters only where annual fees are required.
#guard !inForceOn term1 { feeDefault := some ⟨2029, 5, 21⟩ } ⟨2029, 6, 1⟩
#guard inForceOn term1 { annualFees := false, feeDefault := some ⟨2029, 5, 21⟩ } ⟨2029, 6, 1⟩
-- Art. 16: lapse at the end of the term is not published; the others are.
#guard !LapseGround.endOfTerm.published && LapseGround.surrender.published
#guard !LapseGround.marketingBarred.final && LapseGround.unpaidFee.final

/-! ## Protection (Arts. 4 and 5) and appeals (Art. 17) -/

/-- An authorised use as a herbicide, within the patent. -/
def use1 : Use :=
  { product := herbicide, asPlantProtection := true, authorisedOn := some ⟨2027, 4, 1⟩,
    withinPatent := true }

#guard covers herbicide ⟨2031, 9, 1⟩ use1
-- A use authorised after the expiry of the certificate, or not as a plant protection product,
-- or outside the claims, is not covered.
#guard !covers herbicide ⟨2031, 9, 1⟩ { use1 with authorisedOn := some ⟨2031, 9, 2⟩ }
#guard !covers herbicide ⟨2031, 9, 1⟩ { use1 with asPlantProtection := false }
#guard !covers herbicide ⟨2031, 9, 1⟩ { use1 with withinPatent := false }
#guard infringes herbicide ⟨2031, 9, 1⟩ use1 true && !infringes herbicide ⟨2031, 9, 1⟩ use1 false
-- Art. 17(2), C-492/16: rectification of an incorrect date while the certificate runs.
#guard rectificationAvailable true ⟨2031, 9, 1⟩ ⟨2030, 1, 1⟩
#guard !rectificationAvailable true ⟨2031, 9, 1⟩ ⟨2031, 9, 2⟩
#guard !oppositionAvailable

/-! ## Transitional provisions (Arts. 19 to 21) -/

#guard entryIntoForce == ⟨1997, 2, 8⟩
#guard applicationStart true == ⟨1998, 1, 2⟩ && applicationStart false == ⟨1997, 2, 8⟩
-- Art. 19: first authorisation in 1990, application on 1 July 1997.
#guard transitionalEligible true ⟨1990, 4, 1⟩ ⟨1997, 7, 1⟩ false
#guard !transitionalEligible true ⟨1990, 4, 1⟩ ⟨1997, 8, 9⟩ false
#guard !transitionalEligible true ⟨1985, 1, 1⟩ ⟨1997, 7, 1⟩ false
#guard !transitionalEligible true ⟨1990, 4, 1⟩ ⟨1997, 7, 1⟩ true
-- Art. 19a(m): Croatia, first authorisation in 2005, application in December 2013.
#guard accessionEligible .HR true ⟨2005, 3, 1⟩ ⟨2013, 12, 20⟩
#guard !accessionEligible .HR true ⟨2002, 3, 1⟩ ⟨2013, 12, 20⟩
#guard !accessionEligible .HR true ⟨2005, 3, 1⟩ ⟨2014, 1, 2⟩
-- Art. 19a(f): Hungary, applications until 1 November 2004.
#guard accessionEligible .HU true ⟨2001, 1, 1⟩ ⟨2004, 11, 1⟩

end EuLaw.IP.PlantProtectionSPC.Tests
