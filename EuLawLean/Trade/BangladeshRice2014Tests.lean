import EuLawLean.Trade.BangladeshRice2014

/-!
# Tests for Regulation (EU) No 539/2014 (rice originating in Bangladesh)

Worked cases. Base duties are illustrative inputs in cents per tonne (EUR 211 for paddy rice,
EUR 65 for husked rice, EUR 175 for milled rice); the husked-rice conversion rate of 12 500
basis points for milled rice is illustrative, not the rate of Regulation 1312/2008.
-/

namespace EuLaw.Trade.BangladeshRice2014Tests

open EuLaw.Time EuLaw.Trade.BangladeshRice2014

/-- Art. 1(1), 2: milled rice from Bangladesh with a certificate of origin. -/
def milledLot : Import :=
  { cn := 10063098, originatesInBangladesh := true, certificate := true, baseDuty := 17500 }

/-- Art. 2(2): the same lot without a certificate of origin. -/
def milledNoCert : Import := { milledLot with certificate := false }

/-- Art. 1(1): husked rice from Bangladesh. -/
def huskedLot : Import :=
  { cn := 10062017, originatesInBangladesh := true, certificate := true, baseDuty := 6500 }

/-- Art. 1(1): paddy rice (not for sowing) from Bangladesh. -/
def paddyLot : Import :=
  { cn := 10061098, originatesInBangladesh := true, certificate := true, baseDuty := 21100 }

/-- Art. 1(1): paddy rice for sowing (CN 1006 10 10), excluded. -/
def seedLot : Import := { paddyLot with cn := 10061010 }

-- Art. 8: entry into force on 28 May 2014.
#guard inForce == ⟨2014, 5, 28⟩

-- Art. 1(1): classification of CN codes.
#guard classify 10061098 == some .paddy
#guard classify 10062017 == some .husked
#guard classify 10063098 == some .milled
#guard classify 10061010 == none
#guard classify 10064000 == none

-- Art. 2(1)(a): EUR 211 halved is EUR 105,50, less EUR 4,34: EUR 101,16 per tonne.
#guard dutyWithinLimit paddyLot == 10116
-- Art. 2(1)(b): EUR 65 halved is EUR 32,50, less EUR 4,34: EUR 28,16.
#guard dutyWithinLimit huskedLot == 2816
-- Art. 2(1)(c): EUR 175 less 16,78 is 158,22, halved 79,11, less 6,52: EUR 72,59.
#guard dutyWithinLimit milledLot == 7259
-- Art. 2(2): without a certificate the full EUR 175 applies.
#guard dutyWithinLimit milledNoCert == 17500
-- Art. 1(1): seed rice pays the full duty.
#guard dutyWithinLimit seedLot == 21100
-- Art. 2(1): a very low base duty gives zero, never a negative duty.
#guard reducedDuty .husked 600 == 0

-- Art. 1(2): 4 000 tonnes per calendar year.
#guard annualLimitKg == 4000000
#guard qualifyingKg 0 1000000 == 1000000
#guard qualifyingKg 3950000 125000 == 50000
#guard mustSuspend 3999999 == false
#guard mustSuspend 4000000 == true
#guard qualifyingKg 4000000 1000 == 0

-- Art. 1(2), 2(1): a 100-tonne milled lot when 3 950 t are used: 40 t at EUR 72,59 and 60 t at
-- EUR 175, EUR 13 403,60 in total.
#guard lotDuty milledLot 12500 3950000 100000 == 1340360
-- The same lot early in the year: 100 t at EUR 72,59.
#guard lotDuty milledLot 12500 0 100000 == 725900
-- Without a certificate: 100 t at EUR 175.
#guard lotDuty milledNoCert 12500 0 100000 == 1750000

-- EBA (978/2012 Art. 18; 2026/1395 Art. 18): duty-free, so this Regulation is dormant.
#guard effectiveDuty ⟨true, false⟩ milledLot == 0
-- Art. 34 of 2026/1395 suspension: back to the reduced duty of this Regulation.
#guard effectiveDuty ⟨true, true⟩ milledLot == 7259
-- After removal from EBA (Art. 17(2) of 2026/1395).
#guard effectiveDuty ⟨false, false⟩ huskedLot == 2816
-- Art. 34(2) of 2026/1395: a 5 % share escapes the rice mechanism, 7 % does not.
#guard riceMechanismCanApply 50 1000 == false
#guard riceMechanismCanApply 70 1000 == true
-- Art. 34(1) of 2026/1395: 45 % above the reference volume triggers it, 44 % does not.
#guard riceThresholdExceeded 145000 100000 == true
#guard riceThresholdExceeded 144000 100000 == false
-- Art. 17(2) of 2026/1395: graduation on 24 November 2026, EBA until at least 24 November 2029.
#guard ebaEarliestRemoval ⟨2026, 11, 24⟩ == ⟨2029, 11, 24⟩

-- Art. 4(2): periods of the delegation.
#guard currentPeriod ⟨2015, 1, 1⟩ == 1
#guard currentPeriod ⟨2019, 5, 28⟩ == 2
#guard currentPeriod ⟨2026, 12, 25⟩ == 3
#guard periodEnd 2 == ⟨2024, 5, 28⟩
-- Art. 4(3): revocation published on 10 March 2025 takes effect on 11 March 2025.
#guard revocationEffect ⟨2025, 3, 10⟩ none == ⟨2025, 3, 11⟩
-- Art. 4(5): notified 1 March 2027, no objection: in force after 1 May 2027, not before.
#guard delegatedActInForce ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ false false false false == true
#guard delegatedActInForce ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ false false false false == false
-- Art. 4(5): extended period: still not in force on 2 May 2027.
#guard delegatedActInForce ⟨2027, 3, 1⟩ ⟨2027, 5, 2⟩ true false false false == false
-- Art. 4(4): simultaneous notification.
#guard notifiedProperly ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ == true

-- Arts. 1(3), 5: procedures.
#guard procedure .suspension == .withoutCommittee
#guard procedure .securityAmount == .examination
-- Art. 6(3): chair's decision alone ends the written procedure.
#guard writtenProcedureTerminated true 0 27 == true
#guard writtenProcedureTerminated false 7 27 == true

-- Art. 7, Annex: correlation table.
#guard correlation .art2_1 == "Article 1(2)"
#guard oldRegulationApplies ⟨2014, 5, 27⟩ == true

end EuLaw.Trade.BangladeshRice2014Tests
