import EuLawLean.Health.TobaccoProducts

/-!
# Tests: Tobacco Products Directive 2014/40/EU

Illustrative products; figures in micrograms, microlitres and square millimetres.
-/

namespace EuLaw.Health.TobaccoProducts.Tests

open EuLaw.Time EuLaw.Health.TobaccoProducts

-- Art. 3(1): a typical cigarette at 8 mg tar, 0.7 mg nicotine, 9 mg CO complies
def regular : Emissions := ⟨8000, 700, 9000⟩
-- Art. 3(1): 11 mg tar, otherwise within limits
def highTar : Emissions := ⟨11000, 800, 9000⟩
-- Art. 3(1): 1.1 mg nicotine
def highNicotine : Emissions := ⟨9000, 1100, 9000⟩
-- Art. 3(1): 10.5 mg carbon monoxide
def highCO : Emissions := ⟨9000, 800, 10500⟩

#guard emissionsCompliant regular
#guard !emissionsCompliant highTar
#guard !emissionsCompliant highNicotine
#guard !emissionsCompliant highCO
#guard emissionsCompliant ⟨10000, 1000, 10000⟩
#guard !emissionsCompliant ⟨10001, 1000, 10000⟩

-- Art. 5(1): a complete report for a new product filed before launch
def fullReport : Report := ⟨true, true, true, true, ⟨2026, 3, 1⟩⟩
#guard reportCompliant fullReport false ⟨2026, 9, 1⟩
#guard !reportCompliant fullReport false ⟨2026, 2, 1⟩
#guard !reportCompliant { fullReport with toxicologicalData := false } false ⟨2026, 9, 1⟩
#guard reportCompliant { fullReport with submitted := ⟨2016, 11, 20⟩ } true ⟨2010, 1, 1⟩
#guard !reportCompliant { fullReport with submitted := ⟨2016, 11, 21⟩ } true ⟨2010, 1, 1⟩

-- Art. 7: a menthol cigarette brand in a category where menthol has 5 % of sales
def menthol : Ingredients := ⟨true, false, false, false, 500⟩
-- Art. 7: a vanilla cigarette with 1 % of sales
def vanilla : Ingredients := ⟨true, false, false, false, 100⟩
-- Art. 7(6)(b): caffeine added
def caffeine : Ingredients := ⟨false, true, false, false, 0⟩

#guard art7AppliesFrom menthol == flavourPhaseOut
#guard art7AppliesFrom vanilla == applicationDate
#guard !art7Prohibited .cigarette menthol ⟨2020, 5, 19⟩
#guard art7Prohibited .cigarette menthol ⟨2020, 5, 20⟩
#guard art7Prohibited .cigarette vanilla ⟨2016, 5, 20⟩
#guard art7Prohibited .rollYourOwn menthol ⟨2026, 12, 11⟩
#guard !art7Prohibited .cigar menthol ⟨2026, 12, 11⟩
#guard !art7Prohibited .waterpipe vanilla ⟨2026, 12, 11⟩
#guard art7Prohibited (.heated true) vanilla ⟨2026, 12, 11⟩
-- Art. 7(6) is not covered by the Art. 7(12) exemption
#guard art7Prohibited .cigar caffeine ⟨2026, 12, 11⟩
-- Art. 7(15)
#guard !art7Prohibited .oral caffeine ⟨2026, 12, 11⟩

-- Art. 10: a packet 88 mm by 55 mm (4840 mm2 per side), warning 58 mm by 55 mm
def goodPack : Packet := ⟨4840, 4840, 3190, 3190, true, true, true, 58, 55⟩
-- 60 % warnings only
def smallWarning : Packet := ⟨4840, 4840, 2904, 2904, true, true, true, 53, 55⟩
-- a slim packet 88 mm by 40 mm, warning 58 mm by 40 mm (narrower than 52 mm)
def slimPack : Packet := ⟨3520, 3520, 2320, 2320, true, true, true, 58, 40⟩
-- warning not at the top edge (tax stamp above it)
def stampPack : Packet := { goodPack with atTopEdge := false }

#guard warningCompliant .cigarette goodPack false ⟨2026, 12, 11⟩
#guard !warningCompliant .cigarette smallWarning false ⟨2026, 12, 11⟩
#guard !warningCompliant .cigarette slimPack false ⟨2026, 12, 11⟩
-- Art. 10(1)(g) applies to cigarettes only
#guard warningCompliant .rollYourOwn slimPack false ⟨2026, 12, 11⟩
-- Art. 10(1)(e) transitional exemption, until 20 May 2019
#guard warningCompliant .cigarette stampPack true ⟨2018, 6, 1⟩
#guard !warningCompliant .cigarette stampPack true ⟨2019, 5, 20⟩
#guard topEdgeExemptionEnd == ⟨2019, 5, 20⟩

-- Art. 11(1)
#guard mayBeExemptFromArt10 .cigar
#guard mayBeExemptFromArt10 .pipe
#guard !mayBeExemptFromArt10 .cigarette
#guard !mayBeExemptFromArt10 .waterpipe
#guard !mayBeExemptFromArt10 (.heated true)
#guard !mayBeExemptFromArt10 .chewing

-- Art. 14(1)
#guard packetCompliant .cigarette ⟨.cuboid, 20, 0⟩
#guard !packetCompliant .cigarette ⟨.cuboid, 10, 0⟩
#guard packetCompliant .rollYourOwn ⟨.cylindrical, 0, 50⟩
#guard !packetCompliant .rollYourOwn ⟨.pouch, 0, 25⟩
#guard !packetCompliant .rollYourOwn ⟨.other, 0, 40⟩

-- Arts. 15(13) and 16(3)
#guard !markingCompliant .cigarette ⟨false, false⟩ ⟨2019, 5, 20⟩
#guard markingCompliant .cigarette ⟨false, false⟩ ⟨2019, 5, 19⟩
#guard markingCompliant .cigar ⟨false, false⟩ ⟨2023, 12, 31⟩
#guard !markingCompliant .cigar ⟨true, false⟩ ⟨2024, 5, 20⟩
#guard markingCompliant .cigar ⟨true, true⟩ ⟨2024, 5, 20⟩

-- Art. 17
#guard oralProhibited .oral false
#guard !oralProhibited .oral true
#guard !oralProhibited .chewing false

-- Art. 18
def euOutlet : DistanceSale := ⟨false, true, true, true, true, true⟩
#guard distanceSaleLawful euOutlet
#guard !distanceSaleLawful { euOutlet with registeredEstablishment := false }
#guard !distanceSaleLawful { euOutlet with confirmationReceived := false }
#guard !distanceSaleLawful { euOutlet with ageVerification := false }
#guard !distanceSaleLawful { euOutlet with destinationProhibits := true }

-- Arts. 19(1) and 20(2)
#guard notifiedInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩
#guard !notifiedInTime ⟨2026, 1, 16⟩ ⟨2026, 7, 15⟩
#guard legacyEcigDeadline == ⟨2016, 11, 20⟩

-- Art. 20(3)
def refill10 : Ecig := ⟨.refillContainer, 10000, 20000, false, false, true⟩
#guard ecigCompliant refill10
#guard !ecigCompliant { refill10 with volumeUl := 10001 }
#guard !ecigCompliant { refill10 with nicotineUgPerMl := 20001 }
#guard ecigCompliant ⟨.cartridgeOrTank, 2000, 18000, false, false, true⟩
#guard !ecigCompliant ⟨.cartridgeOrTank, 2500, 18000, false, false, true⟩
#guard !ecigCompliant ⟨.disposable, 10000, 20000, false, false, true⟩
#guard !ecigCompliant { refill10 with art7_6Additive := true }
-- Art. 20(1), second subparagraph: a nicotine product authorised as a medicine is outside
#guard ecigCompliant ⟨.cartridgeOrTank, 5000, 30000, true, false, true⟩

end EuLaw.Health.TobaccoProducts.Tests
