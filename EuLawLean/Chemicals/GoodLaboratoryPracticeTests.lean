import EuLawLean.Chemicals.GoodLaboratoryPractice

/-!
# Directive 2004/10/EC (GLP): tests

The laboratories, studies, persons and dates are invented; the REACH endpoints are those of
`EuLaw.Chemicals.REACH.Registration`. Holidays only where stated.
-/

namespace EuLaw.Chemicals.GLP.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Chemicals.GLP
open EuLaw.Chemicals.REACH.Registration

/-! ## Dates (Arts. 6 and 7, Annex II) -/

#guard inForce == ⟨2004, 3, 11⟩
#guard dir87_18Repealed == ⟨2004, 3, 11⟩
#guard transpositionDeadline .dir87_18 == ⟨1988, 6, 30⟩
#guard transpositionDeadline .dir1999_11 == ⟨1999, 9, 30⟩

-- Annex III correlation table.
#guard correlation (.art 3) == some (.art 3)
#guard correlation (.art 6) == none
#guard correlation (.art 7) == some (.art 8)
#guard correlation .annex == some .annexI

/-! ## Art. 1 with REACH Art. 13(4) and CLP Art. 8 -/

-- REACH endpoints from Annexes VII to X: acute oral toxicity (8.5.1), short-term fish toxicity
-- (9.1.3), flash-point (7.9).
def acuteOral : Endpoint := ⟨"8.5.1", "Acute toxicity, oral"⟩
def fishToxicity : Endpoint := ⟨"9.1.3", "Short-term toxicity on fish"⟩
def flashPoint : Endpoint := ⟨"7.9", "Flash-point"⟩
#guard endpointKind acuteOral == .toxicological
#guard endpointKind fishToxicity == .ecotoxicological
#guard endpointKind flashPoint == .physChem
#guard art1Applies (.reach (endpointKind acuteOral)) ⟨2026, 12, 11⟩
#guard art1Applies (.reach (endpointKind fishToxicity)) ⟨2026, 12, 11⟩
#guard !art1Applies (.reach (endpointKind flashPoint)) ⟨2026, 12, 11⟩

-- Every toxicological and ecotoxicological endpoint of Annex VIII is caught.
#guard (annexEndpoints .VIII).all (fun e => endpointKind e == .physChem || art1Applies (.reach (endpointKind e)) ⟨2026, 12, 11⟩)

-- Directive 67/548: caught in 2010, not after its repeal on 1 June 2015.
#guard art1Applies .dir67_548 ⟨2010, 5, 3⟩
#guard art1Applies .dir67_548 ⟨2015, 5, 31⟩
#guard !art1Applies .dir67_548 ⟨2015, 6, 1⟩
-- Before the entry into force (11 March 2004) nothing is caught; REACH tests from 1 June 2008.
#guard !art1Applies .dir67_548 ⟨1990, 1, 1⟩
#guard !art1Applies .clpToxEcotox ⟨2004, 3, 10⟩
#guard art1Applies .clpToxEcotox ⟨2004, 3, 11⟩
#guard !art1Applies (.reach .toxicological) ⟨2008, 5, 31⟩
#guard art1Applies (.reach .toxicological) ⟨2008, 6, 1⟩

-- CLP: new toxicity test caught, physical hazard test not.
#guard art1Applies .clpToxEcotox ⟨2026, 12, 11⟩
#guard !art1Applies .clpPhysical ⟨2026, 12, 11⟩
-- Another Union provision: only for safety evaluation (Art. 1(2)).
#guard art1Applies (.otherUnionGLP true) ⟨2026, 12, 11⟩
#guard !art1Applies (.otherUnionGLP false) ⟨2026, 12, 11⟩

-- REACH Art. 13(4): an equivalent recognised standard also suffices.
#guard reachArt13_4Met false true
#guard !reachArt13_4Met false false

/-! ## Art. 2: certification -/

def certifiedSub : Submission := ⟨.reach .toxicological, ⟨2026, 3, 2⟩, true⟩
def uncertifiedSub : Submission := ⟨.reach .toxicological, ⟨2026, 3, 2⟩, false⟩
def physSub : Submission := ⟨.clpPhysical, ⟨2026, 3, 2⟩, false⟩
#guard art2Satisfied certifiedSub
#guard !art2Satisfied uncertifiedSub
#guard art2Satisfied physSub

/-! ## Art. 3: verification -/

def fullVerification : Verification := ⟨true, true, true, true⟩
-- No authority notified to the Commission.
def noAuthority : Verification := ⟨true, true, true, false⟩
#guard art3Compliant fullVerification
#guard !art3Compliant noAuthority

/-! ## Arts. 3a and 4 -/

#guard procedureFor .annexIAdaptation == .regulatoryWithScrutiny
#guard procedureFor .technicalAdaptation == .regulatoryWithScrutiny

/-! ## Art. 5: free movement and safeguard -/

def shielded : MarketCase := ⟨true, true⟩
def nonConforming : MarketCase := ⟨true, false⟩
def evidenced : SafeguardCase := ⟨true, true, true⟩
def suspicionOnly : SafeguardCase := ⟨false, true, true⟩
#guard !notBarredByArt5 shielded suspicionOnly .otherImpediment
#guard notBarredByArt5 shielded evidenced .provisionalProhibition
#guard notBarredByArt5 shielded evidenced .specialConditions
#guard !notBarredByArt5 shielded evidenced .definitiveProhibition
-- Outside the shield (laboratory not conforming), Art. 5(1) does not bar the measure.
#guard notBarredByArt5 nonConforming suspicionOnly .otherImpediment

-- Commission informed on Monday 2 March 2026: six weeks end on Monday 13 April 2026.
def notice : SafeguardNotice := ⟨⟨2026, 3, 2⟩, true, true⟩
#guard noticeComplete notice
#guard consultationDeadline [] notice == (⟨2026, 4, 13⟩ : Date).toDays
-- With 13 April 2026 a public holiday, the deadline moves to 14 April.
#guard consultationDeadline [⟨2026, 4, 13⟩] notice == (⟨2026, 4, 14⟩ : Date).toDays

-- Maintaining the safeguard.
#guard maintainable .pending ⟨2026, 6, 1⟩ == some true
#guard maintainable (.adaptations ⟨2026, 9, 1⟩) ⟨2026, 8, 31⟩ == some true
#guard maintainable (.adaptations ⟨2026, 9, 1⟩) ⟨2026, 9, 1⟩ == some false
#guard maintainable .otherMeasures ⟨2026, 9, 1⟩ == none

/-! ## Annex I: scope and structure -/

#guard principlesApply true false
#guard !principlesApply true true
#guard glpSections.length == 10
#guard testSiteDuties == [.a, .b, .c, .d, .e, .f, .h, .k, .l, .m, .n, .p, .q]
#guard !delegableToPI .approveFinalReport
#guard delegableToPI .superviseDelegatedPhase
#guard requiresAmendment .correction
#guard !requiresAmendment .reformatting

/-! ## Annex I: a 28-day oral toxicity study -/

-- Study director 1, personnel 2 and 3, QA 9. Plan signed 5 January 2026, dosing 12 January to
-- 9 February, final report signed 20 April 2026.
def study28d : Study :=
  { studyDirector := 1, sdDesignatedBeforeInitiation := true, personnel := [2, 3],
    qaPersonnel := [9], initiation := some ⟨2026, 1, 5⟩, qaVerifiedPlan := true,
    experimentalStart := ⟨2026, 1, 12⟩, experimentalCompletion := ⟨2026, 2, 9⟩,
    completion := some ⟨2026, 4, 20⟩, reportHeadings := allReportHeadings,
    sampleRetained := true, archived := true }
#guard studyCompliant study28d

-- A technician who also does QA on the same study (2.1.3).
def qaConflict : Study := { study28d with qaPersonnel := [3] }
#guard !qaIndependent qaConflict
#guard !studyCompliant qaConflict
#guard art1Satisfied (.reach .toxicological) ⟨2026, 1, 12⟩ study28d
#guard !art1Satisfied (.reach .toxicological) ⟨2026, 1, 12⟩ qaConflict
#guard art1Satisfied .clpPhysical ⟨2026, 1, 12⟩ qaConflict

-- Dosing started before the plan was signed (8.1.1).
def earlyStart : Study := { study28d with experimentalStart := ⟨2026, 1, 2⟩ }
#guard !studyCompliant earlyStart

-- Final report without the QA statement (9.2(4)).
def noQaStatement : Study := { study28d with reportHeadings := [.identification, .sponsorFacility, .dates, .materialsMethods, .results, .storage] }
#guard !studyCompliant noQaStatement

-- No retained sample: fine only for a short-term study (6.2.6).
def noSample : Study := { study28d with sampleRetained := false }
#guard !studyCompliant noSample
#guard studyCompliant { noSample with shortTerm := true }

-- A principal investigator in a single-site study (2.2(7)).
def piSingleSite : Study := { study28d with principalInvestigators := [4] }
#guard !studyCompliant piSingleSite
#guard studyCompliant { piSingleSite with multisite := true }

/-! ## Changes to the study plan (8.1.2) -/

#guard classifyChange true false == none
#guard classifyChange true true == some .amendment
#guard classifyChange false true == some .deviation
def piAck : ChangeDoc := { describedExplained := true, dated := true, byPI := true, withRawData := true }
#guard changeDocumented .deviation piAck
def piAmend : ChangeDoc := { justified := true, dated := true, byPI := true, withPlan := true }
#guard !changeDocumented .amendment piAmend
#guard changeDocumented .amendment { piAmend with bySD := true }
#guard rawDataChangeOk ⟨true, true, true, true⟩
#guard !rawDataChangeOk ⟨false, true, true, true⟩

/-! ## Archives (10.1 and 10.4) -/

#guard allArchiveItems.length == 7
-- Retention until 31 December 2035; specimens disposed of in 2030 without justification.
#guard !disposalCompliant ⟨2030, 6, 1⟩ (some ⟨2035, 12, 31⟩) false false
#guard disposalCompliant ⟨2030, 6, 1⟩ (some ⟨2035, 12, 31⟩) true false
#guard disposalCompliant ⟨2036, 1, 2⟩ (some ⟨2035, 12, 31⟩) false false
#guard !disposalCompliant ⟨2030, 6, 1⟩ none false false
#guard custodian true false == .sponsor
#guard custodian true true == .legalSuccessor
#guard custodian false false == .testFacility

end EuLaw.Chemicals.GLP.Tests
