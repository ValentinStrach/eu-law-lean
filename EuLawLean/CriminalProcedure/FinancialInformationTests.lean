import EuLawLean.CriminalProcedure.FinancialInformation

/-!
# Directive (EU) 2019/1153: tests

Worked cases for `FinancialInformation.lean`. The cases are invented and typical of the
Directive: an Asset Recovery Office tracing the assets of a fraud suspect, a police request to the
FIU in a drug trafficking case, an urgent terrorism case between FIUs, a Europol request.
-/

namespace EuLaw.CriminalProcedure.FinancialInformationTests

open EuLaw.Time EuLaw.CriminalProcedure.FinancialInformation
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)

/-! ## Dates (Arts. 3(3), 19 to 25 and Directive 2024/1654) -/

-- Art. 25: published 11 July 2019, in force 31 July 2019.
#guard entryIntoForce == ⟨2019, 7, 31⟩
#guard transpositionDeadline == ⟨2021, 8, 1⟩
#guard designationNotificationDeadline == ⟨2021, 12, 2⟩
-- Art. 21(1): reports in 2024, 2027, 2030.
#guard implementationReportDue 0 == ⟨2024, 8, 2⟩
#guard implementationReportDue 2 == ⟨2030, 8, 2⟩
-- Art. 21(5): evaluation no sooner than 2 August 2027.
#guard !evaluationAllowed ⟨2027, 8, 1⟩
#guard evaluationAllowed ⟨2027, 8, 2⟩
-- Directive 2024/1654: in force 9 July 2024; 10 July 2027 in general, 10 July 2029 for BARIS.
#guard amendmentInForce == ⟨2024, 7, 9⟩
#guard AmendingPoint.transpositionDeadline .transactionRecords == ⟨2027, 7, 10⟩
#guard AmendingPoint.transpositionDeadline .accessConditions == ⟨2029, 7, 10⟩
#guard version .definitions ⟨2027, 7, 9⟩ == .original2019
#guard version .definitions ⟨2027, 7, 10⟩ == .amended2024
#guard version .barisAccess ⟨2028, 1, 1⟩ == .original2019
#guard bankAccountInfoSource ⟨2026, 12, 11⟩ == .art2_7_original
#guard bankAccountInfoSource ⟨2027, 7, 10⟩ == .amld6Art16_3
-- Addressees: Denmark not bound, Ireland bound.
#guard !bound .denmark
#guard bound .ireland
#guard bound .otherMemberState

/-! ## Art. 2: definitions -/

-- Art. 2(12): fraud and money laundering are serious criminal offences; none is not.
#guard seriousCriminalOffence (some .swindlingFraud)
#guard seriousCriminalOffence (some .violationOfRestrictiveMeasures)
#guard !seriousCriminalOffence none
-- Art. 2(7a): a year of IBAN account statements is a transaction record; a safe-deposit box is not.
#guard isTransactionRecord .ibanAccount true
#guard isTransactionRecord .cryptoAssetTransfers true
#guard !isTransactionRecord .other true
#guard !isTransactionRecord .paymentAccount false

/-! ## Art. 3: designation -/

def aro : Authority := ⟨"Asset Recovery Office", true, true⟩
def police : Authority := ⟨"Criminal police", true, false⟩
def taxAgency : Authority := ⟨"Tax administration", false, false⟩

-- Art. 3(1): the ARO must be designated; a non-criminal authority may not be.
#guard registryDesignationValid [aro, police, taxAgency] [aro, police]
#guard !registryDesignationValid [aro, police, taxAgency] [police]
#guard !registryDesignationValid [aro, police, taxAgency] [aro, taxAgency]
-- Art. 3(2): only criminal authorities.
#guard fiuDesignationValid [police]
#guard !fiuDesignationValid [police, taxAgency]
-- Art. 3(3): notification on 2 December 2021 in time, on 3 December late.
#guard notifiedInTime ⟨2021, 12, 2⟩
#guard !notifiedInTime ⟨2021, 12, 3⟩

/-! ## Arts. 4 and 5: an ARO tracing a fraud suspect's accounts -/

def fraudSearch : Search :=
  { authorityDesignated := true, staffAuthorised := true, caseByCase := true, necessary := true,
    offence := some .swindlingFraud, data := .bankAccountInformation, route := .national,
    justifiedReasons := false }
def fraudBaris : Search := { fraudSearch with route := .baris }
def fraudBarisJustified : Search := { fraudBaris with justifiedReasons := true }
def bulkSearch : Search := { fraudSearch with caseByCase := false }
def extraData : Search := { fraudSearch with data := .additionalEssential }
def petty : Search := { fraudSearch with offence := none }

#guard powerRequired false ⟨2026, 12, 11⟩ fraudSearch
-- Art. 4(1a): BARIS access only from 10 July 2029.
#guard !powerRequired false ⟨2026, 12, 11⟩ fraudBaris
#guard !powerRequired false ⟨2029, 7, 9⟩ fraudBaris
#guard powerRequired false ⟨2029, 7, 10⟩ fraudBaris
-- Art. 4(1a), second subparagraph: a limiting Member State requires justified reasons.
#guard !powerRequired true ⟨2029, 7, 10⟩ fraudBaris
#guard powerRequired true ⟨2029, 7, 10⟩ fraudBarisJustified
-- Art. 5(1): no bulk searches; Art. 4(2): no additional data; Art. 2(12): no petty offences.
#guard !powerRequired false ⟨2026, 12, 11⟩ bulkSearch
#guard !powerRequired false ⟨2026, 12, 11⟩ extraData
#guard !powerRequired false ⟨2026, 12, 11⟩ petty

/-! ## Art. 6: logs -/

def logOk : LogEntry :=
  { nationalFileReference := "AZ-2026-118", queriedOn := ⟨2026, 3, 4⟩, minuteOfDay := 615,
    queryDataType := "name and date of birth", resultIdentifier := "R-77", authorityName := "ARO",
    officialId := "u1234", orderingOfficialId := some "u0007", recipientId := none }
def logNoOrderer : LogEntry := { logOk with orderingOfficialId := none }
def logBadTime : LogEntry := { logOk with minuteOfDay := 1440 }

#guard logOk.complete true
#guard !logNoOrderer.complete true
#guard logNoOrderer.complete false
#guard !logBadTime.complete false
-- Art. 6(3): erased five years after creation, unless ongoing monitoring.
#guard logErasureDate ⟨2026, 3, 4⟩ == ⟨2031, 3, 4⟩
#guard !logMustBeErased ⟨2026, 3, 4⟩ ⟨2031, 3, 3⟩ false
#guard logMustBeErased ⟨2026, 3, 4⟩ ⟨2031, 3, 4⟩ false
#guard !logMustBeErased ⟨2026, 3, 4⟩ ⟨2032, 1, 1⟩ true
#guard LogUse.allowed .lawfulnessCheck
#guard !LogUse.allowed .investigativeUse
-- Art. 17: records kept five years as well.
#guard recordRetentionEnd ⟨2024, 2, 29⟩ == ⟨2029, 2, 28⟩

/-! ## Art. 6a: transaction records -/

#guard !formatDutyApplies ⟨2026, 12, 11⟩ true true .creditInstitution
#guard formatDutyApplies ⟨2027, 7, 10⟩ true true .cryptoAssetServiceProvider
#guard !formatDutyApplies ⟨2027, 7, 10⟩ false true .creditInstitution
#guard !formatDutyApplies ⟨2027, 7, 10⟩ true true .other

/-! ## Arts. 7 to 10: police, FIU and cross-border exchanges -/

def drugRequest : FIURequest := ⟨true, true, true, some .drugTrafficking⟩
def unreasoned : FIURequest := { drugRequest with reasoned := false }

#guard fiuMustBeAbleToReply drugRequest
#guard !fiuMustBeAbleToReply unreasoned
-- Art. 7(2): an ongoing analysis that would be harmed justifies a refusal with reasons.
#guard answerCompliant drugRequest true false (.refusesWithReasons .negativeImpact)
#guard !answerCompliant drugRequest false false (.refusesWithReasons .negativeImpact)
#guard answerCompliant drugRequest false true (.refusesWithReasons .irrelevant)
-- Art. 7(3): a silent refusal is unlawful within scope, irrelevant outside it.
#guard !answerCompliant drugRequest true true .refusesSilently
#guard answerCompliant unreasoned false false .refusesSilently
-- Art. 7(3): further use needs the FIU's prior consent.
#guard !furtherUseAllowed false false
#guard furtherUseAllowed false true
-- Art. 8: the FIU's request for a criminal record in a money laundering analysis.
#guard authorityMustReply ⟨true, true, some .moneyLaundering⟩
#guard !authorityMustReply ⟨true, false, some .moneyLaundering⟩
-- Art. 9: urgent terrorism case between FIUs; not for ordinary fraud.
#guard fiuExchangeEntitled true true .terrorism
#guard !fiuExchangeEntitled true false .terrorism
#guard !fiuExchangeEntitled true true .otherSeriousCrime
-- Art. 10: cross-border between designated authorities, money laundering, secure channel.
#guard crossBorderExchange ⟨true, true, true, some .terroristFinancing, true⟩
#guard !crossBorderExchange ⟨true, true, true, some .terroristFinancing, false⟩
-- Timing: no numeric deadline anywhere; Europol requests treated as FIU requests.
#guard Channel.timing .fiuToAuthority == .timely
#guard Channel.timing .fiuToFIU == .promptlyEndeavour
#guard Channel.timing .authorityToAuthority == .unspecified
#guard Channel.treatedAs .fiuToEuropol == .fiuToFIU

/-! ## Arts. 11 to 16: Europol -/

def europolViaUnit : EuropolRequest := ⟨true, true, true, .nationalUnit⟩
def europolDirect : EuropolRequest := ⟨true, true, true, .directContact⟩

#guard europolReplyEntitled false europolViaUnit
#guard !europolReplyEntitled false europolDirect
#guard europolReplyEntitled true europolDirect
#guard !europolReplyEntitled true { europolViaUnit with dulyJustified := false }
-- Art. 13(1): SIENA always, FIU.Net where applicable, e-mail never.
#guard systemAllowed false .siena
#guard !systemAllowed false .fiuNet
#guard !systemAllowed true .other
-- Art. 12(4): joint analysis from 10 July 2027 with all participating FIUs agreeing.
#guard !jointAnalysisInvite ⟨2026, 12, 11⟩ true true [true, true]
#guard jointAnalysisInvite ⟨2027, 7, 10⟩ true true [true, true, true]
#guard !jointAnalysisInvite ⟨2027, 7, 10⟩ true true [true, false, true]
-- Arts. 14(1) and 16(2): staff for sensitive data.
#guard staffMayProcess true true true true true
#guard !staffMayProcess true true false true true
#guard staffMayProcess false true false false false

/-! ## Arts. 19 to 22 -/

#guard StatItem.onlyIfAvailable .resourceCost
#guard !StatItem.onlyIfAvailable .searches
#guard statisticsYear 5 == 2026
#guard commissionObjectionDeadline ⟨2026, 12, 31⟩ == ⟨2027, 2, 28⟩
#guard ImplementingMeasure.procedure .transactionRecordFormat == .examination
#guard ImplementingMeasure.procedure .eeaAgreementAuthorisation == .advisory

end EuLaw.CriminalProcedure.FinancialInformationTests
