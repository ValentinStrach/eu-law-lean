import EuLawLean.Procurement.CPV
import EuLawLean.Procurement.Concessions

/-!
# Regulation (EC) No 2195/2002: realistic cases

Codes and wordings are taken from Annex I as consolidated (02002R2195-20220710). The first
scenario follows *SHARENGO*, C-486/21 (an electric car-sharing scheme described with CPV code
60100000, and the referring court's alternative of group 341 with supplementary code PA01-7
"Hire").
-/

namespace EuLaw.Procurement.CPV.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.CPV

/-! ## 1. C-486/21: road transport services or hire of passenger cars -/

def roadTransport : MainCode := ⟨60100000, 9⟩
def publicRoad : MainCode := ⟨60112000, 6⟩
def motorVehicles : MainCode := ⟨34100000, 8⟩
def passengerCars : MainCode := ⟨34110000, 1⟩
def hire : SuppCode := ⟨'P', 'A', 1, 7⟩

-- The codes read as written in Annex I.
#guard MainCode.parse "60100000-9" == some roadTransport
#guard MainCode.parse "34110000-1" == some passengerCars
#guard SuppCode.parse "PA01-7" == some hire
-- 60100000 is the group 601 and 34100000 the group 341 named by the referring court.
#guard roadTransport.level == .group
#guard motorVehicles.level == .group
#guard roadTransport.code / 100000 == 601
#guard motorVehicles.code / 100000 == 341
-- Public road transport services lie under road transport services, not under motor vehicles.
#guard roadTransport.above publicRoad
#guard !motorVehicles.above publicRoad
#guard motorVehicles.above passengerCars
-- The divisions differ: transport services (60) and transport equipment (34).
#guard divisionName roadTransport == some "Transport services (excl. Waste transport)"
#guard divisionName passengerCars == some "Transport equipment and auxiliary products to transportation"
-- The alternative description: passenger cars expanded by the supplementary code "Hire".
def carHire : Description := { main := passengerCars, supplementary := [hire] }
#guard carHire.wellFormed
#guard hire.sectionName == some "renting services"
#guard hire.groupName == some "renting or hire services"
-- Point 4 of the ruling: the authority must use the CPV, not NACE Rev. 2.
#guard mayReferTo .cpv
#guard !mayReferTo .naceRev2
-- Paragraph 73: a wrong code is of no consequence unless it evidences an intent to distort.
#guard !incorrectCodeMatters false
#guard incorrectCodeMatters true

/-! ## 2. Levels and the tree: car body repair -/

-- 50112111-4 Panel-beating services, eighth digit level.
def panelBeating : MainCode := ⟨50112111, 4⟩
#guard panelBeating.format == "50112111-4"
#guard panelBeating.level == .fine3
-- The line of ancestors up to division 50, Repair and maintenance services.
#guard parent 50112111 == some 50112110
#guard parent 50112110 == some 50112100
#guard parent 50112100 == some 50112000
#guard parent 50112000 == some 50110000
#guard parent 50110000 == some 50100000
#guard parent 50100000 == some 50000000
#guard parent 50000000 == none
#guard (level 50112110, level 50112100, level 50112000, level 50110000) == (.fine2, .fine1, .category, .cls)
#guard divisionName panelBeating == some "Repair and maintenance services"
-- Each level of division 03: 03000000, 03100000, 03110000, 03111000, 03111100, 03115110.
#guard [3000000, 3100000, 3110000, 3111000, 3111100, 3115110].map level == [.division, .group, .cls, .category, .fine1, .fine2]
#guard MainCode.format ⟨3111100, 3⟩ == "03111100-3"
-- Two sibling groups are not comparable.
#guard !decide (IsAncestor 3100000 3200000) && !decide (IsAncestor 3200000 3100000)

/-! ## Art. 1(2), Annex I: a contracting authority checks office supplies -/

-- All 401 official division 30 numbers are present in order, and none is repeated.
#guard officeCatalogue.size == 401
#guard strictlyIncreasing (officeCatalogue.toList.map MainCode.code)
#guard officeCatalogue.all (fun c => division c.code == 30 && c.wellFormed)
#guard officeCatalogue.all (fun c => c.officeStatus == .published)

-- The tender calls for laser-printer toner. A wrong check digit is well formed, and an
-- unlisted eight-digit number can share a prefix with the real code. Neither is published.
#guard officeCodeStatus "30125110-5" == .published
#guard (Description.wellFormed { main := ⟨30125110, 6⟩ })
#guard officeCodeStatus "30125110-6" == .invalid
#guard officeCodeStatus "30125111-5" == .invalid
#guard officeCheckDigit? 30125110 == some 5
#guard officeCheckDigit? 30125111 == none
-- The division heading, portable computers, stationery and the last entry in the division.
#guard officeCodeStatus "30000000-9" == .published
#guard officeCodeStatus "30213100-6" == .published
#guard officeCodeStatus "30192700-8" == .published
#guard officeCodeStatus "30238000-6" == .published
-- Office furniture and software packages belong to other divisions. A badly formatted
-- token is rejected at parsing even when the division itself is outside this catalogue.
#guard officeCodeStatus "39130000-2" == .outsideDivision
#guard officeCodeStatus "48000000-8" == .outsideDivision
#guard officeCodeStatus "39130000-X" == .invalid
#guard officeCodeStatus "301251105" == .invalid
#guard (MainCode.mk 30125110 15).officeStatus == .invalid

/-! ## 3. Malformed codes -/

-- Seven digits, a letter, or a missing hyphen are rejected.
#guard MainCode.parse "0311100-2" == none
#guard MainCode.parse "0311100A-2" == none
#guard MainCode.parse "031110002" == none
-- A main code with two check digits is not well formed.
#guard !(MainCode.wellFormed ⟨3111000, 12⟩)
-- There is no section N in the supplementary vocabulary, nor a group C in section M.
#guard !(SuppCode.wellFormed ⟨'N', 'A', 1, 1⟩)
#guard !(SuppCode.wellFormed ⟨'M', 'C', 1, 1⟩)
#guard SuppCode.wellFormed ⟨'M', 'D', 1, 0⟩
#guard SuppCode.parse "aa01-1" == none
#guard (SuppCode.parse "AA01-1").map (·.sectionName) == some (some "materials")

/-! ## 4. Listed codes in the procurement Directives -/

-- A list naming only 73100000 (illustrative, not the list of any Directive): research
-- services 73110000-6 lie under it, so a reading by subtree covers them; an exact reading
-- does not. The result feeds the `cpvListed` input of Directive 2014/23, Art. 25.
#guard underListed [73100000] 73110000
#guard !exactlyListed [73100000] 73110000
#guard Concessions.rdCovered (underListed [73100000] 73110000) true true
#guard !Concessions.rdCovered (underListed [73100000] 72000000) true true

/-! ## 5. Correspondence tables, revision and entry into force -/

#guard cnChapter1.cpv.map (·.format) == ["03000000-1", "03300000-2", "03320000-8"]
#guard consolidatedAnnex .cn == some 4 && art1_3Annex .cn == 5
#guard consolidatedAnnex .cpa == none
-- Art. 2: without urgency only the regulatory procedure with scrutiny.
#guard allowedProcedures false == [.withScrutiny]
#guard allowedProcedures true == [.withScrutiny, .urgency]
-- Art. 4: in force from 16 December 2003.
#guard !applies ⟨2003, 12, 15⟩
#guard applies ⟨2003, 12, 16⟩
#guard published.addMonths 12 == inForce

end EuLaw.Procurement.CPV.Tests
