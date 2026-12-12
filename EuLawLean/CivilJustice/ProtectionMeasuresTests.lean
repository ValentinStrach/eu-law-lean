import EuLawLean.CivilJustice.ProtectionMeasures

/-! # Civil protection measures recognised across borders under Regulation 606/2013 -/

namespace EuLaw.CivilJustice.ProtectionMeasures.Tests

open EuLaw.Time

/-- Art. 2 and Art. 3: a French civil court orders a contact restriction for two natural persons. -/
private def order : Measure := {
  origin := .france, ordered := ⟨2024, 2, 27⟩, authority := .judicial,
  civilMatter := true, familyRegulationApplies := false, lawfulUnderOriginLaw := true,
  bothNaturalPersons := true, protectsIntegrityAtRisk := true, obligations := [.contact] }

-- Art. 22: the first day of application is included; the date proceedings began is immaterial.
#guard entryIntoForce == ⟨2013, 7, 19⟩
#guard ({ order with ordered := ⟨2015, 1, 11⟩ }).inScope .ireland
#guard !({ order with ordered := ⟨2015, 1, 10⟩ }).inScope .ireland

-- Arts. 2 and 3: a domestic order, a non-participating State, family proceedings,
-- or a non-judicial issuer lacking judicial review each independently fall outside scope.
#guard !order.inScope .france && !order.inScope .denmark
#guard !({ order with origin := .denmark }).inScope .france
#guard !({ order with familyRegulationApplies := true }).inScope .belgium
#guard !({ order with authority := .other true true false true }).inScope .belgium
#guard ({ order with authority := .other true true true true }).inScope .belgium
#guard !({ order with obligations := [] }).inScope .belgium

/-- Art. 6: an ex parte order served on the person, with a remedy in the State of origin. -/
private def served : CertificateSafeguards := {
  measureNotified := true, orderedInDefault := false, timelyOpportunityToDefend := false,
  exParte := true, rightToChallenge := true }

#guard mustIssueCertificate true served
#guard !mustIssueCertificate false served
#guard !mustIssueCertificate true { served with rightToChallenge := false }
#guard !mustIssueCertificate true { served with measureNotified := false }
#guard !mustIssueCertificate true { served with orderedInDefault := true }
#guard mustIssueCertificate true { served with orderedInDefault := true, timelyOpportunityToDefend := true }

-- Art. 4(3)-(4): leap-day issuance. Under the calendar convention the twelve months end
-- in February, not after a fixed count of days. An earlier expiry in France caps the period.
#guard calendarExpiry ⟨2024, 2, 29⟩ none == (⟨2025, 2, 28⟩ : Date).toDays
#guard calendarExpiry ⟨2024, 2, 29⟩ (some ⟨2024, 8, 31⟩) == (⟨2024, 8, 31⟩ : Date).toDays
#guard calendarExpiry ⟨2024, 2, 29⟩ (some ⟨2030, 3, 1⟩) == (⟨2025, 2, 28⟩ : Date).toDays

/-- Art. 4(2): authentic copy and origin certificate, with no translation needed. -/
private def documents : InvocationDocuments := ⟨true, true, false, false⟩

/-- Art. 4(3)-(4): the expiry recorded by the issuing court in this example. -/
private def period : CertificatePeriod := ⟨⟨2024, 2, 29⟩, ⟨2025, 2, 28⟩⟩

#guard !period.effectiveOn ⟨2024, 2, 28⟩ true
#guard period.effectiveOn ⟨2024, 2, 29⟩ true
#guard period.effectiveOn ⟨2025, 2, 28⟩ true
#guard !period.effectiveOn ⟨2025, 3, 1⟩ true
#guard !period.effectiveOn ⟨2024, 3, 1⟩ false
#guard !({ documents with authenticCopy := false }).complete
#guard !({ documents with validOriginCertificate := false }).complete
#guard !({ documents with languageConversionNeeded := true }).complete
#guard ({ documents with languageConversionNeeded := true, compliantLanguageConversion := true }).complete

-- Art. 4(4): a certificate issued on a leap day erroneously records a seven-year period.
-- All other requirements are met. The last day under the stated convention passes; the
-- following day and a date in 2030 both fail. An earlier certified end still binds.
private def excessiveExpiry : CertificatePeriod := { period with certifiedExpiry := ⟨2031, 2, 28⟩ }
#guard canInvokeEffect order .contact .belgium documents excessiveExpiry ⟨2025, 2, 28⟩ true false []
#guard !canInvokeEffect order .contact .belgium documents excessiveExpiry ⟨2025, 3, 1⟩ true false []
#guard !canInvokeEffect order .contact .belgium documents excessiveExpiry ⟨2030, 1, 2⟩ true false []
#guard !canInvokeEffect order .contact .belgium documents
  { period with certifiedExpiry := ⟨2024, 8, 31⟩ } ⟨2024, 9, 1⟩ true false []

-- Arts. 12 and 13: no own-motion refusal. A domestic disagreement on the merits or a
-- different local remedy does not block the order; either statutory conflict suffices on application.
#guard !canInvokeEffect order .proximity .belgium documents period period.issued true false []
#guard canInvokeEffect order .contact .belgium documents period period.issued true false [.irreconcilableJudgment]
#guard canInvokeEffect order .contact .belgium documents period period.issued true true [.meritsDisagreement, .noDomesticEquivalent]
#guard !canInvokeEffect order .contact .belgium documents period period.issued true true [.manifestPublicPolicyConflict]
#guard !canInvokeEffect order .contact .belgium documents period period.issued true true [.irreconcilableJudgment]

-- Withdrawal Agreement Art. 67(3)(f): both UK-to-EU and EU-to-UK recognition use the
-- date of the actual certificate. The date of the order alone does not preserve the route.
private def historicalOrder (origin : RecognitionState) : CertificateMeasure :=
  { order.forCertificate with origin, ordered := ⟨2020, 12, 15⟩, obligations := [.contact, .proximity] }
private def ukOrder := historicalOrder .unitedKingdom
private def frenchOrder := historicalOrder (.member .france)
private def lastDayCertificate : CertificatePeriod := ⟨⟨2020, 12, 31⟩, ⟨2030, 12, 31⟩⟩
private def firstDayCertificate : CertificatePeriod := ⟨⟨2021, 1, 1⟩, ⟨2030, 12, 31⟩⟩
private def springUse : Date := ⟨2021, 3, 5⟩

#guard canInvokeCertificateEffect ukOrder .contact (.member .france) documents lastDayCertificate
  springUse true false []
#guard canInvokeCertificateEffect frenchOrder .proximity .unitedKingdom documents lastDayCertificate
  springUse true false []
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents firstDayCertificate
  springUse true false []
#guard !canInvokeCertificateEffect frenchOrder .contact .unitedKingdom documents firstDayCertificate
  springUse true false []
#guard !ukOrder.inScopeAtIssue (.member .france)
#guard !canInvokeCertificateEffect ukOrder .contact (.member .denmark) documents lastDayCertificate
  springUse true false []
#guard !canInvokeCertificateEffect ukOrder .contact .unitedKingdom documents lastDayCertificate
  springUse true false []
#guard !canInvokeCertificateEffect { frenchOrder with familyRegulationApplies := true } .contact
  .unitedKingdom documents lastDayCertificate springUse true false []
#guard !canInvokeCertificateEffect { ukOrder with ordered := ⟨2021, 1, 2⟩ } .contact
  (.member .france) documents lastDayCertificate springUse true false []

-- The cut-off was 23:00 in London. A UK certificate issued at 23:30 on 31 December
-- still bears the December date, but its Brussels issue day is 1 January.
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents lastDayCertificate
  springUse true false [] .next
-- A UK source cannot turn a certificate dated 1 January into a pre-cutoff issue by
-- claiming Brussels was a day behind London.
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents firstDayCertificate
  springUse true false [] .previous
-- In Helsinki, 00:30 on 1 January was still 23:30 on 31 December in Brussels.
-- Recognition nevertheless runs from the date of issue on the certificate itself.
private def finnishOrder := historicalOrder (.member .finland)
#guard canInvokeCertificateEffect finnishOrder .contact .unitedKingdom documents firstDayCertificate
  ⟨2022, 1, 1⟩ true false [] .previous
#guard !canInvokeCertificateEffect finnishOrder .contact .unitedKingdom documents firstDayCertificate
  ⟨2022, 1, 2⟩ true false [] .previous
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents lastDayCertificate
  ⟨2026, 12, 12⟩ true false []

-- The saving preserves the same per-obligation dossier, enforceability and refusal tests.
#guard !canInvokeCertificateEffect ukOrder .enteringPlace (.member .france) documents lastDayCertificate
  springUse true false []
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents lastDayCertificate
  springUse false false []
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents lastDayCertificate
  springUse true true [.irreconcilableJudgment]
#guard canInvokeCertificateEffect ukOrder .proximity (.member .france) documents lastDayCertificate
  springUse true true []
#guard !canInvokeCertificateEffect frenchOrder .contact .unitedKingdom
  { documents with validOriginCertificate := false } lastDayCertificate springUse true false []
#guard !canInvokeCertificateEffect ukOrder .contact (.member .france) documents
  { lastDayCertificate with certifiedExpiry := ⟨2021, 2, 28⟩ } springUse true false []
-- A later certificate still circulates between two distinct participating EU-27 States.
#guard canInvokeCertificateEffect frenchOrder .contact (.member .ireland) documents firstDayCertificate
  springUse true false []

end EuLaw.CivilJustice.ProtectionMeasures.Tests
