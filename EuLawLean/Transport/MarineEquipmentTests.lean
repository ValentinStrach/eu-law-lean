import EuLawLean.Transport.MarineEquipment

/-!
# Directive 2014/90/EU: concrete cases

Ships, equipment and dates are realistic illustrations. The dates of implementing acts, of the
technical criteria for electronic tags and of notifications are invented, not the dates of
actual acts. No public holidays are assumed (`[]`), so periods roll over weekends only.
-/

namespace EuLaw.Transport.MarineEquipmentTests

open EuLaw.Time
open EuLaw.Transport.MarineEquipment

/-! ## Dates (Arts. 39, 40, 41) -/

-- Art. 41: published 28 August 2014, in force 17 September 2014.
#guard inForce == ⟨2014, 9, 17⟩
-- Art. 39(1), Art. 40(1): application and repeal on 18 September 2016.
#guard applicationDate == ⟨2016, 9, 18⟩ && repeal96_98 == applicationDate

/-! ## Definitions and scope (Arts. 2, 3) -/

-- Art. 2(3): Colreg 1972, Marpol 1973, Solas 1974.
#guard internationalConventions.map Convention.year == [1972, 1973, 1974]
-- Art. 2(4): nine sources of testing standards.
#guard standardSetters.length == 9

/-- Art. 2(2): a bulk carrier flying the Maltese flag. -/
def maltaBulker : Ship := { flagMemberState := true }

/-- Art. 2(2): a tanker flying the flag of Panama. -/
def panamaTanker : Ship := { flagMemberState := false }

/-- Art. 3(1): a liferaft, whose approval is required under Solas. -/
def liferaft : Equipment := { approvalRequiredBy := [.solas] }

/-- Art. 3(1): an oily water separator, whose approval is required under Marpol. -/
def separator : Equipment := { approvalRequiredBy := [.marpol] }

/-- Art. 3(1): a galley coffee machine, for which no flag State approval is required. -/
def coffeeMachine : Equipment := { approvalRequiredBy := [] }

-- Art. 3(1): a liferaft fitted to the Maltese bulker in Singapore is in scope.
#guard inScope maltaBulker liferaft false
#guard inScope maltaBulker separator true
-- Art. 3(1): no flag State approval required, no scope.
#guard !inScope maltaBulker coffeeMachine true
-- Art. 2(2): a Panamanian tanker is not an EU ship.
#guard !inScope panamaTanker liferaft true
-- Art. 3(2): exclusive regime.
#guard governingActs true ["Directive 2014/35/EU"] == ["Directive 2014/90/EU"]
#guard governingActs false ["Directive 2014/35/EU"] == ["Directive 2014/35/EU"]

/-! ## Requirements (Arts. 4, 5, 6, 40(2)) -/

-- Art. 4(1): placed on board the day before application: old Directive.
#guard requirementSource ⟨2016, 9, 17⟩ none == .directive96_98
-- Art. 40(2): on the day of application, with no implementing act yet: national rules.
#guard requirementSource ⟨2016, 9, 18⟩ none == .nationalTransitional
-- Art. 40(2): an implementing act entering into force later does not yet govern.
#guard requirementSource ⟨2017, 1, 10⟩ (some ⟨2017, 3, 1⟩) == .nationalTransitional
-- Art. 4(1), Art. 35(2): once in force, the implementing act governs.
#guard requirementSource ⟨2017, 3, 1⟩ (some ⟨2017, 3, 1⟩) == .implementingActs
-- Art. 4(2): testing standards and an Art. 15 procedure are both needed.
#guard complianceDemonstrated true true && !complianceDemonstrated true false
-- Art. 5(1): one non-compliant item blocks the ship certificate.
#guard mayIssueShipCertificate [true, true] && !mayIssueShipCertificate [true, false]
-- Art. 6 and Art. 28: compliant equipment free; compliant but risky equipment restrictable.
#guard !art6Permits .refuseRenewal true false
#guard art6Permits .prohibitOnBoard false false
#guard art6Permits .prohibitMarket true true

/-! ## Transfer to an EU flag (Art. 7) -/

/-- Art. 7(1): a wheel-marked EPIRB on a ship transferring from the Liberian flag. -/
def epirbMarked : TransferItem := { wheelMarked := true }

/-- Art. 7(1): a USCG-approved immersion suit found equivalent as of 18 September 2016. -/
def suitEquivalent : TransferItem := { equivalentAs2016 := true }

/-- Art. 7(2): a fire detection panel of unknown installation date, accepted under national
    equivalence requirements. -/
def panelUnknownDate : TransferItem :=
  { installationDateKnown := false, meetsNationalEquivalence := true }

/-- Art. 7(1): a wheel-marked lifebuoy whose condition does not match the certificates. -/
def buoyMismatch : TransferItem := { wheelMarked := true, matchesCertificates := false }

-- Art. 7(1), (3), (4): the four outcomes.
#guard transferOutcome epirbMarked == .retain
#guard transferOutcome suitEquivalent == .retainWithCertificate
#guard transferOutcome panelUnknownDate == .retainWithCertificate
#guard transferOutcome buoyMismatch == .replace
#guard transferOutcome {} == .replace
-- Art. 7(2): with an unknown date, the 2016 equivalence finding alone does not suffice.
#guard transferOutcome { installationDateKnown := false, equivalentAs2016 := true } == .replace
-- Art. 7(4): certificate only for equivalent equipment.
#guard certificateRequired (transferOutcome suitEquivalent)
#guard !certificateRequired (transferOutcome epirbMarked)

/-! ## Interim standards (Art. 8) -/

-- Art. 8(2): no international standard, justified analysis, serious threat.
#guard interimSpecsEmpowered { noInternationalStandard := true, justifiedByAnalysis := true, threat := true }
-- Art. 8(3): an existing standard with a weakness not indicated under Art. 35: no power.
#guard !interimSpecsEmpowered { noInternationalStandard := false, justifiedByAnalysis := true, threat := true }
-- Art. 8(2): interim specifications lapse once the IMO adopts a standard.
#guard interimSpecsApply false && !interimSpecsApply true

/-! ## Conformity assessment (Art. 15, Annex II) -/

/-- Art. 15(2)(b): a one-off rescue boat davit built for a single ship. -/
def oneOffDavit : Equipment := { seriesProduction := false }

-- Art. 15(2)(a): module B plus D, where the implementing act provides it.
#guard procedureAllowed .BD liferaft [.BD, .BF]
-- Art. 15(2): an option not provided by the implementing act is not available.
#guard !procedureAllowed .BE liferaft [.BD, .BF]
-- Art. 15(2)(b): module G only for individual or small-quantity production.
#guard !procedureAllowed .G liferaft [.BD, .G]
#guard procedureAllowed .G oneOffDavit [.BD, .G]
#guard Procedure.BF.modules == [.B, .F] && Procedure.G.modules == [.G]

/-! ## Wheel mark (Arts. 9, 10, Annex I) -/

/-- Art. 10(3): a mark on a lifejacket with the notified body number 98 and the year 2025. -/
def lifejacketMark : WheelMarkAffixing :=
  { bodyNumber := some 98, yearShown := some 2025, yearAffixed := 2025 }

/-- Art. 10(1): a mark on the packaging of an immersion suit although the suit could carry it. -/
def packagingMark : WheelMarkAffixing :=
  { placement := .packagingAndDocuments, productOrPlatePossible := true }

/-- Art. 10(1): a mark on the packaging of pyrotechnic flares that cannot carry it. -/
def flareMark : WheelMarkAffixing :=
  { placement := .packagingAndDocuments, productOrPlatePossible := false }

#guard lifejacketMark.lawful
-- Art. 10(3): wrong year shown.
#guard !({ lifejacketMark with yearShown := some 2024 } : WheelMarkAffixing).lawful
-- Art. 10(3): notified body number missing.
#guard !({ lifejacketMark with bodyNumber := none } : WheelMarkAffixing).lawful
-- Art. 10(1): packaging only where the product cannot carry the mark.
#guard !packagingMark.lawful
#guard flareMark.lawful
-- Art. 10(2): affixed before the end of production.
#guard !({ endOfProduction := false } : WheelMarkAffixing).lawful
-- Art. 9(2): not on a product that is not marine equipment.
#guard !({ marineEquipment := false } : WheelMarkAffixing).lawful
-- Art. 9(4), Art. 30(1) of Reg 765/2008: affixed by a distributor, unlawful.
#guard !({ principles := { affixedBy := .distributor } } : WheelMarkAffixing).lawful
-- Art. 9(4), Art. 30(1) of Reg 765/2008: affixed by the authorised representative, lawful.
#guard ({ principles := { affixedBy := .authorisedRepresentative } } : WheelMarkAffixing).lawful
-- Annex I: 4 mm on a lifejacket, unlawful; on a small light, lawful.
#guard !({ principles := { heightTenthMm := 40 } } : WheelMarkAffixing).lawful
#guard ({ principles := { heightTenthMm := 40 }, smallDevice := true } : WheelMarkAffixing).lawful
-- Annex I: proportions of the graduated drawing.
#guard !({ principles := { proportionsRespected := false } } : WheelMarkAffixing).lawful

/-! ## Electronic tag (Art. 11) -/

/-- Art. 11(3), (4): an item identified for tagging, with criteria adopted on 10 January 2020
    (invented date). -/
def taggedItem : ETagFramework := { identified := true, criteriaAdopted := some ⟨2020, 1, 10⟩ }

/-- Art. 11(3): an item identified, but criteria not yet adopted. -/
def noCriteria : ETagFramework := { identified := true, criteriaAdopted := none }

-- Art. 11(5): supplement from the adoption of the criteria.
#guard !markingAllowed taggedItem ⟨2020, 1, 9⟩ .wheelMarkAndTag
#guard markingAllowed taggedItem ⟨2020, 1, 10⟩ .wheelMarkAndTag
-- Art. 11(6): replacement five years after adoption.
#guard !markingAllowed taggedItem ⟨2025, 1, 9⟩ .tagOnly
#guard markingAllowed taggedItem ⟨2025, 1, 10⟩ .tagOnly
-- Art. 11(4): no criteria, no tag.
#guard !markingAllowed noCriteria ⟨2030, 1, 1⟩ .wheelMarkAndTag
-- Art. 11(1): the wheel mark alone stays allowed.
#guard markingAllowed taggedItem ⟨2030, 1, 1⟩ .wheelMark

/-! ## Economic operators (Arts. 12 to 14, 16) -/

-- Art. 12(4): ten years for a liferaft with a five-year expected life.
#guard retentionEnd ⟨2020, 3, 15⟩ 60 == ⟨2030, 3, 15⟩
-- Art. 12(4): the expected life of a 15-year radar governs.
#guard retentionEnd ⟨2020, 3, 15⟩ 180 == ⟨2035, 3, 15⟩
-- Art. 12(2), (3), (6) to (8): missing instructions make the file incomplete.
#guard ({} : ManufacturerFile).complete && !({ instructions := false } : ManufacturerFile).complete
-- Art. 12(9): risk plus non-conformity, inform the authorities.
#guard mustInformAuthorities true true && !mustInformAuthorities true false
-- Art. 13(1): a Korean manufacturer appoints an authorised representative.
#guard mustAppointRepresentative false && !mustAppointRepresentative true
-- Art. 13(2): drawing up technical documentation cannot be mandated.
#guard !RepTask.drawUpTechnicalDocumentation.mandatable
-- Art. 14(3): a distributor modifying a lifejacket becomes manufacturer.
#guard effectiveRole .distributor false true == .manufacturer
#guard effectiveRole .distributor false false == .distributor
#guard effectiveRole .authorisedRepresentative true true == .authorisedRepresentative
-- Art. 16(4): declaration on board from 1 June 2025 until removal on 1 June 2035.
#guard declarationOnBoardRequired ⟨2025, 6, 1⟩ (some ⟨2035, 6, 1⟩) ⟨2030, 1, 1⟩
#guard !declarationOnBoardRequired ⟨2025, 6, 1⟩ (some ⟨2035, 6, 1⟩) ⟨2035, 6, 1⟩

/-! ## Notified bodies (Arts. 18, 23, Annexes III, IV) -/

-- Art. 18(2): monitored on 30 June 2025, next by 30 June 2027.
#guard nextMonitoring ⟨2025, 6, 30⟩ == ⟨2027, 6, 30⟩
-- Annex III point 15: State liability replaces insurance.
#guard ({ insured := false, stateLiability := true } : Body).meetsAnnexIII
#guard !({ insured := false } : Body).meetsAnnexIII
-- Annex IV point 2.5: notified Monday 2 March 2026 with accreditation: two weeks to Monday
-- 16 March; may act from 17 March.
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true false ⟨2026, 3, 16⟩
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true false ⟨2026, 3, 17⟩
-- Annex IV point 2.5: without accreditation, two months to Saturday 2 May, rolled to Monday
-- 4 May (Reg 1182/71, Art. 3(4)); may act from 5 May.
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 4⟩
#guard mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ false false ⟨2026, 5, 5⟩
-- Annex IV point 2.5: an objection bars the body.
#guard !mayActAsNotifiedBody [] ⟨2026, 3, 2⟩ true true ⟨2027, 1, 1⟩
-- Art. 23(2), (3): certificate actions.
#guard !mayIssueConformityCertificate false
#guard art23Action false none == .requireCorrection
#guard art23Action false (some false) == .restrictSuspendOrWithdraw
#guard art23Action false (some true) == .keep

/-! ## Market surveillance and safeguard (Arts. 25 to 29) -/

-- Art. 25(3): a check that disables a fitted fire pump is not allowed.
#guard !checkAllowed true false && checkAllowed false false

/-- Art. 26: a non-compliant liferaft sold in several Member States, not corrected in time. -/
def liferaftCase : RiskCase :=
  { sufficientReason := true, compliant := false, crossBorder := true, correctedInTime := false }

/-- Art. 28: a compliant lifejacket light that nevertheless presents a risk. -/
def lightCase : RiskCase :=
  { sufficientReason := true, compliant := true, riskDespiteCompliance := true }

#guard steps liferaftCase == [.evaluate, .requireCorrection, .informNotifiedBody,
  .shareEvaluation, .provisionalMeasures, .notifyMeasures]
#guard steps { liferaftCase with correctedInTime := true, crossBorder := false } == [.evaluate, .requireCorrection, .informNotifiedBody]
#guard steps lightCase == [.evaluate, .requireCorrection, .notifyMeasures, .commissionEvaluation]
#guard steps { lightCase with riskDespiteCompliance := false } == [.evaluate]
-- Art. 26(7): information received Saturday 31 October 2026; four months end Sunday
-- 28 February 2027, rolled to Monday 1 March 2027.
#guard !deemedJustified [] ⟨2026, 10, 31⟩ none ⟨2027, 3, 1⟩
#guard deemedJustified [] ⟨2026, 10, 31⟩ none ⟨2027, 3, 2⟩
-- Art. 26(7): an objection on 1 March 2027 is timely; one on 2 March 2027 is late.
#guard !deemedJustified [] ⟨2026, 10, 31⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩
#guard deemedJustified [] ⟨2026, 10, 31⟩ (some ⟨2027, 3, 2⟩) ⟨2027, 6, 1⟩
-- Art. 27(1), (4), (5), (6), (7).
#guard unionProcedure false true && !unionProcedure false false
#guard consequence true == .withdrawEverywhere && consequence false == .measureWithdrawn
#guard standardRemedyAvailable .standardShortcomings && !standardRemedyAvailable .requirements
#guard referToStandardisation .standardShortcomings true && !referToStandardisation .standardShortcomings false

/-- Art. 29(1)(d), (f): a declaration drawn up incorrectly and not sent to the ship. -/
def sloppyFile : FormalFacts := { declarationCorrect := false, sentToShip := false }

-- Art. 29(1): findings.
#guard findings {} == []
#guard findings { mark := none } == [.markMissing]
#guard findings { mark := some packagingMark } == [.markUnlawful]
#guard findings sloppyFile == [.declarationIncorrect, .declarationNotOnShip]
#guard findings { declaration := false, declarationCorrect := false } == [.declarationMissing]
-- Art. 29(1), (2): responses.
#guard formalResponse {} true == .none
#guard formalResponse sloppyFile false == .requireEnd
#guard formalResponse sloppyFile true == .restrictOrProhibit

/-! ## Exemptions (Arts. 30 to 32) -/

-- Art. 30(1) to (3): an innovative evacuation system tested on trial.
#guard ({} : InnovationExemption).permitted
#guard !({ certificate := false } : InnovationExemption).permitted
-- Art. 30(5): communicated Thursday 15 January 2026; 12 months end Friday 15 January 2027.
#guard mayRequireWithdrawal [] ⟨2026, 1, 15⟩ ⟨2027, 1, 15⟩ false
#guard !mayRequireWithdrawal [] ⟨2026, 1, 15⟩ ⟨2027, 1, 18⟩ false
#guard !mayRequireWithdrawal [] ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ true
-- Art. 31: testing exemption, three cumulative conditions.
#guard ({} : TestingExemption).permitted && !({ limitedPeriod := false } : TestingExemption).permitted
-- Art. 32(1) to (3): replacement of a liferaft in Santos, Brazil.
#guard ({} : PortReplacement).permitted && !({ flagInformed := false } : PortReplacement).permitted
-- Art. 32(5) to (7): unavailability with a full interim certificate.
#guard unavailabilityPermitted true true {}
#guard !unavailabilityPermitted true true { circumstances := false }
#guard !unavailabilityPermitted false true {}
-- Arts. 9, 30 to 32: routes on board.
#guard (Route.wheelMark lifejacketMark).lawful && !(Route.wheelMark packagingMark).lawful
#guard (Route.port {}).lawful && !(Route.testing { compliantEquipmentRetained := false }).lawful

/-! ## Delegation and committee (Arts. 37, 38) -/

-- Art. 37(2): Articles 8, 11, 27 and 36.
#guard delegatingArticles == [8, 11, 27, 36]
-- Art. 37(2): second period ends 17 September 2024.
#guard delegationPeriodEnd 1 == ⟨2024, 9, 17⟩
-- Art. 37(5): notified Monday 2 March 2026: two months to Saturday 2 May, rolled to 4 May;
-- extended, to Thursday 2 July 2026.
#guard delegatedObjectionEnd [] ⟨2026, 3, 2⟩ false == (⟨2026, 5, 4⟩ : Date).toDays
#guard delegatedObjectionEnd [] ⟨2026, 3, 2⟩ true == (⟨2026, 7, 2⟩ : Date).toDays
-- Art. 38(2): no opinion, no adoption.
#guard mayAdopt .positive && !mayAdopt .none && !mayAdopt .negative

end EuLaw.Transport.MarineEquipmentTests
