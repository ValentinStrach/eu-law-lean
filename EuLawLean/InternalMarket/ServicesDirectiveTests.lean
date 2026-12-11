import EuLawLean.InternalMarket.ServicesDirective

/-!
# Services Directive 2006/123/EC: tests

Realistic cases run through `EuLaw.InternalMarket.ServicesDirective`: the facts of Visser
(C-360/15 and C-31/16), Promoimpresa (C-458/14 and C-67/15) and Kirschstein (C-393/17), and
typical national requirements. Evaluative findings (discrimination, necessity, proportionality)
are stated as inputs of each test.
-/

namespace EuLaw.InternalMarket.ServicesDirectiveTests

open EuLaw.Time EuLaw.InternalMarket.ServicesDirective

/-! ## Scope (Arts. 2 to 4) -/

/- Visser, para. 97: retail trade in shoes and clothing is a service within the Directive. -/
#guard Activity.inScope { field := .retail }
/- Art. 2(2)(f): a private clinic is excluded, however it is financed. -/
#guard !Activity.inScope { field := .healthcare }
/- Art. 2(2)(j): childcare is excluded only if provided or mandated by the State; a private
    nursery without a mandate is covered. -/
#guard !Activity.inScope { field := .socialServices true }
#guard Activity.inScope { field := .socialServices false }
/- Art. 2(2)(l): notaries appointed by the State are excluded. -/
#guard !Activity.inScope { field := .notaryOrBailiff true }
/- Art. 2(2)(c), Visser para. 1 of the operative part: fees connected with the right to install
    cables for a public electronic communications network are outside the Directive. -/
#guard !Activity.inScope { field := .electronicCommunications true }
/- Art. 2(2)(h), (k), (e): gambling, private security and temporary work agencies. -/
#guard !Activity.inScope { field := .gambling }
#guard !Activity.inScope { field := .privateSecurity }
#guard !Activity.inScope { field := .temporaryWorkAgency }
/- Art. 2(3): taxation. -/
#guard !Activity.inScope { field := .taxation }
/- Art. 4(1): an employed activity is not a service. -/
#guard !Activity.inScope { field := .construction, selfEmployed := false }
/- Art. 2(1): a provider established outside the Union. -/
#guard !Activity.inScope { field := .businessServices, providerInEU := false }
/- Art. 3(1): the Professional Qualifications Directive prevails in a conflict. -/
#guard governing (some .professionalQualifications) == .otherAct .professionalQualifications
#guard governing none == .servicesDirective

/-! ## Administrative simplification (Arts. 5 to 8) -/

/- Art. 5(3): a certified translation of a foreign certificate cannot be required as such, a
    plain translation can. -/
#guard !documentDemandAllowed .certifiedTranslation false false
#guard documentDemandAllowed .nonCertifiedTranslation false false
#guard documentDemandAllowed .original true false
/- Arts. 6 and 8: registering a business online through the point of single contact. -/
#guard Procedure.compliant ⟨.formality, true, true⟩
#guard !Procedure.compliant ⟨.formality, true, false⟩
/- Art. 8(2): an inspection of premises need not be electronic. -/
#guard Procedure.compliant ⟨.inspection, true, false⟩
#guard !Procedure.compliant ⟨.formality, false, true⟩
/- Art. 7(1): a point of single contact missing the means of redress. -/
#guard pscInfoComplete PSCInfo.all
#guard !pscInfoComplete [.requirements, .authorities, .registers, .assistance]

/-! ## Authorisation schemes (Arts. 9 to 13) -/

/-- Kirschstein (C-393/17): an authorisation to confer "master's" degrees. The findings are
    assumed inputs: non-discriminatory, protecting recipients (students), and an a posteriori
    control would come too late. -/
def mastersScheme : AuthorisationScheme :=
  { nonDiscriminatory := true, reason := .consumerProtection, noLessRestrictive := true }

#guard mastersScheme.permitted
#guard Criteria.good.valid
#guard !({ Criteria.good with publicInAdvance := false }).valid
/- Art. 9(1)(c): a scheme where a declaration would suffice. -/
#guard !({ mastersScheme with noLessRestrictive := false }).permitted
/- Art. 9(1)(b): a taxi-licence cap protecting incumbents' revenue. -/
#guard !({ mastersScheme with reason := .economic }).permitted
/- Art. 9(3): aspects governed by other Union instruments. -/
#guard ({ mastersScheme with reason := .economic, governedByOtherInstrument := true }).permitted
/- Art. 10(4), (6). -/
#guard !territorialLimitAllowed none
#guard territorialLimitAllowed (some .urbanEnvironment)
#guard !decisionLawful false true false
#guard decisionLawful true false false

/- Art. 11(1): a five-year restaurant licence with no justification. -/
#guard !limitedDurationAllowed {}
/- Art. 11(1)(a): a licence renewed automatically. -/
#guard limitedDurationAllowed { autoRenewedOrContinued := true }
#guard revocable .conditionsNoLongerMet

/-- Promoimpresa and Melis: lakeside and seaside concessions, scarce, granted without tender and
    extended by statute to 2020. -/
def italianBeaches : ScarceGrant :=
  { scarce := true, selectionProcedure := false, publicity := false, limitedPeriod := true,
    automaticRenewal := true, advantageToOutgoing := true }

#guard !italianBeaches.compliant
/- The same concessions put out to a public tender for six years, without renewal. -/
/-- The tendered concessions. -/
def tenderedBeaches : ScarceGrant :=
  { italianBeaches with selectionProcedure := true, publicity := true, automaticRenewal := false,
                        advantageToOutgoing := false }

#guard tenderedBeaches.compliant
/- If the referring court finds the land not scarce (para. 43), Art. 12 does not apply. -/
#guard ({ italianBeaches with scarce := false }).compliant

/-- A 1 May public holiday. -/
def mayDay : List Date := [⟨2026, 5, 1⟩]

/-- A shop licence: file complete on Monday 2 March 2026, period of 30 days fixed by law. -/
def shopLicence : Application := { complete := ⟨2026, 3, 2⟩, periodDays := 30 }

/- Art. 13(3): the period ends on Wednesday 1 April 2026. -/
#guard shopLicence.deadline mayDay == (⟨2026, 4, 1⟩ : Date).toDays
#guard shopLicence.outcome mayDay ⟨2026, 3, 20⟩ == .pending
/- Art. 13(4): silence until 2 April means the licence is deemed granted. -/
#guard shopLicence.outcome mayDay ⟨2026, 4, 2⟩ == .tacitlyGranted
/- A refusal sent after the period does not undo the tacit authorisation. -/
#guard ({ shopLicence with response := some (⟨2026, 4, 10⟩, false) }).outcome mayDay
  ⟨2026, 4, 20⟩ == .tacitlyGranted
/- A refusal within the period. -/
#guard ({ shopLicence with response := some (⟨2026, 3, 25⟩, false) }).outcome mayDay
  ⟨2026, 4, 20⟩ == .refused
/- Art. 13(4), second sentence: national law excludes tacit authorisation for this activity. -/
#guard ({ shopLicence with noTacitAuthorisation := true }).outcome mayDay ⟨2026, 4, 2⟩ ==
  .expiredWithoutTacit

/-- Art. 13(3): a 30-day extension, motivated by complexity and notified on 20 March. -/
def extended : Application :=
  { shopLicence with extension := some ⟨30, true, true, ⟨2026, 3, 20⟩⟩ }

/- 60 days end on Friday 1 May, a holiday: the period ends on Monday 4 May. -/
#guard extended.deadline mayDay == (⟨2026, 5, 4⟩ : Date).toDays
#guard extended.outcome mayDay ⟨2026, 4, 20⟩ == .pending
#guard extended.outcome mayDay ⟨2026, 5, 5⟩ == .tacitlyGranted
/- An extension notified on 3 April, after the original period expired, is invalid. -/
#guard ({ shopLicence with extension := some ⟨30, true, true, ⟨2026, 4, 3⟩⟩ }).outcome mayDay
  ⟨2026, 4, 20⟩ == .tacitlyGranted
/- An extension not motivated is invalid. -/
#guard !({ shopLicence with extension := some ⟨30, true, false, ⟨2026, 3, 20⟩⟩ }).extensionValid
  mayDay

/- Art. 13(2): a fee of EUR 250 for a procedure costing EUR 180. -/
#guard !chargeAllowed 25000 18000 true
#guard chargeAllowed 15000 18000 true
/- Art. 13(5). -/
#guard Acknowledgement.compliant ⟨true, true, true⟩ true
#guard !Acknowledgement.compliant ⟨true, true, false⟩ true
#guard Acknowledgement.compliant ⟨true, true, false⟩ false

/-! ## Arts. 14 and 15 -/

/-- A requirement that managers of a travel agency be nationals, defended as consumer
    protection. -/
def nationalManagers : Requirement :=
  { kind := .nationality, nonDiscriminatory := true, reason := .consumerProtection,
    proportionate := true }

#guard establishmentVerdict nationalManagers == .precluded
/- Art. 14(5): an economic needs test for a new supermarket. -/
#guard establishmentVerdict { nationalManagers with kind := .economicTest } == .precluded
/- Art. 14(4): reciprocity provided for in Union energy instruments is not prohibited. -/
#guard establishmentVerdict { nationalManagers with kind := .reciprocity true } == .notCaught
#guard establishmentVerdict { nationalManagers with kind := .reciprocity false } == .precluded
/- Art. 14(7): insurance as such may be required, but not from a local insurer. -/
#guard establishmentVerdict { nationalManagers with kind := .insuranceAsSuch } == .notCaught
#guard establishmentVerdict { nationalManagers with kind := .localInsurer } == .precluded
/- Art. 14(6): a professional body acting as the competent authority. -/
#guard establishmentVerdict { nationalManagers with kind := .competitorInvolvement true } ==
  .notCaught

/-- Visser: the Appingedam zoning plan reserving an out-of-centre zone to bulky goods, to keep
    the city centre viable (protection of the urban environment, para. 135). Non-discrimination
    and proportionality are assumed found by the referring court. -/
def appingedam : Requirement :=
  { kind := .quantitativeOrTerritorial, nonDiscriminatory := true, reason := .urbanEnvironment,
    proportionate := true }

#guard establishmentVerdict appingedam == .compliant
#guard establishmentVerdict { appingedam with proportionate := false } == .precluded
/- The same plan aimed at protecting city-centre shops from competition. -/
#guard establishmentVerdict { appingedam with reason := .economic } == .precluded
/- Art. 15(2)(g): minimum tariffs for architects, not proportionate. -/
/-- Minimum tariffs for architects (Art. 15(2)(g)), found disproportionate. -/
def architectTariffs : Requirement :=
  { appingedam with kind := .fixedTariffs, reason := .consumerProtection, proportionate := false }

#guard establishmentVerdict architectTariffs == .precluded
/- Art. 15(4): Art. 15 does not apply where it would obstruct a service of general economic
    interest. -/
#guard establishmentVerdict { appingedam with proportionate := false, obstructsSGEI := true } ==
  .notCaught
/- Art. 16(1)(b): the urban environment justifies the zoning plan under Art. 15 but not a
    requirement on a provider established in another Member State. -/
#guard serviceVerdict .strict none { appingedam with kind := .other } == .precluded
/- Art. 15(6): a disproportionate shareholding rule introduced in 2010 is unlawful; one already
    in force in 2005 was to be reviewed under Art. 15(1) instead. -/
#guard !newRequirementLawful { appingedam with kind := .shareholding, proportionate := false }
  ⟨2010, 1, 1⟩
#guard newRequirementLawful { appingedam with kind := .shareholding, proportionate := false }
  ⟨2005, 1, 1⟩
/- Art. 15(7): a notification received on Thursday 15 January 2026; three months end on
    Wednesday 15 April 2026. -/
#guard commissionExaminationEnd [] ⟨2026, 1, 15⟩ == ⟨2026, 4, 15⟩

/-! ## Free movement of services (Arts. 16 to 20) -/

/-- A Polish roofer working in Germany for two weeks, required to register with a German craft
    chamber (Art. 16(2)(b)), for consumer protection. -/
def craftRegistration : Requirement :=
  { kind := .authorisationObligation false, nonDiscriminatory := true,
    reason := .consumerProtection, proportionate := true }

#guard serviceVerdict .strict none craftRegistration == .precluded
#guard serviceVerdict .justifiable none craftRegistration == .precluded
/- Art. 16(2)(b): registration provided for in Union law (e.g. a regulated profession under
    Directive 2005/36/EC) is not listed, but Art. 17(6) takes it out of Art. 16 anyway. -/
#guard serviceVerdict .strict (some .reservedProfession)
  { craftRegistration with kind := .authorisationObligation true } == .notCaught
/- Art. 16(1)(b): a public-health requirement on a cosmetic tattooist, non-discriminatory and
    proportionate. -/
#guard serviceVerdict .strict none { craftRegistration with kind := .other, reason := .publicHealth }
  == .compliant
/- Art. 16(2)(f): equipment rules necessary for health and safety at work are not listed. -/
#guard (Kind.equipment true).art16List == false
#guard (Kind.equipment false).art16List
/- Art. 16(3): minimum wage rules of the host State. -/
#guard serviceVerdict .strict none { craftRegistration with kind := .employmentConditions } ==
  .compliant
/- Art. 17(2), (5), (12): posting of workers, judicial debt recovery, notarial acts. -/
#guard serviceVerdict .strict (some .postingOfWorkers) craftRegistration == .notCaught
#guard serviceVerdict .strict (some .judicialDebtRecovery) craftRegistration == .notCaught
#guard serviceVerdict .strict (some .notarialActs) craftRegistration == .notCaught

/-- Art. 18: a ban on a foreign gas-appliance installer after explosions; notified on Monday
    2 February 2026. -/
def gasBan : SafetyMeasure :=
  { exceptional := true, notHarmonised := true, higherProtection := true,
    establishmentInsufficient := true, proportionate := true, notified := some ⟨2026, 2, 2⟩ }

/- Art. 35(4): fifteen working days from 3 February end on Monday 23 February. -/
#guard earliestMeasureDay [] ⟨2026, 2, 2⟩ == (⟨2026, 2, 24⟩ : Date).toDays
#guard !gasBan.lawfulOn [] ⟨2026, 2, 23⟩
#guard gasBan.lawfulOn [] ⟨2026, 2, 24⟩
/- Art. 35(6): urgency. -/
#guard ({ gasBan with urgent := true }).lawfulOn [] ⟨2026, 2, 3⟩
/- Art. 18(2)(c): the Member State of establishment took adequate measures. -/
#guard !({ gasBan with establishmentInsufficient := false }).lawfulOn [] ⟨2026, 3, 2⟩

/- Art. 19. -/
#guard !recipientRestrictionAllowed .authorisationOrDeclaration
/- Art. 20(2): a ski resort charging non-residents more, without objective justification, and a
    provider charging more for delivery abroad, justified by objective costs. -/
#guard !accessConditionLawful .provider true false
#guard accessConditionLawful .provider true true
#guard !accessConditionLawful .memberState true true
#guard accessConditionLawful .memberState false false

/-! ## Quality of services (Arts. 22 to 27) -/

/-- A registered plumber with fixed prices and general conditions. -/
def plumber : ProviderFacts := { registered := true, generalConditions := true }

#guard requiredInfo plumber ==
  [.identity, .register, .vatNumber, .generalConditions, .price, .mainFeatures]
#guard informationCompliant plumber false
  [.identity, .register, .vatNumber, .generalConditions, .price, .mainFeatures] true
#guard !informationCompliant plumber false [.identity, .register, .vatNumber, .price] true
/- Art. 22(4): information given only after the work started. -/
#guard !informationCompliant plumber false
  [.identity, .register, .vatNumber, .generalConditions, .price, .mainFeatures] false

/-- An architect quoting per project, member of a chamber with a mediation scheme. -/
def architect : ProviderFacts :=
  { regulatedProfession := true, predeterminedPrice := false, adrScheme := true, insured := true }

#guard onRequestInfo architect == [.priceMethod, .professionalRules, .disputeSettlement]
#guard !informationCompliant architect true
  [.identity, .vatNumber, .professionalBody, .mainFeatures, .insurance] true

/- Art. 23: insurance for an architect, already fully covered in Belgium; partly covered with a
    supplementary guarantee. -/
#guard !InsuranceRequirement.allowed ⟨true, true, some true, false⟩
#guard InsuranceRequirement.allowed ⟨true, true, some false, true⟩
#guard !InsuranceRequirement.allowed ⟨true, true, some false, false⟩
#guard !InsuranceRequirement.allowed ⟨false, true, none, false⟩

/- Art. 25: a ban on accountants also doing legal advice, justified by independence. -/
#guard multidisciplinaryRestrictionLawful .regulatedProfession true
#guard !multidisciplinaryRestrictionLawful .other true

/- Art. 27. -/
#guard ComplaintHandling.compliant ⟨true, true, true, true⟩ true
#guard !ComplaintHandling.compliant ⟨true, true, true, false⟩ true
#guard guaranteeRecognised true true

/-! ## Administrative cooperation and dates -/

#guard supervisor true == .hostState
#guard supervisor false == .establishmentState
#guard !ownInitiativeCheckLawful true false true
#guard !reputeInformationCommunicable false true
#guard entryIntoForce == ⟨2006, 12, 28⟩
#guard reviewReport 0 == ⟨2011, 12, 28⟩
#guard reviewReport 5 == ⟨2026, 12, 28⟩

end EuLaw.InternalMarket.ServicesDirectiveTests
