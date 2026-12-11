import EuLawLean.CriminalProcedure.InformationSystemsAttacks

/-!
# Directive 2013/40/EU: tests

Worked cases for `InformationSystemsAttacks.lean`. The cases are invented and typical of the
Directive: a hacker guessing a weak password, a ransomware gang, a DDoS botnet against a power
grid operator, a seller of stolen credentials and a penetration tester.
-/

namespace EuLaw.CriminalProcedure.InformationSystemsAttacksTests

open EuLaw.Time EuLaw.CriminalProcedure.InformationSystemsAttacks
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis Sanction)

/-! ## Dates and addressees (Arts. 15 to 19) -/

-- Art. 18: published 14 August 2013, in force 3 September 2013.
#guard entryIntoForce == ⟨2013, 9, 3⟩
#guard transpositionDeadline == ⟨2015, 9, 4⟩
#guard commissionReportDue == ⟨2017, 9, 4⟩
-- Recitals 31 and 32: Ireland bound, Denmark not; Framework Decision 2005/222 still binds Denmark.
#guard bound .ireland
#guard !bound .denmark
#guard frameworkDecisionStillApplies .denmark
#guard !frameworkDecisionStillApplies .otherMemberState

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): a router processing data under a programme. -/
def router : Device := ⟨true⟩
/-- Art. 2(a): a passive cable processing nothing. -/
def dumbCable : Device := ⟨false⟩

-- Art. 2(a): a home network of a router and a cable is an information system; a cable alone is not.
#guard isInformationSystem [router, dumbCable] true
#guard !isInformationSystem [dumbCable] false
#guard !isInformationSystem [router, dumbCable] false
-- Art. 2(d): an employee authorised by the owner but acting against national law acts without right.
#guard withoutRight true false
#guard !withoutRight true true
#guard withoutRight false true

/-! ## Arts. 3 and 8: a hacker guessing a weak password -/

/-- Art. 3: access by guessing a password, infringing a security measure. -/
def passwordGuess : AccessFacts := ⟨true, true, true, true, false⟩
/-- Art. 3: access to an unprotected network share. -/
def openShare : AccessFacts := ⟨true, true, true, false, false⟩
/-- Art. 3 and recital 11: a minor access. -/
def trivialPeek : AccessFacts := ⟨true, true, true, true, true⟩

#guard passwordGuess.required
-- Art. 3: no security measure infringed (an open share), no obligation to criminalise.
#guard !openShare.required
-- Art. 3 and recital 11: a minor case need not be punishable; punishing it is still compliant (Art. 1).
#guard !trivialPeek.required
#guard nationalLawCompliant trivialPeek.required true
#guard !nationalLawCompliant passwordGuess.required false
-- Art. 8(2): attempted access need not be punishable; incitement must be.
#guard !modeRequired .illegalAccess .attempt
#guard modeRequired .illegalAccess .incitement

/-! ## Arts. 4, 5 and 9: a ransomware gang -/

/-- Art. 4: ransomware encrypting a hospital network. -/
def ransomwareSystem : SystemInterferenceFacts :=
  ⟨[.inputting, .renderingInaccessible], true, true, true, false⟩
/-- Art. 5: the same ransomware as data interference. -/
def ransomwareData : DataInterferenceFacts := ⟨[.renderingInaccessible], true, true, true, false⟩
/-- Art. 5: data merely inputted. -/
def spamOnly : DataInterferenceFacts := ⟨[.inputting], true, true, true, false⟩

#guard ransomwareSystem.required
#guard ransomwareData.required
-- Art. 5: inputting alone is not data interference.
#guard !spamOnly.required
-- Art. 8(2): attempted ransomware must be punishable.
#guard modeRequired .dataInterference .attempt

/-- Art. 9(4)(a) and (5): a ransomware gang using stolen identities. -/
def ransomwareGang : PenaltyCase :=
  ⟨.dataInterference, .perpetration, false, [.criminalOrganisation, .identityMisuse]⟩

-- Art. 9(4)(a): five years; Art. 9(5) adds no floor.
#guard requiredFloor ransomwareGang == some 60
#guard !maximumCompliant ransomwareGang 48
#guard maximumCompliant ransomwareGang 60
-- Art. 9(5): identity misuse may aggravate, unless already covered by another offence.
#guard identityMisuseMayAggravate .dataInterference true true true true false
#guard !identityMisuseMayAggravate .dataInterference true true true true true
#guard !identityMisuseMayAggravate .interception true true true true false

/-! ## Art. 9(3) and (4)(c): a DDoS botnet against a power grid operator -/

-- Art. 9(3): a significant number of systems through a purpose-built tool.
#guard botnetAggravation true true
#guard !botnetAggravation true false
-- Recital 4: a power grid is essential for vital functions with significant impact.
#guard recital4Critical true true

/-- Art. 9(3): a DDoS attack through a botnet. -/
def ddos : PenaltyCase := ⟨.systemInterference, .perpetration, false, [.botnet]⟩
/-- Art. 9(3) and (4)(c): a botnet attack on a power grid operator. -/
def ddosGrid : PenaltyCase :=
  ⟨.systemInterference, .perpetration, false, [.botnet, .criticalInfrastructure]⟩

#guard requiredFloor ddos == some 36
#guard requiredFloor ddosGrid == some 60
#guard !maximumCompliant ddos 24
#guard maximumCompliant ddos 36
-- Arts. 8 and 9: an aider of the botnet attack falls under Art. 9(1) only.
#guard requiredFloor { ddos with mode := .aidingAndAbetting } == none
#guard art9_1Compliant .systemInterference .aidingAndAbetting true
#guard !art9_1Compliant .systemInterference .aidingAndAbetting false

/-! ## Arts. 6, 7 and 9(2): interception and tools -/

/-- Art. 6: sniffing a private Wi-Fi network. -/
def wifiSniffing : InterceptionFacts := ⟨true, .nonPublic, true, true, false⟩
/-- Art. 6: capturing electromagnetic emissions of a screen. -/
def tempest : InterceptionFacts := ⟨true, .electromagneticEmissions, true, true, false⟩
/-- Art. 6: receiving a public broadcast. -/
def publicBroadcast : InterceptionFacts := ⟨true, .publicTransmission, true, true, false⟩

#guard wifiSniffing.required
#guard tempest.required
#guard !publicBroadcast.required

/-- Art. 7(b): selling stolen passwords for illegal access. -/
def credentialSale : ToolFacts := ⟨.sale, .accessCredential, true, true, [.illegalAccess], false⟩
/-- Art. 7(a) and recital 16: a penetration-testing kit. -/
def penTestKit : ToolFacts := ⟨.production, .programme true, true, false, [], false⟩
/-- Art. 7: an exploit merely kept. -/
def keptExploit : ToolFacts := ⟨.possession, .programme true, true, true, [.dataInterference], false⟩

#guard credentialSale.required
-- Art. 7 and recital 16: a penetration-testing kit made for a legitimate purpose is outside.
#guard !penTestKit.required
-- Art. 7: mere possession is not listed.
#guard !keptExploit.required

-- Art. 9(2): two years for Arts. 3, 6 and 7; aggravations do not reach them.
#guard requiredFloor ⟨.tools, .perpetration, false, [.criminalOrganisation]⟩ == some 24
#guard requiredFloor ⟨.interception, .perpetration, false, []⟩ == some 24
#guard requiredFloor ⟨.interception, .perpetration, true, []⟩ == none

/-! ## Arts. 10 and 11: a security company and its manager -/

/-- Art. 10(1)(b): a manager with authority to take decisions. -/
def companyCase : LegalPersonFacts :=
  ⟨.withLegalPersonality, .dataInterference, .perpetration, true, some .decisions, false⟩
/-- Art. 10(2): an employee left unsupervised. -/
def supervisionCase : LegalPersonFacts :=
  ⟨.withLegalPersonality, .illegalAccess, .perpetration, true, none, true⟩
/-- Art. 2(c): a ministry exercising State authority. -/
def ministryCase : LegalPersonFacts :=
  ⟨.stateOrPublicAuthority, .illegalAccess, .perpetration, true, some .control, false⟩
/-- Arts. 8(2) and 10: an attempted access by a representative. -/
def attemptedAccessCase : LegalPersonFacts :=
  ⟨.withLegalPersonality, .illegalAccess, .attempt, true, some .representation, false⟩

#guard liabilityBasis companyCase == some .leadingPosition
#guard liabilityBasis supervisionCase == some .lackOfSupervision
#guard liabilityBasis ministryCase == none
-- Art. 10 covers Arts. 3 to 8 only: an attempted access is not among them.
#guard liabilityBasis attemptedAccessCase == none
#guard naturalPersonsProsecutable (liabilityBasis companyCase)
-- Art. 11: fines mandatory under Art. 10(1), not under Art. 10(2).
#guard art11Compliant .leadingPosition [.fine, .closure] true
#guard !art11Compliant .leadingPosition [.closure] true
#guard art11Compliant .lackOfSupervision [.judicialSupervision] true

/-! ## Art. 12: jurisdiction -/

-- Art. 12(2)(b): a hacker in a third country attacks a server on the territory.
/-- Art. 12(2)(b): an attack from abroad on a system on the territory. -/
def remoteAttack : JurisdictionFacts := ⟨false, true, false, false, false, false, false⟩
-- Art. 12(1)(b): a national attacks abroad; the act is an offence there.
/-- Art. 12(1)(b): a national acting abroad, double criminality met. -/
def nationalAbroad : JurisdictionFacts := ⟨false, false, false, true, true, false, false⟩
-- Art. 12(3)(a): a resident (not a national) attacks abroad.
/-- Art. 12(3)(a): a resident acting abroad. -/
def residentAbroad : JurisdictionFacts := ⟨false, false, false, false, true, true, false⟩

#guard jurisdictionMandatory remoteAttack
#guard jurisdictionMandatory nationalAbroad
#guard !jurisdictionMandatory residentAbroad
#guard informCommission residentAbroad true
#guard !informCommission nationalAbroad true
#guard !informCommission residentAbroad false

/-! ## Arts. 13 and 14 -/

-- Art. 13(1): an urgent request received on 10 March 2025 at 09:30; the eight hours start at
-- 10:00 and the indication must be given before 18:00.
/-- Art. 13(1): receipt of an urgent request at 09:30 on 10 March 2025. -/
def received : Nat := EuLaw.GDPR.Breach.minuteOf ⟨2025, 3, 10⟩ 9 30

#guard urgentIndicationDue received == EuLaw.GDPR.Breach.minuteOf ⟨2025, 3, 10⟩ 18 0
#guard indicationCompliant received ⟨EuLaw.GDPR.Breach.minuteOf ⟨2025, 3, 10⟩ 17 59, true, true⟩
#guard !indicationCompliant received ⟨EuLaw.GDPR.Breach.minuteOf ⟨2025, 3, 10⟩ 18 0, true, true⟩
#guard !indicationCompliant received ⟨EuLaw.GDPR.Breach.minuteOf ⟨2025, 3, 10⟩ 12 0, true, false⟩
#guard indicationCompliant received ⟨EuLaw.GDPR.Breach.minuteOf ⟨2025, 3, 10⟩ 12 0, false, false⟩
#guard (Art13Duties.mk true true true true).compliant
#guard !(Statistics.mk true true false true).compliant

end EuLaw.CriminalProcedure.InformationSystemsAttacksTests
