import EuLawLean.Banking.WindingUp

/-!
# Directive 2001/24/EC: tests

Invented institutions and cases. A bank with its head office in Portugal and branches in Spain
and France; a US bank with branches in Ireland and Luxembourg. The holiday list for the Official
Journal deadline is illustrative (25 and 26 December 2026, 1 January 2027).
-/

namespace EuLaw.Banking.WindingUpTests

open EuLaw.Time EuLaw.Banking.WindingUp
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.Institutions.OfficialJournal (Language)

/-! ## Scope and competence (Arts. 1 to 3, 8, 9, 19) -/

def bancoPT : Institution := { headOffice := .PT, branches := [.ES, .FR] }
def usBank : Institution := { headOffice := .US, branches := [.IE, .LU, .UK] }
def usBankOneBranch : Institution := { headOffice := .US, branches := [.IE] }
def icelandicBank : Institution := { headOffice := .IS, branches := [.FR, .UK] }

-- Art. 1(4): a BRRD holding company is in scope only when resolution tools are applied.
#guard inScope .brrdEntity false == false
#guard inScope .brrdEntity true == true
#guard inScope .investmentFirm false == true
-- Art. 1(5): Arts. 4 and 7 yield to BRRD Art. 83.
#guard arts4and7Apply true == false
-- Art. 2 and C-526/14: burden sharing and a bridge institution are reorganisation measures.
#guard Measure.burdenSharing.isReorganisation
#guard (Measure.resolutionTool .bridgeInstitution).isReorganisation
#guard (Measure.other true false).isReorganisation == false
-- Arts. 3(1), 9(1): only Portugal decides; Spain, host of a branch, does not.
#guard competent bancoPT .PT
#guard competent bancoPT .ES == false
-- C-85/12 para. 87: the Directive applies in Iceland through the EEA Agreement.
#guard competent icelandicBank .IS
#guard competent icelandicBank .FR == false
-- Art. 1(2): third-country rules need branches in two Member States (the UK does not count).
#guard usBank.thirdCountryRulesApply
#guard usBankOneBranch.thirdCountryRulesApply == false
#guard bancoPT.thirdCountryRulesApply == false
-- Arts. 8, 19: Ireland decides on the Irish branch and informs Luxembourg only.
#guard competent usBank .IE
#guard competent usBank .UK == false
#guard othersToInform usBank .IE == [.LU]

/-! ## Information timing (Arts. 4, 9(2)) -/

#guard timely true .immediatelyAfter == false
#guard timely false .immediatelyAfter
#guard timely true .before

/-! ## Universal effect (Arts. 3(2), 6(5), 9(1)) -/

def openingPT : Decision :=
  { institution := bancoPT, proceeding := .windingUp, decidedBy := .PT,
    effectiveAtHome := ⟨2026, 12, 11⟩, publicationCondition := false }
def openingByES : Decision := { openingPT with decidedBy := .ES }
def resolutionWithCondition : Decision :=
  { openingPT with proceeding := .reorganisation, publicationCondition := true }
def hostUnknownMeasure : HostFacts := { providesForMeasure := false, conditionsMet := false }

-- Effective in France the day it is effective in Portugal, though French law has no such measure.
#guard effectiveIn openingPT .FR ⟨2026, 12, 11⟩ hostUnknownMeasure
#guard effectiveIn openingPT .FR ⟨2026, 12, 10⟩ hostUnknownMeasure == false
-- Not in a third State, and not where the deciding authority is not the home one.
#guard effectiveIn openingPT .US ⟨2026, 12, 11⟩ hostUnknownMeasure == false
#guard effectiveIn openingByES .FR ⟨2026, 12, 11⟩ hostUnknownMeasure == false
-- Art. 6(5), C-498/22: no publication needed unless home law makes it a condition.
#guard effectiveAgainstCreditors openingPT .ES ⟨2027, 1, 4⟩ hostUnknownMeasure false
#guard effectiveAgainstCreditors resolutionWithCondition .ES ⟨2027, 1, 4⟩ hostUnknownMeasure false == false
#guard effectiveAgainstCreditors resolutionWithCondition .ES ⟨2027, 1, 4⟩ hostUnknownMeasure true
-- C-504/19: no unconditional recognition of a retroactive retransfer undoing judgments.
#guard recognisedInPendingMerits true true == false
#guard recognisedInPendingMerits true false

/-! ## Publication (Arts. 6, 13) -/

def twoPapersEach : Publication :=
  { inOJ := true, papers := fun c => if c == .ES || c == .FR then 2 else 0 }
def onePaperInFrance : Publication :=
  { inOJ := true, papers := fun c => if c == .ES then 2 else if c == .FR then 1 else 0 }

#guard art6Required true true
#guard art6Required true false == false
#guard publicationSufficient [.ES, .FR] twoPapersEach
#guard publicationSufficient [.ES, .FR] onePaperInFrance == false
-- Art. 6(3): dispatched Friday 18 December 2026; twelve days end on Wednesday 30 December.
#guard ojDeadline [] ⟨2026, 12, 18⟩ == ⟨2026, 12, 30⟩
-- Dispatched 20 December 2026: day twelve is Friday 1 January 2027, a holiday: Monday 4 January.
#guard ojDeadline [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩] ⟨2026, 12, 20⟩ == ⟨2027, 1, 4⟩

def goodExtract : Extract :=
  { purpose := true, legalBasis := true, appealTimeLimits := true, expiryDate := true,
    appealAddress := true, languagesConcerned := true }
def noExpiryDate : Extract := { goodExtract with expiryDate := false }

#guard goodExtract.complete
#guard noExpiryDate.complete == false

/-! ## Creditors (Arts. 7, 14, 16, 17) -/

-- Art. 14: a known German creditor of the Portuguese bank is informed if lodgement is required.
#guard art14Inform .PT .DE true true
#guard art14Inform .PT .DE true false == false
#guard art14Inform .PT .PT true true == false
-- Art. 7(1): reorganisation, compulsory notification at home; not where BRRD Art. 83 applies.
#guard art7Inform .PT .DE true false true false
#guard art7Inform .PT .DE true false true true == false

def noticePT : Notice :=
  { timeLimits := true, penalties := true, receivingBody := true, otherMeasures := true,
    securedCreditorsIndicated := true, language := .pt, headingInAllLanguages := true }
def noticeInEnglish : Notice := { noticePT with language := .en }

#guard noticePT.valid [.pt]
#guard noticeInEnglish.valid [.pt] == false

-- Art. 16(1): the German tax authority has the right; a US creditor gets none from Art. 16(1).
#guard art16Right .PT .DE true
#guard art16Right .PT .US false == false

def lodgementDE : Lodgement :=
  { language := .de, headingLanguage := .pt, supportingDocuments := true, nature := true,
    dateArisen := true, amount := true, securityIndicated := true }
def lodgementDEHeadingDE : Lodgement := { lodgementDE with headingLanguage := .de }
def lodgementNoAmount : Lodgement := { lodgementDE with amount := false }

-- Art. 17(2): German text, Portuguese heading; translation may be required.
#guard lodgementDE.languageOk [.pt] [.de]
#guard lodgementDEHeadingDE.languageOk [.pt] [.de] == false
#guard translationMayBeRequired [.pt] lodgementDE
-- Art. 16(3): amount missing, unless home law runs an observations procedure.
#guard lodgementNoAmount.contentOk false == false
#guard lodgementNoAmount.contentOk true

-- Art. 16(2): a German depositor ranks with Portuguese depositors of the same class.
def germanDepositor : LodgedClaim := { creditorState := .DE, rank := .preferredDeposits }
def portugueseDepositor : LodgedClaim := { creditorState := .PT, rank := .preferredDeposits }

#guard ranking .current germanDepositor == ranking .current portugueseDepositor

/-! ## Art. 15: honouring of obligations -/

-- Publication under Art. 13 on 18 December 2026.
#guard deemedDischarged ⟨2026, 12, 17⟩ (some ⟨2026, 12, 18⟩) none
#guard deemedDischarged ⟨2026, 12, 18⟩ (some ⟨2026, 12, 18⟩) none == false
-- The payer proves actual unawareness after publication.
#guard deemedDischarged ⟨2026, 12, 21⟩ (some ⟨2026, 12, 18⟩) (some false)
-- The liquidator proves actual awareness before publication.
#guard deemedDischarged ⟨2026, 12, 17⟩ (some ⟨2026, 12, 18⟩) (some true) == false

/-! ## The choice of law (Arts. 10, 20 to 32) -/

def windingUpPT : Context := { home := .PT, proceeding := .windingUp, judicial := false }
def adminReorgPT : Context := { home := .PT, proceeding := .reorganisation, judicial := false }
def judicialReorgPT : Context := { home := .PT, proceeding := .reorganisation, judicial := true }

-- Art. 10(2)(h): ranking under Portuguese law.
#guard determine windingUpPT (.aspect .distribution) == ⟨.lexConcursus, .PT⟩
-- Art. 20(a): Spanish employees of the Madrid branch: Spanish law.
#guard determine windingUpPT (.employment .ES) == ⟨.art20a, .ES⟩
-- Art. 20(a): a contract under Swiss law is not within Art. 20(a): home law.
#guard determine windingUpPT (.employment .CH) == ⟨.lexConcursus, .PT⟩
-- Art. 20(b), (c): a lease of a Paris office; a mortgage on a ship registered in Malta.
#guard determine windingUpPT (.immovableUse .FR) == ⟨.art20b, .FR⟩
#guard determine windingUpPT (.registeredRight .MT) == ⟨.art20c, .MT⟩
-- Art. 21: a pledge over securities situated in Luxembourg is not affected; in Lisbon it is.
#guard determine windingUpPT (.rightInRe .LU) == ⟨.art21, .LU⟩
#guard determine windingUpPT (.rightInRe .PT) == ⟨.lexConcursus, .PT⟩
#guard (determine windingUpPT (.rightInRe .LU)).ground.shields
-- Art. 22: servers bought under reservation of title, located in Ireland.
#guard determine windingUpPT (.reservationOfTitle .IE) == ⟨.art22_1, .IE⟩
#guard determine windingUpPT (.saleByInstitution true .IT) == ⟨.art22_2, .IT⟩
#guard determine windingUpPT (.saleByInstitution false .IT) == ⟨.lexConcursus, .PT⟩
-- Art. 23: set-off permitted by the English law governing the loan.
#guard determine windingUpPT (.setOff .UK true) == ⟨.art23, .UK⟩
#guard determine windingUpPT (.setOff .UK false) == ⟨.lexConcursus, .PT⟩
-- Art. 24: bonds held in a Belgian central securities depository.
#guard determine windingUpPT (.bookEntryEnforcement .BE) == ⟨.art24, .BE⟩
-- Arts. 25, 26: ISDA netting under English law; a repo under New York law; BRRD stay.
#guard determine windingUpPT (.netting .UK false) == ⟨.art25, .UK⟩
#guard determine windingUpPT (.repo .US false) == ⟨.art26, .US⟩
#guard determine windingUpPT (.netting .UK true) == ⟨.brrd68_71, .PT⟩
-- Art. 27: trades on the Frankfurt regulated market under German law.
#guard determine windingUpPT (.regulatedMarket .DE) == ⟨.art27, .DE⟩
-- Art. 30: a payment governed by Dutch law that Dutch law does not allow to be challenged.
#guard determine windingUpPT (.detrimentalAct .NL false true) == ⟨.art30, .NL⟩
#guard determine windingUpPT (.detrimentalAct .NL false false) == ⟨.lexConcursus, .PT⟩
#guard determine judicialReorgPT (.detrimentalAct .NL false true) == ⟨.art30, .NL⟩
#guard determine adminReorgPT (.detrimentalAct .NL false true) == ⟨.lexConcursus, .PT⟩
-- Art. 31: a sale of a Viennese building after opening, for a price.
#guard determine windingUpPT (.disposalAfterOpening .immovable true .AT) == ⟨.art31, .AT⟩
#guard determine windingUpPT (.disposalAfterOpening .immovable false .AT) == ⟨.lexConcursus, .PT⟩
-- Art. 32: a lawsuit on the merits in Madrid on a divested asset; C-85/12 attachment in Paris.
#guard determine windingUpPT (.lawsuit .ES true true) == ⟨.art32, .ES⟩
#guard determine windingUpPT (.lawsuit .FR false true) == ⟨.lexConcursus, .PT⟩

/-! ## Liquidators, registration, secrecy (Arts. 12, 28, 29, 33) -/

#guard authorisationWithdrawn true true
#guard mayCarryOnActivity true true false == false
#guard Power.realiseAssets.exercisable
#guard Power.useForce.exercisable == false
#guard Formality.legalisation.mayBeRequired == false
#guard registrationTakesPlace false true
-- C-45/21: information obtained outside the listed procedures is not covered by Art. 33.
#guard boundBySecrecy .listedProcedure false false
#guard boundBySecrecy .otherImplementation false false == false
#guard boundBySecrecy .listedProcedure false true == false

/-! ## Dates (Arts. 34, 35) -/

#guard newRulesApply ⟨2004, 5, 6⟩
#guard priorLawApplies ⟨2004, 5, 4⟩
#guard newRulesApply ⟨2004, 5, 5⟩ == false

end EuLaw.Banking.WindingUpTests
