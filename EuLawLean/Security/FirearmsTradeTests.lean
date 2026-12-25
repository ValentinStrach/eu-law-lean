import EuLawLean.Security.FirearmsTrade

/-!
# Tests for Regulation (EU) 2025/41 (import, export and transit of firearms)

Worked cases: the staged application on 24 December 2026, listed goods and scope, import and
export applications decided after 12 February 2029, travellers, re-imports, national import
restrictions, customs holds and the transitional validity of old authorisations.
-/

namespace EuLaw.Security.FirearmsTradeTests

open EuLaw.Time EuLaw.Security.FirearmsTrade
open EuLaw.Security.FirearmsDirective (Firearm Item)

/-! ## Staged application (Art. 46) -/

-- Art. 46: entry into force 11 February 2025, general application 12 February 2029.
#guard inForce = ⟨2025, 2, 11⟩
#guard generalApplication = ⟨2029, 2, 12⟩
-- Art. 46: on 24 December 2026 the export procedure of Art. 19 does not apply ...
#guard (Provision.mk 19 none).applicable modelDate = false
-- ... but national import restrictions (Art. 14) and Art. 9(1) do.
#guard (Provision.mk 14 none).applicable modelDate = true
#guard (Provision.mk 9 (some 1)).applicable modelDate = true
-- Art. 46: Art. 2(1) (definitions) is not early, Art. 2(2) (implementing acts) is.
#guard (Provision.mk 2 (some 1)).applicable modelDate = false
#guard (Provision.mk 2 (some 2)).applicable modelDate = true
-- Art. 46: on 12 February 2029 the whole Regulation applies; the day before, Art. 10 does not.
#guard (Provision.mk 10 none).applicable ⟨2029, 2, 12⟩ = true
#guard (Provision.mk 10 none).applicable ⟨2029, 2, 11⟩ = false
-- Art. 34(6), (7): the licensing system is due in 2027, its interconnection in 2031.
#guard licensingSystemDue = ⟨2027, 2, 12⟩
#guard decide (modelDate < licensingSystemDue)
-- Art. 44(1): transitional reports on 31 July 2025 to 2028.
#guard transitionalReportYears = [2025, 2026, 2027, 2028]
-- Art. 44(4): existing national restrictions notified on 1 June 2028 are in time; on
-- 1 September 2028 they are late.
#guard existingRestrictionNotifiedInTime ⟨2028, 6, 1⟩ = true
#guard existingRestrictionNotifiedInTime ⟨2028, 9, 1⟩ = false

/-! ## Listed goods and scope (Arts. 2, 3, Annex I) -/

def boltRifle : Firearm :=
  { action := .repeating, ignition := .centreFire, barrelMm := 600, overallMm := 1150,
    loadingDevice := 5, placedOnMarket := ⟨2012, 6, 1⟩ }
def pistol : Firearm :=
  { action := .semiAutomatic, ignition := .centreFire, barrelMm := 114, overallMm := 186,
    loadingDevice := 17, detachableDevice := true, placedOnMarket := ⟨2019, 3, 1⟩ }
def pistolDeactivated : Firearm := { pistol with deactivated := true }
def oldShotgun : Firearm :=
  { action := .singleShot, ignition := .centreFire, barrelMm := 700, overallMm := 1200,
    smoothBore := true, placedOnMarket := ⟨2005, 1, 1⟩ }

def rifleGood : Good := .partI (.firearm boltRifle)
def pistolGood : Good := .partI (.firearm pistol)
def deactivatedGood : Good := .partI (.firearm pistolDeactivated)

-- Annex I, Part I: a bolt-action rifle is category C, a 17-round pistol category B.
#guard rifleGood.category = some .C
#guard pistolGood.category = some .B
-- Point C6: a deactivated pistol is listed in category C, so now within scope.
#guard deactivatedGood.category = some .C
#guard inScope deactivatedGood {} = true
-- Regulation 258/2012, Art. 3(1)(e): deactivated firearms were outside its scope.
#guard (({ deactivated := true } : Firearms.Transaction).inScope) = false
-- Annex I: a single-shot smooth-bore shotgun placed on the market in 2005 is not listed ...
#guard (Good.partI (.firearm oldShotgun)).listed = false
-- ... a sound moderator and a non-convertible blank pistol are listed, a convertible one is not
-- (it is entered as a firearm).
#guard Good.soundModerator.listed = true
#guard (Good.alarmSignal true).listed = true
#guard (Good.alarmSignal false).listed = false
-- Art. 3(d): pistols for a Member State police force are outside scope.
#guard inScope pistolGood { forMemberStateForces := true } = false
-- Art. 3(e): an 1873 revolver, antique under national law, is outside scope; a 1905 one is not.
#guard inScope pistolGood { antiqueUnderNationalLaw := true, manufactureYear := some 1873 }
  = false
#guard inScope pistolGood { antiqueUnderNationalLaw := true, manufactureYear := some 1905 }
  = true
-- Art. 3(c): category B Common Military List goods exported to a foreign police force.
#guard inScope pistolGood
  { commonMilitaryList := true, exportOrReexport := true, forPublicForces := true } = false

-- Art. 2(1)(35): an authorised but unmarked shipment is illicit trafficking.
#guard ({ authorised := true, markedArt6_1 := false } : Movement).illicit = true
#guard ({ authorised := true, markedArt6_1 := true } : Movement).illicit = false

-- Art. 4: only a legacy single authorisation allows the simplified declaration.
#guard formalityAllowed true .simplifiedDeclaration = true
#guard formalityAllowed false .simplifiedDeclaration = false
#guard formalityAllowed true .selfAssessment = false

/-! ## Import (Arts. 6 to 13) -/

-- Art. 6(2): a dealer may release a UN-marked rifle before applying the import marking; a
-- private importer may not.
def unMarked : Marking := { firearm := true, unProtocol81a := true, importMarking := false }
#guard unMarked.mayRelease true = true
#guard unMarked.mayRelease false = false
-- Art. 6(3): a historical piece needs no marking.
def historicPiece : Marking :=
  { firearm := true, unProtocol81a := false, importMarking := false, historical := true }
#guard historicPiece.mayRelease false = true

-- Art. 9(2): a single import authorisation lasts at most 1 year, a multiple one 3 years.
#guard ImportKind.single.maxMonths = some 12
#guard ImportKind.multiple.maxMonths = some 36
-- Art. 9(2)(c): Union general authorisation for category C by an AEO.
#guard unionGeneralAvailable (some .C) true = true
#guard unionGeneralAvailable (some .C) false = false

-- Art. 9(4): a sport shooter cannot import a semi-finished receiver; a dealer can.
#guard importEntitled (.semiFinishedFirearm (some .B)) true false = false
#guard importEntitled (.semiFinishedFirearm (some .B)) false true = true

-- Arts. 10 and 44(3): an import application made on 24 December 2026 follows prior rules.
def rifleImport : ImportApplication := { applied := ⟨2029, 3, 2⟩, good := rifleGood }
#guard assessImport { rifleImport with applied := modelDate } = .priorRules
#guard assessImport rifleImport = .grantable false
-- Art. 10(2)(a): conviction for armed robbery (EAW list) compels refusal.
#guard assessImport { rifleImport with
  persons := { applicant := [{ eawListed := true, maxPenaltyMonths := 120 }] } } = .mustRefuse
-- Art. 10(2)(b)(ii): a manager's conviction (5 years maximum) counts for a company.
def companyPersons : Persons :=
  { legalPerson := true, managers := [{ eawListed := false, maxPenaltyMonths := 60 }] }
#guard assessImport { rifleImport with persons := companyPersons } = .mustRefuse
-- A two-year maximum penalty outside the EAW list does not.
#guard assessImport { rifleImport with
  persons := { applicant := [{ eawListed := false, maxPenaltyMonths := 24 }] } }
  = .grantable false
-- Art. 13(2): an objection of a Member State on the route.
#guard assessImport { rifleImport with objection := true } = .notGrantable
-- Art. 8(1): a blank pistol not meeting the specifications.
#guard assessImport { rifleImport with good := .alarmSignal true, alarmOk := false }
  = .notGrantable

-- Art. 10(1): 90 working days, 110 for category A or duly justified reasons.
#guard importExtensionAvailable false (some .A) = true
#guard importExtensionAvailable false (some .C) = false
-- Art. 10(1): from Monday 5 March 2029, no holidays: 90 working days end on Monday 9 July 2029.
#guard decisionDeadline [] ⟨2029, 3, 5⟩ false = (⟨2029, 7, 9⟩ : Date).toDays
-- Art. 10(8): a 3-year authorisation granted 1 April 2029 is monitored on 1 April 2031.
#guard monitoringDue ⟨2029, 4, 1⟩ 36 = some ⟨2031, 4, 1⟩
#guard monitoringDue ⟨2029, 4, 1⟩ 12 = none

-- Art. 11(2)(b): a Norwegian hunter with 600 rounds; a Swiss sport shooter with 1 500 rounds.
#guard ({ purpose := .personalEffects .hunter, rounds := 600 } : TemporaryEntry).eligible
  = true
#guard ({ purpose := .personalEffects .sportShooter, rounds := 1500 } : TemporaryEntry).eligible
  = false
-- Art. 11(2)(b)(ii): no figure is set for re-enactors.
#guard ({ purpose := .personalEffects .reenactor, rounds := 2000 } : TemporaryEntry).eligible
  = true
-- Art. 11(1): an importer established in the Union cannot use Art. 11.
#guard ({ purpose := .transit, importerEstablished := true } : TemporaryEntry).eligible = false
-- Art. 11(2): exhibitions in Germany then Italy: Germany is competent; transit: State of entry.
#guard competentState .evaluationExhibitionRepair ["DE", "IT"] "AT" = some "DE"
#guard competentState .transit ["DE", "IT"] "AT" = some "AT"
-- Art. 11(5): national general import authorisation for category C hunting rifles only.
#guard nationalGeneralImportAvailable (some .C) (.personalEffects .hunter) true = true
#guard nationalGeneralImportAvailable (some .B) (.personalEffects .hunter) true = false

-- Art. 12: back from a competition in Serbia: exported Mon 3 Sept 2029, re-entry Mon 1 Oct,
-- notice Mon 17 Sept (10 working days before) is in time; notice on Tue 18 Sept is not.
def trip : Reimport :=
  { permitted := true, sameGoods := true, samePerson := true, exported := ⟨2029, 9, 3⟩,
    reentry := ⟨2029, 10, 1⟩, notice := ⟨2029, 9, 17⟩ }
#guard trip.allowed [] = true
#guard ({ trip with notice := ⟨2029, 9, 18⟩ } : Reimport).allowed [] = false
-- Art. 12(1)(a)(iii): re-entry on day 91 after export is too late.
def lateTrip : Reimport := { trip with reentry := ⟨2029, 12, 3⟩, notice := ⟨2029, 11, 1⟩ }
#guard lateTrip.allowed [] = false
-- Art. 12(2): someone else re-importing the goods.
#guard ({ trip with samePerson := false } : Reimport).allowed [] = false

-- Art. 13(2): informed Mon 5 March 2029, objection Mon 19 March (10th working day) binds;
-- Tue 20 March does not.
#guard objectionBinds [] objectionWorkingDays ⟨2029, 3, 5⟩ (some ⟨2029, 3, 19⟩) = true
#guard objectionBinds [] objectionWorkingDays ⟨2029, 3, 5⟩ (some ⟨2029, 3, 20⟩) = false
-- Art. 13(4): 5 working days for the Member State of re-entry.
#guard objectionBinds [] reentryObjectionWorkingDays ⟨2029, 3, 5⟩ (some ⟨2029, 3, 13⟩)
  = false

/-! ## National import restrictions (Arts. 14 to 18), applicable now -/

-- Art. 16(3): notified 1 January 2027, adoption possible from 1 July 2027.
#guard notifiedInTime ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = true
#guard notifiedInTime ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ = false
-- Art. 17(2): additional information on 1 March restarts the 120 working days.
#guard decide (commissionDeadline [] ⟨2027, 1, 4⟩ none <
  commissionDeadline [] ⟨2027, 1, 4⟩ (some ⟨2027, 3, 1⟩))
-- Art. 17(1)(b): inconsistent with the common commercial policy: no authorisation.
#guard ({ inconsistentWithCCP := true } : RestrictionAssessment).authorise = false
#guard ({ conflictsWithUnionLaw := true } : RestrictionAssessment).authorise = false

/-! ## Export (Arts. 19 to 26) -/

def rifleExport : ExportApplication := { applied := ⟨2029, 5, 7⟩, good := rifleGood }
#guard assessExport rifleExport = .grantable false
#guard assessExport { rifleExport with applied := modelDate } = .priorRules
-- Art. 24(3): an arms embargo on the destination.
#guard assessExport { rifleExport with embargo := true } = .mustRefuse
-- Art. 20(6): no user statement for a firearm.
#guard assessExport { rifleExport with userStatement := false } = .notGrantable
-- ... but a sound moderator needs none.
#guard assessExport { rifleExport with good := .soundModerator, userStatement := false }
  = .grantable false
-- Art. 20(5): deactivated pistol without its certificate.
def deactivatedExport : ExportApplication :=
  { rifleExport with good := deactivatedGood, deactivationCertificate := false }
#guard assessExport deactivatedExport = .notGrantable
-- Art. 19(5): an exporter not permitted under the Directive.
#guard assessExport { rifleExport with permitted := false } = .notAccepted
-- Art. 24(4): another Member State refused: grant possible, with notification.
#guard assessExport { rifleExport with refusedElsewhere := true } = .grantable true
-- Art. 21(3): unmarked goods.
#guard assessExport { rifleExport with marked := false } = .notGrantable

-- Art. 20(2), (4): transit country asked Mon 7 May 2029; silent after 20 working days
-- (Mon 4 June), cleared on 5 June.
#guard transitCleared [] ⟨2029, 5, 7⟩ ⟨2029, 6, 5⟩ false false = true
#guard transitCleared [] ⟨2029, 5, 7⟩ ⟨2029, 6, 4⟩ false false = false
#guard transitWaived true false = true

-- Art. 20(7): single export within an import licence of 6 months; multiple at most 36 months;
-- 18 months without stated import validity only in exceptional circumstances.
#guard exportValidityAllowed .single (some 6) false 6 = true
#guard exportValidityAllowed .single (some 6) false 7 = false
#guard exportValidityAllowed .multiple (some 48) false 40 = false
#guard exportValidityAllowed .multiple (some 48) false 36 = true
#guard exportValidityAllowed .single none false 18 = false
#guard exportValidityAllowed .single none true 18 = true

-- Art. 22(1)(a): hunting trip to Namibia, submission Mon 2 July 2029, departure Mon 16 July.
def namibia : TravelExport :=
  { traveller := .hunter, rounds := 200, submitted := ⟨2029, 7, 2⟩, exit := ⟨2029, 7, 16⟩ }
#guard namibia.exempt [] = true
-- Submitted only on Wed 4 July: too late.
#guard ({ namibia with submitted := ⟨2029, 7, 4⟩ } : TravelExport).exempt [] = false
-- 900 rounds exceed the hunter's 800.
#guard ({ namibia with rounds := 900 } : TravelExport).exempt [] = false
-- Art. 22(1)(b): re-export 89 days after entry is exempt, 95 days is not.
#guard reexportExempt true true ⟨2029, 5, 1⟩ ⟨2029, 7, 29⟩ = true
#guard reexportExempt true true ⟨2029, 5, 1⟩ ⟨2029, 8, 4⟩ = false
-- Art. 22(3): suspension from Mon 2 July 2029: 10 working days end Mon 16 July.
#guard suspensionEnd [] ⟨2029, 7, 2⟩ false = (⟨2029, 7, 16⟩ : Date).toDays

-- Art. 23(3), (5): 20 or 40 working days; validity 1 year by default.
#guard simplifiedWorkingDays false = 20
#guard simplifiedMaxMonths none = 12
#guard simplifiedMaxMonths (some 9) = 9

-- Art. 26(1): exit on 10 September 2029, proof of receipt due by 25 October 2029.
#guard proofOfReceiptDue ⟨2029, 9, 10⟩ = ⟨2029, 10, 25⟩

/-! ## Customs holds, records, reports, transition -/

-- Art. 29(5): informed Mon 3 Sept 2029, no reply by Mon 17 Sept: released on 18 Sept.
#guard holdState [] ⟨2029, 9, 3⟩ ⟨2029, 9, 18⟩ false true none = .release
#guard holdState [] ⟨2029, 9, 3⟩ ⟨2029, 9, 17⟩ false true none = .held
-- Art. 30: a non-compliant shipment stays held.
#guard holdState [] ⟨2029, 9, 3⟩ ⟨2029, 12, 1⟩ false false none = .held
#guard holdState [] ⟨2029, 9, 3⟩ ⟨2029, 9, 5⟩ false false (some false) = .furtherAction
-- Art. 31: 20 years of records, not for traveller exemptions.
#guard recordsComply false 15 = false
#guard recordsComply true 0 = true
-- Art. 42(6): delegated act notified 15 March 2027: objection period to 15 May, or 15 July.
#guard delegatedObjectionEnd ⟨2027, 3, 15⟩ false = ⟨2027, 5, 15⟩
#guard delegatedObjectionEnd ⟨2027, 3, 15⟩ true = ⟨2027, 7, 15⟩
-- Art. 44(2): an export licence granted in 2028 until 30 June 2030 lapses 12 February 2030;
-- one until 31 December 2029 keeps its date.
#guard oldAuthorisationExpiry ⟨2030, 6, 30⟩ = ⟨2030, 2, 12⟩
#guard oldAuthorisationExpiry ⟨2029, 12, 31⟩ = ⟨2029, 12, 31⟩

end EuLaw.Security.FirearmsTradeTests
