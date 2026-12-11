import EuLawLean.Procurement.Concessions

/-!
# Directive 2014/23/EU: concrete cases

Realistic concessions run through the model of `EuLaw.Procurement.Concessions`: classification
(Art. 5(1)), threshold and value (Arts. 8 and 9, 2026-2027 threshold of Delegated Regulation
2025/2151), exclusions (Arts. 10 to 17), remedies (Arts. 46 and 47), duration (Art. 18), notices
and time limits (Arts. 31, 32, 39 with Regulation 1182/71), award (Arts. 37, 38, 41),
subcontracting (Art. 42), modification (Art. 43) and termination (Art. 44). Holidays are
illustrative (25, 26 December, 1 January).
-/

namespace EuLaw.Procurement.Concessions.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.Concessions

def holidays : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

/-! ## Dates and threshold (Arts. 8, 9, 51, 54) -/

#guard entryIntoForce == ⟨2014, 4, 17⟩
#guard !appliesFrom ⟨2014, 4, 16⟩
#guard appliesFrom ⟨2014, 4, 17⟩
#guard transpositionDeadline == ⟨2016, 4, 18⟩
#guard thresholdAt ⟨2026, 12, 11⟩ == some 5404000
#guard thresholdAt ⟨2025, 6, 30⟩ == some 5538000
#guard thresholdAt ⟨2028, 1, 1⟩ == none
-- EUR 5 450 000 is covered in 2026 but was not in 2025.
#guard inScope threshold2026 5450000
#guard !inScope threshold2024 5450000

/-! ## Classification (Art. 5(1)) -/

-- An underground car park: the operator collects parking fees (demand risk).
#guard classify { kind := .services } == .concession .services
-- An availability-payment hospital PPP: fixed payments, no demand or supply risk.
#guard classify { kind := .works, demandRisk := false } == .publicContract
-- A motorway with a minimum revenue guarantee covering investments and costs.
#guard classify { kind := .works, recoupGuaranteed := true } == .publicContract
-- Drinking water with regulated tariffs and compulsory connection (WAZV Gotha, C-206/08).
#guard classify { kind := .services, riskLimitedFromOutset := true } == .concession .services
-- A beach kiosk authorisation on State-owned land (Promoimpresa, C-458/14).
#guard classify { kind := .services, entrustsWorksOrServices := false } == .outside
-- Art. 7(4): 51 % of the capital presumes dominant influence; 50 % alone does not.
#guard dominantInfluencePresumed 5100 4000 2 7
#guard !dominantInfluencePresumed 5000 5000 3 7
#guard dominantInfluencePresumed 0 0 4 7

/-! ## Value (Art. 8) -/

-- A 15-year car park concession: parking fees EUR 12 000 000, municipal subsidy
-- EUR 1 500 000, a five-year extension option EUR 2 000 000.
def carPark : Estimate :=
  { userFees := 12000000, publicPayments := 1500000, options := [2000000] }
#guard carPark.value == 15500000
#guard covered threshold2026 carPark.value carPark.value
-- A kiosk network estimated at EUR 4 800 000 and awarded at EUR 5 900 000 (23 % more):
-- the award value counts, and it is above the threshold.
#guard validValue 4800000 5900000 == 5900000
#guard covered threshold2026 4800000 5900000
-- Awarded at EUR 5 700 000 (18.75 % more): the estimate stays valid, outside.
#guard !covered threshold2026 4800000 5700000
-- Three cycle-hire lots of EUR 2 000 000 for one city: covered together.
#guard lotCovered threshold2026 [2000000, 2000000, 2000000] false 2000000

/-! ## Exclusions and remedies (Arts. 10 to 17, 25, 46, 47) -/

-- A drinking-water network concession of a municipal utility (Art. 12(1)(a)).
def waterNet : Facts := { kind := .services, awarder := .publicEntity, water := some .network }
#guard grounds waterNet == [.art12]
#guard remedies waterNet false == none
-- An irrigation project with 25 % drinking water is excluded, with 15 % it is not.
#guard (WaterSubject.hydraulic 25 100).excluded
#guard !(WaterSubject.hydraulic 15 100).excluded
-- A port operator awards a concession to its affiliated undertaking (85 % group turnover).
def portGroup : List InHouse.YearActivity := [⟨850, 1000⟩, ⟨860, 1000⟩, ⟨840, 1000⟩]
#guard grounds { kind := .services, awarder := .publicUndertaking, affiliated := some portGroup }
  == [.art13]
-- The same award by a city (contracting authority): no Art. 13 exclusion.
def cityAffiliated : Facts :=
  { kind := .services, awarder := .contractingAuthority, affiliated := some portGroup }
#guard grounds cityAffiliated == []
-- A city awards a waste concession to its own company (Art. 17(1)).
def wasteInHouse : Facts :=
  { kind := .services, awarder := .contractingAuthority,
    publicPublic := some (.inHouse .sole InHouse.wasteCo .none) }
#guard excluded wasteInHouse
-- With a private minority shareholder: not excluded; review under Directive 89/665.
def wastePrivate : Facts :=
  { kind := .services, awarder := .contractingAuthority,
    publicPublic := some (.inHouse .sole InHouse.wasteCo .other) }
#guard !excluded wastePrivate
#guard remedies wastePrivate false == some .dir89_665
-- A lottery service concession on the basis of an exclusive right (Art. 10(9)).
#guard grounds { kind := .services, awarder := .contractingAuthority, lottery := true } == [.art10]
-- A port authority concession not excluded: review under Directive 92/13.
#guard remedies { kind := .works, awarder := .publicEntity } false == some .dir92_13
-- Joint venture of two energy companies for five years, members bound for five years.
def energyJV (years : Nat) : Facts :=
  { kind := .works, awarder := .publicUndertaking, jointVenture := some ⟨true, years, years⟩ }
#guard grounds (energyJV 5) == [.art14]
#guard grounds (energyJV 2) == []
-- Set up for ten years with members bound for three: not within Art. 14 on the reading used.
def energyJV10 : Facts :=
  { kind := .works, awarder := .publicUndertaking, jointVenture := some ⟨true, 10, 3⟩ }
#guard grounds energyJV10 == []
-- Research services that the authority does not wholly remunerate: outside (Art. 25).
#guard !rdCovered true true false
#guard standstillDays true == 10
#guard standstillDays false == 15

/-! ## Duration (Art. 18) -/

-- A 4-year cafeteria concession: no justification needed.
#guard (Duration.mk (some 48) 0).ok
-- A 35-year motorway concession with a recoupment time of 30 years: too long.
#guard !(Duration.mk (some 420) 360).ok
-- A 25-year one: lawful.
#guard (Duration.mk (some 300) 360).ok
#guard !(Duration.mk none 600).ok

/-! ## Notices and time limits (Arts. 31, 32, 39) -/

#guard noticeRequired false none false false == .concessionNotice
#guard noticeRequired true none false false == .priorInformation
#guard noticeRequired false (some .art) false false == .none
#guard noticeRequired false (some .exclusiveRight) true false == .none
#guard noticeRequired false none false true == .none
-- Concession notice sent Friday 18 December 2026; applications (without tenders) in 30 days:
-- Sunday 17 January 2027, so Monday 18 January 2027.
#guard minDays (.applications false) true == 30
#guard TimeLimits.earliestDeadlineDate holidays ⟨2026, 12, 18⟩ 30 == ⟨2027, 1, 18⟩
#guard compliant holidays (.applications false) {} ⟨2026, 12, 18⟩ ⟨2027, 1, 18⟩
#guard !compliant holidays (.applications false) {} ⟨2026, 12, 18⟩ ⟨2027, 1, 15⟩
-- Invitation to submit initial tenders sent Monday 1 March 2027, electronic submission:
-- 17 days, Thursday 18 March 2027.
#guard minDays .initialTenders true == 17
#guard compliant holidays .initialTenders { electronic := true } ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩
#guard !compliant holidays .initialTenders {} ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩
-- With a site visit, 18 March is not enough; 19 March is.
#guard !compliant holidays .initialTenders { electronic := true, siteVisit := true }
  ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩
#guard compliant holidays .initialTenders { electronic := true, siteVisit := true }
  ⟨2027, 3, 1⟩ ⟨2027, 3, 19⟩
-- Award on Monday 4 January 2027: award notice by Sunday 21 February, so Monday 22 February.
#guard Date.ofDays (awardNoticeDeadline holidays ⟨2027, 1, 4⟩) == ⟨2027, 2, 22⟩
-- Additional information for a 18 March deadline: by 12 March.
#guard Date.ofDays (lastInfoDay ⟨2027, 3, 18⟩) == ⟨2027, 3, 12⟩
-- Reordering criteria published in the notice: a new notice (30 days).
#guard reorderStage true == .applications true

/-! ## Award (Arts. 37, 38, 41) -/

def alpha : Tender := { name := "Alpha", score := 780 }
def beta : Tender := { name := "Beta", score := 850 }
-- Gamma scores best but was convicted of corruption and has not self-cleaned.
def gamma : Tender := { name := "Gamma", score := 910, excluded := true }
-- Delta fails the minimum requirements.
def delta : Tender := { name := "Delta", score := 990, meetsMinimum := false }
#guard (winner [alpha, beta, gamma, delta]).map (·.name) == some "Beta"
#guard (winner [gamma, delta]).map (·.name) == none
#guard criteriaValid [⟨50, true, true, true⟩, ⟨30, true, true, true⟩, ⟨20, true, true, true⟩]
-- Criteria not in descending order of importance.
#guard !criteriaValid [⟨30, true, true, true⟩, ⟨50, true, true, true⟩]
-- A criterion not linked to the subject matter.
#guard !criteriaValid [⟨60, true, false, true⟩, ⟨40, true, true, true⟩]
#guard negotiationLawful ⟨1, [60, 40], [7]⟩ ⟨1, [60, 40], [7]⟩
#guard !negotiationLawful ⟨1, [60, 40], [7]⟩ ⟨1, [50, 50], [7]⟩
#guard mustExclude .contractingAuthority .conviction false false false
#guard !mustExclude .contractingAuthority .conviction true false false
#guard !mustExclude .publicUndertaking .conviction false false false
#guard maxExclusionYears .conviction == some 5
#guard maxExclusionYears .discretionary == some 3

/-! ## Subcontracting (Art. 42) -/

#guard subcontractorInfoRequired .works false false
#guard !subcontractorInfoRequired .services false false
#guard subcontractorInfoRequired .services true false
#guard !subcontractorInfoRequired .works false true
#guard mustReplaceSubcontractor true .conviction
#guard !mustReplaceSubcontractor true .discretionary

/-! ## Modification and termination (Arts. 43, 44) -/

-- A EUR 400 000 000 motorway concession of a regional authority, indexed to EUR 420 000 000.
def motorway : Concession :=
  { kind := .works, awarder := .contractingAuthority, initialValue := 400000000,
    indexedValue := some 420000000 }
-- A new interchange of EUR 5 000 000: below the threshold and 10 %: de minimis.
#guard allowed threshold2026 motorway (.deMinimis [5000000] false)
-- EUR 5 500 000: above the threshold, so not de minimis.
#guard !allowed threshold2026 motorway (.deMinimis [5500000] false)
-- Unforeseen tunnel works of EUR 200 000 000 (under 50 % of 420 000 000): allowed, with a notice.
#guard allowed threshold2026 motorway (.unforeseen true false 200000000)
#guard Modification.needsNotice (.unforeseen true false 200000000)
-- EUR 215 000 000 exceeds 50 %: new procedure.
#guard needsNewProcedure threshold2026 motorway (.unforeseen true false 215000000)
-- The same works for a port authority (contracting entity): no cap.
#guard allowed threshold2026 { motorway with awarder := .publicEntity }
  (.unforeseen true false 215000000)
-- Without indexation clause, 2 % average inflation: reference 408 000 000.
#guard ({ motorway with indexedValue := none, inflationBp := 200 } : Concession).reference
  == 408000000
-- A toll increase in favour of the concessionaire not provided for: substantial.
#guard !allowed threshold2026 motorway (.notSubstantial false false true false false)
#guard mayTerminate { unlawfulModification := true }
#guard mayTerminate { groundAtAward := some .conviction }
#guard !mayTerminate { groundAtAward := some .discretionary }
#guard mayTerminate { infringementFound := true }

end EuLaw.Procurement.Concessions.Tests
