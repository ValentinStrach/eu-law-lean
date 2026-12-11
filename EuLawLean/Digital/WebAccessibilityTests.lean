import EuLawLean.Digital.WebAccessibility

/-!
# Tests for Directive (EU) 2016/2102 (web accessibility of public sector bodies)

Dates of the Directive are checked against its text (OJ L 327, 2.12.2016). Bodies, websites and
content are illustrative.
-/

namespace EuLaw.Digital.WebAccessibilityTests

open EuLaw.Time EuLaw.Digital.WebAccessibility

/-! ## Timeline (Arts. 8, 10, 12, 13, 14) -/

#guard inForce = ⟨2016, 12, 22⟩
#guard transpositionDeadline = ⟨2018, 9, 23⟩
#guard implementingActsDue = ⟨2018, 12, 23⟩
#guard reportDue 0 = ⟨2021, 12, 23⟩
#guard reportDue 1 = ⟨2024, 12, 23⟩
#guard reportDue 2 = ⟨2027, 12, 23⟩
#guard decide (reportDue 0 < reviewDue)
-- Art. 10(6): delegated act notified on 10 March 2026.
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false = ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true = ⟨2026, 7, 10⟩
#guard !delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false false false ⟨2026, 4, 1⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false false true ⟨2026, 4, 1⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 3, 10⟩ false false false ⟨2026, 5, 11⟩

/-! ## Art. 12(3): application dates -/

-- (a) a website first published on 1 March 2019.
#guard appliesFrom (.website ⟨2019, 3, 1⟩) = ⟨2019, 9, 23⟩
-- (a) published on the cut-off day itself is "not published before 23 September 2018".
#guard appliesFrom (.website ⟨2018, 9, 23⟩) = ⟨2019, 9, 23⟩
-- (b) a website online since 2012.
#guard appliesFrom (.website ⟨2012, 5, 4⟩) = ⟨2020, 9, 23⟩
#guard appliesFrom (.website ⟨2018, 9, 22⟩) = ⟨2020, 9, 23⟩
-- (c) mobile applications.
#guard appliesFrom .mobileApp = ⟨2021, 6, 23⟩

/-! ## Fixtures -/

def ministry : Body := { kind := .state }
def town : Body := { kind := .localAuthority }
def broadcaster : Body := { kind := .publicLawBody, publicServiceBroadcasting := true }
def ngoSports : Body := { kind := .publicLawBody, ngo := true }
def ngoShelter : Body := { kind := .publicLawBody, ngo := true, essentialServices := true }
def ngoBlind : Body := { kind := .publicLawBody, ngo := true, disabilityServices := true }
def school : Body := { kind := .localAuthority, schoolKindergartenNursery := true }
def municipalAssoc : Body := { kind := .association true }
def tradingAssoc : Body := { kind := .association false }
def bank : Body := { kind := .other }

def oldSite : Platform := .website ⟨2010, 1, 1⟩
def newSite : Platform := .website ⟨2019, 2, 1⟩

def mkCase (b : Body) (p : Platform) (c : Content) : Case := ⟨b, p, c, false⟩
def schoolEnrolment : Case := ⟨school, oldSite, .other, true⟩
def schoolNews : Case := mkCase school oldSite .other

/-! ## Art. 1(3) and Art. 3(1): bodies -/

#guard bodyInScope ministry
#guard bodyInScope town
#guard !bodyInScope broadcaster
#guard !bodyInScope ngoSports
#guard bodyInScope ngoShelter
#guard bodyInScope ngoBlind
#guard bodyInScope municipalAssoc
#guard !bodyInScope tradingAssoc
#guard !bodyInScope bank

/-! ## Art. 1(4): content -/

-- (a) office files: a 2017 PDF leaflet is excluded; a 2017 form still used in a procedure is not.
#guard (Content.officeFile ⟨2017, 6, 1⟩ false).excluded
#guard !(Content.officeFile ⟨2017, 6, 1⟩ true).excluded
#guard !(Content.officeFile ⟨2018, 9, 23⟩ false).excluded
-- (b) pre-recorded media.
#guard (Content.prerecordedMedia ⟨2020, 9, 22⟩).excluded
#guard !(Content.prerecordedMedia ⟨2020, 9, 23⟩).excluded
-- (c) live media.
#guard Content.liveMedia.excluded
-- (d) maps: navigational map with accessible essential information excluded; without it, not.
#guard (Content.onlineMap true true).excluded
#guard !(Content.onlineMap true false).excluded
#guard (Content.onlineMap false false).excluded
-- (e) third-party content.
#guard (Content.thirdParty false).excluded
#guard !(Content.thirdParty true).excluded
-- (f) heritage reproductions.
#guard (Content.heritageReproduction true false).excluded
#guard (Content.heritageReproduction false true).excluded
#guard !(Content.heritageReproduction false false).excluded
-- (g) intranets.
#guard (Content.extranetIntranet ⟨2015, 1, 1⟩ false).excluded
#guard !(Content.extranetIntranet ⟨2015, 1, 1⟩ true).excluded
#guard !(Content.extranetIntranet ⟨2019, 9, 23⟩ false).excluded
-- (h) archives.
#guard (Content.archive false ⟨2019, 9, 23⟩).excluded
#guard !(Content.archive false ⟨2019, 9, 24⟩).excluded
#guard !(Content.archive true ⟨2015, 1, 1⟩).excluded
-- Recital 27 guidance.
#guard liveRepublicationGuideline ⟨2026, 3, 25⟩ = ⟨2026, 4, 8⟩

/-! ## Arts. 1 and 12(3): cases -/

#guard requirementsApply false (mkCase ministry oldSite .other) ⟨2020, 9, 23⟩
#guard !requirementsApply false (mkCase ministry oldSite .other) ⟨2020, 9, 22⟩
#guard requirementsApply false (mkCase ministry newSite .other) ⟨2019, 9, 23⟩
#guard !requirementsApply false (mkCase town .mobileApp .other) ⟨2021, 6, 22⟩
#guard requirementsApply false (mkCase town .mobileApp .other) ⟨2021, 6, 23⟩
#guard !requirementsApply false (mkCase broadcaster newSite .other) ⟨2026, 1, 1⟩
#guard !requirementsApply false (mkCase town oldSite .liveMedia) ⟨2026, 1, 1⟩
-- Art. 1(5): the Member State uses the option.
#guard !covered true schoolNews
#guard covered true schoolEnrolment
#guard covered false schoolNews

/-! ## Art. 4 and Art. 5: requirements and disproportionate burden -/

def burdenOk : BurdenAssessment :=
  ⟨true, true, true, [.excessiveFinancialBurden], [.perceivable]⟩
def burdenLazy : BurdenAssessment :=
  ⟨true, true, true, [.lackOfTime, .lackOfPriority], [.perceivable]⟩
def burdenNoCosts : BurdenAssessment :=
  ⟨true, true, false, [.excessiveFinancialBurden], [.perceivable]⟩

#guard derogationAvailable burdenOk
#guard !derogationAvailable burdenLazy
#guard !derogationAvailable burdenNoCosts
#guard requiredPrinciples burdenOk = [.operable, .understandable, .robust]
#guard requiredPrinciples burdenLazy = principles
#guard meetsArt4 (requiredPrinciples burdenOk) [.operable, .understandable, .robust]
#guard !meetsArt4 principles [.operable, .understandable, .robust]

/-! ## Art. 6: presumption of conformity -/

def nothing : StandardsState := ⟨false, false⟩
def specsOnly : StandardsState := ⟨false, true⟩
def harmonised : StandardsState := ⟨true, true⟩

#guard presumptionBasis nothing oldSite = .en301549
#guard presumptionBasis nothing .mobileApp = .en301549
#guard presumptionBasis specsOnly .mobileApp = .technicalSpecifications
#guard presumptionBasis specsOnly oldSite = .en301549
#guard presumptionBasis harmonised .mobileApp = .harmonisedStandards
#guard presumed nothing oldSite .en301549 principles .robust
#guard !presumed harmonised oldSite .en301549 principles .robust
#guard !presumed nothing oldSite .en301549 [.perceivable] .robust

/-! ## Arts. 5(4) and 7: accessibility statement -/

def fullStatement : Statement := ⟨true, true, true, true, true, true, true, true, true⟩
def noBurdenText : Statement := { fullStatement with explainsBurden := false }
def noLink : Statement := { fullStatement with enforcementLink := false }

#guard statementCompliant true true fullStatement
#guard statementCompliant false false noBurdenText
#guard !statementCompliant true false noBurdenText
#guard !statementCompliant false false noLink

/-! ## Arts. 8, 9 and 11 -/

#guard methodologyElements.length = 6
#guard (reportElements 0 false).length = 6
#guard (reportElements 1 false).length = 2
#guard (reportElements 2 true).length = 6
#guard EnforcementProcedure.compliant ⟨true, true, true⟩
#guard !EnforcementProcedure.compliant ⟨true, true, false⟩
#guard ImplementingAct.modelStatement.procedure = .advisory
#guard ImplementingAct.monitoringMethodology.procedure = .examination

end EuLaw.Digital.WebAccessibilityTests
