import EuLawLean.Tax.Excise
import EuLawLean.Tax.VAT.Basic
import EuLawLean.Institutions.RegulatoryProcedure1999

/-!
# Energy Taxation Directive 2003/96/EC: scope, business use, transitional periods, chargeability

Source: Council Directive 2003/96/EC of 27 October 2003 (CELEX 32003L0096), consolidated version
02003L0096-20230110 (as amended by Directives 2004/74 and 2004/75 and by Implementing Decision
(EU) 2022/2519 for the CN codes).

This file completes `EuLawLean/Tax/Excise.lean`, which has the minimum levels of Annex I
(Arts. 4, 7 to 10), commercial gas oil, the exemptions and reductions of Arts. 14, 15 and 17 and
the authorisations of Art. 19.

Conventions: levels of taxation are in euros per 1 000 l or 1 000 kg unless said otherwise; CN codes
are eight-digit numbers (`27101943` for 2710 19 43); a period "until" a date ends the day before it.

Outside the model: the lists of reduced rates by Member State in Annexes II and III, which expired
on 31 December 2006 or on the dates given there.
-/

namespace EuLaw.Tax.EnergyTax

open EuLaw.Time
open EuLaw.Tax.VAT (MemberState)

/-! ## Scope (Arts. 1 to 3) -/

/-- What is intended, offered or done with a product. -/
inductive Purpose where
  | motorFuel
  | heatingFuel
  /-- Neither motor fuel nor heating fuel (raw material, lubricant). -/
  | otherPurpose
  deriving DecidableEq, Repr

/-- Use as motor or heating fuel. -/
def Purpose.fuel : Purpose → Bool
  | .motorFuel | .heatingFuel => true
  | .otherPurpose => false

/-- A product with its eight-digit CN code. -/
structure Product where
  cn : Nat
  purpose : Purpose
  /-- Of synthetic origin (relevant to methanol, CN 2905 11 00). -/
  synthetic : Bool := false
  /-- Anti-rust preparations containing amines, inorganic composite solvents and thinners for
      varnishes: excluded from CN 3824 99 92 and 3824 99 96. -/
  antiRustOrThinner : Bool := false
  deriving DecidableEq, Repr

/-- Four-digit heading of an eight-digit code. -/
def heading (cn : Nat) : Nat := cn / 10000

/-- Arts. 2(1)(h) and 20(1)(h): the codes of headings 3824 and 3826. -/
def Product.chapter38Blend (p : Product) : Bool :=
  [38249986, 38249993, 38260010, 38260090].contains p.cn ||
    ([38249992, 38249996].contains p.cn && !p.antiRustOrThinner)

/-- Art. 2(1): "energy products". Points (a), (d) and (h) depend on the intended use. -/
def Product.isEnergyProduct (p : Product) : Bool :=
  let h := heading p.cn
  (decide (1507 ≤ h ∧ h ≤ 1518) && p.purpose.fuel) ||
  decide (h = 2701 ∨ h = 2702 ∨ (2704 ≤ h ∧ h ≤ 2715)) ||
  decide (h = 2901 ∨ h = 2902) ||
  (decide (p.cn = 29051100) && !p.synthetic && p.purpose.fuel) ||
  decide (h = 3403) || decide (h = 3811) || decide (h = 3817) ||
  (p.chapter38Blend && p.purpose.fuel)

/-- Art. 2(1)(a): rapeseed oil (heading 1514) is an energy product only as a fuel. -/
example : (Product.mk 15141190 .motorFuel false false).isEnergyProduct = true ∧
    (Product.mk 15141190 .otherPurpose false false).isEnergyProduct = false := by decide

/-- Art. 2(1)(b): peat (heading 2703) is not an energy product. -/
example : (Product.mk 27030000 .heatingFuel false false).isEnergyProduct = false := by decide

/-- Art. 2(2): electricity (CN 2716). -/
def isElectricity (cn : Nat) : Bool := decide (heading cn = 2716)

/-- Art. 2(3): how a product without a specified level is taxed. -/
inductive EquivalentRate where
  | motorFuelRate
  | heatingFuelRate
  | notTaxed
  deriving DecidableEq, Repr

/-- Art. 2(3): any product used as motor fuel, additive or extender is taxed as the equivalent
    motor fuel; an energy product, or any other hydrocarbon except peat, used for heating is taxed
    as the equivalent heating fuel. -/
def equivalentRate (p : Product) (otherHydrocarbon : Bool) : EquivalentRate :=
  match p.purpose with
  | .motorFuel => .motorFuelRate
  | .heatingFuel =>
      if p.isEnergyProduct || (otherHydrocarbon && decide (heading p.cn ≠ 2703))
        then .heatingFuelRate else .notTaxed
  | .otherPurpose => .notTaxed

/-- Art. 2(4): what falls outside the Directive. -/
inductive OutOfScopeUse where
  /-- (a): output taxation of heat. -/
  | heatOutput
  /-- (a): fuel wood and charcoal, CN 4401 and 4402. -/
  | wood
  /-- (b) first indent: energy products used neither as motor fuel nor as heating fuel. -/
  | nonFuel
  /-- (b) second indent: dual use, including chemical reduction, electrolytic and metallurgical
      processes. -/
  | dualUse
  /-- (b) third indent: electricity used principally for chemical reduction and in electrolytic and
      metallurgical processes. -/
  | electrolysis
  /-- (b) fourth indent: electricity above 50 % of the cost of a product
      (`Excise.electricityOutOfScope`). -/
  | electricityMajorCost
  /-- (b) fifth indent: mineralogical processes, NACE DI 26. -/
  | mineralogical
  /-- Any other use: inside the scope. -/
  | taxableUse
  deriving DecidableEq, Repr

/-- Art. 2(4): outside the Directive. -/
def OutOfScopeUse.excluded : OutOfScopeUse → Bool
  | .taxableUse => false
  | _ => true

/-- Art. 2(4) last sentence: Art. 20 (control and movement) still applies to the energy products
    excluded by point (b). -/
def OutOfScopeUse.art20StillApplies : OutOfScopeUse → Bool
  | .heatOutput | .wood => false
  | _ => true

/-- Art. 2(4)(b) fourth indent: cost of a product: purchases of goods and services, personnel costs
    and consumption of fixed capital, at the level of the business. -/
def costOfProduct (purchases personnel fixedCapital : Nat) : Nat :=
  purchases + personnel + fixedCapital

/-- Art. 2(4)(b): electricity at 60 of a total cost of 100 is outside the scope. -/
example : Excise.electricityOutOfScope 60 (costOfProduct 70 20 10) = true := by decide

/-- Art. 2(5): the yearly decision updating the CN codes may change neither the minimum rates nor
    the list of energy products and electricity. -/
def cnUpdateLawful (changesMinimumRates addsOrRemovesProducts : Bool) : Bool :=
  !changesMinimumRates && !addsOrRemovesProducts

/-- Art. 1: the obligation of the Member States: tax energy products and electricity, except the uses
    out of scope. -/
def mustTax (p : Product) (u : OutOfScopeUse) : Bool :=
  (p.isEnergyProduct || isElectricity p.cn) && !u.excluded

/-- Art. 3: how a term of Directive 92/12/EEC is read. -/
def readTerm : String → String
  | "mineral oils" => "energy products and electricity (Article 2)"
  | "excise duty" => "national indirect taxes (Article 4(2))"
  | s => s

/-! ## Differentiated rates and methods (Arts. 5 and 6) -/

/-- Art. 5: the cases in which differentiated rates are allowed. -/
inductive Differentiation where
  /-- First indent: directly linked to product quality. -/
  | productQuality
  /-- Second indent: quantitative consumption levels, for electricity and heating products. -/
  | consumptionLevel (electricityOrHeating : Bool)
  /-- Third indent: local public passenger transport (including taxis), waste collection, armed
      forces and public administration, disabled people, ambulances. -/
  | listedUse
  /-- Fourth indent: business and non-business use, for the products of Arts. 9 and 10. -/
  | businessUse (heatingOrElectricity : Bool)
  | otherGround
  deriving DecidableEq, Repr

/-- Art. 5: the ground is one of the four indents. -/
def Differentiation.listed : Differentiation → Bool
  | .productQuality | .listedUse => true
  | .consumptionLevel e => e
  | .businessUse e => e
  | .otherGround => false

/-- Art. 5: a differentiated rate: listed ground, fiscal control, Community law, minimum level. -/
def differentiatedRateLawful (g : Differentiation) (level minimum : Nat)
    (fiscalControl compatibleWithLaw : Bool) : Bool :=
  g.listed && decide (minimum ≤ level) && fiscalControl && compatibleWithLaw

/-- Art. 5: no ground allows a rate below the minimum. -/
theorem differentiated_ge_minimum (g : Differentiation) (l m : Nat) (a b : Bool)
    (h : differentiatedRateLawful g l m a b = true) : m ≤ l := by
  simp [differentiatedRateLawful] at h
  exact h.1.1.2

/-- Art. 6: ways of giving effect to an exemption or reduction. -/
inductive ReliefMethod where
  /-- (a) -/ | direct
  /-- (b) -/ | differentiatedRate
  /-- (c) -/ | refund
  deriving DecidableEq, Repr

/-- Art. 6: the tax finally borne, in the three methods: what is charged at release and what is
    refunded, for a normal amount `tax` and a relief `r`. -/
def ReliefMethod.chargedAndRefunded (m : ReliefMethod) (tax r : Nat) : Nat × Nat :=
  match m with
  | .direct | .differentiatedRate => (tax - r, 0)
  | .refund => (tax, r)

/-- Art. 6: the three methods leave the same burden (relief not above the tax). -/
theorem relief_equivalent (m m' : ReliefMethod) (tax r : Nat) :
    (m.chargedAndRefunded tax r).1 - (m.chargedAndRefunded tax r).2 =
      (m'.chargedAndRefunded tax r).1 - (m'.chargedAndRefunded tax r).2 := by
  cases m <;> cases m' <;> simp [ReliefMethod.chargedAndRefunded]

/-! ## Business use, units, currencies (Arts. 11 to 13) -/

/-- Art. 11(1) and (2): a user of energy. -/
structure User where
  /-- Independently carries out the supply of goods and services, in any place, whatever the
      purpose or results. -/
  suppliesIndependently : Bool
  /-- State, regional or local authority or other body governed by public law acting as a public
      authority. -/
  actsAsPublicAuthority : Bool := false
  /-- Treating it as non-business would lead to significant distortions of competition. -/
  distortion : Bool := false
  /-- Art. 11(2): the entity is an independent business from an organisational point of view,
      capable of functioning by its own means. -/
  organisationallyIndependent : Bool := true
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): "business use". -/
def User.business (u : User) : Bool :=
  u.organisationallyIndependent && u.suppliesIndependently &&
    (!u.actsAsPublicAuthority || u.distortion)

/-- Art. 11(1) third subparagraph: a public authority is a business only in case of distortion. -/
theorem User.authority (u : User) (h : u.actsAsPublicAuthority = true) (h' : u.distortion = false) :
    u.business = false := by simp [User.business, h, h']

/-- Art. 11(3): the business quantity to tax when use is mixed; an insignificant use may be treated
    as nil (Member State option; `insignificantPct` is the national threshold in per cent). -/
def businessQuantity (total business insignificantPct : Nat) (option : Bool) : Nat :=
  if option && decide (100 * business < insignificantPct * total) then 0
  else if option && decide (100 * (total - business) < insignificantPct * total) then total
  else business

/-- Art. 11(3): without the option, taxation is strictly in proportion. -/
theorem businessQuantity_proportional (t b p : Nat) : businessQuantity t b p false = b := by
  simp [businessQuantity]

/-- Art. 11(4): Member States may limit the scope of the reduced level for business use. -/
def reducedBusinessLevel (u : User) (excludedNationally : Bool) : Bool :=
  u.business && !excludedNationally

/-- Art. 12(1): a national level in another unit: `level` cents per national unit, with `num / den`
    national units in one unit of the Directive, is lawful if the converted level is not below the
    minimum. -/
def otherUnitLawful (level num den minimum : Nat) : Bool := decide (minimum * den ≤ level * num)

/-- Art. 12(1): unleaded petrol at 36 cents per litre, 1 000 litres in the unit: EUR 360 ≥ 359. -/
example : otherUnitLawful 36 1000 1 35900 = true := by decide

/-- Art. 12(2): volumes are measured at 15 °C. -/
def volumeTemperatureCelsius : Nat := 15

/-- Art. 13(1): the exchange rate for levels applicable in `year` is that of the first working day
    of October of the previous year; it has effect from 1 January. -/
def rateMonthFor (year : Nat) : Nat × Nat := (year - 1, 10)

/-- Art. 13(1): first day of effect of the rates of October of `year`. -/
def rateEffectiveFrom (octoberYear : Nat) : Date := ⟨octoberYear + 1, 1, 1⟩

/-- Art. 13(2): the amounts in force may be kept if the conversion would raise the level in national
    currency by less than 5 % or EUR 5, whichever is lower. Levels in national currency units;
    `fiveEuros` is EUR 5 in that currency. -/
def mayKeepAmount (current converted fiveEuros : Nat) : Bool :=
  decide (100 * (converted - current) < 5 * current) && decide (converted - current < fiveEuros)

/-- Art. 13(2): on EUR 302, 5 % is 15.1, so the EUR 5 limit is the one that counts. -/
example : mayKeepAmount 302 306 5 = true ∧ mayKeepAmount 302 308 5 = false := by decide

/-! ## Biofuels (Art. 16) -/

/-- Art. 16(1): components that open the exemption or the reduced rate. -/
inductive BioComponent where
  /-- CN 1507 to 1518. -/ | vegetableOils
  /-- Listed codes of headings 3824 and 3826, for components produced from biomass. -/
  | blendComponent (fromBiomass : Bool)
  /-- CN 2207 20 00 and 2905 11 00. -/ | alcohol (synthetic : Bool)
  /-- Products produced from biomass, including CN 4401 and 4402. -/ | biomassProduct
  /-- Second subparagraph: water (CN 2201 and 2853 90 10): reduced rate only. -/ | water
  | otherComponent
  deriving DecidableEq, Repr

/-- Art. 16(1): the relief possible. -/
inductive BioRelief where
  | exemptionOrReduction
  | reductionOnly
  | noRelief
  deriving DecidableEq, Repr

/-- Art. 16(1): the relief opened by a component. -/
def BioComponent.relief : BioComponent → BioRelief
  | .vegetableOils | .biomassProduct => .exemptionOrReduction
  | .blendComponent b => if b then .exemptionOrReduction else .noRelief
  | .alcohol s => if s then .noRelief else .exemptionOrReduction
  | .water => .reductionOnly
  | .otherComponent => .noRelief

/-- Art. 16(1) third subparagraph: "biomass": the biodegradable fraction of these sources. -/
inductive BiomassSource where
  | agriculture | forestry | relatedIndustries | industrialAndMunicipalWaste | fossil
  deriving DecidableEq, Repr

/-- Art. 16(1) third subparagraph. -/
def isBiomass (s : BiomassSource) (biodegradable : Bool) : Bool :=
  biodegradable && decide (s ≠ .fossil)

/-- Art. 16(2) and (3): the relief granted on a volume of product: not above the tax payable on the
    biofuel present, and adjusted to the extra production cost so as not to over-compensate.
    `taxOnBioContent` and `extraCost` in the same unit. -/
def bioReliefLawful (relief taxOnBioContent extraCost : Nat) : Bool :=
  decide (relief ≤ taxOnBioContent) && decide (relief ≤ extraCost)

/-- Art. 16(5): multiannual authorisations: at most six consecutive years each, renewable; a
    programme authorised before 31 December 2012 may run after that date to its end, without
    renewal. -/
def programmeLawful (authorisedOn start finish : Date) (renewal : Bool) : Bool :=
  Excise.art19DurationLawful start finish &&
    (decide (finish ≤ ⟨2012, 12, 31⟩) || (decide (authorisedOn < ⟨2012, 12, 31⟩) && !renewal))

/-- Art. 16(5): a six-year programme authorised in 2011 runs to 2016. -/
example : programmeLawful ⟨2011, 1, 1⟩ ⟨2011, 1, 1⟩ ⟨2016, 12, 31⟩ false = true := by decide +kernel

/-- Art. 16(6): paragraphs 1 to 5 cease to apply from the date on which Community obligations to
    place a minimum proportion of biofuels on the market become binding. -/
def art16Applies (today : Date) (bindingQuotaFrom : Option Date) : Bool :=
  match bindingQuotaFrom with
  | some d => decide (today < d)
  | none => true

/-- Art. 16(4), (7) and (8): end of the initial exemptions, first yearly communication and report of
    the Commission. -/
def art16Dates : List Date := [⟨2003, 12, 31⟩, ⟨2004, 12, 31⟩, ⟨2009, 12, 31⟩]

/-! ## Transitional periods (Arts. 18, 18a and 18b) -/

/-- What a transitional period concerns. -/
inductive TransFuel where
  | gasOilPropellant | gasOilAndKerosenePropellant | unleadedPetrol | leadedPetrol
  | heavyFuelOil | electricity | naturalGasHeating | coalAndCoke | solidFuels
  | shaleOilDistrictHeating | oilShale
  /-- Heavy fuel oil used for district heating (Latvia). -/
  | heavyFuelOilDistrictHeating
  /-- Electricity, natural gas, coal and coke used for district heating (Hungary). -/
  | allDistrictHeating
  deriving DecidableEq, Repr

/-- A floor during the transitional period. -/
inductive Floor where
  /-- Euros per 1 000 l or 1 000 kg. -/
  | euros (n : Nat)
  /-- 50 % of the Community minimum. -/
  | halfMinimum
  deriving DecidableEq, Repr

/-- A transitional period to reach a minimum level: before `until_` the only floors are those
    listed, each from its date; from then on the minimum applies. -/
structure Transition where
  article : String
  state : MemberState
  fuel : TransFuel
  until_ : Date
  floors : List (Date × Floor) := []
  deriving DecidableEq, Repr

/-- Art. 18(3) to (8): adjustment of gas oil used as propellant to EUR 302 then EUR 330. -/
def art18 : List Transition :=
  [⟨"18(3)", .ES, .gasOilPropellant, ⟨2012, 1, 1⟩, [(⟨2007, 1, 1⟩, .euros 302)]⟩,
   ⟨"18(4)", .AT, .gasOilPropellant, ⟨2012, 1, 1⟩, [(⟨2007, 1, 1⟩, .euros 302)]⟩,
   ⟨"18(5)", .BE, .gasOilPropellant, ⟨2012, 1, 1⟩, [(⟨2007, 1, 1⟩, .euros 302)]⟩,
   ⟨"18(6)", .LU, .gasOilPropellant, ⟨2012, 1, 1⟩, [(⟨2009, 1, 1⟩, .euros 302)]⟩,
   ⟨"18(7)", .PT, .gasOilPropellant, ⟨2012, 1, 1⟩, [(⟨2009, 1, 1⟩, .euros 302)]⟩,
   ⟨"18(8)", .EL, .gasOilPropellant, ⟨2012, 1, 1⟩, [(⟨2010, 1, 1⟩, .euros 302)]⟩,
   ⟨"18(8)", .EL, .unleadedPetrol, ⟨2010, 1, 1⟩, []⟩]

/-- Art. 18a(4) to (11): the Member States that joined on 1 May 2004, except Cyprus. -/
def art18a : List Transition :=
  [⟨"18a(4)", .EE, .gasOilPropellant, ⟨2010, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 245)]⟩,
   ⟨"18a(4)", .EE, .unleadedPetrol, ⟨2010, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 287)]⟩,
   ⟨"18a(4)", .EE, .oilShale, ⟨2013, 1, 1⟩, [(⟨2011, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(4)", .EE, .shaleOilDistrictHeating, ⟨2010, 1, 1⟩, []⟩,
   ⟨"18a(5)", .LV, .gasOilAndKerosenePropellant, ⟨2013, 1, 1⟩,
      [(⟨2004, 5, 1⟩, .euros 245), (⟨2008, 1, 1⟩, .euros 274), (⟨2011, 1, 1⟩, .euros 302)]⟩,
   ⟨"18a(5)", .LV, .unleadedPetrol, ⟨2011, 1, 1⟩,
      [(⟨2004, 5, 1⟩, .euros 287), (⟨2008, 1, 1⟩, .euros 323)]⟩,
   ⟨"18a(5)", .LV, .heavyFuelOilDistrictHeating, ⟨2010, 1, 1⟩, []⟩,
   ⟨"18a(5)", .LV, .electricity, ⟨2010, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(5)", .LV, .coalAndCoke, ⟨2009, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(6)", .LT, .gasOilAndKerosenePropellant, ⟨2013, 1, 1⟩,
      [(⟨2004, 5, 1⟩, .euros 245), (⟨2008, 1, 1⟩, .euros 274), (⟨2011, 1, 1⟩, .euros 302)]⟩,
   ⟨"18a(6)", .LT, .unleadedPetrol, ⟨2011, 1, 1⟩,
      [(⟨2004, 5, 1⟩, .euros 287), (⟨2008, 1, 1⟩, .euros 323)]⟩,
   ⟨"18a(7)", .HU, .allDistrictHeating, ⟨2010, 1, 1⟩, []⟩,
   ⟨"18a(8)", .MT, .electricity, ⟨2010, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(8)", .MT, .gasOilAndKerosenePropellant, ⟨2010, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 245)]⟩,
   ⟨"18a(8)", .MT, .unleadedPetrol, ⟨2010, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 287)]⟩,
   ⟨"18a(8)", .MT, .leadedPetrol, ⟨2010, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 337)]⟩,
   ⟨"18a(8)", .MT, .naturalGasHeating, ⟨2010, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(8)", .MT, .solidFuels, ⟨2009, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(9)", .PL, .unleadedPetrol, ⟨2009, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 287)]⟩,
   ⟨"18a(9)", .PL, .gasOilPropellant, ⟨2012, 1, 1⟩,
      [(⟨2004, 5, 1⟩, .euros 245), (⟨2008, 1, 1⟩, .euros 274), (⟨2010, 1, 1⟩, .euros 302)]⟩,
   ⟨"18a(9)", .PL, .heavyFuelOil, ⟨2008, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 13)]⟩,
   ⟨"18a(9)", .PL, .coalAndCoke, ⟨2012, 1, 1⟩, []⟩,
   ⟨"18a(11)", .SK, .electricity, ⟨2010, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(11)", .SK, .naturalGasHeating, ⟨2010, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩,
   ⟨"18a(11)", .SK, .solidFuels, ⟨2009, 1, 1⟩, [(⟨2007, 1, 1⟩, .halfMinimum)]⟩]

/-- Art. 18b(2): Cyprus. -/
def art18b : List Transition :=
  [⟨"18b(2)", .CY, .gasOilAndKerosenePropellant, ⟨2010, 1, 1⟩,
      [(⟨2004, 5, 1⟩, .euros 245), (⟨2008, 1, 1⟩, .euros 302)]⟩,
   ⟨"18b(2)", .CY, .unleadedPetrol, ⟨2010, 1, 1⟩, [(⟨2004, 5, 1⟩, .euros 287)]⟩]

/-- Arts. 18, 18a and 18b: all transitional periods for a minimum level. -/
def transitions : List Transition := art18 ++ art18a ++ art18b

/-- Whether a level meets a floor, for a minimum level `minimum` (same unit). -/
def Floor.met (minimum level : Nat) : Floor → Bool
  | .euros n => decide (n ≤ level)
  | .halfMinimum => decide (minimum ≤ 2 * level)

/-- Arts. 18, 18a and 18b: the national level is lawful on `d`: the minimum once the period is
    over, until then the floors already in force. -/
def Transition.lawful (t : Transition) (d : Date) (minimum level : Nat) : Bool :=
  if d < t.until_ then
    t.floors.all (fun f => decide (d < f.1) || f.2.met minimum level)
  else decide (minimum ≤ level)

/-- Arts. 18 to 18b: a level at or above the minimum is lawful when no floor exceeds the
    minimum. -/
theorem Transition.minimum_ok (t : Transition) (d : Date) (m : Nat)
    (h : t.floors.all (fun f => f.2.met m m) = true) : t.lawful d m m = true := by
  unfold Transition.lawful
  split
  · rw [List.all_eq_true] at h ⊢
    intro f hf
    simp [h f hf]
  · simp

/-- Arts. 18 to 18b: floors come in chronological order and before the end of each period. -/
theorem transitions_ordered :
    transitions.all (fun t =>
      (t.floors.map (·.1)).all (fun d => decide (d < t.until_)) &&
      (t.floors.zip t.floors.tail).all (fun p => decide (p.1.1 < p.2.1))) = true := by
  decide +kernel

/-- Art. 18a(5): Latvian gas oil at EUR 280 was lawful in 2009, not in 2012. -/
example : (transitions.filter (fun t => t.state = .LV ∧ t.fuel = .gasOilAndKerosenePropellant)).map
    (fun t => (t.lawful ⟨2009, 6, 1⟩ 330 280, t.lawful ⟨2012, 6, 1⟩ 330 280)) =
      [(true, false)] := by decide +kernel

/-- Arts. 18(1) and 18a(1): the reductions and exemptions of Annexes II and III expire on
    31 December 2006 unless the annex gives another date. -/
def annexReliefEnd (annexDate : Option Date) : Date := annexDate.getD ⟨2006, 12, 31⟩

/-- Arts. 18(2), 18a(2) and 18b(1): general transitional period of a Member State with difficulties,
    until 1 January 2007, if competition is not significantly distorted. -/
def generalTransition (d : Date) (difficulties distortsCompetition : Bool) : Bool :=
  decide (d < ⟨2007, 1, 1⟩) && difficulties && !distortsCompetition

/-- Art. 18(3) to (8): floor of the special rate for commercial gas oil, in euros per 1 000 l, until
    31 December 2009; from 1 January 2010 until 1 January 2012 it is EUR 302 for all. -/
def commercialFloor (s : MemberState) (d : Date) : Option Nat :=
  if d < ⟨2010, 1, 1⟩ then
    match s with
    | .ES | .AT | .BE => some 287
    | .LU | .PT => some 272
    | .EL => some 264
    | _ => none
  else if d < ⟨2012, 1, 1⟩ then
    (if [MemberState.ES, .AT, .BE, .LU, .PT, .EL].contains s then some 302 else none)
  else none

/-- Art. 18(3) to (8): the special rate is lawful: not below the floor, and national levels in force
    on 1 January 2003 (or 1 January 2010 for the second period) not reduced. -/
def commercialSpecialRateLawful (s : MemberState) (d : Date) (rate referenceLevel : Nat) : Bool :=
  match commercialFloor s d with
  | some f => decide (f ≤ rate) && decide (referenceLevel ≤ rate)
  | none => false

/-- Art. 18(3), (7) and (8): the special rate could also be applied to taxis until 1 January 2012. -/
def taxisIncluded : MemberState → Bool
  | .ES | .PT | .EL => true
  | _ => false

/-- Art. 18(3), (7), (8) and (11) to (13): minimum weight, in kg, of commercial goods vehicles
    (Art. 7(3)(a)) that a Member State could use until 1 January 2008. -/
def commercialWeight (s : MemberState) (d : Date) : Nat :=
  if d < ⟨2008, 1, 1⟩ then
    match s with
    | .ES | .PT | .EL | .IT => 3500
    | .DE | .NL => 12000
    | _ => 7500
  else 7500

/-- Art. 18(7), (9), (10) and 18a(3), (4), (9), (10): total or partial exemptions allowed for a time:
    (paragraph, Member State, object, end). -/
def temporaryExemptions : List (String × MemberState × String × Date) :=
  [("18(7)", .PT, "electricity", ⟨2010, 1, 1⟩),
   ("18(9)", .IE, "electricity", ⟨2008, 1, 1⟩),
   ("18(10)", .FR, "energy used by public authorities", ⟨2009, 1, 1⟩),
   ("18a(3)", .CZ, "electricity, solid fuels and natural gas", ⟨2008, 1, 1⟩),
   ("18a(4)", .EE, "oil shale, total exemption", ⟨2009, 1, 1⟩),
   ("18a(9)", .PL, "gas oil for heating of schools and public utilities", ⟨2008, 1, 1⟩)]

/-- Art. 18(8) and (10), 18a(4) and (9): time to convert the national electricity tax system. -/
def electricitySystemDeadline : MemberState → Option Date
  | .EL | .EE => some ⟨2010, 1, 1⟩
  | .FR => some ⟨2009, 1, 1⟩
  | .PL => some ⟨2006, 1, 1⟩
  | _ => none

/-- Art. 18(7) and (8): lasting regional reliefs: in the Azores and Madeira levels may be below the
    minimum (no limit stated: `none`); in the listed Greek departments and islands gas oil and
    petrol may be at most EUR 22 per 1 000 l below it. -/
inductive ReliefRegion where
  | azoresMadeira
  | greekIslands
  deriving DecidableEq, Repr

/-- Art. 18(7) and (8): lowest lawful level in the region. -/
def ReliefRegion.lowestLevel (r : ReliefRegion) (minimum : Nat) : Nat :=
  match r with
  | .azoresMadeira => 0
  | .greekIslands => minimum - 22

/-- Art. 18a(10) (and Art. 15(1)(g)): Slovenia: relief for natural gas until May 2014 or until its
    share of final energy consumption reaches 25 %; from 20 % the tax must be strictly positive. -/
def slovenianGasLawful (d : Date) (sharePct level minimum : Nat) : Bool :=
  if d < ⟨2014, 5, 1⟩ ∧ sharePct < 25 then decide (sharePct < 20) || decide (0 < level)
  else decide (minimum ≤ level)

/-- Arts. 18(14), 18a(12) and 18b(3): during the period the gap must be reduced progressively; a gap
    of at most 3 % of the minimum may wait until the end. -/
def gapMayWait (minimum national : Nat) : Bool := decide (100 * (minimum - national) ≤ 3 * minimum)

/-- Art. 18(14): for EUR 302, a level of 293 may wait, 292 may not. -/
example : gapMayWait 302 293 = true ∧ gapMayWait 302 292 = false := by decide

/-! ## Control and movement (Art. 20) -/

/-- Art. 20(1)(c): a consignment of an energy product. -/
structure Consignment where
  product : Product
  /-- For CN 2710 20 90 (and the matching light oils): less than 90 % by volume distils at 210 °C
      and at least 65 % at 250 °C (ISO 3405). -/
  distillationTest : Bool := false
  bulkCommercial : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1): products subject to the control and movement provisions of Directive 92/12/EEC (now
    Directive 2020/262). -/
def Consignment.controlled (c : Consignment) : Bool :=
  let cn := c.product.cn
  let h := heading cn
  let sub := cn / 100
  let fuel := c.product.purpose.fuel
  (decide (1507 ≤ h ∧ h ≤ 1518) && fuel) ||
  [270710, 270720, 270730, 270750].contains sub ||
  (if [27101221, 27101225, 27101929].contains cn then c.bulkCommercial
   else if cn = 27102090 then c.distillationTest && c.bulkCommercial
   else decide ((27101200 ≤ cn ∧ cn ≤ 27101968) ∨ (27102000 ≤ cn ∧ cn ≤ 27102039))) ||
  (decide (h = 2711) && ![271111, 271121, 271129].contains sub) ||
  decide (sub = 290110) ||
  [290220, 290230, 290241, 290242, 290243, 290244].contains sub ||
  (decide (cn = 29051100) && !c.product.synthetic && fuel) ||
  (c.product.chapter38Blend && fuel)

/-- Art. 20(1)(d): natural gas in gaseous state (2711 21) is not controlled, propane (2711 12) is. -/
example : (Consignment.mk ⟨27112100, .heatingFuel, false, false⟩ false false).controlled = false ∧
    (Consignment.mk ⟨27111219, .heatingFuel, false, false⟩ false false).controlled = true := by
  decide

/-- Art. 20(1)(c): white spirit (2710 12 21) only in bulk commercial movements. -/
example : (Consignment.mk ⟨27101221, .otherPurpose, false, false⟩ false false).controlled = false ∧
    (Consignment.mk ⟨27101221, .otherPurpose, false, false⟩ false true).controlled = true := by
  decide

/-- Art. 20(2): the Commission transmits to the other Member States, within one month of receipt, the
    notice that other products are used as fuel or give rise to evasion. -/
def art20TransmissionDue (received : Date) : Date := received.addMonths 1

/-- Art. 20(3): a bilateral arrangement may dispense with controls only for products not covered by
    Arts. 7 to 9, binds only its parties and is notified to the Commission. -/
def bilateralDispensation (coveredByArts7to9 stateIsParty notified : Bool) : Bool :=
  !coveredByArts7to9 && stateIsParty && notified

/-! ## Chargeable event (Art. 21), rate changes and refunds (Arts. 22 and 23) -/

/-- Art. 21: events concerning energy products and electricity. -/
inductive EnergyEvent where
  /-- (1): one of the events of Art. 2(3): intended use, offer for sale or use as fuel. -/
  | useAsFuel
  /-- (2): extraction counts as production. -/
  | extraction
  /-- (3): consumption within an establishment producing energy products. -/
  | consumptionOnSite (producedThere relatedToProduction : Bool)
  /-- (4): a final use condition for a relief is not, or no longer, fulfilled. -/
  | finalUseConditionBroken
  /-- (5) first subparagraph: supply by the distributor or redistributor of electricity or gas. -/
  | supplyByDistributor
  /-- (5): delivery of coal, coke or lignite by a registered company. -/
  | coalDelivery
  deriving DecidableEq, Repr

/-- Whether the event makes the tax chargeable. -/
inductive Chargeability where
  | chargeable
  | notChargeable
  /-- The Member State may choose. -/
  | nationalOption
  deriving DecidableEq, Repr

/-- Art. 21(1) to (5): chargeability of each event. -/
def EnergyEvent.chargeability : EnergyEvent → Chargeability
  | .useAsFuel | .extraction | .supplyByDistributor | .coalDelivery => .chargeable
  | .consumptionOnSite producedThere related =>
      if !related then .chargeable
      else if producedThere then .notChargeable else .nationalOption
  | .finalUseConditionBroken => .nationalOption

/-- Art. 21(3) third subparagraph: fuel burnt in vehicles on the site is taxed even if produced
    there. -/
theorem onSite_vehicles (p : Bool) :
    (EnergyEvent.consumptionOnSite p false).chargeability = .chargeable := rfl

/-- Art. 21(5): who owes the tax on electricity or gas supplied to consumption. -/
inductive Liable where
  | distributor
  /-- The distributor is not established in the Member State of delivery: a company registered
      there. -/
  | registeredCompanyInDeliveryState
  deriving DecidableEq, Repr

/-- Art. 21(5) first subparagraph. -/
def liableForSupply (distributorEstablishedThere : Bool) : Liable :=
  if distributorEstablishedThere then .distributor else .registeredCompanyInDeliveryState

/-- Art. 21(5) second subparagraph: a Member State may set its own chargeable event when its gas pipe
    lines have no connection with those of other Member States. -/
def ownChargeableEventAllowed (gasLinesConnected : Bool) : Bool := !gasLinesConnected

/-- Art. 21(5) third subparagraph: an entity producing electricity for its own use is a distributor;
    a small producer may be exempted if the energy products it uses are taxed. -/
def ownProductionTaxed (small exemptedNationally inputsTaxed : Bool) : Bool :=
  !(small && exemptedNationally && inputsTaxed)

/-- Art. 21(6): operations that a Member State need not treat as production. -/
inductive MinorOperation where
  /-- (a): small quantities obtained incidentally. -/
  | incidental
  /-- (b): reuse by the user in its own undertaking; tax already paid and tax due on reuse. -/
  | reuse (paid due : Nat)
  /-- (c): mixing outside a production establishment or tax warehouse; tax paid on the components,
      tax chargeable on the mixture, and whether the mixture is exempted for a specific use. -/
  | mixing (componentsTaxed : Bool) (paid dueOnMixture : Nat) (mixtureExempt : Bool)
  deriving DecidableEq, Repr

/-- Art. 21(6): may be left out of "production of energy products". -/
def MinorOperation.notProduction : MinorOperation → Bool
  | .incidental => true
  | .reuse paid due => decide (due ≤ paid)
  | .mixing taxed paid due ex => (taxed || ex) && decide (due ≤ paid)

/-- Art. 21(6)(c)(ii): mixing that would escape part of the tax is production. -/
theorem mixing_underpaid (t e : Bool) (p d : Nat) (h : p < d) :
    (MinorOperation.mixing t p d e).notProduction = false := by
  have : ¬ d ≤ p := by omega
  simp [MinorOperation.notProduction, this]

/-- Art. 22: on a change of rates, stocks already released may bear the difference (an increase or a
    reduction): signed adjustment, per unit. -/
def stockAdjustment (oldRate newRate quantity : Int) : Int := (newRate - oldRate) * quantity

/-- Art. 22: a reduction gives a negative adjustment. -/
example : stockAdjustment 330 302 10 = -280 := by decide

/-- Art. 23: refund of the tax on contaminated or accidentally mixed products. -/
def contaminatedRefund (contaminatedOrMixed sentBackToTaxWarehouse forRecycling : Bool)
    (taxPaid : Nat) : Nat :=
  if contaminatedOrMixed && sentBackToTaxWarehouse && forRecycling then taxPaid else 0

/-! ## Fuel in tanks (Art. 24) -/

/-- Art. 24(2): a tank. -/
structure Tank where
  /-- Permanently fixed by the manufacturer to all vehicles or containers of the same type. -/
  fixedByManufacturerOnType : Bool
  /-- Fuel can be used directly for propulsion or for refrigeration and other systems. -/
  directUse : Bool
  /-- Gas tank fitted to a vehicle designed for the direct use of gas, or to its other systems. -/
  gasTank : Bool := false
  deriving DecidableEq, Repr

/-- Art. 24(2): "standard tank". -/
def Tank.standard (t : Tank) : Bool := (t.fixedByManufacturerOnType && t.directUse) || t.gasTank

/-- Art. 24(2): a "special container" has apparatus for refrigeration, oxygenation, thermal insulation
    or other systems. -/
def specialContainer (speciallyDesignedApparatus : Bool) : Bool := speciallyDesignedApparatus

/-- Art. 24(1): not taxed in another Member State: fuel released for consumption, in the standard
    tank of a commercial motor vehicle and used by it, or in a special container for its systems
    during transport. -/
def tankFuelExempt (released : Bool) (t : Tank) (commercialVehicle inSpecialContainer
    usedByTheSame : Bool) : Bool :=
  released && t.standard && (commercialVehicle || inSpecialContainer) && usedByTheSame

/-- Art. 24: fuel in an added tank is taxed. -/
theorem added_tank_taxed (r c s u : Bool) :
    tankFuelExempt r ⟨false, true, false⟩ c s u = false := by
  simp [tankFuelExempt, Tank.standard]

/-! ## Information, committee and final provisions (Arts. 25 to 30) -/

/-- Art. 25(1) and (2): the levels of taxation are notified on 1 January each year and after each
    change, with the converted level when the national unit differs. -/
def taxLevelNotice (today : Date) (nationalLawChanged : Bool) : Bool :=
  (decide (today.month = 1) && decide (today.day = 1)) || nationalLawChanged

/-- Art. 26: duties attached to a national measure. -/
structure NationalMeasure where
  /-- The article of the Directive on which it rests. -/
  article : String
  /-- It constitutes State aid. -/
  stateAid : Bool
  /-- It is a technical regulation (Directive 83/189/EEC, now 2015/1535). -/
  technicalRegulation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 26(1): measures of which the Commission is informed under the Directive. -/
def NationalMeasure.informedUnderArt26 (m : NationalMeasure) : Bool :=
  ["5", "14(2)", "15", "17"].contains m.article

/-- Art. 26(2): State aid is notified under Art. 88(3) EC (now Art. 108(3) TFEU) in any case. -/
def NationalMeasure.stateAidNotification (m : NationalMeasure) : Bool := m.stateAid

/-- Art. 26(2) and (3): the information of paragraph 1 does not replace the other notifications. -/
theorem information_not_enough (a : String) (t : Bool) :
    (NationalMeasure.mk a true t).stateAidNotification = true := rfl

/-- Art. 27(2): period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def committeePeriodMonths : Nat := 3

/-- Art. 27: the Committee on Excise Duties works under the regulatory procedure with the longest
    period allowed; since 2011 only a supporting opinion opens adoption. -/
theorem committee_procedure :
    EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed committeePeriodMonths = true ∧
    EuLaw.Institutions.RegulatoryProcedure1999.adoptableSince2011 .noOpinion = false := by decide

/-- Art. 28(1) and (2): transposition by 31 December 2003, application from 1 January 2004;
    Arts. 16 and 18(1) could be applied from 1 January 2003. -/
def appliesFrom (article16Or18_1 : Bool) : Date :=
  if article16Or18_1 then ⟨2003, 1, 1⟩ else ⟨2004, 1, 1⟩

/-- Art. 28(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2003, 12, 31⟩

/-- Art. 28(3) and (4): national measures refer to the Directive and their main provisions are
    communicated. -/
def transpositionComplete (adopted publishedOn : Date) (refersToDirective communicated : Bool) :
    Bool :=
  decide (adopted ≤ transpositionDeadline) && decide (publishedOn ≤ transpositionDeadline) &&
    refersToDirective && communicated

/-- Art. 29: matters considered in the periodic examination by the Council, which decides unanimously
    after consulting the European Parliament. -/
def reviewCriteria : List String :=
  ["proper functioning of the internal market", "real value of the minimum levels of taxation",
   "wider objectives of the Treaty"]

/-- Art. 30: the Directives repealed as from 31 December 2003; references to them are read as
    references to this Directive (as amended by Directive 2004/75/EC). -/
def repealed : List String := ["92/81/EEC", "92/82/EEC"]

/-- Art. 30: reading of a reference. -/
def readReference (act : String) : String := if repealed.contains act then "2003/96/EC" else act

/-- Art. 30: Directive 92/82/EEC is read as this Directive, 92/12/EEC is not. -/
example : readReference "92/82/EEC" = "2003/96/EC" ∧ readReference "92/12/EEC" = "92/12/EEC" := by
  decide

end EuLaw.Tax.EnergyTax
