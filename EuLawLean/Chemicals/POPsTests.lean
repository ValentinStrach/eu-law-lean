import EuLawLean.Chemicals.POPs

/-!
# POPs Regulation (EU) 2019/1021: tests with illustrative cases

The substances and limit values are those of the Regulation; the products, companies, masses
and dates are invented for illustration. Concentrations are in micrograms per kg.
-/

namespace EuLaw.Chemicals.POPs.Tests

open EuLaw.Time
open EuLaw.Chemicals.POPs

/-! ## Entry into force and repeal (Arts. 21 and 22) -/

#guard inForce == ⟨2019, 7, 15⟩
#guard regime ⟨2019, 7, 14⟩ == .reg850_2004
#guard regime ⟨2026, 12, 11⟩ == .reg2019_1021
#guard competentAuthorityDue [] == (⟨2019, 10, 15⟩ : Date).toDays

/-! ## Art. 3 and Art. 4(1)(b): trace contaminants -/

-- An outdoor jacket with 0,02 mg/kg PFOA and 0,8 mg/kg PFOA-related compounds: within points 1
-- and 2 of the PFOA entry.
def jacketLow : Product := { form := .article, presence := ⟨20, 800⟩ }
#guard traceExempt .pfoa jacketLow ⟨2026, 12, 11⟩
#guard !prohibited .pfoa .placing jacketLow ⟨2026, 12, 11⟩
-- Exactly 0,025 mg/kg: "equal to or below".
#guard !prohibited .pfoa .placing { jacketLow with presence := ⟨25, 0⟩ } ⟨2026, 12, 11⟩
-- 0,026 mg/kg: prohibited.
#guard prohibited .pfoa .placing { jacketLow with presence := ⟨26, 0⟩ } ⟨2026, 12, 11⟩
-- Related compounds at 1,2 mg/kg: prohibited although PFOA itself is low.
#guard prohibited .pfoa .placing { jacketLow with presence := ⟨10, 1200⟩ } ⟨2026, 12, 11⟩
-- Before the PFOA entry applied (4 July 2020) nothing was prohibited under this Regulation.
#guard !prohibited .pfoa .placing { jacketLow with presence := ⟨5000, 0⟩ } ⟨2020, 7, 3⟩
#guard prohibited .pfoa .placing { jacketLow with presence := ⟨5000, 0⟩ } ⟨2020, 7, 4⟩

-- A fluorochemical intermediate (transported isolated intermediate) with 15 mg/kg PFOA-related
-- compounds: point 3 allows up to 20 mg/kg in substances.
def intermediate : Product :=
  { form := .substance, situation := .transportedIntermediate, presence := ⟨20, 15000⟩ }
#guard !prohibited .pfoa .manufacture intermediate ⟨2026, 3, 1⟩
#guard prohibited .pfoa .manufacture { intermediate with presence := ⟨20, 21000⟩ } ⟨2026, 3, 1⟩
-- The same 15 mg/kg in a mixture: point 3 does not apply.
#guard prohibited .pfoa .placing { intermediate with form := .mixture } ⟨2026, 3, 1⟩

-- Installed Class B foam with 0,8 mg/kg PFOA and 8 mg/kg related compounds: point 4a until
-- 3 August 2028.
def installedFoam : Product :=
  { form := .mixture, situation := .installedClassBFoam, presence := ⟨800, 8000⟩ }
#guard !prohibited .pfoa .use installedFoam ⟨2028, 8, 3⟩
#guard prohibited .pfoa .use installedFoam ⟨2028, 8, 4⟩

-- PFOS: 0,025 mg/kg for PFOS and salts, 1 mg/kg for related compounds.
#guard !prohibited .pfos .placing { form := .mixture, presence := ⟨25, 1000⟩ } ⟨2026, 1, 1⟩
#guard prohibited .pfos .placing { form := .mixture, presence := ⟨25, 1001⟩ } ⟨2026, 1, 1⟩

-- PFHxS in a concentrated foam mixture: 0,08 mg/kg PFHxS (above 0,025) but 0,1 mg/kg sum met.
def concentrate : Product := { form := .mixture, situation := .concentratedFoam, presence := ⟨80, 20⟩ }
#guard !prohibited .pfhxs .use concentrate ⟨2026, 6, 1⟩
#guard prohibited .pfhxs .use { concentrate with presence := ⟨80, 30⟩ } ⟨2026, 6, 1⟩
#guard prohibited .pfhxs .use { concentrate with situation := .general } ⟨2026, 6, 1⟩

-- Methoxychlor and chlorpyrifos: 0,01 mg/kg.
#guard !prohibited .methoxychlor .placing { form := .substance, presence := ⟨10, 0⟩ } ⟨2025, 1, 1⟩
#guard prohibited .methoxychlor .placing { form := .substance, presence := ⟨11, 0⟩ } ⟨2025, 1, 1⟩
#guard !prohibited .chlorpyrifos .placing { form := .mixture, presence := ⟨500, 0⟩ } ⟨2026, 9, 29⟩
#guard prohibited .chlorpyrifos .placing { form := .mixture, presence := ⟨500, 0⟩ } ⟨2026, 9, 30⟩

-- DDT has no trace specification: any presence is prohibited.
#guard prohibited .ddt .placing { form := .mixture, presence := ⟨1, 0⟩ } ⟨2026, 1, 1⟩
-- Laboratory reference standard of DDT: Art. 4(1)(a).
#guard !prohibited .ddt .placing { form := .substance, presence := ⟨1000000000, 0⟩, labScale := true } ⟨2026, 1, 1⟩

/-! ## PBDEs (point 2) -/

-- A recycled plastic crate with 300 mg/kg of PBDEs (sum).
def crate : Product := { form := .article, situation := .recoveredMaterial, presence := ⟨300000, 0⟩ }
#guard !prohibited .decaBDE .placing crate ⟨2025, 12, 29⟩
#guard !prohibited .decaBDE .placing crate ⟨2027, 12, 29⟩
#guard prohibited .decaBDE .placing crate ⟨2027, 12, 30⟩
-- The same content as virgin material: 10 mg/kg applies.
#guard prohibited .decaBDE .placing { crate with situation := .general } ⟨2025, 12, 1⟩
-- A toy made of recovered material with 200 mg/kg: allowed until 16 May 2027.
def toy : Product := { form := .article, situation := .childProductRecovered, presence := ⟨200000, 0⟩ }
#guard !prohibited .decaBDE .placing toy ⟨2027, 5, 16⟩
#guard prohibited .decaBDE .placing toy ⟨2027, 5, 17⟩
-- Food contact material: no trace exemption at all.
#guard prohibited .decaBDE .placing { form := .article, situation := .foodContact, presence := ⟨1000, 0⟩ } ⟨2026, 1, 1⟩
-- PentaBDE as an impurity of a substance: 10 mg/kg (point 1).
#guard !prohibited .pentaBDE .manufacture { form := .substance, presence := ⟨10000, 0⟩ } ⟨2026, 1, 1⟩
-- EEE under RoHS: point 3 derogation.
#guard !prohibited .decaBDE .placing { form := .article, presence := ⟨5000000, 0⟩, purpose := .eeeRoHS } ⟨2026, 1, 1⟩

/-! ## UV-328 and Dechlorane Plus -/

-- A car bumper with 50 mg/kg UV-328 as a trace: below 100 mg/kg until 3 August 2027.
def bumper : Product := { form := .article, presence := ⟨50000, 0⟩ }
#guard !prohibited .uv328 .placing bumper ⟨2027, 8, 3⟩
#guard prohibited .uv328 .placing bumper ⟨2027, 8, 4⟩
-- Intentionally added (2 %) in a land-based motor vehicle: point 2(a) until 4 August 2030.
def carPart : Product := { form := .article, presence := ⟨20000000, 0⟩, purpose := .uv328Listed }
#guard !prohibited .uv328 .placing carPart ⟨2030, 8, 4⟩
#guard prohibited .uv328 .placing carPart ⟨2030, 8, 5⟩
-- Point 2 does not allow manufacturing UV-328.
#guard prohibited .uv328 .manufacture { carPart with form := .substance } ⟨2028, 1, 1⟩
-- Spare part for a tractor, service life ending 2050: capped at 31 December 2043.
def tractorPart : Product :=
  { form := .article, presence := ⟨20000000, 0⟩, purpose := .sparePartsCapped ⟨2050, 1, 1⟩ }
#guard !prohibited .uv328 .placing tractorPart ⟨2043, 12, 31⟩
#guard prohibited .uv328 .placing tractorPart ⟨2044, 1, 1⟩
-- Medical LCD spare part (point 2(h)): no 2043 cap.
#guard !prohibited .uv328 .placing { tractorPart with purpose := .medicalSpareParts ⟨2050, 1, 1⟩ } ⟨2045, 1, 1⟩
-- Dechlorane Plus at 800 mg/kg: allowed until 15 April 2028, not after.
def cable : Product := { form := .article, presence := ⟨800000, 0⟩ }
#guard !prohibited .dechloranePlus .placing cable ⟨2028, 4, 15⟩
#guard prohibited .dechloranePlus .placing cable ⟨2028, 4, 16⟩
-- Medical imaging use (point 2(b)) until 26 February 2030.
#guard !prohibited .dechloranePlus .use { cable with purpose := .dechloraneListed } ⟨2030, 2, 26⟩
#guard prohibited .dechloranePlus .use { cable with purpose := .dechloraneListed } ⟨2030, 2, 27⟩

/-! ## Other derogations -/

-- SCCPs: 0,1 % in an article is below 0,15 %; 0,15 % is not "lower than".
#guard !prohibited .sccp .placing { form := .article, presence := ⟨1000000, 0⟩ } ⟨2026, 1, 1⟩
#guard prohibited .sccp .placing { form := .article, presence := ⟨1500000, 0⟩ } ⟨2026, 1, 1⟩
#guard !prohibited .sccp .placing { form := .mixture, presence := ⟨9999999, 0⟩ } ⟨2026, 1, 1⟩
-- PFOA in invasive medical devices until 4 July 2025 (point 5(d)).
def catheter : Product := { form := .article, presence := ⟨5000, 0⟩, purpose := .pfoaUntil2025 }
#guard !prohibited .pfoa .placing catheter ⟨2025, 7, 4⟩
#guard prohibited .pfoa .placing catheter ⟨2025, 7, 5⟩
-- Installed PFOA foam used in an emergency in 2024 at a site where releases are contained.
def foamUse (training testing contained : Bool) : Product :=
  { form := .mixture, presence := ⟨50000, 0⟩, purpose := .installedFoam training testing contained }
#guard !prohibited .pfoa .use (foamUse false false true) ⟨2024, 5, 1⟩
#guard prohibited .pfoa .use (foamUse false false false) ⟨2024, 5, 1⟩
#guard !prohibited .pfoa .use (foamUse false false false) ⟨2022, 5, 1⟩
#guard prohibited .pfoa .use (foamUse true false true) ⟨2024, 5, 1⟩
#guard prohibited .pfoa .use (foamUse false false true) ⟨2025, 12, 4⟩
-- decaBDE in aircraft manufacture: 18 December 2023, or 2 March 2027 if continuing need.
def wing (cn : Bool) : Product :=
  { form := .article, presence := ⟨1000000, 0⟩, purpose := .aircraftManufacture cn }
#guard prohibited .decaBDE .manufacture (wing false) ⟨2024, 1, 1⟩
#guard !prohibited .decaBDE .manufacture (wing true) ⟨2024, 1, 1⟩
-- MCCPs in metalworking fluids, from 16 December 2026 until 31 December 2036.
def fluid : Product := { form := .mixture, presence := ⟨50000000, 0⟩, purpose := .mccpMetalworking }
#guard !prohibited .mccp .use fluid ⟨2036, 12, 31⟩
#guard prohibited .mccp .use fluid ⟨2037, 1, 1⟩
#guard prohibited .mccp .use { fluid with purpose := .none } ⟨2026, 12, 16⟩
#guard !prohibited .mccp .use { fluid with purpose := .none } ⟨2026, 12, 15⟩
-- C9-C21 PFCAs: 0,26 mg/kg of related compounds.
#guard !prohibited .lcPfca .placing { form := .article, presence := ⟨25, 260⟩ } ⟨2027, 1, 1⟩
#guard prohibited .lcPfca .placing { form := .article, presence := ⟨25, 261⟩ } ⟨2027, 1, 1⟩

/-! ## Art. 4(2): articles -/

-- A PFHxS-treated tent produced on 1 August 2023, sold on 1 February 2024: six-month period
-- from 28 August 2023 ends on 28 February 2024.
def tent : Product := { form := .article, presence := ⟨5000, 0⟩, produced := some ⟨2023, 8, 1⟩ }
#guard !prohibited .pfhxs .placing tent ⟨2024, 2, 28⟩
#guard prohibited .pfhxs .placing tent ⟨2024, 2, 29⟩
-- Produced after the date of applicability: no period.
#guard prohibited .pfhxs .placing { tent with produced := some ⟨2023, 9, 1⟩ } ⟨2023, 10, 1⟩
-- A PCB transformer in use since 1990 may still be used.
#guard !prohibited .pcb .use { form := .article, presence := ⟨1000000, 0⟩, inUseSince := some ⟨1990, 1, 1⟩ } ⟨2026, 1, 1⟩
#guard pcbEquipmentToRemove 1000000 2000
#guard pcbRemovalOverdue 1000000 2000 true ⟨2026, 1, 1⟩
#guard !pcbEquipmentToRemove 50000 2000

/-! ## Stockpiles (Art. 5) -/

#guard stockpileDuty true 120000 == .notifyAndManageSafely
#guard stockpileDuty true 50000 == .noArt5Duty
#guard stockpileDuty false 10 == .manageAsWaste
-- UV-328 stockpile: first notification within 12 months of 4 August 2025 (a Tuesday in 2026).
#guard firstStockpileNotification [] uv328From == (⟨2026, 8, 4⟩ : Date).toDays
#guard stockpileNotificationRequired uv328From ⟨2030, 8, 4⟩ 3
#guard !stockpileNotificationRequired uv328From ⟨2030, 8, 4⟩ 5

/-! ## Waste (Art. 7, Annexes IV and V) -/

-- Shredder residue with 30 mg/kg PFOS: below 50 mg/kg, may be otherwise managed.
#guard wasteRoutes .pfos ⟨2026, 1, 1⟩ ⟨30000, 0⟩ none == [.destroy, .otherwise]
-- Exactly 50 mg/kg: not "below", destruction required.
#guard wasteRoutes .pfos ⟨2026, 1, 1⟩ ⟨50000, 0⟩ none == [.destroy]
-- PFOA waste: 0,9 mg/kg PFOA but 45 mg/kg related compounds: above 40 mg/kg.
#guard !mayBeOtherwiseManaged .pfoa ⟨2026, 1, 1⟩ ⟨900, 45000⟩
#guard mayBeOtherwiseManaged .pfoa ⟨2026, 1, 1⟩ ⟨900, 39000⟩
-- PBDE waste with 400 mg/kg: below 500 until 29 December 2025, not after.
#guard mayBeOtherwiseManaged .decaBDE ⟨2025, 12, 29⟩ ⟨400000, 0⟩
#guard !mayBeOtherwiseManaged .decaBDE ⟨2025, 12, 30⟩ ⟨400000, 0⟩
#guard pbdeAnnexIV ⟨2028, 1, 1⟩ == 200000
-- HBCDD insulation waste at 600 mg/kg: above 500 mg/kg.
#guard !mayBeOtherwiseManaged .hbcdd ⟨2026, 1, 1⟩ ⟨600000, 0⟩
-- UV-328 has no Annex IV entry.
#guard mayBeOtherwiseManaged .uv328 ⟨2026, 1, 1⟩ ⟨5000000, 0⟩
#guard !traceabilityRequired .uv328 ⟨2026, 1, 1⟩

-- Fly ash from a municipal incinerator (19 01 13*) with 2 000 mg/kg HCB stored in a salt mine.
def saltMine : PermanentStorageCase :=
  { wasteCode := "190113", site := .saltMine, decontaminationNotFeasible := true,
    contentInformed := true, unionLawRespected := true, othersInformed := true,
    solidified := false, landfillLawRespected := true, environmentallyPreferable := true }
#guard permanentStorageAllowed .hcb ⟨2000000, 0⟩ saltMine
-- Above the Part 2 maximum (5 000 mg/kg), still allowed underground (footnote 1).
#guard permanentStorageAllowed .hcb ⟨6000000, 0⟩ saltMine
-- On a hazardous-waste landfill the maximum applies and the waste must be solidified.
def landfill : PermanentStorageCase := { saltMine with site := .hazardousLandfill, solidified := true }
#guard !permanentStorageAllowed .hcb ⟨6000000, 0⟩ landfill
#guard permanentStorageAllowed .hcb ⟨2000000, 0⟩ landfill
#guard !permanentStorageAllowed .hcb ⟨2000000, 0⟩ { landfill with solidified := false }
-- A waste code not in Part 2 (e.g. 20 03 01, mixed municipal waste).
#guard !permanentStorageAllowed .hcb ⟨2000000, 0⟩ { saltMine with wasteCode := "200301" }
#guard wasteRoutes .hcb ⟨2026, 1, 1⟩ ⟨2000000, 0⟩ (some saltMine) == [.destroy, .permanentStorage]

-- Annex V Part 1.
#guard part1Permitted .D10 true false false
#guard !part1Permitted .R1 true false false
#guard part1Permitted .R1 false false false
#guard !part1Permitted .R4 false false false
#guard !part1Permitted .D9 false false true

/-! ## PCDD/PCDF and Art. 21a -/

-- Fly ash from a biomass plant: 2,3,7,8-TeCDD 3 000 ng/kg and PCB 126 30 000 ng/kg:
-- TEQ = 3 000 + 3 000 = 6 000 ng/kg = 6 micrograms/kg.
def ash : List (Congener × Nat) := [(.tcdd2378, 3000), (.pcb126, 30000)]
#guard teq true ash == 600000000
#guard pcddfBelow .biomassFlyAsh ⟨2023, 12, 30⟩ ash
#guard !pcddfBelow .biomassFlyAsh ⟨2023, 12, 31⟩ ash
#guard !pcddfBelow .other ⟨2023, 12, 1⟩ ash
-- Household soot with 12 micrograms/kg of PCDD/F and much dl-PCB: below 15 in 2024 (dl-PCBs not
-- counted), above 5 in 2025.
def soot : List (Congener × Nat) := [(.pecdd12378, 12000), (.pcb126, 100000)]
#guard pcddfBelow .householdAshSoot ⟨2024, 12, 31⟩ soot
#guard !pcddfBelow .householdAshSoot ⟨2025, 1, 1⟩ soot
#guard tef .ocdd == 30 && tef .pcb118 == 3 && tef .pecdf23478 == 30000
-- Routes for the soot: other management possible in 2024, destruction only in 2025.
#guard pcddfRoutes .householdAshSoot ⟨2024, 12, 31⟩ soot none == [.destroy, .otherwise]
#guard pcddfRoutes .householdAshSoot ⟨2025, 1, 1⟩ soot none == [.destroy]
-- The general route with a TEQ input of 4 999 ng/kg (below 5 micrograms/kg).
#guard mayBeOtherwiseManaged .pcddf ⟨2026, 1, 1⟩ ⟨4999, 0⟩
#guard !mayBeOtherwiseManaged .pcddf ⟨2026, 1, 1⟩ ⟨5000, 0⟩
-- Permanent storage on a landfill: 22 micrograms/kg TEQ is far below the 5 mg/kg maximum.
def sootLandfill : PermanentStorageCase := { landfill with wasteCode := "200141" }
#guard pcddfRoutes .householdAshSoot ⟨2025, 1, 1⟩ soot (some sootLandfill) == [.destroy, .permanentStorage]
#guard teqNgCeil true soot == 22000

/-! ## Release reduction and other deadlines -/

#guard monitoringRequired .pcddf && !monitoringRequired .pahs
-- With an illustrative input of 20 May 2004 for the entry into force of 850/2004 (not read in
-- this run): two years later is Saturday 20 May 2006, so the period ends on Monday 22 May 2006.
#guard inventoryDeadline [] ⟨2004, 5, 20⟩ == (⟨2006, 5, 22⟩ : Date).toDays
#guard commentDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 4, 27⟩ : Date).toDays
#guard penaltiesNotifiedOnTime false ⟨2020, 7, 16⟩ && !penaltiesNotifiedOnTime false ⟨2020, 7, 17⟩
#guard !defenceReportingExemption ⟨2026, 11, 22⟩ true false
#guard defenceReportingExemption ⟨2026, 11, 23⟩ true false
#guard !defenceReportingExemption ⟨2026, 12, 1⟩ true true
#guard reportUpdateDue ⟨2026, 3, 31⟩ false == ⟨2029, 3, 31⟩

end EuLaw.Chemicals.POPs.Tests
