import EuLawLean.Customs.WeaponsDutySuspension

/-!
# Regulation (EC) No 150/2003: tests

Realistic imports of military equipment: suspension (Art. 2), certificate (Art. 3), diversion
(Art. 4), copies and records (Art. 5), reports (Arts. 3(2) and 7) and dates (Art. 8).
-/

namespace EuLaw.Customs.WeaponsDutySuspension.Tests

open EuLaw.Time EuLaw.Customs EuLaw.Customs.WeaponsDutySuspension

-- Art. 8 and Art. 7(1)
#guard entryIntoForceDate == ⟨2003, 1, 31⟩
#guard implementationReportDeadline == ⟨2003, 7, 31⟩
#guard applies ⟨2003, 1, 1⟩
#guard !applies ⟨2002, 12, 31⟩

-- Annexes: tanks (8710), military aircraft (8802), warships (8906), arms (9302) in Annex I;
-- military weapons (heading 9301) in Annex II; parts of arms (heading 9305) in neither
#guard listedIn (Nomenclature.cn 8710 0 0) .I
#guard listedIn (Nomenclature.cn 8802 11 0) .I
#guard listedIn (Nomenclature.cn 8906 10 0) .I
#guard listedIn (Nomenclature.cn 9302 0 0) .I
#guard listedIn (Nomenclature.cn 9301 90 0) .II
#guard !listedIn (Nomenclature.cn 9301 90 0) .I
#guard !listedIn (Nomenclature.cn 9305 91 0) .I
#guard !listedIn (Nomenclature.cn 9305 91 0) .II
-- passenger cars (8703) are in Annex I, so only the military-use condition keeps civil cars out
#guard listedIn (Nomenclature.cn 8703 23 19) .I

-- Arts. 2(1) and 3(1): a German army import of a tank in March 2025 with a German certificate
def tank : Import := witness
#guard tank.suspended
#guard tank.certificateReplacesDeclaration

-- Art. 2(1) and recital 3: the same goods for a non-military purpose
def tankCivil : Import := { tank with purpose := .nonMilitary }
#guard !tankCivil.suspended

-- Art. 2(1): peace keeping and protection of nationals are covered
def tankPeace : Import := { tank with purpose := .peaceOperation }
def tankEvacuation : Import := { tank with purpose := .otherMilitary }
#guard tankPeace.suspended
#guard tankEvacuation.suspended

-- Art. 8 and C-294/05: released on 15 December 2002
def tank2002 : Import := { tank with release := ⟨2002, 12, 15⟩ }
#guard !tank2002.suspended

-- Art. 1: imported by the police, or by a contractor on behalf of the army
def tankPolice : Import := { tank with importer := .other, user := .other }
def tankContractor : Import := { tank with importer := .onBehalfOfMilitary }
#guard !tankPolice.suspended
#guard tankContractor.suspended

-- Art. 1: goods already in free circulation (not from a third country)
def tankInternal : Import := { tank with fromThirdCountry := false }
#guard !tankInternal.suspended

-- Art. 3(1): no certificate, a certificate in the wrong form, a certificate from France for
-- goods destined to the German forces
def tankNoCert : Import := { tank with certificate := none }
def tankBadForm : Import := { tank with certificate := some { issuingState := "DE", annexIIIForm := false } }
def tankFrenchCert : Import := { tank with certificate := some { issuingState := "FR" } }
#guard !tankNoCert.suspended
#guard !tankBadForm.suspended
#guard !tankFrenchCert.suspended

-- Annex I title: listed heading, but not military equipment
def tankOutsideLine : Import := { tank with militaryEquipment := false }
#guard !tankOutsideLine.suspended

-- Art. 2(1): customs duty on a consignment worth EUR 1 000 000 at 2,7 %: 27 000 euros, or 0
def rate : Duty.Rates := { conventional := Duty.adv 270 }
def value : Duty.Quantity := { value := 100000000 }
#guard tankCivil.dutyDue rate .ergaOmnes value == 2700000
#guard tank.dutyDue rate .ergaOmnes value == 0

-- Art. 3(4): Annex II military weapons of heading 9301 for the Dutch army: procedure, not suspension
def weapons9301 : Import :=
  { code := Nomenclature.cn 9301 90 0, basis := .annexII, purpose := .territorialDefence,
    release := ⟨2026, 5, 4⟩, importingState := "NL", destinationState := "NL",
    certificate := some { issuingState := "NL" } }
#guard !weapons9301.suspended
#guard weapons9301.annexIIProcedure
#guard weapons9301.certificateReplacesDeclaration
#guard !underSupervision weapons9301 ⟨2026, 6, 1⟩

-- Art. 2(2)(a): parts of military weapons (heading 9305) for those Annex II weapons
def weaponParts : Import :=
  { weapons9301 with
    code := Nomenclature.cn 9305 91 0, basis := Basis.parts Annex.II,
    targetCode := Nomenclature.cn 9301 90 0 }
#guard weaponParts.suspended
-- claimed as Annex I goods, the parts are not listed
def weaponPartsAsAnnexI : Import := { weaponParts with basis := .annexI }
#guard !weaponPartsAsAnnexI.suspended
-- parts for goods that are not listed (buses of heading 8702 are not in Annex I)
def busParts : Import := { weaponParts with basis := Basis.parts Annex.I, targetCode := Nomenclature.cn 8702 10 11 }
#guard !busParts.suspended

-- Art. 2(2)(b): a ground flying trainer (heading 8805) for Annex I aircraft (heading 8802)
def simulator : Import :=
  { code := Nomenclature.cn 8805 29 0, basis := Basis.trainingTesting Annex.I,
    targetCode := Nomenclature.cn 8802 11 0, purpose := .otherMilitary,
    release := ⟨2024, 2, 29⟩, importingState := "IT", destinationState := "IT",
    certificate := some { issuingState := "IT", presentedTo := .designatedAuthority } }
#guard simulator.suspended

-- Art. 2(3): supervision of three years (29 February 2024 ends on 28 February 2027)
#guard supervisionEnd ⟨2025, 3, 10⟩ == ⟨2028, 3, 10⟩
#guard supervisionEnd ⟨2024, 2, 29⟩ == ⟨2027, 2, 28⟩
#guard underSupervision simulator ⟨2027, 2, 27⟩
#guard !underSupervision simulator ⟨2027, 2, 28⟩

-- Art. 4: sale of the tank in 2026 must be notified; training and disaster relief need not
#guard mustNotify tank .other ⟨2026, 1, 1⟩
#guard !mustNotify tank .training ⟨2026, 1, 1⟩
#guard !mustNotify tank .disasterRelief ⟨2026, 1, 1⟩
#guard !mustNotify tank .declared ⟨2026, 1, 1⟩
-- after the end of supervision (10 March 2028) nothing is notified
#guard !mustNotify tank .other ⟨2028, 3, 10⟩
-- the simulator used for training is its declared use; flood relief use is notifiable
#guard !mustNotify simulator .training ⟨2025, 1, 1⟩
#guard mustNotify simulator .disasterRelief ⟨2025, 1, 1⟩

-- Art. 5(3): records kept until three years after supervision ends
#guard retentionEnd ⟨2025, 3, 10⟩ == ⟨2031, 3, 10⟩

-- Art. 5(2): French certificate for goods released in Belgium
def belgianRelease : Import := { tank with importingState := "BE", destinationState := "FR", certificate := some { issuingState := "FR" } }
def belgianConfidential : Import := { belgianRelease with certificate := some { issuingState := "FR", presentedTo := .designatedAuthority } }
#guard belgianRelease.suspended
#guard forwarding belgianRelease == .customsToCustoms
#guard forwarding belgianConfidential == .directToIssuer
#guard forwarding tank == .none

-- Art. 3(2): half-yearly summary reports
#guard reportOwed simulator
#guard !reportOwed tank
#guard reportDeadline ⟨2025, 3, 10⟩ == ⟨2025, 7, 31⟩
#guard reportDeadline ⟨2025, 9, 1⟩ == ⟨2026, 1, 31⟩
#guard coveredByReport ⟨2026, 1, 31⟩ ⟨2025, 12, 31⟩
#guard !coveredByReport ⟨2026, 1, 31⟩ ⟨2026, 1, 5⟩
#guard reportTimely ⟨2026, 1, 31⟩ ⟨2026, 1, 30⟩
#guard !reportTimely ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩

-- Art. 7(2): yearly statistics for 2025, due by 31 March 2026
def lines : List ReportLine :=
  [⟨101, ⟨2025, 2, 1⟩, ⟨2025, 3, 10⟩, 450000000, 62000⟩,
   ⟨102, ⟨2025, 8, 1⟩, ⟨2025, 9, 1⟩, 12000000, 800⟩]
#guard (YearlyStatistics.ofLines lines).certificates == 2
#guard (YearlyStatistics.ofLines lines).valueCents == 462000000
#guard (YearlyStatistics.ofLines lines).grossKg == 62800
#guard statisticsDeadline 2025 == ⟨2026, 3, 31⟩
#guard statisticsTimely 2025 ⟨2026, 3, 31⟩
#guard !statisticsTimely 2025 ⟨2026, 4, 1⟩

-- Art. 5(1): a complete communication, and one without the stamp specimen
#guard ({ issuingAuthorities := true, stampSpecimen := true, releasingAuthority := true } : Communication).complete
#guard !({ issuingAuthorities := true, stampSpecimen := false, releasingAuthority := true } : Communication).complete

end EuLaw.Customs.WeaponsDutySuspension.Tests
