import EuLawLean.Migration.Screening

/-!
# Regulation (EU) 2024/1356 (screening): tests

Invented but realistic cases from the first months of application (from 12 June 2026), checked
with `#guard`: who is screened (Arts. 5 and 7), the time limits (Art. 8), the identification and
security checks (Arts. 14 to 16), the form (Art. 17) and the referral (Art. 18). Start dates of
the EU information systems below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.Screening.Tests

open EuLaw.Time EuLaw.Migration.Screening

/-! ## Dates (Arts. 24 and 25) -/

#guard entryIntoForce == ⟨2024, 6, 11⟩
#guard !applies ⟨2026, 6, 11⟩ && applies ⟨2026, 6, 12⟩ && applies ⟨2026, 12, 11⟩
#guard evaluation 0 == ⟨2031, 6, 12⟩ && evaluation 1 == ⟨2036, 6, 12⟩
#guard memberStateInput 1 == ⟨2035, 12, 12⟩ && implementationReport == ⟨2028, 6, 12⟩

/-! ## Art. 25: queries only to systems in operation (hypothetical start dates) -/

-- EES in operation from 12 October 2025; ETIAS not yet; the CIR from 1 May 2026.
def ops : Operation
  | .system .ees => some ⟨2025, 10, 12⟩
  | .system .sis => some ⟨2013, 4, 9⟩
  | .system .vis => some ⟨2011, 10, 11⟩
  | .system .ecrisTCN => none
  | .cir => some ⟨2026, 5, 1⟩
  | _ => none

#guard available ops (.system .ees) ⟨2026, 12, 11⟩
#guard !available ops (.system .etias) ⟨2026, 12, 11⟩ && !available ops .etiasWatchlist ⟨2026, 12, 11⟩
#guard available ops .europol ⟨2026, 12, 11⟩ && available ops .interpol ⟨2026, 12, 11⟩
#guard !available ops .cir ⟨2026, 4, 30⟩ && available ops .cir ⟨2026, 5, 1⟩

/-! ## Arts. 5 and 7: who is screened -/

-- A national of a visa-required country crossing the green border without a visa.
def walker : Person := { situation := .apprehendedCrossing }
#guard ground walker == some .crossing
-- Excluded from Eurodac registration under Art. 22(1) and (4) of Reg 2024/1358 for a reason
-- other than age: not screened under Art. 5(1)(a).
#guard ground { walker with biometricsNotRequiredNotAge := true } == none
-- Disembarked after a search and rescue operation in Lampedusa.
#guard ground { situation := .disembarked } == some .searchAndRescue
-- At a border crossing point without a visa: screened only if applying for protection.
#guard ground { situation := .atCrossingPoint } == none
#guard ground { situation := .atCrossingPoint, appliedForProtection := true } == some .borderApplication
-- Admitted on humanitarian grounds (Art. 6(5)(c) Reg 2016/399): screened only if applying.
#guard ground { situation := .atCrossingPoint, authorisedEntry := some .humanitarian } == none
def humanitarianApplicant : Person :=
  { situation := .atCrossingPoint, authorisedEntry := some .humanitarian, appliedForProtection := true }
#guard ground humanitarianApplicant == some .borderApplication
#guard ground { situation := .disembarked, authorisedEntry := some .transit } == none
-- Someone fulfilling the entry conditions is not screened at the border.
#guard ground { situation := .disembarked, meetsEntryConditions := true } == none
-- Within the territory: unauthorised crossing, never screened before.
#guard ground { situation := .inTerritory } == some .territory
#guard ground { situation := .inTerritory, alreadyScreened := true } == none
#guard ground { situation := .inTerritory, crossedUnauthorised := false } == none
-- Art. 7(2): sent back immediately to the neighbouring Member State, which screens.
#guard art7Screener true true == .receiving && art7Screener true false == .apprehending

-- Bridge with Regulation 2016/399: no visa where one is required, so the conditions fail.
def noVisa : SchengenBorders.Applicant :=
  { entry := ⟨2026, 12, 11⟩, departure := ⟨2026, 12, 20⟩, documentExpiry := some ⟨2030, 1, 1⟩,
    documentIssued := ⟨2022, 1, 1⟩, visaRequired := true }
#guard !entryConditionsMet noVisa && entryConditionsMet { noVisa with validVisa := true }
#guard authorisationOf noVisa (some .humanitarian) == some .humanitarian
#guard authorisationOf noVisa none == none
def bridged : Person :=
  { situation := .atCrossingPoint, meetsEntryConditions := entryConditionsMet noVisa,
    authorisedEntry := authorisationOf noVisa (some .humanitarian), appliedForProtection := true }
#guard ground bridged == some .borderApplication

/-! ## Arts. 4(2), 6 and 8(7) -/

#guard entryBarred .crossing && entryBarred .borderApplication && !entryBarred .territory
#guard returnDirectiveDuring .territory && !returnDirectiveDuring .searchAndRescue
#guard returnDetentionRules false && !returnDetentionRules true

/-! ## Art. 8(3) and (4): time limits -/

-- Apprehended on Monday 13 July 2026: the screening ends on Monday 20 July at the latest.
#guard lastDay .crossing false ⟨2026, 7, 13⟩ == ⟨2026, 7, 20⟩
-- Disembarked on 28 December 2026: the seven days run into 2027.
#guard lastDay .searchAndRescue false ⟨2026, 12, 28⟩ == ⟨2027, 1, 4⟩
-- Within the territory: three days from apprehension.
#guard lastDay .territory false ⟨2026, 9, 1⟩ == ⟨2026, 9, 4⟩
-- 80 hours at the border, Art. 22(1) and (4) of Reg 2024/1358 applies: four days.
#guard reduced .crossing true 80 && !reduced .crossing true 72 && !reduced .crossing false 80
#guard !reduced .searchAndRescue true 80
#guard lastDay .crossing (reduced .crossing true 80) ⟨2026, 7, 16⟩ == ⟨2026, 7, 20⟩
#guard maxDays .borderApplication true == 7 && maxDays .territory true == 3 && maxDays .crossing true == 4
-- Disembarked on Monday 7 September 2026: the last day is Monday 14 September on both readings.
#guard lastDay .searchAndRescue false ⟨2026, 9, 7⟩ == ⟨2026, 9, 14⟩
#guard lastDayRollover [] .searchAndRescue false ⟨2026, 9, 7⟩ == (Date.toDays ⟨2026, 9, 14⟩)
-- Apprehended on Sunday 6 September 2026 within the territory: Wednesday 9 September.
#guard lastDay .territory false ⟨2026, 9, 6⟩ == ⟨2026, 9, 9⟩
-- Apprehended on Wednesday 2 September within the territory: Saturday 5 September; the
-- roll-over reading (not retained) would give Monday 7 September.
#guard (Date.weekday ⟨2026, 9, 5⟩) == .saturday
#guard lastDay .territory false ⟨2026, 9, 2⟩ == ⟨2026, 9, 5⟩
#guard lastDayRollover [] .territory false ⟨2026, 9, 2⟩ == (Date.toDays ⟨2026, 9, 7⟩)

/-! ## Arts. 8(5) and 18(5): elements and end -/

#guard elements.length == 7 && checks.length == 6 && !checks.contains .referral
-- All checks done on day 4: referred then.
def allChecks : List Element :=
  [.healthCheck, .vulnerabilityCheck, .identification, .biometrics, .securityCheck, .form]
#guard mustBeReferred ⟨2026, 7, 20⟩ ⟨2026, 7, 17⟩ allChecks
-- Security check still pending on 20 July: not yet; on 21 July the screening ends anyway.
#guard !mustBeReferred ⟨2026, 7, 20⟩ ⟨2026, 7, 20⟩ [.healthCheck, .identification]
#guard mustBeReferred ⟨2026, 7, 20⟩ ⟨2026, 7, 21⟩ [.healthCheck, .identification]
#guard endDay ⟨2026, 7, 20⟩ (some ⟨2026, 7, 17⟩) == ⟨2026, 7, 17⟩
#guard endDay ⟨2026, 7, 20⟩ (some ⟨2026, 7, 23⟩) == ⟨2026, 7, 20⟩
#guard endDay ⟨2026, 7, 20⟩ none == ⟨2026, 7, 20⟩

/-! ## Arts. 8(6), 9, 10 and 11 -/

#guard accessLimitLawful true false && !accessLimitLawful true true && !accessLimitLawful false false
def coop : Cooperation :=
  { identityIndicated := true, documentsProvided := false, documentsAvailable := false,
    biometricsProvided := true }
#guard coop.complied && !({ coop with biometricsProvided := false }).complied
#guard !({ coop with documentsAvailable := true }).complied
def imm : Monitoring :=
  { monitorsCompliance := true, handlesAllegations := true, coversAllActivities := true,
    annualRecommendations := true, independent := true, unannouncedChecks := true,
    access := true, funded := true }
#guard imm.compliant && !({ imm with funded := false }).compliant
#guard (informationDue false []).length == 4 && (informationDue true [.relocation]).length == 6
#guard !(informationDue false [.relocation, .screening]).contains .applicantObligations

/-! ## Arts. 12 and 13 -/

#guard checkStaffOk .healthCheck .medical && !checkStaffOk .healthCheck .specialised
#guard checkStaffOk .vulnerabilityCheck .specialised
#guard isMinor 17 && !isMinor 18
#guard companion 16 false true true == some .representative
#guard companion 16 false true false == some .trainedPerson
#guard companion 9 true false false == some .familyMember
#guard companion 19 true false false == none
#guard caseloadOk 30 true && !caseloadOk 31 true && caseloadOk 45 false
#guard assistantIndependent false false && !assistantIndependent true false
#guard mayApplyForProtection false

/-! ## Art. 14: identification -/

#guard identificationQueries true true true == []
#guard identificationQueries false true true == [.biometric]
#guard identificationQueries false true false == [.biometric, .identityData]
#guard identificationQueries false false false == [.identityData]
#guard identificationDatabases true == [.cir, .system .sis, .national]
#guard channel .cir true false == .esp && channel .cir false true == .direct
#guard channel (.system .sis) true false == .direct && channel (.system .sis) true true == .esp

/-! ## Arts. 15 and 16: security check on 11 December 2026 -/

-- SIS and VIS already consulted at the border check; Interpol query not discreet; ETIAS and
-- ECRIS-TCN not in operation under the hypothetical dates.
def borderChecked : Database → Bool
  | .system .sis => true
  | .system .vis => true
  | _ => false
#guard consulted ops ⟨2026, 12, 11⟩ borderChecked false false == [.system .ees, .europol]
def fullCheck : List Database :=
  [.system .sis, .system .ees, .system .vis, .europol, .interpol, .national]
#guard consulted ops ⟨2026, 12, 11⟩ (fun _ => false) true true == fullCheck
#guard securityDatabases.length == 8
#guard retrievable (.system .ees) (.refusalOfEntry true) && !retrievable (.system .ees) (.refusalOfEntry false)
#guard retrievable (.system .sis) .sisAlert && !retrievable .etiasWatchlist .other
#guard retrievable (.system .ecrisTCN) (.conviction true) && !retrievable (.system .ecrisTCN) (.conviction false)
#guard !retrievable (.system .eurodac) .other
#guard notifyEuropol .europol true && !notifyEuropol .interpol true
-- Watchlist notification received on 2 October 2026: opinion due on 4 October.
#guard watchlistOpinionDue ⟨2026, 10, 2⟩ == ⟨2026, 10, 4⟩
#guard watchlistRisk .europol none == some false && watchlistRisk .nationalUnit none == none
#guard watchlistRisk .nationalUnit (some true) == some true

/-! ## Art. 17: the form -/

def form1 : Form :=
  { identity := some "A. B., 2001-03-04, Asmara, male", identitySource := .declared,
    nationality := some "Eritrean; Libya; Tigrinya, Arabic", nationalitySource := .declared,
    reason := .searchAndRescue, healthInfo := some "no further health check necessary",
    noFurtherHealthCheck := true, appliedForProtection := true,
    familyInMemberStates := some true, databaseHit := some false, cooperated := true,
    route := ["Asmara", "Khartoum", "Tripoli"] }
#guard form1.complete && form1.personCopy.databaseHit == none
#guard !form1.personCopy.complete && form1.personCopy.identity == form1.identity
#guard (form1.contest "date of birth").contested == ["date of birth"]
#guard !({ form1 with healthInfo := none }).complete

/-! ## Art. 18: referral -/

#guard outcome .crossing { appliedForProtection := false } == .referred .returnProcedure
#guard outcome .territory { appliedForProtection := false } == .referred .returnProcedure
#guard outcome .searchAndRescue { appliedForProtection := true } == .referred .asylumRegistration
def relocated : Closing := { appliedForProtection := true, toBeRelocated := true }
def admitted65 : Closing := { appliedForProtection := false, authorisedUnder6_5 := true }
def conditionsMet : Closing := { appliedForProtection := false, meetsEntryConditions := true }
def departed : Closing := { appliedForProtection := false, discontinuedOnDeparture := true }
def prosecuted : Closing := { appliedForProtection := true, criminalOptOut := true }
#guard outcome .searchAndRescue relocated == .referred .relocation
#guard outcome .crossing admitted65 == .entryAuthorised
-- Art. 18(2): an applicant admitted under Art. 6(5)(c) is still referred to asylum registration.
#guard outcome .borderApplication { admitted65 with appliedForProtection := true } == .referred .asylumRegistration
#guard outcome .territory admitted65 == .referred .returnProcedure
#guard outcome .territory conditionsMet == .entryConditionsMet
#guard outcome .crossing departed == .discontinued
#guard outcome .crossing prosecuted == .criminalProcedure .asylumRegistration
#guard outcome .crossing { prosecuted with appliedForProtection := false } == .criminalProcedure .returnProcedure
#guard formTransmitted (.referred .relocation) && !formTransmitted .discontinued

/-! ## Art. 19 -/

#guard implementingActAdoptable (some true) && !implementingActAdoptable (some false)

end EuLaw.Migration.Screening.Tests
