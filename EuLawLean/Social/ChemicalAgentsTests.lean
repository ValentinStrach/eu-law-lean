import EuLawLean.Social.ChemicalAgents

/-!
# Tests: Directive 98/24/EC, chemical agents at work

Concrete cases checked at build time. The workplaces, workers and measurements are invented
illustrations, not the law or practice of any Member State.
-/

namespace EuLaw.Social.ChemicalAgentsTests

open EuLaw.Time
open EuLaw.Social.ChemicalAgents

-- Art. 2(b): a solvent meeting a CLP health hazard criterion, not yet classified by its supplier.
def solvent : Agent := ⟨"toluene", [.health, .physical], false, false, false⟩
-- Art. 2(b)(iii): welding fume without classification but with a risk from the way it is produced.
def weldingFume : Agent := ⟨"welding fume", [], false, true, false⟩
-- Art. 2(b)(iii): a diisocyanate hardener with an Annex I limit value.
def hardener : Agent := ⟨"MDI hardener", [], false, false, true⟩
-- An agent meeting only an aquatic hazard criterion.
def aquatic : Agent := ⟨"aquatic only", [.environmental], true, false, false⟩

#guard solvent.isHazardous
#guard weldingFume.isHazardous
#guard hardener.isHazardous
#guard !aquatic.isHazardous

-- Annexes I and II: lead before and after Directive 2024/869.
#guard unionLimit .inorganicLead .eightHours ⟨2010, 6, 1⟩ == some 150
#guard unionLimit .inorganicLead .eightHours ⟨2026, 6, 1⟩ == some 30
#guard annexValue .inorganicLead .eightHours ⟨2010, 6, 1⟩ == some 150
#guard annexValue .inorganicLead .eightHours ⟨2026, 6, 1⟩ == none
#guard annexValue .inorganicLead .biological ⟨2024, 4, 7⟩ == some 700
#guard annexValue .inorganicLead .biological ⟨2024, 4, 8⟩ == none
#guard unionLimit .inorganicLead .biological ⟨2027, 3, 1⟩ == some 300
#guard unionLimit .inorganicLead .biological ⟨2030, 3, 1⟩ == some 150
#guard unionLimit .inorganicLead .shortTerm ⟨2030, 3, 1⟩ == none
-- Before entry into force of the Directive, nothing is modelled.
#guard unionLimit .inorganicLead .eightHours ⟨1997, 1, 1⟩ == none

-- Annex I: diisocyanates, transitional and final values.
#guard unionLimit .diisocyanates .eightHours ⟨2023, 1, 1⟩ == none
#guard unionLimit .diisocyanates .eightHours ⟨2024, 4, 8⟩ == some 10
#guard unionLimit .diisocyanates .shortTerm ⟨2028, 12, 31⟩ == some 20
#guard unionLimit .diisocyanates .eightHours ⟨2029, 1, 1⟩ == some 6
#guard annexValue .diisocyanates .shortTerm ⟨2029, 1, 1⟩ == some 12
#guard unionLimit .diisocyanates .biological ⟨2029, 1, 1⟩ == none

-- Art. 3(5): a national binding value of 5 ug NCO/m3 is valid; 8 is not after 2028.
#guard nationalValid .binding 6 5
#guard !nationalValid .binding 6 8
#guard nationalValid .indicative 6 8

-- Art. 4: a spray-painting workshop starting a new line with the hardener and the solvent.
def workshop : Workplace := ⟨[solvent, hardener, aquatic], true⟩
def fullAssessment : Assessment :=
  ⟨["toluene", "MDI hardener"], allFactors, true, true⟩
def partialAssessment : Assessment :=
  ⟨["toluene"], allFactors, true, true⟩

#guard applies workshop
#guard assessmentComplete workshop fullAssessment
-- Art. 4(4): the combined risk must include the hardener.
#guard !assessmentComplete workshop partialAssessment
#guard mayCommence workshop (some fullAssessment) true
#guard !mayCommence workshop (some fullAssessment) false
#guard !mayCommence workshop none true
#guard mustUpdate false true

-- Art. 5(4): a laboratory with small quantities and sufficient general measures.
#guard !specificMeasuresApply true true true
#guard specificMeasuresApply true false true

-- Art. 6(2): no substitute exists, local exhaust ventilation does not prevent exposure.
def noSubstitute : Situation := ⟨false, false, false⟩
#guard measures noSubstitute == [.engineering, .collective, .individual]
-- A water-based substitute that removes the risk.
def waterBased : Situation := ⟨true, true, false⟩
#guard measures waterBased == [.substitution]
-- A less hazardous substitute, then ventilation preventing exposure: no PPE needed.
def lessHazardous : Situation := ⟨true, false, true⟩
#guard measures lessHazardous == [.substitution, .engineering, .collective]

-- Art. 6(4) and (5).
#guard measurementRequired false true false
#guard !measurementRequired true true true
#guard mustRemedyImmediately ((unionLimit .diisocyanates .eightHours ⟨2029, 6, 1⟩).getD 0) 7
#guard physChemMeasures false == [.avoidIgnitionSources, .mitigateEffects]

-- Art. 7: a spill in the mixing room.
#guard mayBeInAffectedArea true true
#guard !mayBeInAffectedArea false true
#guard !mayBeInAffectedArea true false
#guard (ActionPlan.mk true true true true true).complete
#guard !(ActionPlan.mk true false true true true).complete

-- Art. 8.
#guard (Information.mk true true true true true).complete
#guard containerCompliant false true
#guard !containerCompliant false false

-- Art. 9 and Annex III: benzidine.
#guard prohibitedPresence .benzidine .asSuch
#guard !prohibitedPresence .benzidine (.inOtherAgent 999)
#guard prohibitedPresence .benzidine (.inOtherAgent 1000)
#guard !prohibitedPresence .benzidine (.inWaste 500)
#guard !lawfulUse .benzidine .asSuch none true true
#guard lawfulUse .benzidine .asSuch (some .researchAndTesting) true false
#guard lawfulUse .naphthylamine2 .asSuch (some .intermediates) true true
#guard !lawfulUse .naphthylamine2 .asSuch (some .eliminationOfByProducts) false true
#guard derogationInfo.length == 6
#guard Prohibited.benzidine.cas == "92-87-5"

-- Art. 10(1): compulsory surveillance of lead work in 2015, none under Annex II in 2027.
def notAppropriate : SurveillanceFacts := ⟨true, true, false, true, true⟩
def appropriateFacts : SurveillanceFacts := ⟨true, true, true, true, true⟩
#guard surveillanceRequired ⟨2015, 3, 1⟩ (some .inorganicLead) notAppropriate true
#guard !surveillanceRequired ⟨2027, 3, 1⟩ (some .inorganicLead) notAppropriate true
#guard surveillanceRequired ⟨2027, 3, 1⟩ (some .inorganicLead) appropriateFacts true
#guard !surveillanceRequired ⟨2015, 3, 1⟩ (some .inorganicLead) appropriateFacts false

-- Art. 10(4): a battery recycler with 35 ug Pb/100 ml in 2027 (above 30) and in 2015 (below 70).
#guard bblvExceeded ⟨2027, 3, 1⟩ .inorganicLead 350
#guard !bblvExceeded ⟨2015, 3, 1⟩ .inorganicLead 350
#guard bblvExceeded ⟨2029, 3, 1⟩ .inorganicLead 200
#guard (consequences false (bblvExceeded ⟨2027, 3, 1⟩ .inorganicLead 350)).length == 5
#guard consequences false false == []

-- Annex IIIa of Directive 2004/37/EC: transitional band for historical exposure.
#guard mayContinueLeadWork ⟨2027, 3, 1⟩ 450 true true
#guard !mayContinueLeadWork ⟨2027, 3, 1⟩ 450 true false
#guard !mayContinueLeadWork ⟨2027, 3, 1⟩ 720 true true
#guard !mayContinueLeadWork ⟨2029, 3, 1⟩ 450 true true
#guard mayContinueLeadWork ⟨2029, 3, 1⟩ 250 true true
#guard mayContinueLeadWork ⟨2029, 3, 1⟩ 140 false false

-- Medical surveillance triggers for lead: 20 ug/m3 in air was below 75 and is above 15.
#guard !leadMedicalSurveillance ⟨2020, 1, 1⟩ 20 100 false none
#guard leadMedicalSurveillance ⟨2027, 1, 1⟩ 20 50 false none
#guard leadMedicalSurveillance ⟨2027, 1, 1⟩ 10 50 true none
#guard !leadMedicalSurveillance ⟨2027, 1, 1⟩ 10 40 true none
#guard leadMedicalSurveillance ⟨2027, 1, 1⟩ 10 40 true (some 30)
#guard !leadMedicalSurveillance ⟨2027, 1, 1⟩ 10 50 false none

-- Art. 10(3).
#guard mayAccess (.worker true)
#guard !mayAccess (.worker false)
#guard mayAccess .competentAuthority

-- Art. 12a(6): a delegated act notified on 15 November 2026.
#guard objectionEnd ⟨2026, 11, 15⟩ false == ⟨2027, 1, 15⟩
#guard objectionEnd ⟨2026, 11, 15⟩ true == ⟨2027, 3, 15⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard urgentActApplies false

-- Arts. 13, 14 and 16.
#guard inForce == ⟨1998, 5, 25⟩
#guard repealOfEarlierDirectives == ⟨2001, 5, 5⟩

end EuLaw.Social.ChemicalAgentsTests
