import EuLawLean.Agriculture.GeographicalIndications

/-!
# Tests for geographical indications and TSG, Regulation (EU) 2024/1143

Realistic cases for the dates (Arts. 90, 92, 97), scope (Art. 5, Annex I), PDO and PGI
(Arts. 46, 47), the registration procedure and its time limits (Arts. 9, 10, 15, 17 to 21),
amendments and cancellation (Arts. 24, 25), protection (Arts. 26, 27, 31), producer groups
(Arts. 32, 33), labelling (Art. 37), TSG (Arts. 2(3), 53, 59 to 63) and "mountain product"
(Art. 82). Names of products are hypothetical. Shares in basis points.
-/

namespace EuLaw.Agriculture.GeographicalIndications.Tests

open EuLaw.Time
open EuLaw.Institutions
open EuLaw.Agriculture.GeographicalIndications

/-! ## Dates (Art. 97, Arts. 90 to 92) -/

-- Art. 97: published 23.4.2024, in force and applicable on 13.5.2024.
#guard OfficialJournal.entryIntoForce published none == ⟨2024, 5, 13⟩
#guard applies .other ⟨2024, 5, 13⟩ == true
#guard applies .other ⟨2024, 5, 12⟩ == false
-- Art. 97: the national opposition procedure of Art. 10(4) applies from 1.1.2025.
#guard applies .art10_4 ⟨2024, 12, 31⟩ == false
#guard applies .art10_4 ⟨2025, 1, 1⟩ == true
#guard applies .art45 ⟨2024, 9, 1⟩ == false
-- Art. 90(2): received in March 2024, published for opposition in June 2024: new Art. 17.
#guard newOppositionRulesApply ⟨2024, 3, 1⟩ ⟨2024, 6, 1⟩ == true
-- Art. 90(2): published on 13 May 2024 itself: not "after", old rules.
#guard newOppositionRulesApply ⟨2024, 3, 1⟩ ⟨2024, 5, 13⟩ == false
-- Art. 90(1): an application received on 13 May 2024 is under the new rules.
#guard oldRulesApply ⟨2024, 5, 13⟩ == false
-- Art. 92(1): no application: national protection ends on 14 May 2025.
#guard nationalProtectionEnds none none == some ⟨2025, 5, 14⟩
-- Art. 92(2): application on 10 May 2025, pending: protection continues.
#guard nationalProtectionEnds (some ⟨2025, 5, 10⟩) none == none
-- Art. 92(2): registered on 2 February 2026: protection ends then.
#guard nationalProtectionEnds (some ⟨2025, 5, 10⟩) (some ⟨2026, 2, 2⟩) == some ⟨2026, 2, 2⟩
-- Art. 92(1): submitted on the cut-off day itself: too late.
#guard nationalProtectionEnds (some ⟨2025, 5, 14⟩) (some ⟨2026, 2, 2⟩) == some ⟨2025, 5, 14⟩
-- Art. 33(7): adaptation by 14 May 2026, prolonged at most to 14 May 2027.
#guard recognitionAdaptDeadline 0 == ⟨2026, 5, 14⟩
#guard recognitionAdaptDeadline 12 == ⟨2027, 5, 14⟩
#guard recognitionAdaptDeadline 24 == ⟨2027, 5, 14⟩

/-! ## Scope (Art. 5, Annex I) -/

-- Cheese (heading 04.06), cork (45.01), wool (51.01): agricultural products.
#guard category 406 false false == .agricultural
#guard category 4501 false false == .agricultural
#guard category 5101 false false == .agricultural
-- Wine (22.04) and a spirit drink (22.08) have their own categories.
#guard category 2204 true false == .wine
#guard category 2208 false true == .spiritDrink
-- Knitted garments (61.01) and essential oils outside 33.01 (33.02) are outside Title II.
#guard category 6101 false false == .outOfScope
#guard category 3302 false false == .outOfScope
-- Art. 51: beer (Annex II) is in the TSG scope; a grapevine product is not, wine-vinegar is.
#guard tsgScope false false (some .beer) false false false == true
#guard tsgScope true true none false true false == false
#guard tsgScope true true none false true true == true
#guard tsgScope true true none true false false == false

/-! ## PDO and PGI (Arts. 46 and 47) -/

-- A hard cheese: milk, cheesemaking and ageing all in the area.
def cheeseSteps : List Step :=
  [⟨.rawMaterial .milk, true, true⟩, ⟨.processing, true, false⟩, ⟨.processing, true, false⟩]
def hardCheese : Name := ⟨.region, false, true, true, cheeseSteps, none⟩
#guard hardCheese.isPDO == true
#guard hardCheese.isPGI == true
-- A cured beef: meat from outside the area, curing and drying in the area: PGI only.
def curedSteps : List Step := [⟨.rawMaterial .meat, false, false⟩, ⟨.processing, true, false⟩]
def curedBeef : Name := ⟨.place, false, false, true, curedSteps, none⟩
#guard curedBeef.isPGI == true
#guard curedBeef.isPDO == false
-- Art. 46(3): milk from a larger defined area, recognised as a PDO in 1996, cheesemaking in
-- the area: still a PDO.
def derogSteps : List Step := [⟨.rawMaterial .milk, false, true⟩, ⟨.processing, true, false⟩]
#guard (Name.isPDO ⟨.region, false, true, true, derogSteps, some derogation1996⟩) == true
-- Art. 46(3), last subparagraph: grain is not a raw material that may come from elsewhere.
def grainSteps : List Step := [⟨.rawMaterial .other, false, true⟩, ⟨.processing, true, false⟩]
#guard (Name.isPDO ⟨.region, false, true, true, grainSteps, some derogation1996⟩) == false
-- Art. 46(3)(d): recognised only in 2010: no derogation.
def lateDerogation : Derogation := ⟨true, true, true, some ⟨2010, 1, 1⟩⟩
#guard (Name.isPDO ⟨.region, false, true, true, derogSteps, some lateDerogation⟩) == false
-- Art. 46(1)(a): a country only in exceptional cases; Art. 46(2)(a): any country for a PGI.
#guard (Name.isPDO ⟨.country, false, true, true, cheeseSteps, none⟩) == false
#guard (Name.isPDO ⟨.country, true, true, true, cheeseSteps, none⟩) == true
#guard (Name.isPGI ⟨.country, false, false, true, cheeseSteps, none⟩) == true
-- Art. 47(2): 40 % outside feed where sourcing is not practicable and quality unaffected.
#guard feedCompliant 4000 true true false false == true
-- Art. 47(2): 60 % outside feed breaks the cap; 50 % exactly is allowed.
#guard feedCompliant 6000 true true false false == false
#guard feedCompliant 5000 true true false false == true
-- Art. 47(2): practicable local sourcing: no outside feed at all.
#guard feedCompliant 1000 false true false false == false
#guard feedCompliant 0 false false false false == true
-- Art. 47(3): a temporary amendment after a drought, link not entirely voided.
#guard feedCompliant 7000 true true true true == true

/-! ## Registration procedure (Arts. 9, 10, 15 to 21) -/

-- Art. 9(1): an association of producers.
def association : ApplicantFacts := ⟨true, false, false, false, false, false, false⟩
-- Art. 9(3): a single producer, only one willing, area by the link, distinct area.
def soleProducer : ApplicantFacts := ⟨false, true, true, true, true, false, false⟩
-- Art. 9(2): a designated authority.
def authority : ApplicantFacts := ⟨false, false, false, false, false, true, true⟩
#guard eligibleApplicant .agricultural association == true
#guard eligibleApplicant .agricultural soleProducer == true
#guard eligibleApplicant .agricultural { soleProducer with areaByLink := false } == false
#guard eligibleApplicant .spiritDrink authority == true
#guard eligibleApplicant .agricultural authority == false
-- Art. 10(4): publication 3 February 2025; closing on 3 March is one month, 2 March is not.
#guard nationalOppositionOk ⟨2025, 2, 3⟩ ⟨2025, 3, 3⟩ == true
#guard nationalOppositionOk ⟨2025, 2, 3⟩ ⟨2025, 3, 2⟩ == false
-- Art. 11: transitional national protection from lodging until the decision.
#guard transitionalNationalProtection ⟨2025, 1, 10⟩ (some ⟨2026, 3, 1⟩) ⟨2025, 6, 1⟩ == true
#guard transitionalNationalProtection ⟨2025, 1, 10⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ == false
#guard transitionalNationalProtection ⟨2025, 1, 10⟩ none ⟨2025, 1, 9⟩ == false
-- Art. 15(2): received Monday 3 February 2025; six months end on Sunday 3 August, so Monday
-- 4 August (Reg 1182/71 Art. 3(4)).
#guard Date.ofDays (examinationEnd [] ⟨2025, 2, 3⟩ none) == ⟨2025, 8, 4⟩
-- Art. 15(2): information requested, reply on 10 April 2025: five months, 10 September.
#guard Date.ofDays (examinationEnd [] ⟨2025, 2, 3⟩ (some ⟨2025, 4, 10⟩)) == ⟨2025, 9, 10⟩
-- Art. 16(2): a national challenge suspends the deadline.
#guard examinationDeadline [] ⟨2025, 2, 3⟩ none true == none
-- Art. 15(3): an estimate of five weeks after the delay notice is too long.
#guard delayEstimateOk ⟨2025, 8, 5⟩ ⟨2025, 9, 5⟩ == true
#guard delayEstimateOk ⟨2025, 8, 5⟩ ⟨2025, 9, 9⟩ == false
-- Art. 17(1): published Friday 14 March 2025; three months end Saturday 14 June, so the
-- opposition may be lodged until Monday 16 June 2025.
#guard Date.ofDays (oppositionEnd [] ⟨2025, 3, 14⟩) == ⟨2025, 6, 16⟩
#guard oppositionValid [] ⟨2025, 3, 14⟩ ⟨2025, 6, 16⟩ true == true
#guard oppositionValid [] ⟨2025, 3, 14⟩ ⟨2025, 6, 17⟩ true == false
-- Art. 17(3): an opposition not stating that it opposes registration is void.
#guard oppositionValid [] ⟨2025, 3, 14⟩ ⟨2025, 5, 1⟩ false == false
-- Art. 18(1): notice of comments, same deadline.
#guard Date.ofDays (commentsEnd [] ⟨2025, 3, 14⟩) == ⟨2025, 6, 16⟩
-- Art. 17(4): invitation to consult by 14 August 2025.
#guard Date.ofDays (invitationEnd [] ⟨2025, 3, 14⟩) == ⟨2025, 8, 14⟩
-- Art. 17(4): consultations from 1 July 2025: three months, or six with the extension; with
-- 1 January 2026 a Commission holiday, they end on 2 January 2026.
#guard Date.ofDays (consultationEnd [] ⟨2025, 7, 1⟩ false) == ⟨2025, 10, 1⟩
#guard Date.ofDays (consultationEnd [⟨2026, 1, 1⟩] ⟨2025, 7, 1⟩ true) == ⟨2026, 1, 2⟩
-- Art. 17(6): result notified within one month of the end of consultations.
#guard Date.ofDays (resultNotificationEnd [] ⟨2025, 10, 1⟩) == ⟨2025, 11, 3⟩
-- Art. 19(1)(c): products on the market since 2019 (five years before publication in 2025).
def longMarketed : OppositionGrounds := ⟨false, false, false, some ⟨2019, 1, 1⟩⟩
#guard admissible longMarketed ⟨2025, 3, 14⟩ == true
#guard admissible { longMarketed with marketedSince := some ⟨2021, 1, 1⟩ } ⟨2025, 3, 14⟩ == false
-- Art. 19(1)(b) with Art. 28: the name is generic.
#guard admissible ⟨false, true, false, none⟩ ⟨2025, 3, 14⟩ == true
#guard (Bars.clear ⟨true, false, false, false, false⟩) == false
#guard (Bars.clear ⟨false, false, false, false, false⟩) == true
-- Art. 48(1): conflict with a plant variety that misleads.
#guard (Bars.clear ⟨false, false, false, false, true⟩) == false
-- Art. 21.
#guard commissionDecision false false false == .reject
#guard commissionDecision true false false == .registerUnopposed
#guard commissionDecision true true true == .registerAfterAgreement
#guard commissionDecision true true false == .decideByExaminationProcedure

/-! ## Transitional periods (Art. 20) -/

-- A designation used fairly since 1995, on the market since 2010, no intent to profit.
def oldDesignation : TransitionFacts :=
  ⟨true, false, some ⟨2010, 1, 1⟩, some ⟨1995, 1, 1⟩, true, true⟩
def pub25 : Date := ⟨2025, 3, 14⟩
def sub24 : Date := ⟨2024, 9, 1⟩
def fairSince2005 : TransitionFacts := { oldDesignation with fairUseSince := some ⟨2005, 1, 1⟩ }
def profiting : TransitionFacts := { oldDesignation with noProfitIntent := false }
def unopposed : TransitionFacts := { oldDesignation with admissibleOpposition := false }
def recent : TransitionFacts := { oldDesignation with marketedSince := some ⟨2022, 1, 1⟩ }
#guard maxTransitionYears oldDesignation pub25 sub24 == 15
-- Fair use only since 2005: 19 years, so five years at most.
#guard maxTransitionYears fairSince2005 pub25 sub24 == 5
-- Art. 20(3)(b): intent to profit from the reputation.
#guard maxTransitionYears profiting pub25 sub24 == 5
-- Art. 20(1): no admissible opposition.
#guard maxTransitionYears unopposed pub25 sub24 == 0
-- Art. 20(1)(b): marketed only since 2022 and no identical name jeopardised.
#guard maxTransitionYears recent pub25 sub24 == 0
-- Art. 20(6) and (7): marketed since 2015, lodged nationally in January 2021, Union
-- application June 2021, registered January 2027 (more than five years): 10 + 5 years.
def since15 : Option Date := some ⟨2015, 1, 1⟩
def lodged21 : Date := ⟨2021, 1, 10⟩
def union21 : Date := ⟨2021, 6, 1⟩
#guard nationalComplianceYears since15 lodged21 true union21 ⟨2027, 1, 1⟩ == 15
#guard nationalComplianceYears since15 lodged21 true union21 ⟨2024, 1, 1⟩ == 10
-- Art. 20(6): not referred to in the national opposition procedure.
#guard nationalComplianceYears since15 lodged21 false union21 ⟨2024, 1, 1⟩ == 0

/-! ## Amendments and cancellation (Arts. 22, 24, 25) -/

def rename : Amendment := ⟨true, true, false, false, false, false, none, false⟩
def newCategory : Amendment := ⟨true, false, true, false, false, false, none, false⟩
def drought : Amendment := ⟨false, false, false, false, false, false, some .adverseWeather, true⟩
#guard rename.classify .agricultural == .union
-- Art. 24(3)(a): a change of category is a Union amendment for wine, not for an agricultural
-- product.
#guard newCategory.classify .wine == .union
#guard newCategory.classify .agricultural == .standard
-- Art. 24(5): adverse weather formally recognised; not recognised; sanitary measures.
#guard drought.classify .agricultural == .temporary
#guard ({ drought with formallyRecognised := false }).classify .agricultural == .standard
def quarantine : Amendment := { drought with temporaryCause := some .sanitaryMeasures, formallyRecognised := false }
#guard quarantine.classify .agricultural == .temporary
-- Art. 24(1): an ordinary group may not apply where a recognised group exists.
#guard mayApplyAsGroup true false true == false
#guard mayApplyAsGroup true false false == true
-- Art. 22(4): documentation kept until 10 years after cancellation.
#guard retentionEnd ⟨2025, 4, 30⟩ == ⟨2035, 4, 30⟩
-- Art. 25(1)(b): no product placed on the market since June 2017.
#guard cancellableForNonUse ⟨2017, 6, 1⟩ ⟨2025, 1, 1⟩ == true
#guard cancellableForNonUse ⟨2019, 6, 1⟩ ⟨2025, 1, 1⟩ == false
-- Art. 25(3): cancelled on 1 March 2025; a mark filed up to 1 March 2026 is barred.
#guard barredAfterCancellation ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ false == true
#guard barredAfterCancellation ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ false == false
#guard barredAfterCancellation ⟨2025, 3, 1⟩ ⟨2025, 9, 1⟩ true == false
-- Art. 25(5): a consultation of three weeks is too short.
#guard consultationOk ⟨2025, 5, 5⟩ ⟨2025, 5, 26⟩ == false
#guard consultationOk ⟨2025, 5, 5⟩ ⟨2025, 6, 5⟩ == true

/-! ## Protection (Arts. 26, 27, 31) -/

-- A cheese of the same type sold as "cheese, style X" with "made in country Y": an imitation.
def styleCheese : Use :=
  ⟨false, true, true, false, false, true, false, false, false, false, true, false, true, false⟩
#guard styleCheese.infringes == true
-- A non-comparable product whose label merely recalls the name: evocation.
def evokingLabel : Use :=
  ⟨false, true, false, false, false, false, true, false, false, false, false, false, false, false⟩
#guard evokingLabel.infringes == true
-- Art. 26(7): using only the generic term of a compound name.
#guard ({ evokingLabel with onlyGenericComponent := true }).infringes == false
-- A compliant product using the name.
def compliant : Use :=
  ⟨true, true, true, false, false, false, false, false, false, false, false, false, false, false⟩
#guard compliant.infringes == false
-- Art. 26(1)(a): a sauce containing the registered cheese as an ingredient, exploiting its
-- reputation.
def sauce : Use :=
  ⟨false, true, false, true, false, false, false, false, false, true, false, false, false, false⟩
#guard sauce.infringes == true
-- Art. 26(1)(c): a misleading container.
def lookalikeJar : Use :=
  ⟨false, false, false, false, false, false, false, true, false, false, false, false, false, false⟩
#guard lookalikeJar.infringes == true
-- Art. 26(4)(c): goods for export are covered.
#guard Channel.exportToThirdCountries.isCovered == true
#guard mayBecomeGeneric true == false
-- Art. 27(1): a ravioli with the cheese as the only cheese, 20 % stated on the label.
#guard ingredientNameOk .agricultural true true true == true
#guard ingredientNameOk .agricultural false true true == false
-- Art. 27(4): not for spirit drinks.
#guard ingredientNameOk .spiritDrink true true true == false
-- Art. 27(2): notified on 15 January 2025, acknowledged on 20 February 2025.
def ack : Date := ⟨2025, 2, 20⟩
#guard prepackedUseFrom [] true ⟨2025, 1, 15⟩ (some ack) == some ack.toDays
-- Art. 27(2): no acknowledgement: four months end Thursday 15 May 2025; use from 16 May.
#guard prepackedUseFrom [] true ⟨2025, 1, 15⟩ none == some (Date.toDays ⟨2025, 5, 16⟩)
#guard prepackedUseFrom [] false ⟨2025, 1, 15⟩ none == none
-- Art. 31(1): GI application submitted on 1 September 2024, trade mark filed in January 2025.
#guard markRejected ⟨2024, 9, 1⟩ ⟨2025, 1, 10⟩ true == true
-- Art. 31(3): a good-faith mark filed in 2020 coexists.
#guard markCoexists ⟨2024, 9, 1⟩ ⟨2020, 3, 2⟩ true true true == true
#guard markRejected ⟨2024, 9, 1⟩ ⟨2020, 3, 2⟩ true == false
-- Art. 31(4): no Union-stage application: the first day of protection counts.
#guard giReference none ⟨1996, 6, 21⟩ == ⟨1996, 6, 21⟩
#guard rightToUse true == true

/-! ## Producer groups (Arts. 32 and 33) -/

def consortium : Group := ⟨true, true, true, [.protection, .performance], false⟩
#guard consortium.isProducerGroup == true
-- Art. 32(2): a group controlled by retailers is not a producer group.
#guard ({ consortium with nonProducersControl := true }).isProducerGroup == false
-- Art. 32(1)(a): a group performing no task.
#guard ({ consortium with tasks := [] }).isProducerGroup == false
-- Art. 32(6): no group: the Member State may combat infringements, not draft the specification.
#guard memberStateMayExercise false .combatInfringements == true
#guard memberStateMayExercise false .specification == false
#guard memberStateMayExercise true .protection == false
-- Art. 33(2)(b)(i): 60 % of the producers.
#guard recognisable ⟨true, 6000, 0, 0⟩ == true
-- Art. 33(2)(b)(ii): 30 % of the producers (national minimum 25 %), 65 % of volume.
#guard recognisable ⟨true, 3000, 6500, 2500⟩ == true
#guard recognisable ⟨true, 3000, 6500, 4000⟩ == false
-- Art. 33(2)(a): no legal form.
#guard recognisable ⟨false, 9000, 9000, 0⟩ == false
-- Art. 33(6): cross-border area without agreement.
#guard crossBorderRecognition true false == false
-- Art. 33(3)(b): only the recognised group receives notifications.
#guard mayPerformExclusive true false .receiveNotification == false

/-! ## Labelling (Art. 37) -/

#guard symbolMandatory .agricultural true == true
#guard symbolMandatory .spiritDrink true == false
#guard symbolMandatory .agricultural false == false
-- Art. 37(5) as amended: labelled on 13 May 2026: may be sold without the producer name.
#guard producerNameRequired .agricultural false ⟨2026, 5, 13⟩ == false
#guard producerNameRequired .agricultural false ⟨2026, 5, 14⟩ == true
#guard producerNameRequired .agricultural true ⟨2026, 6, 1⟩ == false
-- Art. 37(8): registration act published on 10 March 2025.
#guard symbolAllowed (some ⟨2025, 3, 10⟩) ⟨2025, 3, 11⟩ == true
#guard symbolAllowed none ⟨2025, 3, 11⟩ == false

/-! ## TSG (Arts. 2(3), 53, 59 to 63) and mountain product (Art. 82) -/

-- Art. 2(3): a recipe used since 1990 is traditional in 2025; since 2000 it is not.
#guard traditional true ⟨1990, 1, 1⟩ ⟨2025, 1, 1⟩ == true
#guard traditional true ⟨2000, 1, 1⟩ ⟨2025, 1, 1⟩ == false
-- Exactly 30 years.
#guard traditional true ⟨1995, 1, 1⟩ ⟨2025, 1, 1⟩ == true
#guard traditional false ⟨1950, 1, 1⟩ ⟨2025, 1, 1⟩ == false
-- Art. 53(4): a name made only of general claims.
#guard tsgEligible true true true == false
#guard tsgEligible true true false == true
#guard tsgGroup true true true true false == true
#guard Date.ofDays (tsgExaminationEnd [] ⟨2025, 2, 3⟩ none) == ⟨2025, 8, 4⟩
#guard tsgAdmissible false true == true
-- Art. 63(1): designation used since 2018, publication in 2025.
#guard tsgTransitionYears true (some ⟨2018, 1, 1⟩) ⟨2025, 3, 14⟩ == 5
#guard tsgTransitionYears true (some ⟨2022, 1, 1⟩) ⟨2025, 3, 14⟩ == 0
#guard tsgInfringes false false true false == true
-- Art. 82: cheese from mountain milk and feed, ripened in the valley: not a mountain product.
#guard mountainProduct true true true true true false == false
#guard mountainProduct true true true true true true == true
-- Art. 82(1)(a): feed brought in from the plains.
#guard mountainProduct true true true false false false == false

end EuLaw.Agriculture.GeographicalIndications.Tests
