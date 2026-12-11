import EuLawLean.Transport.RecognisedOrganisations

/-!
# Directive 2009/15/EC: concrete cases

Organisations, ships, casualties and dates are realistic illustrations; amounts in euro cents.
-/

namespace EuLaw.Transport.RecognisedOrganisationsTests

open EuLaw.Time
open EuLaw.Transport.RecognisedOrganisations

/-! ## Arts. 13 to 16: dates and addressees -/

-- Art. 15: published 28 May 2009, in force 17 June 2009; Art. 14: repeal of 94/57 that day.
#guard inForce == ⟨2009, 6, 17⟩ && repeal94_57 == inForce
-- Art. 13(1): transposition by 17 June 2011.
#guard transposition == ⟨2011, 6, 17⟩
-- Art. 16: addressed to the Member States.
#guard addressees == [.memberStates]

/-! ## Art. 2: definitions -/

-- Art. 2(d): SOLAS chapter II-1 is covered, chapter XI-2 (maritime security) is not.
#guard (Provision.solasChapter "II-1").isInternational
#guard !(Provision.solasChapter "XI-2").isInternational
#guard Provision.loadLines.isInternational && Provision.marpol.isInternational
-- Art. 2(d): III Code part 2, paragraphs 16.1 and 19.3 excluded, 16.2 and 17 included.
#guard !(Provision.iiiCode "16.1").isInternational
#guard !(Provision.iiiCode "19.3").isInternational
#guard (Provision.iiiCode "16.2").isInternational
#guard (Provision.iiiCode "17").isInternational
-- Art. 2(d): RO Code part 2, section 3.9.3.2 excluded, 3.9.2 and 1.2 included.
#guard !(Provision.roCode "3.9.3.2").isInternational
#guard (Provision.roCode "3.9.2").isInternational && (Provision.roCode "1.2").isInternational
-- Art. 2(d): a code that is not mandatory in all Member States is not covered.
#guard !(Provision.otherCode false).isInternational

-- Art. 2(b): a bulk carrier on the Maltese register flying the Maltese flag.
#guard ({} : Ship).inScope
-- Art. 2(b): a ship flying a Liberian flag is assimilated to a third-country ship.
#guard !({ registeredInMemberState := false, flyingMemberStateFlag := false } : Ship).inScope

-- Art. 2(g): a classification society whose recognition under Regulation 391/2009 stands.
#guard recognised {} false
-- Art. 2(g): withdrawn, or refused for lack of an undertaking under Art. 3(1) of 391/2009.
#guard !recognised {} true
#guard !recognised { undertaking := false } false

/-! ## Art. 3: entrustment -/

-- Art. 3(2)(i): load line surveys and the issue of the certificate by a recognised organisation.
#guard mayEntrust .authorise .survey .recognisedOrganisation
#guard mayEntrust .authorise .issueCertificate .recognisedOrganisation
-- Art. 3(2)(ii): reliance on an organisation for surveys, but not for the issue of certificates.
#guard mayEntrust .relyUpon .survey .recognisedOrganisation
#guard !mayEntrust .relyUpon .issueCertificate .recognisedOrganisation
-- Art. 3(2): a non-recognised society cannot carry out MARPOL surveys.
#guard !mayEntrust .authorise .survey .other
#guard !mayEntrust .authorise .survey (bodyOf { unacceptableThreat := true } false)
-- Art. 3(2), third subparagraph: a national radio inspection company for the radio certificate.
#guard mayEntrust .authorise .radioCertificate (.privateBody true true)
#guard !mayEntrust .authorise .radioCertificate (.privateBody true false)
#guard !mayEntrust .authorise .radioCertificate (.privateBody false true)
-- Art. 3(3): marine equipment certification is outside the Article.
#guard !Task.equipmentCertification.concerned
#guard mayEntrust .authorise .equipmentCertification .other
-- Art. 3(2), second subparagraph: first exemption certificate needs the administration.
#guard !exemptionIssueValid true false
#guard exemptionIssueValid true true && exemptionIssueValid false false
-- Art. 3(1): the administration follows IMO Resolution A.847(20).
#guard ({} : Administration).compliant && !({ followsA847 := false } : Administration).compliant

/-! ## Art. 4: refusal of authorisation -/

-- Art. 4(1): an organisation located in the Union cannot be refused.
#guard !({} : AuthorisationCase).mayRefuse
-- Art. 4(1): a Member State limiting itself to three organisations on published needs.
#guard ({ restrictsNumber := true, transparentObjectiveGrounds := true } : AuthorisationCase).mayRefuse
-- Art. 4(2): a society located in a third State; reciprocity requested and refused.
def asianSociety : AuthorisationCase := { thirdState := true, reciprocityRequested := true }
#guard asianSociety.mayRefuse
-- Art. 4(2): the third State grants reciprocity: no ground left.
def asianSocietyReciprocal : AuthorisationCase := { asianSociety with reciprocityGranted := true }
#guard !asianSocietyReciprocal.mayRefuse
-- Art. 4(2) (Assumption 4): no request by the Member State: no reciprocity ground.
#guard !({ thirdState := true } : AuthorisationCase).mayRefuse
-- Arts. 4(1) and 5: refusal to sign the working relationship agreement.
#guard ({ art5Agreement := false } : AuthorisationCase).mayRefuse
-- Art. 3(2): an organisation that is not recognised must not be authorised.
#guard ({ recognised := false } : AuthorisationCase).mayRefuse

/-! ## Art. 5: working relationship and liability -/

-- Art. 5(2)(b)(i): gross negligence, EUR 25 million attributed by the court, no cap applies.
#guard compensation { personal := some 400_000_000 } { fault := .wilfulOrGross, damage := .personal, attributed := 2_500_000_000 } == 2_500_000_000
-- Art. 5(2)(b)(ii): negligence, EUR 10 million for deaths, capped at EUR 4 million.
#guard compensation { personal := some 400_000_000 } { fault := .negligentOrReckless, damage := .personal, attributed := 1_000_000_000 } == 400_000_000
-- Art. 5(2)(b)(ii): no cap set by the Member State: full recovery.
#guard compensation {} { fault := .negligentOrReckless, damage := .personal, attributed := 1_000_000_000 } == 1_000_000_000
-- Art. 5(2)(b)(iii): EUR 1.5 million property damage, under the EUR 2 million cap.
#guard compensation { property := some 200_000_000 } { fault := .negligentOrReckless, damage := .property, attributed := 150_000_000 } == 150_000_000
-- Art. 5(2)(b): liability not yet final (appeal pending): nothing yet.
#guard compensation {} { finallyImposed := false, fault := .wilfulOrGross, damage := .property, attributed := 150_000_000 } == 0
-- Art. 5(2)(b)(ii), (iii): lawful and unlawful caps.
#guard ({ personal := some 400_000_000, property := some 200_000_000 } : Caps).lawful
#guard !({ personal := some 400_000_000, property := some 150_000_000 } : Caps).lawful
#guard ({} : Caps).lawful
-- Art. 5(2): an agreement without the random inspection clause of point (d) does not comply.
#guard !({ randomInspections := false } : Agreement).compliant
-- Art. 5(3): local representation required and missing.
def localRequired : WorkingRelationship := { agreement := { requiresLocalRepresentation := true } }
#guard !localRequired.compliant
#guard ({ localRequired with hasLocalRepresentation := true }).compliant
#guard qualifyingLocalEntity true true && !qualifyingLocalEntity true false
-- Art. 5(4): the Commission not informed.
#guard !({ commissionInformed := false } : WorkingRelationship).compliant

/-! ## Arts. 5a, 6 and 7: committee and delegated acts -/

#guard councilPeriodMonths == 3
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard delegationReportDue 1 == ⟨2028, 10, 26⟩ && oppositionDeadline 1 == ⟨2029, 4, 26⟩
-- Art. 5a(3): revocation published on 10 March 2026, effective 11 March or a later date.
#guard revocationEffective ⟨2026, 3, 10⟩ none == ⟨2026, 3, 11⟩
#guard revocationEffective ⟨2026, 3, 10⟩ (some ⟨2026, 6, 1⟩) == ⟨2026, 6, 1⟩
-- Art. 5a(6): delegated act notified 15 January 2026, objection until 15 March, or 15 May.
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ false == ⟨2026, 3, 15⟩
#guard objectionPeriodEnd ⟨2026, 1, 15⟩ true == ⟨2026, 5, 15⟩
-- Art. 7(1): an amendment to SOLAS not yet in force cannot be incorporated.
#guard !(DelegatedPurpose.incorporate false).allowed && (DelegatedPurpose.incorporate true).allowed
#guard DelegatedPurpose.alterAmounts.allowed && !DelegatedPurpose.other.allowed

/-! ## Art. 8: suspension and withdrawal -/

def suspension : Art8Decision := { noLongerAuthorisable := true }
#guard suspension.maySuspendOrWithdraw && suspension.procedureOk
#guard !({ suspension with substantiated := false }).procedureOk
#guard !({ noLongerAuthorisable := false } : Art8Decision).maySuspendOrWithdraw

/-! ## Arts. 9 and 12: monitoring and reports -/

-- Art. 9(2): authorised 1 March 2023, monitored 1 February 2025 and 15 January 2027.
#guard monitoringCompliant [⟨2023, 3, 1⟩, ⟨2025, 2, 1⟩, ⟨2027, 1, 15⟩]
-- Art. 9(2): a gap of 25 months between monitorings.
#guard !monitoringCompliant [⟨2023, 3, 1⟩, ⟨2025, 4, 1⟩]
#guard monitoringDue ⟨2024, 2, 29⟩ == ⟨2026, 2, 28⟩
-- Art. 9(2): every organisation acting for the Member State.
#guard !allMonitored [[⟨2023, 3, 1⟩, ⟨2025, 2, 1⟩], [⟨2022, 1, 1⟩, ⟨2024, 6, 1⟩]]
-- Art. 9(2): report on 2025 monitoring due 31 March 2026.
#guard reportDeadline ⟨2025, 11, 4⟩ == ⟨2026, 3, 31⟩
#guard reportOnTime ⟨2025, 11, 4⟩ ⟨2026, 3, 31⟩ && !reportOnTime ⟨2025, 11, 4⟩ ⟨2026, 4, 1⟩
-- Art. 12: Commission information of 2023 and 2025.
#guard commissionInformationCompliant [⟨2023, 5, 1⟩, ⟨2025, 4, 30⟩]

/-! ## Art. 10: port State reports -/

-- Art. 10: safety certificate issued by the organisation; hull corrosion threatening safety.
def corrodedHull : PortStateFinding := { statutoryCertificateByRO := true, shipNonCompliant := true, seriousThreat := true }
#guard corrodedHull.mustReport
#guard corrodedHull.recipients == [.commission, .otherMemberStates, .flagState, .recognisedOrganisation]
-- Art. 10: failure of a class-covered item with particularly negligent surveys.
#guard ({ validClassCertificate := true, failureOnClassItems := true, particularlyNegligent := true } : PortStateFinding).mustReport
-- Art. 10: a serious threat unrelated to any certificate or class item: not under Art. 10.
#guard !({ seriousThreat := true } : PortStateFinding).mustReport
-- Art. 10: minor deficiency: not reported.
#guard ({ statutoryCertificateByRO := true, shipNonCompliant := true } : PortStateFinding).recipients == []

/-! ## Art. 11: rules -/

#guard shipRulesOk true false false false false
#guard shipRulesOk false true true false false
#guard !shipRulesOk false true false false false
#guard !shipRulesOk false true true true true

end EuLaw.Transport.RecognisedOrganisationsTests
