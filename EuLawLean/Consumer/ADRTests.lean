import EuLawLean.Consumer.ADR

/-!
# ADR Directive 2013/11/EU: tests

Realistic consumer disputes run through `EuLaw.Consumer.ADR`: scope under the original and the
amended text, refusal grounds of Art. 5(4) with the one-year floor, the three-week and 90-day
deadlines computed with Regulation 1182/71, the trader reply of Art. 5(9) as amended, the facts
of Menini (C-75/16) and of C-380/19. Evaluative findings are stated as assumptions of each test.
-/

namespace EuLaw.Consumer.ADRTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Consumer.ADR

/-! ## Dates and versions (Art. 27, Directive 2025/2647 Arts. 5 and 6) -/

#guard entryIntoForce == ⟨2013, 7, 8⟩
#guard amendInForce == ⟨2026, 1, 19⟩
#guard versionAt ⟨2026, 12, 11⟩ == .original
#guard versionAt ⟨2028, 9, 19⟩ == .original
#guard versionAt ⟨2028, 9, 20⟩ == .amended2025

/-! ## Scope (Art. 2) -/

-- A Belgian consumer against a French online shop over a faulty laptop: cross-border.
def laptop : Dispute := { residence := .memberState "BE", establishment := .memberState "FR" }

#guard category .original laptop.residence laptop.establishment false == some .crossBorder
#guard inScope .original {} laptop
#guard inScope .amended2025 {} laptop

-- A Dutch consumer against a marketplace established in a third country which targets the
-- Netherlands: outside the original text, a third-country trader dispute under the amended one.
def marketplace : Dispute :=
  { residence := .memberState "NL", establishment := .thirdCountry, directsActivities := true }

#guard !inScope .original {} marketplace
#guard inScope .amended2025 {} marketplace
#guard category .amended2025 (.memberState "NL") .thirdCountry true == some .thirdCountryTrader
-- Not directing activities to the consumer's State: outside both versions.
def passiveSeller : Dispute := { marketplace with directsActivities := false }
#guard !inScope .amended2025 {} passiveSeller

-- A dentist's bill (Art. 2(2)(h)), public university fees (Art. 2(2)(i)), a bank's debt action
-- (Art. 2(2)(g)) and a dispute between two companies (Art. 2(2)(d)) are all excluded.
def dentist : Dispute := { laptop with contract := .service, features := [.health] }
def university : Dispute := { laptop with contract := .service, features := [.publicHigherEducation] }
def debtAction : Dispute := { laptop with initiator := .trader }
def b2b : Dispute := { laptop with consumerIsConsumer := false }

#guard !inScope .original {} dentist
#guard !inScope .original {} university
#guard !inScope .original {} debtAction
#guard !inScope .amended2025 {} b2b

-- Art. 2(1), second subparagraph (amended): a free app paid with personal data.
#guard !inScope .original {} dataPaidApp
#guard inScope .amended2025 {} dataPaidApp
-- Art. 2(1), third subparagraph (amended): the same app within Art. 3(1a) of Directive 2011/83.
def dataForSupplyOnly : Dispute := { dataPaidApp with crdArt3_1aException := true }
#guard !inScope .amended2025 {} dataForSupplyOnly

-- Pre-contractual information only (assumption: outside the original text).
def preContract : Dispute := { laptop with preContractualOnly := true }
#guard !inScope .original {} preContract
#guard inScope .amended2025 {} preContract

-- Art. 2(2)(a) and Art. 6(3): an ombudsman paid by an energy company, allowed by the Member State,
-- with a parity board, four-year terms and three years of cooling-off.
def board : TraderEmployedBody :=
  { parityAndTransparentAppointment := true, termYears := 4, coolingOffYears := 3,
    separatedWithBudget := true, dataLimitedToCase := true }
def energy : Dispute := { laptop with contract := .service, features := [.traderEmployed], body := board }
def allowing : NationalOptions := { allowTraderEmployed := true }

#guard inScope .original allowing energy
#guard inScope .amended2025 allowing energy
#guard !inScope .original {} energy
-- Two-year terms fail Art. 6(3)(b).
def shortTerms : Dispute := { energy with body := { board with termYears := 2 } }
#guard !inScope .original allowing shortTerms
-- Access to the trader's full customer file fails Art. 6(3)(aa) under the amended text only.
def wideData : Dispute := { energy with body := { board with dataLimitedToCase := false } }
#guard inScope .original allowing wideData
#guard !inScope .amended2025 allowing wideData

/-! ## Refusal grounds (Art. 5(4)) -/

-- An entity permitted grounds (a), (d) and (e), with a EUR 50 minimum and a one-year limit.
def rules : ProceduralRules :=
  { grounds := [.noPriorContact, .valueThreshold, .outOfTime], minValue := some 5000 }

def base : Complaint :=
  { valueCents := 12000, complainedToTrader := ⟨2026, 3, 2⟩, submittedToEntity := ⟨2026, 5, 4⟩ }

#guard !mayRefuse .original [] rules base
-- A EUR 30 claim is below the threshold.
def small : Complaint := { base with valueCents := 3000 }
#guard mayRefuse .original [] rules small
-- The same threshold, found to impair access significantly (Art. 5(5)), cannot be relied on.
#guard !mayRefuse .original [] { rules with thresholdsImpairAccess := true } small

-- Art. 5(4)(e): complaint to the trader on Monday 2 March 2026; one year ends Tuesday
-- 2 March 2027.
def lastDay : Complaint := { base with submittedToEntity := ⟨2027, 3, 2⟩ }
def dayAfter : Complaint := { base with submittedToEntity := ⟨2027, 3, 3⟩ }
#guard !mayRefuse .original [] rules lastDay
#guard mayRefuse .original [] rules dayAfter
-- Complaint on Saturday 28 February 2026: the year ends on Sunday 28 February 2027 and is
-- extended to Monday 1 March 2027 (Reg 1182/71 Art. 3(4)).
def saturday : Complaint :=
  { base with complainedToTrader := ⟨2026, 2, 28⟩, submittedToEntity := ⟨2027, 3, 1⟩ }
#guard !mayRefuse .original [] rules saturday
#guard Date.ofDays (periodEnd [] ⟨2026, 2, 28⟩ (.years 1)) == ⟨2027, 3, 1⟩
-- A six-month limit is below the floor and cannot ground a refusal, even after eleven months.
def sixMonths : ProceduralRules := { rules with timeLimit := .months 6 }
def elevenMonths : Complaint := { base with submittedToEntity := ⟨2027, 2, 1⟩ }
#guard !mayRefuse .original [] sixMonths elevenMonths
-- A two-year limit is valid: refusal only after two years.
def twoYears : ProceduralRules := { rules with timeLimit := .years 2 }
#guard !mayRefuse .original [] twoYears dayAfter
#guard mayRefuse .original [] twoYears { base with submittedToEntity := ⟨2028, 3, 3⟩ }

-- Art. 5(4)(a): the consumer phoned the trader, but the entity requires a registered letter.
def phoned : Complaint := { base with contactInEntityForm := false }
def letterRule : ProceduralRules := { rules with disproportionateContactRules := true }
#guard mayRefuse .original [] letterRule phoned
#guard !mayRefuse .amended2025 [] letterRule phoned
-- No contact at all may be refused under both versions.
def noContact : Complaint := { base with attemptedContact := false }
#guard mayRefuse .amended2025 [] letterRule noContact

-- Ground (b) is not in these rules: a vexatious complaint cannot be refused on it.
#guard !mayRefuse .original [] rules { base with frivolousOrVexatious := true }

-- Reasoned explanation within three weeks: file received Friday 11 December 2026; 21 days end
-- Friday 1 January 2027, a public holiday, so Monday 4 January 2027.
#guard Date.ofDays (refusalNoticeDeadline [] ⟨2026, 12, 11⟩) == ⟨2027, 1, 1⟩
#guard Date.ofDays (refusalNoticeDeadline [⟨2027, 1, 1⟩] ⟨2026, 12, 11⟩) == ⟨2027, 1, 4⟩
#guard refusalNoticeInTime [⟨2027, 1, 1⟩] ⟨2026, 12, 11⟩ ⟨2027, 1, 4⟩
#guard !refusalNoticeInTime [⟨2027, 1, 1⟩] ⟨2026, 12, 11⟩ ⟨2027, 1, 5⟩

/-! ## Outcome within 90 days (Art. 8(e)) -/

-- Complete file on 11 December 2026: outcome due Thursday 11 March 2027.
#guard Date.ofDays (outcomeDeadline [] ⟨2026, 12, 11⟩) == ⟨2027, 3, 11⟩
-- A highly complex dispute extended by 30 days, parties informed: Saturday 10 April 2027,
-- so Monday 12 April 2027.
def complexExt : Extension := { highlyComplex := true, partiesInformed := true, extraDays := 30 }
#guard Date.ofDays (outcomeDeadlineWith [] ⟨2026, 12, 11⟩ (some complexExt)) == ⟨2027, 4, 12⟩
-- Without informing the parties the extension does not count.
#guard outcomeDeadlineWith [] ⟨2026, 12, 11⟩ (some { complexExt with partiesInformed := false })
  == outcomeDeadline [] ⟨2026, 12, 11⟩

#guard feeCompliant 0 false
#guard feeCompliant 500 true
#guard !feeCompliant 5000 false

/-! ## Trader reply (Art. 5(9) as amended) -/

-- Contacted on Monday 2 October 2028: 20 working days end Monday 30 October 2028; extended to
-- 30 working days, Monday 13 November 2028.
def standard : ReplyPeriod := {}
def extended : ReplyPeriod :=
  { extendedTo := some 30, complexOrExceptional := true, consumerInformed := true }
#guard standard.valid
#guard extended.valid
#guard !({ workingDays := 25 } : ReplyPeriod).valid
#guard !({ extended with extendedTo := some 40 } : ReplyPeriod).valid
#guard Date.ofDays (replyDeadline [] ⟨2028, 10, 2⟩ standard) == ⟨2028, 10, 30⟩
#guard Date.ofDays (replyDeadline [] ⟨2028, 10, 2⟩ extended) == ⟨2028, 11, 13⟩
#guard mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ standard false ⟨2028, 10, 31⟩
#guard !mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ standard false ⟨2028, 10, 30⟩
-- No duty where the trader's participation is mandatory (Art. 5(9)(a)).
#guard !mayPresumeRefusal .amended2025 { participationMandatory := true } [] ⟨2028, 10, 2⟩
  standard false ⟨2028, 12, 1⟩

-- Art. 5(8): the entity accepts the laptop complaint. Invitation starts with the reform;
-- it applies even if national law already requires this trader to participate.
#guard !invitationRequired (versionAt ⟨2028, 9, 19⟩) {} laptop true
#guard invitationRequired (versionAt ⟨2028, 9, 20⟩) {} laptop true
#guard !invitationRequired .amended2025 {} laptop false
#guard !invitationRequired .amended2025 {} dentist true
#guard !replyDuty .amended2025 { participationMandatory := true }
#guard !replyDuty .amended2025 { outcomeWithoutConsent := true }
#guard !replyDuty .amended2025 { contractuallyCommitted := true }
#guard !replyDuty .amended2025 { contactedByCompetentEntity := false }
-- On a joint request accepted by the competent entity, a targeted third-country trader is
-- invited under Art. 5(8). The EU-established trader's duty under Art. 5(9) does not follow.
#guard invitationRequired .amended2025 {} marketplace true
#guard !closureForSilenceCompliant {} marketplace {} [] ⟨2028, 10, 2⟩ standard false ⟨2028, 11, 14⟩ true

-- Art. 5(9): a supposed extension from 20 working days to two cannot close the complaint on
-- Thursday 5 October. An overlong, unreasonable or unnotified schedule does not justify closure.
def twoDayExtension : ReplyPeriod := { extended with extendedTo := some 2 }
#guard !twoDayExtension.valid
#guard !mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ twoDayExtension false ⟨2028, 10, 5⟩
#guard !mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ { workingDays := 0 } false ⟨2028, 10, 3⟩
#guard !mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ { standard with reasonable := false }
  false ⟨2028, 11, 14⟩
#guard !mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ { extended with extendedTo := some 31 }
  false ⟨2028, 12, 1⟩
#guard !mayPresumeRefusal .amended2025 {} [] ⟨2028, 10, 2⟩ { extended with consumerInformed := false }
  false ⟨2028, 11, 14⟩
-- Entry into force in 2026 does not activate the new reply duty. For a valid extension in
-- October 2028, the trader has all of 13 November. Closing on 14 November requires notice.
#guard !closureForSilenceCompliant {} laptop {} [] ⟨2026, 10, 2⟩ standard false ⟨2026, 12, 1⟩ true
#guard !closureForSilenceCompliant {} laptop {} [] ⟨2028, 10, 2⟩ extended false ⟨2028, 11, 13⟩ true
#guard !closureForSilenceCompliant {} laptop {} [] ⟨2028, 10, 2⟩ extended true ⟨2028, 11, 14⟩ true
#guard !closureForSilenceCompliant {} laptop {} [] ⟨2028, 10, 2⟩ extended false ⟨2028, 11, 14⟩ false
#guard closureForSilenceCompliant {} laptop {} [] ⟨2028, 10, 2⟩ extended false ⟨2028, 11, 14⟩ true

/-! ## Menini (C-75/16): mandatory mediation, lawyers, withdrawal -/

def meniniAccess : CourtAccess :=
  { nonBinding := true, noSubstantialDelay := true, suspendsLimitation := true,
    noOrVeryLowCosts := true, notOnlyElectronic := true, interimMeasuresPossible := true }
-- The Italian rules at issue: mandatory mediation, lawyer required, withdrawal for a valid reason.
def italian : NationalADRRules :=
  { mandatoryBeforeCourt := true, courtAccess := meniniAccess, lawyerRequired := true,
    withdrawalOnlyForValidReason := true }
#guard !compatible italian
-- Mandatory mediation alone, meeting the conditions of para. 262, is compatible.
def mandatoryOnly : NationalADRRules := { mandatoryBeforeCourt := true, courtAccess := meniniAccess }
#guard compatible mandatoryOnly
-- Mandatory mediation with high costs is not.
#guard !compatible { mandatoryOnly with courtAccess := { meniniAccess with noOrVeryLowCosts := false } }

#guard withdrawalGuaranteed .proposing true false .consumer
#guard !withdrawalGuaranteed .proposing true false .trader
#guard withdrawalGuaranteed .proposing false false .trader

/-! ## Liberty (Art. 10) -/

#guard !predisputeAgreementBindsConsumer true true
#guard predisputeAgreementBindsConsumer false true
#guard !imposedSolutionBinds .consumer true false false
#guard imposedSolutionBinds .consumer true true false
#guard imposedSolutionBinds .trader true false true

/-! ## Limitation (Art. 12) -/

-- Limitation ends 30 June 2027; a non-binding procedure runs from 1 May to 15 August 2027.
#guard Date.ofDays (effectiveLimitationEnd .suspension ⟨2027, 6, 30⟩ ⟨2027, 5, 1⟩ ⟨2027, 8, 15⟩ false)
  == ⟨2027, 10, 14⟩
#guard Date.ofDays (effectiveLimitationEnd (.gracePeriod 30) ⟨2027, 6, 30⟩ ⟨2027, 5, 1⟩ ⟨2027, 8, 15⟩ false)
  == ⟨2027, 9, 14⟩
-- A binding procedure: no protection under Art. 12(1).
#guard Date.ofDays (effectiveLimitationEnd .suspension ⟨2027, 6, 30⟩ ⟨2027, 5, 1⟩ ⟨2027, 8, 15⟩ true)
  == ⟨2027, 6, 30⟩

/-! ## Trader information (Art. 13, C-380/19) -/

-- C-380/19: terms accessible on the website, ADR information on another page only.
def otherTab : TraderInfo := { committedOrObliged := true, onWebsite := true, inGTC := false }
#guard !art13_2Compliant .original otherTab
def inTerms : TraderInfo := { otherTab with inGTC := true }
#guard art13_2Compliant .original inTerms
-- The amended text also requires the website information to be prominent.
#guard !art13_2Compliant .amended2025 inTerms
#guard art13_2Compliant .amended2025 { inTerms with prominent := true }
-- A trader not committed or obliged to use ADR has no duty under Art. 13(1).
#guard art13_2Compliant .amended2025 { committedOrObliged := false }

-- Art. 13(3): an e-mail naming the entity without saying whether the trader will use it.
def email : AfterComplaint := { infoGiven := true, durableMedium := true }
#guard !art13_3Compliant .original email
#guard art13_3Compliant .amended2025 email

/-! ## Assistance and reports (Arts. 7(2), 14, 20(6)) -/

#guard !assistanceAvailable .original .trader
#guard assistanceAvailable .amended2025 .trader
#guard contactPointPlace .trader (.memberState "BE") (.memberState "FR") == .memberState "FR"
#guard reportIntervalMonths .amended2025 == 24
#guard authorityReportDue 2 == ⟨2026, 7, 9⟩
#guard authorityReportDue 3 == ⟨2030, 11, 1⟩

end EuLaw.Consumer.ADRTests
