import EuLawLean.Migration.VisaList

/-!
# Regulation (EU) 2018/1806 (visa lists): tests

Invented but realistic travellers at the external border on 11 December 2026, checked with
`#guard`: the two lists, the Annex II footnotes, the Art. 4(2) exemptions, refugees, national
options under Art. 6, suspensions, and the deadlines of Arts. 7, 8e, 8f, 10, 12 and 15.
Suspensions and agreement dates below are hypothetical inputs, not facts.
-/

namespace EuLaw.Migration.VisaList.Tests

open EuLaw.Time EuLaw.Migration.VisaList

/-! ## Annexes I and II -/

#guard annexI.length == 104 && annexII.length == 69
#guard inAnnexI .vanuatu && !inAnnexII .vanuatu
#guard inAnnexII .kosovo && !inAnnexI .kosovo
#guard inAnnexI .china && inAnnexII .hongKong && inAnnexII .macao && inAnnexII .taiwan
#guard inAnnexII .unitedKingdom && inAnnexII .britishNationalOverseas
#guard inAnnexI .palestinianAuthority && inAnnexI .turkey && inAnnexI .ecuador
#guard inAnnexII .colombia && inAnnexII .peru && inAnnexII .serbia
#guard conditions .serbia == [.biometric] && conditions .kosovo == [.biometric, .kosovoStart]
#guard conditions .peru == [.agreement] && conditions .canada == []
-- Art. 5: a hypothetical new State split from an Annex I country follows Annex I.
#guard successorRequiresVisa .sudan none && !successorRequiresVisa .serbia none
#guard !successorRequiresVisa .sudan (some false)

/-! ## Fixtures -/

-- 11 December 2026; whether each footnote (7) and (11) agreement is in force is an input,
-- here assumed in force for all.
def ctx : Context := { date := ⟨2026, 12, 11⟩, agreementInForce := fun _ => true }
def ctxNoAgreement : Context := { date := ⟨2026, 12, 11⟩, agreementInForce := fun _ => false }
def noOpt : Options := {}

def canadian : Traveller := { nationality := some .canada }
-- 100 days in the Schengen area up to 11 December 2026.
def canadianLong : Traveller :=
  { nationality := some .canada, stays := [{ entryDate := ⟨2026, 9, 3⟩, exitDate := ⟨2026, 12, 11⟩ }] }
-- 60 days: within the 90/180 rule.
def canadianShort : Traveller :=
  { nationality := some .canada, stays := [{ entryDate := ⟨2026, 10, 13⟩, exitDate := ⟨2026, 12, 11⟩ }] }
def russian : Traveller := { nationality := some .russia }
def belarusianLBT : Traveller := { nationality := some .belarus, localBorderTraffic := true }
def indianPupilInFrance : Traveller :=
  { nationality := some .india, residence := .memberState, schoolExcursion := true }
def indianPupilInSwitzerland : Traveller :=
  { nationality := some .india, residence := .switzerlandOrLiechtenstein, schoolExcursion := true }
def indianPilot : Traveller := { nationality := some .india, categories := [.crew] }
def refugeeInGermany : Traveller :=
  { nationality := none, status := .recognisedRefugee, residence := .memberState,
    documentFromResidenceState := true }
def refugeeInTurkey : Traveller :=
  { nationality := none, status := .recognisedRefugee, residence := .thirdCountry .turkey,
    documentFromResidenceState := true }
def statelessInCanada : Traveller :=
  { nationality := none, status := .stateless, residence := .thirdCountry .canada,
    documentFromResidenceState := true }
def refugeeInIreland : Traveller :=
  { nationality := none, status := .recognisedRefugee, residence := .ireland,
    documentFromResidenceState := true }
def serbianOldPassport : Traveller := { nationality := some .serbia, biometricPassport := false }
def serbian : Traveller := { nationality := some .serbia }
def emirati : Traveller := { nationality := some .unitedArabEmirates }
def kosovar : Traveller := { nationality := some .kosovo }
def hongKonger : Traveller := { nationality := some .hongKong, sarPassport := true }
-- A Hong Kong traveller presenting a document other than the SAR passport.
def hongKongerOtherDocument : Traveller := { nationality := some .hongKong, sarPassport := false }
-- A British National (Overseas) passport holder: Annex II, Part 3.
def bnoHolder : Traveller := { nationality := some .britishNationalOverseas }
def taiwanese : Traveller := { nationality := some .taiwan, idCardNumber := true }
def americanWorker : Traveller := { nationality := some .unitedStates, paidActivity := true }
def turkishSoldier : Traveller := { nationality := some .turkey, natoForces := true }

/-! ## Arts. 3 and 4 -/

#guard decision ctx noOpt [] canadian == ⟨.exempt, .art4_1⟩
#guard decision ctx noOpt [] canadianShort == ⟨.exempt, .art4_1⟩
-- Art. 4(1): beyond 90 days in the 180-day window, the exemption does not cover the stay.
#guard decision ctx noOpt [] canadianLong == ⟨.national, .beyond90of180⟩
#guard decision ctx noOpt [] russian == ⟨.required, .art3_1⟩
#guard visaRequired ctx noOpt [] russian && !visaRequired ctx noOpt [] canadian
#guard decision ctx noOpt [] belarusianLBT == ⟨.exempt, .art4_2a⟩
#guard decision ctx noOpt [] indianPupilInFrance == ⟨.exempt, .art4_2b⟩
-- Art. 4(2)(b): only in a Member State applying Decision 94/795/JHA.
#guard decision ctx noOpt [] { indianPupilInFrance with residenceApplies94_795 := false } == ⟨.required, .art3_1⟩
#guard decision ctx noOpt [] refugeeInGermany == ⟨.exempt, .art4_2c⟩
#guard decision ctx noOpt [] { refugeeInGermany with documentFromResidenceState := false } == ⟨.national, .notCovered⟩
#guard decision ctx noOpt [] refugeeInTurkey == ⟨.required, .art3_2⟩
#guard decision ctx noOpt [] statelessInCanada == ⟨.national, .notCovered⟩
#guard decision ctx noOpt [] refugeeInIreland == ⟨.national, .notCovered⟩

/-! ## Annex II footnotes -/

#guard decision ctx noOpt [] serbianOldPassport == ⟨.required, .annexIIFootnote⟩
#guard decision ctx noOpt [] serbian == ⟨.exempt, .art4_1⟩
#guard decision ctx noOpt [] emirati == ⟨.exempt, .art4_1⟩
#guard decision ctxNoAgreement noOpt [] emirati == ⟨.required, .annexIIFootnote⟩
#guard decision ctx noOpt [] hongKonger == ⟨.exempt, .art4_1⟩
#guard decision ctx noOpt [] hongKongerOtherDocument == ⟨.required, .annexIIFootnote⟩
#guard decision ctx noOpt [] bnoHolder == ⟨.exempt, .art4_1⟩
#guard decision ctx noOpt [] taiwanese == ⟨.exempt, .art4_1⟩
#guard decision ctx noOpt [] { taiwanese with idCardNumber := false } == ⟨.required, .annexIIFootnote⟩
-- Footnote (20): Kosovo from 1 January 2024 (ETIAS had not started by then in this input).
#guard kosovoStart none == ⟨2024, 1, 1⟩
#guard kosovoStart (some ⟨2023, 11, 1⟩) == ⟨2023, 11, 1⟩
#guard kosovoStart (some ⟨2026, 10, 1⟩) == ⟨2024, 1, 1⟩
#guard decision { ctx with date := ⟨2023, 12, 31⟩ } noOpt [] kosovar == ⟨.required, .annexIIFootnote⟩
#guard decision { ctx with date := ⟨2024, 1, 1⟩ } noOpt [] kosovar == ⟨.exempt, .art4_1⟩
#guard decision ctx noOpt [] { kosovar with biometricPassport := false } == ⟨.required, .annexIIFootnote⟩

/-! ## Art. 6: national options -/

def crewOpt : Options := { waive := [.crew] }
#guard decision ctx noOpt [] indianPilot == ⟨.required, .art3_1⟩
#guard decision ctx crewOpt [] indianPilot == ⟨.exempt, .art6_1 .crew⟩
#guard decision ctx { waivePupils := true } [] indianPupilInSwitzerland == ⟨.exempt, .art6_2a⟩
#guard decision ctx noOpt [] indianPupilInSwitzerland == ⟨.required, .art3_1⟩
#guard decision ctx { waiveRefugeesAnnexII := true } [] statelessInCanada == ⟨.exempt, .art6_2b⟩
#guard decision ctx { waiveNato := true } [] turkishSoldier == ⟨.exempt, .art6_2c⟩
#guard decision ctx { waiveIreland := true } [] refugeeInIreland == ⟨.exempt, .art6_2d⟩
#guard decision ctx { imposePaidActivity := true } [] americanWorker == ⟨.required, .art6_3⟩
#guard decision ctx noOpt [] americanWorker == ⟨.exempt, .art4_1⟩
#guard decision ctx { impose := [.crew] } [] { canadian with categories := [.crew] } == ⟨.required, .art6_1 .crew⟩
-- Art. 6(2) options only lift the Art. 3 requirement; they do not touch exempt travellers.
#guard decision ctx { waiveNato := true } [] { canadian with natoForces := true } == ⟨.exempt, .art4_1⟩

/-! ## Suspensions (Arts. 7(e), 7(f), 8e, 8f): hypothetical acts -/

-- A hypothetical Art. 8e(1) implementing act suspending the exemption for all Colombian
-- nationals from 1 March 2026 for 12 months.
def colombiaAll : Suspension :=
  { country := .colombia, basis := .mechanismImplementing, takesEffect := ⟨2026, 3, 1⟩,
    ends := implementingEnd ⟨2026, 3, 1⟩ }
def colombian : Traveller := { nationality := some .colombia }
#guard implementingEnd ⟨2026, 3, 1⟩ == ⟨2027, 3, 1⟩
#guard decision ctx noOpt [colombiaAll] colombian == ⟨.required, .suspended .mechanismImplementing⟩
#guard decision { ctx with date := ⟨2026, 2, 28⟩ } noOpt [colombiaAll] colombian == ⟨.exempt, .art4_1⟩
#guard decision { ctx with date := ⟨2027, 3, 1⟩ } noOpt [colombiaAll] colombian == ⟨.exempt, .art4_1⟩
-- Suspensions concern nationals of the country concerned only.
#guard decision ctx noOpt [colombiaAll] canadian == ⟨.exempt, .art4_1⟩
-- "Without prejudice to Article 6": a crew waiver still applies.
#guard decision ctx crewOpt [colombiaAll] { colombian with categories := [.crew] } == ⟨.exempt, .art6_1 .crew⟩
-- Art. 8e(7): a hypothetical suspension on ground (h) for diplomatic passports bars the
-- Art. 6(1)(a) exception.
def diplomatsH : Suspension :=
  { country := .colombia, basis := .mechanismImplementing, takesEffect := ⟨2026, 3, 1⟩,
    ends := ⟨2027, 3, 1⟩, passportKinds := some [.diplomatic, .service, .special], groundGorH := true }
def colombianDiplomat : Traveller :=
  { nationality := some .colombia, passportKind := .diplomatic, categories := [.diplomaticPassport] }
#guard decision ctx noOpt [diplomatsH] colombian == ⟨.exempt, .art4_1⟩
#guard decision ctx { waive := [.diplomaticPassport] } [diplomatsH] colombianDiplomat == ⟨.required, .suspended .mechanismImplementing⟩
#guard decision ctx { waive := [.diplomaticPassport] } [{ diplomatsH with groundGorH := false }] colombianDiplomat == ⟨.exempt, .art6_1 .diplomaticPassport⟩

/-! ## Art. 7: reciprocity timeline (hypothetical third-country requirement) -/

#guard notifyDeadline ⟨2026, 3, 1⟩ == ⟨2026, 3, 31⟩
#guard notificationDue ⟨2026, 3, 1⟩ (some ⟨2026, 3, 20⟩) == false
#guard notificationDue ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) && notificationDue ⟨2026, 3, 1⟩ none
#guard requestOpens ⟨2026, 4, 15⟩ == ⟨2026, 7, 14⟩
#guard firstStepDeadline ⟨2026, 4, 15⟩ == ⟨2026, 10, 15⟩
#guard nextStepDeadline ⟨2026, 10, 15⟩ == ⟨2027, 4, 15⟩
#guard delegatedTrigger ⟨2026, 4, 15⟩ == ⟨2028, 4, 15⟩
#guard latestEffect ⟨2028, 9, 1⟩ == ⟨2028, 11, 30⟩
#guard delegatedSuspensionMonths false == 12 && delegatedSuspensionMonths true == 18
#guard proposalOpens ⟨2028, 9, 1⟩ == ⟨2029, 3, 1⟩
#guard objectionEnd7f ⟨2028, 5, 2⟩ false == ⟨2028, 9, 2⟩ && objectionEnd7f ⟨2028, 5, 2⟩ true == ⟨2028, 11, 2⟩
#guard mergedPublication ⟨2026, 4, 15⟩ ⟨2026, 9, 1⟩ == ⟨2026, 4, 15⟩
-- Art. 7(j): two Member States; the acts expire seven days after the later publication.
#guard expiryAfterLifting [⟨2029, 1, 10⟩, ⟨2029, 2, 3⟩] == some ⟨2029, 2, 10⟩
#guard expiryAfterLifting [] == none
-- C-137/21: after 24 months the Commission may still decline on the Art. 7(d) criteria.
#guard !art7fAdopt ⟨2026, 4, 15⟩ ⟨2028, 6, 1⟩ false false
#guard art7fAdopt ⟨2026, 4, 15⟩ ⟨2028, 6, 1⟩ false true
#guard !art7fAdopt ⟨2026, 4, 15⟩ ⟨2028, 4, 14⟩ false true

/-! ## Arts. 8a to 8f: suspension mechanism -/

#guard substantialIncrease {} 1000 1301 && !substantialIncrease {} 1000 1300
#guard substantialIncrease { increaseBp := 2000 } 1000 1250
#guard lowRecognitionRate {} 199 1000 && !lowRecognitionRate {} 200 1000
#guard validReferencePeriod 2 && validReferencePeriod 12 && !validReferencePeriod 1 && !validReferencePeriod 13
#guard simpleMajority 14 27 && !simpleMajority 13 27
#guard Ground8a.dCrime.byDataNotification && Ground8a.e.byOtherNotification
#guard !Ground8a.h.notifiable && !Ground8a.gExternalOrRights.notifiable && !Ground8a.gOther.notifiable
#guard !Ground8a.h.majorityGround && Ground8a.i.majorityGround
#guard draftDeadline .dataNotification ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard draftDeadline .otherNotification ⟨2026, 1, 15⟩ == ⟨2026, 3, 15⟩
#guard delegatedAdoptionDeadline ⟨2026, 3, 1⟩ == ⟨2027, 1, 1⟩
#guard objectionEnd8f ⟨2027, 1, 1⟩ == ⟨2027, 3, 1⟩
#guard delegatedEnd ⟨2026, 3, 1⟩ == ⟨2029, 3, 1⟩ && extendedEnd ⟨2026, 3, 1⟩ == ⟨2031, 3, 1⟩
#guard maxSuspensionMonths false == 60 && maxSuspensionMonths true == 84
#guard yearlyReportingDue ⟨2024, 1, 1⟩ ⟨2026, 12, 11⟩ && !yearlyReportingDue ⟨2018, 1, 1⟩ ⟨2026, 12, 11⟩
#guard thresholdAssessmentDue == ⟨2028, 12, 31⟩

/-! ## Arts. 9 to 15 -/

#guard reciprocityReportDue == ⟨2018, 1, 10⟩ && suspensionReportDue == ⟨2021, 3, 29⟩
-- Art. 10(3): the Art. 8f delegation is in its second period until 28 March 2027; the report
-- was due on 28 June 2026 and opposition is possible until 28 December 2026.
#guard delegationPeriodEnd delegation8fStart 1 == ⟨2027, 3, 28⟩
#guard delegationReportDue delegation8fStart 1 == ⟨2026, 6, 28⟩
#guard oppositionDeadline delegation8fStart 1 == ⟨2026, 12, 28⟩
#guard delegationPeriodEnd delegation7fStart 2 == ⟨2029, 1, 9⟩
#guard implementingActAdoptable .positive && !implementingActAdoptable .noOpinion
-- Art. 12(1): measures adopted on Monday 7 December 2026, communicated by Monday 14 December.
#guard communicationDeadline [] ⟨2026, 12, 7⟩ == (⟨2026, 12, 14⟩ : Date).toDays
#guard communicationDeadline [⟨2026, 12, 8⟩] ⟨2026, 12, 7⟩ == (⟨2026, 12, 15⟩ : Date).toDays
#guard entryIntoForce == ⟨2018, 12, 18⟩
-- C-634/24: residence permits are outside the Regulation.
#guard !governsResidencePermits

end EuLaw.Migration.VisaList.Tests
