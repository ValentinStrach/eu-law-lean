import EuLawLean.Transport.AviationHarmonisation

/-!
# Regulation (EEC) No 3922/91: concrete cases

Operators, aircraft and exemptions are invented illustrations.
-/

namespace EuLaw.Transport.AviationHarmonisationTests

open EuLaw.Time EuLaw.Transport.AviationHarmonisation

-- Art. 14 and Art. 5: dates.
#guard inForce = ⟨1992, 1, 1⟩
#guard art5Timely ⟨1991, 12, 31⟩
#guard !art5Timely ⟨1992, 1, 1⟩
#guard easaEvaluationDeadline = ⟨2009, 1, 16⟩
#guard reg965Published.addDays 3 = reg965Application

-- Annexes: only Annex I is left in the consolidated text.
#guard Annex.inConsolidatedText .i
#guard !Annex.inConsolidatedText .ii
#guard !Annex.inConsolidatedText .iii

-- Art. 2(a) and Art. 1(2): operators and scope.
def irishCarrier : Operator := { kind := .communityAirCarrier }
def swissOnly : Operator := { kind := .other }
def frenchClub : Operator := { kind := .legalPersonEstablished }
def leasedFromUS : Operation := { operator := irishCarrier, registeredInMemberState := false }
def gibraltarFlight : Operation := { operator := irishCarrier, atGibraltar := true }

#guard applies false leasedFromUS
#guard !applies false { operator := swissOnly }
#guard applies false { operator := frenchClub }
#guard !applies false gibraltarFlight
#guard applies true gibraltarFlight

-- Art. 2(b) to (e) and Art. 7.
#guard Item.isProduct .propeller
#guard !Item.isProduct .component
#guard ({ technicalFindings := true, legalFindings := true } : Certification).mustBeRecognised
#guard !({ technicalFindings := true, legalFindings := false } : Certification).mustBeRecognised
#guard art6MayOperateElsewhere true true

-- Flight time rules (Art. 3(1), Art. 4(2), 965/2012 Art. 8 as replaced by 83/2014).
def a320Scheduled : FlightOperation := { mopsc := 180 }
def citationAirTaxi : FlightOperation := { scheduled := false, onDemand := true, mopsc := 8 }
def charter50 : FlightOperation := { scheduled := false, onDemand := true, mopsc := 50 }
def kingAirEMS : FlightOperation := { scheduled := false, mopsc := 0, emergencyMedicalService := true }
def caravanSinglePilot : FlightOperation := { mopsc := 9, singlePilot := true }
def hemsHelicopter : FlightOperation := { aircraft := .helicopter, mopsc := 0, emergencyMedicalService := true }
def privateFlight : FlightOperation := { commercialAirTransport := false, mopsc := 4 }

def today : Date := ⟨2026, 12, 11⟩

#guard citationAirTaxi.airTaxi
#guard !charter50.airTaxi
#guard !a320Scheduled.airTaxi
#guard ftlRules none a320Scheduled today = some .subpartFTL
#guard ftlRules none citationAirTaxi today = some .subpartQ
#guard ftlRules none charter50 today = some .subpartFTL
#guard ftlRules none kingAirEMS today = some .subpartQ
#guard ftlRules none caravanSinglePilot today = some .subpartQ
#guard ftlRules none hemsHelicopter today = some .national
#guard ftlRules none privateFlight today = some .outsideCAT
-- Before 18 February 2016 the scheduled A320 was still under Subpart Q.
#guard ftlRules none a320Scheduled ⟨2016, 2, 17⟩ = some .subpartQ
#guard ftlRules none a320Scheduled ⟨2016, 2, 18⟩ = some .subpartFTL
-- Before 965/2012 applies: not modelled.
#guard ftlRules none a320Scheduled ⟨2012, 10, 27⟩ = none
-- Art. 139(3) of 2018/1139, hypothetical date of application of new rules.
#guard ftlRules (some ⟨2028, 1, 1⟩) citationAirTaxi ⟨2027, 12, 31⟩ = some .subpartQ
#guard ftlRules (some ⟨2028, 1, 1⟩) citationAirTaxi ⟨2028, 1, 1⟩ = some .rules2018_1139
#guard ftlRules (some ⟨2028, 1, 1⟩) a320Scheduled ⟨2028, 1, 1⟩ = some .subpartFTL

-- Art. 8(1): safety measures.
def engineDirective : SafetyMeasure := { dueToCommonRules := true }
def operatorGrounding : SafetyMeasure := { dueToCommonRules := false }
#guard engineDirective.mustInformImmediately
#guard !operatorGrounding.mustInformImmediately
#guard operatorGrounding.outcome none = .stands
#guard engineDirective.outcome none = .pendingCommission
#guard engineDirective.outcome (some true) = .continuedAndRulesAmended
#guard engineDirective.outcome (some false) = .revoked

-- Art. 8(2): exemptions.
def ashCloud : Exemption := { ground := .unforeseenUrgent, granted := ⟨2026, 4, 15⟩, ends := ⟨2026, 5, 15⟩ }
def summerSeason : Exemption := { ground := .limitedDurationNeed, granted := ⟨2026, 6, 1⟩, ends := ⟨2026, 9, 30⟩ }
def exactlyTwoMonths : Exemption := { ground := .limitedDurationNeed, granted := ⟨2026, 6, 1⟩, ends := ⟨2026, 8, 1⟩ }
def repeatedShort : Exemption := { ashCloud with repeated := true }
def commercialConvenience : Exemption := { ground := .other, granted := ⟨2026, 6, 1⟩, ends := ⟨2026, 6, 2⟩ }

#guard !ashCloud.mustInform
#guard ashCloud.outcome none = .stands
#guard summerSeason.mustInform
#guard !exactlyTwoMonths.mustInform
#guard repeatedShort.mustInform
#guard summerSeason.outcome none = .pending
#guard summerSeason.outcome (some false) = .revokedAfterSafeguard
#guard summerSeason.outcome (some true) = .approved
#guard commercialConvenience.outcome none = .notAllowed

-- Art. 8(3): equivalent means.
def eqApproval : EquivalentApproval := { equivalentSafety := true, notified := some ⟨2026, 3, 10⟩ }
#guard initiationDeadline ⟨2026, 3, 10⟩ = ⟨2026, 6, 10⟩
#guard initiationDeadline ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩
#guard eqApproval.mayGrant (some true)
#guard !eqApproval.mayGrant none
#guard !({ eqApproval with nondiscriminatory := false } : EquivalentApproval).mayGrant (some true)

-- Art. 8(4): national flight time provisions.
def splitDuty : NationalFTLProvision := { point := .ops1105_6, derogating := true, adoptedAfterAnnexIII := true }
def maintainedRule : NationalFTLProvision := { point := .ops1115, derogating := true, adoptedAfterAnnexIII := false }
def otherPoint : NationalFTLProvision := { point := .other, derogating := true, adoptedAfterAnnexIII := false }
#guard !splitDuty.permitted false none
#guard splitDuty.permitted false (some true)
#guard maintainedRule.permitted false none
#guard maintainedRule.mustInform
#guard !otherPoint.permitted false (some true)
#guard !maintainedRule.permitted true none

-- Arts. 11, 12 and 12a: procedures and periods.
#guard Decision.procedure .art8_1 = .regulatory
#guard Decision.procedure .art8_2 = .safeguard
#guard Decision.procedure (.art11_1 true) = .urgency
#guard Decision.procedure .art11_2 = .scrutiny
#guard councilDeadline ⟨2026, 1, 31⟩ = ⟨2026, 4, 30⟩
#guard art12aPeriodMonths = 3

end EuLaw.Transport.AviationHarmonisationTests
