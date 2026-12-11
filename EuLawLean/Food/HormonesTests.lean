import EuLawLean.Food.Hormones

/-!
# Tests for Council Directive 96/22/EC (hormones in stockfarming)

Realistic cases for Arts. 1 to 11, 14a and 15 and Annexes II and III.
-/

namespace EuLaw.Food.HormonesTests

open EuLaw.Time EuLaw.Food.Hormones

-- Annexes II and III.
#guard Substance.listing .oestradiol == .listA
#guard Substance.listing .betaAgonist == .listB
#guard Substance.listing .progesterone == .annexIII
#guard Substance.annexII .stilbene
#guard !Substance.annexII .testosterone
#guard Substance.listed .allylTrenbolone
#guard !Substance.listed .unlisted

-- Art. 1(2)(a): farm animals.
#guard isFarmAnimal .bovine false false
#guard !isFarmAnimal .bovine true false
#guard isFarmAnimal .wildRuminant true true
#guard !isFarmAnimal .fish false true
#guard !isFarmAnimal .pet false false

-- Fixtures.
def product : Product :=
  { authorised := true, deposit := false, withdrawalDays := 3, preReg2309 := false,
    conditionsUnknown := false, noDetectionMethod := false }
def heifer : Treatment :=
  { substance := .progesterone, species := .bovine, wild := false, raisedOnHolding := true,
    category := .breeding, purpose := .ovarianDysfunction, route := .vaginalSpiral,
    administrator := .veterinarian, identified := true, vetExamined := true,
    registered := true, prescription := true, manufacturerInstructions := true,
    ageMonths := 20, product := product }
def spiralForOtherProblem : Treatment := { heifer with purpose := .gestationTermination }
def bullFattening : Treatment := { heifer with substance := .testosterone, purpose := .growthPromotion, route := .implant, category := .production }
def bullByVet : Treatment := { bullFattening with route := .injection }
def mareAltrenogest : Treatment := { heifer with species := .soliped, substance := .allylTrenbolone, route := .oral, purpose := .fertility, administrator := .underDirectResponsibility }
def mareAltrenogestInjected : Treatment := { mareAltrenogest with route := .injection }
def horseLaminitis : Treatment := { heifer with species := .soliped, substance := .betaAgonist, purpose := .laminitis, route := .oral }
def horseLaminitisFarmer : Treatment := { horseLaminitis with administrator := .farmer }
def cowTocolysis : Treatment := { heifer with substance := .betaAgonist, purpose := .tocolysisCalving, route := .injection, category := .production }
def cowTocolysisOral : Treatment := { cowTocolysis with route := .oral }
def ewesSync : Treatment := { heifer with species := .ovine, purpose := .oestrusSynchronisation, administrator := .underResponsibility, vetExamined := false }
def ewesSyncNoPrescription : Treatment := { ewesSync with prescription := false }
def tilapia : Treatment := { heifer with species := .fish, substance := .otherAndrogenic, purpose := .sexInversion, route := .feedOrWater, ageMonths := 1, administrator := .underResponsibility, identified := false }
def tilapiaOld : Treatment := { tilapia with ageMonths := 4 }
def pigletsClenbuterol : Treatment := { heifer with species := .porcine, substance := .betaAgonist, purpose := .growthPromotion, route := .feedOrWater, category := .production, administrator := .farmer }
def cowThyrostatic : Treatment := { heifer with substance := .thyrostatic, purpose := .fertility, route := .injection }

-- Art. 4(1): vaginal spiral only for ovarian dysfunction.
#guard art4_1 .all heifer
#guard !art4_1 .all spiralForOtherProblem
#guard art4_1 .all { spiralForOtherProblem with route := .injection }
-- A Member State that has not adopted the derogation.
#guard !authorised { Options.all with therapeutic1 := false } heifer

-- Growth promotion: never, whoever administers it.
#guard !authorised .all bullFattening
#guard !authorised .all bullByVet
#guard administeringProhibited .all bullByVet
#guard administeringProhibited .all pigletsClenbuterol

-- Art. 4(2)(i): oral allyl trenbolone in a mare, under direct responsibility.
#guard authorised .all mareAltrenogest
#guard !authorised .all mareAltrenogestInjected
#guard authorised .all horseLaminitis
#guard !authorised .all horseLaminitisFarmer

-- Art. 4(2)(ii): tocolysis by injection, even in a production cow.
#guard authorised .all cowTocolysis
#guard !authorised .all cowTocolysisOral

-- Art. 5: oestrus synchronisation under the veterinarian's responsibility.
#guard authorised .all ewesSync
#guard !authorised { Options.all with delegation := false } ewesSync
#guard !authorised .all ewesSyncNoPrescription
#guard !authorised .all { ewesSync with category := .endOfLifeFattening }
#guard authorised .all { ewesSync with category := .endOfLife }

-- Art. 5, third paragraph: young fish only.
#guard authorised .all tilapia
#guard !authorised .all tilapiaOld

-- Annex II, List A: a thyrostatic is never authorised.
#guard !authorised .all cowThyrostatic

-- Art. 6(2).
#guard art6Authorisable .progesterone product
#guard !art6Authorisable .progesterone { product with withdrawalDays := 16 }
#guard art6Authorisable .betaAgonist { product with withdrawalDays := 28 }
#guard !art6Authorisable .betaAgonist { product with withdrawalDays := 29 }
#guard art6Authorisable .progesterone { product with preReg2309 := true, conditionsUnknown := true }
#guard !art6Authorisable .progesterone { product with preReg2309 := true, conditionsUnknown := true, noDetectionMethod := true }

-- Art. 2.
#guard art2Prohibited .betaAgonist true .growthPromotion
#guard !art2Prohibited .betaAgonist true .laminitis
#guard !art2Prohibited .thyrostatic false .other
#guard art2Prohibited .oestradiol true .fertility
#guard !art2Prohibited .progesterone true .growthPromotion

-- Art. 3(b): residues found in a bull without proof of lawful treatment.
#guard holdingProhibited ⟨true, false, false⟩
#guard marketingProhibited ⟨true, false, true⟩
#guard !marketingProhibited ⟨true, true, false⟩
#guard aquacultureMarketingProhibited true false
#guard farmerHoldingProhibited true .betaAgonist true

-- Art. 7(2): withdrawal of 3 days ending on 13 March 2026.
#guard withdrawalEnd ⟨2026, 3, 10⟩ 3 == ⟨2026, 3, 13⟩
#guard art7MeatAllowed true ⟨2026, 3, 10⟩ ⟨2026, 3, 13⟩ 3
#guard !art7MeatAllowed true ⟨2026, 3, 10⟩ ⟨2026, 3, 12⟩ 3
#guard horseEarlyTrade true true true
#guard breedingTradeAndStamp true .endOfLife true true
#guard !breedingTradeAndStamp true .endOfLife true false
#guard !horseEarlyTrade true true false

-- Art. 8(4).
#guard consequence .prohibitedSubstance == .confiscateAndSupervise
#guard consequence .withdrawalNotObserved == .proportionateMeasures
#guard consequence .illegalTreatment == .proportionateMeasures
#guard consequence .residuesOfIllegalTreatment == .confiscateAndSupervise
#guard consequence .restrictionBreached == .nationalPenalties
#guard !possessionLawful .betaAgonist false

-- Art. 9.
#guard mustKeepRegister .marketer .progesterone
#guard !mustKeepRegister .unrelated .progesterone

-- Art. 11.
#guard !mayBeListed true
def beefImport : Import :=
  { listedCountry := true, administered := [.progesterone], compliant := false,
    intlWithdrawal := true, breeding := false, equivalentGuarantees := false }
#guard !importAllowed beefImport
#guard importAllowed { beefImport with compliant := true }
#guard importAllowed { beefImport with breeding := true, equivalentGuarantees := true }
#guard !importAllowed { beefImport with administered := [.oestradiol], breeding := true, equivalentGuarantees := true }
#guard importAllowed { beefImport with administered := [] }

-- Art. 14a and former Art. 5a.
#guard art14aLegacy ⟨2004, 10, 13⟩ true true
#guard !art14aLegacy ⟨2004, 10, 14⟩ true true
#guard oestradiolUseOpen ⟨2006, 10, 14⟩ .oestrusInduction
#guard !oestradiolUseOpen ⟨2006, 10, 15⟩ .oestrusInduction
#guard oestradiolUseOpen ⟨2008, 12, 17⟩ .pyometra
#guard !oestradiolUseOpen ⟨2008, 12, 18⟩ .pyometra
#guard !oestradiolUseOpen ⟨2003, 10, 13⟩ .foetusMaceration

-- Art. 15.
#guard Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication) == ⟨1996, 5, 23⟩

end EuLaw.Food.HormonesTests
