import EuLawLean.Digital.EPrivacy

/-!
# Tests for `EuLaw.Digital.EPrivacy` (Directive 2002/58/EC)

Dates: Friday 4 December 2026, Monday 7 December 2026, Thursday 24 December 2026, Monday
28 December 2026 (checked with `Date.weekday` below). Breach times are minutes (`minuteOf`);
traffic and location data use day numbers (`Date.toDays`).
-/

namespace EuLaw.Digital.EPrivacy.Tests

open EuLaw.Time EuLaw.Digital.EPrivacy
open EuLaw.GDPR.Breach (minuteOf)

#guard (⟨2026, 12, 4⟩ : Date).weekday = .friday
#guard (⟨2026, 12, 24⟩ : Date).weekday = .thursday

/-! ## Dates (Arts. 15a, 17, 19, 20) -/

#guard entryIntoForce = ⟨2002, 7, 31⟩
#guard !directive97_66Repealed ⟨2003, 10, 30⟩
#guard directive97_66Repealed ⟨2003, 10, 31⟩
#guard penaltiesNotificationDate = ⟨2011, 5, 25⟩

/-! ## Scope (Arts. 1(3) and 3) -/

def mobileOperator : Processing :=
  { publiclyAvailableService := true, publicNetwork := true, inUnion := true }

#guard mobileOperator.inScope
-- A corporate intranet is not a publicly available service.
#guard !({ mobileOperator with publiclyAvailableService := false } : Processing).inScope
-- Art. 1(3): State security activities are outside the Directive.
#guard !({ mobileOperator with excludedStateActivity := true } : Processing).inScope

/-! ## Security (Art. 4(1a), 4(2)) -/

#guard (SecurityMeasures.mk true true true).meetsMinimum
#guard !(SecurityMeasures.mk true true false).meetsMinimum
#guard (NetworkRisk.mk true false).informOfRisk
#guard !(NetworkRisk.mk true false).informOfRemedies
#guard (NetworkRisk.mk true true).informOfRemedies

/-! ## Personal data breaches (Art. 4(3), Regulation 611/2013) -/

-- Detected on Friday 4 December 2026 at 14:30.
def detected : Nat := minuteOf ⟨2026, 12, 4⟩ 14 30

-- A billing database leak, not encrypted, likely to adversely affect subscribers.
def billingLeak : DataBreach := { detectedAt := detected, likelyAdverse := true }

#guard breachObligations billingLeak = ⟨true, true, true⟩

-- A minor breach, unlikely to adversely affect anyone: still notified to the authority.
def minorBreach : DataBreach := { detectedAt := detected, likelyAdverse := false }

#guard breachObligations minorBreach = ⟨true, false, true⟩

-- Encrypted laptop, demonstrated to the authority: no subscriber notification.
def encryptedLaptop : DataBreach :=
  { detectedAt := detected, likelyAdverse := true, protectionApplied := true,
    demonstratedToAuthority := true }

#guard !(breachObligations encryptedLaptop).notifySubscribers
-- Encrypted but not demonstrated: subscribers are notified.
def notDemonstrated : DataBreach := { encryptedLaptop with demonstratedToAuthority := false }

#guard (breachObligations notDemonstrated).notifySubscribers
-- The authority requires notification anyway.
#guard (breachObligations { encryptedLaptop with authorityRequires := true }).notifySubscribers

-- The 24 hours: the hour 14:00 to 15:00 does not count, so the period runs from 15:00 on Friday
-- to the end of 14:59 on Saturday.
#guard authorityDeadline billingLeak = minuteOf ⟨2026, 12, 5⟩ 15 0
#guard authorityOnTime billingLeak (minuteOf ⟨2026, 12, 5⟩ 14 59)
#guard !authorityOnTime billingLeak (minuteOf ⟨2026, 12, 5⟩ 15 0)
#guard authorityOnTime billingLeak (minuteOf ⟨2026, 12, 4⟩ 18 0)

-- Second notification: three days after an initial one on Friday 4 December end on Monday
-- 7 December (Saturday and Sunday count), but the period then has only one working day, so
-- Regulation 1182/71 Art. 3(5) extends it to Tuesday 8 December.
#guard secondNotificationLastDay [] (minuteOf ⟨2026, 12, 4⟩ 16 0) = (⟨2026, 12, 8⟩ : Date).toDays
#guard secondNotificationOnTime [] (minuteOf ⟨2026, 12, 4⟩ 16 0) (minuteOf ⟨2026, 12, 8⟩ 23 0)
#guard !secondNotificationOnTime [] (minuteOf ⟨2026, 12, 4⟩ 16 0) (minuteOf ⟨2026, 12, 9⟩ 9 0)
-- From Thursday 24 December, three days end on Sunday 27 December, moved to Monday 28 December
-- (Art. 3(4)); with 25 and 26 December as holidays, Monday is the only working day, so the
-- period runs to Tuesday 29 December (Art. 3(5)).
#guard secondNotificationLastDay [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩] (minuteOf ⟨2026, 12, 24⟩ 10 0)
  = (⟨2026, 12, 29⟩ : Date).toDays
-- A Monday initial notification: three days end on Thursday 10 December.
#guard secondNotificationLastDay [] (minuteOf ⟨2026, 12, 7⟩ 9 0) = (⟨2026, 12, 10⟩ : Date).toDays

/-! ## Confidentiality (Art. 5(1), 5(2)) -/

#guard !({} : Interception).lawful
#guard ({ allUsersConsent := true } : Interception).lawful
#guard ({ businessRecording := true } : Interception).lawful
#guard ({ conveyanceStorage := true } : Interception).lawful
#guard ({ art15Authorised := true } : Interception).lawful

/-! ## Terminal equipment (Art. 5(3), C-673/17 Planet49) -/

def fullInfo : ConsentRecord :=
  { given := true, informedOfPurposes := true, informedOfDuration := true,
    informedOfThirdParties := true }

-- Load balancing session cookie: transmission.
#guard ({ purpose := .transmission } : TerminalAccess).allowed
-- Shopping cart cookie for a service the user requested.
#guard ({ purpose := .strictlyNecessary true } : TerminalAccess).allowed
-- Strictly necessary for a service the user did not request: consent needed.
#guard !({ purpose := .strictlyNecessary false } : TerminalAccess).allowed
-- Advertising cookie without consent.
#guard !({ purpose := .other } : TerminalAccess).allowed
-- With valid consent.
#guard ({ purpose := .other, consent := fullInfo } : TerminalAccess).allowed
-- Planet49: a pre-checked box.
#guard !({ purpose := .other, consent := { fullInfo with preChecked := true } }
  : TerminalAccess).allowed
-- Planet49: no information on third-party access.
#guard !({ purpose := .other, consent := { fullInfo with informedOfThirdParties := false } }
  : TerminalAccess).allowed
-- Planet49: the same rule for non-personal data.
#guard !({ purpose := .other, personalData := false } : TerminalAccess).allowed
#guard !({ purpose := .other, personalData := true } : TerminalAccess).allowed

/-! ## Traffic data (Art. 6) -/

-- Day 0: the call; needed for transmission on day 0; bill can be challenged until day 180.
def callRecord : TrafficData :=
  { transmissionLastDay := 0, billingRelevant := true, challengeLastDay := 180 }

#guard callRecord.mayKeep 0
#guard callRecord.mayKeep 180
#guard callRecord.mustEraseOrAnonymise 181
-- Anonymised data may be kept.
#guard ({ callRecord with anonymised := true }).mayKeep 1000
-- Not relevant for billing (flat rate): erase after transmission.
#guard ({ callRecord with billingRelevant := false }).mustEraseOrAnonymise 1

-- Marketing consent given on day 10, needed until day 400.
def withMarketing : TrafficData :=
  { callRecord with marketing := some ⟨⟨10, true, none⟩, 400⟩ }

#guard withMarketing.mayKeep 300
#guard withMarketing.mustEraseOrAnonymise 401
-- Withdrawn on day 200.
def withdrawn : TrafficData := { callRecord with marketing := some ⟨⟨10, true, some 200⟩, 400⟩ }

#guard withdrawn.mayKeep 199
#guard withdrawn.mustEraseOrAnonymise 200
-- Consent without prior information (Art. 6(4)) does not count.
def uninformed : TrafficData := { callRecord with marketing := some ⟨⟨10, false, none⟩, 400⟩ }

#guard uninformed.mustEraseOrAnonymise 300

/-! ## Retention measures (Art. 15(1), C-511/18 La Quadrature du Net) -/

def generalForCrime : RetentionMeasure :=
  { scheme := .generalTrafficLocation, objective := .seriousCrime, limitedInTime := true,
    review := .court, safeguards := true, lastDay := 365 }

#guard !generalForCrime.permitted
#guard !({ generalForCrime with objective := .nationalSecurity } : RetentionMeasure).permitted
#guard ({ generalForCrime with objective := .nationalSecurity, genuineThreat := true }
  : RetentionMeasure).permitted

def noReview : RetentionMeasure :=
  { generalForCrime with
    objective := .nationalSecurity, genuineThreat := true, review := Review.none }

#guard !noReview.permitted
#guard ({ generalForCrime with scheme := .targeted true } : RetentionMeasure).permitted
#guard !({ generalForCrime with scheme := .targeted false } : RetentionMeasure).permitted
#guard ({ generalForCrime with scheme := .generalIPSource } : RetentionMeasure).permitted
#guard !({ generalForCrime with scheme := .generalIPSource, objective := .crime }
  : RetentionMeasure).permitted
#guard ({ generalForCrime with scheme := .civilIdentity, objective := .crime }
  : RetentionMeasure).permitted
#guard ({ generalForCrime with scheme := .expedited } : RetentionMeasure).permitted
#guard !({ generalForCrime with scheme := .expedited, review := .independentBody }
  : RetentionMeasure).permitted
#guard !({ generalForCrime with scheme := .targeted true, objective := .other }
  : RetentionMeasure).permitted

-- Traffic data kept under a targeted measure after the billing period.
#guard ({ callRecord with retention := some { generalForCrime with scheme := .targeted true } }
  : TrafficData).mayKeep 300
-- Not under a general measure for crime.
def underGeneralMeasure : TrafficData := { callRecord with retention := some generalForCrime }

#guard underGeneralMeasure.mustEraseOrAnonymise 300

#guard Provision.restrictable .art5
#guard Provision.restrictable .art8_1to4
#guard !Provision.restrictable .art13
#guard !Provision.restrictable .art12

/-! ## Billing and line identification (Arts. 7, 8, 10, 11) -/

def fullService : CallService :=
  { nonItemisedBills := true, clipOffered := true, clipBeforeCall := true, colpOffered := true,
    perCallBlocking := true, perLineBlocking := true, incomingSuppression := true,
    rejectAnonymous := true, connectedSuppression := true, publicInformed := true,
    stopForwarding := true }

#guard fullService.compliant
#guard !({ fullService with nonItemisedBills := false } : CallService).compliant
#guard !({ fullService with rejectAnonymous := false } : CallService).compliant
-- Art. 8(3) only where the identification is presented before the call is established.
#guard ({ fullService with rejectAnonymous := false, clipBeforeCall := false }
  : CallService).compliant
#guard !({ fullService with stopForwarding := false } : CallService).compliant
-- No identification offered: Art. 8 imposes nothing.
#guard ({ nonItemisedBills := true, stopForwarding := true } : CallService).compliant

#guard CallRoute.paragraphApplies .toThirdCountry 1
#guard !CallRoute.paragraphApplies .toThirdCountry 2
#guard CallRoute.paragraphApplies .fromThirdCountry 3
#guard !cliPresented true none
#guard cliPresented true (some .maliciousCallTracing)
#guard cliPresented true (some .emergencyService)

/-! ## Location data (Arts. 9, 10(b)) -/

def navigation : LocationProcessing :=
  { consent := some ⟨5, true, none⟩, valueAddedService := true, withinNecessary := true }

#guard navigation.allowed 10
#guard !navigation.allowed 4
#guard !({ navigation with temporarilyRefused := true } : LocationProcessing).allowed 10
#guard ({ navigation with temporarilyRefused := true, override := some .emergencyService }
  : LocationProcessing).allowed 10
#guard !({ navigation with temporarilyRefused := true, override := some .maliciousCallTracing }
  : LocationProcessing).allowed 10
#guard !({ navigation with valueAddedService := false } : LocationProcessing).allowed 10
#guard ({ anonymised := true } : LocationProcessing).allowed 0

/-! ## Directories (Arts. 12, 16) -/

def listed : DirectoryEntry :=
  { naturalPerson := true, informedBefore := true, opportunityGiven := true,
    freeOfCharge := true }

#guard listed.lawful false
#guard !({ listed with informedBefore := false } : DirectoryEntry).lawful false
#guard !({ listed with objected := true } : DirectoryEntry).lawful false
-- Art. 12(3): reverse search where national law asks for additional consent.
#guard ({ listed with otherPurpose := true } : DirectoryEntry).lawful false
#guard !({ listed with otherPurpose := true } : DirectoryEntry).lawful true
#guard ({ listed with otherPurpose := true, additionalConsent := true }
  : DirectoryEntry).lawful true
-- Art. 12(4): a company.
#guard ({ naturalPerson := false } : DirectoryEntry).lawful true
-- Art. 16(1): an old printed edition.
#guard ({ naturalPerson := true, legacyEdition := true } : DirectoryEntry).lawful false
-- Art. 16(2): an entry from before transposition remains unless the subscriber objects.
#guard ({ naturalPerson := true, preExistingEntry := true } : DirectoryEntry).lawful false
#guard !({ naturalPerson := true, preExistingEntry := true, objected := true }
  : DirectoryEntry).lawful false

/-! ## Unsolicited communications (Art. 13) -/

def customer : CustomerRelation :=
  { obtainedInSale := true, similarProducts := true, objectionOfferedAtCollection := true }

def newsletter : Message :=
  { channel := .email, customer := some customer, optOutInMessage := true }

#guard verdict .optIn newsletter = .allowed
-- No opt-out link in this message.
#guard verdict .optIn { newsletter with optOutInMessage := false } = .prohibited
-- Other products.
def otherProducts : CustomerRelation := { customer with similarProducts := false }

#guard verdict .optIn { newsletter with customer := some otherProducts } = .prohibited
-- Refused at collection.
#guard verdict .optIn
  { newsletter with customer := some { customer with refusedAtCollection := true } } = .prohibited
-- Not a customer, no consent.
#guard verdict .optOut { channel := .email } = .prohibited
-- Not a customer, with consent.
#guard verdict .optOut { channel := .email, consent := true } = .allowed
-- Concealed sender, even with consent.
#guard verdict .optIn { channel := .email, consent := true, senderConcealed := true } = .prohibited
#guard verdict .optIn { channel := .email, consent := true, validStopAddress := false }
  = .prohibited
-- Automated call and fax to a customer without consent: no soft opt-in.
#guard verdict .optOut { newsletter with channel := .automatedCall } = .prohibited
#guard verdict .optOut { newsletter with channel := .fax } = .prohibited
-- SMS to a company without consent: national law (Art. 13(5)).
#guard verdict .optIn { channel := .email, naturalPerson := false } = .nationalLaw
-- Person calls: national choice (Art. 13(3)).
#guard verdict .optIn { channel := .personCall } = .prohibited
#guard verdict .optIn { channel := .personCall, consent := true } = .allowed
#guard verdict .optOut { channel := .personCall } = .allowed
#guard verdict .optOut { channel := .personCall, objectedToCalls := true } = .prohibited
#guard verdict .optOut { channel := .personCall, naturalPerson := false } = .nationalLaw

end EuLaw.Digital.EPrivacy.Tests
