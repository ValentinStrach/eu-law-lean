import EuLawLean.Environment.AirQualityResponse

/-! # Directive (EU) 2024/2881, Arts. 13, 15 to 19 -/

namespace EuLaw.Environment.AmbientAir

open EuLaw.Time

#guard !naturalException false false true
#guard naturalException true false false
#guard !naturalException true true false
#guard naturalException true true true
#guard section1Excess .pm10 .limit false true == (true, false)
#guard section1Excess .pm10 .limit true false == (false, false)
#guard section1Excess .pm25 .limit false true == (true, true)
#guard section1Excess .arsenic .target true false == (true, true)

#guard !withinPower .so2 (.localConditions .climate) ⟨2032, 1, 1⟩
#guard !withinPower .arsenic .projections ⟨2035, 1, 1⟩
#guard withinPower .bap .projections ⟨2035, 1, 1⟩
#guard !withinPower .benzene .projections ⟨2035, 1, 2⟩
#guard !withinPower .pm10 .projections ⟨2030, 1, 1⟩
#guard withinPower .pm25 (.localConditions .heating) ⟨2040, 1, 1⟩
#guard !withinPower .pm25 (.localConditions .heating) ⟨2040, 1, 2⟩
#guard withinPower .no2 (.lastExtension ⟨2033, 5, 1⟩) ⟨2035, 5, 1⟩
#guard !withinPower .no2 (.lastExtension ⟨2033, 5, 1⟩) ⟨2035, 5, 2⟩
#guard !withinPower .no2 (.lastExtension ⟨2036, 1, 1⟩) ⟨2037, 1, 1⟩
#guard !withinPower .no2 (.lastExtension ⟨2035, 1, 1⟩) ⟨2035, 1, 1⟩

private def file : RoadmapEvidence :=
  ⟨⟨2028, 12, 31⟩, true, true, true, true, true, true, false, false⟩

#guard documented .projections file
#guard !documented .projections { file with firstAdopted := ⟨2029, 1, 1⟩ }
#guard !documented .projections { file with additionalFunding := false }
#guard !documented (.lastExtension ⟨2035, 1, 1⟩) file
#guard documented (.lastExtension ⟨2035, 1, 1⟩)
  { file with implementationOrSteps := true, failedProjectionAnalysis := true }
#guard continuing ⟨2034, 12, 31⟩ true true false true
#guard !continuing ⟨2035, 1, 1⟩ true true false true
#guard reportAnniversary 0 == ⟨2031, 6, 30⟩
#guard reportAnniversary 2 == ⟨2036, 6, 30⟩
#guard notificationBy .projections == ⟨2029, 1, 31⟩
#guard notificationBy (.lastExtension ⟨2035, 1, 1⟩) == ⟨2034, 1, 31⟩
#guard objectionBy [] ⟨2029, 1, 31⟩ == ⟨2029, 10, 31⟩
#guard !deemedSatisfied [] ⟨2029, 1, 31⟩ ⟨2029, 10, 31⟩ none
#guard deemedSatisfied [] ⟨2029, 1, 31⟩ ⟨2029, 11, 1⟩ none
#guard !deemedSatisfied [] ⟨2029, 1, 31⟩ ⟨2029, 11, 1⟩ (some ⟨2029, 10, 31⟩)
#guard !deemedSatisfied [⟨2029, 10, 31⟩] ⟨2029, 1, 31⟩ ⟨2029, 11, 1⟩ none

#guard response .section1Roadmap 2025 false false false == .outsideWindow
#guard response .section1Roadmap 2026 false true true == .establish
#guard response .section1Roadmap 2029 true false false == .mayRefrainWithReasons
#guard response .ozoneRoadmap 2030 false false false == .outsideWindow
#guard response .ozoneRoadmap 2028 false true true == .mayRefrainWithReasons
#guard response .ozonePlan 2031 true false true == .establish
#guard response .ozonePlan 2031 false true false == .establish
#guard response .ozonePlan 2031 false true true == .mayRefrainWithReasons
#guard response .exposurePlan 2030 true true true == .establish
#guard response .section1Plan 2030 true true true == .establish
#guard establishBy 2026 == ⟨2028, 12, 31⟩
#guard endExcessBy 2030 == ⟨2034, 12, 31⟩
#guard updateBy (establishBy 2026) [2029, 2030] == none
#guard updateBy (establishBy 2026) [2029, 2030, 2031] == some ⟨2033, 12, 31⟩
#guard communicateBy [] ⟨2028, 12, 31⟩ == ⟨2029, 2, 28⟩
#guard stricterMeasureBy [] ⟨2028, 12, 31⟩ == ⟨2029, 4, 2⟩

#guard response .section1Plan 2030 false false false true == .checkAndStrengthenRoadmap
#guard response .ozonePlan 2030 false false true true == .checkAndStrengthenRoadmap
#guard response .exposurePlan 2030 false false true true == .establish
#guard shortTermCommunicationBy [] ⟨2028, 12, 31⟩ == ⟨2029, 12, 31⟩

end EuLaw.Environment.AmbientAir
