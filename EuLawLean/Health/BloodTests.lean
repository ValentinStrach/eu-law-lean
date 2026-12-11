import EuLawLean.Health.Blood

/-!
# Tests: Blood Directive 2002/98/EC

Illustrative establishments, donors and dates.
-/

namespace EuLaw.Health.Blood.Tests

open EuLaw.Time EuLaw.Health.Blood

-- Arts. 32, 7, 85 and 87 of Reg 2024/1938: phases
#guard phase ⟨2004, 6, 1⟩ == .transposition
#guard phase ⟨2005, 2, 8⟩ == .art7Transition
#guard phase ⟨2005, 11, 8⟩ == .art7Transition
#guard phase ⟨2005, 11, 9⟩ == .directive
#guard phase ⟨2026, 12, 11⟩ == .directive
#guard phase ⟨2027, 8, 6⟩ == .directive
#guard phase ⟨2027, 8, 7⟩ == .soho
#guard phase ⟨2030, 1, 1⟩ == .soho
#guard nationalProvisionsMayContinue ⟨2005, 11, 8⟩
#guard !nationalProvisionsMayContinue ⟨2005, 11, 9⟩

-- Reg 2024/1938 Art. 81(1) as corrected: authorised in 2010, deemed a SoHO establishment
#guard deemedSohoEstablishment ⟨2010, 3, 15⟩
#guard deemedSohoEstablishment ⟨2027, 8, 6⟩
#guard !deemedSohoEstablishment ⟨2027, 8, 7⟩

-- Reg 2024/1938 Art. 84(1) as corrected: units stored in July 2027
#guard storedBloodExempt ⟨2027, 7, 20⟩ ⟨2027, 9, 1⟩ true
#guard !storedBloodExempt ⟨2027, 7, 20⟩ ⟨2029, 8, 8⟩ true
#guard !storedBloodExempt ⟨2027, 8, 7⟩ ⟨2027, 9, 1⟩ true
#guard !storedBloodExempt ⟨2027, 7, 20⟩ ⟨2027, 9, 1⟩ false

-- Art. 2: scope
def collectForPlasmaIndustry : Operation := ⟨.blood, .collection, .other, false⟩
def storeForManufacturing : Operation := ⟨.component, .storage, .other, false⟩
def storeForTransfusion : Operation := ⟨.component, .storage, .transfusion, false⟩
def autologousCollection : Operation := ⟨.blood, .collection, .transfusion, true⟩
def stemCellCollection : Operation := ⟨.stemCells, .collection, .transfusion, false⟩

#guard rules collectForPlasmaIndustry == .general
#guard rules storeForManufacturing == .outOfScope
#guard rules storeForTransfusion == .general
#guard rules autologousCollection == .autologous
#guard rules stemCellCollection == .outOfScope

-- C-512/12: industrially prepared plasma for transfusion
#guard industrialPlasmaAct .testing true == .dir2002_98
#guard industrialPlasmaAct .processing true == .dir2001_83
#guard industrialPlasmaAct .distribution true == .dir2001_83
#guard industrialPlasmaAct .storage false == .dir2002_98

-- Art. 6: hospital blood banks
#guard !Provision.appliesTo .hospitalBloodBank .art5
#guard Provision.appliesTo .hospitalBloodBank .art22
#guard Provision.appliesTo .hospitalBloodBank .art24
#guard !Provision.appliesTo .hospitalBloodBank .art21
#guard Provision.appliesTo .bloodEstablishment .art21

-- Art. 5 and Annex I: a regional blood centre
def fullInfo : AnnexI := ⟨true, true, true, true, true, true, true, true, true⟩
def noQualityManual : AnnexI := { fullInfo with qualityManual := false }
def regionalCentre : Option Authorisation :=
  grant fullInfo true [.collection, .testing, .processing, .storage, .distribution]
def collectionOnly : Option Authorisation := grant fullInfo true [.collection]

#guard fullInfo.complete
#guard !noQualityManual.complete
#guard grant noQualityManual true [.collection] == none
#guard grant fullInfo false [.collection] == none
#guard mayUndertake regionalCentre .processing
#guard mayUndertake collectionOnly .collection
#guard !mayUndertake collectionOnly .testing
#guard !mayUndertake (regionalCentre.map Authorisation.suspend) .collection
#guard !changeAllowed true false
#guard changeAllowed true true
#guard changeAllowed false false
#guard maySuspend true
#guard !maySuspend false

-- Art. 8(2): inspections on 15 March 2022, 14 March 2024, 15 March 2026
#guard intervalOk ⟨2022, 3, 15⟩ ⟨2024, 3, 15⟩
#guard !intervalOk ⟨2022, 3, 15⟩ ⟨2024, 3, 16⟩
#guard scheduleOk [⟨2022, 3, 15⟩, ⟨2024, 3, 14⟩, ⟨2026, 3, 14⟩]
#guard !scheduleOk [⟨2022, 3, 15⟩, ⟨2024, 3, 14⟩, ⟨2026, 3, 15⟩]
#guard scheduleOk []
#guard overdue ⟨2024, 3, 14⟩ ⟨2026, 12, 11⟩
#guard !overdue ⟨2025, 1, 10⟩ ⟨2026, 12, 11⟩
-- 29 February: two years later the period ends on 28 February
#guard intervalOk ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩
#guard !intervalOk ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩
#guard art8_4Triggered false true

-- Art. 9(2) and C-96/20: responsible persons
def biologist : Candidate := ⟨.biological, true, 30, false⟩
def doctor : Candidate := ⟨.medical, true, 36, true⟩
def junior : Candidate := ⟨.medical, true, 18, true⟩
def engineer : Candidate := ⟨.other, true, 60, false⟩
def nonUniversity : Candidate := ⟨.biological, false, 60, false⟩

#guard qualifies .minimum biologist
#guard !qualifies .medicineAndSurgeryOnly biologist
#guard qualifies .medicineAndSurgeryOnly doctor
#guard !qualifies .minimum junior
#guard !qualifies .minimum engineer
#guard !qualifies .minimum nonUniversity
#guard qualifies .minimum { junior with experienceMonths := 24 }

-- Arts. 13(1) and 14(3): data recorded on 10 June 2010
#guard !mayDestroy .record ⟨2010, 6, 10⟩ ⟨2025, 6, 10⟩
#guard mayDestroy .record ⟨2010, 6, 10⟩ ⟨2025, 6, 11⟩
#guard !mayDestroy .traceability ⟨2010, 6, 10⟩ ⟨2025, 6, 11⟩
#guard !mayDestroy .traceability ⟨2010, 6, 10⟩ ⟨2040, 6, 10⟩
#guard mayDestroy .traceability ⟨2010, 6, 10⟩ ⟨2040, 6, 11⟩
#guard keepUntil .record ⟨2010, 6, 10⟩ == (⟨2025, 6, 10⟩ : Date).toDays
#guard keepUntil .traceability ⟨2012, 2, 29⟩ == (⟨2042, 2, 28⟩ : Date).toDays

-- Art. 15(1): occurrences
def mislabelledUnit : Occurrence := .event true .lifeThreatening
def paperworkSlip : Occurrence := .event true .minor
def unrelatedEvent : Occurrence := .event false .death
def septicReaction : Occurrence := .reaction true true .hospitalisation
def donorFaint : Occurrence := .reaction false true .hospitalisation
def unattributable : Occurrence := .reaction true false .death

#guard mustNotify mislabelledUnit
#guard !mustNotify paperworkSlip
#guard !mustNotify unrelatedEvent
#guard mustNotify septicReaction
#guard !mustNotify donorFaint
#guard !mustNotify unattributable
#guard art8_4Triggered donorFaint.serious false

-- Arts. 18 and 19: donors
def screened : DonorAssessment := ⟨true, true, true, true⟩
def noInterview : DonorAssessment := { screened with examinedWithInterview := false }
def undocumented : DonorAssessment := { screened with documented := false }

#guard eligible screened
#guard assessmentCompliant screened
#guard !eligible noInterview
#guard eligible undocumented
#guard !assessmentCompliant undocumented

-- Art. 21 and Annex IV: tests
def wholeBloodUnit : Donation := ⟨.wholeBlood, false, false, false⟩
def fractionationPlasma : Donation := ⟨.apheresis, false, true, false⟩
def autologousUnit : Donation := ⟨.wholeBlood, true, false, false⟩
def importedUnit : Donation := ⟨.wholeBlood, false, false, true⟩
def infectionPanel : List Test := [.hbsAg, .antiHcv, .antiHiv]
def fullPanel : List Test := [.abo, .rhD, .hbsAg, .antiHcv, .antiHiv]

#guard (requiredTests wholeBloodUnit).length == 5
#guard (requiredTests fractionationPlasma).length == 3
#guard testedCompliant fractionationPlasma infectionPanel
#guard !testedCompliant wholeBloodUnit infectionPanel
#guard testedCompliant wholeBloodUnit fullPanel
#guard !testedCompliant autologousUnit infectionPanel
#guard !testedCompliant importedUnit [.abo, .rhD, .hbsAg, .antiHiv]
#guard testedCompliant importedUnit fullPanel

-- Annex III: labels
def fullLabel : Label := ⟨true, true, true, true, true, true, true, true, true⟩
def noGroupLabel : Label := { fullLabel with abo := false, rhD := false }
def noAdditiveEntry : Label := { fullLabel with anticoagulant := false }

#guard labelCompliant fullLabel false true
#guard !labelCompliant noGroupLabel false true
#guard labelCompliant noGroupLabel true true
#guard !labelCompliant noAdditiveEntry false true
#guard labelCompliant noAdditiveEntry false false

-- Arts. 20(2) and 26(1): reports
#guard art20ReportDue 0 == ⟨2005, 2, 8⟩
#guard art20ReportDue 1 == ⟨2008, 2, 8⟩
#guard art20ReportDue 7 == ⟨2026, 2, 8⟩
#guard art26ReportDue 0 == ⟨2003, 12, 31⟩
#guard art26ReportDue 8 == ⟨2027, 12, 31⟩

-- C-421/09: import conditions
#guard precludedByC421_09 .noPaymentNorCostReimbursement
#guard !precludedByC421_09 .noPayment

end EuLaw.Health.Blood.Tests
