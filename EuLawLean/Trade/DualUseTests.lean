import EuLawLean.Trade.DualUse

/-!
# Tests for Regulation (EU) 2021/821 on dual-use items

Realistic cases for Arts. 3 to 8, 11, 12, 14, 16, 18, 21, 27, 31 and 32 and Annex II (EU001).
-/

namespace EuLaw.Trade.DualUse.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Trade.DualUse

-- Fixtures

/-- Annex I: 5A002 (information security systems), a listed item. -/
def entry5A002 : Entry := ⟨.cat5, .A, 2⟩

/-- Annex I: 1C351 (human and animal pathogens), also in Annex IV Part II. -/
def entry1C351 : Entry := ⟨.cat1, .C, 351⟩

/-- Art. 3(1): an encryption appliance listed in 5A002. -/
def cryptoBox : Item :=
  { annexI := some entry5A002, annexIV := none, annexIISectionI := false,
    cyberSurveillance := false, nonUnion := false }

/-- Art. 11(1): ricin-related material in Annex IV Part II and Section I of Annex II. -/
def pathogen : Item :=
  { annexI := some entry1C351, annexIV := some .part2, annexIISectionI := true,
    cyberSurveillance := false, nonUnion := false }

/-- Arts. 4, 5: a non-listed monitoring software suite meeting Art. 2(20). -/
def spyware : Item :=
  { annexI := none, annexIV := none, annexIISectionI := false,
    cyberSurveillance := true, nonUnion := false }

/-- Art. 4: a non-listed machine tool. -/
def lathe : Item :=
  { annexI := none, annexIV := none, annexIISectionI := false,
    cyberSurveillance := false, nonUnion := false }

/-- Art. 4(1): no end-use concern and no knowledge. -/
def noConcern : EndUse :=
  { concerns := [], armsEmbargo := false, informed := false, aware := false, suspects := false }

/-- Art. 4(1)(a): the authority informed the exporter of a missile programme use. -/
def missileInformed : EndUse := { noConcern with concerns := [.wmd], informed := true }

/-- Art. 4(1)(b): military end-use, informed, but no arms embargo. -/
def militaryNoEmbargo : EndUse :=
  { noConcern with concerns := [.militaryEndUse], informed := true }

/-- Art. 4(1)(b): military end-use, informed, arms embargo in place. -/
def militaryEmbargo : EndUse := { militaryNoEmbargo with armsEmbargo := true }

/-- Art. 4(2): the exporter itself is aware of a WMD use. -/
def wmdAware : EndUse := { noConcern with concerns := [.wmd], aware := true }

/-- Art. 5(1): no human-rights concern. -/
def noHR : HumanRightsUse :=
  { atStake := false, informed := false, awareByDueDiligence := false, suspects := false }

/-- Art. 5(2): due diligence shows use for internal repression. -/
def repressionAware : HumanRightsUse := { noHR with atStake := true, awareByDueDiligence := true }

/-- Arts. 3 to 10: a plain export with no catch-all facts. -/
def baseCase (i : Item) : ExportCase :=
  { item := i, use := noConcern, hr := noHR, art4Decision := false, art5Decision := false,
    art4NationalLaw := false, art5NationalLaw := false, art9Measure := false,
    otherListPublished := false, art10Informed := false }

/-- Art. 4(1)(a): the lathe, informed of a missile use. -/
def latheMissile : ExportCase := { baseCase lathe with use := missileInformed }

/-- Art. 4(1)(b): the lathe for a military end-use without embargo. -/
def latheMilitaryNoEmbargo : ExportCase := { baseCase lathe with use := militaryNoEmbargo }

/-- Art. 4(1)(b): the lathe for a military end-use under an arms embargo. -/
def latheMilitaryEmbargo : ExportCase := { baseCase lathe with use := militaryEmbargo }

/-- Art. 4(2): aware, notified, the authority has not (yet) decided. -/
def latheAwarePending : ExportCase := { baseCase lathe with use := wmdAware }

/-- Art. 4(2): aware, notified, the authority decides to require an authorisation. -/
def latheAwareDecided : ExportCase := { latheAwarePending with art4Decision := true }

/-- Art. 5(2): spyware, the exporter is aware through due diligence. -/
def spywareAware : ExportCase := { baseCase spyware with hr := repressionAware }

/-- Art. 10(1): a non-listed item on another Member State's published national list, exporter
    informed of public-security concerns. -/
def art10Case : ExportCase :=
  { baseCase lathe with otherListPublished := true, art10Informed := true }

-- Annex I structure
#guard entry5A002.code == "5A002"
#guard entry1C351.code == "1C351"
#guard (⟨.cat9, .E, 3⟩ : Entry).code == "9E003"
#guard entry5A002.wellFormed && !(⟨.cat0, .A, 0⟩ : Entry).wellFormed
#guard Category.cat5.title == "Telecommunications and information security"
#guard cryptoBox.consistent && pathogen.consistent && spyware.consistent
#guard !({ lathe with annexIV := some .part1 } : Item).consistent

-- Art. 2(20)
#guard (⟨true, true, true⟩ : CyberSurveillanceTest).holds
#guard !(⟨true, true, false⟩ : CyberSurveillanceTest).holds

-- Art. 3(1): listed items always need an authorisation
#guard authorisationRequired (baseCase cryptoBox)
#guard grounds (baseCase cryptoBox) == [.annexI]

-- Arts. 3(2), 4: non-listed items
#guard !authorisationRequired (baseCase lathe)
#guard grounds latheMissile == [.art4Informed]
#guard !authorisationRequired latheMilitaryNoEmbargo
#guard grounds latheMilitaryEmbargo == [.art4Informed]
#guard mustNotifyArt4 latheAwarePending && !authorisationRequired latheAwarePending
#guard grounds latheAwareDecided == [.art4Decided]

-- Art. 4(3): national suspicion legislation
#guard grounds { baseCase lathe with use := { noConcern with concerns := [.wmd], suspects := true }, art4NationalLaw := true } == [.art4National]
#guard !authorisationRequired { baseCase lathe with use := { noConcern with concerns := [.wmd], suspects := true } }

-- Art. 5: cyber-surveillance items
#guard mustNotifyArt5 spywareAware && !authorisationRequired spywareAware
#guard grounds { spywareAware with art5Decision := true } == [.art5Decided]
#guard grounds { baseCase spyware with hr := { noHR with atStake := true, informed := true } } == [.art5Informed]
#guard !authorisationRequired { baseCase lathe with hr := { noHR with atStake := true, informed := true } }

-- Arts. 9, 10
#guard grounds { baseCase lathe with art9Measure := true } == [.art9National]
#guard grounds art10Case == [.art10OtherList]
#guard !authorisationRequired { art10Case with art10Informed := false }

-- Art. 5(5): review periods in working days (no holidays): 2027-03-01 is a Monday
#guard art5ReviewEnd [] ⟨2027, 3, 1⟩ 0 == workingDaysEnd [] ⟨2027, 3, 1⟩ 30
#guard art5ReviewEnd [] ⟨2027, 3, 1⟩ 45 == workingDaysEnd [] ⟨2027, 3, 1⟩ 60

-- Art. 5(6): publication only when all Member States notify
#guard art5Publication [1, 2, 3] [3, 2, 1]
#guard !art5Publication [1, 2, 3] [1, 2]

-- Art. 6: brokering
/-- Art. 6(1): a Union broker arranging a sale of 5A002 items from China to Iran, informed. -/
def brokerCase : BrokeringCase :=
  { activity := ⟨true, false, false⟩, fromUnion := true, item := cryptoBox,
    use := missileInformed, decision := false, nationalExtension := false,
    nationalSuspicionLaw := false }

#guard brokeringAuthorisationRequired brokerCase
#guard !brokeringAuthorisationRequired { brokerCase with activity := ⟨true, false, true⟩ }
#guard !brokeringAuthorisationRequired { brokerCase with use := noConcern }
#guard !brokeringAuthorisationRequired { brokerCase with item := lathe }
#guard brokeringAuthorisationRequired { brokerCase with item := lathe, nationalExtension := true }
#guard brokerMustNotify { brokerCase with use := wmdAware }

-- Art. 7: transit
/-- Art. 7(1): non-Union 5A002 items trans-shipped in a free zone, for a missile programme. -/
def transitCase : TransitCase :=
  { mode := .freeZone, destinationOutside := true, item := { cryptoBox with nonUnion := true },
    use := missileInformed, nationalExtension := false }

#guard mayProhibitTransit transitCase && mayRequireTransitAuthorisation transitCase
#guard !mayProhibitTransit { transitCase with mode := .other }
#guard !mayProhibitTransit { transitCase with use := noConcern }
#guard !mayRequireTransitAuthorisation { transitCase with item := { lathe with nonUnion := true }, nationalExtension := true }
#guard mayProhibitTransit { transitCase with item := { lathe with nonUnion := true }, nationalExtension := true }
#guard transitAddressees true false == [.contractHolder]
#guard transitAddressees false true == [.declarant, .carrier, .traveller]

-- Art. 8: technical assistance
/-- Art. 8(1): an engineer resident in Germany maintaining 5A002 equipment in a third country,
    informed of a WMD use. -/
def taCase : TACase :=
  { place := .withinThird, residentInMemberState := true, item := cryptoBox,
    use := missileInformed, decision := false, exemption := none, nationalExtension := false,
    nationalSuspicionLaw := false }

#guard taAuthorisationRequired taCase
#guard !taAuthorisationRequired { taCase with residentInMemberState := false }
#guard !taAuthorisationRequired { taCase with exemption := some .eu001Country }
#guard !taAuthorisationRequired { taCase with exemption := some .publicDomain }
#guard taAuthorisationRequired { taCase with exemption := some .publicDomain, use := { missileInformed with suspects := true }, nationalSuspicionLaw := true }
#guard taMustNotify { taCase with use := wmdAware }
#guard !taMustNotify { taCase with use := wmdAware, exemption := some .armedForces }
#guard isTAProvider .fromUnionIntoThird false && !isTAProvider .other true

-- Art. 11: intra-Union transfers
/-- Art. 11(1): transfer of Annex IV Part II pathogens from Belgium to France. -/
def transferPathogen : TransferCase :=
  { item := pathogen, nationalLaw := false, finalDestinationOutside := false,
    exportNeedsAuthorisation := false, coveredByGeneralOrGlobal := false, processing := false }

/-- Art. 11(2): transfer of 5A002 items to another Member State, known to go to a third country. -/
def transferCrypto : TransferCase :=
  { item := cryptoBox, nationalLaw := true, finalDestinationOutside := true,
    exportNeedsAuthorisation := true, coveredByGeneralOrGlobal := false, processing := false }

#guard transferAuthorisationRequired transferPathogen
#guard !generalTransferAuthorisationPossible pathogen
#guard generalTransferAuthorisationPossible { pathogen with annexIV := some .part1 }
#guard transferAuthorisationRequired transferCrypto
#guard !transferAuthorisationRequired { transferCrypto with coveredByGeneralOrGlobal := true }
#guard !transferAuthorisationRequired { transferCrypto with processing := true }
#guard !transferAuthorisationRequired { transferCrypto with nationalLaw := false }
#guard transferApplicationState "BE" "FR" == "BE"
#guard issueTransferImmediately true false && !issueTransferImmediately true true

-- Art. 12: types and validity
/-- Art. 12(3): an individual authorisation granted on 15 March 2027 for two years. -/
def indiv : Authorisation := ⟨.individual, false, ⟨2027, 3, 15⟩, 24⟩

/-- Art. 12(3): a large project authorisation for four years. -/
def lpa : Authorisation := ⟨.global, true, ⟨2027, 1, 31⟩, 48⟩

#guard validityPermitted indiv false false
#guard !validityPermitted { indiv with months := 30 } false false
#guard validityPermitted { indiv with months := 30 } true false
#guard validityPermitted lpa false false
#guard !validityPermitted { lpa with months := 54 } true false
#guard validityPermitted { lpa with months := 54 } false true
#guard validityPermitted ⟨.unionGeneral .EU001, false, ⟨2027, 1, 1⟩, 0⟩ false false
#guard lastValidDay indiv == some (Date.toDays ⟨2029, 3, 15⟩)
#guard validOn indiv ⟨2029, 3, 15⟩ && !validOn indiv ⟨2029, 3, 16⟩
#guard !validOn indiv ⟨2027, 3, 14⟩
#guard lastValidDay lpa == some (Date.toDays ⟨2031, 1, 31⟩)
#guard indiv.wellFormed && lpa.wellFormed
#guard !(⟨.nationalGeneral, true, ⟨2027, 1, 1⟩, 12⟩ : Authorisation).wellFormed
#guard grantingState .individual (some "NL") "DE" == some "NL"
#guard grantingState .individual none "DE" == some "DE"
#guard grantingState .global (none : Option String) "DE" == none
#guard endUseStatementRequired .individual false false && !endUseStatementRequired .individual true false
#guard icpRequired .global false && !icpRequired .global true && !icpRequired .individual false
#guard UGEA.EU008.annexIISection == "H"

-- Art. 12(6), Annex II EU001
#guard ngeaUsable cryptoBox true noConcern
#guard !ngeaUsable pathogen true noConcern
#guard !ngeaUsable cryptoBox false noConcern
#guard !ngeaUsable cryptoBox true wmdAware
#guard eu001Usable cryptoBox (some .japan) noConcern false false
#guard !eu001Usable cryptoBox none noConcern false false
#guard !eu001Usable pathogen (some .norway) noConcern false false
#guard !eu001Usable cryptoBox (some .unitedStates) noConcern true false
#guard !eu001Usable cryptoBox (some .canada) noConcern false true
#guard !eu001Usable cryptoBox (some .canada) militaryEmbargo false false
#guard eu001Usable cryptoBox (some .canada) militaryNoEmbargo false false
-- First export on Friday 5 March 2027: 30 days end on Sunday 4 April, moved to Monday 5 April.
#guard eu001FirstUseDeadline [] ⟨2027, 3, 5⟩ == Date.toDays ⟨2027, 4, 5⟩

-- Art. 13
#guard (⟨10, some "Shenzhen", some "Acme", some "Tehran"⟩ : BrokeringAuthorisation).wellFormed
#guard !(⟨10, none, some "Acme", some "Tehran"⟩ : BrokeringAuthorisation).wellFormed
#guard art13GrantingState (none : Option String) "IE" == "IE"

-- Art. 14: consultation
#guard consultationRequired .individual true false false
#guard !consultationRequired .individual true true false
#guard consultationRequired .individual true true true
#guard !consultationRequired .global true false false
#guard !consultationRequired .individual false false false
-- Consulted on Monday 1 March 2027: 10 working days end Monday 15 March 2027.
#guard art14Deadline [] ⟨2027, 3, 1⟩ 0 == Date.toDays ⟨2027, 3, 15⟩
-- With a holiday on 8 March, Tuesday 16 March.
#guard art14Deadline [⟨2027, 3, 8⟩] ⟨2027, 3, 1⟩ 0 == Date.toDays ⟨2027, 3, 16⟩
-- An extension beyond 30 working days is capped: 40 working days end on Monday 26 April.
#guard art14Deadline [] ⟨2027, 3, 1⟩ 50 == Date.toDays ⟨2027, 4, 26⟩
#guard art14Deadline [] ⟨2027, 3, 1⟩ 50 == art14Deadline [] ⟨2027, 3, 1⟩ 30
#guard mayGrantAfterConsultation (Date.toDays ⟨2027, 3, 15⟩) [⟨none⟩, ⟨none⟩]
#guard !mayGrantAfterConsultation (Date.toDays ⟨2027, 3, 15⟩) [⟨none⟩, ⟨some (Date.toDays ⟨2027, 3, 12⟩)⟩]
#guard mayGrantAfterConsultation (Date.toDays ⟨2027, 3, 15⟩) [⟨some (Date.toDays ⟨2027, 3, 17⟩)⟩]
#guard art14_2End [] ⟨2027, 3, 1⟩ == Date.toDays ⟨2027, 3, 15⟩

-- Art. 15
#guard criteria false == [.internationalObligations, .sanctions, .foreignSecurityPolicy, .endUseDiversion]
#guard (criteria true).length == 5

-- Art. 16
#guard mustNotifyDecision .refuse && mustNotifyDecision .suspend && !mustNotifyDecision .grant
#guard denialReviewDue ⟨2027, 5, 20⟩ 1 == ⟨2030, 5, 20⟩
#guard denialReviewDue ⟨2027, 5, 20⟩ 3 == ⟨2036, 5, 20⟩
#guard explanationRequired 3 && !explanationRequired 2
#guard !consideredIdentical none && consideredIdentical (some true)
#guard art16_5Deadline [] ⟨2027, 3, 1⟩ 0 == Date.toDays ⟨2027, 3, 15⟩
#guard mustExplainGrant true true && !mustExplainGrant false true

-- Art. 2(22): essentially identical transactions
#guard essentiallyIdentical ⟨"5A002.a", "Acme"⟩ ⟨"5A002.a", "Acme"⟩
#guard !essentiallyIdentical ⟨"5A002.a", "Acme"⟩ ⟨"5A002.a", "Beta"⟩

-- Art. 21(4)
#guard art21ReplyDeadline [] ⟨2027, 3, 1⟩ false == Date.toDays ⟨2027, 3, 15⟩
#guard art21ReplyDeadline [] ⟨2027, 3, 1⟩ true == Date.toDays ⟨2027, 4, 12⟩
#guard mustRelease 100 101 none && !mustRelease 100 100 none
#guard mustRelease 100 50 (some false) && !mustRelease 100 50 (some true)

-- Arts. 18, 26, 31, 32
#guard inForce == ⟨2021, 9, 9⟩
#guard applicableRegime ⟨2021, 9, 8⟩ == .reg428_2009
#guard applicableRegime ⟨2021, 9, 9⟩ == .reg2021_821
#guard delegationEnd 1 == ⟨2031, 9, 9⟩
#guard objectionMonths true == 4
#guard evaluationWindow.2 == ⟨2028, 9, 10⟩

-- Art. 27: records
/-- Art. 27(1): a complete export record, end-user known. -/
def record : ExportRecord :=
  { description := some "5A002.a encryption appliance", quantity := some 12,
    exporterAndConsignee := some "Acme BV, Delft; Beta KK, Osaka", endUse := some "bank network",
    endUseKnown := true }

#guard record.complete
#guard !({ record with endUse := none } : ExportRecord).complete
#guard ({ record with endUse := none, endUseKnown := false } : ExportRecord).complete
#guard exportRecordsUntil ⟨2027, 2, 3⟩ == ⟨2032, 12, 31⟩
#guard transferRecordsUntil ⟨2027, 2, 3⟩ == ⟨2030, 12, 31⟩

-- Non-vacuity: a case where every ground of Arts. 4 and 9 for a non-listed item applies.
#guard (grounds { latheAwareDecided with use := { missileInformed with aware := true, suspects := true }, art4NationalLaw := true, art9Measure := true }).length == 4

end EuLaw.Trade.DualUse.Tests
